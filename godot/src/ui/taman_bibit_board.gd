class_name ArtTamanBibitBoard
extends VBoxContainer

signal tend_requested(plot_index: int)

const TamanBibit := preload("res://src/core/taman_bibit.gd")
const I18n := preload("res://src/core/i18n.gd")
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
		"Siram sekali sehari. Panen saat tanaman siap, lalu bibitnya bisa ditanam lagi.",
		"Water once a day. Harvest when the crop is ready, then the bed can be planted again."
	)
	summary.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
	summary.add_theme_color_override("font_color", Color(0.361, 0.263, 0.188))
	add_child(summary)

	var grid := GridContainer.new()
	grid.columns = 1 if narrow else 2
	grid.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	grid.add_theme_constant_override("h_separation", UiScale.SPACE_2)
	grid.add_theme_constant_override("v_separation", UiScale.SPACE_2)
	for i in range(TamanBibit.BEDS.size()):
		grid.add_child(_build_plot_card(i, clean_day, save))
	add_child(grid)

func _pick(id_text: String, en_text: String) -> String:
	return en_text if _locale == "en" else id_text

func _rp(amount_rp: int) -> String:
	return I18n.format_balance(amount_rp, "id")

func _box(bg: Color, border: Color, radius: int, pad_h: int, pad_v: int) -> StyleBoxFlat:
	var sb := StyleBoxFlat.new()
	sb.bg_color = bg
	sb.border_color = border
	sb.set_border_width_all(2)
	sb.set_corner_radius_all(radius)
	sb.content_margin_left = pad_h
	sb.content_margin_right = pad_h
	sb.content_margin_top = pad_v
	sb.content_margin_bottom = pad_v
	return sb

func _build_plot_card(index: int, day: int, save: Dictionary) -> PanelContainer:
	var state: Dictionary = TamanBibit.plot_state(save, index, day)
	var bed: Dictionary = state["bed"]
	var action := String(state["action"])
	var balance := int(save.get("balance_rp", 0))
	var seed_cost := int(bed["seed_cost_rp"])
	var harvest_rp := int(bed["harvest_rp"])
	var xp_gain := int(bed["xp"])
	var ready := bool(state["ready"])
	var bg := Color(1.0, 0.955, 0.84) if ready else Color(0.995, 0.985, 0.965)
	var border := Color(0.68, 0.55, 0.30) if ready else Color(0.78, 0.73, 0.64)
	if action == "plant" and balance < seed_cost:
		border = Color(0.82, 0.55, 0.45)

	var card := PanelContainer.new()
	card.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	card.add_theme_stylebox_override("panel", _box(bg, border, UiScale.RADIUS_MD, UiScale.SPACE_3, UiScale.SPACE_2))
	var col := VBoxContainer.new()
	col.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	col.add_theme_constant_override("separation", UiScale.SPACE_1)
	card.add_child(col)

	var title := Label.new()
	title.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	title.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	title.text = _pick("Bed %d · %s" % [index + 1, String(bed["label_id"])], "Bed %d · %s" % [index + 1, String(bed["label_en"])])
	title.add_theme_font_size_override("font_size", UiScale.TYPE_LABEL)
	title.add_theme_color_override("font_color", Color(0.176, 0.129, 0.094))
	col.add_child(title)

	var meta := Label.new()
	meta.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	meta.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	meta.text = _pick(
		"Bibit %s · panen %s · %d XP" % [_rp(seed_cost), _rp(harvest_rp), xp_gain],
		"Seeds %s · harvest %s · %d XP" % [_rp(seed_cost), _rp(harvest_rp), xp_gain]
	)
	meta.add_theme_font_size_override("font_size", UiScale.TYPE_CAPTION)
	meta.add_theme_color_override("font_color", Color(0.431, 0.337, 0.255))
	col.add_child(meta)

	var status := Label.new()
	status.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	status.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	status.add_theme_font_size_override("font_size", UiScale.TYPE_CAPTION)
	status.add_theme_color_override("font_color", Color(0.145, 0.384, 0.243) if ready else Color(0.361, 0.263, 0.188))
	match action:
		"plant":
			status.text = _pick(
				"Bed kosong." + (" Saldo kurang." if balance < seed_cost else ""),
				"Empty bed." + (" Not enough balance." if balance < seed_cost else "")
			)
		"harvest":
			status.text = _pick(
				"Siap panen! +%s, +%d XP." % [_rp(harvest_rp), xp_gain],
				"Ready to harvest! +%s, +%d XP." % [_rp(harvest_rp), xp_gain]
			)
		"already_watered":
			status.text = _pick(
				"Disiram hari ini · pertumbuhan %d/%d · kembali besok." % [int(state["water"]), int(state["water_need"])],
				"Watered today · growth %d/%d · come back tomorrow." % [int(state["water"]), int(state["water_need"])]
			)
		_:
			status.text = _pick(
				"Butuh disiram · pertumbuhan %d/%d." % [int(state["water"]), int(state["water_need"])],
				"Needs water · growth %d/%d." % [int(state["water"]), int(state["water_need"])]
			)
	col.add_child(status)

	var btn := Button.new()
	btn.custom_minimum_size.y = UiScale.BUTTON_MD
	btn.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	btn.set_meta("garden_plot", index)
	btn.set_meta("garden_action", action)
	match action:
		"plant":
			btn.text = _pick("Tanam · %s" % _rp(seed_cost), "Plant · %s" % _rp(seed_cost))
			btn.disabled = balance < seed_cost
		"harvest":
			btn.text = _pick("Panen · +%s" % _rp(harvest_rp), "Harvest · +%s" % _rp(harvest_rp))
		"already_watered":
			btn.text = _pick("Sudah disiram", "Watered")
			btn.disabled = true
		_:
			btn.text = _pick("Siram", "Water")
	btn.pressed.connect(func(): tend_requested.emit(index))
	col.add_child(btn)
	return card
