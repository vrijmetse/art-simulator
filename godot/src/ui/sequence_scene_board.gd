class_name ArtSequenceSceneBoard
extends Control

const UiScale := preload("res://src/core/ui_scale.gd")

signal step_pressed(step_label: String)

const BOARD_HEIGHT := 300.0
const INK := Color(0.176, 0.129, 0.094)
const PAPER := Color(1.0, 0.973, 0.933)
const GOLD := Color(0.72, 0.52, 0.24)
const DONE_GREEN := Color(0.28, 0.47, 0.34)
const CARD_BORDER := Color(0.72, 0.58, 0.40)
const KITCHEN_BG := Color(0.925, 0.885, 0.815)
const KITCHEN_BORDER := Color(0.67, 0.57, 0.43)
const GUEST_BG := Color(0.855, 0.905, 0.855)
const GUEST_BORDER := Color(0.48, 0.60, 0.52)
const KITCHEN_ACCENT := Color(0.78, 0.40, 0.20)
const GUEST_ACCENT := Color(0.18, 0.46, 0.33)
const WOOD := Color(0.62, 0.44, 0.27)
const WOOD_DARK := Color(0.40, 0.26, 0.15)
const METAL := Color(0.20, 0.23, 0.23)
const METAL_LIGHT := Color(0.36, 0.40, 0.40)
const FOOD := Color(0.97, 0.93, 0.82)
const GRAIN := Color(0.72, 0.62, 0.43, 0.9)
const SKIN := Color(0.83, 0.63, 0.45)
const HAIR := Color(0.16, 0.11, 0.08)
const STEP_KEYS := [KEY_1, KEY_2, KEY_3, KEY_4, KEY_5]
const CARD_GAP := 8.0
const CARD_HEIGHT := 54.0
const SIDE_PAD := 14.0

var steps: Array = []
var theme_id := "kitchen"
var variant_id := "wok"
var _progress := 0
var _done: Array = []
var _cursor := 0
var _hover_index := -1
var _keyboard_nav := false
var _font: Font
var _emulate_mouse_from_touch := true
var _pad_cursor := ArtPadCursor.new()

func _ready() -> void:
	_emulate_mouse_from_touch = bool(ProjectSettings.get_setting("input_devices/pointing/emulate_mouse_from_touch", true))
	mouse_filter = Control.MOUSE_FILTER_STOP
	focus_mode = Control.FOCUS_ALL
	mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	custom_minimum_size = Vector2(0.0, maxf(custom_minimum_size.y, BOARD_HEIGHT))
	size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_font = get_theme_default_font()
	if _font == null:
		_font = ThemeDB.fallback_font
	resized.connect(queue_redraw)
	focus_entered.connect(queue_redraw)
	focus_exited.connect(queue_redraw)
	mouse_exited.connect(_on_mouse_exited)
	set_process_input(true)
	set_process(true)

func configure(new_steps: Array, new_theme: String, new_variant: String) -> void:
	steps = new_steps.duplicate()
	theme_id = new_theme
	variant_id = new_variant
	_progress = 0
	_done.clear()
	_cursor = 0
	_hover_index = -1
	_keyboard_nav = false
	queue_redraw()

func set_progress(progress: int, done_labels: Array) -> void:
	_progress = clampi(progress, 0, maxi(1, steps.size()))
	_done = done_labels.duplicate()
	queue_redraw()

func step_count() -> int:
	return steps.size()

func get_progress() -> int:
	return _progress

func is_step_done(index: int) -> bool:
	if index < 0 or index >= steps.size():
		return false
	return _done.has(String(steps[index]))

func _columns() -> int:
	var count := maxi(1, steps.size())
	if size.x < 620.0:
		return 2
	if count <= 4:
		return count
	return 3

func _row_count() -> int:
	var count := maxi(1, steps.size())
	return int(ceil(float(count) / float(maxi(1, _columns()))))

func _cards_top() -> float:
	var rows := _row_count()
	var cards_h := float(rows) * CARD_HEIGHT + float(rows - 1) * CARD_GAP
	return size.y - cards_h - 12.0

func _card_rect(index: int) -> Rect2:
	var count := maxi(1, steps.size())
	var cols := _columns()
	var w := (size.x - SIDE_PAD * 2.0 - float(cols - 1) * CARD_GAP) / float(cols)
	var row := int(float(index) / float(cols))
	var col := index % cols
	var items_in_row := mini(cols, count - row * cols)
	var row_w := float(items_in_row) * w + float(items_in_row - 1) * CARD_GAP
	var row_x0 := (size.x - row_w) * 0.5
	return Rect2(row_x0 + float(col) * (w + CARD_GAP), _cards_top() + float(row) * (CARD_HEIGHT + CARD_GAP), w, CARD_HEIGHT)

func card_rects() -> Array:
	var rects: Array = []
	for index in range(steps.size()):
		rects.append(_card_rect(index))
	return rects

func _card_index_at(point: Vector2) -> int:
	for index in range(steps.size()):
		if _card_rect(index).grow(2.0).has_point(point):
			return index
	return -1

func _scene_zone() -> Rect2:
	var top := 8.0
	var bottom := _cards_top() - 8.0
	return Rect2(10.0, top, maxf(0.0, size.x - 20.0), maxf(60.0, bottom - top))

func _emit_step(index: int) -> void:
	if index < 0 or index >= steps.size():
		return
	var label := String(steps[index])
	if _done.has(label):
		return
	_hover_index = -1
	queue_redraw()
	step_pressed.emit(label)

func _move_cursor(delta_index: int) -> void:
	var count := maxi(1, steps.size())
	_cursor = posmod(_cursor + delta_index, count)
	queue_redraw()

func _process(delta: float) -> void:
	if not has_focus():
		return
	var pad := _pad_cursor.poll(delta)
	var move: Vector2 = pad["move"]
	if move.x < 0.0:
		_keyboard_nav = true
		_move_cursor(-1)
	elif move.x > 0.0:
		_keyboard_nav = true
		_move_cursor(1)
	elif move.y < 0.0:
		_keyboard_nav = true
		_move_cursor(-_columns())
	elif move.y > 0.0:
		_keyboard_nav = true
		_move_cursor(_columns())
	if bool(pad["accept"]):
		_emit_step(_cursor)

func _on_mouse_exited() -> void:
	if _hover_index != -1:
		_hover_index = -1
		queue_redraw()

