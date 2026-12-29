extends RefCounted

const MainScene := preload("res://scenes/main_game.tscn")
const SaveStore := preload("res://src/core/save_store.gd")
const Economy := preload("res://src/core/economy.gd")
const Progression := preload("res://src/core/progression.gd")
const WishlistStory := preload("res://src/core/wishlist_story.gd")
const MajikanCall := preload("res://src/core/majikan_call.gd")
const CareerTiers := preload("res://src/core/career_tiers.gd")
const MajikanProfiles := preload("res://src/core/majikan_profiles.gd")
const HomeActivities := preload("res://src/core/home_activities.gd")
const AudioSynth := preload("res://src/core/audio_synth.gd")
const AudioBank := preload("res://src/core/audio_bank.gd")

const EN_WHITELIST := [
	"art", "rp", "xp", "lv", "hp", "kos", "majikan", "daster", "batik",
	"angkot", "ojek", "bank desaku", "warung", "kasbon", "mbak sari",
	"ibu", "pak", "mbak", "bima", "kampung", "kuning", "sawo", "bergo",
	"ramadhan", "kamar kos", "sari", "melati", "citra", "hendra", "budi",
	"tini", "agus", "dewi", "rina", "rt", "id", "en"
]

static func _srgb_lin(c: float) -> float:
	if c <= 0.03928:
		return c / 12.92
	return pow((c + 0.055) / 1.055, 2.4)

static func _luminance(col: Color) -> float:
	return 0.2126 * _srgb_lin(col.r) + 0.7152 * _srgb_lin(col.g) + 0.0722 * _srgb_lin(col.b)

static func _blend_over(fg: Color, bg: Color) -> Color:
	var a := clampf(fg.a, 0.0, 1.0)
	return Color(
		fg.r * a + bg.r * (1.0 - a),
		fg.g * a + bg.g * (1.0 - a),
		fg.b * a + bg.b * (1.0 - a),
		1.0
	)

func compute_contrast_ratio(fg: Color, bg: Color) -> float:
	var fg_opaque := _blend_over(fg, bg) if fg.a < 0.999 else fg
	var l1 := _luminance(fg_opaque)
	var l2 := _luminance(bg)
	var hi := maxf(l1, l2)
	var lo := minf(l1, l2)
	return (hi + 0.05) / (lo + 0.05)

const WCAG_LARGE_TEXT_PX := 24.0

func _min_text_contrast(font_size: int) -> float:
	# WCAG AA: 4.5:1 for normal text; 3:1 only for large text.
	# 24 px is the 18 pt large-text threshold at the standard 96 dpi mapping.
	return 3.0 if float(font_size) >= WCAG_LARGE_TEXT_PX else 4.5

func _resolve_bg_color(node: Control) -> Color:
	var stack: Array[Color] = []
	if node is Button:
		var b := node as Button
		var st_name := "disabled" if b.disabled else "normal"
		var sb := b.get_theme_stylebox(st_name)
		if sb is StyleBoxFlat:
			var bgc := (sb as StyleBoxFlat).bg_color
			if bgc.a >= 0.99:
				return bgc
			stack.append(bgc)
	elif node is Label:
		var lbl_sb := (node as Label).get_theme_stylebox("normal")
		if lbl_sb is StyleBoxFlat:
			var lbg := (lbl_sb as StyleBoxFlat).bg_color
			if lbg.a >= 0.99:
				return lbg
			stack.append(lbg)
	var cur: Node = node.get_parent()
	var accum := Color(0.97, 0.95, 0.91, 1.0)
	while cur != null and cur is Control:
		if cur is PanelContainer or cur is Panel:
			var sb_p := (cur as Control).get_theme_stylebox("panel")
			if sb_p is StyleBoxFlat:
				stack.append((sb_p as StyleBoxFlat).bg_color)
		cur = cur.get_parent()
	for i in range(stack.size() - 1, -1, -1):
		accum = _blend_over(stack[i], accum)
	return accum

func audit_contrast_tree(root_ctrl: Node, screen_name: String) -> Dictionary:
	var violations: Array = []
	var worst_ratio := 21.0
	var worst_desc := ""
	var checked := 0
	var q: Array[Node] = [root_ctrl]
	while q.size() > 0:
		var n: Node = q.pop_back()
		if n is Control:
			var c := n as Control
			if not c.is_visible_in_tree():
				continue
			if c is Button:
				var b := c as Button
				var txt := b.text.strip_edges()
				if not txt.is_empty():
					var bg := _resolve_bg_color(b)
					var fg := b.get_theme_color("font_disabled_color" if b.disabled else "font_color")
					var min_r := _min_text_contrast(b.get_theme_font_size("font_size"))
					if bg.a < 0.99:
						var r_dark := compute_contrast_ratio(fg, _blend_over(bg, Color(0.122, 0.227, 0.180)))
						var r_light := compute_contrast_ratio(fg, _blend_over(bg, Color(0.910, 0.878, 0.835)))
						var r := minf(r_dark, r_light)
						checked += 1
						if r < worst_ratio:
							worst_ratio = r
							worst_desc = "%s Button '%s'" % [screen_name, txt.left(24)]
						if not b.disabled and r < min_r:
							violations.append("%s contrast=%.2f (<%.1f) on Button '%s'" % [screen_name, r, min_r, txt.left(28)])
					else:
						var r := compute_contrast_ratio(fg, bg)
						checked += 1
						if r < worst_ratio:
							worst_ratio = r
							worst_desc = "%s Button '%s'" % [screen_name, txt.left(24)]
						if not b.disabled and r < min_r:
							violations.append("%s contrast=%.2f (<%.1f) on Button '%s'" % [screen_name, r, min_r, txt.left(28)])
			elif c is Label:
				var lbl := c as Label
				var txt := lbl.text.strip_edges()
				if not txt.is_empty() and lbl.size.x >= 8.0 and lbl.size.y >= 8.0:
					var bg := _resolve_bg_color(lbl)
					var fg := lbl.get_theme_color("font_color")
					var fsize := lbl.get_theme_font_size("font_size")
					var req := _min_text_contrast(fsize)
					var r := compute_contrast_ratio(fg, _blend_over(bg, Color(0.95, 0.92, 0.88)) if bg.a < 0.99 else bg)
					checked += 1
					if r < worst_ratio:
						worst_ratio = r
						worst_desc = "%s Label '%s'" % [screen_name, txt.left(24)]
					if r < req:
						violations.append("%s contrast=%.2f (<%.1f) on Label '%s'" % [screen_name, r, req, txt.left(28)])
		for ch in n.get_children():
			q.append(ch)
	return {"checked": checked, "worst_ratio": worst_ratio, "worst_desc": worst_desc, "violations": violations}

func _clipped_rect_for_scroll(c: Control) -> Rect2:
	var r := c.get_global_rect()
	var cur := c.get_parent()
	while cur != null and cur is Control:
		if cur is ScrollContainer:
			r = r.intersection((cur as ScrollContainer).get_global_rect())
		cur = cur.get_parent()
	return r

func _has_scroll_ancestor_in_bounds(c: Control, vp: Vector2) -> bool:
	var cur := c.get_parent()
	while cur != null and cur is Control:
		if cur is ScrollContainer:
			var sc := cur as ScrollContainer
			var sr := sc.get_global_rect()
			return sr.position.x >= -2.0 and sr.position.y >= -2.0 and sr.end.x <= vp.x + 2.0 and sr.end.y <= vp.y + 2.0
		cur = cur.get_parent()
	return false

