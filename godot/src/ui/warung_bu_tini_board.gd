class_name ArtWarungBuTiniBoard
extends VBoxContainer

signal buy_requested(item_id: String)
signal kasbon_requested
signal pay_requested(debt_id: String)
signal loan_requested

const WarungBuTini := preload("res://src/core/warung_bu_tini.gd")
const Progression := preload("res://src/core/progression.gd")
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
	var narrow := get_viewport() != null and get_viewport().get_visible_rect().size.x < 720.0
	var balance := int(save.get("balance_rp", 0))
	var unpaid := Progression.get_unpaid_kasbon_total(save)

	var summary := Label.new()
	summary.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	summary.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	summary.text = _pick(
		"Saldo %s · Kasbon %s / %s. Barang harian langsung dibawa; nasi bungkus bisa kasbon sekali sehari." % [_rp(balance), _rp(unpaid), _rp(Progression.MAX_KASBON_DEBT_RP)],
		"Balance %s · Credit %s / %s. Shelf goods are ready now; one rice pack can go on credit each day." % [_rp(balance), _rp(unpaid), _rp(Progression.MAX_KASBON_DEBT_RP)]
	)
	summary.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
	summary.add_theme_color_override("font_color", Color(0.361, 0.263, 0.188))
	add_child(summary)

	add_child(_build_kasbon_card(clean_day, save))
	var shelf_head := Label.new()
	shelf_head.text = _pick("RAK WARUNG", "WARUNG SHELF")
	shelf_head.add_theme_font_size_override("font_size", UiScale.TYPE_LABEL)
	shelf_head.add_theme_color_override("font_color", Color(0.145, 0.384, 0.243))
	add_child(shelf_head)
	var grid := GridContainer.new()
	grid.columns = 1 if narrow else 2
	grid.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	grid.add_theme_constant_override("h_separation", UiScale.SPACE_2)
	grid.add_theme_constant_override("v_separation", UiScale.SPACE_2)
	for raw_offer in WarungBuTini.get_cash_offers():
		grid.add_child(_build_goods_card(raw_offer, balance))
	add_child(grid)
	add_child(_build_debt_card(save, unpaid))

func _pick(id_text: String, en_text: String) -> String:
	return en_text if _locale == "en" else id_text

func _rp(amount_rp: int) -> String:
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

