class_name ArtPasarPagi
extends RefCounted

const Progression := preload("res://src/core/progression.gd")
const I18n := preload("res://src/core/i18n.gd")
const NeighborSmallTalk := preload("res://src/core/neighbor_small_talk.gd")

const SCENE := "res://assets/models/kampung_street.glb"
const WALK_RECT := Rect2(-5.2, 0.35, 10.4, 1.45)
const PLAYER_SPAWN := Vector3(0.0, 0.0, 1.15)
const EXIT_PORTAL := Vector3(-4.65, 0.0, 0.55)
const STREET_PORTAL_POS := Vector3(0.55, 0.0, 0.52)
const STOCK_PER_ITEM := 2
const DISCOUNT := 0.20

const VENDORS := [
	{
		"id": "ibu_tini",
		"label_id": "Ibu Tini",
		"label_en": "Ibu Tini",
		"role_id": "Warung Hangat",
		"role_en": "Warm Drinks",
		"line_id": "Pagi, Mbak! Minuman hangat dulu, biar badan fit.",
		"line_en": "Morning! Start with something warm to keep you going.",
		"model_path": "res://assets/models/char_rina.glb",
		"pos": Vector3(-3.55, 0.0, -0.25),
		"rot_y": 0.0,
		"anim": "Idle",
		"offers": ["teh_hangat", "kopi_tubruk", "bubur_kacang"],
		"color": "#B9552E",
		"kind": "drinks",
		"sign": "KOPI • JAMU",
	},
	{
		"id": "mbak_rina",
		"label_id": "Mbak Rina",
		"label_en": "Mbak Rina",
		"role_id": "Jajanan Pasar",
		"role_en": "Market Snacks",
		"line_id": "Jajanannya baru matang. Coba yang manis atau yang gurih?",
		"line_en": "The snacks are fresh off the pan. Sweet or savory today?",
		"model_path": "res://assets/models/char_dewi.glb",
		"pos": Vector3(-1.15, 0.0, -0.25),
		"rot_y": 0.0,
		"anim": "Idle",
		"offers": ["roti_bakar", "pisang", "es_kelapa"],
		"color": "#C28A2C",
		"kind": "snacks",
		"sign": "JAJANAN",
	},
	{
		"id": "pak_budi",
		"label_id": "Pak Budi",
		"label_en": "Pak Budi",
		"role_id": "Sayur & Buah",
		"role_en": "Greens & Fruit",
		"line_id": "Sayur dan buah dipetik pagi ini. Pilih yang segar, ya.",
		"line_en": "Greens and fruit were picked this morning. Pick the fresh ones.",
		"model_path": "res://assets/models/char_budi.glb",
		"pos": Vector3(1.25, 0.0, -0.25),
		"rot_y": 0.0,
		"anim": "Idle",
		"offers": ["buah_potong", "telur_rebus", "jamu_kunyit"],
		"color": "#3F7A4C",
		"kind": "produce",
		"sign": "SAYUR & BUAH",
	},
	{
		"id": "bang_ojek",
		"label_id": "Bang Ojek",
		"label_en": "Bang Ojek",
		"role_id": "Angkringan",
		"role_en": "Roadside Kitchen",
		"line_id": "Mampir dulu, Mbak. Soto dan nasi ayam masih anget.",
		"line_en": "Stop by for a bite. The soto and chicken rice are still hot.",
		"model_path": "res://assets/models/char_ojek.glb",
		"pos": Vector3(3.55, 0.0, -0.25),
		"rot_y": 0.0,
		"anim": "Idle",
		"offers": ["soto_kampung", "nasi_ayam", "kopi_susu_botol"],
		"color": "#7A4E3A",
		"kind": "food",
		"sign": "ANGKRINGAN",
	},
]

