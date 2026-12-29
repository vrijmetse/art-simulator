class_name ArtMajikanReviews
extends RefCounted

const EMPLOYER_PREFERENCES := {
	"ibu_kos_melati": {
		"title_id": "Ibu Kos Melati",
		"title_en": "Hostess Melati",
		"focus": "tidiness",
		"tip_bias": 1.15,
		"quote_id": "Kamar rapi dan wangi bikin hati tenang.",
		"quote_en": "A tidy, fragrant room brings true peace of mind.",
		"avatar": "ibu_melati",
	},
	"pak_agus_kampung": {
		"title_id": "Keluarga Pak Agus",
		"title_en": "Pak Agus's Family",
		"focus": "cooking",
		"tip_bias": 1.10,
		"quote_id": "Dapur bersih dan nasi hangat tanda berkah rezeki.",
		"quote_en": "A clean kitchen and warm rice bring blessings.",
		"avatar": "pak_agus",
	},
	"keluarga_budi_36": {
		"title_id": "Ibu Sari & Pak Budi",
		"title_en": "Ibu Sari & Pak Budi",
		"focus": "ironing",
		"tip_bias": 1.20,
		"quote_id": "Lipatan rapi dan baju dinas licin nomor satu.",
		"quote_en": "Crisp folds and neatly pressed batik come first.",
		"avatar": "pak_budi",
	},
	"bu_ratna_45": {
		"title_id": "Ibu Ratna (Karier)",
		"title_en": "Ibu Ratna (Executive)",
		"focus": "speed",
		"tip_bias": 1.25,
		"quote_id": "Cepat, tanggap, dan efisien untuk keluarga sibuk.",
		"quote_en": "Swift, punctual, and reliable for a busy household.",
		"avatar": "bu_ratna",
	},
	"keluarga_wijaya_elite": {
		"title_id": "Keluarga Wijaya",
		"title_en": "Wijaya Family",
		"focus": "perfection",
		"tip_bias": 1.30,
		"quote_id": "Detail dan ketepatan waktu adalah standar kami.",
		"quote_en": "Impeccable detail and punctuality are our benchmarks.",
		"avatar": "ibu_citra",
	},
	"keluarga_endang_kos": {
		"title_id": "Ibu Endang (Kos Anggrek)",
		"title_en": "Ibu Endang (Kos Anggrek)",
		"focus": "tidiness",
		"tip_bias": 1.12,
		"quote_id": "Kamar kos harum dan rapi membuat penghuni betah belajar.",
		"quote_en": "Fresh, tidy rooms help our students study with a clear mind.",
		"avatar": "ibu_endang",
	},
	"keluarga_wati_kampung": {
		"title_id": "Bu Wati & Kang Dedi",
		"title_en": "Bu Wati & Kang Dedi",
		"focus": "cooking",
		"tip_bias": 1.12,
		"quote_id": "Dapur katering kami harus bersih dan hangat setiap hari.",
		"quote_en": "Our catering kitchen must be clean and welcoming every day.",
		"avatar": "ibu_wati",
	},
	"keluarga_hartono_36": {
		"title_id": "Keluarga Hartono",
		"title_en": "Hartono Family",
		"focus": "ironing",
		"tip_bias": 1.20,
		"quote_id": "Ketelitian pada setiap lipatan mencerminkan kerja yang serius.",
		"quote_en": "Care in every fold reflects truly serious work.",
		"avatar": "ibu_hartono",
	},
	"keluarga_lestari_45": {
		"title_id": "Keluarga Lestari",
		"title_en": "Lestari Family",
		"focus": "speed",
		"tip_bias": 1.22,
		"quote_id": "Menu sehat untuk katering harus siap rapi dan tepat waktu.",
		"quote_en": "Healthy catering menus must be ready, tidy, and on time.",
		"avatar": "ibu_lestari",
	},
	"keluarga_santoso_elite": {
		"title_id": "Keluarga Santoso",
		"title_en": "Santoso Family",
		"focus": "perfection",
		"tip_bias": 1.32,
		"quote_id": "Jamuan bisnis kami tidak memberi ruang bagi detail yang terlewat.",
		"quote_en": "Our business dinners leave no room for overlooked details.",
		"avatar": "pak_santoso",
	},
}

