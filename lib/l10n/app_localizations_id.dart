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
  String get langSystem => 'Ikuti perangkat';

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
  String get onboardTitle => 'Hanya tempat yang nyaman didatangi sendirian';

  @override
  String get onboardSub => 'Toko bersertifikat sudah berjanji tiga hal ini. Toko lainnya adalah kandidat yang tampaknya cocok untuk makan sendiri.';

  @override
  String get principleSeatTitle => 'Duduk di mana saja';

  @override
  String get principleSeatBody => 'Tamu sendirian boleh duduk di meja 2 atau 4 orang jika kosong. Toko yang mungkin meminta berbagi meja memberi tahu lebih dulu.';

  @override
  String get principleMealTitle => 'Porsi satu orang yang layak';

  @override
  String get principleMealBody => 'Pesanan satu porsi diterima. Toko yang mengurangi lauk pendamping memberi tahu lebih dulu.';

  @override
  String get principleRespectTitle => 'Tanpa sungkan';

  @override
  String get principleRespectBody => 'Tidak ada yang menyuruhmu buru-buru atau pindah tempat.';

  @override
  String get onboardLocation => 'Izinkan lokasi untuk rekomendasi di sekitarmu. Selama aplikasi terbuka, berada lebih dari 10 menit di dekat toko akan otomatis dicatat sebagai \"dikunjungi\". Kamu bisa menghapusnya kapan saja di Catatanku.';

  @override
  String get start => 'Mulai';

  @override
  String get roleTitle => 'Kamu akan memakai aplikasi sebagai apa?';

  @override
  String get roleCustomer => 'Mulai sebagai tamu';

  @override
  String get roleCustomerBody => 'Tanpa daftar. Penilaian dan catatan disimpan di server hanya dengan ID perangkat anonim, dan semuanya bisa dihapus di Catatanku.';

  @override
  String get roleOwner => 'Masuk/daftar pemilik toko';

  @override
  String get roleOwnerBody => 'Daftarkan toko dengan surat izin usaha dan bayar slot bersponsor.';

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
  String get ownerName => 'Nama atau nama toko';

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
  String get ownerTerms => 'Dengan mendaftar, kamu setuju data usahamu diperiksa ke Badan Pajak Nasional Korea.';

  @override
  String get ownerHomeTitle => 'Pemilik';

  @override
  String get howItWorks => 'Daftarkan toko (gratis) → surat izin usaha dicek otomatis → setelah disetujui, toko tampil di peta sebagai toko \"bersertifikat makan sendiri\".';

  @override
  String get myStores => 'Tokoku';

  @override
  String get noStores => 'Belum ada toko terdaftar. Cukup unggah foto surat izin usaha, toko tampil di peta dalam beberapa menit.';

  @override
  String get registerStore => 'Daftarkan toko';

  @override
  String get free => 'Gratis';

  @override
  String get sponsorBuy => 'Beli slot bersponsor';

  @override
  String sponsoredUntil(String date) {
    return 'Bersponsor s.d. $date';
  }

  @override
  String get notSponsored => 'Tidak bersponsor';

  @override
  String get registrationsHeader => 'Permintaan pendaftaran';

  @override
  String get ordersHeader => 'Riwayat pembayaran';

  @override
  String get orderPaid => 'Lunas';

  @override
  String get orderPending => 'Belum dibayar';

  @override
  String get orderFailed => 'Gagal';

  @override
  String get deleteAccount => 'Hapus akun';

  @override
  String get deleteAccountBody => 'Email, kata sandi, nama, nomor telepon, permintaan pendaftaran (termasuk foto surat izin usaha dan menu), serta permintaan iklan langsung dihapus dan tidak bisa dikembalikan. Toko yang sudah disetujui tetap di peta, tetapi tidak lagi terhubung ke akun ini. Riwayat pembayaran disimpan selama jangka waktu yang diwajibkan hukum.';

  @override
  String get deleteAccountDone => 'Akun sudah dihapus.';

  @override
  String get deleteAccountFailed => 'Gagal menghapus. Coba lagi sebentar lagi.';

  @override
  String get privacyPolicy => 'Kebijakan Privasi';

  @override
  String get termsOfUse => 'Ketentuan Penggunaan';

  @override
  String get support => 'Bantuan';

  @override
  String get signOut => 'Keluar';

  @override
  String get adInquiry => 'Konsultasi iklan kupon & Instagram';

  @override
  String loggedInAs(String email) {
    return 'Masuk sebagai $email';
  }

  @override
  String get payTitle => 'Slot bersponsor';

  @override
  String get chooseStore => 'Toko yang mana?';

  @override
  String get chooseProduct => 'Produk';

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
  String get payOpening => 'Halaman pembayaran dibuka di browser. Kembali ke sini setelah selesai.';

  @override
  String get payWaiting => 'Memeriksa pembayaran…';

  @override
  String get payDone => 'Pembayaran selesai. Slot bersponsor sudah aktif.';

  @override
  String payFailed(String reason) {
    return 'Pembayaran gagal: $reason';
  }

  @override
  String get payNeedStore => 'Daftarkan toko dan tunggu persetujuan terlebih dulu.';

  @override
  String get payTestNote => 'Mode uji pembayaran — tidak ada tagihan sungguhan.';

  @override
  String get priceOnRequest => 'Hubungi kami';

  @override
  String get sponsorExplain => 'Toko bersponsor tampil lebih dulu di pencarian dan rekomendasi, selalu bertanda \"Bersponsor\". Tidak dicampur dengan peringkat penilaian tamu.';

  @override
  String get searchHint => 'Cari toko, menu, area, atau stasiun';

  @override
  String get placesHeader => 'Tempat';

  @override
  String get storesHeader => 'Toko';

  @override
  String get noStoresYet => 'Belum ada toko yang cocok';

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
  String get registerMyStore => 'Daftarkan tokoku';

  @override
  String get sponsored => 'Bersponsor';

  @override
  String get visitedBefore => 'Pernah ke sini';

  @override
  String menuMatch(String menu) {
    return 'Menu: $menu';
  }

  @override
  String get mapNeedsKey => 'Masukkan Client ID Naver Map untuk menampilkan peta di sini.\n(--dart-define-from-file=config/dart_defines.json)';

  @override
  String get promise => 'Janji makan sendiri';

  @override
  String get soloMenu => 'Menu 1 orang';

  @override
  String get approx => 'sekitar ';

  @override
  String get estimateNote => 'Harga bertanda \"sekitar\" adalah perkiraan yang belum dikonfirmasi toko. Harga sebenarnya bisa berbeda.';

  @override
  String get ourRatings => 'Penilaian tamu kami';

  @override
  String get naverReviews => 'Ulasan di Naver';

  @override
  String get directions => 'Rute';

  @override
  String get didYouVisit => 'Sudah ke sini?';

  @override
  String get myRating => 'Penilaianku (ketuk untuk mengubah)';

  @override
  String get markVisited => 'Tandai sudah dikunjungi';

  @override
  String get markedVisited => 'Sudah dikunjungi (ketuk untuk hapus)';

  @override
  String get visitedSaved => 'Dicatat sebagai dikunjungi';

  @override
  String get visitedRemoved => 'Catatan dihapus';

  @override
  String get reportButton => 'Tidak ramah tamu sendiri, atau sudah tutup';

  @override
  String get reportWhat => 'Apa masalahnya?';

  @override
  String reportDone(String reason, int n) {
    return 'Laporan diterima ($reason, $n laporan). Kami akan cek dan perbarui.';
  }

  @override
  String get preCertCandidate => 'Belum bersertifikat. Ditampilkan sebagai kandidat karena dicari dengan kata \"makan sendiri\". Beri tahu kami di bawah jika salah.';

  @override
  String get preCertFranchise => 'Belum bersertifikat, tetapi ditampilkan karena tamu sendirian biasa datang ke sini.';

  @override
  String get seat => 'Kursi';

  @override
  String get seatPromise => 'Duduk di mana saja';

  @override
  String get meal => 'Hidangan';

  @override
  String get mealPromise => 'Porsi satu orang yang layak';

  @override
  String get sameForSolo => 'Pesanan 1 orang disajikan sama';

  @override
  String get service => 'Layanan';

  @override
  String get servicePromise => 'Tanpa sungkan';

  @override
  String get headsUp => 'Info: {note}';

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
  String get tapOnce => 'Cukup sekali ketuk. Penilaian pertama dapat 100p.';

  @override
  String get later => 'Nanti';

  @override
  String get recTitle => 'Mau makan sendiri di mana hari ini?';

  @override
  String get recSub => 'Dalam radius 3 km, kami pertimbangkan kisaran harga biasamu, jarak, penilaian, dan tempat yang pernah kamu kunjungi.';

  @override
  String get surpriseButton => 'Bingung mau makan apa';

  @override
  String get byScore => 'Urut skor';

  @override
  String get all => 'Semua';

  @override
  String recError(String error) {
    return 'Gagal memuat rekomendasi: $error';
  }

  @override
  String get recEmpty => 'Belum ada toko terdaftar di sekitar';

  @override
  String get profileTitle => 'Lihat juga tempat yang dikunjungi orang sepertimu (opsional)';

  @override
  String get similarTooltip => 'Rekomendasi dari orang sepertiku';

  @override
  String soloMenuPrice(String price) {
    return 'menu 1 orang sekitar $price';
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
  String get pointsNote => '100p untuk penilaian pertama di setiap toko, lencana dan bonus di 5 · 20 · 50 penilaian.';

  @override
  String get favorites => 'Peta langgananku (👍 ke atas)';

  @override
  String get favoritesEmpty => 'Belum ada. Beri 👍 pada toko yang pernah kamu kunjungi, nanti muncul di sini.';

  @override
  String get notAgain => 'Tidak lagi';

  @override
  String get visitsHeader => 'Dikunjungi (otomatis lewat GPS)';

  @override
  String get visitsNote => 'Dicatat selama aplikasi terbuka, memakai toko terdekat. Salah tempat? Ketuk ✕ — catatan juga dihapus dari server.';

  @override
  String get auto => 'otomatis';

  @override
  String get manual => 'manual';

  @override
  String get areYouOwner => 'Kamu pemilik toko?';

  @override
  String get ownerArea => 'Halaman pemilik';

  @override
  String get adRequest => 'Ajukan iklan';

  @override
  String get registerTitle => 'Daftarkan tokoku';

  @override
  String get myRegistrations => 'Permintaanku';

  @override
  String get promise3 => '3 janji makan sendiri';

  @override
  String get promise3Body => '① Tamu sendirian disambut di kursi mana pun ② Porsi satu orang yang layak (perubahan diberitahukan lebih dulu) ③ Tanpa membuat sungkan';

  @override
  String get storeName => 'Nama toko';

  @override
  String get phoneOptional => 'Telepon (opsional)';

  @override
  String get kind => 'Jenis';

  @override
  String get cuisinesMulti => 'Jenis masakan (bisa pilih beberapa)';

  @override
  String get drinksMulti => 'Minuman (bisa pilih beberapa)';

  @override
  String get seatQuestion => 'Kursi — saat ramai, mungkinkah tamu sendirian diminta berbagi meja?';

  @override
  String get shareNoteHint => 'Kapan dan meja mana (mis. makan siang hari kerja, meja 4 orang)';

  @override
  String get soloNoteHint => 'Yang berubah untuk pesanan 1 orang (mis. lauk 4 → 3). Kosongkan jika tidak ada';

  @override
  String get bizDocRequired => 'Foto surat izin usaha (wajib)';

  @override
  String get bizDocNote => 'Foto diunggah ke server, lalu nomor usaha, nama toko, dan nama pemilik dibaca otomatis dan dicocokkan dengan Badan Pajak Nasional Korea sebelum disetujui. Foto disimpan secara privat, hanya untuk pemeriksaan ini, dan dihapus saat kamu menghapus akun.';

  @override
  String get bizDocUpload => 'Unggah surat izin usaha';

  @override
  String get menuPhotosOptional => 'Foto menu (opsional, bisa beberapa)';

  @override
  String get menuPhotosNote => 'Kami membaca nama menu dan harga untuk info \"menu 1 orang\" dan rekomendasi.';

  @override
  String get submitRegister => 'Kirim';

  @override
  String get registering => 'Mengunggah…';

  @override
  String get registerFree => 'Pendaftaran gratis. Setelah toko mengumpulkan sejumlah penilaian, kami mungkin mengenakan biaya — kamu akan diberi tahu lebih dulu.';

  @override
  String get needNameAndDoc => 'Nama toko dan foto surat izin usaha wajib diisi';

  @override
  String get accepted => 'Diterima';

  @override
  String get acceptedBody => 'Kami memeriksa surat izin usaha, dan biasanya toko tampil di peta dalam beberapa menit. Lihat hasilnya di \"Permintaanku\" di bawah.';

  @override
  String registerFailed(String error) {
    return 'Gagal mengirim: $error';
  }

  @override
  String get takePhoto => 'Ambil foto';

  @override
  String get fromGallery => 'Pilih dari galeri';

  @override
  String get regApproved => 'Disetujui · sudah di peta';

  @override
  String regRejected(String reason) {
    return 'Ditolak · $reason';
  }

  @override
  String get regError => 'Sedang dicek (mencoba ulang setelah galat)';

  @override
  String get regPending => 'Sedang dicek · biasanya beberapa menit';

  @override
  String get adTitle => 'Ajukan iklan';

  @override
  String get adWhich => 'Iklan apa yang kamu inginkan?';

  @override
  String get adPlanTopLocal => 'Slot teratas bersama di lingkungan';

  @override
  String get adPlanTopLocalDesc => '5–10 toko di lingkungan yang sama bergantian tampil teratas di \"Makan apa ya?\" dan hasil pencarian. Paling murah.';

  @override
  String get adPlanTopSolo => 'Slot teratas khusus';

  @override
  String get adPlanTopSoloDesc => 'Hanya tokomu di posisi teratas pencarian dan rekomendasi, bertanda \"Bersponsor\".';

  @override
  String get adPlanCoupon => 'Kupon diskon';

  @override
  String get adPlanCouponDesc => 'Pasang kupon di halaman toko, tamu menukarnya dengan poin ulasan.';

  @override
  String get adPlanInsta => 'Jasa iklan lokal Instagram';

  @override
  String get adPlanInstaDesc => 'Kami buat dan jalankan iklan Instagram bertarget wilayah, seperti \"Tempat makan & minum sendiri di ○○\", untukmu.';

  @override
  String get period => 'Periode';

  @override
  String get contact => 'Kontak (telepon atau email)';

  @override
  String get noteOptional => 'Catatan (opsional)';

  @override
  String get submit => 'Ajukan';

  @override
  String get sending => 'Mengirim…';

  @override
  String get adNote => 'Toko bersponsor ditandai \"Bersponsor\" dan tidak dicampur dengan penilaian tamu atau peringkat sertifikasi. Harga kami sampaikan saat menghubungimu.';

  @override
  String get adAccepted => 'Permintaan terkirim';

  @override
  String get adAcceptedBody => 'Kami akan menghubungimu dalam sehari untuk menentukan harga dan tanggal mulai, sekaligus menjelaskan cara bayar.';

  @override
  String get adNeedNameContact => 'Isi nama toko dan kontak';

  @override
  String adFailed(String error) {
    return 'Gagal mengirim: $error';
  }

  @override
  String badgeCertified(String kind) {
    return '$kind bersertifikat';
  }

  @override
  String badgePartner(String kind) {
    return 'Merek mitra · $kind';
  }

  @override
  String badgeOk(String kind) {
    return '$kind OK';
  }

  @override
  String badgeCandidate(String kind) {
    return 'Kandidat $kind';
  }

  @override
  String get myLocation => 'Lokasiku';

  @override
  String get locationDenied => 'Izin lokasi mati, jadi lokasimu tidak bisa ditemukan. Izinkan di Pengaturan.';

  @override
  String get locationOff => 'Layanan lokasi mati. Nyalakan di Pengaturan.';

  @override
  String get locationFailed => 'Lokasimu tidak ditemukan. Coba ketuk lagi sebentar lagi.';

  @override
  String get openSettings => 'Buka Pengaturan';

  @override
  String get findNearby => 'Cari tempat terdekat';

  @override
  String get noStoresHint => 'Coba geser peta atau kurangi filter.';

  @override
  String get deleteMyData => 'Hapus semua catatanku';

  @override
  String get deleteMyDataBody => 'Penilaian, kunjungan, poin, jenis kelamin, dan kelompok usiamu dihapus dari server dan tidak bisa dikembalikan.';

  @override
  String get deleteMyDataDone => 'Semua catatan sudah dihapus.';

  @override
  String get loadFailed => 'Gagal memuat. Periksa koneksimu.';

  @override
  String get ownerSignIn => 'Masuk/daftar pemilik toko';

  @override
  String get ownerGate => 'Masuk untuk mendaftarkan dan mengelola toko. Pendaftaran gratis.';

  @override
  String get agreeTerms => 'Saya menyetujui Ketentuan Penggunaan dan Kebijakan Privasi';

  @override
  String get needAgree => 'Setujui Ketentuan dan Kebijakan Privasi.';

  @override
  String get soloMainLegend => '👍 = menu utama yang pas untuk sendiri';

  @override
  String get noRatingsHint => 'Belum ada penilaian. Jika pernah ke sini, beri penilaian pertama.';

  @override
  String get navDefault => 'Peta bawaan';

  @override
  String get tooMany => 'Terlalu banyak permintaan. Coba lagi nanti.';

  @override
  String get tierCertified => 'Bersertifikat';

  @override
  String get tierPartner => 'Merek mitra';

  @override
  String get tierFranchise => 'Solo OK';

  @override
  String get tierCandidate => 'Kandidat';

  @override
  String get kindHonbap => 'Makan sendiri';

  @override
  String get kindHonsul => 'Minum sendiri';

  @override
  String get kindBoth => 'Makan & minum';

  @override
  String get cuisineKorean => 'Korea';

  @override
  String get cuisineChinese => 'Tionghoa';

  @override
  String get cuisineJapanese => 'Jepang';

  @override
  String get cuisineWestern => 'Barat';

  @override
  String get cuisineSnack => 'Jajanan Korea';

  @override
  String get cuisineMeat => 'BBQ & panggang';

  @override
  String get cuisineChicken => 'Ayam goreng';

  @override
  String get cuisineBurgerPizza => 'Burger & pizza';

  @override
  String get cuisineAsian => 'Asia';

  @override
  String get cuisineCafe => 'Kafe & dessert';

  @override
  String get cuisineBar => 'Bar';

  @override
  String get drinkSoju => 'Soju';

  @override
  String get drinkBeer => 'Bir';

  @override
  String get drinkMakgeolli => 'Makgeolli';

  @override
  String get drinkWine => 'Anggur';

  @override
  String get drinkWhisky => 'Wiski';

  @override
  String get drinkSake => 'Sake';

  @override
  String get drinkCocktail => 'Koktail';

  @override
  String get reportNoSolo => 'Tidak ramah tamu sendiri';

  @override
  String get reportClosed => 'Sudah tutup';

  @override
  String get reportMoved => 'Sudah pindah';

  @override
  String get reportOther => 'Lainnya';

  @override
  String get shareNever => 'Tidak ada berbagi meja';

  @override
  String get shareBusyHours => 'Berbagi meja hanya saat ramai';

  @override
  String get shareSometimes => 'Mungkin diminta berbagi meja';

  @override
  String get rateTwoDown => 'Tidak akan ke sini lagi';

  @override
  String get rateOneDown => 'Hanya kalau lapar dan tak ada pilihan';

  @override
  String get rateOneUp => 'Bakal jadi langganan';

  @override
  String get rateTwoUp => 'Akan ajak teman. Tempat seperti ini harus bertahan';

  @override
  String get rateTwoDownShort => 'Tak kembali';

  @override
  String get rateOneDownShort => 'Kalau terpaksa';

  @override
  String get rateOneUpShort => 'Langganan';

  @override
  String get rateTwoUpShort => 'Ajak teman';

  @override
  String get genderF => 'Perempuan';

  @override
  String get genderM => 'Laki-laki';

  @override
  String get age10s => 'Remaja';

  @override
  String get age20s => '20-an';

  @override
  String get age30s => '30-an';

  @override
  String get age40s => '40-an';

  @override
  String get age50s => '50-an';

  @override
  String get age60s => '60+';
}