const AMBIENT_LINES := {
	"ibu_tini": [
		{"tag": "morning", "key": "amb_morning", "id": "Kopi tubruk baru diseduh. Wanginya bikin melek, lo.", "en": "Fresh coffee just brewed. The smell wakes you right up."},
		{"tag": "day", "key": "amb_day", "id": "Siang begini paling enak teh melati hangat.", "en": "On a bright afternoon, warm jasmine tea hits the spot."},
		{"tag": "evening", "key": "amb_evening", "id": "Sore mulai dingin; jahe hangat masih tersedia.", "en": "The evening is cooling down; warm ginger is still available."},
		{"tag": "rain", "key": "amb_rain", "id": "Hujan turun, tepat waktu untuk wedang hangat.", "en": "It is raining, just the right time for a warm drink."},
		{"tag": "any", "key": "amb_any", "id": "Yang hangat-hangat selalu siap di warung Bu Tini.", "en": "Something warm is always ready at Bu Tini's stall."},
	],
	"mbak_rina": [
		{"tag": "morning", "key": "amb_morning", "id": "Roti bakar baru matang, masih mengepul.", "en": "Buttered toast is fresh off the grill and steaming."},
		{"tag": "day", "key": "amb_day", "id": "Jajanan pasar paling pas untuk teman ngobrol.", "en": "Market snacks are perfect for a chat."},
		{"tag": "evening", "key": "amb_evening", "id": "Sore begini, gorengan hangat paling dicari.", "en": "In the evening, warm fritters are the first to go."},
		{"tag": "rain", "key": "amb_rain", "id": "Hujan-hujan enak ngemil pisang manis.", "en": "Rainy weather is made for sweet bananas."},
		{"tag": "any", "key": "amb_any", "id": "Jajanannya baru matang; pilih yang manis atau gurih.", "en": "The snacks are fresh; choose sweet or savory."},
	],
	"pak_budi": [
		{"tag": "morning", "key": "amb_morning", "id": "Sayur pagi masih segar, baru turun dari pikul.", "en": "Morning greens are still crisp, fresh off the shoulder pole."},
		{"tag": "day", "key": "amb_day", "id": "Buah potong siap untuk bekal siang.", "en": "Fresh-cut fruit is ready for a midday snack."},
		{"tag": "evening", "key": "amb_evening", "id": "Sisa sayur sore aku potong harganya. Masih segar, kok.", "en": "I mark down the evening greens. They are still fresh."},
		{"tag": "rain", "key": "amb_rain", "id": "Hujan bikin sayur cepat layu; simpan di tempat sejuk, ya.", "en": "Rain wilts greens quickly; keep them somewhere cool."},
		{"tag": "any", "key": "amb_any", "id": "Pilih yang segar, timbangannya jujur.", "en": "Pick the fresh ones; the scale is honest."},
	],
	"bang_ojek": [
		{"tag": "morning", "key": "amb_morning", "id": "Soto pagi bikin badan anget sebelum narik.", "en": "Morning soto warms you up before the first ride."},
		{"tag": "day", "key": "amb_day", "id": "Nasi ayam kampung siap untuk makan siang.", "en": "Free-range chicken rice is ready for lunch."},
		{"tag": "evening", "key": "amb_evening", "id": "Angkringan buka sampai malam. Mampir, ya.", "en": "The roadside kitchen stays open late. Stop by."},
		{"tag": "rain", "key": "amb_rain", "id": "Hujan begini paling enak soto kuah panas.", "en": "In rain like this, hot soto broth is the best."},
		{"tag": "any", "key": "amb_any", "id": "Yang hangat bisa langsung disantap di sini.", "en": "The hot food can be eaten right here."},
	],
}

const SEASONAL_AMBIENT := {
	"ibu_tini": [
		{"tag": "ramadhan", "key": "amb_ramadhan", "id": "Jelang buka, teh hangat dan kurma jadi teman.", "en": "Before iftar, warm tea and dates are good company."},
		{"tag": "lebaran", "key": "amb_lebaran", "id": "Warung buka lagi setelah Lebaran. Silakan mampir.", "en": "The stall reopens after Lebaran. Come by."},
	],
	"mbak_rina": [
		{"tag": "ramadhan", "key": "amb_ramadhan", "id": "Jajanan manis untuk teman berbuka, yu.", "en": "Sweet snacks for iftar, come and get them."},
		{"tag": "lebaran", "key": "amb_lebaran", "id": "Kue Lebaran sudah habis, tapi jajanan harian tetap ada.", "en": "Lebaran cookies are gone, but daily snacks are still here."},
	],
	"pak_budi": [
		{"tag": "ramadhan", "key": "amb_ramadhan", "id": "Buah segar untuk berbuka, dipetik pagi ini.", "en": "Fresh fruit for iftar, picked this morning."},
		{"tag": "lebaran", "key": "amb_lebaran", "id": "Sayur dan buah segar kembali setelah libur Lebaran.", "en": "Fresh greens and fruit are back after the Lebaran break."},
	],
	"bang_ojek": [
		{"tag": "ramadhan", "key": "amb_ramadhan", "id": "Soto hangat untuk berbuka, siap sebelum azan.", "en": "Hot soto for iftar, ready before the call to prayer."},
		{"tag": "lebaran", "key": "amb_lebaran", "id": "Angkringan buka lagi. Cerita mudik sambil makan, yuk.", "en": "The roadside kitchen is open again. Share your trip home over a meal."},
	],
}