func _gui_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		_keyboard_nav = false
		var hovered := _card_index_at(event.position)
		if hovered != _hover_index:
			_hover_index = hovered
			queue_redraw()
	elif event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		accept_event()
		grab_focus()
		var clicked := _card_index_at(event.position)
		if clicked >= 0:
			_emit_step(clicked)
	elif event is InputEventKey and event.pressed and not event.echo:
		accept_event()
		_keyboard_nav = true
		var key_index := STEP_KEYS.find(event.keycode)
		if key_index >= 0 and key_index < steps.size():
			_emit_step(key_index)
		elif event.keycode == KEY_LEFT or event.keycode == KEY_A:
			_move_cursor(-1)
		elif event.keycode == KEY_RIGHT or event.keycode == KEY_D:
			_move_cursor(1)
		elif event.keycode == KEY_UP or event.keycode == KEY_W:
			_move_cursor(-_columns())
		elif event.keycode == KEY_DOWN or event.keycode == KEY_S:
			_move_cursor(_columns())
		elif event.keycode == KEY_ENTER or event.keycode == KEY_KP_ENTER or event.keycode == KEY_SPACE:
			_emit_step(_cursor)
	elif not _emulate_mouse_from_touch and event is InputEventScreenTouch and event.pressed:
		accept_event()
		grab_focus()
		var tapped := _card_index_at(event.position)
		if tapped >= 0:
			_emit_step(tapped)

func _theme_accent() -> Color:
	return KITCHEN_ACCENT if theme_id == "kitchen" else GUEST_ACCENT

func _draw() -> void:
	if size.x <= 1.0 or size.y <= 1.0:
		return
	var bounds := Rect2(Vector2.ZERO, size)
	var is_kitchen := theme_id == "kitchen"
	draw_style_box(_box(KITCHEN_BG if is_kitchen else GUEST_BG, KITCHEN_BORDER if is_kitchen else GUEST_BORDER, UiScale.RADIUS_LG, 2), bounds)
	var zone := _scene_zone()
	if is_kitchen:
		_draw_kitchen_scene(zone, _progress)
	else:
		_draw_guest_scene(zone, _progress)
	_draw_progress_dots(zone)
	for index in range(steps.size()):
		_draw_card(index, _card_rect(index))
	if has_focus():
		draw_style_box(_box(Color(0, 0, 0, 0), GOLD, UiScale.RADIUS_LG, 3), bounds.grow(-3.0))

func _draw_panel(zone: Rect2, fill: Color, border: Color) -> void:
	draw_style_box(_box(fill, border, UiScale.RADIUS_MD, 1), zone)

func _draw_progress_dots(zone: Rect2) -> void:
	var total := steps.size()
	if total <= 0:
		return
	var gap := 12.0
	var x := zone.end.x - 16.0 - float(total - 1) * gap
	var y := zone.position.y + 15.0
	for index in range(total):
		var color := _theme_accent() if index < _progress else Color(0.55, 0.48, 0.40, 0.35)
		draw_circle(Vector2(x + float(index) * gap, y), 4.0, color)

func _draw_card(index: int, rect: Rect2) -> void:
	var label := String(steps[index])
	var done := _done.has(label)
	var focused := has_focus() and _keyboard_nav and index == _cursor
	var hovered := index == _hover_index
	var fill := Color(0.86, 0.93, 0.85) if done else PAPER
	var border := DONE_GREEN if done else CARD_BORDER
	if focused or hovered:
		border = GOLD
		fill = fill.lightened(0.03)
	draw_style_box(_box(fill, border, UiScale.RADIUS_MD, 3 if (focused or hovered) else 2), rect)
	var show_icon := rect.size.x >= 150.0 and _font != null
	var text_rect := Rect2(rect.position.x + 8.0, rect.position.y + 4.0, rect.size.x - 16.0, rect.size.y - 8.0)
	if show_icon:
		var badge_center := Vector2(rect.position.x + 28.0, rect.get_center().y)
		draw_circle(badge_center, 17.0, Color(0.80, 0.89, 0.80) if done else Color(0.93, 0.88, 0.78))
		_draw_icon(_icon_kind(label), badge_center, 8.5, _theme_accent())
		text_rect = Rect2(rect.position.x + 50.0, rect.position.y + 4.0, rect.size.x - 58.0, rect.size.y - 8.0)
	var text_color := Color(0.16, 0.33, 0.22) if done else INK
	_draw_card_text(label, text_rect, text_color)
	if done:
		var badge := Vector2(rect.end.x - 13.0, rect.position.y + 13.0)
		draw_circle(badge, 8.0, DONE_GREEN)
		draw_line(badge + Vector2(-4.0, 0.0), badge + Vector2(-1.0, 3.0), Color(1.0, 1.0, 1.0), 2.0, true)
		draw_line(badge + Vector2(-1.0, 3.0), badge + Vector2(4.0, -3.0), Color(1.0, 1.0, 1.0), 2.0, true)

func _draw_card_text(text: String, rect: Rect2, color: Color) -> void:
	if _font == null:
		return
	var font_size := UiScale.TYPE_BODY
	if _font.get_string_size(text, HORIZONTAL_ALIGNMENT_LEFT, -1, font_size).x > rect.size.x:
		font_size = UiScale.TYPE_CAPTION
	var lines := _wrap_text(text, font_size, rect.size.x)
	while lines.size() > 2 and font_size > UiScale.TYPE_CAPTION:
		font_size -= 1
		lines = _wrap_text(text, font_size, rect.size.x)
	if lines.size() <= 1:
		draw_string(_font, Vector2(rect.position.x, rect.get_center().y + float(font_size) * 0.35), text, HORIZONTAL_ALIGNMENT_CENTER, rect.size.x, font_size, color)
		return
	var shown := mini(lines.size(), 2)
	for line_index in range(shown):
		var offset := (float(line_index) - float(shown - 1) * 0.5) * (float(font_size) + 3.0)
		var baseline := rect.get_center().y + offset + float(font_size) * 0.35
		draw_string(_font, Vector2(rect.position.x, baseline), String(lines[line_index]), HORIZONTAL_ALIGNMENT_CENTER, rect.size.x, font_size, color)

func _wrap_text(text: String, font_size: int, max_width: float) -> Array:
	if _font == null:
		return [text]
	if _font.get_string_size(text, HORIZONTAL_ALIGNMENT_LEFT, -1, font_size).x <= max_width:
		return [text]
	var words := text.split(" ", false)
	var lines: Array = []
	var current := ""
	for raw_word in words:
		var word := String(raw_word)
		var candidate := word if current == "" else current + " " + word
		if current != "" and _font.get_string_size(candidate, HORIZONTAL_ALIGNMENT_LEFT, -1, font_size).x > max_width:
			lines.append(current)
			current = word
		else:
			current = candidate
	if current != "":
		lines.append(current)
	return lines

func _tokens(low: String) -> PackedStringArray:
	return low.replace(",", " ").replace(".", " ").replace("!", " ").replace("?", " ").split(" ", false)

