class_name ArtWishlistStory
extends RefCounted

const CareerTiers := preload("res://src/core/career_tiers.gd")
const I18n := preload("res://src/core/i18n.gd")
const Neighborhood := preload("res://src/core/neighborhood.gd")

const WISHLIST_ITEMS := {
	"kirim_kampung": {
		"id": "kirim_kampung",
		"cost_rp": 150000,
		"xp_bonus": 60,
		"mood_bonus": 5,
		"label_id": "Kirim Uang ke Kampung",
		"label_en": "Send Money Home",
		"desc_id": "Bantu orang tua di kampung halaman.",
		"desc_en": "Support family back home.",
	},
	"hp_baru": {
		"id": "hp_baru",
		"cost_rp": 450000,
		"xp_bonus": 120,
		"mood_bonus": 8,
		"label_id": "HP Baru Layar Jernih",
		"label_en": "New Smartphone",
		"desc_id": "Video call keluarga makin lancar.",
		"desc_en": "Clearer video calls with family.",
	},
	"tabung_kontrakan": {
		"id": "tabung_kontrakan",
		"cost_rp": 1200000,
		"xp_bonus": 250,
		"mood_bonus": 12,
		"label_id": "Tabungan Kontrakan Sendiri",
		"label_en": "Own Rental Deposit",
		"desc_id": "Punya tempat tinggal yang lebih lega.",
		"desc_en": "Save up for a spacious place.",
	},
	"motor_matic": {
		"id": "motor_matic",
		"cost_rp": 3500000,
		"xp_bonus": 500,
		"mood_bonus": 18,
		"label_id": "Motor Matic Sendiri",
		"label_en": "Own Scooter",
		"desc_id": "Pulang-pergi kerja tanpa kehujanan.",
		"desc_en": "Commute easily without waiting.",
	},
}

const STORY_CHAPTERS := {
	"kamar_kos": {
		"id": "ch_kamar_kos",
		"tier_id": "kamar_kos",
		"title_id": "Bab 1: Merantau di Kamar Kos",
		"title_en": "Chapter 1: Starting in a Kos Room",
		"body_id": "Hari pertamamu sebagai ART di kota besar. Dari kamar kos sederhana ini, setiap sapuan dan kerja keras adalah langkah menuju impianmu.",
		"body_en": "Your first day as a domestic worker in the city. From this modest kos room, every chore brings you closer to your dreams.",
	},
	"kampung": {
		"id": "ch_kampung",
		"tier_id": "kampung",
		"title_id": "Bab 3: Dipercaya di Gang Kampung",
		"title_en": "Chapter 3: Trusted in Gang Kampung",
		"body_id": "Kerja kerasmu mulai dikenal warga gang. Kini kamu dipercaya membantu rumah keluarga Pak Agus di lingkungan kampung yang ramah.",
		"body_en": "Your reliability is getting noticed. You are now trusted to care for Pak Agus's home in the friendly kampung.",
	},
	"perumahan_36": {
		"id": "ch_perumahan_36",
		"tier_id": "perumahan_36",
		"title_id": "Bab 5: Hangatnya Perumahan Tipe 36",
		"title_en": "Chapter 5: Warmth of Tipe 36 Housing",
		"body_id": "Masuk ke komplek perumahan rapi dengan dapur ramai dan cucian harian. Kecekatanmu membuat keluarga Ibu Sari nyaman.",
		"body_en": "Moving up to a neat residential street with a busy kitchen and laundry. Your skill keeps Ibu Sari's household running smoothly.",
	},
	"perumahan_45": {
		"id": "ch_perumahan_45",
		"tier_id": "perumahan_45",
		"title_id": "Bab 7: Menginap di Rumah Tipe 45",
		"title_en": "Chapter 7: Live-In at Tipe 45 Home",
		"body_id": "Kini kamu mendapat kamar ART sendiri bebas biaya sewa kos! Standar kerja lebih tinggi dengan gaji jauh lebih besar.",
		"body_en": "You now have your own live-in ART room with zero kos rent! Higher expectations come with much higher pay.",
	},
	"cluster_elite": {
		"id": "ch_cluster_elite",
		"tier_id": "cluster_elite",
		"title_id": "Bab 9: Puncak Karier di Cluster Elite",
		"title_en": "Chapter 9: Peak Career at Cluster Elite",
		"body_id": "Dari kamar kos sederhana hingga rumah mewah Cluster Elite—semua berkat ketekunanmu. Kamu resmi menjadi ART profesional terbaik!",
		"body_en": "From a simple kos room to an Elite Cluster mansion—all thanks to your dedication. You are now a top-tier professional!",
	},
}

