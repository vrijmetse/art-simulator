class_name ArtAudioSynth
extends RefCounted

const Catalog := preload("res://src/core/audio_catalog.gd")

const SAMPLE_RATE := 22050
static var _music_theme_cache: Dictionary = {}
static var _music_layer_cache: Dictionary = {}

static func _build_wav(samples: PackedFloat32Array, loop: bool = false) -> AudioStreamWAV:
	var pcm := PackedByteArray()
	pcm.resize(samples.size() * 2)
	for i in range(samples.size()):
		var v := clampi(int(round(clampf(samples[i], -1.0, 1.0) * 32767.0)), -32768, 32767)
		pcm[i * 2] = v & 0xFF
		pcm[i * 2 + 1] = (v >> 8) & 0xFF

	var wav := AudioStreamWAV.new()
	wav.format = AudioStreamWAV.FORMAT_16_BITS
	wav.mix_rate = SAMPLE_RATE
	wav.stereo = false
	wav.data = pcm
	if loop:
		wav.loop_mode = AudioStreamWAV.LOOP_FORWARD
		wav.loop_begin = 0
		wav.loop_end = samples.size()
	return wav

static func _apply_loop_fade(buf: PackedFloat32Array, fade_samples: int) -> void:
	var n := mini(fade_samples, buf.size() / 4)
	if n <= 0:
		return
	for i in range(n):
		var w := 0.5 * (1.0 - cos(PI * float(i) / float(n)))
		buf[i] *= w
		buf[buf.size() - 1 - i] *= w

static func _append_tone(buf: PackedFloat32Array, start_idx: int, freq: float, dur_s: float, amp: float) -> void:
	var n := int(dur_s * SAMPLE_RATE)
	for i in range(n):
		var idx := start_idx + i
		if idx >= buf.size():
			break
		var t := float(i) / float(SAMPLE_RATE)
		var env := minf(1.0, t / 0.01) * exp(-t * 7.5)
		buf[idx] += sin(TAU * freq * t) * amp * env

static func make_coin_chime() -> AudioStreamWAV:
	var total := int(0.42 * SAMPLE_RATE)
	var buf := PackedFloat32Array()
	buf.resize(total)
	_append_tone(buf, 0, 523.25, 0.16, 0.35)
	_append_tone(buf, int(0.08 * SAMPLE_RATE), 659.25, 0.18, 0.35)
	_append_tone(buf, int(0.16 * SAMPLE_RATE), 783.99, 0.24, 0.38)
	return _build_wav(buf)

static func make_phone_ring() -> AudioStreamWAV:
	var total := int(0.55 * SAMPLE_RATE)
	var buf := PackedFloat32Array()
	buf.resize(total)
	for pulse in range(2):
		var off := int(float(pulse) * 0.25 * SAMPLE_RATE)
		var n := int(0.18 * SAMPLE_RATE)
		for i in range(n):
			var idx := off + i
			if idx >= total:
				break
			var t := float(i) / float(SAMPLE_RATE)
			var env := minf(1.0, t / 0.015) * minf(1.0, (0.18 - t) / 0.02)
			buf[idx] = (sin(TAU * 440.0 * t) + sin(TAU * 480.0 * t)) * 0.25 * env
	return _build_wav(buf)

static func make_broom_sweep() -> AudioStreamWAV:
	var total := int(0.28 * SAMPLE_RATE)
	var buf := PackedFloat32Array()
	buf.resize(total)
	var seed_val := 12345
	var lp := 0.0
	for i in range(total):
		seed_val = (seed_val * 1103515245 + 12345) & 0x7FFFFFFF
		var noise := (float(seed_val % 2000) / 1000.0) - 1.0
		lp = lp * 0.80 + noise * 0.20
		var t := float(i) / float(total)
		var env := sin(PI * t)
		buf[i] = lp * 0.30 * env
	return _build_wav(buf)

static func make_level_up_fanfare() -> AudioStreamWAV:
	var total := int(0.65 * SAMPLE_RATE)
	var buf := PackedFloat32Array()
	buf.resize(total)
	var notes := [523.25, 659.25, 783.99, 1046.50]
	for i in range(notes.size()):
		_append_tone(buf, int(float(i) * 0.11 * SAMPLE_RATE), notes[i], 0.30, 0.35)
	return _build_wav(buf)

static func make_warning_buzz() -> AudioStreamWAV:
	var total := int(0.32 * SAMPLE_RATE)
	var buf := PackedFloat32Array()
	buf.resize(total)
	_append_tone(buf, 0, 196.0, 0.14, 0.40)
	_append_tone(buf, int(0.15 * SAMPLE_RATE), 164.8, 0.16, 0.42)
	return _build_wav(buf)

