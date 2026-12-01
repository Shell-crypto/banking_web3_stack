#!/usr/bin/env python3
"""Exécute le moteur de lettres de crédit sur Fineract + TigerBeetle + Temporal et vérifie chaque cas.

Scénarios :
  conforme            documents conformes     → SETTLED  (fonds débités puis crédités dans Fineract)
  non-conforme        documents refusés       → REFUSED  (blocage levé, aucun mouvement)
  fonds-insuffisants  provision insuffisante  → REJECTED (rien n'est bloqué)
  echec-emission      MT700 invalide          → FAILED   (compensation : blocage levé, engagement annulé)
  tout                les quatre, dans l'ordre

Prérequis : ./stack.sh up ledger workflow corebanking && ./stack.sh py && ./stack.sh mt700
Usage     : .venv/bin/python scripts/lc_demo.py [scénario]
"""
from __future__ import annotations

import asyncio
import datetime as dt
import logging
import sys
import uuid
from concurrent.futures import ThreadPoolExecutor
from decimal import Decimal
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))

import tigerbeetle as tb  # noqa: E402
from temporalio.client import Client  # noqa: E402
from temporalio.worker import Worker  # noqa: E402

import lc_activities as act  # noqa: E402
from fineract_bootstrap import ensure_demo_data, ensure_minimum_balance  # noqa: E402
from fineract_client import Fineract  # noqa: E402
from lc_workflow import TASK_QUEUE, LetterOfCredit  # noqa: E402

# Les refus métier attendus (scénarios d'échec) seraient sinon journalisés en erreur par le worker.
logging.getLogger("temporalio").setLevel(logging.CRITICAL)

TEMPORAL_ADDRESS = "127.0.0.1:7233"
NAMESPACE = "banking"
ACTIVITIES = [act.validate_lc, act.fineract_hold, act.tb_commit, act.issue_mt700, act.fineract_pay,
              act.tb_settle, act.fineract_release, act.tb_void, act.reconcile]
_counter = 0


def expect(condition: bool, message: str) -> None:
    if not condition:
        sys.exit(f"ECHEC : {message}")


def new_reference() -> str:
    global _counter
    _counter += 1
    return f"LC{dt.datetime.now():%y%m%d%H%M%S}{_counter:02d}"


def lc_terms() -> dict:
    today = dt.date.today()
    return {
        "issuingBic": "BNPAFRPPXXX", "advisingBic": "BKCHCNBJXXX",
        "expiryDate": (today + dt.timedelta(days=90)).isoformat(), "expiryPlace": "PARIS",
        "applicant": ["IMPORTATEUR SARL", "12 RUE DE LA PAIX", "75002 PARIS FR"],
        "beneficiary": ["EXPORTATEUR LTD", "88 NANJING ROAD", "SHANGHAI CN"],
        "goods": ["500 MT OF INDUSTRIAL GRADE WHEAT", "CIF LE HAVRE (INCOTERMS 2020)"],
        "documents": ["COMMERCIAL INVOICE IN 3 ORIGINALS", "FULL SET OF CLEAN ON BOARD BILLS OF LADING",
                      "CERTIFICATE OF ORIGIN"],
        "portLoading": "SHANGHAI PORT, CHINA", "portDischarge": "LE HAVRE PORT, FRANCE",
        "latestShipment": (today + dt.timedelta(days=45)).isoformat(),
    }


def tb_pending(savings_id: int) -> int:
    """Montant (en centimes) actuellement engagé en attente pour ce compte côté TigerBeetle."""
    with tb.ClientSync(cluster_id=0, replica_addresses=act.TB_ADDRESS) as c:
        accounts = c.lookup_accounts([act.tb_id("account", savings_id)])
        return accounts[0].debits_pending if accounts else 0


async def wait_for_state(handle, wanted: str, timeout: float = 90) -> str:
    """Attend un état du workflow (ou sa fin) en affichant les étapes franchies."""
    seen, deadline = None, asyncio.get_event_loop().time() + timeout
    while asyncio.get_event_loop().time() < deadline:
        state = await handle.query(LetterOfCredit.state)
        if state != seen:
            print(f"   étape : {state}")
            seen = state
        if state == wanted or state in ("REJECTED", "FAILED", "SETTLED", "REFUSED"):
            return state
        await asyncio.sleep(0.5)
    sys.exit(f"ECHEC : délai dépassé en attendant l'état {wanted} (dernier état : {seen})")


