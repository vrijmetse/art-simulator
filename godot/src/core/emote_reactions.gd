class_name ArtEmoteReactions
extends RefCounted

const REACT_RADIUS := 3.4
const MAX_REACTORS := 2
const CLIP_CANDIDATES := {
	"Wave": ["Wave", "Talk"],
	"Celebrate": ["Celebrate", "Jump", "Wave"],
	"Talk": ["Talk", "Wave"],
	"Jump": ["Jump", "Celebrate", "Wave"],
}
const TEXTS := {
	"Wave": {"id": "Hai!", "en": "Hi!"},
	"Celebrate": {"id": "Hore!", "en": "Yay!"},
	"Talk": {"id": "Halo!", "en": "Hello!"},
	"Jump": {"id": "Wah!", "en": "Wow!"},
}

static func pick_clip(player_anim: String, available: Array) -> String:
	var candidates: Array = CLIP_CANDIDATES.get(player_anim, ["Wave", "Talk"])
	for raw in candidates:
		var candidate := String(raw)
		if available.has(candidate):
			return candidate
	return ""

static func reaction_text(player_anim: String, locale: String = "id") -> String:
	if not TEXTS.has(player_anim):
		return ""
	var entry: Dictionary = TEXTS[player_anim]
	return String(entry.get("en" if locale == "en" else "id", ""))
