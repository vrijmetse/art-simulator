class_name ArtAudioCatalog
extends RefCounted

# Original procedural audio catalog for ART Simulator.
# Every cue is synthesized from oscillators and filtered noise in audio_synth.gd.
# No sampled or third-party audio is used.

const MUSIC_THEME_IDS := ["cozy", "morning", "street", "work", "night", "title"]
const MUSIC_LAYER_IDS := ["motion", "sparkle"]
# Each theme can add synchronized vertical stems on top of its base arrangement.
# Stem lengths are derived from the theme's melody, so every layer loops together.
const MUSIC_LAYER_SPECS := {
	"cozy": {"shaker_every": 2, "thump_every": 8},
	"morning": {"shaker_every": 2, "thump_every": 8},
	"street": {"shaker_every": 2, "thump_every": 4},
	"work": {"shaker_every": 2, "thump_every": 4},
	"night": {"shaker_every": 4, "thump_every": 8},
	"title": {"shaker_every": 2, "thump_every": 12},
}
# Shared source for the cozy base theme and its adaptive layers.
const COZY_MELODY_HZ := [
	523.25, 0.0, 392.00, 440.00, 523.25, 0.0, 659.25, 587.33,
	523.25, 440.00, 392.00, 0.0, 329.63, 392.00, 440.00, 0.0,
	587.33, 0.0, 523.25, 440.00, 392.00, 0.0, 329.63, 293.66,
	261.63, 329.63, 392.00, 0.0, 440.00, 392.00, 329.63, 0.0,
	659.25, 0.0, 587.33, 523.25, 440.00, 0.0, 523.25, 587.33,
	659.25, 523.25, 440.00, 0.0, 392.00, 440.00, 523.25, 0.0,
	587.33, 523.25, 440.00, 392.00, 329.63, 0.0, 392.00, 440.00,
	392.00, 329.63, 293.66, 0.0, 261.63, 329.63, 392.00, 0.0,
]
const COZY_BASS_HZ := [
	130.81, 196.00, 164.81, 196.00,
	146.83, 220.00, 196.00, 130.81,
	164.81, 220.00, 196.00, 146.83,
	130.81, 164.81, 196.00, 130.81,
]
const AMBIENCE_IDS := ["rain", "home_room", "street_day", "shift_kitchen", "morning_birds", "night_crickets", "evening_cicadas", "wind_breeze"]

const LEGACY_FOLEY_IDS := [
	"_wav_coin", "_wav_ring", "_wav_sweep", "_wav_fanfare", "_wav_buzz", "_wav_click",
	"_wav_door", "_wav_chore_tick", "_wav_step", "_wav_step_wet", "_wav_rooster",
	"_wav_cat", "_wav_prayer", "_wav_sleep", "_wav_dish", "_wav_sizzle", "_wav_cloth",
	"_wav_thunder",
]

const VOICE_MOODS := ["happy", "neutral", "worried"]

const VOICE_PROFILES := {
	"ibu_melati": {"pitch": 208.0, "warmth": 0.35, "vib": 5.1},
	"mbak_dewi": {"pitch": 232.0, "warmth": 0.26, "vib": 5.8},
	"pak_budi": {"pitch": 124.0, "warmth": 0.42, "vib": 4.4},
	"ibu_sari": {"pitch": 224.0, "warmth": 0.30, "vib": 5.3},
	"ibu_citra": {"pitch": 244.0, "warmth": 0.27, "vib": 5.6},
	"pak_hendra": {"pitch": 112.0, "warmth": 0.46, "vib": 4.1},
	"pak_rt": {"pitch": 116.0, "warmth": 0.45, "vib": 4.0},
	"bang_ojek": {"pitch": 132.0, "warmth": 0.38, "vib": 4.7},
	"kurir_paket": {"pitch": 137.0, "warmth": 0.35, "vib": 5.0},
	"anak_sekolah": {"pitch": 318.0, "warmth": 0.18, "vib": 6.3},
	"pak_agus": {"pitch": 126.0, "warmth": 0.44, "vib": 4.2},
	"kakak_nadine": {"pitch": 262.0, "warmth": 0.24, "vib": 5.9},
	"kakak_maya": {"pitch": 286.0, "warmth": 0.20, "vib": 6.1},
	"ibu_tini": {"pitch": 198.0, "warmth": 0.37, "vib": 5.0},
	"mbak_rina": {"pitch": 220.0, "warmth": 0.31, "vib": 5.4},
	"adik_bima": {"pitch": 334.0, "warmth": 0.16, "vib": 6.5},
}

