class_name StreetIncidents
extends RefCounted

const ArtProgression := preload("res://src/core/progression.gd")

const INCIDENTS := {
	"pemadaman_pln": {
		"id": "pemadaman_pln",
		"name_id": "Pemadaman Bergilir PLN",
		"name_en": "Rolling Blackout",
		"trigger_window": [660, 960], # 11:00 - 16:00
		"counterplay_upgrade": "genset_mini",
		"wa_post": {
			"sender": "Pak RT",
			"text_id": "Info PLN: Pemadaman bergilir jam 11.00-16.00. Harap siapkan lilin atau senter, warga RT 04.",
			"text_en": "PLN Notice: Rolling blackout 11:00-16:00. Please prepare candles or emergency lights, RT 04."
		},
		"desc_id": "Listrik di seluruh gang RT 04 padam. Kipas dan lampu mati total.",
		"desc_en": "Electricity across RT 04 is out. Fans and lights are completely off.",
		"choices": [
			{
				"id": "endure",
				"label_id": "Nyalakan Lampu Darurat / Bertahan",
				"label_en": "Use Backup Light / Endure",
				"energy_cost": 0,
				"mood_delta": -12, # negated if has genset_mini
				"reward_rp": 0,
				"affinity_npc": "pak_rt",
				"affinity_delta": 2,
			},
			{
				"id": "share_candles",
				"label_id": "Bagikan Lilin ke Tetangga & Bertahan",
				"label_en": "Share Candles with Neighbors & Ride It Out",
				"energy_cost": 2,
				"mood_delta": 4,
				"reward_rp": 0,
				"affinity_npc": "pak_rt",
				"affinity_delta": 6,
			}
		]
	},
	"kerja_bakti": {
		"id": "kerja_bakti",
		"name_id": "Kerja Bakti Selokan RT 04",
		"name_en": "Community Clean-Up Day",
		"trigger_window": [480, 720], # 08:00 - 12:00
		"counterplay_upgrade": "",
		"wa_post": {
			"sender": "Bu RT",
			"text_id": "Bapak-bapak dan Ibu-ibu, hari ini kerja bakti bersihkan selokan gang ya. Bawa sapu lidi dan cangkul!",
			"text_en": "Residents, today is community clean-up for the gutters! Please bring brooms and tools!"
		},
		"desc_id": "Warga gang sedang bergotong royong membersihkan selokan dan sampah saluran air.",
		"desc_en": "Residents are working together cleaning gutters and neighborhood drainage.",
		"choices": [
			{
				"id": "help",
				"label_id": "Ikut Bantu Nyapu & Bersih Selokan",
				"label_en": "Help Sweep & Clear Gutter",
				"energy_cost": 6,
				"mood_delta": 6,
				"reward_rp": 15000,
				"affinity_npc": "pak_rt",
				"affinity_delta": 10,
			},
			{
				"id": "pass",
				"label_id": "Sapa & Beri Semangat",
				"label_en": "Greet & Cheer Them On",
				"energy_cost": 0,
				"mood_delta": 0,
				"reward_rp": 0,
				"affinity_npc": "pak_rt",
				"affinity_delta": 2,
			}
		]
	},
	"gerobak_sayur": {
		"id": "gerobak_sayur",
		"name_id": "Gerobak Sayur Kang Asep",
		"name_en": "Kang Asep's Veggie Cart",
		"trigger_window": [420, 600], # 07:00 - 10:00
		"counterplay_upgrade": "",
		"wa_post": {
			"sender": "Kang Asep Sayur",
			"text_id": "Sayur mayur segaaar baru petik! Bayam, kangkung, tempe hangat sudah stanby di mulut gang RT 04!",
			"text_en": "Fresh vegetables just picked! Spinach, kangkung, warm tempeh ready at RT 04 corner!"
		},
		"desc_id": "Kang Asep memarkir gerobak sayurnya di ujung gang. Ibu-ibu sedang ramai memilih tempe dan sayur.",
		"desc_en": "Kang Asep parked his produce cart at the corner. Neighbors are picking fresh tempeh and vegetables.",
		"choices": [
			{
				"id": "buy_tempeh",
				"label_id": "Beli Gorengan & Sayur Segar (-Rp 5.000)",
				"label_en": "Buy Fresh Veggies & Snack (-Rp 5,000)",
				"energy_cost": 0,
				"mood_delta": 14,
				"reward_rp": -5000,
				"affinity_npc": "ibu_melati",
				"affinity_delta": 5,
			},
			{
				"id": "greet",
				"label_id": "Sapa Kang Asep & Tetangga",
				"label_en": "Greet Kang Asep & Neighbors",
				"energy_cost": 0,
				"mood_delta": 4,
				"reward_rp": 0,
				"affinity_npc": "ibu_melati",
				"affinity_delta": 2,
			}
		]
	},
	"arisan_pkk": {
		"id": "arisan_pkk",
		"name_id": "Arisan PKK Warga RT 04",
		"name_en": "Neighborhood Arisan Gathering",
		"trigger_window": [780, 1020], # 13:00 - 17:00
		"counterplay_upgrade": "",
		"wa_post": {
			"sender": "Ibu Melati",
			"text_id": "Pengingat Arisan PKK sore ini jam 14.00 di teras Bu Melati. Mohon hadir tepat waktu ya Ibu-ibu.",
			"text_en": "Reminder: PKK Arisan this afternoon at 14:00 on Bu Melati's terrace. Please arrive on time."
		},
		"desc_id": "Teras rumah Bu Melati ramai dengan ibu-ibu berbaju kebaya dan batik, menikmati teh dan kue jajanan pasar.",
		"desc_en": "Bu Melati's porch is lively with women gathered for monthly savings, enjoying tea and Indonesian snacks.",
		"choices": [
			{
				"id": "help_serve",
				"label_id": "Bantu Sajikan Teh Hangat",
				"label_en": "Help Serve Warm Tea",
				"energy_cost": 4,
				"mood_delta": 8,
				"reward_rp": 10000,
				"affinity_npc": "ibu_melati",
				"affinity_delta": 8,
			},
			{
				"id": "watch",
				"label_id": "Permisi Lewat & Bersapa",
				"label_en": "Smile & Pass By Politely",
				"energy_cost": 0,
				"mood_delta": 2,
				"reward_rp": 0,
				"affinity_npc": "ibu_melati",
				"affinity_delta": 2,
			}
		]
	},
	"banjir_gang": {
		"id": "banjir_gang",
		"name_id": "Gang Tergenang Sehabis Hujan",
		"name_en": "Alley Flooded After Rain",
		"trigger_window": [390, 630], # 06:30 - 10:30
		"counterplay_upgrade": "",
		"wa_post": {
			"sender": "Pak RT",
			"text_id": "Info warga: selokan Gang Melati meluap semalam. Mohon jangan lewat jalur itu dulu dan bantu jaga anak-anak kecil.",
			"text_en": "Neighborhood notice: the Melati alley drain overflowed overnight. Please avoid that path and help keep an eye on little ones."
		},
		"desc_id": "Air setinggi mata kaki menggenangi mulut gang. Daun dan plastik menyumbat jeruji selokan.",
		"desc_en": "Ankle-deep water covers the alley mouth. Leaves and plastic choke the drain grate.",
		"choices": [
			{
				"id": "clear_drain",
				"label_id": "Bantu Dorong Air & Angkat Barang",
				"label_en": "Help Push Water & Lift Belongings",
				"energy_cost": 7,
				"mood_delta": 7,
				"reward_rp": 12000,
				"affinity_npc": "pak_rt",
				"affinity_delta": 8,
			},
			{
				"id": "warn_neighbors",
				"label_id": "Ingatkan Warga & Arahkan ke Jalur Kering",
				"label_en": "Warn Neighbors & Point Out the Dry Route",
				"energy_cost": 0,
				"mood_delta": 3,
				"reward_rp": 0,
				"affinity_npc": "pak_rt",
				"affinity_delta": 4,
			}
		]
	},
	"kucing_atap": {
		"id": "kucing_atap",
		"name_id": "Kucing Terjebak di Atap",
		"name_en": "Cat Stuck on the Roof",
		"trigger_window": [900, 1140], # 15:00 - 19:00
		"counterplay_upgrade": "",
		"wa_post": {
			"sender": "Ibu Melati",
			"text_id": "Ada kucing oranye mengeong terus di atap gudang belakang kos. Kasihan, sudah sejak siang belum turun.",
			"text_en": "A ginger cat has been meowing on the back storehouse roof since midday. The poor thing won't come down."
		},
		"desc_id": "Kucing itu berjalan bolak-balik di atap seng. Beberapa warga berkumpul dan mencoba memancingnya turun.",
		"desc_en": "The cat paces across the tin roof. A few neighbors have gathered and are trying to coax it down.",
		"choices": [
			{
				"id": "climb_safely",
				"label_id": "Bantu Pasang Tangga & Turunkan Kucing",
				"label_en": "Help Set a Ladder & Bring the Cat Down",
				"energy_cost": 6,
				"mood_delta": 9,
				"reward_rp": 0,
				"affinity_npc": "ibu_melati",
				"affinity_delta": 8,
			},
			{
				"id": "guide_kids",
				"label_id": "Jaga Anak-Anak Jauh dari Tangga & Siapkan Mangkuk Air",
				"label_en": "Keep the Children Clear & Set Out a Water Bowl",
				"energy_cost": 1,
				"mood_delta": 5,
				"reward_rp": 0,
				"affinity_npc": "ibu_melati",
				"affinity_delta": 5,
			}
		]
	},
	"bakso_keliling": {
		"id": "bakso_keliling",
		"name_id": "Gerobak Bakso Mogok",
		"name_en": "The Meatball Cart Breaks Down",
		"trigger_window": [1020, 1260], # 17:00 - 21:00
		"counterplay_upgrade": "",
		"wa_post": {
			"sender": "Bang Ojek",
			"text_id": "Gerobak bakso Mas Joko mogok di tanjakan dekat pos ronda. Dia butuh tenaga tambahan sebelum kuahnya dingin!",
			"text_en": "Mas Joko's meatball cart stalled on the slope by the guard post. He needs an extra hand before the broth goes cold!"
		},
		"desc_id": "Roda gerobak bakso nyangkut di batu tepi jalan. Uap kuah masih mengepul dan beberapa pembeli menunggu.",
		"desc_en": "The meatball cart's wheel is wedged against a roadside stone. Steam still rises from the broth and a few customers wait hopefully.",
		"choices": [
			{
				"id": "push_cart",
				"label_id": "Bantu Dorong Gerobak ke Tempat Teduh",
				"label_en": "Help Push the Cart to a Shaded Spot",
				"energy_cost": 6,
				"mood_delta": 7,
				"reward_rp": 8000,
				"affinity_npc": "bang_ojek",
				"affinity_delta": 8,
			},
			{
				"id": "serve_customers",
				"label_id": "Bantu Tahan Pelanggan & Susun Mangkuk",
				"label_en": "Keep Customers Company & Stack Bowls",
				"energy_cost": 3,
				"mood_delta": 5,
				"reward_rp": 0,
				"affinity_npc": "bang_ojek",
				"affinity_delta": 5,
			}
		]
	},
	"tabung_gas": {
		"id": "tabung_gas",
		"name_id": "Bau Gas di Dapur Bu Tini",
		"name_en": "Gas Smell at Bu Tini's Kitchen",
		"trigger_window": [660, 840], # 11:00 - 14:00
		"counterplay_upgrade": "",
		"wa_post": {
			"sender": "Pak RT",
			"text_id": "Ada bau gas menyengat dari dapur warung Bu Tini. Mohon warga tidak menyalakan api atau korek di sekitar situ.",
			"text_en": "There is a strong gas smell coming from Bu Tini's kitchen. Please keep flames and lighters away from the area."
		},
		"desc_id": "Warga berdiri cemas di depan warung. Bu Tini tampak panik dan belum berani menyentuh regulator.",
		"desc_en": "Neighbors wait anxiously outside the warung. Bu Tini looks flustered and has not dared touch the regulator.",
		"choices": [
			{
				"id": "ventilate",
				"label_id": "Bantu Buka Jendela & Tutup Katup dengan Handuk",
				"label_en": "Help Open Windows & Close the Valve with a Cloth",
				"energy_cost": 5,
				"mood_delta": 6,
				"reward_rp": 10000,
				"affinity_npc": "ibu_tini",
				"affinity_delta": 10,
			},
			{
				"id": "call_service",
				"label_id": "Telepon Layanan Gas & Jaga Jarak Warga",
				"label_en": "Call the Gas Service & Keep People Back",
				"energy_cost": 0,
				"mood_delta": 3,
				"reward_rp": 0,
				"affinity_npc": "pak_rt",
				"affinity_delta": 5,
			}
		]
	},
	"paket_tertukar": {
		"id": "paket_tertukar",
		"name_id": "Paket Tertukar di Pos Ronda",
		"name_en": "Swapped Parcels at the Guard Post",
		"trigger_window": [780, 960], # 13:00 - 16:00
		"counterplay_upgrade": "",
		"wa_post": {
			"sender": "Kurir Paket",
			"text_id": "Mohon maaf, dua paket warga satu komplek tertukar. Saya sudah tinggalkan catatannya di pos ronda, ada yang bisa bantu antar?",
			"text_en": "So sorry, two parcels for the same block got swapped. I left a note at the guard post; could someone help deliver them?"
		},
		"desc_id": "Dua kardus dengan nama penerima berbeda duduk di meja pos ronda. Satu alamat hanya berjarak beberapa rumah.",
		"desc_en": "Two boxes addressed to different people sit on the guard post table. One address is just a few houses away.",
		"choices": [
			{
				"id": "deliver_both",
				"label_id": "Antar Paket ke Alamat yang Benar",
				"label_en": "Deliver the Parcels to the Right Doors",
				"energy_cost": 5,
				"mood_delta": 6,
				"reward_rp": 8000,
				"affinity_npc": "kurir_paket",
				"affinity_delta": 8,
			},
			{
				"id": "match_names",
				"label_id": "Bantu Cocokkan Nama di Papan Pos",
				"label_en": "Help Match Names at the Guard Post Board",
				"energy_cost": 2,
				"mood_delta": 3,
				"reward_rp": 0,
				"affinity_npc": "kurir_paket",
				"affinity_delta": 4,
			}
		]
	},
	"lampu_gang": {
		"id": "lampu_gang",
		"name_id": "Lampu Gang Mati",
		"name_en": "Alley Lights Are Out",
		"trigger_window": [1020, 1200], # 17:00 - 20:00
		"counterplay_upgrade": "",
		"wa_post": {
			"sender": "Pak RT",
			"text_id": "Lampu Gang Melati mati sejak sore, padahal jalur pulang anak sekolah lewat situ. Siapa punya bohlam cadangan?",
			"text_en": "The Melati alley lights have been out since afternoon, and the schoolchildren walk home that way. Does anyone have a spare bulb?"
		},
		"desc_id": "Gang Melati gelap menjelang magrib. Warga menyalakan lampu ponsel masing-masing sambil menunggu pengurus datang.",
		"desc_en": "Melati alley darkens toward dusk. Neighbors shine their phone lights while waiting for the committee to arrive.",
		"choices": [
			{
				"id": "replace_bulb",
				"label_id": "Bantu Ganti Bohlam Lampu Gang",
				"label_en": "Help Replace the Alley Light Bulb",
				"energy_cost": 5,
				"mood_delta": 6,
				"reward_rp": 7000,
				"affinity_npc": "pak_rt",
				"affinity_delta": 8,
			},
			{
				"id": "light_path",
				"label_id": "Laporkan ke Pengurus & Terangi Jalur Sementara",
				"label_en": "Report to the Committee & Light the Path for Now",
				"energy_cost": 1,
				"mood_delta": 3,
				"reward_rp": 0,
				"affinity_npc": "pak_rt",
				"affinity_delta": 4,
			}
		]
	}
}