static func generate_shift_review(prof_id: String, mood: int, clean_pct: float, day: int, locale: String) -> Dictionary:
	var pref: Dictionary = EMPLOYER_PREFERENCES.get(prof_id, EMPLOYER_PREFERENCES["ibu_kos_melati"])
	var author: String = String(pref.get("title_en" if locale == "en" else "title_id", "Majikan"))
	var avatar: String = String(pref.get("avatar", "ibu_melati"))

	var stars := 5
	if clean_pct < 0.70 or mood < 35:
		stars = 3
	elif clean_pct < 0.90 or mood < 50:
		stars = 4

	var comments_5_id := [
		"Kerja sangat teliti, cekatan, dan sopan sekali! Rumah jadi harum dan rapi.",
		"Luar biasa rapi, pakaian licin sempurna dan lantai kinclong tanpa noda.",
		"Sangat amanah dan memuaskan! Sangat senang bekerja sama dengan Mbak Sari.",
	]
	var comments_5_en := [
		"Exceptionally thorough, swift, and courteous! House smells fresh and pristine.",
		"Incredible care! Clothes pressed to perfection and floors spotless.",
		"Deeply trustworthy and reliable! A true pleasure having Mbak Sari help us.",
	]
	var comments_4_id := [
		"Pekerjaan bagus dan rapi, hanya perlu sedikit lebih teliti di sudut lemari.",
		"Secara keseluruhan sangat memuaskan, datang tepat waktu dan ramah.",
	]
	var comments_4_en := [
		"Very neat work overall, just needs a tiny bit more attention to corner cabinets.",
		"Overall very satisfying, punctual arrival and friendly attitude.",
	]
	var comments_3_id := [
		"Pekerjaan cukup baik, tapi tempo kerja masih bisa lebih ditingkatkan lagi.",
	]
	var comments_3_en := [
		"Work was adequate, but pacing and focus could be stepped up next time.",
	]

	var pool_id := comments_5_id if stars == 5 else (comments_4_id if stars == 4 else comments_3_id)
	var pool_en := comments_5_en if stars == 5 else (comments_4_en if stars == 4 else comments_3_en)
	var idx: int = posmod(day + mood, pool_id.size())

	return {
		"stars": stars,
		"author": author,
		"avatar": avatar,
		"comment": pool_en[idx] if locale == "en" else pool_id[idx],
		"day": day,
	}

static func compute_weekly_report(reviews: Array, day: int, locale: String) -> Dictionary:
	var count := reviews.size()
	if count == 0:
		return {
			"week": maxi(1, int(day / 7)),
			"shift_count": 0,
			"avg_stars": 0.0,
			"grade": "N/A",
			"summary_id": "Belum ada riwayat ulasan minggu ini. Selesaikan shift untuk evaluasi mingguan.",
			"summary_en": "No shift review history this week yet. Complete shifts for evaluation.",
		}

	var sum_stars := 0
	for r in reviews:
		sum_stars += int((r as Dictionary).get("stars", 5))

	var avg: float = float(sum_stars) / float(count)
	var grade := "B"
	var sum_id := "Kerja baik! Pertahankan konsistensi dan kebersihan di shift berikutnya."
	var sum_en := "Solid work! Keep up consistency and tidiness in the upcoming shifts."

	if avg >= 4.8:
		grade = "A+ (Teladan)" if locale != "en" else "A+ (Exemplary)"
		sum_id = "Luar biasa! Seluruh majikan memberikan apresiasi bintang penuh untuk Mbak Sari."
		sum_en = "Outstanding! Every employer gave full-star appreciation for Mbak Sari."
	elif avg >= 4.0:
		grade = "A (Sangat Baik)" if locale != "en" else "A (Very Good)"
		sum_id = "Performa sangat memuaskan! Reputasi Mbak Sari di klaster perumahan kian meningkat."
		sum_en = "Very satisfying performance! Your reputation in the residential cluster grows."

	return {
		"week": maxi(1, int(day / 7)),
		"shift_count": count,
		"avg_stars": avg,
		"grade": grade,
		"summary_id": sum_id,
		"summary_en": sum_en,
	}