static func _append_kalimba(buf: PackedFloat32Array, start_idx: int, freq: float, dur_s: float, amp: float) -> void:
	var n := int(dur_s * SAMPLE_RATE)
	for i in range(n):
		var idx := start_idx + i
		if idx >= buf.size():
			break
		var t := float(i) / float(SAMPLE_RATE)
		var env := minf(1.0, t / 0.008) * exp(-t * 4.2)
		var overtone_env := exp(-t * 14.0)
		var sample := sin(TAU * freq * t) + 0.25 * sin(TAU * freq * 2.0 * t) * overtone_env + 0.08 * sin(TAU * freq * 3.0 * t) * overtone_env
		buf[idx] += sample * amp * env

static func make_cozy_bgm_loop() -> AudioStreamWAV:
	var total := 16 * SAMPLE_RATE
	var buf := PackedFloat32Array()
	buf.resize(total)

	# Warm Indonesian pentatonic (Slendro/Pelog-inspired C major pentatonic)
	# 16-second A/B phrase (64 steps at 0.25s/step)
	var melody: Array = Catalog.COZY_MELODY_HZ
	var bass: Array = Catalog.COZY_BASS_HZ

	var step_s := 0.25
	for i in range(melody.size()):
		var freq: float = melody[i]
		if freq > 0.0:
			_append_kalimba(buf, int(float(i) * step_s * SAMPLE_RATE), freq, 0.65, 0.16)

	for b in range(bass.size()):
		_append_kalimba(buf, int(float(b) * 1.0 * SAMPLE_RATE), bass[b], 1.15, 0.12)

	_apply_loop_fade(buf, int(0.05 * SAMPLE_RATE))
	return _build_wav(buf, true)

static func make_rain_loop() -> AudioStreamWAV:
	var total := 3 * SAMPLE_RATE
	var buf := PackedFloat32Array()
	buf.resize(total)

	var seed_val := 98765
	var lp1 := 0.0
	var lp2 := 0.0
	for i in range(total):
		seed_val = (seed_val * 1103515245 + 12345) & 0x7FFFFFFF
		var noise := (float(seed_val % 2000) / 1000.0) - 1.0
		lp1 = lp1 * 0.85 + noise * 0.15
		lp2 = lp2 * 0.88 + lp1 * 0.12
		var t := float(i) / float(total)
		var swell := 0.85 + 0.15 * sin(TAU * t)
		buf[i] = lp2 * 0.22 * swell

	_apply_loop_fade(buf, int(0.06 * SAMPLE_RATE))
	return _build_wav(buf, true)


static func make_ui_click() -> AudioStreamWAV:
	var total := int(0.06 * SAMPLE_RATE)
	var buf := PackedFloat32Array()
	buf.resize(total)
	_append_tone(buf, 0, 880.0, 0.045, 0.25)
	return _build_wav(buf)


static func make_door_chime() -> AudioStreamWAV:
	var total := int(0.36 * SAMPLE_RATE)
	var buf := PackedFloat32Array()
	buf.resize(total)
	_append_kalimba(buf, 0, 659.25, 0.20, 0.30)
	_append_kalimba(buf, int(0.11 * SAMPLE_RATE), 783.99, 0.24, 0.32)
	return _build_wav(buf)


static func make_chore_tick() -> AudioStreamWAV:
	var total := int(0.08 * SAMPLE_RATE)
	var buf := PackedFloat32Array()
	buf.resize(total)
	_append_tone(buf, 0, 587.33, 0.06, 0.22)
	return _build_wav(buf)


static func make_footstep_tick() -> AudioStreamWAV:
	var total := int(0.07 * SAMPLE_RATE)
	var buf := PackedFloat32Array()
	buf.resize(total)
	var seed_val := 54321
	var lp := 0.0
	for i in range(total):
		seed_val = (seed_val * 1103515245 + 12345) & 0x7FFFFFFF
		var noise := (float(seed_val % 2000) / 1000.0) - 1.0
		lp = lp * 0.85 + noise * 0.15
		var t := float(i) / float(total)
		var env := exp(-t * 10.0)
		buf[i] = lp * 0.25 * env
	return _build_wav(buf)

static func make_wet_footstep() -> AudioStreamWAV:
	var total := int(0.11 * SAMPLE_RATE)
	var buf := PackedFloat32Array()
	buf.resize(total)
	var seed_val := 77711
	var lp := 0.0
	for i in range(total):
		seed_val = (seed_val * 1103515245 + 12345) & 0x7FFFFFFF
		var noise := (float(seed_val % 2000) / 1000.0) - 1.0
		lp = lp * 0.72 + noise * 0.28
		var t := float(i) / float(total)
		var env := exp(-t * 9.0)
		var splash := sin(TAU * 2200.0 * t * (1.0 - t * 0.4)) * 0.12 * exp(-t * 14.0)
		buf[i] = (lp * 0.22 + splash) * env
	return _build_wav(buf)