static func get_vendor(vendor_id: String) -> Dictionary:
	for raw in VENDORS:
		var vendor: Dictionary = raw
		if String(vendor["id"]) == vendor_id:
			return vendor
	return {}

static func get_vendor_npcs() -> Array:
	var out: Array = []
	for raw in VENDORS:
		var vendor: Dictionary = raw
		out.append({
			"id": String(vendor["id"]),
			"label_id": String(vendor["label_id"]),
			"label_en": String(vendor["label_en"]),
			"model_path": String(vendor["model_path"]),
			"pos": vendor["pos"],
			"rot_y": float(vendor["rot_y"]),
			"anim": String(vendor["anim"]),
			"vendor": true,
		})
	return out

static func get_market_cfg() -> Dictionary:
	return {"walk_rect": WALK_RECT, "player_spawn": PLAYER_SPAWN, "street_scene": SCENE}

static func ambient_line(vendor_id: String, day: int, minutes: int, weather: String = "cerah", season: String = "biasa", seed: int = 0, avoid_key: String = "") -> Dictionary:
	if get_vendor(vendor_id).is_empty():
		return {}
	var phase := NeighborSmallTalk.phase_for_minutes(minutes)
	if phase == "night":
		phase = "evening"
	var active_tags: Array = [phase, "any"]
	if weather == "hujan":
		active_tags.append("rain")
	var candidates: Array = []
	for raw_line in AMBIENT_LINES.get(vendor_id, []):
		var line: Dictionary = raw_line
		if active_tags.has(String(line.get("tag", "any"))):
			candidates.append(line)
	if season == "ramadhan" or season == "lebaran":
		for raw_season_line in SEASONAL_AMBIENT.get(vendor_id, []):
			var season_line: Dictionary = raw_season_line
			if String(season_line.get("tag", "")) == season:
				candidates.append(season_line)
	for raw_offer in get_offers(day, {}, vendor_id):
		var offer: Dictionary = raw_offer
		if not bool(offer.get("is_special", false)):
			continue
		var special_label_id := String(offer.get("label_id", ""))
		var special_label_en := String(offer.get("label_en", ""))
		var special_price := I18n.format_balance(int(offer.get("price_rp", 0)), "id")
		candidates.append({
			"tag": "any",
			"key": "amb_special_%s" % String(offer.get("item_id", "")),
			"id": "Spesial hari ini: %s, %s. Mumpung masih segar!" % [special_label_id, special_price],
			"en": "Today's special: %s for %s. Still fresh!" % [special_label_en, special_price],
		})
		break
	if candidates.is_empty():
		return {}
	if candidates.size() > 1 and avoid_key != "":
		var filtered: Array = []
		for raw_candidate in candidates:
			var candidate_line: Dictionary = raw_candidate
			if String(candidate_line.get("key", "")) != avoid_key:
				filtered.append(raw_candidate)
		if not filtered.is_empty():
			candidates = filtered
	return candidates[posmod(seed, candidates.size())]

static func _vendor_index(vendor_id: String) -> int:
	for i in range(VENDORS.size()):
		var vendor: Dictionary = VENDORS[i]
		if String(vendor["id"]) == vendor_id:
			return i
	return -1

static func _key(vendor_id: String, item_id: String) -> String:
	return "%s:%s" % [vendor_id, item_id]

static func _special_index(vendor_index: int, day: int) -> int:
	var vendor: Dictionary = VENDORS[vendor_index]
	var offers: Array = vendor["offers"]
	if offers.is_empty():
		return 0
	return posmod(maxi(1, day) - 1 + vendor_index, offers.size())

static func _purchases_for_day(save: Dictionary, day: int) -> Dictionary:
	if int(save.get("market_day", 0)) != day:
		return {}
	var raw_purchases: Variant = save.get("market_purchases", {})
	if typeof(raw_purchases) != TYPE_DICTIONARY:
		return {}
	return (raw_purchases as Dictionary).duplicate(true)

