#!/usr/bin/env python3
"""Version légère (sans Fineract) : cycle de vie d'une lettre de crédit, Temporal + TigerBeetle.
La version complète, branchée sur Fineract, est lc_demo.py.

    émission ──> blocage de provision (transfert « pending »)
             ──> attente du signal « documents présentés »
             ──> conformes : confirmation du blocage + paiement de l'exportateur  (SETTLED)
             ──> non conformes : annulation du blocage                            (REFUSED)

Le workflow survit à un redémarrage du worker : l'attente des documents est durable.
Usage : python lc_workflow_demo.py [conforme|non-conforme]
Variables : TIGERBEETLE_ADDRESS (127.0.0.1:3300), TEMPORAL_ADDRESS (127.0.0.1:7233).
"""
import asyncio
import os
import sys
import uuid
from concurrent.futures import ThreadPoolExecutor
from datetime import timedelta

from temporalio import activity, workflow
from temporalio.client import Client
from temporalio.worker import Worker

with workflow.unsafe.imports_passed_through():
    import tigerbeetle as tb

TB_ADDRESS = os.environ.get("TIGERBEETLE_ADDRESS", "127.0.0.1:3300")
TEMPORAL_ADDRESS = os.environ.get("TEMPORAL_ADDRESS", "127.0.0.1:7233")
NAMESPACE = "banking"
TASK_QUEUE = "lc-demo"
LEDGER_EUR = 1


def _failures(results):
    bad = []
    for r in results:
        status = getattr(r, "status", None) or getattr(r, "result", None)
        name = getattr(status, "name", str(status))
        if name not in ("CREATED", "OK"):
            bad.append(name)
    return bad


def _check(results, what):
    bad = _failures(results)
    if bad:
        raise RuntimeError(f"{what} refusé par TigerBeetle : {bad}")


# ── Activités (effets de bord : appels au grand livre) ──────────────────────────────────────
@activity.defn
def reserve_funds(lc: dict) -> str:
    """Bloque le montant de la LC sur le compte de l'importateur (transfert en deux phases)."""
    hold_id = tb.id()
    with tb.ClientSync(cluster_id=0, replica_addresses=TB_ADDRESS) as client:
        _check(
            client.create_transfers([tb.Transfer(
                id=hold_id, debit_account_id=int(lc["importer"]), credit_account_id=int(lc["escrow"]),
                amount=lc["amount"], timeout=3600, ledger=LEDGER_EUR, code=200,
                flags=tb.TransferFlags.PENDING)]),
            "blocage de provision",
        )
    return str(hold_id)


@activity.defn
def settle(lc: dict, hold_id: str) -> None:
    """Confirme le blocage puis paie l'exportateur depuis le séquestre."""
    with tb.ClientSync(cluster_id=0, replica_addresses=TB_ADDRESS) as client:
        _check(
            client.create_transfers([
                tb.Transfer(id=tb.id(), pending_id=int(hold_id), debit_account_id=int(lc["importer"]),
                            credit_account_id=int(lc["escrow"]), amount=lc["amount"], ledger=LEDGER_EUR,
                            code=200, flags=tb.TransferFlags.POST_PENDING_TRANSFER),
                tb.Transfer(id=tb.id(), debit_account_id=int(lc["escrow"]), credit_account_id=int(lc["exporter"]),
                            amount=lc["amount"], ledger=LEDGER_EUR, code=201),
            ]),
            "règlement",
        )


@activity.defn
def release_funds(lc: dict, hold_id: str) -> None:
    """Annule le blocage : les fonds redeviennent disponibles pour l'importateur."""
    with tb.ClientSync(cluster_id=0, replica_addresses=TB_ADDRESS) as client:
        _check(
            client.create_transfers([tb.Transfer(
                id=tb.id(), pending_id=int(hold_id), debit_account_id=int(lc["importer"]),
                credit_account_id=int(lc["escrow"]), amount=lc["amount"], ledger=LEDGER_EUR,
                code=200, flags=tb.TransferFlags.VOID_PENDING_TRANSFER)]),
            "annulation du blocage",
        )


