class_name ArtCareerOfficeBoard
extends VBoxContainer

signal consult_requested

const CareerOffice := preload("res://src/core/career_office.gd")
const UiScale := preload("res://src/core/ui_scale.gd")

var _locale := "id"

func setup(day: int, save: Dictionary, locale: String) -> void:
	_locale = "en" if locale == "en" else "id"
	for child in get_children():
		remove_child(child)
		child.queue_free()
	size_flags_horizontal = Control.SIZE_EXPAND_FILL
	add_theme_constant_override("separation", UiScale.SPACE_3)
	var clean_day := maxi(1, day)
	var narrow := get_viewport() != null and get_viewport().get_visible_rect().size.x < 720.0

	var summary := Label.new()
	summary.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	summary.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	summary.text = _pick(
		"Kantor Agensi ART membantu ART membaca arah karier, menyiapkan sertifikasi dan menjaga kebiasaan kerja yang sehat.",
		"The ART Agency Office helps homekeepers read their career path, prepare certifications and keep healthy work habits."
	)
	summary.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
	summary.add_theme_color_override("font_color", Color(0.361, 0.263, 0.188))
	add_child(summary)

	var grid := GridContainer.new()
	grid.columns = 1 if narrow else 2
	grid.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	grid.add_theme_constant_override("h_separation", UiScale.SPACE_2)
	grid.add_theme_constant_override("v_separation", UiScale.SPACE_2)
	grid.add_child(_build_career_card(save))
	grid.add_child(_build_certification_card(save))
	grid.add_child(_build_tip_card(clean_day))
	grid.add_child(_build_consult_card(clean_day, save))
	add_child(grid)

func _pick(id_text: String, en_text: String) -> String:
	return en_text if _locale == "en" else id_text

func _box(bg: Color, border: Color) -> StyleBoxFlat:
	var sb := StyleBoxFlat.new()
	sb.bg_color = bg
	sb.border_color = border
	sb.set_border_width_all(2)
	sb.set_corner_radius_all(UiScale.RADIUS_MD)
	sb.content_margin_left = UiScale.SPACE_3
	sb.content_margin_right = UiScale.SPACE_3
	sb.content_margin_top = UiScale.SPACE_2
	sb.content_margin_bottom = UiScale.SPACE_2
	return sb

func _new_card(title_text: String, bg: Color, border: Color) -> PanelContainer:
	var card := PanelContainer.new()
	card.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	card.add_theme_stylebox_override("panel", _box(bg, border))
	var col := VBoxContainer.new()
	col.name = "CardBody"
	col.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	col.add_theme_constant_override("separation", UiScale.SPACE_1)
	card.add_child(col)
	var title := Label.new()
	title.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	title.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	title.text = title_text
	title.add_theme_font_size_override("font_size", UiScale.TYPE_LABEL)
	title.add_theme_color_override("font_color", Color(0.176, 0.129, 0.094))
	col.add_child(title)
	return card

func _body(card: PanelContainer) -> VBoxContainer:
	return card.get_node("CardBody") as VBoxContainer

func _add_body_label(body: VBoxContainer, text: String, color: Color, font_size: int = UiScale.TYPE_CAPTION) -> void:
	var label := Label.new()
	label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	label.text = text
	label.add_theme_font_size_override("font_size", font_size)
	label.add_theme_color_override("font_color", color)
	body.add_child(label)

func _build_career_card(save: Dictionary) -> PanelContainer:
	var summary: Dictionary = CareerOffice.get_career_summary(save)
	var tier: Dictionary = summary["tier"]
	var next_tier: Dictionary = summary["next_tier"]
	var card := _new_card(
		_pick("Tangga Karier", "Career Ladder"),
		Color(0.995, 0.985, 0.965),
		Color(0.78, 0.73, 0.64)
	)
	var body := _body(card)
	var tier_text := String(tier.get("house_type_en" if _locale == "en" else "house_type", ""))
	_add_body_label(body, _pick("Tahap aktif: %s" % tier_text, "Active stage: %s" % tier_text), Color(0.176, 0.129, 0.094), UiScale.TYPE_BODY)
	_add_body_label(body, _pick("Total pengalaman: %d XP" % int(summary["xp"]), "Total experience: %d XP" % int(summary["xp"])), Color(0.361, 0.263, 0.188))
	if next_tier.is_empty():
		_add_body_label(body, _pick("Tahap tertinggi sudah tercapai. Pertahankan kerja rapi dan jujur.", "The highest stage is reached. Keep your work tidy and honest."), Color(0.145, 0.384, 0.243))
	else:
		var next_text := String(next_tier.get("house_type_en" if _locale == "en" else "house_type", ""))
		_add_body_label(body, _pick(
			"Tujuan berikutnya: %s — %d XP lagi." % [next_text, int(summary["xp_to_next"])],
			"Next goal: %s — %d XP to go." % [next_text, int(summary["xp_to_next"])]
		), Color(0.361, 0.263, 0.188))
	return card