func _has_any_token(low: String, words: Array) -> bool:
	for raw_token in _tokens(low):
		if words.has(String(raw_token)):
			return true
	return false

func _icon_kind(label: String) -> String:
	var low := label.to_lower()
	if theme_id == "kitchen":
		if _has_any_token(low, ["heat", "panaskan", "minyak", "oil"]):
			return "flame"
		if _has_any_token(low, ["boil", "rebus", "water", "air"]):
			return "pot"
		if _has_any_token(low, ["noodle", "noodles", "mi", "mie"]):
			return "noodle"
		if _has_any_token(low, ["drain", "tiriskan"]):
			return "colander"
		if _has_any_token(low, ["toss", "campur", "seasoning"]):
			return "bowl"
		if _has_any_token(low, ["fry", "tumis", "spices", "spice", "bumbu"]):
			return "spice"
		if _has_any_token(low, ["rice", "nasi"]):
			return "rice"
		if _has_any_token(low, ["stir", "aduk"]):
			return "spoon"
		if _has_any_token(low, ["serve", "sajikan", "plate"]):
			return "plate"
		return "pot"
	if _has_any_token(low, ["open", "buka", "door", "pintu", "invite", "persilakan"]):
		return "door"
	if _has_any_token(low, ["listen", "dengarkan", "greet", "salam", "sapa"]):
		return "speech"
	if _has_any_token(low, ["seat", "duduk", "walk"]):
		return "chair"
	if _has_any_token(low, ["drink", "minuman", "offer", "tawarkan"]):
		return "cup"
	if _has_any_token(low, ["bag", "tas", "take", "ambil"]):
		return "bag"
	if _has_any_token(low, ["table", "meja", "letakkan"]):
		return "table"
	return "speech"

func _draw_icon(kind: String, center: Vector2, u: float, accent: Color) -> void:
	var ink := Color(0.25, 0.19, 0.13)
	match kind:
		"flame":
			var outer := PackedVector2Array([center + Vector2(0.0, -1.25 * u), center + Vector2(0.55 * u, -0.20 * u), center + Vector2(0.78 * u, 0.35 * u), center + Vector2(0.50 * u, 0.95 * u), center + Vector2(0.0, 1.05 * u), center + Vector2(-0.50 * u, 0.95 * u), center + Vector2(-0.78 * u, 0.35 * u), center + Vector2(-0.50 * u, -0.20 * u)])
			draw_colored_polygon(outer, accent)
			var inner := PackedVector2Array([center + Vector2(0.0, -0.45 * u), center + Vector2(0.30 * u, 0.15 * u), center + Vector2(0.32 * u, 0.62 * u), center + Vector2(0.0, 0.82 * u), center + Vector2(-0.32 * u, 0.62 * u), center + Vector2(-0.30 * u, 0.15 * u)])
			draw_colored_polygon(inner, Color(1.0, 0.76, 0.28))
		"pot":
			draw_style_box(_box(accent, accent, UiScale.RADIUS_SM, 0), Rect2(center.x - 0.85 * u, center.y - 0.25 * u, 1.70 * u, 1.0 * u))
			draw_line(center + Vector2(-0.85 * u, 0.0), center + Vector2(-1.25 * u, 0.05 * u), accent, maxf(1.5, 0.14 * u), true)
			draw_line(center + Vector2(0.85 * u, 0.0), center + Vector2(1.25 * u, 0.05 * u), accent, maxf(1.5, 0.14 * u), true)
			draw_line(center + Vector2(-0.75 * u, -0.35 * u), center + Vector2(0.75 * u, -0.35 * u), accent, maxf(1.5, 0.16 * u), true)
			draw_circle(center + Vector2(0.0, -0.55 * u), maxf(1.5, 0.14 * u), accent)
		"spice":
			_ellipse(center + Vector2(0.0, 0.10 * u), 0.95 * u, 0.42 * u, accent)
			_ellipse(center + Vector2(0.0, 0.02 * u), 0.72 * u, 0.30 * u, Color(1.0, 0.88, 0.70))
			for index in range(5):
				draw_circle(center + Vector2(-0.40 * u + float(index) * 0.20 * u, -0.55 * u + float(index % 2) * 0.16 * u), maxf(1.2, 0.10 * u), Color(0.62, 0.26, 0.12))
		"rice":
			_ellipse(center + Vector2(0.0, 0.30 * u), 0.95 * u, 0.48 * u, accent)
			_ellipse(center + Vector2(0.0, 0.02 * u), 0.70 * u, 0.42 * u, Color(1.0, 0.97, 0.88))
			for index in range(4):
				draw_circle(center + Vector2(-0.30 * u + float(index) * 0.20 * u, -0.08 * u + float(index % 2) * 0.16 * u), maxf(1.2, 0.08 * u), GRAIN)
		"noodle":
			_ellipse(center + Vector2(0.0, 0.32 * u), 0.95 * u, 0.46 * u, accent)
			for index in range(4):
				var wobble := PackedVector2Array()
				for step in range(7):
					var t := float(step) / 6.0
					wobble.append(center + Vector2(-0.55 * u + t * 1.10 * u, -0.20 * u + float(index) * 0.13 * u + sin(t * PI * 3.0 + float(index)) * 0.06 * u))
				draw_polyline(wobble, Color(1.0, 0.92, 0.68), maxf(1.2, 0.09 * u), true)
		"spoon":
			draw_line(center + Vector2(-0.55 * u, 0.85 * u), center + Vector2(0.45 * u, -0.35 * u), accent, maxf(1.5, 0.16 * u), true)
			_ellipse(center + Vector2(0.55 * u, -0.62 * u), 0.42 * u, 0.60 * u, accent)
			_ellipse(center + Vector2(0.55 * u, -0.62 * u), 0.25 * u, 0.39 * u, Color(1.0, 0.94, 0.84))
		"plate":
			draw_circle(center, 1.05 * u, accent)
			draw_circle(center, 0.82 * u, PAPER)
			draw_arc(center, 0.58 * u, 0.0, TAU, 28, Color(0.85, 0.68, 0.40), maxf(1.2, 0.10 * u), true)
		"colander":
			_ellipse(center + Vector2(0.0, -0.10 * u), 1.0 * u, 0.32 * u, accent)
			_ellipse(center + Vector2(0.0, 0.25 * u), 0.86 * u, 0.62 * u, accent)
			for index in range(6):
				draw_circle(center + Vector2(-0.45 * u + float(index % 3) * 0.45 * u, 0.10 * u + float(index / 3) * 0.34 * u), maxf(1.0, 0.10 * u), Color(0.15, 0.17, 0.17, 0.75))
		"bowl":
			_ellipse(center + Vector2(0.0, 0.28 * u), 0.98 * u, 0.52 * u, accent)
			_ellipse(center + Vector2(0.0, 0.04 * u), 0.80 * u, 0.34 * u, Color(1.0, 0.94, 0.82))
			for index in range(3):
				draw_line(center + Vector2(-0.35 * u + float(index) * 0.35 * u, -0.42 * u), center + Vector2(-0.30 * u + float(index) * 0.35 * u, 0.0), Color(0.92, 0.72, 0.34), maxf(1.2, 0.10 * u), true)
		"door":
			draw_style_box(_box(WOOD, WOOD_DARK, UiScale.RADIUS_SM, 1), Rect2(center.x - 0.62 * u, center.y - 1.05 * u, 1.24 * u, 2.10 * u))
			draw_line(center + Vector2(0.0, -0.90 * u), center + Vector2(0.0, 0.80 * u), Color(0.32, 0.20, 0.11, 0.55), maxf(1.0, 0.09 * u), true)
			draw_circle(center + Vector2(0.32 * u, 0.10 * u), maxf(1.2, 0.12 * u), GOLD)
		"speech":
			draw_style_box(_box(PAPER, accent, UiScale.RADIUS_MD, 2), Rect2(center.x - 1.05 * u, center.y - 0.78 * u, 2.10 * u, 1.30 * u))
			draw_colored_polygon(PackedVector2Array([center + Vector2(-0.25 * u, 0.48 * u), center + Vector2(0.15 * u, 0.48 * u), center + Vector2(-0.30 * u, 0.95 * u)]), accent)
			for index in range(3):
				draw_circle(center + Vector2(-0.50 * u + float(index) * 0.50 * u, -0.13 * u), maxf(1.2, 0.13 * u), accent)
		"cup":
			draw_style_box(_box(Color(0.93, 0.96, 0.95), accent, UiScale.RADIUS_SM, 1), Rect2(center.x - 0.55 * u, center.y - 0.45 * u, 1.10 * u, 1.35 * u))
			draw_arc(center + Vector2(0.62 * u, 0.10 * u), 0.38 * u, -0.48 * PI, 0.48 * PI, 16, accent, maxf(1.2, 0.14 * u), true)
			draw_line(center + Vector2(-0.25 * u, -0.80 * u), center + Vector2(-0.15 * u, -0.62 * u), Color(1.0, 1.0, 1.0, 0.7), maxf(1.0, 0.09 * u), true)
		"chair":
			draw_line(center + Vector2(-0.55 * u, 0.85 * u), center + Vector2(-0.55 * u, -0.75 * u), accent, maxf(1.5, 0.16 * u), true)
			draw_line(center + Vector2(0.55 * u, 0.85 * u), center + Vector2(0.55 * u, -0.75 * u), accent, maxf(1.5, 0.16 * u), true)
			draw_line(center + Vector2(-0.55 * u, -0.75 * u), center + Vector2(0.55 * u, -0.75 * u), accent, maxf(1.5, 0.16 * u), true)
			draw_line(center + Vector2(-0.75 * u, 0.10 * u), center + Vector2(0.75 * u, 0.10 * u), accent, maxf(2.0, 0.20 * u), true)
		"bag":
			draw_style_box(_box(Color(0.82, 0.68, 0.48), WOOD_DARK, UiScale.RADIUS_SM, 1), Rect2(center.x - 0.68 * u, center.y - 0.35 * u, 1.36 * u, 1.30 * u))
			draw_arc(center + Vector2(0.0, -0.35 * u), 0.42 * u, PI, TAU, 16, WOOD_DARK, maxf(1.5, 0.14 * u), true)
		"table":
			draw_line(center + Vector2(-0.95 * u, -0.20 * u), center + Vector2(0.95 * u, -0.20 * u), WOOD_DARK, maxf(2.0, 0.20 * u), true)
			draw_line(center + Vector2(-0.65 * u, -0.15 * u), center + Vector2(-0.65 * u, 0.80 * u), accent, maxf(1.5, 0.14 * u), true)
			draw_line(center + Vector2(0.65 * u, -0.15 * u), center + Vector2(0.65 * u, 0.80 * u), accent, maxf(1.5, 0.14 * u), true)
			draw_circle(center + Vector2(0.0, -0.42 * u), maxf(1.2, 0.18 * u), Color(1.0, 0.90, 0.66))
		_:
			draw_circle(center, 0.55 * u, accent)

