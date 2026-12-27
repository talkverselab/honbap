// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get appTitle => 'Honbap: Table for One';

  @override
  String get appShortName => 'Honbap';

  @override
  String get tabFind => 'Bul';

  @override
  String get tabRecommend => 'Sana Özel';

  @override
  String get tabMy => 'Günlüğüm';

  @override
  String get tabOwner => 'İşletme';

  @override
  String get language => 'Dil';

  @override
  String get langSystem => 'Cihaz dili';

  @override
  String get langKo => '한국어';

  @override
  String get langEn => 'English';

  @override
  String get cancel => 'İptal';

  @override
  String get confirm => 'Tamam';

  @override
  String get close => 'Kapat';

  @override
  String get retry => 'Tekrar dene';

  @override
  String get onboardTitle => 'Sadece tek başına gelenleri ağırlayan mekânlar';

  @override
  String get onboardSub =>
      'Sertifikalı mekânlar bu üç şeyi taahhüt etti. Diğerleri tek başına yemek için uygun görünen aday mekânlardır.';

  @override
  String get principleSeatTitle => 'Her masa';

  @override
  String get principleSeatBody =>
      'Tek başına gelen misafir, boşsa 2 veya 4 kişilik masaya oturabilir. Masa paylaşmanızı isteyebilecek mekânlar bunu önceden belirtir.';

  @override
  String get principleMealTitle => 'Tam bir tek kişilik porsiyon';

  @override
  String get principleMealBody =>
      'Tek kişilik siparişler memnuniyetle alınır. Daha az yan yemek veren mekânlar bunu önceden belirtir.';

  @override
  String get principleRespectTitle => 'Baskı yok';

  @override
  String get principleRespectBody =>
      'Kimse sizi acele ettirmez veya yer değiştirmenizi istemez.';

  @override
  String get onboardLocation =>
      'Yakındaki önerileri almak için konuma izin verin. Uygulama açıkken bir mekânın yakınında 10 dakikadan fazla kalırsanız \"gidildi\" olarak kaydedilir — her kaydı Günlüğüm\'den silebilirsiniz.';

  @override
  String get start => 'Başlayalım';

  @override
  String get roleTitle => 'Uygulamayı nasıl kullanacaksınız?';

  @override
  String get roleCustomer => 'Misafirim';

  @override
  String get roleCustomerBody =>
      'Üyelik gerekmez. Puanlarınız ve ziyaretleriniz sunucumuzda anonim bir cihaz kimliğiyle saklanır; hepsini Günlüğüm\'den silebilirsiniz.';

  @override
  String get roleOwner => 'İşletme sahibi girişi';

  @override
  String get roleOwnerBody =>
      'Mekânınızı vergi levhanızla kaydedin, menünüzü ve QR kodlarınızı yönetin.';

  @override
  String get ownerLoginTitle => 'İşletme sahibi girişi';

  @override
  String get ownerSignupTitle => 'İşletme sahibi kaydı';

  @override
  String get email => 'E-posta';

  @override
  String get password => 'Şifre';

  @override
  String get passwordHint => 'En az 8 karakter';

  @override
  String get ownerName => 'Ad veya mekân adı';

  @override
  String get phone => 'Telefon';

  @override
  String get signIn => 'Giriş yap';

  @override
  String get signUp => 'Kaydol';

  @override
  String get switchToSignup => 'Hesabım yok · Kaydol';

  @override
  String get switchToLogin => 'Hesabım var · Giriş yap';

  @override
  String get loginFailed => 'E-posta veya şifre yanlış';

  @override
  String get emailExists => 'Bu e-posta zaten kayıtlı';

  @override
  String authFailed(String error) {
    return 'Giriş yapılamadı: $error';
  }

  @override
  String get ownerTerms =>
      'Kaydolarak işletme bilgilerinizin Kore Ulusal Vergi İdaresi\'nde kontrol edilmesini kabul etmiş olursunuz.';

  @override
  String get ownerHomeTitle => 'İşletme';

  @override
  String get howItWorks =>
      'Mekânınızı kaydedin (ücretsiz) → işletme belgeniz otomatik kontrol edilir → onaylanınca haritada tek kişiye uygun sertifikalı mekân olarak görünür.';

  @override
  String get myStores => 'Mekânlarım';

  @override
  String get noStores =>
      'Henüz mekân yok. İşletme belgenizin fotoğrafını yükleyin, birkaç dakika içinde listelenirsiniz.';

  @override
  String get registerStore => 'Mekân kaydet';

  @override
  String get free => 'Ücretsiz';

  @override
  String get sponsorBuy => 'Sponsorlu yer satın al';

  @override
  String sponsoredUntil(String date) {
    return '$date tarihine kadar sponsorlu';
  }

  @override
  String get notSponsored => 'Sponsorlu değil';

  @override
  String get registrationsHeader => 'Kayıt talepleri';

  @override
  String get ordersHeader => 'Ödemeler';

  @override
  String get orderPaid => 'Ödendi';

  @override
  String get orderPending => 'Bekliyor';

  @override
  String get orderFailed => 'Başarısız';

  @override
  String get deleteAccount => 'Hesabı sil';

  @override
  String get deleteAccountBody =>
      'E-postanız, şifreniz, adınız, telefon numaranız, kayıt talepleriniz (işletme belgesi ve menü fotoğrafları dahil) ve reklam talepleriniz hemen silinir ve geri getirilemez. Onaylanan mekânlar haritada kalır ancak bu hesapla bağlantısı kesilir. Ödeme kayıtları yasal süre boyunca saklanır.';

  @override
  String get deleteAccountDone => 'Hesabınız silindi.';

  @override
  String get deleteAccountFailed =>
      'Hesap silinemedi. Lütfen biraz sonra tekrar deneyin.';

  @override
  String get privacyPolicy => 'Gizlilik';

  @override
  String get termsOfUse => 'Koşullar';

  @override
  String get support => 'Destek';

  @override
  String get signOut => 'Çıkış yap';

  @override
  String get adInquiry => 'Kupon ve Instagram reklamı hakkında bilgi';

  @override
  String loggedInAs(String email) {
    return '$email olarak giriş yapıldı';
  }

  @override
  String get payTitle => 'Sponsorlu yer';

  @override
  String get chooseStore => 'Hangi mekân?';

  @override
  String get chooseProduct => 'Ürün';

  @override
  String get duration => 'Süre';

  @override
  String monthsN(int n) {
    return '$n ay';
  }

  @override
  String perMonth(String price) {
    return '$price/ay';
  }

  @override
  String total(String amount) {
    return 'Toplam $amount';
  }

  @override
  String get payNow => 'Öde';

  @override
  String get payOpening =>
      'Ödeme sayfası tarayıcınızda açıldı. İşiniz bitince buraya dönün.';

  @override
  String get payWaiting => 'Ödeme bekleniyor…';

  @override
  String get payDone => 'Ödendi. Sponsorlu yeriniz yayında.';

  @override
  String payFailed(String reason) {
    return 'Ödeme başarısız: $reason';
  }

  @override
  String get payNeedStore => 'Önce bir mekân kaydedip onaylatın.';

  @override
  String get payTestNote => 'Test ödeme modu — gerçek ücret alınmaz.';

  @override
  String get priceOnRequest => 'Görüşmeyle';

  @override
  String get sponsorExplain =>
      'Sponsorlu mekânlar aramada ve \"Sana Özel\" önerilerinde önce görünür ve her zaman \"Sponsorlu\" olarak işaretlenir. Misafir puanlarıyla asla karıştırılmaz.';

  @override
  String get searchHint => 'Mekân, yemek, bölge veya istasyon';

  @override
  String get placesHeader => 'Yerler';

  @override
  String get storesHeader => 'Mekânlar';

  @override
  String get noStoresYet => 'Henüz eşleşen mekân yok';

  @override
  String searchNothing(String q) {
    return '\"$q\" için sonuç yok';
  }

  @override
  String get filterHonbap => 'Tek başına yemek';

  @override
  String get filterHonsul => 'Tek başına içki';

  @override
  String get reset => 'Sıfırla';

  @override
  String get registerMyStore => 'Mekânımı kaydet';

  @override
  String get sponsored => 'Sponsorlu';

  @override
  String get visitedBefore => 'Gittim';

  @override
  String menuMatch(String menu) {
    return 'Menü: $menu';
  }

  @override
  String get mapNeedsKey =>
      'Haritayı burada görmek için Naver Map Client ID ekleyin.\n(--dart-define-from-file=config/dart_defines.json)';

  @override
  String get promise => 'Tek kişiye söz';

  @override
  String get soloMenu => 'Tek kişilik menü';

  @override
  String get approx => 'yakl. ';

  @override
  String get estimateNote =>
      '\"yakl.\" işaretli fiyatlar mekânın henüz onaylamadığı tahminlerdir. Gerçek fiyatlar farklı olabilir.';

  @override
  String get ourRatings => 'Misafir puanları';

  @override
  String get naverReviews => 'Naver yorumları';

  @override
  String get directions => 'Yol tarifi';

  @override
  String get didYouVisit => 'Buraya gittiniz mi?';

  @override
  String get myRating => 'Puanım (değiştirmek için dokunun)';

  @override
  String get markVisited => 'Gidildi olarak işaretle';

  @override
  String get markedVisited =>
      'Gidildi olarak işaretlendi (kaldırmak için dokunun)';

  @override
  String get visitedSaved => 'Gidildi olarak kaydedildi';

  @override
  String get visitedRemoved => 'Ziyaret kaldırıldı';

  @override
  String get reportButton => 'Tek kişiye uygun değil veya kapanmış';

  @override
  String get reportWhat => 'Sorun neydi?';

  @override
  String reportDone(String reason, int n) {
    return 'Bildirildi ($reason, şu ana kadar $n). Kontrol edip güncelleyeceğiz.';
  }

  @override
  String get preCertCandidate =>
      'Henüz sertifikalı değil. İnsanlar burayı \"tek başına yemek\" diye aradığı için aday olarak gösteriliyor. Yanlışsa aşağıdan bize bildirin.';

  @override
  String get preCertFranchise =>
      'Henüz sertifikalı değil ama burada tek başına yemek yaygın.';

  @override
  String get seat => 'Masa';

  @override
  String get seatPromise => 'İstediğiniz yere oturun';

  @override
  String get meal => 'Yemek';

  @override
  String get mealPromise => 'Tam bir tek kişilik porsiyon';

  @override
  String get sameForSolo =>
      'Tek kişilik siparişler de aynı şekilde servis edilir';

  @override
  String get service => 'Hizmet';

  @override
  String get servicePromise => 'Baskı yok';

  @override
  String headsUp(Object note) {
    return 'Önceden bilgi: $note';
  }

  @override
  String get noRatingsYet => 'Henüz puan yok';

  @override
  String ratingLine(String avg, int n) {
    return '$avg · $n puan';
  }

  @override
  String howWasIt(String name) {
    return '$name nasıldı?';
  }

  @override
  String get tapOnce => 'Sadece bir dokunuş. İlk puanınız 100p kazandırır.';

  @override
  String get later => 'Sonra';

  @override
  String get recTitle => 'Bugün tek başınıza nerede yiyeceksiniz?';

  @override
  String get recSub =>
      '3 km içinde alışık olduğunuz fiyat aralığını, mesafeyi, puanları ve gittiğiniz yerleri hesaba katıyoruz.';

  @override
  String get surpriseButton => 'Beni şaşırt';

  @override
  String get byScore => 'Puana göre';

  @override
  String get all => 'Tümü';

  @override
  String recError(String error) {
    return 'Öneriler yüklenemedi: $error';
  }

  @override
  String get recEmpty => 'Yakında henüz kayıtlı mekân yok';

  @override
  String get profileTitle =>
      'Size benzeyen kişilerin gittiği yerleri görün (isteğe bağlı)';

  @override
  String get similarTooltip => 'Bana benzeyenlerin önerileri';

  @override
  String soloMenuPrice(String price) {
    return 'tek kişilik menü yakl. $price';
  }

  @override
  String get myTitle => 'Tek başına yemek günlüğüm';

  @override
  String get points => 'Puan';

  @override
  String get ratings => 'Değerlendirme';

  @override
  String get visits => 'Gidilen';

  @override
  String get badge => 'Rozet';

  @override
  String get notYet => 'yok';

  @override
  String get pointsNote =>
      'Her mekâna ilk puanınız için 100p, 5 · 20 · 50 puanda rozet ve bonus.';

  @override
  String get favorites => 'Müdavimi olduklarım (👍 ve üstü)';

  @override
  String get favoritesEmpty =>
      'Henüz bir şey yok. Gittiğiniz bir mekâna 👍 verin, burada görünsün.';

  @override
  String get notAgain => 'Bir daha gitmem';

  @override
  String get visitsHeader => 'Gidilen (GPS ile otomatik)';

  @override
  String get visitsNote =>
      'Uygulama açıkken en yakın mekâna göre kaydedilir. Yanlış yer mi? ✕\'e dokunun — sunucudan da silinir.';

  @override
  String get auto => 'otomatik';

  @override
  String get manual => 'elle';

  @override
  String get areYouOwner => 'İşletme sahibi misiniz?';

  @override
  String get ownerArea => 'İşletme sayfası';

  @override
  String get adRequest => 'Reklam talebi';

  @override
  String get registerTitle => 'Mekânımı kaydet';

  @override
  String get myRegistrations => 'Taleplerim';

  @override
  String get promise3 => 'Tek kişiye üç söz';

  @override
  String get promise3Body =>
      '① Tek başına gelene her masa açık ② Tam bir tek kişilik porsiyon (farklar önceden belirtilir) ③ Baskı yok';

  @override
  String get storeName => 'Mekân adı';

  @override
  String get phoneOptional => 'Telefon (isteğe bağlı)';

  @override
  String get kind => 'Tür';

  @override
  String get cuisinesMulti => 'Mutfak (birden fazla seçin)';

  @override
  String get drinksMulti => 'İçecekler (birden fazla seçin)';

  @override
  String get seatQuestion =>
      'Masalar — yoğun saatlerde tek başına gelenlerden masa paylaşmasını isteyebilir misiniz?';

  @override
  String get shareNoteHint =>
      'Ne zaman ve hangi masalar (ör. hafta içi öğle, 4 kişilik masalar)';

  @override
  String get soloNoteHint =>
      'Tek kişilik siparişte ne değişir (ör. 4 yan yemek → 3). Değişmiyorsa boş bırakın';

  @override
  String get bizDocRequired => 'İşletme belgesi fotoğrafı (zorunlu)';

  @override
  String get bizDocNote =>
      'Fotoğraf sunucumuza yüklenir ve otomatik okunur (kayıt numarası, ad, sahip), ardından Ulusal Vergi İdaresi kayıtlarıyla karşılaştırılır. Gizli saklanır, yalnızca bu kontrol için kullanılır ve hesabınızı sildiğinizde silinir.';

  @override
  String get bizDocUpload => 'İşletme belgesi yükle';

  @override
  String get menuPhotosOptional =>
      'Menü fotoğrafları (isteğe bağlı, birden fazla)';

  @override
  String get menuPhotosNote =>
      '\"Tek kişilik menü\" ve öneriler için yemek adlarını ve fiyatlarını okuruz.';

  @override
  String get submitRegister => 'Gönder';

  @override
  String get registering => 'Yükleniyor…';

  @override
  String get registerFree =>
      'Kayıt ücretsizdir. Bir mekân belirli sayıda puan topladığında ücret getirebiliriz — size önceden haber veririz.';

  @override
  String get needNameAndDoc =>
      'Mekân adı ve işletme belgesi fotoğrafı zorunludur';

  @override
  String get accepted => 'Alındı';

  @override
  String get acceptedBody =>
      'İşletme belgesini kontrol ediyoruz; mekân genellikle birkaç dakikada yayına girer. Sonucu aşağıdaki \"Taleplerim\" bölümünde görebilirsiniz.';

  @override
  String registerFailed(String error) {
    return 'Gönderilemedi: $error';
  }

  @override
  String get takePhoto => 'Fotoğraf çek';

  @override
  String get fromGallery => 'Galeriden seç';

  @override
  String get regApproved => 'Onaylandı · haritada';

  @override
  String regRejected(String reason) {
    return 'Reddedildi · $reason';
  }

  @override
  String get regError => 'Kontrol ediliyor (hatadan sonra yeniden deneniyor)';

  @override
  String get regPending => 'Kontrol ediliyor · genellikle birkaç dakika sürer';

  @override
  String get adTitle => 'Reklam talebi';

  @override
  String get adWhich => 'Hangi reklamı istiyorsunuz?';

  @override
  String get adPlanTopLocal => 'Mahalle sponsorlu yeri';

  @override
  String get adPlanTopLocalDesc =>
      'Yakındaki 5–10 mekân \"Ne yesem?\" ve arama sonuçlarının en üstünde sırayla görünür. En uygun fiyatlı.';

  @override
  String get adPlanTopSolo => 'Tekli sponsorlu yer';

  @override
  String get adPlanTopSoloDesc =>
      'Aramada ve \"Sana Özel\" önerilerinde en üstte yalnızca sizin mekânınız, \"Sponsorlu\" işaretiyle.';

  @override
  String get adPlanCoupon => 'İndirim kuponu';

  @override
  String get adPlanCouponDesc =>
      'Mekân sayfanızda bir kupon; misafirler bunu yorum puanlarıyla alır.';

  @override
  String get adPlanInsta => 'Instagram yerel reklamları';

  @override
  String get adPlanInstaDesc =>
      'Sizin için konuma özel bir Instagram kampanyası hazırlayıp yürütürüz.';

  @override
  String get period => 'Süre';

  @override
  String get contact => 'İletişim (telefon veya e-posta)';

  @override
  String get noteOptional => 'Not (isteğe bağlı)';

  @override
  String get submit => 'Gönder';

  @override
  String get sending => 'Gönderiliyor…';

  @override
  String get adNote =>
      'Sponsorlu mekânlar \"Sponsorlu\" olarak işaretlenir ve misafir puanları ya da sertifika sıralamasıyla asla karıştırılmaz. Fiyatı sizi aradığımızda bildiririz.';

  @override
  String get adAccepted => 'Talep gönderildi';

  @override
  String get adAcceptedBody =>
      'Fiyatı ve başlangıç tarihini belirlemek için bir gün içinde sizinle iletişime geçeceğiz; ödemeyi de o zaman açıklayacağız.';

  @override
  String get adNeedNameContact =>
      'Lütfen mekân adını ve iletişim bilgisini girin';

  @override
  String adFailed(String error) {
    return 'Gönderilemedi: $error';
  }

  @override
  String badgeCertified(String kind) {
    return '$kind sertifikalı';
  }

  @override
  String badgePartner(String kind) {
    return 'Ortak marka · $kind';
  }

  @override
  String badgeOk(String kind) {
    return 'Tek kişiye uygun';
  }

  @override
  String badgeCandidate(String kind) {
    return 'Doğrulanmadı';
  }

  @override
  String get myLocation => 'Konumum';

  @override
  String get locationDenied =>
      'Konum izni kapalı olduğu için nerede olduğunuzu bulamıyoruz. Ayarlar\'dan izin verin.';

  @override
  String get locationOff => 'Konum servisleri kapalı. Ayarlar\'dan açın.';

  @override
  String get locationFailed =>
      'Konumunuz alınamadı. Biraz sonra tekrar deneyin.';

  @override
  String get openSettings => 'Ayarları aç';

  @override
  String get findNearby => 'Yakındaki mekânları bul';

  @override
  String get noStoresHint =>
      'Haritayı kaydırmayı veya daha az filtre kullanmayı deneyin.';

  @override
  String get deleteMyData => 'Tüm kayıtlarımı sil';

  @override
  String get deleteMyDataBody =>
      'Puanlarınız, ziyaretleriniz, puan bakiyeniz, cinsiyetiniz ve yaş grubunuz sunucumuzdan silinir ve geri getirilemez.';

  @override
  String get deleteMyDataDone => 'Tüm kayıtlarınız silindi.';

  @override
  String get loadFailed => 'Yüklenemedi. Bağlantınızı kontrol edin.';

  @override
  String get ownerSignIn => 'İşletme sahibi girişi';

  @override
  String get ownerGate =>
      'Mekânınızı kaydetmek ve yönetmek için giriş yapın. Kayıt ücretsizdir.';

  @override
  String get agreeTerms =>
      'Kullanım Koşulları\'nı ve Gizlilik Politikası\'nı kabul ediyorum';

  @override
  String get needAgree =>
      'Lütfen Koşullar\'ı ve Gizlilik Politikası\'nı kabul edin.';

  @override
  String get soloMainLegend => '👍 = tek kişi için iyi bir ana yemek';

  @override
  String get noRatingsHint =>
      'Henüz puan yok. Buraya gittiyseniz ilk puanı siz verin.';

  @override
  String get navDefault => 'Haritalar';

  @override
  String get tooMany => 'Çok fazla istek. Lütfen daha sonra tekrar deneyin.';

  @override
  String get reachWalk => 'Yürüyerek';

  @override
  String reachCar(int n) {
    return 'Arabayla $n dk';
  }

  @override
  String get reachCarHour => 'Arabayla 1 sa';

  @override
  String etaCar(int n) {
    return 'Arabayla ~$n dk';
  }

  @override
  String etaWalk(int n) {
    return 'Yürüyerek ~$n dk';
  }

  @override
  String get navTransit => 'Toplu taşıma ve yürüyüş';

  @override
  String get navCar => 'Arabayla (navigasyon)';

  @override
  String get partnerRequest => 'Ortaklık talebi';

  @override
  String get partnerTitle => 'Ortaklık talebi';

  @override
  String get partnerIntro =>
      'Üç ilkeyi taahhüt eden mekânlar \"Tek kişiye uygun sertifikalı\" işaretini ve bir kapı çıkartması alır. Şimdilik ücretsiz. Gereken tek belge vergi levhanızın fotoğrafıdır. Mekân adını ve adresini oradan okuruz.';

  @override
  String get partnerP1 =>
      'Masa — tek başına gelenler boş olan her masaya oturabilir. Masa paylaşımı isteyebileceksek bunu önceden söyleriz.';

  @override
  String get partnerP2 =>
      'Porsiyon — tek kişilik sipariş alırız. Her türlü fark menüde ve uygulamada belirtilir.';

  @override
  String get partnerP3 =>
      'Hizmet — baskı yok, acele ettirmek yok, herkese aynı güler yüz.';

  @override
  String get partnerPhone => 'Telefon';

  @override
  String get partnerContact => 'Yetkili kişinin adı';

  @override
  String get partnerNote => 'Not (isteğe bağlı)';

  @override
  String get partnerSubmit => 'Talebi gönder';

  @override
  String get partnerNeedAgree => 'Lütfen üç ilkenin hepsini kabul edin.';

  @override
  String partnerDone(String no) {
    return 'Talep numarası $no\nEkibimiz inceleyip onaylayacak. Bizimle iletişime geçerken bu numarayı belirtin.';
  }

  @override
  String get partnersHeader => 'Ortaklık talepleri';

  @override
  String get partnerPending => 'İnceleniyor';

  @override
  String get partnerApproved => 'Onaylandı';

  @override
  String partnerRejected(String reason) {
    return 'Beklemede: $reason';
  }

  @override
  String get partnerFailed =>
      'Talep gönderilemedi. Lütfen biraz sonra tekrar deneyin.';

  @override
  String get partnerBizDoc => 'Vergi levhası';

  @override
  String get partnerBizHint => 'Yazılar net görünsün diye tam karşıdan çekin.';

  @override
  String get partnerNeedDoc =>
      'Lütfen belge fotoğrafını ve bir telefon numarası ekleyin.';

  @override
  String get qrLink => 'QR çıkartmalarını bağla';

  @override
  String get qrIntro =>
      'Çıkartmayı yapıştırın, ardından bu mekâna bağlamak için burada tarayın. Masa çıkartmalarında önce numarayı seçin; her taramadan sonra bir artar.';

  @override
  String get qrDoor => 'Kapı';

  @override
  String get qrTable => 'Masa';

  @override
  String get qrCodeHint => '6 karakterli çıkartma kodu (kamera çalışmazsa)';

  @override
  String get qrLinkManual => 'Kodla bağla';

  @override
  String get qrNone => 'Henüz bağlı çıkartma yok.';

  @override
  String get qrFail => 'Bağlanamadı. Lütfen çıkartma kodunu kontrol edin.';

  @override
  String qrLinked(String where, String code) {
    return 'Bağlandı: $where ($code)';
  }

  @override
  String qrTableN(String n) {
    return 'Masa $n';
  }

  @override
  String qrScans(String n, String m) {
    return '$n tarama · 30 günde $m';
  }

  @override
  String get travelerMode => 'Gezgin modu';

  @override
  String get travelerHint =>
      'Önce yöresel lezzetler, ardından yemek bloglarında en çok yer alan Kore yemekleri.';

  @override
  String get googleReviews => 'Google Haritalar yorumları';

  @override
  String get countryLabel => 'Nerelisiniz? (isteğe bağlı)';

  @override
  String get ratingsByCountry => 'Uyruğa göre puanlar';

  @override
  String dishFind(String name) {
    return '$name sunan mekânları bul';
  }

  @override
  String get dishKnownFor => 'Meşhur yemeği';

  @override
  String get dishKoreanName => 'Korece adı';

  @override
  String get dishGuess =>
      'Mekân adı ve türüne göre tahmin edildi; gerçek menü farklı olabilir.';

  @override
  String get partnerStoreName => 'Mekan adı';

  @override
  String get partnerBizLater =>
      'İşletme belgesini şimdi yüklemeniz şart değil, sonra ekleyebilirsiniz.';

  @override
  String get partnerNeedName =>
      'Lütfen mekan adını ve telefon numarasını girin.';

  @override
  String get partnerAddBiz => 'İşletme belgesini yükle';

  @override
  String get partnerAddMenu => 'Menü fotoğraflarını yükle';

  @override
  String get partnerAttached => 'Yüklendi.';

  @override
  String get closedNow => 'Şu an kapalı';

  @override
  String get openOnly => 'Yalnızca açık yerleri göster';

  @override
  String showClosed(int n) {
    return '$n kapalı yeri de göster';
  }

  @override
  String continueWith(String name) {
    return '$name ile devam et';
  }

  @override
  String get orEmail => 'veya e-posta ile';

  @override
  String get socialAgree =>
      'Devam ederek Kullanım Şartları\'nı ve Gizlilik Politikası\'nı kabul etmiş olursunuz.';

  @override
  String get loginCancelled => 'Giriş iptal edildi.';

  @override
  String get viewAsGuest => 'Müşterilerin gördüğü ekranı gör';

  @override
  String get ownerAlsoGuest =>
      'İşletme hesabınız müşteri hesabı olarak da çalışır; Bul, Öneriler ve Günlüğüm sekmeleri sizin.';

  @override
  String get menuManage => 'Menü ve çeviri';

  @override
  String get menuIntro =>
      'Yemeklerinizi ve fiyatlarını ekleyin. Her adı yemek sözlüğümüzde arar, misafirlere 30 dilde gösteririz.';

  @override
  String get menuAdd => 'Ürün ekle';

  @override
  String get menuEdit => 'Ürünü düzenle';

  @override
  String get menuName => 'Ad (Korece)';

  @override
  String get menuPrice => 'Fiyat (won)';

  @override
  String get menuEnName => 'İngilizce ad (isteğe bağlı)';

  @override
  String get menuEnHint => 'Çeviri yanlış görünüyorsa veya yoksa doldurun.';

  @override
  String get menuSolo => 'Tek kişiye uygun';

  @override
  String get menuSide => 'Yan ürün veya içecek';

  @override
  String get menuSave => 'Kaydet ve çevir';

  @override
  String get menuSaved => 'Kaydedildi.';

  @override
  String get menuUnsaved => 'Henüz kaydedilmemiş değişiklikleriniz var.';

  @override
  String get menuEmpty => 'Henüz ürün yok. İlk yemeğinizi ekleyin.';

  @override
  String get menuPreviewLang => 'Önizleme dili';

  @override
  String get menuHowDict => 'Sözlük';

  @override
  String get menuHowPart => 'Kontrol edin';

  @override
  String get menuHowOwner => 'Sizin yazdığınız';

  @override
  String get menuHowRoman => 'Yalnızca okunuş';

  @override
  String get menuHowHelp =>
      '“Kontrol edin” veya “Yalnızca okunuş” işaretli ürünler sözlükte tam olarak bulunamadı. Ürüne dokunup İngilizce ad ekleyin.';

  @override
  String get menuOpenGuest => 'Misafir menüsü';

  @override
  String get menuOpenPrint => 'Menüyü yazdır (PDF)';

  @override
  String get menuNeedQr =>
      'Önce bir QR oluşturun; menü onun bağlantısından açılır.';

  @override
  String get menuBadInput => 'Bir ad ve fiyat girin.';

  @override
  String menuSaveFail(String reason) {
    return 'Kaydedilemedi. $reason';
  }

  @override
  String get menuDelete => 'Sil';

  @override
  String get menuDone => 'Bitti';

  @override
  String get qrMake => 'QR oluştur';

  @override
  String get qrMakeIntro =>
      'Kapı veya her masa için QR oluşturup kendiniz yazdırın. Misafirler okutarak menünüzü kendi dillerinde okur.';

  @override
  String qrMakeButton(String where) {
    return '$where için QR oluştur';
  }

  @override
  String get qrMadeNone => 'Henüz QR yok.';

  @override
  String get qrOpenImage => 'QR görselini aç';

  @override
  String get qrCopy => 'Bağlantıyı kopyala';

  @override
  String get qrCopied => 'Kopyalandı.';

  @override
  String get qrMakeFail => 'QR oluşturulamadı. Lütfen tekrar deneyin.';
}