static func price_for(vendor_id: String, item_id: String, day: int) -> int:
	var vendor := get_vendor(vendor_id)
	if vendor.is_empty():
		return -1
	var offers: Array = vendor.get("offers", [])
	var idx := offers.find(item_id)
	if idx < 0 or not Progression.SUPPLY_SHOP_ITEMS.has(item_id):
		return -1
	var item: Dictionary = Progression.SUPPLY_SHOP_ITEMS[item_id]
	var base := int(item.get("cost_rp", 0))
	var is_special := idx == _special_index(_vendor_index(vendor_id), day)
	return int(round(float(base) * (1.0 - DISCOUNT))) if is_special else base

static func get_offers(day: int, save: Dictionary = {}, vendor_filter: String = "") -> Array:
	var out: Array = []
	var purchases := _purchases_for_day(save, day)
	for vi in range(VENDORS.size()):
		var vendor: Dictionary = VENDORS[vi]
		var vendor_id := String(vendor["id"])
		if vendor_filter != "" and vendor_id != vendor_filter:
			continue
		var offers: Array = vendor.get("offers", [])
		var special_idx := _special_index(vi, day)
		for oi in range(offers.size()):
			var item_id := String(offers[oi])
			if not Progression.SUPPLY_SHOP_ITEMS.has(item_id):
				continue
			var item: Dictionary = Progression.SUPPLY_SHOP_ITEMS[item_id]
			var base := int(item.get("cost_rp", 0))
			var is_special := special_idx == oi
			var price := int(round(float(base) * (1.0 - DISCOUNT))) if is_special else base
			var bought := int(purchases.get(_key(vendor_id, item_id), 0))
			out.append({
				"vendor_id": vendor_id,
				"vendor_index": vi,
				"item_id": item_id,
				"label_id": String(item.get("label_id", item_id)),
				"label_en": String(item.get("label_en", item_id)),
				"desc_id": String(item.get("desc_id", "")),
				"desc_en": String(item.get("desc_en", "")),
				"base_price_rp": base,
				"price_rp": price,
				"is_special": is_special,
				"discount_pct": int(round(DISCOUNT * 100.0)) if is_special else 0,
				"stock": STOCK_PER_ITEM,
				"bought": bought,
				"stock_left": maxi(0, STOCK_PER_ITEM - bought),
				"energy_gain": int(item.get("energy_gain", 0)),
				"mood_gain": int(item.get("mood_gain", 0)),
			})
	return out

static func buy_offer(save: Dictionary, vendor_id: String, item_id: String) -> Dictionary:
	var vi := _vendor_index(vendor_id)
	if vi < 0:
		return {"ok": false, "reason": "unknown_vendor", "save": save}
	var vendor: Dictionary = VENDORS[vi]
	var offers: Array = vendor.get("offers", [])
	if not offers.has(item_id) or not Progression.SUPPLY_SHOP_ITEMS.has(item_id):
		return {"ok": false, "reason": "unknown_item", "save": save}
	var day := maxi(1, int(save.get("day", 1)))
	var purchases := _purchases_for_day(save, day)
	var key := _key(vendor_id, item_id)
	var bought := int(purchases.get(key, 0))
	if bought >= STOCK_PER_ITEM:
		return {"ok": false, "reason": "sold_out", "save": save}
	var price := price_for(vendor_id, item_id, day)
	var balance := int(save.get("balance_rp", 0))
	if balance < price or price <= 0:
		return {"ok": false, "reason": "insufficient_funds", "save": save}
	var item: Dictionary = Progression.SUPPLY_SHOP_ITEMS[item_id]
	var energy_before := int(save.get("energy", 100))
	var mood_before := int(save.get("mood", 65))
	var max_energy := Progression.get_max_energy(save)
	var nxt := save.duplicate(true)
	nxt["balance_rp"] = balance - price
	nxt["market_day"] = day
	purchases[key] = bought + 1
	nxt["market_purchases"] = purchases
	nxt["energy"] = clampi(energy_before + int(item.get("energy_gain", 0)), 0, max_energy)
	nxt["mood"] = clampi(mood_before + int(item.get("mood_gain", 0)), 0, 100)
	return {
		"ok": true,
		"save": nxt,
		"item_id": item_id,
		"vendor_id": vendor_id,
		"price_rp": price,
		"stock_left": maxi(0, STOCK_PER_ITEM - bought - 1),
		"energy_before": energy_before,
		"energy_after": int(nxt["energy"]),
		"mood_before": mood_before,
		"mood_after": int(nxt["mood"]),
	}
