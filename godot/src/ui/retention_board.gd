class_name ArtRetentionBoard
extends Control

const UiScale := preload("res://src/core/ui_scale.gd")

const BOARD_HEIGHT := 132.0
const COLS := 10
const ROWS := 3
const INK := Color(0.176, 0.129, 0.094)
const PAPER := Color(1.0, 0.973, 0.933)
const GOLD := Color(0.72, 0.52, 0.24)
const BG := Color(0.965, 0.93, 0.86)
const BORDER := Color(0.80, 0.69, 0.52, 0.7)
const DONE_FILL := Color(0.82, 0.91, 0.82)
const DONE_BORDER := Color(0.42, 0.62, 0.46)
const DONE_TEXT := Color(0.16, 0.33, 0.22)
const FUTURE_TEXT := Color(0.55, 0.48, 0.40)

var _day := 1
var _cycles := 0
var _marks := ""
var _can_claim := true
var _claimed_today := false
var _font: Font

func _ready() -> void:
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	custom_minimum_size = Vector2(0.0, maxf(custom_minimum_size.y, BOARD_HEIGHT))
	size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_font = get_theme_default_font()
	if _font == null:
		_font = ThemeDB.fallback_font
	resized.connect(queue_redraw)
	set_process(false)

func configure(day: int, cycles: int, marks: String, can_claim: bool, claimed_today: bool) -> void:
	_day = clampi(day, 1, 30)
	_cycles = maxi(0, cycles)
	var clean := ""
	for index in range(mini(marks.length(), 30)):
		var mark := marks.substr(index, 1)
		if mark == "h" or mark == "t":
			clean += mark
	var limit := mini(clean.length(), _day - 1)
	_marks = clean.substr(0, limit)
	_can_claim = can_claim
	_claimed_today = claimed_today
	queue_redraw()

func current_day() -> int:
	return _day

func completed_stamps() -> int:
	return _marks.length()

func current_cycle() -> int:
	return _cycles

func _cell_rect(index: int) -> Rect2:
	var side := 10.0
	var gap := 5.0
	var cell_w := (size.x - side * 2.0 - gap * float(COLS - 1)) / float(COLS)
	var cell_h := (size.y - side * 2.0 - gap * float(ROWS - 1)) / float(ROWS)
	var row := int(float(index) / float(COLS))
	var col := index % COLS
	return Rect2(side + float(col) * (cell_w + gap), side + float(row) * (cell_h + gap), cell_w, cell_h)

func cell_rects() -> Array:
	var rects: Array = []
	for index in range(30):
		rects.append(_cell_rect(index))
	return rects

func _draw() -> void:
	if size.x <= 1.0 or size.y <= 1.0:
		return
	draw_style_box(_box(BG, BORDER, UiScale.RADIUS_MD, 1), Rect2(Vector2.ZERO, size))
	for index in range(30):
		_draw_cell(index)

func _draw_cell(index: int) -> void:
	var rect := _cell_rect(index)
	var day := index + 1
	var done := index < _marks.length()
	var current := day == _day
	var milestone := posmod(day, 5) == 0
	var fill := PAPER
	var border := Color(0.86, 0.79, 0.68, 0.8)
	var number_color := FUTURE_TEXT
	if done:
		fill = DONE_FILL
		border = DONE_BORDER
		number_color = DONE_TEXT
	elif current:
		fill = Color(1.0, 0.95, 0.80)
		border = GOLD if _can_claim else Color(0.72, 0.52, 0.24, 0.55)
		number_color = INK
	draw_style_box(_box(fill, border, UiScale.RADIUS_SM, 2 if current else 1), rect)
	if _font != null:
		var font_size := UiScale.TYPE_CAPTION
		draw_string(_font, Vector2(rect.position.x, rect.get_center().y + float(font_size) * 0.35), str(day), HORIZONTAL_ALIGNMENT_CENTER, rect.size.x, font_size, number_color)
	if done:
		var mark := _marks.substr(index, 1)
		var mark_color := GOLD if mark == "h" else Color(0.30, 0.56, 0.36)
		draw_circle(Vector2(rect.end.x - 7.0, rect.position.y + 7.0), 3.0, mark_color)
	if milestone:
		var star_center := Vector2(rect.end.x - 7.0, rect.end.y - 7.0)
		_star(star_center, 4.0, 1.8, GOLD)
	if current and _claimed_today:
		draw_arc(rect.get_center(), minf(rect.size.x, rect.size.y) * 0.28, -0.4 * PI, 0.4 * PI, 12, Color(0.72, 0.52, 0.24, 0.75), 2.0, true)

func _star(center: Vector2, outer: float, inner: float, color: Color) -> void:
	var points := PackedVector2Array()
	for index in range(10):
		var radius := outer if index % 2 == 0 else inner
		var angle := -0.5 * PI + float(index) * PI / 5.0
		points.append(center + Vector2(cos(angle) * radius, sin(angle) * radius))
	draw_colored_polygon(points, color)

func _box(color: Color, border: Color, radius: int, border_width: int) -> StyleBoxFlat:
	var box := StyleBoxFlat.new()
	box.bg_color = color
	box.set_border_width_all(border_width)
	box.border_color = border
	box.set_corner_radius_all(radius)
	return box
