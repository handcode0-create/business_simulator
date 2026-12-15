extends RefCounted
class_name RecruitmentCatalog

const CANDIDATES: Array[Dictionary] = [
	{
		"id": "lina_torres",
		"name": "LINA TORRES",
		"role": "Designer junior",
		"salary": 4000,
		"age": 22,
		"summary": "Jeune diplômée. J’ai des idées plein mes carnets.",
		"background": "Formation en design numérique. Portfolio personnel et premiers projets d’interface.",
		"speed": 4,
		"quality": 2,
		"experience": 1,
		"strength": "Créativité et énergie",
		"risk": "A besoin d'encadrement et de retours réguliers.",
		"portrait": "res://assets/characters/recruitment/lina_torres.png"
	},
	{
		"id": "owen_brooks",
		"name": "OWEN BROOKS",
		"role": "Designer confirmé",
		"salary": 7000,
		"age": 29,
		"summary": "4 ans en applications mobiles. Simple à utiliser, sinon rien.",
		"background": "Quatre années d'expérience en conception d'applications mobiles et parcours utilisateurs.",
		"speed": 3,
		"quality": 4,
		"experience": 3,
		"strength": "Conception UX et cohérence produit",
		"risk": "Rémunération plus élevée et approche exigeante.",
		"portrait": "res://assets/characters/recruitment/owen_brooks.png"
	}
]

static func get_candidate(candidate_id: String) -> Dictionary:
	for candidate in CANDIDATES:
		if str(candidate.id) == candidate_id:
			return candidate.duplicate(true)
	return {}

static func get_available_candidates(hired_ids: Array[String]) -> Array[Dictionary]:
	var result: Array[Dictionary] = []
	for candidate in CANDIDATES:
		if not hired_ids.has(str(candidate.id)):
			result.append(candidate.duplicate(true))
	return result
