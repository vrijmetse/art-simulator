class_name ArtNeighborQuests
extends RefCounted

const QUEST_ARCS := {
	"pak_rt": [
		{
			"id": "quest_rt_data",
			"stage": 1,
			"title_id": "Data Warga Kos Baru",
			"title_en": "New Boarder Registration",
			"prompt_id": "Pak RT Hendra menyapa ramah di depan gapura: \"Mbak Sari, tolong bantu catat data ktp anak-anak kos yang baru masuk ya?\"",
			"prompt_en": "RT Chief Hendra greets you warmly at the gate: 'Mbak Sari, could you help log the IDs of the newly arrived boarding students?'",
			"energy_cost": 5,
			"reward_xp": 20,
			"reward_mood": 8,
			"reward_rp": 0,
			"outcome_id": "Data warga tersusun rapi! Pak RT sangat senang: \"Terima kasih Mbak Sari, tertib administrasi RT kita.\"",
			"outcome_en": "Resident data neatly logged! RT Chief is pleased: 'Thank you Mbak Sari, our neighborhood records are in top shape.'",
		},
		{
			"id": "quest_rt_pos",
			"stage": 2,
			"title_id": "Rapikan Pos Ronda",
			"title_en": "Guard Post Cleanup",
			"prompt_id": "Pak RT: \"Mbak Sari, papan jadwal ronda dan tikar pos ronda kemarin kotor kena debu angin, sempat bantu bersihkan?\"",
			"prompt_en": "RT Chief: 'Mbak Sari, the guard post board and mats gathered dust from the windy gusts, have a moment to help tidy up?'",
			"energy_cost": 8,
			"reward_xp": 30,
			"reward_mood": 10,
			"reward_rp": 20000,
			"outcome_id": "Pos ronda bersih dan rapi! Pak RT memberi uang saku kas RT (+Rp 20.000).",
			"outcome_en": "Guard post is spotless! RT Chief hands you a small token from the community fund (+Rp 20.000).",
		},
		{
			"id": "quest_rt_kebersihan",
			"stage": 3,
			"title_id": "Koordinator Bersih Gang",
			"title_en": "Alley Clean Coordinator",
			"prompt_id": "Pak RT: \"Warga sepakat menunjuk Mbak Sari jadi koordinator kebersihan gang RT 04! Bersedia bimbing kerja bakti?\"",
			"prompt_en": "RT Chief: 'The community unanimously voted for you as the RT 04 alley cleanliness coordinator! Willing to lead the cleanup?'",
			"energy_cost": 10,
			"reward_xp": 50,
			"reward_mood": 15,
			"reward_rp": 35000,
			"outcome_id": "Seluruh gang bersih mengkilap! Warga kompak memuji integritas Mbak Sari sebagai Warga Teladan (+Rp 35.000)!",
			"outcome_en": "The entire alley is pristine! Neighbors praise Mbak Sari as an exemplary community member (+Rp 35.000)!",
		},
	],
	"ibu_melati": [
		{
			"id": "quest_melati_tanaman",
			"stage": 1,
			"title_id": "Siram Tanaman Hias",
			"title_en": "Water Porch Plants",
			"prompt_id": "Ibu Melati: \"Mbak Sari, bunga aglonema di teras kos agak layu karena panas terik, boleh tolong siramkan air?\"",
			"prompt_en": "Ibu Melati: 'Mbak Sari, the aglaonema pots on the porch are drooping from the heat, could you give them a gentle water?'",
			"energy_cost": 5,
			"reward_xp": 20,
			"reward_mood": 10,
			"reward_rp": 0,
			"outcome_id": "Daun-daun aglonema kembali segar berkilau! Ibu Melati tersenyum sejuk.",
			"outcome_en": "The leaves shine green and fresh again! Ibu Melati smiles serenely.",
		},
		{
			"id": "quest_melati_kunci",
			"stage": 2,
			"title_id": "Cek Gembok Gerbang",
			"title_en": "Check Gate Padlocks",
			"prompt_id": "Ibu Melati: \"Kemarin engsel gembok pagar depan agak seret. Mau bantu oleskan minyak pelumas biar lancar?\"",
			"prompt_en": "Ibu Melati: 'The front gate latch was sticking yesterday. Mind applying some lubricant to smooth it out?'",
			"energy_cost": 5,
			"reward_xp": 25,
			"reward_mood": 8,
			"reward_rp": 15000,
			"outcome_id": "Pagar membuka dan menutup mulus tanpa derit! Ibu Melati memberi uang saku (+Rp 15.000).",
			"outcome_en": "The gate opens and shuts smoothly without a squeak! Ibu Melati gives pocket money (+Rp 15.000).",
		},
		{
			"id": "quest_melati_syukuran",
			"stage": 3,
			"title_id": "Hidangan Syukuran Kos",
			"title_en": "Boarding House Feast",
			"prompt_id": "Ibu Melati: \"Alhamdulillah kosan kita penuh terus, saya mau bikin tumpeng syukuran. Bantu hias piring tumpeng ya?\"",
			"prompt_en": "Ibu Melati: 'Praise be, our boarding rooms are fully booked, let's make a celebration yellow rice dish together!'",
			"energy_cost": 10,
			"reward_xp": 40,
			"reward_mood": 20,
			"reward_rp": 30000,
			"outcome_id": "Tumpeng tersaji cantik dan lezat! Semua anak kos makan bersama dengan penuh tawa (+Rp 30.000)!",
			"outcome_en": "The yellow rice platter looks festive and delicious! Everyone dines happily together (+Rp 30.000)!",
		},
	],
	"bang_ojek": [
		{
			"id": "quest_ojek_helm",
			"stage": 1,
			"title_id": "Lap Pembersih Helm",
			"title_en": "Clean Passenger Helmet",
			"prompt_id": "Bang Jaka Ojek: \"Neng Sari, punya lap microfiber bersih? Helm penumpang agak kusam kena debu jalanan nih.\"",
			"prompt_en": "Bang Jaka: 'Neng Sari, got a clean cloth? Passenger helmet is dusty from highway dust.'",
			"energy_cost": 3,
			"reward_xp": 15,
			"reward_mood": 6,
			"reward_rp": 0,
			"outcome_id": "Kaca helm kinclong bersih! Bang Jaka: \"Mantap Neng, penumpang pasti nyaman naik ojek saya!\"",
			"outcome_en": "The visor is crystal clear! Bang Jaka: 'Awesome, passengers will love the clean ride!'",
		},
		{
			"id": "quest_ojek_paket",
			"stage": 2,
			"title_id": "Terima Titipan Paket",
			"title_en": "Receive Neighbor Parcel",
			"prompt_id": "Bang Jaka: \"Neng, ada paket titipan dari kurir untuk warga gang, saya mau lanjut narik, boleh titip di pos kos?\"",
			"prompt_en": "Bang Jaka: 'Got a parcel delivery for a neighbor, I need to dash for an order, can I leave it at your kos porch?'",
			"energy_cost": 5,
			"reward_xp": 25,
			"reward_mood": 8,
			"reward_rp": 15000,
			"outcome_id": "Paket aman tersimpan dan diserahkan ke pemiliknya saat pulang kerja (+Rp 15.000).",
			"outcome_en": "Parcel kept safe and handed to the owner upon arrival (+Rp 15.000).",
		},
		{
			"id": "quest_ojek_langganan",
			"stage": 3,
			"title_id": "Langganan Antar Shift",
			"title_en": "Shift Ride Partner",
			"prompt_id": "Bang Jaka: \"Neng Sari kalau berangkat kerja ke klaster elite biar saya antar rutin saja, tarif khusus tetangga!\"",
			"prompt_en": "Bang Jaka: 'Neng Sari, whenever you head out for shifts, let me give you regular rides with neighbor discount!'",
			"energy_cost": 5,
			"reward_xp": 35,
			"reward_mood": 15,
			"reward_rp": 25000,
			"outcome_id": "Perjalanan kerja kini jauh lebih santai dan tepat waktu (+Rp 25.000)! Hubungan bertetangga makin erat.",
			"outcome_en": "Work commutes are now breezy and punctual (+Rp 25.000)! Neighborly bond strengthened.",
		},
	],
	"pak_budi": [
		{
			"id": "quest_budi_batik",
			"stage": 1,
			"title_id": "Setrika Batik Darurat",
			"title_en": "Emergency Batik Iron",
			"prompt_id": "Pak Budi: \"Aduh Mbak Sari, 30 menit lagi ada rapat penting kelurahan tapi baju batik dinas saya kusut kena koper!\"",
			"prompt_en": "Pak Budi: 'Mbak Sari, council meeting starts in 30 minutes but my official batik is creased from travel!'",
			"energy_cost": 6,
			"reward_xp": 25,
			"reward_mood": 8,
			"reward_rp": 20000,
			"outcome_id": "Batik halus licin dalam 10 menit! Pak Budi kagum: \"Hebat Mbak Sari, rapat saya sukses berkat baju rapi ini! (+Rp 20.000)\"",
			"outcome_en": "Batik pressed crisp in 10 minutes! Pak Budi is amazed: 'My meeting went great thanks to this sharp look! (+Rp 20.000)'",
		},
		{
			"id": "quest_budi_kado",
			"stage": 2,
			"title_id": "Bungkus Kado Ultah",
			"title_en": "Wrap Birthday Gift",
			"prompt_id": "Pak Budi: \"Mbak Sari, tangan saya kaku kalau urusan lipat kertas kado. Boleh bantu bungkuskan hadiah ulang tahun istri?\"",
			"prompt_en": "Pak Budi: 'Mbak Sari, my fingers are all thumbs with gift wrapping. Mind helping wrap my wife's birthday gift?'",
			"energy_cost": 5,
			"reward_xp": 20,
			"reward_mood": 12,
			"reward_rp": 10000,
			"outcome_id": "Kado terbungkus rapi dengan pita cantik! Ibu Sari tersenyum bahagia (+Rp 10.000).",
			"outcome_en": "The gift is wrapped neatly with a festive ribbon! Ibu Sari is delighted (+Rp 10.000).",
		},
		{
			"id": "quest_budi_rekomendasi",
			"stage": 3,
			"title_id": "Rekomendasi Kerja Klaster",
			"title_en": "Cluster Recommendation",
			"prompt_id": "Pak Budi: \"Keluarga adik saya di perumahan elite mencari ART profesional yang amanah. Saya mau tuliskan surat rekomendasi untuk Mbak!\"",
			"prompt_en": "Pak Budi: 'My brother's family in the elite cluster is looking for a trustworthy pro housekeeper. I'd love to write a glowing recommendation for you!'",
			"energy_cost": 5,
			"reward_xp": 50,
			"reward_mood": 15,
			"reward_rp": 30000,
			"outcome_id": "Surat rekomendasi resmi diterima (+Rp 30.000)! Reputasi Mbak Sari di lingkungan perumahan kian bersinar.",
			"outcome_en": "Official letter of recommendation received (+Rp 30.000)! Your reputation shines brightly.",
		},
	],
}

