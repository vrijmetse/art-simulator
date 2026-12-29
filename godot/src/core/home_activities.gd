class_name ArtHomeActivities
extends RefCounted

# Original daily practice tasks for ART Simulator. Each activity is a short
# tactile exercise tied to one of the four domestic skills. Eight input styles
# sit alongside the shift's rhythm/scrub/align chore loops.
const ACTIVITIES := {
	"dust_target": {
		"id": "dust_target",
		"skill": "sweeping",
		"mechanic": "target",
		"title_id": "Buru Debu di Sudut Ruang",
		"title_en": "Dust Hunt in the Corners",
		"desc_id": "Mata yang teliti menemukan debu sebelum sapu menyentuhnya.",
		"desc_en": "A careful eye spots dust before the broom ever reaches it.",
		"rounds": 3,
		"items_id": ["Kolong meja", "Sudut lemari", "Balik pintu", "Pinggir rak", "Bawah kursi", "Sela karpet"],
		"items_en": ["Under the table", "Corner cupboard", "Behind the door", "Shelf edge", "Under the chair", "Between rug folds"],
		"reward_skill_xp": 8,
		"reward_mood": 3,
	},
	"fold_sequence": {
		"id": "fold_sequence",
		"skill": "tidiness",
		"mechanic": "sequence",
		"title_id": "Urutan Lipat Kemeja",
		"title_en": "The Shirt Folding Order",
		"desc_id": "Lipatan rapi selalu dimulai dari langkah yang benar.",
		"desc_en": "A crisp fold always starts with the right first step.",
		"rounds": [
			{
				"steps_id": ["Kancingkan kemeja", "Lipat lengan kiri", "Lipat lengan kanan", "Lipat sisi kiri", "Lipat dua"],
				"steps_en": ["Button the shirt", "Fold left sleeve", "Fold right sleeve", "Fold left side", "Fold in half"],
			},
			{
				"steps_id": ["Rapikan kerah", "Balik bagian dalam", "Lipat lengan", "Lipat sisi kanan", "Lipat dua"],
				"steps_en": ["Smooth the collar", "Turn inside out", "Fold the sleeve", "Fold right side", "Fold in half"],
			},
		],
		"reward_skill_xp": 9,
		"reward_mood": 4,
	},
	"bed_hold": {
		"id": "bed_hold",
		"skill": "tidiness",
		"mechanic": "hold",
		"title_id": "Tarik Seprai Sampai Rata",
		"title_en": "Smooth the Sheet Tight",
		"desc_id": "Tarik perlahan, tahan, lalu lepas tepat saat seprai kencang.",
		"desc_en": "Pull slowly, hold, then release exactly when the sheet is taut.",
		"rounds": 2,
		"reward_skill_xp": 8,
		"reward_mood": 4,
	},
	"table_count": {
		"id": "table_count",
		"skill": "tidiness",
		"mechanic": "count",
		"title_id": "Meja Makan untuk Enam",
		"title_en": "Setting the Table for Six",
		"desc_id": "Satu piring untuk setiap orang, tidak kurang dan tidak lebih.",
		"desc_en": "One plate for every person, no fewer and no more.",
		"target": 6,
		"unit_id": "piring",
		"unit_en": "plates",
		"reward_skill_xp": 7,
		"reward_mood": 3,
	},
	"guest_sequence": {
		"id": "guest_sequence",
		"skill": "tidiness",
		"mechanic": "sequence",
		"title_id": "Sambut Tamu dengan Rapi",
		"title_en": "Welcoming a Guest Warmly",
		"desc_id": "Keramahan yang hangat juga punya urutan yang membuat tamu nyaman.",
		"desc_en": "Warm hospitality has an order that puts a guest at ease.",
		"rounds": [
			{
				"steps_id": ["Buka pintu", "Ucapkan salam", "Persilakan masuk", "Tawarkan minuman", "Temani sampai duduk"],
				"steps_en": ["Open the door", "Give a greeting", "Invite them in", "Offer a drink", "Walk them to a seat"],
				"scene": "door",
			},
			{
				"steps_id": ["Dengarkan sapaan", "Ambil tas belanjaan", "Letakkan di meja", "Tawarkan tempat duduk"],
				"steps_en": ["Listen to their greeting", "Take the shopping bag", "Set it on the table", "Offer them a seat"],
				"scene": "door_bag",
			},
		],
		"reward_skill_xp": 8,
		"reward_mood": 4,
	},
	"sock_match": {
		"id": "sock_match",
		"skill": "laundry",
		"mechanic": "match",
		"title_id": "Cocokkan Pasangan Kaus Kaki",
		"title_en": "Match the Sock Pairs",
		"desc_id": "Tumpukan cucian kering menyimpan pasangan yang menunggu ditemukan.",
		"desc_en": "The dry laundry pile hides pairs waiting to be found.",
		"pairs_id": ["Kaus kaki garis", "Kaus kaki polos", "Kaus kaki olahraga", "Kaus kaki wol"],
		"pairs_en": ["Striped sock", "Plain sock", "Sports sock", "Wool sock"],
		"reward_skill_xp": 8,
		"reward_mood": 3,
	},
	"laundry_sort": {
		"id": "laundry_sort",
		"skill": "laundry",
		"mechanic": "sort",
		"title_id": "Pisahkan Cucian Putih & Warna",
		"title_en": "Sort Whites from Colors",
		"desc_id": "Warna yang tercampur bisa luntur. Pisahkan sebelum mesin berputar.",
		"desc_en": "Mixed colors can bleed. Sort before the machine starts.",
		"rounds": [
			{"item_id": "Kemeja putih", "item_en": "White shirt", "options_id": ["Putih", "Warna"], "options_en": ["Whites", "Colors"], "answer": 0},
			{"item_id": "Kaos merah", "item_en": "Red T-shirt", "options_id": ["Putih", "Warna"], "options_en": ["Whites", "Colors"], "answer": 1},
			{"item_id": "Lap putih", "item_en": "White cloth", "options_id": ["Putih", "Warna"], "options_en": ["Whites", "Colors"], "answer": 0},
			{"item_id": "Celana biru", "item_en": "Blue trousers", "options_id": ["Putih", "Warna"], "options_en": ["Whites", "Colors"], "answer": 1},
			{"item_id": "Handuk krem", "item_en": "Cream towel", "options_id": ["Putih", "Warna"], "options_en": ["Whites", "Colors"], "answer": 0},
		],
		"reward_skill_xp": 9,
		"reward_mood": 4,
	},
	"stain_pick": {
		"id": "stain_pick",
		"skill": "laundry",
		"mechanic": "pick",
		"title_id": "Pilih Obat Noda yang Tepat",
		"title_en": "Pick the Right Stain Treatment",
		"desc_id": "Setiap noda punya perlakuan berbeda agar kain tidak rusak.",
		"desc_en": "Each stain needs its own treatment so the fabric survives.",
		"rounds": [
			{
				"question_id": "Noda minyak di kerah kemeja putih. Apa langkah paling aman?",
				"question_en": "An oil stain on a white shirt collar. What is the safest first step?",
				"stain": "oil",
				"options_id": ["Air panas saja", "Sabun cuci piring & air hangat", "Pemutih klorin langsung"],
				"options_en": ["Hot water only", "Dish soap & warm water", "Chlorine bleach directly"],
				"answer": 1,
			},
			{
				"question_id": "Noda darah segar di kain putih. Rendaman apa yang dianjurkan?",
				"question_en": "Fresh blood on white fabric. Which soak is recommended?",
				"stain": "blood",
				"options_id": ["Air dingin & sabun", "Air mendidih", "Disetrika dulu"],
				"options_en": ["Cold water & soap", "Boiling water", "Iron it first"],
				"answer": 0,
			},
			{
				"question_id": "Noda tinta di ujung lengan. Bagaimana menanganinya?",
				"question_en": "An ink stain on a sleeve. How should you treat it?",
				"stain": "ink",
				"options_id": ["Gosok alkohol lembut lalu cuci", "Rendam air panas semalaman", "Kucek dengan batu"],
				"options_en": ["Dab alcohol gently, then wash", "Soak in hot water overnight", "Scrub with a stone"],
				"answer": 0,
			},
		],
		"reward_skill_xp": 10,
		"reward_mood": 4,
	},
	"iron_hold": {
		"id": "iron_hold",
		"skill": "laundry",
		"mechanic": "hold",
		"title_id": "Setrika Uap Sampai Licin",
		"title_en": "Steam Until Smooth",
		"desc_id": "Tahan uap secukupnya agar serat kain terbuka, lalu angkat.",
		"desc_en": "Hold the steam just long enough to relax the fibers, then lift.",
		"rounds": 2,
		"reward_skill_xp": 8,
		"reward_mood": 4,
	},
	"rice_count": {
		"id": "rice_count",
		"skill": "cooking",
		"mechanic": "count",
		"title_id": "Takaran Beras Keluarga",
		"title_en": "Measuring the Family's Rice",
		"desc_id": "Takaran yang pas membuat nasi tidak lembek dan tidak keras.",
		"desc_en": "The right measure keeps rice from turning mushy or hard.",
		"target": 4,
		"unit_id": "cangkir",
		"unit_en": "cups",
		"reward_skill_xp": 7,
		"reward_mood": 3,
	},
	"tea_stop": {
		"id": "tea_stop",
		"skill": "cooking",
		"mechanic": "stop",
		"title_id": "Seduh Teh di Waktu Pas",
		"title_en": "Steep the Tea at the Right Moment",
		"desc_id": "Teh yang diseduh terlalu lama jadi pahit. Hentikan di waktu yang tepat.",
		"desc_en": "Tea left too long turns bitter. Stop at the right moment.",
		"rounds": 2,
		"reward_skill_xp": 8,
		"reward_mood": 3,
	},
	"spice_pick": {
		"id": "spice_pick",
		"skill": "cooking",
		"mechanic": "pick",
		"title_id": "Kenali Bumbu dari Aromanya",
		"title_en": "Know the Spices by Aroma",
		"desc_id": "Dapur yang wangi selalu bercerita tentang bumbu yang dipakai.",
		"desc_en": "A fragrant kitchen always tells you which spice is at work.",
		"rounds": [
			{
				"question_id": "Bumbu apa yang memberi warna kuning alami pada nasi kuning?",
				"question_en": "Which spice gives nasi kuning its natural yellow color?",
				"options_id": ["Kunyit", "Merica", "Kayu manis"],
				"options_en": ["Turmeric", "Pepper", "Cinnamon"],
				"answer": 0,
			},
			{
				"question_id": "Aroma manis dan hangat ini paling sering dipakai untuk wedang apa?",
				"question_en": "Which warm, sweet-smelling spice most often goes into wedang?",
				"options_id": ["Kayu manis", "Kemiri", "Terasi"],
				"options_en": ["Cinnamon", "Candlenut", "Shrimp paste"],
				"answer": 0,
			},
			{
				"question_id": "Bumbu apa yang membantu mengurangi bau amis ikan?",
				"question_en": "Which seasoning helps tame the fishy smell of fish?",
				"options_id": ["Jahe & jeruk nipis", "Kayu manis", "Pala"],
				"options_en": ["Ginger & lime", "Cinnamon", "Nutmeg"],
				"answer": 0,
			},
		],
		"reward_skill_xp": 9,
		"reward_mood": 4,
	},
	"fridge_sort": {
		"id": "fridge_sort",
		"skill": "cooking",
		"mechanic": "sort",
		"title_id": "Pilah Isi Kulkas",
		"title_en": "Sort the Fridge",
		"desc_id": "Makanan segar dan sisa yang sudah tidak layak tidak boleh bercampur.",
		"desc_en": "Fresh food and leftovers past their prime should never mix.",
		"rounds": [
			{"item_id": "Ayam mentah dingin", "item_en": "Chilled raw chicken", "options_id": ["Simpan", "Buang"], "options_en": ["Keep", "Discard"], "answer": 0},
			{"item_id": "Sayur layu berlendir", "item_en": "Slimy wilted greens", "options_id": ["Simpan", "Buang"], "options_en": ["Keep", "Discard"], "answer": 1},
			{"item_id": "Sisa nasi 4 hari", "item_en": "Four-day-old rice", "options_id": ["Simpan", "Buang"], "options_en": ["Keep", "Discard"], "answer": 1},
			{"item_id": "Telur retak", "item_en": "Cracked egg", "options_id": ["Simpan", "Buang"], "options_en": ["Keep", "Discard"], "answer": 1},
			{"item_id": "Wortel keras", "item_en": "Firm carrot", "options_id": ["Simpan", "Buang"], "options_en": ["Keep", "Discard"], "answer": 0},
		],
		"reward_skill_xp": 9,
		"reward_mood": 4,
	},
	"kitchen_sequence": {
		"id": "kitchen_sequence",
		"skill": "cooking",
		"mechanic": "sequence",
		"title_id": "Urutan Memasak Nasi Goreng",
		"title_en": "Nasi Goreng in the Right Order",
		"desc_id": "Wajan panas dan api sedang membuat setiap langkah terasa tepat.",
		"desc_en": "A hot wok and steady flame make every step feel just right.",
		"rounds": [
			{
				"steps_id": ["Panaskan minyak", "Tumis bumbu", "Masukkan nasi", "Aduk rata", "Sajikan"],
				"steps_en": ["Heat the oil", "Fry the spices", "Add the rice", "Stir evenly", "Serve"],
				"scene": "wok",
			},
			{
				"steps_id": ["Rebus air", "Masukkan mi", "Tiriskan", "Campur bumbu"],
				"steps_en": ["Boil the water", "Add the noodles", "Drain", "Toss with seasoning"],
				"scene": "pot",
			},
		],
		"reward_skill_xp": 10,
		"reward_mood": 5,
	},
}

