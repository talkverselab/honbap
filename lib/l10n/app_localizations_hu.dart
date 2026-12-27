// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hungarian (`hu`).
class AppLocalizationsHu extends AppLocalizations {
  AppLocalizationsHu([String locale = 'hu']) : super(locale);

  @override
  String get appTitle => 'Honbap: Table for One';

  @override
  String get appShortName => 'Honbap';

  @override
  String get tabFind => 'Keresés';

  @override
  String get tabRecommend => 'Önnek';

  @override
  String get tabMy => 'Naplóm';

  @override
  String get tabOwner => 'Tulajdonos';

  @override
  String get language => 'Nyelv';

  @override
  String get langSystem => 'Rendszer';

  @override
  String get langKo => '한국어';

  @override
  String get langEn => 'English';

  @override
  String get cancel => 'Mégse';

  @override
  String get confirm => 'OK';

  @override
  String get close => 'Bezárás';

  @override
  String get retry => 'Újra';

  @override
  String get onboardTitle =>
      'Csak olyan helyek, ahol egyedül is szívesen látják';

  @override
  String get onboardSub =>
      'A minősített helyek megígérték ezt a három dolgot. A többi hely jelölt, amely jónak tűnik egyedül étkezéshez.';

  @override
  String get principleSeatTitle => 'Bármelyik asztal';

  @override
  String get principleSeatBody =>
      'Egyedül is leülhet egy szabad 2 vagy 4 fős asztalhoz. Azok a helyek, ahol asztalmegosztást kérhetnek, ezt előre jelzik.';

  @override
  String get principleMealTitle => 'Rendes egyszemélyes adag';

  @override
  String get principleMealBody =>
      'Az egyszemélyes adag is szívesen látott. Azok a helyek, ahol ilyenkor kevesebb köret jár, ezt előre jelzik.';

  @override
  String get principleRespectTitle => 'Semmi nyomás';

  @override
  String get principleRespectBody =>
      'Senki nem siettet, és nem kéri, hogy üljön át.';

  @override
  String get onboardLocation =>
      'Engedélyezze a helymeghatározást a közeli ajánlatokhoz. Amíg az app nyitva van, ha 10+ percet tölt egy hely közelében, azt „meglátogatott”-ként menti – bármelyik látogatást törölheti a Naplómban.';

  @override
  String get start => 'Kezdés';

  @override
  String get roleTitle => 'Hogyan használja az appot?';

  @override
  String get roleCustomer => 'Vendég vagyok';

  @override
  String get roleCustomerBody =>
      'Nincs regisztráció. Az értékeléseket és látogatásokat a szerverünkön tároljuk egy névtelen eszközazonosítóval, és mindet törölheti a Naplómban.';

  @override
  String get roleOwner => 'Belépés tulajdonosoknak';

  @override
  String get roleOwnerBody =>
      'Regisztrálja helyét a vállalkozási igazolással, és kezelje étlapját és QR-kódjait.';

  @override
  String get ownerLoginTitle => 'Belépés tulajdonosoknak';

  @override
  String get ownerSignupTitle => 'Regisztráció tulajdonosoknak';

  @override
  String get email => 'E-mail';

  @override
  String get password => 'Jelszó';

  @override
  String get passwordHint => 'Legalább 8 karakter';

  @override
  String get ownerName => 'Név vagy a hely neve';

  @override
  String get phone => 'Telefon';

  @override
  String get signIn => 'Belépés';

  @override
  String get signUp => 'Regisztráció';

  @override
  String get switchToSignup => 'Még nincs fiókja · Regisztráció';

  @override
  String get switchToLogin => 'Már van fiókja · Belépés';

  @override
  String get loginFailed => 'Hibás e-mail vagy jelszó';

  @override
  String get emailExists => 'Ez az e-mail már regisztrálva van';

  @override
  String authFailed(String error) {
    return 'Nem sikerült belépni: $error';
  }

  @override
  String get ownerTerms =>
      'A regisztrációval hozzájárul, hogy vállalkozása adatait a koreai adóhatóságnál (NTS) ellenőrizzük.';

  @override
  String get ownerHomeTitle => 'Tulajdonos';

  @override
  String get howItWorks =>
      'Regisztrálja helyét (ingyenes) → a vállalkozási igazolást automatikusan ellenőrizzük → jóváhagyás után „egyedül is jó – minősített” helyként megjelenik a térképen.';

