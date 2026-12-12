// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Filipino Pilipino (`fil`).
class AppLocalizationsFil extends AppLocalizations {
  AppLocalizationsFil([String locale = 'fil']) : super(locale);

  @override
  String get appTitle => 'Honbap: Table for One';

  @override
  String get appShortName => 'Honbap';

  @override
  String get tabFind => 'Hanapin';

  @override
  String get tabRecommend => 'Para sa Iyo';

  @override
  String get tabMy => 'Aking Log';

  @override
  String get tabOwner => 'May-ari';

  @override
  String get language => 'Wika';

  @override
  String get langSystem => 'Ayon sa device';

  @override
  String get langKo => '한국어';

  @override
  String get langEn => 'English';

  @override
  String get cancel => 'Kanselahin';

  @override
  String get confirm => 'OK';

  @override
  String get close => 'Isara';

  @override
  String get retry => 'Subukang muli';

  @override
  String get onboardTitle => 'Mga lugar lang na komportableng puntahan nang mag-isa';

  @override
  String get onboardSub => 'Nangako ang mga certified na tindahan sa tatlong bagay na ito. Ang iba ay mga kandidatong mukhang maganda para sa kumakaing mag-isa.';

  @override
  String get principleSeatTitle => 'Kahit saang upuan';

  @override
  String get principleSeatBody => 'Puwedeng umupo ang solong customer sa mesang pang-2 o pang-4 kapag bakante. Sinasabi agad ng mga tindahang maaaring makiusap na makisalo sa mesa.';

  @override
  String get principleMealTitle => 'Maayos na pang-isahang order';

  @override
  String get principleMealBody => 'Tinatanggap ang order na pang-isa. Sinasabi agad ng mga tindahang mas kaunti ang side dish.';

  @override
  String get principleRespectTitle => 'Walang hiya-hiya';

  @override
  String get principleRespectBody => 'Walang magmamadali sa iyo o magpapalipat sa iyo ng upuan.';

  @override
  String get onboardLocation => 'Payagan ang lokasyon para sa mga rekomendasyon sa malapit. Habang bukas ang app, kapag lumampas sa 10 minuto ka malapit sa isang tindahan, awtomatiko itong itatala bilang \"napuntahan\". Puwede mo itong burahin anumang oras sa Aking Log.';

  @override
  String get start => 'Magsimula';

  @override
  String get roleTitle => 'Paano mo gagamitin ang app?';

  @override
  String get roleCustomer => 'Magsimula bilang customer';

  @override
  String get roleCustomerBody => 'Walang sign-up. Ang mga rating at talaan ay naka-save sa server gamit lang ang anonymous na device ID, at mabubura mo lahat sa Aking Log.';

  @override
  String get roleOwner => 'Mag-sign in/sign up bilang may-ari';

  @override
  String get roleOwnerBody => 'Irehistro ang tindahan gamit ang business registration certificate at magbayad para sa sponsored slot.';

  @override
  String get ownerLoginTitle => 'Sign in ng may-ari';

  @override
  String get ownerSignupTitle => 'Sign up ng may-ari';

  @override
  String get email => 'Email';

  @override
  String get password => 'Password';

  @override
  String get passwordHint => '8+ character';

  @override
  String get ownerName => 'Pangalan o pangalan ng tindahan';

  @override
  String get phone => 'Telepono';

  @override
  String get signIn => 'Mag-sign in';

  @override
  String get signUp => 'Mag-sign up';

  @override
  String get switchToSignup => 'Wala pang account · Mag-sign up';

  @override
  String get switchToLogin => 'May account na · Mag-sign in';

  @override
  String get loginFailed => 'Mali ang email o password';

  @override
  String get emailExists => 'Nakarehistro na ang email na ito';

  @override
  String authFailed(String error) {
    return 'Hindi naka-sign in: $error';
  }

  @override
  String get ownerTerms => 'Sa pag-sign up, pumapayag kang suriin ang iyong business details sa National Tax Service ng Korea.';