const MECHANIC_INFO := {
	"target": {
		"label_id": "Cari Sasaran",
		"label_en": "Find the Target",
		"hint_id": "Ketuk debu yang bersinar sebelum sasarannya berpindah.",
		"hint_en": "Tap the glowing dust before the target moves.",
	},
	"sequence": {
		"label_id": "Urutan",
		"label_en": "Sequence",
		"hint_id": "Tekan langkah-langkah sesuai urutan yang benar.",
		"hint_en": "Tap the steps in the correct order.",
	},
	"sort": {
		"label_id": "Pilah",
		"label_en": "Sort",
		"hint_id": "Pilih kelompok yang tepat untuk setiap benda.",
		"hint_en": "Choose the right group for each item.",
	},
	"count": {
		"label_id": "Hitung",
		"label_en": "Count",
		"hint_id": "Ketuk piring atau cangkir untuk mengatur jumlah, lalu konfirmasi.",
		"hint_en": "Tap the plates or cups to set the amount, then confirm.",
	},
	"stop": {
		"label_id": "Waktu Tepat",
		"label_en": "Perfect Timing",
		"hint_id": "Tekan HENTIKAN saat penanda berada di zona hijau.",
		"hint_en": "Press STOP when the marker enters the green zone.",
	},
	"hold": {
		"label_id": "Tahan & Lepas",
		"label_en": "Hold & Release",
		"hint_id": "Tahan tombol, lalu lepas saat isi bar berada di zona hijau.",
		"hint_en": "Hold the button, then release when the fill reaches the green zone.",
	},
	"pick": {
		"label_id": "Pilih Jawaban",
		"label_en": "Best Answer",
		"hint_id": "Pilih jawaban yang paling tepat.",
		"hint_en": "Choose the best answer.",
	},
	"match": {
		"label_id": "Cari Pasangan",
		"label_en": "Memory Match",
		"hint_id": "Buka dua kartu untuk mencari pasangan yang sama.",
		"hint_en": "Turn over two cards to find a matching pair.",
	},
}