const STORY_CHAPTERS_PART2 := {
	"kamar_kos": {
		"id": "ch_kamar_kos_2",
		"tier_id": "kamar_kos",
		"title_id": "Bab 2: Nasi Hangat untuk Dua Orang",
		"title_en": "Chapter 2: Warm Rice for Two",
		"body_id": "Malam pertama di kamar kos, Bu Melati menyisipkan sebungkus nasi hangat ke depan pintu. Sari memakan setengahnya dan menyimpan sisanya untuk bekal besok. Di telepon, adiknya bercerita tentang sekolah barunya; Sari tersenyum, yakin setiap tetes keringatnya berarti.",
		"body_en": "On her first night in the kos room, Bu Melati leaves a warm packet of rice by the door. Sari eats half and saves the rest for tomorrow's lunch. On the phone, her younger sibling talks about their new school; Sari smiles, certain every drop of sweat matters.",
	},
	"kampung": {
		"id": "ch_kampung_2",
		"tier_id": "kampung",
		"title_id": "Bab 4: Payung di Gang Sempit",
		"title_en": "Chapter 4: An Umbrella in the Narrow Alley",
		"body_id": "Hujan deras membuat gang kampung tergenang. Sari berbagi payung dengan Bu Tini yang baru pulang belanja, lalu membantu mengangkat tasnya sampai depan rumah. Sejak hari itu, warga gang tak lagi memandangnya sebagai orang baru; ia sudah punya tempat untuk pulang.",
		"body_en": "A sudden downpour floods the kampung alley. Sari shares her umbrella with Bu Tini, who is carrying groceries home, and helps her bring the bags to the door. From that day, the neighbors no longer see her as a newcomer; she has a place to come home to.",
	},
	"perumahan_36": {
		"id": "ch_perumahan_36_2",
		"tier_id": "perumahan_36",
		"title_id": "Bab 6: Dapur yang Tak Pernah Sepi",
		"title_en": "Chapter 6: The Kitchen That Is Never Quiet",
		"body_id": "Di rumah tipe 36, dapur selalu ramai oleh suara wajan dan tawa anak-anak. Sari belajar resep sambal keluarga dari majikannya, lalu menuliskan belanja dengan rapi agar sebagian gaji bisa disisihkan. Ia mulai paham: pekerjaan rumah tangga bukan sekadar membersihkan, tetapi merawat kehidupan.",
		"body_en": "In the type-36 house, the kitchen is always alive with sizzling pans and children's laughter. Sari learns the family's sambal recipe from her employer and writes the groceries down carefully so part of her pay can be saved. She begins to understand that housework is not only cleaning; it is caring for a life.",
	},
	"perumahan_45": {
		"id": "ch_perumahan_45_2",
		"tier_id": "perumahan_45",
		"title_id": "Bab 8: Kamar Kecil, Hati Besar",
		"title_en": "Chapter 8: A Small Room, a Big Heart",
		"body_id": "Malam di kamar ART yang kecil, Sari menempelkan foto keluarga di dinding dan merapikan seragam kerjanya. Bu Ratna memang keras soal standar, tetapi gajinya membuat Sari bisa menabung untuk kontrakan sendiri. Ia memandang langit-langit, lalu berbisik, \"Satu langkah lagi.\"",
		"body_en": "In the small ART room at night, Sari pins a family photo to the wall and smooths her work uniform. Bu Ratna is strict about standards, but the pay lets Sari save for a place of her own. She looks at the ceiling and whispers, \"One more step.\"",
	},
	"cluster_elite": {
		"id": "ch_cluster_elite_2",
		"tier_id": "cluster_elite",
		"title_id": "Bab 10: Lampu yang Menyala untuk Pulang",
		"title_en": "Chapter 10: A Light Left On for Home",
		"body_id": "Di rumah Keluarga Wijaya, lampu beranda selalu menyala saat Sari pulang. Ia mengingat malam pertama di kamar kos yang sempit, lalu tersenyum melihat kunci kamar ART-nya sendiri. Bukan sekadar naik kelas; ia telah menemukan cara merawat orang lain tanpa melupakan dirinya.",
		"body_en": "At the Wijaya family's home, the porch light is always on when Sari returns. She remembers her first night in the tiny kos room, then smiles at the key to her own ART room. This is not only a promotion; she has learned to care for others without forgetting herself.",
	},
}

const STORY_EPILOGUE := {
	"id": "ch_epilogue",
	"tier_id": "epilogue",
	"title_id": "Epilog: Kisah Sukses Sang ART Teladan",
	"title_en": "Epilogue: Story of a Model Homekeeper",
	"body_id": "Cluster Elite sudah dipercaya padamu dan semua Impian ART telah terwujud—uang kiriman kampung, HP baru, tabungan kontrakan, hingga motor sendiri! Perjalananmu dari kamar kos sederhana kini menjadi inspirasi seluruh lingkungan.",
	"body_en": "You mastered the Elite Cluster and achieved every ART Dream—supporting family back home, a new phone, rental savings, and your own scooter! Your journey from a humble kos room now inspires the entire neighborhood.",
}