  @override
  String get ownerHomeTitle => 'May-ari';

  @override
  String get howItWorks => 'Irehistro ang tindahan (libre) → awtomatikong susuriin ang business certificate → kapag naaprubahan, lalabas ito sa mapa bilang \"certified\" na tindahan para sa kumakaing mag-isa.';

  @override
  String get myStores => 'Aking mga tindahan';

  @override
  String get noStores => 'Wala pang nakarehistrong tindahan. Mag-upload lang ng larawan ng business certificate at lalabas ito sa mapa sa loob ng ilang minuto.';

  @override
  String get registerStore => 'Magrehistro ng tindahan';

  @override
  String get free => 'Libre';

  @override
  String get sponsorBuy => 'Bumili ng sponsored slot';

  @override
  String sponsoredUntil(String date) {
    return 'Sponsored hanggang $date';
  }

  @override
  String get notSponsored => 'Hindi sponsored';

  @override
  String get registrationsHeader => 'Mga request sa pagrehistro';

  @override
  String get ordersHeader => 'Mga bayad';

  @override
  String get orderPaid => 'Bayad na';

  @override
  String get orderPending => 'Hindi pa bayad';

  @override
  String get orderFailed => 'Nabigo';

  @override
  String get deleteAccount => 'Burahin ang account';

  @override
  String get deleteAccountBody => 'Agad na buburahin at hindi na maibabalik ang iyong email, password, pangalan, numero ng telepono, mga request sa pagrehistro (kasama ang larawan ng business certificate at menu) at mga ad request. Mananatili sa mapa ang mga naaprubahang tindahan pero hindi na naka-link sa account na ito. Itatago ang mga talaan ng bayad sa panahong itinakda ng batas.';

  @override
  String get deleteAccountDone => 'Nabura na ang iyong account.';

  @override
  String get deleteAccountFailed => 'Hindi mabura. Subukang muli mamaya.';

  @override
  String get privacyPolicy => 'Patakaran sa Privacy';

  @override
  String get termsOfUse => 'Mga Tuntunin';

  @override
  String get support => 'Suporta';

  @override
  String get signOut => 'Mag-sign out';

  @override
  String get adInquiry => 'Tanong tungkol sa coupon at Instagram ads';

  @override
  String loggedInAs(String email) {
    return 'Naka-sign in bilang $email';
  }

  @override
  String get payTitle => 'Sponsored slot';

  @override
  String get chooseStore => 'Aling tindahan?';

  @override
  String get chooseProduct => 'Produkto';

  @override
  String get duration => 'Tagal';

  @override
  String monthsN(int n) {
    return '$n buwan';
  }

  @override
  String perMonth(String price) {
    return '$price/buwan';
  }

  @override
  String total(String amount) {
    return 'Kabuuan $amount';
  }

  @override
  String get payNow => 'Magbayad';

  @override
  String get payOpening => 'Nabuksan ang payment page sa browser. Bumalik dito kapag tapos na.';

  @override
  String get payWaiting => 'Hinihintay ang bayad…';

  @override
  String get payDone => 'Bayad na. Live na ang iyong sponsored slot.';

  @override
  String payFailed(String reason) {
    return 'Nabigo ang bayad: $reason';
  }

  @override
  String get payNeedStore => 'Magrehistro muna at hintaying maaprubahan ang tindahan.';

  @override
  String get payTestNote => 'Test payment mode — walang totoong singil.';

  @override
  String get priceOnRequest => 'Kapag hiniling';

  @override
  String get sponsorExplain => 'Unang lumalabas ang mga sponsored na tindahan sa paghahanap at rekomendasyon, laging may markang \"Sponsored\". Hindi ito inihahalo sa ranking ng rating ng mga customer.';

  @override
  String get searchHint => 'Tindahan, menu, lugar o istasyon';

  @override
  String get placesHeader => 'Mga lugar';

  @override
  String get storesHeader => 'Mga tindahan';

  @override
  String get noStoresYet => 'Wala pang tumutugmang tindahan';

