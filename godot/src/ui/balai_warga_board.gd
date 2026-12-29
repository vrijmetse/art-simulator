class_name ArtBalaiWargaBoard
extends VBoxContainer

signal notice_claim_requested
signal donate_requested(amount_rp: int)
signal seasonal_event_requested

const BalaiWarga := preload("res://src/core/balai_warga.gd")
const SeasonalEvents := preload("res://src/core/seasonal_events.gd")
const Portraits := preload("res://src/core/portraits.gd")
const I18n := preload("res://src/core/i18n.gd")
const UiScale := preload("res://src/core/ui_scale.gd")

var _locale := "id"

func setup(day: int, save: Dictionary, locale: String) -> void:
	_locale = "en" if locale == "en" else "id"
	for child in get_children():
		remove_child(child)
		child.queue_free()
	size_flags_horizontal = Control.SIZE_EXPAND_FILL
	add_theme_constant_override("separation", UiScale.SPACE_3)
	var clean_day := maxi(1, day)
	var fund := clampi(int(save.get("community_fund_rp", 0)), 0, BalaiWarga.FUND_GOAL_RP)
	var narrow := get_viewport() != null and get_viewport().get_visible_rect().size.x < 720.0

	var summary := Label.new()
	summary.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	summary.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	summary.text = _pick(
		"Saldo %s · Warta dan iuran warga untuk Balai RT 04." % _rp(int(save.get("balance_rp", 0))),
		"Balance %s · Community news and contributions for the RT 04 hall." % _rp(int(save.get("balance_rp", 0)))
	)
	summary.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
	summary.add_theme_color_override("font_color", Color(0.361, 0.263, 0.188))
	add_child(summary)

	var seasonal_event := SeasonalEvents.get_event(clean_day)
	if not seasonal_event.is_empty():
		add_child(_build_seasonal_card(clean_day, save, seasonal_event))
	add_child(_build_notice_card(clean_day, save))
	add_child(_build_fund_card(clean_day, save, fund, narrow))

func _pick(id_text: String, en_text: String) -> String:
	return en_text if _locale == "en" else id_text

func _rp(amount_rp: int) -> String:
	# Contributions are exact rupiah transactions, not FX-rounded display balances.
	return I18n.format_balance(amount_rp, "id")

func _box(bg: Color, border: Color, radius: int, pad_h: int, pad_v: int) -> StyleBoxFlat:
	var sb := StyleBoxFlat.new()
	sb.bg_color = bg
	sb.border_color = border
	sb.set_border_width_all(2)
	sb.set_corner_radius_all(radius)
	sb.content_margin_left = pad_h
	sb.content_margin_right = pad_h
	sb.content_margin_top = pad_v
	sb.content_margin_bottom = pad_v
	return sb