func audit_control_layout(root_ctrl: Node, vp: Vector2, screen_name: String) -> Dictionary:
	var eff_vp := vp
	if root_ctrl != null and root_ctrl.get_viewport() != null:
		var vr := root_ctrl.get_viewport().get_visible_rect().size
		if vr.x > 10.0 and vr.y > 10.0:
			eff_vp = vr
	var violations: Array = []
	var btn_count := 0
	var visible_btns: Array[Button] = []
	var q: Array[Node] = [root_ctrl]
	while q.size() > 0:
		var n: Node = q.pop_back()
		if n is Control:
			var c := n as Control
			if not c.is_visible_in_tree():
				continue
			var r := c.get_global_rect()
			var in_scroll := _has_scroll_ancestor_in_bounds(c, eff_vp)
			if not in_scroll and c != root_ctrl and r.size.x > 0.5 and r.size.y > 0.5:
				if r.position.x < -3.0 or r.position.y < -3.0 or r.end.x > eff_vp.x + 3.0 or r.end.y > eff_vp.y + 3.0:
					violations.append("%s offscreen %s '%s' rect=%s vp=%s" % [screen_name, c.get_class(), c.name, str(r), str(eff_vp)])
			if c is Button:
				var b := c as Button
				btn_count += 1
				if b.size.y < 43.5 or b.size.x < 43.5:
					violations.append("%s sub-44px Button '%s' size=%s" % [screen_name, b.text.strip_edges().left(24), str(b.size)])
				visible_btns.append(b)
		for ch in n.get_children():
			q.append(ch)
	for i in range(visible_btns.size()):
		var b1 := visible_btns[i]
		var r1 := _clipped_rect_for_scroll(b1).grow(-3.0)
		if r1.size.x <= 1.0 or r1.size.y <= 1.0:
			continue
		for j in range(i + 1, visible_btns.size()):
			var b2 := visible_btns[j]
			if b1.is_ancestor_of(b2) or b2.is_ancestor_of(b1):
				continue
			var r2 := _clipped_rect_for_scroll(b2).grow(-3.0)
			if r2.size.x <= 1.0 or r2.size.y <= 1.0:
				continue
			if r1.intersects(r2):
				violations.append("%s overlapping buttons '%s' vs '%s'" % [screen_name, b1.text.strip_edges().left(18), b2.text.strip_edges().left(18)])
	return {"buttons_checked": btn_count, "violations": violations}

func audit_lqa_texts(entries: Array, locale: String) -> Array:
	var violations: Array = []
	var id_only_phrases := ["buat karakter", "catatan budaya", "mulai kerja", "kirim ke kampung", "biaya sekolah adik", "seragam kerja", "uang kos"]
	var en_only_phrases := ["create art character", "indonesian cultural notes", "start working", "send money home", "got it, let's go"]
	for item in entries:
		var txt := String(item.get("text", "")).strip_edges()
		if txt.is_empty():
			continue
		var low := txt.to_lower()
		var ctx := String(item.get("ctx", ""))
		for bad_tok in ["todo", "fixme", "undefined", "<null>"]:
			if bad_tok in low:
				violations.append("[%s] Raw placeholder '%s' in '%s'" % [locale, bad_tok, txt.left(40)])
		if "rp 0" in low:
			var is_price_ctx := ("harga" in low or "biaya" in low or "price" in low or "cost" in low or "fee" in low or ctx == "shop")
			var is_progress := ("terkirim rp 0" in low or "sent rp 0" in low or "hutang" in low or "debt" in low or ctx == "progress")
			if is_price_ctx and not is_progress:
				violations.append("[%s] Shows 'Rp 0' in pricing context instead of Gratis/Free: '%s'" % [locale, txt.left(40)])
		if locale == "id":
			for ep in en_only_phrases:
				if ep in low:
					violations.append("[id] English phrase '%s' leaked into ID surface: '%s'" % [ep, txt.left(40)])
		else:
			for ip in id_only_phrases:
				if ip in low:
					violations.append("[en] Indonesian phrase '%s' leaked into EN surface: '%s'" % [ip, txt.left(40)])
	return violations

func _collect_visible_texts(root_ctrl: Node, ctx: String, excluded: Array = []) -> Array:
	var out: Array = []
	var q: Array[Node] = [root_ctrl]
	while q.size() > 0:
		var n: Node = q.pop_back()
		if n in excluded:
			continue
		if n is Control and (n as Control).is_visible_in_tree():
			if n is Label:
				out.append({"text": (n as Label).text, "ctx": ctx})
			elif n is Button:
				out.append({"text": (n as Button).text, "ctx": ctx})
			elif n is RichTextLabel:
				out.append({"text": (n as RichTextLabel).text, "ctx": ctx})
		for ch in n.get_children():
			q.append(ch)
	return out

func run_economy_monte_carlo() -> Dictionary:
	var violations: Array = []
	var normal_days_to_goal: Array = []
	var frugal_days_to_goal: Array = []

	# 25 runs active_worker, 25 runs frugal_saver
	for strat in ["active_worker", "frugal_saver"]:
		for r in range(25):
			var sv := SaveStore.sanitize({})
			sv["onboarding_done"] = true
			var goal_day := -1
			for d in range(1, 11):
				sv["day"] = d
				for _s in range(2):
					var prof := MajikanProfiles.get_profile("ibu_kos_melati")
					var cs := MajikanCall.create_state(prof, int(sv.get("mood", 70)))
					var shift := {
						"assigned_ids": ["c1", "c2", "c3"],
						"completed_ids": ["c1", "c2", "c3"],
						"earned_rp": 18000,
						"xp_earned": 24,
						"settled": false,
					}
					var sres := Progression.settle_shift(sv, shift, cs)
					sv = sres["save"]
				if strat == "active_worker" and d == 3 and int(sv.get("balance_rp", 0)) >= 45000:
					sv["balance_rp"] = int(sv["balance_rp"]) - 15000
				var tier := CareerTiers.get_tier(String(sv.get("active_tier_id", "kamar_kos")))
				if Progression.should_collect_weekly_rent(sv, tier):
					var rres := Progression.pay_weekly_rent(sv, true, 120000)
					if bool(rres.get("ok", false)):
						sv = rres["save"]
					else:
						sv = Progression.pay_weekly_rent(sv, false, 120000)["save"]
				var rem := WishlistStory.get_remittance_goal_status(sv, "id")
				if not bool(rem["completed"]):
					var avail := int(sv.get("balance_rp", 0))
					var keep := 15000 if strat == "active_worker" else 5000
					var send_amt := mini(int(rem["remaining_rp"]), maxi(0, avail - keep))
					if send_amt > 0:
						var s_rem := WishlistStory.send_remittance(sv, send_amt)
						if bool(s_rem.get("ok", false)):
							sv = s_rem["save"]
				if bool(WishlistStory.get_remittance_goal_status(sv, "id")["completed"]) and goal_day < 0:
					goal_day = d
			if goal_day < 0:
				violations.append("Strategy %s run %d failed to clear Day-10 remittance goal" % [strat, r])
			else:
				if strat == "active_worker":
					normal_days_to_goal.append(goal_day)
				else:
					frugal_days_to_goal.append(goal_day)

	# 25 runs kasbon_abuser (same-day borrow/repay cycling must give 0 repeat XP)
	for r in range(25):
		var sv := SaveStore.sanitize({})
		sv["balance_rp"] = 50000
		var b1 := Progression.record_kasbon(sv, "Warung", 20000)
		sv = b1["save"]
		var p1 := Progression.pay_kasbon(sv, String(b1["debt_id"]))
		sv = p1["save"]
		var xp_after_1 := int(sv.get("xp", 0))
		var bal_after_1 := int(sv.get("balance_rp", 0))
		for _cyc in range(5):
			var bn := Progression.record_kasbon(sv, "Warung", 20000)
			sv = bn["save"]
			var pn := Progression.pay_kasbon(sv, String(bn["debt_id"]))
			sv = pn["save"]
		if int(sv.get("xp", 0)) != xp_after_1:
			violations.append("Kasbon abuse run %d gained repeat XP: %d -> %d" % [r, xp_after_1, int(sv.get("xp", 0))])
			break
		if int(sv.get("balance_rp", 0)) != bal_after_1:
			violations.append("Kasbon abuse run %d altered balance without work" % r)
			break

	# 25 runs rest_slacker (0 shifts worked over 10 days -> cannot complete remittance or profit)
	for r in range(25):
		var sv := SaveStore.sanitize({})
		var start_bal := int(sv.get("balance_rp", 0))
		for d in range(1, 11):
			sv["day"] = d
			var tier := CareerTiers.get_tier(String(sv.get("active_tier_id", "kamar_kos")))
			if Progression.should_collect_weekly_rent(sv, tier):
				var rres := Progression.pay_weekly_rent(sv, false, 120000)
				sv = rres["save"]
		if int(sv.get("balance_rp", 0)) > start_bal or int(sv.get("xp", 0)) > 0:
			violations.append("Rest slacker run %d gained wealth/XP without working" % r)
			break

	normal_days_to_goal.sort()
	var p50 := int(normal_days_to_goal[normal_days_to_goal.size() / 2]) if normal_days_to_goal.size() > 0 else 99
	if p50 > 7:
		violations.append("Active worker median days_to_goal=%d (>7)" % p50)
	return {
		"passed": violations.size() == 0,
		"runs": 100,
		"active_worker_p50_days": p50,
		"violations": violations,
	}

