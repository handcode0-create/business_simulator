extends SceneTree

const CampaignStateScript = preload("res://scripts/campaign_state.gd")
const SAVE_PATH := "user://novamind_campaign.cfg"

func _initialize() -> void:
	call_deferred("_run")

func _run() -> void:
	var absolute_save_path := ProjectSettings.globalize_path(SAVE_PATH)
	if FileAccess.file_exists(SAVE_PATH):
		DirAccess.remove_absolute(absolute_save_path)

	var state = CampaignStateScript.new()
	state.cash = 10000
	state.hired_employees = [
		{"id": "lina_torres", "salary": 4000},
		{"id": "owen_brooks", "salary": 3000}
	]
	state._recalculate_economy()

	_check(state.employee_count == 2, "L'effectif doit correspondre aux contrats valides.")
	_check(state.monthly_expenses == 7000, "La masse salariale doit être la somme des salaires.")
	_check(is_equal_approx(state.runway_months, 10000.0 / 7000.0), "Le runway doit être calculé depuis la trésorerie et les charges.")

	var first_period := state.get_current_period()
	_check(first_period == "Avril 2026", "La campagne doit commencer en avril 2026.")
	_check(state.close_month(), "La première clôture doit réussir.")
	_check(state.cash == 3000, "La clôture doit débiter exactement une masse salariale.")
	_check(state.last_payroll_paid == 7000, "Le paiement enregistré doit correspondre à la masse salariale.")
	_check(state.last_payroll_period == first_period, "Le paiement doit conserver la période réellement clôturée.")
	_check(state.get_current_period() == "Mai 2026", "La période doit avancer d'un mois après paiement.")

	var restored = CampaignStateScript.new()
	restored.load_campaign()
	_check(restored.cash == 3000, "La trésorerie doit survivre au rechargement.")
	_check(restored.months_elapsed == 1, "Le mois écoulé doit survivre au rechargement.")
	_check(restored.employee_count == 2, "Les contrats doivent survivre au rechargement.")
	_check(restored.monthly_expenses == 7000, "Les charges doivent être recalculées après rechargement.")
	_check(restored.last_payroll_paid == 7000, "Le dernier paiement doit survivre au rechargement.")

	var empty_state = CampaignStateScript.new()
	empty_state.cash = 5000
	empty_state.hired_employees.clear()
	empty_state._recalculate_economy()
	_check(empty_state.monthly_expenses == 0, "Une équipe vide ne doit générer aucune masse salariale.")
	_check(empty_state.runway_months == 0.0, "Le runway doit rester défini lorsque les charges sont nulles.")

	if FileAccess.file_exists(SAVE_PATH):
		DirAccess.remove_absolute(absolute_save_path)
	state.free()
	restored.free()
	empty_state.free()

	if failures == 0:
		print("CAMPAIGN_STATE_TEST: PASS")
		quit(0)
	else:
		push_error("CAMPAIGN_STATE_TEST: %d échec(s)" % failures)
		quit(1)

var failures := 0

func _check(condition: bool, message: String) -> void:
	if condition:
		return
	failures += 1
	push_error("ÉCHEC: " + message)
