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
  String get tabMy => 'Catatan Saya';

  @override
  String get tabOwner => 'Pemilik';

  @override
  String get language => 'Bahasa';

  @override
  String get langSystem => 'Ikut sistem';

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
  String get onboardTitle =>
      'Hanya tempat yang mengalu-alukan pengunjung makan seorang';

  @override
  String get onboardSub =>
      'Kedai yang disahkan telah berjanji mematuhi tiga perkara ini. Kedai lain ialah calon yang nampak sesuai untuk makan seorang.';

  @override
  String get principleSeatTitle => 'Duduk di mana-mana';

  @override
  String get principleSeatBody =>
      'Pengunjung seorang boleh duduk di meja 2 atau 4 orang jika kosong. Kedai yang mungkin meminta anda berkongsi meja akan memaklumkan lebih awal.';

  @override
  String get principleMealTitle => 'Hidangan seorang yang sempurna';

  @override
  String get principleMealBody =>
      'Pesanan satu hidangan dialu-alukan. Kedai yang menghidangkan lauk sampingan lebih sedikit akan memaklumkan lebih awal.';

  @override
  String get principleRespectTitle => 'Tiada tekanan';

  @override
  String get principleRespectBody =>
      'Tiada siapa yang menggesa anda atau meminta anda beralih tempat.';

  @override
  String get onboardLocation =>
      'Benarkan lokasi untuk cadangan berdekatan. Semasa aplikasi dibuka, berada 10+ minit berhampiran kedai akan direkod sebagai \"pernah dikunjungi\" — anda boleh memadamnya bila-bila masa dalam Catatan Saya.';

  @override
  String get start => 'Mula';

  @override
  String get roleTitle => 'Bagaimana anda akan menggunakan aplikasi ini?';

  @override
  String get roleCustomer => 'Saya pelanggan';

  @override
  String get roleCustomerBody =>
      'Tidak perlu daftar. Penilaian dan lawatan disimpan di pelayan kami dengan ID peranti tanpa nama, dan semuanya boleh dipadam dalam Catatan Saya.';

  @override
  String get roleOwner => 'Log masuk pemilik kedai';

  @override
  String get roleOwnerBody =>
      'Daftarkan kedai anda dengan lesen perniagaan dan urus menu serta kod QR anda.';

  @override
  String get ownerLoginTitle => 'Log masuk pemilik';

  @override
  String get ownerSignupTitle => 'Daftar pemilik';

  @override
  String get email => 'E-mel';

  @override
  String get password => 'Kata laluan';

  @override
  String get passwordHint => '8 aksara atau lebih';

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
  String get ownerTerms =>
      'Dengan mendaftar, anda bersetuju butiran perniagaan anda disemak dengan Perkhidmatan Cukai Negara Korea.';

  @override
  String get ownerHomeTitle => 'Pemilik';

  @override
  String get howItWorks =>
      'Daftarkan kedai (percuma) → sijil perniagaan disemak secara automatik → setelah diluluskan, kedai muncul di peta sebagai kedai disahkan mesra makan seorang.';

  @override
  String get myStores => 'Kedai saya';

  @override
  String get noStores =>
      'Belum ada kedai. Muat naik foto lesen perniagaan dan kedai anda disenaraikan dalam beberapa minit.';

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
  String get ordersHeader => 'Pembayaran';

  @override
  String get orderPaid => 'Dibayar';

  @override
  String get orderPending => 'Belum selesai';

  @override
  String get orderFailed => 'Gagal';

  @override
  String get deleteAccount => 'Padam akaun';

  @override
  String get deleteAccountBody =>
      'E-mel, kata laluan, nama, nombor telefon, permohonan pendaftaran (termasuk foto sijil perniagaan dan menu) serta permohonan iklan anda dipadam serta-merta dan tidak boleh dipulihkan. Kedai yang telah diluluskan kekal di peta tetapi tidak lagi dipautkan kepada akaun ini. Rekod pembayaran disimpan bagi tempoh yang dikehendaki undang-undang.';

  @override
  String get deleteAccountDone => 'Akaun anda telah dipadam.';

  @override
  String get deleteAccountFailed =>
      'Tidak dapat memadam akaun. Sila cuba lagi sebentar nanti.';

  @override
  String get privacyPolicy => 'Privasi';

  @override
  String get termsOfUse => 'Terma';

  @override
  String get support => 'Bantuan';

  @override
  String get signOut => 'Log keluar';

  @override
  String get adInquiry => 'Pertanyaan iklan kupon & Instagram';

  @override
  String loggedInAs(String email) {
    return 'Log masuk sebagai $email';
  }

  @override
  String get payTitle => 'Slot tajaan';

  @override
  String get chooseStore => 'Kedai yang mana?';

  @override
  String get chooseProduct => 'Pakej';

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
  String get payOpening =>
      'Halaman pembayaran telah dibuka dalam pelayar. Kembali ke sini setelah selesai.';

  @override
  String get payWaiting => 'Menunggu pembayaran…';

  @override
  String get payDone => 'Dibayar. Slot tajaan anda kini aktif.';

  @override
  String payFailed(String reason) {
    return 'Pembayaran gagal: $reason';
  }

  @override
  String get payNeedStore => 'Daftarkan kedai dan dapatkan kelulusan dahulu.';

  @override
  String get payTestNote => 'Mod ujian pembayaran — tiada caj sebenar.';

  @override
  String get priceOnRequest => 'Atas permintaan';

  @override
  String get sponsorExplain =>
      'Kedai tajaan dipaparkan dahulu dalam carian dan cadangan, sentiasa bertanda \"Ditaja\". Penilaian pelanggan tidak sekali-kali dicampur.';

  @override
  String get searchHint => 'Kedai, menu, kawasan atau stesen';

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
  String get mapNeedsKey =>
      'Tambah Naver Map Client ID untuk memaparkan peta di sini.\n(--dart-define-from-file=config/dart_defines.json)';

  @override
  String get promise => 'Janji untuk pengunjung seorang';

  @override
  String get soloMenu => 'Menu seorang';

  @override
  String get approx => 'lebih kurang ';

  @override
  String get estimateNote =>
      'Harga bertanda \"lebih kurang\" ialah anggaran yang belum disahkan oleh kedai. Harga sebenar mungkin berbeza.';

  @override
  String get ourRatings => 'Penilaian pelanggan';

  @override
  String get naverReviews => 'Ulasan Naver';

  @override
  String get directions => 'Arah';

  @override
  String get didYouVisit => 'Pernah ke sini?';

  @override
  String get myRating => 'Penilaian saya (ketik untuk tukar)';

  @override
  String get markVisited => 'Tanda sebagai dikunjungi';

  @override
  String get markedVisited => 'Ditanda dikunjungi (ketik untuk buang)';

  @override
  String get visitedSaved => 'Disimpan sebagai dikunjungi';

  @override
  String get visitedRemoved => 'Lawatan dibuang';

  @override
  String get reportButton => 'Tidak mesra pengunjung seorang, atau sudah tutup';

  @override
  String get reportWhat => 'Apa masalahnya?';

  @override
  String reportDone(String reason, int n) {
    return 'Dilaporkan ($reason, $n setakat ini). Kami akan menyemak dan mengemas kini.';
  }

  @override
  String get preCertCandidate =>
      'Belum disahkan. Dipaparkan sebagai calon kerana orang mencarinya dengan \"makan seorang\". Beritahu kami di bawah jika salah.';

  @override
  String get preCertFranchise =>
      'Belum disahkan, tetapi ramai orang biasa makan seorang di sini.';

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
  String get servicePromise => 'Tiada tekanan';

  @override
  String headsUp(Object note) {
    return 'Untuk makluman: $note';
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
  String get tapOnce => 'Satu ketikan sahaja. Penilaian pertama dapat 100p.';

  @override
  String get later => 'Nanti';

  @override
  String get recTitle => 'Nak makan seorang di mana hari ini?';

  @override
  String get recSub =>
      'Dalam lingkungan 3 km kami mengambil kira julat harga biasa anda, jarak, penilaian dan tempat yang pernah anda kunjungi.';

  @override
  String get surpriseButton => 'Pilihkan untuk saya';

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
  String get profileTitle =>
      'Lihat tempat yang dikunjungi orang seperti anda (pilihan)';

  @override
  String get similarTooltip => 'Pilihan orang yang serupa dengan saya';

  @override
  String soloMenuPrice(String price) {
    return 'menu seorang lebih kurang $price';
  }

  @override
  String get myTitle => 'Catatan makan seorang saya';

  @override
  String get points => 'Mata';

  @override
  String get ratings => 'Penilaian';

  @override
  String get visits => 'Dikunjungi';

  @override
  String get badge => 'Lencana';

  @override
  String get notYet => 'tiada';

  @override
  String get pointsNote =>
      '100p untuk penilaian pertama setiap kedai, serta lencana dan bonus pada 5 · 20 · 50 penilaian.';

  @override
  String get favorites => 'Kedai kegemaran saya (👍 ke atas)';

  @override
  String get favoritesEmpty =>
      'Belum ada. Beri 👍 kepada kedai yang pernah anda kunjungi dan ia akan muncul di sini.';

  @override
  String get notAgain => 'Tak lagi';

  @override
  String get visitsHeader => 'Dikunjungi (automatik melalui GPS)';

  @override
  String get visitsNote =>
      'Direkod semasa aplikasi dibuka, berdasarkan kedai terdekat. Salah tempat? Ketik ✕ — ia turut dipadam dari pelayan.';

  @override
  String get auto => 'automatik';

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
  String get promise3 => 'Tiga janji untuk pengunjung seorang';

  @override
  String get promise3Body =>
      '① Pengunjung seorang dialu-alukan di mana-mana tempat duduk ② Hidangan seorang yang sempurna (maklumkan perbezaan lebih awal) ③ Tiada tekanan';

  @override
  String get storeName => 'Nama kedai';

  @override
  String get phoneOptional => 'Telefon (pilihan)';

  @override
  String get kind => 'Jenis';

  @override
  String get cuisinesMulti => 'Masakan (pilih beberapa)';

  @override
  String get drinksMulti => 'Minuman (pilih beberapa)';

  @override
  String get seatQuestion =>
      'Tempat duduk — semasa sibuk, mungkinkah anda meminta pengunjung seorang berkongsi meja?';

  @override
  String get shareNoteHint =>
      'Bila dan meja mana (cth. makan tengah hari hari bekerja, meja 4 orang)';

  @override
  String get soloNoteHint =>
      'Apa yang berbeza untuk pesanan seorang (cth. lauk 4 → 3). Biarkan kosong jika tiada';

  @override
  String get bizDocRequired => 'Foto lesen perniagaan (wajib)';

  @override
  String get bizDocNote =>
      'Foto dimuat naik dan dibaca secara automatik di pelayan kami (nombor pendaftaran, nama, pemilik), kemudian dipadankan dengan Perkhidmatan Cukai Negara Korea. Ia disimpan secara peribadi, digunakan hanya untuk semakan ini, dan dipadam apabila anda memadam akaun.';

  @override
  String get bizDocUpload => 'Muat naik lesen perniagaan';

  @override
  String get menuPhotosOptional => 'Foto menu (pilihan, boleh beberapa)';

  @override
  String get menuPhotosNote =>
      'Kami membaca nama menu dan harga untuk \"menu seorang\" dan cadangan.';

  @override
  String get submitRegister => 'Hantar';

  @override
  String get registering => 'Memuat naik…';

  @override
  String get registerFree =>
      'Pendaftaran percuma. Apabila sesebuah kedai mengumpul sejumlah penilaian tertentu, kami mungkin mengenakan yuran — anda akan dimaklumkan lebih awal.';

  @override
  String get needNameAndDoc =>
      'Nama kedai dan foto lesen perniagaan diperlukan';

  @override
  String get accepted => 'Diterima';

  @override
  String get acceptedBody =>
      'Kami menyemak lesen perniagaan dan biasanya kedai disiarkan dalam beberapa minit. Lihat keputusannya di \"Permohonan saya\" di bawah.';

  @override
  String registerFailed(String error) {
    return 'Tidak dapat menghantar: $error';
  }

  @override
  String get takePhoto => 'Ambil foto';

  @override
  String get fromGallery => 'Pilih dari galeri';

  @override
  String get regApproved => 'Diluluskan · di peta';

  @override
  String regRejected(String reason) {
    return 'Ditolak · $reason';
  }

  @override
  String get regError => 'Sedang disemak (cuba semula selepas ralat)';

  @override
  String get regPending =>
      'Sedang disemak · biasanya siap dalam beberapa minit';

  @override
  String get adTitle => 'Mohon iklan';

  @override
  String get adWhich => 'Iklan apa yang anda mahu?';

  @override
  String get adPlanTopLocal => 'Slot tajaan kejiranan';

  @override
  String get adPlanTopLocalDesc =>
      '5–10 kedai berdekatan bergilir di bahagian atas \"Nak makan apa?\" dan carian. Paling murah.';

  @override
  String get adPlanTopSolo => 'Slot tajaan tunggal';

  @override
  String get adPlanTopSoloDesc =>
      'Hanya kedai anda di bahagian atas carian dan cadangan, bertanda \"Ditaja\".';

  @override
  String get adPlanCoupon => 'Kupon diskaun';

  @override
  String get adPlanCouponDesc =>
      'Kupon di halaman kedai anda yang ditebus pelanggan dengan mata ulasan.';

  @override
  String get adPlanInsta => 'Iklan Instagram tempatan';

  @override
  String get adPlanInstaDesc =>
      'Kami mencipta dan menjalankan kempen Instagram bersasar lokasi untuk anda.';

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
  String get adNote =>
      'Kedai tajaan bertanda \"Ditaja\" dan tidak sekali-kali dicampur dengan penilaian pelanggan atau kedudukan pensijilan. Kami akan memberikan sebut harga semasa menelefon.';

  @override
  String get adAccepted => 'Permohonan dihantar';

  @override
  String get adAcceptedBody =>
      'Kami akan menghubungi anda dalam masa sehari untuk menetapkan harga dan tarikh mula, serta menerangkan cara pembayaran.';

  @override
  String get adNeedNameContact =>
      'Sila masukkan nama kedai dan maklumat hubungan';

  @override
  String adFailed(String error) {
    return 'Tidak dapat menghantar: $error';
  }

  @override
  String badgeCertified(String kind) {
    return 'Disahkan $kind';
  }

  @override
  String badgePartner(String kind) {
    return 'Jenama rakan · $kind';
  }

  @override
  String badgeOk(String kind) {
    return 'Mesra makan seorang';
  }

  @override
  String badgeCandidate(String kind) {
    return 'Belum disahkan';
  }

  @override
  String get myLocation => 'Lokasi saya';

  @override
  String get locationDenied =>
      'Kebenaran lokasi dimatikan, jadi kami tidak dapat mencari lokasi anda. Benarkan dalam Tetapan.';

  @override
  String get locationOff =>
      'Perkhidmatan lokasi dimatikan. Hidupkan dalam Tetapan.';

  @override
  String get locationFailed =>
      'Tidak dapat mendapatkan lokasi anda. Cuba lagi sebentar nanti.';

  @override
  String get openSettings => 'Buka Tetapan';

  @override
  String get findNearby => 'Cari tempat berdekatan';

  @override
  String get noStoresHint => 'Cuba alihkan peta atau kurangkan penapis.';

  @override
  String get deleteMyData => 'Padam semua catatan saya';

  @override
  String get deleteMyDataBody =>
      'Penilaian, lawatan, mata, jantina dan kumpulan umur anda dipadam dari pelayan kami dan tidak boleh dipulihkan.';

  @override
  String get deleteMyDataDone => 'Semua catatan anda telah dipadam.';

  @override
  String get loadFailed => 'Tidak dapat dimuatkan. Semak sambungan anda.';

  @override
  String get ownerSignIn => 'Log masuk pemilik kedai';

  @override
  String get ownerGate =>
      'Log masuk untuk mendaftar dan mengurus kedai anda. Pendaftaran percuma.';

  @override
  String get agreeTerms =>
      'Saya bersetuju dengan Terma Penggunaan dan Dasar Privasi';

  @override
  String get needAgree => 'Sila bersetuju dengan Terma dan Dasar Privasi.';

  @override
  String get soloMainLegend => '👍 = hidangan utama yang sesuai untuk seorang';

  @override
  String get noRatingsHint =>
      'Belum ada penilaian. Jika pernah ke sini, jadilah yang pertama menilai.';

  @override
  String get navDefault => 'Peta';

  @override
  String get tooMany => 'Terlalu banyak permintaan. Sila cuba lagi nanti.';

  @override
  String get reachWalk => 'Berjalan';

  @override
  String reachCar(int n) {
    return 'Memandu $n min';
  }

  @override
  String get reachCarHour => 'Memandu 1 jam';

  @override
  String etaCar(int n) {
    return '~$n min memandu';
  }

  @override
  String etaWalk(int n) {
    return '~$n min berjalan';
  }

  @override
  String get navTransit => 'Pengangkutan awam & berjalan';

  @override
  String get navCar => 'Memandu (navigasi)';

  @override
  String get partnerRequest => 'Mohon perkongsian';

  @override
  String get partnerTitle => 'Permohonan perkongsian';

  @override
  String get partnerIntro =>
      'Kedai yang berjanji mematuhi tiga prinsip ini mendapat tanda \"Disahkan mesra makan seorang\" dan pelekat pintu. Percuma buat masa ini. Dokumen yang diperlukan hanyalah foto sijil pendaftaran perniagaan. Kami membaca nama dan alamat kedai daripadanya.';

  @override
  String get partnerP1 =>
      'Tempat duduk — pengunjung seorang boleh duduk di mana-mana tempat kosong. Jika kami mungkin meminta berkongsi meja, kami maklumkan lebih awal.';

  @override
  String get partnerP2 =>
      'Hidangan — kami menerima pesanan satu hidangan. Sebarang perbezaan dinyatakan dalam menu dan aplikasi.';

  @override
  String get partnerP3 =>
      'Layanan — tiada tekanan, tiada gesaan, layanan yang sama.';

  @override
  String get partnerPhone => 'Telefon';

  @override
  String get partnerContact => 'Nama untuk dihubungi';

  @override
  String get partnerNote => 'Nota (pilihan)';

  @override
  String get partnerSubmit => 'Hantar permohonan';

  @override
  String get partnerNeedAgree => 'Sila bersetuju dengan ketiga-tiga prinsip.';

  @override
  String partnerDone(String no) {
    return 'Nombor permohonan $no\nPasukan kami akan menyemak dan meluluskannya. Nyatakan nombor ini apabila menghubungi kami.';
  }

  @override
  String get partnersHeader => 'Permohonan perkongsian';

  @override
  String get partnerPending => 'Sedang disemak';

  @override
  String get partnerApproved => 'Diluluskan';

  @override
  String partnerRejected(String reason) {
    return 'Ditangguhkan: $reason';
  }

  @override
  String get partnerFailed =>
      'Tidak dapat menghantar permohonan. Sila cuba lagi sebentar nanti.';

  @override
  String get partnerBizDoc => 'Sijil pendaftaran perniagaan';

  @override
  String get partnerBizHint => 'Ambil dari hadapan supaya tulisannya jelas.';

  @override
  String get partnerNeedDoc => 'Sila tambah foto sijil dan nombor telefon.';

  @override
  String get qrLink => 'Pautkan pelekat QR';

  @override
  String get qrIntro =>
      'Tampal pelekat, kemudian imbas di sini untuk memautkannya ke kedai ini. Untuk pelekat meja, pilih nombor dahulu; nombor naik satu selepas setiap imbasan.';

  @override
  String get qrDoor => 'Pintu';

  @override
  String get qrTable => 'Meja';

  @override
  String get qrCodeHint => 'Kod pelekat 6 aksara (jika kamera tidak berfungsi)';

  @override
  String get qrLinkManual => 'Pautkan dengan kod';

  @override
  String get qrNone => 'Belum ada pelekat dipautkan.';

  @override
  String get qrFail => 'Tidak dapat dipautkan. Sila semak kod pelekat.';

  @override
  String qrLinked(String where, String code) {
    return 'Dipautkan ke $where ($code)';
  }

  @override
  String qrTableN(String n) {
    return 'Meja $n';
  }

  @override
  String qrScans(String n, String m) {
    return '$n imbasan · $m dalam 30 hari';
  }

  @override
  String get travelerMode => 'Mod pelancong';

  @override
  String get travelerHint =>
      'Makanan khas tempatan dahulu, kemudian hidangan Korea yang paling banyak diulas di blog makanan.';

  @override
  String get googleReviews => 'Ulasan Google Maps';

  @override
  String get countryLabel => 'Anda dari negara mana? (pilihan)';

  @override
  String get ratingsByCountry => 'Penilaian mengikut kewarganegaraan';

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
      'Diteka daripada nama dan kategori kedai, jadi menu sebenar mungkin berbeza.';

  @override
  String get partnerStoreName => 'Nama kedai';

  @override
  String get partnerBizLater =>
      'Anda tidak perlu memuat naik sijil perniagaan sekarang; boleh ditambah kemudian.';

  @override
  String get partnerNeedName => 'Sila masukkan nama kedai dan nombor telefon.';

  @override
  String get partnerAddBiz => 'Muat naik sijil perniagaan';

  @override
  String get partnerAddMenu => 'Muat naik foto menu';

  @override
  String get partnerAttached => 'Berjaya dimuat naik.';

  @override
  String get closedNow => 'Tutup sekarang';

  @override
  String get openOnly => 'Papar tempat yang buka sahaja';

  @override
  String showClosed(int n) {
    return 'Papar juga $n tempat yang tutup';
  }

  @override
  String continueWith(String name) {
    return 'Teruskan dengan $name';
  }

  @override
  String get orEmail => 'atau guna e-mel';

  @override
  String get socialAgree =>
      'Dengan meneruskan, anda bersetuju dengan Terma Penggunaan dan Dasar Privasi.';

  @override
  String get loginCancelled => 'Log masuk dibatalkan.';

  @override
  String get viewAsGuest => 'Lihat paparan pelanggan';

  @override
  String get ownerAlsoGuest =>
      'Akaun pemilik anda juga boleh digunakan sebagai akaun pelanggan — tab Cari, Cadangan dan Log Saya ada untuk anda.';

  @override
  String get menuManage => 'Menu & terjemahan';

  @override
  String get menuIntro =>
      'Tambah hidangan dan harga anda. Kami mencari setiap nama dalam kamus makanan dan memaparkannya kepada tetamu dalam 30 bahasa.';

  @override
  String get menuAdd => 'Tambah item';

  @override
  String get menuEdit => 'Edit item';

  @override
  String get menuName => 'Nama (bahasa Korea)';

  @override
  String get menuPrice => 'Harga (won)';

  @override
  String get menuEnName => 'Nama Inggeris (pilihan)';

  @override
  String get menuEnHint => 'Isi jika terjemahan salah atau tiada.';

  @override
  String get menuSolo => 'Boleh untuk seorang';

  @override
  String get menuSide => 'Hidangan sampingan atau minuman';

  @override
  String get menuSave => 'Simpan dan terjemah';

  @override
  String get menuSaved => 'Disimpan.';

  @override
  String get menuUnsaved => 'Ada perubahan yang belum disimpan.';

  @override
  String get menuEmpty => 'Belum ada item. Tambah hidangan pertama anda.';

  @override
  String get menuPreviewLang => 'Bahasa pratonton';

  @override
  String get menuHowDict => 'Kamus';

  @override
  String get menuHowPart => 'Sila semak';

  @override
  String get menuHowOwner => 'Tulisan anda';

  @override
  String get menuHowRoman => 'Bunyi sahaja';

  @override
  String get menuHowHelp =>
      'Item bertanda “Sila semak” atau “Bunyi sahaja” tidak ditemui dengan tepat dalam kamus. Ketik item itu dan tambah nama Inggeris.';

  @override
  String get menuOpenGuest => 'Menu tetamu';

  @override
  String get menuOpenPrint => 'Cetak menu (PDF)';

  @override
  String get menuNeedQr => 'Buat QR dahulu — menu dibuka daripada pautannya.';

  @override
  String get menuBadInput => 'Masukkan nama dan harga.';

  @override
  String menuSaveFail(String reason) {
    return 'Tidak dapat menyimpan. $reason';
  }

  @override
  String get menuDelete => 'Padam';

  @override
  String get menuDone => 'Selesai';

  @override
  String get qrMake => 'Buat QR';

  @override
  String get qrMakeIntro =>
      'Buat QR untuk pintu atau setiap meja dan cetak sendiri. Tetamu mengimbasnya untuk membaca menu dalam bahasa mereka.';

  @override
  String qrMakeButton(String where) {
    return 'Buat QR untuk $where';
  }

  @override
  String get qrMadeNone => 'Belum ada QR.';

  @override
  String get qrOpenImage => 'Buka imej QR';

  @override
  String get qrCopy => 'Salin pautan';

  @override
  String get qrCopied => 'Disalin.';

  @override
  String get qrMakeFail => 'Tidak dapat membuat QR. Sila cuba lagi.';
}