  @override
  String get myStores => 'Helyeim';

  @override
  String get noStores =>
      'Még nincs hely. Töltsön fel egy fotót a vállalkozási igazolásról, és néhány percen belül megjelenik.';

  @override
  String get registerStore => 'Hely regisztrálása';

  @override
  String get free => 'Ingyenes';

  @override
  String get sponsorBuy => 'Szponzorált hely vásárlása';

  @override
  String sponsoredUntil(String date) {
    return 'Szponzorált eddig: $date';
  }

  @override
  String get notSponsored => 'Nem szponzorált';

  @override
  String get registrationsHeader => 'Regisztrációs kérelmek';

  @override
  String get ordersHeader => 'Fizetések';

  @override
  String get orderPaid => 'Fizetve';

  @override
  String get orderPending => 'Függőben';

  @override
  String get orderFailed => 'Sikertelen';

  @override
  String get deleteAccount => 'Fiók törlése';

  @override
  String get deleteAccountBody =>
      'E-mail-címét, jelszavát, nevét, telefonszámát, regisztrációs kérelmeit (a vállalkozási igazolással és étlapfotókkal együtt) és hirdetési kérelmeit azonnal töröljük, ezek nem állíthatók vissza. A jóváhagyott helyek a térképen maradnak, de már nem kapcsolódnak ehhez a fiókhoz. A fizetési adatokat a törvényben előírt ideig megőrizzük.';

  @override
  String get deleteAccountDone => 'A fiókját töröltük.';

  @override
  String get deleteAccountFailed =>
      'Nem sikerült törölni a fiókot. Kérjük, próbálja újra kicsit később.';

  @override
  String get privacyPolicy => 'Adatvédelem';

  @override
  String get termsOfUse => 'Feltételek';

  @override
  String get support => 'Támogatás';

  @override
  String get signOut => 'Kilépés';

  @override
  String get adInquiry => 'Kupon- és Instagram-hirdetés érdeklődés';

  @override
  String loggedInAs(String email) {
    return 'Belépve mint $email';
  }

  @override
  String get payTitle => 'Szponzorált hely';

  @override
  String get chooseStore => 'Melyik hely?';

  @override
  String get chooseProduct => 'Termék';

  @override
  String get duration => 'Időtartam';

  @override
  String monthsN(int n) {
    return '$n hó';
  }

  @override
  String perMonth(String price) {
    return '$price/hó';
  }

  @override
  String total(String amount) {
    return 'Összesen $amount';
  }

  @override
  String get payNow => 'Fizetés';

  @override
  String get payOpening =>
      'A fizetési oldal megnyílt a böngészőben. Ha végzett, térjen vissza ide.';

  @override
  String get payWaiting => 'Várakozás a fizetésre…';

  @override
  String get payDone => 'Fizetve. A szponzorált hely aktív.';

  @override
  String payFailed(String reason) {
    return 'Sikertelen fizetés: $reason';
  }

  @override
  String get payNeedStore =>
      'Előbb regisztráljon egy helyet, és várja meg a jóváhagyást.';

  @override
  String get payTestNote => 'Tesztfizetés – valódi terhelés nincs.';

  @override
  String get priceOnRequest => 'Egyedi ár';

  @override
  String get sponsorExplain =>
      'A szponzorált helyek elsőként jelennek meg a keresésben és az „Önnek” ajánlatok között, mindig „Szponzorált” jelöléssel. A vendégek értékeléseit ez sosem befolyásolja.';

  @override
  String get searchHint => 'Hely, étel, környék vagy állomás';

  @override
  String get placesHeader => 'Helyszínek';

  @override
  String get storesHeader => 'Helyek';

  @override
  String get noStoresYet => 'Még nincs találat';

  @override
  String searchNothing(String q) {
    return 'Nincs találat erre: „$q”';
  }

  @override
  String get filterHonbap => 'Egyedül enni';

  @override
  String get filterHonsul => 'Egyedül inni';

  @override
  String get reset => 'Törlés';

  @override
  String get registerMyStore => 'Helyem regisztrálása';

  @override
  String get sponsored => 'Szponzorált';

  @override
  String get visitedBefore => 'Már járt itt';

  @override
  String menuMatch(String menu) {
    return 'Étel: $menu';
  }

  @override
  String get mapNeedsKey =>
      'Adja meg a Naver Map Client ID-t, hogy itt lássa a térképet.\n(--dart-define-from-file=config/dart_defines.json)';

