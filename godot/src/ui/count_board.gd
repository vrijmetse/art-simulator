class_name ArtCountBoard
extends Control

const UiScale := preload("res://src/core/ui_scale.gd")

signal count_changed(new_count: int)
signal confirmed

const BOARD_HEIGHT := 300.0
const INK := Color(0.176, 0.129, 0.094)
const MUTED := Color(0.42, 0.341, 0.267)
const PAPER := Color(1.0, 0.973, 0.933)
const GOLD := Color(0.72, 0.52, 0.24)
const BG := Color(0.925, 0.885, 0.815)
const BG_BORDER := Color(0.67, 0.57, 0.43)
const CONFIRM_GREEN := Color(0.129, 0.431, 0.263)
const CONFIRM_HOVER := Color(0.17, 0.50, 0.31)
const TABLE_WOOD := Color(0.62, 0.44, 0.27)
const TABLE_WOOD_LIGHT := Color(0.68, 0.49, 0.31)
const TABLE_WOOD_DARK := Color(0.40, 0.26, 0.15)
const PLACEMAT := Color(0.95, 0.88, 0.75)
const PLACE_BORDER := Color(0.76, 0.63, 0.45)
const PLATE := Color(0.99, 0.96, 0.90)
const PLATE_RIM := Color(0.80, 0.68, 0.50)
const GLASS := Color(0.78, 0.87, 0.90, 0.38)
const GLASS_LINE := Color(0.55, 0.68, 0.72, 0.9)
const RICE := Color(0.97, 0.93, 0.82)
const POT := Color(0.20, 0.26, 0.24)
const POT_RIM := Color(0.32, 0.36, 0.34)
const FLAME := Color(0.95, 0.55, 0.20, 0.85)
const SIDE_PAD := 12.0
const GAP := 8.0
const HEADER_H := 34.0
const CONFIRM_H := 46.0
const SLOT_KEYS := [KEY_1, KEY_2, KEY_3, KEY_4, KEY_5, KEY_6, KEY_7, KEY_8]

var theme_id := "table"
var target := 0
var max_count := 0
var target_text := ""
var confirm_text := ""
var filled: Array = []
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

func configure(theme_name: String, target_count: int, max_items: int, target_caption: String, confirm_caption: String) -> void:
	theme_id = theme_name
	target = maxi(0, target_count)
	max_count = clampi(max_items, target, SLOT_KEYS.size())
	filled = []
	for _i in range(max_count):
		filled.append(false)
	target_text = target_caption
	confirm_text = confirm_caption
	_cursor = 0
	_hover_index = -1
	_keyboard_nav = false
	queue_redraw()

func slot_count() -> int:
	return filled.size()

func count() -> int:
	var total := 0
	for value in filled:
		if bool(value):
			total += 1
	return total

func set_count(value: int) -> void:
	var wanted := clampi(value, 0, filled.size())
	for index in range(filled.size()):
		filled[index] = index < wanted
	queue_redraw()

func _slot_columns() -> int:
	var total := filled.size()
	if total <= 0:
		return 1
	if theme_id == "rice" and size.x >= 600.0:
		return total
	if total <= 3:
		return maxi(1, total)
	if total == 4:
		return 2
	return 3

func _row_count() -> int:
	var total := filled.size()
	return int(ceil(float(total) / float(maxi(1, _slot_columns()))))

func _confirm_rect() -> Rect2:
	var width := minf(260.0, maxf(160.0, size.x - 48.0))
	return Rect2((size.x - width) * 0.5, size.y - SIDE_PAD - CONFIRM_H, width, CONFIRM_H)

func _slots_region() -> Rect2:
	var top := HEADER_H + 2.0
	var bottom := _confirm_rect().position.y - 8.0
	var region := Rect2(SIDE_PAD, top, size.x - SIDE_PAD * 2.0, maxf(40.0, bottom - top))
	if theme_id == "rice" and _slot_columns() >= 6:
		region.size.y = minf(region.size.y, 90.0)
	return region

func _slot_rect(index: int) -> Rect2:
	var total := filled.size()
	var cols := _slot_columns()
	var rows := _row_count()
	var region := _slots_region()
	var slot_w := (region.size.x - float(cols - 1) * GAP) / float(cols)
	var slot_h := (region.size.y - float(rows - 1) * GAP) / float(maxi(1, rows))
	var row := int(float(index) / float(cols))
	var col := index % cols
	var items_in_row := mini(cols, total - row * cols)
	var row_w := float(items_in_row) * slot_w + float(items_in_row - 1) * GAP
	var row_x0 := region.position.x + (region.size.x - row_w) * 0.5
	return Rect2(row_x0 + float(col) * (slot_w + GAP), region.position.y + float(row) * (slot_h + GAP), slot_w, slot_h)