const CHAPTER_CHOICES := {
	"ch_kamar_kos": [
		{
			"id": "ch1_call_home",
			"label_id": "Telepon adik dulu sebelum tidur",
			"label_en": "Call your sibling before bed",
			"xp": 0, "mood": 6,
			"outcome_id": "Suara adiknya yang riang membuat kamar kos terasa sedikit lebih hangat. Sari tidur dengan senyum.",
			"outcome_en": "Her younger sibling's cheerful voice makes the little kos room feel warmer. Sari falls asleep smiling.",
		},
		{
			"id": "ch1_save_energy",
			"label_id": "Simpan tenaga untuk shift besok",
			"label_en": "Save your strength for tomorrow's shift",
			"xp": 10, "mood": 0,
			"outcome_id": "Sari mencatat pengeluaran hari ini lalu meregangkan punggung. Besok ia ingin bekerja lebih cekatan.",
			"outcome_en": "Sari writes down today's expenses and stretches her back. Tomorrow she wants to work with a steadier hand.",
		},
	],
	"ch_kamar_kos_2": [
		{
			"id": "ch2_share_dewi",
			"label_id": "Bagikan nasi hangat ke Mbak Dewi",
			"label_en": "Share the warm rice with Mbak Dewi",
			"xp": 0, "mood": 5,
			"affinity_npc": "mbak_dewi", "affinity_delta": 4,
			"outcome_id": "Mbak Dewi tersenyum malu-malu dan menawarkan teh hangat. Malam itu mereka jadi lebih akrab.",
			"outcome_en": "Mbak Dewi smiles shyly and offers warm tea. That night, the two become closer.",
		},
		{
			"id": "ch2_keep_lunch",
			"label_id": "Simpan untuk bekal shift besok",
			"label_en": "Save it for tomorrow's shift lunch",
			"xp": 8, "mood": 0,
			"outcome_id": "Sari mengikat bungkusan rapi. Besok ia tak perlu membeli makan siang.",
			"outcome_en": "Sari ties the packet neatly. Tomorrow she will not need to buy lunch.",
		},
	],
	"ch_kampung": [
		{
			"id": "ch3_help_tini",
			"label_id": "Bantu Bu Tini angkat belanjaan",
			"label_en": "Help Bu Tini carry the groceries",
			"xp": 5, "mood": 4,
			"affinity_npc": "ibu_tini", "affinity_delta": 4,
			"outcome_id": "Bu Tini menawarkan sepotong tempe hangat sebagai terima kasih. Sari merasa diterima di gang itu.",
			"outcome_en": "Bu Tini offers a warm piece of tempeh as thanks. Sari feels accepted in the alley.",
		},
		{
			"id": "ch3_prepare_shift",
			"label_id": "Siapkan diri untuk shift berikutnya",
			"label_en": "Prepare for the next shift",
			"xp": 10, "mood": 0,
			"outcome_id": "Sari memeriksa seragam dan bekalnya. Ia datang lebih awal dan majikan menyukai ketelitiannya.",
			"outcome_en": "Sari checks her uniform and packed lunch. She arrives early, and her employer appreciates the care.",
		},
	],
	"ch_kampung_2": [
		{
			"id": "ch4_walk_tini",
			"label_id": "Antar Bu Tini sampai depan rumah",
			"label_en": "Walk Bu Tini to her door",
			"xp": 0, "mood": 6,
			"affinity_npc": "ibu_tini", "affinity_delta": 3,
			"outcome_id": "Setelah payung terlipat, Bu Tini bercerita tentang resep tempe keluarganya. Gang sempit itu terasa lapang.",
			"outcome_en": "Once the umbrella is folded, Bu Tini tells a story about her family's tempeh recipe. The narrow alley feels wider.",
		},
		{
			"id": "ch4_lend_umbrella",
			"label_id": "Pinjamkan payung lalu bergegas pulang",
			"label_en": "Lend her the umbrella and hurry home",
			"xp": 8, "mood": 2,
			"outcome_id": "Sari pulang dengan bahu basah, tetapi sempat menyelesaikan catatan belanja sebelum tidur.",
			"outcome_en": "Sari gets home with damp shoulders, but she still finishes her expense notes before bed.",
		},
	],
	"ch_perumahan_36": [
		{
			"id": "ch5_learn_recipe",
			"label_id": "Belajar resep sambal keluarga",
			"label_en": "Learn the family's sambal recipe",
			"xp": 12, "mood": 2,
			"outcome_id": "Sari mencatat takaran cabai, bawang, dan terasi di buku kecilnya. Dapurnya kini terasa lebih akrab.",
			"outcome_en": "Sari notes the amounts of chili, onion, and shrimp paste in a little book. The kitchen feels more familiar now.",
		},
		{
			"id": "ch5_save_budget",
			"label_id": "Tulis daftar belanja & sisihkan tabungan",
			"label_en": "Write the shopping list & set savings aside",
			"xp": 4, "mood": 5,
			"outcome_id": "Sari menyisihkan sebagian gaji di amplop bertuliskan 'kontrakan'. Angka itu masih kecil, tetapi nyata.",
			"outcome_en": "Sari sets part of her pay in an envelope marked 'rental'. The amount is small, but it is real.",
		},
	],
	"ch_perumahan_36_2": [
		{
			"id": "ch6_join_dinner",
			"label_id": "Ikut makan malam bersama keluarga",
			"label_en": "Join the family for dinner",
			"xp": 0, "mood": 6,
			"outcome_id": "Ibu Sari menyodorkan kursi. Untuk pertama kalinya Sari tidak makan sendirian di dapur.",
			"outcome_en": "Ibu Sari pulls out a chair. For the first time, Sari does not eat alone in the kitchen.",
		},
		{
			"id": "ch6_clean_first",
			"label_id": "Bersihkan dapur dulu, lalu makan sendiri",
			"label_en": "Finish the kitchen first, then eat alone",
			"xp": 10, "mood": 0,
			"outcome_id": "Dapur berkilau saat keluarga selesai makan. Sari menyantap nasinya dengan tenang, meski meja sudah kosong.",
			"outcome_en": "The kitchen gleams by the time the family finishes. Sari eats calmly, even though the table is already empty.",
		},
	],
	"ch_perumahan_45": [
		{
			"id": "ch7_accept_key",
			"label_id": "Terima kunci kamar dengan hangat",
			"label_en": "Accept the room key warmly",
			"xp": 0, "mood": 5,
			"outcome_id": "Kunci kecil itu terasa berat di genggaman. Sari menggantung foto keluarganya sebelum memulai shift.",
			"outcome_en": "The little key feels heavy in her hand. Sari hangs her family photo before starting the shift.",
		},
		{
			"id": "ch7_ask_schedule",
			"label_id": "Tanyakan jadwal & aturan rumah baik-baik",
			"label_en": "Ask about the schedule & house rules",
			"xp": 8, "mood": 2,
			"outcome_id": "Bu Ratna menjelaskan jadwal dengan rinci. Sari mencatatnya, lalu bekerja dengan lebih percaya diri.",
			"outcome_en": "Bu Ratna explains the schedule in detail. Sari writes it down and works with new confidence.",
		},
	],
	"ch_perumahan_45_2": [
		{
			"id": "ch8_save_room",
			"label_id": "Sisihkan gaji untuk kontrakan sendiri",
			"label_en": "Set aside pay for your own rental",
			"xp": 4, "mood": 5,
			"outcome_id": "Sari menempelkan foto rumah impian di dinding kamar. Setiap shift kini punya tujuan.",
			"outcome_en": "Sari pins a picture of her dream room to the wall. Every shift now has a purpose.",
		},
		{
			"id": "ch8_take_course",
			"label_id": "Ikuti kursus keterampilan ART",
			"label_en": "Take a housekeeping skills course",
			"xp": 12, "mood": 2,
			"outcome_id": "Sari belajar merapikan kain dan menyetel meja makan. Bu Ratna mengangkat alis kagum saat melihat hasilnya.",
			"outcome_en": "Sari learns to press cloth and set a table properly. Bu Ratna raises an eyebrow in surprise at the result.",
		},
	],
	"ch_cluster_elite": [
		{
			"id": "ch9_thank_wijaya",
			"label_id": "Berterima kasih pada keluarga Wijaya",
			"label_en": "Thank the Wijaya family",
			"xp": 0, "mood": 6,
			"outcome_id": "Ibu Citra tersenyum dan menjawab, 'Kami yang berterima kasih.' Lampu beranda malam itu terasa lebih hangat.",
			"outcome_en": "Ibu Citra smiles and answers, 'We are the ones who should thank you.' The porch light feels warmer that night.",
		},
		{
			"id": "ch9_keep_standard",
			"label_id": "Fokus menjaga standar kerja tinggi",
			"label_en": "Focus on keeping your high standards",
			"xp": 12, "mood": 2,
			"outcome_id": "Sari memeriksa daftar tugasnya dua kali. Keluarga Wijaya menghargai ketelitian yang tak berubah.",
			"outcome_en": "Sari checks her task list twice. The Wijaya family values a care that never slips.",
		},
	],
	"ch_cluster_elite_2": [
		{
			"id": "ch10_call_home",
			"label_id": "Telepon keluarga membawa kabar baik",
			"label_en": "Call home with the good news",
			"xp": 0, "mood": 6,
			"outcome_id": "Di ujung telepon, ibunya terdiam lalu menangis bahagia. Sari menyeka matanya sendiri, lalu tersenyum lebar.",
			"outcome_en": "On the other end of the line, her mother falls silent, then cries with joy. Sari wipes her own eyes and smiles widely.",
		},
		{
			"id": "ch10_plan_business",
			"label_id": "Tulis rencana usaha masa depan",
			"label_en": "Write a plan for your future business",
			"xp": 12, "mood": 2,
			"outcome_id": "Di halaman belakang buku catatannya, Sari menulis 'Toko Kelontong Sari'. Ia tersenyum, lalu menutup buku dengan mantap.",
			"outcome_en": "On the back page of her notebook, Sari writes 'Sari's Grocery Shop'. She smiles, then closes the book firmly.",
		},
	],
}