func _build_kasbon_card(day: int, save: Dictionary) -> PanelContainer:
	var offer: Dictionary = WarungBuTini.KASBON_OFFER
	var status: Dictionary = WarungBuTini.get_kasbon_status(save, day)
	var claimed := bool(status.get("claimed", false))
	var cap_blocked := bool(status.get("cap_blocked", false))
	var cost := int(offer.get("cost_rp", 0))
	var xp_text := _pick("+%d energi, +%d semangat" % [int(offer.get("energy_gain", 0)), int(offer.get("mood_gain", 0))], "+%d energy, +%d mood" % [int(offer.get("energy_gain", 0)), int(offer.get("mood_gain", 0))])
	var card := PanelContainer.new()
	card.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	card.add_theme_stylebox_override("panel", _box(Color(1.0, 0.965, 0.9), Color(0.706, 0.439, 0.235), UiScale.RADIUS_MD, UiScale.SPACE_3, UiScale.SPACE_3))
	var col := VBoxContainer.new()
	col.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	col.add_theme_constant_override("separation", UiScale.SPACE_2)
	card.add_child(col)

	var head := HBoxContainer.new()
	head.add_theme_constant_override("separation", UiScale.SPACE_3)
	var portrait := TextureRect.new()
	portrait.custom_minimum_size = Vector2(64, 64)
	portrait.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	portrait.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	portrait.texture = Portraits.get_portrait("ibu_tini", "neutral")
	head.add_child(portrait)
	var text_col := VBoxContainer.new()
	text_col.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	text_col.add_theme_constant_override("separation", UiScale.SPACE_1)
	head.add_child(text_col)
	var kicker := Label.new()
	kicker.text = _pick("KASBON HARI INI · BU TINI", "TODAY'S CREDIT · BU TINI")
	kicker.add_theme_font_size_override("font_size", UiScale.TYPE_CAPTION)
	kicker.add_theme_color_override("font_color", Color(0.616, 0.259, 0.141))
	text_col.add_child(kicker)
	var title := Label.new()
	title.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	title.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	title.text = String(offer["label_en" if _locale == "en" else "label_id"])
	title.add_theme_font_size_override("font_size", UiScale.TYPE_LABEL)
	title.add_theme_color_override("font_color", Color(0.176, 0.129, 0.094))
	text_col.add_child(title)
	var body := Label.new()
	body.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	body.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	body.text = String(offer["desc_en" if _locale == "en" else "desc_id"])
	body.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
	body.add_theme_color_override("font_color", Color(0.361, 0.263, 0.188))
	text_col.add_child(body)
	col.add_child(head)

	var footer := HBoxContainer.new()
	footer.add_theme_constant_override("separation", UiScale.SPACE_2)
	col.add_child(footer)
	var status_lbl := Label.new()
	status_lbl.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	status_lbl.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	status_lbl.add_theme_font_size_override("font_size", UiScale.TYPE_CAPTION)
	if claimed:
		status_lbl.text = _pick("Sudah kasbon hari ini. Besok bisa lagi.", "Already taken on credit today. Back tomorrow.")
	elif cap_blocked:
		status_lbl.text = _pick("Batas kasbon tercapai. Lunasi dulu, ya.", "Credit limit reached. Settle some first.")
	else:
		status_lbl.text = _pick("Sekali sehari · bayar nanti · %s." % xp_text, "Once a day · pay later · %s." % xp_text)
	status_lbl.add_theme_color_override("font_color", Color(0.616, 0.259, 0.141) if claimed or cap_blocked else Color(0.431, 0.337, 0.255))
	footer.add_child(status_lbl)
	footer.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	var btn := Button.new()
	btn.custom_minimum_size = Vector2(190.0, UiScale.BUTTON_MD)
	btn.size_flags_horizontal = Control.SIZE_SHRINK_END
	btn.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	btn.set_meta("skip_autowrap", true)
	btn.set_meta("warung_action", "kasbon")
	btn.disabled = claimed or cap_blocked
	if claimed:
		btn.text = _pick("Sudah kasbon", "Already taken")
	elif cap_blocked:
		btn.text = _pick("Kasbon penuh", "Credit full")
	else:
		btn.text = _pick("Kasbon · %s" % _rp(cost), "Credit · %s" % _rp(cost))
	btn.pressed.connect(func(): kasbon_requested.emit())
	footer.add_child(btn)
	return card

func _build_goods_card(offer: Dictionary, balance: int) -> PanelContainer:
	var item_id := String(offer["id"])
	var cost := int(offer.get("cost_rp", 0))
	var affordable := balance >= cost
	var card := PanelContainer.new()
	card.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	card.add_theme_stylebox_override("panel", _box(Color(1.0, 0.992, 0.972), Color(0.78, 0.73, 0.64), UiScale.RADIUS_SM, UiScale.SPACE_2, UiScale.SPACE_2))
	var col := VBoxContainer.new()
	col.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	col.add_theme_constant_override("separation", UiScale.SPACE_1)
	card.add_child(col)
	var title := Label.new()
	title.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	title.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	title.text = String(offer["label_en" if _locale == "en" else "label_id"])
	title.add_theme_font_size_override("font_size", UiScale.TYPE_LABEL)
	title.add_theme_color_override("font_color", Color(0.176, 0.129, 0.094))
	col.add_child(title)
	var desc := Label.new()
	desc.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	desc.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	desc.text = String(offer["desc_en" if _locale == "en" else "desc_id"])
	desc.add_theme_font_size_override("font_size", UiScale.TYPE_CAPTION)
	desc.add_theme_color_override("font_color", Color(0.361, 0.263, 0.188))
	col.add_child(desc)
	var effect := Label.new()
	effect.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	effect.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	var effect_parts: Array = []
	if int(offer.get("energy_gain", 0)) > 0:
		effect_parts.append(_pick("+%d energi" % int(offer.get("energy_gain", 0)), "+%d energy" % int(offer.get("energy_gain", 0))))
	if int(offer.get("mood_gain", 0)) > 0:
		effect_parts.append(_pick("+%d semangat" % int(offer.get("mood_gain", 0)), "+%d mood" % int(offer.get("mood_gain", 0))))
	effect.text = _pick("Langsung dibawa", "Ready to take") + (" · " + " · ".join(effect_parts) if not effect_parts.is_empty() else "")
	effect.add_theme_font_size_override("font_size", UiScale.TYPE_CAPTION)
	effect.add_theme_color_override("font_color", Color(0.145, 0.384, 0.243) if affordable else Color(0.616, 0.259, 0.141))
	col.add_child(effect)
	var btn := Button.new()
	btn.custom_minimum_size.y = UiScale.BUTTON_MD
	btn.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	btn.set_meta("warung_item", item_id)
	btn.disabled = not affordable
	if affordable:
		btn.text = _pick("Beli · %s" % _rp(cost), "Buy · %s" % _rp(cost))
	else:
		btn.text = _pick("Beli · saldo kurang", "Buy · not enough")
	btn.pressed.connect(func(): buy_requested.emit(item_id))
	col.add_child(btn)
	return card