func slot_rects() -> Array:
	var rects: Array = []
	for index in range(filled.size()):
		rects.append(_slot_rect(index))
	return rects

func confirm_rect() -> Rect2:
	return _confirm_rect()

func _hit_test(point: Vector2) -> int:
	if _confirm_rect().grow(2.0).has_point(point):
		return filled.size()
	for index in range(filled.size()):
		if _slot_rect(index).grow(2.0).has_point(point):
			return index
	return -1

func _activate(index: int) -> void:
	if index == filled.size():
		confirmed.emit()
		return
	if index < 0 or index >= filled.size():
		return
	filled[index] = not bool(filled[index])
	_hover_index = -1
	queue_redraw()
	count_changed.emit(count())

func _move_cursor(dx: int, dy: int) -> void:
	var total := filled.size()
	if total <= 0:
		return
	if _cursor >= total:
		if dy < 0:
			_cursor = total - 1
		elif dx != 0:
			_cursor = 0 if dx > 0 else total - 1
		queue_redraw()
		return
	var cols := _slot_columns()
	if dy < 0:
		if _cursor - cols >= 0:
			_cursor -= cols
	elif dy > 0:
		if _cursor + cols < total:
			_cursor += cols
		else:
			_cursor = total
	elif dx != 0:
		_cursor = posmod(_cursor + dx, total)
	queue_redraw()

func _process(delta: float) -> void:
	if not has_focus():
		return
	var pad := _pad_cursor.poll(delta)
	var move: Vector2 = pad["move"]
	if move != Vector2.ZERO:
		_keyboard_nav = true
		_move_cursor(int(move.x), int(move.y))
	if bool(pad["accept"]):
		_activate(_cursor)

func _on_mouse_exited() -> void:
	if _hover_index != -1:
		_hover_index = -1
		queue_redraw()

func _gui_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		_keyboard_nav = false
		var hovered := _hit_test(event.position)
		if hovered != _hover_index:
			_hover_index = hovered
			queue_redraw()
	elif event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		accept_event()
		grab_focus()
		var clicked := _hit_test(event.position)
		if clicked >= 0:
			_activate(clicked)
	elif event is InputEventKey and event.pressed and not event.echo:
		accept_event()
		_keyboard_nav = true
		var key_index := SLOT_KEYS.find(event.keycode)
		if key_index >= 0 and key_index < filled.size():
			_activate(key_index)
		elif event.keycode == KEY_LEFT or event.keycode == KEY_A:
			_move_cursor(-1, 0)
		elif event.keycode == KEY_RIGHT or event.keycode == KEY_D:
			_move_cursor(1, 0)
		elif event.keycode == KEY_UP or event.keycode == KEY_W:
			_move_cursor(0, -1)
		elif event.keycode == KEY_DOWN or event.keycode == KEY_S:
			_move_cursor(0, 1)
		elif event.keycode == KEY_ENTER or event.keycode == KEY_KP_ENTER or event.keycode == KEY_SPACE:
			_activate(_cursor)
		elif event.keycode == KEY_C:
			confirmed.emit()
	elif not _emulate_mouse_from_touch and event is InputEventScreenTouch and event.pressed:
		accept_event()
		grab_focus()
		var tapped := _hit_test(event.position)
		if tapped >= 0:
			_activate(tapped)

func _draw() -> void:
	if size.x <= 1.0 or size.y <= 1.0:
		return
	var bounds := Rect2(Vector2.ZERO, size)
	draw_style_box(_box(BG, BG_BORDER, UiScale.RADIUS_LG, 2), bounds)
	if theme_id == "rice":
		_draw_tiles(bounds)
	_draw_header()
	if theme_id == "table":
		_draw_table(_slots_region())
	for index in range(filled.size()):
		var rect := _slot_rect(index)
		var focused := has_focus() and _keyboard_nav and index == _cursor
		var hovered := index == _hover_index
		if theme_id == "rice":
			_draw_rice_slot(index, rect, bool(filled[index]), focused, hovered)
		else:
			_draw_table_slot(rect, bool(filled[index]), focused, hovered)
	if theme_id == "rice" and _slot_columns() >= 6:
		_draw_rice_pot()
	_draw_confirm()
	if has_focus():
		draw_style_box(_box(Color(0, 0, 0, 0), GOLD, UiScale.RADIUS_LG, 3), bounds.grow(-3.0))