# ── Workflow (déterministe : aucune E/S directe) ────────────────────────────────────────────
@workflow.defn
class LetterOfCreditLite:
    def __init__(self) -> None:
        self._compliant: bool | None = None

    @workflow.signal
    def documents_presented(self, compliant: bool) -> None:
        self._compliant = compliant

    @workflow.run
    async def run(self, lc: dict) -> str:
        opts = {"start_to_close_timeout": timedelta(seconds=30)}
        hold_id = await workflow.execute_activity(reserve_funds, lc, **opts)
        try:
            # En production : délai de présentation de l'ordre de 21 jours après l'embarquement.
            await workflow.wait_condition(lambda: self._compliant is not None, timeout=timedelta(days=21))
        except TimeoutError:
            self._compliant = False
        if self._compliant:
            await workflow.execute_activity(settle, args=[lc, hold_id], **opts)
            return "SETTLED"
        await workflow.execute_activity(release_funds, args=[lc, hold_id], **opts)
        return "REFUSED"


# ── Démo ────────────────────────────────────────────────────────────────────────────────────
def _setup_accounts() -> dict:
    treasury, importer, escrow, exporter = (tb.id() for _ in range(4))
    with tb.ClientSync(cluster_id=0, replica_addresses=TB_ADDRESS) as client:
        _check(client.create_accounts([
            tb.Account(id=treasury, ledger=LEDGER_EUR, code=100),
            tb.Account(id=importer, ledger=LEDGER_EUR, code=100,
                       flags=tb.AccountFlags.DEBITS_MUST_NOT_EXCEED_CREDITS),
            tb.Account(id=escrow, ledger=LEDGER_EUR, code=100),
            tb.Account(id=exporter, ledger=LEDGER_EUR, code=100),
        ]), "création des comptes")
        _check(client.create_transfers([tb.Transfer(
            id=tb.id(), debit_account_id=treasury, credit_account_id=importer,
            amount=1_000_000, ledger=LEDGER_EUR, code=300)]), "alimentation")
    return {"importer": str(importer), "escrow": str(escrow), "exporter": str(exporter), "amount": 500_000}


def _balance(account_id: str) -> tuple[int, int, int]:
    with tb.ClientSync(cluster_id=0, replica_addresses=TB_ADDRESS) as client:
        a = client.lookup_accounts([int(account_id)])[0]
        return a.credits_posted, a.debits_posted, a.debits_pending


async def main(compliant: bool) -> None:
    lc = _setup_accounts()
    client = await Client.connect(TEMPORAL_ADDRESS, namespace=NAMESPACE)
    async with Worker(client, task_queue=TASK_QUEUE, workflows=[LetterOfCreditLite],
                      activities=[reserve_funds, settle, release_funds],
                      activity_executor=ThreadPoolExecutor(4)):
        handle = await client.start_workflow(
            LetterOfCreditLite.run, lc, id=f"lc-{uuid.uuid4().hex[:8]}", task_queue=TASK_QUEUE)
        print(f"workflow démarré : {handle.id} (UI : http://127.0.0.1:8233/namespaces/{NAMESPACE}/workflows/{handle.id})")

        await asyncio.sleep(2)  # laisse le blocage se faire, puis présente les documents
        credits, debits, pending = _balance(lc["importer"])
        print(f"après émission  : bloqué={pending / 100:.2f} EUR, disponible={(credits - debits - pending) / 100:.2f} EUR")
        assert pending == lc["amount"], "le blocage de provision devrait être actif"

        await handle.signal(LetterOfCreditLite.documents_presented, compliant)
        result = await handle.result()

    credits, debits, pending = _balance(lc["importer"])
    exporter_credits, _, _ = _balance(lc["exporter"])
    print(f"résultat        : {result} — importateur disponible={(credits - debits) / 100:.2f} EUR, "
          f"exportateur reçu={exporter_credits / 100:.2f} EUR")
    if compliant:
        assert result == "SETTLED" and exporter_credits == lc["amount"] and pending == 0
    else:
        assert result == "REFUSED" and exporter_credits == 0 and pending == 0 and debits == 0
    print("OK")


if __name__ == "__main__":
    mode = (sys.argv[1] if len(sys.argv) > 1 else "conforme").lower()
    if mode not in ("conforme", "non-conforme"):
        sys.exit("usage : lc_workflow_demo.py [conforme|non-conforme]")
    asyncio.run(main(mode == "conforme"))
