class_name ArtAccessibility
extends RefCounted

# Accessibility helpers for ART Simulator. Godot 4.7 can expose controls to a
# platform screen reader through Control.accessibility_* metadata, and can
# speak selected text through the operating system's text-to-speech voice.
# Narration is opt-in; screen-reader metadata is always available.

const SPEECH_MAX_CHARS := 280
const SPEECH_VOLUME := 90
const SPEECH_PITCH := 1.0
const SPEECH_RATE := 1.0
const ACCESSIBILITY_LIVE_OFF := 0
const ACCESSIBILITY_LIVE_POLITE := 1
const ACCESSIBILITY_LIVE_ASSERTIVE := 2

static func clean_speech(text_value: Variant) -> String:
	if text_value == null:
		return ""
	var text := String(text_value)
	if text.contains("["):
		var bracket := RegEx.new()
		bracket.compile("\\[[^\\]]+\\]")
		text = bracket.sub(text, "", true)
	text = text.replace(" · ", ", ").replace("★", "").replace("✓", "").replace("×", "").replace("→", "").replace("·", ",")
	text = text.replace("\n", " ").replace("\t", " ")
	text = text.strip_edges()
	while text.contains("  "):
		text = text.replace("  ", " ")
	if text.length() > SPEECH_MAX_CHARS:
		text = text.substr(0, SPEECH_MAX_CHARS - 3).strip_edges() + "..."
	return text

static func choose_voice(voices: Array, locale: String) -> String:
	var wanted := "id" if locale == "id" else "en"
	var candidates: Array = [wanted]
	if wanted != "en":
		candidates.append("en")
	for target in candidates:
		for raw in voices:
			if typeof(raw) != TYPE_DICTIONARY:
				continue
			var voice: Dictionary = raw
			var language := String(voice.get("language", "")).to_lower()
			var voice_id := String(voice.get("id", ""))
			if voice_id != "" and (language == String(target) or language.begins_with(String(target) + "-")):
				return voice_id
	for raw in voices:
		if typeof(raw) != TYPE_DICTIONARY:
			continue
		var voice: Dictionary = raw
		var voice_id := String(voice.get("id", ""))
		if voice_id != "":
			return voice_id
	return ""

static func speech_available(locale: String) -> bool:
	if not DisplayServer.has_feature(DisplayServer.FEATURE_TEXT_TO_SPEECH):
		return false
	return not choose_voice(DisplayServer.tts_get_voices(), locale).is_empty()

static func speak(text_value: Variant, locale: String, interrupt: bool = true) -> bool:
	if not speech_available(locale):
		return false
	var text := clean_speech(text_value)
	if text == "":
		return false
	var voice := choose_voice(DisplayServer.tts_get_voices(), locale)
	if voice == "":
		return false
	DisplayServer.tts_speak(text, voice, SPEECH_VOLUME, SPEECH_PITCH, SPEECH_RATE, 0, interrupt)
	return true

static func stop_speech() -> void:
	DisplayServer.tts_stop()

static func speech_name_for(control: Control) -> String:
	if control == null:
		return ""
	var accessible_name := control.accessibility_name.strip_edges()
	if accessible_name != "":
		return clean_speech(accessible_name)
	if control is Button or control is Label or control is RichTextLabel:
		var text_value: Variant = control.get("text")
		if text_value != null and String(text_value).strip_edges() != "":
			return clean_speech(text_value)
	var tooltip := control.tooltip_text.strip_edges()
	if tooltip != "":
		return clean_speech(tooltip)
	return ""

static func os_flag_is_on(value: Variant) -> bool:
	return int(value) > 0

static func system_preferences() -> Dictionary:
	return {
		"screen_reader": os_flag_is_on(DisplayServer.accessibility_screen_reader_active()),
		"reduce_motion": os_flag_is_on(DisplayServer.accessibility_should_reduce_animation()),
		"reduce_transparency": os_flag_is_on(DisplayServer.accessibility_should_reduce_transparency()),
		"increase_contrast": os_flag_is_on(DisplayServer.accessibility_should_increase_contrast()),
	}