  @override
  String get promise => 'Egyedül is jó ígéret';

  @override
  String get soloMenu => 'Egyszemélyes étel';

  @override
  String get approx => 'kb. ';

  @override
  String get estimateNote =>
      'A „kb.” jelölésű árak becslések, a hely még nem erősítette meg őket. A valódi árak eltérhetnek.';

  @override
  String get ourRatings => 'Vendégértékelések';

  @override
  String get naverReviews => 'Naver-vélemények';

  @override
  String get directions => 'Útvonal';

  @override
  String get didYouVisit => 'Járt már itt?';

  @override
  String get myRating => 'Értékelésem (koppintson a módosításhoz)';

  @override
  String get markVisited => 'Megjelölés meglátogatottként';

  @override
  String get markedVisited => 'Meglátogatott (koppintson az eltávolításhoz)';

  @override
  String get visitedSaved => 'Mentve meglátogatottként';

  @override
  String get visitedRemoved => 'Látogatás eltávolítva';

  @override
  String get reportButton => 'Nem jó egyedül, vagy bezárt';

  @override
  String get reportWhat => 'Mi volt a gond?';

  @override
  String reportDone(String reason, int n) {
    return 'Bejelentve ($reason, eddig $n). Ellenőrizzük és frissítjük.';
  }

  @override
  String get preCertCandidate =>
      'Még nem minősített. Jelöltként mutatjuk, mert sokan „egyedül enni” keresésre találják meg. Ha ez nem igaz, jelezze lent.';

  @override
  String get preCertFranchise =>
      'Még nem minősített, de itt gyakran esznek egyedül.';

  @override
  String get seat => 'Ülőhely';

  @override
  String get seatPromise => 'Üljön, ahová szeretne';

  @override
  String get meal => 'Étel';

  @override
  String get mealPromise => 'Rendes egyszemélyes adag';

  @override
  String get sameForSolo => 'Az egyszemélyes rendelést ugyanúgy szolgálják fel';

  @override
  String get service => 'Kiszolgálás';

  @override
  String get servicePromise => 'Semmi nyomás';

  @override
  String headsUp(Object note) {
    return 'Jó tudni: $note';
  }

  @override
  String get noRatingsYet => 'Még nincs értékelés';

  @override
  String ratingLine(String avg, int n) {
    return '$avg · $n értékelés';
  }

  @override
  String howWasIt(String name) {
    return 'Milyen volt: $name?';
  }

  @override
  String get tapOnce => 'Csak egy koppintás. Az első értékelés 100p-t ér.';

  @override
  String get later => 'Később';

  @override
  String get recTitle => 'Hol eszik ma egyedül?';

  @override
  String get recSub =>
      '3 km-en belül figyelembe vesszük a szokásos árkategóriáját, a távolságot, az értékeléseket és azokat a helyeket, ahol már járt.';

  @override
  String get surpriseButton => 'Lepjen meg';

  @override
  String get byScore => 'Pontszám szerint';

  @override
  String get all => 'Mind';

  @override
  String recError(String error) {
    return 'Nem sikerült betölteni az ajánlatokat: $error';
  }

  @override
  String get recEmpty => 'A közelben még nincs regisztrált hely';

  @override
  String get profileTitle =>
      'Nézze meg, hová járnak a magához hasonlók (nem kötelező)';

  @override
  String get similarTooltip => 'Ajánlatok a hozzám hasonlóktól';

  @override
  String soloMenuPrice(String price) {
    return 'egyszemélyes étel kb. $price';
  }

  @override
  String get myTitle => 'Egyedül-naplóm';

  @override
  String get points => 'Pontok';

  @override
  String get ratings => 'Értékelések';

  @override
  String get visits => 'Meglátogatott';

  @override
  String get badge => 'Jelvény';

  @override
  String get notYet => 'nincs';

  @override
  String get pointsNote =>
      '100p minden hely első értékeléséért, jelvények és bónuszok 5 · 20 · 50 értékelésnél.';

  @override
  String get favorites => 'Törzshelyeim (👍 és felette)';

  @override
  String get favoritesEmpty =>
      'Még semmi. Adjon 👍-ot egy meglátogatott helynek, és itt megjelenik.';

  @override
  String get notAgain => 'Soha többé';

  @override
  String get visitsHeader => 'Meglátogatott (automatikusan GPS-szel)';

