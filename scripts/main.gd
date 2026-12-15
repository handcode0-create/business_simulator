extends Control

const Chapter = preload("res://scripts/chapter_01.gd")
const GarageView = preload("res://scripts/garage_view.gd")
const Recruitment = preload("res://scripts/recruitment_catalog.gd")

var stage := "intro"
var selected_ambition := ""
var candidate_index := 0
var title_label: Label
var dialogue_label: Label
var speaker_label: Label
var options_box: VBoxContainer
var status_label: Label
var cash_label: Label
var staff_label: Label
var expenses_label: Label
var period_label: Label

func _ready() -> void:
	selected_ambition = CampaignState.ambition_initiale
	stage = _get_resume_stage()
	_build_interface()
	_show_stage()

func _get_resume_stage() -> String:
	if CampaignState.chapter_completed:
		return "complete"
	if bool(CampaignState.chapter_flags.get("final_event_seen", false)):
		return "final"
	if bool(CampaignState.chapter_flags.get("finexa_response_made", false)):
		return "final"
	if bool(CampaignState.chapter_flags.get("elias_proposal_made", false)):
		return "finexa"
	if bool(CampaignState.chapter_flags.get("orientation_selected", false)):
		return "commitment"
	if bool(CampaignState.chapter_flags.get("ambition_selected", false)):
		return "secondary"
	return "intro"

func _build_interface() -> void:
	var background := GarageView.new()
	background.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(background)

	var shade := ColorRect.new()
	shade.color = Color(0.025, 0.045, 0.065, 0.28)
	shade.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	shade.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(shade)

	var root := VBoxContainer.new()
	root.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	root.add_theme_constant_override("separation", 12)
	root.add_theme_constant_override("margin_left", 22)
	root.add_theme_constant_override("margin_right", 22)
	root.add_theme_constant_override("margin_top", 24)
	root.add_theme_constant_override("margin_bottom", 22)
	add_child(root)

	var hud := HBoxContainer.new()
	hud.add_theme_constant_override("separation", 8)
	root.add_child(hud)
	cash_label = _make_hud_chip(hud, "$25K")
	staff_label = _make_hud_chip(hud, "ÉQUIPE 0")
	expenses_label = _make_hud_chip(hud, "DÉP. $0/M")
	period_label = _make_hud_chip(hud, "AVRIL 2026")
	var spacer := Control.new()
	spacer.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	hud.add_child(spacer)
	var brand := Label.new()
	brand.text = "NOVAMIND"
	brand.add_theme_color_override("font_color", Color("#c9d6df"))
	brand.add_theme_font_size_override("font_size", 17)
	hud.add_child(brand)

	var scene_space := Control.new()
	scene_space.size_flags_vertical = Control.SIZE_EXPAND_FILL
	root.add_child(scene_space)

	var panel := PanelContainer.new()
	panel.custom_minimum_size = Vector2(0, 450)
	panel.size_flags_vertical = Control.SIZE_SHRINK_END
	panel.add_theme_stylebox_override("panel", _panel_style())
	root.add_child(panel)

	var content := VBoxContainer.new()
	content.add_theme_constant_override("separation", 10)
	panel.add_child(content)
	title_label = Label.new()
	title_label.add_theme_color_override("font_color", Color("#13b8d4"))
	title_label.add_theme_font_size_override("font_size", 25)
	title_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	content.add_child(title_label)
	speaker_label = Label.new()
	speaker_label.add_theme_color_override("font_color", Color("#d4e0e8"))
	speaker_label.add_theme_font_size_override("font_size", 15)
	content.add_child(speaker_label)
	dialogue_label = Label.new()
	dialogue_label.custom_minimum_size = Vector2(0, 112)
	dialogue_label.size_flags_vertical = Control.SIZE_EXPAND_FILL
	dialogue_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	dialogue_label.add_theme_color_override("font_color", Color("#f1f4f6"))
	dialogue_label.add_theme_font_size_override("font_size", 17)
	content.add_child(dialogue_label)
	status_label = Label.new()
	status_label.add_theme_color_override("font_color", Color("#9eb2bf"))
	status_label.add_theme_font_size_override("font_size", 12)
	content.add_child(status_label)
	options_box = VBoxContainer.new()
	options_box.add_theme_constant_override("separation", 8)
	content.add_child(options_box)
	_refresh_hud()

func _make_hud_chip(parent: HBoxContainer, value: String) -> Label:
	var label := Label.new()
	label.text = value
	label.add_theme_color_override("font_color", Color.WHITE)
	label.add_theme_font_size_override("font_size", 15)
	label.add_theme_stylebox_override("normal", _chip_style())
	parent.add_child(label)
	return label