static func get_activity(activity_id: String) -> Dictionary:
	return ACTIVITIES.get(activity_id, {})

static func get_mechanic_info(mechanic: String, locale: String = "id") -> Dictionary:
	var info: Dictionary = MECHANIC_INFO.get(mechanic, {})
	if info.is_empty():
		return {}
	return {
		"label": String(info["label_en"] if locale == "en" else info["label_id"]),
		"hint": String(info["hint_en"] if locale == "en" else info["hint_id"]),
	}

static func get_completed_today(save: Dictionary, today_str: String) -> Array:
	var log_raw: Variant = save.get("practice_log", {})
	if typeof(log_raw) != TYPE_DICTIONARY:
		return []
	var log_d: Dictionary = log_raw
	if String(log_d.get("date", "")) != today_str.left(10):
		return []
	var ids: Array = log_d.get("ids", [])
	return ids.duplicate()

static func record_result(save: Dictionary, activity_id: String, success: bool, today_str: String) -> Dictionary:
	if not ACTIVITIES.has(activity_id):
		return {"ok": false, "reason": "unknown_activity", "rewarded": false, "save": save}
	if not success:
		return {"ok": true, "reason": "", "rewarded": false, "save": save.duplicate(true)}
	var date_key := today_str.left(10)
	var log_d: Dictionary = save.get("practice_log", {}) if typeof(save.get("practice_log", {})) == TYPE_DICTIONARY else {}
	var ids: Array = log_d.get("ids", []).duplicate() if log_d.get("date", "") == date_key and typeof(log_d.get("ids", [])) == TYPE_ARRAY else []
	if activity_id in ids:
		return {"ok": false, "reason": "already_done_today", "rewarded": false, "save": save}
	ids.append(activity_id)

	var act: Dictionary = ACTIVITIES[activity_id]
	var nxt := save.duplicate(true)
	var skill_map: Dictionary = nxt.get("skill_xp", {}).duplicate()
	var skill := String(act["skill"])
	var old_skill_xp := int(skill_map.get(skill, 0))
	var gained_xp := int(act.get("reward_skill_xp", 0))
	skill_map[skill] = old_skill_xp + gained_xp
	nxt["skill_xp"] = skill_map
	nxt["mood"] = clampi(int(nxt.get("mood", 65)) + int(act.get("reward_mood", 0)), 0, 100)
	nxt["practice_log"] = {"date": date_key, "ids": ids}
	return {
		"ok": true,
		"reason": "",
		"rewarded": true,
		"activity_id": activity_id,
		"skill": skill,
		"old_skill_xp": old_skill_xp,
		"new_skill_xp": old_skill_xp + gained_xp,
		"reward_skill_xp": gained_xp,
		"reward_mood": int(act.get("reward_mood", 0)),
		"save": nxt,
	}

static func sequence_answer_ok(activity_id: String, round_index: int, order: Array) -> bool:
	var act := get_activity(activity_id)
	if String(act.get("mechanic", "")) != "sequence":
		return false
	var rounds: Array = act.get("rounds", [])
	if round_index < 0 or round_index >= rounds.size():
		return false
	var steps: Array = rounds[round_index].get("steps_id", [])
	if order.size() != steps.size():
		return false
	for i in range(steps.size()):
		if String(order[i]) != String(steps[i]):
			return false
	return true

static func round_answer_ok(activity_id: String, round_index: int, answer: int) -> bool:
	var act := get_activity(activity_id)
	var mechanic := String(act.get("mechanic", ""))
	if mechanic != "sort" and mechanic != "pick":
		return false
	var rounds: Array = act.get("rounds", [])
	if round_index < 0 or round_index >= rounds.size():
		return false
	return answer == int(rounds[round_index].get("answer", -1))