  @override
  String get visitsNote =>
      'Nyitott app mellett, a legközelebbi hellyel mentjük. Rossz hely? Koppintson a ✕-re – a szerverről is töröljük.';

  @override
  String get auto => 'automatikus';

  @override
  String get manual => 'kézi';

  @override
  String get areYouOwner => 'Ön egy hely tulajdonosa?';

  @override
  String get ownerArea => 'Tulajdonosi oldal';

  @override
  String get adRequest => 'Hirdetés kérése';

  @override
  String get registerTitle => 'Helyem regisztrálása';

  @override
  String get myRegistrations => 'Kérelmeim';

  @override
  String get promise3 => 'A három egyedül is jó ígéret';

  @override
  String get promise3Body =>
      '① Egyedül érkezőket bármelyik asztalnál szívesen látunk ② Rendes egyszemélyes adag (az eltéréseket előre jelezzük) ③ Semmi nyomás';

  @override
  String get storeName => 'A hely neve';

  @override
  String get phoneOptional => 'Telefon (nem kötelező)';

  @override
  String get kind => 'Típus';

  @override
  String get cuisinesMulti => 'Konyha (több is választható)';

  @override
  String get drinksMulti => 'Italok (több is választható)';

  @override
  String get seatQuestion =>
      'Ülőhelyek – előfordulhat, hogy forgalmas időben asztalmegosztást kér az egyedül érkezőktől?';

  @override
  String get shareNoteHint =>
      'Mikor és melyik asztaloknál (pl. hétköznapi ebéd, 4 fős asztalok)';

  @override
  String get soloNoteHint =>
      'Mi változik egyszemélyes rendelésnél (pl. 4 köret → 3). Hagyja üresen, ha semmi';

  @override
  String get bizDocRequired => 'Fotó a vállalkozási igazolásról (kötelező)';

  @override
  String get bizDocNote =>
      'A fotót feltöltjük, szerverünk automatikusan kiolvassa (nyilvántartási szám, név, tulajdonos), majd összeveti a koreai adóhatóság (NTS) adataival. Nem nyilvánosan tároljuk, csak ehhez az ellenőrzéshez használjuk, és a fiók törlésekor töröljük.';

  @override
  String get bizDocUpload => 'Vállalkozási igazolás feltöltése';

  @override
  String get menuPhotosOptional => 'Étlapfotók (nem kötelező, több is lehet)';

  @override
  String get menuPhotosNote =>
      'Kiolvassuk az ételneveket és árakat az „Egyszemélyes étel” és az ajánlatok számára.';

  @override
  String get submitRegister => 'Beküldés';

  @override
  String get registering => 'Feltöltés…';

  @override
  String get registerFree =>
      'A regisztráció ingyenes. Ha egy hely bizonyos számú értékelést összegyűjt, díjat vezethetünk be – erről előre értesítjük.';

  @override
  String get needNameAndDoc =>
      'A hely neve és a vállalkozási igazolás fotója kötelező';

  @override
  String get accepted => 'Beérkezett';

  @override
  String get acceptedBody =>
      'Ellenőrizzük a vállalkozási igazolást, a hely általában néhány percen belül megjelenik. Az eredményt lent, a „Kérelmeim” részben látja.';

  @override
  String registerFailed(String error) {
    return 'Nem sikerült beküldeni: $error';
  }

  @override
  String get takePhoto => 'Fotó készítése';

  @override
  String get fromGallery => 'Választás a galériából';

  @override
  String get regApproved => 'Jóváhagyva · a térképen';

  @override
  String regRejected(String reason) {
    return 'Elutasítva · $reason';
  }

  @override
  String get regError => 'Ellenőrzés alatt (hiba után újrapróbálás)';

  @override
  String get regPending => 'Ellenőrzés alatt · általában pár perc';

  @override
  String get adTitle => 'Hirdetés kérése';

  @override
  String get adWhich => 'Milyen hirdetést szeretne?';

  @override
  String get adPlanTopLocal => 'Környékbeli szponzorált hely';

  @override
  String get adPlanTopLocalDesc =>
      '5–10 közeli hely váltakozva jelenik meg a „Mit egyek?” és a keresés tetején. A legolcsóbb.';

  @override
  String get adPlanTopSolo => 'Kizárólagos szponzorált hely';