func _build_seasonal_card(day: int, save: Dictionary, event: Dictionary) -> PanelContainer:
	var already_joined := SeasonalEvents.is_claimed(save, day)
	var cost := maxi(0, int(event.get("cost_rp", 0)))
	var balance := int(save.get("balance_rp", 0))
	var affordable := balance >= cost
	var xp_gain := int(event.get("xp", 0))
	var mood_gain := int(event.get("mood", 0))
	var card := PanelContainer.new()
	card.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	card.add_theme_stylebox_override("panel", _box(Color(1.0, 0.972, 0.893), Color(0.706, 0.529, 0.247), UiScale.RADIUS_MD, UiScale.SPACE_3, UiScale.SPACE_3))
	var col := VBoxContainer.new()
	col.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	col.add_theme_constant_override("separation", UiScale.SPACE_1)
	card.add_child(col)

	var kicker := Label.new()
	kicker.text = String(event["kicker_en" if _locale == "en" else "kicker_id"])
	kicker.add_theme_font_size_override("font_size", UiScale.TYPE_CAPTION)
	kicker.add_theme_color_override("font_color", Color(0.616, 0.259, 0.141))
	col.add_child(kicker)
	var title := Label.new()
	title.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	title.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	title.text = String(event["title_en" if _locale == "en" else "title_id"])
	title.add_theme_font_size_override("font_size", UiScale.TYPE_LABEL)
	title.add_theme_color_override("font_color", Color(0.176, 0.129, 0.094))
	col.add_child(title)
	var body := Label.new()
	body.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	body.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	body.text = String(event["body_en" if _locale == "en" else "body_id"])
	body.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
	body.add_theme_color_override("font_color", Color(0.361, 0.263, 0.188))
	col.add_child(body)

	var footer := HBoxContainer.new()
	footer.add_theme_constant_override("separation", UiScale.SPACE_2)
	col.add_child(footer)
	var status := Label.new()
	status.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	status.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	status.add_theme_font_size_override("font_size", UiScale.TYPE_CAPTION)
	var reward_text := _pick("+%d XP, +%d semangat" % [xp_gain, mood_gain], "+%d XP, +%d mood" % [xp_gain, mood_gain])
	if already_joined:
		status.text = _pick("Sudah ikut hari ini.", "Already joined today.")
		status.add_theme_color_override("font_color", Color(0.431, 0.337, 0.255))
	elif cost > 0:
		status.text = _pick(
			"Patungan %s · %s." % [_rp(cost), reward_text] if affordable else "Patungan %s · saldo belum cukup." % _rp(cost),
			"Chip in %s · %s." % [_rp(cost), reward_text] if affordable else "Chip in %s · not enough balance." % _rp(cost)
		)
		status.add_theme_color_override("font_color", Color(0.431, 0.337, 0.255) if affordable else Color(0.616, 0.259, 0.141))
	else:
		status.text = _pick("Gratis · %s." % reward_text, "Free · %s." % reward_text)
		status.add_theme_color_override("font_color", Color(0.431, 0.337, 0.255))
	footer.add_child(status)
	footer.size_flags_vertical = Control.SIZE_SHRINK_CENTER

	var btn := Button.new()
	btn.custom_minimum_size = Vector2(160.0, UiScale.BUTTON_MD)
	btn.size_flags_horizontal = Control.SIZE_SHRINK_END
	btn.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	btn.set_meta("skip_autowrap", true)
	btn.set_meta("hall_action", "seasonal")
	btn.disabled = already_joined or not affordable
	if already_joined:
		btn.text = _pick("Sudah ikut", "Joined")
	elif not affordable:
		btn.text = _pick("Ikut · saldo kurang", "Join · not enough")
	elif cost > 0:
		btn.text = _pick("Ikut · %s" % _rp(cost), "Join · %s" % _rp(cost))
	else:
		btn.text = _pick("Mampir · Gratis", "Visit · Free")
	btn.pressed.connect(func(): seasonal_event_requested.emit())
	footer.add_child(btn)
	return card

func _build_notice_card(day: int, save: Dictionary) -> PanelContainer:
	var notice := BalaiWarga.get_notice(day)
	var already_read := int(save.get("community_notice_day", 0)) >= day
	var card := PanelContainer.new()
	card.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	card.add_theme_stylebox_override("panel", _box(Color(1.0, 0.995, 0.985), Color(0.47, 0.69, 0.557), UiScale.RADIUS_MD, UiScale.SPACE_3, UiScale.SPACE_3))
	var head := HBoxContainer.new()
	head.add_theme_constant_override("separation", UiScale.SPACE_3)
	card.add_child(head)
	var portrait := TextureRect.new()
	portrait.custom_minimum_size = Vector2(64, 64)
	portrait.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	portrait.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	portrait.texture = Portraits.get_portrait("pak_rt", "neutral")
	head.add_child(portrait)
	var col := VBoxContainer.new()
	col.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	col.add_theme_constant_override("separation", UiScale.SPACE_1)
	head.add_child(col)
	var kicker := Label.new()
	kicker.text = _pick("WARTA BALAI · HARI %d" % day, "HALL NOTICE · DAY %d" % day)
	kicker.add_theme_font_size_override("font_size", UiScale.TYPE_CAPTION)
	kicker.add_theme_color_override("font_color", Color(0.145, 0.384, 0.243))
	col.add_child(kicker)
	var title := Label.new()
	title.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	title.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	title.text = String(notice["title_en" if _locale == "en" else "title_id"])
	title.add_theme_font_size_override("font_size", UiScale.TYPE_LABEL)
	title.add_theme_color_override("font_color", Color(0.176, 0.129, 0.094))
	col.add_child(title)
	var body := Label.new()
	body.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	body.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	body.text = String(notice["body_en" if _locale == "en" else "body_id"])
	body.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
	body.add_theme_color_override("font_color", Color(0.361, 0.263, 0.188))
	col.add_child(body)

	var footer := HBoxContainer.new()
	footer.add_theme_constant_override("separation", UiScale.SPACE_2)
	col.add_child(footer)
	var status := Label.new()
	status.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	status.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	status.add_theme_font_size_override("font_size", UiScale.TYPE_CAPTION)
	status.add_theme_color_override("font_color", Color(0.616, 0.259, 0.141) if already_read else Color(0.431, 0.337, 0.255))
	status.text = _pick(
		"Sudah dibaca hari ini." if already_read else "Hadiah baca: +%d semangat, +%d XP." % [BalaiWarga.NOTICE_MOOD_GAIN, BalaiWarga.NOTICE_XP_GAIN],
		"Already read today." if already_read else "Reading bonus: +%d mood, +%d XP." % [BalaiWarga.NOTICE_MOOD_GAIN, BalaiWarga.NOTICE_XP_GAIN]
	)
	footer.add_child(status)
	footer.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	var read_btn := Button.new()
	read_btn.custom_minimum_size = Vector2(150.0, UiScale.BUTTON_MD)
	read_btn.size_flags_horizontal = Control.SIZE_SHRINK_END
	read_btn.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	read_btn.set_meta("skip_autowrap", true)
	read_btn.disabled = already_read
	read_btn.text = _pick("Tandai dibaca" if not already_read else "Sudah dibaca", "Mark as read" if not already_read else "Already read")
	read_btn.set_meta("hall_action", "notice")
	read_btn.pressed.connect(func(): notice_claim_requested.emit())
	footer.add_child(read_btn)
	return card

