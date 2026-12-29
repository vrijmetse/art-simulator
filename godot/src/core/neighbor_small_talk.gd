class_name ArtNeighborSmallTalk
extends RefCounted

const LINES := {
	"ibu_melati": [
		{"tag": "morning", "key": "morning", "id": "Pagi, Mbak. Wedang jahe sudah hangat di meja.", "en": "Morning. The ginger brew is warm on the table."},
		{"tag": "day", "key": "day", "id": "Bumbu dapur habis? Aku punya cadangan di lemari.", "en": "Out of spices? I keep a spare in the cupboard."},
		{"tag": "evening", "key": "evening", "id": "Sore begini enak menyapu teras sambil mendengar burung.", "en": "Dusk is lovely for sweeping the porch and listening to birds."},
		{"tag": "rain", "key": "rain", "id": "Hujan turun; minum jahe hangat supaya badan tidak meriang.", "en": "It is raining; have warm ginger so you do not catch a chill."},
		{"tag": "any", "key": "any", "id": "Terima kasih sudah rajin menyapa tetangga, ya.", "en": "Thank you for greeting the neighbors so warmly."},
	],
	"mbak_dewi": [
		{"tag": "morning", "key": "morning", "id": "Pagi, Mbak! Sarapanmu apa hari ini?", "en": "Morning! What are you having for breakfast?"},
		{"tag": "day", "key": "day", "id": "Aku baru mulai menabung mingguan. Sedikit-sedikit jadi bukit.", "en": "I just started weekly savings. Little by little it adds up."},
		{"tag": "evening", "key": "evening", "id": "Sore begini paling enak jalan kaki keliling gang.", "en": "Evening is the best time for a walk around the lane."},
		{"tag": "rain", "key": "rain", "id": "Jemuranku masih di belakang; semoga lekas kering.", "en": "My laundry is still out back; hoping it dries soon."},
		{"tag": "any", "key": "any", "id": "Kalau kelebihan sayur, aku titipkan ke Bu Melati, ya.", "en": "If I have extra greens, I will leave them with Bu Melati."},
	],
	"pak_rt": [
		{"tag": "morning", "key": "morning", "id": "Pagi, warga. Kerja bakti Minggu pagi, ya.", "en": "Morning, everyone. Community cleanup is Sunday morning."},
		{"tag": "day", "key": "day", "id": "Surat pengantar bisa aku tanda tangani siang ini.", "en": "I can sign errand letters at noon today."},
		{"tag": "evening", "key": "evening", "id": "Ronda malam mulai jam sepuluh. Cek jadwalmu, ya.", "en": "Night watch starts at ten. Check your slot."},
		{"tag": "rain", "key": "rain", "id": "Pos ronda sudah bertenda, tapi tetap hati-hati.", "en": "The guard post has a roof, but stay careful anyway."},
		{"tag": "any", "key": "any", "id": "Lapor ke RT kalau ada tamu menginap, ya.", "en": "Let the RT know if a guest stays overnight."},
	],
	"pak_agus": [
		{"tag": "morning", "key": "morning", "id": "Motor sudah aku panaskan. Mau ikut ke pasar?", "en": "I have warmed up the bike. Want a ride to the market?"},
		{"tag": "day", "key": "day", "id": "Jadi orang tua harus sabar dan pandai mengatur uang.", "en": "Parenthood takes patience and careful money sense."},
		{"tag": "evening", "key": "evening", "id": "Anak-anak sedang kerja kelompok di teras.", "en": "The kids are doing a group assignment on the porch."},
		{"tag": "rain", "key": "rain", "id": "Mantol ada di jok belakang; ambil kalau perlu.", "en": "My raincoat is under the seat; take it if you need."},
		{"tag": "any", "key": "any", "id": "Kunci motor sering hilang kalau ditaruh sembarangan.", "en": "Motor keys vanish if left lying around."},
	],
	"pak_budi": [
		{"tag": "morning", "key": "morning", "id": "Pagi. Suara ayam itu tanda masih diberi rezeki.", "en": "Morning. Roosters mean we are still blessed."},
		{"tag": "day", "key": "day", "id": "Tadi pagar gang yang goyang sudah aku perbaiki.", "en": "I fixed the wobbly lane fence earlier."},
		{"tag": "evening", "key": "evening", "id": "Sore ini ada pertemuan karang taruna di balai.", "en": "The youth group meets at the hall tonight."},
		{"tag": "rain", "key": "rain", "id": "Hujan bikin lutut pegal; minum air hangat, ya.", "en": "Rain makes my knees ache; warm water helps."},
		{"tag": "any", "key": "any", "id": "Kampung aman kalau semua saling sapa.", "en": "A neighborhood stays safe when people greet each other."},
	],
	"pak_hendra": [
		{"tag": "morning", "key": "morning", "id": "Pagi. Koran sudah di meja depan?", "en": "Morning. Is the paper on the front table?"},
		{"tag": "day", "key": "day", "id": "Rapat siang ini harus selesai sebelum hujan turun.", "en": "This noon meeting must end before the rain."},
		{"tag": "evening", "key": "evening", "id": "Aku pulang lebih awal; jalanan sudah mulai padat.", "en": "I am home early; the roads are filling up."},
		{"tag": "rain", "key": "rain", "id": "Jalan protokol biasanya banjir kalau hujan deras.", "en": "Main roads usually flood in heavy rain."},
		{"tag": "any", "key": "any", "id": "Istirahat cukup lebih penting daripada lembur terus.", "en": "Enough rest matters more than endless overtime."},
	],
	"kakak_nadine": [
		{"tag": "morning", "key": "morning", "id": "Pagi. Kopiku tanpa gula, ya.", "en": "Morning. Black coffee for me, please."},
		{"tag": "day", "key": "day", "id": "Klien datang sore ini; ruang tamu harus wangi.", "en": "A client visits this afternoon; the lounge must smell fresh."},
		{"tag": "evening", "key": "evening", "id": "Aku ikut kelas yoga di taman sore ini.", "en": "I am joining a yoga class in the park this evening."},
		{"tag": "rain", "key": "rain", "id": "Hujan bikin jalanan macet; kabari kalau aku telat.", "en": "Rain makes traffic slow; tell me if I am late."},
		{"tag": "any", "key": "any", "id": "Tadi pasar ramai; sayurnya masih segar.", "en": "The market was busy; the greens were fresh."},
	],
	"kakak_maya": [
		{"tag": "morning", "key": "morning", "id": "Tumben pagi-pagi sudah rapi. Mau ke mana?", "en": "You are ready early. Where are you headed?"},
		{"tag": "day", "key": "day", "id": "Paket untuk posyandu sudah aku siapkan.", "en": "I have packed the supplies for the clinic."},
		{"tag": "evening", "key": "evening", "id": "Gang kita aman kalau semua ikut ronda.", "en": "Our lane stays safe when everyone takes a watch."},
		{"tag": "rain", "key": "rain", "id": "Bawa jaket kalau ke halte; anginnya dingin.", "en": "Take a jacket to the stop; the wind is chilly."},
		{"tag": "any", "key": "any", "id": "Aku belajar masak rendang, tapi belum berani.", "en": "I am learning to cook rendang, but not brave enough yet."},
	],
	"ibu_sari": [
		{"tag": "morning", "key": "morning", "id": "Pagi! Mobil sampah lewat sekitar jam tujuh.", "en": "Morning! The garbage truck passes around seven."},
		{"tag": "day", "key": "day", "id": "Sore ada senam di lapangan; ikut, yuk?", "en": "There is exercise at the field later; join us?"},
		{"tag": "evening", "key": "evening", "id": "Aku titip anak sebentar kalau rapat RT mulai.", "en": "Mind my child briefly when the RT meeting starts."},
		{"tag": "rain", "key": "rain", "id": "Payung dan jas hujan sudah di teras.", "en": "Umbrellas and raincoats are on the porch."},
		{"tag": "any", "key": "any", "id": "Tetangga baru di ujung gang ramah sekali.", "en": "The new neighbors at the lane's end are very kind."},
	],
	"ibu_tini": [
		{"tag": "morning", "key": "morning", "id": "Warung baru buka; kopi dan gorengan masih hangat.", "en": "The shop just opened; coffee and fritters are hot."},
		{"tag": "day", "key": "day", "id": "Beras pulen panen baru datang pagi ini.", "en": "Fresh harvest rice arrived this morning."},
		{"tag": "evening", "key": "evening", "id": "Warung mulai sepi; waktunya bersih-bersih meja.", "en": "The shop is quieting down; time to wipe the tables."},
		{"tag": "rain", "key": "rain", "id": "Kalau hujan, gorengan laris buat teman kopi.", "en": "In the rain, fritters fly off the shelf with coffee."},
		{"tag": "any", "key": "any", "id": "Kurang uang? Catat dulu di buku, ya.", "en": "Short on cash? Put it on the tab for now."},
	],
	"bang_ojek": [
		{"tag": "morning", "key": "morning", "id": "Pagi, Mbak! Jalanan masih lancar.", "en": "Morning! The roads are clear."},
		{"tag": "day", "key": "day", "id": "Tadi antar galon; lumayan buat bensin.", "en": "Delivered water jugs earlier; covers fuel."},
		{"tag": "evening", "key": "evening", "id": "Jam pulang kerja ramai; pesan ojek lebih awal.", "en": "Evening rush is busy; book a ride early."},
		{"tag": "rain", "key": "rain", "id": "Hujan begini sepi, tapi aku tetap jalan.", "en": "Rain keeps it quiet, but I keep riding."},
		{"tag": "any", "key": "any", "id": "Mau ke pasar? Bilang saja.", "en": "Need the market? Just say so."},
	],
	"kurir_paket": [
		{"tag": "morning", "key": "morning", "id": "Paket untuk Blok C sudah aku muat semua.", "en": "All parcels for Block C are loaded."},
		{"tag": "day", "key": "day", "id": "Tadi ada paket salah alamat, untung bisa ditukar.", "en": "A parcel was misdelivered; we swapped it."},
		{"tag": "evening", "key": "evening", "id": "Rute terakhirku di ujung perumahan.", "en": "My last stop is at the end of the estate."},
		{"tag": "rain", "key": "rain", "id": "Paket aku bungkus plastik dua lapis.", "en": "I double-wrap parcels in plastic when it rains."},
		{"tag": "any", "key": "any", "id": "Biasanya aku lewat sini sekitar jam dua.", "en": "I usually pass here around two."},
	],
	"adik_bima": [
		{"tag": "morning", "key": "morning", "id": "Kak, aku berangkat sekolah dulu, ya!", "en": "I am off to school!"},
		{"tag": "day", "key": "day", "id": "Tadi aku dapat nilai bagus di kelas.", "en": "I got a good mark in class today."},
		{"tag": "evening", "key": "evening", "id": "Kak, lihat layang-layangku di atas sawah!", "en": "Look at my kite over the fields!"},
		{"tag": "rain", "key": "rain", "id": "Hujan begini bisa bikin kapal dari daun.", "en": "Rain like this is perfect for leaf boats."},
		{"tag": "any", "key": "any", "id": "Kalau lewat, jangan lupa sapa, ya!", "en": "Say hello when you pass by!"},
	],
	"anak_sekolah": [
		{"tag": "morning", "key": "morning", "id": "Sudah siap seragam? Aku tunggu di gerbang.", "en": "Uniform ready? I will wait at the gate."},
		{"tag": "day", "key": "day", "id": "Matematika tadi susah, tapi seru.", "en": "Math was hard today, but fun."},
		{"tag": "evening", "key": "evening", "id": "Aku ikut belajar kelompok di rumah Bu Tini.", "en": "I am joining a study group at Bu Tini's."},
		{"tag": "rain", "key": "rain", "id": "Payungku ketinggalan; aku pinjam payung Bu RT.", "en": "Forgot my umbrella; borrowed the RT chair's."},
		{"tag": "any", "key": "any", "id": "Doakan ujian besok lancar, ya.", "en": "Wish me luck on tomorrow's test."},
	],
	"ibu_citra": [
		{"tag": "morning", "key": "morning", "id": "Pagi. Taman sudah disiram?", "en": "Morning. Have the garden beds been watered?"},
		{"tag": "day", "key": "day", "id": "Teh di beranda paling enak diminum siang ini.", "en": "Tea on the veranda is perfect this noon."},
		{"tag": "evening", "key": "evening", "id": "Aku menyiapkan kue untuk tamu malam ini.", "en": "I am setting out cookies for tonight's guests."},
		{"tag": "rain", "key": "rain", "id": "Tolong tutup jendela ruang tengah, ya.", "en": "Please close the living-room windows."},
		{"tag": "any", "key": "any", "id": "Kerja rapi seperti biasa, ya.", "en": "Lovely work as always."},
	],
}