func _audio_wav_peak(wav: AudioStreamWAV) -> int:
	var bytes: PackedByteArray = wav.data
	var peak := 0
	var i := 0
	while i + 1 < bytes.size():
		var sample := int(bytes[i]) | (int(bytes[i + 1]) << 8)
		if sample >= 32768:
			sample -= 65536
		peak = maxi(peak, absi(sample))
		i += 2
	return peak

func audit_audio_streams(game: Node) -> Dictionary:
	var violations: Array = []
	var checked := 0
	# Mobile-safe imported bank: every runtime stream must exist as an imported
	# OGG. Desktop playback stays on the generated path; Android loads these.
	var bank_paths: Array = AudioBank.imported_asset_paths()
	var bank_checked := 0
	var bank_bad: Array = []
	for bank_path in bank_paths:
		var bank_path_s := String(bank_path)
		if not ResourceLoader.exists(bank_path_s):
			bank_bad.append(bank_path_s)
			continue
		var bank_resource: Resource = load(bank_path_s)
		if not (bank_resource is AudioStreamOggVorbis) or (bank_resource as AudioStreamOggVorbis).get_length() <= 0.0:
			bank_bad.append(bank_path_s)
			continue
		bank_checked += 1
	if bank_paths.size() != 138:
		violations.append("Imported audio bank path count is %d, expected 138" % bank_paths.size())
	if not bank_bad.is_empty():
		violations.append("Imported audio bank has missing/invalid OGG assets: %s" % str(bank_bad.slice(0, 5)))
	var bank_manifest: Variant = JSON.parse_string(FileAccess.get_file_as_string("res://assets/audio/bank/manifest.json"))
	if not (bank_manifest is Dictionary) or int((bank_manifest as Dictionary).get("stream_count", 0)) != bank_paths.size():
		violations.append("Imported audio bank manifest is missing or does not match the runtime catalog")
	# 18 legacy foley/world streams already held by MainScene.
	for p in AudioSynth.get_legacy_foley_ids():
		var stream = game.get(String(p))
		if stream == null or not (stream is AudioStreamWAV):
			violations.append("Missing or invalid AudioStreamWAV property: %s" % String(p))
			continue
		var wav := stream as AudioStreamWAV
		if wav.data.size() < 200:
			violations.append("Audio stream %s too short (%d bytes)" % [String(p), wav.data.size()])
			continue
		if _audio_wav_peak(wav) <= 0:
			violations.append("Audio stream %s is pure silence (peak=0)" % String(p))
		checked += 1

	# 6 music themes + 8 layered ambience beds held by MainScene.
	var music_streams: Dictionary = game.get("_music_streams")
	var ambience_streams: Dictionary = game.get("_ambience_streams")
	if music_streams.size() != AudioSynth.get_music_theme_ids().size():
		violations.append("Music theme catalog is incomplete: %d" % music_streams.size())
	for theme_id in AudioSynth.get_music_theme_ids():
		var m_stream = music_streams.get(String(theme_id), null)
		if m_stream == null or not (m_stream is AudioStreamWAV) or (m_stream as AudioStreamWAV).loop_mode != AudioStreamWAV.LOOP_FORWARD or _audio_wav_peak(m_stream) <= 0:
			violations.append("Missing or silent music theme: %s" % String(theme_id))
		else:
			checked += 1
	var music_director: Variant = game.get("_music")
	if music_director == null or not music_director.has_method("get_sync_streams"):
		violations.append("Adaptive music director is missing")
	else:
		var sync_map: Dictionary = music_director.get_sync_streams()
		var layer_ids_for_qa: Array = AudioSynth.get_music_layer_ids()
		for theme_id in AudioSynth.get_music_theme_ids():
			var sync_value: Variant = sync_map.get(String(theme_id), null)
			if not (sync_value is AudioStreamSynchronized):
				violations.append("Missing synchronized music stream: %s" % String(theme_id))
				continue
			var sync_stream := sync_value as AudioStreamSynchronized
			if sync_stream.stream_count != 1 + layer_ids_for_qa.size():
				violations.append("Adaptive music layer count mismatch: %s" % String(theme_id))
				continue
			var base_for_layer: Variant = music_streams.get(String(theme_id), null)
			for layer_i in range(layer_ids_for_qa.size()):
				var layer_value: Variant = sync_stream.get_sync_stream(1 + layer_i)
				var layer_wav := layer_value as AudioStreamWAV
				if layer_wav == null or layer_wav.data.size() < 200 or _audio_wav_peak(layer_wav) <= 0 or layer_wav.loop_mode != AudioStreamWAV.LOOP_FORWARD:
					violations.append("Missing or silent music layer: %s:%s" % [String(theme_id), String(layer_ids_for_qa[layer_i])])
				elif base_for_layer is AudioStreamWAV and layer_wav.data.size() != (base_for_layer as AudioStreamWAV).data.size():
					violations.append("Misaligned music layer: %s:%s" % [String(theme_id), String(layer_ids_for_qa[layer_i])])
				else:
					checked += 1
	if ambience_streams.size() != AudioSynth.get_ambience_ids().size():
		violations.append("Ambience bed catalog is incomplete: %d" % ambience_streams.size())
	for bed_id in AudioSynth.get_ambience_ids():
		var a_stream = ambience_streams.get(String(bed_id), null)
		if a_stream == null or not (a_stream is AudioStreamWAV) or (a_stream as AudioStreamWAV).loop_mode != AudioStreamWAV.LOOP_FORWARD or _audio_wav_peak(a_stream) <= 0:
			violations.append("Missing or silent ambience bed: %s" % String(bed_id))
		else:
			checked += 1

	# 46 new foley/UI cues and 48 character reaction barks are generated eagerly for validation.
	for cue_id in AudioSynth.get_foley_cue_ids():
		var f_stream := AudioSynth.make_foley(String(cue_id))
		if f_stream == null or f_stream.data.size() < 200 or _audio_wav_peak(f_stream) <= 0:
			violations.append("Invalid generated foley cue: %s" % String(cue_id))
		else:
			checked += 1
	for voice_id in AudioSynth.get_voice_ids():
		var parts := String(voice_id).split("|")
		var v_stream := AudioSynth.make_voice_bark(String(parts[0]), String(parts[1]))
		if v_stream == null or v_stream.data.size() < 200 or _audio_wav_peak(v_stream) <= 0:
			violations.append("Invalid character bark: %s" % String(voice_id))
		else:
			checked += 1

	# Playback, layering and mute regressions.
	var prev_smoke := bool(game.get("_smoke_mode"))
	var prev_muted := bool(game.get("_muted"))
	var prev_title_vis := false
	var prev_onboarding_vis := false
	if game.get("_title_wrap") != null:
		prev_title_vis = bool((game.get("_title_wrap") as Control).visible)
		(game.get("_title_wrap") as Control).visible = false
	if game.get("_onboarding_wrap") != null:
		prev_onboarding_vis = bool((game.get("_onboarding_wrap") as Control).visible)
		(game.get("_onboarding_wrap") as Control).visible = false
	game.set("_smoke_mode", false)
	game.set("_muted", false)
	game._save["bgm_enabled"] = true
	game.set("_audio_unlocked", false)
	game.call("_unlock_audio")
	game.call("_sync_ambient_audio")
	if game.get("_bgm_player") == null or not bool((game.get("_bgm_player") as AudioStreamPlayer).playing):
		violations.append("BGM player failed to start after _unlock_audio()")
	var unlocked_music: Variant = game.get("_music")
	if unlocked_music != null and String(unlocked_music.get_current_theme()) == "":
		violations.append("Adaptive music has no active theme after _unlock_audio()")
	if game.get("_ambience_player") == null or not bool((game.get("_ambience_player") as AudioStreamPlayer).playing):
		violations.append("Home/street ambience bed failed to start")
	if game.get("_layer_player") == null or not bool((game.get("_layer_player") as AudioStreamPlayer).playing):
		violations.append("Phase ambience layer failed to start")
	game.set("_muted", true)
	game._save["muted"] = true
	game.call("_sync_ambient_audio")
	if game.get("_bgm_player") != null and bool((game.get("_bgm_player") as AudioStreamPlayer).playing):
		violations.append("BGM player stayed active after mute=true")
	if game.get("_ambience_player") != null and bool((game.get("_ambience_player") as AudioStreamPlayer).playing):
		violations.append("Ambience bed stayed active after mute=true")
	var rt := SaveStore.deserialize(SaveStore.serialize(game._save))
	if not bool(rt.get("muted", false)):
		violations.append("Muted setting lost across SaveStore serialize/deserialize round-trip")
	game.set("_muted", prev_muted)
	game._save["muted"] = prev_muted
	game.set("_smoke_mode", prev_smoke)
	if game.get("_title_wrap") != null:
		(game.get("_title_wrap") as Control).visible = prev_title_vis
	if game.get("_onboarding_wrap") != null:
		(game.get("_onboarding_wrap") as Control).visible = prev_onboarding_vis
	game.call("_sync_ambient_audio")
	return {
		"passed": violations.size() == 0,
		"streams_checked": checked,
		"imported_bank_streams": bank_checked,
		"music_themes": AudioSynth.get_music_theme_ids().size(),
		"ambience_beds": AudioSynth.get_ambience_ids().size(),
		"foley_and_ui_cues": AudioSynth.get_legacy_foley_ids().size() + AudioSynth.get_foley_cue_ids().size(),
		"character_barks": AudioSynth.get_voice_ids().size(),
		"violations": violations,
	}