func _build_debt_card(save: Dictionary, unpaid: int) -> PanelContainer:
	var balance := int(save.get("balance_rp", 0))
	var unpaid_rows: Array = WarungBuTini.get_unpaid_debts(save)
	var loan_blocked := unpaid + WarungBuTini.EMERGENCY_LOAN_RP > Progression.MAX_KASBON_DEBT_RP
	var card := PanelContainer.new()
	card.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	card.add_theme_stylebox_override("panel", _box(Color(1.0, 0.977, 0.921), Color(0.745, 0.608, 0.31), UiScale.RADIUS_MD, UiScale.SPACE_3, UiScale.SPACE_3))
	var col := VBoxContainer.new()
	col.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	col.add_theme_constant_override("separation", UiScale.SPACE_2)
	card.add_child(col)

	var header := HBoxContainer.new()
	header.add_theme_constant_override("separation", UiScale.SPACE_2)
	var title := Label.new()
	title.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	title.text = _pick("BUKU KASBON", "DEBT LEDGER")
	title.add_theme_font_size_override("font_size", UiScale.TYPE_LABEL)
	title.add_theme_color_override("font_color", Color(0.145, 0.384, 0.243))
	header.add_child(title)
	var total := Label.new()
	total.text = "%s / %s" % [_rp(unpaid), _rp(Progression.MAX_KASBON_DEBT_RP)]
	total.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
	total.add_theme_color_override("font_color", Color(0.176, 0.129, 0.094))
	header.add_child(total)
	col.add_child(header)

	var bar := ProgressBar.new()
	bar.custom_minimum_size = Vector2(0.0, 8.0)
	bar.show_percentage = false
	bar.max_value = maxi(1, Progression.MAX_KASBON_DEBT_RP)
	bar.value = unpaid
	bar.add_theme_stylebox_override("background", _box(Color(0.87, 0.80, 0.67), Color(0.0, 0.0, 0.0, 0.0), UiScale.RADIUS_SM, UiScale.SPACE_0, UiScale.SPACE_0))
	bar.add_theme_stylebox_override("fill", _box(Color(0.176, 0.478, 0.325), Color(0.0, 0.0, 0.0, 0.0), UiScale.RADIUS_SM, UiScale.SPACE_0, UiScale.SPACE_0))
	col.add_child(bar)

	var summary := Label.new()
	summary.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	summary.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	summary.text = _pick(
		"Kasbon warung dan pinjaman darurat tercatat di sini. Bayar tunai di kasir.",
		"Shop credit and emergency loans are recorded here. Pay cash at the counter."
	)
	summary.add_theme_font_size_override("font_size", UiScale.TYPE_CAPTION)
	summary.add_theme_color_override("font_color", Color(0.431, 0.337, 0.255))
	col.add_child(summary)

	if unpaid_rows.is_empty():
		var empty_lbl := Label.new()
		empty_lbl.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		empty_lbl.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		empty_lbl.text = _pick("Belum ada kasbon. Buku masih bersih.", "No credit on the book. It is still clear.")
		empty_lbl.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
		empty_lbl.add_theme_color_override("font_color", Color(0.145, 0.384, 0.243))
		col.add_child(empty_lbl)
	else:
		for raw_debt in unpaid_rows:
			var debt: Dictionary = raw_debt
			var debt_id := String(debt.get("id", ""))
			var amount := maxi(0, int(debt.get("amount_rp", 0)))
			var row := PanelContainer.new()
			row.size_flags_horizontal = Control.SIZE_EXPAND_FILL
			row.add_theme_stylebox_override("panel", _box(Color(1.0, 1.0, 1.0), Color(0.86, 0.81, 0.72), UiScale.RADIUS_SM, UiScale.SPACE_2, UiScale.SPACE_2))
			var row_h := HBoxContainer.new()
			row_h.size_flags_horizontal = Control.SIZE_EXPAND_FILL
			row_h.add_theme_constant_override("separation", UiScale.SPACE_2)
			row.add_child(row_h)
			var row_lbl := Label.new()
			row_lbl.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
			row_lbl.size_flags_horizontal = Control.SIZE_EXPAND_FILL
			row_lbl.text = _pick(
				"Hari %d · %s · %s" % [int(debt.get("day", 1)), String(debt.get("who", "Warung Bu Tini")), _rp(amount)],
				"Day %d · %s · %s" % [int(debt.get("day", 1)), String(debt.get("who", "Warung Bu Tini")), _rp(amount)]
			)
			row_lbl.add_theme_font_size_override("font_size", UiScale.TYPE_CAPTION)
			row_lbl.add_theme_color_override("font_color", Color(0.176, 0.129, 0.094))
			row_h.add_child(row_lbl)
			var pay_btn := Button.new()
			pay_btn.custom_minimum_size = Vector2(120.0, UiScale.BUTTON_MD)
			pay_btn.size_flags_horizontal = Control.SIZE_SHRINK_END
			pay_btn.size_flags_vertical = Control.SIZE_SHRINK_CENTER
			pay_btn.set_meta("skip_autowrap", true)
			pay_btn.set_meta("warung_debt", debt_id)
			pay_btn.disabled = balance < amount
			pay_btn.text = _pick("Lunasi", "Pay")
			pay_btn.pressed.connect(func(): pay_requested.emit(debt_id))
			row_h.add_child(pay_btn)
			col.add_child(row)

	var loan_row := HBoxContainer.new()
	loan_row.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	loan_row.add_theme_constant_override("separation", UiScale.SPACE_2)
	var loan_note := Label.new()
	loan_note.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	loan_note.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	loan_note.text = _pick(
		"Pinjaman darurat dicatat sebagai kasbon. Tidak ada bunga.",
		"An emergency loan is added to the ledger. No interest."
	)
	loan_note.add_theme_font_size_override("font_size", UiScale.TYPE_CAPTION)
	loan_note.add_theme_color_override("font_color", Color(0.431, 0.337, 0.255))
	loan_row.add_child(loan_note)
	var loan_btn := Button.new()
	loan_btn.custom_minimum_size = Vector2(190.0, UiScale.BUTTON_MD)
	loan_btn.size_flags_horizontal = Control.SIZE_SHRINK_END
	loan_btn.set_meta("skip_autowrap", true)
	loan_btn.set_meta("warung_action", "loan")
	loan_btn.disabled = loan_blocked
	loan_btn.text = _pick("Pinjam Darurat %s" % _rp(WarungBuTini.EMERGENCY_LOAN_RP), "Emergency Loan %s" % _rp(WarungBuTini.EMERGENCY_LOAN_RP)) if not loan_blocked else _pick("Batas kasbon penuh", "Credit limit full")
	loan_btn.pressed.connect(func(): loan_requested.emit())
	loan_row.add_child(loan_btn)
	col.add_child(loan_row)
	return card
