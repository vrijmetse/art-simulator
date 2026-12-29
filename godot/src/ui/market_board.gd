class_name ArtMarketBoard
extends VBoxContainer

signal buy_requested(vendor_id: String, item_id: String)

const PasarPagi := preload("res://src/core/pasar_pagi.gd")
const Portraits := preload("res://src/core/portraits.gd")
const I18n := preload("res://src/core/i18n.gd")
const UiScale := preload("res://src/core/ui_scale.gd")

var _locale := "id"

func setup(day: int, save: Dictionary, locale: String, focus_vendor_id: String = "") -> void:
	_locale = "en" if locale == "en" else "id"
	for child in get_children():
		remove_child(child)
		child.queue_free()
	size_flags_horizontal = Control.SIZE_EXPAND_FILL
	add_theme_constant_override("separation", UiScale.SPACE_3)
	var narrow := get_viewport() != null and get_viewport().get_visible_rect().size.x < 720.0

	var summary := Label.new()
	summary.name = "MarketBalanceSummary"
	summary.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	summary.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	summary.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
	summary.add_theme_color_override("font_color", Color(0.361, 0.263, 0.188))
	summary.text = _pick(
		"Saldo %s · Harga warga, satu spesial -%d%% di tiap lapak, stok %d porsi per menu." % [_rp(int(save.get("balance_rp", 0))), int(round(PasarPagi.DISCOUNT * 100.0)), PasarPagi.STOCK_PER_ITEM],
		"Balance %s · Neighbor prices, one -%d%% special per stall, stock %d per menu." % [_rp(int(save.get("balance_rp", 0))), int(round(PasarPagi.DISCOUNT * 100.0)), PasarPagi.STOCK_PER_ITEM]
	)
	add_child(summary)

	var vendors := PasarPagi.VENDORS
	for raw_vendor in vendors:
		var vendor: Dictionary = raw_vendor
		var vendor_id := String(vendor["id"])
		if focus_vendor_id != "" and vendor_id != focus_vendor_id:
			continue
		var offers := PasarPagi.get_offers(day, save, vendor_id)
		if offers.is_empty():
			continue
		add_child(_build_vendor_card(vendor, offers, save, narrow))

func _pick(id_text: String, en_text: String) -> String:
	return en_text if _locale == "en" else id_text

func _rp(amount_rp: int) -> String:
	# Market prices are exact rupiah transactions; never round a cheap item down to "$0".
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

func _build_vendor_card(vendor: Dictionary, offers: Array, save: Dictionary, narrow: bool = false) -> PanelContainer:
	var accent := Color(String(vendor["color"]))
	var card := PanelContainer.new()
	card.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	card.add_theme_stylebox_override("panel", _box(Color(1.0, 0.995, 0.985), accent.darkened(0.12), UiScale.RADIUS_MD, UiScale.SPACE_3, UiScale.SPACE_3))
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
	portrait.texture = Portraits.get_portrait(String(vendor["id"]), "neutral")
	head.add_child(portrait)
	var hv := VBoxContainer.new()
	hv.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	hv.add_theme_constant_override("separation", UiScale.SPACE_1)
	var name_lbl := Label.new()
	name_lbl.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	name_lbl.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	name_lbl.text = "%s · %s" % [String(vendor["label_en" if _locale == "en" else "label_id"]), String(vendor["role_en" if _locale == "en" else "role_id"])]
	name_lbl.add_theme_font_size_override("font_size", UiScale.TYPE_LABEL)
	name_lbl.add_theme_color_override("font_color", Color(0.176, 0.129, 0.094))
	hv.add_child(name_lbl)
	var line_lbl := Label.new()
	line_lbl.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	line_lbl.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	line_lbl.text = String(vendor["line_en" if _locale == "en" else "line_id"])
	line_lbl.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
	line_lbl.add_theme_color_override("font_color", Color(0.431, 0.337, 0.255))
	hv.add_child(line_lbl)
	head.add_child(hv)
	col.add_child(head)

	var row: BoxContainer
	if narrow:
		row = VBoxContainer.new()
	else:
		row = HBoxContainer.new()
	row.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	row.add_theme_constant_override("separation", UiScale.SPACE_2)
	for raw_offer in offers:
		var offer: Dictionary = raw_offer
		row.add_child(_build_offer_card(vendor, offer, save, accent))
	col.add_child(row)
	return card

