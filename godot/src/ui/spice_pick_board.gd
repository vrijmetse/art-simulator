class_name ArtSpicePickBoard
extends Control

const UiScale := preload("res://src/core/ui_scale.gd")

signal chosen(option_index: int)

const BOARD_HEIGHT := 300.0
const INK := Color(0.176, 0.129, 0.094)
const PAPER := Color(1.0, 0.973, 0.933)
const GOLD := Color(0.72, 0.52, 0.24)
const BG := Color(0.925, 0.885, 0.815)
const BG_BORDER := Color(0.67, 0.57, 0.43)
const SIDE_PAD := 10.0
const GAP := 8.0
const OPTION_KEYS := [KEY_1, KEY_2, KEY_3]

var options: Array = []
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

func configure(new_options: Array) -> void:
	options = new_options.duplicate()
	_cursor = 0
	_hover_index = -1
	_keyboard_nav = false
	queue_redraw()

func option_count() -> int:
	return options.size()

func _columns() -> int:
	var count := maxi(1, options.size())
	if size.x >= 600.0 and count <= 3:
		return count
	return 1

func _row_count() -> int:
	var count := maxi(1, options.size())
	return int(ceil(float(count) / float(maxi(1, _columns()))))

func _option_rect(index: int) -> Rect2:
	var count := maxi(1, options.size())
	var cols := _columns()
	var rows := _row_count()
	var slot_w := (size.x - SIDE_PAD * 2.0 - float(cols - 1) * GAP) / float(cols)
	var slot_h := (size.y - SIDE_PAD * 2.0 - float(rows - 1) * GAP) / float(maxi(1, rows))
	var row := int(float(index) / float(cols))
	var col := index % cols
	var items_in_row := mini(cols, count - row * cols)
	var row_w := float(items_in_row) * slot_w + float(items_in_row - 1) * GAP
	var row_x0 := (size.x - row_w) * 0.5
	return Rect2(row_x0 + float(col) * (slot_w + GAP), SIDE_PAD + float(row) * (slot_h + GAP), slot_w, slot_h)

func option_rects() -> Array:
	var rects: Array = []
	for index in range(options.size()):
		rects.append(_option_rect(index))
	return rects

func _option_index_at(point: Vector2) -> int:
	for index in range(options.size()):
		if _option_rect(index).grow(2.0).has_point(point):
			return index
	return -1

func _emit_choice(index: int) -> void:
	if index < 0 or index >= options.size():
		return
	_hover_index = -1
	queue_redraw()
	chosen.emit(index)

func _move_cursor(delta_index: int) -> void:
	var count := maxi(1, options.size())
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
		_emit_choice(_cursor)

func _on_mouse_exited() -> void:
	if _hover_index != -1:
		_hover_index = -1
		queue_redraw()

func _gui_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		_keyboard_nav = false
		var hovered := _option_index_at(event.position)
		if hovered != _hover_index:
			_hover_index = hovered
			queue_redraw()
	elif event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		accept_event()
		grab_focus()
		var clicked := _option_index_at(event.position)
		if clicked >= 0:
			_emit_choice(clicked)
	elif event is InputEventKey and event.pressed and not event.echo:
		accept_event()
		_keyboard_nav = true
		var key_index := OPTION_KEYS.find(event.keycode)
		if key_index >= 0 and key_index < options.size():
			_emit_choice(key_index)
		elif event.keycode == KEY_LEFT or event.keycode == KEY_A:
			_move_cursor(-1)
		elif event.keycode == KEY_RIGHT or event.keycode == KEY_D:
			_move_cursor(1)
		elif event.keycode == KEY_UP or event.keycode == KEY_W:
			_move_cursor(-_columns())
		elif event.keycode == KEY_DOWN or event.keycode == KEY_S:
			_move_cursor(_columns())
		elif event.keycode == KEY_ENTER or event.keycode == KEY_KP_ENTER or event.keycode == KEY_SPACE:
			_emit_choice(_cursor)
	elif not _emulate_mouse_from_touch and event is InputEventScreenTouch and event.pressed:
		accept_event()
		grab_focus()
		var tapped := _option_index_at(event.position)
		if tapped >= 0:
			_emit_choice(tapped)