static func get_active_quest_for_npc(npc_id: String, save: Dictionary) -> Dictionary:
	if not QUEST_ARCS.has(npc_id):
		return {}

	var cur_day := int(save.get("day", 1))
	var dates: Dictionary = save.get("neighbor_quest_dates", {})
	if int(dates.get(npc_id, 0)) >= cur_day:
		return {}

	var completed: Array = save.get("completed_neighbor_quests", [])
	var arc: Array = QUEST_ARCS[npc_id]
	for q in arc:
		var qid: String = String(q.get("id", ""))
		if not (qid in completed):
			return q
	return {}

static func resolve_quest(save: Dictionary, quest_id: String, choice_idx: int) -> Dictionary:
	var target_q := {}
	var target_npc := ""
	for nid in QUEST_ARCS.keys():
		for q in QUEST_ARCS[nid]:
			if String(q.get("id", "")) == quest_id:
				target_q = q
				target_npc = nid
				break
		if not target_q.is_empty():
			break

	if target_q.is_empty():
		return {"ok": false, "reason": "quest_not_found", "save": save}

	if choice_idx != 0:
		return {
			"ok": true,
			"declined": true,
			"outcome_id": "Mbak Sari tersenyum: \"Maaf belum sempat ya Pak/Bu, nanti saya bantu.\"",
			"outcome_en": "Mbak Sari smiles: 'Sorry I cannot right now, I will help next time.'",
			"save": save.duplicate(true),
		}

	var cost_e: int = int(target_q.get("energy_cost", 0))
	var cur_e: int = int(save.get("energy", 100))
	if cur_e < cost_e:
		return {"ok": false, "reason": "low_energy", "save": save}

	var nxt := save.duplicate(true)
	nxt["energy"] = clampi(cur_e - cost_e, 0, 100)
	nxt["xp"] = int(nxt.get("xp", 0)) + int(target_q.get("reward_xp", 0))
	nxt["mood"] = clampi(int(nxt.get("mood", 65)) + int(target_q.get("reward_mood", 0)), 0, 100)
	var rew_rp := int(target_q.get("reward_rp", 0))
	nxt["balance_rp"] = int(nxt.get("balance_rp", 0)) + rew_rp
	if rew_rp > 0:
		nxt["total_earnings_rp"] = int(nxt.get("total_earnings_rp", 0)) + rew_rp

	var comp: Array = nxt.get("completed_neighbor_quests", []).duplicate()
	if not (quest_id in comp):
		comp.append(quest_id)
	nxt["completed_neighbor_quests"] = comp

	var dates: Dictionary = nxt.get("neighbor_quest_dates", {}).duplicate()
	dates[target_npc] = int(nxt.get("day", 1))
	nxt["neighbor_quest_dates"] = dates

	# Completing a neighbor's staged quest boosts affinity by +15
	nxt = ArtNeighborhood.add_affinity(nxt, target_npc, 15)

	return {
		"ok": true,
		"declined": false,
		"reward_xp": int(target_q.get("reward_xp", 0)),
		"reward_rp": rew_rp,
		"outcome_id": String(target_q.get("outcome_id", "")),
		"outcome_en": String(target_q.get("outcome_en", "")),
		"save": nxt,
	}

