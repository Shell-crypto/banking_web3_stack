"""Test de charge Locust (utilisateurs simulés) : décisions de paiement d'OPA.

    locust -f scripts/testdata/locustfile.py --headless -u 20 -r 10 -t 10s --host http://127.0.0.1:18181

Chaque utilisateur alterne une opération conforme et une tentative d'auto-validation, qui doit être refusée.
"""
from locust import HttpUser, between, task

OK = {"operation_id": "op-locust", "maker": "alice", "checker": "bob", "checker_roles": ["checker"],
      "amount": 1000, "currency": "EUR"}
SELF_APPROVED = {**OK, "checker": "alice"}


class Treasurer(HttpUser):
    wait_time = between(0.01, 0.05)

    def decide(self, payload: dict, expected: bool, name: str) -> None:
        with self.client.post("/v1/data/avangard/payments/allow", json={"input": payload},
                              name=name, catch_response=True) as r:
            if r.status_code != 200 or r.json().get("result") is not expected:
                r.failure(f"décision inattendue : {r.text[:80]}")

    @task(3)
    def paiement_conforme(self) -> None:
        self.decide(OK, True, "paiement conforme")

    @task(1)
    def auto_validation_refusee(self) -> None:
        self.decide(SELF_APPROVED, False, "auto-validation")
