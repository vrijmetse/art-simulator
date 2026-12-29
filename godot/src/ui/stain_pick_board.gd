class_name ArtStainPickBoard
extends Control

const UiScale := preload("res://src/core/ui_scale.gd")

signal chosen(option_index: int)

const BOARD_HEIGHT := 316.0
const INK := Color(0.176, 0.129, 0.094)
const PAPER := Color(1.0, 0.973, 0.933)
const GOLD := Color(0.72, 0.52, 0.24)
const TILE_BG := Color(0.855, 0.895, 0.905)
const TILE_BORDER := Color(0.58, 0.66, 0.70)
const CARD_HEIGHT := 60.0
const CARD_GAP := 8.0
const SIDE_PAD := 14.0
const OPTION_KEYS := [KEY_1, KEY_2, KEY_3]

var options: Array = []
var stain_kind := "oil"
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

func configure(new_options: Array, new_stain: String) -> void:
	options = new_options.duplicate()
	stain_kind = new_stain if new_stain in ["oil", "blood", "ink"] else "oil"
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

func _cards_top() -> float:
	var rows := _row_count()
	var cards_h := float(rows) * CARD_HEIGHT + float(rows - 1) * CARD_GAP
	return size.y - cards_h - 12.0

func _option_rect(index: int) -> Rect2:
	var count := maxi(1, options.size())
	var cols := _columns()
	var w := (size.x - SIDE_PAD * 2.0 - float(cols - 1) * CARD_GAP) / float(cols)
	var row := int(float(index) / float(cols))
	var col := index % cols
	var items_in_row := mini(cols, count - row * cols)
	var row_w := float(items_in_row) * w + float(items_in_row - 1) * CARD_GAP
	var row_x0 := (size.x - row_w) * 0.5
	var x := row_x0 + float(col) * (w + CARD_GAP)
	var y := _cards_top() + float(row) * (CARD_HEIGHT + CARD_GAP)
	return Rect2(x, y, w, CARD_HEIGHT)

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

func _cloth_zone() -> Rect2:
	var top := 10.0
	var bottom := _cards_top() - 8.0
	return Rect2(10.0, top, maxf(0.0, size.x - 20.0), maxf(60.0, bottom - top))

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
	draw_style_box(_box(TILE_BG, TILE_BORDER, UiScale.RADIUS_LG, 2), bounds)
	_draw_tiles(bounds)
	_draw_shirt(_cloth_zone())
	for index in range(options.size()):
		_draw_card(index, _option_rect(index))
	if has_focus():
		draw_style_box(_box(Color(0, 0, 0, 0), GOLD, UiScale.RADIUS_LG, 3), bounds.grow(-3.0))

func _draw_tiles(bounds: Rect2) -> void:
	var x := bounds.position.x + 34.0
	while x < bounds.end.x - 12.0:
		draw_line(Vector2(x, bounds.position.y + 10.0), Vector2(x, bounds.end.y - 10.0), Color(0.45, 0.58, 0.64, 0.075), 1.0)
		x += 34.0
	var y := bounds.position.y + 34.0
	while y < bounds.end.y - 12.0:
		draw_line(Vector2(bounds.position.x + 10.0, y), Vector2(bounds.end.x - 10.0, y), Color(0.45, 0.58, 0.64, 0.075), 1.0)
		y += 34.0

