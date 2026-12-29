class_name ArtHouseholdDilemmas
extends RefCounted

const Progression := preload("res://src/core/progression.gd")

const DILEMMAS := {
	"dilemma_kos_student": {
		"id": "dilemma_kos_student",
		"tier_id": "kamar_kos",
		"speaker_id": "ibu_melati",
		"title_id": "Sisa Lauk Anak Kos",
		"title_en": "Boarders' Leftover Dinner",
		"prompt_id": "Dua mahasiswa kos sebelah belum sempat kiriman uang dari kampung dan bertanya pelan apakah nasi hangat sisa dapur boleh mereka makan.",
		"prompt_en": "Two students next door haven't received their family allowance yet and quietly ask if they can share the leftover warm rice from the kitchen.",
		"choices": [
			{
				"label_id": "Tanya Ibu Melati Baik-Baik (+Trust & +Mood)",
				"label_en": "Ask Ibu Melati Politely (+Trust & +Mood)",
				"delta_rp": 0, "xp": 20, "mood": 8, "trust": 8, "energy": 0,
				"outcome_id": "Ibu Melati tersenyum haru: \"Tentu boleh, Mbak! Terima kasih sudah jujur bilang.\" Anak kos makan kenyang malam ini.",
				"outcome_en": "Ibu Melati smiles warmly: 'Of course! Thank you for asking honestly.' The students eat happily tonight.",
			},
			{
				"label_id": "Bungkus Diam-Diam (+XP, Risiko Trust)",
				"label_en": "Pack It Quietly (+XP, Trust Risk)",
				"delta_rp": 0, "xp": 15, "mood": 5, "trust": -4, "energy": 0,
				"outcome_id": "Mereka berterima kasih, meski Ibu Melati sempat heran melihat rice cooker cepat kosong.",
				"outcome_en": "They're grateful, though Ibu Melati noticed the rice cooker emptied faster than usual.",
			},
		],
	},
	"dilemma_kampung_gosong": {
		"id": "dilemma_kampung_gosong",
		"tier_id": "kampung",
		"speaker_id": "adik_bima",
		"title_id": "Panci Sambal Gosong!",
		"title_en": "Burnt Sambal Pot!",
		"prompt_id": "Adik Bima tidak sengaja membiarkan panci sambal gosong tepat sebelum tamu arisan Ibu Tini datang! Dapur penuh asap tipis.",
		"prompt_en": "Adik Bima accidentally scorched the sambal pot right before Ibu Tini's neighborhood guests arrive! Smoke fills the kitchen.",
		"choices": [
			{
				"label_id": "Bantu Bersihkan & Masak Ulang (-8 Energi, +Rp 15.000)",
				"label_en": "Scrub & Recook Fast (-8 Energy, +Rp 15.000)",
				"delta_rp": 15000, "xp": 25, "mood": 6, "trust": 10, "energy": -8,
				"outcome_id": "Tangan cekatanmu menyelamatkan acara! Ibu Tini dan Bima sangat berterima kasih (+Rp 15.000).",
				"outcome_en": "Your quick rescue saved the gathering! Ibu Tini and Bima are deeply grateful (+Rp 15.000).",
			},
			{
				"label_id": "Fokus Tugas Utama Saja (Hemat Energi)",
				"label_en": "Stay on Main Chores (Save Energy)",
				"delta_rp": 0, "xp": 10, "mood": 0, "trust": -3, "energy": 0,
				"outcome_id": "Bima membereskan sendiri dengan gugup sebelum tamu datang.",
				"outcome_en": "Bima nervously cleaned it up himself before the guests knocked.",
			},
		],
	},
	"dilemma_p36_pecah": {
		"id": "dilemma_p36_pecah",
		"tier_id": "perumahan_36",
		"speaker_id": "ibu_sari",
		"title_id": "Bingkai Foto Retak",
		"title_en": "Cracked Family Frame",
		"prompt_id": "Saat mengelap meja ruang keluarga, kamu menemukan bingkai foto kenangan Pak Budi sudah retak di belakang vas bunga.",
		"prompt_en": "While dusting the living table, you notice Pak Budi's cherished family photo frame cracked behind the flower vase.",
		"choices": [
			{
				"label_id": "Jujur Lapor & Rapikan Rapi (+10 Trust, +20 XP)",
				"label_en": "Report Honestly & Tidy (+10 Trust, +20 XP)",
				"delta_rp": 0, "xp": 20, "mood": 6, "trust": 10, "energy": 0,
				"outcome_id": "Ibu Sari menghargai kejujuranmu: \"Untung Mbak kasih tahu biar kacanya tidak melukai tangan.\"",
				"outcome_en": "Ibu Sari values your honesty: 'Good thing you told me so nobody cuts a finger on the glass.'",
			},
			{
				"label_id": "Selotip Rapi Diam-Diam (+Rp 5.000, -4 Trust)",
				"label_en": "Tape It Quietly (+Rp 5.000, -4 Trust)",
				"delta_rp": 5000, "xp": 10, "mood": -2, "trust": -4, "energy": 0,
				"outcome_id": "Bingkai berdiri kembali, meski rasa mengganjal tetap terasa sepanjang shift.",
				"outcome_en": "The frame stands upright again, though a lingering unease stays with you.",
			},
		],
	},
	"dilemma_p45_curhat": {
		"id": "dilemma_p45_curhat",
		"tier_id": "perumahan_45",
		"speaker_id": "kakak_nadine",
		"title_id": "Keraguan Kakak Nadine",
		"title_en": "Kakak Nadine's Crossroads",
		"prompt_id": "Kakak Nadine bercerita pelan di teras — ia ragu antara lanjut mengejar beasiswa kuliah atau langsung bekerja bantu keluarga.",
		"prompt_en": "Kakak Nadine confides softly — she's torn between chasing her college scholarship or quitting early to work right away.",
		"choices": [
			{
				"label_id": "Semangati Kejar Beasiswa (+25 XP, +8 Mood)",
				"label_en": "Encourage Her Scholarship (+25 XP, +8 Mood)",
				"delta_rp": 0, "xp": 25, "mood": 8, "trust": 8, "energy": 0,
				"outcome_id": "Mata Nadine berbinar: \"Benar juga ya Mbak, ilmu itu bekal seumur hidup!\"",
				"outcome_en": "Nadine's eyes brighten: 'You're right — education is a lifelong anchor!'",
			},
			{
				"label_id": "Dengar Penuh Empati (+15 XP, +6 Mood)",
				"label_en": "Listen Empathetically (+15 XP, +6 Mood)",
				"delta_rp": 0, "xp": 15, "mood": 6, "trust": 6, "energy": 0,
				"outcome_id": "Kadang didengar tanpa dihakimi adalah dukungan terbaik.",
				"outcome_en": "Sometimes being listened to without judgment is the warmest support.",
			},
		],
	},
	"dilemma_elite_amplop": {
		"id": "dilemma_elite_amplop",
		"tier_id": "cluster_elite",
		"speaker_id": "ibu_citra",
		"title_id": "Amplop Tebal Terjatuh",
		"title_en": "Dropped Cash Envelope",
		"prompt_id": "Saat menyapu kolong sofa Cluster Elite, kamu menemukan amplop tebal bertuliskan \"Uang Tunai Tamu\" terjatuh di sudut karpet.",
		"prompt_en": "While sweeping beneath the Elite Cluster sofa, you find a thick envelope labeled 'Guest Cash' slipped into the corner.",
		"choices": [
			{
				"label_id": "Serahkan Langsung ke Ibu Citra (+Rp 50.000, +12 Trust)",
				"label_en": "Hand Directly to Ibu Citra (+Rp 50.000, +12 Trust)",
				"delta_rp": 50000, "xp": 30, "mood": 10, "trust": 12, "energy": 0,
				"outcome_id": "Ibu Citra terkesima dengan integritasmu dan memberi apresiasi langsung (+Rp 50.000)!",
				"outcome_en": "Ibu Citra is deeply moved by your integrity and rewards your honesty (+Rp 50.000)!",
			},
			{
				"label_id": "Letakkan Rapi di Meja Kerja (+15 XP, +4 Trust)",
				"label_en": "Place Neatly on Study Desk (+15 XP, +4 Trust)",
				"delta_rp": 0, "xp": 15, "mood": 4, "trust": 4, "energy": 0,
				"outcome_id": "Amplop aman di atas meja kerja dengan catatan kecil tulisanmu.",
				"outcome_en": "The envelope rests safely on the desk with your neat sticky note.",
			},
		],
	},
	"dilemma_kos_intruder": {
		"id": "dilemma_kos_intruder",
		"tier_id": "kamar_kos",
		"speaker_id": "ibu_melati",
		"title_id": "Kucing Liar & Angin Malam",
		"title_en": "Stray Cat & Night Wind",
		"prompt_id": "Kucing liar dan angin malam mengacak-acak jemuran dan teras kos saat kamu baru selesai shift.",
		"prompt_en": "Stray cats and the night wind knocked over the patio laundry just as you finished your shift.",
		"choices": [
			{
				"label_id": "Bersihkan Sendiri (-10 Energi, +5 Mood)",
				"label_en": "Clean Up Alone (-10 Energy, +5 Mood)",
				"delta_rp": 0, "xp": 10, "mood": 5, "trust": 0, "energy": -10,
				"outcome_id": "Kamu merapikan teras dengan lelah sebelum beristirahat.",
				"outcome_en": "You wearily sweep the porch clean before resting.",
			},
			{
				"label_id": "Pasang Ganjal Sementara (-5 Energi, +8 Mood)",
				"label_en": "Prop Temporary Doorstop (-5 Energy, +8 Mood)",
				"delta_rp": 0, "xp": 12, "mood": 8, "trust": 0, "energy": -5,
				"outcome_id": "Ganjal kayu menahan pintu dari angin kencang.",
				"outcome_en": "A wooden wedge holds the door against the gust.",
			},
			{
				"label_id": "Gembok Teras Terkunci Rapat (+12 Mood, +Rp 15.000)",
				"label_en": "Double Lock Porch Gate (+12 Mood, +Rp 15.000)",
				"required_upgrade": "gembok_ganda",
				"delta_rp": 15000, "xp": 20, "mood": 12, "trust": 0, "energy": 0,
				"outcome_id": "Gembok kokoh membuat teras aman terkendali! Ibu Melati memberi pujian uang saku (+Rp 15.000).",
				"outcome_en": "Heavy double padlock kept the porch fully secure! Ibu Melati rewards your neatness (+Rp 15.000).",
			},
		],
	},
	"dilemma_air_mati": {
		"id": "dilemma_air_mati",
		"tier_id": "kampung",
		"speaker_id": "ibu_tini",
		"title_id": "Air PAM Mendadak Mati!",
		"title_en": "PAM Water Cut Out!",
		"prompt_id": "Keran mendadak berdesis kosong saat piring kotor dan rendaman cucian sedang menumpuk!",
		"prompt_en": "The tap suddenly hisses dry with soapy laundry and dishes stacked high!",
		"choices": [
			{
				"label_id": "Beli Air Jeriken Keliling (-Rp 15.000, +4 Trust)",
				"label_en": "Buy Water Jugs (-Rp 15.000, +4 Trust)",
				"delta_rp": -15000, "xp": 10, "mood": 2, "trust": 4, "energy": -5,
				"outcome_id": "Kamu memikul dua jeriken air keliling untuk menuntaskan cucian.",
				"outcome_en": "You haul two water jugs to finish the washing.",
			},
			{
				"label_id": "Tunda Cucian Hingga Sore (-6 Mood, -5 Trust)",
				"label_en": "Postpone Wash Till Sunset (-6 Mood, -5 Trust)",
				"delta_rp": 0, "xp": 5, "mood": -6, "trust": -5, "energy": 0,
				"outcome_id": "Piring menumpuk di dapur menimbulkan rasa tidak enak sepanjang hari.",
				"outcome_en": "The dishes sit in the sink, leaving an uncomfortable tension.",
			},
			{
				"label_id": "Buka Kran Bypass Tandon Cadangan (+12 Trust, +Rp 25.000)",
				"label_en": "Open Backup Water Tank Bypass (+12 Trust, +Rp 25.000)",
				"required_upgrade": "tandon_air",
				"delta_rp": 25000, "xp": 25, "mood": 10, "trust": 12, "energy": 0,
				"outcome_id": "Tandon cadangan menyelamatkan hari! Air mengalir deras dan majikan sangat kagum (+Rp 25.000)!",
				"outcome_en": "The backup tank saves the day! Water gushes smoothly and employer is thrilled (+Rp 25.000)!",
			},
		],
	},
	"dilemma_mati_listrik": {
		"id": "dilemma_mati_listrik",
		"tier_id": "perumahan_36",
		"speaker_id": "ibu_sari",
		"title_id": "Mati Listrik Gardu Komplek!",
		"title_en": "Complex Power Outage!",
		"prompt_id": "Listrik padam mendadak dari gardu saat setrika uap dan rice cooker sedang menyala!",
		"prompt_en": "Power cuts out abruptly from the neighborhood substation with steam iron and cooker running!",
		"choices": [
			{
				"label_id": "Tunggu & Kipas Manual (-10 Energi, +10 XP)",
				"label_en": "Wait & Hand Fan (-10 Energy, +10 XP)",
				"delta_rp": 0, "xp": 10, "mood": -4, "trust": 0, "energy": -10,
				"outcome_id": "Kamu menunggu sambil mengipas manual hingga keringat bercucuran.",
				"outcome_en": "You wait and manually fan the room under stifling heat.",
			},
			{
				"label_id": "Panggil Teknisi Genset Keliling (-Rp 25.000, +5 Trust)",
				"label_en": "Call Mobile Generator (-Rp 25.000, +5 Trust)",
				"delta_rp": -25000, "xp": 15, "mood": 2, "trust": 5, "energy": 0,
				"outcome_id": "Teknisi keliling menyambung kabel darurat dengan biaya Rp 25.000.",
				"outcome_en": "The mobile technician connects temporary power for Rp 25.000.",
			},
			{
				"label_id": "Nyalakan Aki/Genset Cadangan (+15 Trust, +Rp 35.000)",
				"label_en": "Engage Backup Generator Battery (+15 Trust, +Rp 35.000)",
				"required_upgrade": "genset_mini",
				"delta_rp": 35000, "xp": 25, "mood": 12, "trust": 15, "energy": 0,
				"outcome_id": "Rumah tetap terang benderang! Majikan sangat terkesima dan memberi apresiasi tinggi (+Rp 35.000)!",
				"outcome_en": "The house stays brightly lit! Employer is amazed and gives a generous bonus (+Rp 35.000)!",
			},
		],
	},
	"dilemma_kos_tamu_malam": {
		"id": "dilemma_kos_tamu_malam",
		"tier_id": "kamar_kos",
		"speaker_id": "ibu_melati",
		"title_id": "Tamu Malam di Gerbang",
		"title_en": "Late-Night Visitor at the Gate",
		"prompt_id": "Seorang pemuda mengaku adik penghuni kos bernama Dika. Dia datang hampir pukul sepuluh malam, sementara Dika tidak mengangkat telepon dan gerbang kos sudah dikunci.",
		"prompt_en": "A young man claims to be boarder Dika's younger brother. He arrives close to ten at night while Dika is not answering the phone and the boarding gate is locked.",
		"choices": [
			{
				"label_id": "Ikuti Aturan Kos: Ajak ke Pos & Hubungi Ibu Melati",
				"label_en": "Follow House Rules: Wait at the Post & Call Ibu Melati",
				"delta_rp": 0, "xp": 20, "mood": 4, "trust": 6, "energy": 0,
				"outcome_id": "Ibu Melati segera datang dan memastikan identitas tamu. Dika akhirnya membalas telepon. Semua masuk dengan aman tanpa melanggar aturan kos.",
				"outcome_en": "Ibu Melati comes down and verifies the visitor. Dika finally answers the phone. Everyone enters safely without breaking the house rules.",
			},
			{
				"label_id": "Percaya & Buka Gerbang Diam-Diam",
				"label_en": "Trust Him & Unlock the Gate Quietly",
				"delta_rp": 0, "xp": 10, "mood": -2, "trust": -6, "energy": 0,
				"outcome_id": "Ternyata benar adik Dika, tetapi Ibu Melati mendengar gerbang dibuka tanpa izin dan mengingatkanmu soal keselamatan penghuni kos.",
				"outcome_en": "He really is Dika's brother, but Ibu Melati hears the gate open without permission and reminds you that boarder safety comes first.",
			},
		],
	},
	"dilemma_kos_kain_basah": {
		"id": "dilemma_kos_kain_basah",
		"tier_id": "kamar_kos",
		"speaker_id": "mbak_dewi",
		"title_id": "Seragam Basah Anak Kos",
		"title_en": "A Boarder's Damp Uniform",
		"prompt_id": "Mbak Dewi baru pulang kerja dan seragamnya masih lembap. Besok pagi dia harus hadir untuk wawancara kerja baru, dan dia bertanya apakah bisa menumpang seterika.",
		"prompt_en": "Mbak Dewi just got home and her uniform is still damp. She has a job interview early tomorrow and asks if she can borrow the iron.",
		"choices": [
			{
				"label_id": "Bantu Setrika & Keringkan Dekat Kipas (-4 Energi)",
				"label_en": "Iron It & Dry by the Fan (-4 Energy)",
				"delta_rp": 0, "xp": 15, "mood": 8, "trust": 4, "energy": -4,
				"outcome_id": "Seragam Mbak Dewi kering dan rapi. Dia berlatih wawancara di depanmu, lalu berangkat pagi dengan lebih percaya diri.",
				"outcome_en": "Dewi's uniform ends up dry and crisp. She rehearses her interview with you, then leaves at dawn feeling more confident.",
			},
			{
				"label_id": "Sarankan Pakai Kipas Saja, Kamu Sedang Lelah",
				"label_en": "Suggest the Fan & Admit You Are Tired",
				"delta_rp": 0, "xp": 8, "mood": -1, "trust": 0, "energy": 0,
				"outcome_id": "Mbak Dewi mengangguk paham dan mengipasi seragamnya sendiri sampai malam. Kamu bisa beristirahat, meski sempat merasa kurang membantu.",
				"outcome_en": "Dewi nods kindly and fans her own uniform late into the night. You get your rest, though you wish you could have helped more.",
			},
		],
	},
	"dilemma_kos_piring_kotor": {
		"id": "dilemma_kos_piring_kotor",
		"tier_id": "kamar_kos",
		"speaker_id": "ibu_melati",
		"title_id": "Piring Kotor Bukan Milikmu",
		"title_en": "Dishes That Are Not Yours",
		"prompt_id": "Dapur bersama dipenuhi piring dan gelas bekas perayaan penghuni lain. Ibu Melati mengira itu sisa masakanmu dan meminta dapur segera dibereskan.",
		"prompt_en": "The shared kitchen is piled with plates and cups from another boarder's little celebration. Ibu Melati assumes they are your leftovers and asks you to clear the kitchen.",
		"choices": [
			{
				"label_id": "Bereskan Bersama Sambil Mengajak Penghuni Lain (-6 Energi)",
				"label_en": "Clean Together & Invite the Other Boarders (-6 Energy)",
				"delta_rp": 0, "xp": 20, "mood": 5, "trust": 6, "energy": -6,
				"outcome_id": "Kamu menjelaskan pelan-pelan lalu mengajak mereka bergantian mencuci. Dapur kinclong dan kebiasaan bagi tugas jadi lebih jelas.",
				"outcome_en": "You explain calmly and invite them to take turns washing. The kitchen sparkles and everyone understands the shared clean-up better.",
			},
			{
				"label_id": "Jelaskan dengan Tenang Saat Ibu Melati di Dapur",
				"label_en": "Calmly Clarify When Ibu Melati Is in the Kitchen",
				"delta_rp": 0, "xp": 10, "mood": 1, "trust": -2, "energy": 0,
				"outcome_id": "Ibu Melati mendengar penjelasanmu, tetapi dapur masih menumpuk saat dia kembali. Dia menghela napas dan menyapu pandangan ke seluruh meja.",
				"outcome_en": "Ibu Melati hears your side, but the sink is still piled high when she returns. She sighs and glances across the whole table.",
			},
		],
	},
	"dilemma_kampung_paket_salah": {
		"id": "dilemma_kampung_paket_salah",
		"tier_id": "kampung",
		"speaker_id": "ibu_tini",
		"title_id": "Paket Nyasar ke Warung",
		"title_en": "A Parcel at the Wrong Door",
		"prompt_id": "Kurir meninggalkan paket Pak Agus di warung Bu Tini. Alamatnya jelas, tetapi Bu Tini sedang melayani pembeli dan meminta tolong diantar ke rumah sebelah.",
		"prompt_en": "A courier left Pak Agus's parcel at Bu Tini's warung. The address is clear, but Bu Tini is serving customers and asks if you can walk it over.",
		"choices": [
			{
				"label_id": "Antar ke Rumah Pak Agus (-4 Energi, +Rp 5.000)",
				"label_en": "Walk It to Pak Agus's House (-4 Energy, +Rp 5.000)",
				"delta_rp": 5000, "xp": 18, "mood": 6, "trust": 6, "energy": -4,
				"outcome_id": "Pak Agus sangat lega karena paket obat itu memang dibutuhkan malam ini. Dia memberimu uang terima kasih Rp 5.000.",
				"outcome_en": "Pak Agus is deeply relieved because the parcel holds medicine he needs tonight. He presses a Rp 5.000 thank-you tip into your hand.",
			},
			{
				"label_id": "Titipkan Kembali ke Kurir Besok",
				"label_en": "Leave It for the Courier Tomorrow",
				"delta_rp": 0, "xp": 8, "mood": 0, "trust": 2, "energy": 0,
				"outcome_id": "Kurir berjanji mengambilnya besok, meski Pak Agus sempat menunggu di depan rumah. Paket akhirnya sampai sehari lebih lambat.",
				"outcome_en": "The courier promises to retrieve it tomorrow, though Pak Agus waits by his gate for a while. The parcel arrives a day late.",
			},
		],
	},
	"dilemma_kampung_anak_les": {
		"id": "dilemma_kampung_anak_les",
		"tier_id": "kampung",
		"speaker_id": "adik_bima",
		"title_id": "Tugas Sekolah Adik Bima",
		"title_en": "Bima's School Project",
		"prompt_id": "Adik Bima lupa tugas membuat model gunung meletus dan besok pagi harus dikumpulkan. Ibu Tini masih menutup warung dan Bima hampir menangis.",
		"prompt_en": "Bima forgot his erupting-volcano model and it is due tomorrow morning. Ibu Tini is still closing the warung and Bima is close to tears.",
		"choices": [
			{
				"label_id": "Bantu Bikin dari Kardus & Soda Kue (-8 Energi)",
				"label_en": "Build It from Cardboard & Baking Soda (-8 Energy)",
				"delta_rp": 0, "xp": 25, "mood": 10, "trust": 8, "energy": -8,
				"outcome_id": "Gunung kardus meletus dengan buih soda kue! Bima tidur tenang dan membawa hasilnya dengan bangga.",
				"outcome_en": "The cardboard volcano foams with baking soda! Bima sleeps easy and carries his project to school beaming.",
			},
			{
				"label_id": "Ajari Bima Mencari Bahan & Mengerjakan Sendiri (-3 Energi)",
				"label_en": "Teach Bima to Gather Materials & Do It Himself (-3 Energy)",
				"delta_rp": 0, "xp": 20, "mood": 5, "trust": 5, "energy": -3,
				"outcome_id": "Bima mengerjakan sendiri dengan bimbinganmu, lipatan kardusnya agak miring tetapi dia paham cara membuatnya.",
				"outcome_en": "Bima builds it himself with your guidance. The folds lean a little, but he understands how it works.",
			},
		],
	},
	"dilemma_kampung_uang_kas": {
		"id": "dilemma_kampung_uang_kas",
		"tier_id": "kampung",
		"speaker_id": "ibu_tini",
		"title_id": "Uang Kas RT Kurang",
		"title_en": "The Short Community Fund",
		"prompt_id": "Setelah menghitung iuran kebersihan, catatan kas RT 04 kurang Rp 15.000 dari jumlah yang seharusnya. Bu Tini memandangmu cemas.",
		"prompt_en": "After counting the cleanup contributions, the RT 04 fund is Rp 15.000 short of what the ledger says. Bu Tini looks at you anxiously.",
		"choices": [
			{
				"label_id": "Ganti Kekurangan dari Uang Pribadi (-Rp 15.000)",
				"label_en": "Cover the Shortfall Yourself (-Rp 15.000)",
				"delta_rp": -15000, "xp": 20, "mood": 3, "trust": 10, "energy": 0,
				"outcome_id": "Kas kembali cocok dan warga tidak perlu menunda perbaikan lampu gang. Dompetmu lebih ringan malam ini.",
				"outcome_en": "The books balance again and no one has to delay the alley lamp repair. Your own wallet is lighter tonight.",
			},
			{
				"label_id": "Laporkan Terbuka ke Pak RT & Periksa Ulang Catatan",
				"label_en": "Report It Openly to Pak RT & Recheck the Ledger",
				"delta_rp": 0, "xp": 15, "mood": 6, "trust": 4, "energy": 0,
				"outcome_id": "Pak RT memeriksa ulang catatan dan menemukan satu iuran belum dicatat. Selisihnya jelas, bukan kesalahanmu.",
				"outcome_en": "Pak RT goes through the ledger again and finds one contribution never recorded. The gap is accounted for, and it was not your mistake.",
			},
		],
	},
	"dilemma_p36_anak_ujian": {
		"id": "dilemma_p36_anak_ujian",
		"tier_id": "perumahan_36",
		"speaker_id": "kakak_maya",
		"title_id": "Kakak Maya Deg-degan Ujian",
		"title_en": "Maya's Exam Nerves",
		"prompt_id": "Kakak Maya tidak menyentuh sarapan karena ujian sekolah sebentar lagi. Dia duduk memeluk buku sambil menatap meja kosong.",
		"prompt_en": "Kakak Maya has not touched breakfast because her school exam is soon. She sits hugging her book and staring at the empty table.",
		"choices": [
			{
				"label_id": "Buatkan Roti Hangat & Susu, Dengarkan Sebentar (-4 Energi)",
				"label_en": "Make Warm Toast & Milk, Listen for a Minute (-4 Energy)",
				"delta_rp": 0, "xp": 20, "mood": 8, "trust": 8, "energy": -4,
				"outcome_id": "Maya menghabiskan roti dan menceritakan kekhawatirannya. Dia berangkat lebih tenang dengan doa kecil di pintu.",
				"outcome_en": "Maya finishes the toast and shares what is worrying her. She leaves calmer, whispering a little prayer at the door.",
			},
			{
				"label_id": "Bereskan Dapur & Biarkan Dia Menyendiri",
				"label_en": "Finish the Kitchen & Give Her Space",
				"delta_rp": 0, "xp": 10, "mood": 2, "trust": 2, "energy": 0,
				"outcome_id": "Dapur rapi dan Maya tetap membaca sendirian. Ibu Sari sempat memandangi meja sarapan yang tidak tersentuh.",
				"outcome_en": "The kitchen gets tidy and Maya studies alone. Ibu Sari glances at the untouched breakfast table more than once.",
			},
		],
	},
	"dilemma_p36_pagar_terbuka": {
		"id": "dilemma_p36_pagar_terbuka",
		"tier_id": "perumahan_36",
		"speaker_id": "ibu_sari",
		"title_id": "Pagar Belum Dikunci",
		"title_en": "The Gate Left Unlocked",
		"prompt_id": "Saat menyapu teras pagi-pagi, kamu melihat pintu pagar rumah masih terbuka sedikit. Keluarga tampak masih tidur dan sepeda Maya terparkir di halaman.",
		"prompt_en": "While sweeping the porch early in the morning, you notice the front gate sitting slightly open. The family still seems asleep and Maya's bicycle is in the yard.",
		"choices": [
			{
				"label_id": "Tutup & Periksa Halaman, Lalu Lapor Ibu Sari (-3 Energi)",
				"label_en": "Close It, Check the Yard & Tell Ibu Sari (-3 Energy)",
				"delta_rp": 0, "xp": 18, "mood": 4, "trust": 8, "energy": -3,
				"outcome_id": "Halaman aman dan pagar terkunci rapat. Ibu Sari berterima kasih: dia ingat suaminya buru-buru berangkat tadi subuh.",
				"outcome_en": "The yard is secure and the gate is firmly locked. Ibu Sari thanks you; she remembers her husband rushing off before dawn.",
			},
			{
				"label_id": "Cukup Tutup Pagar Tanpa Memberi Tahu",
				"label_en": "Just Close the Gate Without Telling Anyone",
				"delta_rp": 0, "xp": 10, "mood": 0, "trust": 3, "energy": 0,
				"outcome_id": "Pagar tertutup, tetapi Ibu Sari tetap tidak tahu pintu itu sempat terbuka. Kebiasaan memeriksa sebelum pergi belum berubah.",
				"outcome_en": "The gate is shut, but Ibu Sari never learns it was left open. The habit of checking before leaving stays unchanged.",
			},
		],
	},
	"dilemma_p36_kucing_sakit": {
		"id": "dilemma_p36_kucing_sakit",
		"tier_id": "perumahan_36",
		"speaker_id": "ibu_sari",
		"title_id": "Kucing Rumah Menolak Makan",
		"title_en": "The House Cat Won't Eat",
		"prompt_id": "Mochi, kucing keluarga, berbaring di bawah meja dan menolak makan sejak pagi. Ibu Sari harus menemani Maya ke sekolah dan baru bisa ke dokter hewan nanti sore.",
		"prompt_en": "Mochi, the family cat, lies under the table and refuses food all morning. Ibu Sari has to take Maya to school and cannot reach the vet until late afternoon.",
		"choices": [
			{
				"label_id": "Siapkan Air & Makanan Lunak, Awasi Mochi (-5 Energi)",
				"label_en": "Offer Water & Soft Food, Keep Watch Over Mochi (-5 Energy)",
				"delta_rp": 0, "xp": 20, "mood": 6, "trust": 8, "energy": -5,
				"outcome_id": "Mochi mencium mangkuk lalu menyesap air sedikit demi sedikit. Kamu mencatat jam makannya untuk dibawa ke dokter hewan.",
				"outcome_en": "Mochi sniffs the bowl and laps a little water. You note the times it ate so the vet gets a clear picture.",
			},
			{
				"label_id": "Telepon Ibu Sari dan Tunggu Jadwal Dokter Hewan",
				"label_en": "Call Ibu Sari & Wait for the Vet Appointment",
				"delta_rp": 0, "xp": 10, "mood": 2, "trust": 4, "energy": 0,
				"outcome_id": "Ibu Sari meminta maaf karena baru bisa pulang sore. Mochi tetap meringkuk menunggu di bawah meja.",
				"outcome_en": "Ibu Sari apologizes that she cannot return until late afternoon. Mochi stays curled beneath the table.",
			},
		],
	},
	"dilemma_p45_obat_lansia": {
		"id": "dilemma_p45_obat_lansia",
		"tier_id": "perumahan_45",
		"speaker_id": "kakak_nadine",
		"title_id": "Jadwal Obat Simbah",
		"title_en": "Grandmother's Medicine Schedule",
		"prompt_id": "Kamu melihat kotak obat Simbah belum diminum siang ini. Kakak Nadine baru pulang kerja dan tampak lelah, sedangkan dosis obat harus dijaga teratur.",
		"prompt_en": "You notice Grandmother's lunchtime medicine has not been taken. Kakak Nadine has just come home tired, and the doses need to stay regular.",
		"choices": [
			{
				"label_id": "Siapkan Kotak Obat Bertanggal & Ingatkan dengan Lembut (-3 Energi)",
				"label_en": "Set Up a Dated Pill Box & Remind Her Gently (-3 Energy)",
				"delta_rp": 0, "xp": 25, "mood": 8, "trust": 10, "energy": -3,
				"outcome_id": "Simbah meminum obatnya dengan segelas air hangat. Kotak obat bertanggal itu kini ditempel di kulkas sebagai pengingat semua orang.",
				"outcome_en": "Grandmother takes her medicine with warm water. The dated pill box now hangs on the fridge as a reminder for everyone.",
			},
			{
				"label_id": "Telepon Kakak Nadine dan Ikuti Instruksi Keluarga",
				"label_en": "Call Kakak Nadine & Follow the Family's Instructions",
				"delta_rp": 0, "xp": 18, "mood": 4, "trust": 6, "energy": -2,
				"outcome_id": "Kakak Nadine menjelaskan dosis yang benar dari resep dokter. Simbah akhirnya minum obat, meski jadwal siang terlewat sejam.",
				"outcome_en": "Kakak Nadine reads out the prescribed dose. Grandmother finally takes it, though the lunchtime dose is an hour late.",
			},
		],
	},
	"dilemma_p45_tamu_asing": {
		"id": "dilemma_p45_tamu_asing",
		"tier_id": "perumahan_45",
		"speaker_id": "pak_budi",
		"title_id": "Tamu Tak Dikenal di Depan Pintu",
		"title_en": "A Stranger at the Door",
		"prompt_id": "Seorang pria bersepeda motor datang mengaku sepupu Pak Budi dan meminta mengambil kardus barang di teras. Pak Budi dan Ibu Sari sedang tidak di rumah.",
		"prompt_en": "A man on a motorbike says he is Pak Budi's cousin and asks to collect a cardboard box from the porch. Pak Budi and Ibu Sari are not home.",
		"choices": [
			{
				"label_id": "Minta Identitas & Konfirmasi ke Pak Budi Dulu (-2 Energi)",
				"label_en": "Ask for ID & Confirm with Pak Budi First (-2 Energy)",
				"delta_rp": 0, "xp": 20, "mood": 3, "trust": 8, "energy": -2,
				"outcome_id": "Pak Budi menjawab telepon dan mengenali nama pria itu. Kamu mencatat nomor motornya, lalu barang diambil dengan aman.",
				"outcome_en": "Pak Budi answers and recognizes the man's name. You note the motorbike plate, then hand the box over safely.",
			},
			{
				"label_id": "Minta Ia Menunggu di Teras Sampai Keluarga Pulang",
				"label_en": "Ask Him to Wait on the Porch Until the Family Returns",
				"delta_rp": 0, "xp": 12, "mood": 0, "trust": 4, "energy": 0,
				"outcome_id": "Pria itu menunggu sambil sesekali melihat jam. Pak Budi akhirnya pulang dan mengambil sendiri kardusnya.",
				"outcome_en": "The man waits, checking his watch now and then. Pak Budi eventually returns and collects the box himself.",
			},
		],
	},
	"dilemma_p45_kue_jatuh": {
		"id": "dilemma_p45_kue_jatuh",
		"tier_id": "perumahan_45",
		"speaker_id": "ibu_sari",
		"title_id": "Kue Ulang Tahun Terjatuh",
		"title_en": "The Birthday Cake Hits the Floor",
		"prompt_id": "Saat membawa kue ulang tahun Kakak Maya ke ruang keluarga, kakimu tersandung keset dan kue itu jatuh terbalik. Pesta dimulai satu jam lagi.",
		"prompt_en": "Carrying Kakak Maya's birthday cake into the living room, you trip on the mat and the cake lands upside down. The party starts in an hour.",
		"choices": [
			{
				"label_id": "Jujur ke Ibu Sari & Buat Kue Pengganti (-10 Energi)",
				"label_en": "Tell Ibu Sari Honestly & Bake a Replacement (-10 Energy)",
				"delta_rp": 0, "xp": 30, "mood": -2, "trust": 10, "energy": -10,
				"outcome_id": "Ibu Sari terkejut, lalu ikut menimbang bahan. Kue sederhana dengan lilin warna-warni selesai tepat sebelum tamu datang.",
				"outcome_en": "Ibu Sari is startled, then helps measure ingredients. A simple cake with colourful candles is ready just before the guests arrive.",
			},
			{
				"label_id": "Beli Kue Pengganti dengan Uangmu (-Rp 50.000)",
				"label_en": "Buy a Replacement with Your Own Money (-Rp 50.000)",
				"delta_rp": -50000, "xp": 20, "mood": -4, "trust": 6, "energy": 0,
				"outcome_id": "Kue toko berhasil diselamatkan, tetapi Ibu Sari bertanya mengapa kamu tidak langsung memberitahunya. Uangmu ikut berkurang.",
				"outcome_en": "A bakery cake saves the moment, but Ibu Sari asks why you did not simply tell her. Your wallet takes the hit.",
			},
		],
	},
	"dilemma_p45_surat_rahasia": {
		"id": "dilemma_p45_surat_rahasia",
		"tier_id": "perumahan_45",
		"speaker_id": "ibu_sari",
		"title_id": "Surat Dokter di Kantong Cucian",
		"title_en": "A Doctor's Letter in the Laundry",
		"prompt_id": "Saat melipat seragam kerja Ibu Sari, sebuah amplop bertuliskan nama rumah sakit jatuh dari kantong. Amplop itu belum tertutup rapat.",
		"prompt_en": "While folding Ibu Sari's work uniform, a hospital envelope slips from the pocket. The flap is not fully sealed.",
		"choices": [
			{
				"label_id": "Lipat Rapi Tanpa Membaca & Serahkan dalam Keadaan Tertutup",
				"label_en": "Fold It Back Unread & Hand It Over Sealed",
				"delta_rp": 0, "xp": 18, "mood": 4, "trust": 8, "energy": 0,
				"outcome_id": "Ibu Sari menerima amplop itu dengan tenang dan berterima kasih karena kamu menjaga privasinya. Dia menyimpannya sendiri di laci.",
				"outcome_en": "Ibu Sari takes the envelope calmly and thanks you for respecting her privacy. She tucks it into her own drawer.",
			},
			{
				"label_id": "Baca Sekilas untuk Memastikan Isinya Penting",
				"label_en": "Peek Inside to Make Sure It Is Important",
				"delta_rp": 0, "xp": 8, "mood": -3, "trust": -6, "energy": 0,
				"outcome_id": "Kamupun tahu isi surat yang bukan urusanmu. Ibu Sari melihat amplop sudah terbuka dan wajahnya berubah.",
				"outcome_en": "Now you know something that was not yours to read. Ibu Sari sees the opened envelope and her expression changes.",
			},
		],
	},
	"dilemma_elite_vas_anak": {
		"id": "dilemma_elite_vas_anak",
		"tier_id": "cluster_elite",
		"speaker_id": "kakak_nadine",
		"title_id": "Vas Pusaka dan Anak Kecil",
		"title_en": "The Heirloom Vase & the Little One",
		"prompt_id": "Nadine kecil menabrak meja dan vas pusaka keluarganya terbelah. Dia menangis ketakutan dan memohon agar kamu bilang kucing yang menjatuhkannya.",
		"prompt_en": "Little Nadine bumps the table and the family heirloom vase splits. She cries in fear and begs you to say the cat knocked it over.",
		"choices": [
			{
				"label_id": "Tenangkan Nadine & Ceritakan Kejadian Jujur ke Ibu Citra (-2 Energi)",
				"label_en": "Calm Nadine & Tell Ibu Citra Honestly (-2 Energy)",
				"delta_rp": 0, "xp": 25, "mood": 5, "trust": 10, "energy": -2,
				"outcome_id": "Ibu Citra memeluk Nadine dan berterima kasih pada kejujuran kalian berdua. Dia bilang vas bisa diganti, tetapi kepercayaan tidak.",
				"outcome_en": "Ibu Citra hugs Nadine and thanks you both for the truth. She says a vase can be replaced, but trust cannot.",
			},
			{
				"label_id": "Setuju Bilang Kucing yang Menabrak",
				"label_en": "Agree to Blame the Cat",
				"delta_rp": 0, "xp": 10, "mood": -5, "trust": -8, "energy": 0,
				"outcome_id": "Kucing keluarga menatapmu bingung dari bawah meja. Saat Ibu Citra menemukan pecahan di jalur yang salah, kebohongan itu mulai terbongkar.",
				"outcome_en": "The family cat stares at you from under the table. When Ibu Citra finds a shard far from the cat's path, the story starts to unravel.",
			},
		],
	},
	"dilemma_elite_pesta_rahasia": {
		"id": "dilemma_elite_pesta_rahasia",
		"tier_id": "cluster_elite",
		"speaker_id": "ibu_citra",
		"title_id": "Pesta Kejutan untuk Pak Hendra",
		"title_en": "A Surprise for Pak Hendra",
		"prompt_id": "Ibu Citra berbisik bahwa malam ini dia ingin memberi kejutan ulang tahun untuk Pak Hendra. Dia meminta bantuan menghias ruang makan tanpa memberi tahu siapa pun di rumah.",
		"prompt_en": "Ibu Citra whispers that she wants to surprise Pak Hendra for his birthday tonight. She asks for help decorating the dining room without telling anyone else in the house.",
		"choices": [
			{
				"label_id": "Bantu Hias Ruang & Jaga Rahasia (-10 Energi)",
				"label_en": "Help Decorate & Keep the Secret (-10 Energy)",
				"delta_rp": 0, "xp": 30, "mood": 10, "trust": 10, "energy": -10,
				"outcome_id": "Balon krem, lilin, dan foto lama keluarga tersusun hangat. Pak Hendra terkejut saat lampu dinyalakan dan berkata ini ulang tahun terbaiknya.",
				"outcome_en": "Cream balloons, candles, and old family photos come together warmly. Pak Hendra is stunned when the lights come on and calls it his best birthday yet.",
			},
			{
				"label_id": "Bantu Seadanya Sambil Fokus Tugas Wajib (-3 Energi)",
				"label_en": "Give a Hand Between Required Chores (-3 Energy)",
				"delta_rp": 0, "xp": 15, "mood": 4, "trust": 4, "energy": -3,
				"outcome_id": "Beberapa balon dan taplak berhasil dipasang. Kejutannya tetap berjalan, meski ruang makan belum semeriah yang Ibu Citra bayangkan.",
				"outcome_en": "A few balloons and a tablecloth make it up. The surprise still works, though the room is not quite as festive as Ibu Citra pictured.",
			},
		],
	},
	"dilemma_elite_kembalian_lebih": {
		"id": "dilemma_elite_kembalian_lebih",
		"tier_id": "cluster_elite",
		"speaker_id": "kurir_paket",
		"title_id": "Kembalian Lebih dari Kurir",
		"title_en": "Too Much Change from the Courier",
		"prompt_id": "Kurir bahan makanan tergesa-gesa dan memberi kembalian Rp 100.000 lebih dari seharusnya. Dia sudah melaju sebelum kamu sempat menghitung.",
		"prompt_en": "The grocery courier is in a hurry and hands back Rp 100.000 too much change. He rides off before you finish counting.",
		"choices": [
			{
				"label_id": "Kejar & Kembalikan Uang Lebih ke Kurir",
				"label_en": "Catch Up & Return the Extra Money",
				"delta_rp": 0, "xp": 25, "mood": 8, "trust": 8, "energy": -2,
				"outcome_id": "Kurir berhenti dengan napas lega. Uang itu catatan setoran hari ini; dia berterima kasih berkali-kali dan mendoakanmu lancar bekerja.",
				"outcome_en": "The courier stops, relief flooding his face. That money was part of today's deposit; he thanks you again and again.",
			},
			{
				"label_id": "Diamkan Saja, Semoga Tidak Ditagih",
				"label_en": "Stay Quiet and Hope No One Notices",
				"delta_rp": 0, "xp": 5, "mood": -6, "trust": -8, "energy": 0,
				"outcome_id": "Kurir kembali sore dengan wajah panik mencari selisih setoran. Kamu mengembalikannya, tetapi rasa malu dan curiga sudah tertinggal.",
				"outcome_en": "The courier returns that afternoon, panicking over his short deposit. You hand it back, but embarrassment and suspicion linger.",
			},
		],
	},
	"dilemma_elite_tamu_medsos": {
		"id": "dilemma_elite_tamu_medsos",
		"tier_id": "cluster_elite",
		"speaker_id": "pak_hendra",
		"title_id": "Kamera Tamu di Ruang Pribadi",
		"title_en": "A Guest's Camera in Private Rooms",
		"prompt_id": "Seorang tamu membuka ponsel dan mulai merekam lorong kamar keluarga. Dia tersenyum sambil mengarahkan kamera ke foto anak-anak di dinding.",
		"prompt_en": "A guest lifts her phone and starts filming the family's bedroom corridor. She smiles while aiming the camera at the children's photos on the wall.",
		"choices": [
			{
				"label_id": "Tegur Sopan: Area Keluarga Tidak Boleh Direkam (-1 Energi)",
				"label_en": "Politely Say the Family Area Is Private (-1 Energy)",
				"delta_rp": 0, "xp": 20, "mood": 5, "trust": 10, "energy": -1,
				"outcome_id": "Tamu itu menurunkan ponselnya dan meminta maaf. Pak Hendra mendengar kejadiannya lalu berkata kamu telah menjaga rumah dengan baik.",
				"outcome_en": "The guest lowers her phone and apologizes. Pak Hendra hears about it and says you protected the household well.",
			},
			{
				"label_id": "Laporkan ke Ibu Citra Biar Beliau yang Menegur",
				"label_en": "Tell Ibu Citra and Let Her Handle It",
				"delta_rp": 0, "xp": 15, "mood": 2, "trust": 6, "energy": 0,
				"outcome_id": "Ibu Citra segera menemui tamunya dengan senyum tegas. Rekaman dihapus di depan mereka, walau sempat menegangkan.",
				"outcome_en": "Ibu Citra approaches her guest with a firm smile. The recording is deleted in front of them, though the moment is tense.",
			},
		],
	},
	"dilemma_kos_kamar_mandi": {
		"id": "dilemma_kos_kamar_mandi",
		"tier_id": "kamar_kos",
		"speaker_id": "mbak_dewi",
		"title_id": "Antrean Kamar Mandi Pagi",
		"title_en": "The Morning Bathroom Queue",
		"prompt_id": "Tiga penghuni kos mengantre di kamar mandi bersama, sementara seorang mahasiswa harus ujian pukul tujuh pagi. Di wastafel, cucian rendaman masih menumpuk.",
		"prompt_en": "Three boarders are queued for the shared bathroom while a student has a seven o'clock exam. Soaked laundry is still piled in the washbasin.",
		"choices": [
			{
				"label_id": "Atur Giliran & Tempel Jadwal Pagi (+8 Trust, +20 XP)",
				"label_en": "Set a Morning Rota & Post It (+8 Trust, +20 XP)",
				"delta_rp": 0, "xp": 20, "mood": 4, "trust": 8, "energy": -2,
				"outcome_id": "Kamu menempel jadwal giliran di pintu kamar mandi dan membantu memeras cucian. Mahasiswa ujian berangkat tenang; Ibu Melati memuji caramu mengatur tanpa ribut.",
				"outcome_en": "You post a turn schedule on the bathroom door and help wring the laundry. The student leaves calmly for the exam, and Ibu Melati praises how quietly you organized everyone.",
			},
			{
				"label_id": "Selesaikan Cucian Dulu, Biarkan Mereka Mengatur Sendiri (+12 XP, Risiko Trust)",
				"label_en": "Finish the Laundry, Let Them Sort It Out (+12 XP, Trust Risk)",
				"delta_rp": 0, "xp": 12, "mood": 0, "trust": -3, "energy": 0,
				"outcome_id": "Cucian selesai tepat waktu, tetapi mahasiswa ujian sempat terburu-buru dan meninggalkan handuk basah di lantai. Ibu Melati mendengar keluhan kecil itu.",
				"outcome_en": "The laundry gets done on time, but the exam student rushes out and leaves a wet towel on the floor. Ibu Melati hears a small complaint afterward.",
			},
		],
	},
	"dilemma_kampung_bola_gang": {
		"id": "dilemma_kampung_bola_gang",
		"tier_id": "kampung",
		"speaker_id": "pak_rt",
		"title_id": "Bola Nyasar di Gang Sempit",
		"title_en": "A Ball in the Narrow Alley",
		"prompt_id": "Anak-anak bermain bola di depan etalase kaca Ibu Tini. Bola baru saja memantul dekat jendela, dan sepeda motor warga berjajar di kedua sisi gang.",
		"prompt_en": "Children are playing ball right outside Ibu Tini's glass display. The ball has just bounced near the window, and neighbors' motorbikes line both sides of the alley.",
		"choices": [
			{
				"label_id": "Ajak Pindah ke Lapangan & Beri Minum (-4 Energi, +8 Trust)",
				"label_en": "Move the Game to the Field & Bring Water (-4 Energy, +8 Trust)",
				"delta_rp": 0, "xp": 22, "mood": 5, "trust": 8, "energy": -4,
				"outcome_id": "Kamu mengajak anak-anak pindah ke lapangan belakang dan membawa satu teko air minum. Mereka bermain lebih leluasa, dan Pak RT berterima kasih karena gang jadi aman.",
				"outcome_en": "You walk the children to the back field and bring a jug of water. They play freely, and Pak RT thanks you for making the alley safe.",
			},
			{
				"label_id": "Tegur Keras & Sita Bola (+10 XP, -5 Trust)",
				"label_en": "Scold Them & Confiscate the Ball (+10 XP, -5 Trust)",
				"delta_rp": 0, "xp": 10, "mood": -2, "trust": -5, "energy": 0,
				"outcome_id": "Suaramu membuat anak-anak terdiam dan pulang dengan kecewa. Etalase aman, tetapi beberapa tetangga menganggap caramu terlalu keras.",
				"outcome_en": "Your sharp voice silences the children and sends them home disappointed. The display is safe, but several neighbors think you were too harsh.",
			},
		],
	},
	"dilemma_p36_sampah": {
		"id": "dilemma_p36_sampah",
		"tier_id": "perumahan_36",
		"speaker_id": "pak_budi",
		"title_id": "Sampah Menumpuk di Balik Pagar",
		"title_en": "Trash Piled Behind the Fence",
		"prompt_id": "Sesudah libur panjang, karung sampah menumpuk di balik pagar dan mulai dikorek kucing. Truk sampah baru datang dua hari lagi, sementara baunya sudah tercium dari teras.",
		"prompt_en": "After the long holiday, trash bags have piled up behind the fence and cats are tearing at them. The garbage truck will not return for two days, and the smell already reaches the porch.",
		"choices": [
			{
				"label_id": "Pilah & Setor ke Bank Sampah (-6 Energi, +Rp 12.000)",
				"label_en": "Sort & Take It to the Recycling Bank (-6 Energy, +Rp 12.000)",
				"delta_rp": 12000, "xp": 22, "mood": 4, "trust": 8, "energy": -6,
				"outcome_id": "Kamu memilah plastik dan kertas, lalu menyetorkannya ke bank sampah komplek. Karung bekas dicuci dan pagar kembali bersih. Hasilnya Rp 12.000 dan pujian Pak Budi.",
				"outcome_en": "You sort plastic and paper and carry them to the neighborhood recycling bank. The remaining bags are washed down and the fence is clean again. You earn Rp 12.000 and Pak Budi's thanks.",
			},
			{
				"label_id": "Semprot Pewangi & Tunggu Truk Datang (+8 XP, Risiko Trust)",
				"label_en": "Spray Deodorizer & Wait for the Truck (+8 XP, Trust Risk)",
				"delta_rp": 0, "xp": 8, "mood": -2, "trust": -3, "energy": 0,
				"outcome_id": "Aroma sampah hanya tertutup sebentar. Menjelang malam, tetangga sebelah mengetuk pagar dan mengeluh soal kucing yang makin ramai.",
				"outcome_en": "The deodorizer masks the smell only briefly. By evening, the neighbor next door knocks on the fence to complain about the growing crowd of cats.",
			},
		],
	},
	"dilemma_p45_kebaya": {
		"id": "dilemma_p45_kebaya",
		"tier_id": "perumahan_45",
		"speaker_id": "kakak_nadine",
		"title_id": "Kebaya Kondangan Salah Setrika",
		"title_en": "The Wedding Kebaya Ironed Wrong",
		"prompt_id": "Kebaya Kakak Nadine untuk pernikahan sepupunya besok meninggalkan bekas kilau dari setrika yang terlalu panas. Penjahit langganan sudah tutup, dan acaranya dimulai pagi-pagi sekali.",
		"prompt_en": "Kak Nadine's kebaya for her cousin's wedding tomorrow has a shiny scorch mark from an iron that was too hot. The usual tailor is closed, and the ceremony starts early.",
		"choices": [
			{
				"label_id": "Akui Jujur & Tutupi dengan Bros Rapi (-2 Energi, +8 Trust)",
				"label_en": "Own Up & Cover It with a Neat Brooch (-2 Energy, +8 Trust)",
				"delta_rp": 0, "xp": 20, "mood": 4, "trust": 8, "energy": -2,
				"outcome_id": "Kamu mengaku terus terang, lalu membantu memasang bros perak dan selendang yang menutupi bekasnya dengan cantik. Kakak Nadine menarik napas lega dan berterima kasih atas kejujuranmu.",
				"outcome_en": "You admit what happened, then help pin a silver brooch and shawl over the mark so it looks intentional. Kak Nadine exhales with relief and thanks you for your honesty.",
			},
			{
				"label_id": "Tukar dengan Kebaya Lain Diam-Diam (+10 XP, Risiko Trust)",
				"label_en": "Swap It for Another Kebaya Quietly (+10 XP, Trust Risk)",
				"delta_rp": 0, "xp": 10, "mood": -3, "trust": -5, "energy": 0,
				"outcome_id": "Kebaya pengganti terlihat mirip, tetapi sesampai di acara keluarga langsung menyadari potongannya berbeda. Kakak Nadine dan Ibu Sari kecewa karena tidak diberi tahu.",
				"outcome_en": "The replacement looks similar, but family at the wedding notice the different cut straight away. Kak Nadine and Ibu Sari are hurt that you did not tell them.",
			},
		],
	},
	"dilemma_elite_rapor": {
		"id": "dilemma_elite_rapor",
		"tier_id": "cluster_elite",
		"speaker_id": "ibu_citra",
		"title_id": "Rapor yang Disembunyikan",
		"title_en": "The Hidden Report Card",
		"prompt_id": "Saat merapikan ruang belajar, kamu menemukan rapor terlipat di bawah sofa. Anak bungsu memohon agar kamu tidak memberi tahu Pak Hendra dan Ibu Citra.",
		"prompt_en": "While tidying the study, you find a crumpled report card under the sofa. The youngest child begs you not to tell Pak Hendra and Ibu Citra.",
		"choices": [
			{
				"label_id": "Dengarkan Dulu & Dampingi Bicara Jujur (+8 Trust, +22 XP)",
				"label_en": "Listen First & Walk Them Through an Honest Talk (+8 Trust, +22 XP)",
				"delta_rp": 0, "xp": 22, "mood": 5, "trust": 8, "energy": -2,
				"outcome_id": "Kamu mendengarkan kekhawatiran anak itu, lalu menemaninya menemui Ibu Citra. Nilainya memang turun, tetapi orang tua menghargai kejujuran dan menyusun jadwal belajar bersama. Kamu dipercaya lebih jauh.",
				"outcome_en": "You listen to the child's worry, then sit beside them while they speak to Ibu Citra. The grades have slipped, but the parents value the honesty and make a study plan together. They trust you more for it.",
			},
			{
				"label_id": "Simpan Rahasia Anak & Bantu Belajar Diam-Diam (+12 XP, Risiko Trust)",
				"label_en": "Keep the Secret & Tutor in Private (+12 XP, Trust Risk)",
				"delta_rp": 0, "xp": 12, "mood": 2, "trust": -4, "energy": 0,
				"outcome_id": "Kamu menyimpan rapor itu dan mengajari anak berhitung diam-diam. Beberapa hari kemudian Ibu Citra menemukan kertas itu di laci dan bertanya mengapa kamu tidak berkata apa-apa.",
				"outcome_en": "You tuck the report card away and quietly coach the child through arithmetic. Days later Ibu Citra finds the paper in a drawer and asks why you said nothing.",
			},
		],
	},
}

