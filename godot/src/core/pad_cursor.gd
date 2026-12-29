class_name ArtPadCursor
extends RefCounted

const INITIAL_REPEAT := 0.24
const HOLD_REPEAT := 0.12

var _dir := Vector2.ZERO
var _repeat := 0.0
var _accept_was_down := false
var _accept_ready := false

func poll(delta: float) -> Dictionary:
	var dir := ArtPadInput.nav_dir()
	var move := Vector2.ZERO
	if dir != _dir:
		_dir = dir
		if dir != Vector2.ZERO:
			move = dir
			_repeat = INITIAL_REPEAT
		else:
			_repeat = 0.0
	elif dir != Vector2.ZERO:
		_repeat -= delta
		if _repeat <= 0.0:
			_repeat = HOLD_REPEAT
			move = dir
	var accept_now := ArtPadInput.accept_pressed()
	var accept_edge := false
	if not _accept_ready:
		_accept_ready = true
		_accept_was_down = accept_now
	else:
		accept_edge = accept_now and not _accept_was_down
		_accept_was_down = accept_now
	return {"move": move, "accept": accept_edge}