  @override
  String get adPlanTopSoloDesc =>
      'Csak az Ön helye a keresés és az „Önnek” ajánlatok tetején, „Szponzorált” jelöléssel.';

  @override
  String get adPlanCoupon => 'Kedvezménykupon';

  @override
  String get adPlanCouponDesc =>
      'Kupon a hely oldalán, amelyet a vendégek értékelési pontokért válthatnak be.';

  @override
  String get adPlanInsta => 'Helyi Instagram-hirdetés';

  @override
  String get adPlanInstaDesc =>
      'Elkészítünk és futtatunk Önnek egy helyre célzott Instagram-kampányt.';

  @override
  String get period => 'Időszak';

  @override
  String get contact => 'Elérhetőség (telefon vagy e-mail)';

  @override
  String get noteOptional => 'Megjegyzés (nem kötelező)';

  @override
  String get submit => 'Beküldés';

  @override
  String get sending => 'Küldés…';

  @override
  String get adNote =>
      'A szponzorált helyek „Szponzorált” jelölést kapnak, és sosem keverednek a vendégértékelésekkel vagy a minősítési sorrenddel. Az árat telefonon közöljük.';

  @override
  String get adAccepted => 'Kérelem elküldve';

  @override
  String get adAcceptedBody =>
      'Egy napon belül jelentkezünk, hogy egyeztessük az árat és a kezdés dátumát, és akkor elmagyarázzuk a fizetést.';

  @override
  String get adNeedNameContact => 'Adja meg a hely nevét és egy elérhetőséget';

  @override
  String adFailed(String error) {
    return 'Nem sikerült elküldeni: $error';
  }

  @override
  String badgeCertified(String kind) {
    return '$kind – minősített';
  }

  @override
  String badgePartner(String kind) {
    return 'Partnermárka · $kind';
  }

  @override
  String badgeOk(String kind) {
    return 'Egyedül is jó';
  }

  @override
  String badgeCandidate(String kind) {
    return 'Nem ellenőrzött';
  }

  @override
  String get myLocation => 'Saját helyzet';

  @override
  String get locationDenied =>
      'A helymeghatározási engedély ki van kapcsolva, így nem találjuk Önt. Engedélyezze a Beállításokban.';

  @override
  String get locationOff =>
      'A helymeghatározás ki van kapcsolva. Kapcsolja be a Beállításokban.';

  @override
  String get locationFailed =>
      'Nem sikerült meghatározni a helyzetét. Próbálja újra kicsit később.';

  @override
  String get openSettings => 'Beállítások megnyitása';

  @override
  String get findNearby => 'Közeli helyek keresése';

  @override
  String get noStoresHint =>
      'Mozgassa a térképet, vagy használjon kevesebb szűrőt.';

  @override
  String get deleteMyData => 'Minden adatom törlése';

  @override
  String get deleteMyDataBody =>
      'Értékeléseit, látogatásait, pontjait, nemét és korcsoportját töröljük a szerverünkről, ezek nem állíthatók vissza.';

  @override
  String get deleteMyDataDone => 'Minden adatát töröltük.';

  @override
  String get loadFailed => 'Nem sikerült betölteni. Ellenőrizze a kapcsolatot.';

  @override
  String get ownerSignIn => 'Belépés tulajdonosoknak';

  @override
  String get ownerGate =>
      'Lépjen be a helye regisztrálásához és kezeléséhez. A regisztráció ingyenes.';

  @override
  String get agreeTerms =>
      'Elfogadom a Felhasználási feltételeket és az Adatvédelmi szabályzatot';

  @override
  String get needAgree =>
      'Kérjük, fogadja el a Feltételeket és az Adatvédelmi szabályzatot.';

  @override
  String get soloMainLegend => '👍 = jó főétel egy személynek';

  @override
  String get noRatingsHint =>
      'Még nincs értékelés. Ha járt már itt, adja le az elsőt.';

  @override
  String get navDefault => 'Térkép';

  @override
  String get tooMany => 'Túl sok kérés. Kérjük, próbálja újra később.';

  @override
  String get reachWalk => 'Gyalog';

  @override
  String reachCar(int n) {
    return 'Autóval $n perc';
  }

  @override
  String get reachCarHour => 'Autóval 1 óra';

  @override
  String etaCar(int n) {
    return '~$n perc autóval';
  }

  @override
  String etaWalk(int n) {
    return '~$n perc gyalog';
  }