func _draw() -> void:
	if size.x <= 1.0 or size.y <= 1.0:
		return
	var bounds := Rect2(Vector2.ZERO, size)
	draw_style_box(_box(BG, BG_BORDER, UiScale.RADIUS_LG, 2), bounds)
	_draw_mat(bounds)
	for index in range(options.size()):
		_draw_option(index, _option_rect(index))
	if has_focus():
		draw_style_box(_box(Color(0, 0, 0, 0), GOLD, UiScale.RADIUS_LG, 3), bounds.grow(-3.0))

func _draw_mat(bounds: Rect2) -> void:
	var y := bounds.position.y + 24.0
	while y < bounds.end.y - 14.0:
		draw_line(Vector2(bounds.position.x + 14.0, y), Vector2(bounds.end.x - 14.0, y), Color(0.55, 0.40, 0.24, 0.06), 1.0)
		y += 18.0

func _draw_option(index: int, rect: Rect2) -> void:
	var focused := has_focus() and _keyboard_nav and index == _cursor
	var hovered := index == _hover_index
	if focused or hovered:
		draw_style_box(_box(Color(1.0, 0.965, 0.90, 0.55), GOLD, UiScale.RADIUS_MD, 3), rect.grow(-3.0))
	var label := String(options[index])
	var kind := _spice_kind(label)
	if _columns() > 1:
		var u := minf(rect.size.x * 0.28, rect.size.y * 0.20)
		var center := Vector2(rect.get_center().x, rect.position.y + rect.size.y * 0.38)
		_draw_bowl(center, u, kind)
		_draw_label(label, Rect2(rect.position.x + 14.0, rect.position.y + rect.size.y * 0.68, rect.size.x - 28.0, rect.size.y * 0.28))
	else:
		var u := minf(rect.size.y * 0.30, rect.size.x * 0.10)
		var center := Vector2(rect.position.x + 52.0, rect.get_center().y)
		_draw_bowl(center, u, kind)
		_draw_label(label, Rect2(rect.position.x + 104.0, rect.position.y + 6.0, rect.size.x - 114.0, rect.size.y - 12.0))

func _spice_kind(label: String) -> String:
	var low := label.to_lower()
	if "kunyit" in low or "turmeric" in low:
		return "turmeric"
	if "merica" in low or "pepper" in low:
		return "pepper"
	if "kayu manis" in low or "cinnamon" in low:
		return "cinnamon"
	if "kemiri" in low or "candlenut" in low:
		return "candlenut"
	if "terasi" in low or "shrimp paste" in low:
		return "shrimp_paste"
	if "jahe" in low or "ginger" in low or "jeruk nipis" in low or "lime" in low:
		return "ginger_lime"
	if "pala" in low or "nutmeg" in low:
		return "nutmeg"
	return "powder"

func _draw_bowl(center: Vector2, u: float, kind: String) -> void:
	_ellipse(center + Vector2(0.0, 0.62 * u), 1.55 * u, 0.34 * u, Color(0.20, 0.12, 0.05, 0.18))
	_ellipse(center + Vector2(0.0, 0.43 * u), 1.58 * u, 0.42 * u, Color(0.62, 0.45, 0.28))
	_ellipse(center + Vector2(0.0, 0.41 * u), 1.36 * u, 0.32 * u, Color(0.77, 0.59, 0.37))
	_ellipse(center, 1.35 * u, 0.62 * u, Color(0.44, 0.28, 0.16))
	_ellipse(center + Vector2(0.0, -0.02 * u), 1.18 * u, 0.48 * u, Color(0.30, 0.19, 0.11))
	_draw_contents(center + Vector2(0.0, -0.02 * u), u, kind)
	_ellipse_arc(center + Vector2(0.0, -0.02 * u), 1.18 * u, 0.48 * u, 0.18 * PI, 0.82 * PI, Color(0.72, 0.50, 0.28, 0.85), 2.0)
	_ellipse_arc(center, 1.35 * u, 0.62 * u, 0.14 * PI, 0.86 * PI, Color(0.28, 0.17, 0.09, 0.75), 2.0)