async def run_scenario(name: str, fc: Fineract, accounts: dict, client: Client) -> None:
    imp, exp = accounts["importer"]["savings_id"], accounts["exporter"]["savings_id"]
    amount = Decimal("5000.00")
    ensure_minimum_balance(fc, imp, Decimal("6000.00"), "demo")

    req = {"reference": new_reference(), "applicant_account": imp, "beneficiary_account": exp,
           "amount": str(amount), "currency": "EUR", "max_wait_days": 21, "lc": lc_terms()}
    if name == "fonds-insuffisants":
        req["amount"] = str(fc.balances(imp)["available"] + Decimal("1000"))
    if name == "echec-emission":
        req["lc"]["goods"] = ["500 MT DE BLÉ"]  # accent interdit dans un MT700

    before_imp, before_exp = fc.balances(imp), fc.balances(exp)
    tb_before = tb_pending(imp)
    print(f"\n== {name} : {req['reference']} — {req['amount']} EUR")
    print(f"   avant  : donneur d'ordre disponible={before_imp['available']}, bloqué={before_imp['on_hold']} ; "
          f"bénéficiaire solde={before_exp['balance']}")

    handle = await client.start_workflow(LetterOfCredit.run, req, id=req["reference"], task_queue=TASK_QUEUE)
    print(f"   Temporal : http://127.0.0.1:8233/namespaces/{NAMESPACE}/workflows/{req['reference']}")
    state = await wait_for_state(handle, "AWAITING_DOCUMENTS")

    if state == "AWAITING_DOCUMENTS":
        held = fc.balances(imp)
        expect(held["on_hold"] - before_imp["on_hold"] == amount, f"Fineract devrait bloquer {amount}, bloqué {held}")
        expect(held["available"] == before_imp["available"] - amount, "solde disponible non réduit du blocage")
        expect(tb_pending(imp) >= act.minor_units(amount), "TigerBeetle devrait porter l'engagement en attente")
        print(f"   LC émise : bloqué={held['on_hold']} disponible={held['available']} ; "
              f"engagement TigerBeetle={tb_pending(imp) / 100:.2f}")
        await handle.signal(LetterOfCredit.documents_presented, name == "conforme")

    result = await handle.result()
    after_imp, after_exp = fc.balances(imp), fc.balances(exp)
    print(f"   résultat : {result['status']}" + (f" — {result['reason']}" if result.get("reason") else ""))
    print(f"   après  : donneur d'ordre solde={after_imp['balance']} bloqué={after_imp['on_hold']} ; "
          f"bénéficiaire solde={after_exp['balance']}")

    expect(after_imp["on_hold"] == before_imp["on_hold"], "un blocage de fonds est resté en place")
    if name == "conforme":
        expect(result["status"] == "SETTLED", f"statut attendu SETTLED, reçu {result['status']}")
        expect(after_imp["balance"] == before_imp["balance"] - amount, "le donneur d'ordre n'a pas été débité du montant")
        expect(after_exp["balance"] == before_exp["balance"] + amount, "le bénéficiaire n'a pas été crédité du montant")
        expect(result["reconciliation"]["reconciled"], "rapprochement Fineract / TigerBeetle")
        expect(":20:" + req["reference"] in result["mt700"], "le MT700 devrait porter la référence de la LC (:20:)")
    elif name == "non-conforme":
        expect(result["status"] == "REFUSED", f"statut attendu REFUSED, reçu {result['status']}")
        expect(after_imp["balance"] == before_imp["balance"] and after_exp["balance"] == before_exp["balance"],
               "aucun mouvement attendu quand les documents sont refusés")
        expect(result["reconciliation"]["reconciled"], "rapprochement Fineract / TigerBeetle")
    elif name == "fonds-insuffisants":
        expect(result["status"] == "REJECTED", f"statut attendu REJECTED, reçu {result['status']}")
        expect(after_imp == before_imp, "rien ne devait bouger")
    elif name == "echec-emission":
        expect(result["status"] == "FAILED", f"statut attendu FAILED, reçu {result['status']}")
        expect(after_imp["balance"] == before_imp["balance"], "la compensation aurait dû laisser le solde intact")
    expect(tb_pending(imp) == tb_before, "TigerBeetle : un engagement en attente est resté ouvert")
    print("   OK")


async def main(scenarios: list[str]) -> None:
    fc = Fineract()
    accounts = ensure_demo_data(fc)["accounts"]
    client = await Client.connect(TEMPORAL_ADDRESS, namespace=NAMESPACE)
    async with Worker(client, task_queue=TASK_QUEUE, workflows=[LetterOfCredit], activities=ACTIVITIES,
                      activity_executor=ThreadPoolExecutor(8)):
        for name in scenarios:
            await run_scenario(name, fc, accounts, client)
    print("\nOK : tous les scénarios sont conformes")


if __name__ == "__main__":
    ALL = ["conforme", "non-conforme", "fonds-insuffisants", "echec-emission"]
    arg = sys.argv[1] if len(sys.argv) > 1 else "tout"
    if arg != "tout" and arg not in ALL:
        sys.exit(f"usage : lc_demo.py [{'|'.join(ALL)}|tout]")
    asyncio.run(main(ALL if arg == "tout" else [arg]))
