"""Activités Temporal du moteur de lettres de crédit : tous les effets de bord sont ici.

  Fineract     comptes clients, blocage de provision, règlement (retrait + dépôt idempotents)
  TigerBeetle  sous-grand livre des engagements (transfert « pending » → confirmé ou annulé)
  Prowide      génération du message SWIFT MT700 (jar trade-finance/target/mt700-cli.jar)

Chaque activité est rejouable : identifiants externes Fineract et identifiants TigerBeetle sont
dérivés de la référence de la LC, donc un nouvel essai après coupure ne double rien.
Les refus métier lèvent une ApplicationError non rejouable ; les pannes techniques, une erreur rejouable.
"""
from __future__ import annotations

import datetime as dt
import functools
import hashlib
import json
import os
import re
import subprocess
import unicodedata
from decimal import Decimal
from pathlib import Path

import tigerbeetle as tb
from temporalio import activity
from temporalio.exceptions import ApplicationError

from fineract_client import Fineract, FineractError

TB_ADDRESS = os.environ.get("TIGERBEETLE_ADDRESS", "127.0.0.1:3300")
MT700_JAR = Path(os.environ.get(
    "MT700_JAR", Path(__file__).resolve().parent.parent / "trade-finance" / "target" / "mt700-cli.jar"))
LEDGERS = {"EUR": 978, "USD": 840}  # numéro ISO 4217 = identifiant de ledger TigerBeetle
CODE_CUSTOMER, CODE_ESCROW = 100, 200
CODE_HOLD, CODE_SETTLE = 200, 201
OK_STATUSES = {"CREATED", "EXISTS", "OK"}

REJECTED = "LcRejected"
FINERACT_REFUSED = "FineractRefused"
TIGERBEETLE_REFUSED = "TigerBeetleRefused"
NON_RETRYABLE = [REJECTED, FINERACT_REFUSED, TIGERBEETLE_REFUSED]


# ── Outils ──────────────────────────────────────────────────────────────────────────────────
def tb_id(*parts) -> int:
    """Identifiant TigerBeetle 128 bits déterministe (0 et 2^128-1 sont interdits)."""
    n = int.from_bytes(hashlib.sha256(":".join(map(str, parts)).encode()).digest()[:16], "big")
    return n if n not in (0, 2**128 - 1) else 1


def minor_units(amount: str | Decimal) -> int:
    return int((Decimal(str(amount)) * 100).to_integral_exact())


def swift_text(value: str, width: int = 35) -> str:
    """Texte compatible avec le jeu de caractères SWIFT : sans accents, en majuscules."""
    ascii_ = unicodedata.normalize("NFKD", value).encode("ascii", "ignore").decode().upper()
    return re.sub(r"[^A-Z0-9/\-?:().,'+ ]", " ", ascii_).strip()[:width]


def _fineract() -> Fineract:
    return Fineract()


def _guard_fineract(fn):
    """Convertit les erreurs Fineract : refus métier non rejouable, panne technique rejouable."""
    @functools.wraps(fn)
    def wrapper(*args, **kwargs):
        try:
            return fn(*args, **kwargs)
        except FineractError as e:
            if e.retryable:
                raise RuntimeError(f"Fineract indisponible : {e}") from e
            raise ApplicationError(f"Fineract : {e.message}", type=FINERACT_REFUSED, non_retryable=True) from e
    return wrapper


def _tb_check(results, what: str) -> None:
    refused = []
    for r in results:
        status = getattr(r, "status", None) or getattr(r, "result", None)
        name = getattr(status, "name", str(status))
        if name not in OK_STATUSES:
            refused.append(name)
    if refused:
        raise ApplicationError(f"TigerBeetle a refusé « {what} » : {refused}", type=TIGERBEETLE_REFUSED, non_retryable=True)


def _tb_ids(req: dict) -> dict:
    ref = req["reference"]
    return {
        "applicant": tb_id("account", req["applicant_account"]),
        "escrow": tb_id("escrow", req["currency"]),
        "beneficiary": tb_id("account", req["beneficiary_account"]),
        "hold": tb_id(ref, "hold"),
        "post": tb_id(ref, "post"),
        "payout": tb_id(ref, "payout"),
        "void": tb_id(ref, "void"),
        "lc": tb_id(ref, "lc"),
    }


def _tb_client() -> tb.ClientSync:
    return tb.ClientSync(cluster_id=0, replica_addresses=TB_ADDRESS)


