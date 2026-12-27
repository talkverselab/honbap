// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appTitle => 'Honbap: अकेले खाने के लिए';

  @override
  String get appShortName => 'Honbap';

  @override
  String get tabFind => 'खोजें';

  @override
  String get tabRecommend => 'आपके लिए';

  @override
  String get tabMy => 'मेरा लॉग';

  @override
  String get tabOwner => 'मालिक';

  @override
  String get language => 'भाषा';

  @override
  String get langSystem => 'सिस्टम';

  @override
  String get langKo => '한국어';

  @override
  String get langEn => 'English';

  @override
  String get cancel => 'रद्द करें';

  @override
  String get confirm => 'ठीक है';

  @override
  String get close => 'बंद करें';

  @override
  String get retry => 'फिर से कोशिश करें';

  @override
  String get onboardTitle => 'सिर्फ़ वे जगहें जहाँ अकेले आना भी सहज है';

  @override
  String get onboardSub =>
      'प्रमाणित रेस्टोरेंट ने ये तीन वादे किए हैं। बाकी रेस्टोरेंट ऐसे विकल्प हैं जो अकेले खाने के लिए अच्छे लगते हैं।';

  @override
  String get principleSeatTitle => 'कोई भी सीट';

  @override
  String get principleSeatBody =>
      'खाली हो तो अकेले आए ग्राहक भी 2 या 4 सीट वाली मेज़ पर बैठ सकते हैं। जो रेस्टोरेंट मेज़ साझा करने को कह सकते हैं, वे पहले ही बता देते हैं।';

  @override
  String get principleMealTitle => 'एक व्यक्ति का पूरा खाना';

  @override
  String get principleMealBody =>
      'एक व्यक्ति का ऑर्डर लिया जाता है। जहाँ साइड डिश कम मिलती हैं, वे पहले ही बता देते हैं।';

  @override
  String get principleRespectTitle => 'कोई दबाव नहीं';

  @override
  String get principleRespectBody =>
      'कोई आपको जल्दी नहीं करवाता और न ही जगह बदलने को कहता है।';

  @override
  String get onboardLocation =>
      'लोकेशन की अनुमति दें तो आसपास के सुझाव मिलेंगे। ऐप खुला रहते किसी रेस्टोरेंट के पास 10 मिनट से ज़्यादा रुकने पर उसे “गए हुए” के रूप में दर्ज किया जाता है — इसे आप मेरा लॉग में कभी भी हटा सकते हैं।';

  @override
  String get start => 'शुरू करें';

  @override
  String get roleTitle => 'आप ऐप कैसे इस्तेमाल करेंगे?';

  @override
  String get roleCustomer => 'मैं ग्राहक हूँ';

  @override
  String get roleCustomerBody =>
      'साइन अप की ज़रूरत नहीं। रेटिंग और विज़िट बिना नाम के, सिर्फ़ डिवाइस ID से हमारे सर्वर पर रखी जाती हैं, और आप इन्हें मेरा लॉग में पूरी तरह हटा सकते हैं।';

  @override
  String get roleOwner => 'रेस्टोरेंट मालिक साइन इन';

  @override
  String get roleOwnerBody =>
      'बिज़नेस लाइसेंस से अपना रेस्टोरेंट रजिस्टर करें और मेन्यू व QR कोड मैनेज करें।';

  @override
  String get ownerLoginTitle => 'मालिक साइन इन';

  @override
  String get ownerSignupTitle => 'मालिक साइन अप';

  @override
  String get email => 'ईमेल';

  @override
  String get password => 'पासवर्ड';

  @override
  String get passwordHint => 'कम से कम 8 अक्षर';

  @override
  String get ownerName => 'नाम या रेस्टोरेंट का नाम';

  @override
  String get phone => 'फ़ोन';

  @override
  String get signIn => 'साइन इन';

  @override
  String get signUp => 'साइन अप';

  @override
  String get switchToSignup => 'खाता नहीं है · साइन अप';

  @override
  String get switchToLogin => 'पहले से खाता है · साइन इन';

  @override
  String get loginFailed => 'ईमेल या पासवर्ड गलत है';

  @override
  String get emailExists => 'यह ईमेल पहले से रजिस्टर है';

  @override
  String authFailed(String error) {
    return 'साइन इन नहीं हो सका: $error';
  }

  @override
  String get ownerTerms =>
      'साइन अप करके आप सहमत हैं कि आपकी व्यवसाय जानकारी की जाँच राष्ट्रीय कर सेवा (कोरिया) से की जाएगी।';

  @override
  String get ownerHomeTitle => 'मालिक';

  @override
  String get howItWorks =>
      'रेस्टोरेंट रजिस्टर करें (मुफ़्त) → बिज़नेस प्रमाणपत्र की अपने-आप जाँच → मंज़ूरी मिलते ही यह नक्शे पर “सोलो-फ्रेंडली प्रमाणित” रेस्टोरेंट के रूप में दिखेगा।';

  @override
  String get myStores => 'मेरे रेस्टोरेंट';

  @override
  String get noStores =>
      'अभी कोई रेस्टोरेंट नहीं है। बिज़नेस लाइसेंस की फ़ोटो अपलोड करें और कुछ ही मिनटों में आप नक्शे पर होंगे।';

  @override
  String get registerStore => 'रेस्टोरेंट रजिस्टर करें';

  @override
  String get free => 'मुफ़्त';

  @override
  String get sponsorBuy => 'स्पॉन्सर्ड जगह खरीदें';

  @override
  String sponsoredUntil(String date) {
    return '$date तक स्पॉन्सर्ड';
  }

  @override
  String get notSponsored => 'स्पॉन्सर्ड नहीं';

  @override
  String get registrationsHeader => 'रजिस्ट्रेशन अनुरोध';

  @override
  String get ordersHeader => 'भुगतान';

  @override
  String get orderPaid => 'भुगतान हो गया';

  @override
  String get orderPending => 'बाकी';

  @override
  String get orderFailed => 'विफल';

  @override
  String get deleteAccount => 'खाता हटाएँ';

  @override
  String get deleteAccountBody =>
      'आपका ईमेल, पासवर्ड, नाम, फ़ोन नंबर, रजिस्ट्रेशन अनुरोध (बिज़नेस प्रमाणपत्र और मेन्यू फ़ोटो सहित) और विज्ञापन अनुरोध तुरंत मिटा दिए जाएँगे और वापस नहीं आएँगे। मंज़ूर रेस्टोरेंट नक्शे पर रहेंगे, पर इस खाते से जुड़े नहीं रहेंगे। भुगतान का रिकॉर्ड कानून द्वारा तय अवधि तक रखा जाता है।';

  @override
  String get deleteAccountDone => 'आपका खाता हटा दिया गया है।';

  @override
  String get deleteAccountFailed =>
      'खाता हटाया नहीं जा सका। कृपया थोड़ी देर बाद फिर कोशिश करें।';

  @override
  String get privacyPolicy => 'गोपनीयता';

  @override
  String get termsOfUse => 'शर्तें';

  @override
  String get support => 'सहायता';

  @override
  String get signOut => 'साइन आउट';

  @override
  String get adInquiry => 'कूपन और Instagram विज्ञापन पूछताछ';

  @override
  String loggedInAs(String email) {
    return '$email से साइन इन';
  }

  @override
  String get payTitle => 'स्पॉन्सर्ड जगह';

  @override
  String get chooseStore => 'कौन-सा रेस्टोरेंट?';

  @override
  String get chooseProduct => 'प्रोडक्ट';

  @override
  String get duration => 'अवधि';

  @override
  String monthsN(int n) {
    return '$n महीने';
  }

  @override
  String perMonth(String price) {
    return '$price/महीना';
  }

  @override
  String total(String amount) {
    return 'कुल $amount';
  }

  @override
  String get payNow => 'भुगतान करें';

  @override
  String get payOpening =>
      'भुगतान पेज आपके ब्राउज़र में खुल गया है। पूरा होने पर यहाँ वापस आएँ।';

  @override
  String get payWaiting => 'भुगतान की पुष्टि हो रही है…';

  @override
  String get payDone => 'भुगतान हो गया। आपकी स्पॉन्सर्ड जगह शुरू हो गई है।';

  @override
  String payFailed(String reason) {
    return 'भुगतान विफल: $reason';
  }

  @override
  String get payNeedStore => 'पहले रेस्टोरेंट रजिस्टर करके मंज़ूरी लें।';

  @override
  String get payTestNote => 'टेस्ट भुगतान मोड — कोई असली शुल्क नहीं।';

  @override
  String get priceOnRequest => 'बातचीत के बाद';

  @override
  String get sponsorExplain =>
      'स्पॉन्सर्ड रेस्टोरेंट खोज और आपके लिए सुझावों में सबसे ऊपर दिखते हैं और हमेशा “स्पॉन्सर्ड” लिखा होता है। ग्राहकों की रेटिंग के साथ इन्हें नहीं मिलाया जाता।';

  @override
  String get searchHint => 'रेस्टोरेंट, मेन्यू, इलाका या स्टेशन';

  @override
  String get placesHeader => 'जगहें';

  @override
  String get storesHeader => 'रेस्टोरेंट';

  @override
  String get noStoresYet => 'अभी कोई मेल खाता रेस्टोरेंट नहीं';

  @override
  String searchNothing(String q) {
    return '“$q” के लिए कोई नतीजा नहीं';
  }

  @override
  String get filterHonbap => 'अकेले खाना';

  @override
  String get filterHonsul => 'अकेले ड्रिंक';

  @override
  String get reset => 'रीसेट';

  @override
  String get registerMyStore => 'मेरा रेस्टोरेंट रजिस्टर करें';

  @override
  String get sponsored => 'स्पॉन्सर्ड';

  @override
  String get visitedBefore => 'पहले जा चुके';

  @override
  String menuMatch(String menu) {
    return 'मेन्यू: $menu';
  }

  @override
  String get mapNeedsKey =>
      'यहाँ नक्शा देखने के लिए Naver Map Client ID जोड़ें।\n(--dart-define-from-file=config/dart_defines.json)';

  @override
  String get promise => 'अकेले आने वालों से वादा';

  @override
  String get soloMenu => 'एक व्यक्ति का मेन्यू';

  @override
  String get approx => 'लगभग ';

  @override
  String get estimateNote =>
      '“लगभग” वाली कीमतें अनुमान हैं, रेस्टोरेंट ने अभी पुष्टि नहीं की है। असली कीमत अलग हो सकती है।';

  @override
  String get ourRatings => 'ग्राहकों की रेटिंग';

  @override
  String get naverReviews => 'Naver रिव्यू';

  @override
  String get directions => 'रास्ता';

  @override
  String get didYouVisit => 'क्या आप यहाँ गए थे?';

  @override
  String get myRating => 'मेरी रेटिंग (बदलने के लिए टैप करें)';

  @override
  String get markVisited => 'गए हुए के रूप में दर्ज करें';

  @override
  String get markedVisited => 'गए हुए के रूप में दर्ज (हटाने के लिए टैप करें)';

  @override
  String get visitedSaved => 'गए हुए के रूप में सेव किया';

  @override
  String get visitedRemoved => 'विज़िट हटा दी गई';

  @override
  String get reportButton => 'अकेले आना ठीक नहीं, या बंद हो गया';

  @override
  String get reportWhat => 'क्या समस्या थी?';

  @override
  String reportDone(String reason, int n) {
    return 'रिपोर्ट मिल गई ($reason, अब तक $n)। हम जाँच कर अपडेट करेंगे।';
  }

  @override
  String get preCertCandidate =>
      'अभी प्रमाणित नहीं। लोग इसे “अकेले खाना” के साथ खोजते हैं, इसलिए विकल्प के रूप में दिखाया गया है। गलत हो तो नीचे बताएँ।';

  @override
  String get preCertFranchise =>
      'अभी प्रमाणित नहीं, पर यहाँ अकेले आने वाले ग्राहक आम हैं।';

  @override
  String get seat => 'सीट';

  @override
  String get seatPromise => 'कहीं भी बैठें';

  @override
  String get meal => 'खाना';

  @override
  String get mealPromise => 'एक व्यक्ति का पूरा खाना';

  @override
  String get sameForSolo => 'अकेले के ऑर्डर पर भी वैसा ही खाना';

  @override
  String get service => 'सेवा';

  @override
  String get servicePromise => 'कोई दबाव नहीं';

  @override
  String headsUp(Object note) {
    return 'पहले से जानकारी: $note';
  }

  @override
  String get noRatingsYet => 'अभी कोई रेटिंग नहीं';

  @override
  String ratingLine(String avg, int n) {
    return '$avg · $n रेटिंग';
  }

  @override
  String howWasIt(String name) {
    return '$name कैसा रहा?';
  }

  @override
  String get tapOnce => 'बस एक टैप। पहली रेटिंग पर 100p।';

  @override
  String get later => 'बाद में';

  @override
  String get recTitle => 'आज अकेले कहाँ खाएँगे?';

  @override
  String get recSub =>
      '3 km के अंदर आपकी आम कीमत, दूरी, रेटिंग और जहाँ आप जा चुके हैं — सबको देखकर चुना है।';

  @override
  String get surpriseButton => 'कुछ भी सुझाएँ';

  @override
  String get byScore => 'स्कोर के अनुसार';

  @override
  String get all => 'सभी';

  @override
  String recError(String error) {
    return 'सुझाव लोड नहीं हो सके: $error';
  }

  @override
  String get recEmpty => 'आसपास अभी कोई रेस्टोरेंट रजिस्टर नहीं है';

  @override
  String get profileTitle => 'आप जैसे लोग कहाँ जाते हैं, देखें (वैकल्पिक)';

  @override
  String get similarTooltip => 'मेरे जैसे लोगों के सुझाव';

  @override
  String soloMenuPrice(String price) {
    return 'एक व्यक्ति का मेन्यू लगभग $price';
  }

  @override
  String get myTitle => 'मेरा अकेले खाने का लॉग';

  @override
  String get points => 'पॉइंट';

  @override
  String get ratings => 'रेटिंग';

  @override
  String get visits => 'गए हुए';

  @override
  String get badge => 'बैज';

  @override
  String get notYet => 'अभी नहीं';

  @override
  String get pointsNote =>
      'हर रेस्टोरेंट की पहली रेटिंग पर 100p, और 5 · 20 · 50 रेटिंग पर बैज व बोनस।';

  @override
  String get favorites => 'मेरी पसंदीदा जगहें (👍 और ऊपर)';

  @override
  String get favoritesEmpty =>
      'अभी कुछ नहीं। जहाँ आप गए हों उसे 👍 दें, वह यहाँ दिखेगा।';

  @override
  String get notAgain => 'दोबारा नहीं';

  @override
  String get visitsHeader => 'गए हुए (GPS से अपने-आप)';

  @override
  String get visitsNote =>
      'ऐप खुला रहते सबसे नज़दीकी रेस्टोरेंट दर्ज होता है। गलत जगह? ✕ दबाएँ — यह सर्वर से भी हट जाएगा।';

  @override
  String get auto => 'अपने-आप';

  @override
  String get manual => 'खुद';

  @override
  String get areYouOwner => 'क्या आप रेस्टोरेंट मालिक हैं?';

  @override
  String get ownerArea => 'मालिक पेज';

  @override
  String get adRequest => 'विज्ञापन अनुरोध';

  @override
  String get registerTitle => 'मेरा रेस्टोरेंट रजिस्टर करें';

  @override
  String get myRegistrations => 'मेरे अनुरोध';

  @override
  String get promise3 => 'अकेले आने वालों से तीन वादे';

  @override
  String get promise3Body =>
      '① किसी भी सीट पर अकेले ग्राहक का स्वागत ② एक व्यक्ति का पूरा खाना (जो बदलता है वह पहले बताएँ) ③ कोई दबाव नहीं';

  @override
  String get storeName => 'रेस्टोरेंट का नाम';

  @override
  String get phoneOptional => 'फ़ोन (वैकल्पिक)';

  @override
  String get kind => 'प्रकार';

  @override
  String get cuisinesMulti => 'खाने का प्रकार (कई चुन सकते हैं)';

  @override
  String get drinksMulti => 'ड्रिंक (कई चुन सकते हैं)';

  @override
  String get seatQuestion =>
      'सीट — भीड़ होने पर क्या आप अकेले ग्राहक से मेज़ साझा करने को कह सकते हैं?';

  @override
  String get shareNoteHint =>
      'कब और कौन-सी मेज़ (जैसे: सप्ताह के दिन दोपहर, 4 सीट वाली मेज़)';

  @override
  String get soloNoteHint =>
      'अकेले के ऑर्डर पर क्या बदलता है (जैसे: 4 साइड डिश → 3)। कुछ नहीं बदलता तो खाली छोड़ें';

  @override
  String get bizDocRequired => 'बिज़नेस लाइसेंस की फ़ोटो (ज़रूरी)';

  @override
  String get bizDocNote =>
      'फ़ोटो हमारे सर्वर पर अपलोड होकर अपने-आप पढ़ी जाती है (रजिस्ट्रेशन नंबर, नाम, मालिक) और राष्ट्रीय कर सेवा से मिलाई जाती है। इसे निजी रूप से रखा जाता है, सिर्फ़ इसी जाँच में उपयोग होता है और खाता हटाने पर मिटा दिया जाता है।';

  @override
  String get bizDocUpload => 'बिज़नेस लाइसेंस अपलोड करें';

  @override
  String get menuPhotosOptional => 'मेन्यू फ़ोटो (वैकल्पिक, कई)';

  @override
  String get menuPhotosNote =>
      'हम मेन्यू के नाम और कीमतें पढ़कर “एक व्यक्ति का मेन्यू” और सुझावों में इस्तेमाल करते हैं।';

  @override
  String get submitRegister => 'भेजें';

  @override
  String get registering => 'अपलोड हो रहा है…';

  @override
  String get registerFree =>
      'रजिस्ट्रेशन मुफ़्त है। किसी रेस्टोरेंट की रेटिंग एक तय संख्या से ज़्यादा होने पर शुल्क शुरू हो सकता है — इसकी सूचना पहले दी जाएगी।';

  @override
  String get needNameAndDoc =>
      'रेस्टोरेंट का नाम और बिज़नेस लाइसेंस की फ़ोटो ज़रूरी हैं';

  @override
  String get accepted => 'मिल गया';

  @override
  String get acceptedBody =>
      'हम बिज़नेस लाइसेंस की जाँच करते हैं और आमतौर पर कुछ ही मिनटों में रेस्टोरेंट नक्शे पर आ जाता है। नतीजा नीचे “मेरे अनुरोध” में देखें।';

  @override
  String registerFailed(String error) {
    return 'भेजा नहीं जा सका: $error';
  }

  @override
  String get takePhoto => 'फ़ोटो लें';

  @override
  String get fromGallery => 'गैलरी से चुनें';

  @override
  String get regApproved => 'मंज़ूर · नक्शे पर है';

  @override
  String regRejected(String reason) {
    return 'अस्वीकृत · $reason';
  }

  @override
  String get regError => 'जाँच जारी (गड़बड़ी के बाद फिर कोशिश)';

  @override
  String get regPending => 'जाँच जारी · आमतौर पर कुछ मिनट';

  @override
  String get adTitle => 'विज्ञापन अनुरोध';

  @override
  String get adWhich => 'कौन-सा विज्ञापन चाहिए?';

  @override
  String get adPlanTopLocal => 'इलाके की साझा स्पॉन्सर्ड जगह';

  @override
  String get adPlanTopLocalDesc =>
      'आसपास के 5–10 रेस्टोरेंट बारी-बारी से “क्या खाऊँ?” और खोज में सबसे ऊपर दिखते हैं। सबसे सस्ता।';

  @override
  String get adPlanTopSolo => 'अकेली स्पॉन्सर्ड जगह';

  @override
  String get adPlanTopSoloDesc =>
      'सिर्फ़ आपका रेस्टोरेंट खोज और आपके लिए सुझावों में सबसे ऊपर, “स्पॉन्सर्ड” के साथ।';

  @override
  String get adPlanCoupon => 'डिस्काउंट कूपन';

  @override
  String get adPlanCouponDesc =>
      'आपके रेस्टोरेंट पेज पर कूपन, जिसे ग्राहक रिव्यू पॉइंट से लेते हैं।';

  @override
  String get adPlanInsta => 'Instagram लोकल विज्ञापन';

  @override
  String get adPlanInstaDesc =>
      'हम आपके लिए इलाके पर केंद्रित Instagram विज्ञापन बनाकर चलाते हैं।';

  @override
  String get period => 'अवधि';

  @override
  String get contact => 'संपर्क (फ़ोन या ईमेल)';

  @override
  String get noteOptional => 'नोट (वैकल्पिक)';

  @override
  String get submit => 'भेजें';

  @override
  String get sending => 'भेजा जा रहा है…';

  @override
  String get adNote =>
      'स्पॉन्सर्ड रेस्टोरेंट पर “स्पॉन्सर्ड” लिखा होता है और ग्राहकों की रेटिंग या प्रमाणन रैंक के साथ इन्हें कभी नहीं मिलाया जाता। कीमत हम फ़ोन पर बताएँगे।';

  @override
  String get adAccepted => 'अनुरोध भेज दिया';

  @override
  String get adAcceptedBody =>
      'हम एक दिन के अंदर संपर्क करके कीमत और शुरू होने की तारीख तय करेंगे और तभी भुगतान की जानकारी देंगे।';

  @override
  String get adNeedNameContact => 'कृपया रेस्टोरेंट का नाम और संपर्क लिखें';

  @override
  String adFailed(String error) {
    return 'भेजा नहीं जा सका: $error';
  }

  @override
  String badgeCertified(String kind) {
    return '$kind प्रमाणित';
  }

  @override
  String badgePartner(String kind) {
    return 'पार्टनर ब्रांड · $kind';
  }

  @override
  String badgeOk(String kind) {
    return 'सोलो-फ्रेंडली';
  }

  @override
  String badgeCandidate(String kind) {
    return 'अपुष्ट';
  }

  @override
  String get myLocation => 'मेरी लोकेशन';

  @override
  String get locationDenied =>
      'लोकेशन की अनुमति बंद है, इसलिए आपकी जगह पता नहीं चल रही। सेटिंग में अनुमति दें।';

  @override
  String get locationOff => 'लोकेशन सेवा बंद है। सेटिंग में चालू करें।';

  @override
  String get locationFailed =>
      'आपकी लोकेशन नहीं मिली। थोड़ी देर बाद फिर कोशिश करें।';

  @override
  String get openSettings => 'सेटिंग खोलें';

  @override
  String get findNearby => 'आसपास की जगहें खोजें';

  @override
  String get noStoresHint => 'नक्शा खिसकाएँ या फ़िल्टर कम करें।';

  @override
  String get deleteMyData => 'मेरे सारे रिकॉर्ड हटाएँ';

  @override
  String get deleteMyDataBody =>
      'आपकी रेटिंग, विज़िट, पॉइंट, लिंग और आयु वर्ग हमारे सर्वर से मिटा दिए जाएँगे और वापस नहीं आएँगे।';

  @override
  String get deleteMyDataDone => 'आपके सारे रिकॉर्ड हटा दिए गए।';

  @override
  String get loadFailed => 'लोड नहीं हो सका। अपना कनेक्शन जाँचें।';

  @override
  String get ownerSignIn => 'मालिक साइन इन';

  @override
  String get ownerGate =>
      'अपना रेस्टोरेंट रजिस्टर और मैनेज करने के लिए साइन इन करें। रजिस्ट्रेशन मुफ़्त है।';

  @override
  String get agreeTerms => 'मैं उपयोग की शर्तों और गोपनीयता नीति से सहमत हूँ';

  @override
  String get needAgree => 'कृपया शर्तों और गोपनीयता नीति से सहमति दें।';

  @override
  String get soloMainLegend => '👍 = अकेले के लिए अच्छी मुख्य डिश';

  @override
  String get noRatingsHint =>
      'अभी कोई रेटिंग नहीं। आप यहाँ गए हों तो पहली रेटिंग दें।';

  @override
  String get navDefault => 'मैप्स';

  @override
  String get tooMany => 'बहुत ज़्यादा अनुरोध। कृपया बाद में फिर कोशिश करें।';

  @override
  String get reachWalk => 'पैदल';

  @override
  String reachCar(int n) {
    return 'गाड़ी से $n मिनट';
  }

  @override
  String get reachCarHour => 'गाड़ी से 1 घंटा';

  @override
  String etaCar(int n) {
    return 'गाड़ी से ~$n मिनट';
  }

  @override
  String etaWalk(int n) {
    return 'पैदल ~$n मिनट';
  }

  @override
  String get navTransit => 'पब्लिक ट्रांसपोर्ट और पैदल';

  @override
  String get navCar => 'गाड़ी से (नेविगेशन)';

  @override
  String get partnerRequest => 'पार्टनरशिप का अनुरोध';

  @override
  String get partnerTitle => 'पार्टनरशिप अनुरोध';

  @override
  String get partnerIntro =>
      'जो रेस्टोरेंट तीनों सिद्धांत निभाने का वादा करते हैं, उन्हें “सोलो-फ्रेंडली प्रमाणित” निशान और दरवाज़े के लिए स्टिकर मिलता है। अभी यह मुफ़्त है। सिर्फ़ बिज़नेस रजिस्ट्रेशन प्रमाणपत्र की एक फ़ोटो चाहिए। रेस्टोरेंट का नाम और पता हम उसी से पढ़ते हैं।';

  @override
  String get partnerP1 =>
      'सीट — अकेले ग्राहक कोई भी खाली सीट ले सकते हैं। अगर मेज़ साझा करने को कहा जा सकता है, तो हम पहले बताते हैं।';

  @override
  String get partnerP2 =>
      'खाना — हम एक व्यक्ति का ऑर्डर लेते हैं। कोई अंतर हो तो मेन्यू और ऐप में पहले बताया जाता है।';

  @override
  String get partnerP3 =>
      'सेवा — कोई दबाव नहीं, कोई जल्दी नहीं, सबका एक जैसा स्वागत।';

  @override
  String get partnerPhone => 'फ़ोन';

  @override
  String get partnerContact => 'संपर्क व्यक्ति का नाम';

  @override
  String get partnerNote => 'नोट (वैकल्पिक)';

  @override
  String get partnerSubmit => 'अनुरोध भेजें';

  @override
  String get partnerNeedAgree => 'कृपया तीनों सिद्धांतों से सहमति दें।';

  @override
  String partnerDone(String no) {
    return 'अनुरोध नंबर $no\nहमारी टीम जाँच कर मंज़ूरी देगी। संपर्क करते समय यह नंबर बताएँ।';
  }

  @override
  String get partnersHeader => 'पार्टनरशिप अनुरोध';

  @override
  String get partnerPending => 'जाँच जारी';

  @override
  String get partnerApproved => 'मंज़ूर';

  @override
  String partnerRejected(String reason) {
    return 'रोका गया: $reason';
  }

  @override
  String get partnerFailed =>
      'अनुरोध भेजा नहीं जा सका। कृपया थोड़ी देर बाद फिर कोशिश करें।';

  @override
  String get partnerBizDoc => 'बिज़नेस रजिस्ट्रेशन प्रमाणपत्र';

  @override
  String get partnerBizHint => 'सीधे सामने से फ़ोटो लें ताकि अक्षर साफ़ दिखें।';

  @override
  String get partnerNeedDoc => 'कृपया प्रमाणपत्र की फ़ोटो और फ़ोन नंबर जोड़ें।';

  @override
  String get qrLink => 'QR स्टिकर जोड़ें';

  @override
  String get qrIntro =>
      'स्टिकर लगाएँ, फिर यहाँ स्कैन करें ताकि वह इस रेस्टोरेंट से जुड़ जाए। टेबल स्टिकर के लिए पहले नंबर चुनें; हर स्कैन के बाद नंबर एक बढ़ जाता है।';

  @override
  String get qrDoor => 'दरवाज़ा';

  @override
  String get qrTable => 'टेबल';

  @override
  String get qrCodeHint => '6 अक्षर का स्टिकर कोड (कैमरा काम न करे तो)';

  @override
  String get qrLinkManual => 'कोड से जोड़ें';

  @override
  String get qrNone => 'अभी कोई स्टिकर नहीं जुड़ा।';

  @override
  String get qrFail => 'जोड़ा नहीं जा सका। कृपया स्टिकर कोड जाँचें।';

  @override
  String qrLinked(String where, String code) {
    return '$where से जोड़ा गया ($code)';
  }

  @override
  String qrTableN(String n) {
    return 'टेबल $n';
  }

  @override
  String qrScans(String n, String m) {
    return '$n स्कैन · 30 दिनों में $m';
  }

  @override
  String get travelerMode => 'ट्रैवलर मोड';

  @override
  String get travelerHint =>
      'पहले स्थानीय खास व्यंजन, फिर फ़ूड ब्लॉग में सबसे ज़्यादा दिखने वाले कोरियाई व्यंजन।';

  @override
  String get googleReviews => 'Google Maps रिव्यू';

  @override
  String get countryLabel => 'आप कहाँ से हैं? (वैकल्पिक)';

  @override
  String get ratingsByCountry => 'देश के अनुसार रेटिंग';

  @override
  String dishFind(String name) {
    return '$name वाली जगहें खोजें';
  }

  @override
  String get dishKnownFor => 'किसके लिए मशहूर';

  @override
  String get dishKoreanName => 'कोरियाई नाम';

  @override
  String get dishGuess =>
      'यह रेस्टोरेंट के नाम और श्रेणी से अनुमान है, असली मेन्यू अलग हो सकता है।';

  @override
  String get partnerStoreName => 'दुकान का नाम';

  @override
  String get partnerBizLater =>
      'बिज़नेस सर्टिफिकेट अभी ज़रूरी नहीं है। आप इसे बाद में अपलोड कर सकते हैं।';

  @override
  String get partnerNeedName => 'कृपया दुकान का नाम और फ़ोन नंबर दर्ज करें।';

  @override
  String get partnerAddBiz => 'बिज़नेस सर्टिफिकेट अपलोड करें';

  @override
  String get partnerAddMenu => 'मेन्यू की फ़ोटो अपलोड करें';

  @override
  String get partnerAttached => 'अपलोड हो गया।';

  @override
  String get closedNow => 'अभी बंद है';

  @override
  String get openOnly => 'सिर्फ़ खुली जगहें दिखाएँ';

  @override
  String showClosed(int n) {
    return '$n बंद जगहें भी दिखाएँ';
  }

  @override
  String continueWith(String name) {
    return '$name से जारी रखें';
  }

  @override
  String get orEmail => 'या ईमेल से';

  @override
  String get socialAgree =>
      'जारी रखने पर आप उपयोग की शर्तों और गोपनीयता नीति से सहमत होते हैं।';

  @override
  String get loginCancelled => 'साइन-इन रद्द किया गया।';

  @override
  String get viewAsGuest => 'देखें ग्राहकों को क्या दिखता है';

  @override
  String get ownerAlsoGuest =>
      'आपका मालिक खाता ग्राहक खाते की तरह भी चलता है। खोजें, सुझाव और मेरा लॉग टैब ग्राहक की तरह देखें।';

  @override
  String get menuManage => 'मेन्यू और अनुवाद';

  @override
  String get menuIntro =>
      'अपने व्यंजन और दाम जोड़ें। हम हर नाम को अपने भोजन शब्दकोश में खोजते हैं और मेहमानों को 30 भाषाओं में दिखाते हैं।';

  @override
  String get menuAdd => 'आइटम जोड़ें';

  @override
  String get menuEdit => 'आइटम बदलें';

  @override
  String get menuName => 'नाम (कोरियाई में)';

  @override
  String get menuPrice => 'दाम (वॉन)';

  @override
  String get menuEnName => 'अंग्रेज़ी नाम (वैकल्पिक)';

  @override
  String get menuEnHint => 'अनुवाद गलत लगे या न हो तो इसे भरें।';

  @override
  String get menuSolo => 'अकेले के लिए ठीक';

  @override
  String get menuSide => 'साइड या पेय';

  @override
  String get menuSave => 'सहेजें और अनुवाद करें';

  @override
  String get menuSaved => 'सहेज लिया।';

  @override
  String get menuUnsaved => 'कुछ बदलाव अभी सहेजे नहीं गए हैं।';

  @override
  String get menuEmpty => 'अभी कोई आइटम नहीं है। अपना पहला व्यंजन जोड़ें।';

  @override
  String get menuPreviewLang => 'पूर्वावलोकन की भाषा';

  @override
  String get menuHowDict => 'शब्दकोश';

  @override
  String get menuHowPart => 'कृपया जाँचें';

  @override
  String get menuHowOwner => 'आपके शब्द';

  @override
  String get menuHowRoman => 'केवल उच्चारण';

  @override
  String get menuHowHelp =>
      '“कृपया जाँचें” या “केवल उच्चारण” वाले आइटम शब्दकोश में ठीक-ठीक नहीं मिले। आइटम पर टैप करके अंग्रेज़ी नाम जोड़ें।';

  @override
  String get menuOpenGuest => 'मेहमान मेन्यू';

  @override
  String get menuOpenPrint => 'मेन्यू प्रिंट करें (PDF)';

  @override
  String get menuNeedQr => 'पहले QR बनाएँ — मेन्यू उसके लिंक से खुलता है।';

  @override
  String get menuBadInput => 'नाम और दाम डालें।';

  @override
  String menuSaveFail(String reason) {
    return 'सहेजा नहीं जा सका। $reason';
  }

  @override
  String get menuDelete => 'हटाएँ';

  @override
  String get menuDone => 'हो गया';

  @override
  String get qrMake => 'QR बनाएँ';

  @override
  String get qrMakeIntro =>
      'दरवाज़े या हर टेबल के लिए QR बनाएँ और खुद प्रिंट करें। मेहमान इसे स्कैन करके मेन्यू अपनी भाषा में पढ़ते हैं।';

  @override
  String qrMakeButton(String where) {
    return '$where के लिए QR बनाएँ';
  }

  @override
  String get qrMadeNone => 'अभी कोई QR नहीं है।';

  @override
  String get qrOpenImage => 'QR चित्र खोलें';

  @override
  String get qrCopy => 'लिंक कॉपी करें';

  @override
  String get qrCopied => 'कॉपी हो गया।';

  @override
  String get qrMakeFail => 'QR नहीं बन सका। कृपया फिर कोशिश करें।';
}
