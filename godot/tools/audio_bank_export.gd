extends SceneTree

# Offline exporter for the mobile-safe ART audio bank.
#
# Godot 4.7.2 can SIGSEGV in the Android OpenSL/AudioTrack path while generated
# in-memory AudioStreamWAV cues play (godotengine/godot#126555). ART therefore
# keeps the generated synth for desktop/iOS and ships the very same 138 streams
# as imported OGG files for Android. This tool dumps the generated PCM as WAV;
# scripts/build_audio_bank.py encodes those WAVs to OGG and writes the manifest.
#
# Usage:
#   godot --headless --path godot --script res://tools/audio_bank_export.gd -- \
#       --out /tmp/art-audio-bank-wav

const AudioSynth := preload("res://src/core/audio_synth.gd")
const Catalog := preload("res://src/core/audio_catalog.gd")

var _out_dir := ""
var _written := 0

func _initialize() -> void:
	for arg in OS.get_cmdline_user_args():
		if arg.begins_with("--out="):
			_out_dir = arg.substr("--out=".length())
	if _out_dir.is_empty():
		push_error("Missing --out=<directory>")
		quit(2)
		return
	DirAccess.make_dir_recursive_absolute(_out_dir)

	for raw_property in Catalog.LEGACY_FOLEY_IDS:
		var property_name := String(raw_property)
		_write("legacy/%s" % property_name.trim_prefix("_wav_"), AudioSynth.make_legacy_stream(property_name))

	for raw_theme in Catalog.MUSIC_THEME_IDS:
		var theme_id := String(raw_theme)
		_write("music/%s_base" % theme_id, AudioSynth.make_music_theme(theme_id))
		for raw_layer in Catalog.MUSIC_LAYER_IDS:
			var layer_id := String(raw_layer)
			_write("music/%s_%s" % [theme_id, layer_id], AudioSynth.make_music_layer(theme_id, layer_id))

	for raw_ambience in Catalog.AMBIENCE_IDS:
		var ambience_id := String(raw_ambience)
		_write("ambience/%s" % ambience_id, AudioSynth.make_ambience_loop(ambience_id))

	for raw_cue in AudioSynth.get_foley_cue_ids():
		var cue_id := String(raw_cue)
		_write("foley/%s" % cue_id, AudioSynth.make_foley(cue_id))

	for raw_voice in AudioSynth.get_voice_ids():
		var parts := String(raw_voice).split("|")
		_write("voice/%s_%s" % [parts[0], parts[1]], AudioSynth.make_voice_bark(parts[0], parts[1]))

	print("ART_AUDIO_BANK_EXPORTED %d streams to %s" % [_written, _out_dir])
	quit(0)

func _write(relative_stem: String, stream: AudioStreamWAV) -> void:
	if stream == null:
		push_error("No stream generated for %s" % relative_stem)
		return
	var file_path := "%s/%s.wav" % [_out_dir, relative_stem]
	DirAccess.make_dir_recursive_absolute(file_path.get_base_dir())
	var err := stream.save_to_wav(file_path)
	if err != OK:
		push_error("Could not write %s (error %d)" % [file_path, err])
		return
	_written += 1
