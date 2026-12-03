# Politiques d'autorisation AVANGARD (laboratoire) — évaluées par Open Policy Agent.
#
#   POST /v1/data/avangard/payments/allow   {"input": {...}}
#   POST /v1/data/avangard/payments/deny    -> liste des motifs de refus
#   POST /v1/data/avangard/access/allow     {"input": {"roles": [...], "service": "..."}}
#
# Tests : opa test fabric/opa -v
package avangard.payments

# Plafond par devise au-delà duquel la trésorerie doit valider (valeurs de démonstration).
limits := {"EUR": 50000, "USD": 55000, "GBP": 45000}

default allow := false

# Un paiement n'est autorisé que si aucun motif de refus n'est levé.
allow if count(deny) == 0

# Principe des quatre yeux : le demandeur ne valide jamais sa propre opération.
deny contains "le demandeur ne peut pas valider sa propre opération" if {
	input.maker == input.checker
}

deny contains "l'approbateur doit avoir le rôle checker" if {
	not "checker" in input.checker_roles
}

deny contains "devise non prise en charge" if {
	not limits[input.currency]
}

deny contains "montant supérieur au plafond : validation de la trésorerie requise" if {
	input.amount > limits[input.currency]
	not "treasury" in input.checker_roles
}

deny contains "montant invalide" if {
	not input.amount > 0
}

# Identifiant d'opération obligatoire : base de l'idempotence côté grand livre.
deny contains "identifiant d'opération manquant" if {
	not input.operation_id
}