func _panel_style() -> StyleBox:
	var style := StyleBoxFlat.new()
	style.bg_color = Color("#202e39")
	style.border_color = Color("#526673")
	style.set_border_width_all(2)
	style.set_corner_radius_all(22)
	style.content_margin_left = 20
	style.content_margin_right = 20
	style.content_margin_top = 18
	style.content_margin_bottom = 18
	return style

func _chip_style() -> StyleBox:
	var style := StyleBoxFlat.new()
	style.bg_color = Color("#344550")
	style.border_color = Color("#637783")
	style.set_border_width_all(1)
	style.set_corner_radius_all(18)
	style.content_margin_left = 10
	style.content_margin_right = 10
	style.content_margin_top = 6
	style.content_margin_bottom = 6
	return style

func _show_stage() -> void:
	_clear_options()
	status_label.text = "Chapitre 01 · The Idea"
	match stage:
		"intro":
			_set_dialogue("23 H 47 — THE GARAGE", "ELIAS MOREL", "Tu travailles encore ? Sérieusement, tu comptes dormir un jour ?\n\n« Parce que j’ai vu trop de petites entreprises perdre le contrôle de leur argent. On peut changer ça. »")
			_add_button("Continuer", _to_ambitions)
		"ambition":
			_set_dialogue("THREE POSSIBILITIES", "ELIAS MOREL", "On ne peut pas tout développer en même temps. Quelle entreprise voulons-nous réellement construire ?")
			for option in Chapter.ambition_options():
				_add_choice(option.label, option.description, func(): _choose_ambition(str(option.id)))
		"secondary":
			_set_dialogue("DÉFINIR LES PRIORITÉS", "ELIAS MOREL", "Très bien. Maintenant, définissons notre première priorité opérationnelle.")
			for option in Chapter.secondary_options(selected_ambition):
				_add_choice(str(option.label), "", func(): _choose_secondary(option))
		"commitment":
			_set_dialogue("THE FIRST COMMITMENT", "ELIAS MOREL", "Je ne veux pas être simplement le développeur qui passe ses nuits à coder. Si on crée cette entreprise, je veux une vraie place dans le projet.")
			for option in Chapter.proposal_options():
				_add_choice(str(option.label), "", func(): _choose_proposal(option))
		"finexa":
			_set_dialogue("THE FIRST COMPETITOR", "ELIAS MOREL", "Finexa prépare une nouvelle initiative technologique pour les entrepreneurs américains. Ils ont des équipes et des moyens que nous n’avons pas. Tu penses vraiment qu’on peut rivaliser ?")
			for option in Chapter.finexa_options():
				_add_choice(str(option.label), "", func(): _choose_finexa(option))
		"final":
			_set_dialogue("THE FIRST SHOCK", "ELIAS MOREL", "Le lendemain matin, une annonce de Finexa confirme qu’ils avancent sur le marché. On ne peut pas rester immobiles. Il faut transformer notre ambition en véritable projet.")
			_add_button("Terminer le chapitre 01", _finish_chapter)
		"complete":
			_set_dialogue("CHAPITRE 01 TERMINÉ", "NOVAMIND TECHNOLOGIES", "Notre idée a maintenant une direction, une première stratégie et un engagement de départ. Avant de passer à la suite, il faut constituer notre première équipe.")
			status_label.text = "Progression sauvegardée · Recrutement et gestion mensuelle disponibles"
			_add_button("Découvrir les premiers candidats", _open_recruitment)
			_add_button("Gestion financière · Clôturer le mois", _open_month_end)
			_add_button("Consulter le récapitulatif", _show_summary)
		"recruitment":
			_show_recruitment()
		"summary":
			_show_summary_content()
		"month_end":
			_show_month_end()

func _set_dialogue(title: String, speaker: String, body: String) -> void:
	title_label.text = title
	speaker_label.text = speaker
	dialogue_label.text = body

func _add_button(label_text: String, callback: Callable) -> void:
	var button := Button.new()
	button.text = label_text
	button.custom_minimum_size = Vector2(0, 48)
	button.add_theme_font_size_override("font_size", 17)
	button.add_theme_color_override("font_color", Color("#071d27"))
	button.add_theme_stylebox_override("normal", _button_style(Color("#12b7d2")))
	button.add_theme_stylebox_override("hover", _button_style(Color("#42cbe0")))
	button.pressed.connect(callback)
	options_box.add_child(button)

