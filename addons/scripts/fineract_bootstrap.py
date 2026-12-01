#!/usr/bin/env python3
"""Prépare Fineract pour le moteur de lettres de crédit (idempotent : rejouable sans doublon).

Crée la devise EUR, un produit « Compte courant EUR », deux clients (importateur, exportateur)
avec leur compte d'épargne actif, puis alimente l'importateur. Écrit les identifiants dans
data/fineract-demo.json (ignoré par git).
"""
from __future__ import annotations

import json
import sys
import time
from decimal import Decimal
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from fineract_client import Fineract  # noqa: E402

STATE_FILE = Path(__file__).resolve().parent.parent / "data" / "fineract-demo.json"
CURRENCY = "EUR"
PRODUCT_NAME = "Compte courant EUR"
PARTIES = {
    "importer": {"name": "IMPORTATEUR SARL", "external_id": "demo-importer", "opening": Decimal("10000.00")},
    "exporter": {"name": "EXPORTATEUR LTD", "external_id": "demo-exporter", "opening": Decimal("0")},
}


def wait_until_ready(fc: Fineract, timeout: int = 600) -> None:
    deadline = time.time() + timeout
    while not fc.health():
        if time.time() > deadline:
            raise SystemExit("Fineract ne répond pas (./stack.sh up corebanking, puis patienter quelques minutes)")
        time.sleep(5)


def ensure_demo_data(fc: Fineract) -> dict:
    wait_until_ready(fc)
    fc.ensure_currency(CURRENCY)
    product_id = fc.find_savings_product(PRODUCT_NAME) or fc.create_savings_product(PRODUCT_NAME, "CCEU", CURRENCY)

    state = {"currency": CURRENCY, "product_id": product_id, "accounts": {}}
    for role, p in PARTIES.items():
        client_id = fc.find_client_by_external_id(p["external_id"]) or fc.create_client(p["name"], p["external_id"])
        savings_id = (fc.find_savings_by_external_id(p["external_id"] + "-account")
                      or fc.open_savings_account(client_id, product_id, p["external_id"] + "-account"))
        if p["opening"] > 0:
            fc.deposit(savings_id, p["opening"], p["external_id"] + "-opening")
        state["accounts"][role] = {"client_id": client_id, "savings_id": savings_id, "name": p["name"]}

    STATE_FILE.parent.mkdir(parents=True, exist_ok=True)
    STATE_FILE.write_text(json.dumps(state, indent=2))
    return state


def load_state() -> dict | None:
    return json.loads(STATE_FILE.read_text()) if STATE_FILE.exists() else None


def ensure_minimum_balance(fc: Fineract, savings_id: int, minimum: Decimal, tag: str) -> None:
    """Complète le solde disponible jusqu'à `minimum` (pour rejouer les démos)."""
    available = fc.balances(savings_id)["available"]
    if available < minimum:
        fc.deposit(savings_id, minimum - available, f"topup-{tag}-{int(time.time())}")


def main() -> None:
    fc = Fineract()
    state = ensure_demo_data(fc)
    for role, a in state["accounts"].items():
        b = fc.balances(a["savings_id"])
        print(f"{role:9s} {a['name']:18s} client={a['client_id']} compte={a['savings_id']} "
              f"solde={b['balance']} bloqué={b['on_hold']} disponible={b['available']} {state['currency']}")
    print(f"état écrit dans {STATE_FILE}")


if __name__ == "__main__":
    main()