func run_full_loop_e2e(tree: SceneTree, game: Node) -> Dictionary:
	var violations: Array = []
	var prev_slot := int(game.get("_active_slot"))
	var prev_save := (game._save as Dictionary).duplicate(true)
	var qa_e2e_live_backup := _qa_begin_live_session(game)
	game.set("_active_slot", 9)
	game._save = SaveStore.sanitize({"balance_rp": 80000, "energy": 100, "mood": 80, "day": 1})

	# 1. Onboarding -> Character creation
	game._open_onboarding()
	await _wait_frames(tree, 2)
	if game._ob_name_edit != null:
		game._ob_name_edit.text = "Mbak QA"
	game._ob_style = "hijab"
	game._ob_color = "#D46B4F"
	game._finish_onboarding()
	await _wait_frames(tree, 2)
	if not bool(game._save.get("onboarding_done", false)) or String(game._save.get("player_name", "")) != "Mbak QA":
		violations.append("Onboarding failed to persist player_name / onboarding_done")
	if game._onboarding_wrap != null and game._onboarding_wrap.visible:
		violations.append("Onboarding overlay remained visible after _finish_onboarding()")

	# 2. Home -> Street -> Employer Living Room Shift
	game._enter_street_mode("home")
	await _wait_frames(tree, 2)
	if String(game.get("_world_mode")) != "street":
		violations.append("Failed to transition to street mode")

	game._start_shift(true)
	await _wait_frames(tree, 2)
	if not bool(game.get("_in_shift")) or String(game.get("_world_mode")) != "shift":
		violations.append("Failed to start shift in employer living room")

	# 3. Walk to nearest chore hotspot, run chore timer via _process, and finish shift
	var hs = game.call("_nearest_hotspot")
	if hs == null:
		for ch in game.get_children():
			if ch.has_method("get_class") and "ChoreHotspot" in String(ch.get_script()):
				hs = ch
				break
	if hs != null and game.player != null:
		game.player.position = (hs as Node3D).position
	game.call("_begin_nearest_chore")
	var active_c := String(game.get("_active_chore_id"))
	if active_c.is_empty():
		violations.append("Failed to begin chore at hotspot")
	else:
		var dur := float(game.get("_chore_duration"))
		var step_dt := 0.25
		var elapsed := 0.0
		while elapsed <= dur + 0.5 and String(game.get("_active_chore_id")) != "":
			game._process(step_dt)
			elapsed += step_dt
		if String(game.get("_active_chore_id")) != "":
			game.call("_finish_active_chore")
	var done_cnt := ((game._shift as Dictionary).get("completed_ids", []) as Array).size()
	if done_cnt < 1:
		violations.append("Chore completion count stayed 0 after finishing chore")

	var bal_before_shift := int(game._save.get("balance_rp", 0))
	var xp_before_shift := int(game._save.get("xp", 0))
	game._finish_shift()
	await _wait_frames(tree, 2)
	if game._modal_backdrop != null:
		game._modal_backdrop.visible = false
	if int(game._save.get("balance_rp", 0)) <= bal_before_shift or int(game._save.get("xp", 0)) <= xp_before_shift:
		violations.append("Shift settlement did not award pay/XP (bal %d->%d, xp %d->%d)" % [
			bal_before_shift, int(game._save.get("balance_rp", 0)), xp_before_shift, int(game._save.get("xp", 0))
		])
	if not qa_e2e_live_backup.is_empty():
		var live: Variant = game.get("_live_ops")
		var event_names: Array = []
		for queued_event in (live.analytics_queue as Array):
			event_names.append(String((queued_event as Dictionary).get("name", "")))
		if not ("shift_started" in event_names) or not ("shift_completed" in event_names):
			violations.append("Real shift playthrough did not queue shift_started and shift_completed analytics: %s" % str(event_names))

	# 4. Return Home -> Send Remittance -> Save/Load round-trip
	game._enter_home_mode()
	await _wait_frames(tree, 2)
	var rem_res := WishlistStory.send_remittance(game._save, 25000)
	if not bool(rem_res.get("ok", false)):
		violations.append("Home remittance failed: %s" % String(rem_res.get("reason", "")))
	else:
		game._save = rem_res["save"]
	SaveStore.save_to_slot(game._save, 9)
	var reloaded := SaveStore.load_from_slot(9)
	if String(reloaded.get("player_name", "")) != "Mbak QA" or int(reloaded.get("remittance_sent_rp", 0)) != 25000:
		violations.append("Save/Load round-trip lost player_name or remittance_sent_rp")
	SaveStore.delete_slot(9)

	game.set("_active_slot", prev_slot)
	game._save = prev_save
	game._enter_home_mode()
	game._refresh_hud()
	await _wait_frames(tree, 2)
	_qa_restore_live_account(game, qa_e2e_live_backup)
	return {"passed": violations.size() == 0, "steps": 4, "chores_done": done_cnt, "violations": violations}

func _set_vp_size(tree: SceneTree, game: Node, sz: Vector2i) -> void:
	DisplayServer.window_set_size(sz)
	tree.root.size = sz
	if game.has_method("_on_viewport_size_changed"):
		game.call("_on_viewport_size_changed")

func _wait_frames(tree: SceneTree, n: int) -> void:
	for _i in range(n):
		await tree.process_frame

func _qa_online_leaderboard_fixture() -> Array:
	return [
		{"rank": 1, "display_name": "Sari Rajin", "xp": 980, "completed_shifts": 12, "tier_id": "perumahan_36"},
		{"rank": 2, "display_name": "Mbak QA", "xp": 321, "completed_shifts": 4, "tier_id": "perumahan_36"},
		{"rank": 3, "display_name": "Rina Pagi", "xp": 210, "completed_shifts": 3, "tier_id": "kampung"},
	]

func _qa_begin_live_session(game: Node, online_entries: Array = []) -> Dictionary:
	# QA only: render authenticated live-service variants without contacting the service.
	var live: Variant = game.get("_live_ops")
	if live == null:
		return {}
	var backup := {
		"token": String(live.token),
		"user": (live.user as Dictionary).duplicate(true),
		"last_revision": int(live.last_revision),
		"remote_config": (live.remote_config as Dictionary).duplicate(true),
		"remote_config_loaded": bool(live.remote_config_loaded),
		"last_leaderboard": (live.last_leaderboard as Array).duplicate(true),
		"analytics_queue": (live.analytics_queue as Array).duplicate(true),
	}
	live.token = "qa-layout-session"
	live.user = {
		"id": "qa-layout-user",
		"email": "mbak.qa@example.test",
		"display_name": "Mbak QA",
		"analytics_consent": true,
	}
	live.last_revision = 7
	live.remote_config = {
		"schema": 1,
		"min_supported_version": "0.1.0",
		"maintenance": false,
		"ads": {
			"rewarded_energy_daily": 1,
			"rewarded_shift_bonus_daily": 1,
			"interstitial_cooldown_s": 180,
			"ad_free_daily_bonus_rp": 5000,
		},
		"leaderboard": {"max_entries": 50},
		"promo_banner": "",
	}
	live.remote_config_loaded = true
	live.last_leaderboard = online_entries.duplicate(true)
	live.analytics_queue = []
	return backup

