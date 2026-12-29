class_name ArtAudioBank
extends RefCounted

# Mobile-safe runtime router for ART audio.
#
# The 138 catalog streams are synthesized procedurally by AudioSynth. Desktop
# and iOS play the generated in-memory PCM directly. Android must not: Godot
# 4.7.2 can SIGSEGV in OpenSL/AudioTrack while generated AudioStreamWAV cues
# play (godotengine/godot#126555). On Android this router loads the imported OGG
# bank under res://assets/audio/bank, generated offline from the same source
# streams by scripts/build_audio_bank.py. Looping music, synchronized stems and
# ambience beds are marked loop=true here so every platform loops identically.
#
# If an Android asset is missing the router returns null (that one cue stays
# silent). It never falls back to generated WAV on the mobile path.

const AudioSynth := preload("res://src/core/audio_synth.gd")
const AudioPlatform := preload("res://src/core/audio_platform.gd")
const Catalog := preload("res://src/core/audio_catalog.gd")

const BANK_ROOT := "res://assets/audio/bank"

static var _force_imported := false
static var _missing_warned: Dictionary = {}

# Test hook: lets desktop TDD exercise the exact Android loader/routing path.
static func set_force_imported_for_tests(value: bool) -> void:
	_force_imported = value

static func imported_bank_active() -> bool:
	if _force_imported:
		return true
	return AudioPlatform.backend_for_platform(OS.get_name()) == AudioPlatform.ANDROID_BACKEND

static func backend_name() -> String:
	return AudioPlatform.ANDROID_BACKEND if imported_bank_active() else AudioPlatform.GENERATED_BACKEND

# --- imported asset paths ---

static func legacy_asset(property_name: String) -> String:
	return "%s/legacy/%s.ogg" % [BANK_ROOT, property_name.trim_prefix("_wav_")]

static func music_theme_asset(theme_id: String) -> String:
	return "%s/music/%s_base.ogg" % [BANK_ROOT, theme_id]

static func music_layer_asset(theme_id: String, layer_id: String) -> String:
	return "%s/music/%s_%s.ogg" % [BANK_ROOT, theme_id, layer_id]

static func ambience_asset(ambience_id: String) -> String:
	return "%s/ambience/%s.ogg" % [BANK_ROOT, ambience_id]

static func foley_asset(cue_id: String) -> String:
	return "%s/foley/%s.ogg" % [BANK_ROOT, cue_id]

static func voice_asset(speaker_id: String, mood: String) -> String:
	return "%s/voice/%s_%s.ogg" % [BANK_ROOT, speaker_id, mood]

# Every imported stream the runtime can request, in one complete list.
static func imported_asset_paths() -> Array:
	var paths: Array = []
	for raw_property in Catalog.LEGACY_FOLEY_IDS:
		paths.append(legacy_asset(String(raw_property)))
	for raw_theme in Catalog.MUSIC_THEME_IDS:
		var theme_id := String(raw_theme)
		paths.append(music_theme_asset(theme_id))
		for raw_layer in Catalog.MUSIC_LAYER_IDS:
			paths.append(music_layer_asset(theme_id, String(raw_layer)))
	for raw_ambience in Catalog.AMBIENCE_IDS:
		paths.append(ambience_asset(String(raw_ambience)))
	for raw_cue in AudioSynth.get_foley_cue_ids():
		paths.append(foley_asset(String(raw_cue)))
	for raw_voice in AudioSynth.get_voice_ids():
		var parts := String(raw_voice).split("|")
		paths.append(voice_asset(parts[0], parts[1]))
	return paths

# --- runtime routing ---

static func legacy_stream(property_name: String) -> AudioStream:
	if imported_bank_active():
		return _load_imported(legacy_asset(property_name), false)
	return AudioSynth.make_legacy_stream(property_name)

static func music_theme(theme_id: String) -> AudioStream:
	if imported_bank_active():
		return _load_imported(music_theme_asset(theme_id), true)
	return AudioSynth.make_music_theme(theme_id)

static func music_layers(theme_id: String) -> Dictionary:
	if not imported_bank_active():
		return AudioSynth.make_music_layers(theme_id)
	var layers := {}
	for raw_layer in Catalog.MUSIC_LAYER_IDS:
		var layer_id := String(raw_layer)
		layers[layer_id] = _load_imported(music_layer_asset(theme_id, layer_id), true)
	return layers

static func ambience_loop(ambience_id: String) -> AudioStream:
	if imported_bank_active():
		return _load_imported(ambience_asset(ambience_id), true)
	return AudioSynth.make_ambience_loop(ambience_id)

static func foley(cue_id: String) -> AudioStream:
	if imported_bank_active():
		return _load_imported(foley_asset(cue_id), false)
	return AudioSynth.make_foley(cue_id)

static func voice_bark(speaker_id: String, mood: String) -> AudioStream:
	if imported_bank_active():
		return _load_imported(voice_asset(speaker_id, mood), false)
	return AudioSynth.make_voice_bark(speaker_id, mood)

static func _load_imported(path: String, loop: bool) -> AudioStream:
	if not ResourceLoader.exists(path):
		_warn_missing(path)
		return null
	var resource: Resource = load(path)
	var stream := resource as AudioStream
	if stream == null:
		_warn_missing(path)
		return null
	# Defence in depth: a generated in-memory WAV here would reintroduce the
	# exact Android AudioTrack crash this router exists to prevent.
	if stream is AudioStreamWAV:
		_warn_missing(path + " (unexpected WAV)")
		return null
	if stream is AudioStreamOggVorbis:
		(stream as AudioStreamOggVorbis).loop = loop
	return stream

static func _warn_missing(path: String) -> void:
	if _missing_warned.has(path):
		return
	_missing_warned[path] = true
	push_warning("ART audio bank asset missing or invalid: %s" % path)