func _draw_header() -> void:
	if _font == null:
		return
	var title_size := UiScale.TYPE_BODY
	var count_label := "%d / %d" % [count(), max_count]
	var count_width := _font.get_string_size(count_label, HORIZONTAL_ALIGNMENT_LEFT, -1, title_size).x
	if _font.get_string_size(target_text, HORIZONTAL_ALIGNMENT_LEFT, -1, title_size).x > size.x - 42.0 - count_width:
		title_size = UiScale.TYPE_CAPTION
	count_width = _font.get_string_size(count_label, HORIZONTAL_ALIGNMENT_LEFT, -1, title_size).x
	draw_string(_font, Vector2(SIDE_PAD + 2.0, 23.0), target_text, HORIZONTAL_ALIGNMENT_LEFT, -1, title_size, INK)
	var count_color := INK
	if count() == target and target > 0:
		count_color = CONFIRM_GREEN
	elif count() > target:
		count_color = Color(0.55, 0.20, 0.12)
	draw_string(_font, Vector2(size.x - SIDE_PAD - 2.0 - count_width, 23.0), count_label, HORIZONTAL_ALIGNMENT_LEFT, -1, title_size, count_color)

func _draw_tiles(bounds: Rect2) -> void:
	var x := bounds.position.x + 26.0
	while x < bounds.end.x - 10.0:
		draw_line(Vector2(x, HEADER_H), Vector2(x, bounds.end.y - 8.0), Color(0.55, 0.40, 0.24, 0.07), 1.0)
		x += 34.0
	var y := HEADER_H + 28.0
	while y < bounds.end.y - 10.0:
		draw_line(Vector2(bounds.position.x + 10.0, y), Vector2(bounds.end.x - 10.0, y), Color(0.55, 0.40, 0.24, 0.06), 1.0)
		y += 44.0

func _draw_table(region: Rect2) -> void:
	var top := region.grow(2.0)
	draw_style_box(_box(TABLE_WOOD, TABLE_WOOD_DARK, UiScale.RADIUS_LG, 3), top)
	draw_style_box(_box(TABLE_WOOD_LIGHT, Color(0.50, 0.34, 0.19), UiScale.RADIUS_MD, 1), top.grow(-7.0))
	for index in range(1, 4):
		var y := top.position.y + top.size.y * float(index) / 4.0
		draw_line(Vector2(top.position.x + 20.0, y), Vector2(top.end.x - 20.0, y), Color(0.30, 0.19, 0.10, 0.16), 2.0, true)

func _draw_table_slot(rect: Rect2, is_filled: bool, focused: bool, hovered: bool) -> void:
	if focused or hovered:
		draw_style_box(_box(Color(1.0, 0.965, 0.90, 0.55), GOLD, UiScale.RADIUS_MD, 3), rect.grow(-2.0))
	draw_style_box(_box(PLACEMAT, PLACE_BORDER, UiScale.RADIUS_MD, 2), rect.grow(-6.0))
	var center := rect.get_center()
	var plate_r := clampf(minf(rect.size.y * 0.34, rect.size.x * 0.22), 16.0, 36.0)
	if is_filled:
		draw_circle(center + Vector2(1.5, 2.5), plate_r, Color(0.20, 0.14, 0.08, 0.20))
		draw_circle(center, plate_r, PLATE)
		draw_arc(center, plate_r - 1.5, 0.0, TAU, 40, PLATE_RIM, 2.5, true)
		draw_arc(center, plate_r * 0.72, 0.0, TAU, 32, Color(0.88, 0.80, 0.66), 1.5, true)
		draw_arc(center, plate_r * 0.55, 0.15 * PI, 0.85 * PI, 18, Color(0.86, 0.66, 0.34, 0.8), 2.0, true)
		if rect.size.x >= 150.0:
			var off := plate_r + 12.0
			var metal := Color(0.55, 0.50, 0.42)
			var fx := center.x - off
			draw_line(Vector2(fx, center.y - plate_r * 0.55), Vector2(fx, center.y + plate_r * 0.55), metal, 2.5, true)
			draw_line(Vector2(fx - 4.0, center.y - plate_r * 0.55), Vector2(fx - 4.0, center.y - plate_r * 0.20), metal, 2.0, true)
			draw_line(Vector2(fx + 4.0, center.y - plate_r * 0.55), Vector2(fx + 4.0, center.y - plate_r * 0.20), metal, 2.0, true)
			var sx := center.x + off
			draw_line(Vector2(sx, center.y - plate_r * 0.15), Vector2(sx, center.y + plate_r * 0.55), metal, 2.5, true)
			_ellipse(Vector2(sx, center.y - plate_r * 0.38), plate_r * 0.20, plate_r * 0.26, metal)
	else:
		draw_arc(center, plate_r * 0.85, 0.0, TAU, 32, Color(0.60, 0.50, 0.36, 0.55), 2.0, true)
		var plus := plate_r * 0.30
		var plus_color := Color(0.60, 0.50, 0.36, 0.85)
		draw_line(center + Vector2(-plus, 0.0), center + Vector2(plus, 0.0), plus_color, 3.0, true)
		draw_line(center + Vector2(0.0, -plus), center + Vector2(0.0, plus), plus_color, 3.0, true)

