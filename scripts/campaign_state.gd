extends Node

signal state_changed

const SAVE_PATH := "user://novamind_campaign.cfg"
const REQUIRED_CHAPTER_FLAGS := ["ambition_selected", "orientation_selected", "elias_proposal_made", "finexa_response_made", "final_event_seen"]
const START_YEAR := 2026
const START_MONTH := 4

var cash: int = 25000
var employee_count: int = 0
var monthly_expenses: int = 0
var runway_months: float = 0.0
var months_elapsed: int = 0
var last_payroll_paid: int = 0
var last_payroll_period: String = ""
var chapter_id: String = "act_1_chapter_1"
var chapter_completed: bool = false
var hired_employees: Array[Dictionary] = []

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

var chapter_flags: Dictionary = {
	"ambition_selected": false,
	"orientation_selected": false,
	"elias_proposal_made": false,
	"finexa_response_made": false,
	"final_event_seen": false
}

func _ready() -> void:
	load_campaign()
	_recalculate_economy()

func get_current_period() -> String:
	var absolute_month := START_MONTH - 1 + months_elapsed
	var year := START_YEAR + int(absolute_month / 12)
	var month := absolute_month % 12
	var month_names := ["Janvier", "Février", "Mars", "Avril", "Mai", "Juin", "Juillet", "Août", "Septembre", "Octobre", "Novembre", "Décembre"]
	return "%s %d" % [month_names[month], year]

func get_next_payroll() -> int:
	return monthly_expenses

func get_financial_status() -> String:
	if cash < 0:
		return "trésorerie négative"
	if monthly_expenses > 0 and runway_months < 1.0:
		return "moins d'un mois de trésorerie"
	if monthly_expenses > 0 and runway_months < 3.0:
		return "trésorerie sous surveillance"
	return "situation stable"

func set_decision(key: String, value: Variant) -> void:
	match key:
		"ambition_initiale": ambition_initiale = str(value)
		"orientation_produit": orientation_produit = str(value)
		"cible_commerciale": cible_commerciale = str(value)
		"relation_elias": relation_elias = str(value)
		"confiance_elias": confiance_elias = clampi(int(value), 0, 100)
		"engagement_elias": engagement_elias = str(value)
		"accord_fondateur_elias": accord_fondateur_elias = str(value)
		"participation_capital_elias": participation_capital_elias = clampf(float(value), 0.0, 100.0)
		"strategie_initiale": strategie_initiale = str(value)
		"attitude_face_finexa": attitude_face_finexa = str(value)
		"reputational_profile": reputational_profile = str(value)
		_:
			push_warning("Décision de campagne inconnue : %s" % key)
			return
	save_campaign()
	state_changed.emit()

func set_flag(flag: String, value: bool = true) -> void:
	if not REQUIRED_CHAPTER_FLAGS.has(flag):
		push_warning("Indicateur de chapitre inconnu : %s" % flag)
		return
	chapter_flags[flag] = value
	save_campaign()
	state_changed.emit()

func has_employee(candidate_id: String) -> bool:
	if candidate_id.is_empty():
		return false
	for employee in hired_employees:
		if str(employee.get("id", "")) == candidate_id:
			return true
	return false

func hire_employee(candidate: Dictionary) -> bool:
	var candidate_id := str(candidate.get("id", "")).strip_edges()
	var salary := int(candidate.get("salary", 0))
	if candidate_id.is_empty() or has_employee(candidate_id) or salary <= 0:
		return false
	var employee := candidate.duplicate(true)
	employee["id"] = candidate_id
	employee["salary"] = salary
	hired_employees.append(employee)
	_recalculate_economy()
	var save_error := save_campaign()
	if save_error != OK:
		hired_employees.pop_back()
		_recalculate_economy()
		push_error("Impossible de sauvegarder le recrutement (code %d)." % save_error)
		return false
	state_changed.emit()
	return true

func close_month() -> bool:
	var previous_cash := cash
	var previous_months := months_elapsed
	var previous_payroll := last_payroll_paid
	var previous_period := last_payroll_period
	var payroll := get_next_payroll()
	var period := get_current_period()
	cash -= payroll
	last_payroll_paid = payroll
	last_payroll_period = period
	months_elapsed += 1
	_recalculate_economy()
	var save_error := save_campaign()
	if save_error != OK:
		cash = previous_cash
		months_elapsed = previous_months
		last_payroll_paid = previous_payroll
		last_payroll_period = previous_period
		_recalculate_economy()
		push_error("Clôture du mois annulée : sauvegarde impossible (code %d)." % save_error)
		return false
	state_changed.emit()
	return true

func can_complete_chapter() -> bool:
	for required_flag in REQUIRED_CHAPTER_FLAGS:
		if not bool(chapter_flags.get(required_flag, false)):
			return false
	return true