static func get_daily_incident(day: int, _weather: String = "cerah") -> Dictionary:
	if day < 2:
		return {}
	var keys := [
		"pemadaman_pln", "kerja_bakti", "gerobak_sayur", "arisan_pkk",
		"banjir_gang", "kucing_atap", "bakso_keliling", "tabung_gas",
		"paket_tertukar", "lampu_gang",
	]
	var pick_key: String = keys[day % keys.size()]
	return INCIDENTS.get(pick_key, {}).duplicate(true)

static func is_incident_active(inc: Dictionary, game_minutes: int, world_mode: String, current_day: int, last_incident_day: int) -> bool:
	if inc.is_empty():
		return false
	if world_mode != "street":
		return false
	if last_incident_day >= current_day:
		return false
	var twin: Array = inc.get("trigger_window", [0, 1440])
	if twin.size() >= 2:
		var start_m: int = int(twin[0])
		var end_m: int = int(twin[1])
		if game_minutes < start_m or game_minutes > end_m:
			return false
	return true

static func resolve_choice(save: Dictionary, incident_id: String, choice_id: String, current_day: int) -> Dictionary:
	if not INCIDENTS.has(incident_id):
		return {"ok": false, "reason": "unknown_incident", "save": save}
	if int(save.get("last_incident_day", 0)) >= current_day:
		return {"ok": false, "reason": "already_resolved_today", "save": save}

	var inc: Dictionary = INCIDENTS[incident_id]
	var choice: Dictionary = {}
	for ch in inc.get("choices", []):
		if String(ch.get("id", "")) == choice_id:
			choice = ch
			break
	if choice.is_empty():
		return {"ok": false, "reason": "unknown_choice", "save": save}

	var cur_e := int(save.get("energy", 0))
	var e_cost := int(choice.get("energy_cost", 0))
	if e_cost > 0 and cur_e < e_cost:
		return {"ok": false, "reason": "low_energy", "save": save}

	var rew_rp := int(choice.get("reward_rp", 0))
	if rew_rp < 0 and int(save.get("balance_rp", 0)) < abs(rew_rp):
		return {"ok": false, "reason": "low_balance", "save": save}

	var nxt := save.duplicate(true)
	var max_e: int = int(ArtProgression.get_max_energy(nxt)) if ArtProgression != null else 100
	nxt["energy"] = clampi(cur_e - e_cost, 0, max_e)

	var m_delta := int(choice.get("mood_delta", 0))
	var cp_upg := String(inc.get("counterplay_upgrade", ""))
	if cp_upg != "" and cp_upg in (nxt.get("unlocked_kos_upgrades", []) as Array):
		if m_delta < 0:
			m_delta = 4 # Turning blackout penalty into relief bonus

	var cur_m := int(nxt.get("mood", 60))
	nxt["mood"] = clampi(cur_m + m_delta, 0, 100)

	if rew_rp != 0:
		nxt["balance_rp"] = maxi(0, int(nxt.get("balance_rp", 0)) + rew_rp)
		if rew_rp > 0:
			nxt["total_earnings_rp"] = int(nxt.get("total_earnings_rp", 0)) + rew_rp

	var aff_npc := String(choice.get("affinity_npc", ""))
	var aff_delta := int(choice.get("affinity_delta", 0))
	if aff_npc != "" and aff_delta > 0:
		var aff_map: Dictionary = (nxt.get("citizen_affinity", {}) as Dictionary).duplicate()
		var cur_aff := int(aff_map.get(aff_npc, 0))
		aff_map[aff_npc] = clampi(cur_aff + aff_delta, 0, 100)
		nxt["citizen_affinity"] = aff_map

	nxt["last_incident_day"] = current_day
	var r_list: Array = (nxt.get("resolved_street_incidents", []) as Array).duplicate()
	var tag := "%d:%s" % [current_day, incident_id]
	if not (tag in r_list):
		r_list.push_front(tag)
	while r_list.size() > 20:
		r_list.pop_back()
	nxt["resolved_street_incidents"] = r_list

	return {"ok": true, "save": nxt, "incident": inc, "choice": choice}