func _build_certification_card(save: Dictionary) -> PanelContainer:
	var summary: Dictionary = CareerOffice.get_career_summary(save)
	var next_cert: Dictionary = summary["next_certification"]
	var card := _new_card(
		_pick("Sertifikasi", "Certifications"),
		Color(0.93, 0.955, 0.935),
		Color(0.65, 0.80, 0.69)
	)
	var body := _body(card)
	_add_body_label(body, _pick(
		"Dimiliki: %d dari %d" % [int(summary["certifications_claimed"]), int(summary["certifications_total"])],
		"Earned: %d of %d" % [int(summary["certifications_claimed"]), int(summary["certifications_total"])]
	), Color(0.176, 0.129, 0.094), UiScale.TYPE_BODY)
	if next_cert.is_empty():
		_add_body_label(body, _pick("Semua sertifikat sudah dimiliki. Ilmu tetap dibagikan ke tetangga ya.", "Every certificate is earned. Keep sharing what you know with your neighbours."), Color(0.145, 0.384, 0.243))
		return card
	var cert_text := String(next_cert.get("title_en" if _locale == "en" else "title_id", ""))
	_add_body_label(body, _pick("Berikutnya: %s" % cert_text, "Next: %s" % cert_text), Color(0.361, 0.263, 0.188))
	_add_body_label(body, _pick(
		"Syarat terpenuhi: %d/%d" % [int(summary["next_certification_met"]), int(summary["next_certification_total"])],
		"Requirements met: %d/%d" % [int(summary["next_certification_met"]), int(summary["next_certification_total"])]
	), Color(0.361, 0.263, 0.188))
	if bool(summary["next_certification_ready"]):
		_add_body_label(body, _pick("Siap diklaim lewat ponsel → Karier.", "Ready to claim on the phone → Career."), Color(0.145, 0.384, 0.243))
	elif String(next_cert.get("desc_en" if _locale == "en" else "desc_id", "")) != "":
		_add_body_label(body, String(next_cert.get("desc_en" if _locale == "en" else "desc_id", "")), Color(0.431, 0.337, 0.255))
	return card

func _build_tip_card(day: int) -> PanelContainer:
	var tip: Dictionary = CareerOffice.tip_for_day(day)
	var card := _new_card(
		_pick("Tips Hari Ini", "Today's Tip"),
		Color(0.995, 0.955, 0.84),
		Color(0.78, 0.65, 0.42)
	)
	var body := _body(card)
	_add_body_label(body, String(tip.get("en" if _locale == "en" else "id", "")), Color(0.31, 0.225, 0.155), UiScale.TYPE_BODY)
	_add_body_label(body, _pick("Tips berganti setiap hari. Datang lagi besok untuk membaca yang baru.", "Tips rotate daily. Come back tomorrow for a new one."), Color(0.431, 0.337, 0.255))
	return card

func _build_consult_card(day: int, save: Dictionary) -> PanelContainer:
	var consulted: bool = CareerOffice.consulted_today(save, day)
	var card := _new_card(
		_pick("Konsultasi Karier", "Career Consultation"),
		Color(0.925, 0.90, 0.86) if consulted else Color(0.90, 0.955, 0.90),
		Color(0.78, 0.73, 0.64) if consulted else Color(0.56, 0.76, 0.60)
	)
	var body := _body(card)
	if consulted:
		_add_body_label(body, _pick(
			"Sudah konsultasi hari ini. Kembali besok untuk langkah baru.",
			"Already consulted today. Come back tomorrow for the next step."
		), Color(0.361, 0.263, 0.188), UiScale.TYPE_BODY)
	else:
		_add_body_label(body, _pick(
			"Ceritakan tujuan kerjamu dan tanyakan langkah berikutnya. Konsultasi harian memberi +%d XP dan +%d semangat." % [CareerOffice.CONSULT_XP, CareerOffice.CONSULT_MOOD],
			"Talk through your work goals and ask what comes next. A daily consultation grants +%d XP and +%d mood." % [CareerOffice.CONSULT_XP, CareerOffice.CONSULT_MOOD]
		), Color(0.361, 0.263, 0.188), UiScale.TYPE_BODY)
	var btn := Button.new()
	btn.custom_minimum_size.y = UiScale.BUTTON_MD
	btn.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	btn.set_meta("career_action", "consult")
	if consulted:
		btn.text = _pick("Sudah Konsultasi Hari Ini", "Already Consulted Today")
		btn.disabled = true
	else:
		btn.text = _pick("Konsultasi · +%d XP, +%d semangat" % [CareerOffice.CONSULT_XP, CareerOffice.CONSULT_MOOD], "Consult · +%d XP, +%d mood" % [CareerOffice.CONSULT_XP, CareerOffice.CONSULT_MOOD])
		btn.pressed.connect(func(): consult_requested.emit())
	body.add_child(btn)
	return card