  @override
  String searchNothing(String q) {
    return 'Walang resulta para sa \"$q\"';
  }

  @override
  String get filterHonbap => 'Solong kain';

  @override
  String get filterHonsul => 'Solong inom';

  @override
  String get reset => 'I-reset';

  @override
  String get registerMyStore => 'Irehistro ang tindahan ko';

  @override
  String get sponsored => 'Sponsored';

  @override
  String get visitedBefore => 'Napuntahan na';

  @override
  String menuMatch(String menu) {
    return 'Menu: $menu';
  }

  @override
  String get mapNeedsKey => 'Ilagay ang Naver Map Client ID para makita ang mapa dito.\n(--dart-define-from-file=config/dart_defines.json)';

  @override
  String get promise => 'Pangako sa solong kain';

  @override
  String get soloMenu => 'Pang-isang menu';

  @override
  String get approx => 'mga ';

  @override
  String get estimateNote => 'Ang mga presyong may \"mga\" ay tantiya na hindi pa kumpirmado ng tindahan. Maaaring iba ang aktuwal na presyo.';

  @override
  String get ourRatings => 'Rating ng aming mga customer';

  @override
  String get naverReviews => 'Mga review sa Naver';

  @override
  String get directions => 'Direksyon';

  @override
  String get didYouVisit => 'Napuntahan mo na?';

  @override
  String get myRating => 'Aking rating (i-tap para palitan)';

  @override
  String get markVisited => 'Markahang napuntahan';

  @override
  String get markedVisited => 'Napuntahan na (i-tap para alisin)';

  @override
  String get visitedSaved => 'Na-save bilang napuntahan';

  @override
  String get visitedRemoved => 'Inalis ang talaan';

  @override
  String get reportButton => 'Hindi pang-solo, o sarado na';

  @override
  String get reportWhat => 'Ano ang problema?';

  @override
  String reportDone(String reason, int n) {
    return 'Natanggap ang ulat ($reason, $n na). Susuriin namin at ia-update.';
  }

  @override
  String get preCertCandidate => 'Hindi pa certified. Ipinapakita bilang kandidato dahil hinahanap ito gamit ang \"solong kain\". Sabihin sa amin sa ibaba kung mali.';

  @override
  String get preCertFranchise => 'Hindi pa certified, pero karaniwan dito ang solong customer.';

  @override
  String get seat => 'Upuan';

  @override
  String get seatPromise => 'Umupo kahit saan';

  @override
  String get meal => 'Pagkain';

  @override
  String get mealPromise => 'Maayos na pang-isahang order';

  @override
  String get sameForSolo => 'Pareho ang hain kahit pang-isa';

  @override
  String get service => 'Serbisyo';

  @override
  String get servicePromise => 'Walang hiya-hiya';

  @override
  String get headsUp => 'Paalala: {note}';

  @override
  String get noRatingsYet => 'Wala pang rating';

  @override
  String ratingLine(String avg, int n) {
    return '$avg · $n rating';
  }

  @override
  String howWasIt(String name) {
    return 'Kumusta ang $name?';
  }

  @override
  String get tapOnce => 'Isang tap lang. 100p sa unang rating.';

  @override
  String get later => 'Mamaya';

  @override
  String get recTitle => 'Saan ka kakain nang mag-isa ngayon?';

  @override
  String get recSub => 'Sa loob ng 3 km, tinitingnan namin ang karaniwan mong presyo, layo, rating at mga napuntahan mo.';

  @override
  String get surpriseButton => 'Hindi ko alam ang kakainin';

  @override
  String get byScore => 'Ayon sa score';

  @override
  String get all => 'Lahat';

  @override
  String recError(String error) {
    return 'Hindi ma-load ang rekomendasyon: $error';
  }

  @override
  String get recEmpty => 'Wala pang nakarehistrong tindahan sa malapit';

  @override
  String get profileTitle => 'Tingnan din kung saan pumupunta ang mga katulad mo (opsyonal)';

  @override
  String get similarTooltip => 'Rekomendasyon mula sa mga katulad ko';

