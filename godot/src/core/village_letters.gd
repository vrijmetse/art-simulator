class_name ArtVillageLetters
extends RefCounted

const UNLOCK_INTERVAL_DAYS := 2
const REPLY_MOOD_GAIN := 2

const LETTERS := [
	{
		"id": "letter_01",
		"title_id": "Surat 1 · Seragam Kebesaran",
		"title_en": "Letter 1 · The Oversized Uniform",
		"sender_id": "Ibu",
		"sender_en": "Mom",
		"body_id": "Sari, adikmu sudah resmi sekolah. Seragamnya kebesaran sedikit, tapi ia berjalan ke sekolah dengan punggung tegak. Ibu ingin mengucapkan terima kasih. Uang kirimanmu bukan sekadar angka di buku tabungan; ia sudah menjadi langkah kaki yang berangkat pagi ini.",
		"body_en": "Sari, your little sister is officially in school. Her uniform is a little too big, but she walks there with a straight back. I want to thank you. The money you send is not just a number in a savings book; it has become the footsteps that left for school this morning.",
		"replies": [
			{
				"label_id": "Aku ikut lega, Bu. Peluk adik untukku.",
				"label_en": "I feel relieved, Mom. Give her a hug for me.",
				"response_id": "Sudah Ibu peluk sampai ia tertawa. Katanya, nanti ia ingin pintar supaya bisa membalas kebaikan Mbak Sari.",
				"response_en": "I hugged her until she laughed. She says she wants to study hard so she can repay Mbak Sari's kindness.",
			},
			{
				"label_id": "Pakai uang sisa untuk buku tulis, ya.",
				"label_en": "Use what is left for notebooks, please.",
				"response_id": "Ibu akan menyisihkannya. Adik sedang menulis daftar buku di halaman terakhir catatannya.",
				"response_en": "I will set it aside. She is writing her book list on the last page of her notebook.",
			},
		],
	},
	{
		"id": "letter_02",
		"title_id": "Surat 2 · Meja Kayu Lama",
		"title_en": "Letter 2 · The Old Wooden Desk",
		"sender_id": "Ibu",
		"sender_en": "Mom",
		"body_id": "Pak RT mengantar meja kayu lama yang masih kokoh. Ibu mengelapnya sampai mengilap, lalu adik menaruh buku-bukunya di sana. Rumah kecil kami seperti bertambah satu ruang: ruang untuk mimpi. Terima kasih, Sari, karena adik sekarang punya tempat untuk belajar.",
		"body_en": "Pak RT brought over an old wooden desk that is still sturdy. I wiped it until it shone, and your sister put her books there. Our little house feels as if it has gained a room: a room for dreams. Thank you, Sari, for giving her a place to study.",
		"replies": [
			{
				"label_id": "Biar aku kirim untuk lampu belajarnya.",
				"label_en": "Let me send something for her study lamp.",
				"response_id": "Ibu sudah memakai lampu meja lama, dan adik bilang cahayanya hangat. Jangan menambah kiriman dulu, nak. Simpan untuk dirimu.",
				"response_en": "I already use the old desk lamp, and she says its light is warm. Don't send more for now, dear. Keep it for yourself.",
			},
			{
				"label_id": "Semoga meja itu menemani dia sampai lulus.",
				"label_en": "I hope that desk stays with her until she graduates.",
				"response_id": "Ibu akan menjaganya. Kalau nanti ada tulisan yang menang, meja itu yang pertama kami kabari.",
				"response_en": "I will look after it. If she wins a writing prize someday, that desk will be the first thing we tell you about.",
			},
		],
	},
	{
		"id": "letter_03",
		"title_id": "Surat 3 · Beras dari Tetangga",
		"title_en": "Letter 3 · Rice from the Neighbours",
		"sender_id": "Ibu",
		"sender_en": "Mom",
		"body_id": "Kemarin Bu RT datang membawa beras dari panen tetangga. Katanya, dulu keluarga kita pernah membantu mereka saat musim sulit, jadi sekarang mereka ingin ikut menjaga kami. Sari, kebaikan memang berputar. Jangan sampai sibuk bekerja membuatmu lupa makan.",
		"body_en": "Yesterday Bu RT came by with rice from a neighbour's harvest. She said our family once helped them through a hard season, so now they want to help look after us. Sari, kindness does come back around. Don't let work make you forget to eat.",
		"replies": [
			{
				"label_id": "Aku makan teratur kok, Bu.",
				"label_en": "I'm eating properly, Mom.",
				"response_id": "Bagus. Ibu titip pesan adik: nanti pulang, kita makan bersama di meja kayu itu.",
				"response_en": "Good. Your sister has a message for you: when you come home, we will eat together at that wooden desk.",
			},
			{
				"label_id": "Titip salam untuk tetangga, ya.",
				"label_en": "Please say hello to the neighbours for me.",
				"response_id": "Sudah Ibu sampaikan. Mereka tersenyum dan bertanya kapan Mbak Sari pulang.",
				"response_en": "I passed it on. They smiled and asked when Mbak Sari is coming home.",
			},
		],
	},
	{
		"id": "letter_04",
		"title_id": "Surat 4 · Atap Sebelum Subuh",
		"title_en": "Letter 4 · The Roof Before Dawn",
		"sender_id": "Ibu",
		"sender_en": "Mom",
		"body_id": "Semalam hujan deras. Atap dapur menetes tepat ke ember, dan adik terbangun karena bunyinya. Pagi tadi beberapa tetangga datang membawa seng bekas dan paku. Mereka memperbaikinya sambil bercanda. Di kampung ini tidak ada yang benar-benar sendirian, nak. Ibu tidak minta tambahan; ini cuma kabar supaya kamu tenang.",
		"body_en": "It rained hard last night. The kitchen roof dripped straight into a bucket, and your sister woke up from the sound. This morning some neighbours came with used tin sheets and nails. They fixed it while joking around. Nobody here is truly alone, dear. I am not asking for extra money; this is only news to put your mind at ease.",
		"replies": [
			{
				"label_id": "Kapan aku bisa pulang, aku ingin ikut memperbaiki.",
				"label_en": "When I can come home, I want to help with the repairs.",
				"response_id": "Nanti kalau sudah cuti. Untuk sekarang, simpan tenagamu untuk kerja dan istirahat.",
				"response_en": "When you have leave. For now, save your strength for work and rest.",
			},
			{
				"label_id": "Makasih, Bu, sudah menjaga rumah.",
				"label_en": "Thank you, Mom, for looking after the house.",
				"response_id": "Banyak tangan yang membantu. Kamu menjaga diri di sana, itu sudah cukup.",
				"response_en": "Many hands helped. You looking after yourself over there is enough.",
			},
		],
	},
	{
		"id": "letter_05",
		"title_id": "Surat 5 · Cabai di Belakang Rumah",
		"title_en": "Letter 5 · The Chilies Behind the House",
		"sender_id": "Ibu",
		"sender_en": "Mom",
		"body_id": "Cabai di belakang rumah sudah merah semua. Ibu menjemurnya di atas tampah dan menaruh sebagian di dapur untuk rendang nanti. Bu RT bertanya apakah kamu masih bekerja di kota. Ibu cuma menjawab bahwa kamu sedang belajar dan bekerja dengan baik. Tidak perlu Ibu ceritakan semua, yang penting kamu sehat.",
		"body_en": "The chilies behind the house have all turned red. I spread them out to dry on a tray and put some aside in the kitchen for rendang later. Bu RT asked whether you are still working in the city. I only said you are learning and doing well. I don't need to tell her everything; what matters is that you are healthy.",
		"replies": [
			{
				"label_id": "Simpan cabai itu, nanti kita masak bersama.",
				"label_en": "Save those chilies; we'll cook together later.",
				"response_id": "Ibu sudah menyisihkannya. Adik malah menghitung hari sampai bisa makan rendang.",
				"response_en": "I have put some aside. Your sister is already counting the days until we can eat rendang.",
			},
			{
				"label_id": "Bilang saja aku baik-baik saja.",
				"label_en": "Just tell her I'm doing fine.",
				"response_id": "Ibu akan bilang begitu. Tapi kalau ada yang kurang, kamu tetap cerita ke Ibu, ya.",
				"response_en": "I will say that. But if something is not right, you still tell me, all right?",
			},
		],
	},
	{
		"id": "letter_06",
		"title_id": "Surat 6 · Rapor Adik",
		"title_en": "Letter 6 · Little Sister's Report Card",
		"sender_id": "Adik",
		"sender_en": "Little Sister",
		"body_id": "Mbak Sari, aku dapat rapor dengan nilai matematika bagus! Bu Guru bilang aku makin percaya diri. Aku belum berani bilang ke Ibu kalau aku ingin jadi guru. Jangan bilang dulu, ya? Eh, boleh bilang. Aku mau belajar seperti Mbak Sari yang tidak takut mulai dari kecil.",
		"body_en": "Mbak Sari, I got a report card with a good maths grade! Bu Guru says I am more confident now. I haven't dared tell Ibu yet that I want to be a teacher. Don't tell her yet, okay? Actually, you can tell her. I want to study like Mbak Sari, who was not afraid to start small.",
		"replies": [
			{
				"label_id": "Aku bangga. Terus bertanya di kelas, ya.",
				"label_en": "I'm proud of you. Keep asking questions in class.",
				"response_id": "Iya, Mbak! Aku sudah berani bertanya dua kali. Kata Bu Guru, pertanyaanku bagus.",
				"response_en": "Yes, Mbak! I have braved asking twice. Bu Guru says my questions are good.",
			},
			{
				"label_id": "Jadi guru itu pilihan besar. Aku dukung.",
				"label_en": "Being a teacher is a big choice. I support you.",
				"response_id": "Makasih, Mbak Sari. Aku akan belajar rajin supaya bisa mengajar anak-anak nanti.",
				"response_en": "Thank you, Mbak Sari. I will study hard so I can teach children someday.",
			},
		],
	},
	{
		"id": "letter_07",
		"title_id": "Surat 7 · Simbah Datang",
		"title_en": "Letter 7 · Grandma Came to Stay",
		"sender_id": "Ibu",
		"sender_en": "Mom",
		"body_id": "Simbah datang kemarin membawa kain lama. Ia bilang badannya sehat, hanya perlu lebih banyak istirahat. Pagi ini Ibu mengantar Simbah ke Posyandu untuk memeriksa tensi. Hasilnya baik. Simbah menanyakan kamu, lalu melipat kain itu sambil berdoa. Kami semua menjaga satu sama lain, Sari.",
		"body_en": "Simbah came yesterday carrying an old cloth. She says she is healthy, just needs more rest. This morning I took her to the Posyandu for a blood-pressure check. The result was good. She asked about you, then folded the cloth while praying. We are all looking after one another, Sari.",
		"replies": [
			{
				"label_id": "Titip salam untuk Simbah.",
				"label_en": "Please give Grandma my love.",
				"response_id": "Sudah Ibu sampaikan. Simbah tersenyum dan bilang kamu anak yang tangguh.",
				"response_en": "I passed it on. Simbah smiled and said you are a resilient child.",
			},
			{
				"label_id": "Pastikan Simbah kontrol lagi, ya.",
				"label_en": "Please make sure Grandma goes for another check-up.",
				"response_id": "Iya. Kader Posyandu sudah mencatat jadwalnya. Ibu tidak akan lupa.",
				"response_en": "Yes. The Posyandu cadres have written down the date. I will not forget.",
			},
		],
	},
	{
		"id": "letter_08",
		"title_id": "Surat 8 · Formulir Beasiswa",
		"title_en": "Letter 8 · The Scholarship Form",
		"sender_id": "Ibu",
		"sender_en": "Mom",
		"body_id": "Pak RT membawa kabar ada beasiswa untuk anak sekolah. Ibu mengumpulkan surat dan rapor adik minggu ini. Belum tentu dapat, tapi kami akan mencoba. Mengurus berkas seperti ini mengingatkan Ibu pada kamu yang dulu pergi ke kota membawa map plastik. Kita sama-sama berani mengisi formulir, Sari.",
		"body_en": "Pak RT brought news of a scholarship for schoolchildren. This week I am gathering your sister's letters and report cards. She may not get it, but we will try. Sorting out papers like this reminds me of you leaving for the city with a plastic folder. We are both brave enough to fill in the forms, Sari.",
		"replies": [
			{
				"label_id": "Kalau perlu biaya fotokopi, bilang saja.",
				"label_en": "If you need money for copies, just tell me.",
				"response_id": "Belum perlu sekarang. Kalau nanti kurang, Ibu akan bilang. Jangan khawatir dulu.",
				"response_en": "Not yet. If it falls short later, I will tell you. Don't worry for now.",
			},
			{
				"label_id": "Semoga adik berhasil.",
				"label_en": "I hope she gets it.",
				"response_id": "Ibu juga berdoa begitu. Kalau berhasil, kabar pertama akan Ibu kirim untukmu.",
				"response_en": "That is my prayer too. If she gets it, you will be the first to hear.",
			},
		],
	},
	{
		"id": "letter_09",
		"title_id": "Surat 9 · Jahitan Kebaya",
		"title_en": "Letter 9 · Mending a Kebaya",
		"sender_id": "Ibu",
		"sender_en": "Mom",
		"body_id": "Ibu menjahit ulang kebaya lama untuk ponakan Bu RT yang akan menikah. Jarumnya sudah mau karat, tapi jahitannya masih rapi. Upah jahit ini Ibu sisihkan untuk keperluan sekolah adik. Ibu tidak mau terus bergantung pada kirimanmu. Sedikit demi sedikit, Ibu juga bisa membantu.",
		"body_en": "I am restitching an old kebaya for Bu RT's niece, who is getting married. The needle is nearly rusted, but the stitches are still neat. I am setting aside the sewing fee for your sister's school needs. I don't want to keep depending on your remittance. Little by little, I can help too.",
		"replies": [
			{
				"label_id": "Ibu memang paling rapi menjahit.",
				"label_en": "You are still the neatest seamstress, Mom.",
				"response_id": "Tangan Ibu masih kuat kalau diingat kalian. Bu RT juga bilang jahitannya lebih rapi dari penjahit di pasar.",
				"response_en": "My hands are still strong when I think of you both. Bu RT says the stitching is neater than the tailor at the market.",
			},
			{
				"label_id": "Pakai uangnya untuk Ibu sendiri juga, ya.",
				"label_en": "Use some of it for yourself too, Mom.",
				"response_id": "Nanti Ibu beli kain baru kalau kebaya ini selesai. Terima kasih, Sari.",
				"response_en": "I will buy new cloth when this kebaya is finished. Thank you, Sari.",
			},
		],
	},
	{
		"id": "letter_10",
		"title_id": "Surat 10 · Kotak di Balik Lemari",
		"title_en": "Letter 10 · The Box Behind the Wardrobe",
		"sender_id": "Ibu",
		"sender_en": "Mom",
		"body_id": "Ibu menyimpan sisa uang kirimanmu di kotak biskuit di balik lemari. Bukan karena tidak percaya bank, tapi supaya mudah diambil kalau adik tiba-tiba butuh buku. Syukurlah, isi kotak itu masih cukup. Ibu tidak meminta tambahan bulan ini. Kamu pakai untuk istirahat dan bekal kerja.",
		"body_en": "I keep what is left of your remittance in a biscuit tin behind the wardrobe. Not because I don't trust the bank, but so it is easy to reach if your sister suddenly needs books. Thankfully, there is still enough in the tin. I am not asking for extra this month. Use your money for rest and work supplies.",
		"replies": [
			{
				"label_id": "Belikan buku yang adik perlukan, Bu.",
				"label_en": "Please buy the books she needs, Mom.",
				"response_id": "Sudah Ibu belikan. Adik membungkusnya pakai kertas sampai rapi dan menulis nama Mbak Sari di halaman pertama.",
				"response_en": "I have bought them. She wrapped them neatly in paper and wrote Mbak Sari's name on the first page.",
			},
			{
				"label_id": "Kalau masih cukup, Ibu tidak perlu khawatir.",
				"label_en": "If it's still enough, you don't need to worry.",
				"response_id": "Cukup, nak. Ibu belajar menghitung kebutuhan dengan tenang. Kamu juga begitu, ya.",
				"response_en": "It is enough, dear. I am learning to count what we need calmly. You do the same, all right?",
			},
		],
	},
	{
		"id": "letter_11",
		"title_id": "Surat 11 · Foto di Meja Makan",
		"title_en": "Letter 11 · The Photo on the Dining Table",
		"sender_id": "Ibu",
		"sender_en": "Mom",
		"body_id": "Kemarin Ibu membingkai foto kamu yang memakai seragam kerja. Adik mengelap kacanya tiga kali sampai bersih. Sekarang setiap kali kami makan, ada Mbak Sari yang tersenyum di ujung meja. Tetangga bertanya siapa yang bekerja di kota, dan adik menjawab dengan bangga.",
		"body_en": "Yesterday I framed the photo of you in your work uniform. Your sister wiped the glass three times until it shone. Now every time we eat, Mbak Sari is smiling at the end of the table. The neighbours ask who works in the city, and your sister answers with pride.",
		"replies": [
			{
				"label_id": "Sampai aku pulang, jaga meja makan itu.",
				"label_en": "Until I come home, look after that dining table.",
				"response_id": "Ibu akan menjaganya. Kursimu belum pernah kami pindahkan.",
				"response_en": "I will look after it. We have never moved your chair.",
			},
			{
				"label_id": "Kirim aku foto adik pakai seragam.",
				"label_en": "Send me a photo of her in her uniform.",
				"response_id": "Nanti Ibu minta bantuan Pak RT memotretnya. Adik sudah menyiapkan pose.",
				"response_en": "I will ask Pak RT to take the photo. She has already picked her pose.",
			},
		],
	},
	{
		"id": "letter_12",
		"title_id": "Surat 12 · Kapan Mbak Pulang?",
		"title_en": "Letter 12 · When Are You Coming Home?",
		"sender_id": "Adik",
		"sender_en": "Little Sister",
		"body_id": "Mbak, aku menghitung hari libur dan menanyakan kapan Mbak bisa pulang. Ibu bilang jangan memaksa. Jadi aku hanya bertanya sekali, lalu berjanji akan rajin. Kalau Mbak belum bisa pulang, titip cerita lewat surat ya. Aku mau mendengar tentang kota, tentang rumah majikan, dan tentang Mbak Sari yang sekarang.",
		"body_en": "Mbak, I am counting the holidays and asking when you can come home. Ibu says not to push you. So I will ask only once, then promise to study hard. If you cannot come home yet, send stories by letter. I want to hear about the city, about the employer's house, and about the Mbak Sari of now.",
		"replies": [
			{
				"label_id": "Belum tahu, tapi aku selalu rindu rumah.",
				"label_en": "I don't know yet, but I always miss home.",
				"response_id": "Aku juga rindu. Kalau rindu, aku lihat foto Mbak di meja makan. Ibu bilang itu sama dengan pelukan jarak jauh.",
				"response_en": "I miss you too. When I do, I look at your photo on the table. Ibu says that is like a long-distance hug.",
			},
			{
				"label_id": "Nanti kalau tabungan cukup, aku pulang.",
				"label_en": "When I've saved enough, I'll come home.",
				"response_id": "Aku akan menabung juga dari uang jajan. Nanti kita beli es kelapa di ujung gang seperti dulu.",
				"response_en": "I will save from my pocket money too. Then we will buy iced coconut at the end of the alley, like before.",
			},
		],
	},
]

