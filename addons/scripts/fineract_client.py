"""Client REST minimal pour Apache Fineract (bibliothèque standard uniquement).

Couvre ce dont le moteur de lettres de crédit a besoin : comptes d'épargne, blocage et libération
de fonds, retraits et dépôts idempotents (par numéro de reçu).

Configuration par variables d'environnement :
  FINERACT_URL       http://127.0.0.1:8480/fineract-provider/api/v1
  FINERACT_TENANT    default
  FINERACT_USER      mifos           (compte de démonstration livré avec Fineract)
  FINERACT_PASSWORD  password        (idem ; à changer avant tout usage hors développement)
  FINERACT_PAYMENT_TYPE_ID  1        (« Money Transfer », type de paiement exigé sur les dépôts et retraits)
"""
from __future__ import annotations

import base64
import datetime as dt
import json
import os
import urllib.error
import urllib.parse
import urllib.request
from decimal import Decimal
from typing import Any

DATE_FORMAT = "yyyy-MM-dd"
LOCALE = "en"


class FineractError(Exception):
    """Erreur renvoyée par Fineract (ou injoignable : status 0)."""

    def __init__(self, status: int, message: str, codes: list[str] | None = None, body: Any = None):
        super().__init__(f"HTTP {status} : {message}")
        self.status = status
        self.message = message
        self.codes = codes or []
        self.body = body

    @property
    def retryable(self) -> bool:
        """Erreurs transitoires (réseau, 5xx, 408, 429) ; les 4xx métier ne se rejouent pas."""
        return self.status == 0 or self.status >= 500 or self.status in (408, 429)

    @property
    def not_found(self) -> bool:
        return self.status == 404


def today() -> str:
    return dt.date.today().isoformat()