const CORE_WISHLIST_IDS := ["kirim_kampung", "hp_baru", "tabung_kontrakan", "motor_matic"]

const FUTURE_INVESTMENTS := {
	"invest_warung": {
		"id": "invest_warung",
		"cost_rp": 2500000,
		"daily_income_rp": 25000,
		"label_id": "Modal Warung Kelontong",
		"label_en": "Own Neighborhood Warung",
		"desc_id": "Buka warung sembako kampung — hasil pasif +Rp 25.000/hari saat tidur.",
		"desc_en": "Open a neighborhood shop — earns +Rp 25.000/day passive income on rest.",
	},
	"invest_kos_juragan": {
		"id": "invest_kos_juragan",
		"cost_rp": 5000000,
		"daily_income_rp": 50000,
		"label_id": "Renovasi Rumah Kos Juragan",
		"label_en": "Own Boarding House (Juragan)",
		"desc_id": "Miliki kamar kos sendiri — hasil pasif +Rp 50.000/hari saat tidur!",
		"desc_en": "Own rental kos rooms — earns +Rp 50.000/day passive income on rest!",
	},
	"invest_kebun": {
		"id": "invest_kebun",
		"cost_rp": 4000000,
		"daily_income_rp": 35000,
		"label_id": "Kebun Sayur Rumahan",
		"label_en": "Home Vegetable Garden",
		"desc_id": "Kebun kecil di belakang rumah; hasil panennya menambah pemasukan harian.",
		"desc_en": "A small backyard garden; its harvest adds daily income.",
	},
	"invest_laundry": {
		"id": "invest_laundry",
		"cost_rp": 8000000,
		"daily_income_rp": 70000,
		"label_id": "Usaha Laundry Kampung",
		"label_en": "Neighborhood Laundry Business",
		"desc_id": "Mesin cuci dan setrika baru membuka peluang usaha warga.",
		"desc_en": "New washers and irons open a steady local business.",
	},
	"invest_katering": {
		"id": "invest_katering",
		"cost_rp": 12000000,
		"daily_income_rp": 100000,
		"label_id": "Katering Rumahan",
		"label_en": "Home Catering Kitchen",
		"desc_id": "Masakan rumahan yang laris untuk acara warga.",
		"desc_en": "Home-cooked meals in demand for neighborhood gatherings.",
	},
	"invest_koperasi": {
		"id": "invest_koperasi",
		"cost_rp": 20000000,
		"daily_income_rp": 165000,
		"label_id": "Koperasi Warga",
		"label_en": "Residents' Cooperative",
		"desc_id": "Modal koperasi untuk kebutuhan sehari-hari kampung.",
		"desc_en": "Community capital for the neighborhood's daily needs.",
	},
	"invest_kontrakan_art": {
		"id": "invest_kontrakan_art",
		"cost_rp": 35000000,
		"daily_income_rp": 280000,
		"label_id": "Kontrakan ART",
		"label_en": "ART Boarding Rooms",
		"desc_id": "Kamar sewa untuk pekerja rumah tangga baru di kota.",
		"desc_en": "Rental rooms for new domestic workers in the city.",
	},
}