  @override
  String soloMenuPrice(String price) {
    return 'pang-isang menu mga $price';
  }

  @override
  String get myTitle => 'Aking log ng solong kain';

  @override
  String get points => 'Puntos';

  @override
  String get ratings => 'Rating';

  @override
  String get visits => 'Napuntahan';

  @override
  String get badge => 'Badge';

  @override
  String get notYet => 'wala pa';

  @override
  String get pointsNote => '100p sa unang rating mo sa bawat tindahan, may badge at bonus sa 5 · 20 · 50 rating.';

  @override
  String get favorites => 'Mapa ng suki ko (👍 pataas)';

  @override
  String get favoritesEmpty => 'Wala pa. Bigyan ng 👍 ang tindahang napuntahan mo at lalabas ito dito.';

  @override
  String get notAgain => 'Hindi na babalik';

  @override
  String get visitsHeader => 'Napuntahan (awtomatiko sa GPS)';

  @override
  String get visitsNote => 'Naitatala habang bukas ang app, gamit ang pinakamalapit na tindahan. Maling lugar? I-tap ang ✕ — buburahin din ito sa server.';

  @override
  String get auto => 'awto';

  @override
  String get manual => 'manwal';

  @override
  String get areYouOwner => 'May-ari ka ba ng tindahan?';

  @override
  String get ownerArea => 'Page ng may-ari';

  @override
  String get adRequest => 'Humiling ng ad';

  @override
  String get registerTitle => 'Irehistro ang tindahan ko';

  @override
  String get myRegistrations => 'Aking mga request';

  @override
  String get promise3 => '3 pangako sa solong kain';

  @override
  String get promise3Body => '① Welcome ang solong customer sa kahit anong upuan ② Maayos na pang-isahang order (sabihin agad ang nagbabago) ③ Walang hiya-hiya';

  @override
  String get storeName => 'Pangalan ng tindahan';

  @override
  String get phoneOptional => 'Telepono (opsyonal)';

  @override
  String get kind => 'Uri';

  @override
  String get cuisinesMulti => 'Uri ng pagkain (puwedeng marami)';

  @override
  String get drinksMulti => 'Inumin (puwedeng marami)';

  @override
  String get seatQuestion => 'Upuan — kapag matao, maaari mo bang pakiusapan ang solong customer na makisalo sa mesa?';

  @override
  String get shareNoteHint => 'Kailan at aling mesa (hal. tanghalian sa weekday, mesang pang-4)';

  @override
  String get soloNoteHint => 'Ano ang nagbabago sa pang-isang order (hal. 4 side dish → 3). Iwanang blangko kung wala';

  @override
  String get bizDocRequired => 'Larawan ng business certificate (kailangan)';

  @override
  String get bizDocNote => 'Ia-upload ang larawan sa server, awtomatikong babasahin ang registration number, pangalan ng tindahan at may-ari, at itutugma sa National Tax Service ng Korea bago aprubahan. Pribado itong itinatago, ginagamit lang sa pagsusuring ito, at buburahin kapag binura mo ang account.';

  @override
  String get bizDocUpload => 'I-upload ang business certificate';

  @override
  String get menuPhotosOptional => 'Larawan ng menu (opsyonal, puwedeng marami)';

  @override
  String get menuPhotosNote => 'Binabasa namin ang mga menu at presyo para sa \"pang-isang menu\" at mga rekomendasyon.';

  @override
  String get submitRegister => 'Ipadala';

  @override
  String get registering => 'Ina-upload…';

  @override
  String get registerFree => 'Libre ang pagrehistro. Kapag nakaipon ang tindahan ng tiyak na dami ng rating, maaari kaming magsingil ng bayad — sasabihan ka nang maaga.';

  @override
  String get needNameAndDoc => 'Kailangan ang pangalan ng tindahan at larawan ng business certificate';

  @override
  String get accepted => 'Natanggap';

  @override
  String get acceptedBody => 'Susuriin namin ang business certificate at kadalasang lalabas sa mapa ang tindahan sa loob ng ilang minuto. Tingnan ang resulta sa \"Aking mga request\" sa ibaba.';

