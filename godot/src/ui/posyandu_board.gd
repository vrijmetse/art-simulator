class_name ArtPosyanduBoard
extends VBoxContainer

signal record_requested(answers: Array)

const Posyandu := preload("res://src/core/posyandu.gd")
const UiScale := preload("res://src/core/ui_scale.gd")

const INK := Color(0.176, 0.129, 0.094)
const BODY_INK := Color(0.361, 0.263, 0.188)
const GOOD_INK := Color(0.105, 0.349, 0.212)
const BAD_INK := Color(0.545, 0.149, 0.110)

var _locale := "id"
var _day := 1
var _answers: Array = []
var _cycle_buttons: Array = []
var _save_button: Button = null
var _recorded := false
var _feedback: Dictionary = {}
var _records: Array = []

func setup(day: int, save: Dictionary, locale: String, feedback: Dictionary = {}) -> void:
	_locale = "en" if locale == "en" else "id"
	_day = maxi(1, day)
	_feedback = feedback.duplicate(true)
	_records = Posyandu.records_for_day(_day)
	_recorded = Posyandu.recorded_today(save, _day)
	_answers.clear()
	for _rec in _records:
		_answers.append("")
	for child in get_children():
		remove_child(child)
		child.queue_free()
	size_flags_horizontal = Control.SIZE_EXPAND_FILL
	add_theme_constant_override("separation", UiScale.SPACE_3)

	var narrow := get_viewport() != null and get_viewport().get_visible_rect().size.x < 720.0
	var intro := Label.new()
	intro.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	intro.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	intro.text = _pick(
		"Posyandu Melati menimbang balita setiap bulan. Bandingkan berat hari ini dengan bulan lalu, lalu pilih statusnya.",
		"Posyandu Melati weighs toddlers every month. Compare today's weight with last month's, then choose the trend."
	)
	intro.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
	intro.add_theme_color_override("font_color", BODY_INK)
	add_child(intro)

	add_child(_build_tip_card())
	if _recorded:
		add_child(_build_recorded_card(save))
	add_child(_build_records_grid(narrow))
	if _recorded:
		add_child(_build_after_note())
	else:
		add_child(_build_save_area())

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
	title.add_theme_color_override("font_color", INK)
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

func _build_tip_card() -> PanelContainer:
	var tip: Dictionary = Posyandu.tip_for_day(_day)
	var card := _new_card(
		_pick("Kabar Posyandu", "Posyandu Note"),
		Color(0.925, 0.965, 0.93),
		Color(0.65, 0.80, 0.69)
	)
	var body := _body(card)
	_add_body_label(body, String(tip.get("en" if _locale == "en" else "id", "")), BODY_INK, UiScale.TYPE_BODY)
	return card

func _build_recorded_card(save: Dictionary) -> PanelContainer:
	var card := _new_card(
		_pick("Catatan Hari Ini", "Today's Records"),
		Color(0.995, 0.955, 0.84),
		Color(0.78, 0.65, 0.42)
	)
	var body := _body(card)
	var total := int(Posyandu.get_growth_summary(save).get("records_total", 0))
	if not _feedback.is_empty() and bool(_feedback.get("ok", false)):
		_add_body_label(body, _pick(
			"Tepat %d dari %d · +%d XP · +%d semangat" % [int(_feedback.get("correct", 0)), int(_feedback.get("total", _records.size())), int(_feedback.get("xp_gain", 0)), int(_feedback.get("mood_gain", 0))],
			"Correct %d of %d · +%d XP · +%d mood" % [int(_feedback.get("correct", 0)), int(_feedback.get("total", _records.size())), int(_feedback.get("xp_gain", 0)), int(_feedback.get("mood_gain", 0))]
		), INK, UiScale.TYPE_BODY)
	else:
		_add_body_label(body, _pick(
			"Catatan hari ini sudah tersimpan. Kembali besok untuk anak-anak lain.",
			"Today's notes are already saved. Come back tomorrow for other children."
		), INK, UiScale.TYPE_BODY)
	_add_body_label(body, _pick(
		"Catatan tumbuh tersimpan: %d" % total,
		"Growth records saved: %d" % total
	), BODY_INK)
	return card

func _build_records_grid(narrow: bool) -> GridContainer:
	var grid := GridContainer.new()
	grid.columns = 1 if narrow else 3
	grid.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	grid.add_theme_constant_override("h_separation", UiScale.SPACE_2)
	grid.add_theme_constant_override("v_separation", UiScale.SPACE_2)
	for i in range(_records.size()):
		grid.add_child(_build_child_card(i))
	return grid

func _feedback_for(index: int) -> Dictionary:
	if _feedback.is_empty():
		return {}
	var results: Array = _feedback.get("results", [])
	if index < 0 or index >= results.size():
		return {}
	return results[index] as Dictionary

