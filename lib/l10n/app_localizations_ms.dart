// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Malay (`ms`).
class AppLocalizationsMs extends AppLocalizations {
  AppLocalizationsMs([String locale = 'ms']) : super(locale);

  @override
  String get appTitle => 'Honbap: Table for One';

  @override
  String get appShortName => 'Honbap';

  @override
  String get tabFind => 'Cari';

  @override
  String get tabRecommend => 'Untuk Anda';

  @override
  String get tabMy => 'Log Saya';

  @override
  String get tabOwner => 'Pemilik';

  @override
  String get language => 'Bahasa';

  @override
  String get langSystem => 'Ikut peranti';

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
  String get retry => 'Cuba lagi';

  @override
  String get onboardTitle => 'Hanya tempat yang selesa dikunjungi seorang diri';

  @override
  String get onboardSub => 'Kedai bertauliah telah berjanji tiga perkara ini. Kedai lain ialah calon yang nampaknya sesuai untuk makan seorang.';

  @override
  String get principleSeatTitle => 'Duduk di mana-mana';

  @override
  String get principleSeatBody => 'Pelanggan seorang boleh duduk di meja 2 atau 4 orang jika kosong. Kedai yang mungkin meminta berkongsi meja akan memaklumkan lebih awal.';

  @override
  String get principleMealTitle => 'Hidangan seorang yang sempurna';

  @override
  String get principleMealBody => 'Pesanan satu hidangan diterima. Kedai yang mengurangkan lauk sampingan akan memaklumkan lebih awal.';

  @override
  String get principleRespectTitle => 'Tanpa rasa segan';

  @override
  String get principleRespectBody => 'Tiada siapa menggesa anda atau menyuruh anda beralih tempat.';

  @override
  String get onboardLocation => 'Benarkan lokasi untuk cadangan berdekatan. Semasa aplikasi dibuka, berada lebih 10 minit dekat kedai akan direkod secara automatik sebagai \"dilawati\". Anda boleh memadamnya bila-bila masa dalam Log Saya.';

  @override
  String get start => 'Mula';

  @override
  String get roleTitle => 'Bagaimana anda akan guna aplikasi ini?';

  @override
  String get roleCustomer => 'Mula sebagai pelanggan';

  @override
  String get roleCustomerBody => 'Tanpa daftar. Penilaian dan rekod disimpan di pelayan hanya dengan ID peranti tanpa nama, dan semuanya boleh dipadam dalam Log Saya.';

  @override
  String get roleOwner => 'Log masuk/daftar pemilik kedai';

  @override
  String get roleOwnerBody => 'Daftar kedai dengan sijil pendaftaran perniagaan dan bayar slot tajaan.';

  @override
  String get ownerLoginTitle => 'Log masuk pemilik';

  @override
  String get ownerSignupTitle => 'Daftar pemilik';

  @override
  String get email => 'E-mel';

  @override
  String get password => 'Kata laluan';

  @override
  String get passwordHint => 'Sekurang-kurangnya 8 aksara';

  @override
  String get ownerName => 'Nama atau nama kedai';

  @override
  String get phone => 'Telefon';

  @override
  String get signIn => 'Log masuk';

  @override
  String get signUp => 'Daftar';

  @override
  String get switchToSignup => 'Belum ada akaun · Daftar';

  @override
  String get switchToLogin => 'Sudah ada akaun · Log masuk';

  @override
  String get loginFailed => 'E-mel atau kata laluan salah';

  @override
  String get emailExists => 'E-mel ini sudah didaftarkan';

  @override
  String authFailed(String error) {
    return 'Tidak dapat log masuk: $error';
  }

  @override
  String get ownerTerms => 'Dengan mendaftar, anda bersetuju butiran perniagaan anda disemak dengan Perkhidmatan Cukai Kebangsaan Korea.';

  @override
  String get ownerHomeTitle => 'Pemilik';