  @override
  String registerFailed(String error) {
    return 'Hindi naipadala: $error';
  }

  @override
  String get takePhoto => 'Kumuha ng larawan';

  @override
  String get fromGallery => 'Pumili sa gallery';

  @override
  String get regApproved => 'Aprubado · nasa mapa na';

  @override
  String regRejected(String reason) {
    return 'Tinanggihan · $reason';
  }

  @override
  String get regError => 'Sinusuri (inuulit dahil sa error)';

  @override
  String get regPending => 'Sinusuri · kadalasang ilang minuto lang';

  @override
  String get adTitle => 'Humiling ng ad';

  @override
  String get adWhich => 'Anong ad ang gusto mo?';

  @override
  String get adPlanTopLocal => 'Shared na top slot sa lugar';

  @override
  String get adPlanTopLocalDesc => '5–10 tindahan sa iisang lugar ang salitan sa itaas ng \"Ano\'ng kakainin?\" at ng paghahanap. Pinakamura.';

  @override
  String get adPlanTopSolo => 'Solong top slot';

  @override
  String get adPlanTopSoloDesc => 'Tindahan mo lang sa itaas ng paghahanap at rekomendasyon, may markang \"Sponsored\".';

  @override
  String get adPlanCoupon => 'Discount coupon';

  @override
  String get adPlanCouponDesc => 'Coupon sa page ng tindahan mo na kinukuha ng customer gamit ang review points.';

  @override
  String get adPlanInsta => 'Lokal na Instagram ads';

  @override
  String get adPlanInstaDesc => 'Gagawa at magpapatakbo kami para sa iyo ng Instagram ad na naka-target sa lugar, gaya ng \"Solong kainan at inuman sa ○○\".';

  @override
  String get period => 'Panahon';

  @override
  String get contact => 'Contact (telepono o email)';

  @override
  String get noteOptional => 'Mensahe (opsyonal)';

  @override
  String get submit => 'Ipadala';

  @override
  String get sending => 'Ipinapadala…';

  @override
  String get adNote => 'May markang \"Sponsored\" ang mga sponsored na tindahan at hindi inihahalo sa rating ng customer o ranking ng certification. Sasabihin namin ang presyo kapag tumawag kami.';

  @override
  String get adAccepted => 'Naipadala ang request';

  @override
  String get adAcceptedBody => 'Kokontakin ka namin sa loob ng isang araw para itakda ang presyo at petsa ng simula, at ipapaliwanag namin noon ang pagbabayad.';

  @override
  String get adNeedNameContact => 'Ilagay ang pangalan ng tindahan at contact';

  @override
  String adFailed(String error) {
    return 'Hindi naipadala: $error';
  }

  @override
  String badgeCertified(String kind) {
    return '$kind certified';
  }

  @override
  String badgePartner(String kind) {
    return 'Partner brand · $kind';
  }

  @override
  String badgeOk(String kind) {
    return '$kind OK';
  }

  @override
  String badgeCandidate(String kind) {
    return 'Kandidato sa $kind';
  }

  @override
  String get myLocation => 'Aking lokasyon';

  @override
  String get locationDenied => 'Naka-off ang pahintulot sa lokasyon kaya hindi ka namin mahanap. Payagan ito sa Settings.';

  @override
  String get locationOff => 'Naka-off ang location services. I-on ito sa Settings.';

  @override
  String get locationFailed => 'Hindi makuha ang lokasyon mo. Subukang muli mamaya.';

  @override
  String get openSettings => 'Buksan ang Settings';

  @override
  String get findNearby => 'Maghanap sa malapit';

  @override
  String get noStoresHint => 'Subukang igalaw ang mapa o bawasan ang filter.';

  @override
  String get deleteMyData => 'Burahin lahat ng talaan ko';

  @override
  String get deleteMyDataBody => 'Buburahin sa server at hindi na maibabalik ang iyong mga rating, napuntahan, puntos, kasarian at edad.';