static func make_rooster_crow() -> AudioStreamWAV:
	var total := int(0.95 * SAMPLE_RATE)
	var buf := PackedFloat32Array()
	buf.resize(total)
	var segs := [
		{"start": 0.00, "dur": 0.12, "f0": 380.0, "f1": 440.0, "amp": 0.22},
		{"start": 0.14, "dur": 0.14, "f0": 440.0, "f1": 520.0, "amp": 0.26},
		{"start": 0.30, "dur": 0.18, "f0": 560.0, "f1": 680.0, "amp": 0.30},
		{"start": 0.50, "dur": 0.42, "f0": 720.0, "f1": 460.0, "amp": 0.32},
	]
	for seg in segs:
		var s_idx := int(float(seg["start"]) * SAMPLE_RATE)
		var d_samps := int(float(seg["dur"]) * SAMPLE_RATE)
		var f0: float = seg["f0"]
		var f1: float = seg["f1"]
		var amp: float = seg["amp"]
		for j in range(d_samps):
			var idx := s_idx + j
			if idx >= total:
				break
			var st := float(j) / float(d_samps)
			var cur_f := f0 + (f1 - f0) * st
			var env := sin(PI * st)
			var vib := sin(TAU * 6.5 * st) * 0.08
			var w := sin(TAU * cur_f * (float(j) / float(SAMPLE_RATE)) + vib)
			var harm := sin(TAU * cur_f * 2.0 * (float(j) / float(SAMPLE_RATE))) * 0.35
			buf[idx] += (w + harm) * amp * env
	return _build_wav(buf)

static func make_cat_meow() -> AudioStreamWAV:
	var total := int(0.48 * SAMPLE_RATE)
	var buf := PackedFloat32Array()
	buf.resize(total)
	for i in range(total):
		var t := float(i) / float(total)
		var pitch := 420.0 + 260.0 * sin(PI * t)
		var env := sin(PI * t) * (1.0 - t * 0.3)
		var w := sin(TAU * pitch * (float(i) / float(SAMPLE_RATE)))
		var harm := sin(TAU * pitch * 1.5 * (float(i) / float(SAMPLE_RATE))) * 0.25
		buf[i] = (w + harm) * 0.24 * env
	return _build_wav(buf)


static func make_prayer_chime() -> AudioStreamWAV:
	var total := int(0.75 * SAMPLE_RATE)
	var buf := PackedFloat32Array()
	buf.resize(total)
	_append_kalimba(buf, 0, 392.00, 0.34, 0.26)
	_append_kalimba(buf, int(0.16 * SAMPLE_RATE), 493.88, 0.36, 0.28)
	_append_kalimba(buf, int(0.32 * SAMPLE_RATE), 587.33, 0.42, 0.26)
	return _build_wav(buf)


static func make_sleep_lullaby() -> AudioStreamWAV:
	var total := int(0.68 * SAMPLE_RATE)
	var buf := PackedFloat32Array()
	buf.resize(total)
	_append_kalimba(buf, 0, 523.25, 0.32, 0.22)
	_append_kalimba(buf, int(0.22 * SAMPLE_RATE), 392.00, 0.44, 0.24)
	return _build_wav(buf)


static func make_dish_splash() -> AudioStreamWAV:
	var total := int(0.26 * SAMPLE_RATE)
	var buf := PackedFloat32Array()
	buf.resize(total)
	var seed_val := 33211
	var lp := 0.0
	for i in range(total):
		seed_val = (seed_val * 1103515245 + 12345) & 0x7FFFFFFF
		var noise := (float(seed_val % 2000) / 1000.0) - 1.0
		lp = lp * 0.65 + noise * 0.35
		var t := float(i) / float(total)
		buf[i] = lp * 0.26 * sin(PI * t)
	_append_tone(buf, int(0.03 * SAMPLE_RATE), 1174.66, 0.09, 0.18)
	return _build_wav(buf)


static func make_wok_sizzle() -> AudioStreamWAV:
	var total := int(0.30 * SAMPLE_RATE)
	var buf := PackedFloat32Array()
	buf.resize(total)
	var seed_val := 77419
	var prev := 0.0
	for i in range(total):
		seed_val = (seed_val * 1103515245 + 12345) & 0x7FFFFFFF
		var noise := (float(seed_val % 2000) / 1000.0) - 1.0
		var hp := noise - prev * 0.65
		prev = noise
		var t := float(i) / float(total)
		buf[i] = hp * 0.20 * sin(PI * t)
	_append_tone(buf, 0, 932.33, 0.04, 0.16)
	return _build_wav(buf)