func _draw_shirt(zone: Rect2) -> void:
	var u := minf(zone.size.x * 0.115, zone.size.y * 0.30)
	if u <= 1.0:
		return
	var cx := zone.get_center().x
	var cy := zone.get_center().y
	var shirt := Color(0.975, 0.955, 0.910)
	var shade := Color(0.855, 0.830, 0.770)
	var outline := Color(0.50, 0.46, 0.385)
	var buttons := Color(0.74, 0.50, 0.31)
	_ellipse(Vector2(cx, cy + 1.38 * u), 2.15 * u, 0.26 * u, Color(0.12, 0.16, 0.18, 0.18))
	_draw_sleeve(cx, cy, u, -1.0, shirt, shade, outline)
	_draw_sleeve(cx, cy, u, 1.0, shirt, shade, outline)
	var radius := int(maxf(8.0, u * 0.22))
	draw_style_box(_box(shirt, outline, radius, 2), Rect2(cx - 1.05 * u, cy - 1.00 * u, 2.10 * u, 2.34 * u))
	draw_style_box(_box(Color(0.86, 0.83, 0.75, 0.25), Color(0, 0, 0, 0), radius, 0), Rect2(cx - 1.05 * u + 2.0, cy - 1.00 * u + 3.0, u * 0.42, 2.34 * u - 6.0))
	draw_line(Vector2(cx - 0.95 * u, cy + 1.16 * u), Vector2(cx + 0.95 * u, cy + 1.16 * u), Color(0.72, 0.68, 0.60, 0.55), 1.5)
	draw_line(Vector2(cx, cy - 0.42 * u), Vector2(cx, cy + 1.20 * u), Color(0.75, 0.71, 0.63, 0.90), 2.0)
	for button_i in range(4):
		var button_y := cy - 0.10 * u + float(button_i) * 0.40 * u
		draw_circle(Vector2(cx, button_y), maxf(2.0, 0.05 * u), buttons)
		draw_circle(Vector2(cx - 0.02 * u, button_y - 0.02 * u), maxf(0.7, 0.017 * u), Color(1.0, 0.92, 0.78, 0.70))
	_draw_collar(cx, cy, u, shirt, outline)
	_draw_stain(cx, cy, u)

func _draw_sleeve(cx: float, cy: float, u: float, side: float, shirt: Color, shade: Color, outline: Color) -> void:
	var pts := PackedVector2Array([
		Vector2(cx + side * 0.95 * u, cy - 0.95 * u),
		Vector2(cx + side * 1.95 * u, cy - 0.30 * u),
		Vector2(cx + side * 2.25 * u, cy + 0.55 * u),
		Vector2(cx + side * 1.55 * u, cy + 0.85 * u),
		Vector2(cx + side * 0.85 * u, cy + 0.15 * u),
	])
	draw_colored_polygon(pts, shirt)
	draw_polyline(PackedVector2Array(Array(pts) + [pts[0]]), outline, 2.0, true)
	draw_line(Vector2(cx + side * 1.80 * u, cy + 0.25 * u), Vector2(cx + side * 2.08 * u, cy + 0.62 * u), shade, 2.0)
	draw_line(Vector2(cx + side * 0.95 * u, cy - 0.95 * u), Vector2(cx + side * 0.85 * u, cy + 0.15 * u), Color(0.82, 0.78, 0.70, 0.90), 2.0)

func _draw_collar(cx: float, cy: float, u: float, shirt: Color, outline: Color) -> void:
	var neck := PackedVector2Array([
		Vector2(cx - 0.40 * u, cy - 0.97 * u),
		Vector2(cx + 0.40 * u, cy - 0.97 * u),
		Vector2(cx, cy - 0.38 * u),
	])
	draw_colored_polygon(neck, Color(0.80, 0.77, 0.69))
	draw_line(neck[0], neck[1], Color(0.62, 0.57, 0.48, 0.70), 1.5)
	var left := PackedVector2Array([
		Vector2(cx - 0.64 * u, cy - 1.00 * u),
		Vector2(cx - 0.12 * u, cy - 0.94 * u),
		Vector2(cx, cy - 0.78 * u),
		Vector2(cx - 0.42 * u, cy - 0.66 * u),
	])
	draw_colored_polygon(left, shirt)
	draw_polyline(PackedVector2Array(Array(left) + [left[0]]), outline, 2.0, true)
	var right := PackedVector2Array([
		Vector2(cx + 0.64 * u, cy - 1.00 * u),
		Vector2(cx + 0.12 * u, cy - 0.94 * u),
		Vector2(cx, cy - 0.78 * u),
		Vector2(cx + 0.42 * u, cy - 0.66 * u),
	])
	draw_colored_polygon(right, shirt)
	draw_polyline(PackedVector2Array(Array(right) + [right[0]]), outline, 2.0, true)

