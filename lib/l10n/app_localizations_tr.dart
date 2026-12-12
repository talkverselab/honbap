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
  String get tabRecommend => 'Sana özel';

  @override
  String get tabMy => 'Günlüğüm';

  @override
  String get tabOwner => 'İşletme';

  @override
  String get language => 'Dil';

  @override
  String get langSystem => 'Cihaz ayarı';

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
  String get onboardTitle => 'Yalnız gidince de rahat edeceğin yerler';

  @override
  String get onboardSub => 'Sertifikalı mekânlar bu üç şeyi taahhüt etti. Diğerleri yalnız gitmeye uygun görünen adaylar.';

  @override
  String get principleSeatTitle => 'Her masa';

  @override
  String get principleSeatBody => 'Tek kişilik misafir de boşsa 2 veya 4 kişilik masaya oturabilir. Masa paylaşmanı isteyebilecek mekânlar bunu önceden söyler.';

  @override
  String get principleMealTitle => 'Tek porsiyon da eksiksiz';

  @override
  String get principleMealBody => 'Tek porsiyon sipariş alınır. Daha az yan yemek veren mekânlar bunu önceden söyler.';

  @override
  String get principleRespectTitle => 'Baskı yok';

  @override
  String get principleRespectBody => 'Kimse acele ettirmez ya da yer değiştirmeni istemez.';

  @override
  String get onboardLocation => 'Konum izni verirsen yakındaki yerleri öneririz. Uygulama açıkken bir mekânın yakınında 10 dakikadan fazla kalırsan orası otomatik olarak “gidilen yer” diye kaydedilir. Kayıtları Günlüğüm\'den istediğin zaman silebilirsin.';

  @override
  String get start => 'Başla';

  @override
  String get roleTitle => 'Uygulamayı nasıl kullanacaksın?';

  @override
  String get roleCustomer => 'Misafir olarak başla';

  @override
  String get roleCustomerBody => 'Kayıt gerekmez. Puanlar ve ziyaretler sunucuda yalnızca anonim bir cihaz kimliğiyle saklanır; hepsini Günlüğüm\'den silebilirsin.';

  @override
  String get roleOwner => 'İşletme girişi ve kaydı';

  @override
  String get roleOwnerBody => 'İşletme tescil belgenle mekânını kaydet ve sponsorlu gösterim satın al.';

  @override
  String get ownerLoginTitle => 'İşletme girişi';

  @override
  String get ownerSignupTitle => 'İşletme kaydı';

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
  String get switchToLogin => 'Zaten hesabım var · Giriş yap';

  @override
  String get loginFailed => 'E-posta veya şifre hatalı';

  @override
  String get emailExists => 'Bu e-posta zaten kayıtlı';

  @override
  String authFailed(String error) {
    return 'Giriş yapılamadı: $error';
  }

  @override
  String get ownerTerms => 'Kaydolarak işletme bilgilerinin Kore Ulusal Vergi İdaresi\'nde sorgulanmasını kabul etmiş olursun.';

  @override
  String get ownerHomeTitle => 'İşletme';

  @override
  String get howItWorks => 'Mekânını kaydet (ücretsiz) → işletme belgen otomatik kontrol edilir → onaylanınca haritada “yalnız dostu sertifikalı” mekân olarak görünür.';

  @override
  String get myStores => 'Mekânlarım';

  @override
  String get noStores => 'Henüz kayıtlı mekân yok. İşletme tescil belgenin fotoğrafını yüklemen yeterli; birkaç dakikada haritada olur.';

  @override
  String get registerStore => 'Mekân kaydet';

  @override
  String get free => 'Ücretsiz';

  @override
  String get sponsorBuy => 'Sponsorlu gösterim al';

  @override
  String sponsoredUntil(String date) {
    return 'Sponsorlu: $date tarihine kadar';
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
  String get deleteAccountBody => 'E-posta, şifre, ad, telefon numarası, kayıt talepleri (işletme belgesi ve menü fotoğrafları dahil) ve reklam talepleri hemen silinir ve geri alınamaz. Onaylanıp haritaya eklenen mekânlar kalır ama bu hesapla bağlantıları kesilir. Ödeme kayıtları yasanın öngördüğü süre boyunca saklanır.';

  @override
  String get deleteAccountDone => 'Hesabın silindi.';

  @override
  String get deleteAccountFailed => 'Silinemedi. Lütfen biraz sonra tekrar dene.';

  @override
  String get privacyPolicy => 'Gizlilik Politikası';

  @override
  String get termsOfUse => 'Kullanım Koşulları';

  @override
  String get support => 'Destek';

  @override
  String get signOut => 'Çıkış yap';

  @override
  String get adInquiry => 'Kupon ve Instagram reklamı danışma';

  @override
  String loggedInAs(String email) {
    return '$email olarak giriş yapıldı';
  }

  @override
  String get payTitle => 'Sponsorlu gösterim';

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
    return 'Aylık $price';
  }

  @override
  String total(String amount) {
    return 'Toplam $amount';
  }

  @override
  String get payNow => 'Öde';

  @override
  String get payOpening => 'Ödeme sayfası tarayıcıda açıldı. Ödemeyi bitirince buraya dön.';

  @override
  String get payWaiting => 'Ödeme kontrol ediliyor…';

  @override
  String get payDone => 'Ödeme tamamlandı. Sponsorlu gösterimin başladı.';

  @override
  String payFailed(String reason) {
    return 'Ödeme başarısız: $reason';
  }

  @override
  String get payNeedStore => 'Önce bir mekân kaydedip onay alman gerekiyor.';

  @override
  String get payTestNote => 'Şu an test ödeme modu (gerçek ücret alınmaz).';

  @override
  String get priceOnRequest => 'Görüşmeyle';

  @override
  String get sponsorExplain => 'Sponsorlu mekânlar aramada ve “Sana özel” önerilerde önce çıkar ve her zaman “Sponsorlu” olarak işaretlenir. Misafir puanı sıralamasıyla karıştırılmaz.';

  @override
  String get searchHint => 'Mekân, menü, semt veya istasyon adı';

  @override
  String get placesHeader => 'Yerler';

  @override
  String get storesHeader => 'Mekânlar';

  @override
  String get noStoresYet => 'Henüz koşullara uyan mekân yok';

  @override
  String searchNothing(String q) {
    return '“$q” için sonuç yok';
  }

  @override
  String get filterHonbap => 'Yalnız yemek';

  @override
  String get filterHonsul => 'Yalnız içki';

  @override
  String get reset => 'Sıfırla';

  @override
  String get registerMyStore => 'Mekânımı kaydet';

  @override
  String get sponsored => 'Sponsorlu';

  @override
  String get visitedBefore => 'Gittiğin yer';

  @override
  String menuMatch(String menu) {
    return 'Menü: $menu';
  }

  @override
  String get mapNeedsKey => 'Naver Harita Client ID eklenince harita burada görünür.\n(--dart-define-from-file=config/dart_defines.json)';

  @override
  String get promise => 'Yalnız dostu taahhüt';

  @override
  String get soloMenu => 'Tek kişilik menü';

  @override
  String get approx => 'yakl. ';

  @override
  String get estimateNote => '“yakl.” yazan fiyatlar mekânın henüz onaylamadığı tahminlerdir. Gerçek fiyat farklı olabilir.';

  @override
  String get ourRatings => 'Misafir puanları';

  @override
  String get naverReviews => 'Naver yorumları';

  @override
  String get directions => 'Yol tarifi';

  @override
  String get didYouVisit => 'Gittin mi?';

  @override
  String get myRating => 'Puanım (değiştirmek için dokun)';

  @override
  String get markVisited => 'Gidildi olarak işaretle';

  @override
  String get markedVisited => 'Gidildi olarak işaretli (kaldırmak için dokun)';

  @override
  String get visitedSaved => 'Gidilen yer olarak kaydedildi';

  @override
  String get visitedRemoved => 'Kayıt silindi';

  @override
  String get reportButton => 'Yalnız gidilmiyor ya da kapanmış';

  @override
  String get reportWhat => 'Sorun neydi?';

  @override
  String reportDone(String reason, int n) {
    return 'Bildirim alındı ($reason, toplam $n). Kontrol edip güncelleyeceğiz.';
  }

  @override
  String get preCertCandidate => 'Henüz sertifikalı değil. “Yalnız yemek/içki” aramalarında çıktığı için aday olarak gösteriliyor. Yanlışsa aşağıdan bildir.';

  @override
  String get preCertFranchise => 'Henüz sertifikalı değil ama burada yalnız gelen misafir çok olur.';

  @override
  String get seat => 'Masa';

  @override
  String get seatPromise => 'İstediğin masaya oturabilirsin';

  @override
  String get meal => 'Servis';

  @override
  String get mealPromise => 'Tek porsiyon da eksiksiz gelir';

  @override
  String get sameForSolo => 'Tek kişilik sipariş de aynı gelir';

  @override
  String get service => 'Hizmet';

  @override
  String get servicePromise => 'Kimse seni sıkıştırmaz';

  @override
  String get headsUp => 'Önemli not: {note}';

  @override
  String get noRatingsYet => 'Henüz puan yok';

  @override
  String ratingLine(String avg, int n) {
    return '$avg puan · $n değerlendirme';
  }

  @override
  String howWasIt(String name) {
    return '$name nasıldı?';
  }

  @override
  String get tapOnce => 'Tek dokunuş yeter. İlk puana 100p.';

  @override
  String get later => 'Sonra';

  @override
  String get recTitle => 'Bugün nerede yalnız yemek istersin?';

  @override
  String get recSub => '3 km içinde her zamanki fiyat aralığını, mesafeyi, puanları ve gittiğin yerleri birlikte değerlendirdik.';

  @override
  String get surpriseButton => 'Ne yesem bilmiyorum';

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
  String get profileTitle => 'Sana benzeyenlerin gittiği yerleri de gör (isteğe bağlı)';

  @override
  String get similarTooltip => 'Bana benzeyenlerin önerileri';

  @override
  String soloMenuPrice(String price) {
    return 'tek kişilik menü yakl. $price';
  }

  @override
  String get myTitle => 'Yalnız yemek günlüğüm';

  @override
  String get points => 'Puanlar';

  @override
  String get ratings => 'Değerlendirme';

  @override
  String get visits => 'Gidilen';

  @override
  String get badge => 'Rozet';

  @override
  String get notYet => 'yok';

  @override
  String get pointsNote => 'Her mekânın ilk değerlendirmesine 100p; 5 · 20 · 50 değerlendirmede rozet ve bonus.';

  @override
  String get favorites => 'Müdavim haritam (👍 ve üstü)';

  @override
  String get favoritesEmpty => 'Henüz yok. Gittiğin bir mekâna 👍 verirsen burada birikir.';

  @override
  String get notAgain => 'Bir daha gitmem';

  @override
  String get visitsHeader => 'Gidilen yerler (GPS ile otomatik)';

  @override
  String get visitsNote => 'Uygulama açıkken en yakın mekân kaydedilir. Yanlışsa ✕ ile sil — sunucudan da silinir.';

  @override
  String get auto => 'otomatik';

  @override
  String get manual => 'elle';

  @override
  String get areYouOwner => 'İşletme sahibi misin?';

  @override
  String get ownerArea => 'İşletme sayfası';

  @override
  String get adRequest => 'Reklam talebi';

  @override
  String get registerTitle => 'Mekânımı kaydet';

  @override
  String get myRegistrations => 'Taleplerim';

  @override
  String get promise3 => '3 yalnız dostu taahhüt';

  @override
  String get promise3Body => '① Yalnız misafire her masa açık ② Tek porsiyon da eksiksiz (değişen bir şey varsa önceden söylenir) ③ Kimseyi sıkıştırmamak';

  @override
  String get storeName => 'Mekân adı';

  @override
  String get phoneOptional => 'Telefon (isteğe bağlı)';

  @override
  String get kind => 'Tür';

  @override
  String get cuisinesMulti => 'Mutfak (birden fazla seçilebilir)';

  @override
  String get drinksMulti => 'İçkiler (birden fazla seçilebilir)';

  @override
  String get seatQuestion => 'Masa — kalabalıkta yalnız misafirden masa paylaşmasını isteyebilir misiniz?';

  @override
  String get shareNoteHint => 'Ne zaman ve hangi masalar (ör. hafta içi öğle, 4 kişilik masalar)';

  @override
  String get soloNoteHint => 'Tek kişilik siparişte ne değişir (ör. 4 yan yemek → 3). Yoksa boş bırakın';

  @override
  String get bizDocRequired => 'İşletme tescil belgesi fotoğrafı (zorunlu)';

  @override
  String get bizDocNote => 'Fotoğraf sunucuya yüklenir; sunucu tescil numarasını, unvanı ve yetkiliyi otomatik okuyup Kore Ulusal Vergi İdaresi kayıtlarıyla karşılaştırdıktan sonra onaylar. Fotoğraf gizli saklanır, yalnızca bu kontrol için kullanılır ve hesabını silince o da silinir.';

  @override
  String get bizDocUpload => 'İşletme belgesini yükle';

  @override
  String get menuPhotosOptional => 'Menü fotoğrafları (isteğe bağlı, birden fazla)';

  @override
  String get menuPhotosNote => 'Yemek adlarını ve fiyatları okuyup “tek kişilik menü” ve önerilerde kullanırız.';

  @override
  String get submitRegister => 'Talep gönder';

  @override
  String get registering => 'Yükleniyor…';

  @override
  String get registerFree => 'Kayıt ücretsiz. Misafir değerlendirmeleri belli bir sayıya ulaşınca üyelik ücreti getirebiliriz; bunu önceden bildiririz.';

  @override
  String get needNameAndDoc => 'Mekân adı ve işletme belgesi fotoğrafı zorunlu';

  @override
  String get accepted => 'Alındı';

  @override
  String get acceptedBody => 'İşletme belgesi kontrol edilir ve mekân genellikle birkaç dakikada haritaya eklenir. Sonucu aşağıdaki “Taleplerim” bölümünde görebilirsin.';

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
  String get regPending => 'Kontrol ediliyor · genelde birkaç dakika sürer';

  @override
  String get adTitle => 'Reklam talebi';

  @override
  String get adWhich => 'Hangi reklamı istiyorsun?';

  @override
  String get adPlanTopLocal => 'Semt ortak sponsorlu gösterim';

  @override
  String get adPlanTopLocalDesc => 'Aynı semtteki 5–10 mekân “Ne yesem?” ve arama sonuçlarının en üstünde sırayla çıkar. En uygun fiyatlı.';

  @override
  String get adPlanTopSolo => 'Tekil sponsorlu gösterim';

  @override
  String get adPlanTopSoloDesc => 'Sadece senin mekânın, aramada ve “Sana özel” önerilerde en üstte, “Sponsorlu” etiketiyle.';

  @override
  String get adPlanCoupon => 'İndirim kuponu';

  @override
  String get adPlanCouponDesc => 'Mekân sayfana kupon eklenir, misafirler onu yorum puanlarıyla alır.';

  @override
  String get adPlanInsta => 'Instagram bölgesel reklam';

  @override
  String get adPlanInstaDesc => '“○○ semtinde yalnız yemek mekânları” gibi bölge hedefli reklamı senin için hazırlayıp yayınlarız.';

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
  String get adNote => 'Sponsorlu mekânlar “Sponsorlu” olarak işaretlenir; misafir puanları veya sertifika sıralamasıyla karıştırılmaz. Fiyatı görüşmede bildiririz.';

  @override
  String get adAccepted => 'Talep gönderildi';

  @override
  String get adAcceptedBody => 'Bir gün içinde seninle iletişime geçip fiyatı ve başlangıç tarihini belirleyeceğiz; ödemeyi de o zaman anlatacağız.';

  @override
  String get adNeedNameContact => 'Lütfen mekân adını ve iletişim bilgisini gir';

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
    return 'Partner marka · $kind';
  }

  @override
  String badgeOk(String kind) {
    return '$kind OK';
  }

  @override
  String badgeCandidate(String kind) {
    return '$kind adayı';
  }

  @override
  String get myLocation => 'Konumum';

  @override
  String get locationDenied => 'Konum izni kapalı olduğu için bulunduğun yeri kullanamıyoruz. Ayarlar\'dan izin ver.';

  @override
  String get locationOff => 'Konum servisleri kapalı. Ayarlar\'dan aç.';

  @override
  String get locationFailed => 'Konumun bulunamadı. Biraz sonra tekrar dokun.';

  @override
  String get openSettings => 'Ayarları aç';

  @override
  String get findNearby => 'Yakındaki yerleri bul';

  @override
  String get noStoresHint => 'Haritayı kaydırmayı veya filtreleri azaltmayı dene.';

  @override
  String get deleteMyData => 'Tüm kayıtlarımı sil';

  @override
  String get deleteMyDataBody => 'Puanların, ziyaretlerin, puan bakiyen, cinsiyetin ve yaş grubun sunucudan tamamen silinir ve geri alınamaz.';

  @override
  String get deleteMyDataDone => 'Tüm kayıtların silindi.';

  @override
  String get loadFailed => 'Yüklenemedi. Bağlantını kontrol et.';

  @override
  String get ownerSignIn => 'İşletme girişi ve kaydı';

  @override
  String get ownerGate => 'Mekânını kaydetmek ve yönetmek için giriş yap. Kayıt ücretsiz.';

  @override
  String get agreeTerms => 'Kullanım Koşulları\'nı ve Gizlilik Politikası\'nı kabul ediyorum';

  @override
  String get needAgree => 'Lütfen Koşulları ve Gizlilik Politikası\'nı kabul et.';

  @override
  String get soloMainLegend => '👍 = tek kişi için iyi bir ana yemek';

  @override
  String get noRatingsHint => 'Henüz puan yok. Gittiysen ilk puanı sen ver.';

  @override
  String get navDefault => 'Haritalar';

  @override
  String get tooMany => 'Çok fazla istek var. Lütfen biraz sonra tekrar dene.';

  @override
  String get tierCertified => 'Sertifikalı';

  @override
  String get tierPartner => 'Partner marka';

  @override
  String get tierFranchise => 'Yalnıza uygun';

  @override
  String get tierCandidate => 'Aday';

  @override
  String get kindHonbap => 'Yalnız yemek';

  @override
  String get kindHonsul => 'Yalnız içki';

  @override
  String get kindBoth => 'Yemek ve içki';

  @override
  String get cuisineKorean => 'Kore';

  @override
  String get cuisineChinese => 'Çin';

  @override
  String get cuisineJapanese => 'Japon';

  @override
  String get cuisineWestern => 'Batı';

  @override
  String get cuisineSnack => 'Sokak lezzetleri';

  @override
  String get cuisineMeat => 'Izgara ve mangal';

  @override
  String get cuisineChicken => 'Tavuk';

  @override
  String get cuisineBurgerPizza => 'Burger ve pizza';

  @override
  String get cuisineAsian => 'Asya';

  @override
  String get cuisineCafe => 'Kafe ve tatlı';

  @override
  String get cuisineBar => 'Bar';

  @override
  String get drinkSoju => 'Soju';

  @override
  String get drinkBeer => 'Bira';

  @override
  String get drinkMakgeolli => 'Makgeolli';

  @override
  String get drinkWine => 'Şarap';

  @override
  String get drinkWhisky => 'Viski';

  @override
  String get drinkSake => 'Sake';

  @override
  String get drinkCocktail => 'Kokteyl';

  @override
  String get reportNoSolo => 'Yalnıza uygun değil';

  @override
  String get reportClosed => 'Kapanmış';

  @override
  String get reportMoved => 'Taşınmış';

  @override
  String get reportOther => 'Diğer';

  @override
  String get shareNever => 'Masa paylaşımı istenmez';

  @override
  String get shareBusyHours => 'Yoğun saatlerde masa paylaşımı istenebilir';

  @override
  String get shareSometimes => 'Masa paylaşımı istenebilir';

  @override
  String get rateTwoDown => 'Bir daha gitmem';

  @override
  String get rateOneDown => 'Açsam ve başka seçenek yoksa giderim';

  @override
  String get rateOneUp => 'Müdavimi olurum';

  @override
  String get rateTwoUp => 'Arkadaşımı getiririm. Böyle yerler yaşamalı';

  @override
  String get rateTwoDownShort => 'Gitmem';

  @override
  String get rateOneDownShort => 'Başka yoksa';

  @override
  String get rateOneUpShort => 'Müdavim olurum';

  @override
  String get rateTwoUpShort => 'Arkadaş getiririm';

  @override
  String get genderF => 'Kadın';

  @override
  String get genderM => 'Erkek';

  @override
  String get age10s => '10\'lar';

  @override
  String get age20s => '20\'ler';

  @override
  String get age30s => '30\'lar';

  @override
  String get age40s => '40\'lar';

  @override
  String get age50s => '50\'ler';

  @override
  String get age60s => '60+';
}