const FOLEY_SPECS := {
	# UI feedback
	"ui_hover": {"f": 920.0, "d": 0.045, "a": 0.11, "w": 0, "decay": 34.0},
	"ui_back": {"f": 560.0, "f1": 420.0, "d": 0.11, "a": 0.14, "w": 1, "decay": 20.0},
	"ui_open": {"f": 640.0, "f1": 880.0, "d": 0.12, "a": 0.16, "w": 0, "decay": 17.0},
	"ui_close": {"f": 780.0, "f1": 520.0, "d": 0.12, "a": 0.15, "w": 0, "decay": 18.0},
	"ui_error": {"f": 220.0, "f2": 196.0, "h2": 0.35, "d": 0.20, "a": 0.18, "w": 2, "decay": 10.0},
	"ui_confirm": {"f": 660.0, "f2": 990.0, "h2": 0.30, "d": 0.18, "a": 0.15, "w": 0, "decay": 17.0},
	"ui_pop": {"f": 1320.0, "f1": 1760.0, "d": 0.06, "a": 0.14, "w": 0, "decay": 38.0},
	"ui_tab": {"f": 740.0, "f2": 1110.0, "h2": 0.18, "d": 0.07, "a": 0.12, "w": 1, "decay": 28.0},
	# Kitchen and household foley
	"plate_clink": {"f": 1780.0, "f2": 2660.0, "h2": 0.40, "d": 0.22, "a": 0.13, "w": 0, "decay": 23.0, "noise": 0.04, "lp": 0.7},
	"glass_clink": {"f": 2360.0, "f2": 3540.0, "h2": 0.30, "d": 0.28, "a": 0.11, "w": 0, "decay": 19.0},
	"drawer_open": {"f": 190.0, "d": 0.28, "a": 0.21, "w": 1, "noise": 0.15, "lp": 0.55, "sus": true},
	"drawer_close": {"f": 150.0, "f2": 300.0, "h2": 0.30, "d": 0.18, "a": 0.22, "w": 1, "decay": 15.0, "noise": 0.12, "lp": 0.5},
	"cabinet_knock": {"f": 168.0, "f2": 336.0, "h2": 0.35, "d": 0.16, "a": 0.27, "w": 1, "decay": 24.0, "noise": 0.09, "lp": 0.6},
	"tap_water": {"f": 250.0, "d": 0.62, "a": 0.19, "w": 1, "noise": 0.18, "lp": 0.55, "sus": true},
	"bucket_fill": {"f": 280.0, "d": 0.72, "a": 0.18, "w": 1, "noise": 0.16, "lp": 0.4, "sus": true},
	"faucet_close": {"f": 520.0, "f1": 300.0, "d": 0.17, "a": 0.18, "w": 1, "decay": 12.0, "noise": 0.10, "lp": 0.55},
	"broom_tap": {"f": 185.0, "d": 0.16, "a": 0.17, "w": 1, "decay": 18.0, "noise": 0.21, "lp": 0.6},
	"mop_slosh": {"f": 118.0, "d": 0.28, "a": 0.15, "w": 1, "noise": 0.21, "lp": 0.45, "sus": true},
	"cloth_wipe": {"f": 300.0, "d": 0.30, "a": 0.10, "w": 1, "noise": 0.18, "lp": 0.5, "sus": true},
	"sponge_scrub": {"f": 370.0, "d": 0.26, "a": 0.10, "w": 1, "noise": 0.22, "lp": 0.62, "sus": true},
	"knife_chop": {"f": 1380.0, "f2": 2070.0, "h2": 0.38, "d": 0.09, "a": 0.23, "w": 0, "decay": 40.0, "noise": 0.11, "lp": 0.72},
	"kettle_whistle": {"f": 1170.0, "f1": 1480.0, "f2": 2340.0, "h2": 0.25, "d": 0.82, "a": 0.10, "w": 0, "sus": true, "vib": 5.4, "vibamt": 0.025},
	"rice_pour": {"f": 360.0, "d": 0.52, "a": 0.14, "w": 1, "noise": 0.21, "lp": 0.7, "sus": true},
	"pan_clang": {"f": 880.0, "f2": 1760.0, "h2": 0.5, "d": 0.52, "a": 0.14, "w": 0, "decay": 8.0, "noise": 0.11, "lp": 0.7},
	"blender_hum": {"f": 138.0, "f2": 276.0, "h2": 0.3, "d": 0.72, "a": 0.16, "w": 3, "noise": 0.10, "lp": 0.4, "sus": true},
	"fridge_open": {"f": 180.0, "d": 0.25, "a": 0.16, "w": 1, "decay": 10.0, "noise": 0.11, "lp": 0.5},
	"fridge_close": {"f": 118.0, "f2": 236.0, "h2": 0.3, "d": 0.21, "a": 0.18, "w": 1, "decay": 14.0, "noise": 0.13, "lp": 0.5},
	# Door, parcel and errand foley
	"trash_bag": {"f": 130.0, "d": 0.34, "a": 0.17, "w": 1, "decay": 9.0, "noise": 0.25, "lp": 0.55},
	"keys_jingle": {"f": 2600.0, "f2": 3900.0, "h2": 0.35, "d": 0.25, "a": 0.13, "w": 0, "decay": 13.0, "noise": 0.05, "lp": 0.75},
	"lock_click": {"f": 2350.0, "f2": 3520.0, "h2": 0.25, "d": 0.065, "a": 0.20, "w": 0, "decay": 44.0},
	"gate_latch": {"f": 260.0, "f2": 520.0, "h2": 0.30, "d": 0.24, "a": 0.21, "w": 1, "decay": 13.0, "noise": 0.12, "lp": 0.55},
	"mailbox": {"f": 420.0, "f2": 630.0, "h2": 0.30, "d": 0.25, "a": 0.17, "w": 1, "decay": 11.0, "noise": 0.08, "lp": 0.6},
	"parcel_drop": {"f": 102.0, "f2": 204.0, "h2": 0.3, "d": 0.28, "a": 0.22, "w": 1, "decay": 12.0, "noise": 0.20, "lp": 0.45},
	"coin_pouch": {"f": 1750.0, "f2": 2440.0, "h2": 0.4, "d": 0.24, "a": 0.13, "w": 0, "decay": 15.0, "noise": 0.07, "lp": 0.72},
	"receipt_tear": {"f": 600.0, "d": 0.32, "a": 0.13, "w": 1, "noise": 0.24, "lp": 0.76, "sus": true},
	# Street life
	"bird_chirp": {"f": 2250.0, "f1": 3050.0, "f2": 3400.0, "h2": 0.22, "d": 0.22, "a": 0.11, "w": 0, "decay": 13.0, "vib": 9.0, "vibamt": 0.08},
	"bike_bell": {"f": 1520.0, "f2": 2280.0, "h2": 0.45, "d": 0.48, "a": 0.12, "w": 0, "decay": 8.0},
	"motorbike_pass": {"f": 88.0, "f1": 144.0, "f2": 176.0, "h2": 0.35, "d": 0.52, "a": 0.14, "w": 1, "sus": true, "noise": 0.15, "lp": 0.4, "vib": 8.0, "vibamt": 0.07},
	"angkot_horn": {"f": 330.0, "f2": 440.0, "h2": 0.55, "d": 0.48, "a": 0.12, "w": 2, "decay": 2.6, "sus": true},
	"dog_bark": {"f": 176.0, "f2": 352.0, "h2": 0.38, "d": 0.27, "a": 0.19, "w": 1, "decay": 12.0, "noise": 0.14, "lp": 0.48},
	"child_laugh": {"f": 520.0, "f1": 640.0, "f2": 780.0, "h2": 0.30, "d": 0.40, "a": 0.12, "w": 1, "decay": 7.0, "vib": 10.0, "vibamt": 0.10},
	"cat_purr": {"f": 52.0, "f2": 104.0, "h2": 0.20, "d": 0.78, "a": 0.18, "w": 3, "sus": true, "noise": 0.07, "lp": 0.35, "vib": 13.0, "vibamt": 0.10},
	# Rewards and ceremony
	"stamp_hit": {"f": 176.0, "f2": 352.0, "h2": 0.35, "d": 0.14, "a": 0.22, "w": 1, "decay": 30.0, "noise": 0.16, "lp": 0.55},
	"paper_flip": {"f": 680.0, "d": 0.20, "a": 0.10, "w": 1, "noise": 0.18, "lp": 0.62, "sus": true},
	"bell_small": {"f": 2080.0, "f2": 3120.0, "h2": 0.35, "d": 0.48, "a": 0.12, "w": 0, "decay": 7.5},
	"gong_soft": {"f": 216.0, "f2": 324.0, "h2": 0.40, "d": 1.15, "a": 0.16, "w": 0, "decay": 3.0},
}