static func make_cloth_snap() -> AudioStreamWAV:
	var total := int(0.20 * SAMPLE_RATE)
	var buf := PackedFloat32Array()
	buf.resize(total)
	var seed_val := 19283
	var lp := 0.0
	for i in range(total):
		seed_val = (seed_val * 1103515245 + 12345) & 0x7FFFFFFF
		var noise := (float(seed_val % 2000) / 1000.0) - 1.0
		lp = lp * 0.72 + noise * 0.28
		var t := float(i) / float(total)
		buf[i] = lp * 0.32 * exp(-t * 14.0)
	_append_kalimba(buf, int(0.04 * SAMPLE_RATE), 659.25, 0.14, 0.18)
	return _build_wav(buf)


static func make_thunder_rumble() -> AudioStreamWAV:
	var total := int(0.85 * SAMPLE_RATE)
	var buf := PackedFloat32Array()
	buf.resize(total)
	var seed_val := 51509
	var lp1 := 0.0
	var lp2 := 0.0
	for i in range(total):
		seed_val = (seed_val * 1103515245 + 12345) & 0x7FFFFFFF
		var noise := (float(seed_val % 2000) / 1000.0) - 1.0
		lp1 = lp1 * 0.94 + noise * 0.06
		lp2 = lp2 * 0.95 + lp1 * 0.05
		var t := float(i) / float(total)
		var env := minf(1.0, t * 8.0) * exp(-t * 2.4)
		buf[i] = lp2 * 0.85 * env
	return _build_wav(buf)

static func _wave_sample(wave: int, cycles: float) -> float:
	match wave:
		1:
			return (2.0 / PI) * asin(sin(TAU * cycles))
		2:
			return 1.0 if sin(TAU * cycles) >= 0.0 else -1.0
		3:
			return 2.0 * fposmod(cycles + 0.5, 1.0) - 1.0
		_:
			return sin(TAU * cycles)

static func _midi_to_hz(midi: float) -> float:
	return 440.0 * pow(2.0, (midi - 69.0) / 12.0)

static func _append_synth_note(buf: PackedFloat32Array, start_idx: int, freq: float, dur_s: float, amp: float, mode: String) -> void:
	if mode == "kalimba":
		_append_kalimba(buf, start_idx, freq, dur_s, amp)
		return
	var n := int(dur_s * SAMPLE_RATE)
	for i in range(n):
		var idx := start_idx + i
		if idx >= buf.size():
			break
		var t := float(i) / float(SAMPLE_RATE)
		var env := 1.0
		var sample := 0.0
		match mode:
			"flute":
				env = minf(1.0, t / 0.045) * exp(-t * 2.4)
				sample = sin(TAU * freq * t) + 0.16 * sin(TAU * freq * 2.0 * t)
			"pluck":
				env = minf(1.0, t / 0.005) * exp(-t * 7.2)
				sample = (2.0 / PI) * asin(sin(TAU * freq * t)) + 0.18 * sin(TAU * freq * 2.0 * t)
			"bell":
				env = minf(1.0, t / 0.004) * exp(-t * 4.5)
				sample = sin(TAU * freq * t) + 0.35 * sin(TAU * freq * 2.0 * t) + 0.15 * sin(TAU * freq * 3.0 * t)
			_:
				env = minf(1.0, t / 0.008) * exp(-t * 4.2)
				sample = sin(TAU * freq * t)
		buf[idx] += sample * amp * env

static func get_music_theme_ids() -> Array:
	return Catalog.MUSIC_THEME_IDS.duplicate()

static func get_music_layer_ids() -> Array:
	return Catalog.MUSIC_LAYER_IDS.duplicate()

static func get_ambience_ids() -> Array:
	return Catalog.AMBIENCE_IDS.duplicate()

static func get_foley_cue_ids() -> Array:
	return Catalog.FOLEY_SPECS.keys()

static func get_legacy_foley_ids() -> Array:
	return Catalog.LEGACY_FOLEY_IDS.duplicate()

static func make_legacy_stream(property_name: String) -> AudioStreamWAV:
	match property_name:
		"_wav_coin":
			return make_coin_chime()
		"_wav_ring":
			return make_phone_ring()
		"_wav_sweep":
			return make_broom_sweep()
		"_wav_fanfare":
			return make_level_up_fanfare()
		"_wav_buzz":
			return make_warning_buzz()
		"_wav_click":
			return make_ui_click()
		"_wav_door":
			return make_door_chime()
		"_wav_chore_tick":
			return make_chore_tick()
		"_wav_step":
			return make_footstep_tick()
		"_wav_step_wet":
			return make_wet_footstep()
		"_wav_rooster":
			return make_rooster_crow()
		"_wav_cat":
			return make_cat_meow()
		"_wav_prayer":
			return make_prayer_chime()
		"_wav_sleep":
			return make_sleep_lullaby()
		"_wav_dish":
			return make_dish_splash()
		"_wav_sizzle":
			return make_wok_sizzle()
		"_wav_cloth":
			return make_cloth_snap()
		"_wav_thunder":
			return make_thunder_rumble()
	return null

