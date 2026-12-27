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
  String get tabRecommend => 'Para Sa\'yo';

  @override
  String get tabMy => 'Aking Log';

  @override
  String get tabOwner => 'May-ari';

  @override
  String get language => 'Wika';

  @override
  String get langSystem => 'Sundin ang system';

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
  String get retry => 'Subukan ulit';

  @override
  String get onboardTitle =>
      'Mga lugar lang na welcome ang kumakain nang mag-isa';

  @override
  String get onboardSub =>
      'Nangako ang mga certified na kainan sa tatlong bagay na ito. Ang ibang kainan ay mga kandidatong mukhang swak para sa pagkain nang mag-isa.';

  @override
  String get principleSeatTitle => 'Kahit saang upuan';

  @override
  String get principleSeatBody =>
      'Puwedeng umupo ang mag-isa sa mesang pang-2 o pang-4 kapag bakante. Sinasabi agad ng mga kainang maaaring makiusap na makisalo ng mesa.';

  @override
  String get principleMealTitle => 'Tamang order para sa isa';

  @override
  String get principleMealBody =>
      'Tinatanggap ang order na pang-isang tao. Sinasabi agad ng mga kainang mas kaunti ang side dish.';

  @override
  String get principleRespectTitle => 'Walang pressure';

  @override
  String get principleRespectBody =>
      'Walang magmamadali sa\'yo o magpapalipat sa\'yo.';

  @override
  String get onboardLocation =>
      'Payagan ang lokasyon para makakuha ng mga rekomendasyon sa malapit. Habang bukas ang app, kapag 10+ minuto kang malapit sa isang kainan, ita-log ito bilang \"napuntahan\" — puwede mo itong burahin anumang oras sa Aking Log.';

  @override
  String get start => 'Magsimula';

  @override
  String get roleTitle => 'Paano mo gagamitin ang app?';

  @override
  String get roleCustomer => 'Customer ako';

  @override
  String get roleCustomerBody =>
      'Hindi kailangang mag-sign up. Naka-save sa server namin ang mga rating at pagbisita gamit ang anonymous na device ID, at mabubura mo lahat sa Aking Log.';

  @override
  String get roleOwner => 'Mag-sign in bilang may-ari';

  @override
  String get roleOwnerBody =>
      'I-register ang kainan mo gamit ang business license at i-manage ang menu at mga QR code mo.';

  @override
  String get ownerLoginTitle => 'Sign in ng may-ari';

  @override
  String get ownerSignupTitle => 'Sign up ng may-ari';

  @override
  String get email => 'Email';

  @override
  String get password => 'Password';

  @override
  String get passwordHint => '8 character o higit pa';

  @override
  String get ownerName => 'Pangalan o pangalan ng kainan';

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
  String get emailExists => 'Naka-register na ang email na ito';

  @override
  String authFailed(String error) {
    return 'Hindi makapag-sign in: $error';
  }

  @override
  String get ownerTerms =>
      'Sa pag-sign up, pumapayag kang suriin ang detalye ng negosyo mo sa National Tax Service ng Korea.';

  @override
  String get ownerHomeTitle => 'May-ari';

  @override
  String get howItWorks =>
      'I-register ang kainan (libre) → awtomatikong susuriin ang business certificate → kapag na-approve, lalabas ito sa mapa bilang certified solo-friendly na kainan.';

  @override
  String get myStores => 'Aking mga kainan';

  @override
  String get noStores =>
      'Wala pang kainan. Mag-upload ng litrato ng business license at maililista ka sa loob ng ilang minuto.';

  @override
  String get registerStore => 'Mag-register ng kainan';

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
  String get registrationsHeader => 'Mga request sa registration';

  @override
  String get ordersHeader => 'Mga bayad';

  @override
  String get orderPaid => 'Bayad na';

  @override
  String get orderPending => 'Nakabinbin';

  @override
  String get orderFailed => 'Pumalya';

  @override
  String get deleteAccount => 'Burahin ang account';

  @override
  String get deleteAccountBody =>
      'Agad na mabubura at hindi na maibabalik ang iyong email, password, pangalan, numero ng telepono, mga request sa registration (kasama ang litrato ng business certificate at menu) at mga request sa ad. Mananatili sa mapa ang mga na-approve na kainan pero hindi na naka-link sa account na ito. Itatago ang mga record ng bayad sa tagal na hinihingi ng batas.';

  @override
  String get deleteAccountDone => 'Nabura na ang account mo.';

  @override
  String get deleteAccountFailed =>
      'Hindi mabura ang account. Subukan ulit mamaya.';

  @override
  String get privacyPolicy => 'Privacy';

  @override
  String get termsOfUse => 'Terms';

  @override
  String get support => 'Tulong';

  @override
  String get signOut => 'Mag-sign out';

  @override
  String get adInquiry => 'Magtanong tungkol sa coupon at Instagram ads';

  @override
  String loggedInAs(String email) {
    return 'Naka-sign in bilang $email';
  }

  @override
  String get payTitle => 'Sponsored slot';

  @override
  String get chooseStore => 'Aling kainan?';

  @override
  String get chooseProduct => 'Package';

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
  String get payOpening =>
      'Nabuksan na ang payment page sa browser mo. Bumalik dito kapag tapos ka na.';

  @override
  String get payWaiting => 'Hinihintay ang bayad…';

  @override
  String get payDone => 'Bayad na. Live na ang sponsored slot mo.';

  @override
  String payFailed(String reason) {
    return 'Pumalya ang bayad: $reason';
  }

  @override
  String get payNeedStore =>
      'Mag-register muna ng kainan at hintaying ma-approve.';

  @override
  String get payTestNote => 'Test payment mode — walang totoong singil.';

  @override
  String get priceOnRequest => 'Magtanong';

  @override
  String get sponsorExplain =>
      'Unang lumalabas ang mga sponsored na kainan sa search at sa Para Sa\'yo, laging may markang \"Sponsored\". Hindi ito kailanman hinahalo sa rating ng mga customer.';

  @override
  String get searchHint => 'Kainan, menu, lugar o istasyon';

  @override
  String get placesHeader => 'Mga lugar';

  @override
  String get storesHeader => 'Mga kainan';

  @override
  String get noStoresYet => 'Wala pang tugmang kainan';

  @override
  String searchNothing(String q) {
    return 'Walang resulta para sa \"$q\"';
  }

  @override
  String get filterHonbap => 'Kain mag-isa';

  @override
  String get filterHonsul => 'Inom mag-isa';

  @override
  String get reset => 'I-reset';

  @override
  String get registerMyStore => 'I-register ang kainan ko';

  @override
  String get sponsored => 'Sponsored';

  @override
  String get visitedBefore => 'Napuntahan na';

  @override
  String menuMatch(String menu) {
    return 'Menu: $menu';
  }

  @override
  String get mapNeedsKey =>
      'Idagdag ang Naver Map Client ID para makita ang mapa dito.\n(--dart-define-from-file=config/dart_defines.json)';

  @override
  String get promise => 'Pangako sa solo diner';

  @override
  String get soloMenu => 'Menu para sa isa';

  @override
  String get approx => 'mga ';

  @override
  String get estimateNote =>
      'Tantiya lang ang mga presyong may \"mga\" at hindi pa kumpirmado ng kainan. Puwedeng iba ang aktuwal na presyo.';

  @override
  String get ourRatings => 'Rating ng mga customer';

  @override
  String get naverReviews => 'Mga review sa Naver';

  @override
  String get directions => 'Direksiyon';

  @override
  String get didYouVisit => 'Napuntahan mo na ba?';

  @override
  String get myRating => 'Rating ko (i-tap para palitan)';

  @override
  String get markVisited => 'Markahang napuntahan';

  @override
  String get markedVisited => 'Minarkahang napuntahan (i-tap para alisin)';

  @override
  String get visitedSaved => 'Na-save bilang napuntahan';

  @override
  String get visitedRemoved => 'Inalis ang pagbisita';

  @override
  String get reportButton => 'Hindi solo-friendly, o sarado na';

  @override
  String get reportWhat => 'Ano ang mali?';

  @override
  String reportDone(String reason, int n) {
    return 'Nai-report ($reason, $n na sa ngayon). Susuriin at ia-update namin.';
  }

  @override
  String get preCertCandidate =>
      'Hindi pa certified. Ipinapakita bilang kandidato dahil hinahanap ito ng mga tao gamit ang \"kumain nang mag-isa\". Sabihin sa amin sa ibaba kung mali.';

  @override
  String get preCertFranchise =>
      'Hindi pa certified, pero karaniwan dito ang kumakain nang mag-isa.';

  @override
  String get seat => 'Upuan';

  @override
  String get seatPromise => 'Umupo kahit saan';

  @override
  String get meal => 'Pagkain';

  @override
  String get mealPromise => 'Tamang order para sa isa';

  @override
  String get sameForSolo => 'Pareho ang hain kahit pang-isa';

  @override
  String get service => 'Serbisyo';

  @override
  String get servicePromise => 'Walang pressure';

  @override
  String headsUp(Object note) {
    return 'Paalala: $note';
  }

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
  String get tapOnce => 'Isang tap lang. May 100p ang unang rating.';

  @override
  String get later => 'Mamaya';

  @override
  String get recTitle => 'Saan ka kakain nang mag-isa ngayon?';

  @override
  String get recSub =>
      'Sa loob ng 3 km, tinitimbang namin ang karaniwang budget mo, layo, rating at mga lugar na napuntahan mo na.';

  @override
  String get surpriseButton => 'Ikaw na ang pumili';

  @override
  String get byScore => 'Ayon sa score';

  @override
  String get all => 'Lahat';

  @override
  String recError(String error) {
    return 'Hindi ma-load ang mga rekomendasyon: $error';
  }

  @override
  String get recEmpty => 'Wala pang naka-register na kainan sa malapit';

  @override
  String get profileTitle =>
      'Tingnan kung saan pumupunta ang mga katulad mo (opsiyonal)';

  @override
  String get similarTooltip => 'Mga pinili ng mga katulad ko';

  @override
  String soloMenuPrice(String price) {
    return 'menu para sa isa mga $price';
  }

  @override
  String get myTitle => 'Log ko ng solo dining';

  @override
  String get points => 'Points';

  @override
  String get ratings => 'Mga rating';

  @override
  String get visits => 'Napuntahan';

  @override
  String get badge => 'Badge';

  @override
  String get notYet => 'wala pa';

  @override
  String get pointsNote =>
      '100p sa unang rating mo sa bawat kainan, at badge at bonus sa 5 · 20 · 50 rating.';

  @override
  String get favorites => 'Mga suki ko (👍 pataas)';

  @override
  String get favoritesEmpty =>
      'Wala pa. Bigyan ng 👍 ang kainang napuntahan mo at lalabas ito dito.';

  @override
  String get notAgain => 'Hindi na babalik';

  @override
  String get visitsHeader => 'Napuntahan (awtomatiko gamit ang GPS)';

  @override
  String get visitsNote =>
      'Nala-log habang bukas ang app, batay sa pinakamalapit na kainan. Maling lugar? I-tap ang ✕ — mabubura rin ito sa server.';

  @override
  String get auto => 'awtomatiko';

  @override
  String get manual => 'manwal';

  @override
  String get areYouOwner => 'May-ari ka ba ng kainan?';

  @override
  String get ownerArea => 'Page ng may-ari';

  @override
  String get adRequest => 'Mag-request ng ad';

  @override
  String get registerTitle => 'I-register ang kainan ko';

  @override
  String get myRegistrations => 'Mga request ko';

  @override
  String get promise3 => 'Ang tatlong pangako sa solo diner';

  @override
  String get promise3Body =>
      '① Welcome ang mag-isa sa kahit anong upuan ② Tamang order para sa isa (sabihin agad kung may pagbabago) ③ Walang pressure';

  @override
  String get storeName => 'Pangalan ng kainan';

  @override
  String get phoneOptional => 'Telepono (opsiyonal)';

  @override
  String get kind => 'Uri';

  @override
  String get cuisinesMulti => 'Lutuin (puwedeng pumili ng ilan)';

  @override
  String get drinksMulti => 'Inumin (puwedeng pumili ng ilan)';

  @override
  String get seatQuestion =>
      'Upuan — kapag matao, posible bang pakiusapan ang mag-isa na makisalo ng mesa?';

  @override
  String get shareNoteHint =>
      'Kailan at aling mesa (hal. tanghalian tuwing weekday, mesang pang-4)';

  @override
  String get soloNoteHint =>
      'Ano ang nagbabago sa order na pang-isa (hal. 4 na side dish → 3). Iwanang blangko kung wala';

  @override
  String get bizDocRequired => 'Litrato ng business license (kailangan)';

  @override
  String get bizDocNote =>
      'Ina-upload at awtomatikong binabasa sa server namin ang litrato (registration number, pangalan, may-ari), saka itinutugma sa National Tax Service ng Korea. Pribado itong naka-store, para lang sa pagsusuring ito, at mabubura kapag binura mo ang account mo.';

  @override
  String get bizDocUpload => 'I-upload ang business license';

  @override
  String get menuPhotosOptional =>
      'Mga litrato ng menu (opsiyonal, puwedeng ilan)';

  @override
  String get menuPhotosNote =>
      'Binabasa namin ang pangalan at presyo ng menu para sa \"menu para sa isa\" at mga rekomendasyon.';

  @override
  String get submitRegister => 'Ipasa';

  @override
  String get registering => 'Nag-a-upload…';

  @override
  String get registerFree =>
      'Libre ang pag-register. Kapag umabot na sa tiyak na bilang ng rating ang isang kainan, maaari kaming maningil — sasabihan ka nang maaga.';

  @override
  String get needNameAndDoc =>
      'Kailangan ang pangalan ng kainan at litrato ng business license';

  @override
  String get accepted => 'Natanggap';

  @override
  String get acceptedBody =>
      'Susuriin namin ang business license at kadalasang live na ang kainan sa loob ng ilang minuto. Tingnan ang resulta sa \"Mga request ko\" sa ibaba.';

  @override
  String registerFailed(String error) {
    return 'Hindi maipasa: $error';
  }

  @override
  String get takePhoto => 'Kumuha ng litrato';

  @override
  String get fromGallery => 'Pumili sa gallery';

  @override
  String get regApproved => 'Na-approve · nasa mapa na';

  @override
  String regRejected(String reason) {
    return 'Tinanggihan · $reason';
  }

  @override
  String get regError => 'Sinusuri (inuulit matapos ang error)';

  @override
  String get regPending =>
      'Sinusuri · kadalasang tapos sa loob ng ilang minuto';

  @override
  String get adTitle => 'Mag-request ng ad';

  @override
  String get adWhich => 'Anong ad ang gusto mo?';

  @override
  String get adPlanTopLocal => 'Sponsored slot sa lugar';

  @override
  String get adPlanTopLocalDesc =>
      'Nagsasalitan ang 5–10 kalapit na kainan sa itaas ng \"Ano\'ng kakainin ko?\" at search. Pinakamura.';

  @override
  String get adPlanTopSolo => 'Solong sponsored slot';

  @override
  String get adPlanTopSoloDesc =>
      'Kainan mo lang ang nasa itaas ng search at Para Sa\'yo, may markang \"Sponsored\".';

  @override
  String get adPlanCoupon => 'Discount coupon';

  @override
  String get adPlanCouponDesc =>
      'Coupon sa page ng kainan mo na nare-redeem ng customer gamit ang review points.';

  @override
  String get adPlanInsta => 'Lokal na Instagram ads';

  @override
  String get adPlanInstaDesc =>
      'Kami ang gagawa at magpapatakbo ng Instagram campaign na naka-target sa lugar mo.';

  @override
  String get period => 'Panahon';

  @override
  String get contact => 'Contact (telepono o email)';

  @override
  String get noteOptional => 'Tala (opsiyonal)';

  @override
  String get submit => 'Ipasa';

  @override
  String get sending => 'Ipinapadala…';

  @override
  String get adNote =>
      'May markang \"Sponsored\" ang mga sponsored na kainan at hindi kailanman hinahalo sa rating ng customer o ranggo ng certification. Sasabihin namin ang presyo pagtawag namin.';

  @override
  String get adAccepted => 'Naipadala ang request';

  @override
  String get adAcceptedBody =>
      'Kokontakin ka namin sa loob ng isang araw para itakda ang presyo at petsa ng simula, at ipaliwanag ang pagbabayad.';

  @override
  String get adNeedNameContact => 'Ilagay ang pangalan ng kainan at contact';

  @override
  String adFailed(String error) {
    return 'Hindi maipadala: $error';
  }

  @override
  String badgeCertified(String kind) {
    return 'Certified $kind';
  }

  @override
  String badgePartner(String kind) {
    return 'Partner brand · $kind';
  }

  @override
  String badgeOk(String kind) {
    return 'Solo-friendly';
  }

  @override
  String badgeCandidate(String kind) {
    return 'Hindi pa beripikado';
  }

  @override
  String get myLocation => 'Lokasyon ko';

  @override
  String get locationDenied =>
      'Naka-off ang pahintulot sa lokasyon kaya hindi ka namin mahanap. Payagan ito sa Settings.';

  @override
  String get locationOff =>
      'Naka-off ang location services. I-on ito sa Settings.';

  @override
  String get locationFailed =>
      'Hindi makuha ang lokasyon mo. Subukan ulit mamaya.';

  @override
  String get openSettings => 'Buksan ang Settings';

  @override
  String get findNearby => 'Maghanap sa malapit';

  @override
  String get noStoresHint => 'Subukang galawin ang mapa o bawasan ang filter.';

  @override
  String get deleteMyData => 'Burahin lahat ng record ko';

  @override
  String get deleteMyDataBody =>
      'Mabubura sa server namin ang iyong mga rating, pagbisita, points, kasarian at age group, at hindi na maibabalik.';

  @override
  String get deleteMyDataDone => 'Nabura na lahat ng record mo.';

  @override
  String get loadFailed => 'Hindi ma-load. Tingnan ang koneksiyon mo.';

  @override
  String get ownerSignIn => 'Mag-sign in bilang may-ari';

  @override
  String get ownerGate =>
      'Mag-sign in para i-register at pamahalaan ang kainan mo. Libre ang pag-register.';

  @override
  String get agreeTerms =>
      'Sumasang-ayon ako sa Terms of Use at Privacy Policy';

  @override
  String get needAgree => 'Pakisang-ayunan ang Terms at Privacy Policy.';

  @override
  String get soloMainLegend => '👍 = magandang main dish para sa isa';

  @override
  String get noRatingsHint =>
      'Wala pang rating. Kung napuntahan mo na, ikaw na ang mauna.';

  @override
  String get navDefault => 'Mapa';

  @override
  String get tooMany => 'Masyadong maraming request. Subukan ulit mamaya.';

  @override
  String get reachWalk => 'Lakad';

  @override
  String reachCar(int n) {
    return '$n min sakay ng kotse';
  }

  @override
  String get reachCarHour => '1 oras sakay ng kotse';

  @override
  String etaCar(int n) {
    return '~$n min sakay ng kotse';
  }

  @override
  String etaWalk(int n) {
    return '~$n min lakad';
  }

  @override
  String get navTransit => 'Pampublikong sasakyan at lakad';

  @override
  String get navCar => 'Pagmamaneho (navigation)';

  @override
  String get partnerRequest => 'Mag-request ng partnership';

  @override
  String get partnerTitle => 'Request ng partnership';

  @override
  String get partnerIntro =>
      'Ang mga kainang nangangako sa tatlong prinsipyo ay makakakuha ng markang \"Certified solo-friendly\" at sticker sa pinto. Libre ito sa ngayon. Litrato lang ng business registration certificate ang kailangan. Doon namin babasahin ang pangalan at address ng kainan.';

  @override
  String get partnerP1 =>
      'Upuan — puwedeng umupo ang mag-isa sa kahit anong bakanteng upuan. Kung maaari kaming makiusap na makisalo ng mesa, sinasabi namin ito nang maaga.';

  @override
  String get partnerP2 =>
      'Order — tumatanggap kami ng order na pang-isa. Anumang pagkakaiba ay nakasaad sa menu at sa app.';

  @override
  String get partnerP3 =>
      'Serbisyo — walang pressure, walang pagmamadali, parehong pagtanggap.';

  @override
  String get partnerPhone => 'Telepono';

  @override
  String get partnerContact => 'Pangalan ng contact';

  @override
  String get partnerNote => 'Tala (opsiyonal)';

  @override
  String get partnerSubmit => 'Ipadala ang request';

  @override
  String get partnerNeedAgree =>
      'Pakisang-ayunan ang lahat ng tatlong prinsipyo.';

  @override
  String partnerDone(String no) {
    return 'Numero ng request $no\nSusuriin at ia-approve ito ng team namin. Banggitin ang numerong ito kapag kinontak mo kami.';
  }

  @override
  String get partnersHeader => 'Mga request ng partnership';

  @override
  String get partnerPending => 'Sinusuri';

  @override
  String get partnerApproved => 'Na-approve';

  @override
  String partnerRejected(String reason) {
    return 'Naka-hold: $reason';
  }

  @override
  String get partnerFailed =>
      'Hindi maipadala ang request. Subukan ulit mamaya.';

  @override
  String get partnerBizDoc => 'Business registration certificate';

  @override
  String get partnerBizHint => 'Kunan nang diretso para malinaw ang mga letra.';

  @override
  String get partnerNeedDoc =>
      'Pakidagdag ang litrato ng certificate at numero ng telepono.';

  @override
  String get qrLink => 'I-link ang QR sticker';

  @override
  String get qrIntro =>
      'Idikit ang sticker, saka i-scan dito para i-link sa kainang ito. Para sa table sticker, piliin muna ang numero; tataas ito nang isa pagkatapos ng bawat scan.';

  @override
  String get qrDoor => 'Pinto';

  @override
  String get qrTable => 'Mesa';

  @override
  String get qrCodeHint =>
      '6-character na code ng sticker (kung ayaw gumana ng camera)';

  @override
  String get qrLinkManual => 'I-link gamit ang code';

  @override
  String get qrNone => 'Wala pang naka-link na sticker.';

  @override
  String get qrFail => 'Hindi ma-link. Pakitingnan ang code ng sticker.';

  @override
  String qrLinked(String where, String code) {
    return 'Naka-link sa $where ($code)';
  }

  @override
  String qrTableN(String n) {
    return 'Mesa $n';
  }

  @override
  String qrScans(String n, String m) {
    return '$n scan · $m sa loob ng 30 araw';
  }

  @override
  String get travelerMode => 'Traveler mode';

  @override
  String get travelerHint =>
      'Unang lumalabas ang mga specialty ng lugar, saka ang mga Korean dish na pinakamadalas itampok sa mga food blog.';

  @override
  String get googleReviews => 'Mga review sa Google Maps';

  @override
  String get countryLabel => 'Taga-saan ka? (opsiyonal)';

  @override
  String get ratingsByCountry => 'Rating ayon sa nasyonalidad';

  @override
  String dishFind(String name) {
    return 'Maghanap ng kainang may $name';
  }

  @override
  String get dishKnownFor => 'Kilala sa';

  @override
  String get dishKoreanName => 'Pangalan sa Korean';

  @override
  String get dishGuess =>
      'Hinulaan mula sa pangalan at kategorya ng kainan, kaya puwedeng iba ang totoong menu.';

  @override
  String get partnerStoreName => 'Pangalan ng tindahan';

  @override
  String get partnerBizLater =>
      'Hindi mo pa kailangan ang business certificate ngayon. Puwede mo itong i-upload mamaya.';

  @override
  String get partnerNeedName =>
      'Pakilagay ang pangalan ng tindahan at numero ng telepono.';

  @override
  String get partnerAddBiz => 'Mag-upload ng business certificate';

  @override
  String get partnerAddMenu => 'Mag-upload ng mga larawan ng menu';

  @override
  String get partnerAttached => 'Na-upload na.';

  @override
  String get closedNow => 'Sarado ngayon';

  @override
  String get openOnly => 'Bukas lang ang ipakita';

  @override
  String showClosed(int n) {
    return 'Ipakita rin ang $n saradong lugar';
  }

  @override
  String continueWith(String name) {
    return 'Magpatuloy gamit ang $name';
  }

  @override
  String get orEmail => 'o gamit ang email';

  @override
  String get socialAgree =>
      'Sa pagpapatuloy, sumasang-ayon ka sa Terms of Use at Privacy Policy.';

  @override
  String get loginCancelled => 'Nakansela ang pag-sign in.';

  @override
  String get viewAsGuest => 'Tingnan ang view ng mga bisita';

  @override
  String get ownerAlsoGuest =>
      'Gumagana rin bilang guest account ang owner account mo. Libutin ang mga tab na Hanapin, Mungkahi, at Aking Log.';

  @override
  String get menuManage => 'Menu at salin';

  @override
  String get menuIntro =>
      'Idagdag ang mga putahe at presyo mo. Hinahanap namin ang bawat pangalan sa aming diksyunaryo ng pagkain at ipinapakita ito sa mga bisita sa 30 wika.';

  @override
  String get menuAdd => 'Magdagdag ng item';

  @override
  String get menuEdit => 'I-edit ang item';

  @override
  String get menuName => 'Pangalan (sa Korean)';

  @override
  String get menuPrice => 'Presyo (won)';

  @override
  String get menuEnName => 'Pangalan sa Ingles (opsyonal)';

  @override
  String get menuEnHint => 'Punan ito kung mali o wala ang salin.';

  @override
  String get menuSolo => 'Puwede sa isa';

  @override
  String get menuSide => 'Side o inumin';

  @override
  String get menuSave => 'I-save at isalin';

  @override
  String get menuSaved => 'Na-save.';

  @override
  String get menuUnsaved => 'May mga pagbabago kang hindi pa nase-save.';

  @override
  String get menuEmpty => 'Wala pang item. Idagdag ang una mong putahe.';

  @override
  String get menuPreviewLang => 'Wika ng preview';

  @override
  String get menuHowDict => 'Diksyunaryo';

  @override
  String get menuHowPart => 'Pakisuri';

  @override
  String get menuHowOwner => 'Sarili mong salita';

  @override
  String get menuHowRoman => 'Tunog lang';

  @override
  String get menuHowHelp =>
      'Ang mga item na may markang “Pakisuri” o “Tunog lang” ay hindi eksaktong nahanap sa diksyunaryo. I-tap ang item at maglagay ng pangalan sa Ingles.';

  @override
  String get menuOpenGuest => 'Menu ng bisita';

  @override
  String get menuOpenPrint => 'I-print ang menu (PDF)';

  @override
  String get menuNeedQr =>
      'Gumawa muna ng QR — nabubuksan ang menu mula sa link nito.';

  @override
  String get menuBadInput => 'Maglagay ng pangalan at presyo.';

  @override
  String menuSaveFail(String reason) {
    return 'Hindi ma-save. $reason';
  }

  @override
  String get menuDelete => 'Burahin';

  @override
  String get menuDone => 'Tapos na';

  @override
  String get qrMake => 'Gumawa ng QR';

  @override
  String get qrMakeIntro =>
      'Gumawa ng QR para sa pinto o sa bawat mesa at ikaw mismo ang mag-print. Ini-scan ito ng mga bisita para mabasa ang menu mo sa sarili nilang wika.';

  @override
  String qrMakeButton(String where) {
    return 'Gumawa ng QR para sa $where';
  }

  @override
  String get qrMadeNone => 'Wala pang QR.';

  @override
  String get qrOpenImage => 'Buksan ang larawan ng QR';

  @override
  String get qrCopy => 'Kopyahin ang link';

  @override
  String get qrCopied => 'Nakopya.';

  @override
  String get qrMakeFail => 'Hindi magawa ang QR. Pakisubukan muli.';
}