static func get_letter(index: int) -> Dictionary:
	if index < 0 or index >= LETTERS.size():
		return {}
	return LETTERS[index]

static func get_letter_by_id(letter_id: String) -> Dictionary:
	for raw_letter in LETTERS:
		var letter: Dictionary = raw_letter
		if String(letter.get("id", "")) == letter_id:
			return letter
	return {}

static func get_letter_index(letter_id: String) -> int:
	for i in range(LETTERS.size()):
		if String((LETTERS[i] as Dictionary).get("id", "")) == letter_id:
			return i
	return -1

static func _goal_completed(save: Dictionary) -> bool:
	var unlocked: Array = save.get("unlocked_wishlist", [])
	return "kirim_kampung" in unlocked

static func completion_day(save: Dictionary) -> int:
	if not _goal_completed(save):
		return 0
	return maxi(1, int(save.get("remittance_completed_day", 0)))

static func unlocked_count(save: Dictionary, day: int) -> int:
	if not _goal_completed(save):
		return 0
	var start_day := completion_day(save)
	var current_day := maxi(1, day)
	var count := 0
	for i in range(LETTERS.size()):
		if current_day >= start_day + i * UNLOCK_INTERVAL_DAYS:
			count += 1
		else:
			break
	return count

static func unread_count(save: Dictionary, day: int) -> int:
	var unlocked := unlocked_count(save, day)
	var seen := clampi(int(save.get("letters_seen_count", 0)), 0, LETTERS.size())
	return maxi(0, unlocked - seen)

