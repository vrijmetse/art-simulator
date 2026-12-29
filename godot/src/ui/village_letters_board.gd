class_name ArtVillageLettersBoard
extends VBoxContainer

signal reply_requested(letter_id: String, reply_index: int)

const VillageLetters := preload("res://src/core/village_letters.gd")
const UiScale := preload("res://src/core/ui_scale.gd")

var _locale := "id"
var _save: Dictionary = {}
var _selected_id := ""

func setup(save: Dictionary, locale: String, selected_id: String = "") -> void:
	_save = save
	_locale = "en" if locale == "en" else "id"
	_selected_id = selected_id
	_rebuild()

func _rebuild() -> void:
	for child in get_children():
		remove_child(child)
		child.queue_free()
	size_flags_horizontal = Control.SIZE_EXPAND_FILL
	add_theme_constant_override("separation", UiScale.SPACE_3)
	var day := maxi(1, int(_save.get("day", 1)))
	var unlocked := VillageLetters.unlocked_count(_save, day)
	var summary := _label(
		_pick(
			"Kabar dari rumah datang pelan-pelan. Setiap surat terbuka setelah beberapa hari. Balasan yang tulus akan dijawab oleh keluarga.",
			"News from home arrives slowly. Each letter opens after a few days. A heartfelt reply will be answered by your family."
		),
		Color(0.361, 0.263, 0.188),
		UiScale.TYPE_BODY
	)
	add_child(summary)
	if unlocked <= 0:
		_build_locked()
		return
	var selected_index := unlocked - 1
	if not _selected_id.is_empty():
		var requested := VillageLetters.get_letter_index(_selected_id)
		if requested >= 0 and requested < unlocked:
			selected_index = requested
	var letter: Dictionary = VillageLetters.get_letter(selected_index)
	_selected_id = String(letter.get("id", ""))
	_build_letter(letter, selected_index, unlocked)
	_build_navigation(selected_index, unlocked)

func _build_locked() -> void:
	var card := _new_card(
		_pick("Belum ada surat", "No letters yet"),
		Color(0.995, 0.985, 0.965),
		Color(0.78, 0.73, 0.64)
	)
	var body := _card_body(card)
	_add_label(body,
		_pick(
			"Selesaikan target Kirim Kampung di Bank Desaku untuk mulai menerima kabar dari rumah.",
			"Complete the Village Remittance goal in Bank Desaku to start receiving news from home."
		),
		Color(0.361, 0.263, 0.188),
		UiScale.TYPE_BODY
	)
	add_child(card)

func _build_letter(letter: Dictionary, index: int, unlocked: int) -> void:
	var header := _label(
		_pick("Surat %d dari %d" % [index + 1, unlocked], "Letter %d of %d" % [index + 1, unlocked]),
		Color(0.176, 0.129, 0.094),
		UiScale.TYPE_LABEL
	)
	add_child(header)
	var card := _new_card(
		String(letter.get("title_en" if _locale == "en" else "title_id", "")),
		Color(0.995, 0.985, 0.965),
		Color(0.78, 0.73, 0.64)
	)
	var body := _card_body(card)
	_add_label(
		body,
		_pick("Dari %s" % String(letter.get("sender_id", "")), "From %s" % String(letter.get("sender_en", ""))),
		Color(0.431, 0.337, 0.255),
		UiScale.TYPE_CAPTION
	)
	_add_label(
		body,
		String(letter.get("body_en" if _locale == "en" else "body_id", "")),
		Color(0.31, 0.225, 0.155),
		UiScale.TYPE_BODY
	)
	add_child(card)
	_build_replies(letter)

func _build_replies(letter: Dictionary) -> void:
	var letter_id := String(letter.get("id", ""))
	var replies: Array = letter.get("replies", [])
	var chosen := VillageLetters.get_reply_index(_save, letter_id)
	if chosen >= 0 and chosen < replies.size():
		var chosen_reply: Dictionary = replies[chosen]
		var reply_card := _new_card(
			_pick("Balasanmu", "Your reply"),
			Color(0.93, 0.955, 0.935),
			Color(0.65, 0.80, 0.69)
		)
		var body := _card_body(reply_card)
		_add_label(
			body,
			String(chosen_reply.get("label_en" if _locale == "en" else "label_id", "")),
			Color(0.176, 0.129, 0.094),
			UiScale.TYPE_BODY
		)
		_add_label(
			body,
			_pick("Kabar dari rumah", "News from home"),
			Color(0.145, 0.384, 0.243),
			UiScale.TYPE_CAPTION
		)
		_add_label(
			body,
			String(chosen_reply.get("response_en" if _locale == "en" else "response_id", "")),
			Color(0.31, 0.225, 0.155),
			UiScale.TYPE_BODY
		)
		add_child(reply_card)
		return
	_add_label(
		self,
		_pick(
			"Pilih balasanmu · +%d semangat" % VillageLetters.REPLY_MOOD_GAIN,
			"Choose your reply · +%d mood" % VillageLetters.REPLY_MOOD_GAIN
		),
		Color(0.431, 0.337, 0.255),
		UiScale.TYPE_CAPTION
	)
	for i in range(replies.size()):
		var reply: Dictionary = replies[i]
		var btn := Button.new()
		btn.custom_minimum_size.y = UiScale.BUTTON_MD
		btn.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		btn.text = String(reply.get("label_en" if _locale == "en" else "label_id", ""))
		btn.set_meta("letter_id", letter_id)
		btn.set_meta("letter_reply_index", i)
		btn.pressed.connect(func(): reply_requested.emit(letter_id, i))
		add_child(btn)

func _build_navigation(index: int, unlocked: int) -> void:
	var nav := HBoxContainer.new()
	nav.add_theme_constant_override("separation", UiScale.SPACE_2)
	nav.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	var prev := Button.new()
	prev.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	prev.custom_minimum_size.y = UiScale.BUTTON_MD
	prev.text = _pick("← Surat sebelumnya", "← Previous letter")
	prev.disabled = index <= 0
	prev.set_meta("letters_nav", "prev")
	prev.pressed.connect(func(): _go_to(index - 1))
	nav.add_child(prev)
	var nxt := Button.new()
	nxt.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	nxt.custom_minimum_size.y = UiScale.BUTTON_MD
	nxt.text = _pick("Surat berikutnya →", "Next letter →")
	nxt.disabled = index >= unlocked - 1
	nxt.set_meta("letters_nav", "next")
	nxt.pressed.connect(func(): _go_to(index + 1))
	nav.add_child(nxt)
	add_child(nav)

func _go_to(index: int) -> void:
	var day := maxi(1, int(_save.get("day", 1)))
	var unlocked := VillageLetters.unlocked_count(_save, day)
	if index < 0 or index >= unlocked:
		return
	var letter: Dictionary = VillageLetters.get_letter(index)
	_selected_id = String(letter.get("id", ""))
	_rebuild()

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
	var title := _label(title_text, Color(0.176, 0.129, 0.094), UiScale.TYPE_LABEL)
	col.add_child(title)
	return card

func _card_body(card: PanelContainer) -> VBoxContainer:
	return card.get_node("CardBody") as VBoxContainer

func _add_label(parent: Node, text: String, color: Color, font_size: int) -> Label:
	var label := _label(text, color, font_size)
	parent.add_child(label)
	return label

func _label(text: String, color: Color, font_size: int) -> Label:
	var label := Label.new()
	label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	label.text = text
	label.add_theme_font_size_override("font_size", font_size)
	label.add_theme_color_override("font_color", color)
	return label
