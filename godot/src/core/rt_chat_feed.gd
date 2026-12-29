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
	"mbak_dewi": {
		"name_id": "Mbak Dewi (Sesama ART)",
		"name_en": "Mbak Dewi (Fellow ART)",
		"badge_id": "Sesama ART",
		"badge_en": "Fellow Housekeeper",
		"avatar": "mbak_dewi",
		"color": "#B56576",
	},
	"kurir_paket": {
		"name_id": "Kurir Paket",
		"name_en": "Parcel Courier",
		"badge_id": "Kurir RT",
		"badge_en": "Local Courier",
		"avatar": "kurir_paket",
		"color": "#3D6B8C",
	},
	"kakak_maya": {
		"name_id": "Kakak Maya",
		"name_en": "Kakak Maya",
		"badge_id": "Pelajar",
		"badge_en": "Student",
		"avatar": "kakak_maya",
		"color": "#5F7A3F",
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
	# Day 8
	[
		{"sender": "mbak_dewi", "time": "06:40", "id": "Kabar baik! Aku lolos wawancara kerja di perumahan baru. Terima kasih sudah membantu latihan ya.", "en": "Good news! I passed my interview at the new housing complex. Thank you for helping me practice."},
		{"sender": "ibu_melati", "time": "06:55", "id": "Alhamdulillah, selamat Mbak Dewi! Kerja yang telaten pasti membuahkan hasil.", "en": "Alhamdulillah, congratulations Mbak Dewi! Careful work always bears fruit."},
		{"sender": "pak_rt", "time": "07:15", "id": "Selamat ya, besok mampir ke pos sebentar. Warga baru boleh mengurus surat domisili di sini.", "en": "Congratulations. Drop by the post tomorrow; new residents can register their address here."},
	],
	# Day 9
	[
		{"sender": "kurir_paket", "time": "07:00", "id": "Minggu ini puncak paket. Kalau ada warga yang belum menerima, kirim nomor rumahnya ke grup ya.", "en": "This week is peak parcel season. If anyone is still waiting for a delivery, send your house number to the group."},
		{"sender": "pak_budi", "time": "07:20", "id": "Nomor 14 belum terima, Bang. Nanti sore aku di rumah.", "en": "Number 14 has not received anything yet. I will be home late afternoon."},
		{"sender": "ibu_tini", "time": "07:40", "id": "Nomor 7 juga titip pesan, katanya beli beras dan minyak goreng.", "en": "Number 7 left word: one bag of rice and a bottle of cooking oil."},
	],
	# Day 10
	[
		{"sender": "kakak_maya", "time": "07:10", "id": "Teman-teman RT 04, kelas kami mengadakan pameran daur ulang minggu ini. Pintu terbuka untuk warga.", "en": "RT 04 friends, my class is holding a recycling exhibition this week. The doors are open to the neighborhood."},
		{"sender": "ibu_melati", "time": "07:30", "id": "Wah bagus sekali, nanti anak-anak kos saya ajak datang ya.", "en": "How wonderful, I will bring my boarders along."},
		{"sender": "pak_rt", "time": "07:50", "id": "Kegiatan anak muda yang positif begini harus didukung. Foto-fotonya jangan lupa dibagikan!", "en": "Positive youth events like this deserve support. Share some photos afterward!"},
	],
	# Day 11
	[
		{"sender": "pak_rt", "time": "06:30", "id": "Pemberitahuan: besok pagi air akan mengecil karena pipa di gang dibersihkan. Mohon tampung air lebih awal.", "en": "Notice: water pressure will drop tomorrow morning while the alley pipes are cleaned. Please store water early."},
		{"sender": "ibu_melati", "time": "06:45", "id": "Siap Pak, tandon kos sudah saya isi. Siapa punya ember cadangan bisa mampir.", "en": "Got it, the boarding house tank is full. Anyone who needs extra buckets can stop by."},
		{"sender": "bang_ojek", "time": "07:10", "id": "Saya bantu tutup sebagian jalan masuk gang pagi nanti, biar mobil tangki lewat lancar.", "en": "I will help keep part of the alley entrance clear tomorrow so the tanker can get through."},
	],
	# Day 12
	[
		{"sender": "ibu_tini", "time": "07:00", "id": "Rempah segar baru datang: jahe, kunyit, serai. Boleh titip pesan dulu, nanti sore saya pisahkan.", "en": "Fresh spices just arrived: ginger, turmeric, lemongrass. You can leave orders now and I will set them aside this afternoon."},
		{"sender": "ibu_melati", "time": "07:20", "id": "Boleh titip 100 gram jahe dan 50 gram kunyit untuk wedang malam ya Bu.", "en": "Please set aside 100 grams of ginger and 50 grams of turmeric for evening tea."},
		{"sender": "pak_budi", "time": "07:45", "id": "Kalau ada serai, saya pesan 2 ikat. Mau untuk bumbu ikan.", "en": "If there is lemongrass, I would like 2 bundles for fish seasoning."},
	],
	# Day 13
	[
		{"sender": "bang_ojek", "time": "06:50", "id": "Info jalan: perbaikan aspal di tikungan depan gang mulai hari ini. Motor besar sebaiknya lewat jalur belakang.", "en": "Road notice: asphalt repairs start at the corner today. Larger motorbikes should use the back route."},
		{"sender": "pak_rt", "time": "07:10", "id": "Terima kasih Bang. Warga yang mengantar anak sekolah mohon berangkat 10 menit lebih awal.", "en": "Thanks Bang. Neighbors taking children to school should leave 10 minutes earlier."},
		{"sender": "kakak_maya", "time": "07:30", "id": "Siap Pak RT, aku sudah bilang ke teman-teman kalau tikungan itu belum bisa dilewati ramai-ramai.", "en": "Noted Pak RT, I already told my friends not to crowd that corner."},
	],
	# Day 14
	[
		{"sender": "ibu_melati", "time": "07:10", "id": "Terima kasih ya, rumah kos sudah bersih dan rapi. Anak-anak juga jadi ikut menjaga.", "en": "Thank you, the boarding house is clean and tidy. The boarders are learning to keep it that way too."},
		{"sender": "mbak_dewi", "time": "07:25", "id": "Aku belajar bikin catatan pengeluaran sederhana. Ternyata uang kecil yang tercatat tidak mudah hilang.", "en": "I have started keeping a simple spending notebook. Small expenses stop slipping away once you write them down."},
		{"sender": "ibu_tini", "time": "07:45", "id": "Benar sekali. Saya juga catat pemasukan warung tiap malam, biar tidak bingung waktu kulakan.", "en": "Very true. I record the warung's sales every night so restocking is never a guess."},
	],
	# Day 15
	[
		{"sender": "pak_rt", "time": "06:40", "id": "Bohlam lampu gang dekat pos ronda mati sejak kemarin. Malam ini saya pasang yang baru, mohon ada yang bantu pegang tangga.", "en": "The alley lamp near the guard post has been out since yesterday. I'll fit a new bulb tonight, and I could use someone to steady the ladder."},
		{"sender": "bang_ojek", "time": "06:55", "id": "Siap Pak RT, saya bawa tangga lipat dari bengkel. Sekalian saya cek kabelnya.", "en": "Count me in Pak RT, I'll bring a folding ladder from the workshop and check the wiring too."},
		{"sender": "ibu_tini", "time": "07:20", "id": "Nanti saya antar teh hangat dan gorengan ke pos. Biar yang kerja malam tidak kedinginan.", "en": "I'll bring warm tea and fritters to the post so nobody works cold tonight."},
	],
	# Day 16
	[
		{"sender": "ibu_tini", "time": "06:50", "id": "Bibit cabai rawit dan tomat dari polybag saya sudah tumbuh subur. Saya bagi gratis untuk warga yang mau menanam di rumah.", "en": "The chili and tomato seedlings I started in polybags are thriving. I'm sharing them free with neighbors who'd like to grow some at home."},
		{"sender": "ibu_melati", "time": "07:10", "id": "Wah, boleh saya ambil tiga bibit cabai? Pot di teras kos sudah kosong sejak kemarin.", "en": "Lovely, may I take three chili seedlings? The pots on the boarding porch have been empty since yesterday."},
		{"sender": "pak_budi", "time": "07:35", "id": "Saya titip dua bibit tomat ya Bu. Nanti saya rawat di belakang rumah dan bagi hasilnya.", "en": "Please set aside two tomato seedlings. I'll tend them behind the house and share the harvest."},
	],
	# Day 17
	[
		{"sender": "kakak_maya", "time": "07:05", "id": "Teman-teman, di pos ronda sekarang ada rak tukar-baca. Bawa satu buku, pinjam satu buku. Minggu ini tema masakan Nusantara.", "en": "Everyone, there's now a book-swap shelf at the guard post. Bring one book, borrow one book. This week's theme is Indonesian cooking."},
		{"sender": "ibu_melati", "time": "07:25", "id": "Saya sumbang buku resep kue lama, masih lengkap sampai halaman catatan gula.", "en": "I'll donate an old cake recipe book; it's still complete, right down to the sugar notes."},
		{"sender": "mbak_dewi", "time": "07:50", "id": "Aku bawa novel tipis, lumayan buat teman istirahat siang.", "en": "I'll bring a slim novel, perfect company for a lunch break."},
	],
	# Day 18
	[
		{"sender": "pak_rt", "time": "07:00", "id": "Minggu pagi koperasi RT membuka pasar murah. Sayur, telur, dan minyak dijual dengan harga warga, mulai pukul tujuh.", "en": "Sunday morning the RT co-op opens its affordable market. Vegetables, eggs and oil at neighbor prices from seven o'clock."},
		{"sender": "ibu_tini", "time": "07:20", "id": "Saya ikut jaga lapak sayur. Hasil kebun Ibu Sari juga ikut kami jual.", "en": "I'll help run the vegetable stall. Ibu Sari's garden harvest will be on sale with us too."},
		{"sender": "pak_budi", "time": "07:45", "id": "Saya bawa meja lipat dan terpal. Kalau hujan, kita pindah ke balai warga.", "en": "I'll bring folding tables and a tarp. If it rains, we'll move to the community hall."},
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
		["[Selamat] Semoga sukses di tempat baru, Mbak Dewi!", "[Aamiin] Kerja telaten pasti berbuah manis."],
		["[Siap] Nomor rumah saya sudah dikirim, terima kasih Bang!", "[Aman] Paket rutin selalu datang sore."],
		["[Seru] Pameran anak-anak pasti ramai, nanti saya datang!", "[Mantap] Generasi muda kreatif!"],
		["[Siap] Tandon sudah diisi, terima kasih infonya!", "[Bantu] Saya bisa bantu jaga jalan masuk."],
		["[Pesan] Jahe 200 gram dan serai 1 ikat, Bu!", "[Wangi] Wedang jahe cocok untuk malam hujan."],
		["[Hati-hati] Terima kasih infonya Bang!", "[Berangkat] Siap berangkat lebih pagi."],
		["[Setuju] Mencatat pengeluaran bikin lebih hemat!", "[Semangat] Saling ingatkan ya warga!"],
		["[Siap] Saya bantu pegang tangga ya Pak!", "[Manis] Teh hangatnya ditunggu Bu Tini!"],
		["[Asyik] Boleh saya ambil satu bibit cabai?", "[Menanam] Menanam bareng warga, seru!"],
		["[Seru] Saya bawa buku resep favorit ke pos!", "[Terima kasih] Rak tukar-baca sangat membantu!"],
		["[Siap] Saya datang pagi bantu merapikan meja!", "[Mantap] Pasar minggu pagi selalu dinanti!"],
	]
	var replies_en := [
		["[Noted] Thanks for the info Pak RT!", "[Amen] Wishing everyone a productive day!"],
		["[Attending] I will join cleanup, stay healthy!", "[Later] Thank you Bu Tini, will drop by."],
		["[Grateful] Glad to help our neighborhood!", "[Courage] Wishing everyone smooth work today!"],
		["[Haha] Cute but mischievous cat indeed.", "[Secured] Secured patio already, thanks!"],
		["[Relief] Glad backup water was ready!", "[Noted] Thanks for prompt notice Pak RT."],
		["[Order] Sounds great Bu Tini, 1 sack please!", "[Standby] Guard post shift noted."],
		["[Teamwork] Great community spirit RT 04!", "[Joining] Joining right after chores."],
		["[Congrats] Good luck at your new place, Mbak Dewi!", "[Amen] Careful work always bears sweet fruit."],
		["[Noted] I sent my house number, thanks Bang!", "[All set] Our regular parcels usually arrive in the afternoon."],
		["[Lovely] I will come by for the kids' exhibition!", "[Impressive] Creative young minds!"],
		["[Ready] The water tank is filled, thanks for the notice!", "[Helpful] I can help keep the entrance clear."],
		["[Order] 200 grams of ginger and 1 bundle of lemongrass, Bu!", "[Cozy] Ginger tea is perfect on a rainy night."],
		["[Careful] Thanks for the warning Bang!", "[Leaving early] I will head out earlier."],
		["[Agreed] Writing down expenses helps us save!", "[Inspiring] Let's remind each other, neighbors!"],
		["[Ready] I can hold the ladder, Pak!", "[Sweet] Looking forward to the warm tea, Bu Tini!"],
		["[Lovely] Could I take one chili seedling?", "[Growing] Planting together with neighbors sounds fun!"],
		["[Fun] I'll bring my favorite recipe book to the post!", "[Thanks] The book-swap shelf is a great idea!"],
		["[Ready] I'll come early to help set up the tables!", "[Great] Sunday morning market is always worth waking up for!"],
	]
	var d_idx: int = posmod(maxi(1, day) - 1, replies_id.size())
	return replies_en[d_idx] if locale == "en" else replies_id[d_idx]