func complete_chapter() -> void:
	if not can_complete_chapter():
		return
	chapter_completed = true
	save_campaign()
	state_changed.emit()

func _recalculate_economy() -> void:
	var unique_employees: Array[Dictionary] = []
	var seen_ids: Dictionary = {}
	var total_monthly_salary := 0
	for employee in hired_employees:
		if typeof(employee) != TYPE_DICTIONARY:
			continue
		var employee_id := str(employee.get("id", "")).strip_edges()
		var salary := int(employee.get("salary", 0))
		if employee_id.is_empty() or salary <= 0 or seen_ids.has(employee_id):
			continue
		seen_ids[employee_id] = true
		unique_employees.append(employee)
		total_monthly_salary += salary
	hired_employees = unique_employees
	employee_count = hired_employees.size()
	monthly_expenses = total_monthly_salary
	runway_months = float(cash) / float(monthly_expenses) if monthly_expenses > 0 else 0.0

func save_campaign() -> Error:
	var config := ConfigFile.new()
	config.set_value("economy", "cash", cash)
	config.set_value("economy", "employee_count", employee_count)
	config.set_value("economy", "monthly_expenses", monthly_expenses)
	config.set_value("economy", "hired_employees", hired_employees)
	config.set_value("economy", "months_elapsed", months_elapsed)
	config.set_value("economy", "last_payroll_paid", last_payroll_paid)
	config.set_value("economy", "last_payroll_period", last_payroll_period)
	config.set_value("campaign", "chapter_id", chapter_id)
	config.set_value("campaign", "chapter_completed", chapter_completed)
	for key in ["ambition_initiale", "orientation_produit", "cible_commerciale", "relation_elias", "confiance_elias", "engagement_elias", "accord_fondateur_elias", "participation_capital_elias", "strategie_initiale", "attitude_face_finexa", "reputational_profile"]:
		config.set_value("decisions", key, get(key))
	config.set_value("chapter", "flags", chapter_flags)
	return config.save(SAVE_PATH)

func load_campaign() -> void:
	var config := ConfigFile.new()
	var load_error := config.load(SAVE_PATH)
	if load_error != OK:
		if load_error != ERR_FILE_NOT_FOUND:
			push_warning("Sauvegarde NovaMind illisible (code %d). Une nouvelle campagne sera initialisée." % load_error)
		return
	cash = int(config.get_value("economy", "cash", cash))
	months_elapsed = maxi(0, int(config.get_value("economy", "months_elapsed", months_elapsed)))
	last_payroll_paid = int(config.get_value("economy", "last_payroll_paid", last_payroll_paid))
	last_payroll_period = str(config.get_value("economy", "last_payroll_period", last_payroll_period))
	chapter_id = str(config.get_value("campaign", "chapter_id", chapter_id))
	chapter_completed = bool(config.get_value("campaign", "chapter_completed", chapter_completed))
	var loaded_employees: Variant = config.get_value("economy", "hired_employees", [])
	hired_employees.clear()
	if loaded_employees is Array:
		for employee in loaded_employees:
			if employee is Dictionary:
				hired_employees.append(employee.duplicate(true))
	for key in ["ambition_initiale", "orientation_produit", "cible_commerciale", "relation_elias", "confiance_elias", "engagement_elias", "accord_fondateur_elias", "participation_capital_elias", "strategie_initiale", "attitude_face_finexa", "reputational_profile"]:
		if config.has_section_key("decisions", key):
			set_decision_without_save(key, config.get_value("decisions", key))
	var loaded_flags: Variant = config.get_value("chapter", "flags", {})
	chapter_flags = {"ambition_selected": false, "orientation_selected": false, "elias_proposal_made": false, "finexa_response_made": false, "final_event_seen": false}
	if loaded_flags is Dictionary:
		for flag in REQUIRED_CHAPTER_FLAGS:
			chapter_flags[flag] = bool(loaded_flags.get(flag, false))
	_recalculate_economy()

func set_decision_without_save(key: String, value: Variant) -> void:
	match key:
		"ambition_initiale": ambition_initiale = str(value)
		"orientation_produit": orientation_produit = str(value)
		"cible_commerciale": cible_commerciale = str(value)
		"relation_elias": relation_elias = str(value)
		"confiance_elias": confiance_elias = clampi(int(value), 0, 100)
		"engagement_elias": engagement_elias = str(value)
		"accord_fondateur_elias": accord_fondateur_elias = str(value)
		"participation_capital_elias": participation_capital_elias = clampf(float(value), 0.0, 100.0)
		"strategie_initiale": strategie_initiale = str(value)
		"attitude_face_finexa": attitude_face_finexa = str(value)
		"reputational_profile": reputational_profile = str(value)
