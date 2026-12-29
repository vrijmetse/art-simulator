class_name ArtAdaptiveMusic
extends Node

const AudioSynth := preload("res://src/core/audio_synth.gd")
const AudioBank := preload("res://src/core/audio_bank.gd")

const CROSSFADE_SECONDS := 1.6
const MIX_SMOOTH_SECONDS := 0.6
const BASE_VOLUME_DB := -18.0
const SILENCE_DB := -80.0

var _decks: Array = []
var _active_deck := 0
var _layer_ids: Array = []
var _base_streams: Dictionary = {}
var _layer_streams: Dictionary = {}
var _sync_streams: Dictionary = {}
var _enabled := false
var _requested_theme := ""
var _theme := ""
var _fading := false
var _fade_t := 0.0
var _incoming_theme := ""
var _mix_target: Dictionary = {}
var _mix_current: Dictionary = {}

func _init() -> void:
	_layer_ids = AudioSynth.get_music_layer_ids()
	for raw_layer_id in _layer_ids:
		var layer_id := String(raw_layer_id)
		_mix_target[layer_id] = SILENCE_DB
		_mix_current[layer_id] = SILENCE_DB

func _ready() -> void:
	set_process(true)
	_build_streams()
	for i in range(2):
		var deck := AudioStreamPlayer.new()
		deck.name = "MusicDeckA" if i == 0 else "MusicDeckB"
		deck.volume_db = SILENCE_DB
		add_child(deck)
		_decks.append(deck)

func _build_streams() -> void:
	for raw_theme_id in AudioSynth.get_music_theme_ids():
		var theme_id := String(raw_theme_id)
		var base := AudioBank.music_theme(theme_id)
		var layers: Dictionary = AudioBank.music_layers(theme_id)
		_base_streams[theme_id] = base
		_layer_streams[theme_id] = layers
		var sync := AudioStreamSynchronized.new()
		sync.set_stream_count(1 + _layer_ids.size())
		sync.set_sync_stream(0, base)
		sync.set_sync_stream_volume(0, 0.0)
		for i in range(_layer_ids.size()):
			var layer_id := String(_layer_ids[i])
			sync.set_sync_stream(1 + i, layers.get(layer_id, null))
			sync.set_sync_stream_volume(1 + i, SILENCE_DB)
		_sync_streams[theme_id] = sync

func get_base_streams() -> Dictionary:
	return _base_streams.duplicate()

func get_layer_streams(theme_id: String) -> Dictionary:
	var layers: Dictionary = _layer_streams.get(theme_id, {})
	return layers.duplicate()

func get_sync_streams() -> Dictionary:
	return _sync_streams.duplicate()

func get_layer_ids() -> Array:
	return _layer_ids.duplicate()

func get_active_player() -> AudioStreamPlayer:
	if _decks.is_empty():
		return null
	return _decks[_active_deck] as AudioStreamPlayer

func get_inactive_player() -> AudioStreamPlayer:
	if _decks.size() < 2:
		return null
	return _decks[1 - _active_deck] as AudioStreamPlayer

func is_enabled() -> bool:
	return _enabled

func is_fading() -> bool:
	return _fading

func get_current_theme() -> String:
	return _theme

func get_requested_theme() -> String:
	return _requested_theme

func get_mix_target() -> Dictionary:
	return _mix_target.duplicate()

func get_mix_current() -> Dictionary:
	return _mix_current.duplicate()

func set_enabled(value: bool) -> void:
	if value == _enabled:
		return
	_enabled = value
	if not value:
		_stop_all()
		_fading = false
		_theme = ""
		_incoming_theme = ""
		return
	if _requested_theme != "":
		_start_immediate(_requested_theme)

func set_theme(theme_id: String) -> void:
	if not _sync_streams.has(theme_id):
		return
	if theme_id == _requested_theme:
		return
	_requested_theme = theme_id
	if not _enabled:
		return
	if _fading:
		_finish_fade()
	if theme_id == _theme:
		return
	if _theme == "":
		_start_immediate(theme_id)
		return
	_begin_transition(theme_id)