func _build_fund_card(day: int, save: Dictionary, fund: int, narrow: bool) -> PanelContainer:
	var already_donated := int(save.get("community_donated_day", 0)) >= day
	var fund_complete := fund >= BalaiWarga.FUND_GOAL_RP
	var balance := int(save.get("balance_rp", 0))
	var tier := BalaiWarga.level_for_fund(fund)
	var next_tier := BalaiWarga.next_tier(fund)
	var remaining := BalaiWarga.remaining_rp(fund)

	var card := PanelContainer.new()
	card.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	card.add_theme_stylebox_override("panel", _box(Color(1.0, 0.955, 0.84), Color(0.68, 0.55, 0.30), UiScale.RADIUS_MD, UiScale.SPACE_3, UiScale.SPACE_3))
	var col := VBoxContainer.new()
	col.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	col.add_theme_constant_override("separation", UiScale.SPACE_2)
	card.add_child(col)

	var header := HBoxContainer.new()
	header.add_theme_constant_override("separation", UiScale.SPACE_2)
	var title := Label.new()
	title.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	title.text = _pick("KAS WARGA", "COMMUNITY FUND")
	title.add_theme_font_size_override("font_size", UiScale.TYPE_LABEL)
	title.add_theme_color_override("font_color", Color(0.145, 0.384, 0.243))
	header.add_child(title)
	var total := Label.new()
	total.text = "%s / %s" % [_rp(fund), _rp(BalaiWarga.FUND_GOAL_RP)]
	total.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
	total.add_theme_color_override("font_color", Color(0.176, 0.129, 0.094))
	header.add_child(total)
	col.add_child(header)

	var bar := ProgressBar.new()
	bar.custom_minimum_size = Vector2(0.0, 10.0)
	bar.show_percentage = false
	bar.max_value = 100.0
	bar.value = clampf(float(fund) / float(BalaiWarga.FUND_GOAL_RP), 0.0, 1.0) * 100.0
	bar.add_theme_stylebox_override("background", _box(Color(0.87, 0.80, 0.67), Color(0.0, 0.0, 0.0, 0.0), UiScale.RADIUS_SM, UiScale.SPACE_0, UiScale.SPACE_0))
	bar.add_theme_stylebox_override("fill", _box(Color(0.176, 0.478, 0.325), Color(0.0, 0.0, 0.0, 0.0), UiScale.RADIUS_SM, UiScale.SPACE_0, UiScale.SPACE_0))
	col.add_child(bar)

	var milestone := Label.new()
	milestone.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	milestone.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	if fund_complete:
		milestone.text = _pick("Semua tahap balai sudah terbuka. Terima kasih, warga!", "Every hall tier is unlocked. Thank you, neighbors!")
	elif not next_tier.is_empty():
		milestone.text = _pick(
			"Tahap berikutnya: %s · %s lagi." % [String(next_tier["label_id"]), _rp(remaining)],
			"Next tier: %s · %s to go." % [String(next_tier["label_en"]), _rp(remaining)]
		)
	milestone.add_theme_font_size_override("font_size", UiScale.TYPE_CAPTION)
	milestone.add_theme_color_override("font_color", Color(0.361, 0.263, 0.188))
	col.add_child(milestone)

	var tier_row: BoxContainer
	if narrow:
		tier_row = VBoxContainer.new()
	else:
		tier_row = HBoxContainer.new()
	tier_row.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	tier_row.add_theme_constant_override("separation", UiScale.SPACE_2)
	for raw_tier in BalaiWarga.TIERS:
		var tier_cfg: Dictionary = raw_tier
		var unlocked := int(tier_cfg["tier"]) <= tier
		var tile := PanelContainer.new()
		tile.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		tile.add_theme_stylebox_override("panel", _box(Color(0.925, 0.965, 0.925) if unlocked else Color(0.965, 0.944, 0.898), Color(0.55, 0.72, 0.56) if unlocked else Color(0.82, 0.76, 0.67), UiScale.RADIUS_SM, UiScale.SPACE_2, UiScale.SPACE_2))
		var tile_col := VBoxContainer.new()
		tile_col.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		tile_col.add_theme_constant_override("separation", UiScale.SPACE_0)
		tile.add_child(tile_col)
		var t_name := Label.new()
		t_name.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		t_name.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		t_name.text = String(tier_cfg["label_en" if _locale == "en" else "label_id"])
		t_name.add_theme_font_size_override("font_size", UiScale.TYPE_CAPTION)
		t_name.add_theme_color_override("font_color", Color(0.145, 0.384, 0.243) if unlocked else Color(0.361, 0.263, 0.188))
		tile_col.add_child(t_name)
		var t_meta := Label.new()
		t_meta.text = "%s · %s" % [_rp(int(tier_cfg["threshold_rp"])), _pick("Terbuka", "Unlocked") if unlocked else _pick("Belum", "Locked")]
		t_meta.add_theme_font_size_override("font_size", UiScale.TYPE_CAPTION)
		t_meta.add_theme_color_override("font_color", Color(0.145, 0.384, 0.243) if unlocked else Color(0.431, 0.337, 0.255))
		tile_col.add_child(t_meta)
		tier_row.add_child(tile)
	col.add_child(tier_row)

	var status := Label.new()
	status.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	status.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	if fund_complete:
		status.text = _pick("Kas warga sudah lengkap.", "The community fund is complete.")
	elif already_donated:
		status.text = _pick("Terima kasih — iuran hari ini sudah masuk. Kembali besok, ya.", "Thank you — today's contribution is in. Come back tomorrow.")
	else:
		status.text = _pick("Sisa %s · iuran dibatasi sekali sehari." % _rp(remaining), "%s to go · one contribution per day." % _rp(remaining))
	status.add_theme_font_size_override("font_size", UiScale.TYPE_CAPTION)
	status.add_theme_color_override("font_color", Color(0.616, 0.259, 0.141) if already_donated or fund_complete else Color(0.431, 0.337, 0.255))
	col.add_child(status)

	var donate_row := GridContainer.new()
	donate_row.columns = 1 if narrow else 3
	donate_row.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	donate_row.add_theme_constant_override("h_separation", UiScale.SPACE_2)
	donate_row.add_theme_constant_override("v_separation", UiScale.SPACE_2)
	for raw_amount in BalaiWarga.DONATION_AMOUNTS:
		var amount := int(raw_amount)
		var btn := Button.new()
		btn.custom_minimum_size.y = UiScale.BUTTON_MD
		btn.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		btn.set_meta("hall_amount", amount)
		var blocked := already_donated or fund_complete or amount > remaining
		var affordable := balance >= amount
		btn.disabled = blocked or not affordable
		if not affordable and not blocked:
			btn.text = _pick("Iuran %s · saldo kurang" % _rp(amount), "Contribute %s · not enough" % _rp(amount))
		else:
			btn.text = _pick("Iuran %s" % _rp(amount), "Contribute %s" % _rp(amount))
		btn.pressed.connect(func(): donate_requested.emit(amount))
		donate_row.add_child(btn)
	col.add_child(donate_row)
	return card