# ── 1. Validation côté Fineract ─────────────────────────────────────────────────────────────
@activity.defn
@_guard_fineract
def validate_lc(req: dict) -> dict:
    """Vérifie comptes actifs, devise et solde disponible. Aucun effet de bord."""
    fc = _fineract()
    amount = Decimal(req["amount"])
    if amount <= 0 or amount != amount.quantize(Decimal("0.01")):
        raise ApplicationError("montant invalide (positif, 2 décimales)", type=REJECTED, non_retryable=True)
    if req["currency"] not in LEDGERS:
        raise ApplicationError(f"devise non gérée : {req['currency']}", type=REJECTED, non_retryable=True)

    info = {}
    for role, key in (("applicant", "applicant_account"), ("beneficiary", "beneficiary_account")):
        try:
            acc = fc.account(req[key])
        except FineractError as e:
            if e.not_found:
                raise ApplicationError(f"compte {role} {req[key]} introuvable", type=REJECTED, non_retryable=True) from e
            raise
        if not acc["status"]["active"]:
            raise ApplicationError(f"compte {role} {req[key]} non actif", type=REJECTED, non_retryable=True)
        if acc["currency"]["code"] != req["currency"]:
            raise ApplicationError(f"compte {role} en {acc['currency']['code']}, LC en {req['currency']}",
                                   type=REJECTED, non_retryable=True)
        info[role + "_name"] = acc.get("clientName", "")

    available = fc.balances(req["applicant_account"])["available"]
    if available < amount:
        raise ApplicationError(f"provision insuffisante : disponible {available} {req['currency']}, LC {amount}",
                               type=REJECTED, non_retryable=True)
    info["available"] = str(available)
    return info


# ── 2. Blocage de provision (Fineract) et engagement (TigerBeetle) ──────────────────────────
@activity.defn
@_guard_fineract
def fineract_hold(req: dict) -> int:
    """Bloque le montant sur le compte du donneur d'ordre. Renvoie l'id de la transaction de blocage."""
    return _fineract().hold(req["applicant_account"], req["amount"], f"{req['reference']}-HOLD",
                            f"Provision LC {req['reference']}")


@activity.defn
def tb_commit(req: dict) -> None:
    """Crée les comptes de l'engagement et le transfert en attente donneur d'ordre → séquestre."""
    ids, ledger = _tb_ids(req), LEDGERS[req["currency"]]
    timeout = (int(req.get("max_wait_days", 21)) + 1) * 86400  # expire après l'attente du workflow
    with _tb_client() as c:
        _tb_check(c.create_accounts([
            tb.Account(id=ids["applicant"], ledger=ledger, code=CODE_CUSTOMER, user_data_64=req["applicant_account"]),
            tb.Account(id=ids["escrow"], ledger=ledger, code=CODE_ESCROW),
            tb.Account(id=ids["beneficiary"], ledger=ledger, code=CODE_CUSTOMER, user_data_64=req["beneficiary_account"]),
        ]), "création des comptes")
        _tb_check(c.create_transfers([tb.Transfer(
            id=ids["hold"], debit_account_id=ids["applicant"], credit_account_id=ids["escrow"],
            amount=minor_units(req["amount"]), timeout=timeout, ledger=ledger, code=CODE_HOLD,
            user_data_128=ids["lc"], flags=tb.TransferFlags.PENDING)]), "engagement de la LC")


# ── 3. Message SWIFT ────────────────────────────────────────────────────────────────────────
@activity.defn
def issue_mt700(req: dict, info: dict) -> dict:
    """Génère le MT700 avec Prowide Core. Les erreurs de saisie sont des refus définitifs."""
    if not MT700_JAR.exists():
        raise ApplicationError(f"{MT700_JAR} absent : lancer ./stack.sh mt700", type=REJECTED, non_retryable=True)
    today = dt.date.today()
    lc = dict(req.get("lc", {}))
    lc.setdefault("issueDate", today.isoformat())
    lc.setdefault("applicant", [swift_text(info.get("applicant_name", "DONNEUR D ORDRE"))])
    lc.setdefault("beneficiary", [swift_text(info.get("beneficiary_name", "BENEFICIAIRE"))])
    lc.update(reference=req["reference"], currency=req["currency"], amount=req["amount"])
    proc = subprocess.run(["java", "-jar", str(MT700_JAR)], input=json.dumps(lc), capture_output=True, text=True, timeout=60)
    try:
        out = json.loads(proc.stdout)
    except ValueError:
        raise RuntimeError(f"générateur MT700 : sortie illisible ({proc.stderr[:200]})") from None
    if proc.returncode == 2:
        raise ApplicationError(f"MT700 invalide : {out.get('error')}", type=REJECTED, non_retryable=True)
    if proc.returncode != 0 or "swift" not in out:
        raise RuntimeError(f"générateur MT700 en échec : {out.get('error', proc.stderr[:200])}")
    return {"swift": out["swift"], "fields": out["fields"]}