  @override
  String get howItWorks => 'Daftar kedai (percuma) → sijil pendaftaran perniagaan disemak secara automatik → setelah diluluskan, kedai dipaparkan di peta sebagai kedai \"bertauliah makan seorang\".';

  @override
  String get myStores => 'Kedai saya';

  @override
  String get noStores => 'Belum ada kedai berdaftar. Muat naik foto sijil pendaftaran perniagaan sahaja, kedai akan tersenarai di peta dalam beberapa minit.';

  @override
  String get registerStore => 'Daftar kedai';

  @override
  String get free => 'Percuma';

  @override
  String get sponsorBuy => 'Beli slot tajaan';

  @override
  String sponsoredUntil(String date) {
    return 'Ditaja hingga $date';
  }

  @override
  String get notSponsored => 'Tidak ditaja';

  @override
  String get registrationsHeader => 'Permohonan pendaftaran';

  @override
  String get ordersHeader => 'Sejarah pembayaran';

  @override
  String get orderPaid => 'Dibayar';

  @override
  String get orderPending => 'Belum dibayar';

  @override
  String get orderFailed => 'Gagal';

  @override
  String get deleteAccount => 'Padam akaun';

  @override
  String get deleteAccountBody => 'E-mel, kata laluan, nama, nombor telefon, permohonan pendaftaran (termasuk foto sijil perniagaan dan menu) serta permohonan iklan anda dipadam serta-merta dan tidak boleh dipulihkan. Kedai yang telah diluluskan kekal di peta tetapi tidak lagi dipautkan ke akaun ini. Rekod pembayaran disimpan bagi tempoh yang ditetapkan oleh undang-undang.';

  @override
  String get deleteAccountDone => 'Akaun anda telah dipadam.';

  @override
  String get deleteAccountFailed => 'Tidak dapat memadam. Sila cuba lagi sebentar nanti.';

  @override
  String get privacyPolicy => 'Dasar Privasi';

  @override
  String get termsOfUse => 'Terma Penggunaan';

  @override
  String get support => 'Hubungi kami';

  @override
  String get signOut => 'Log keluar';

  @override
  String get adInquiry => 'Konsultasi iklan kupon & Instagram';

  @override
  String loggedInAs(String email) {
    return 'Log masuk sebagai $email';
  }

  @override
  String get payTitle => 'Slot tajaan';

  @override
  String get chooseStore => 'Kedai yang mana?';

  @override
  String get chooseProduct => 'Produk';