const FALLBACK_LINES := [
	{"tag": "morning", "key": "morning", "id": "Pagi! Jalanan masih sepi dan segar.", "en": "Morning! The lane is still quiet and fresh."},
	{"tag": "day", "key": "day", "id": "Siang ini panas; jangan lupa minum.", "en": "It is hot at noon; remember to drink water."},
	{"tag": "evening", "key": "evening", "id": "Sore sudah turun; waktunya pulang.", "en": "Evening is here; time to head home."},
	{"tag": "rain", "key": "rain", "id": "Hujan turun; berteduh dulu sebentar.", "en": "It is raining; take shelter for a bit."},
	{"tag": "any", "key": "any", "id": "Sapa tetangga kalau lewat, ya.", "en": "Say hello to neighbors as you pass."},
]

const SEASONAL_LINES := {
	"ibu_melati": [
		{"tag": "ramadhan", "key": "ramadhan", "id": "Bulan puasa, dapurku menyalakan kompor lebih pagi. Sahur jangan sampai terlewat, ya.", "en": "In the fasting month my stove is lit earlier. Don't miss sahur."},
		{"tag": "lebaran", "key": "lebaran", "id": "Maaf lahir dan batin, Mbak. Kalau pulang kampung, titip salam untuk keluarga.", "en": "Forgive my faults, inside and out. If you go home, pass my greetings to your family."},
	],
	"mbak_dewi": [
		{"tag": "ramadhan", "key": "ramadhan", "id": "Ngabuburit di gang sambil menunggu azan memang hangat. Aku bawa kurma, mau satu?", "en": "Waiting for the call to prayer in the lane feels warm. I brought dates, want one?"},
		{"tag": "lebaran", "key": "lebaran", "id": "Aku sudah siapkan baju baru untuk silaturahmi. Semoga kita bisa berkumpul semua.", "en": "I have a new outfit ready for visiting. I hope we can all gather."},
	],
	"pak_rt": [
		{"tag": "ramadhan", "key": "ramadhan", "id": "Jadwal ronda malam kami geser supaya warga bisa tarawih dan sahur dengan tenang.", "en": "I shifted the night-watch roster so everyone can pray and eat sahur in peace."},
		{"tag": "lebaran", "key": "lebaran", "id": "Pintu rumah warga terbuka untuk siapa pun yang mau bersilaturahmi. Jangan sungkan.", "en": "Everyone's door is open for visits. Please don't hesitate."},
	],
	"pak_agus": [
		{"tag": "ramadhan", "key": "ramadhan", "id": "Setelah maghrib aku suka jalan keliling kampung. Suasananya sejuk dan ramai.", "en": "After sunset I like to stroll around the village. It is cool and lively."},
		{"tag": "lebaran", "key": "lebaran", "id": "Mobil dan motor sudah dicuci untuk perjalanan mudik. Hati-hati di jalan, ya.", "en": "The car and bike are washed for the trip home. Travel safely."},
	],
	"pak_budi": [
		{"tag": "ramadhan", "key": "ramadhan", "id": "Sayur segar paling cepat habis menjelang buka puasa. Aku simpan beberapa ikat untuk warga.", "en": "Fresh greens sell fastest before the evening meal. I keep a few bunches for neighbors."},
		{"tag": "lebaran", "key": "lebaran", "id": "Ketupat dan opor sudah siap. Yang mau mampir, pintu belakang selalu terbuka.", "en": "Ketupat and coconut curry are ready. If you'd like to visit, the back door is always open."},
	],
	"pak_hendra": [
		{"tag": "ramadhan", "key": "ramadhan", "id": "Aku suka suara beduk menjelang maghrib; jadi ingat kampung waktu kecil.", "en": "I love the drum before sunset; it reminds me of the village when I was small."},
		{"tag": "lebaran", "key": "lebaran", "id": "Maaf kalau selama ini ada salah kata. Semoga Lebaran membawa ketenangan untuk kita.", "en": "I'm sorry for any careless words. May Lebaran bring calm to all of us."},
	],
	"kakak_nadine": [
		{"tag": "ramadhan", "key": "ramadhan", "id": "Aku belajar menahan diri dan lebih sabar. Ternyata itu pelajaran yang berguna setiap hari.", "en": "I am learning restraint and patience. Those lessons are useful every day."},
		{"tag": "lebaran", "key": "lebaran", "id": "Aku ambil cuti untuk pulang. Tidak sabar bertemu keponakan-keponakan di rumah.", "en": "I'm taking leave to go home. I can't wait to see my nieces and nephews."},
	],
	"kakak_maya": [
		{"tag": "ramadhan", "key": "ramadhan", "id": "Jadwal belajar anak-anak aku ubah supaya mereka sempat berbuka bersama keluarga.", "en": "I move the kids' study time so they can break the fast with family."},
		{"tag": "lebaran", "key": "lebaran", "id": "Terima kasih sudah jadi tetangga yang baik. Semoga tahun ini penuh keberkahan.", "en": "Thank you for being such a good neighbor. May this year be full of blessings."},
	],
	"ibu_sari": [
		{"tag": "ramadhan", "key": "ramadhan", "id": "Kue basah sudah aku siapkan untuk tetangga yang datang bersilaturahmi nanti.", "en": "I've prepared little cakes for neighbors who come visiting later."},
		{"tag": "lebaran", "key": "lebaran", "id": "Kalau ada yang tidak sempat pulang kampung, mari merayakan bersama di sini.", "en": "If anyone can't make it home, let's celebrate here together."},
	],
	"ibu_tini": [
		{"tag": "ramadhan", "key": "ramadhan", "id": "Es dan minuman manis paling laris menjelang buka. Tapi jangan lupa minum air putih.", "en": "Iced drinks sell fastest before sunset. Don't forget water too."},
		{"tag": "lebaran", "key": "lebaran", "id": "Warung tutup dua hari untuk Lebaran, ya. Setelah itu buka lagi seperti biasa.", "en": "The stall closes for two days over Lebaran. Then it's back to normal."},
	],
	"bang_ojek": [
		{"tag": "ramadhan", "key": "ramadhan", "id": "Saya antar penumpang pulang kerja sebelum maghrib. Harus ekstra sabar di jalan.", "en": "I take riders home from work before sunset. I need extra patience on the road."},
		{"tag": "lebaran", "key": "lebaran", "id": "Tidak bisa pulang tahun ini, tapi saya masih bisa antar warga bersilaturahmi.", "en": "I can't go home this year, but I can still take neighbors visiting."},
	],
	"kurir_paket": [
		{"tag": "ramadhan", "key": "ramadhan", "id": "Paket makanan dan baju Lebaran mulai ramai minggu ini. Semua aku antar sampai tujuan.", "en": "Food parcels and Lebaran clothes are picking up this week. I deliver every one."},
		{"tag": "lebaran", "key": "lebaran", "id": "Terima kasih sudah sabar menunggu paket. Selamat Lebaran untuk seluruh keluarga.", "en": "Thanks for waiting patiently for your parcels. Happy Lebaran to the whole family."},
	],
	"adik_bima": [
		{"tag": "ramadhan", "key": "ramadhan", "id": "Aku ikut tarawih di musholla kalau sudah selesai belajar. Seru ramainya!", "en": "I join the evening prayers at the musholla after homework. It's so lively!"},
		{"tag": "lebaran", "key": "lebaran", "id": "Aku sudah belajar salam dan minta maaf ke teman-teman. Seru!", "en": "I've practiced greeting and apologizing to my friends. It's fun!"},
	],
	"anak_sekolah": [
		{"tag": "ramadhan", "key": "ramadhan", "id": "Sekolah selesai lebih awal bulan ini. Aku langsung pulang supaya tidak telat berbuka.", "en": "School ends earlier this month. I head home so I'm not late for iftar."},
		{"tag": "lebaran", "key": "lebaran", "id": "Aku sudah latihan lagu untuk acara silaturahmi RT nanti.", "en": "I've practiced a song for the neighborhood gathering later."},
	],
	"ibu_citra": [
		{"tag": "ramadhan", "key": "ramadhan", "id": "Aku lebih suka sahur sederhana dan berbuka dengan porsi kecil. Badan jadi ringan.", "en": "I prefer a simple sahur and a light break of fast. It keeps me light."},
		{"tag": "lebaran", "key": "lebaran", "id": "Keluarga besar akan berkumpul di rumah. Aku sudah mulai memasak dari kemarin.", "en": "The whole family is gathering at home. I started cooking yesterday."},
	],
}