func _draw_contents(center: Vector2, u: float, kind: String) -> void:
	match kind:
		"turmeric":
			_ellipse(center + Vector2(0.0, 0.02 * u), 0.92 * u, 0.30 * u, Color(0.85, 0.56, 0.12))
			_ellipse(center + Vector2(-0.18 * u, -0.08 * u), 0.46 * u, 0.14 * u, Color(0.96, 0.72, 0.20))
			for i in range(7):
				draw_circle(center + Vector2(-0.60 * u + float(i) * 0.19 * u, 0.08 * u - float(i % 2) * 0.16 * u), 0.035 * u, Color(1.0, 0.84, 0.36, 0.85))
		"pepper":
			_ellipse(center + Vector2(0.0, 0.04 * u), 0.90 * u, 0.30 * u, Color(0.22, 0.20, 0.18))
			for i in range(13):
				var c := Color(0.48, 0.44, 0.38) if i % 3 == 0 else Color(0.10, 0.09, 0.08)
				draw_circle(center + Vector2(-0.62 * u + float(i) * 0.105 * u, -0.05 * u + float(i % 3) * 0.08 * u), 0.055 * u, c)
		"cinnamon":
			for i in range(3):
				var stick := Rect2(center.x - 0.88 * u + float(i) * 0.10 * u, center.y - 0.22 * u + float(i) * 0.16 * u, 1.55 * u - float(i) * 0.16 * u, 0.17 * u)
				draw_style_box(_box(Color(0.57, 0.31, 0.17), Color(0.36, 0.19, 0.10), UiScale.RADIUS_SM, 1), stick)
				draw_line(Vector2(stick.position.x + 0.12 * u, stick.get_center().y), Vector2(stick.end.x - 0.18 * u, stick.get_center().y), Color(0.78, 0.48, 0.27, 0.8), 1.5)
			_ellipse(center + Vector2(0.36 * u, 0.24 * u), 0.30 * u, 0.10 * u, Color(0.72, 0.44, 0.22, 0.7))
		"candlenut":
			_ellipse(center + Vector2(0.0, 0.04 * u), 0.78 * u, 0.28 * u, Color(0.62, 0.49, 0.32))
			for i in range(3):
				var nut_c := center + Vector2(-0.34 * u + float(i) * 0.34 * u, -0.03 * u + float(i % 2) * 0.10 * u)
				draw_circle(nut_c, 0.24 * u, Color(0.86, 0.77, 0.59))
				draw_circle(nut_c + Vector2(-0.07 * u, -0.07 * u), 0.08 * u, Color(0.96, 0.90, 0.75, 0.8))
		"shrimp_paste":
			for i in range(2):
				var paste := Rect2(center.x - 0.62 * u + float(i) * 0.52 * u, center.y - 0.18 * u + float(i) * 0.08 * u, 0.62 * u, 0.36 * u)
				draw_style_box(_box(Color(0.36, 0.22, 0.20), Color(0.22, 0.12, 0.11), UiScale.RADIUS_SM, 1), paste)
				draw_circle(paste.position + Vector2(0.18 * u, 0.12 * u), 0.06 * u, Color(0.58, 0.38, 0.32, 0.8))
			_ellipse(center + Vector2(0.0, 0.18 * u), 0.78 * u, 0.14 * u, Color(0.20, 0.10, 0.09, 0.55))
		"ginger_lime":
			_ellipse(center + Vector2(-0.38 * u, 0.03 * u), 0.52 * u, 0.27 * u, Color(0.88, 0.74, 0.45))
			_ellipse(center + Vector2(-0.60 * u, -0.10 * u), 0.24 * u, 0.16 * u, Color(0.93, 0.80, 0.54))
			_ellipse(center + Vector2(-0.18 * u, 0.12 * u), 0.24 * u, 0.15 * u, Color(0.82, 0.67, 0.38))
			draw_line(center + Vector2(-0.72 * u, -0.04 * u), center + Vector2(-0.58 * u, 0.08 * u), Color(0.62, 0.46, 0.22, 0.7), 1.5)
			draw_circle(center + Vector2(0.38 * u, 0.02 * u), 0.30 * u, Color(0.36, 0.58, 0.28))
			draw_circle(center + Vector2(0.38 * u, 0.02 * u), 0.22 * u, Color(0.63, 0.79, 0.42))
			draw_line(center + Vector2(0.20 * u, 0.02 * u), center + Vector2(0.56 * u, 0.02 * u), Color(0.90, 0.97, 0.78, 0.8), 1.5)
			draw_line(center + Vector2(0.38 * u, -0.16 * u), center + Vector2(0.38 * u, 0.20 * u), Color(0.90, 0.97, 0.78, 0.8), 1.5)
		"nutmeg":
			_ellipse(center + Vector2(0.0, 0.04 * u), 0.72 * u, 0.28 * u, Color(0.58, 0.44, 0.27))
			_ellipse(center + Vector2(0.0, -0.04 * u), 0.38 * u, 0.31 * u, Color(0.55, 0.35, 0.18))
			_ellipse(center + Vector2(0.0, -0.05 * u), 0.25 * u, 0.20 * u, Color(0.78, 0.59, 0.36))
			for i in range(3):
				draw_line(center + Vector2(-0.16 * u + float(i) * 0.16 * u, -0.16 * u), center + Vector2(-0.22 * u + float(i) * 0.18 * u, 0.06 * u), Color(0.38, 0.24, 0.12, 0.7), 1.5)
		_:
			_ellipse(center + Vector2(0.0, 0.02 * u), 0.92 * u, 0.30 * u, Color(0.68, 0.46, 0.24))
			_ellipse(center + Vector2(-0.18 * u, -0.08 * u), 0.44 * u, 0.14 * u, Color(0.82, 0.62, 0.38))

