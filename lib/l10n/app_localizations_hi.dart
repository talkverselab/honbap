// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appTitle => 'Honbap: Table for One';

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
  String get retry => 'फिर कोशिश करें';

  @override
  String get onboardTitle => 'सिर्फ़ वे जगहें जहाँ अकेले जाना आरामदायक है';

  @override
  String get onboardSub => 'प्रमाणित दुकानों ने ये तीन वादे किए हैं। बाकी दुकानें ऐसे विकल्प हैं जो अकेले जाने के लिए अच्छी लगती हैं।';

  @override
  String get principleSeatTitle => 'कोई भी सीट';

  @override
  String get principleSeatBody => 'खाली होने पर अकेले ग्राहक भी 2 या 4 सीट वाली मेज़ पर बैठ सकते हैं। जो दुकानें मेज़ साझा करने को कह सकती हैं, वे पहले से बताती हैं।';

  @override
  String get principleMealTitle => 'एक व्यक्ति का पूरा खाना';

  @override
  String get principleMealBody => 'एक व्यक्ति का ऑर्डर लिया जाता है। जहाँ साइड डिश कम मिलती हैं, वे दुकानें पहले से बताती हैं।';

  @override
  String get principleRespectTitle => 'कोई दबाव नहीं';

  @override
  String get principleRespectBody => 'कोई आपको जल्दी नहीं करवाएगा और न ही जगह बदलने को कहेगा।';

  @override
  String get onboardLocation => 'लोकेशन की अनुमति दें तो आस-पास की जगहें सुझाई जाएँगी। ऐप खुला रहते हुए किसी दुकान के पास 10 मिनट से ज़्यादा रुकने पर वह अपने-आप \"गए\" में दर्ज हो जाती है। मेरा लॉग में आप कोई भी रिकॉर्ड कभी भी मिटा सकते हैं।';

  @override
  String get start => 'शुरू करें';

  @override
  String get roleTitle => 'आप ऐप कैसे इस्तेमाल करेंगे?';

  @override
  String get roleCustomer => 'ग्राहक के रूप में शुरू करें';

  @override
  String get roleCustomerBody => 'बिना साइन-अप के। रेटिंग और विज़िट बिना नाम के, सिर्फ़ डिवाइस ID से सर्वर पर सहेजी जाती हैं, और आप मेरा लॉग में सब मिटा सकते हैं।';

  @override
  String get roleOwner => 'मालिक लॉग इन / साइन अप';

  @override
  String get roleOwnerBody => 'व्यवसाय पंजीकरण प्रमाणपत्र से दुकान दर्ज करें और स्पॉन्सर्ड जगह खरीदें।';

  @override
  String get ownerLoginTitle => 'मालिक लॉग इन';

  @override
  String get ownerSignupTitle => 'मालिक साइन अप';

  @override
  String get email => 'ईमेल';

  @override
  String get password => 'पासवर्ड';

  @override
  String get passwordHint => 'कम से कम 8 अक्षर';

  @override
  String get ownerName => 'नाम या दुकान का नाम';

  @override
  String get phone => 'फ़ोन';

  @override
  String get signIn => 'लॉग इन';

  @override
  String get signUp => 'साइन अप';

  @override
  String get switchToSignup => 'खाता नहीं है · साइन अप';

  @override
  String get switchToLogin => 'पहले से खाता है · लॉग इन';

  @override
  String get loginFailed => 'ईमेल या पासवर्ड गलत है';

  @override
  String get emailExists => 'यह ईमेल पहले से पंजीकृत है';

  @override
  String authFailed(String error) {
    return 'लॉग इन नहीं हो सका: $error';
  }

  @override
  String get ownerTerms => 'साइन अप करके आप सहमत होते हैं कि आपके व्यवसाय की जानकारी कोरिया की राष्ट्रीय कर सेवा से जाँची जाएगी।';

  @override
  String get ownerHomeTitle => 'मालिक';

  @override
  String get howItWorks => 'दुकान दर्ज करें (मुफ़्त) → व्यवसाय पंजीकरण प्रमाणपत्र की अपने-आप जाँच → मंज़ूरी मिलने पर नक्शे पर \"प्रमाणित\" दुकान के रूप में दिखेगी।';

  @override
  String get myStores => 'मेरी दुकानें';

  @override
  String get noStores => 'अभी कोई दुकान दर्ज नहीं है। बस व्यवसाय पंजीकरण प्रमाणपत्र की फ़ोटो डालें, कुछ ही मिनटों में नक्शे पर आ जाएगी।';

  @override
  String get registerStore => 'दुकान दर्ज करें';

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
  String get registrationsHeader => 'पंजीकरण अनुरोध';

  @override
  String get ordersHeader => 'भुगतान';

  @override
  String get orderPaid => 'भुगतान हुआ';

  @override
  String get orderPending => 'बाकी';

  @override
  String get orderFailed => 'विफल';

  @override
  String get deleteAccount => 'खाता हटाएँ';

  @override
  String get deleteAccountBody => 'आपका ईमेल, पासवर्ड, नाम, फ़ोन नंबर, पंजीकरण अनुरोध (व्यवसाय प्रमाणपत्र और मेन्यू फ़ोटो सहित) और विज्ञापन अनुरोध तुरंत मिट जाएँगे और वापस नहीं आ सकेंगे। मंज़ूर हो चुकी दुकानें नक्शे पर रहेंगी, पर इस खाते से उनका संबंध टूट जाएगा। भुगतान रिकॉर्ड कानून द्वारा तय अवधि तक रखे जाएँगे।';

  @override
  String get deleteAccountDone => 'आपका खाता हटा दिया गया है।';

  @override
  String get deleteAccountFailed => 'खाता हटाया नहीं जा सका। कृपया थोड़ी देर बाद फिर कोशिश करें।';

  @override
  String get privacyPolicy => 'गोपनीयता नीति';

  @override
  String get termsOfUse => 'उपयोग की शर्तें';

  @override
  String get support => 'सहायता';

  @override
  String get signOut => 'लॉग आउट';

  @override
  String get adInquiry => 'कूपन और Instagram विज्ञापन पूछताछ';

  @override
  String loggedInAs(String email) {
    return '$email से लॉग इन है';
  }

  @override
  String get payTitle => 'स्पॉन्सर्ड जगह';

  @override
  String get chooseStore => 'कौन सी दुकान?';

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
  String get payOpening => 'ब्राउज़र में भुगतान पेज खुल गया है। भुगतान पूरा करके यहाँ लौट आएँ।';

  @override
  String get payWaiting => 'भुगतान की पुष्टि हो रही है…';

  @override
  String get payDone => 'भुगतान हो गया। आपकी स्पॉन्सर्ड जगह शुरू हो गई है।';

  @override
  String payFailed(String reason) {
    return 'भुगतान विफल: $reason';
  }

  @override
  String get payNeedStore => 'पहले दुकान दर्ज करें और मंज़ूरी लें।';

  @override
  String get payTestNote => 'अभी टेस्ट भुगतान मोड है (कोई असली शुल्क नहीं)।';

  @override
  String get priceOnRequest => 'बात करके तय';

  @override
  String get sponsorExplain => 'स्पॉन्सर्ड दुकानें खोज और \"आपके लिए\" सुझावों में पहले दिखती हैं और हमेशा \"स्पॉन्सर्ड\" लिखा रहता है। ग्राहकों की रेटिंग से इन्हें नहीं मिलाया जाता।';

  @override
  String get searchHint => 'दुकान, मेन्यू, इलाका या स्टेशन';

  @override
  String get placesHeader => 'जगहें';

  @override
  String get storesHeader => 'दुकानें';

  @override
  String get noStoresYet => 'अभी कोई मेल खाती दुकान नहीं है';

  @override
  String searchNothing(String q) {
    return '\"$q\" के लिए कोई नतीजा नहीं';
  }

  @override
  String get filterHonbap => 'अकेले खाना';

  @override
  String get filterHonsul => 'अकेले पीना';

  @override
  String get reset => 'रीसेट';

  @override
  String get registerMyStore => 'मेरी दुकान दर्ज करें';

  @override
  String get sponsored => 'स्पॉन्सर्ड';

  @override
  String get visitedBefore => 'पहले गए थे';

  @override
  String menuMatch(String menu) {
    return 'मेन्यू: $menu';
  }

  @override
  String get mapNeedsKey => 'नक्शा यहाँ देखने के लिए Naver Map Client ID जोड़ें।\n(--dart-define-from-file=config/dart_defines.json)';

  @override
  String get promise => 'अकेले के लिए वादा';

  @override
  String get soloMenu => 'एक व्यक्ति का मेन्यू';

  @override
  String get approx => 'लगभग ';

  @override
  String get estimateNote => '\"लगभग\" वाली कीमतें अनुमान हैं, जिनकी दुकान ने अभी पुष्टि नहीं की है। असली कीमत अलग हो सकती है।';

  @override
  String get ourRatings => 'ग्राहकों की रेटिंग';

  @override
  String get naverReviews => 'Naver रिव्यू देखें';

  @override
  String get directions => 'रास्ता';

  @override
  String get didYouVisit => 'यहाँ गए थे?';

  @override
  String get myRating => 'मेरी रेटिंग (बदलने के लिए टैप करें)';

  @override
  String get markVisited => '\"गए\" में दर्ज करें';

  @override
  String get markedVisited => '\"गए\" में दर्ज (हटाने के लिए टैप करें)';

  @override
  String get visitedSaved => '\"गए\" में दर्ज हो गया';

  @override
  String get visitedRemoved => 'रिकॉर्ड हटा दिया';

  @override
  String get reportButton => 'अकेले के लिए ठीक नहीं या बंद हो गई';

  @override
  String get reportWhat => 'क्या दिक्कत थी?';

  @override
  String reportDone(String reason, int n) {
    return 'रिपोर्ट मिली ($reason, अब तक $n)। जाँचकर अपडेट करेंगे।';
  }

  @override
  String get preCertCandidate => 'यह दुकान अभी प्रमाणित नहीं है। लोग इसे \"अकेले खाना-पीना\" से खोजते हैं, इसलिए विकल्प के रूप में दिखाई गई है। गलत हो तो नीचे बताएँ।';

  @override
  String get preCertFranchise => 'यह दुकान अभी प्रमाणित नहीं है, पर यहाँ अकेले ग्राहक आम हैं।';

  @override
  String get seat => 'सीट';

  @override
  String get seatPromise => 'कहीं भी बैठ सकते हैं';

  @override
  String get meal => 'खाना';

  @override
  String get mealPromise => 'एक व्यक्ति का भी पूरा खाना';

  @override
  String get sameForSolo => 'अकेले का ऑर्डर भी वैसा ही मिलता है';

  @override
  String get service => 'सेवा';

  @override
  String get servicePromise => 'कोई दबाव नहीं';

  @override
  String get headsUp => 'पहले से सूचना: {note}';

  @override
  String get noRatingsYet => 'अभी कोई रेटिंग नहीं';

  @override
  String ratingLine(String avg, int n) {
    return '$avg · $n रेटिंग';
  }

  @override
  String howWasIt(String name) {
    return '$name कैसा लगा?';
  }

  @override
  String get tapOnce => 'बस एक बार टैप करें। पहली रेटिंग पर 100p मिलेंगे।';

  @override
  String get later => 'बाद में';

  @override
  String get recTitle => 'आज अकेले कहाँ खाएँगे?';

  @override
  String get recSub => '3 km के अंदर आपकी आम कीमत, दूरी, रेटिंग और जहाँ आप जा चुके हैं, सब देखकर।';

  @override
  String get surpriseButton => 'पता नहीं क्या खाऊँ';

  @override
  String get byScore => 'स्कोर के हिसाब से';

  @override
  String get all => 'सभी';

  @override
  String recError(String error) {
    return 'सुझाव लोड नहीं हो सके: $error';
  }

  @override
  String get recEmpty => 'आस-पास अभी कोई दुकान दर्ज नहीं है';

  @override
  String get profileTitle => 'आप जैसे लोग कहाँ जाते हैं, यह भी देखें (वैकल्पिक)';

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
  String get visits => 'गए';

  @override
  String get badge => 'बैज';

  @override
  String get notYet => 'अभी नहीं';

  @override
  String get pointsNote => 'हर दुकान की पहली रेटिंग पर 100p, और 5 · 20 · 50 रेटिंग पर बैज और बोनस।';

  @override
  String get favorites => 'मेरी पसंदीदा जगहें (👍 और ऊपर)';

  @override
  String get favoritesEmpty => 'अभी कुछ नहीं। जिस दुकान में गए, उसे 👍 दें, वह यहाँ दिखेगी।';

  @override
  String get notAgain => 'दोबारा नहीं';

  @override
  String get visitsHeader => 'गए (GPS से अपने-आप)';

  @override
  String get visitsNote => 'ऐप खुला रहते हुए सबसे पास की दुकान दर्ज होती है। गलत जगह? ✕ टैप करें — वह सर्वर से भी हट जाएगी।';

  @override
  String get auto => 'अपने-आप';

  @override
  String get manual => 'खुद';

  @override
  String get areYouOwner => 'क्या आप दुकान के मालिक हैं?';

  @override
  String get ownerArea => 'मालिक पेज';

  @override
  String get adRequest => 'विज्ञापन अनुरोध';

  @override
  String get registerTitle => 'मेरी दुकान दर्ज करें';

  @override
  String get myRegistrations => 'मेरे अनुरोध';

  @override
  String get promise3 => 'अकेले के लिए 3 वादे';

  @override
  String get promise3Body => '① कोई भी सीट, अकेले ग्राहक का स्वागत ② एक व्यक्ति का भी पूरा खाना (जो बदले, पहले बताएँ) ③ कोई दबाव नहीं';

  @override
  String get storeName => 'दुकान का नाम';

  @override
  String get phoneOptional => 'फ़ोन (वैकल्पिक)';

  @override
  String get kind => 'प्रकार';

  @override
  String get cuisinesMulti => 'खाने का प्रकार (कई चुन सकते हैं)';

  @override
  String get drinksMulti => 'पेय (कई चुन सकते हैं)';

  @override
  String get seatQuestion => 'सीट — भीड़ में क्या आप अकेले ग्राहक से मेज़ साझा करने को कह सकते हैं?';

  @override
  String get shareNoteHint => 'कब और कौन सी मेज़ (जैसे: सप्ताह के दिन दोपहर, 4 सीट वाली)';

  @override
  String get soloNoteHint => 'अकेले के ऑर्डर में क्या बदलता है (जैसे: 4 साइड डिश → 3)। कुछ नहीं तो खाली छोड़ें';

  @override
  String get bizDocRequired => 'व्यवसाय पंजीकरण प्रमाणपत्र की फ़ोटो (ज़रूरी)';

  @override
  String get bizDocNote => 'फ़ोटो सर्वर पर अपलोड होती है, जहाँ पंजीकरण नंबर, दुकान का नाम और मालिक का नाम अपने-आप पढ़कर राष्ट्रीय कर सेवा की जानकारी से मिलाया जाता है और फिर मंज़ूरी दी जाती है। फ़ोटो निजी रखी जाती है, सिर्फ़ इस जाँच में इस्तेमाल होती है, और खाता हटाने पर हट जाती है।';

  @override
  String get bizDocUpload => 'व्यवसाय प्रमाणपत्र अपलोड करें';

  @override
  String get menuPhotosOptional => 'मेन्यू की फ़ोटो (वैकल्पिक, कई)';

  @override
  String get menuPhotosNote => 'हम मेन्यू और कीमतें पढ़कर \"एक व्यक्ति का मेन्यू\" और सुझावों में इस्तेमाल करते हैं।';

  @override
  String get submitRegister => 'अनुरोध भेजें';

  @override
  String get registering => 'अपलोड हो रहा है…';

  @override
  String get registerFree => 'पंजीकरण मुफ़्त है। जब दुकान पर तय संख्या में रेटिंग हो जाएँ, तब शुल्क लग सकता है — आपको पहले से बताया जाएगा।';

  @override
  String get needNameAndDoc => 'दुकान का नाम और व्यवसाय प्रमाणपत्र की फ़ोटो ज़रूरी है';

  @override
  String get accepted => 'मिल गया';

  @override
  String get acceptedBody => 'व्यवसाय प्रमाणपत्र की जाँच के बाद आम तौर पर कुछ ही मिनटों में दुकान नक्शे पर आ जाती है। नतीजा नीचे \"मेरे अनुरोध\" में देखें।';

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
  String get regPending => 'जाँच जारी · आम तौर पर कुछ मिनट लगते हैं';

  @override
  String get adTitle => 'विज्ञापन अनुरोध';

  @override
  String get adWhich => 'आपको कौन सा विज्ञापन चाहिए?';

  @override
  String get adPlanTopLocal => 'मोहल्ले की साझा स्पॉन्सर्ड जगह';

  @override
  String get adPlanTopLocalDesc => 'पास की 5–10 दुकानें बारी-बारी से \"क्या खाऊँ?\" और खोज में सबसे ऊपर दिखती हैं। सबसे सस्ता।';

  @override
  String get adPlanTopSolo => 'अकेली स्पॉन्सर्ड जगह';

  @override
  String get adPlanTopSoloDesc => 'सिर्फ़ आपकी दुकान खोज और \"आपके लिए\" सुझावों में सबसे ऊपर, \"स्पॉन्सर्ड\" निशान के साथ।';

  @override
  String get adPlanCoupon => 'छूट कूपन';

  @override
  String get adPlanCouponDesc => 'आपकी दुकान के पेज पर कूपन, जिसे ग्राहक रिव्यू पॉइंट से ले सकते हैं।';

  @override
  String get adPlanInsta => 'Instagram स्थानीय विज्ञापन';

  @override
  String get adPlanInstaDesc => 'हम आपके लिए \"○○ इलाके में अकेले खाने-पीने की अच्छी जगह\" जैसा स्थानीय विज्ञापन बनाकर चलाते हैं।';

  @override
  String get period => 'अवधि';

  @override
  String get contact => 'संपर्क (फ़ोन या ईमेल)';

  @override
  String get noteOptional => 'संदेश (वैकल्पिक)';

  @override
  String get submit => 'भेजें';

  @override
  String get sending => 'भेजा जा रहा है…';

  @override
  String get adNote => 'स्पॉन्सर्ड दुकानों पर \"स्पॉन्सर्ड\" लिखा होता है और उन्हें ग्राहक रेटिंग या प्रमाणन रैंक से नहीं मिलाया जाता। कीमत संपर्क के बाद बताई जाएगी।';

  @override
  String get adAccepted => 'अनुरोध भेज दिया';

  @override
  String get adAcceptedBody => 'हम एक दिन के अंदर संपर्क करके कीमत और शुरू होने की तारीख तय करेंगे, और तभी भुगतान के बारे में बताएँगे।';

  @override
  String get adNeedNameContact => 'कृपया दुकान का नाम और संपर्क लिखें';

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
    return '$kind OK';
  }

  @override
  String badgeCandidate(String kind) {
    return '$kind विकल्प';
  }

  @override
  String get myLocation => 'मेरी लोकेशन';

  @override
  String get locationDenied => 'लोकेशन की अनुमति बंद है, इसलिए आपकी जगह पता नहीं चल सकती। सेटिंग में अनुमति दें।';

  @override
  String get locationOff => 'लोकेशन सेवा बंद है। सेटिंग में चालू करें।';

  @override
  String get locationFailed => 'आपकी लोकेशन नहीं मिली। थोड़ी देर बाद फिर टैप करें।';

  @override
  String get openSettings => 'सेटिंग खोलें';

  @override
  String get findNearby => 'आस-पास की जगहें खोजें';

  @override
  String get noStoresHint => 'नक्शा खिसकाएँ या फ़िल्टर कम करें।';

  @override
  String get deleteMyData => 'मेरे सभी रिकॉर्ड हटाएँ';

  @override
  String get deleteMyDataBody => 'आपकी रेटिंग, विज़िट, पॉइंट, लिंग और उम्र वर्ग सर्वर से पूरी तरह मिट जाएँगे और वापस नहीं आ सकेंगे।';

  @override
  String get deleteMyDataDone => 'आपके सभी रिकॉर्ड हटा दिए गए।';

  @override
  String get loadFailed => 'लोड नहीं हो सका। अपना कनेक्शन जाँचें।';

  @override
  String get ownerSignIn => 'मालिक लॉग इन / साइन अप';

  @override
  String get ownerGate => 'दुकान दर्ज करने और सँभालने के लिए लॉग इन करें। पंजीकरण मुफ़्त है।';

  @override
  String get agreeTerms => 'मैं उपयोग की शर्तों और गोपनीयता नीति से सहमत हूँ';

  @override
  String get needAgree => 'कृपया शर्तों और गोपनीयता नीति से सहमति दें।';

  @override
  String get soloMainLegend => '👍 = अकेले खाने के लिए अच्छी मुख्य डिश';

  @override
  String get noRatingsHint => 'अभी कोई रेटिंग नहीं। अगर आप गए थे, तो पहली रेटिंग दें।';

  @override
  String get navDefault => 'डिफ़ॉल्ट नक्शा';

  @override
  String get tooMany => 'बहुत ज़्यादा अनुरोध। कृपया थोड़ी देर बाद फिर कोशिश करें।';

  @override
  String get tierCertified => 'प्रमाणित';

  @override
  String get tierPartner => 'पार्टनर ब्रांड';

  @override
  String get tierFranchise => 'अकेले OK';

  @override
  String get tierCandidate => 'विकल्प';

  @override
  String get kindHonbap => 'अकेले खाना';

  @override
  String get kindHonsul => 'अकेले पीना';

  @override
  String get kindBoth => 'खाना और पीना';

  @override
  String get cuisineKorean => 'कोरियाई';

  @override
  String get cuisineChinese => 'चीनी';

  @override
  String get cuisineJapanese => 'जापानी';

  @override
  String get cuisineWestern => 'पश्चिमी';

  @override
  String get cuisineSnack => 'कोरियाई स्ट्रीट फ़ूड';

  @override
  String get cuisineMeat => 'BBQ और ग्रिल';

  @override
  String get cuisineChicken => 'चिकन';

  @override
  String get cuisineBurgerPizza => 'बर्गर और पिज़्ज़ा';

  @override
  String get cuisineAsian => 'एशियाई';

  @override
  String get cuisineCafe => 'कैफ़े और मिठाई';

  @override
  String get cuisineBar => 'बार';

  @override
  String get drinkSoju => 'सोजू';

  @override
  String get drinkBeer => 'बीयर';

  @override
  String get drinkMakgeolli => 'मक्गोली';

  @override
  String get drinkWine => 'वाइन';

  @override
  String get drinkWhisky => 'व्हिस्की';

  @override
  String get drinkSake => 'साके';

  @override
  String get drinkCocktail => 'कॉकटेल';

  @override
  String get reportNoSolo => 'अकेले के लिए ठीक नहीं';

  @override
  String get reportClosed => 'बंद हो गई';

  @override
  String get reportMoved => 'जगह बदल गई';

  @override
  String get reportOther => 'अन्य';

  @override
  String get shareNever => 'मेज़ साझा नहीं';

  @override
  String get shareBusyHours => 'सिर्फ़ भीड़ के समय मेज़ साझा';

  @override
  String get shareSometimes => 'मेज़ साझा करने को कह सकते हैं';

  @override
  String get rateTwoDown => 'दोबारा नहीं जाएँगे';

  @override
  String get rateOneDown => 'भूख लगी हो और कोई विकल्प न हो, तभी';

  @override
  String get rateOneUp => 'नियमित ग्राहक बनेंगे';

  @override
  String get rateTwoUp => 'दोस्त को लाएँगे। ऐसी जगहें चलती रहनी चाहिए';

  @override
  String get rateTwoDownShort => 'दोबारा नहीं';

  @override
  String get rateOneDownShort => 'कोई विकल्प न हो तो';

  @override
  String get rateOneUpShort => 'नियमित';

  @override
  String get rateTwoUpShort => 'दोस्त को लाएँगे';

  @override
  String get genderF => 'महिला';

  @override
  String get genderM => 'पुरुष';

  @override
  String get age10s => 'किशोर';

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
