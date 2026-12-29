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
	"ibu_tini": [
		{
			"id": "quest_tini_beras",
			"stage": 1,
			"title_id": "Rapikan Karung Beras",
			"title_en": "Sorting the Rice Sacks",
			"prompt_id": "Ibu Tini menyapa dari balik tumpukan karung: \"Mbak Sari, pengiriman beras baru datang tapi warung belum sempat ditata. Boleh bantu memindahkan yang lama ke depan?\"",
			"prompt_en": "Ibu Tini calls from behind a stack of sacks: 'Mbak Sari, a new rice delivery just arrived but the warung is not tidied yet. Could you help move the older stock to the front?'",
			"energy_cost": 5,
			"reward_xp": 20,
			"reward_mood": 6,
			"reward_rp": 0,
			"outcome_id": "Karung beras tersusun rapi dan yang lebih lama berada di depan. Ibu Tini mengangguk puas: \"Gampang dicari pelanggan begini.\"",
			"outcome_en": "The rice sacks are stacked neatly with older stock in front. Ibu Tini nods with satisfaction: 'Now customers can find them easily.'",
		},
		{
			"id": "quest_tini_antar",
			"stage": 2,
			"title_id": "Antar Titipan ke Warga Lansia",
			"title_en": "Delivering Orders to Elderly Neighbors",
			"prompt_id": "Ibu Tini: \"Ada tiga titipan sembako untuk Simbah di ujung gang. Beliau sulit berjalan jauh. Bisa diantar sekalian?\"",
			"prompt_en": "Ibu Tini: 'There are three grocery orders for the elders at the end of the alley. They cannot walk far. Could you deliver them?'",
			"energy_cost": 8,
			"reward_xp": 30,
			"reward_mood": 10,
			"reward_rp": 20000,
			"outcome_id": "Titipan sampai ke tiga rumah tepat waktu. Simbah memberimu uang terima kasih dari Bu Tini (+Rp 20.000) dan senyum hangat.",
			"outcome_en": "All three orders reach their doors on time. The elders send you home with Bu Tini's thank-you money (+Rp 20.000) and warm smiles.",
		},
		{
			"id": "quest_tini_pagi",
			"stage": 3,
			"title_id": "Jaga Warung Saat Posyandu",
			"title_en": "Mind the Warung During Posyandu",
			"prompt_id": "Ibu Tini: \"Besok pagi saya harus menemani cucu ke posyandu. Maukah Mbak Sari menjaga warung sebentar? Harga sudah saya catat di buku.\"",
			"prompt_en": "Ibu Tini: 'Tomorrow morning I have to take my grandchild to the community health post. Would you mind looking after the warung for a bit? The prices are all in the book.'",
			"energy_cost": 10,
			"reward_xp": 50,
			"reward_mood": 12,
			"reward_rp": 35000,
			"outcome_id": "Warung tertib, catatan penjualan cocok sampai rupiah terakhir. Ibu Tini memberimu upah menjaga warung (+Rp 35.000) dan titip pesan untuk tidak ragu berdagang.",
			"outcome_en": "The warung runs smoothly and the till balances to the last rupiah. Ibu Tini pays you for minding the shop (+Rp 35.000) and tells you never to be shy about running a business.",
		},
	],
	"pak_agus": [
		{
			"id": "quest_agus_pompa",
			"stage": 1,
			"title_id": "Pompa Air Berbunyi Kasar",
			"title_en": "The Grumbling Water Pump",
			"prompt_id": "Pak Agus mengelap keringat: \"Pompa air di belakang rumah bunyinya kasar. Boleh bantu pegang selang saat saya bersihkan saringannya?\"",
			"prompt_en": "Pak Agus wipes his brow: 'The water pump behind the house sounds rough. Could you hold the hose while I clean the filter?'",
			"energy_cost": 5,
			"reward_xp": 20,
			"reward_mood": 6,
			"reward_rp": 0,
			"outcome_id": "Saringan yang tersumbat pasir dibersihkan, lalu pompa kembali berdehem halus. Pak Agus menepuk bahumu: \"Bekerja sama itu enak.\"",
			"outcome_en": "The sand-clogged filter is cleared and the pump settles into a gentle hum. Pak Agus pats your shoulder: 'Working together makes it easy.'",
		},
		{
			"id": "quest_agus_kandang",
			"stage": 2,
			"title_id": "Bersihkan Kandang Ayam",
			"title_en": "Clearing the Chicken Coop",
			"prompt_id": "Pak Agus: \"Kandang ayam belakang sudah penuh sekam basah. Kalau dibantu mengangkat keluar dan menabur sekam baru, ayam-ayam kembali sehat.\"",
			"prompt_en": "Pak Agus: 'The coop out back is full of damp bedding. If you help carry it out and spread fresh husks, the hens will be much healthier.'",
			"energy_cost": 8,
			"reward_xp": 30,
			"reward_mood": 10,
			"reward_rp": 20000,
			"outcome_id": "Kandang wangi lagi! Pak Agus memberi upah kecil dari penjualan telur (+Rp 20.000) dan sekantong telur untuk bekal.",
			"outcome_en": "The coop smells fresh again! Pak Agus gives you a small share of the egg money (+Rp 20.000) and a bag of eggs for your meals.",
		},
		{
			"id": "quest_agus_tanam",
			"stage": 3,
			"title_id": "Ajari Anak-Anak Menanam",
			"title_en": "Teaching the Children to Plant",
			"prompt_id": "Pak Agus: \"Ada tiga anak tetangga yang ingin belajar menanam cabai di pot bekas. Mau bantu saya menunjukkan cara mengisinya?\"",
			"prompt_en": "Pak Agus: 'Three neighborhood kids want to learn to grow chilies in old pots. Would you help me show them how to fill the pots?'",
			"energy_cost": 8,
			"reward_xp": 45,
			"reward_mood": 15,
			"reward_rp": 25000,
			"outcome_id": "Tiga pot cabai tertanam rapi dengan nama masing-masing anak. Pak Agus tersenyum bangga dan memberi apresiasi dari kas kebun (+Rp 25.000).",
			"outcome_en": "Three pots of chilies stand neatly, each tagged with a child's name. Pak Agus beams with pride and gives you a thank-you from the garden fund (+Rp 25.000).",
		},
	],
	"adik_bima": [
		{
			"id": "quest_bima_pr",
			"stage": 1,
			"title_id": "PR Pecahan Adik Bima",
			"title_en": "Bima's Fraction Homework",
			"prompt_id": "Adik Bima mengaduk pensil ke rambutnya: \"Kak Sari, soal matematika ini bikin pusing. Boleh diajari cara menghitungnya?\"",
			"prompt_en": "Bima stirs his pencil through his hair: 'Kak Sari, these math problems make my head spin. Could you show me how to work them out?'",
			"energy_cost": 4,
			"reward_xp": 20,
			"reward_mood": 8,
			"reward_rp": 0,
			"outcome_id": "Bima akhirnya menjawab sendiri soal terakhir dan melompat kecil. \"Aku bisa!\" katanya sambil merapikan buku.",
			"outcome_en": "Bima solves the final problem on his own and hops out of his chair. 'I can do it!' he says, closing his book proudly.",
		},
		{
			"id": "quest_bima_sepeda",
			"stage": 2,
			"title_id": "Rantai Sepeda Lepas",
			"title_en": "A Bike Chain Off Its Cog",
			"prompt_id": "Adik Bima menuntun sepedanya pulang dengan wajah lesu. Rantai lepas di tengah jalan dan besok dia harus berangkat lebih pagi.",
			"prompt_en": "Bima pushes his bicycle home looking downcast. The chain popped off halfway back, and he has to leave early tomorrow.",
			"energy_cost": 5,
			"reward_xp": 25,
			"reward_mood": 8,
			"reward_rp": 10000,
			"outcome_id": "Rantai terpasang kembali dan roda berputar lancar. Bima menggosok rantai bekas oli dengan hati-hati lalu memberi jajan dari tabungannya (+Rp 10.000).",
			"outcome_en": "The chain clicks back on and the wheel spins freely. Bima carefully wipes his oily fingers and shares his pocket money with you (+Rp 10.000).",
		},
		{
			"id": "quest_bima_lomba",
			"stage": 3,
			"title_id": "Persiapan Lomba Sains",
			"title_en": "Preparing the Science Fair",
			"prompt_id": "Adik Bima terpilih mewakili kelas di lomba sains. Dia ingin membuat alat penyaring air sederhana tetapi belum tahu cara menyusun bahannya.",
			"prompt_en": "Bima has been chosen to represent his class in the science fair. He wants to build a simple water filter but has no idea how to layer the materials.",
			"energy_cost": 8,
			"reward_xp": 50,
			"reward_mood": 15,
			"reward_rp": 20000,
			"outcome_id": "Air keruh melewati kerikil, pasir, dan arang menjadi lebih jernih! Bima membawa karyanya dengan dada membusung, dan Ibu Tini menitipkan uang jajan untukmu (+Rp 20.000).",
			"outcome_en": "Cloudy water passes through gravel, sand, and charcoal and comes out clearer! Bima carries his project with puffed-out pride, and Ibu Tini sends a little pocket money your way (+Rp 20.000).",
		},
	],
	"mbak_dewi": [
		{
			"id": "quest_dewi_latihan",
			"stage": 1,
			"title_id": "Latihan Wawancara Kerja",
			"title_en": "Job Interview Practice",
			"prompt_id": "Mbak Dewi memegang map lamaran dengan gugup: \"Mbak Sari, besok aku wawancara kerja. Boleh aku latihan menjawab di depanmu? Aku takut suaraku gemetar.\"",
			"prompt_en": "Mbak Dewi clutches her application folder nervously: 'Mbak Sari, I have a job interview tomorrow. Could I practice my answers with you? I am afraid my voice will shake.'",
			"energy_cost": 4,
			"reward_xp": 20,
			"reward_mood": 8,
			"reward_rp": 0,
			"outcome_id": "Dewi berlatih tiga kali dan suaranya makin mantap. Dia berjanji akan menarik napas sebelum menjawab, seperti yang kamu sarankan.",
			"outcome_en": "Dewi practices three times and her voice steadies. She promises to take a breath before answering, just as you suggested.",
		},
		{
			"id": "quest_dewi_seragam",
			"stage": 2,
			"title_id": "Seragam Baru untuk Wawancara",
			"title_en": "A Fresh Uniform for the Interview",
			"prompt_id": "Mbak Dewi berhasil lolos tahap pertama! Kini dia butuh seragam yang rapi untuk wawancara akhir, tetapi setrikanya rusak.",
			"prompt_en": "Mbak Dewi passed the first round! Now she needs a crisp uniform for the final interview, but her iron has broken.",
			"energy_cost": 5,
			"reward_xp": 25,
			"reward_mood": 8,
			"reward_rp": 10000,
			"outcome_id": "Kerah seragam Dewi licin dan lurus. Dia menyerahkan uang terima kasih dari tabungannya (+Rp 10.000), lalu berangkat dengan langkah yakin.",
			"outcome_en": "Dewi's collar comes out crisp and straight. She presses her savings into your hand as thanks (+Rp 10.000), then leaves with a confident stride.",
		},
		{
			"id": "quest_dewi_rekomendasi",
			"stage": 3,
			"title_id": "Surat Rekomendasi ART",
			"title_en": "A Housekeeper's Reference Letter",
			"prompt_id": "Mbak Dewi diterima bekerja di perumahan baru, tetapi diminta membawa surat rekomendasi. Dia meminta bantuanmu menulis catatan tentang kerja samanya selama ini.",
			"prompt_en": "Mbak Dewi got the job at a new housing complex, but they asked for a reference letter. She asks for help writing a note about working alongside her.",
			"energy_cost": 6,
			"reward_xp": 40,
			"reward_mood": 12,
			"reward_rp": 15000,
			"outcome_id": "Surat singkat itu menyebut kejujuran, ketekunan, dan kerja samanya. Dewi membacanya dua kali, lalu memelukmu erat dan menitipkan uang jajan (+Rp 15.000).",
			"outcome_en": "The short letter names her honesty, diligence, and teamwork. Dewi reads it twice, hugs you tight, and slips you some pocket money (+Rp 15.000).",
		},
	],
	"kurir_paket": [
		{
			"id": "quest_kurir_urut",
			"stage": 1,
			"title_id": "Paket Menumpuk di Pos",
			"title_en": "Parcels Piling Up at the Post",
			"prompt_id": "Kurir Paket mengelap peluh di dahinya: \"Rumah-rumah di gang ini mirip semua. Boleh bantu mengurutkan paket sesuai nomor rumah?\"",
			"prompt_en": "The parcel courier wipes his brow: 'All the houses in this alley look alike. Could you help sort these parcels by house number?'",
			"energy_cost": 4,
			"reward_xp": 20,
			"reward_mood": 6,
			"reward_rp": 0,
			"outcome_id": "Paket tersusun berdasarkan RT, lalu nomor rumah. Kurir mengacungkan jempol: \"Satu jalanan langsung beres.\"",
			"outcome_en": "The parcels are stacked by block, then house number. The courier gives a thumbs-up: 'A whole street done in one go.'",
		},
		{
			"id": "quest_kurir_hujan",
			"stage": 2,
			"title_id": "Paket Kehujanan",
			"title_en": "Parcels in the Rain",
			"prompt_id": "Hujan gerimis turun saat separuh paket masih di atas motor. Kurir Paket meminta bantuan menutupnya sambil memindahkan ke teras kos.",
			"prompt_en": "A drizzle starts while half the parcels are still on the motorbike. The courier asks for help covering them while moving them to the boarding-house porch.",
			"energy_cost": 6,
			"reward_xp": 30,
			"reward_mood": 8,
			"reward_rp": 15000,
			"outcome_id": "Semua kardus kering dan labelnya terbaca jelas. Kurir membagi uang hujan dari jatahnya (+Rp 15.000) dengan senyum lebar.",
			"outcome_en": "Every box stays dry and every label remains legible. The courier shares part of his rain allowance with you (+Rp 15.000) and a wide grin.",
		},
		{
			"id": "quest_kurir_rute",
			"stage": 3,
			"title_id": "Peta Baru Komplek",
			"title_en": "Mapping the New Block",
			"prompt_id": "Kurir Paket: \"Saya sering tersesat di blok perumahan baru. Boleh bantu mencatat rumah yang punya ciri khas supaya pengantaran lebih cepat?\"",
			"prompt_en": "The courier: 'I keep getting lost in the new housing block. Could you help note landmarks for each house so deliveries are faster?'",
			"energy_cost": 8,
			"reward_xp": 45,
			"reward_mood": 10,
			"reward_rp": 25000,
			"outcome_id": "Peta kecil dengan gambar pohon mangga, pagar biru, dan warung pojok selesai dibuat. Kurir memasukkannya ke tas dan memberimu upah kecil (+Rp 25.000).",
			"outcome_en": "A little map marked with a mango tree, a blue fence, and the corner warung is finished. The courier tucks it into his bag and pays you a small fee (+Rp 25.000).",
		},
	],
	"kakak_maya": [
		{
			"id": "quest_maya_belajar",
			"stage": 1,
			"title_id": "Belajar Bersama Kakak Maya",
			"title_en": "Study Time with Kakak Maya",
			"prompt_id": "Kakak Maya memanggil dari meja belajar: \"Mbak Sari, aku belum paham rumus luas bangun datar. Boleh menemaniku sampai aku bisa?\"",
			"prompt_en": "Kakak Maya calls from her desk: 'Mbak Sari, I still don't understand the area formulas. Could you sit with me until I get it?'",
			"energy_cost": 4,
			"reward_xp": 20,
			"reward_mood": 8,
			"reward_rp": 0,
			"outcome_id": "Maya menggambar persegi dan segitiga di kertas buram sampai rumusnya terasa masuk akal. Dia menandai latihan yang harus diulang besok.",
			"outcome_en": "Maya sketches squares and triangles on scrap paper until the formulas make sense. She marks the exercises she wants to review tomorrow.",
		},
		{
			"id": "quest_maya_hias",
			"stage": 2,
			"title_id": "Menghias Kelas untuk Perpisahan",
			"title_en": "Decorating the Classroom",
			"prompt_id": "Kakak Maya membawa setumpuk kertas lipat: \"Kelas kami ada acara perpisahan. Boleh bantu membentuk bunga dan menempelkannya di papan?\"",
			"prompt_en": "Kakak Maya carries a stack of origami paper: 'Our class is having a farewell. Could you help fold flowers and pin them to the board?'",
			"energy_cost": 6,
			"reward_xp": 30,
			"reward_mood": 10,
			"reward_rp": 10000,
			"outcome_id": "Papan kelas penuh bunga kertas warna-warni. Ibu Sari mengantar jajan dan memberi sedikit uang untuk tenagamu (+Rp 10.000).",
			"outcome_en": "The classroom board fills with colourful paper flowers. Ibu Sari brings snacks and a little money for your effort (+Rp 10.000).",
		},
		{
			"id": "quest_maya_pameran",
			"stage": 3,
			"title_id": "Pameran Kelas Kakak Maya",
			"title_en": "Maya's Class Exhibition",
			"prompt_id": "Kakak Maya: \"Kelompokku membuat pameran daur ulang. Kami butuh bantuan menyusun botol dan kardus jadi tata cahaya yang aman.\"",
			"prompt_en": "Kakak Maya: 'My group is making a recycling exhibition. We need help turning bottles and cardboard into a safe lamp display.'",
			"energy_cost": 8,
			"reward_xp": 50,
			"reward_mood": 14,
			"reward_rp": 20000,
			"outcome_id": "Tata cahaya botol daur ulang menyala hangat tanpa kabel berserakan. Guru Maya memuji kerja samanya, dan Ibu Sari mengirim uang terima kasih (+Rp 20.000).",
			"outcome_en": "The recycled bottle lights glow warmly with no trailing cords. Maya's teacher praises the teamwork, and Ibu Sari sends a thank-you (+Rp 20.000).",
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