  @override
  String get navTransit => 'Tömegközlekedés és gyalog';

  @override
  String get navCar => 'Autó (navigáció)';

  @override
  String get partnerRequest => 'Partnerség kérése';

  @override
  String get partnerTitle => 'Partnerségi kérelem';

  @override
  String get partnerIntro =>
      'Azok a helyek, amelyek vállalják a három alapelvet, „egyedül is jó – minősített” jelölést és ajtómatricát kapnak. Ez most ingyenes. Csak a vállalkozási igazolás fotója kell. Ebből olvassuk ki a hely nevét és címét.';

  @override
  String get partnerP1 =>
      'Ülőhelyek – az egyedül érkezők bármelyik szabad helyre leülhetnek. Ha asztalmegosztást kérhetünk, azt előre jelezzük.';

  @override
  String get partnerP2 =>
      'Adagok – egyszemélyes rendelést is felveszünk. Az eltéréseket az étlapon és az appban jelezzük.';

  @override
  String get partnerP3 =>
      'Kiszolgálás – semmi nyomás, semmi siettetés, ugyanaz a fogadtatás.';

  @override
  String get partnerPhone => 'Telefon';

  @override
  String get partnerContact => 'Kapcsolattartó neve';

  @override
  String get partnerNote => 'Megjegyzés (nem kötelező)';

  @override
  String get partnerSubmit => 'Kérelem küldése';

  @override
  String get partnerNeedAgree => 'Kérjük, fogadja el mindhárom alapelvet.';

  @override
  String partnerDone(String no) {
    return 'Kérelem száma: $no\nCsapatunk átnézi és jóváhagyja. Kapcsolatfelvételkor kérjük, adja meg ezt a számot.';
  }

  @override
  String get partnersHeader => 'Partnerségi kérelmek';

  @override
  String get partnerPending => 'Elbírálás alatt';

  @override
  String get partnerApproved => 'Jóváhagyva';

  @override
  String partnerRejected(String reason) {
    return 'Felfüggesztve: $reason';
  }

  @override
  String get partnerFailed =>
      'Nem sikerült elküldeni a kérelmet. Kérjük, próbálja újra kicsit később.';

  @override
  String get partnerBizDoc => 'Vállalkozási igazolás';

  @override
  String get partnerBizHint =>
      'Szemből fotózza, hogy a szöveg jól olvasható legyen.';

  @override
  String get partnerNeedDoc =>
      'Kérjük, adja meg az igazolás fotóját és egy telefonszámot.';

  @override
  String get qrLink => 'QR-matricák összekapcsolása';

  @override
  String get qrIntro =>
      'Ragassza fel, majd olvassa be itt, hogy ehhez a helyhez kapcsolja. Asztalmatricánál előbb válassza ki a számot; minden beolvasás után eggyel nő.';

  @override
  String get qrDoor => 'Ajtó';

  @override
  String get qrTable => 'Asztal';

  @override
  String get qrCodeHint => '6 karakteres matricakód (ha a kamera nem működik)';

  @override
  String get qrLinkManual => 'Összekapcsolás kóddal';

  @override
  String get qrNone => 'Még nincs összekapcsolt matrica.';

  @override
  String get qrFail =>
      'Nem sikerült összekapcsolni. Ellenőrizze a matricakódot.';

  @override
  String qrLinked(String where, String code) {
    return 'Összekapcsolva: $where ($code)';
  }

  @override
  String qrTableN(String n) {
    return '$n. asztal';
  }

  @override
  String qrScans(String n, String m) {
    return '$n beolvasás · $m az elmúlt 30 napban';
  }

  @override
  String get travelerMode => 'Utazó mód';

  @override
  String get travelerHint =>
      'Először a helyi specialitások, aztán a gasztroblogokon leggyakrabban bemutatott koreai ételek.';

  @override
  String get googleReviews => 'Google Térkép-vélemények';

  @override
  String get countryLabel => 'Honnan érkezett? (nem kötelező)';

  @override
  String get ratingsByCountry => 'Értékelések nemzetiség szerint';

  @override
  String dishFind(String name) {
    return 'Helyek, ahol van $name';
  }

  @override
  String get dishKnownFor => 'Erről ismert';

  @override
  String get dishKoreanName => 'Koreai név';

  @override
  String get dishGuess =>
      'A hely neve és kategóriája alapján becsültük, így a valódi étlap eltérhet.';

