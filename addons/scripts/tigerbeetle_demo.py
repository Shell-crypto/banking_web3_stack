#!/usr/bin/env python3
"""Démo TigerBeetle : blocage de provision pour une lettre de crédit (transferts en deux phases).

Scénario (EUR, montants en centimes, ledger 1) :
  1. la trésorerie crédite l'importateur de 10 000,00 EUR ;
  2. ouverture de la LC : 5 000,00 EUR sont *bloqués* (transfert « pending ») vers le séquestre ;
  3. une seconde LC de 6 000,00 EUR est refusée : le solde disponible n'y suffit pas ;
  4. documents conformes : le blocage est *confirmé* (post_pending), puis le séquestre paie l'exportateur.

Usage : TIGERBEETLE_ADDRESS=127.0.0.1:3000 python tigerbeetle_demo.py
"""
import os
import sys

import tigerbeetle as tb

ADDRESS = os.environ.get("TIGERBEETLE_ADDRESS", "127.0.0.1:3000")
LEDGER_EUR = 1
CODE_ACCOUNT = 100
CODE_LC_HOLD = 200
CODE_LC_SETTLE = 201
CODE_FUNDING = 300


def fail(msg: str) -> None:
    print(f"ECHEC : {msg}", file=sys.stderr)
    sys.exit(1)


def only_failures(results):
    """Normalise le retour des clients (liste d'erreurs ou liste de statuts par événement)."""
    out = []
    for r in results:
        status = getattr(r, "status", None)
        if status is None:
            status = getattr(r, "result", None)
        name = getattr(status, "name", str(status))
        if name not in ("CREATED", "OK"):
            out.append(name)
    return out


def balances(client, ids):
    accounts = {a.id: a for a in client.lookup_accounts(ids)}
    return {i: (accounts[i].credits_posted, accounts[i].debits_posted, accounts[i].debits_pending) for i in ids}


def main() -> None:
    with tb.ClientSync(cluster_id=0, replica_addresses=ADDRESS) as client:
        treasury, importer, escrow, exporter = (tb.id() for _ in range(4))

        res = client.create_accounts(
            [
                tb.Account(id=treasury, ledger=LEDGER_EUR, code=CODE_ACCOUNT),
                tb.Account(
                    id=importer,
                    ledger=LEDGER_EUR,
                    code=CODE_ACCOUNT,
                    flags=tb.AccountFlags.DEBITS_MUST_NOT_EXCEED_CREDITS,
                ),
                tb.Account(id=escrow, ledger=LEDGER_EUR, code=CODE_ACCOUNT),
                tb.Account(id=exporter, ledger=LEDGER_EUR, code=CODE_ACCOUNT),
            ]
        )
        if only_failures(res):
            fail(f"création des comptes : {only_failures(res)}")

        # 1. Alimentation de l'importateur
        res = client.create_transfers(
            [tb.Transfer(id=tb.id(), debit_account_id=treasury, credit_account_id=importer,
                         amount=1_000_000, ledger=LEDGER_EUR, code=CODE_FUNDING)]
        )
        if only_failures(res):
            fail(f"alimentation : {only_failures(res)}")

        # 2. Ouverture de la LC : blocage de 5 000,00 EUR (expire seul après 1 h si non confirmé)
        hold_id = tb.id()
        res = client.create_transfers(
            [tb.Transfer(id=hold_id, debit_account_id=importer, credit_account_id=escrow,
                         amount=500_000, timeout=3600, ledger=LEDGER_EUR, code=CODE_LC_HOLD,
                         flags=tb.TransferFlags.PENDING)]
        )
        if only_failures(res):
            fail(f"blocage de provision : {only_failures(res)}")
        credits, debits, pending = balances(client, [importer])[importer]
        assert (credits, debits, pending) == (1_000_000, 0, 500_000), (credits, debits, pending)
        print(f"LC ouverte      : importateur crédit={credits/100:.2f} bloqué={pending/100:.2f} EUR")

        # 3. Une 2e LC de 6 000,00 EUR dépasse le disponible (10 000 − 5 000 bloqués) : refus attendu
        res = client.create_transfers(
            [tb.Transfer(id=tb.id(), debit_account_id=importer, credit_account_id=escrow,
                         amount=600_000, timeout=3600, ledger=LEDGER_EUR, code=CODE_LC_HOLD,
                         flags=tb.TransferFlags.PENDING)]
        )
        refused = only_failures(res)
        if not refused or "EXCEEDS_CREDITS" not in refused[0]:
            fail(f"le dépassement aurait dû être refusé, reçu : {refused}")
        print(f"2e LC refusée   : {refused[0]}")

        # 4. Documents conformes : confirmation du blocage puis paiement de l'exportateur
        res = client.create_transfers(
            [tb.Transfer(id=tb.id(), pending_id=hold_id, debit_account_id=importer, credit_account_id=escrow,
                         amount=500_000, ledger=LEDGER_EUR, code=CODE_LC_HOLD,
                         flags=tb.TransferFlags.POST_PENDING_TRANSFER)]
        )
        if only_failures(res):
            fail(f"confirmation du blocage : {only_failures(res)}")
        res = client.create_transfers(
            [tb.Transfer(id=tb.id(), debit_account_id=escrow, credit_account_id=exporter,
                         amount=500_000, ledger=LEDGER_EUR, code=CODE_LC_SETTLE)]
        )
        if only_failures(res):
            fail(f"paiement de l'exportateur : {only_failures(res)}")

        final = balances(client, [importer, escrow, exporter])
        imp_c, imp_d, imp_p = final[importer]
        exp_c, _, _ = final[exporter]
        assert (imp_c, imp_d, imp_p) == (1_000_000, 500_000, 0), final[importer]
        assert exp_c == 500_000, final[exporter]
        print(f"LC réglée       : importateur dispo={(imp_c - imp_d)/100:.2f} EUR, exportateur reçu={exp_c/100:.2f} EUR")
        print("OK")


if __name__ == "__main__":
    main()
