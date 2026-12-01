class_name ArtRTChatFeed
extends RefCounted

const GROUP_NAME_ID := "Grup Warga RT 04 / RW 02"
const GROUP_NAME_EN := "Neighborhood RT 04 Group"

const MEMBERS := {
	"pak_rt": {
		"name_id": "Pak RT Hendra",
		"name_en": "RT Chief Hendra",
		"badge_id": "Ketua RT",
		"badge_en": "RT Head",
		"avatar": "pak_rt",
		"color": "#1F4E38",
	},
	"ibu_melati": {
		"name_id": "Ibu Melati (Induk Kos)",
		"name_en": "Ibu Melati (Landlady)",
		"badge_id": "Induk Kos",
		"badge_en": "Landlady",
		"avatar": "ibu_melati",
		"color": "#7C3E20",
	},
	"ibu_tini": {
		"name_id": "Ibu Tini Warung",
		"name_en": "Ibu Tini (Warung)",
		"badge_id": "Warung Sembako",
		"badge_en": "Grocery Stall",
		"avatar": "ibu_tini",
		"color": "#8E44AD",
	},
	"bang_ojek": {
		"name_id": "Bang Jaka Ojek",
		"name_en": "Bang Jaka (Ojek)",
		"badge_id": "Warga RT",
		"badge_en": "Neighbor",
		"avatar": "bang_ojek",
		"color": "#D35400",
	},
	"pak_budi": {
		"name_id": "Pak Budi",
		"name_en": "Pak Budi",
		"badge_id": "Warga RT",
		"badge_en": "Neighbor",
		"avatar": "pak_budi",
		"color": "#2980B9",
	},
}

const SCHEDULED_MESSAGES := [
	# Day 1
	[
		{"sender": "pak_rt", "time": "06:30", "id": "Selamat pagi bapak ibu sekalian, mohon jangan lupa iuran sampah bulanan ya.", "en": "Good morning everyone, friendly reminder for our monthly waste collection fee."},
		{"sender": "ibu_melati", "time": "06:45", "id": "Siap Pak RT, nanti siang saya titipkan di pos.", "en": "Noted Pak RT, I'll drop it off at the post at noon."},
		{"sender": "ibu_tini", "time": "07:10", "id": "Pagi buibu, tempe mendoan dan kerupuk baru matang di warung monggo mampir.", "en": "Morning all, fresh warm tempeh and crackers just ready at the warung!"},
		{"sender": "bang_ojek", "time": "07:25", "id": "Tikungan gang melati agak basah licin tadi sehabis subuh, hati-hati yang naik motor.", "en": "Melati alley corner is a bit slick after dawn rain, please drive safely."},
	],
	# Day 2
	[
		{"sender": "pak_rt", "time": "07:00", "id": "Pemberitahuan: hari Minggu depan ada kerja bakti membersihkan selokan utama.", "en": "Notice: upcoming Sunday we will have community gutter cleaning."},
		{"sender": "pak_budi", "time": "07:20", "id": "Siap hadir Pak RT, saya bawakan cangkul cadangan dari rumah.", "en": "I will attend Pak RT, bringing spare shovels from home."},
		{"sender": "ibu_tini", "time": "07:45", "id": "Saya siapkan kopi hitam dan gorengan untuk bapak-bapak nanti.", "en": "I'll prepare black coffee and fritters for everyone."},
	],
	# Day 3
	[
		{"sender": "ibu_melati", "time": "06:50", "id": "Mbak Sari, terima kasih ya kemarin ruang depan kos dibersihkan kinclong sekali.", "en": "Mbak Sari, thank you for making the front patio sparkle yesterday!"},
		{"sender": "pak_budi", "time": "07:15", "id": "Wah Mbak Sari kerjanya memang rapi dan telaten, cucian batik saya juga halus.", "en": "Mbak Sari really does neat work, my batik laundry was pressed smoothly."},
		{"sender": "pak_rt", "time": "07:40", "id": "Alhamdulillah warga rukun dan saling membantu. Semangat bekerja semuanya!", "en": "Praise be, our community is harmonious and helpful. Have a blessed day!"},
	],
	# Day 4
	[
		{"sender": "bang_ojek", "time": "06:40", "id": "Ada kucing oranye nongkrong di atas jemuran siapa nih dekat gang 3 hehe.", "en": "Whose orange cat is hanging out atop the laundry rack near alley 3 haha."},
		{"sender": "ibu_tini", "time": "07:05", "id": "Aduh kucingnya Bu RT itu paling! Jangan diusir kasar ya Bang, kasih makan saja.", "en": "Oh that's Bu RT's cat! Don't shoo it harshly, give it a scrap."},
		{"sender": "ibu_melati", "time": "07:30", "id": "Untung pintu gerbang kos sudah dipasang gembok rapi, jemuran aman.", "en": "Good thing our boarding gate has a solid padlock, laundry is safe."},
	],
	# Day 5
	[
		{"sender": "pak_rt", "time": "06:30", "id": "Info PAM: aliran air mungkin mengecil sementara siang nanti ada perbaikan pipa.", "en": "Water utility notice: pressure may dip around noon due to pipe maintenance."},
		{"sender": "ibu_melati", "time": "06:55", "id": "Waduh untung ada tandon air cadangan, jadi anak-anak kos tetap bisa mandi.", "en": "Glad we have a backup water tank, boarding students can still shower smoothly."},
		{"sender": "bang_ojek", "time": "07:20", "id": "Siap tampung air dulu di ember pagi ini.", "en": "Filling buckets early this morning just in case."},
	],
	# Day 6
	[
		{"sender": "ibu_tini", "time": "07:15", "id": "Beras pandan wangi asli Cianjur baru datang 10 karung buibu, harga promo khusus tetangga.", "en": "Fresh harvest fragrant rice arrived 10 sacks, neighbor discount available."},
		{"sender": "pak_budi", "time": "07:35", "id": "Bungkus 1 karung ya Bu Tini, nanti sore saya ambil sepulang kantor.", "en": "Keep 1 sack for me Bu Tini, I'll pick it up after work."},
		{"sender": "pak_rt", "time": "08:00", "id": "Malam Minggu nanti pos ronda giliran blok B dan C ya.", "en": "Saturday night neighborhood watch turn goes to block B & C."},
	],
	# Day 7
	[
		{"sender": "pak_rt", "time": "06:30", "id": "Bismillah, kerja bakti pagi ini dimulai pukul 07.30 di lapangan pos ronda.", "en": "Bismillah, community cleanup starts at 07:30 around the guard post."},
		{"sender": "bang_ojek", "time": "06:50", "id": "Meluncur Pak RT, gerobak sampah sudah standby.", "en": "On my way Pak RT, the waste cart is standby."},
		{"sender": "ibu_melati", "time": "07:10", "id": "Mbak Sari nanti selesai shift ikut ngobrol di pos ya, banyak jajanan pasar.", "en": "Mbak Sari, join us at the post after shift, lots of traditional snacks!"},
	],
]