func _draw_label(text: String, rect: Rect2) -> void:
	var plate_w := minf(rect.size.x, 188.0)
	var plate := Rect2(rect.position.x + (rect.size.x - plate_w) * 0.5, rect.get_center().y - 22.0, plate_w, 44.0)
	draw_style_box(_box(PAPER, Color(0.68, 0.55, 0.38), UiScale.RADIUS_SM, 1), plate)
	var font_size := UiScale.TYPE_BODY
	if _font != null and _font.get_string_size(text, HORIZONTAL_ALIGNMENT_LEFT, -1, font_size).x > plate.size.x - 16.0:
		font_size = UiScale.TYPE_CAPTION
	if _font == null:
		return
	var lines := _wrap_option(text, font_size, plate.size.x - 16.0)
	if lines.size() <= 1:
		draw_string(_font, Vector2(plate.position.x + 8.0, plate.get_center().y + font_size * 0.35), text, HORIZONTAL_ALIGNMENT_CENTER, plate.size.x - 16.0, font_size, INK)
	else:
		for line_i in range(mini(lines.size(), 2)):
			var line_y := plate.get_center().y - 3.0 + float(line_i) * (float(font_size) + 2.0)
			draw_string(_font, Vector2(plate.position.x + 8.0, line_y), String(lines[line_i]), HORIZONTAL_ALIGNMENT_CENTER, plate.size.x - 16.0, font_size, INK)

func _wrap_option(text: String, font_size: int, max_width: float) -> Array:
	if _font == null or _font.get_string_size(text, HORIZONTAL_ALIGNMENT_LEFT, -1, font_size).x <= max_width:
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

func _ellipse(center: Vector2, rx: float, ry: float, color: Color) -> void:
	var pts := PackedVector2Array()
	for i in range(28):
		var a := TAU * float(i) / 28.0
		pts.append(center + Vector2(cos(a) * rx, sin(a) * ry))
	draw_colored_polygon(pts, color)

func _ellipse_arc(center: Vector2, rx: float, ry: float, start: float, finish: float, color: Color, width: float) -> void:
	var pts := PackedVector2Array()
	for i in range(25):
		var t := start + (finish - start) * float(i) / 24.0
		pts.append(center + Vector2(cos(t) * rx, sin(t) * ry))
	draw_polyline(pts, color, width, true)

func _box(color: Color, border: Color, radius: int, border_width: int) -> StyleBoxFlat:
	var box := StyleBoxFlat.new()
	box.bg_color = color
	box.set_border_width_all(border_width)
	box.border_color = border
	box.set_corner_radius_all(radius)
	return box
