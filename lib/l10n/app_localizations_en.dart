// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Honbap: Table for One';

  @override
  String get appShortName => 'Honbap';

  @override
  String get tabFind => 'Find';

  @override
  String get tabRecommend => 'For You';

  @override
  String get tabMy => 'My Log';

  @override
  String get tabOwner => 'Owner';

  @override
  String get language => 'Language';

  @override
  String get langSystem => 'System';

  @override
  String get langKo => '한국어';

  @override
  String get langEn => 'English';

  @override
  String get cancel => 'Cancel';

  @override
  String get confirm => 'OK';

  @override
  String get close => 'Close';

  @override
  String get retry => 'Retry';

  @override
  String get onboardTitle => 'Only places that welcome solo diners';

  @override
  String get onboardSub =>
      'Certified stores promised these three things. Other stores are candidates that look good for solo diners.';

  @override
  String get principleSeatTitle => 'Any seat';

  @override
  String get principleSeatBody =>
      'Solo diners can take a 2- or 4-seat table when it\'s free. Stores that may ask you to share a table say so up front.';

  @override
  String get principleMealTitle => 'A proper single portion';

  @override
  String get principleMealBody =>
      'Single portions are welcome. Stores that serve fewer side dishes say so up front.';

  @override
  String get principleRespectTitle => 'No pressure';

  @override
  String get principleRespectBody => 'Nobody rushes you or asks you to move.';

  @override
  String get onboardLocation =>
      'Allow location to get picks nearby. While the app is open, staying 10+ minutes near a store logs it as \"visited\" — you can delete any visit in My Log.';

  @override
  String get start => 'Get started';

  @override
  String get roleTitle => 'How will you use the app?';

  @override
  String get roleCustomer => 'I\'m a diner';

  @override
  String get roleCustomerBody =>
      'No sign-up. Ratings and visits are stored on our server under an anonymous device ID, and you can delete them all in My Log.';

  @override
  String get roleOwner => 'Store owner sign in';

  @override
  String get roleOwnerBody =>
      'Register your store with your business license and manage your menu and QR codes.';

  @override
  String get ownerLoginTitle => 'Owner sign in';

  @override
  String get ownerSignupTitle => 'Owner sign up';

  @override
  String get email => 'Email';

  @override
  String get password => 'Password';

  @override
  String get passwordHint => '8+ characters';

  @override
  String get ownerName => 'Name or store name';

  @override
  String get phone => 'Phone';

  @override
  String get signIn => 'Sign in';

  @override
  String get signUp => 'Sign up';

  @override
  String get switchToSignup => 'No account yet · Sign up';

  @override
  String get switchToLogin => 'Already have an account · Sign in';

  @override
  String get loginFailed => 'Wrong email or password';

  @override
  String get emailExists => 'This email is already registered';

  @override
  String authFailed(String error) {
    return 'Could not sign in: $error';
  }

  @override
  String get ownerTerms =>
      'By signing up you agree that your business details are checked with the National Tax Service.';

  @override
  String get ownerHomeTitle => 'Owner';

  @override
  String get howItWorks =>
      'Register your store (free) → your business certificate is checked automatically → once approved it appears on the map as a certified solo-friendly store.';

  @override
  String get myStores => 'My stores';

  @override
  String get noStores =>
      'No stores yet. Upload a photo of your business license and you\'re listed within minutes.';

  @override
  String get registerStore => 'Register a store';

  @override
  String get free => 'Free';

  @override
  String get sponsorBuy => 'Buy a sponsored slot';

  @override
  String sponsoredUntil(String date) {
    return 'Sponsored until $date';
  }

  @override
  String get notSponsored => 'Not sponsored';

  @override
  String get registrationsHeader => 'Registration requests';

  @override
  String get ordersHeader => 'Payments';

  @override
  String get orderPaid => 'Paid';

  @override
  String get orderPending => 'Pending';

  @override
  String get orderFailed => 'Failed';

  @override
  String get deleteAccount => 'Delete account';

  @override
  String get deleteAccountBody =>
      'Your email, password, name, phone number, registration requests (including business certificate and menu photos) and ad requests are erased immediately and cannot be restored. Approved stores stay on the map but are no longer linked to this account. Payment records are kept for the period required by law.';

  @override
  String get deleteAccountDone => 'Your account has been deleted.';

  @override
  String get deleteAccountFailed =>
      'Could not delete the account. Please try again shortly.';

  @override
  String get privacyPolicy => 'Privacy';

  @override
  String get termsOfUse => 'Terms';

  @override
  String get support => 'Support';

  @override
  String get signOut => 'Sign out';

  @override
  String get adInquiry => 'Coupon & Instagram ads inquiry';

  @override
  String loggedInAs(String email) {
    return 'Signed in as $email';
  }

  @override
  String get payTitle => 'Sponsored slot';

  @override
  String get chooseStore => 'Which store?';

  @override
  String get chooseProduct => 'Product';

  @override
  String get duration => 'Duration';

  @override
  String monthsN(int n) {
    return '$n mo';
  }

  @override
  String perMonth(String price) {
    return '$price/mo';
  }

  @override
  String total(String amount) {
    return 'Total $amount';
  }

  @override
  String get payNow => 'Pay';

  @override
  String get payOpening =>
      'The payment page opened in your browser. Come back here when you\'re done.';

  @override
  String get payWaiting => 'Waiting for payment…';

  @override
  String get payDone => 'Paid. Your sponsored slot is live.';

  @override
  String payFailed(String reason) {
    return 'Payment failed: $reason';
  }

  @override
  String get payNeedStore => 'Register and get a store approved first.';

  @override
  String get payTestNote => 'Test payment mode — no real charge.';

  @override
  String get priceOnRequest => 'On request';

  @override
  String get sponsorExplain =>
      'Sponsored stores appear first in search and For You picks, always marked \"Sponsored\". Diner ratings are never mixed with it.';

  @override
  String get searchHint => 'Store, menu, area or station';

  @override
  String get placesHeader => 'Places';

  @override
  String get storesHeader => 'Stores';

  @override
  String get noStoresYet => 'No stores match yet';

  @override
  String searchNothing(String q) {
    return 'No results for \"$q\"';
  }

  @override
  String get filterHonbap => 'Solo meal';

  @override
  String get filterHonsul => 'Solo drink';

  @override
  String get reset => 'Reset';

  @override
  String get registerMyStore => 'Register my store';

  @override
  String get sponsored => 'Sponsored';

  @override
  String get visitedBefore => 'Been here';

  @override
  String menuMatch(String menu) {
    return 'Menu: $menu';
  }

  @override
  String get mapNeedsKey =>
      'Add the Naver Map Client ID to see the map here.\n(--dart-define-from-file=config/dart_defines.json)';

  @override
  String get promise => 'Solo promise';

  @override
  String get soloMenu => 'Solo menu';

  @override
  String get approx => 'approx. ';

  @override
  String get estimateNote =>
      'Prices marked \"approx.\" are estimates not yet confirmed by the store. Actual prices may differ.';

  @override
  String get ourRatings => 'Diner ratings';

  @override
  String get naverReviews => 'Naver reviews';

  @override
  String get directions => 'Directions';

  @override
  String get didYouVisit => 'Been here?';

  @override
  String get myRating => 'My rating (tap to change)';

  @override
  String get markVisited => 'Mark as visited';

  @override
  String get markedVisited => 'Marked visited (tap to remove)';

  @override
  String get visitedSaved => 'Saved as visited';

  @override
  String get visitedRemoved => 'Visit removed';

  @override
  String get reportButton => 'Not solo-friendly, or closed';

  @override
  String get reportWhat => 'What was wrong?';

  @override
  String reportDone(String reason, int n) {
    return 'Reported ($reason, $n so far). We\'ll check and update.';
  }

  @override
  String get preCertCandidate =>
      'Not certified yet. Shown as a candidate because people search it with \"solo dining\". Tell us below if that\'s wrong.';

  @override
  String get preCertFranchise =>
      'Not certified yet, but solo diners are common here.';

  @override
  String get seat => 'Seat';

  @override
  String get seatPromise => 'Sit anywhere';

  @override
  String get meal => 'Meal';

  @override
  String get mealPromise => 'A proper single portion';

  @override
  String get sameForSolo => 'Solo orders are served the same';

  @override
  String get service => 'Service';

  @override
  String get servicePromise => 'No pressure';

  @override
  String headsUp(Object note) {
    return 'Heads-up: $note';
  }

  @override
  String get noRatingsYet => 'No ratings yet';

  @override
  String ratingLine(String avg, int n) {
    return '$avg · $n ratings';
  }

  @override
  String howWasIt(String name) {
    return 'How was $name?';
  }

  @override
  String get tapOnce => 'Just one tap. First rating earns 100p.';

  @override
  String get later => 'Later';

  @override
  String get recTitle => 'Where will you eat alone today?';

  @override
  String get recSub =>
      'Within 3 km we weigh your usual price range, distance, ratings and places you\'ve been.';

  @override
  String get surpriseButton => 'Surprise me';

  @override
  String get byScore => 'By score';

  @override
  String get all => 'All';

  @override
  String recError(String error) {
    return 'Could not load picks: $error';
  }

  @override
  String get recEmpty => 'No stores registered nearby yet';

  @override
  String get profileTitle => 'See where people like you go (optional)';

  @override
  String get similarTooltip => 'Picks from people like me';

  @override
  String soloMenuPrice(String price) {
    return 'solo menu approx. $price';
  }

  @override
  String get myTitle => 'My solo log';

  @override
  String get points => 'Points';

  @override
  String get ratings => 'Ratings';

  @override
  String get visits => 'Visited';

  @override
  String get badge => 'Badge';

  @override
  String get notYet => 'none';

  @override
  String get pointsNote =>
      '100p for your first rating of each store, badges and bonuses at 5 · 20 · 50 ratings.';

  @override
  String get favorites => 'My regulars (👍 and up)';

  @override
  String get favoritesEmpty =>
      'Nothing yet. Give 👍 to a store you visited and it shows up here.';

  @override
  String get notAgain => 'Not again';

  @override
  String get visitsHeader => 'Visited (auto by GPS)';

  @override
  String get visitsNote =>
      'Logged while the app is open, using the nearest store. Wrong place? Tap ✕ — it is deleted from the server too.';

  @override
  String get auto => 'auto';

  @override
  String get manual => 'manual';

  @override
  String get areYouOwner => 'Are you a store owner?';

  @override
  String get ownerArea => 'Owner page';

  @override
  String get adRequest => 'Request ads';

  @override
  String get registerTitle => 'Register my store';

  @override
  String get myRegistrations => 'My requests';

  @override
  String get promise3 => 'The three solo promises';

  @override
  String get promise3Body =>
      '① Solo diners welcome at any seat ② A proper single portion (say what changes up front) ③ No pressure';

  @override
  String get storeName => 'Store name';

  @override
  String get phoneOptional => 'Phone (optional)';

  @override
  String get kind => 'Type';

  @override
  String get cuisinesMulti => 'Cuisine (pick several)';

  @override
  String get drinksMulti => 'Drinks (pick several)';

  @override
  String get seatQuestion =>
      'Seats — might you ask solo diners to share a table when busy?';

  @override
  String get shareNoteHint =>
      'When and which tables (e.g. weekday lunch, 4-seat tables)';

  @override
  String get soloNoteHint =>
      'What changes for a solo order (e.g. 4 sides → 3). Leave empty if nothing';

  @override
  String get bizDocRequired => 'Business license photo (required)';

  @override
  String get bizDocNote =>
      'The photo is uploaded and read automatically on our server (registration number, name, owner), then matched with the National Tax Service. It is stored privately, used only for this check, and deleted when you delete your account.';

  @override
  String get bizDocUpload => 'Upload business license';

  @override
  String get menuPhotosOptional => 'Menu photos (optional, several)';

  @override
  String get menuPhotosNote =>
      'We read menu names and prices for the \"solo menu\" and picks.';

  @override
  String get submitRegister => 'Submit';

  @override
  String get registering => 'Uploading…';

  @override
  String get registerFree =>
      'Registration is free. Once a store collects a certain number of ratings we may introduce a fee — you\'ll be told in advance.';

  @override
  String get needNameAndDoc =>
      'Store name and business license photo are required';

  @override
  String get accepted => 'Received';

  @override
  String get acceptedBody =>
      'We check the business license and the store usually goes live within minutes. See \"My requests\" below for the result.';

  @override
  String registerFailed(String error) {
    return 'Could not submit: $error';
  }

  @override
  String get takePhoto => 'Take a photo';

  @override
  String get fromGallery => 'Choose from gallery';

  @override
  String get regApproved => 'Approved · on the map';

  @override
  String regRejected(String reason) {
    return 'Rejected · $reason';
  }

  @override
  String get regError => 'Checking (retrying after an error)';

  @override
  String get regPending => 'Checking · usually done in minutes';

  @override
  String get adTitle => 'Request ads';

  @override
  String get adWhich => 'Which ad do you want?';

  @override
  String get adPlanTopLocal => 'Neighborhood sponsored slot';

  @override
  String get adPlanTopLocalDesc =>
      '5–10 nearby stores rotate at the top of \"What should I eat?\" and search. Cheapest.';

  @override
  String get adPlanTopSolo => 'Solo sponsored slot';

  @override
  String get adPlanTopSoloDesc =>
      'Your store alone at the top of search and For You picks, marked \"Sponsored\".';

  @override
  String get adPlanCoupon => 'Discount coupon';

  @override
  String get adPlanCouponDesc =>
      'A coupon on your store page that diners redeem with review points.';

  @override
  String get adPlanInsta => 'Instagram local ads';

  @override
  String get adPlanInstaDesc =>
      'We create and run a geo-targeted Instagram campaign for you.';

  @override
  String get period => 'Period';

  @override
  String get contact => 'Contact (phone or email)';

  @override
  String get noteOptional => 'Note (optional)';

  @override
  String get submit => 'Submit';

  @override
  String get sending => 'Sending…';

  @override
  String get adNote =>
      'Sponsored stores are marked \"Sponsored\" and never mixed with diner ratings or certification rank. We\'ll quote the price when we call.';

  @override
  String get adAccepted => 'Request sent';

  @override
  String get adAcceptedBody =>
      'We\'ll contact you within a day to set the price and start date, and explain payment then.';

  @override
  String get adNeedNameContact => 'Please enter the store name and a contact';

  @override
  String adFailed(String error) {
    return 'Could not send: $error';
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
    return 'Solo-friendly';
  }

  @override
  String badgeCandidate(String kind) {
    return 'Unverified';
  }

  @override
  String get myLocation => 'My location';

  @override
  String get locationDenied =>
      'Location permission is off, so we can\'t find where you are. Allow it in Settings.';

  @override
  String get locationOff =>
      'Location services are turned off. Turn them on in Settings.';

  @override
  String get locationFailed =>
      'Couldn\'t get your location. Try again in a moment.';

  @override
  String get openSettings => 'Open Settings';

  @override
  String get findNearby => 'Find places nearby';

  @override
  String get noStoresHint => 'Try moving the map or using fewer filters.';

  @override
  String get deleteMyData => 'Delete all my records';

  @override
  String get deleteMyDataBody =>
      'Your ratings, visits, points, gender and age band are erased from our server and cannot be restored.';

  @override
  String get deleteMyDataDone => 'All your records were deleted.';

  @override
  String get loadFailed => 'Couldn\'t load. Check your connection.';

  @override
  String get ownerSignIn => 'Owner sign in';

  @override
  String get ownerGate =>
      'Sign in to register and manage your store. Registration is free.';

  @override
  String get agreeTerms => 'I agree to the Terms of Use and Privacy Policy';

  @override
  String get needAgree => 'Please agree to the Terms and Privacy Policy.';

  @override
  String get soloMainLegend => '👍 = a good main dish for one';

  @override
  String get noRatingsHint =>
      'No ratings yet. If you\'ve been here, leave the first one.';

  @override
  String get navDefault => 'Maps';

  @override
  String get tooMany => 'Too many requests. Please try again later.';

  @override
  String get reachWalk => 'Walk';

  @override
  String reachCar(int n) {
    return 'Drive $n min';
  }

  @override
  String get reachCarHour => 'Drive 1 hr';

  @override
  String etaCar(int n) {
    return '~$n min drive';
  }

  @override
  String etaWalk(int n) {
    return '~$n min walk';
  }

  @override
  String get navTransit => 'Transit & walking';

  @override
  String get navCar => 'Driving (navigation)';

  @override
  String get partnerRequest => 'Request partnership';

  @override
  String get partnerTitle => 'Partnership request';

  @override
  String get partnerIntro =>
      'Stores that promise the three principles get the \"Solo-friendly certified\" mark and a door sticker. It is free for now. The only document needed is a photo of your business registration certificate. We read the store name and address from it.';

  @override
  String get partnerP1 =>
      'Seating — solo diners can take any free seat. If we may ask to share a table, we say so in advance.';

  @override
  String get partnerP2 =>
      'Portions — we take single-portion orders. Any difference is stated on the menu and in the app.';

  @override
  String get partnerP3 =>
      'Service — no pressure, no rushing, the same welcome.';

  @override
  String get partnerPhone => 'Phone';

  @override
  String get partnerContact => 'Contact name';

  @override
  String get partnerNote => 'Note (optional)';

  @override
  String get partnerSubmit => 'Send request';

  @override
  String get partnerNeedAgree => 'Please agree to all three principles.';

  @override
  String partnerDone(String no) {
    return 'Request number $no\nOur team will review and approve it. Quote this number when you contact us.';
  }

  @override
  String get partnersHeader => 'Partnership requests';

  @override
  String get partnerPending => 'Under review';

  @override
  String get partnerApproved => 'Approved';

  @override
  String partnerRejected(String reason) {
    return 'On hold: $reason';
  }

  @override
  String get partnerFailed =>
      'Could not send the request. Please try again shortly.';

  @override
  String get partnerBizDoc => 'Business registration certificate';

  @override
  String get partnerBizHint => 'Take it straight on so the text is clear.';

  @override
  String get partnerNeedDoc =>
      'Please add the certificate photo and a phone number.';

  @override
  String get qrLink => 'Link QR stickers';

  @override
  String get qrIntro =>
      'Stick it on, then scan it here to link it to this store. For table stickers pick the number first; it goes up by one after each scan.';

  @override
  String get qrDoor => 'Door';

  @override
  String get qrTable => 'Table';

  @override
  String get qrCodeHint => '6-character sticker code (if the camera fails)';

  @override
  String get qrLinkManual => 'Link by code';

  @override
  String get qrNone => 'No stickers linked yet.';

  @override
  String get qrFail => 'Could not link. Please check the sticker code.';

  @override
  String qrLinked(String where, String code) {
    return 'Linked to $where ($code)';
  }

  @override
  String qrTableN(String n) {
    return 'Table $n';
  }

  @override
  String qrScans(String n, String m) {
    return '$n scans · $m in 30 days';
  }

  @override
  String get travelerMode => 'Traveler mode';

  @override
  String get travelerHint =>
      'Local specialties first, then Korean dishes most featured on food blogs.';

  @override
  String get googleReviews => 'Google Maps reviews';

  @override
  String get countryLabel => 'Where are you from? (optional)';

  @override
  String get ratingsByCountry => 'Ratings by nationality';

  @override
  String dishFind(String name) {
    return 'Find places serving $name';
  }

  @override
  String get dishKnownFor => 'Known for';

  @override
  String get dishKoreanName => 'Korean name';

  @override
  String get dishGuess =>
      'Guessed from the store name and category, so the actual menu may differ.';

  @override
  String get partnerStoreName => 'Store name';

  @override
  String get partnerBizLater =>
      'You can skip the certificate now and add it later.';

  @override
  String get partnerNeedName =>
      'Please enter the store name and a phone number.';

  @override
  String get partnerAddBiz => 'Add business certificate';

  @override
  String get partnerAddMenu => 'Add menu photos';

  @override
  String get partnerAttached => 'Uploaded.';

  @override
  String get closedNow => 'Closed now';

  @override
  String get openOnly => 'Show open places only';

  @override
  String showClosed(int n) {
    return 'Also show $n closed places';
  }

  @override
  String continueWith(String name) {
    return 'Continue with $name';
  }

  @override
  String get orEmail => 'or use email';

  @override
  String get socialAgree =>
      'By continuing you agree to the Terms of Use and Privacy Policy.';

  @override
  String get loginCancelled => 'Sign-in was cancelled.';

  @override
  String get viewAsGuest => 'See how guests see it';

  @override
  String get ownerAlsoGuest =>
      'Your owner account works as a guest account too — the Find, Picks and My Log tabs are all yours.';

  @override
  String get menuManage => 'Menu & translation';

  @override
  String get menuIntro =>
      'Add your dishes and prices. We look each name up in our food dictionary and show it to guests in 30 languages.';

  @override
  String get menuAdd => 'Add item';

  @override
  String get menuEdit => 'Edit item';

  @override
  String get menuName => 'Name (in Korean)';

  @override
  String get menuPrice => 'Price (won)';

  @override
  String get menuEnName => 'English name (optional)';

  @override
  String get menuEnHint =>
      'Fill this in if the translation looks wrong or is missing.';

  @override
  String get menuSolo => 'OK for one';

  @override
  String get menuSide => 'Side or drink';

  @override
  String get menuSave => 'Save and translate';

  @override
  String get menuSaved => 'Saved.';

  @override
  String get menuUnsaved => 'You have changes that are not saved yet.';

  @override
  String get menuEmpty => 'No items yet. Add your first dish.';

  @override
  String get menuPreviewLang => 'Preview language';

  @override
  String get menuHowDict => 'Dictionary';

  @override
  String get menuHowPart => 'Please check';

  @override
  String get menuHowOwner => 'Your wording';

  @override
  String get menuHowRoman => 'Sound only';

  @override
  String get menuHowHelp =>
      'Items marked “Please check” or “Sound only” were not found exactly in the dictionary. Tap the item and add an English name.';

  @override
  String get menuOpenGuest => 'Guest menu';

  @override
  String get menuOpenPrint => 'Print menu (PDF)';

  @override
  String get menuNeedQr => 'Make a QR first — the menu opens from its link.';

  @override
  String get menuBadInput => 'Enter a name and a price.';

  @override
  String menuSaveFail(String reason) {
    return 'Could not save. $reason';
  }

  @override
  String get menuDelete => 'Delete';

  @override
  String get menuDone => 'Done';

  @override
  String get qrMake => 'Make a QR';

  @override
  String get qrMakeIntro =>
      'Make a QR for the door or for each table and print it yourself. Guests scan it to read your menu in their own language.';

  @override
  String qrMakeButton(String where) {
    return 'Make a QR for $where';
  }

  @override
  String get qrMadeNone => 'No QR yet.';

  @override
  String get qrOpenImage => 'Open QR image';

  @override
  String get qrCopy => 'Copy link';

  @override
  String get qrCopied => 'Copied.';

  @override
  String get qrMakeFail => 'Could not make a QR. Please try again.';
}