  @override
  String get deleteMyDataDone => 'Nabura na lahat ng talaan mo.';

  @override
  String get loadFailed => 'Hindi ma-load. Tingnan ang iyong koneksyon.';

  @override
  String get ownerSignIn => 'Mag-sign in/sign up bilang may-ari';

  @override
  String get ownerGate => 'Mag-sign in para irehistro at pamahalaan ang tindahan mo. Libre ang pagrehistro.';

  @override
  String get agreeTerms => 'Sumasang-ayon ako sa Mga Tuntunin at Patakaran sa Privacy';

  @override
  String get needAgree => 'Pakisang-ayunan ang Mga Tuntunin at Patakaran sa Privacy.';

  @override
  String get soloMainLegend => '👍 = magandang pangunahing ulam para sa isa';

  @override
  String get noRatingsHint => 'Wala pang rating. Kung napuntahan mo na, ibigay ang unang rating.';

  @override
  String get navDefault => 'Default na mapa';

  @override
  String get tooMany => 'Masyadong maraming request. Subukang muli mamaya.';

  @override
  String get tierCertified => 'Certified';

  @override
  String get tierPartner => 'Partner brand';

  @override
  String get tierFranchise => 'Solo OK';

  @override
  String get tierCandidate => 'Kandidato';

  @override
  String get kindHonbap => 'Solong kain';

  @override
  String get kindHonsul => 'Solong inom';

  @override
  String get kindBoth => 'Kain at inom';

  @override
  String get cuisineKorean => 'Korean';

  @override
  String get cuisineChinese => 'Chinese';

  @override
  String get cuisineJapanese => 'Japanese';

  @override
  String get cuisineWestern => 'Western';

  @override
  String get cuisineSnack => 'Korean street food';

  @override
  String get cuisineMeat => 'BBQ at ihaw';

  @override
  String get cuisineChicken => 'Fried chicken';

  @override
  String get cuisineBurgerPizza => 'Burger at pizza';

  @override
  String get cuisineAsian => 'Asian';

  @override
  String get cuisineCafe => 'Café at dessert';

  @override
  String get cuisineBar => 'Bar';

  @override
  String get drinkSoju => 'Soju';

  @override
  String get drinkBeer => 'Beer';

  @override
  String get drinkMakgeolli => 'Makgeolli';

  @override
  String get drinkWine => 'Wine';

  @override
  String get drinkWhisky => 'Whisky';

  @override
  String get drinkSake => 'Sake';

  @override
  String get drinkCocktail => 'Cocktail';

  @override
  String get reportNoSolo => 'Hindi pang-solo';

  @override
  String get reportClosed => 'Sarado na';

  @override
  String get reportMoved => 'Lumipat na';

  @override
  String get reportOther => 'Iba pa';

  @override
  String get shareNever => 'Walang pakikisalo sa mesa';

  @override
  String get shareBusyHours => 'Pakikisalo lang kapag matao';

  @override
  String get shareSometimes => 'Maaaring makisalo sa mesa';

  @override
  String get rateTwoDown => 'Hindi na ako babalik';

  @override
  String get rateOneDown => 'Kung gutom lang at walang ibang pagpipilian';

  @override
  String get rateOneUp => 'Magiging suki ako';

  @override
  String get rateTwoUp => 'Isasama ko ang kaibigan. Dapat tumagal ang ganitong lugar';

  @override
  String get rateTwoDownShort => 'Di na babalik';

  @override
  String get rateOneDownShort => 'Kung walang iba';

  @override
  String get rateOneUpShort => 'Suki';

  @override
  String get rateTwoUpShort => 'Isama ang kaibigan';

  @override
  String get genderF => 'Babae';

  @override
  String get genderM => 'Lalaki';

  @override
  String get age10s => 'Teen';

  @override
  String get age20s => '20s';

  @override
  String get age30s => '30s';

  @override
  String get age40s => '40s';

  @override
  String get age50s => '50s';

  @override
  String get age60s => '60+';
}