class Fineract:
    def __init__(self, base_url: str | None = None, tenant: str | None = None,
                 user: str | None = None, password: str | None = None, timeout: float = 30.0):
        self.base_url = (base_url or os.environ.get(
            "FINERACT_URL", "http://127.0.0.1:8480/fineract-provider/api/v1")).rstrip("/")
        self.tenant = tenant or os.environ.get("FINERACT_TENANT", "default")
        user = user or os.environ.get("FINERACT_USER", "mifos")
        password = password or os.environ.get("FINERACT_PASSWORD", "password")
        self._auth = "Basic " + base64.b64encode(f"{user}:{password}".encode()).decode()
        self.timeout = timeout
        self.payment_type_id = int(os.environ.get("FINERACT_PAYMENT_TYPE_ID", "1"))  # 1 = « Money Transfer »

    # ── HTTP ────────────────────────────────────────────────────────────────────────────────
    def request(self, method: str, path: str, body: dict | None = None, params: dict | None = None) -> Any:
        url = self.base_url + path
        if params:
            url += "?" + urllib.parse.urlencode(params)
        data = json.dumps(body).encode() if body is not None else None
        req = urllib.request.Request(url, data=data, method=method, headers={
            "Authorization": self._auth,
            "Fineract-Platform-TenantId": self.tenant,
            "Content-Type": "application/json",
            "Accept": "application/json",
        })
        try:
            with urllib.request.urlopen(req, timeout=self.timeout) as resp:
                raw = resp.read()
                return json.loads(raw) if raw else {}
        except urllib.error.HTTPError as e:
            raw = e.read()
            try:
                payload = json.loads(raw)
            except ValueError:
                payload = {"developerMessage": raw.decode(errors="replace")[:300]}
            errors = payload.get("errors") or []
            codes = [x.get("userMessageGlobalisationCode", "") for x in errors if isinstance(x, dict)]
            codes.append(payload.get("userMessageGlobalisationCode", ""))
            msg = (errors[0].get("defaultUserMessage") if errors and isinstance(errors[0], dict) else None) \
                or payload.get("defaultUserMessage") or payload.get("developerMessage") or e.reason
            raise FineractError(e.code, str(msg), [c for c in codes if c], payload) from None
        except (urllib.error.URLError, TimeoutError, ConnectionError) as e:
            raise FineractError(0, f"Fineract injoignable : {e}") from None

    def get(self, path: str, **params) -> Any:
        return self.request("GET", path, params=params or None)

    def post(self, path: str, body: dict | None = None, **params) -> Any:
        return self.request("POST", path, body or {}, params or None)

    def put(self, path: str, body: dict) -> Any:
        return self.request("PUT", path, body)

    @staticmethod
    def _dated(body: dict) -> dict:
        return {"dateFormat": DATE_FORMAT, "locale": LOCALE, **body}

    # ── Santé et paramétrage ────────────────────────────────────────────────────────────────
    def health(self) -> bool:
        try:
            root = self.base_url.rsplit("/api/", 1)[0]
            with urllib.request.urlopen(root + "/actuator/health", timeout=5) as r:
                return json.loads(r.read()).get("status") == "UP"
        except (OSError, ValueError):
            return False

    def ensure_currency(self, code: str) -> None:
        selected = [c["code"] for c in self.get("/currencies").get("selectedCurrencyOptions", [])]
        if code not in selected:
            self.put("/currencies", {"currencies": selected + [code]})

    # ── Produits, clients, comptes ──────────────────────────────────────────────────────────
    def find_savings_product(self, name: str) -> int | None:
        for p in self.get("/savingsproducts"):
            if p.get("name") == name:
                return p["id"]
        return None

    def create_savings_product(self, name: str, short_name: str, currency: str) -> int:
        # Un produit n'a pas de date : `locale` seul (« dateFormat » est refusé par Fineract).
        return self.post("/savingsproducts", {
            "locale": LOCALE,
            "name": name, "shortName": short_name, "description": "Compte courant (moteur de lettres de credit)",
            "currencyCode": currency, "digitsAfterDecimal": 2, "inMultiplesOf": 0,
            "nominalAnnualInterestRate": 0, "interestCompoundingPeriodType": 1,
            "interestPostingPeriodType": 4, "interestCalculationType": 1,
            "interestCalculationDaysInYearType": 365, "accountingRule": 1,
        })["resourceId"]

    def find_client_by_external_id(self, external_id: str) -> int | None:
        try:
            return self.get(f"/clients/external-id/{urllib.parse.quote(external_id)}")["id"]
        except FineractError as e:
            if e.not_found:
                return None
            raise

    def create_client(self, full_name: str, external_id: str, office_id: int = 1) -> int:
        return self.post("/clients", self._dated({
            "officeId": office_id, "legalFormId": 2, "fullname": full_name, "externalId": external_id,
            "active": True, "activationDate": today(), "submittedOnDate": today(),
        }))["clientId"]

    def find_savings_by_external_id(self, external_id: str) -> int | None:
        try:
            return self.get(f"/savingsaccounts/external-id/{urllib.parse.quote(external_id)}")["id"]
        except FineractError as e:
            if e.not_found:
                return None
            raise

    def open_savings_account(self, client_id: int, product_id: int, external_id: str) -> int:
        sid = self.post("/savingsaccounts", self._dated({
            "clientId": client_id, "productId": product_id, "externalId": external_id,
            "submittedOnDate": today(),
        }))["savingsId"]
        self.post(f"/savingsaccounts/{sid}", self._dated({"approvedOnDate": today()}), command="approve")
        self.post(f"/savingsaccounts/{sid}", self._dated({"activatedOnDate": today()}), command="activate")
        return sid

    def account(self, savings_id: int) -> dict:
        return self.get(f"/savingsaccounts/{savings_id}")

    def balances(self, savings_id: int) -> dict[str, Decimal]:
        """Solde comptable, fonds bloqués et solde disponible.

        Fineract 1.12 n'expose pas le montant bloqué dans le résumé : il se déduit de l'écart entre
        le solde comptable et le solde disponible (compte sans découvert autorisé).
        """
        s = self.account(savings_id).get("summary", {})
        balance = Decimal(str(s.get("accountBalance", 0)))
        available = Decimal(str(s.get("availableBalance", balance)))
        return {"balance": balance, "on_hold": max(balance - available, Decimal(0)), "available": available}

    # ── Mouvements ──────────────────────────────────────────────────────────────────────────
    # Fineract 1.12 refuse « externalId » sur les dépôts, retraits et blocages, et exige un type de paiement.
    # La clé de rejeu d'un dépôt ou d'un retrait est donc le numéro de reçu (« receiptNumber », 50 caractères
    # au plus) ; celle d'un blocage est son motif (« reasonForBlock »), lisible tant que le blocage est actif.
    def transactions(self, savings_id: int) -> list[dict]:
        return self.get(f"/savingsaccounts/{savings_id}", associations="transactions").get("transactions", [])

    def find_by_receipt(self, savings_id: int, receipt: str) -> dict | None:
        for t in self.transactions(savings_id):
            if (t.get("paymentDetailData") or {}).get("receiptNumber") == receipt and not t.get("reversed"):
                return t
        return None

    def find_active_hold(self, savings_id: int, reason: str) -> dict | None:
        for t in self.transactions(savings_id):
            if (t.get("transactionType", {}).get("value") == "Amount on hold" and t.get("reasonForBlock") == reason
                    and not t.get("releaseTransactionId") and not t.get("reversed")):
                return t
        return None

    def _movement(self, command: str, savings_id: int, amount: Decimal | str, receipt: str) -> int:
        assert len(receipt) <= 50, "numéro de reçu limité à 50 caractères"
        done = self.find_by_receipt(savings_id, receipt)
        if done:
            return done["id"]
        return self.post(f"/savingsaccounts/{savings_id}/transactions", self._dated({
            "transactionDate": today(), "transactionAmount": str(amount),
            "paymentTypeId": self.payment_type_id, "receiptNumber": receipt,
        }), command=command)["resourceId"]

    def deposit(self, savings_id: int, amount: Decimal | str, receipt: str) -> int:
        """Dépôt idempotent : rejouer le même numéro de reçu ne crédite pas deux fois."""
        return self._movement("deposit", savings_id, amount, receipt)

    def withdraw(self, savings_id: int, amount: Decimal | str, receipt: str) -> int:
        """Retrait idempotent, même principe."""
        return self._movement("withdrawal", savings_id, amount, receipt)

    def hold(self, savings_id: int, amount: Decimal | str, reason: str) -> int:
        """Bloque des fonds (provision). Rejouer le même motif renvoie le blocage actif au lieu d'en créer un second."""
        reason = reason[:100]
        done = self.find_active_hold(savings_id, reason)
        if done:
            return done["id"]
        return self.post(f"/savingsaccounts/{savings_id}/transactions", self._dated({
            "transactionDate": today(), "transactionAmount": str(amount),
            "reasonForBlock": reason, "lienAllowed": False,
        }), command="holdAmount")["resourceId"]

    def release(self, savings_id: int, hold_transaction_id: int) -> None:
        """Libère un blocage ; sans effet s'il l'est déjà."""
        tx = self.get(f"/savingsaccounts/{savings_id}/transactions/{hold_transaction_id}")
        if tx.get("releaseTransactionId"):
            return
        try:
            self.post(f"/savingsaccounts/{savings_id}/transactions/{hold_transaction_id}",
                      self._dated({"transactionDate": today()}), command="releaseAmount")
        except FineractError as e:
            if not any("is.not.on.hold" in c for c in e.codes):
                raise
