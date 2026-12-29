class_name ArtPracticeGauge
extends Control

var value := 0.0:
	set(next_value):
		var clamped := clampf(next_value, 0.0, 1.0)
		if is_equal_approx(clamped, value):
			return
		value = clamped
		queue_redraw()

var zone_start := 0.42
var zone_end := 0.62
var show_fill := false
var track_color := Color(0.925, 0.890, 0.835)
var zone_color := Color(0.129, 0.431, 0.263, 0.82)
var fill_color := Color(0.86, 0.62, 0.26, 0.82)
var marker_color := Color(0.24, 0.16, 0.09)

func _ready() -> void:
	custom_minimum_size.y = maxf(custom_minimum_size.y, 28.0)
	mouse_filter = Control.MOUSE_FILTER_IGNORE

func _draw() -> void:
	var bounds := Rect2(Vector2.ZERO, size)
	var radius := minf(size.y * 0.5, 14.0)
	draw_style_box(_rounded(track_color, radius), bounds)
	if show_fill and value > 0.0:
		draw_style_box(_rounded(fill_color, radius), Rect2(0.0, 0.0, size.x * value, size.y))
	var start := clampf(zone_start, 0.0, 1.0)
	var finish := clampf(zone_end, start, 1.0)
	var zone_rect := Rect2(size.x * start, 0.0, size.x * (finish - start), size.y)
	draw_style_box(_rounded(Color(zone_color, 0.82), radius * 0.75), zone_rect)
	var marker_x := clampf(size.x * value, 0.0, size.x)
	draw_style_box(_rounded(marker_color, 3.0), Rect2(marker_x - 3.0, -2.0, 6.0, size.y + 4.0))

func _rounded(color: Color, radius: float) -> StyleBoxFlat:
	var box := StyleBoxFlat.new()
	box.bg_color = color
	box.set_corner_radius_all(int(round(radius)))
	return box
