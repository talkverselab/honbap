import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_de.dart';
import 'app_localizations_el.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fa.dart';
import 'app_localizations_fil.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_hu.dart';
import 'app_localizations_id.dart';
import 'app_localizations_it.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_kk.dart';
import 'app_localizations_km.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_lo.dart';
import 'app_localizations_mn.dart';
import 'app_localizations_ms.dart';
import 'app_localizations_my.dart';
import 'app_localizations_nl.dart';
import 'app_localizations_pl.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_th.dart';
import 'app_localizations_tr.dart';
import 'app_localizations_uz.dart';
import 'app_localizations_vi.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('de'),
    Locale('el'),
    Locale('en'),
    Locale('es'),
    Locale('fa'),
    Locale('fil'),
    Locale('fr'),
    Locale('hi'),
    Locale('hu'),
    Locale('id'),
    Locale('it'),
    Locale('ja'),
    Locale('kk'),
    Locale('km'),
    Locale('ko'),
    Locale('lo'),
    Locale('mn'),
    Locale('ms'),
    Locale('my'),
    Locale('nl'),
    Locale('pl'),
    Locale('pt'),
    Locale('ru'),
    Locale('th'),
    Locale('tr'),
    Locale('uz'),
    Locale('vi'),
    Locale('zh'),
    Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Honbap: Table for One'**
  String get appTitle;

  /// No description provided for @appShortName.
  ///
  /// In en, this message translates to:
  /// **'Honbap'**
  String get appShortName;

  /// No description provided for @tabFind.
  ///
  /// In en, this message translates to:
  /// **'Find'**
  String get tabFind;

  /// No description provided for @tabRecommend.
  ///
  /// In en, this message translates to:
  /// **'For You'**
  String get tabRecommend;

  /// No description provided for @tabMy.
  ///
  /// In en, this message translates to:
  /// **'My Log'**
  String get tabMy;

  /// No description provided for @tabOwner.
  ///
  /// In en, this message translates to:
  /// **'Owner'**
  String get tabOwner;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @langSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get langSystem;

  /// No description provided for @langKo.
  ///
  /// In en, this message translates to:
  /// **'한국어'**
  String get langKo;

  /// No description provided for @langEn.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get langEn;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get confirm;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @onboardTitle.
  ///
  /// In en, this message translates to:
  /// **'Only places that welcome solo diners'**
  String get onboardTitle;

  /// No description provided for @onboardSub.
  ///
  /// In en, this message translates to:
  /// **'Certified stores promised these three things. Other stores are candidates that look good for solo diners.'**
  String get onboardSub;

  /// No description provided for @principleSeatTitle.
  ///
  /// In en, this message translates to:
  /// **'Any seat'**
  String get principleSeatTitle;

  /// No description provided for @principleSeatBody.
  ///
  /// In en, this message translates to:
  /// **'Solo diners can take a 2- or 4-seat table when it\'s free. Stores that may ask you to share a table say so up front.'**
  String get principleSeatBody;

  /// No description provided for @principleMealTitle.
  ///
  /// In en, this message translates to:
  /// **'A proper single portion'**
  String get principleMealTitle;

  /// No description provided for @principleMealBody.
  ///
  /// In en, this message translates to:
  /// **'Single portions are welcome. Stores that serve fewer side dishes say so up front.'**
  String get principleMealBody;

  /// No description provided for @principleRespectTitle.
  ///
  /// In en, this message translates to:
  /// **'No pressure'**
  String get principleRespectTitle;

  /// No description provided for @principleRespectBody.
  ///
  /// In en, this message translates to:
  /// **'Nobody rushes you or asks you to move.'**
  String get principleRespectBody;

  /// No description provided for @onboardLocation.
  ///
  /// In en, this message translates to:
  /// **'Allow location to get picks nearby. While the app is open, staying 10+ minutes near a store logs it as \"visited\" — you can delete any visit in My Log.'**
  String get onboardLocation;

  /// No description provided for @start.
  ///
  /// In en, this message translates to:
  /// **'Get started'**
  String get start;

  /// No description provided for @roleTitle.
  ///
  /// In en, this message translates to:
  /// **'How will you use the app?'**
  String get roleTitle;

  /// No description provided for @roleCustomer.
  ///
  /// In en, this message translates to:
  /// **'I\'m a diner'**
  String get roleCustomer;

  /// No description provided for @roleCustomerBody.
  ///
  /// In en, this message translates to:
  /// **'No sign-up. Ratings and visits are stored on our server under an anonymous device ID, and you can delete them all in My Log.'**
  String get roleCustomerBody;

  /// No description provided for @roleOwner.
  ///
  /// In en, this message translates to:
  /// **'Store owner sign in'**
  String get roleOwner;

  /// No description provided for @roleOwnerBody.
  ///
  /// In en, this message translates to:
  /// **'Register your store with your business license and manage your menu and QR codes.'**
  String get roleOwnerBody;

  /// No description provided for @ownerLoginTitle.
  ///
  /// In en, this message translates to:
  /// **'Owner sign in'**
  String get ownerLoginTitle;

  /// No description provided for @ownerSignupTitle.
  ///
  /// In en, this message translates to:
  /// **'Owner sign up'**
  String get ownerSignupTitle;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @passwordHint.
  ///
  /// In en, this message translates to:
  /// **'8+ characters'**
  String get passwordHint;

  /// No description provided for @ownerName.
  ///
  /// In en, this message translates to:
  /// **'Name or store name'**
  String get ownerName;

  /// No description provided for @phone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get phone;

  /// No description provided for @signIn.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get signIn;

  /// No description provided for @signUp.
  ///
  /// In en, this message translates to:
  /// **'Sign up'**
  String get signUp;

  /// No description provided for @switchToSignup.
  ///
  /// In en, this message translates to:
  /// **'No account yet · Sign up'**
  String get switchToSignup;

  /// No description provided for @switchToLogin.
  ///
  /// In en, this message translates to:
  /// **'Already have an account · Sign in'**
  String get switchToLogin;

  /// No description provided for @loginFailed.
  ///
  /// In en, this message translates to:
  /// **'Wrong email or password'**
  String get loginFailed;

  /// No description provided for @emailExists.
  ///
  /// In en, this message translates to:
  /// **'This email is already registered'**
  String get emailExists;

  /// No description provided for @authFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not sign in: {error}'**
  String authFailed(String error);

  /// No description provided for @ownerTerms.
  ///
  /// In en, this message translates to:
  /// **'By signing up you agree that your business details are checked with the National Tax Service.'**
  String get ownerTerms;

  /// No description provided for @ownerHomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Owner'**
  String get ownerHomeTitle;

  /// No description provided for @howItWorks.
  ///
  /// In en, this message translates to:
  /// **'Register your store (free) → your business certificate is checked automatically → once approved it appears on the map as a certified solo-friendly store.'**
  String get howItWorks;

  /// No description provided for @myStores.
  ///
  /// In en, this message translates to:
  /// **'My stores'**
  String get myStores;

  /// No description provided for @noStores.
  ///
  /// In en, this message translates to:
  /// **'No stores yet. Upload a photo of your business license and you\'re listed within minutes.'**
  String get noStores;

  /// No description provided for @registerStore.
  ///
  /// In en, this message translates to:
  /// **'Register a store'**
  String get registerStore;

  /// No description provided for @free.
  ///
  /// In en, this message translates to:
  /// **'Free'**
  String get free;

  /// No description provided for @sponsorBuy.
  ///
  /// In en, this message translates to:
  /// **'Buy a sponsored slot'**
  String get sponsorBuy;

  /// No description provided for @sponsoredUntil.
  ///
  /// In en, this message translates to:
  /// **'Sponsored until {date}'**
  String sponsoredUntil(String date);

  /// No description provided for @notSponsored.
  ///
  /// In en, this message translates to:
  /// **'Not sponsored'**
  String get notSponsored;

  /// No description provided for @registrationsHeader.
  ///
  /// In en, this message translates to:
  /// **'Registration requests'**
  String get registrationsHeader;

  /// No description provided for @ordersHeader.
  ///
  /// In en, this message translates to:
  /// **'Payments'**
  String get ordersHeader;

  /// No description provided for @orderPaid.
  ///
  /// In en, this message translates to:
  /// **'Paid'**
  String get orderPaid;

  /// No description provided for @orderPending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get orderPending;

  /// No description provided for @orderFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get orderFailed;

  /// No description provided for @deleteAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete account'**
  String get deleteAccount;

  /// No description provided for @deleteAccountBody.
  ///
  /// In en, this message translates to:
  /// **'Your email, password, name, phone number, registration requests (including business certificate and menu photos) and ad requests are erased immediately and cannot be restored. Approved stores stay on the map but are no longer linked to this account. Payment records are kept for the period required by law.'**
  String get deleteAccountBody;

  /// No description provided for @deleteAccountDone.
  ///
  /// In en, this message translates to:
  /// **'Your account has been deleted.'**
  String get deleteAccountDone;

  /// No description provided for @deleteAccountFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not delete the account. Please try again shortly.'**
  String get deleteAccountFailed;

  /// No description provided for @privacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy'**
  String get privacyPolicy;

  /// No description provided for @termsOfUse.
  ///
  /// In en, this message translates to:
  /// **'Terms'**
  String get termsOfUse;

  /// No description provided for @support.
  ///
  /// In en, this message translates to:
  /// **'Support'**
  String get support;

  /// No description provided for @signOut.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get signOut;

  /// No description provided for @adInquiry.
  ///
  /// In en, this message translates to:
  /// **'Coupon & Instagram ads inquiry'**
  String get adInquiry;

  /// No description provided for @loggedInAs.
  ///
  /// In en, this message translates to:
  /// **'Signed in as {email}'**
  String loggedInAs(String email);

  /// No description provided for @payTitle.
  ///
  /// In en, this message translates to:
  /// **'Sponsored slot'**
  String get payTitle;

  /// No description provided for @chooseStore.
  ///
  /// In en, this message translates to:
  /// **'Which store?'**
  String get chooseStore;

  /// No description provided for @chooseProduct.
  ///
  /// In en, this message translates to:
  /// **'Product'**
  String get chooseProduct;

  /// No description provided for @duration.
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get duration;

  /// No description provided for @monthsN.
  ///
  /// In en, this message translates to:
  /// **'{n} mo'**
  String monthsN(int n);

  /// No description provided for @perMonth.
  ///
  /// In en, this message translates to:
  /// **'{price}/mo'**
  String perMonth(String price);

  /// No description provided for @total.
  ///
  /// In en, this message translates to:
  /// **'Total {amount}'**
  String total(String amount);

  /// No description provided for @payNow.
  ///
  /// In en, this message translates to:
  /// **'Pay'**
  String get payNow;

  /// No description provided for @payOpening.
  ///
  /// In en, this message translates to:
  /// **'The payment page opened in your browser. Come back here when you\'re done.'**
  String get payOpening;

  /// No description provided for @payWaiting.
  ///
  /// In en, this message translates to:
  /// **'Waiting for payment…'**
  String get payWaiting;

  /// No description provided for @payDone.
  ///
  /// In en, this message translates to:
  /// **'Paid. Your sponsored slot is live.'**
  String get payDone;

  /// No description provided for @payFailed.
  ///
  /// In en, this message translates to:
  /// **'Payment failed: {reason}'**
  String payFailed(String reason);

  /// No description provided for @payNeedStore.
  ///
  /// In en, this message translates to:
  /// **'Register and get a store approved first.'**
  String get payNeedStore;

  /// No description provided for @payTestNote.
  ///
  /// In en, this message translates to:
  /// **'Test payment mode — no real charge.'**
  String get payTestNote;

  /// No description provided for @priceOnRequest.
  ///
  /// In en, this message translates to:
  /// **'On request'**
  String get priceOnRequest;

  /// No description provided for @sponsorExplain.
  ///
  /// In en, this message translates to:
  /// **'Sponsored stores appear first in search and For You picks, always marked \"Sponsored\". Diner ratings are never mixed with it.'**
  String get sponsorExplain;

  /// No description provided for @searchHint.
  ///
  /// In en, this message translates to:
  /// **'Store, menu, area or station'**
  String get searchHint;

  /// No description provided for @placesHeader.
  ///
  /// In en, this message translates to:
  /// **'Places'**
  String get placesHeader;

  /// No description provided for @storesHeader.
  ///
  /// In en, this message translates to:
  /// **'Stores'**
  String get storesHeader;

  /// No description provided for @noStoresYet.
  ///
  /// In en, this message translates to:
  /// **'No stores match yet'**
  String get noStoresYet;

  /// No description provided for @searchNothing.
  ///
  /// In en, this message translates to:
  /// **'No results for \"{q}\"'**
  String searchNothing(String q);

  /// No description provided for @filterHonbap.
  ///
  /// In en, this message translates to:
  /// **'Solo meal'**
  String get filterHonbap;

  /// No description provided for @filterHonsul.
  ///
  /// In en, this message translates to:
  /// **'Solo drink'**
  String get filterHonsul;

  /// No description provided for @reset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get reset;

  /// No description provided for @registerMyStore.
  ///
  /// In en, this message translates to:
  /// **'Register my store'**
  String get registerMyStore;

  /// No description provided for @sponsored.
  ///
  /// In en, this message translates to:
  /// **'Sponsored'**
  String get sponsored;

  /// No description provided for @visitedBefore.
  ///
  /// In en, this message translates to:
  /// **'Been here'**
  String get visitedBefore;

  /// No description provided for @menuMatch.
  ///
  /// In en, this message translates to:
  /// **'Menu: {menu}'**
  String menuMatch(String menu);

  /// No description provided for @mapNeedsKey.
  ///
  /// In en, this message translates to:
  /// **'Add the Naver Map Client ID to see the map here.\n(--dart-define-from-file=config/dart_defines.json)'**
  String get mapNeedsKey;

  /// No description provided for @promise.
  ///
  /// In en, this message translates to:
  /// **'Solo promise'**
  String get promise;

  /// No description provided for @soloMenu.
  ///
  /// In en, this message translates to:
  /// **'Solo menu'**
  String get soloMenu;

  /// No description provided for @approx.
  ///
  /// In en, this message translates to:
  /// **'approx. '**
  String get approx;

  /// No description provided for @estimateNote.
  ///
  /// In en, this message translates to:
  /// **'Prices marked \"approx.\" are estimates not yet confirmed by the store. Actual prices may differ.'**
  String get estimateNote;

  /// No description provided for @ourRatings.
  ///
  /// In en, this message translates to:
  /// **'Diner ratings'**
  String get ourRatings;

  /// No description provided for @naverReviews.
  ///
  /// In en, this message translates to:
  /// **'Naver reviews'**
  String get naverReviews;

  /// No description provided for @directions.
  ///
  /// In en, this message translates to:
  /// **'Directions'**
  String get directions;

  /// No description provided for @didYouVisit.
  ///
  /// In en, this message translates to:
  /// **'Been here?'**
  String get didYouVisit;

  /// No description provided for @myRating.
  ///
  /// In en, this message translates to:
  /// **'My rating (tap to change)'**
  String get myRating;

  /// No description provided for @markVisited.
  ///
  /// In en, this message translates to:
  /// **'Mark as visited'**
  String get markVisited;

  /// No description provided for @markedVisited.
  ///
  /// In en, this message translates to:
  /// **'Marked visited (tap to remove)'**
  String get markedVisited;

  /// No description provided for @visitedSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved as visited'**
  String get visitedSaved;

  /// No description provided for @visitedRemoved.
  ///
  /// In en, this message translates to:
  /// **'Visit removed'**
  String get visitedRemoved;

  /// No description provided for @reportButton.
  ///
  /// In en, this message translates to:
  /// **'Not solo-friendly, or closed'**
  String get reportButton;

  /// No description provided for @reportWhat.
  ///
  /// In en, this message translates to:
  /// **'What was wrong?'**
  String get reportWhat;

  /// No description provided for @reportDone.
  ///
  /// In en, this message translates to:
  /// **'Reported ({reason}, {n} so far). We\'ll check and update.'**
  String reportDone(String reason, int n);

  /// No description provided for @preCertCandidate.
  ///
  /// In en, this message translates to:
  /// **'Not certified yet. Shown as a candidate because people search it with \"solo dining\". Tell us below if that\'s wrong.'**
  String get preCertCandidate;

  /// No description provided for @preCertFranchise.
  ///
  /// In en, this message translates to:
  /// **'Not certified yet, but solo diners are common here.'**
  String get preCertFranchise;

  /// No description provided for @seat.
  ///
  /// In en, this message translates to:
  /// **'Seat'**
  String get seat;

  /// No description provided for @seatPromise.
  ///
  /// In en, this message translates to:
  /// **'Sit anywhere'**
  String get seatPromise;

  /// No description provided for @meal.
  ///
  /// In en, this message translates to:
  /// **'Meal'**
  String get meal;

  /// No description provided for @mealPromise.
  ///
  /// In en, this message translates to:
  /// **'A proper single portion'**
  String get mealPromise;

  /// No description provided for @sameForSolo.
  ///
  /// In en, this message translates to:
  /// **'Solo orders are served the same'**
  String get sameForSolo;

  /// No description provided for @service.
  ///
  /// In en, this message translates to:
  /// **'Service'**
  String get service;

  /// No description provided for @servicePromise.
  ///
  /// In en, this message translates to:
  /// **'No pressure'**
  String get servicePromise;

  /// No description provided for @headsUp.
  ///
  /// In en, this message translates to:
  /// **'Heads-up: {note}'**
  String headsUp(Object note);

  /// No description provided for @noRatingsYet.
  ///
  /// In en, this message translates to:
  /// **'No ratings yet'**
  String get noRatingsYet;

  /// No description provided for @ratingLine.
  ///
  /// In en, this message translates to:
  /// **'{avg} · {n} ratings'**
  String ratingLine(String avg, int n);

  /// No description provided for @howWasIt.
  ///
  /// In en, this message translates to:
  /// **'How was {name}?'**
  String howWasIt(String name);

  /// No description provided for @tapOnce.
  ///
  /// In en, this message translates to:
  /// **'Just one tap. First rating earns 100p.'**
  String get tapOnce;

  /// No description provided for @later.
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get later;

  /// No description provided for @recTitle.
  ///
  /// In en, this message translates to:
  /// **'Where will you eat alone today?'**
  String get recTitle;

  /// No description provided for @recSub.
  ///
  /// In en, this message translates to:
  /// **'Within 3 km we weigh your usual price range, distance, ratings and places you\'ve been.'**
  String get recSub;

  /// No description provided for @surpriseButton.
  ///
  /// In en, this message translates to:
  /// **'Surprise me'**
  String get surpriseButton;

  /// No description provided for @byScore.
  ///
  /// In en, this message translates to:
  /// **'By score'**
  String get byScore;

  /// No description provided for @all.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get all;

  /// No description provided for @recError.
  ///
  /// In en, this message translates to:
  /// **'Could not load picks: {error}'**
  String recError(String error);

  /// No description provided for @recEmpty.
  ///
  /// In en, this message translates to:
  /// **'No stores registered nearby yet'**
  String get recEmpty;

  /// No description provided for @profileTitle.
  ///
  /// In en, this message translates to:
  /// **'See where people like you go (optional)'**
  String get profileTitle;

  /// No description provided for @similarTooltip.
  ///
  /// In en, this message translates to:
  /// **'Picks from people like me'**
  String get similarTooltip;

  /// No description provided for @soloMenuPrice.
  ///
  /// In en, this message translates to:
  /// **'solo menu approx. {price}'**
  String soloMenuPrice(String price);

  /// No description provided for @myTitle.
  ///
  /// In en, this message translates to:
  /// **'My solo log'**
  String get myTitle;

  /// No description provided for @points.
  ///
  /// In en, this message translates to:
  /// **'Points'**
  String get points;

  /// No description provided for @ratings.
  ///
  /// In en, this message translates to:
  /// **'Ratings'**
  String get ratings;

  /// No description provided for @visits.
  ///
  /// In en, this message translates to:
  /// **'Visited'**
  String get visits;

  /// No description provided for @badge.
  ///
  /// In en, this message translates to:
  /// **'Badge'**
  String get badge;

  /// No description provided for @notYet.
  ///
  /// In en, this message translates to:
  /// **'none'**
  String get notYet;

  /// No description provided for @pointsNote.
  ///
  /// In en, this message translates to:
  /// **'100p for your first rating of each store, badges and bonuses at 5 · 20 · 50 ratings.'**
  String get pointsNote;

  /// No description provided for @favorites.
  ///
  /// In en, this message translates to:
  /// **'My regulars (👍 and up)'**
  String get favorites;

  /// No description provided for @favoritesEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nothing yet. Give 👍 to a store you visited and it shows up here.'**
  String get favoritesEmpty;

  /// No description provided for @notAgain.
  ///
  /// In en, this message translates to:
  /// **'Not again'**
  String get notAgain;

  /// No description provided for @visitsHeader.
  ///
  /// In en, this message translates to:
  /// **'Visited (auto by GPS)'**
  String get visitsHeader;

  /// No description provided for @visitsNote.
  ///
  /// In en, this message translates to:
  /// **'Logged while the app is open, using the nearest store. Wrong place? Tap ✕ — it is deleted from the server too.'**
  String get visitsNote;

  /// No description provided for @auto.
  ///
  /// In en, this message translates to:
  /// **'auto'**
  String get auto;

  /// No description provided for @manual.
  ///
  /// In en, this message translates to:
  /// **'manual'**
  String get manual;

  /// No description provided for @areYouOwner.
  ///
  /// In en, this message translates to:
  /// **'Are you a store owner?'**
  String get areYouOwner;

  /// No description provided for @ownerArea.
  ///
  /// In en, this message translates to:
  /// **'Owner page'**
  String get ownerArea;

  /// No description provided for @adRequest.
  ///
  /// In en, this message translates to:
  /// **'Request ads'**
  String get adRequest;

  /// No description provided for @registerTitle.
  ///
  /// In en, this message translates to:
  /// **'Register my store'**
  String get registerTitle;

  /// No description provided for @myRegistrations.
  ///
  /// In en, this message translates to:
  /// **'My requests'**
  String get myRegistrations;

  /// No description provided for @promise3.
  ///
  /// In en, this message translates to:
  /// **'The three solo promises'**
  String get promise3;

  /// No description provided for @promise3Body.
  ///
  /// In en, this message translates to:
  /// **'① Solo diners welcome at any seat ② A proper single portion (say what changes up front) ③ No pressure'**
  String get promise3Body;

  /// No description provided for @storeName.
  ///
  /// In en, this message translates to:
  /// **'Store name'**
  String get storeName;

  /// No description provided for @phoneOptional.
  ///
  /// In en, this message translates to:
  /// **'Phone (optional)'**
  String get phoneOptional;

  /// No description provided for @kind.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get kind;

  /// No description provided for @cuisinesMulti.
  ///
  /// In en, this message translates to:
  /// **'Cuisine (pick several)'**
  String get cuisinesMulti;

  /// No description provided for @drinksMulti.
  ///
  /// In en, this message translates to:
  /// **'Drinks (pick several)'**
  String get drinksMulti;

  /// No description provided for @seatQuestion.
  ///
  /// In en, this message translates to:
  /// **'Seats — might you ask solo diners to share a table when busy?'**
  String get seatQuestion;

  /// No description provided for @shareNoteHint.
  ///
  /// In en, this message translates to:
  /// **'When and which tables (e.g. weekday lunch, 4-seat tables)'**
  String get shareNoteHint;

  /// No description provided for @soloNoteHint.
  ///
  /// In en, this message translates to:
  /// **'What changes for a solo order (e.g. 4 sides → 3). Leave empty if nothing'**
  String get soloNoteHint;

  /// No description provided for @bizDocRequired.
  ///
  /// In en, this message translates to:
  /// **'Business license photo (required)'**
  String get bizDocRequired;

  /// No description provided for @bizDocNote.
  ///
  /// In en, this message translates to:
  /// **'The photo is uploaded and read automatically on our server (registration number, name, owner), then matched with the National Tax Service. It is stored privately, used only for this check, and deleted when you delete your account.'**
  String get bizDocNote;

  /// No description provided for @bizDocUpload.
  ///
  /// In en, this message translates to:
  /// **'Upload business license'**
  String get bizDocUpload;

  /// No description provided for @menuPhotosOptional.
  ///
  /// In en, this message translates to:
  /// **'Menu photos (optional, several)'**
  String get menuPhotosOptional;

  /// No description provided for @menuPhotosNote.
  ///
  /// In en, this message translates to:
  /// **'We read menu names and prices for the \"solo menu\" and picks.'**
  String get menuPhotosNote;

  /// No description provided for @submitRegister.
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get submitRegister;

  /// No description provided for @registering.
  ///
  /// In en, this message translates to:
  /// **'Uploading…'**
  String get registering;

  /// No description provided for @registerFree.
  ///
  /// In en, this message translates to:
  /// **'Registration is free. Once a store collects a certain number of ratings we may introduce a fee — you\'ll be told in advance.'**
  String get registerFree;

  /// No description provided for @needNameAndDoc.
  ///
  /// In en, this message translates to:
  /// **'Store name and business license photo are required'**
  String get needNameAndDoc;

  /// No description provided for @accepted.
  ///
  /// In en, this message translates to:
  /// **'Received'**
  String get accepted;

  /// No description provided for @acceptedBody.
  ///
  /// In en, this message translates to:
  /// **'We check the business license and the store usually goes live within minutes. See \"My requests\" below for the result.'**
  String get acceptedBody;

  /// No description provided for @registerFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not submit: {error}'**
  String registerFailed(String error);

  /// No description provided for @takePhoto.
  ///
  /// In en, this message translates to:
  /// **'Take a photo'**
  String get takePhoto;

  /// No description provided for @fromGallery.
  ///
  /// In en, this message translates to:
  /// **'Choose from gallery'**
  String get fromGallery;

  /// No description provided for @regApproved.
  ///
  /// In en, this message translates to:
  /// **'Approved · on the map'**
  String get regApproved;

  /// No description provided for @regRejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected · {reason}'**
  String regRejected(String reason);

  /// No description provided for @regError.
  ///
  /// In en, this message translates to:
  /// **'Checking (retrying after an error)'**
  String get regError;

  /// No description provided for @regPending.
  ///
  /// In en, this message translates to:
  /// **'Checking · usually done in minutes'**
  String get regPending;

  /// No description provided for @adTitle.
  ///
  /// In en, this message translates to:
  /// **'Request ads'**
  String get adTitle;

  /// No description provided for @adWhich.
  ///
  /// In en, this message translates to:
  /// **'Which ad do you want?'**
  String get adWhich;

  /// No description provided for @adPlanTopLocal.
  ///
  /// In en, this message translates to:
  /// **'Neighborhood sponsored slot'**
  String get adPlanTopLocal;

  /// No description provided for @adPlanTopLocalDesc.
  ///
  /// In en, this message translates to:
  /// **'5–10 nearby stores rotate at the top of \"What should I eat?\" and search. Cheapest.'**
  String get adPlanTopLocalDesc;

  /// No description provided for @adPlanTopSolo.
  ///
  /// In en, this message translates to:
  /// **'Solo sponsored slot'**
  String get adPlanTopSolo;

  /// No description provided for @adPlanTopSoloDesc.
  ///
  /// In en, this message translates to:
  /// **'Your store alone at the top of search and For You picks, marked \"Sponsored\".'**
  String get adPlanTopSoloDesc;

  /// No description provided for @adPlanCoupon.
  ///
  /// In en, this message translates to:
  /// **'Discount coupon'**
  String get adPlanCoupon;

  /// No description provided for @adPlanCouponDesc.
  ///
  /// In en, this message translates to:
  /// **'A coupon on your store page that diners redeem with review points.'**
  String get adPlanCouponDesc;

  /// No description provided for @adPlanInsta.
  ///
  /// In en, this message translates to:
  /// **'Instagram local ads'**
  String get adPlanInsta;

  /// No description provided for @adPlanInstaDesc.
  ///
  /// In en, this message translates to:
  /// **'We create and run a geo-targeted Instagram campaign for you.'**
  String get adPlanInstaDesc;

  /// No description provided for @period.
  ///
  /// In en, this message translates to:
  /// **'Period'**
  String get period;

  /// No description provided for @contact.
  ///
  /// In en, this message translates to:
  /// **'Contact (phone or email)'**
  String get contact;

  /// No description provided for @noteOptional.
  ///
  /// In en, this message translates to:
  /// **'Note (optional)'**
  String get noteOptional;

  /// No description provided for @submit.
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get submit;

  /// No description provided for @sending.
  ///
  /// In en, this message translates to:
  /// **'Sending…'**
  String get sending;

  /// No description provided for @adNote.
  ///
  /// In en, this message translates to:
  /// **'Sponsored stores are marked \"Sponsored\" and never mixed with diner ratings or certification rank. We\'ll quote the price when we call.'**
  String get adNote;

  /// No description provided for @adAccepted.
  ///
  /// In en, this message translates to:
  /// **'Request sent'**
  String get adAccepted;

  /// No description provided for @adAcceptedBody.
  ///
  /// In en, this message translates to:
  /// **'We\'ll contact you within a day to set the price and start date, and explain payment then.'**
  String get adAcceptedBody;

  /// No description provided for @adNeedNameContact.
  ///
  /// In en, this message translates to:
  /// **'Please enter the store name and a contact'**
  String get adNeedNameContact;

  /// No description provided for @adFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not send: {error}'**
  String adFailed(String error);

  /// No description provided for @badgeCertified.
  ///
  /// In en, this message translates to:
  /// **'{kind} certified'**
  String badgeCertified(String kind);

  /// No description provided for @badgePartner.
  ///
  /// In en, this message translates to:
  /// **'Partner brand · {kind}'**
  String badgePartner(String kind);

  /// No description provided for @badgeOk.
  ///
  /// In en, this message translates to:
  /// **'Solo-friendly'**
  String badgeOk(String kind);

  /// No description provided for @badgeCandidate.
  ///
  /// In en, this message translates to:
  /// **'Unverified'**
  String badgeCandidate(String kind);

  /// No description provided for @myLocation.
  ///
  /// In en, this message translates to:
  /// **'My location'**
  String get myLocation;

  /// No description provided for @locationDenied.
  ///
  /// In en, this message translates to:
  /// **'Location permission is off, so we can\'t find where you are. Allow it in Settings.'**
  String get locationDenied;

  /// No description provided for @locationOff.
  ///
  /// In en, this message translates to:
  /// **'Location services are turned off. Turn them on in Settings.'**
  String get locationOff;

  /// No description provided for @locationFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t get your location. Try again in a moment.'**
  String get locationFailed;

  /// No description provided for @openSettings.
  ///
  /// In en, this message translates to:
  /// **'Open Settings'**
  String get openSettings;

  /// No description provided for @findNearby.
  ///
  /// In en, this message translates to:
  /// **'Find places nearby'**
  String get findNearby;

  /// No description provided for @noStoresHint.
  ///
  /// In en, this message translates to:
  /// **'Try moving the map or using fewer filters.'**
  String get noStoresHint;

  /// No description provided for @deleteMyData.
  ///
  /// In en, this message translates to:
  /// **'Delete all my records'**
  String get deleteMyData;

  /// No description provided for @deleteMyDataBody.
  ///
  /// In en, this message translates to:
  /// **'Your ratings, visits, points, gender and age band are erased from our server and cannot be restored.'**
  String get deleteMyDataBody;

  /// No description provided for @deleteMyDataDone.
  ///
  /// In en, this message translates to:
  /// **'All your records were deleted.'**
  String get deleteMyDataDone;

  /// No description provided for @loadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load. Check your connection.'**
  String get loadFailed;

  /// No description provided for @ownerSignIn.
  ///
  /// In en, this message translates to:
  /// **'Owner sign in'**
  String get ownerSignIn;

  /// No description provided for @ownerGate.
  ///
  /// In en, this message translates to:
  /// **'Sign in to register and manage your store. Registration is free.'**
  String get ownerGate;

  /// No description provided for @agreeTerms.
  ///
  /// In en, this message translates to:
  /// **'I agree to the Terms of Use and Privacy Policy'**
  String get agreeTerms;

  /// No description provided for @needAgree.
  ///
  /// In en, this message translates to:
  /// **'Please agree to the Terms and Privacy Policy.'**
  String get needAgree;

  /// No description provided for @soloMainLegend.
  ///
  /// In en, this message translates to:
  /// **'👍 = a good main dish for one'**
  String get soloMainLegend;

  /// No description provided for @noRatingsHint.
  ///
  /// In en, this message translates to:
  /// **'No ratings yet. If you\'ve been here, leave the first one.'**
  String get noRatingsHint;

  /// No description provided for @navDefault.
  ///
  /// In en, this message translates to:
  /// **'Maps'**
  String get navDefault;

  /// No description provided for @tooMany.
  ///
  /// In en, this message translates to:
  /// **'Too many requests. Please try again later.'**
  String get tooMany;

  /// No description provided for @reachWalk.
  ///
  /// In en, this message translates to:
  /// **'Walk'**
  String get reachWalk;

  /// No description provided for @reachCar.
  ///
  /// In en, this message translates to:
  /// **'Drive {n} min'**
  String reachCar(int n);

  /// No description provided for @reachCarHour.
  ///
  /// In en, this message translates to:
  /// **'Drive 1 hr'**
  String get reachCarHour;

  /// No description provided for @etaCar.
  ///
  /// In en, this message translates to:
  /// **'~{n} min drive'**
  String etaCar(int n);

  /// No description provided for @etaWalk.
  ///
  /// In en, this message translates to:
  /// **'~{n} min walk'**
  String etaWalk(int n);

  /// No description provided for @navTransit.
  ///
  /// In en, this message translates to:
  /// **'Transit & walking'**
  String get navTransit;

  /// No description provided for @navCar.
  ///
  /// In en, this message translates to:
  /// **'Driving (navigation)'**
  String get navCar;

  /// No description provided for @partnerRequest.
  ///
  /// In en, this message translates to:
  /// **'Request partnership'**
  String get partnerRequest;

  /// No description provided for @partnerTitle.
  ///
  /// In en, this message translates to:
  /// **'Partnership request'**
  String get partnerTitle;

  /// No description provided for @partnerIntro.
  ///
  /// In en, this message translates to:
  /// **'Stores that promise the three principles get the \"Solo-friendly certified\" mark and a door sticker. It is free for now. The only document needed is a photo of your business registration certificate. We read the store name and address from it.'**
  String get partnerIntro;

  /// No description provided for @partnerP1.
  ///
  /// In en, this message translates to:
  /// **'Seating — solo diners can take any free seat. If we may ask to share a table, we say so in advance.'**
  String get partnerP1;

  /// No description provided for @partnerP2.
  ///
  /// In en, this message translates to:
  /// **'Portions — we take single-portion orders. Any difference is stated on the menu and in the app.'**
  String get partnerP2;

  /// No description provided for @partnerP3.
  ///
  /// In en, this message translates to:
  /// **'Service — no pressure, no rushing, the same welcome.'**
  String get partnerP3;

  /// No description provided for @partnerPhone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get partnerPhone;

  /// No description provided for @partnerContact.
  ///
  /// In en, this message translates to:
  /// **'Contact name'**
  String get partnerContact;

  /// No description provided for @partnerNote.
  ///
  /// In en, this message translates to:
  /// **'Note (optional)'**
  String get partnerNote;

  /// No description provided for @partnerSubmit.
  ///
  /// In en, this message translates to:
  /// **'Send request'**
  String get partnerSubmit;

  /// No description provided for @partnerNeedAgree.
  ///
  /// In en, this message translates to:
  /// **'Please agree to all three principles.'**
  String get partnerNeedAgree;

  /// No description provided for @partnerDone.
  ///
  /// In en, this message translates to:
  /// **'Request number {no}\nOur team will review and approve it. Quote this number when you contact us.'**
  String partnerDone(String no);

  /// No description provided for @partnersHeader.
  ///
  /// In en, this message translates to:
  /// **'Partnership requests'**
  String get partnersHeader;

  /// No description provided for @partnerPending.
  ///
  /// In en, this message translates to:
  /// **'Under review'**
  String get partnerPending;

  /// No description provided for @partnerApproved.
  ///
  /// In en, this message translates to:
  /// **'Approved'**
  String get partnerApproved;

  /// No description provided for @partnerRejected.
  ///
  /// In en, this message translates to:
  /// **'On hold: {reason}'**
  String partnerRejected(String reason);

  /// No description provided for @partnerFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not send the request. Please try again shortly.'**
  String get partnerFailed;

  /// No description provided for @partnerBizDoc.
  ///
  /// In en, this message translates to:
  /// **'Business registration certificate'**
  String get partnerBizDoc;

  /// No description provided for @partnerBizHint.
  ///
  /// In en, this message translates to:
  /// **'Take it straight on so the text is clear.'**
  String get partnerBizHint;

  /// No description provided for @partnerNeedDoc.
  ///
  /// In en, this message translates to:
  /// **'Please add the certificate photo and a phone number.'**
  String get partnerNeedDoc;

  /// No description provided for @qrLink.
  ///
  /// In en, this message translates to:
  /// **'Link QR stickers'**
  String get qrLink;

  /// No description provided for @qrIntro.
  ///
  /// In en, this message translates to:
  /// **'Stick it on, then scan it here to link it to this store. For table stickers pick the number first; it goes up by one after each scan.'**
  String get qrIntro;

  /// No description provided for @qrDoor.
  ///
  /// In en, this message translates to:
  /// **'Door'**
  String get qrDoor;

  /// No description provided for @qrTable.
  ///
  /// In en, this message translates to:
  /// **'Table'**
  String get qrTable;

  /// No description provided for @qrCodeHint.
  ///
  /// In en, this message translates to:
  /// **'6-character sticker code (if the camera fails)'**
  String get qrCodeHint;

  /// No description provided for @qrLinkManual.
  ///
  /// In en, this message translates to:
  /// **'Link by code'**
  String get qrLinkManual;

  /// No description provided for @qrNone.
  ///
  /// In en, this message translates to:
  /// **'No stickers linked yet.'**
  String get qrNone;

  /// No description provided for @qrFail.
  ///
  /// In en, this message translates to:
  /// **'Could not link. Please check the sticker code.'**
  String get qrFail;

  /// No description provided for @qrLinked.
  ///
  /// In en, this message translates to:
  /// **'Linked to {where} ({code})'**
  String qrLinked(String where, String code);

  /// No description provided for @qrTableN.
  ///
  /// In en, this message translates to:
  /// **'Table {n}'**
  String qrTableN(String n);

  /// No description provided for @qrScans.
  ///
  /// In en, this message translates to:
  /// **'{n} scans · {m} in 30 days'**
  String qrScans(String n, String m);

  /// No description provided for @travelerMode.
  ///
  /// In en, this message translates to:
  /// **'Traveler mode'**
  String get travelerMode;

  /// No description provided for @travelerHint.
  ///
  /// In en, this message translates to:
  /// **'Local specialties first, then Korean dishes most featured on food blogs.'**
  String get travelerHint;

  /// No description provided for @googleReviews.
  ///
  /// In en, this message translates to:
  /// **'Google Maps reviews'**
  String get googleReviews;

  /// No description provided for @countryLabel.
  ///
  /// In en, this message translates to:
  /// **'Where are you from? (optional)'**
  String get countryLabel;

  /// No description provided for @ratingsByCountry.
  ///
  /// In en, this message translates to:
  /// **'Ratings by nationality'**
  String get ratingsByCountry;

  /// No description provided for @dishFind.
  ///
  /// In en, this message translates to:
  /// **'Find places serving {name}'**
  String dishFind(String name);

  /// No description provided for @dishKnownFor.
  ///
  /// In en, this message translates to:
  /// **'Known for'**
  String get dishKnownFor;

  /// No description provided for @dishKoreanName.
  ///
  /// In en, this message translates to:
  /// **'Korean name'**
  String get dishKoreanName;

  /// No description provided for @dishGuess.
  ///
  /// In en, this message translates to:
  /// **'Guessed from the store name and category, so the actual menu may differ.'**
  String get dishGuess;

  /// No description provided for @partnerStoreName.
  ///
  /// In en, this message translates to:
  /// **'Store name'**
  String get partnerStoreName;

  /// No description provided for @partnerBizLater.
  ///
  /// In en, this message translates to:
  /// **'You can skip the certificate now and add it later.'**
  String get partnerBizLater;

  /// No description provided for @partnerNeedName.
  ///
  /// In en, this message translates to:
  /// **'Please enter the store name and a phone number.'**
  String get partnerNeedName;

  /// No description provided for @partnerAddBiz.
  ///
  /// In en, this message translates to:
  /// **'Add business certificate'**
  String get partnerAddBiz;

  /// No description provided for @partnerAddMenu.
  ///
  /// In en, this message translates to:
  /// **'Add menu photos'**
  String get partnerAddMenu;

  /// No description provided for @partnerAttached.
  ///
  /// In en, this message translates to:
  /// **'Uploaded.'**
  String get partnerAttached;

  /// No description provided for @closedNow.
  ///
  /// In en, this message translates to:
  /// **'Closed now'**
  String get closedNow;

  /// No description provided for @openOnly.
  ///
  /// In en, this message translates to:
  /// **'Show open places only'**
  String get openOnly;

  /// No description provided for @showClosed.
  ///
  /// In en, this message translates to:
  /// **'Also show {n} closed places'**
  String showClosed(int n);

  /// No description provided for @continueWith.
  ///
  /// In en, this message translates to:
  /// **'Continue with {name}'**
  String continueWith(String name);

  /// No description provided for @orEmail.
  ///
  /// In en, this message translates to:
  /// **'or use email'**
  String get orEmail;

  /// No description provided for @socialAgree.
  ///
  /// In en, this message translates to:
  /// **'By continuing you agree to the Terms of Use and Privacy Policy.'**
  String get socialAgree;

  /// No description provided for @loginCancelled.
  ///
  /// In en, this message translates to:
  /// **'Sign-in was cancelled.'**
  String get loginCancelled;

  /// No description provided for @viewAsGuest.
  ///
  /// In en, this message translates to:
  /// **'See how guests see it'**
  String get viewAsGuest;

  /// No description provided for @ownerAlsoGuest.
  ///
  /// In en, this message translates to:
  /// **'Your owner account works as a guest account too — the Find, Picks and My Log tabs are all yours.'**
  String get ownerAlsoGuest;

  /// No description provided for @menuManage.
  ///
  /// In en, this message translates to:
  /// **'Menu & translation'**
  String get menuManage;

  /// No description provided for @menuIntro.
  ///
  /// In en, this message translates to:
  /// **'Add your dishes and prices. We look each name up in our food dictionary and show it to guests in 30 languages.'**
  String get menuIntro;

  /// No description provided for @menuAdd.
  ///
  /// In en, this message translates to:
  /// **'Add item'**
  String get menuAdd;

  /// No description provided for @menuEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit item'**
  String get menuEdit;

  /// No description provided for @menuName.
  ///
  /// In en, this message translates to:
  /// **'Name (in Korean)'**
  String get menuName;

  /// No description provided for @menuPrice.
  ///
  /// In en, this message translates to:
  /// **'Price (won)'**
  String get menuPrice;

  /// No description provided for @menuEnName.
  ///
  /// In en, this message translates to:
  /// **'English name (optional)'**
  String get menuEnName;

  /// No description provided for @menuEnHint.
  ///
  /// In en, this message translates to:
  /// **'Fill this in if the translation looks wrong or is missing.'**
  String get menuEnHint;

  /// No description provided for @menuSolo.
  ///
  /// In en, this message translates to:
  /// **'OK for one'**
  String get menuSolo;

  /// No description provided for @menuSide.
  ///
  /// In en, this message translates to:
  /// **'Side or drink'**
  String get menuSide;

  /// No description provided for @menuSave.
  ///
  /// In en, this message translates to:
  /// **'Save and translate'**
  String get menuSave;

  /// No description provided for @menuSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved.'**
  String get menuSaved;

  /// No description provided for @menuUnsaved.
  ///
  /// In en, this message translates to:
  /// **'You have changes that are not saved yet.'**
  String get menuUnsaved;

  /// No description provided for @menuEmpty.
  ///
  /// In en, this message translates to:
  /// **'No items yet. Add your first dish.'**
  String get menuEmpty;

  /// No description provided for @menuPreviewLang.
  ///
  /// In en, this message translates to:
  /// **'Preview language'**
  String get menuPreviewLang;

  /// No description provided for @menuHowDict.
  ///
  /// In en, this message translates to:
  /// **'Dictionary'**
  String get menuHowDict;

  /// No description provided for @menuHowPart.
  ///
  /// In en, this message translates to:
  /// **'Please check'**
  String get menuHowPart;

  /// No description provided for @menuHowOwner.
  ///
  /// In en, this message translates to:
  /// **'Your wording'**
  String get menuHowOwner;

  /// No description provided for @menuHowRoman.
  ///
  /// In en, this message translates to:
  /// **'Sound only'**
  String get menuHowRoman;

  /// No description provided for @menuHowHelp.
  ///
  /// In en, this message translates to:
  /// **'Items marked “Please check” or “Sound only” were not found exactly in the dictionary. Tap the item and add an English name.'**
  String get menuHowHelp;

  /// No description provided for @menuOpenGuest.
  ///
  /// In en, this message translates to:
  /// **'Guest menu'**
  String get menuOpenGuest;

  /// No description provided for @menuOpenPrint.
  ///
  /// In en, this message translates to:
  /// **'Print menu (PDF)'**
  String get menuOpenPrint;

  /// No description provided for @menuNeedQr.
  ///
  /// In en, this message translates to:
  /// **'Make a QR first — the menu opens from its link.'**
  String get menuNeedQr;

  /// No description provided for @menuBadInput.
  ///
  /// In en, this message translates to:
  /// **'Enter a name and a price.'**
  String get menuBadInput;

  /// No description provided for @menuSaveFail.
  ///
  /// In en, this message translates to:
  /// **'Could not save. {reason}'**
  String menuSaveFail(String reason);

  /// No description provided for @menuDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get menuDelete;

  /// No description provided for @menuDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get menuDone;

  /// No description provided for @qrMake.
  ///
  /// In en, this message translates to:
  /// **'Make a QR'**
  String get qrMake;

  /// No description provided for @qrMakeIntro.
  ///
  /// In en, this message translates to:
  /// **'Make a QR for the door or for each table and print it yourself. Guests scan it to read your menu in their own language.'**
  String get qrMakeIntro;

  /// No description provided for @qrMakeButton.
  ///
  /// In en, this message translates to:
  /// **'Make a QR for {where}'**
  String qrMakeButton(String where);

  /// No description provided for @qrMadeNone.
  ///
  /// In en, this message translates to:
  /// **'No QR yet.'**
  String get qrMadeNone;

  /// No description provided for @qrOpenImage.
  ///
  /// In en, this message translates to:
  /// **'Open QR image'**
  String get qrOpenImage;

  /// No description provided for @qrCopy.
  ///
  /// In en, this message translates to:
  /// **'Copy link'**
  String get qrCopy;

  /// No description provided for @qrCopied.
  ///
  /// In en, this message translates to:
  /// **'Copied.'**
  String get qrCopied;

  /// No description provided for @qrMakeFail.
  ///
  /// In en, this message translates to:
  /// **'Could not make a QR. Please try again.'**
  String get qrMakeFail;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'ar',
    'de',
    'el',
    'en',
    'es',
    'fa',
    'fil',
    'fr',
    'hi',
    'hu',
    'id',
    'it',
    'ja',
    'kk',
    'km',
    'ko',
    'lo',
    'mn',
    'ms',
    'my',
    'nl',
    'pl',
    'pt',
    'ru',
    'th',
    'tr',
    'uz',
    'vi',
    'zh',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when language+script codes are specified.
  switch (locale.languageCode) {
    case 'zh':
      {
        switch (locale.scriptCode) {
          case 'Hant':
            return AppLocalizationsZhHant();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'de':
      return AppLocalizationsDe();
    case 'el':
      return AppLocalizationsEl();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fa':
      return AppLocalizationsFa();
    case 'fil':
      return AppLocalizationsFil();
    case 'fr':
      return AppLocalizationsFr();
    case 'hi':
      return AppLocalizationsHi();
    case 'hu':
      return AppLocalizationsHu();
    case 'id':
      return AppLocalizationsId();
    case 'it':
      return AppLocalizationsIt();
    case 'ja':
      return AppLocalizationsJa();
    case 'kk':
      return AppLocalizationsKk();
    case 'km':
      return AppLocalizationsKm();
    case 'ko':
      return AppLocalizationsKo();
    case 'lo':
      return AppLocalizationsLo();
    case 'mn':
      return AppLocalizationsMn();
    case 'ms':
      return AppLocalizationsMs();
    case 'my':
      return AppLocalizationsMy();
    case 'nl':
      return AppLocalizationsNl();
    case 'pl':
      return AppLocalizationsPl();
    case 'pt':
      return AppLocalizationsPt();
    case 'ru':
      return AppLocalizationsRu();
    case 'th':
      return AppLocalizationsTh();
    case 'tr':
      return AppLocalizationsTr();
    case 'uz':
      return AppLocalizationsUz();
    case 'vi':
      return AppLocalizationsVi();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
