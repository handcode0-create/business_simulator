extends Node

signal state_changed

const SAVE_PATH := "user://novamind_campaign.cfg"

var cash: int = 25000
var employee_count: int = 0
var monthly_expenses: int = 0
var runway_months: float = 0.0
var chapter_id: String = "act_1_chapter_1"
var chapter_completed: bool = false

var ambition_initiale: String = ""
var orientation_produit: String = ""
var cible_commerciale: String = ""
var relation_elias: String = "positive"
var confiance_elias: int = 55
var engagement_elias: String = "potential"
var accord_fondateur_elias: String = ""
var participation_capital_elias: float = 0.0
var strategie_initiale: String = ""
var attitude_face_finexa: String = ""
var reputational_profile: String = "visionnaire"
var hired_employees: Array[Dictionary] = []

var chapter_flags: Dictionary = {
	"ambition_selected": false,
	"orientation_selected": false,
	"elias_proposal_made": false,
	"finexa_response_made": false,
	"final_event_seen": false
}

func _ready() -> void:
	load_campaign()
	_recalculate_runway()

func set_decision(key: String, value: Variant) -> void:
	match key:
		"ambition_initiale": ambition_initiale = str(value)
		"orientation_produit": orientation_produit = str(value)
		"cible_commerciale": cible_commerciale = str(value)
		"relation_elias": relation_elias = str(value)
		"confiance_elias": confiance_elias = int(value)
		"engagement_elias": engagement_elias = str(value)
		"accord_fondateur_elias": accord_fondateur_elias = str(value)
		"participation_capital_elias": participation_capital_elias = float(value)
		"strategie_initiale": strategie_initiale = str(value)
		"attitude_face_finexa": attitude_face_finexa = str(value)
		"reputational_profile": reputational_profile = str(value)
	_recalculate_runway()
	save_campaign()
	state_changed.emit()

func set_flag(flag: String, value: bool = true) -> void:
	chapter_flags[flag] = value
	save_campaign()
	state_changed.emit()

func has_employee(candidate_id: String) -> bool:
	for employee in hired_employees:
		if str(employee.get("id", "")) == candidate_id:
			return true
	return false

func hire_employee(candidate: Dictionary) -> bool:
	var candidate_id := str(candidate.get("id", ""))
	if candidate_id.is_empty() or has_employee(candidate_id):
		return false
	var salary := int(candidate.get("salary", 0))
	if salary <= 0:
		return false
	hired_employees.append(candidate.duplicate(true))
	employee_count = hired_employees.size()
	monthly_expenses += salary
	_recalculate_runway()
	save_campaign()
	state_changed.emit()
	return true

func can_complete_chapter() -> bool:
	for required_flag in ["ambition_selected", "orientation_selected", "elias_proposal_made", "finexa_response_made", "final_event_seen"]:
		if not bool(chapter_flags.get(required_flag, false)):
			return false
	return true

func complete_chapter() -> void:
	if can_complete_chapter():
		chapter_completed = true
		save_campaign()
		state_changed.emit()

func _recalculate_runway() -> void:
	if monthly_expenses > 0:
		runway_months = float(cash) / float(monthly_expenses)
	else:
		runway_months = 0.0

func save_campaign() -> void:
	var config := ConfigFile.new()
	config.set_value("economy", "cash", cash)
	config.set_value("economy", "employee_count", employee_count)
	config.set_value("economy", "monthly_expenses", monthly_expenses)
	config.set_value("economy", "hired_employees", hired_employees)
	config.set_value("campaign", "chapter_id", chapter_id)
	config.set_value("campaign", "chapter_completed", chapter_completed)
	for key in ["ambition_initiale", "orientation_produit", "cible_commerciale", "relation_elias", "confiance_elias", "engagement_elias", "accord_fondateur_elias", "participation_capital_elias", "strategie_initiale", "attitude_face_finexa", "reputational_profile"]:
		config.set_value("decisions", key, get(key))
	config.set_value("chapter", "flags", chapter_flags)
	config.save(SAVE_PATH)

func load_campaign() -> void:
	var config := ConfigFile.new()
	if config.load(SAVE_PATH) != OK:
		return
	cash = int(config.get_value("economy", "cash", cash))
	employee_count = int(config.get_value("economy", "employee_count", employee_count))
	monthly_expenses = int(config.get_value("economy", "monthly_expenses", monthly_expenses))
	hired_employees = config.get_value("economy", "hired_employees", hired_employees)
	employee_count = hired_employees.size()
	chapter_id = str(config.get_value("campaign", "chapter_id", chapter_id))
	chapter_completed = bool(config.get_value("campaign", "chapter_completed", chapter_completed))
	for key in ["ambition_initiale", "orientation_produit", "cible_commerciale", "relation_elias", "confiance_elias", "engagement_elias", "accord_fondateur_elias", "participation_capital_elias", "strategie_initiale", "attitude_face_finexa", "reputational_profile"]:
		if config.has_section_key("decisions", key):
			set(key, config.get_value("decisions", key))
	chapter_flags = config.get_value("chapter", "flags", chapter_flags)
	_recalculate_runway()