static func get_voice_ids() -> Array:
	var ids: Array = []
	for speaker_id in Catalog.VOICE_PROFILES:
		for mood in Catalog.VOICE_MOODS:
			ids.append("%s|%s" % [String(speaker_id), String(mood)])
	return ids

static func make_music_theme(theme_id: String) -> AudioStreamWAV:
	if _music_theme_cache.has(theme_id):
		return _music_theme_cache[theme_id] as AudioStreamWAV
	var stream: AudioStreamWAV = null
	if theme_id == "cozy":
		stream = make_cozy_bgm_loop()
	else:
		var pattern: Dictionary = Catalog.MUSIC_PATTERNS.get(theme_id, {})
		if not pattern.is_empty():
			stream = _render_music_pattern(pattern)
	if stream != null:
		_music_theme_cache[theme_id] = stream
	return stream

static func make_music_layers(theme_id: String) -> Dictionary:
	var layers := {}
	for raw_layer_id in get_music_layer_ids():
		var layer_id := String(raw_layer_id)
		layers[layer_id] = make_music_layer(theme_id, layer_id)
	return layers

static func make_music_layer(theme_id: String, layer_id: String) -> AudioStreamWAV:
	var cache_key := theme_id + "|" + layer_id
	if _music_layer_cache.has(cache_key):
		return _music_layer_cache[cache_key] as AudioStreamWAV
	if not (layer_id in Catalog.MUSIC_LAYER_IDS):
		return null
	var info := _music_layer_info(theme_id)
	if info.is_empty():
		return null
	var total := int(ceil(float(info.get("length_s", 0.0)) * SAMPLE_RATE))
	if total <= 0:
		return null
	var buf := PackedFloat32Array()
	buf.resize(total)
	match layer_id:
		"motion":
			_fill_music_motion(buf, info)
		"sparkle":
			_fill_music_sparkle(buf, info, theme_id)
		_:
			return null
	_apply_loop_fade(buf, int(0.02 * SAMPLE_RATE))
	var wav := _build_wav(buf, true)
	_music_layer_cache[cache_key] = wav
	return wav

static func _music_layer_info(theme_id: String) -> Dictionary:
	var notes: Array = []
	var step_s := 0.25
	if theme_id == "cozy":
		notes = Catalog.COZY_MELODY_HZ
	else:
		var pattern: Dictionary = Catalog.MUSIC_PATTERNS.get(theme_id, {})
		if pattern.is_empty():
			return {}
		notes = pattern.get("melody", [])
		step_s = float(pattern.get("step_s", 0.25))
	if notes.is_empty():
		return {}
	var spec: Dictionary = Catalog.MUSIC_LAYER_SPECS.get(theme_id, {})
	return {
		"length_s": float(notes.size()) * step_s,
		"step_s": step_s,
		"notes": notes,
		"shaker_every": int(spec.get("shaker_every", 2)),
		"thump_every": int(spec.get("thump_every", 8)),
	}

static func _fill_music_motion(buf: PackedFloat32Array, info: Dictionary) -> void:
	var step_s := float(info.get("step_s", 0.25))
	var total_s := float(info.get("length_s", 0.0))
	var shaker_every := maxi(1, int(info.get("shaker_every", 2)))
	var thump_every := maxi(1, int(info.get("thump_every", 8)))
	var steps := int(round(total_s / step_s))
	for i in range(steps):
		var t := float(i) * step_s
		if t < 0.16 or t > total_s - 0.55:
			continue
		var start := int(t * SAMPLE_RATE)
		if i % shaker_every == 0:
			var accent := 0.050 if i % (shaker_every * 2) == 0 else 0.037
			_append_shaker(buf, start, accent)
		if i % thump_every == 0:
			_append_thump(buf, start, 0.090)

static func _fill_music_sparkle(buf: PackedFloat32Array, info: Dictionary, theme_id: String) -> void:
	var notes: Array = info.get("notes", [])
	var step_s := float(info.get("step_s", 0.25))
	var total_s := float(info.get("length_s", 0.0))
	for i in range(notes.size()):
		if i % 8 != 2:
			continue
		var raw := float(notes[i])
		if raw <= 0.0:
			continue
		var t := float(i) * step_s
		if t < 0.20 or t > total_s - 1.20:
			continue
		var freq := raw * 2.0 if theme_id == "cozy" else _midi_to_hz(raw + 12.0)
		_append_synth_note(buf, int(t * SAMPLE_RATE), freq, 1.25, 0.034, "bell")

static func _append_shaker(buf: PackedFloat32Array, start_idx: int, amp: float) -> void:
	var n := int(0.075 * SAMPLE_RATE)
	var seed_val := 7919 + start_idx
	var low := 0.0
	for i in range(n):
		var idx := start_idx + i
		if idx >= buf.size():
			break
		seed_val = (seed_val * 1103515245 + 12345) & 0x7FFFFFFF
		var noise := (float(seed_val % 2000) / 1000.0) - 1.0
		var high := noise - low
		low = low * 0.82 + noise * 0.18
		var t := float(i) / float(SAMPLE_RATE)
		var env := minf(1.0, t / 0.004) * exp(-t * 58.0)
		buf[idx] += (noise * 0.65 + high * 0.35) * amp * env