static func should_trigger(tier_id: String, elapsed_s: float, already_triggered: bool, completed_count: int, blocked_by_ui_or_event: bool) -> bool:
	if already_triggered or blocked_by_ui_or_event:
		return false
	if elapsed_s < 10.0 or completed_count < 1:
		return false
	return not pick_for_tier(tier_id).is_empty()

static func pick_for_tier(tier_id: String, save: Dictionary = {}) -> Dictionary:
	var candidates: Array = []
	for did in DILEMMAS.keys():
		var d: Dictionary = DILEMMAS[did]
		if String(d.get("tier_id", "")) == tier_id:
			candidates.append(d)
	if candidates.is_empty():
		return {}

	var resolved: Array = save.get("resolved_dilemmas", [])
	var unresolved: Array = []
	for c in candidates:
		if not (String(c.get("id", "")) in resolved):
			unresolved.append(c)

	var pool: Array = unresolved if not unresolved.is_empty() else candidates
	var day_idx: int = int(save.get("day", 1))
	return pool[posmod(day_idx, pool.size())]

static func resolve_choice(save: Dictionary, call_state: Dictionary, shift: Dictionary, dilemma_id: String, choice_idx: int) -> Dictionary:
	if not DILEMMAS.has(dilemma_id):
		return {"ok": false, "reason": "unknown_dilemma", "save": save, "call_state": call_state, "shift": shift}
	var d: Dictionary = DILEMMAS[dilemma_id]
	var choices: Array = d.get("choices", [])
	if choice_idx < 0 or choice_idx >= choices.size():
		return {"ok": false, "reason": "invalid_choice", "save": save, "call_state": call_state, "shift": shift}

	var ch: Dictionary = choices[choice_idx]
	var req_up: String = String(ch.get("required_upgrade", ""))
	if req_up != "":
		var unlocked_ups: Array = save.get("unlocked_kos_upgrades", [])
		if not (req_up in unlocked_ups):
			return {"ok": false, "reason": "upgrade_required", "save": save, "call_state": call_state, "shift": shift}

	var nxt_sv := save.duplicate(true)
	var nxt_cs := call_state.duplicate(true)
	var nxt_sh := shift.duplicate(true)

	var resolved: Array = nxt_sv.get("resolved_dilemmas", []).duplicate()
	var first_time := not (dilemma_id in resolved)
	if first_time:
		resolved.append(dilemma_id)
		nxt_sv["resolved_dilemmas"] = resolved

	var delta_rp := int(ch.get("delta_rp", 0))
	if not first_time and delta_rp > 0:
		delta_rp = mini(delta_rp, 5000)
	nxt_sv["balance_rp"] = maxi(0, int(nxt_sv.get("balance_rp", 0)) + delta_rp)
	if delta_rp > 0:
		nxt_sv["total_earnings_rp"] = int(nxt_sv.get("total_earnings_rp", 0)) + delta_rp

	var xp_gain := int(ch.get("xp", 0)) if first_time else 0
	nxt_sv["xp"] = int(nxt_sv.get("xp", 0)) + xp_gain

	var max_e := Progression.get_max_energy(nxt_sv)
	var delta_e := int(ch.get("energy", 0))
	nxt_sv["energy"] = clampi(int(nxt_sv.get("energy", max_e)) + delta_e, 0, max_e)
	if not nxt_sh.is_empty():
		var sh_max := maxi(10, int(nxt_sh.get("max_energy", max_e)))
		nxt_sh["energy"] = clampi(int(nxt_sh.get("energy", sh_max)) + delta_e, 0, sh_max)

	nxt_sv["mood"] = clampi(int(nxt_sv.get("mood", 65)) + int(ch.get("mood", 0)), 0, 100)
	if not nxt_cs.is_empty():
		nxt_cs["mood"] = clampi(int(nxt_cs.get("mood", 60)) + int(ch.get("mood", 0)), 0, 100)
		nxt_cs["trust"] = clampi(int(nxt_cs.get("trust", 60)) + int(ch.get("trust", 0)), 0, 100)

	return {
		"ok": true,
		"first_time": first_time,
		"xp_gained": xp_gain,
		"delta_rp": delta_rp,
		"outcome_id": String(ch.get("outcome_id", "")),
		"outcome_en": String(ch.get("outcome_en", "")),
		"speaker_id": String(d.get("speaker_id", "player")),
		"save": nxt_sv,
		"call_state": nxt_cs,
		"shift": nxt_sh,
	}