func _draw_kitchen_scene(zone: Rect2, stage: int) -> void:
	_draw_panel(zone, Color(0.965, 0.93, 0.86, 0.72), Color(0.80, 0.69, 0.52, 0.55))
	_draw_tiles(zone, Color(0.55, 0.40, 0.24, 0.07))
	var floor_y := zone.end.y - 12.0
	draw_line(Vector2(zone.position.x + 10.0, floor_y), Vector2(zone.end.x - 10.0, floor_y), WOOD_DARK, 3.0, true)
	if variant_id == "pot":
		_draw_noodle_scene(zone, stage, floor_y)
	else:
		_draw_wok_scene(zone, stage, floor_y)

func _draw_tiles(zone: Rect2, color: Color) -> void:
	var x := zone.position.x + 26.0
	while x < zone.end.x - 12.0:
		draw_line(Vector2(x, zone.position.y + 8.0), Vector2(x, zone.end.y - 14.0), color, 1.0)
		x += 36.0
	var y := zone.position.y + 30.0
	while y < zone.end.y - 12.0:
		draw_line(Vector2(zone.position.x + 12.0, y), Vector2(zone.end.x - 12.0, y), color, 1.0)
		y += 34.0

func _flame_shape(center: Vector2, u: float, height: float, color: Color) -> void:
	var pts := PackedVector2Array([center + Vector2(0.0, -height), center + Vector2(u * 0.55, -u * 0.25), center + Vector2(u * 0.65, u * 0.10), center + Vector2(0.0, u * 0.22), center + Vector2(-u * 0.65, u * 0.10), center + Vector2(-u * 0.55, -u * 0.25)])
	draw_colored_polygon(pts, color)

func _draw_flames(center: Vector2, u: float, strength: float) -> void:
	var amount := clampf(strength, 0.35, 1.2)
	for index in range(3):
		var x := center.x + float(index - 1) * u * 0.60
		var height := u * (0.45 + 0.25 * amount) * (0.75 if index != 1 else 1.0)
		_flame_shape(Vector2(x, center.y), u * 0.55, height, Color(0.93, 0.46, 0.16, 0.92))
		_flame_shape(Vector2(x, center.y), u * 0.32, height * 0.62, Color(1.0, 0.78, 0.30, 0.95))