static func is_epilogue_unlocked(save: Dictionary) -> bool:
	var xp := int(save.get("xp", 0))
	if not CareerTiers.can_access_tier("cluster_elite", xp):
		return false
	var unlocked: Array = save.get("unlocked_wishlist", [])
	for raw_id in CORE_WISHLIST_IDS:
		if not (String(raw_id) in unlocked):
			return false
	return true

static func get_passive_daily_income(save: Dictionary) -> int:
	var tot := 0
	for iid in save.get("unlocked_investments", []):
		var sid := String(iid)
		if FUTURE_INVESTMENTS.has(sid):
			tot += int(FUTURE_INVESTMENTS[sid]["daily_income_rp"])
	return tot

static func buy_investment(save: Dictionary, inv_id: String) -> Dictionary:
	if not FUTURE_INVESTMENTS.has(inv_id):
		return {"ok": false, "reason": "unknown_investment", "save": save}
	if not is_epilogue_unlocked(save):
		return {"ok": false, "reason": "epilogue_locked", "save": save}
	var owned: Array = save.get("unlocked_investments", []).duplicate()
	if inv_id in owned:
		return {"ok": false, "reason": "already_owned", "save": save}
	var item: Dictionary = FUTURE_INVESTMENTS[inv_id]
	var cost := int(item["cost_rp"])
	var bal := int(save.get("balance_rp", 0))
	if bal < cost:
		return {"ok": false, "reason": "insufficient_funds", "save": save}
	var nxt := save.duplicate(true)
	nxt["balance_rp"] = bal - cost
	owned.append(inv_id)
	nxt["unlocked_investments"] = owned
	nxt["mood"] = clampi(int(nxt.get("mood", 65)) + 15, 0, 100)
	return {"ok": true, "cost_rp": cost, "daily_income_rp": int(item["daily_income_rp"]), "save": nxt}

static func get_unseen_epilogue(save: Dictionary) -> Dictionary:
	if not is_epilogue_unlocked(save):
		return {}
	var seen: Array = save.get("seen_chapters", [])
	if String(STORY_EPILOGUE["id"]) in seen:
		return {}
	return STORY_EPILOGUE

static func get_all_story_chapters() -> Array:
	var out: Array = []
	for tid in STORY_CHAPTERS:
		out.append(STORY_CHAPTERS[tid])
	for tid in STORY_CHAPTERS_PART2:
		out.append(STORY_CHAPTERS_PART2[tid])
	return out

static func get_chapter_by_id(chapter_id: String) -> Dictionary:
	for ch in get_all_story_chapters():
		if String(ch.get("id", "")) == chapter_id:
			return ch
	if String(STORY_EPILOGUE.get("id", "")) == chapter_id:
		return STORY_EPILOGUE
	return {}

static func get_chapter_choices(chapter_id: String) -> Array:
	return CHAPTER_CHOICES.get(chapter_id, [])

static func resolve_chapter_choice(save: Dictionary, chapter_id: String, choice_idx: int) -> Dictionary:
	if get_chapter_by_id(chapter_id).is_empty():
		return {"ok": false, "reason": "unknown_chapter", "save": save}
	var choices: Array = get_chapter_choices(chapter_id)
	if choice_idx < 0 or choice_idx >= choices.size():
		return {"ok": false, "reason": "invalid_choice", "save": save}
	var chosen: Dictionary = save.get("chapter_choices", {})
	if chosen.has(chapter_id):
		return {"ok": false, "reason": "already_chosen", "save": save}
	var choice: Dictionary = choices[choice_idx]
	var nxt := save.duplicate(true)
	var reward_xp := int(choice.get("xp", 0))
	var reward_mood := int(choice.get("mood", 0))
	nxt["xp"] = int(nxt.get("xp", 0)) + reward_xp
	nxt["mood"] = clampi(int(nxt.get("mood", 65)) + reward_mood, 0, 100)
	var affinity_npc := String(choice.get("affinity_npc", ""))
	var affinity_delta := int(choice.get("affinity_delta", 0))
	if affinity_npc != "" and affinity_delta != 0:
		nxt = Neighborhood.add_affinity(nxt, affinity_npc, affinity_delta)
	var saved_choices: Dictionary = nxt.get("chapter_choices", {}).duplicate()
	saved_choices[chapter_id] = String(choice.get("id", ""))
	nxt["chapter_choices"] = saved_choices
	return {
		"ok": true,
		"save": nxt,
		"choice_id": String(choice.get("id", "")),
		"outcome_id": String(choice.get("outcome_id", "")),
		"outcome_en": String(choice.get("outcome_en", "")),
		"reward_xp": reward_xp,
		"reward_mood": reward_mood,
	}