func _draw_stain(cx: float, cy: float, u: float) -> void:
	# Original multi-lobe stain art placed where the question says the stain is.
	var center := Vector2(cx + 0.18 * u, cy - 0.64 * u)
	if stain_kind == "blood":
		center = Vector2(cx - 0.10 * u, cy + 0.18 * u)
	elif stain_kind == "ink":
		center = Vector2(cx + 1.45 * u, cy + 0.28 * u)
	var color := Color(0.84, 0.64, 0.24, 0.72)
	var rim := Color(0.68, 0.48, 0.15, 0.62)
	if stain_kind == "blood":
		color = Color(0.55, 0.18, 0.16, 0.78)
		rim = Color(0.40, 0.10, 0.10, 0.72)
	elif stain_kind == "ink":
		color = Color(0.12, 0.18, 0.33, 0.80)
		rim = Color(0.06, 0.10, 0.22, 0.76)
	_ellipse(center, 0.54 * u, 0.40 * u, rim)
	_ellipse(center + Vector2(-0.14 * u, -0.10 * u), 0.44 * u, 0.30 * u, color)
	_ellipse(center + Vector2(0.48 * u, 0.18 * u), 0.22 * u, 0.17 * u, color)
	_ellipse(center + Vector2(-0.48 * u, 0.20 * u), 0.16 * u, 0.12 * u, color)
	_ellipse(center + Vector2(0.10 * u, -0.36 * u), 0.18 * u, 0.12 * u, color)
	draw_circle(center + Vector2(0.72 * u, 0.38 * u), 0.06 * u, color)
	draw_circle(center + Vector2(-0.72 * u, -0.06 * u), 0.045 * u, color)
	draw_circle(center + Vector2(0.28 * u, 0.50 * u), 0.035 * u, color)
	_ellipse(center + Vector2(-0.16 * u, -0.16 * u), 0.15 * u, 0.05 * u, Color(1.0, 1.0, 1.0, 0.22))
	if stain_kind == "blood":
		draw_circle(center + Vector2(-0.58 * u, 0.48 * u), 0.04 * u, color)
		draw_circle(center + Vector2(0.94 * u, 0.10 * u), 0.03 * u, color)

func _draw_card(index: int, rect: Rect2) -> void:
	var focused := has_focus() and _keyboard_nav and index == _cursor
	var hovered := index == _hover_index
	var fill := PAPER
	var border := Color(0.72, 0.58, 0.40)
	if focused or hovered:
		border = GOLD
		fill = fill.lightened(0.03)
	draw_style_box(_box(fill, border, UiScale.RADIUS_MD, 3 if (focused or hovered) else 2), rect)
	var badge := Vector2(rect.position.x + 25.0, rect.get_center().y)
	draw_circle(badge, 12.0, Color(0.40, 0.50, 0.56))
	if _font != null:
		var number_text := str(index + 1)
		var number_w := _font.get_string_size(number_text, HORIZONTAL_ALIGNMENT_LEFT, -1, UiScale.TYPE_CAPTION).x
		draw_string(_font, Vector2(badge.x - number_w * 0.5, badge.y + 4.0), number_text, HORIZONTAL_ALIGNMENT_LEFT, -1, UiScale.TYPE_CAPTION, Color(1.0, 0.98, 0.94))
	var text := String(options[index])
	var font_size := UiScale.TYPE_BODY
	if _font != null and _font.get_string_size(text, HORIZONTAL_ALIGNMENT_LEFT, -1, font_size).x > rect.size.x - 56.0:
		font_size = UiScale.TYPE_CAPTION
	if _font != null:
		var lines := _wrap_option(text, font_size, rect.size.x - 56.0)
		if lines.size() <= 1:
			draw_string(_font, Vector2(rect.position.x + 44.0, rect.get_center().y + font_size * 0.35), text, HORIZONTAL_ALIGNMENT_CENTER, rect.size.x - 52.0, font_size, INK)
		else:
			for line_i in range(mini(lines.size(), 2)):
				var line_y := rect.get_center().y - 4.0 + float(line_i) * (float(font_size) + 3.0)
				draw_string(_font, Vector2(rect.position.x + 44.0, line_y), String(lines[line_i]), HORIZONTAL_ALIGNMENT_CENTER, rect.size.x - 52.0, font_size, INK)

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

func _box(color: Color, border: Color, radius: int, border_width: int) -> StyleBoxFlat:
	var box := StyleBoxFlat.new()
	box.bg_color = color
	box.set_border_width_all(border_width)
	box.border_color = border
	box.set_corner_radius_all(radius)
	return box
