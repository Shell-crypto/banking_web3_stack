package avangard.policy_test

import data.avangard.access
import data.avangard.payments

ok_payment := {
	"operation_id": "op-1",
	"maker": "alice",
	"checker": "bob",
	"checker_roles": ["checker"],
	"amount": 1000,
	"currency": "EUR",
}

test_payment_ok if payments.allow with input as ok_payment

test_four_eyes_refuses_self_approval if {
	not payments.allow with input as object.union(ok_payment, {"checker": "alice"})
}

test_checker_role_required if {
	not payments.allow with input as object.union(ok_payment, {"checker_roles": []})
}

test_above_limit_needs_treasury if {
	big := object.union(ok_payment, {"amount": 60000})
	not payments.allow with input as big
	payments.allow with input as object.union(big, {"checker_roles": ["checker", "treasury"]})
}

test_unknown_currency_refused if {
	not payments.allow with input as object.union(ok_payment, {"currency": "XXX"})
}

test_missing_operation_id_refused if {
	not payments.allow with input as object.remove(ok_payment, ["operation_id"])
}

test_negative_amount_refused if {
	not payments.allow with input as object.union(ok_payment, {"amount": -5})
}

test_treasury_reaches_ledger if access.allow with input as {"roles": ["treasury"], "service": "ledger"}

test_lc_engine_reaches_core_banking if access.allow with input as {"roles": ["lc-engine"], "service": "core-banking"}

test_marketing_cannot_reach_ledger if {
	not access.allow with input as {"roles": ["marketing"], "service": "ledger"}
}

test_marketing_reaches_crm if access.allow with input as {"roles": ["marketing"], "service": "crm"}

test_support_cannot_reach_payments if {
	not access.allow with input as {"roles": ["support"], "service": "payments"}
}

test_auditor_reads_reporting_only if {
	access.allow with input as {"roles": ["auditor"], "service": "reporting"}
	not access.allow with input as {"roles": ["auditor"], "service": "ledger"}
}

# Un rôle trop généreux ne doit pas ouvrir le grand livre à un rôle non financier.
test_explicit_deny_wins if {
	some_role_with_ledger := {"roles": ["marketing", "support"], "service": "ledger"}
	not access.allow with input as some_role_with_ledger
	count(access.deny) > 0 with input as some_role_with_ledger
}