const MUSIC_PATTERNS := {
	"morning": {
		"step_s": 0.25,
		"lead_mode": "flute",
		"lead_amp": 0.15,
		"bass_mode": "pluck",
		"bass_amp": 0.11,
		"bass_step_s": 1.0,
		"drone_hz": 130.81,
		"drone_amp": 0.025,
		"melody": [
			72, 0, 76, 79, 0, 76, 74, 72, 74, 0, 79, 76, 0, 72, 74, 0,
			76, 0, 79, 81, 0, 79, 76, 74, 72, 0, 74, 76, 0, 72, 69, 0,
			67, 0, 72, 74, 0, 76, 79, 0, 76, 74, 72, 0, 69, 72, 74, 72,
		],
		"bass": [48, 55, 48, 55, 53, 55, 48, 55, 48, 55, 48, 55],
	},
	"street": {
		"step_s": 0.25,
		"lead_mode": "pluck",
		"lead_amp": 0.15,
		"bass_mode": "pluck",
		"bass_amp": 0.12,
		"bass_step_s": 1.0,
		"drone_hz": 98.0,
		"drone_amp": 0.02,
		"melody": [
			67, 0, 0, 72, 0, 74, 76, 0, 74, 0, 72, 0, 67, 69, 0, 72,
			0, 74, 0, 76, 0, 79, 76, 0, 74, 72, 0, 67, 0, 69, 72, 0,
			67, 0, 0, 72, 0, 74, 76, 0, 79, 0, 76, 0, 74, 72, 0, 67,
		],
		"bass": [48, 0, 55, 0, 53, 0, 48, 0, 50, 0, 55, 0],
	},
	"work": {
		"step_s": 0.2,
		"lead_mode": "kalimba",
		"lead_amp": 0.14,
		"bass_mode": "pluck",
		"bass_amp": 0.12,
		"bass_step_s": 0.8,
		"drone_hz": 0.0,
		"drone_amp": 0.0,
		"melody": [
			72, 76, 79, 76, 74, 0, 72, 74, 76, 79, 81, 79, 76, 0, 74, 72,
			67, 72, 76, 72, 69, 0, 67, 69, 72, 74, 76, 74, 72, 0, 69, 67,
			72, 76, 79, 81, 79, 0, 76, 74, 72, 74, 76, 79, 76, 0, 74, 72,
			67, 69, 72, 74, 76, 0, 79, 76, 74, 72, 69, 67, 72, 0, 72, 0,
		],
		"bass": [48, 55, 50, 55, 48, 55, 53, 55, 48, 55, 50, 55, 48, 55, 53, 55],
	},
	"night": {
		"step_s": 0.5,
		"lead_mode": "bell",
		"lead_amp": 0.11,
		"bass_mode": "pluck",
		"bass_amp": 0.10,
		"bass_step_s": 2.0,
		"drone_hz": 65.41,
		"drone_amp": 0.035,
		"melody": [
			72, 0, 0, 0, 69, 0, 67, 0, 64, 0, 0, 0, 67, 0, 69, 0,
			72, 0, 74, 0, 72, 0, 69, 0, 67, 0, 64, 0, 62, 0, 60, 0,
		],
		"bass": [48, 48, 43, 45, 48, 50, 45, 48],
	},
	"title": {
		"step_s": 0.4,
		"lead_mode": "kalimba",
		"lead_amp": 0.13,
		"bass_mode": "pluck",
		"bass_amp": 0.10,
		"bass_step_s": 2.4,
		"drone_hz": 130.81,
		"drone_amp": 0.025,
		"melody": [
			72, 0, 76, 0, 79, 0, 76, 0, 74, 0, 72, 0, 69, 0, 72, 0,
			74, 0, 76, 0, 72, 0, 69, 0, 67, 0, 72, 0, 76, 0, 74, 0,
			72, 0, 69, 0, 67, 0, 69, 0, 72, 0, 74, 0, 76, 0, 79, 0,
		],
		"bass": [48, 55, 52, 55, 48, 50, 53, 55],
	},
}

const CHORE_FOLEY_POOLS := {
	"sweep_floor": ["broom_tap", "mop_slosh", "trash_bag"],
	"make_bed": ["cloth_wipe", "drawer_open", "cabinet_knock"],
	"wash_dishes": ["plate_clink", "glass_clink", "sponge_scrub", "tap_water", "faucet_close"],
	"cook_rice": ["knife_chop", "pan_clang", "rice_pour", "blender_hum", "fridge_open", "fridge_close"],
	"iron_laundry": ["cloth_wipe", "drawer_open"],
	"water_plants": ["tap_water", "bucket_fill", "faucet_close"],
}