static func get_storybook_entries(save: Dictionary, locale: String = "id") -> Array:
	var out: Array = []
	var xp := int(save.get("xp", 0))
	for t in CareerTiers.TIERS:
		var tid := String(t["id"])
		var unlocked := CareerTiers.can_access_tier(tid, xp)
		for source in [STORY_CHAPTERS, STORY_CHAPTERS_PART2]:
			var ch: Dictionary = source.get(tid, {})
			if ch.is_empty():
				continue
			out.append({
				"id": String(ch["id"]),
				"tier_id": tid,
				"unlocked": unlocked,
				"min_xp": int(t["min_xp"]),
				"title": String(ch["title_en"] if locale == "en" else ch["title_id"]),
				"body": String(ch["body_en"] if locale == "en" else ch["body_id"]),
				"chapter": ch,
			})
	out.append({
		"id": String(STORY_EPILOGUE["id"]),
		"tier_id": "epilogue",
		"unlocked": is_epilogue_unlocked(save),
		"min_xp": 1400,
		"title": String(STORY_EPILOGUE["title_en"] if locale == "en" else STORY_EPILOGUE["title_id"]),
		"body": String(STORY_EPILOGUE["body_en"] if locale == "en" else STORY_EPILOGUE["body_id"]),
		"chapter": STORY_EPILOGUE,
	})
	return out

static func buy_wishlist_item(save: Dictionary, item_id: String) -> Dictionary:
	if not WISHLIST_ITEMS.has(item_id):
		return {"ok": false, "reason": "unknown_item", "save": save}
	var unlocked: Array = save.get("unlocked_wishlist", [])
	if item_id in unlocked:
		return {"ok": false, "reason": "already_unlocked", "save": save}
	var item: Dictionary = WISHLIST_ITEMS[item_id]
	var cost := int(item["cost_rp"])
	var bal := int(save.get("balance_rp", 0))
	if bal < cost:
		return {"ok": false, "reason": "insufficient_funds", "save": save}
	var nxt := save.duplicate(true)
	nxt["balance_rp"] = bal - cost
	nxt["xp"] = int(nxt.get("xp", 0)) + int(item["xp_bonus"])
	var nxt_unlocked: Array = nxt.get("unlocked_wishlist", []).duplicate()
	nxt_unlocked.append(item_id)
	nxt["unlocked_wishlist"] = nxt_unlocked
	return {"ok": true, "item": item, "save": nxt}

static func get_wishlist_mood_bonus(save: Dictionary) -> int:
	var bonus := 0
	var seen := {}
	var unlocked: Array = save.get("unlocked_wishlist", [])
	for raw_id in unlocked:
		var item_id := String(raw_id)
		if WISHLIST_ITEMS.has(item_id) and not seen.has(item_id):
			seen[item_id] = true
			bonus += int(WISHLIST_ITEMS[item_id].get("mood_bonus", 0))
	return bonus

static func get_unseen_chapter(save: Dictionary, tier_id: String = "") -> Dictionary:
	var tid := tier_id if not tier_id.is_empty() else String(save.get("active_tier_id", "kamar_kos"))
	if not STORY_CHAPTERS.has(tid):
		return {}
	var seen: Array = save.get("seen_chapters", [])
	for source in [STORY_CHAPTERS, STORY_CHAPTERS_PART2]:
		var ch: Dictionary = source.get(tid, {})
		if ch.is_empty():
			continue
		if not (String(ch["id"]) in seen):
			return ch
	return {}

static func mark_chapter_seen(save: Dictionary, chapter_id: String) -> Dictionary:
	var nxt := save.duplicate(true)
	var seen: Array = nxt.get("seen_chapters", []).duplicate()
	if not chapter_id.is_empty() and not (chapter_id in seen):
		seen.append(chapter_id)
	nxt["seen_chapters"] = seen
	return nxt

static func get_newly_unlocked_chapter_tier(prev_xp: int, new_xp: int, save: Dictionary) -> String:
	var found := ""
	for t in CareerTiers.TIERS:
		var tid := String(t["id"])
		if CareerTiers.can_access_tier(tid, new_xp) and not CareerTiers.can_access_tier(tid, prev_xp):
			if not get_unseen_chapter(save, tid).is_empty():
				found = tid
	return found

static func get_tutorial_hint(step: int, locale: String = "id", show_key_hint: bool = true) -> String:
	match step:
		0:
			return "Step 1/4: Step out of your room to the street." if locale == "en" else "Langkah 1/4: Keluar dari kamar kos menuju jalanan."
		1:
			return "Step 2/4: Greet a neighbor or enter Employer's House." if locale == "en" else "Langkah 2/4: Sapa tetangga atau masuk ke Rumah Majikan."
		2:
			if show_key_hint:
				return "Step 3/4: Complete a household task [E]." if locale == "en" else "Langkah 3/4: Kerjakan tugas rumah tangga [E]."
			return "Step 3/4: Walk to a green circle & tap action." if locale == "en" else "Langkah 3/4: Dekati lingkaran hijau & ketuk aksi."
		3:
			return "Step 4/4: Finish your shift when tasks are done." if locale == "en" else "Langkah 4/4: Selesaikan shift setelah tugas beres."
		_:
			return ""