func _draw_rice_slot(_index: int, rect: Rect2, is_filled: bool, focused: bool, hovered: bool) -> void:
	if focused or hovered:
		draw_style_box(_box(Color(1.0, 0.965, 0.90, 0.55), GOLD, UiScale.RADIUS_MD, 3), rect.grow(-2.0))
	var center := rect.get_center()
	var cup_w := minf(rect.size.x * 0.58, 68.0)
	var cup_h := minf(rect.size.y * 0.66, 64.0)
	if cup_h < 30.0:
		cup_h = maxf(30.0, rect.size.y * 0.66)
	var cx := center.x
	var bottom_y := center.y + cup_h * 0.45
	var top_y := bottom_y - cup_h
	var top_half := cup_w * 0.5
	var bot_half := cup_w * 0.36
	draw_arc(Vector2(cx + top_half * 0.96, top_y + cup_h * 0.48), cup_h * 0.24, -0.48 * PI, 0.48 * PI, 18, GLASS_LINE, 4.0, true)
	var body := PackedVector2Array([Vector2(cx - top_half, top_y), Vector2(cx + top_half, top_y), Vector2(cx + bot_half, bottom_y), Vector2(cx - bot_half, bottom_y)])
	draw_colored_polygon(body, GLASS)
	if is_filled:
		var fill_y := top_y + cup_h * 0.26
		var t := (fill_y - top_y) / maxf(1.0, cup_h)
		var fill_half := lerpf(top_half, bot_half, t)
		var rice_poly := PackedVector2Array([Vector2(cx - fill_half, fill_y), Vector2(cx + fill_half, fill_y), Vector2(cx + bot_half, bottom_y), Vector2(cx - bot_half, bottom_y)])
		draw_colored_polygon(rice_poly, RICE)
		_ellipse(Vector2(cx, fill_y + 2.0), fill_half, cup_h * 0.075, Color(0.45, 0.36, 0.22, 0.18))
		_ellipse(Vector2(cx, fill_y), fill_half, cup_h * 0.075, Color(1.0, 0.985, 0.93))
		var grains := [Vector2(-0.55, 0.30), Vector2(0.40, 0.22), Vector2(-0.15, 0.50), Vector2(0.60, 0.62), Vector2(-0.62, 0.68), Vector2(0.10, 0.78), Vector2(-0.32, 0.86), Vector2(0.42, 0.90)]
		for raw_grain in grains:
			var grain: Vector2 = raw_grain
			var grain_pos := Vector2(cx + grain.x * fill_half, fill_y + grain.y * (bottom_y - fill_y) * 0.80)
			_ellipse(grain_pos, maxf(2.0, cup_h * 0.034), maxf(1.2, cup_h * 0.022), Color(0.72, 0.62, 0.43, 0.9))
	else:
		var line_y := top_y + cup_h * 0.46
		var line_t := (line_y - top_y) / maxf(1.0, cup_h)
		var line_half := lerpf(top_half, bot_half, line_t)
		draw_line(Vector2(cx - line_half * 0.78, line_y), Vector2(cx + line_half * 0.78, line_y), Color(0.60, 0.74, 0.78, 0.5), 2.0, true)
		var plus := minf(cup_w, cup_h) * 0.15
		var plus_color := Color(0.38, 0.55, 0.60, 0.8)
		var plus_center := Vector2(cx, top_y + cup_h * 0.66)
		draw_line(plus_center + Vector2(-plus, 0.0), plus_center + Vector2(plus, 0.0), plus_color, 2.5, true)
		draw_line(plus_center + Vector2(0.0, -plus), plus_center + Vector2(0.0, plus), plus_color, 2.5, true)
	var outline := PackedVector2Array([Vector2(cx - top_half, top_y), Vector2(cx - bot_half, bottom_y), Vector2(cx + bot_half, bottom_y), Vector2(cx + top_half, top_y)])
	draw_polyline(outline, GLASS_LINE, 2.5, true)
	_ellipse(Vector2(cx, top_y), top_half, cup_h * 0.075, Color(0.90, 0.95, 0.97, 0.55))
	draw_arc(Vector2(cx, top_y), top_half, 0.0, TAU, 30, GLASS_LINE, 2.0, true)
	if cup_h >= 40.0:
		for tick in range(1, 3):
			var tick_y := top_y + cup_h * float(tick) / 3.0
			var tick_half := lerpf(top_half, bot_half, float(tick) / 3.0)
			draw_line(Vector2(cx - tick_half * 0.78, tick_y), Vector2(cx - tick_half * 0.42, tick_y), GLASS_LINE, 1.5, true)