const SEASONAL_FALLBACK_LINES := [
	{"tag": "ramadhan", "key": "ramadhan", "id": "Bulan puasa membawa suasana yang berbeda ke kampung kita.", "en": "The fasting month brings a different rhythm to our neighborhood."},
	{"tag": "lebaran", "key": "lebaran", "id": "Selamat Lebaran, semoga semua warga sehat dan berkumpul dengan keluarga.", "en": "Happy Lebaran; may every neighbor be healthy and reunited with family."},
]

const PHASE_TAGS := {
	"morning": ["morning"],
	"day": ["day"],
	"evening": ["evening"],
	"night": ["evening", "night"],
}

static func phase_for_minutes(minutes: int) -> String:
	var m := posmod(minutes, 1440)
	if m >= 240 and m < 660:
		return "morning"
	if m >= 660 and m < 960:
		return "day"
	if m >= 960 and m < 1260:
		return "evening"
	return "night"

static func lines_for(npc_id: String) -> Array:
	if LINES.has(npc_id):
		return LINES[npc_id]
	return FALLBACK_LINES

static func line_text(line: Dictionary, locale: String = "id") -> String:
	return String(line.get("en" if locale == "en" else "id", ""))

static func pick_line(npc_id: String, minutes: int, weather: String = "cerah", seed: int = 0, avoid_key: String = "", season: String = "biasa") -> Dictionary:
	var phase := phase_for_minutes(minutes)
	var active_tags: Array = []
	var phase_tags: Array = PHASE_TAGS.get(phase, [])
	for tag in phase_tags:
		active_tags.append(String(tag))
	active_tags.append("any")
	if weather == "hujan":
		active_tags.append("rain")
	var candidates: Array = []
	for raw_line in lines_for(npc_id):
		var line: Dictionary = raw_line
		if active_tags.has(String(line.get("tag", "any"))):
			candidates.append(line)
	if candidates.is_empty():
		candidates = lines_for(npc_id).duplicate()
	if season == "ramadhan" or season == "lebaran":
		for raw_season_line in SEASONAL_LINES.get(npc_id, SEASONAL_FALLBACK_LINES):
			var season_line: Dictionary = raw_season_line
			if String(season_line.get("tag", "")) == season:
				candidates.append(season_line)
	if candidates.size() > 1 and avoid_key != "":
		var filtered: Array = []
		for raw_line in candidates:
			var line: Dictionary = raw_line
			if String(line.get("key", "")) != avoid_key:
				filtered.append(raw_line)
		if not filtered.is_empty():
			candidates = filtered
	if candidates.is_empty():
		return {}
	return candidates[posmod(seed, candidates.size())]