static func advance_tutorial(save: Dictionary, target_step: int = -1) -> Dictionary:
	var nxt := save.duplicate(true)
	var cur := clampi(int(nxt.get("tutorial_step", 0)), 0, 4)
	if cur >= 4:
		nxt["tutorial_step"] = 4
		return nxt
	if target_step >= 0:
		nxt["tutorial_step"] = clampi(maxi(cur, target_step), 0, 4)
	else:
		nxt["tutorial_step"] = clampi(cur + 1, 0, 4)
	return nxt

const MILESTONE_QUOTES := {
	"kamar_kos": {
		"id": "\"Kamar kos boleh sempit, tapi mimpiku harus tetap luas.\"",
		"en": "\"My kos room may be small, but my dreams will always be big.\"",
	},
	"kampung": {
		"id": "\"Satu rumah percaya, satu gang ikut tersenyum ramah.\"",
		"en": "\"Earn one family's trust, and the whole kampung smiles with you.\"",
	},
	"perumahan_36": {
		"id": "\"Keringat hari ini adalah bekal kiriman kampung bulan depan.\"",
		"en": "\"Today's hard work pays for tomorrow's support back home.\"",
	},
	"perumahan_45": {
		"id": "\"Punya kamar sendiri tanpa sewa—napas terasa lebih lega.\"",
		"en": "\"A clean live-in room with zero rent—every step feels lighter.\"",
	},
	"cluster_elite": {
		"id": "\"Dari sapu ijuk di kosan hingga dipercaya menjaga Cluster Elite!\"",
		"en": "\"From a humble broom in a kos room to caring for Elite Cluster homes!\"",
	},
}

static func get_tier_milestone_quote(tier_id: String, locale: String = "id") -> String:
	var entry: Dictionary = MILESTONE_QUOTES.get(tier_id, MILESTONE_QUOTES["kamar_kos"])
	return String(entry.get("en" if locale == "en" else "id", ""))

static func get_remittance_goal_status(save: Dictionary, locale: String = "id") -> Dictionary:
	var item: Dictionary = WISHLIST_ITEMS["kirim_kampung"]
	var target_rp := int(item["cost_rp"])
	var unlocked: Array = save.get("unlocked_wishlist", [])
	var done_flag := "kirim_kampung" in unlocked
	var sent_rp := target_rp if done_flag else clampi(int(save.get("remittance_sent_rp", 0)), 0, target_rp)
	var deadline := maxi(1, int(save.get("remittance_deadline_day", 10)))
	var cur_day := maxi(1, int(save.get("day", 1)))
	var days_left := maxi(0, deadline - cur_day)
	var completed := done_flag or sent_rp >= target_rp
	return {
		"target_rp": target_rp,
		"sent_rp": sent_rp,
		"remaining_rp": maxi(0, target_rp - sent_rp),
		"deadline_day": deadline,
		"days_left": days_left,
		"completed": completed,
		"title": String(item["label_en"] if locale == "en" else item["label_id"]),
	}

static func send_remittance(save: Dictionary, amount_rp: int) -> Dictionary:
	if amount_rp <= 0:
		return {"ok": false, "reason": "invalid_amount", "save": save}
	var unlocked: Array = save.get("unlocked_wishlist", [])
	if "kirim_kampung" in unlocked:
		return {"ok": false, "reason": "already_completed", "save": save}
	var item: Dictionary = WISHLIST_ITEMS["kirim_kampung"]
	var target_rp := int(item["cost_rp"])
	var prev_sent := clampi(int(save.get("remittance_sent_rp", 0)), 0, target_rp)
	var needed := maxi(0, target_rp - prev_sent)
	if needed <= 0:
		return {"ok": false, "reason": "already_completed", "save": save}
	var bal := int(save.get("balance_rp", 0))
	if bal < amount_rp:
		return {"ok": false, "reason": "insufficient_funds", "save": save}
	var send_amt := mini(amount_rp, needed)
	var nxt := save.duplicate(true)
	nxt["balance_rp"] = bal - send_amt
	var new_sent := prev_sent + send_amt
	nxt["remittance_sent_rp"] = new_sent
	var goal_completed := new_sent >= target_rp
	if goal_completed:
		nxt["remittance_completed_day"] = maxi(1, int(save.get("day", 1)))
		var nxt_unlocked: Array = nxt.get("unlocked_wishlist", []).duplicate()
		if not ("kirim_kampung" in nxt_unlocked):
			nxt_unlocked.append("kirim_kampung")
			nxt["xp"] = int(nxt.get("xp", 0)) + int(item["xp_bonus"])
			nxt["mood"] = clampi(int(nxt.get("mood", 65)) + int(item["mood_bonus"]), 0, 100)
		nxt["unlocked_wishlist"] = nxt_unlocked
	return {"ok": true, "sent_rp": send_amt, "goal_completed": goal_completed, "save": nxt}

static func check_remittance_deadline(save: Dictionary) -> Dictionary:
	var st := get_remittance_goal_status(save, "id")
	if bool(st["completed"]):
		return {"penalty_applied": false, "save": save}
	var cur_day := maxi(1, int(save.get("day", 1)))
	var deadline := maxi(1, int(save.get("remittance_deadline_day", 10)))
	if cur_day > deadline and not bool(save.get("remittance_penalty_done", false)):
		var nxt := save.duplicate(true)
		nxt["remittance_penalty_done"] = true
		nxt["remittance_deadline_day"] = cur_day + 5
		nxt["mood"] = clampi(int(nxt.get("mood", 65)) - 15, 10, 100)
		return {"penalty_applied": true, "save": nxt}
	return {"penalty_applied": false, "save": save}