func _draw_steam(center: Vector2, u: float) -> void:
	for index in range(3):
		var sx := center.x + float(index - 1) * u * 0.45
		var pts := PackedVector2Array()
		for step in range(9):
			var t := float(step) / 8.0
			pts.append(Vector2(sx + sin(t * PI * 2.0 + float(index) * 1.4) * u * 0.14, center.y - t * u * 0.90))
		draw_polyline(pts, Color(1.0, 1.0, 1.0, 0.42), maxf(2.0, u * 0.07), true)

func _draw_ingredient_board(cx: float, base_y: float, u: float, stage: int) -> void:
	draw_style_box(_box(WOOD, WOOD_DARK, UiScale.RADIUS_SM, 1), Rect2(cx - u * 2.5, base_y - u * 0.65, u * 5.0, u * 0.65))
	if stage < 1:
		_draw_oil_bottle(Vector2(cx - u * 1.75, base_y - u * 0.70), u * 0.62)
	if stage < 2:
		_draw_small_bowl(Vector2(cx - u * 0.25, base_y - u * 0.80), u * 0.72, Color(0.85, 0.62, 0.20))
	if stage < 3:
		_draw_small_bowl(Vector2(cx + u * 1.35, base_y - u * 0.80), u * 0.78, Color(0.97, 0.93, 0.82))

func _draw_oil_bottle(center: Vector2, u: float) -> void:
	draw_style_box(_box(Color(0.90, 0.67, 0.22), Color(0.58, 0.40, 0.12), UiScale.RADIUS_SM, 1), Rect2(center.x - u * 0.40, center.y - u * 0.55, u * 0.80, u * 1.35))
	draw_style_box(_box(Color(0.86, 0.62, 0.18), Color(0.58, 0.40, 0.12), UiScale.RADIUS_SM, 1), Rect2(center.x - u * 0.22, center.y - u * 1.05, u * 0.44, u * 0.58))
	draw_style_box(_box(WOOD_DARK, WOOD_DARK, UiScale.RADIUS_SM, 0), Rect2(center.x - u * 0.24, center.y - u * 1.18, u * 0.48, u * 0.20))
	draw_line(Vector2(center.x - u * 0.20, center.y + u * 0.20), Vector2(center.x + u * 0.20, center.y + u * 0.20), Color(1.0, 0.94, 0.80, 0.75), maxf(1.5, u * 0.10), true)

func _draw_small_bowl(center: Vector2, u: float, food: Color) -> void:
	_ellipse(center + Vector2(0.0, u * 0.18), u * 0.85, u * 0.40, Color(0.30, 0.22, 0.16))
	_ellipse(center, u * 0.70, u * 0.28, food)
	if food.r > 0.92:
		for index in range(4):
			draw_circle(center + Vector2(-u * 0.35 + float(index) * u * 0.22, -u * 0.10 + float(index % 2) * u * 0.16), maxf(1.0, u * 0.07), GRAIN)

func _draw_wok_scene(zone: Rect2, stage: int, floor_y: float) -> void:
	var u := minf(zone.size.x * 0.17, zone.size.y * 0.34)
	if u <= 4.0:
		return
	var cx := zone.position.x + zone.size.x * 0.58
	var cy := floor_y - zone.size.y * 0.40
	_draw_ingredient_board(zone.position.x + zone.size.x * 0.13, floor_y - 2.0, u * 0.78, stage)
	_ellipse(Vector2(cx, floor_y - 2.0), u * 1.85, u * 0.28, Color(0.20, 0.14, 0.08, 0.18))
	_draw_flames(Vector2(cx, floor_y - 4.0), u * 0.95, 0.45 + 0.12 * float(stage))
	draw_line(Vector2(cx + u * 1.35, cy + u * 0.05), Vector2(cx + u * 2.35, cy - u * 0.30), WOOD_DARK, maxf(3.0, u * 0.16), true)
	_ellipse(Vector2(cx, cy), u * 1.85, u * 0.62, Color(0.16, 0.18, 0.18))
	_ellipse(Vector2(cx, cy - u * 0.05), u * 1.70, u * 0.53, Color(0.25, 0.28, 0.28))
	_ellipse(Vector2(cx, cy - u * 0.10), u * 1.56, u * 0.42, Color(0.10, 0.11, 0.11))
	if stage >= 1:
		_ellipse(Vector2(cx, cy - u * 0.12), u * 0.85, u * 0.15, Color(0.85, 0.62, 0.16, 0.75))
	if stage >= 2:
		for index in range(9):
			var sx := cx - u * 0.60 + float(index % 5) * u * 0.30
			var sy := cy - u * 0.18 + float(index / 5) * u * 0.16
			draw_circle(Vector2(sx, sy), maxf(1.5, u * 0.06), Color(0.76, 0.30, 0.12))
	if stage >= 3:
		var grow := clampf(float(stage - 2) / 2.0, 0.35, 1.0)
		_ellipse(Vector2(cx, cy - u * 0.14), u * 1.15 * grow, u * 0.27 * grow, FOOD)
		for index in range(8):
			var gx := cx - u * 0.80 + float(index % 4) * u * 0.52
			var gy := cy - u * 0.22 + float(index / 4) * u * 0.18
			_ellipse(Vector2(gx, gy), maxf(1.5, u * 0.06), maxf(1.0, u * 0.035), GRAIN)
	if stage >= 4:
		draw_line(Vector2(cx + u * 0.55, cy - u * 0.16), Vector2(cx + u * 1.30, cy - u * 0.95), WOOD_DARK, maxf(3.0, u * 0.14), true)
		_ellipse(Vector2(cx + u * 0.36, cy - u * 0.12), u * 0.35, u * 0.12, WOOD)
	if stage >= 3:
		_draw_steam(Vector2(cx, cy - u * 0.62), u)

func _draw_noodle_scene(zone: Rect2, stage: int, floor_y: float) -> void:
	var u := minf(zone.size.x * 0.14, zone.size.y * 0.34)
	if u <= 4.0:
		return
	var cx := zone.position.x + zone.size.x * 0.5
	_ellipse(Vector2(cx, floor_y - 2.0), u * 1.75, u * 0.26, Color(0.20, 0.14, 0.08, 0.18))
	_draw_flames(Vector2(cx, floor_y - 4.0), u * 0.95, 0.55 + 0.14 * float(stage))
	if stage >= 4:
		_draw_noodle_bowl(Vector2(cx, floor_y - u * 0.25), u)
	elif stage >= 3:
		_draw_colander(Vector2(cx, floor_y - u * 0.30), u)
	else:
		_draw_pot_art(Vector2(cx, floor_y), u, stage)

