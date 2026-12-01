#!/usr/bin/env python3
"""Vérifie que chaque activité du moteur LC peut être rejouée sans double effet (cas d'un nouvel essai Temporal).

Nécessite TigerBeetle et un Fineract (réel ou tests/fake_fineract.py) : variables FINERACT_URL, TIGERBEETLE_ADDRESS.
Usage : .venv/bin/python scripts/tests/test_lc_idempotence.py
"""
from __future__ import annotations

import datetime as dt
import sys
from decimal import Decimal
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent))

import lc_activities as act  # noqa: E402
from fineract_bootstrap import ensure_demo_data, ensure_minimum_balance  # noqa: E402
from fineract_client import Fineract  # noqa: E402


def check(cond: bool, msg: str) -> None:
    if not cond:
        sys.exit(f"ECHEC : {msg}")
    print(f"  ok  {msg}")


def main() -> None:
    fc = Fineract()
    accounts = ensure_demo_data(fc)["accounts"]
    imp, exp = accounts["importer"]["savings_id"], accounts["exporter"]["savings_id"]
    ensure_minimum_balance(fc, imp, Decimal("2000.00"), "idem")
    req = {"reference": f"ID{dt.datetime.now():%y%m%d%H%M%S}", "applicant_account": imp, "beneficiary_account": exp,
           "amount": "1500.00", "currency": "EUR", "max_wait_days": 1}
    before_imp, before_exp = fc.balances(imp), fc.balances(exp)
    print(f"référence {req['reference']}")

    hold1, hold2 = act.fineract_hold(req), act.fineract_hold(req)
    check(hold1 == hold2, "blocage Fineract rejoué : même transaction")
    check(fc.balances(imp)["on_hold"] - before_imp["on_hold"] == Decimal("1500.00"), "un seul blocage de 1500")

    act.tb_commit(req); act.tb_commit(req)
    check(True, "engagement TigerBeetle rejoué sans erreur")

    act.fineract_pay(req, hold1); act.fineract_pay(req, hold1)
    after_imp, after_exp = fc.balances(imp), fc.balances(exp)
    check(before_imp["balance"] - after_imp["balance"] == Decimal("1500.00"), "donneur d'ordre débité une seule fois")
    check(after_exp["balance"] - before_exp["balance"] == Decimal("1500.00"), "bénéficiaire crédité une seule fois")
    check(after_imp["on_hold"] == before_imp["on_hold"], "blocage levé après règlement rejoué")

    act.tb_settle(req); act.tb_settle(req)
    check(True, "règlement TigerBeetle rejoué sans erreur")
    check(act.reconcile(req, True)["reconciled"], "rapprochement Fineract / TigerBeetle")
    print("OK")


if __name__ == "__main__":
    main()