  @override
  String get partnerStoreName => 'Étterem neve';

  @override
  String get partnerBizLater =>
      'A vállalkozói igazolvány most nem kötelező. Később is feltöltheted.';

  @override
  String get partnerNeedName =>
      'Add meg az étterem nevét és egy telefonszámot.';

  @override
  String get partnerAddBiz => 'Vállalkozói igazolvány feltöltése';

  @override
  String get partnerAddMenu => 'Étlapfotók feltöltése';

  @override
  String get partnerAttached => 'Feltöltve.';

  @override
  String get closedNow => 'Most zárva';

  @override
  String get openOnly => 'Csak a nyitva lévők';

  @override
  String showClosed(int n) {
    return '$n zárt hely is látszódjon';
  }

  @override
  String continueWith(String name) {
    return 'Folytatás: $name';
  }

  @override
  String get orEmail => 'vagy e-mail';

  @override
  String get socialAgree =>
      'A folytatással elfogadod a Felhasználási feltételeket és az Adatvédelmi irányelveket.';

  @override
  String get loginCancelled => 'A bejelentkezés megszakadt.';

  @override
  String get viewAsGuest => 'Vendégnézet megtekintése';

  @override
  String get ownerAlsoGuest =>
      'A tulajdonosi fiókod vendégfiókként is működik: böngészd a Keresés, Ajánlók és Naplóm fület vendégként.';

  @override
  String get menuManage => 'Étlap és fordítás';

  @override
  String get menuIntro =>
      'Adja meg ételeit és azok árát. Minden nevet megkeresünk az ételszótárunkban, és 30 nyelven mutatjuk meg a vendégeknek.';

  @override
  String get menuAdd => 'Tétel hozzáadása';

  @override
  String get menuEdit => 'Tétel szerkesztése';

  @override
  String get menuName => 'Név (koreaiul)';

  @override
  String get menuPrice => 'Ár (von)';

  @override
  String get menuEnName => 'Angol név (nem kötelező)';

  @override
  String get menuEnHint => 'Töltse ki, ha a fordítás hibás vagy hiányzik.';

  @override
  String get menuSolo => 'Egy főre is jó';

  @override
  String get menuSide => 'Köret vagy ital';

  @override
  String get menuSave => 'Mentés és fordítás';

  @override
  String get menuSaved => 'Mentve.';

  @override
  String get menuUnsaved => 'Vannak még nem mentett módosításai.';

  @override
  String get menuEmpty => 'Még nincs tétel. Adja hozzá az első ételt.';

  @override
  String get menuPreviewLang => 'Előnézet nyelve';

  @override
  String get menuHowDict => 'Szótár';

  @override
  String get menuHowPart => 'Ellenőrizze';

  @override
  String get menuHowOwner => 'Saját szöveg';

  @override
  String get menuHowRoman => 'Csak hangzás';

  @override
  String get menuHowHelp =>
      'Az „Ellenőrizze” vagy „Csak hangzás” jelölésű tételeket nem találtuk meg pontosan a szótárban. Koppintson a tételre, és adjon meg angol nevet.';

  @override
  String get menuOpenGuest => 'Vendégétlap';

  @override
  String get menuOpenPrint => 'Étlap nyomtatása (PDF)';

  @override
  String get menuNeedQr =>
      'Előbb készítsen QR-t – az étlap annak a linkjéről nyílik meg.';

  @override
  String get menuBadInput => 'Adjon meg egy nevet és egy árat.';

  @override
  String menuSaveFail(String reason) {
    return 'Nem sikerült menteni. $reason';
  }

  @override
  String get menuDelete => 'Törlés';

  @override
  String get menuDone => 'Kész';

  @override
  String get qrMake => 'QR készítése';

  @override
  String get qrMakeIntro =>
      'Készítsen QR-t az ajtóra vagy minden asztalra, és nyomtassa ki saját maga. A vendégek beolvassák, és a saját nyelvükön olvassák az étlapot.';

  @override
  String qrMakeButton(String where) {
    return 'QR készítése ide: $where';
  }

  @override
  String get qrMadeNone => 'Még nincs QR.';

  @override
  String get qrOpenImage => 'QR-kép megnyitása';

  @override
  String get qrCopy => 'Link másolása';

  @override
  String get qrCopied => 'Másolva.';

  @override
  String get qrMakeFail => 'Nem sikerült QR-t készíteni. Próbálja újra.';
}