func _draw_pot_art(center: Vector2, u: float, stage: int) -> void:
	var pot := Rect2(center.x - u * 0.95, center.y - u * 1.05, u * 1.90, u * 0.95)
	draw_style_box(_box(METAL, Color(0.10, 0.12, 0.12), UiScale.RADIUS_SM, 2), pot)
	draw_style_box(_box(METAL_LIGHT, Color(0.16, 0.18, 0.18), UiScale.RADIUS_SM, 1), Rect2(pot.position.x - 4.0, pot.position.y - 6.0, pot.size.x + 8.0, 12.0))
	draw_line(Vector2(center.x - u * 1.15, center.y - u * 0.80), Vector2(center.x - u * 0.95, center.y - u * 0.80), Color(0.15, 0.17, 0.17), maxf(3.0, u * 0.10), true)
	draw_line(Vector2(center.x + u * 0.95, center.y - u * 0.80), Vector2(center.x + u * 1.15, center.y - u * 0.80), Color(0.15, 0.17, 0.17), maxf(3.0, u * 0.10), true)
	_ellipse(Vector2(center.x, center.y - u * 1.02), u * 0.88, u * 0.16, Color(0.72, 0.82, 0.84))
	if stage >= 1:
		for index in range(7):
			var bx := center.x - u * 0.62 + float(index % 4) * u * 0.40
			var by := center.y - u * 1.02 - float(index / 4) * u * 0.22
			draw_arc(Vector2(bx, by), u * 0.10, 0.0, TAU, 12, Color(1.0, 1.0, 1.0, 0.75), 1.5, true)
	if stage >= 2:
		for index in range(4):
			var wobble := PackedVector2Array()
			for step in range(7):
				var t := float(step) / 6.0
				wobble.append(Vector2(center.x - u * 0.68 + t * u * 1.36, center.y - u * 1.06 + float(index) * u * 0.05 + sin(t * PI * 3.0 + float(index)) * u * 0.04))
			draw_polyline(wobble, Color(1.0, 0.92, 0.68), maxf(2.0, u * 0.07), true)
	if stage >= 1:
		_draw_steam(Vector2(center.x, center.y - u * 1.25), u * 0.85)

func _draw_colander(center: Vector2, u: float) -> void:
	_ellipse(center + Vector2(0.0, u * 0.10), u * 1.15, u * 0.72, Color(0.20, 0.22, 0.22))
	_ellipse(center + Vector2(0.0, -u * 0.30), u * 1.15, u * 0.38, Color(0.62, 0.68, 0.68))
	for index in range(9):
		draw_circle(center + Vector2(-u * 0.70 + float(index % 3) * u * 0.70, -u * 0.10 + float(index / 3) * u * 0.28), maxf(1.5, u * 0.075), Color(0.12, 0.13, 0.13, 0.8))
	for index in range(4):
		var wobble := PackedVector2Array()
		for step in range(7):
			var t := float(step) / 6.0
			wobble.append(center + Vector2(-u * 0.72 + t * u * 1.44, -u * 0.28 + float(index) * u * 0.06 + sin(t * PI * 3.0 + float(index)) * u * 0.05))
		draw_polyline(wobble, Color(1.0, 0.92, 0.68), maxf(2.0, u * 0.07), true)
	draw_line(center + Vector2(-u * 1.15, -u * 0.55), center + Vector2(-u * 1.50, -u * 0.80), Color(0.20, 0.22, 0.22), maxf(3.0, u * 0.10), true)
	_draw_steam(center + Vector2(0.0, -u * 0.55), u * 0.8)

func _draw_noodle_bowl(center: Vector2, u: float) -> void:
	_ellipse(center + Vector2(0.0, u * 0.18), u * 1.25, u * 0.52, Color(0.20, 0.22, 0.22))
	_ellipse(center + Vector2(0.0, -u * 0.02), u * 1.12, u * 0.44, Color(0.94, 0.90, 0.80))
	for index in range(4):
		var wobble := PackedVector2Array()
		for step in range(7):
			var t := float(step) / 6.0
			wobble.append(center + Vector2(-u * 0.72 + t * u * 1.44, -u * 0.20 + float(index) * u * 0.09 + sin(t * PI * 3.0 + float(index)) * u * 0.05))
		draw_polyline(wobble, Color(0.92, 0.72, 0.34), maxf(2.0, u * 0.07), true)
	for index in range(5):
		draw_circle(center + Vector2(-u * 0.55 + float(index) * u * 0.28, -u * 0.35 + float(index % 2) * u * 0.12), maxf(2.0, u * 0.075), Color(0.34, 0.58, 0.28))
	draw_circle(center + Vector2(u * 0.30, -u * 0.30), maxf(2.0, u * 0.08), Color(0.82, 0.26, 0.16))
	_draw_steam(center + Vector2(0.0, -u * 0.50), u * 0.85)

func _draw_guest_scene(zone: Rect2, stage: int) -> void:
	_draw_panel(zone, Color(0.94, 0.96, 0.90, 0.74), Color(0.68, 0.78, 0.69, 0.6))
	var floor_y := zone.end.y - 14.0
	draw_line(Vector2(zone.position.x + 10.0, floor_y), Vector2(zone.end.x - 10.0, floor_y), Color(0.42, 0.52, 0.44), 3.0, true)
	draw_line(Vector2(zone.position.x + 10.0, floor_y - 8.0), Vector2(zone.end.x - 10.0, floor_y - 8.0), Color(0.55, 0.63, 0.55, 0.35), 2.0, true)
	_draw_wall_picture(zone, floor_y)
	var door_h := minf(zone.size.y * 0.72, 128.0)
	var door_w := minf(zone.size.x * 0.14, 66.0)
	var door_rect := Rect2(zone.position.x + zone.size.x * 0.11, floor_y - door_h, door_w, door_h)
	var opened := variant_id == "door_bag" or stage >= 1
	_draw_door_art(door_rect, opened)
	_draw_door_mat(Vector2(door_rect.get_center().x, floor_y + 4.0), door_w * 0.9)
	var u := clampf(zone.size.y * 0.16, 18.0, 34.0)
	var total := maxi(1, steps.size())
	var door_round := variant_id != "door_bag"
	var speech_at := 2 if door_round else 1
	var inside_at := 3 if door_round else 2
	var seated := stage >= total
	var guest_visible := opened and (not door_round or stage >= 1)
	var chair_x := zone.position.x + zone.size.x * 0.85
	var table_x := zone.position.x + zone.size.x * 0.68
	if zone.size.y >= 110.0:
		_draw_plant(Vector2(zone.end.x - 28.0, floor_y), u * 0.95)
	_draw_chair_art(Vector2(chair_x, floor_y), u)
	_draw_table_art(Vector2(table_x, floor_y), u)
	if variant_id == "door_bag" and stage >= 3:
		_draw_bag_art(Vector2(table_x, floor_y - u * 1.55), u * 0.52)
	if door_round and stage >= total - 1:
		_draw_cup_art(Vector2(table_x + u * 0.28, floor_y - u * 1.62), u * 0.36, true)
	elif not door_round:
		_draw_cup_art(Vector2(table_x + u * 0.28, floor_y - u * 1.62), u * 0.36, true)
	var guest_x := door_rect.get_center().x + door_w * 0.35
	if seated:
		guest_x = chair_x
	elif stage >= inside_at:
		guest_x = zone.position.x + zone.size.x * 0.55
	if guest_visible:
		_draw_guest_art(Vector2(guest_x, floor_y), u, seated, not door_round)
	if variant_id == "door_bag" and stage < 2 and guest_visible:
		_draw_bag_art(Vector2(guest_x + u * 0.95, floor_y - u * 1.10), u * 0.48)
	if guest_visible and stage >= speech_at and zone.size.y >= 110.0:
		_draw_speech_bubble(Vector2(guest_x, floor_y - u * 4.35), u)