static func _append_thump(buf: PackedFloat32Array, start_idx: int, amp: float) -> void:
	var n := int(0.26 * SAMPLE_RATE)
	for i in range(n):
		var idx := start_idx + i
		if idx >= buf.size():
			break
		var t := float(i) / float(SAMPLE_RATE)
		var freq := 48.0 + 48.0 * exp(-t * 10.0)
		var env := minf(1.0, t / 0.006) * exp(-t * 16.0)
		var sample := sin(TAU * freq * t) + 0.22 * sin(TAU * freq * 2.0 * t)
		buf[idx] += sample * amp * env

static func _render_music_pattern(pattern: Dictionary) -> AudioStreamWAV:
	var melody: Array = pattern.get("melody", [])
	var step_s := float(pattern.get("step_s", 0.25))
	if melody.is_empty():
		return null
	var total_s := float(melody.size()) * step_s
	var total := int(ceil(total_s * SAMPLE_RATE))
	var buf := PackedFloat32Array()
	buf.resize(total)
	var lead_mode := String(pattern.get("lead_mode", "kalimba"))
	var lead_amp := float(pattern.get("lead_amp", 0.14))
	var lead_dur := minf(0.9, maxf(0.25, step_s * 2.5))
	for i in range(melody.size()):
		var midi := float(melody[i])
		if midi <= 0.0:
			continue
		_append_synth_note(buf, int(float(i) * step_s * SAMPLE_RATE), _midi_to_hz(midi), lead_dur, lead_amp, lead_mode)

	var bass: Array = pattern.get("bass", [])
	var bass_step := float(pattern.get("bass_step_s", 1.0))
	var bass_mode := String(pattern.get("bass_mode", "pluck"))
	var bass_amp := float(pattern.get("bass_amp", 0.10))
	var bass_dur := minf(2.2, maxf(0.55, bass_step * 1.15))
	for i in range(bass.size()):
		var midi := float(bass[i])
		if midi <= 0.0:
			continue
		_append_synth_note(buf, int(float(i) * bass_step * SAMPLE_RATE), _midi_to_hz(midi), bass_dur, bass_amp, bass_mode)

	var drone_hz := float(pattern.get("drone_hz", 0.0))
	var drone_amp := float(pattern.get("drone_amp", 0.0))
	if drone_hz > 0.0 and drone_amp > 0.0:
		for i in range(total):
			var t := float(i) / float(SAMPLE_RATE)
			var drift := 0.85 + 0.15 * sin(TAU * 0.5 * t)
			buf[i] += (sin(TAU * drone_hz * t) + 0.18 * sin(TAU * drone_hz * 2.0 * t)) * drone_amp * drift

	_apply_loop_fade(buf, int(0.08 * SAMPLE_RATE))
	return _build_wav(buf, true)

static func make_ambience_loop(kind: String) -> AudioStreamWAV:
	match kind:
		"rain":
			return make_rain_loop()
		"home_room":
			return _make_home_ambience()
		"street_day":
			return _make_street_ambience()
		"shift_kitchen":
			return _make_kitchen_ambience()
		"morning_birds":
			return _make_birds_ambience()
		"night_crickets":
			return _make_crickets_ambience()
		"evening_cicadas":
			return _make_cicadas_ambience()
		"wind_breeze":
			return _make_wind_ambience()
	return null

static func _fill_ambient_noise(buf: PackedFloat32Array, seed_value: int, c1: float, c2: float, amp: float, swell_cycles: float, swell_depth: float) -> void:
	var total := buf.size()
	var seed_val := seed_value
	var lp1 := 0.0
	var lp2 := 0.0
	for i in range(total):
		seed_val = (seed_val * 1103515245 + 12345) & 0x7FFFFFFF
		var noise := (float(seed_val % 2000) / 1000.0) - 1.0
		lp1 = lp1 * c1 + noise * (1.0 - c1)
		lp2 = lp2 * c2 + lp1 * (1.0 - c2)
		var t := float(i) / float(total)
		var swell := 1.0 - swell_depth + swell_depth * (0.5 + 0.5 * sin(TAU * swell_cycles * t))
		buf[i] += lp2 * amp * swell

static func _append_glide(buf: PackedFloat32Array, start_idx: int, f0: float, f1: float, dur_s: float, amp: float, wave: int = 0) -> void:
	var n := int(dur_s * SAMPLE_RATE)
	for i in range(n):
		var idx := start_idx + i
		if idx >= buf.size():
			break
		var t := float(i) / float(SAMPLE_RATE)
		var u := float(i) / maxf(1.0, float(n))
		var env := sin(PI * u)
		var cur_f := f0 + (f1 - f0) * u
		buf[idx] += _wave_sample(wave, cur_f * t) * amp * env

