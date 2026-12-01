#!/usr/bin/env python3
"""FAUX Fineract en mémoire, pour tester la logique du moteur de lettres de crédit sans l'image réelle.

Ce n'est PAS Fineract : il reproduit seulement le sous-ensemble d'API utilisé par fineract_client.py
(comptes, blocage/libération, retrait, dépôt, identifiants externes). Il sert à déboguer le workflow
(saga, rejeu, compensation) ; la validation finale se fait contre le vrai Fineract.

Usage : python fake_fineract.py [port]   puis   FINERACT_URL=http://127.0.0.1:18480/fineract-provider/api/v1
"""
from __future__ import annotations

import json
import re
import sys
import threading
from decimal import Decimal
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
from urllib.parse import parse_qs, urlparse

PREFIX = "/fineract-provider/api/v1"
LOCK = threading.Lock()
DB = {"seq": 100, "clients": {}, "accounts": {}, "products": {}, "currencies": ["EUR"]}


def nid() -> int:
    DB["seq"] += 1
    return DB["seq"]


def error(code: int, message: str, key: str = "validation.msg.error"):
    return code, {"developerMessage": message, "userMessageGlobalisationCode": key,
                  "errors": [{"defaultUserMessage": message, "userMessageGlobalisationCode": key}]}


def balances(acc: dict) -> tuple[Decimal, Decimal]:
    bal = sum((Decimal(t["amount"]) * (1 if t["type"] == "deposit" else -1) for t in acc["tx"].values()
               if t["type"] in ("deposit", "withdrawal")), Decimal(0))
    hold = sum((Decimal(t["amount"]) for t in acc["tx"].values() if t["type"] == "hold" and not t.get("released")), Decimal(0))
    return bal, hold


def render(acc: dict) -> dict:
    bal, hold = balances(acc)
    return {"id": acc["id"], "clientName": acc["client_name"], "status": {"active": True},
            "currency": {"code": "EUR"}, "externalId": acc["external_id"],
            "summary": {"accountBalance": float(bal), "availableBalance": float(bal - hold),
                        "totalSavingsAmountOnHold": float(hold)}}


def handle(method: str, path: str, query: dict, body: dict):
    p = path[len(PREFIX):]
    cmd = (query.get("command") or [None])[0]
    with LOCK:
        if p == "/currencies":
            if method == "PUT":
                DB["currencies"] = body["currencies"]
                return 200, {}
            return 200, {"selectedCurrencyOptions": [{"code": c} for c in DB["currencies"]]}
        if p == "/savingsproducts":
            if method == "POST":
                pid = nid(); DB["products"][pid] = body["name"]; return 200, {"resourceId": pid}
            return 200, [{"id": i, "name": n} for i, n in DB["products"].items()]
        m = re.fullmatch(r"/clients/external-id/(.+)", p)
        if m:
            c = next((c for c in DB["clients"].values() if c["external_id"] == m[1]), None)
            return (200, {"id": c["id"]}) if c else error(404, "client not found", "error.msg.client.id.invalid")
        if p == "/clients" and method == "POST":
            cid = nid(); DB["clients"][cid] = {"id": cid, "external_id": body["externalId"], "name": body["fullname"]}
            return 200, {"clientId": cid}
        m = re.fullmatch(r"/savingsaccounts/external-id/(.+)", p)
        if m:
            a = next((a for a in DB["accounts"].values() if a["external_id"] == m[1]), None)
            return (200, render(a)) if a else error(404, "account not found", "error.msg.savingsaccount.id.invalid")
        if p == "/savingsaccounts" and method == "POST":
            sid = nid(); client = DB["clients"][body["clientId"]]
            DB["accounts"][sid] = {"id": sid, "client_name": client["name"], "external_id": body["externalId"], "tx": {}}
            return 200, {"savingsId": sid}
        m = re.fullmatch(r"/savingsaccounts/(\d+)", p)
        if m:
            acc = DB["accounts"].get(int(m[1]))
            if not acc:
                return error(404, "account not found", "error.msg.savingsaccount.id.invalid")
            return (200, render(acc)) if method == "GET" else (200, {"savingsId": acc["id"]})
        m = re.fullmatch(r"/savingsaccounts/(\d+)/transactions(?:/(external-id/)?([^/]+))?", p)
        if m:
            acc = DB["accounts"].get(int(m[1]))
            if not acc:
                return error(404, "account not found")
            if m[3] is None and method == "POST":
                amount = Decimal(str(body["transactionAmount"]))
                ext = body.get("externalId")
                if ext and any(t.get("external_id") == ext for t in acc["tx"].values()):
                    return error(403, "externalId already exists", "error.msg.transaction.external.id.exists")
                bal, hold = balances(acc)
                kind = {"deposit": "deposit", "withdrawal": "withdrawal", "holdAmount": "hold"}[cmd]
                if kind in ("withdrawal", "hold") and amount > bal - hold:
                    return error(403, "insufficient balance", "error.msg.savingsaccount.transaction.insufficient.account.balance")
                tid = nid()
                acc["tx"][tid] = {"id": tid, "type": kind, "amount": str(amount), "external_id": ext}
                return 200, {"resourceId": tid, "savingsId": acc["id"]}
            if m[3] is not None and method == "GET":
                if m[2]:
                    t = next((t for t in acc["tx"].values() if t.get("external_id") == m[3]), None)
                else:
                    t = acc["tx"].get(int(m[3]))
                if not t:
                    return error(404, "transaction not found", "error.msg.savingsaccount.transaction.id.invalid")
                return 200, {"id": t["id"], "amount": float(Decimal(t["amount"])), "reversed": False,
                             "releaseIdOfHoldAmountTransaction": 1 if t.get("released") else None}
            if m[3] is not None and method == "POST" and cmd == "releaseAmount":
                t = acc["tx"].get(int(m[3]))
                if not t or t["type"] != "hold" or t.get("released"):
                    return error(403, "Transaction amount is not on hold", "validation.msg.amount.is.not.on.hold")
                t["released"] = True
                return 200, {"resourceId": t["id"]}
    return error(404, f"route inconnue {method} {p}")


class Handler(BaseHTTPRequestHandler):
    def _serve(self, method: str):
        url = urlparse(self.path)
        if url.path == "/fineract-provider/actuator/health":
            return self._send(200, {"status": "UP"})
        n = int(self.headers.get("Content-Length") or 0)
        body = json.loads(self.rfile.read(n)) if n else {}
        code, payload = handle(method, url.path, parse_qs(url.query), body)
        self._send(code, payload)

    def _send(self, code: int, payload):
        raw = json.dumps(payload).encode()
        self.send_response(code)
        self.send_header("Content-Type", "application/json")
        self.send_header("Content-Length", str(len(raw)))
        self.end_headers()
        self.wfile.write(raw)

    do_GET = lambda self: self._serve("GET")
    do_POST = lambda self: self._serve("POST")
    do_PUT = lambda self: self._serve("PUT")

    def log_message(self, *args):
        pass


if __name__ == "__main__":
    port = int(sys.argv[1]) if len(sys.argv) > 1 else 18480
    print(f"faux Fineract sur http://127.0.0.1:{port}{PREFIX}", flush=True)
    ThreadingHTTPServer(("127.0.0.1", port), Handler).serve_forever()