func _draw_rice_pot() -> void:
	var region := _slots_region()
	var confirm_y := _confirm_rect().position.y
	var area := Rect2(SIDE_PAD, region.end.y + 6.0, size.x - SIDE_PAD * 2.0, confirm_y - 8.0 - (region.end.y + 6.0))
	if area.size.y < 60.0:
		return
	var cx := size.x * 0.5
	var base_y := area.end.y - 6.0
	var body_w := minf(200.0, area.size.x * 0.32)
	var body_h := minf(46.0, area.size.y * 0.46)
	var body := Rect2(cx - body_w * 0.5, base_y - body_h, body_w, body_h)
	_ellipse(Vector2(cx, base_y + 2.0), body_w * 0.55, body_h * 0.16, Color(0.20, 0.14, 0.08, 0.16))
	_ellipse(Vector2(cx, base_y - 2.0), body_w * 0.50, body_h * 0.15, FLAME)
	draw_style_box(_box(POT, Color(0.10, 0.13, 0.12), UiScale.RADIUS_LG, 2), body)
	draw_style_box(_box(POT_RIM, Color(0.14, 0.17, 0.16), UiScale.RADIUS_SM, 1), Rect2(body.position.x - 4.0, body.position.y - 6.0, body.size.x + 8.0, 12.0))
	_ellipse(Vector2(cx, body.position.y - 6.0), body_w * 0.46, body_h * 0.27, Color(0.27, 0.32, 0.30))
	_ellipse(Vector2(cx, body.position.y - 8.0), body_w * 0.30, body_h * 0.18, Color(0.36, 0.42, 0.40))
	draw_circle(Vector2(cx, body.position.y - body_h * 0.38), maxf(4.0, body_h * 0.10), Color(0.16, 0.19, 0.18))
	var steam_y := body.position.y - body_h * 0.52
	for index in range(3):
		var sx := cx + float(index - 1) * body_w * 0.20
		var pts := PackedVector2Array()
		for step in range(9):
			var t := float(step) / 8.0
			pts.append(Vector2(sx + sin(t * PI * 2.0 + float(index)) * 6.0, steam_y - t * body_h * 0.30))
		draw_polyline(pts, Color(1.0, 1.0, 1.0, 0.35), 3.0, true)

func _draw_confirm() -> void:
	var rect := _confirm_rect()
	var focused := has_focus() and _keyboard_nav and _cursor == filled.size()
	var hovered := _hover_index == filled.size()
	var color := CONFIRM_HOVER if (focused or hovered) else CONFIRM_GREEN
	draw_style_box(_box(color, Color(0.08, 0.28, 0.17), UiScale.RADIUS_MD, 2), rect)
	if focused or hovered:
		draw_style_box(_box(Color(0, 0, 0, 0), GOLD, UiScale.RADIUS_LG, 3), rect.grow(4.0))
	if _font == null:
		return
	var font_size := UiScale.TYPE_BODY
	draw_string(_font, Vector2(rect.position.x, rect.get_center().y + font_size * 0.35), confirm_text, HORIZONTAL_ALIGNMENT_CENTER, rect.size.x, font_size, Color(1.0, 1.0, 1.0))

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