static func _make_home_ambience() -> AudioStreamWAV:
	var buf := PackedFloat32Array()
	buf.resize(6 * SAMPLE_RATE)
	_fill_ambient_noise(buf, 10201, 0.965, 0.985, 0.085, 1.0, 0.14)
	for tick in range(6):
		_append_glide(buf, int(float(tick) * SAMPLE_RATE), 1480.0, 1320.0, 0.035, 0.055, 0)
	_apply_loop_fade(buf, int(0.07 * SAMPLE_RATE))
	return _build_wav(buf, true)

static func _make_street_ambience() -> AudioStreamWAV:
	var buf := PackedFloat32Array()
	buf.resize(8 * SAMPLE_RATE)
	_fill_ambient_noise(buf, 20333, 0.89, 0.94, 0.12, 1.0, 0.22)
	_append_glide(buf, int(1.7 * SAMPLE_RATE), 330.0, 294.0, 0.44, 0.045, 2)
	_append_glide(buf, int(3.4 * SAMPLE_RATE), 92.0, 144.0, 0.55, 0.07, 1)
	_append_glide(buf, int(5.2 * SAMPLE_RATE), 1480.0, 1580.0, 0.22, 0.05, 0)
	_apply_loop_fade(buf, int(0.08 * SAMPLE_RATE))
	return _build_wav(buf, true)

static func _make_kitchen_ambience() -> AudioStreamWAV:
	var buf := PackedFloat32Array()
	buf.resize(8 * SAMPLE_RATE)
	_fill_ambient_noise(buf, 30193, 0.94, 0.97, 0.075, 1.0, 0.18)
	for i in range(buf.size()):
		var t := float(i) / float(SAMPLE_RATE)
		buf[i] += sin(TAU * 58.0 * t) * 0.035 * (0.85 + 0.15 * sin(TAU * 0.25 * t))
	for pulse in range(4):
		_append_glide(buf, int((0.8 + float(pulse) * 1.9) * SAMPLE_RATE), 260.0, 340.0, 0.46, 0.035, 1)
	_apply_loop_fade(buf, int(0.08 * SAMPLE_RATE))
	return _build_wav(buf, true)

static func _make_birds_ambience() -> AudioStreamWAV:
	var buf := PackedFloat32Array()
	buf.resize(8 * SAMPLE_RATE)
	_fill_ambient_noise(buf, 40417, 0.955, 0.98, 0.06, 1.0, 0.2)
	var chirps := [
		[0.5, 2250.0, 3050.0, 0.20, 0.085],
		[1.3, 2650.0, 2380.0, 0.16, 0.065],
		[2.1, 1950.0, 2850.0, 0.24, 0.075],
		[4.2, 2420.0, 3200.0, 0.18, 0.070],
		[5.4, 2100.0, 2520.0, 0.22, 0.060],
		[6.7, 2780.0, 2350.0, 0.18, 0.065],
	]
	for c in chirps:
		_append_glide(buf, int(float(c[0]) * SAMPLE_RATE), float(c[1]), float(c[2]), float(c[3]), float(c[4]), 0)
	_apply_loop_fade(buf, int(0.08 * SAMPLE_RATE))
	return _build_wav(buf, true)

static func _make_crickets_ambience() -> AudioStreamWAV:
	var buf := PackedFloat32Array()
	buf.resize(8 * SAMPLE_RATE)
	_fill_ambient_noise(buf, 50503, 0.975, 0.99, 0.065, 1.0, 0.16)
	for i in range(buf.size()):
		var t := float(i) / float(SAMPLE_RATE)
		var gate := pow(maxf(0.0, sin(TAU * 3.1 * t)), 8.0)
		var carrier := sin(TAU * 4380.0 * t) + 0.35 * sin(TAU * 4920.0 * t)
		buf[i] += carrier * gate * 0.055
	_apply_loop_fade(buf, int(0.08 * SAMPLE_RATE))
	return _build_wav(buf, true)

static func _make_cicadas_ambience() -> AudioStreamWAV:
	var buf := PackedFloat32Array()
	buf.resize(10 * SAMPLE_RATE)
	_fill_ambient_noise(buf, 60611, 0.97, 0.985, 0.075, 1.0, 0.2)
	for i in range(buf.size()):
		var t := float(i) / float(SAMPLE_RATE)
		var am := 0.55 + 0.45 * sin(TAU * 36.0 * t)
		buf[i] += (sin(TAU * 3150.0 * t) + 0.25 * sin(TAU * 4730.0 * t)) * am * 0.022
	_apply_loop_fade(buf, int(0.1 * SAMPLE_RATE))
	return _build_wav(buf, true)