static func get_shift_calendar(day: int, tier_id: String, locale: String) -> Array:
	var days_id := ["Senin", "Selasa", "Rabu", "Kamis", "Jumat", "Sabtu", "Minggu"]
	var days_en := ["Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday", "Sunday"]
	var shift_label_id := "Shift Majikan"
	var shift_label_en := "Employer Shift"
	if tier_id == "kamar_kos":
		shift_label_id = "Shift Rumah Kos"
		shift_label_en = "Boarding House Shift"
	elif tier_id == "klaster_90":
		shift_label_id = "Shift Rumah Mewah"
		shift_label_en = "Luxury Villa Shift"

	var res := []
	var cur_w_day: int = posmod(maxi(1, day) - 1, 7)
	for i in range(7):
		var target_day: int = day + (i - cur_w_day)
		var w_idx := i
		var is_payday := (target_day > 0 and target_day % 7 == 0)
		var is_gotong := (i == 6)
		var note_id := shift_label_id
		var note_en := shift_label_en
		if is_gotong:
			note_id = "Gotong Royong RT 04"
			note_en = "Community Cleanup"
		if is_payday:
			note_id += " · Hari Gajian"
			note_en += " · Payday"

		res.append({
			"day_num": target_day,
			"day_name": days_en[w_idx] if locale == "en" else days_id[w_idx],
			"note": note_en if locale == "en" else note_id,
			"is_today": (target_day == day),
			"is_payday": is_payday,
		})
	return res

static func get_local_leaderboard(player_save: Dictionary, locale: String) -> Array:
	var player_xp := int(player_save.get("xp", 0))
	var player_shifts := int(player_save.get("total_shifts_completed", 0))
	var player_stars := int(player_save.get("trust_stars", 5))

	var board := [
		{"name": "Mbak Dewi (Kamar Kos)", "xp": 1850, "shifts": 14, "stars": 5, "badge": "Senior", "is_player": false},
		{"name": "Mbak Sari (Pemain)", "xp": player_xp, "shifts": player_shifts, "stars": player_stars, "badge": "Teladan", "is_player": true},
		{"name": "Mbak Rina (Perumahan 36)", "xp": 950, "shifts": 6, "stars": 4, "badge": "Rajin", "is_player": false},
		{"name": "Mbak Wati (Klaster)", "xp": 620, "shifts": 4, "stars": 4, "badge": "Junior", "is_player": false},
		{"name": "Mbak Maya (Magang)", "xp": 310, "shifts": 2, "stars": 3, "badge": "Pemula", "is_player": false},
	]

	# Sort descending by XP
	board.sort_custom(func(a: Dictionary, b: Dictionary) -> bool:
		return int(a.get("xp", 0)) > int(b.get("xp", 0))
	)

	for i in range(board.size()):
		board[i]["rank"] = i + 1
		if locale == "en":
			if board[i]["name"] == "Mbak Sari (Pemain)":
				board[i]["name"] = "Mbak Sari (Player)"
			elif board[i]["badge"] == "Senior":
				board[i]["badge"] = "Master"
			elif board[i]["badge"] == "Teladan":
				board[i]["badge"] = "Exemplary"
			elif board[i]["badge"] == "Rajin":
				board[i]["badge"] = "Diligent"
			elif board[i]["badge"] == "Junior":
				board[i]["badge"] = "Novice"
			elif board[i]["badge"] == "Pemula":
				board[i]["badge"] = "Trainee"

	return board