func set_mix(energy: float, sparkle: float) -> void:
	_mix_target["motion"] = _mix_db(energy)
	_mix_target["sparkle"] = _mix_db(sparkle)

func _mix_db(value: float) -> float:
	var clamped := clampf(value, 0.0, 1.0)
	if clamped <= 0.01:
		return SILENCE_DB
	return linear_to_db(lerpf(0.18, 1.0, clamped))

func _start_immediate(theme_id: String) -> void:
	_fading = false
	_fade_t = 1.0
	_stop_all()
	var deck := _decks[_active_deck] as AudioStreamPlayer
	deck.stream = _sync_streams.get(theme_id, null)
	_apply_mix_to_stream(deck.stream)
	deck.volume_db = BASE_VOLUME_DB
	deck.play()
	_theme = theme_id
	_incoming_theme = theme_id

func _begin_transition(theme_id: String) -> void:
	var outgoing := _decks[_active_deck] as AudioStreamPlayer
	if not outgoing.playing:
		_start_immediate(theme_id)
		return
	var incoming_index := 1 - _active_deck
	var incoming := _decks[incoming_index] as AudioStreamPlayer
	incoming.stop()
	incoming.stream = _sync_streams.get(theme_id, null)
	_apply_mix_to_stream(incoming.stream)
	incoming.volume_db = SILENCE_DB
	incoming.play()
	_fading = true
	_fade_t = 0.0
	_incoming_theme = theme_id

func _finish_fade() -> void:
	if not _fading:
		return
	_fading = false
	_fade_t = 1.0
	var outgoing := _decks[_active_deck] as AudioStreamPlayer
	outgoing.stop()
	outgoing.volume_db = SILENCE_DB
	_active_deck = 1 - _active_deck
	var incoming := _decks[_active_deck] as AudioStreamPlayer
	incoming.volume_db = BASE_VOLUME_DB
	_theme = _incoming_theme

func _stop_all() -> void:
	for deck_value in _decks:
		var deck := deck_value as AudioStreamPlayer
		deck.stop()
		deck.volume_db = SILENCE_DB

func _process(delta: float) -> void:
	if not _enabled or _decks.size() < 2:
		return
	if _fading:
		_fade_t = minf(1.0, _fade_t + delta / CROSSFADE_SECONDS)
		var smooth := _fade_t * _fade_t * (3.0 - 2.0 * _fade_t)
		var outgoing := _decks[_active_deck] as AudioStreamPlayer
		var incoming := _decks[1 - _active_deck] as AudioStreamPlayer
		outgoing.volume_db = BASE_VOLUME_DB + linear_to_db(maxf(0.0001, 1.0 - smooth))
		incoming.volume_db = BASE_VOLUME_DB + linear_to_db(maxf(0.0001, smooth))
		if _fade_t >= 1.0:
			_finish_fade()
	_smooth_mix(delta)

func _smooth_mix(delta: float) -> void:
	var alpha := 1.0 - exp(-delta / maxf(0.001, MIX_SMOOTH_SECONDS))
	for raw_layer_id in _layer_ids:
		var layer_id := String(raw_layer_id)
		var current := float(_mix_current.get(layer_id, SILENCE_DB))
		var target := float(_mix_target.get(layer_id, SILENCE_DB))
		_mix_current[layer_id] = lerpf(current, target, alpha)
	_apply_mix_to_decks()

func _apply_mix_to_decks() -> void:
	for deck_value in _decks:
		var deck := deck_value as AudioStreamPlayer
		_apply_mix_to_stream(deck.stream)

func _apply_mix_to_stream(stream: Variant) -> void:
	if not (stream is AudioStreamSynchronized):
		return
	var sync := stream as AudioStreamSynchronized
	for i in range(_layer_ids.size()):
		var layer_id := String(_layer_ids[i])
		sync.set_sync_stream_volume(1 + i, float(_mix_current.get(layer_id, SILENCE_DB)))