static func _make_wind_ambience() -> AudioStreamWAV:
	var buf := PackedFloat32Array()
	buf.resize(10 * SAMPLE_RATE)
	_fill_ambient_noise(buf, 70709, 0.985, 0.995, 0.15, 1.0, 0.62)
	_apply_loop_fade(buf, int(0.14 * SAMPLE_RATE))
	return _build_wav(buf, true)

static func make_foley(cue_id: String) -> AudioStreamWAV:
	var spec: Dictionary = Catalog.FOLEY_SPECS.get(cue_id, {})
	if spec.is_empty():
		return null
	var dur := float(spec.get("d", 0.2))
	var total := maxi(64, int(dur * SAMPLE_RATE))
	var buf := PackedFloat32Array()
	buf.resize(total)
	var f0 := float(spec.get("f", 440.0))
	var f1 := float(spec.get("f1", f0))
	var f2 := float(spec.get("f2", 0.0))
	var h2 := float(spec.get("h2", 0.0))
	var amp := float(spec.get("a", 0.2))
	var wave := int(spec.get("w", 0))
	var decay := float(spec.get("decay", 8.0))
	var noise_amt := float(spec.get("noise", 0.0))
	var lp_coef := float(spec.get("lp", 0.6))
	var sustained := bool(spec.get("sus", false))
	var vib_rate := float(spec.get("vib", 0.0))
	var vib_amt := float(spec.get("vibamt", 0.0))
	var attack := maxf(0.001, float(spec.get("attack", 0.004)))
	var seed_val := absi(hash(cue_id)) % 2147483647
	if seed_val == 0:
		seed_val = 1
	var lp := 0.0
	for i in range(total):
		var t := float(i) / float(SAMPLE_RATE)
		var u := float(i) / float(total)
		var env := minf(1.0, t / attack)
		if sustained:
			env *= minf(1.0, maxf(0.0, (dur - t) / maxf(0.01, dur * 0.2)))
		else:
			env *= exp(-t * decay)
		var cur_f := f0 + (f1 - f0) * u
		if vib_rate > 0.0:
			cur_f *= 1.0 + vib_amt * sin(TAU * vib_rate * t)
		var sample := _wave_sample(wave, cur_f * t) * amp
		if f2 > 0.0 and h2 > 0.0:
			sample += h2 * _wave_sample(wave, f2 * t)
		if noise_amt > 0.0:
			seed_val = (seed_val * 1103515245 + 12345) & 0x7FFFFFFF
			var noise := (float(seed_val % 2000) / 1000.0) - 1.0
			lp = lp * lp_coef + noise * (1.0 - lp_coef)
			sample += lp * noise_amt
		buf[i] = sample * env
	return _build_wav(buf)

static func make_voice_bark(speaker_id: String, mood: String) -> AudioStreamWAV:
	var profile: Dictionary = Catalog.VOICE_PROFILES.get(speaker_id, {})
	if profile.is_empty():
		return null
	var mood_key := mood if mood in Catalog.VOICE_MOODS else "neutral"
	var base := float(profile.get("pitch", 210.0))
	var warmth := float(profile.get("warmth", 0.3))
	var vib_rate := float(profile.get("vib", 5.0))
	var total := int(0.36 * SAMPLE_RATE)
	var buf := PackedFloat32Array()
	buf.resize(total)
	var segments := []
	match mood_key:
		"happy":
			segments = [[0.0, 0.12, 1.0, 1.14], [0.17, 0.15, 1.03, 1.18]]
		"worried":
			segments = [[0.0, 0.12, 1.04, 0.95], [0.17, 0.15, 0.98, 0.84]]
		_:
			segments = [[0.0, 0.12, 1.0, 1.0], [0.17, 0.15, 0.98, 0.97]]
	for seg in segments:
		var start_i := int(float(seg[0]) * SAMPLE_RATE)
		var seg_dur := float(seg[1])
		var seg_n := int(seg_dur * SAMPLE_RATE)
		var start_mult := float(seg[2])
		var end_mult := float(seg[3])
		for j in range(seg_n):
			var idx := start_i + j
			if idx >= total:
				break
			var local_t := float(j) / float(SAMPLE_RATE)
			var u := float(j) / maxf(1.0, float(seg_n))
			var f := base * (start_mult + (end_mult - start_mult) * u)
			f *= 1.0 + 0.025 * sin(TAU * vib_rate * local_t)
			var env := minf(1.0, local_t / 0.016) * minf(1.0, (seg_dur - local_t) / 0.028) * exp(-local_t * 2.6)
			var voiced := _wave_sample(1, f * local_t) * 0.085 + sin(TAU * f * 0.5 * local_t) * warmth * 0.06
			voiced += sin(TAU * f * 2.0 * local_t) * warmth * 0.025
			buf[idx] += voiced * env
	return _build_wav(buf)