func _draw_wall_picture(zone: Rect2, floor_y: float) -> void:
	if zone.size.y < 110.0:
		return
	var width := minf(zone.size.x * 0.17, 92.0)
	var height := minf(zone.size.y * 0.40, 58.0)
	var center := Vector2(zone.position.x + zone.size.x * 0.44, floor_y - zone.size.y * 0.55)
	var frame := Rect2(center.x - width * 0.5, center.y - height * 0.5, width, height)
	draw_style_box(_box(Color(0.99, 0.95, 0.85), Color(0.50, 0.36, 0.20), UiScale.RADIUS_SM, 3), frame)
	var inner := frame.grow(-6.0)
	draw_rect(inner, Color(0.72, 0.84, 0.80))
	var hill := PackedVector2Array([Vector2(inner.position.x, inner.end.y), Vector2(inner.position.x + inner.size.x * 0.38, inner.position.y + inner.size.y * 0.42), Vector2(inner.position.x + inner.size.x * 0.65, inner.end.y), Vector2(inner.end.x, inner.end.y), Vector2(inner.end.x, inner.position.y + inner.size.y * 0.58), Vector2(inner.position.x + inner.size.x * 0.82, inner.end.y)])
	draw_colored_polygon(hill, Color(0.34, 0.54, 0.40))
	draw_circle(Vector2(inner.position.x + inner.size.x * 0.74, inner.position.y + inner.size.y * 0.28), inner.size.y * 0.12, Color(0.94, 0.72, 0.28))

func _draw_door_art(rect: Rect2, opened: bool) -> void:
	draw_style_box(_box(Color(0.30, 0.20, 0.12), Color(0.20, 0.13, 0.08), UiScale.RADIUS_SM, 2), rect.grow(5.0))
	if opened:
		draw_style_box(_box(Color(0.27, 0.23, 0.18), Color(0.16, 0.12, 0.08), UiScale.RADIUS_SM, 2), rect)
		var leaf_w := rect.size.x * 0.42
		var leaf := PackedVector2Array([Vector2(rect.position.x, rect.position.y), Vector2(rect.position.x - leaf_w, rect.position.y + rect.size.y * 0.04), Vector2(rect.position.x - leaf_w, rect.end.y - rect.size.y * 0.04), Vector2(rect.position.x, rect.end.y)])
		draw_colored_polygon(leaf, WOOD)
		draw_polyline(PackedVector2Array([leaf[0], leaf[1], leaf[2], leaf[3]]), WOOD_DARK, 2.0, true)
		draw_circle(Vector2(rect.position.x - leaf_w * 0.72, rect.position.y + rect.size.y * 0.52), 3.0, GOLD)
	else:
		draw_style_box(_box(WOOD, WOOD_DARK, UiScale.RADIUS_SM, 2), rect)
		draw_style_box(_box(Color(0.55, 0.38, 0.22), Color(0.34, 0.22, 0.12), UiScale.RADIUS_SM, 1), rect.grow(-8.0))
		draw_line(Vector2(rect.get_center().x, rect.position.y + 12.0), Vector2(rect.get_center().x, rect.end.y - 12.0), Color(0.30, 0.19, 0.10, 0.6), 2.0, true)
		draw_circle(Vector2(rect.end.x - 12.0, rect.position.y + rect.size.y * 0.55), 4.0, GOLD)

func _draw_door_mat(center: Vector2, width: float) -> void:
	draw_style_box(_box(Color(0.72, 0.54, 0.32), WOOD_DARK, UiScale.RADIUS_SM, 1), Rect2(center.x - width * 0.5, center.y - 4.0, width, 16.0))
	for index in range(3):
		draw_line(Vector2(center.x - width * 0.32 + float(index) * width * 0.28, center.y + 1.0), Vector2(center.x - width * 0.32 + float(index) * width * 0.28, center.y + 7.0), Color(0.45, 0.30, 0.16, 0.55), 2.0)

func _draw_plant(base: Vector2, u: float) -> void:
	draw_style_box(_box(Color(0.72, 0.44, 0.28), WOOD_DARK, UiScale.RADIUS_SM, 1), Rect2(base.x - u * 0.36, base.y - u * 0.62, u * 0.72, u * 0.62))
	draw_line(Vector2(base.x, base.y - u * 0.62), Vector2(base.x, base.y - u * 1.35), Color(0.20, 0.42, 0.24), maxf(2.0, u * 0.08), true)
	for index in range(4):
		var side := -1.0 if index % 2 == 0 else 1.0
		var leaf_center := Vector2(base.x + side * u * 0.30, base.y - u * 0.92 - float(index) * u * 0.20)
		_ellipse(leaf_center, u * 0.34, u * 0.16, Color(0.24, 0.48, 0.28))
		draw_line(Vector2(base.x, base.y - u * 0.80 - float(index) * u * 0.17), leaf_center, Color(0.18, 0.36, 0.22), maxf(1.0, u * 0.05), true)

func _draw_chair_art(base: Vector2, u: float) -> void:
	var seat_y := base.y - u * 0.85
	draw_style_box(_box(WOOD, WOOD_DARK, UiScale.RADIUS_SM, 1), Rect2(base.x - u * 0.62, seat_y - u * 1.75, u * 0.16, u * 1.75))
	draw_style_box(_box(WOOD, WOOD_DARK, UiScale.RADIUS_SM, 1), Rect2(base.x - u * 0.62, seat_y - u * 0.18, u * 1.24, u * 0.22))
	draw_line(Vector2(base.x - u * 0.50, seat_y), Vector2(base.x - u * 0.50, base.y), WOOD_DARK, maxf(2.0, u * 0.10), true)
	draw_line(Vector2(base.x + u * 0.50, seat_y), Vector2(base.x + u * 0.50, base.y), WOOD_DARK, maxf(2.0, u * 0.10), true)