static func strip_honorific(raw_name: String) -> String:
	var s := raw_name.strip_edges()
	if s.is_empty():
		return ""
	var low := s.to_lower()
	for pref in ["mbak ", "mas ", "kak ", "ibu ", "bu ", "pak "]:
		if low.begins_with(pref):
			var rest := s.substr(pref.length()).strip_edges()
			return rest if not rest.is_empty() else s
	return s

static func get_intro_cutscene_beats(player_name: String, locale: String = "id") -> Array:
	var nm := "Mbak Sari" if player_name.strip_edges().is_empty() else player_name.strip_edges()
	var short_nm := strip_honorific(nm)
	if locale == "en":
		return [
			{
				"phone": true,
				"speaker_id": "ibu_kampung",
				"speaker": "Mom in the Village (on the phone)",
				"text": "%s, your little sister just passed school admission! We need Rp 150.000 before Day 10 for her uniform and registration." % nm,
			},
			{
				"phone": false,
				"speaker_id": "player",
				"speaker": nm,
				"text": "Don't worry, Mom! I'll work hard helping households here in the city and send the money through Bank Desaku on time.",
			},
			{
				"phone": false,
				"speaker_id": "ibu_melati",
				"speaker": "Ibu Melati (Kos Landlady)",
				"text": "Welcome to your kos room, %s! Check in on neighbors, finish household shifts, and pay your weekly rent every 7 days." % nm,
			},
		]
	return [
		{
			"phone": true,
			"speaker_id": "ibu_kampung",
			"speaker": "Ibu di Kampung (Telepon)",
			"text": "Nak %s, adikmu baru lulus masuk sekolah! Ibu butuh bantuan Rp 150.000 sebelum Hari ke-10 buat daftar ulang dan seragam." % short_nm,
		},
		{
			"phone": false,
			"speaker_id": "player",
			"speaker": nm,
			"text": "Tenang, Bu! Aku akan rajin kerja bantu rumah majikan di kota dan kirim uang lewat Bank Desaku sebelum batas waktunya.",
		},
		{
			"phone": false,
			"speaker_id": "ibu_melati",
			"speaker": "Ibu Melati (Ibu Kos)",
			"text": "Selamat datang di kamar kos, %s! Sapa tetangga di gang, selesaikan shift kerja, dan jaga semangatmu ya." % nm,
		},
	]

static func get_onboarding_guides(save: Dictionary, locale: String = "id") -> Array:
	var st := get_remittance_goal_status(save, locale)
	var bal := int(save.get("balance_rp", 0))
	var bal_s := I18n.format_balance(bal, locale)
	var sent_s := I18n.format_balance(int(st["sent_rp"]), locale)
	var tgt_s := I18n.format_balance(int(st["target_rp"]), locale)
	if locale == "en":
		return [
			{
				"id": "guide_bank",
				"step_label": "Guide 1 / 2",
				"title": "Send Remittance Goal via Bank Desaku",
				"card_header": "Bank Desaku · Savings Account",
				"card_balance": bal_s,
				"goal_title": "Village School Support (Deadline: Day %d)" % int(st["deadline_day"]),
				"goal_progress": "Sent %s of %s" % [sent_s, tgt_s],
				"body": "Work household shifts in the neighborhood to earn Rp, then open HP → Bank Desaku to send money home before Day 10!",
			},
			{
				"id": "guide_loop",
				"step_label": "Guide 2 / 2",
				"title": "Daily Rhythm, Upgrades & Supply Shop",
				"card_header": "ART Daily Routine",
				"card_balance": "Energy 100% · Mood Ready",
				"goal_title": "Higher Trust = Bigger Contract Pay",
				"goal_progress": "Unlock Kampungs, Tipe 36, Tipe 45 & Elite Cluster",
				"body": "Answer your employer's calls quickly, upgrade your kos room for bonus Energy, and sleep in bed when Energy runs low.",
			},
		]
	return [
		{
			"id": "guide_bank",
			"step_label": "Panduan 1 / 2",
			"title": "Target Kiriman Kampung via Bank Desaku",
			"card_header": "Bank Desaku · Tabungan ART",
			"card_balance": bal_s,
			"goal_title": "Biaya Sekolah Adik (Batas: Hari %d)" % int(st["deadline_day"]),
			"goal_progress": "Terkirim %s dari %s" % [sent_s, tgt_s],
			"body": "Kumpulkan gaji dari shift rumah majikan, lalu buka HP → Bank Desaku untuk kirim uang ke kampung sebelum Hari ke-10!",
		},
		{
			"id": "guide_loop",
			"step_label": "Panduan 2 / 2",
			"title": "Ritme Kerja, Upgrade Kamar & Belanja",
			"card_header": "Rutinitas Harian ART",
			"card_balance": "Energi 100% · Semangat Siap",
			"goal_title": "Kepercayaan Naik = Gaji Kontrak Lebih Besar",
			"goal_progress": "Buka Gang Kampung, Tipe 36, Tipe 45 & Cluster Elite",
			"body": "Jawab panggilan majikan tepat waktu, upgrade kamar kos agar Energi bertambah, dan tidur di kasur saat lelah.",
		},
	]