func _qa_sign_in_live_account(game: Node) -> Dictionary:
	var backup := _qa_begin_live_session(game)
	if not backup.is_empty():
		game.call("_open_live_ops_modal")
	return backup

func _qa_restore_live_account(game: Node, backup: Dictionary) -> void:
	var live: Variant = game.get("_live_ops")
	if live == null or backup.is_empty():
		return
	live.token = String(backup["token"])
	live.user = (backup["user"] as Dictionary).duplicate(true)
	live.last_revision = int(backup["last_revision"])
	live.remote_config = (backup["remote_config"] as Dictionary).duplicate(true)
	live.remote_config_loaded = bool(backup["remote_config_loaded"])
	live.last_leaderboard = (backup["last_leaderboard"] as Array).duplicate(true)
	live.analytics_queue = (backup["analytics_queue"] as Array).duplicate(true)
	live.call("_save_local")

func _qa_begin_hall_seasonal(game: Node) -> Dictionary:
	var backup := {
		"day": int(game._save.get("day", 1)),
		"seasonal_event_day": int(game._save.get("seasonal_event_day", 0)),
		"balance_rp": int(game._save.get("balance_rp", 0)),
		"community_fund_rp": int(game._save.get("community_fund_rp", 0)),
	}
	game._save["day"] = 11
	game._save["seasonal_event_day"] = 0
	game._save["balance_rp"] = maxi(20000, int(game._save.get("balance_rp", 0)))
	game._save["community_fund_rp"] = 0
	game._open_hall_modal()
	return backup

func _qa_restore_hall_seasonal(game: Node, backup: Dictionary) -> void:
	for key in backup.keys():
		game._save[key] = backup[key]
	if game._modal_backdrop != null:
		game._modal_backdrop.visible = false

func _qa_begin_warung_debt(game: Node) -> Dictionary:
	var day := maxi(1, int(game._save.get("day", 1)))
	var backup := {
		"debt_book": (game._save.get("debt_book", []) as Array).duplicate(true),
		"warung_kasbon_day": int(game._save.get("warung_kasbon_day", 0)),
		"balance_rp": int(game._save.get("balance_rp", 0)),
	}
	game._save["debt_book"] = [{"id": "qa_warung_debt", "who": "Warung Bu Tini", "amount_rp": 12000, "day": day, "paid": false}]
	game._save["warung_kasbon_day"] = 0
	game._save["balance_rp"] = maxi(20000, int(game._save.get("balance_rp", 0)))
	game._open_warung_modal()
	return backup

func _qa_restore_warung_debt(game: Node, backup: Dictionary) -> void:
	for key in backup.keys():
		game._save[key] = backup[key]
	if game._modal_backdrop != null:
		game._modal_backdrop.visible = false

func _qa_begin_village_letters(game: Node) -> Dictionary:
	var backup := {
		"day": int(game._save.get("day", 1)),
		"unlocked_wishlist": (game._save.get("unlocked_wishlist", []) as Array).duplicate(),
		"remittance_completed_day": int(game._save.get("remittance_completed_day", 0)),
		"letters_seen_count": int(game._save.get("letters_seen_count", 0)),
		"letters_replied": (game._save.get("letters_replied", {}) as Dictionary).duplicate(true),
	}
	var wish: Array = (game._save.get("unlocked_wishlist", []) as Array).duplicate()
	if not ("kirim_kampung" in wish):
		wish.append("kirim_kampung")
	game._save["unlocked_wishlist"] = wish
	game._save["remittance_completed_day"] = 1
	game._save["day"] = maxi(int(game._save.get("day", 1)), 29)
	game._save["letters_seen_count"] = 0
	game._save["letters_replied"] = {}
	game._open_village_letters_modal()
	return backup

func _qa_restore_village_letters(game: Node, backup: Dictionary) -> void:
	for key in backup.keys():
		game._save[key] = backup[key]
	if game._modal_backdrop != null:
		game._modal_backdrop.visible = false

