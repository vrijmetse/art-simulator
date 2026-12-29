extends RefCounted

# Plain-language disclosure of what this build does. This is a development-build
# Privacy & Data Center, not the final published privacy policy.
const SECTIONS := [
	{
		"title_id": "Ringkasan",
		"title_en": "Overview",
		"body_id": "ART Simulator dapat dimainkan sepenuhnya secara offline. Akun, simpanan daring, papan peringkat daring, dan analitik bersifat opsional.",
		"body_en": "ART Simulator is fully playable offline. Accounts, cloud saves, the online leaderboard and analytics are optional.",
	},
	{
		"title_id": "Data di Perangkat",
		"title_en": "On-Device Data",
		"body_id": "Progres permainan, pengaturan, nama panggilan, kualitas grafis, dan catatan harian disimpan di folder data game pada perangkat ini. Aplikasi tidak meminta akses kontak, lokasi, mikrofon, kamera, atau galeri.",
		"body_en": "Game progress, settings, display name, graphics choices and daily logs are stored in the game's data folder on this device. The app does not request access to contacts, location, microphone, camera or gallery.",
	},
	{
		"title_id": "Akun Opsional",
		"title_en": "Optional Account",
		"body_id": "Saat mendaftar atau masuk, email, nama panggilan, dan kata sandi dikirim ke alamat layanan yang kamu tentukan untuk autentikasi. Layanan rujukan menyimpan hash kata sandi, bukan teks biasa. Token sesi disimpan di perangkat. Gunakan alamat layanan HTTPS yang tepercaya saat rilis.",
		"body_en": "When you register or sign in, your email, display name and password are sent to the service address you choose for authentication. The reference service stores a password hash, not plaintext. A session token is stored on this device. Use a trusted HTTPS service address in release.",
	},
	{
		"title_id": "Simpanan Daring & Peringkat",
		"title_en": "Cloud Saves & Leaderboard",
		"body_id": "Kamu memilih kapan mengunggah atau mengunduh simpanan. Unggahan mengirim isi simpanan ke alamat layanan yang kamu masukkan. Papan peringkat daring menampilkan nama panggilan, XP, jumlah shift selesai, dan tingkat karier.",
		"body_en": "You choose when to upload or download a save. An upload sends the save contents to the service address you enter. The online leaderboard shows your display name, XP, completed shifts and career tier.",
	},
	{
		"title_id": "Analitik",
		"title_en": "Analytics",
		"body_id": "Analitik nonaktif secara bawaan. Jika diaktifkan, game mengantrekan peristiwa seperti mulai atau selesai shift, latihan harian, dan unggah atau unduh simpanan. Antrean dibatasi 60 peristiwa dan tidak berisi email, kata sandi, atau data pembayaran. Menonaktifkan izin menghapus antrean yang tertunda.",
		"body_en": "Analytics is off by default. When enabled, the game queues events such as shift start or completion, daily practice and save upload or download. The queue is capped at 60 events and contains no email, password or payment data. Turning consent off clears pending events.",
	},
	{
		"title_id": "Pembelian & Iklan",
		"title_en": "Purchases & Ads",
		"body_id": "Build pengembangan ini tidak memproses pembayaran nyata dan tidak menampilkan iklan. Pengujian layanan sandbox bukan pembelian. Sebelum pembelian berbayar atau iklan diaktifkan untuk rilis, pemberitahuan ini dan formulir toko harus diperbarui.",
		"body_en": "This development build processes no real payments and shows no ads. Sandbox service tests are not purchases. Before paid purchases or ads are enabled for release, this notice and the store disclosures must be updated.",
	},
	{
		"title_id": "Kendali & Penghapusan",
		"title_en": "Controls & Deletion",
		"body_id": "Lewat Akun & Cloud kamu dapat mengekspor data akun, menarik izin analitik, dan menghapus akun daring dengan konfirmasi kata sandi. Penghapusan menghapus akun, simpanan daring, data analitik, dan catatan pembelian dari layanan; simpanan lokal tetap ada.",
		"body_en": "In Account & Cloud you can export account data, withdraw analytics consent and delete the online account after password confirmation. Deletion removes the account, cloud save, analytics and purchase records from the service; the local save remains.",
	},
	{
		"title_id": "Publikasi & Kontak",
		"title_en": "Publication & Contact",
		"body_id": "Kebijakan privasi lengkap, ketentuan layanan, dan kontak dukungan belum diterbitkan untuk build ini. Sebelum rilis toko, tautan publik dan persetujuan legal harus ditambahkan.",
		"body_en": "The full privacy policy, terms of service and support contact have not been published for this build. Before store release, public links and legal sign-off must be added.",
	},
]