func _build_child_card(index: int) -> PanelContainer:
	var rec: Dictionary = _records[index]
	var result: Dictionary = _feedback_for(index)
	var got_right := bool(result.get("correct", false))
	var card := _new_card(
		String(rec.get("name", "")),
		Color(0.995, 0.985, 0.965),
		Color(0.78, 0.73, 0.64)
	)
	var body := _body(card)
	var prev_text := _kg_text(int(rec.get("weight_prev_g", 0)))
	var now_text := _kg_text(int(rec.get("weight_now_g", 0)))
	_add_body_label(body, _pick(
		"Usia %d bulan · bulan lalu %s · hari ini %s" % [int(rec.get("age_months", 0)), prev_text, now_text],
		"Age %d months · last month %s · today %s" % [int(rec.get("age_months", 0)), prev_text, now_text]
	), BODY_INK)
	if _recorded:
		var expected := String(rec.get("trend", ""))
		if not result.is_empty():
			var given := String(result.get("given", ""))
			_add_body_label(body, _pick(
				"Jawabanmu: %s — %s" % [Posyandu.trend_label(given, _locale), "tepat" if got_right else "belum tepat"],
				"Your answer: %s — %s" % [Posyandu.trend_label(given, _locale), "correct" if got_right else "not yet correct"]
			), GOOD_INK if got_right else BAD_INK)
		_add_body_label(body, _pick(
			"Status benar: %s" % Posyandu.trend_label(expected, _locale),
			"Correct trend: %s" % Posyandu.trend_label(expected, _locale)
		), INK)
	var btn := Button.new()
	btn.custom_minimum_size.y = UiScale.BUTTON_MD
	btn.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	btn.set_meta("posyandu_child_index", index)
	if _recorded:
		var expected_rec := String(rec.get("trend", ""))
		btn.text = _pick("Tercatat: %s" % Posyandu.trend_label(expected_rec, _locale), "Recorded: %s" % Posyandu.trend_label(expected_rec, _locale))
		btn.disabled = true
	else:
		btn.text = _pick("Status: %s" % Posyandu.trend_label(String(_answers[index]), _locale), "Status: %s" % Posyandu.trend_label(String(_answers[index]), _locale))
		btn.pressed.connect(_cycle_child.bind(index))
		_cycle_buttons.append(btn)
	body.add_child(btn)
	return card

func _build_save_area() -> VBoxContainer:
	var wrap := VBoxContainer.new()
	wrap.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	wrap.add_theme_constant_override("separation", UiScale.SPACE_2)
	_add_body_label(wrap, _pick(
		"Tiga jawaban tepat: +%d XP, +%d semangat. Jawaban tetap tersimpan meski belum semua tepat." % [Posyandu.XP_ALL_CORRECT, Posyandu.MOOD_ALL_CORRECT],
		"Three correct answers: +%d XP, +%d mood. Your answers are still recorded if not all are correct." % [Posyandu.XP_ALL_CORRECT, Posyandu.MOOD_ALL_CORRECT]
	), BODY_INK)
	_save_button = Button.new()
	_save_button.custom_minimum_size.y = UiScale.BUTTON_MD
	_save_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_save_button.set_meta("posyandu_action", "save")
	_save_button.text = _pick("Simpan Catatan", "Save Notes")
	_save_button.pressed.connect(_on_save_pressed)
	wrap.add_child(_save_button)
	_refresh_save_button()
	return wrap

func _build_after_note() -> Label:
	var note := Label.new()
	note.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	note.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	note.text = _pick(
		"Kembali besok untuk menimbang anak-anak berikutnya. Catatan rutin membuat perubahan terlihat lebih awal.",
		"Come back tomorrow to weigh the next children. Regular notes help changes show early."
	)
	note.add_theme_font_size_override("font_size", UiScale.TYPE_CAPTION)
	note.add_theme_color_override("font_color", BODY_INK)
	return note

func _kg_text(grams: int) -> String:
	return "%.2f kg" % (float(grams) / 1000.0)

func _cycle_child(index: int) -> void:
	if _recorded or index < 0 or index >= _answers.size():
		return
	var order := ["", "up", "same", "down"]
	var current := order.find(String(_answers[index]))
	if current < 0:
		current = 0
	_answers[index] = order[(current + 1) % order.size()]
	for i in range(_cycle_buttons.size()):
		var btn := _cycle_buttons[i] as Button
		if btn == null:
			continue
		var idx := int(btn.get_meta("posyandu_child_index", -1))
		if idx == index:
			btn.text = _pick(
				"Status: %s" % Posyandu.trend_label(String(_answers[index]), _locale),
				"Status: %s" % Posyandu.trend_label(String(_answers[index]), _locale)
			)
	_refresh_save_button()

func _refresh_save_button() -> void:
	if _save_button == null:
		return
	var complete := true
	for raw in _answers:
		if String(raw) == "":
			complete = false
			break
	_save_button.disabled = not complete

func _on_save_pressed() -> void:
	if _recorded or _save_button == null or _save_button.disabled:
		return
	record_requested.emit(_answers.duplicate())
