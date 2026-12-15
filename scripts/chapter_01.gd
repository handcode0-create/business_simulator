extends RefCounted
class_name Chapter01

const AMBITIONS := {
	"ecosystem": {
		"title": "THE FINANCIAL ECOSYSTEM",
		"description": "Centraliser paiements, dépenses, factures et revenus dans une plateforme financière complète.",
		"orientation": "Plateforme financière intégrée"
	},
	"billing": {
		"title": "THE BILLING REVOLUTION",
		"description": "Simplifier la création, l'envoi et le suivi des factures pour les indépendants et petites entreprises.",
		"orientation": "Facturation et suivi des paiements"
	},
	"intelligence": {
		"title": "THE INTELLIGENCE ENGINE",
		"description": "Transformer les données financières en analyses, prévisions et alertes compréhensibles.",
		"orientation": "Intelligence et analyse financière"
	}
}

const SECONDARY_CHOICES := {
	"ecosystem": [
		{"id": "essentials_first", "label": "Développer d'abord les fonctions essentielles", "strategy": "Développement progressif"},
		{"id": "full_architecture", "label": "Concevoir toute l'architecture dès maintenant", "strategy": "Architecture complète"},
		{"id": "tech_partner", "label": "Rechercher un partenaire technologique", "strategy": "Partenariat technologique"}
	],
	"billing": [
		{"id": "freelancers", "label": "Travailleurs indépendants", "target": "Indépendants"},
		{"id": "small_businesses", "label": "Petites entreprises commerciales", "target": "Petites entreprises"},
		{"id": "agencies", "label": "Agences et prestataires de services", "target": "Agences et prestataires"}
	],
	"intelligence": [
		{"id": "cashflow_forecast", "label": "Prévisions de trésorerie", "strategy": "Prévision de trésorerie"},
		{"id": "expense_analysis", "label": "Analyse automatique des dépenses", "strategy": "Analyse des dépenses"},
		{"id": "risk_detection", "label": "Détection des risques financiers", "strategy": "Détection des risques"}
	]
}

const ELIAS_PROPOSALS := [
	{"id": "cofounder", "label": "Cofondateur, CTO et participation au capital", "trust": 12, "engagement": "cofounder", "equity": 20.0},
	{"id": "employee", "label": "Salarié avec rémunération mensuelle", "trust": -3, "engagement": "employee", "equity": 0.0},
	{"id": "hybrid", "label": "Rémunération réduite et capital progressif", "trust": 8, "engagement": "hybrid", "equity": 10.0},
	{"id": "contractor", "label": "Prestataire indépendant pour le prototype", "trust": -8, "engagement": "contractor", "equity": 0.0}
]

const FINEXA_REACTIONS := [
	{"id": "determination", "label": "Nous n'avons pas besoin d'être plus grands. Nous devons être meilleurs.", "profile": "déterminé"},
	{"id": "fundraising", "label": "On va devoir trouver des investisseurs rapidement.", "profile": "ambitieux"},
	{"id": "focus", "label": "Concentrons-nous d'abord sur notre produit.", "profile": "prudent"}
]

static func ambition_options() -> Array:
	var result: Array = []
	for key in AMBITIONS:
		result.append({"id": key, "label": AMBITIONS[key]["title"], "description": AMBITIONS[key]["description"]})
	return result

static func secondary_options(ambition: String) -> Array:
	return SECONDARY_CHOICES.get(ambition, [])

static func proposal_options() -> Array:
	return ELIAS_PROPOSALS

static func finexa_options() -> Array:
	return FINEXA_REACTIONS