  @override
  String get duration => 'Tempoh';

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
    return 'Jumlah $amount';
  }

  @override
  String get payNow => 'Bayar';

  @override
  String get payOpening => 'Halaman pembayaran dibuka dalam pelayar. Kembali ke sini selepas selesai.';

  @override
  String get payWaiting => 'Menyemak pembayaran…';

  @override
  String get payDone => 'Pembayaran selesai. Slot tajaan anda sudah aktif.';

  @override
  String payFailed(String reason) {
    return 'Pembayaran gagal: $reason';
  }

  @override
  String get payNeedStore => 'Daftar kedai dan dapatkan kelulusan dahulu.';

  @override
  String get payTestNote => 'Mod pembayaran ujian — tiada caj sebenar.';

  @override
  String get priceOnRequest => 'Atas permintaan';

  @override
  String get sponsorExplain => 'Kedai tajaan dipaparkan dahulu dalam carian dan cadangan, sentiasa bertanda \"Ditaja\". Tidak dicampur dengan kedudukan penilaian pelanggan.';

  @override
  String get searchHint => 'Cari kedai, menu, kawasan atau stesen';

  @override
  String get placesHeader => 'Tempat';

  @override
  String get storesHeader => 'Kedai';

  @override
  String get noStoresYet => 'Belum ada kedai yang sepadan';

  @override
  String searchNothing(String q) {
    return 'Tiada hasil untuk \"$q\"';
  }

  @override
  String get filterHonbap => 'Makan seorang';

  @override
  String get filterHonsul => 'Minum seorang';

  @override
  String get reset => 'Set semula';

  @override
  String get registerMyStore => 'Daftar kedai saya';

  @override
  String get sponsored => 'Ditaja';

  @override
  String get visitedBefore => 'Pernah ke sini';

  @override
  String menuMatch(String menu) {
    return 'Menu: $menu';
  }

  @override
  String get mapNeedsKey => 'Masukkan Client ID Naver Map untuk memaparkan peta di sini.\n(--dart-define-from-file=config/dart_defines.json)';

  @override
  String get promise => 'Janji makan seorang';

  @override
  String get soloMenu => 'Menu seorang';

  @override
  String get approx => 'anggaran ';

  @override
  String get estimateNote => 'Harga bertanda \"anggaran\" belum disahkan oleh kedai. Harga sebenar mungkin berbeza.';

  @override
  String get ourRatings => 'Penilaian pelanggan kami';

  @override
  String get naverReviews => 'Ulasan di Naver';

  @override
  String get directions => 'Arah';

  @override
  String get didYouVisit => 'Sudah ke sini?';

  @override
  String get myRating => 'Penilaian saya (ketik untuk tukar)';

  @override
  String get markVisited => 'Tanda sebagai dilawati';

  @override
  String get markedVisited => 'Ditanda dilawati (ketik untuk buang)';

  @override
  String get visitedSaved => 'Disimpan sebagai dilawati';

  @override
  String get visitedRemoved => 'Rekod dipadam';

  @override
  String get reportButton => 'Tidak mesra pelanggan seorang, atau sudah tutup';

  @override
  String get reportWhat => 'Apa masalahnya?';

  @override
  String reportDone(String reason, int n) {
    return 'Laporan diterima ($reason, $n laporan). Kami akan semak dan kemas kini.';
  }

  @override
  String get preCertCandidate => 'Belum bertauliah. Dipaparkan sebagai calon kerana orang mencarinya dengan \"makan seorang\". Beritahu kami di bawah jika salah.';

  @override
  String get preCertFranchise => 'Belum bertauliah, tetapi pelanggan seorang biasa datang ke sini.';

  @override
  String get seat => 'Tempat duduk';

  @override
  String get seatPromise => 'Duduk di mana-mana';

  @override
  String get meal => 'Hidangan';

  @override
  String get mealPromise => 'Hidangan seorang yang sempurna';

  @override
  String get sameForSolo => 'Pesanan seorang dihidang sama';

  @override
  String get service => 'Layanan';

  @override
  String get servicePromise => 'Tanpa rasa segan';

  @override
  String get headsUp => 'Makluman: {note}';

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
  String get tapOnce => 'Ketik sekali sahaja. Penilaian pertama dapat 100p.';

  @override
  String get later => 'Nanti';

  @override
  String get recTitle => 'Hari ini nak makan seorang di mana?';

  @override
  String get recSub => 'Dalam 3 km, kami ambil kira julat harga biasa anda, jarak, penilaian dan tempat yang pernah anda lawati.';

  @override
  String get surpriseButton => 'Tak tahu nak makan apa';

  @override
  String get byScore => 'Ikut skor';

  @override
  String get all => 'Semua';

  @override
  String recError(String error) {
    return 'Tidak dapat memuatkan cadangan: $error';
  }

  @override
  String get recEmpty => 'Belum ada kedai berdaftar berdekatan';

  @override
  String get profileTitle => 'Lihat juga tempat orang seperti anda pergi (pilihan)';

  @override
  String get similarTooltip => 'Cadangan daripada orang seperti saya';

  @override
  String soloMenuPrice(String price) {
    return 'menu seorang anggaran $price';
  }

  @override
  String get myTitle => 'Log makan seorang saya';

  @override
  String get points => 'Mata';

  @override
  String get ratings => 'Penilaian';

  @override
  String get visits => 'Dilawati';

  @override
  String get badge => 'Lencana';

  @override
  String get notYet => 'tiada';

  @override
  String get pointsNote => '100p untuk penilaian pertama setiap kedai, lencana dan bonus pada 5 · 20 · 50 penilaian.';

  @override
  String get favorites => 'Peta kedai kegemaran (👍 ke atas)';

  @override
  String get favoritesEmpty => 'Belum ada. Beri 👍 kepada kedai yang anda lawati dan ia akan muncul di sini.';

  @override
  String get notAgain => 'Tak pergi lagi';

  @override
  String get visitsHeader => 'Dilawati (automatik melalui GPS)';

  @override
  String get visitsNote => 'Direkod semasa aplikasi dibuka, menggunakan kedai terdekat. Tempat salah? Ketik ✕ — ia turut dipadam dari pelayan.';

  @override
  String get auto => 'auto';

  @override
  String get manual => 'manual';

  @override
  String get areYouOwner => 'Anda pemilik kedai?';

  @override
  String get ownerArea => 'Halaman pemilik';

  @override
  String get adRequest => 'Mohon iklan';

  @override
  String get registerTitle => 'Daftar kedai saya';

  @override
  String get myRegistrations => 'Permohonan saya';

  @override
  String get promise3 => '3 janji makan seorang';

  @override
  String get promise3Body => '① Pelanggan seorang dialu-alukan di mana-mana tempat duduk ② Hidangan seorang yang sempurna (maklumkan perubahan lebih awal) ③ Tanpa membuat pelanggan rasa segan';

  @override
  String get storeName => 'Nama kedai';

  @override
  String get phoneOptional => 'Telefon (pilihan)';

  @override
  String get kind => 'Jenis';

  @override
  String get cuisinesMulti => 'Jenis masakan (boleh pilih beberapa)';

  @override
  String get drinksMulti => 'Minuman (boleh pilih beberapa)';

  @override
  String get seatQuestion => 'Tempat duduk — semasa sibuk, mungkinkah anda meminta pelanggan seorang berkongsi meja?';

  @override
  String get shareNoteHint => 'Bila dan meja mana (cth. makan tengah hari hari kerja, meja 4 orang)';

  @override
  String get soloNoteHint => 'Apa yang berubah untuk pesanan seorang (cth. 4 lauk → 3). Biarkan kosong jika tiada';

  @override
  String get bizDocRequired => 'Foto sijil pendaftaran perniagaan (wajib)';

  @override
  String get bizDocNote => 'Foto dimuat naik ke pelayan, dan nombor pendaftaran, nama kedai serta nama pemilik dibaca secara automatik, kemudian dipadankan dengan Perkhidmatan Cukai Kebangsaan Korea sebelum diluluskan. Foto disimpan secara peribadi, hanya untuk semakan ini, dan dipadam apabila anda memadam akaun.';

  @override
  String get bizDocUpload => 'Muat naik sijil perniagaan';

  @override
  String get menuPhotosOptional => 'Foto menu (pilihan, beberapa)';

  @override
  String get menuPhotosNote => 'Kami membaca nama menu dan harga untuk \"menu seorang\" dan cadangan.';

  @override
  String get submitRegister => 'Hantar';

  @override
  String get registering => 'Memuat naik…';

  @override
  String get registerFree => 'Pendaftaran percuma. Apabila kedai mengumpul sejumlah penilaian, kami mungkin mengenakan yuran — anda akan dimaklumkan lebih awal.';

  @override
  String get needNameAndDoc => 'Nama kedai dan foto sijil pendaftaran perniagaan diperlukan';

  @override
  String get accepted => 'Diterima';

  @override
  String get acceptedBody => 'Kami menyemak sijil pendaftaran perniagaan dan biasanya kedai tersenarai di peta dalam beberapa minit. Lihat keputusan di \"Permohonan saya\" di bawah.';

  @override
  String registerFailed(String error) {
    return 'Tidak dapat dihantar: $error';
  }

  @override
  String get takePhoto => 'Ambil foto';

  @override
  String get fromGallery => 'Pilih dari galeri';

  @override
  String get regApproved => 'Diluluskan · sudah di peta';

  @override
  String regRejected(String reason) {
    return 'Ditolak · $reason';
  }

  @override
  String get regError => 'Sedang disemak (cuba semula selepas ralat)';

  @override
  String get regPending => 'Sedang disemak · biasanya beberapa minit';

  @override
  String get adTitle => 'Mohon iklan';

  @override
  String get adWhich => 'Iklan apa yang anda mahu?';

  @override
  String get adPlanTopLocal => 'Slot teratas bersama kejiranan';

  @override
  String get adPlanTopLocalDesc => '5–10 kedai di kejiranan yang sama bergilir di bahagian atas \"Nak makan apa?\" dan hasil carian. Paling murah.';

  @override
  String get adPlanTopSolo => 'Slot teratas eksklusif';

  @override
  String get adPlanTopSoloDesc => 'Hanya kedai anda di bahagian atas carian dan cadangan, bertanda \"Ditaja\".';

  @override
  String get adPlanCoupon => 'Kupon diskaun';

  @override
  String get adPlanCouponDesc => 'Kupon di halaman kedai anda yang ditebus pelanggan dengan mata ulasan.';

  @override
  String get adPlanInsta => 'Iklan tempatan Instagram';

  @override
  String get adPlanInstaDesc => 'Kami hasilkan dan jalankan iklan Instagram bersasar kawasan, seperti \"Tempat makan & minum seorang di ○○\", untuk anda.';

  @override
  String get period => 'Tempoh';

  @override
  String get contact => 'Hubungan (telefon atau e-mel)';

  @override
  String get noteOptional => 'Nota (pilihan)';

  @override
  String get submit => 'Hantar';

  @override
  String get sending => 'Menghantar…';

  @override
  String get adNote => 'Kedai tajaan ditanda \"Ditaja\" dan tidak dicampur dengan penilaian pelanggan atau kedudukan pentauliahan. Harga dimaklumkan apabila kami menghubungi anda.';

  @override
  String get adAccepted => 'Permohonan dihantar';

  @override
  String get adAcceptedBody => 'Kami akan menghubungi anda dalam sehari untuk menetapkan harga dan tarikh mula, dan menerangkan cara pembayaran ketika itu.';

  @override
  String get adNeedNameContact => 'Sila isi nama kedai dan maklumat hubungan';

  @override
  String adFailed(String error) {
    return 'Tidak dapat dihantar: $error';
  }

  @override
  String badgeCertified(String kind) {
    return '$kind bertauliah';
  }

  @override
  String badgePartner(String kind) {
    return 'Jenama rakan kongsi · $kind';
  }

  @override
  String badgeOk(String kind) {
    return '$kind OK';
  }

  @override
  String badgeCandidate(String kind) {
    return 'Calon $kind';
  }

  @override
  String get myLocation => 'Lokasi saya';

  @override
  String get locationDenied => 'Kebenaran lokasi dimatikan, jadi lokasi anda tidak dapat dikesan. Benarkan dalam Tetapan.';

  @override
  String get locationOff => 'Perkhidmatan lokasi dimatikan. Hidupkan dalam Tetapan.';

  @override
  String get locationFailed => 'Lokasi anda tidak dapat dikesan. Cuba ketik lagi sebentar nanti.';

  @override
  String get openSettings => 'Buka Tetapan';

  @override
  String get findNearby => 'Cari tempat berdekatan';

  @override
  String get noStoresHint => 'Cuba alihkan peta atau kurangkan penapis.';

  @override
  String get deleteMyData => 'Padam semua rekod saya';

  @override
  String get deleteMyDataBody => 'Penilaian, lawatan, mata, jantina dan kumpulan umur anda dipadam dari pelayan dan tidak boleh dipulihkan.';

  @override
  String get deleteMyDataDone => 'Semua rekod anda telah dipadam.';

  @override
  String get loadFailed => 'Tidak dapat dimuatkan. Semak sambungan anda.';

  @override
  String get ownerSignIn => 'Log masuk/daftar pemilik kedai';

  @override
  String get ownerGate => 'Log masuk untuk mendaftar dan mengurus kedai anda. Pendaftaran percuma.';

  @override
  String get agreeTerms => 'Saya bersetuju dengan Terma Penggunaan dan Dasar Privasi';

  @override
  String get needAgree => 'Sila bersetuju dengan Terma dan Dasar Privasi.';

  @override
  String get soloMainLegend => '👍 = hidangan utama yang sesuai untuk seorang';

  @override
  String get noRatingsHint => 'Belum ada penilaian. Jika anda pernah ke sini, berikan penilaian pertama.';

  @override
  String get navDefault => 'Peta lalai';

  @override
  String get tooMany => 'Terlalu banyak permintaan. Sila cuba lagi nanti.';

  @override
  String get tierCertified => 'Bertauliah';

  @override
  String get tierPartner => 'Jenama rakan kongsi';

  @override
  String get tierFranchise => 'Solo OK';

  @override
  String get tierCandidate => 'Calon';

  @override
  String get kindHonbap => 'Makan seorang';

  @override
  String get kindHonsul => 'Minum seorang';

  @override
  String get kindBoth => 'Makan & minum';

  @override
  String get cuisineKorean => 'Korea';

  @override
  String get cuisineChinese => 'Cina';

  @override
  String get cuisineJapanese => 'Jepun';

  @override
  String get cuisineWestern => 'Barat';

  @override
  String get cuisineSnack => 'Snek jalanan Korea';

  @override
  String get cuisineMeat => 'BBQ & panggang';

  @override
  String get cuisineChicken => 'Ayam goreng';

  @override
  String get cuisineBurgerPizza => 'Burger & piza';

  @override
  String get cuisineAsian => 'Asia';

  @override
  String get cuisineCafe => 'Kafe & pencuci mulut';

  @override
  String get cuisineBar => 'Bar';

  @override
  String get drinkSoju => 'Soju';

  @override
  String get drinkBeer => 'Bir';

  @override
  String get drinkMakgeolli => 'Makgeolli';

  @override
  String get drinkWine => 'Wain';

  @override
  String get drinkWhisky => 'Wiski';

  @override
  String get drinkSake => 'Sake';

  @override
  String get drinkCocktail => 'Koktel';

  @override
  String get reportNoSolo => 'Tidak mesra pelanggan seorang';

  @override
  String get reportClosed => 'Sudah tutup';

  @override
  String get reportMoved => 'Sudah berpindah';

  @override
  String get reportOther => 'Lain-lain';

  @override
  String get shareNever => 'Tiada perkongsian meja';

  @override
  String get shareBusyHours => 'Kongsi meja hanya waktu sibuk';

  @override
  String get shareSometimes => 'Mungkin diminta berkongsi meja';

  @override
  String get rateTwoDown => 'Tak akan pergi lagi';

  @override
  String get rateOneDown => 'Hanya jika lapar dan tiada pilihan lain';

  @override
  String get rateOneUp => 'Akan jadi pelanggan tetap';

  @override
  String get rateTwoUp => 'Akan bawa kawan. Tempat begini patut kekal';

  @override
  String get rateTwoDownShort => 'Tak kembali';

  @override
  String get rateOneDownShort => 'Jika terpaksa';

  @override
  String get rateOneUpShort => 'Pelanggan tetap';

  @override
  String get rateTwoUpShort => 'Bawa kawan';

  @override
  String get genderF => 'Wanita';

  @override
  String get genderM => 'Lelaki';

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