static func mark_seen(save: Dictionary, day: int) -> Dictionary:
	var unlocked := unlocked_count(save, day)
	if unlocked <= int(save.get("letters_seen_count", 0)):
		return {"ok": true, "changed": false, "save": save}
	var nxt := save.duplicate(true)
	nxt["letters_seen_count"] = unlocked
	return {"ok": true, "changed": true, "save": nxt}

static func get_reply_index(save: Dictionary, letter_id: String) -> int:
	var raw_replies: Variant = save.get("letters_replied", {})
	if typeof(raw_replies) != TYPE_DICTIONARY:
		return -1
	if not (raw_replies as Dictionary).has(letter_id):
		return -1
	return int((raw_replies as Dictionary)[letter_id])

static func reply(save: Dictionary, letter_id: String, reply_index: int, day: int) -> Dictionary:
	var letter := get_letter_by_id(letter_id)
	if letter.is_empty():
		return {"ok": false, "reason": "unknown_letter", "save": save}
	var index := get_letter_index(letter_id)
	if index >= unlocked_count(save, day):
		return {"ok": false, "reason": "letter_locked", "save": save}
	if get_reply_index(save, letter_id) >= 0:
		return {"ok": false, "reason": "already_replied", "save": save}
	var replies: Array = letter.get("replies", [])
	if reply_index < 0 or reply_index >= replies.size():
		return {"ok": false, "reason": "invalid_reply", "save": save}
	var nxt := save.duplicate(true)
	var next_replies: Dictionary = {}
	var raw_replies: Variant = nxt.get("letters_replied", {})
	if typeof(raw_replies) == TYPE_DICTIONARY:
		next_replies = (raw_replies as Dictionary).duplicate(true)
	next_replies[letter_id] = reply_index
	nxt["letters_replied"] = next_replies
	var mood_before := int(nxt.get("mood", 65))
	nxt["mood"] = clampi(mood_before + REPLY_MOOD_GAIN, 0, 100)
	var reply_dict: Dictionary = replies[reply_index]
	return {
		"ok": true,
		"save": nxt,
		"letter_id": letter_id,
		"reply_index": reply_index,
		"mood_before": mood_before,
		"mood_gain": int(nxt["mood"]) - mood_before,
		"mood_after": int(nxt["mood"]),
		"response_id": String(reply_dict.get("response_id", "")),
		"response_en": String(reply_dict.get("response_en", "")),
	}
