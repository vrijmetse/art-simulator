class_name ArtAudioPlatform
extends RefCounted

# Godot 4.7.2 Android OpenSL playback can SIGSEGV in AudioTrack while generated
# in-memory AudioStreamWAV cues play or finish. The upstream report is
# https://github.com/godotengine/godot/issues/126555. ART therefore never plays
# generated WAV on Android: ArtAudioBank loads the imported OGG bank there.
# Desktop and iOS keep the generated-synth path. The decision is platform-name
# based so it can be covered without an Android device.
const ANDROID_WAV_CRASH_URL := "https://github.com/godotengine/godot/issues/126555"
const ANDROID_BACKEND := "imported_ogg"
const GENERATED_BACKEND := "generated_wav"

static func generated_wav_blocked(platform_name: String) -> bool:
	return platform_name == "Android"

static func backend_for_platform(platform_name: String) -> String:
	return ANDROID_BACKEND if generated_wav_blocked(platform_name) else GENERATED_BACKEND

static func backend() -> String:
	return backend_for_platform(OS.get_name())
