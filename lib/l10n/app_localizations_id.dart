// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get appTitle => 'Honbap: Table for One';

  @override
  String get appShortName => 'Honbap';

  @override
  String get tabFind => 'Cari';

  @override
  String get tabRecommend => 'Untukmu';

  @override
  String get tabMy => 'Catatanku';

  @override
  String get tabOwner => 'Pemilik';

  @override
  String get language => 'Bahasa';

  @override
  String get langSystem => 'Ikuti sistem';

  @override
  String get langKo => '한국어';

  @override
  String get langEn => 'English';

  @override
  String get cancel => 'Batal';

  @override
  String get confirm => 'OK';

  @override
  String get close => 'Tutup';

  @override
  String get retry => 'Coba lagi';

  @override
  String get onboardTitle => 'Hanya tempat yang ramah untuk makan sendiri';

  @override
  String get onboardSub =>
      'Restoran bersertifikat sudah berjanji memenuhi tiga hal ini. Restoran lain adalah kandidat yang tampak cocok untuk makan sendiri.';

  @override
  String get principleSeatTitle => 'Bebas pilih kursi';

  @override
  String get principleSeatBody =>
      'Tamu yang datang sendiri boleh duduk di meja 2 atau 4 orang jika kosong. Restoran yang mungkin meminta berbagi meja akan memberi tahu sejak awal.';

  @override
  String get principleMealTitle => 'Porsi satu orang yang layak';

  @override
  String get principleMealBody =>
      'Pesanan satu porsi diterima. Restoran yang menyajikan lauk pendamping lebih sedikit akan memberi tahu sejak awal.';

  @override
  String get principleRespectTitle => 'Tanpa tekanan';

  @override
  String get principleRespectBody =>
      'Tidak ada yang menyuruh Anda buru-buru atau pindah tempat.';

  @override
  String get onboardLocation =>
      'Izinkan akses lokasi untuk rekomendasi di sekitar Anda. Selama aplikasi terbuka, berada 10+ menit di dekat restoran akan dicatat sebagai \"pernah dikunjungi\" — Anda bisa menghapusnya kapan saja di Catatanku.';

  @override
  String get start => 'Mulai';

  @override
  String get roleTitle => 'Bagaimana Anda akan memakai aplikasi ini?';

  @override
  String get roleCustomer => 'Saya pelanggan';

  @override
  String get roleCustomerBody =>
      'Tanpa daftar. Penilaian dan kunjungan disimpan di server kami dengan ID perangkat anonim, dan semuanya bisa dihapus di Catatanku.';

  @override
  String get roleOwner => 'Masuk sebagai pemilik';

  @override
  String get roleOwnerBody =>
      'Daftarkan restoran Anda dengan izin usaha dan kelola menu serta kode QR Anda.';

  @override
  String get ownerLoginTitle => 'Masuk pemilik';

  @override
  String get ownerSignupTitle => 'Daftar pemilik';

  @override
  String get email => 'Email';

  @override
  String get password => 'Kata sandi';

  @override
  String get passwordHint => 'Minimal 8 karakter';

  @override
  String get ownerName => 'Nama atau nama restoran';

  @override
  String get phone => 'Telepon';

  @override
  String get signIn => 'Masuk';

  @override
  String get signUp => 'Daftar';

  @override
  String get switchToSignup => 'Belum punya akun · Daftar';

  @override
  String get switchToLogin => 'Sudah punya akun · Masuk';

  @override
  String get loginFailed => 'Email atau kata sandi salah';

  @override
  String get emailExists => 'Email ini sudah terdaftar';

  @override
  String authFailed(String error) {
    return 'Gagal masuk: $error';
  }

  @override
  String get ownerTerms =>
      'Dengan mendaftar, Anda setuju data usaha Anda diperiksa ke Kantor Pajak Nasional Korea.';

  @override
  String get ownerHomeTitle => 'Pemilik';

  @override
  String get howItWorks =>
      'Daftarkan restoran (gratis) → izin usaha diperiksa otomatis → setelah disetujui, restoran muncul di peta sebagai restoran bersertifikat ramah makan sendiri.';

  @override
  String get myStores => 'Restoranku';

  @override
  String get noStores =>
      'Belum ada restoran. Unggah foto izin usaha dan restoran Anda tampil dalam hitungan menit.';

  @override
  String get registerStore => 'Daftarkan restoran';

  @override
  String get free => 'Gratis';

  @override
  String get sponsorBuy => 'Beli slot sponsor';

  @override
  String sponsoredUntil(String date) {
    return 'Sponsor sampai $date';
  }

  @override
  String get notSponsored => 'Tidak disponsori';

  @override
  String get registrationsHeader => 'Permintaan pendaftaran';

  @override
  String get ordersHeader => 'Pembayaran';

  @override
  String get orderPaid => 'Lunas';

  @override
  String get orderPending => 'Menunggu';

  @override
  String get orderFailed => 'Gagal';

  @override
  String get deleteAccount => 'Hapus akun';

  @override
  String get deleteAccountBody =>
      'Email, kata sandi, nama, nomor telepon, permintaan pendaftaran (termasuk foto izin usaha dan menu) serta permintaan iklan Anda akan langsung dihapus dan tidak bisa dipulihkan. Restoran yang sudah disetujui tetap ada di peta, tetapi tidak lagi terhubung dengan akun ini. Riwayat pembayaran disimpan selama jangka waktu yang diwajibkan hukum.';

  @override
  String get deleteAccountDone => 'Akun Anda sudah dihapus.';

  @override
  String get deleteAccountFailed =>
      'Gagal menghapus akun. Silakan coba lagi sebentar lagi.';

  @override
  String get privacyPolicy => 'Privasi';

  @override
  String get termsOfUse => 'Ketentuan';

  @override
  String get support => 'Bantuan';

  @override
  String get signOut => 'Keluar';

  @override
  String get adInquiry => 'Tanya iklan kupon & Instagram';

  @override
  String loggedInAs(String email) {
    return 'Masuk sebagai $email';
  }

  @override
  String get payTitle => 'Slot sponsor';

  @override
  String get chooseStore => 'Restoran yang mana?';

  @override
  String get chooseProduct => 'Paket';

  @override
  String get duration => 'Durasi';

  @override
  String monthsN(int n) {
    return '$n bln';
  }

  @override
  String perMonth(String price) {
    return '$price/bln';
  }

  @override
  String total(String amount) {
    return 'Total $amount';
  }

  @override
  String get payNow => 'Bayar';

  @override
  String get payOpening =>
      'Halaman pembayaran sudah terbuka di browser. Kembali ke sini setelah selesai.';

  @override
  String get payWaiting => 'Menunggu pembayaran…';

  @override
  String get payDone => 'Pembayaran berhasil. Slot sponsor Anda sudah aktif.';

  @override
  String payFailed(String reason) {
    return 'Pembayaran gagal: $reason';
  }

  @override
  String get payNeedStore =>
      'Daftarkan restoran dan tunggu persetujuan terlebih dahulu.';

  @override
  String get payTestNote =>
      'Mode uji pembayaran — tidak ada tagihan sungguhan.';

  @override
  String get priceOnRequest => 'Hubungi kami';

  @override
  String get sponsorExplain =>
      'Restoran sponsor tampil paling atas di pencarian dan rekomendasi, selalu dengan label \"Sponsor\". Penilaian pelanggan tidak pernah dicampur.';

  @override
  String get searchHint => 'Restoran, menu, area, atau stasiun';

  @override
  String get placesHeader => 'Tempat';

  @override
  String get storesHeader => 'Restoran';

  @override
  String get noStoresYet => 'Belum ada restoran yang cocok';

  @override
  String searchNothing(String q) {
    return 'Tidak ada hasil untuk \"$q\"';
  }

  @override
  String get filterHonbap => 'Makan sendiri';

  @override
  String get filterHonsul => 'Minum sendiri';

  @override
  String get reset => 'Atur ulang';

  @override
  String get registerMyStore => 'Daftarkan restoranku';

  @override
  String get sponsored => 'Sponsor';

  @override
  String get visitedBefore => 'Pernah ke sini';

  @override
  String menuMatch(String menu) {
    return 'Menu: $menu';
  }

  @override
  String get mapNeedsKey =>
      'Tambahkan Naver Map Client ID untuk menampilkan peta di sini.\n(--dart-define-from-file=config/dart_defines.json)';

  @override
  String get promise => 'Janji untuk tamu sendiri';

  @override
  String get soloMenu => 'Menu satu orang';

  @override
  String get approx => 'sekitar ';

  @override
  String get estimateNote =>
      'Harga bertanda \"sekitar\" adalah perkiraan yang belum dikonfirmasi restoran. Harga sebenarnya bisa berbeda.';

  @override
  String get ourRatings => 'Penilaian pelanggan';

  @override
  String get naverReviews => 'Ulasan Naver';

  @override
  String get directions => 'Rute';

  @override
  String get didYouVisit => 'Pernah ke sini?';

  @override
  String get myRating => 'Penilaianku (ketuk untuk mengubah)';

  @override
  String get markVisited => 'Tandai pernah dikunjungi';

  @override
  String get markedVisited =>
      'Ditandai pernah dikunjungi (ketuk untuk menghapus)';

  @override
  String get visitedSaved => 'Disimpan sebagai pernah dikunjungi';

  @override
  String get visitedRemoved => 'Kunjungan dihapus';

  @override
  String get reportButton => 'Tidak ramah tamu sendiri, atau sudah tutup';

  @override
  String get reportWhat => 'Apa masalahnya?';

  @override
  String reportDone(String reason, int n) {
    return 'Sudah dilaporkan ($reason, total $n). Kami akan memeriksa dan memperbarui.';
  }

  @override
  String get preCertCandidate =>
      'Belum bersertifikat. Ditampilkan sebagai kandidat karena orang mencarinya dengan kata \"makan sendiri\". Beri tahu kami di bawah jika itu keliru.';

  @override
  String get preCertFranchise =>
      'Belum bersertifikat, tetapi di sini banyak orang biasa makan sendiri.';

  @override
  String get seat => 'Kursi';

  @override
  String get seatPromise => 'Duduk di mana saja';

  @override
  String get meal => 'Makanan';

  @override
  String get mealPromise => 'Porsi satu orang yang layak';

  @override
  String get sameForSolo => 'Pesanan satu orang disajikan sama';

  @override
  String get service => 'Pelayanan';

  @override
  String get servicePromise => 'Tanpa tekanan';

  @override
  String headsUp(Object note) {
    return 'Perlu diketahui: $note';
  }

  @override
  String get noRatingsYet => 'Belum ada penilaian';

  @override
  String ratingLine(String avg, int n) {
    return '$avg · $n penilaian';
  }

  @override
  String howWasIt(String name) {
    return 'Bagaimana $name?';
  }

  @override
  String get tapOnce => 'Cukup satu ketukan. Penilaian pertama dapat 100p.';

  @override
  String get later => 'Nanti';

  @override
  String get recTitle => 'Mau makan sendiri di mana hari ini?';

  @override
  String get recSub =>
      'Dalam radius 3 km kami mempertimbangkan kisaran harga biasa Anda, jarak, penilaian, dan tempat yang pernah Anda kunjungi.';

  @override
  String get surpriseButton => 'Pilihkan untukku';

  @override
  String get byScore => 'Menurut skor';

  @override
  String get all => 'Semua';

  @override
  String recError(String error) {
    return 'Gagal memuat rekomendasi: $error';
  }

  @override
  String get recEmpty => 'Belum ada restoran terdaftar di sekitar sini';

  @override
  String get profileTitle =>
      'Lihat ke mana orang seperti Anda pergi (opsional)';

  @override
  String get similarTooltip => 'Pilihan orang yang mirip denganku';

  @override
  String soloMenuPrice(String price) {
    return 'menu satu orang sekitar $price';
  }

  @override
  String get myTitle => 'Catatan makan sendiriku';

  @override
  String get points => 'Poin';

  @override
  String get ratings => 'Penilaian';

  @override
  String get visits => 'Dikunjungi';

  @override
  String get badge => 'Lencana';

  @override
  String get notYet => 'belum ada';

  @override
  String get pointsNote =>
      '100p untuk penilaian pertama di tiap restoran, plus lencana dan bonus di 5 · 20 · 50 penilaian.';

  @override
  String get favorites => 'Langgananku (👍 ke atas)';

  @override
  String get favoritesEmpty =>
      'Belum ada. Beri 👍 pada restoran yang pernah Anda kunjungi dan restoran itu akan muncul di sini.';

  @override
  String get notAgain => 'Tidak lagi';

  @override
  String get visitsHeader => 'Dikunjungi (otomatis lewat GPS)';

  @override
  String get visitsNote =>
      'Dicatat selama aplikasi terbuka, berdasarkan restoran terdekat. Salah tempat? Ketuk ✕ — data juga dihapus dari server.';

  @override
  String get auto => 'otomatis';

  @override
  String get manual => 'manual';

  @override
  String get areYouOwner => 'Anda pemilik restoran?';

  @override
  String get ownerArea => 'Halaman pemilik';

  @override
  String get adRequest => 'Ajukan iklan';

  @override
  String get registerTitle => 'Daftarkan restoranku';

  @override
  String get myRegistrations => 'Permintaanku';

  @override
  String get promise3 => 'Tiga janji untuk tamu sendiri';

  @override
  String get promise3Body =>
      '① Tamu sendiri boleh duduk di kursi mana pun ② Porsi satu orang yang layak (sampaikan perbedaannya sejak awal) ③ Tanpa tekanan';

  @override
  String get storeName => 'Nama restoran';

  @override
  String get phoneOptional => 'Telepon (opsional)';

  @override
  String get kind => 'Jenis';

  @override
  String get cuisinesMulti => 'Jenis masakan (boleh pilih beberapa)';

  @override
  String get drinksMulti => 'Minuman (boleh pilih beberapa)';

  @override
  String get seatQuestion =>
      'Kursi — saat ramai, apakah tamu sendiri mungkin diminta berbagi meja?';

  @override
  String get shareNoteHint =>
      'Kapan dan meja mana (mis. makan siang hari kerja, meja 4 orang)';

  @override
  String get soloNoteHint =>
      'Apa yang berbeda untuk pesanan satu orang (mis. lauk 4 → 3). Kosongkan jika tidak ada';

  @override
  String get bizDocRequired => 'Foto izin usaha (wajib)';

  @override
  String get bizDocNote =>
      'Foto diunggah dan dibaca otomatis di server kami (nomor registrasi, nama, pemilik), lalu dicocokkan dengan Kantor Pajak Nasional Korea. Foto disimpan secara privat, hanya dipakai untuk pemeriksaan ini, dan dihapus saat Anda menghapus akun.';

  @override
  String get bizDocUpload => 'Unggah izin usaha';

  @override
  String get menuPhotosOptional => 'Foto menu (opsional, boleh beberapa)';

  @override
  String get menuPhotosNote =>
      'Kami membaca nama menu dan harga untuk \"menu satu orang\" dan rekomendasi.';

  @override
  String get submitRegister => 'Kirim';

  @override
  String get registering => 'Mengunggah…';

  @override
  String get registerFree =>
      'Pendaftaran gratis. Setelah restoran mengumpulkan sejumlah penilaian tertentu, kami mungkin mengenakan biaya — Anda akan diberi tahu terlebih dahulu.';

  @override
  String get needNameAndDoc => 'Nama restoran dan foto izin usaha wajib diisi';

  @override
  String get accepted => 'Diterima';

  @override
  String get acceptedBody =>
      'Kami memeriksa izin usaha dan biasanya restoran tampil dalam hitungan menit. Lihat hasilnya di \"Permintaanku\" di bawah.';

  @override
  String registerFailed(String error) {
    return 'Gagal mengirim: $error';
  }

  @override
  String get takePhoto => 'Ambil foto';

  @override
  String get fromGallery => 'Pilih dari galeri';

  @override
  String get regApproved => 'Disetujui · tampil di peta';

  @override
  String regRejected(String reason) {
    return 'Ditolak · $reason';
  }

  @override
  String get regError => 'Sedang diperiksa (mencoba ulang setelah error)';

  @override
  String get regPending =>
      'Sedang diperiksa · biasanya selesai dalam beberapa menit';

  @override
  String get adTitle => 'Ajukan iklan';

  @override
  String get adWhich => 'Iklan apa yang Anda inginkan?';

  @override
  String get adPlanTopLocal => 'Slot sponsor bersama lingkungan';

  @override
  String get adPlanTopLocalDesc =>
      '5–10 restoran terdekat bergiliran tampil paling atas di \"Makan apa ya?\" dan pencarian. Paling murah.';

  @override
  String get adPlanTopSolo => 'Slot sponsor tunggal';

  @override
  String get adPlanTopSoloDesc =>
      'Hanya restoran Anda di posisi teratas pencarian dan rekomendasi, dengan label \"Sponsor\".';

  @override
  String get adPlanCoupon => 'Kupon diskon';

  @override
  String get adPlanCouponDesc =>
      'Kupon di halaman restoran Anda yang bisa ditukar pelanggan dengan poin ulasan.';

  @override
  String get adPlanInsta => 'Iklan Instagram lokal';

  @override
  String get adPlanInstaDesc =>
      'Kami membuat dan menjalankan kampanye Instagram bertarget lokasi untuk Anda.';

  @override
  String get period => 'Periode';

  @override
  String get contact => 'Kontak (telepon atau email)';

  @override
  String get noteOptional => 'Catatan (opsional)';

  @override
  String get submit => 'Kirim';

  @override
  String get sending => 'Mengirim…';

  @override
  String get adNote =>
      'Restoran sponsor diberi label \"Sponsor\" dan tidak pernah dicampur dengan penilaian pelanggan atau peringkat sertifikasi. Harga akan kami sampaikan saat menelepon.';

  @override
  String get adAccepted => 'Permintaan terkirim';

  @override
  String get adAcceptedBody =>
      'Kami akan menghubungi Anda dalam satu hari untuk menentukan harga dan tanggal mulai, sekaligus menjelaskan pembayarannya.';

  @override
  String get adNeedNameContact => 'Masukkan nama restoran dan kontak';

  @override
  String adFailed(String error) {
    return 'Gagal mengirim: $error';
  }

  @override
  String badgeCertified(String kind) {
    return 'Bersertifikat $kind';
  }

  @override
  String badgePartner(String kind) {
    return 'Merek mitra · $kind';
  }

  @override
  String badgeOk(String kind) {
    return 'Ramah tamu sendiri';
  }

  @override
  String badgeCandidate(String kind) {
    return 'Belum diverifikasi';
  }

  @override
  String get myLocation => 'Lokasiku';

  @override
  String get locationDenied =>
      'Izin lokasi mati, jadi kami tidak bisa menemukan lokasi Anda. Izinkan di Pengaturan.';

  @override
  String get locationOff => 'Layanan lokasi mati. Nyalakan di Pengaturan.';

  @override
  String get locationFailed =>
      'Tidak bisa mendapatkan lokasi Anda. Coba lagi sebentar lagi.';

  @override
  String get openSettings => 'Buka Pengaturan';

  @override
  String get findNearby => 'Cari tempat terdekat';

  @override
  String get noStoresHint => 'Coba geser peta atau kurangi filter.';

  @override
  String get deleteMyData => 'Hapus semua catatanku';

  @override
  String get deleteMyDataBody =>
      'Penilaian, kunjungan, poin, jenis kelamin, dan kelompok usia Anda dihapus dari server kami dan tidak bisa dipulihkan.';

  @override
  String get deleteMyDataDone => 'Semua catatan Anda sudah dihapus.';

  @override
  String get loadFailed => 'Gagal memuat. Periksa koneksi Anda.';

  @override
  String get ownerSignIn => 'Masuk sebagai pemilik';

  @override
  String get ownerGate =>
      'Masuk untuk mendaftarkan dan mengelola restoran. Pendaftaran gratis.';

  @override
  String get agreeTerms =>
      'Saya setuju dengan Ketentuan Penggunaan dan Kebijakan Privasi';

  @override
  String get needAgree => 'Harap setujui Ketentuan dan Kebijakan Privasi.';

  @override
  String get soloMainLegend => '👍 = hidangan utama yang pas untuk satu orang';

  @override
  String get noRatingsHint =>
      'Belum ada penilaian. Kalau pernah ke sini, jadilah yang pertama menilai.';

  @override
  String get navDefault => 'Peta';

  @override
  String get tooMany => 'Terlalu banyak permintaan. Silakan coba lagi nanti.';

  @override
  String get reachWalk => 'Jalan kaki';

  @override
  String reachCar(int n) {
    return 'Berkendara $n mnt';
  }

  @override
  String get reachCarHour => 'Berkendara 1 jam';

  @override
  String etaCar(int n) {
    return '~$n mnt berkendara';
  }

  @override
  String etaWalk(int n) {
    return '~$n mnt jalan kaki';
  }

  @override
  String get navTransit => 'Transportasi umum & jalan kaki';

  @override
  String get navCar => 'Berkendara (navigasi)';

  @override
  String get partnerRequest => 'Ajukan kemitraan';

  @override
  String get partnerTitle => 'Permintaan kemitraan';

  @override
  String get partnerIntro =>
      'Restoran yang berjanji memenuhi tiga prinsip ini mendapat tanda \"Bersertifikat ramah tamu sendiri\" dan stiker pintu. Saat ini gratis. Dokumen yang diperlukan hanya foto izin usaha. Kami membaca nama dan alamat restoran dari foto itu.';

  @override
  String get partnerP1 =>
      'Kursi — tamu sendiri boleh duduk di kursi kosong mana pun. Jika mungkin meminta berbagi meja, kami beri tahu sejak awal.';

  @override
  String get partnerP2 =>
      'Porsi — kami menerima pesanan satu porsi. Perbedaan apa pun dicantumkan di menu dan di aplikasi.';

  @override
  String get partnerP3 =>
      'Pelayanan — tanpa tekanan, tanpa terburu-buru, sambutan yang sama.';

  @override
  String get partnerPhone => 'Telepon';

  @override
  String get partnerContact => 'Nama kontak';

  @override
  String get partnerNote => 'Catatan (opsional)';

  @override
  String get partnerSubmit => 'Kirim permintaan';

  @override
  String get partnerNeedAgree => 'Harap setujui ketiga prinsip.';

  @override
  String partnerDone(String no) {
    return 'Nomor permintaan $no\nTim kami akan memeriksa dan menyetujuinya. Sebutkan nomor ini saat menghubungi kami.';
  }

  @override
  String get partnersHeader => 'Permintaan kemitraan';

  @override
  String get partnerPending => 'Sedang ditinjau';

  @override
  String get partnerApproved => 'Disetujui';

  @override
  String partnerRejected(String reason) {
    return 'Ditunda: $reason';
  }

  @override
  String get partnerFailed =>
      'Gagal mengirim permintaan. Silakan coba lagi sebentar lagi.';

  @override
  String get partnerBizDoc => 'Foto izin usaha';

  @override
  String get partnerBizHint => 'Foto dari depan agar tulisannya jelas.';

  @override
  String get partnerNeedDoc =>
      'Harap tambahkan foto izin usaha dan nomor telepon.';

  @override
  String get qrLink => 'Hubungkan stiker QR';

  @override
  String get qrIntro =>
      'Tempel stikernya, lalu pindai di sini untuk menghubungkannya ke restoran ini. Untuk stiker meja, pilih nomornya dulu; nomor naik satu setiap kali dipindai.';

  @override
  String get qrDoor => 'Pintu';

  @override
  String get qrTable => 'Meja';

  @override
  String get qrCodeHint => 'Kode stiker 6 karakter (jika kamera tidak bisa)';

  @override
  String get qrLinkManual => 'Hubungkan dengan kode';

  @override
  String get qrNone => 'Belum ada stiker yang terhubung.';

  @override
  String get qrFail => 'Gagal menghubungkan. Periksa kode stikernya.';

  @override
  String qrLinked(String where, String code) {
    return 'Terhubung ke $where ($code)';
  }

  @override
  String qrTableN(String n) {
    return 'Meja $n';
  }

  @override
  String qrScans(String n, String m) {
    return '$n pindaian · $m dalam 30 hari';
  }

  @override
  String get travelerMode => 'Mode wisatawan';

  @override
  String get travelerHint =>
      'Makanan khas daerah ditampilkan lebih dulu, lalu hidangan Korea yang paling sering diulas di blog kuliner.';

  @override
  String get googleReviews => 'Ulasan Google Maps';

  @override
  String get countryLabel => 'Anda dari negara mana? (opsional)';

  @override
  String get ratingsByCountry => 'Penilaian menurut kewarganegaraan';

  @override
  String dishFind(String name) {
    return 'Cari tempat yang menjual $name';
  }

  @override
  String get dishKnownFor => 'Terkenal dengan';

  @override
  String get dishKoreanName => 'Nama Korea';

  @override
  String get dishGuess =>
      'Ditebak dari nama dan kategori restoran, jadi menu sebenarnya bisa berbeda.';

  @override
  String get partnerStoreName => 'Nama toko';

  @override
  String get partnerBizLater =>
      'Surat izin usaha belum perlu sekarang. Bisa diunggah nanti.';

  @override
  String get partnerNeedName => 'Isi nama toko dan nomor telepon.';

  @override
  String get partnerAddBiz => 'Unggah surat izin usaha';

  @override
  String get partnerAddMenu => 'Unggah foto menu';

  @override
  String get partnerAttached => 'Terunggah.';

  @override
  String get closedNow => 'Tutup sekarang';

  @override
  String get openOnly => 'Tampilkan yang buka saja';

  @override
  String showClosed(int n) {
    return 'Tampilkan juga $n tempat tutup';
  }

  @override
  String continueWith(String name) {
    return 'Lanjutkan dengan $name';
  }

  @override
  String get orEmail => 'atau pakai email';

  @override
  String get socialAgree =>
      'Dengan melanjutkan, kamu menyetujui Ketentuan Penggunaan dan Kebijakan Privasi.';

  @override
  String get loginCancelled => 'Masuk dibatalkan.';

  @override
  String get viewAsGuest => 'Lihat tampilan tamu';

  @override
  String get ownerAlsoGuest =>
      'Akun pemilik juga berfungsi sebagai akun tamu. Jelajahi tab Cari, Rekomendasi, dan Catatanku seperti tamu.';

  @override
  String get menuManage => 'Menu & terjemahan';

  @override
  String get menuIntro =>
      'Tambahkan hidangan dan harganya. Kami mencari setiap nama di kamus makanan dan menampilkannya kepada tamu dalam 30 bahasa.';

  @override
  String get menuAdd => 'Tambah menu';

  @override
  String get menuEdit => 'Ubah menu';

  @override
  String get menuName => 'Nama (bahasa Korea)';

  @override
  String get menuPrice => 'Harga (won)';

  @override
  String get menuEnName => 'Nama Inggris (opsional)';

  @override
  String get menuEnHint => 'Isi jika terjemahannya salah atau belum ada.';

  @override
  String get menuSolo => 'Bisa untuk 1 orang';

  @override
  String get menuSide => 'Lauk atau minuman';

  @override
  String get menuSave => 'Simpan dan terjemahkan';

  @override
  String get menuSaved => 'Tersimpan.';

  @override
  String get menuUnsaved => 'Ada perubahan yang belum disimpan.';

  @override
  String get menuEmpty => 'Belum ada menu. Tambahkan hidangan pertama Anda.';

  @override
  String get menuPreviewLang => 'Bahasa pratinjau';

  @override
  String get menuHowDict => 'Kamus';

  @override
  String get menuHowPart => 'Mohon periksa';

  @override
  String get menuHowOwner => 'Tulisan Anda';

  @override
  String get menuHowRoman => 'Bunyi saja';

  @override
  String get menuHowHelp =>
      'Menu bertanda “Mohon periksa” atau “Bunyi saja” tidak ditemukan dengan tepat di kamus. Ketuk menu itu dan tambahkan nama Inggris.';

  @override
  String get menuOpenGuest => 'Menu tamu';

  @override
  String get menuOpenPrint => 'Cetak menu (PDF)';

  @override
  String get menuNeedQr => 'Buat QR dulu — menu dibuka dari tautannya.';

  @override
  String get menuBadInput => 'Masukkan nama dan harga.';

  @override
  String menuSaveFail(String reason) {
    return 'Gagal menyimpan. $reason';
  }

  @override
  String get menuDelete => 'Hapus';

  @override
  String get menuDone => 'Selesai';

  @override
  String get qrMake => 'Buat QR';

  @override
  String get qrMakeIntro =>
      'Buat QR untuk pintu atau tiap meja lalu cetak sendiri. Tamu memindainya untuk membaca menu dalam bahasa mereka.';

  @override
  String qrMakeButton(String where) {
    return 'Buat QR untuk $where';
  }

  @override
  String get qrMadeNone => 'Belum ada QR.';

  @override
  String get qrOpenImage => 'Buka gambar QR';

  @override
  String get qrCopy => 'Salin tautan';

  @override
  String get qrCopied => 'Tersalin.';

  @override
  String get qrMakeFail => 'Gagal membuat QR. Silakan coba lagi.';
}