func _draw_table_art(base: Vector2, u: float) -> void:
	var top_y := base.y - u * 1.45
	draw_style_box(_box(WOOD, WOOD_DARK, UiScale.RADIUS_SM, 1), Rect2(base.x - u * 0.78, top_y, u * 1.56, u * 0.18))
	draw_line(Vector2(base.x - u * 0.60, top_y), Vector2(base.x - u * 0.60, base.y), WOOD_DARK, maxf(2.0, u * 0.09), true)
	draw_line(Vector2(base.x + u * 0.60, top_y), Vector2(base.x + u * 0.60, base.y), WOOD_DARK, maxf(2.0, u * 0.09), true)

func _draw_guest_art(base: Vector2, u: float, seated: bool, has_bag: bool) -> void:
	var outfit := Color(0.68, 0.36, 0.30) if has_bag else Color(0.72, 0.52, 0.22)
	if has_bag:
		outfit = Color(0.26, 0.48, 0.42)
	if seated:
		var body := Rect2(base.x - u * 0.55, base.y - u * 2.20, u * 1.10, u * 1.40)
		draw_style_box(_box(outfit, Color(0.20, 0.14, 0.10, 0.5), UiScale.RADIUS_MD, 1), body)
		draw_line(Vector2(base.x - u * 0.45, base.y - u * 0.85), Vector2(base.x - u * 0.70, base.y - u * 0.25), outfit, maxf(3.0, u * 0.20), true)
		draw_line(Vector2(base.x + u * 0.40, base.y - u * 0.90), Vector2(base.x + u * 1.00, base.y - u * 0.55), outfit, maxf(3.0, u * 0.18), true)
		_draw_guest_head(Vector2(base.x, base.y - u * 2.78), u)
	else:
		var skirt := Rect2(base.x - u * 0.62, base.y - u * 1.55, u * 1.24, u * 1.10)
		draw_style_box(_box(outfit, Color(0.20, 0.14, 0.10, 0.5), UiScale.RADIUS_MD, 1), skirt)
		draw_line(Vector2(base.x - u * 0.30, base.y - u * 1.45), Vector2(base.x - u * 0.32, base.y - u * 0.10), SKIN.darkened(0.18), maxf(3.0, u * 0.20), true)
		draw_line(Vector2(base.x + u * 0.30, base.y - u * 1.45), Vector2(base.x + u * 0.32, base.y - u * 0.10), SKIN.darkened(0.18), maxf(3.0, u * 0.20), true)
		draw_line(Vector2(base.x - u * 0.72, base.y - u * 2.20), Vector2(base.x - u * 1.05, base.y - u * 1.70), outfit, maxf(3.0, u * 0.19), true)
		draw_line(Vector2(base.x + u * 0.72, base.y - u * 2.20), Vector2(base.x + u * 1.00, base.y - u * 1.75), outfit, maxf(3.0, u * 0.19), true)
		_draw_guest_head(Vector2(base.x, base.y - u * 2.95), u)

func _draw_guest_head(center: Vector2, u: float) -> void:
	draw_circle(center, u * 0.50, SKIN)
	draw_arc(center + Vector2(0.0, -u * 0.10), u * 0.52, PI, TAU, 18, HAIR, maxf(4.0, u * 0.30), true)
	draw_circle(center + Vector2(-u * 0.18, -u * 0.02), maxf(1.4, u * 0.05), Color(0.16, 0.11, 0.08))
	draw_circle(center + Vector2(u * 0.18, -u * 0.02), maxf(1.4, u * 0.05), Color(0.16, 0.11, 0.08))
	draw_arc(center + Vector2(0.0, u * 0.10), u * 0.18, 0.15 * PI, 0.85 * PI, 10, Color(0.45, 0.22, 0.16), maxf(1.5, u * 0.06), true)

func _draw_cup_art(center: Vector2, u: float, steam: bool) -> void:
	draw_style_box(_box(Color(0.93, 0.96, 0.95), GUEST_ACCENT, UiScale.RADIUS_SM, 1), Rect2(center.x - u * 0.55, center.y - u * 0.45, u * 1.10, u * 1.35))
	draw_arc(center + Vector2(u * 0.62, u * 0.10), u * 0.38, -0.48 * PI, 0.48 * PI, 16, GUEST_ACCENT, maxf(1.5, u * 0.14), true)
	if steam:
		for index in range(2):
			draw_arc(center + Vector2(-u * 0.18 + float(index) * u * 0.36, -u * 0.72), u * 0.22, 0.1 * PI, 0.9 * PI, 10, Color(1.0, 1.0, 1.0, 0.55), maxf(1.2, u * 0.08), true)

func _draw_bag_art(center: Vector2, u: float) -> void:
	draw_style_box(_box(Color(0.82, 0.68, 0.48), WOOD_DARK, UiScale.RADIUS_SM, 1), Rect2(center.x - u * 0.68, center.y - u * 0.35, u * 1.36, u * 1.30))
	draw_arc(center + Vector2(0.0, -u * 0.35), u * 0.42, PI, TAU, 16, WOOD_DARK, maxf(2.0, u * 0.14), true)

func _draw_speech_bubble(center: Vector2, u: float) -> void:
	var bubble := Rect2(center.x - u * 0.85, center.y - u * 0.50, u * 1.70, u * 0.90)
	draw_style_box(_box(PAPER, GUEST_ACCENT, UiScale.RADIUS_MD, 2), bubble)
	draw_colored_polygon(PackedVector2Array([center + Vector2(-u * 0.10, u * 0.38), center + Vector2(u * 0.22, u * 0.38), center + Vector2(-u * 0.20, u * 0.75)]), GUEST_ACCENT)
	for index in range(3):
		draw_circle(center + Vector2(-u * 0.40 + float(index) * u * 0.40, -u * 0.04), maxf(1.5, u * 0.09), GUEST_ACCENT)

func _ellipse(center: Vector2, rx: float, ry: float, color: Color) -> void:
	var pts := PackedVector2Array()
	for i in range(28):
		var a := TAU * float(i) / 28.0
		pts.append(center + Vector2(cos(a) * rx, sin(a) * ry))
	draw_colored_polygon(pts, color)

func _box(color: Color, border: Color, radius: int, border_width: int) -> StyleBoxFlat:
	var box := StyleBoxFlat.new()
	box.bg_color = color
	box.set_border_width_all(border_width)
	box.border_color = border
	box.set_corner_radius_all(radius)
	return box
