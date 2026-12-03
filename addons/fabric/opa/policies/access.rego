# Cloisonnement des domaines : qui peut appeler quel service.
# Règle d'architecture : aucun composant marketing ou CRM n'accède au grand livre financier.
package avangard.access

grants := {
	"treasury": {"ledger", "core-banking", "payments", "reporting"},
	"lc-engine": {"ledger", "core-banking", "payments"},
	"marketing": {"crm", "marketing", "analytics"},
	"support": {"crm", "helpdesk"},
	"auditor": {"reporting"},
}

financial_services := {"ledger", "core-banking", "payments"}

default allow := false

allow if {
	granted
	count(deny) == 0
}

granted if {
	some role in input.roles
	input.service in grants[role]
}

# Refus explicite, prioritaire même si un futur rôle reçoit trop de droits par erreur.
deny contains "les services financiers sont réservés aux rôles treasury et lc-engine" if {
	input.service in financial_services
	not has_financial_role
}

has_financial_role if {
	some role in input.roles
	role in {"treasury", "lc-engine"}
}