static func get_daily_feed(day: int, _tier_id: String = "kamar_kos", locale: String = "id") -> Array:
	var d_idx: int = posmod(maxi(1, day) - 1, SCHEDULED_MESSAGES.size())
	var raw_msgs: Array = SCHEDULED_MESSAGES[d_idx]
	var out: Array = []
	for rm in raw_msgs:
		var sid: String = String(rm.get("sender", "pak_rt"))
		var mem: Dictionary = MEMBERS.get(sid, MEMBERS["pak_rt"])
		out.append({
			"sender_id": sid,
			"sender_name": String(mem["name_en" if locale == "en" else "name_id"]),
			"badge": String(mem["badge_en" if locale == "en" else "badge_id"]),
			"avatar_icon": String(mem["avatar"]),
			"time": String(rm["time"]),
			"text": String(rm["en" if locale == "en" else "id"]),
		})
	return out

static func get_quick_replies(day: int, locale: String = "id") -> Array:
	var replies_id := [
		["[Siap] Terima kasih infonya Pak RT!", "[Aamiin] Semangat beraktivitas semuanya!"],
		["[Hadir] Siap hadir kerja bakti, berkah!", "[Sore] Terima kasih Bu Tini, nanti mampir."],
		["[Syukur] Alhamdulillah, senang bisa bantu!", "[Semangat] Semangat bekerja bapak ibu!"],
		["[Hehe] Iya kucingnya lucu tapi usil ya.", "[Aman] Siap, jemuran sudah dipastikan aman."],
		["[Untung] Untung sudah siap tandon air!", "[Noted] Terima kasih infonya Pak RT."],
		["[Mantap] Siap Bu Tini, berasnya pulen!", "[Siap] Pos ronda malam minggu standby."],
		["[Kompak] Semangat gotong royong warga RT 04!", "[Merapat] Segera merapat setelah selesai tugas."],
	]
	var replies_en := [
		["[Noted] Thanks for the info Pak RT!", "[Amen] Wishing everyone a productive day!"],
		["[Attending] I will join cleanup, stay healthy!", "[Later] Thank you Bu Tini, will drop by."],
		["[Grateful] Glad to help our neighborhood!", "[Courage] Wishing everyone smooth work today!"],
		["[Haha] Cute but mischievous cat indeed.", "[Secured] Secured patio already, thanks!"],
		["[Relief] Glad backup water was ready!", "[Noted] Thanks for prompt notice Pak RT."],
		["[Order] Sounds great Bu Tini, 1 sack please!", "[Standby] Guard post shift noted."],
		["[Teamwork] Great community spirit RT 04!", "[Joining] Joining right after chores."],
	]
	var d_idx: int = posmod(maxi(1, day) - 1, replies_id.size())
	return replies_en[d_idx] if locale == "en" else replies_id[d_idx]
