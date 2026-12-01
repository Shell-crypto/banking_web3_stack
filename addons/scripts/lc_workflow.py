"""Workflow Temporal : cycle de vie d'une lettre de crédit, avec compensation (saga).

  VALIDATING ─> HOLDING_FUNDS ─> COMMITTING_LEDGER ─> ISSUING_MT700 ─> AWAITING_DOCUMENTS
                                                                         │
                                          conformes ─> SETTLING ─> SETTLED
                                          refusés   ─> RELEASING ─> REFUSED

Avant l'émission, tout échec déclenche les compensations (déblocage Fineract, annulation TigerBeetle) :
la LC se termine en REJECTED ou FAILED sans fonds bloqués. Une fois les documents jugés conformes,
le règlement est irrévocable : ses étapes sont rejouées sans limite jusqu'à réussite.

Le workflow ne fait aucune E/S : il décrit l'ordre des étapes, les activités (lc_activities.py) agissent.
"""
from __future__ import annotations

from datetime import timedelta

from temporalio import workflow
from temporalio.common import RetryPolicy
from temporalio.exceptions import ActivityError, ApplicationError

with workflow.unsafe.imports_passed_through():
    from lc_activities import (NON_RETRYABLE, fineract_hold, fineract_pay, fineract_release,
                               issue_mt700, reconcile, tb_commit, tb_settle, tb_void, validate_lc)

TASK_QUEUE = "lc-engine"

# Avant décision : quelques essais puis compensation.
BEFORE = dict(start_to_close_timeout=timedelta(seconds=60), retry_policy=RetryPolicy(
    initial_interval=timedelta(seconds=1), maximum_interval=timedelta(seconds=15), maximum_attempts=4,
    non_retryable_error_types=NON_RETRYABLE))
# Après décision : on ne renonce jamais (seules les erreurs métier arrêtent les essais).
FOREVER = dict(start_to_close_timeout=timedelta(seconds=60), retry_policy=RetryPolicy(
    initial_interval=timedelta(seconds=2), maximum_interval=timedelta(minutes=1),
    non_retryable_error_types=NON_RETRYABLE))


def _reason(err: ActivityError) -> str:
    cause = err.cause
    return cause.message if isinstance(cause, ApplicationError) else str(cause or err)


@workflow.defn
class LetterOfCredit:
    def __init__(self) -> None:
        self._compliant: bool | None = None
        self._state = "STARTED"

    @workflow.signal
    def documents_presented(self, compliant: bool) -> None:
        """Résultat de l'examen des documents par la banque."""
        self._compliant = compliant

    @workflow.query
    def state(self) -> str:
        return self._state

    @workflow.run
    async def run(self, req: dict) -> dict:
        result: dict = {"reference": req["reference"]}

        self._state = "VALIDATING"
        try:
            info = await workflow.execute_activity(validate_lc, req, **BEFORE)
        except ActivityError as e:
            self._state = "REJECTED"
            return {**result, "status": "REJECTED", "reason": _reason(e)}

        compensations: list[tuple] = []
        try:
            self._state = "HOLDING_FUNDS"
            hold_tx = await workflow.execute_activity(fineract_hold, req, **BEFORE)
            compensations.append((fineract_release, [req, hold_tx]))
            result["hold_transaction"] = hold_tx

            self._state = "COMMITTING_LEDGER"
            await workflow.execute_activity(tb_commit, req, **BEFORE)
            compensations.append((tb_void, [req]))

            self._state = "ISSUING_MT700"
            mt700 = await workflow.execute_activity(issue_mt700, args=[req, info], **BEFORE)
            result["mt700"] = mt700["swift"]
        except ActivityError as e:
            self._state = "COMPENSATING"
            for activity_fn, args in reversed(compensations):
                await workflow.execute_activity(activity_fn, args=args, **FOREVER)
            self._state = "FAILED"
            return {**result, "status": "FAILED", "reason": _reason(e)}

        self._state = "AWAITING_DOCUMENTS"
        try:
            await workflow.wait_condition(lambda: self._compliant is not None,
                                          timeout=timedelta(days=int(req.get("max_wait_days", 21))))
        except TimeoutError:
            self._compliant = False  # délai de présentation dépassé : la LC n'est pas utilisée
            result["note"] = "délai de présentation dépassé"

        if self._compliant:
            self._state = "SETTLING"
            await workflow.execute_activity(fineract_pay, args=[req, hold_tx], **FOREVER)
            await workflow.execute_activity(tb_settle, req, **FOREVER)
            status = "SETTLED"
        else:
            self._state = "RELEASING"
            await workflow.execute_activity(fineract_release, args=[req, hold_tx], **FOREVER)
            await workflow.execute_activity(tb_void, req, **FOREVER)
            status = "REFUSED"

        result["reconciliation"] = await workflow.execute_activity(
            reconcile, args=[req, status == "SETTLED"], **FOREVER)
        self._state = status
        return {**result, "status": status}
