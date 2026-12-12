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
  String get tabRecommend => 'Neked';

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
  String get onboardTitle => 'Csak olyan helyek, ahová egyedül is jó menni';

  @override
  String get onboardSub => 'A tanúsított helyek ezt a három dolgot vállalták. A többi hely jelölt, amely egyedül érkezőknek is jónak tűnik.';

  @override
  String get principleSeatTitle => 'Bármelyik asztal';

  @override
  String get principleSeatBody => 'Egyedül is leülhetsz egy 2 vagy 4 fős asztalhoz, ha szabad. Azok a helyek, ahol asztalmegosztást kérhetnek, ezt előre jelzik.';

  @override
  String get principleMealTitle => 'Rendes egyszemélyes adag';

  @override
  String get principleMealBody => 'Egy főre is lehet rendelni. Azok a helyek, ahol ilyenkor kevesebb köret jár, ezt előre jelzik.';

  @override
  String get principleRespectTitle => 'Nyugodtan';

  @override
  String get principleRespectBody => 'Senki nem sürget, és nem kér, hogy ülj át.';

  @override
  String get onboardLocation => 'Ha engedélyezed a helyadatokat, közeli helyeket ajánlunk. Amíg az app nyitva van, ha 10 percnél tovább egy hely közelében maradsz, automatikusan „meglátogatott” helyként rögzítjük. A naplódban bármikor törölheted.';

  @override
  String get start => 'Kezdés';

  @override
  String get roleTitle => 'Hogyan használod az appot?';

  @override
  String get roleCustomer => 'Vendégként kezdem';

  @override
  String get roleCustomerBody => 'Regisztráció nélkül. Az értékelések és látogatások csak egy névtelen eszközazonosítóval kerülnek a szerverünkre, és a naplódban mindet törölheted.';

  @override
  String get roleOwner => 'Tulajdonosi belépés / regisztráció';

  @override
  String get roleOwnerBody => 'Regisztráld a helyed a cégbejegyzési igazolással, és vásárolj kiemelt megjelenést.';

  @override
  String get ownerLoginTitle => 'Tulajdonosi belépés';

  @override
  String get ownerSignupTitle => 'Tulajdonosi regisztráció';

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
  String get switchToSignup => 'Nincs fiókom · Regisztráció';

  @override
  String get switchToLogin => 'Már van fiókom · Belépés';

  @override
  String get loginFailed => 'Hibás e-mail vagy jelszó';

  @override
  String get emailExists => 'Ez az e-mail már regisztrálva van';

  @override
  String authFailed(String error) {
    return 'Nem sikerült belépni: $error';
  }

  @override
  String get ownerTerms => 'A regisztrációval elfogadod, hogy a cégadataidat a koreai adóhatóságnál ellenőrizzük.';

  @override
  String get ownerHomeTitle => 'Tulajdonos';

  @override
  String get howItWorks => 'Regisztráld a helyed (ingyen) → a cégbejegyzési igazolást automatikusan ellenőrizzük → jóváhagyás után tanúsított, egyedül étkezőknek való helyként jelenik meg a térképen.';

  @override
  String get myStores => 'Helyeim';

  @override
  String get noStores => 'Még nincs regisztrált helyed. Tölts fel egy fotót a cégbejegyzési igazolásról, és pár percen belül megjelensz a térképen.';

  @override
  String get registerStore => 'Hely regisztrálása';

  @override
  String get free => 'Ingyenes';

  @override
  String get sponsorBuy => 'Kiemelés vásárlása';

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
  String get orderPending => 'Fizetésre vár';

  @override
  String get orderFailed => 'Sikertelen';

  @override
  String get deleteAccount => 'Fiók törlése';

  @override
  String get deleteAccountBody => 'Az e-mail-címed, jelszavad, neved, telefonszámod, a regisztrációs kérelmeid (a cégbejegyzési igazolás és az étlap fotóival együtt) és a hirdetési kérelmeid azonnal törlődnek, és nem állíthatók vissza. A jóváhagyott helyek a térképen maradnak, de már nem kapcsolódnak ehhez a fiókhoz. A fizetési adatokat a törvényben előírt ideig megőrizzük.';

  @override
  String get deleteAccountDone => 'A fiókodat töröltük.';

  @override
  String get deleteAccountFailed => 'Nem sikerült törölni a fiókot. Próbáld újra kicsit később.';

  @override
  String get privacyPolicy => 'Adatvédelem';

  @override
  String get termsOfUse => 'Feltételek';

  @override
  String get support => 'Segítség';

  @override
  String get signOut => 'Kilépés';

  @override
  String get adInquiry => 'Kupon és Instagram-hirdetés érdeklődés';

  @override
  String loggedInAs(String email) {
    return 'Belépve: $email';
  }

  @override
  String get payTitle => 'Kiemelt megjelenés';

  @override
  String get chooseStore => 'Melyik hely?';

  @override
  String get chooseProduct => 'Termék';

  @override
  String get duration => 'Időtartam';

  @override
  String monthsN(int n) {
    return '$n hónap';
  }

  @override
  String perMonth(String price) {
    return '$price/hó';
  }

  @override
  String total(String amount) {
    return 'Fizetendő: $amount';
  }

  @override
  String get payNow => 'Fizetés';

  @override
  String get payOpening => 'A fizetési oldal megnyílt a böngészőben. Ha végeztél, gyere vissza ide.';

  @override
  String get payWaiting => 'Fizetés ellenőrzése…';

  @override
  String get payDone => 'Kifizetve. A kiemelésed él.';

  @override
  String payFailed(String reason) {
    return 'Sikertelen fizetés: $reason';
  }

  @override
  String get payNeedStore => 'Előbb regisztrálj egy helyet, és várd meg a jóváhagyást.';

  @override
  String get payTestNote => 'Tesztfizetési mód – nincs valódi terhelés.';

  @override
  String get priceOnRequest => 'Egyeztetés szerint';

  @override
  String get sponsorExplain => 'A szponzorált helyek elsőként jelennek meg a keresésben és a Neked ajánlásokban, mindig „Szponzorált” jelöléssel. Sosem keverjük őket a vendégek értékeléseivel.';

  @override
  String get searchHint => 'Hely, étel, környék vagy állomás';

  @override
  String get placesHeader => 'Helyszínek';

  @override
  String get storesHeader => 'Helyek';

  @override
  String get noStoresYet => 'Még nincs megfelelő hely';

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
  String get visitedBefore => 'Már jártam itt';

  @override
  String menuMatch(String menu) {
    return 'Étlap: $menu';
  }

  @override
  String get mapNeedsKey => 'Add meg a Naver Map Client ID-t, hogy itt lásd a térképet.\n(--dart-define-from-file=config/dart_defines.json)';

  @override
  String get promise => 'Egyedül étkezők ígérete';

  @override
  String get soloMenu => 'Egyszemélyes menü';

  @override
  String get approx => 'kb.';

  @override
  String get estimateNote => 'A „kb.” jelölésű árak becslések, a hely még nem erősítette meg őket. A valódi ár eltérhet.';

  @override
  String get ourRatings => 'Vendégértékelések';

  @override
  String get naverReviews => 'Naver-vélemények';

  @override
  String get directions => 'Útvonal';

  @override
  String get didYouVisit => 'Jártál itt?';

  @override
  String get myRating => 'Értékelésem (koppints a módosításhoz)';

  @override
  String get markVisited => 'Megjelölés meglátogatottként';

  @override
  String get markedVisited => 'Meglátogatva (koppints a törléshez)';

  @override
  String get visitedSaved => 'Meglátogatottként mentve';

  @override
  String get visitedRemoved => 'Látogatás törölve';

  @override
  String get reportButton => 'Nem jó egyedül, vagy bezárt';

  @override
  String get reportWhat => 'Mi volt a gond?';

  @override
  String reportDone(String reason, int n) {
    return 'Bejelentve ($reason, eddig $n). Ellenőrizzük és frissítjük.';
  }

  @override
  String get preCertCandidate => 'Még nem tanúsított. Jelöltként mutatjuk, mert egyedül evéshez vagy iváshoz keresik. Ha ez nem stimmel, jelezd lent.';

  @override
  String get preCertFranchise => 'Még nem tanúsított, de itt gyakoriak az egyedül érkező vendégek.';

  @override
  String get seat => 'Ülőhely';

  @override
  String get seatPromise => 'Ülj, ahová szeretnél';

  @override
  String get meal => 'Tálalás';

  @override
  String get mealPromise => 'Rendes egyszemélyes adag';

  @override
  String get sameForSolo => 'Az egy főre szóló rendelés is ugyanúgy érkezik';

  @override
  String get service => 'Kiszolgálás';

  @override
  String get servicePromise => 'Senki nem sürget';

  @override
  String get headsUp => 'Jó tudni: {note}';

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
  String get tapOnce => 'Elég egy koppintás. Az első értékelés 100p-t ér.';

  @override
  String get later => 'Később';

  @override
  String get recTitle => 'Hol eszel ma egyedül?';

  @override
  String get recSub => '3 km-en belül nézzük a szokásos árkategóriádat, a távolságot, az értékeléseket és azt, hol jártál már.';

  @override
  String get surpriseButton => 'Lepj meg';

  @override
  String get byScore => 'Pontszám szerint';

  @override
  String get all => 'Mind';

  @override
  String recError(String error) {
    return 'Nem sikerült betölteni az ajánlásokat: $error';
  }

  @override
  String get recEmpty => 'A közelben még nincs regisztrált hely';

  @override
  String get profileTitle => 'Nézd meg, hová járnak a hozzád hasonlók (nem kötelező)';

  @override
  String get similarTooltip => 'Ajánlások hozzám hasonlóktól';

  @override
  String soloMenuPrice(String price) {
    return 'egyszemélyes menü kb. $price';
  }

  @override
  String get myTitle => 'Egyedül étkezős naplóm';

  @override
  String get points => 'Pontok';

  @override
  String get ratings => 'Értékelések';

  @override
  String get visits => 'Meglátogatott';

  @override
  String get badge => 'Jelvény';

  @override
  String get notYet => 'még nincs';

  @override
  String get pointsNote => 'Minden hely első értékeléséért 100p, 5 · 20 · 50 értékelésnél jelvény és bónusz.';

  @override
  String get favorites => 'Törzshelyeim (👍 és felette)';

  @override
  String get favoritesEmpty => 'Még üres. Adj 👍-t egy helynek, ahol jártál, és itt megjelenik.';

  @override
  String get notAgain => 'Soha többé';

  @override
  String get visitsHeader => 'Meglátogatott (automatikusan GPS-szel)';

  @override
  String get visitsNote => 'Nyitott appnál rögzítjük, a legközelebbi hely alapján. Rossz hely? Koppints a ✕-re – a szerverről is törlődik.';

  @override
  String get auto => 'auto';

  @override
  String get manual => 'kézi';

  @override
  String get areYouOwner => 'Tulajdonos vagy?';

  @override
  String get ownerArea => 'Tulajdonosi oldal';

  @override
  String get adRequest => 'Hirdetés kérése';

  @override
  String get registerTitle => 'Helyem regisztrálása';

  @override
  String get myRegistrations => 'Kérelmeim';

  @override
  String get promise3 => 'A három ígéret egyedül étkezőknek';

  @override
  String get promise3Body => '① Egyedül érkezők bármelyik asztalnál szívesen látva ② Rendes egyszemélyes adag (ami változik, azt előre jelezzük) ③ Senki nem sürget';

  @override
  String get storeName => 'A hely neve';

  @override
  String get phoneOptional => 'Telefon (nem kötelező)';

  @override
  String get kind => 'Típus';

  @override
  String get cuisinesMulti => 'Konyha (több is lehet)';

  @override
  String get drinksMulti => 'Italok (több is lehet)';

  @override
  String get seatQuestion => 'Ülőhelyek – csúcsidőben megkérheted az egyedül érkezőket, hogy osszanak meg egy asztalt?';

  @override
  String get shareNoteHint => 'Mikor és melyik asztalok (pl. hétköznapi ebéd, 4 fős asztalok)';

  @override
  String get soloNoteHint => 'Mi változik egyszemélyes rendelésnél (pl. 4 köret → 3)? Ha semmi, hagyd üresen';

  @override
  String get bizDocRequired => 'Fotó a cégbejegyzési igazolásról (kötelező)';

  @override
  String get bizDocNote => 'A fotót feltöltjük, és a szerverünk automatikusan kiolvassa belőle az adószámot, a cégnevet és a képviselőt, majd összeveti a koreai adóhatóság adataival. Bizalmasan tároljuk, csak erre az ellenőrzésre használjuk, és a fiókod törlésekor töröljük.';

  @override
  String get bizDocUpload => 'Igazolás feltöltése';

  @override
  String get menuPhotosOptional => 'Étlapfotók (nem kötelező, több is lehet)';

  @override
  String get menuPhotosNote => 'Kiolvassuk az ételeket és árakat az „egyszemélyes menühöz” és az ajánlásokhoz.';

  @override
  String get submitRegister => 'Kérelem küldése';

  @override
  String get registering => 'Feltöltés…';

  @override
  String get registerFree => 'A regisztráció ingyenes. Ha egy hely bizonyos számú értékelést összegyűjt, díjat vezethetünk be – erről előre szólunk.';

  @override
  String get needNameAndDoc => 'A hely neve és az igazolás fotója kötelező';

  @override
  String get accepted => 'Beérkezett';

  @override
  String get acceptedBody => 'Ellenőrizzük az igazolást, és a hely általában pár percen belül felkerül a térképre. Az eredményt lent, a „Kérelmeim” alatt látod.';

  @override
  String registerFailed(String error) {
    return 'Nem sikerült elküldeni: $error';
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
  String get regError => 'Ellenőrzés (újrapróbálás hiba után)';

  @override
  String get regPending => 'Ellenőrzés · általában pár perc';

  @override
  String get adTitle => 'Hirdetés kérése';

  @override
  String get adWhich => 'Milyen hirdetést szeretnél?';

  @override
  String get adPlanTopLocal => 'Közös környékbeli kiemelés';

  @override
  String get adPlanTopLocalDesc => 'Ugyanabból a környékből 5–10 hely váltakozva jelenik meg a „Mit egyek?” és a keresés tetején. A legolcsóbb.';

  @override
  String get adPlanTopSolo => 'Önálló kiemelés';

  @override
  String get adPlanTopSoloDesc => 'Csak a te helyed a keresés és a Neked ajánlások tetején, „Szponzorált” jelöléssel.';

  @override
  String get adPlanCoupon => 'Kedvezménykupon';

  @override
  String get adPlanCouponDesc => 'Kupon a hely oldalán, amelyet a vendégek értékelési pontokért kapnak meg.';

  @override
  String get adPlanInsta => 'Helyi Instagram-hirdetés';

  @override
  String get adPlanInstaDesc => 'Elkészítjük és futtatjuk helyetted a környékedre célzott Instagram-kampányt.';

  @override
  String get period => 'Időszak';

  @override
  String get contact => 'Elérhetőség (telefon vagy e-mail)';

  @override
  String get noteOptional => 'Megjegyzés (nem kötelező)';

  @override
  String get submit => 'Küldés';

  @override
  String get sending => 'Küldés…';

  @override
  String get adNote => 'A szponzorált helyek „Szponzorált” jelölést kapnak, és sosem keverjük őket a vendégértékelésekkel vagy a tanúsítási sorrenddel. Az árat a kapcsolatfelvételkor adjuk meg.';

  @override
  String get adAccepted => 'Kérés elküldve';

  @override
  String get adAcceptedBody => 'Egy napon belül jelentkezünk, hogy megbeszéljük az árat és a kezdés napját, és akkor elmondjuk a fizetés módját is.';

  @override
  String get adNeedNameContact => 'Add meg a hely nevét és egy elérhetőséget';

  @override
  String adFailed(String error) {
    return 'Nem sikerült elküldeni: $error';
  }

  @override
  String badgeCertified(String kind) {
    return 'Tanúsított · $kind';
  }

  @override
  String badgePartner(String kind) {
    return 'Partnermárka · $kind';
  }

  @override
  String badgeOk(String kind) {
    return '$kind · OK';
  }

  @override
  String badgeCandidate(String kind) {
    return 'Jelölt · $kind';
  }

  @override
  String get myLocation => 'Helyzetem';

  @override
  String get locationDenied => 'A helyhozzáférés ki van kapcsolva, így nem tudjuk, hol vagy. Engedélyezd a Beállításokban.';

  @override
  String get locationOff => 'A helymeghatározás ki van kapcsolva. Kapcsold be a Beállításokban.';

  @override
  String get locationFailed => 'Nem találtuk a helyzetedet. Próbáld újra egy pillanat múlva.';

  @override
  String get openSettings => 'Beállítások megnyitása';

  @override
  String get findNearby => 'Közeli helyek keresése';

  @override
  String get noStoresHint => 'Mozgasd a térképet, vagy használj kevesebb szűrőt.';

  @override
  String get deleteMyData => 'Minden adatom törlése';

  @override
  String get deleteMyDataBody => 'Az értékeléseid, látogatásaid, pontjaid, nemed és korcsoportod törlődik a szerverünkről, és nem állítható vissza.';

  @override
  String get deleteMyDataDone => 'Minden adatodat töröltük.';

  @override
  String get loadFailed => 'Nem sikerült betölteni. Ellenőrizd a kapcsolatot.';

  @override
  String get ownerSignIn => 'Tulajdonosi belépés / regisztráció';

  @override
  String get ownerGate => 'Jelentkezz be, hogy regisztrálhasd és kezelhesd a helyed. A regisztráció ingyenes.';

  @override
  String get agreeTerms => 'Elfogadom a Felhasználási feltételeket és az Adatvédelmi tájékoztatót';

  @override
  String get needAgree => 'Fogadd el a Feltételeket és az Adatvédelmi tájékoztatót.';

  @override
  String get soloMainLegend => '👍 = jó főétel egy főre';

  @override
  String get noRatingsHint => 'Még nincs értékelés. Ha jártál itt, írd meg az elsőt.';

  @override
  String get navDefault => 'Térkép';

  @override
  String get tooMany => 'Túl sok kérés. Próbáld újra később.';

  @override
  String get tierCertified => 'Tanúsított';

  @override
  String get tierPartner => 'Partnermárka';

  @override
  String get tierFranchise => 'Egyedül OK';

  @override
  String get tierCandidate => 'Jelölt';

  @override
  String get kindHonbap => 'Egyedül enni';

  @override
  String get kindHonsul => 'Egyedül inni';

  @override
  String get kindBoth => 'Étel és ital';

  @override
  String get cuisineKorean => 'Koreai';

  @override
  String get cuisineChinese => 'Kínai';

  @override
  String get cuisineJapanese => 'Japán';

  @override
  String get cuisineWestern => 'Nyugati';

  @override
  String get cuisineSnack => 'Koreai street food';

  @override
  String get cuisineMeat => 'Hús és grill';

  @override
  String get cuisineChicken => 'Csirke';

  @override
  String get cuisineBurgerPizza => 'Burger és pizza';

  @override
  String get cuisineAsian => 'Ázsiai';

  @override
  String get cuisineCafe => 'Kávé és desszert';

  @override
  String get cuisineBar => 'Bár';

  @override
  String get drinkSoju => 'Szodzsu';

  @override
  String get drinkBeer => 'Sör';

  @override
  String get drinkMakgeolli => 'Makgeolli';

  @override
  String get drinkWine => 'Bor';

  @override
  String get drinkWhisky => 'Whisky';

  @override
  String get drinkSake => 'Szaké';

  @override
  String get drinkCocktail => 'Koktél';

  @override
  String get reportNoSolo => 'Nem jó egyedül';

  @override
  String get reportClosed => 'Bezárt';

  @override
  String get reportMoved => 'Elköltözött';

  @override
  String get reportOther => 'Egyéb';

  @override
  String get shareNever => 'Nincs asztalmegosztás';

  @override
  String get shareBusyHours => 'Asztalmegosztás csak csúcsidőben';

  @override
  String get shareSometimes => 'Asztalmegosztást kérhetnek';

  @override
  String get rateTwoDown => 'Nem megyek vissza';

  @override
  String get rateOneDown => 'Csak ha éhes vagyok és nincs más';

  @override
  String get rateOneUp => 'Törzsvendég leszek';

  @override
  String get rateTwoUp => 'Elhozom egy barátomat is. Az ilyen helyeknek meg kell maradniuk';

  @override
  String get rateTwoDownShort => 'Nem megyek';

  @override
  String get rateOneDownShort => 'Ha nincs más';

  @override
  String get rateOneUpShort => 'Törzshely';

  @override
  String get rateTwoUpShort => 'Barát is jön';

  @override
  String get genderF => 'Nők';

  @override
  String get genderM => 'Férfiak';

  @override
  String get age10s => '10–19';

  @override
  String get age20s => '20–29';

  @override
  String get age30s => '30–39';

  @override
  String get age40s => '40–49';

  @override
  String get age50s => '50–59';

  @override
  String get age60s => '60+';
}