func _build_offer_card(vendor: Dictionary, offer: Dictionary, save: Dictionary, accent: Color) -> PanelContainer:
	var special := bool(offer.get("is_special", false))
	var price := int(offer.get("price_rp", 0))
	var stock_left := int(offer.get("stock_left", 0))
	var balance := int(save.get("balance_rp", 0))
	var can_afford := balance >= price
	var card := PanelContainer.new()
	card.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	card.size_flags_vertical = Control.SIZE_EXPAND_FILL
	var bg := Color(1.0, 0.955, 0.84) if special else Color(0.988, 0.973, 0.949)
	var border := accent if special else Color(0.83, 0.77, 0.68)
	card.add_theme_stylebox_override("panel", _box(bg, border, UiScale.RADIUS_SM, UiScale.SPACE_2, UiScale.SPACE_2))
	var col := VBoxContainer.new()
	col.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	col.add_theme_constant_override("separation", UiScale.SPACE_1)
	card.add_child(col)

	if special:
		var badge := Label.new()
		badge.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		badge.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		badge.text = _pick("SPESIAL HARI INI · -%d%%" % int(offer.get("discount_pct", 0)), "TODAY'S SPECIAL · -%d%%" % int(offer.get("discount_pct", 0)))
		badge.add_theme_font_size_override("font_size", UiScale.TYPE_CAPTION)
		badge.add_theme_color_override("font_color", Color(0.616, 0.259, 0.141))
		col.add_child(badge)

	var item_lbl := Label.new()
	item_lbl.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	item_lbl.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	item_lbl.text = String(offer["label_en" if _locale == "en" else "label_id"])
	item_lbl.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
	item_lbl.add_theme_color_override("font_color", Color(0.176, 0.129, 0.094))
	col.add_child(item_lbl)

	var gains := Label.new()
	gains.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	gains.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	gains.text = _pick(
		"Energi +%d · Semangat +%d" % [int(offer.get("energy_gain", 0)), int(offer.get("mood_gain", 0))],
		"Energy +%d · Mood +%d" % [int(offer.get("energy_gain", 0)), int(offer.get("mood_gain", 0))]
	)
	gains.add_theme_font_size_override("font_size", UiScale.TYPE_CAPTION)
	gains.add_theme_color_override("font_color", Color(0.361, 0.263, 0.188))
	col.add_child(gains)

	var price_lbl := Label.new()
	price_lbl.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	price_lbl.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	price_lbl.text = _rp(price)
	price_lbl.add_theme_font_size_override("font_size", UiScale.TYPE_LABEL)
	price_lbl.add_theme_color_override("font_color", Color(0.145, 0.384, 0.243) if special else Color(0.176, 0.129, 0.094))
	col.add_child(price_lbl)

	var stock_lbl := Label.new()
	stock_lbl.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	stock_lbl.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	if stock_left <= 0:
		stock_lbl.text = _pick("Habis hari ini", "Sold out today")
	elif not can_afford:
		stock_lbl.text = _pick("Sisa %d · saldo kurang" % stock_left, "Left %d · not enough" % stock_left)
	else:
		stock_lbl.text = _pick("Sisa %d dari %d" % [stock_left, int(offer.get("stock", 0))], "Left %d of %d" % [stock_left, int(offer.get("stock", 0))])
	stock_lbl.add_theme_font_size_override("font_size", UiScale.TYPE_CAPTION)
	stock_lbl.add_theme_color_override("font_color", Color(0.616, 0.259, 0.141) if stock_left <= 0 or not can_afford else Color(0.431, 0.337, 0.255))
	col.add_child(stock_lbl)

	var item_id := String(offer["item_id"])
	var vendor_id := String(vendor["id"])
	var buy := Button.new()
	buy.custom_minimum_size.y = UiScale.BUTTON_MD
	buy.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	buy.set_meta("market_vendor", vendor_id)
	buy.set_meta("market_item", item_id)
	buy.disabled = stock_left <= 0 or not can_afford
	if stock_left <= 0:
		buy.text = _pick("Habis", "Sold out")
	elif not can_afford:
		buy.text = _pick("Saldo kurang", "Not enough")
	else:
		buy.text = _pick("Beli · %s" % _rp(price), "Buy · %s" % _rp(price))
	buy.pressed.connect(func():
		buy_requested.emit(vendor_id, item_id)
	)
	col.add_child(buy)
	return card