func run_all(tree: SceneTree, mode: String = "all") -> void:
	var suites: Dictionary = {}

	# Suite 6: Pure Economy Monte Carlo (runs first, zero scene dep)
	if mode == "all" or mode == "ui":
		suites["suite_6_economy_sim"] = run_economy_monte_carlo()

	var game := MainScene.instantiate()
	game._skip_onboarding = true
	tree.root.add_child(game)
	await _wait_frames(tree, 3)

	# Suite 1: Performance & Render Telemetry across Home, Street, Employer House, Pasar Pagi, Balai Warga, Ramadhan Hall, Taman Bibit, Warung Bu Tini and Kantor Agensi ART (OpenGL3)
	if mode == "all" or mode == "perf":
		var perf_violations: Array = []
		var frame_ms: Array = []
		var max_dc := 0
		var max_prims := 0
		var vp_rid := tree.root.get_viewport_rid()
		var perf_stages := {}
		const PERF_WARMUP_FRAMES := 8
		const PERF_SAMPLE_FRAMES := 30
		var perf_day_before := int(game._save.get("day", 1))
		var perf_seasonal_before := int(game._save.get("seasonal_event_day", 0))
		var perf_balance_before := int(game._save.get("balance_rp", 0))
		var perf_fund_before := int(game._save.get("community_fund_rp", 0))
		var perf_minutes_before := int(game._save.get("game_minutes", 360))
		for stage_call in ["_enter_home_mode", "_enter_street_mode", "_start_shift_perf", "_enter_market_mode", "_enter_hall_mode", "_enter_hall_seasonal_perf", "_enter_garden_mode", "_enter_warung_mode", "_enter_office_mode", "_enter_posyandu_mode"]:
			if stage_call == "_start_shift_perf":
				game._start_shift(true)
			elif stage_call == "_enter_hall_seasonal_perf":
				game._save["day"] = 11
				game._save["seasonal_event_day"] = 0
				game._save["community_fund_rp"] = 0
				game._save["balance_rp"] = maxi(20000, int(game._save.get("balance_rp", 0)))
				game._save["game_minutes"] = 450
				game.call("_enter_hall_mode")
			elif game.has_method(stage_call):
				game.call(stage_call)
			# Warm up shaders and streamed assets, then measure a longer steady-state window.
			await _wait_frames(tree, PERF_WARMUP_FRAMES)
			var stage_frames: Array = []
			for _f in range(PERF_SAMPLE_FRAMES):
				var t0 := Time.get_ticks_usec()
				await tree.process_frame
				var dt_ms := float(Time.get_ticks_usec() - t0) / 1000.0
				frame_ms.append(dt_ms)
				stage_frames.append(dt_ms)
				var dc := RenderingServer.viewport_get_render_info(vp_rid, RenderingServer.VIEWPORT_RENDER_INFO_TYPE_VISIBLE, RenderingServer.VIEWPORT_RENDER_INFO_DRAW_CALLS_IN_FRAME)
				var pr := RenderingServer.viewport_get_render_info(vp_rid, RenderingServer.VIEWPORT_RENDER_INFO_TYPE_VISIBLE, RenderingServer.VIEWPORT_RENDER_INFO_PRIMITIVES_IN_FRAME)
				max_dc = maxi(max_dc, dc)
				max_prims = maxi(max_prims, pr)
			stage_frames.sort()
			var stage_avg := 0.0
			for stage_ms in stage_frames:
				stage_avg += float(stage_ms)
			stage_avg /= maxf(1.0, float(stage_frames.size()))
			var stage_p95 := float(stage_frames[clampi(int(ceil(float(stage_frames.size()) * 0.95)) - 1, 0, stage_frames.size() - 1)]) if stage_frames.size() > 0 else 0.0
			perf_stages[String(stage_call)] = {
				"avg_ms": snappedf(stage_avg, 0.1),
				"p95_ms": snappedf(stage_p95, 0.1),
				"max_ms": snappedf(float(stage_frames[stage_frames.size() - 1]), 0.1) if stage_frames.size() > 0 else 0.0,
			}
		game._save["day"] = perf_day_before
		game._save["seasonal_event_day"] = perf_seasonal_before
		game._save["balance_rp"] = perf_balance_before
		game._save["community_fund_rp"] = perf_fund_before
		game._save["game_minutes"] = perf_minutes_before
		if bool(game.get("_in_shift")):
			game.set("_in_shift", false)
		if game.has_method("_enter_home_mode"):
			game.call("_enter_home_mode")
		await _wait_frames(tree, 2)
		frame_ms.sort()
		var avg_ms := 0.0
		for ms in frame_ms:
			avg_ms += float(ms)
		avg_ms /= maxf(1.0, float(frame_ms.size()))
		var p95_ms := float(frame_ms[clampi(int(ceil(float(frame_ms.size()) * 0.95)) - 1, 0, frame_ms.size() - 1)]) if frame_ms.size() > 0 else 0.0
		var tex_mem_mb := float(RenderingServer.get_rendering_info(RenderingServer.RENDERING_INFO_TEXTURE_MEM_USED)) / (1024.0 * 1024.0)
		if max_dc > 650:
			perf_violations.append("Draw calls exceeded budget 650: %d" % max_dc)
		if max_prims > 350000:
			perf_violations.append("Primitives exceeded budget 350k: %d" % max_prims)
		if tex_mem_mb > 384.0:
			perf_violations.append("Texture VRAM exceeded 384 MB: %.1f MB" % tex_mem_mb)
		var strict_perf := "--perf-strict" in OS.get_cmdline_user_args()
		if strict_perf:
			if avg_ms > 11.2:
				perf_violations.append("Reference avg frame time exceeded 11.2 ms: %.1f ms" % avg_ms)
			if p95_ms > 16.7:
				perf_violations.append("Reference p95 frame time exceeded 16.7 ms: %.1f ms" % p95_ms)
		suites["suite_1_performance"] = {
			"passed": perf_violations.size() == 0,
			"strict_perf": strict_perf,
			"avg_ms": snappedf(avg_ms, 0.1),
			"p95_ms": snappedf(p95_ms, 0.1),
			"warmup_frames": PERF_WARMUP_FRAMES,
			"sample_frames_per_stage": PERF_SAMPLE_FRAMES,
			"stages": perf_stages,
			"max_draw_calls": max_dc,
			"max_primitives": max_prims,
			"texture_mem_mb": snappedf(tex_mem_mb, 0.1),
			"violations": perf_violations,
		}
	if mode == "perf":
		var ok_p := bool(suites["suite_1_performance"]["passed"])
		await _dispose_metrics_scene(tree, game)
		print("QA_METRICS_JSON:" + JSON.stringify({"passed": ok_p, "suites": suites}))
		tree.quit(0 if ok_p else 1)
		return

	# Ensure playable state (skip title/onboarding) for HUD & modal sweep
	game._save["onboarding_done"] = true
	if game._title_wrap != null:
		game._title_wrap.visible = false
	if game._onboarding_wrap != null:
		game._onboarding_wrap.visible = false
	if game._ob_portrait_light != null:
		game._ob_portrait_light.visible = false
	game._refresh_hud()
	await _wait_frames(tree, 2)

	# Suites 3, 4, 5: 4-Viewport Layout + WCAG Contrast + ID/EN LQA Sweep
	var layout_violations: Array = []
	var contrast_violations: Array = []
	var lqa_violations: Array = []
	var worst_contrast := 21.0
	var worst_contrast_desc := ""
	var total_btns := 0
	var total_contrast_checks := 0
	var large_text_btns := 0

	var viewports := [
		{"name": "desktop_1280x720", "sz": Vector2i(1280, 720), "ui_scale": "100"},
		{"name": "portrait_390x844", "sz": Vector2i(390, 844), "ui_scale": "100"},
		{"name": "landscape_844x390", "sz": Vector2i(844, 390), "ui_scale": "100"},
		{"name": "tablet_1024x768", "sz": Vector2i(1024, 768), "ui_scale": "100"},
		{"name": "desktop_1280x720_text130", "sz": Vector2i(1280, 720), "ui_scale": "130"},
		{"name": "portrait_390x844_text130", "sz": Vector2i(390, 844), "ui_scale": "130"},
	]

	for vp_cfg in viewports:
		var vp_name: String = vp_cfg["name"]
		var vp_sz: Vector2i = vp_cfg["sz"]
		var vp_ui_scale := String(vp_cfg.get("ui_scale", "100"))
		game._save["ui_scale"] = vp_ui_scale
		game._apply_ui_scale()
		var vp_btn_start: int = total_btns
		_set_vp_size(tree, game, vp_sz)
		await _wait_frames(tree, 2)
		var vp_f := Vector2(vp_sz)

		# Close any open overlays for clean Home HUD sweep
		if game._modal_backdrop != null:
			game._modal_backdrop.visible = false
		if game._phone_os_wrap != null:
			game._phone_os_wrap.visible = false
		if game._onboarding_wrap != null:
			game._onboarding_wrap.visible = false
		await _wait_frames(tree, 2)

		var hud_c: Node = game.hud
		var l_hud := audit_control_layout(hud_c, vp_f, "%s/home_hud" % vp_name)
		total_btns += int(l_hud["buttons_checked"])
		layout_violations.append_array(l_hud["violations"])
		if vp_name == "desktop_1280x720" or vp_name == "portrait_390x844":
			var c_hud := audit_contrast_tree(hud_c, "%s/home_hud" % vp_name)
			total_contrast_checks += int(c_hud["checked"])
			contrast_violations.append_array(c_hud["violations"])
			if float(c_hud["worst_ratio"]) < worst_contrast:
				worst_contrast = float(c_hud["worst_ratio"])
				worst_contrast_desc = String(c_hud["worst_desc"])

		# Onboarding sweep
		game._open_onboarding()
		await _wait_frames(tree, 2)
		var l_ob := audit_control_layout(game._onboarding_wrap, vp_f, "%s/onboarding" % vp_name)
		total_btns += int(l_ob["buttons_checked"])
		layout_violations.append_array(l_ob["violations"])
		if vp_name == "desktop_1280x720":
			var c_ob := audit_contrast_tree(game._onboarding_wrap, "%s/onboarding" % vp_name)
			total_contrast_checks += int(c_ob["checked"])
			contrast_violations.append_array(c_ob["violations"])
			if float(c_ob["worst_ratio"]) < worst_contrast:
				worst_contrast = float(c_ob["worst_ratio"])
				worst_contrast_desc = String(c_ob["worst_desc"])
		game._onboarding_wrap.visible = false
		if game._ob_portrait_light != null:
			game._ob_portrait_light.visible = false

		# Modals sweep across all viewports
		for m_name in ["guide", "career", "wardrobe", "kos", "map", "settings", "slots", "log", "chapter", "account", "privacy", "market", "hall", "garden", "warung", "office", "posyandu"]:
			match m_name:
				"guide": game._open_guide_modal(0)
				"career": game._open_career_modal()
				"wardrobe": game._open_wardrobe_modal()
				"kos": game._open_kos_modal("facilities")
				"map": game._open_map_modal()
				"settings": game._open_settings_modal()
				"slots": game._open_save_slots_modal()
				"log": game._open_log_modal()
				"chapter": game._open_chapter_modal(WishlistStory.get_chapter_by_id("ch_kamar_kos"))
				"account": game._open_live_ops_modal()
				"privacy": game._open_privacy_center_modal()
				"market": game._open_market_modal()
				"hall": game._open_hall_modal()
				"garden": game._open_garden_modal()
				"warung": game._open_warung_modal()
				"office": game._open_office_modal()
				"posyandu": game._open_posyandu_modal()
			await _wait_frames(tree, 3)
			var l_m := audit_control_layout(game._modal_card, vp_f, "%s/%s" % [vp_name, m_name])
			total_btns += int(l_m["buttons_checked"])
			layout_violations.append_array(l_m["violations"])
			if vp_name == "desktop_1280x720":
				var c_m := audit_contrast_tree(game._modal_card, "%s/%s" % [vp_name, m_name])
				total_contrast_checks += int(c_m["checked"])
				contrast_violations.append_array(c_m["violations"])
				if float(c_m["worst_ratio"]) < worst_contrast:
					worst_contrast = float(c_m["worst_ratio"])
					worst_contrast_desc = String(c_m["worst_desc"])
			if m_name == "account":
				var qa_live_backup := _qa_sign_in_live_account(game)
				if not qa_live_backup.is_empty():
					await _wait_frames(tree, 2)
					var l_ms := audit_control_layout(game._modal_card, vp_f, "%s/account_signed_in" % vp_name)
					total_btns += int(l_ms["buttons_checked"])
					layout_violations.append_array(l_ms["violations"])
					if vp_name == "desktop_1280x720":
						var c_ms := audit_contrast_tree(game._modal_card, "%s/account_signed_in" % vp_name)
						total_contrast_checks += int(c_ms["checked"])
						contrast_violations.append_array(c_ms["violations"])
						if float(c_ms["worst_ratio"]) < worst_contrast:
							worst_contrast = float(c_ms["worst_ratio"])
							worst_contrast_desc = String(c_ms["worst_desc"])
					_qa_restore_live_account(game, qa_live_backup)
			if game._modal_backdrop != null:
				game._modal_backdrop.visible = false

		# Seasonal Ramadhan hall board across every viewport
		var qa_ramadhan_board_backup := _qa_begin_hall_seasonal(game)
		await _wait_frames(tree, 3)
		var l_rh := audit_control_layout(game._modal_card, vp_f, "%s/hall_ramadhan" % vp_name)
		total_btns += int(l_rh["buttons_checked"])
		layout_violations.append_array(l_rh["violations"])
		if vp_name == "desktop_1280x720":
			var c_rh := audit_contrast_tree(game._modal_card, "%s/hall_ramadhan" % vp_name)
			total_contrast_checks += int(c_rh["checked"])
			contrast_violations.append_array(c_rh["violations"])
			if float(c_rh["worst_ratio"]) < worst_contrast:
				worst_contrast = float(c_rh["worst_ratio"])
				worst_contrast_desc = String(c_rh["worst_desc"])
		_qa_restore_hall_seasonal(game, qa_ramadhan_board_backup)

		# Warung board with one outstanding debt and an available daily kasbon
		var qa_warung_board_backup := _qa_begin_warung_debt(game)
		await _wait_frames(tree, 3)
		var l_wd := audit_control_layout(game._modal_card, vp_f, "%s/warung_debt" % vp_name)
		total_btns += int(l_wd["buttons_checked"])
		layout_violations.append_array(l_wd["violations"])
		if vp_name == "desktop_1280x720":
			var c_wd := audit_contrast_tree(game._modal_card, "%s/warung_debt" % vp_name)
			total_contrast_checks += int(c_wd["checked"])
			contrast_violations.append_array(c_wd["violations"])
			if float(c_wd["worst_ratio"]) < worst_contrast:
				worst_contrast = float(c_wd["worst_ratio"])
				worst_contrast_desc = String(c_wd["worst_desc"])
		_qa_restore_warung_debt(game, qa_warung_board_backup)

		# Surat dari Kampung with all twelve letters unlocked
		var qa_letters_board_backup := _qa_begin_village_letters(game)
		await _wait_frames(tree, 3)
		var l_lt := audit_control_layout(game._modal_card, vp_f, "%s/letters" % vp_name)
		total_btns += int(l_lt["buttons_checked"])
		layout_violations.append_array(l_lt["violations"])
		if vp_name == "desktop_1280x720":
			var c_lt := audit_contrast_tree(game._modal_card, "%s/letters" % vp_name)
			total_contrast_checks += int(c_lt["checked"])
			contrast_violations.append_array(c_lt["violations"])
			if float(c_lt["worst_ratio"]) < worst_contrast:
				worst_contrast = float(c_lt["worst_ratio"])
				worst_contrast_desc = String(c_lt["worst_desc"])
		_qa_restore_village_letters(game, qa_letters_board_backup)

		# Phone OS sweep across all viewports
		for p_app in ["home", "bank", "shop", "chat", "debt", "log", "calendar", "reviews", "leaderboard", "skills", "achievements"]:
			game._open_phone_os(p_app)
			await _wait_frames(tree, 2)
			var l_p := audit_control_layout(game._phone_os_wrap, vp_f, "%s/phone_%s" % [vp_name, p_app])
			total_btns += int(l_p["buttons_checked"])
			layout_violations.append_array(l_p["violations"])
			if vp_name == "desktop_1280x720":
				var c_p := audit_contrast_tree(game._phone_os_wrap, "%s/phone_%s" % [vp_name, p_app])
				total_contrast_checks += int(c_p["checked"])
				contrast_violations.append_array(c_p["violations"])
				if float(c_p["worst_ratio"]) < worst_contrast:
					worst_contrast = float(c_p["worst_ratio"])
					worst_contrast_desc = String(c_p["worst_desc"])
			if p_app == "leaderboard":
				var qa_board_backup := _qa_begin_live_session(game, _qa_online_leaderboard_fixture())
				if not qa_board_backup.is_empty():
					game._open_phone_os("leaderboard")
					await _wait_frames(tree, 2)
					var l_po := audit_control_layout(game._phone_os_wrap, vp_f, "%s/phone_leaderboard_online" % vp_name)
					total_btns += int(l_po["buttons_checked"])
					layout_violations.append_array(l_po["violations"])
					if vp_name == "desktop_1280x720":
						var c_po := audit_contrast_tree(game._phone_os_wrap, "%s/phone_leaderboard_online" % vp_name)
						total_contrast_checks += int(c_po["checked"])
						contrast_violations.append_array(c_po["violations"])
						if float(c_po["worst_ratio"]) < worst_contrast:
							worst_contrast = float(c_po["worst_ratio"])
							worst_contrast_desc = String(c_po["worst_desc"])
					_qa_restore_live_account(game, qa_board_backup)
			if game._phone_os_wrap != null:
				game._phone_os_wrap.visible = false

		# Daily Practice sweep across all viewports: every activity and first round per mechanic
		for raw_practice_id in HomeActivities.ACTIVITIES:
			var practice_id := String(raw_practice_id)
			game._open_practice_activity(practice_id, false)
			await _wait_frames(tree, 2)
			var l_pr := audit_control_layout(game._practice_card, vp_f, "%s/practice_%s" % [vp_name, practice_id])
			total_btns += int(l_pr["buttons_checked"])
			layout_violations.append_array(l_pr["violations"])
			if vp_name == "desktop_1280x720":
				var c_pr := audit_contrast_tree(game._practice_card, "%s/practice_%s" % [vp_name, practice_id])
				total_contrast_checks += int(c_pr["checked"])
				contrast_violations.append_array(c_pr["violations"])
				if float(c_pr["worst_ratio"]) < worst_contrast:
					worst_contrast = float(c_pr["worst_ratio"])
					worst_contrast_desc = String(c_pr["worst_desc"])
			game._close_practice_activity()
			await _wait_frames(tree, 1)

		if vp_ui_scale != "100":
			large_text_btns += total_btns - vp_btn_start
			total_btns = vp_btn_start

	# Return to the default text scale before the LQA, fuzz and E2E sweeps.
	game._save["ui_scale"] = "100"
	game._apply_ui_scale()

	# LQA Dual-Locale (ID & EN) sweep at 1280x720
	_set_vp_size(tree, game, Vector2i(1280, 720))
	await _wait_frames(tree, 2)
	for loc_code in ["id", "en"]:
		game._save["locale"] = loc_code
		game._refresh_hud()
		await _wait_frames(tree, 1)
		lqa_violations.append_array(audit_lqa_texts(_collect_visible_texts(game.hud, "hud"), loc_code))
		game._open_onboarding()
		await _wait_frames(tree, 1)
		lqa_violations.append_array(audit_lqa_texts(_collect_visible_texts(game._onboarding_wrap, "onboarding"), loc_code))
		game._onboarding_wrap.visible = false
		if game._ob_portrait_light != null:
			game._ob_portrait_light.visible = false
		for m_name in ["guide", "career", "wardrobe", "kos", "settings", "chapter", "account", "privacy", "market", "hall", "garden", "warung", "office", "posyandu"]:
			match m_name:
				"guide": game._open_guide_modal(0)
				"career": game._open_career_modal()
				"wardrobe": game._open_wardrobe_modal()
				"kos": game._open_kos_modal("facilities")
				"settings": game._open_settings_modal()
				"chapter": game._open_chapter_modal(WishlistStory.get_chapter_by_id("ch_kamar_kos"))
				"account": game._open_live_ops_modal()
				"privacy": game._open_privacy_center_modal()
				"market": game._open_market_modal()
				"hall": game._open_hall_modal()
				"garden": game._open_garden_modal()
				"warung": game._open_warung_modal()
				"office": game._open_office_modal()
				"posyandu": game._open_posyandu_modal()
			await _wait_frames(tree, 2)
			var excluded_modal: Array = []
			if m_name == "market":
				var market_summary: Node = game._modal_card.find_child("MarketBalanceSummary", true, false)
				if market_summary != null:
					# The market header shows the player's balance, not a price.
					excluded_modal.append(market_summary)
			lqa_violations.append_array(audit_lqa_texts(_collect_visible_texts(game._modal_card, m_name, excluded_modal), loc_code))
			if m_name == "account":
				var qa_live_backup_lqa := _qa_sign_in_live_account(game)
				if not qa_live_backup_lqa.is_empty():
					await _wait_frames(tree, 2)
					lqa_violations.append_array(audit_lqa_texts(_collect_visible_texts(game._modal_card, "account_signed_in"), loc_code))
					_qa_restore_live_account(game, qa_live_backup_lqa)
			game._modal_backdrop.visible = false
		var qa_ramadhan_lqa_backup := _qa_begin_hall_seasonal(game)
		await _wait_frames(tree, 2)
		lqa_violations.append_array(audit_lqa_texts(_collect_visible_texts(game._modal_card, "hall_ramadhan"), loc_code))
		_qa_restore_hall_seasonal(game, qa_ramadhan_lqa_backup)
		var qa_warung_lqa_backup := _qa_begin_warung_debt(game)
		await _wait_frames(tree, 2)
		lqa_violations.append_array(audit_lqa_texts(_collect_visible_texts(game._modal_card, "warung_debt"), loc_code))
		_qa_restore_warung_debt(game, qa_warung_lqa_backup)
		var qa_letters_lqa_backup := _qa_begin_village_letters(game)
		await _wait_frames(tree, 2)
		lqa_violations.append_array(audit_lqa_texts(_collect_visible_texts(game._modal_card, "letters"), loc_code))
		_qa_restore_village_letters(game, qa_letters_lqa_backup)
		for p_app in ["home", "bank", "shop", "chat", "debt", "log", "calendar", "reviews", "leaderboard", "skills", "achievements"]:
			game._open_phone_os(p_app)
			await _wait_frames(tree, 1)
			var excluded_balance: Array = []
			if p_app == "shop" and game._phone_os_bal != null:
				# The phone status bar is a balance, not a shop price. Without this,
				# a legitimate zero balance is misread as a price in the shop context.
				excluded_balance.append(game._phone_os_bal)
			lqa_violations.append_array(audit_lqa_texts(_collect_visible_texts(game._phone_os_wrap, "shop" if p_app == "shop" else p_app, excluded_balance), loc_code))
			if p_app == "leaderboard":
				var qa_board_backup_lqa := _qa_begin_live_session(game, _qa_online_leaderboard_fixture())
				if not qa_board_backup_lqa.is_empty():
					game._open_phone_os("leaderboard")
					await _wait_frames(tree, 1)
					lqa_violations.append_array(audit_lqa_texts(_collect_visible_texts(game._phone_os_wrap, "phone_leaderboard_online"), loc_code))
					_qa_restore_live_account(game, qa_board_backup_lqa)
			game._phone_os_wrap.visible = false
		for raw_practice_id in HomeActivities.ACTIVITIES:
			var practice_id2 := String(raw_practice_id)
			game._open_practice_activity(practice_id2, false)
			await _wait_frames(tree, 1)
			lqa_violations.append_array(audit_lqa_texts(_collect_visible_texts(game._practice_backdrop, "practice_" + practice_id2), loc_code))
			game._close_practice_activity()
			await _wait_frames(tree, 1)
	game._save["locale"] = "id"
	game._refresh_hud()

	suites["suite_3_ui_layout"] = {
		"passed": layout_violations.size() == 0,
		"viewports": 4,
		"large_text_viewports": 2,
		"large_text_scale": 130,
		"large_text_buttons_checked": large_text_btns,
		"buttons_checked": total_btns,
		"violations": layout_violations,
	}
	suites["suite_4_contrast"] = {
		"passed": contrast_violations.size() == 0,
		"controls_checked": total_contrast_checks,
		"worst_ratio": snappedf(worst_contrast, 0.01),
		"worst_control": worst_contrast_desc,
		"violations": contrast_violations,
	}
	suites["suite_5_lqa"] = {
		"passed": lqa_violations.size() == 0,
		"locales": ["id", "en"],
		"violations": lqa_violations,
	}

	# Suite 8: 300-Action Seeded Monkey Fuzz Soak
	var fuzz_violations: Array = []
	var rng := RandomNumberGenerator.new()
	rng.seed = 20261129
	for step in range(300):
		var act := rng.randi_range(0, 12)
		match act:
			0: game._open_guide_modal(rng.randi_range(0, 1))
			1: game._open_career_modal()
			2: game._open_wardrobe_modal()
			3: game._open_kos_modal("facilities" if rng.randi_range(0, 1) == 0 else "decor")
			4:
				var p_apps := ["home", "bank", "shop", "chat", "debt", "log", "calendar", "reviews", "leaderboard", "skills", "achievements"]
				game._open_phone_os(p_apps[rng.randi_range(0, p_apps.size() - 1)])
			5:
				game._save["locale"] = "en" if String(game._save.get("locale", "id")) == "id" else "id"
				game._refresh_hud()
			6:
				if game._modal_backdrop != null:
					game._modal_backdrop.visible = false
				if game._phone_os_wrap != null:
					game._phone_os_wrap.visible = false
			7: game._open_map_modal()
			8: game._open_settings_modal()
			9: game._open_log_modal()
			10: game._open_cultural_notes_modal()
			11: game._open_storybook_modal()
			12: game._open_privacy_center_modal()
		if step % 15 == 0:
			await tree.process_frame
		if int(game._save.get("balance_rp", 0)) < 0:
			fuzz_violations.append("Negative balance at fuzz step %d" % step)
			break
		var e_val := int(game._save.get("energy", 100))
		var m_val := int(game._save.get("mood", 70))
		if e_val < 0 or e_val > 200 or m_val < 0 or m_val > 100:
			fuzz_violations.append("Out-of-bounds energy/mood (%d/%d) at fuzz step %d" % [e_val, m_val, step])
			break
	if game._modal_backdrop != null:
		game._modal_backdrop.visible = false
	if game._phone_os_wrap != null:
		game._phone_os_wrap.visible = false
	await _wait_frames(tree, 2)
	if (game._modal_backdrop != null and game._modal_backdrop.visible) or (game._phone_os_wrap != null and game._phone_os_wrap.visible):
		fuzz_violations.append("Overlays stuck visible after fuzz cleanup")
	suites["suite_8_monkey_fuzz"] = {
		"passed": fuzz_violations.size() == 0,
		"actions": 300,
		"violations": fuzz_violations,
	}

	# Suite 9: Real Full-Loop E2E Playthrough
	suites["suite_9_full_loop_e2e"] = await run_full_loop_e2e(tree, game)

	# Suite 11: Procedural Audio PCM & Mute/Unlock Runtime Check
	suites["suite_11_audio_feel"] = audit_audio_streams(game)

	var all_ok := true
	for k in suites.keys():
		if not bool(suites[k].get("passed", false)):
			all_ok = false
	await _dispose_metrics_scene(tree, game)
	print("QA_METRICS_JSON:" + JSON.stringify({"passed": all_ok, "suites": suites}))
	tree.quit(0 if all_ok else 1)

func _dispose_metrics_scene(tree: SceneTree, game: Node) -> void:
	# Tests own a full MainScene instance. Release it before quitting so the engine
	# does not report test-harness-owned nodes/textures as shutdown leaks.
	if game != null and is_instance_valid(game):
		var parent := game.get_parent()
		if parent != null:
			parent.remove_child(game)
		game.queue_free()
	await tree.process_frame
	await tree.process_frame