func _add_choice(label_text: String, description: String, callback: Callable) -> void:
	var button := Button.new()
	button.text = label_text + (("\n" + description) if not description.is_empty() else "")
	button.custom_minimum_size = Vector2(0, 58 if not description.is_empty() else 48)
	button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	button.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	button.add_theme_font_size_override("font_size", 15)
	button.add_theme_color_override("font_color", Color("#edf4f7"))
	button.add_theme_stylebox_override("normal", _button_style(Color("#344956")))
	button.add_theme_stylebox_override("hover", _button_style(Color("#426171")))
	button.pressed.connect(callback)
	options_box.add_child(button)

func _button_style(color: Color) -> StyleBox:
	var style := StyleBoxFlat.new()
	style.bg_color = color
	style.set_corner_radius_all(12)
	style.content_margin_left = 12
	style.content_margin_right = 12
	style.content_margin_top = 7
	style.content_margin_bottom = 7
	return style

func _clear_options() -> void:
	for child in options_box.get_children():
		child.queue_free()

func _to_ambitions() -> void:
	stage = "ambition"
	_show_stage()

func _choose_ambition(id: String) -> void:
	selected_ambition = id
	CampaignState.set_decision("ambition_initiale", id)
	CampaignState.set_decision("orientation_produit", Chapter.AMBITIONS[id].orientation)
	CampaignState.set_flag("ambition_selected")
	stage = "secondary"
	_show_stage()

func _choose_secondary(option: Dictionary) -> void:
	if selected_ambition == "billing":
		CampaignState.set_decision("cible_commerciale", str(option.get("target", "")))
		CampaignState.set_decision("strategie_initiale", str(option.get("target", "")))
	else:
		CampaignState.set_decision("strategie_initiale", str(option.get("strategy", "")))
	CampaignState.set_flag("orientation_selected")
	stage = "commitment"
	_show_stage()

func _choose_proposal(option: Dictionary) -> void:
	var trust: int = clampi(CampaignState.confiance_elias + int(option.trust), 0, 100)
	CampaignState.set_decision("confiance_elias", trust)
	CampaignState.set_decision("accord_fondateur_elias", str(option.id))
	CampaignState.set_decision("participation_capital_elias", float(option.equity))
	CampaignState.set_decision("engagement_elias", str(option.engagement))
	CampaignState.set_decision("relation_elias", "excellente" if trust >= 65 else ("tendue" if trust < 50 else "moyenne"))
	CampaignState.set_flag("elias_proposal_made")
	stage = "finexa"
	_show_stage()

func _choose_finexa(option: Dictionary) -> void:
	CampaignState.set_decision("attitude_face_finexa", str(option.id))
	CampaignState.set_decision("reputational_profile", str(option.profile))
	CampaignState.set_flag("finexa_response_made")
	stage = "final"
	_show_stage()

func _finish_chapter() -> void:
	CampaignState.set_flag("final_event_seen")
	CampaignState.complete_chapter()
	stage = "complete"
	_show_stage()

func _open_recruitment() -> void:
	candidate_index = 0
	stage = "recruitment"
	_show_stage()

func _show_recruitment() -> void:
	var candidates: Array[Dictionary] = []
	for candidate in Recruitment.CANDIDATES:
		if not CampaignState.has_employee(str(candidate.id)):
			candidates.append(candidate)
	if candidates.is_empty():
		_set_dialogue("PREMIÈRE ÉQUIPE", "NOVAMIND TECHNOLOGIES", "Tous les candidats de cette première sélection ont été recrutés. Leur rémunération mensuelle est désormais intégrée aux dépenses de l'entreprise.")
		status_label.text = "Employés recrutés : %d · Dépenses mensuelles : $%s" % [CampaignState.employee_count, _format_cash(CampaignState.monthly_expenses)]
		_add_button("Retour au garage", func():
			stage = "complete"
			_show_stage()
		)
		return
	candidate_index = clampi(candidate_index, 0, candidates.size() - 1)
	var candidate: Dictionary = candidates[candidate_index]
	_set_dialogue(str(candidate.name), "%s · %d ans" % [str(candidate.role), int(candidate.age)], "%s\n\n%s\n\nPoints forts : %s\nPoint de vigilance : %s\n\nVitesse %d/5   ·   Qualité %d/5   ·   Expérience %d/5" % [
		str(candidate.summary),
		str(candidate.background),
		str(candidate.strength),
		str(candidate.risk),
		int(candidate.speed),
		int(candidate.quality),
		int(candidate.experience)
	])
	status_label.text = "Salaire : $%s / mois · Trésorerie : $%s · Dépenses actuelles : $%s / mois" % [
		_format_cash(int(candidate.salary)),
		_format_cash(CampaignState.cash),
		_format_cash(CampaignState.monthly_expenses)
	]
	_add_button("Recruter · $%s / mois" % _format_cash(int(candidate.salary)), func(): _hire_candidate(candidate))
	_add_choice("CV suivant", "", _next_candidate)
	_add_choice("Retour au garage", "", func():
		stage = "complete"
		_show_stage()
	)