static func get_village_ticker_headline(day: int, locale: String = "id") -> String:
	var headlines_id := [
		"Warta RT 04: Jadwal ronda malam Blok B · Gotong royong Minggu pagi di Pos Ronda · Cuaca cerah",
		"Kabar Kampung: Beras pulen panen baru tiba di Warung Bu Tini · Hati-hati tikungan licin sehabis subuh",
		"Warta Warga: Pemadaman air berkala untuk perawatan pipa pukul 13.00 · Siapkan tandon air",
		"Info Pos Ronda: Musim kemarau, periksa kompor & instalasi listrik sebelum meninggalkan rumah",
		"Kabar RT 04: Pengajian bulanan malam Jumat di Musholla Nurul Ikhlas · Tamu harap lapor 1x24 jam",
		"Warta Kampung: Syukuran panen sawah lumbung desa · Tetap jaga kebersihan selokan & pekarangan",
		"Warta RT 04: Guyub rukun warga teladan · Sapa tetangga dengan senyum hangat setiap pagi",
	]
	var headlines_en := [
		"RT 04 Gazette: Night watch shift Block B · Sunday community cleanup at Guard Post · Fair weather",
		"Village News: Fresh harvest rice arrived at Bu Tini's · Mind the slick alley turn after rain",
		"Community Notice: Scheduled pipe maintenance at 13:00 · Keep backup water tanks ready",
		"Guard Post Alert: Dry weather safety, inspect stoves and power strips before leaving home",
		"RT 04 Notice: Community gathering on Thursday night · Visitors please register at guard post",
		"Village News: Harvest feast celebration · Keep gutters and yards clean and green",
		"RT 04 Gazette: Living in harmony · Greet your neighbors with a warm smile every morning",
	]
	var idx: int = posmod(maxi(1, day) - 1, headlines_id.size())
	return headlines_en[idx] if locale == "en" else headlines_id[idx]