# ── 4. Règlement : documents conformes ──────────────────────────────────────────────────────
@activity.defn
@_guard_fineract
def fineract_pay(req: dict, hold_tx: int) -> None:
    """Libère le blocage, débite le donneur d'ordre et crédite le bénéficiaire (étapes idempotentes)."""
    fc, ref = _fineract(), req["reference"]
    fc.release(req["applicant_account"], hold_tx)
    fc.withdraw(req["applicant_account"], req["amount"], f"{ref}-DEBIT")
    fc.deposit(req["beneficiary_account"], req["amount"], f"{ref}-CREDIT")


@activity.defn
def tb_settle(req: dict) -> None:
    """Confirme l'engagement puis solde le séquestre vers le bénéficiaire, en une chaîne atomique."""
    ids, ledger, amount = _tb_ids(req), LEDGERS[req["currency"]], minor_units(req["amount"])
    with _tb_client() as c:
        # Rejeu : une chaîne liée déjà appliquée répond « EXISTS » puis « LINKED_EVENT_FAILED » ; on la détecte avant.
        existing = {t.id for t in c.lookup_transfers([ids["post"], ids["payout"]])}
        if len(existing) == 2:
            return
        if existing:
            raise ApplicationError("règlement TigerBeetle à moitié appliqué : état incohérent",
                                   type=TIGERBEETLE_REFUSED, non_retryable=True)
        _tb_check(c.create_transfers([
            tb.Transfer(id=ids["post"], pending_id=ids["hold"], debit_account_id=ids["applicant"],
                        credit_account_id=ids["escrow"], amount=amount, ledger=ledger, code=CODE_HOLD,
                        user_data_128=ids["lc"], flags=tb.TransferFlags.POST_PENDING_TRANSFER | tb.TransferFlags.LINKED),
            tb.Transfer(id=ids["payout"], debit_account_id=ids["escrow"], credit_account_id=ids["beneficiary"],
                        amount=amount, ledger=ledger, code=CODE_SETTLE, user_data_128=ids["lc"]),
        ]), "règlement de la LC")


# ── 5. Refus : documents non conformes, ou compensation d'un échec ──────────────────────────
@activity.defn
@_guard_fineract
def fineract_release(req: dict, hold_tx: int) -> None:
    _fineract().release(req["applicant_account"], hold_tx)


@activity.defn
def tb_void(req: dict) -> None:
    """Annule l'engagement. Sans effet si le transfert en attente n'existe pas."""
    ids, ledger = _tb_ids(req), LEDGERS[req["currency"]]
    with _tb_client() as c:
        if not c.lookup_transfers([ids["hold"]]):
            return
        _tb_check(c.create_transfers([tb.Transfer(
            id=ids["void"], pending_id=ids["hold"], debit_account_id=ids["applicant"],
            credit_account_id=ids["escrow"], amount=minor_units(req["amount"]), ledger=ledger,
            code=CODE_HOLD, user_data_128=ids["lc"], flags=tb.TransferFlags.VOID_PENDING_TRANSFER)]),
            "annulation de l'engagement")


# ── 6. Rapprochement des deux livres ────────────────────────────────────────────────────────
@activity.defn
@_guard_fineract
def reconcile(req: dict, settled: bool) -> dict:
    """Vérifie que Fineract et TigerBeetle racontent la même histoire pour cette LC."""
    fc, ref, ids = _fineract(), req["reference"], _tb_ids(req)
    expected = Decimal(req["amount"])
    problems = []

    debit = fc.transaction_by_external_id(req["applicant_account"], f"{ref}-DEBIT")
    credit = fc.transaction_by_external_id(req["beneficiary_account"], f"{ref}-CREDIT")
    with _tb_client() as c:
        transfers = {t.id: t for t in c.lookup_transfers([ids["post"], ids["payout"], ids["void"]])}
    if settled:
        if not debit or Decimal(str(debit["amount"])) != expected:
            problems.append("débit Fineract absent ou de montant différent")
        if not credit or Decimal(str(credit["amount"])) != expected:
            problems.append("crédit Fineract absent ou de montant différent")
        for key in ("post", "payout"):
            t = transfers.get(ids[key])
            if t is None or t.amount != minor_units(expected):
                problems.append(f"transfert TigerBeetle « {key} » absent ou de montant différent")
        if ids["void"] in transfers:
            problems.append("engagement TigerBeetle annulé alors que la LC est réglée")
    else:
        if debit or credit:
            problems.append("mouvement Fineract présent alors que la LC est refusée")
        if ids["void"] not in transfers or ids["payout"] in transfers:
            problems.append("TigerBeetle : engagement non annulé ou paiement présent")
    if problems:
        raise ApplicationError("rapprochement en échec : " + " ; ".join(problems),
                               type="ReconciliationFailed", non_retryable=True)
    return {"reconciled": True, "fineract_debit": debit["id"] if debit else None,
            "fineract_credit": credit["id"] if credit else None}