func _hire_candidate(candidate: Dictionary) -> void:
	if CampaignState.hire_employee(candidate):
		_refresh_hud()
		_show_stage()
	else:
		status_label.text = "Ce candidat est déjà recruté ou ses données sont invalides."

func _next_candidate() -> void:
	var available_count := 0
	for candidate in Recruitment.CANDIDATES:
		if not CampaignState.has_employee(str(candidate.id)):
			available_count += 1
	if available_count > 0:
		candidate_index = (candidate_index + 1) % available_count
	_show_stage()

func _open_month_end() -> void:
	stage = "month_end"
	_show_stage()

func _show_month_end() -> void:
	var payroll := CampaignState.get_next_payroll()
	var projected_cash := CampaignState.cash - payroll
	var projected_runway := "non calculable" if CampaignState.monthly_expenses <= 0 else "%.1f mois" % (float(projected_cash) / float(CampaignState.monthly_expenses))
	_set_dialogue("CLÔTURE DE " + CampaignState.get_current_period().to_upper(), "GESTION FINANCIÈRE", "Avant de passer au mois suivant, les salaires seront débités de la trésorerie.\n\nMasse salariale à payer : $%s\nTrésorerie actuelle : $%s\nTrésorerie après paiement : $%s\nRunway après clôture : %s\n\nLa confirmation enregistre le paiement et avance la période." % [
		_format_cash(payroll),
		_format_cash(CampaignState.cash),
		_format_cash(projected_cash),
		projected_runway
	])
	status_label.text = "Situation actuelle : %s" % CampaignState.get_financial_status()
	_add_button("Confirmer la clôture et payer les salaires", _confirm_month_end)
	_add_choice("Annuler · Retour", "", func():
		stage = "complete"
		_show_stage()
	)

func _confirm_month_end() -> void:
	var paid_period := CampaignState.get_current_period()
	var paid_amount := CampaignState.get_next_payroll()
	if CampaignState.close_month():
		_refresh_hud()
		_set_dialogue("MOIS CLÔTURÉ", "GESTION FINANCIÈRE", "Période clôturée : %s\nSalaires versés : $%s\nTrésorerie restante : $%s\n\nLa prochaine période est %s." % [
			paid_period,
			_format_cash(paid_amount),
			_format_cash(CampaignState.cash),
			CampaignState.get_current_period()
		])
		status_label.text = "Situation : %s · Runway : %s" % [CampaignState.get_financial_status(), _format_runway()]
		_clear_options()
		_add_button("Continuer", func():
			stage = "complete"
			_show_stage()
		)
	else:
		status_label.text = "La clôture a échoué. Aucune période n'a été débitée."

func _show_summary() -> void:
	stage = "summary"
	_show_stage()

func _show_summary_content() -> void:
	_set_dialogue("CAMPAGNE — ÉTAT INITIAL", "SAUVEGARDE LOCALE", "Ambition : %s\nProduit : %s\nCible : %s\nStratégie : %s\nAccord Elias : %s\nRelation Elias : %s\nConfiance Elias : %d/100\nRéaction à Finexa : %s" % [
		CampaignState.ambition_initiale,
		CampaignState.orientation_produit,
		CampaignState.cible_commerciale if not CampaignState.cible_commerciale.is_empty() else "À définir",
		CampaignState.strategie_initiale,
		CampaignState.accord_fondateur_elias,
		CampaignState.relation_elias,
		CampaignState.confiance_elias,
		CampaignState.attitude_face_finexa
	])
	_add_button("Retour", func():
		stage = "complete"
		_show_stage()
	)

func _refresh_hud() -> void:
	if is_instance_valid(cash_label):
		cash_label.text = "$%s" % _format_cash(CampaignState.cash)
	if is_instance_valid(staff_label):
		staff_label.text = "ÉQUIPE %d" % CampaignState.employee_count
	if is_instance_valid(expenses_label):
		expenses_label.text = "DÉP. $%s/M" % _format_cash(CampaignState.monthly_expenses)
	if is_instance_valid(period_label):
		period_label.text = CampaignState.get_current_period().to_upper()

func _format_runway() -> String:
	if CampaignState.monthly_expenses <= 0:
		return "non calculable"
	return "%.1f mois" % CampaignState.runway_months

func _format_cash(value: int) -> String:
	if value >= 1000:
		return "%dK" % int(value / 1000)
	return str(value)
