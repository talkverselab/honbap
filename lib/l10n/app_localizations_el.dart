// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Modern Greek (`el`).
class AppLocalizationsEl extends AppLocalizations {
  AppLocalizationsEl([String locale = 'el']) : super(locale);

  @override
  String get appTitle => 'Honbap: Table for One';

  @override
  String get appShortName => 'Honbap';

  @override
  String get tabFind => 'Αναζήτηση';

  @override
  String get tabRecommend => 'Για σένα';

  @override
  String get tabMy => 'Το ημερολόγιό μου';

  @override
  String get tabOwner => 'Ιδιοκτήτης';

  @override
  String get language => 'Γλώσσα';

  @override
  String get langSystem => 'Συστήματος';

  @override
  String get langKo => '한국어';

  @override
  String get langEn => 'English';

  @override
  String get cancel => 'Ακύρωση';

  @override
  String get confirm => 'OK';

  @override
  String get close => 'Κλείσιμο';

  @override
  String get retry => 'Ξανά';

  @override
  String get onboardTitle => 'Μόνο μέρη που καλωσορίζουν όσους πάνε μόνοι';

  @override
  String get onboardSub => 'Τα πιστοποιημένα καταστήματα υποσχέθηκαν αυτά τα τρία. Τα υπόλοιπα είναι υποψήφια που μοιάζουν κατάλληλα για να πας μόνος.';

  @override
  String get principleSeatTitle => 'Οποιαδήποτε θέση';

  @override
  String get principleSeatBody => 'Όποιος έρθει μόνος μπορεί να κάτσει σε τραπέζι για 2 ή 4 αν είναι ελεύθερο. Τα καταστήματα που ίσως ζητήσουν να μοιραστείς τραπέζι το λένε από πριν.';

  @override
  String get principleMealTitle => 'Σωστή μερίδα για έναν';

  @override
  String get principleMealBody => 'Δέχονται παραγγελία για ένα άτομο. Αν τα συνοδευτικά είναι λιγότερα, το λένε από πριν.';

  @override
  String get principleRespectTitle => 'Χωρίς πίεση';

  @override
  String get principleRespectBody => 'Κανείς δεν σε βιάζει ούτε σου ζητά να αλλάξεις θέση.';

  @override
  String get onboardLocation => 'Επίτρεψε την τοποθεσία για προτάσεις κοντά σου. Όσο η εφαρμογή είναι ανοιχτή, αν μείνεις πάνω από 10 λεπτά κοντά σε ένα κατάστημα, καταγράφεται ως «επισκέφθηκα». Μπορείς να διαγράψεις κάθε επίσκεψη στο Ημερολόγιό μου.';

  @override
  String get start => 'Ξεκινάμε';

  @override
  String get roleTitle => 'Πώς θα χρησιμοποιήσεις την εφαρμογή;';

  @override
  String get roleCustomer => 'Είμαι πελάτης';

  @override
  String get roleCustomerBody => 'Χωρίς εγγραφή. Οι αξιολογήσεις και οι επισκέψεις αποθηκεύονται στον διακομιστή μας με ανώνυμο ID συσκευής και μπορείς να τις διαγράψεις όλες στο Ημερολόγιό μου.';

  @override
  String get roleOwner => 'Σύνδεση ιδιοκτήτη';

  @override
  String get roleOwnerBody => 'Καταχώρισε το κατάστημά σου με τη βεβαίωση έναρξης επιχείρησης και αγόρασε χορηγούμενη προβολή.';

  @override
  String get ownerLoginTitle => 'Σύνδεση ιδιοκτήτη';

  @override
  String get ownerSignupTitle => 'Εγγραφή ιδιοκτήτη';

  @override
  String get email => 'Email';

  @override
  String get password => 'Κωδικός';

  @override
  String get passwordHint => 'Τουλάχιστον 8 χαρακτήρες';

  @override
  String get ownerName => 'Όνομα ή επωνυμία';

  @override
  String get phone => 'Τηλέφωνο';

  @override
  String get signIn => 'Σύνδεση';

  @override
  String get signUp => 'Εγγραφή';

  @override
  String get switchToSignup => 'Δεν έχω λογαριασμό · Εγγραφή';

  @override
  String get switchToLogin => 'Έχω ήδη λογαριασμό · Σύνδεση';

  @override
  String get loginFailed => 'Λάθος email ή κωδικός';

  @override
  String get emailExists => 'Αυτό το email είναι ήδη εγγεγραμμένο';

  @override
  String authFailed(String error) {
    return 'Η σύνδεση απέτυχε: $error';
  }

  @override
  String get ownerTerms => 'Με την εγγραφή συμφωνείς να ελεγχθούν τα στοιχεία της επιχείρησής σου στην Εθνική Φορολογική Υπηρεσία της Κορέας.';

  @override
  String get ownerHomeTitle => 'Ιδιοκτήτης';

  @override
  String get howItWorks => 'Καταχώριση καταστήματος (δωρεάν) → αυτόματος έλεγχος της βεβαίωσης επιχείρησης → μόλις εγκριθεί, εμφανίζεται στον χάρτη ως πιστοποιημένο κατάστημα για όσους πάνε μόνοι.';

  @override
  String get myStores => 'Τα καταστήματά μου';

  @override
  String get noStores => 'Δεν υπάρχουν καταστήματα ακόμα. Ανέβασε μια φωτογραφία της βεβαίωσης επιχείρησης και θα είσαι στον χάρτη σε λίγα λεπτά.';

  @override
  String get registerStore => 'Καταχώριση καταστήματος';

  @override
  String get free => 'Δωρεάν';

  @override
  String get sponsorBuy => 'Αγορά χορηγούμενης προβολής';

  @override
  String sponsoredUntil(String date) {
    return 'Χορηγούμενο έως $date';
  }

  @override
  String get notSponsored => 'Μη χορηγούμενο';

  @override
  String get registrationsHeader => 'Αιτήσεις καταχώρισης';

  @override
  String get ordersHeader => 'Πληρωμές';

  @override
  String get orderPaid => 'Πληρώθηκε';

  @override
  String get orderPending => 'Εκκρεμεί';

  @override
  String get orderFailed => 'Απέτυχε';

  @override
  String get deleteAccount => 'Διαγραφή λογαριασμού';

  @override
  String get deleteAccountBody => 'Το email, ο κωδικός, το όνομα, το τηλέφωνο, οι αιτήσεις καταχώρισης (μαζί με τις φωτογραφίες βεβαίωσης και μενού) και οι αιτήσεις διαφήμισης διαγράφονται αμέσως και δεν μπορούν να ανακτηθούν. Τα εγκεκριμένα καταστήματα μένουν στον χάρτη, αλλά δεν συνδέονται πια με αυτόν τον λογαριασμό. Τα στοιχεία πληρωμών τηρούνται για το διάστημα που ορίζει ο νόμος.';

  @override
  String get deleteAccountDone => 'Ο λογαριασμός σου διαγράφηκε.';

  @override
  String get deleteAccountFailed => 'Η διαγραφή απέτυχε. Δοκίμασε ξανά σε λίγο.';

  @override
  String get privacyPolicy => 'Απόρρητο';

  @override
  String get termsOfUse => 'Όροι';

  @override
  String get support => 'Υποστήριξη';

  @override
  String get signOut => 'Αποσύνδεση';

  @override
  String get adInquiry => 'Κουπόνια & διαφήμιση Instagram';

  @override
  String loggedInAs(String email) {
    return 'Συνδεδεμένος ως $email';
  }

  @override
  String get payTitle => 'Χορηγούμενη προβολή';

  @override
  String get chooseStore => 'Ποιο κατάστημα;';

  @override
  String get chooseProduct => 'Πακέτο';

  @override
  String get duration => 'Διάρκεια';

  @override
  String monthsN(int n) {
    return '$n μήν.';
  }

  @override
  String perMonth(String price) {
    return '$price/μήνα';
  }

  @override
  String total(String amount) {
    return 'Σύνολο $amount';
  }

  @override
  String get payNow => 'Πληρωμή';

  @override
  String get payOpening => 'Η σελίδα πληρωμής άνοιξε στον browser. Γύρνα εδώ όταν τελειώσεις.';

  @override
  String get payWaiting => 'Έλεγχος πληρωμής…';

  @override
  String get payDone => 'Η πληρωμή ολοκληρώθηκε. Η χορηγούμενη προβολή ξεκίνησε.';

  @override
  String payFailed(String reason) {
    return 'Η πληρωμή απέτυχε: $reason';
  }

  @override
  String get payNeedStore => 'Πρώτα καταχώρισε ένα κατάστημα και περίμενε την έγκριση.';

  @override
  String get payTestNote => 'Δοκιμαστική λειτουργία πληρωμής — καμία πραγματική χρέωση.';

  @override
  String get priceOnRequest => 'Κατόπιν επικοινωνίας';

  @override
  String get sponsorExplain => 'Τα χορηγούμενα καταστήματα εμφανίζονται πρώτα στην αναζήτηση και στο «Για σένα», πάντα με την ένδειξη «Χορηγούμενο». Δεν αναμειγνύονται με τις αξιολογήσεις των πελατών.';

  @override
  String get searchHint => 'Κατάστημα, πιάτο, περιοχή ή σταθμός';

  @override
  String get placesHeader => 'Τοποθεσίες';

  @override
  String get storesHeader => 'Καταστήματα';

  @override
  String get noStoresYet => 'Κανένα κατάστημα δεν ταιριάζει ακόμα';

  @override
  String searchNothing(String q) {
    return 'Κανένα αποτέλεσμα για «$q»';
  }

  @override
  String get filterHonbap => 'Φαγητό μόνος';

  @override
  String get filterHonsul => 'Ποτό μόνος';

  @override
  String get reset => 'Επαναφορά';

  @override
  String get registerMyStore => 'Καταχώρισε το κατάστημά μου';

  @override
  String get sponsored => 'Χορηγούμενο';

  @override
  String get visitedBefore => 'Έχεις πάει';

  @override
  String menuMatch(String menu) {
    return 'Μενού: $menu';
  }

  @override
  String get mapNeedsKey => 'Πρόσθεσε το Client ID του Naver Map για να εμφανιστεί εδώ ο χάρτης.\n(--dart-define-from-file=config/dart_defines.json)';

  @override
  String get promise => 'Υπόσχεση για όσους πάνε μόνοι';

  @override
  String get soloMenu => 'Μενού για έναν';

  @override
  String get approx => 'περ. ';

  @override
  String get estimateNote => 'Οι τιμές με «περ.» είναι εκτιμήσεις που δεν έχει επιβεβαιώσει ακόμα το κατάστημα. Οι πραγματικές τιμές μπορεί να διαφέρουν.';

  @override
  String get ourRatings => 'Αξιολογήσεις πελατών';

  @override
  String get naverReviews => 'Κριτικές στο Naver';

  @override
  String get directions => 'Οδηγίες';

  @override
  String get didYouVisit => 'Πήγες εδώ;';

  @override
  String get myRating => 'Η αξιολόγησή μου (πάτα για αλλαγή)';

  @override
  String get markVisited => 'Σήμανση ως επίσκεψη';

  @override
  String get markedVisited => 'Επισκέφθηκα (πάτα για αφαίρεση)';

  @override
  String get visitedSaved => 'Αποθηκεύτηκε ως επίσκεψη';

  @override
  String get visitedRemoved => 'Η επίσκεψη αφαιρέθηκε';

  @override
  String get reportButton => 'Δεν είναι για μόνους ή έκλεισε';

  @override
  String get reportWhat => 'Τι δεν πήγε καλά;';

  @override
  String reportDone(String reason, int n) {
    return 'Η αναφορά καταχωρίστηκε ($reason, $n συνολικά). Θα το ελέγξουμε.';
  }

  @override
  String get preCertCandidate => 'Δεν έχει πιστοποιηθεί ακόμα. Εμφανίζεται ως υποψήφιο γιατί το αναζητούν ως μέρος για φαγητό μόνος. Αν δεν ισχύει, πες μας παρακάτω.';

  @override
  String get preCertFranchise => 'Δεν έχει πιστοποιηθεί ακόμα, αλλά εδώ πηγαίνουν συχνά άτομα μόνα τους.';

  @override
  String get seat => 'Θέση';

  @override
  String get seatPromise => 'Κάθεσαι όπου θέλεις';

  @override
  String get meal => 'Γεύμα';

  @override
  String get mealPromise => 'Σωστή μερίδα για έναν';

  @override
  String get sameForSolo => 'Η παραγγελία για έναν σερβίρεται το ίδιο';

  @override
  String get service => 'Εξυπηρέτηση';

  @override
  String get servicePromise => 'Χωρίς πίεση';

  @override
  String get headsUp => 'Να ξέρεις: {note}';

  @override
  String get noRatingsYet => 'Καμία αξιολόγηση ακόμα';

  @override
  String ratingLine(String avg, int n) {
    return '$avg · $n αξιολογήσεις';
  }

  @override
  String howWasIt(String name) {
    return '$name: πώς ήταν;';
  }

  @override
  String get tapOnce => 'Ένα πάτημα μόνο. Η πρώτη αξιολόγηση δίνει 100p.';

  @override
  String get later => 'Αργότερα';

  @override
  String get recTitle => 'Πού θα φας μόνος σήμερα;';

  @override
  String get recSub => 'Σε ακτίνα 3 km λάβαμε υπόψη το συνηθισμένο σου εύρος τιμών, την απόσταση, τις αξιολογήσεις και τα μέρη που έχεις πάει.';

  @override
  String get surpriseButton => 'Δεν ξέρω τι να φάω';

  @override
  String get byScore => 'Κατά βαθμολογία';

  @override
  String get all => 'Όλα';

  @override
  String recError(String error) {
    return 'Δεν φορτώθηκαν οι προτάσεις: $error';
  }

  @override
  String get recEmpty => 'Δεν υπάρχουν ακόμα καταχωρισμένα καταστήματα κοντά';

  @override
  String get profileTitle => 'Δες πού πάνε άτομα σαν εσένα (προαιρετικό)';

  @override
  String get similarTooltip => 'Προτάσεις από άτομα σαν εμένα';

  @override
  String soloMenuPrice(String price) {
    return 'μενού για έναν περ. $price';
  }

  @override
  String get myTitle => 'Το ημερολόγιό μου';

  @override
  String get points => 'Πόντοι';

  @override
  String get ratings => 'Αξιολογήσεις';

  @override
  String get visits => 'Επισκέψεις';

  @override
  String get badge => 'Σήμα';

  @override
  String get notYet => 'κανένα';

  @override
  String get pointsNote => '100p για την πρώτη αξιολόγηση κάθε καταστήματος, σήματα και μπόνους στις 5 · 20 · 50 αξιολογήσεις.';

  @override
  String get favorites => 'Τα στέκια μου (👍 και πάνω)';

  @override
  String get favoritesEmpty => 'Τίποτα ακόμα. Δώσε 👍 σε ένα μέρος που πήγες και θα εμφανιστεί εδώ.';

  @override
  String get notAgain => 'Ποτέ ξανά';

  @override
  String get visitsHeader => 'Επισκέψεις (αυτόματα με GPS)';

  @override
  String get visitsNote => 'Καταγράφεται το πιο κοντινό κατάστημα όσο η εφαρμογή είναι ανοιχτή. Λάθος μέρος; Πάτα ✕ — διαγράφεται και από τον διακομιστή.';

  @override
  String get auto => 'αυτόματα';

  @override
  String get manual => 'χειροκίνητα';

  @override
  String get areYouOwner => 'Έχεις κατάστημα;';

  @override
  String get ownerArea => 'Σελίδα ιδιοκτήτη';

  @override
  String get adRequest => 'Αίτηση διαφήμισης';

  @override
  String get registerTitle => 'Καταχώρισε το κατάστημά μου';

  @override
  String get myRegistrations => 'Οι αιτήσεις μου';

  @override
  String get promise3 => 'Οι τρεις υποσχέσεις';

  @override
  String get promise3Body => '① Καλωσορίζουμε όσους έρχονται μόνοι σε κάθε θέση ② Σωστή μερίδα για έναν (ό,τι αλλάζει, το λέμε από πριν) ③ Χωρίς πίεση';

  @override
  String get storeName => 'Όνομα καταστήματος';

  @override
  String get phoneOptional => 'Τηλέφωνο (προαιρετικό)';

  @override
  String get kind => 'Είδος';

  @override
  String get cuisinesMulti => 'Κουζίνα (πολλαπλή επιλογή)';

  @override
  String get drinksMulti => 'Ποτά (πολλαπλή επιλογή)';

  @override
  String get seatQuestion => 'Θέσεις — μπορεί να ζητήσετε από κάποιον μόνο να μοιραστεί τραπέζι όταν έχει κόσμο;';

  @override
  String get shareNoteHint => 'Πότε και ποια τραπέζια (π.χ. μεσημέρι καθημερινές, τραπέζια για 4)';

  @override
  String get soloNoteHint => 'Τι αλλάζει σε παραγγελία για έναν (π.χ. 4 συνοδευτικά → 3). Άφησέ το κενό αν τίποτα';

  @override
  String get bizDocRequired => 'Φωτογραφία βεβαίωσης επιχείρησης (υποχρεωτικό)';

  @override
  String get bizDocNote => 'Η φωτογραφία ανεβαίνει στον διακομιστή μας, όπου διαβάζονται αυτόματα ο αριθμός μητρώου, η επωνυμία και ο υπεύθυνος και συγκρίνονται με την Εθνική Φορολογική Υπηρεσία. Φυλάσσεται ιδιωτικά, χρησιμοποιείται μόνο για αυτόν τον έλεγχο και διαγράφεται μαζί με τον λογαριασμό.';

  @override
  String get bizDocUpload => 'Ανέβασμα βεβαίωσης';

  @override
  String get menuPhotosOptional => 'Φωτογραφίες μενού (προαιρετικό, πολλές)';

  @override
  String get menuPhotosNote => 'Διαβάζουμε πιάτα και τιμές για το «μενού για έναν» και τις προτάσεις.';

  @override
  String get submitRegister => 'Υποβολή';

  @override
  String get registering => 'Ανέβασμα…';

  @override
  String get registerFree => 'Η καταχώριση είναι δωρεάν. Όταν ένα κατάστημα συγκεντρώσει αρκετές αξιολογήσεις, ίσως υπάρξει χρέωση — θα ενημερωθείς από πριν.';

  @override
  String get needNameAndDoc => 'Χρειάζονται όνομα καταστήματος και φωτογραφία της βεβαίωσης επιχείρησης';

  @override
  String get accepted => 'Ελήφθη';

  @override
  String get acceptedBody => 'Ελέγχουμε τη βεβαίωση και συνήθως το κατάστημα μπαίνει στον χάρτη σε λίγα λεπτά. Δες το αποτέλεσμα στις «Οι αιτήσεις μου» παρακάτω.';

  @override
  String registerFailed(String error) {
    return 'Η υποβολή απέτυχε: $error';
  }

  @override
  String get takePhoto => 'Λήψη φωτογραφίας';

  @override
  String get fromGallery => 'Επιλογή από συλλογή';

  @override
  String get regApproved => 'Εγκρίθηκε · στον χάρτη';

  @override
  String regRejected(String reason) {
    return 'Απορρίφθηκε · $reason';
  }

  @override
  String get regError => 'Σε έλεγχο (νέα προσπάθεια μετά από σφάλμα)';

  @override
  String get regPending => 'Σε έλεγχο · συνήθως σε λίγα λεπτά';

  @override
  String get adTitle => 'Αίτηση διαφήμισης';

  @override
  String get adWhich => 'Τι διαφήμιση θέλεις;';

  @override
  String get adPlanTopLocal => 'Κοινή προβολή γειτονιάς';

  @override
  String get adPlanTopLocalDesc => '5–10 κοντινά καταστήματα εναλλάσσονται στην κορυφή του «Τι να φάω;» και της αναζήτησης. Η φθηνότερη επιλογή.';

  @override
  String get adPlanTopSolo => 'Αποκλειστική προβολή';

  @override
  String get adPlanTopSoloDesc => 'Μόνο το κατάστημά σου στην κορυφή της αναζήτησης και του «Για σένα», με ένδειξη «Χορηγούμενο».';

  @override
  String get adPlanCoupon => 'Κουπόνι έκπτωσης';

  @override
  String get adPlanCouponDesc => 'Κουπόνι στη σελίδα του καταστήματος, που οι πελάτες εξαργυρώνουν με πόντους κριτικών.';

  @override
  String get adPlanInsta => 'Τοπική διαφήμιση Instagram';

  @override
  String get adPlanInstaDesc => 'Δημιουργούμε και τρέχουμε για σένα καμπάνια Instagram στοχευμένη στην περιοχή σου.';

  @override
  String get period => 'Διάρκεια';

  @override
  String get contact => 'Επικοινωνία (τηλέφωνο ή email)';

  @override
  String get noteOptional => 'Σημείωση (προαιρετικό)';

  @override
  String get submit => 'Υποβολή';

  @override
  String get sending => 'Αποστολή…';

  @override
  String get adNote => 'Τα χορηγούμενα καταστήματα φέρουν την ένδειξη «Χορηγούμενο» και δεν αναμειγνύονται με τις αξιολογήσεις πελατών ή την κατάταξη πιστοποίησης. Την τιμή θα σου την πούμε όταν επικοινωνήσουμε.';

  @override
  String get adAccepted => 'Η αίτηση στάλθηκε';

  @override
  String get adAcceptedBody => 'Θα επικοινωνήσουμε μαζί σου μέσα σε μια μέρα για να ορίσουμε τιμή και ημερομηνία έναρξης και να σου εξηγήσουμε την πληρωμή.';

  @override
  String get adNeedNameContact => 'Συμπλήρωσε όνομα καταστήματος και στοιχεία επικοινωνίας';

  @override
  String adFailed(String error) {
    return 'Η αποστολή απέτυχε: $error';
  }

  @override
  String badgeCertified(String kind) {
    return 'Πιστοποίηση: $kind';
  }

  @override
  String badgePartner(String kind) {
    return 'Συνεργαζόμενο brand · $kind';
  }

  @override
  String badgeOk(String kind) {
    return '$kind: OK';
  }

  @override
  String badgeCandidate(String kind) {
    return '$kind: υποψήφιο';
  }

  @override
  String get myLocation => 'Η τοποθεσία μου';

  @override
  String get locationDenied => 'Η άδεια τοποθεσίας είναι κλειστή, οπότε δεν βρίσκουμε πού είσαι. Επίτρεψέ την στις Ρυθμίσεις.';

  @override
  String get locationOff => 'Οι υπηρεσίες τοποθεσίας είναι κλειστές. Άνοιξέ τες στις Ρυθμίσεις.';

  @override
  String get locationFailed => 'Δεν βρέθηκε η τοποθεσία σου. Δοκίμασε ξανά σε λίγο.';

  @override
  String get openSettings => 'Άνοιγμα Ρυθμίσεων';

  @override
  String get findNearby => 'Βρες μέρη κοντά';

  @override
  String get noStoresHint => 'Μετακίνησε τον χάρτη ή χρησιμοποίησε λιγότερα φίλτρα.';

  @override
  String get deleteMyData => 'Διαγραφή όλων των στοιχείων μου';

  @override
  String get deleteMyDataBody => 'Οι αξιολογήσεις, οι επισκέψεις, οι πόντοι, το φύλο και η ηλικιακή ομάδα σου διαγράφονται από τον διακομιστή και δεν μπορούν να ανακτηθούν.';

  @override
  String get deleteMyDataDone => 'Όλα τα στοιχεία σου διαγράφηκαν.';

  @override
  String get loadFailed => 'Δεν φορτώθηκε. Έλεγξε τη σύνδεσή σου.';

  @override
  String get ownerSignIn => 'Σύνδεση ιδιοκτήτη';

  @override
  String get ownerGate => 'Συνδέσου για να καταχωρίσεις και να διαχειριστείς το κατάστημά σου. Η καταχώριση είναι δωρεάν.';

  @override
  String get agreeTerms => 'Συμφωνώ με τους Όρους Χρήσης και την Πολιτική Απορρήτου';

  @override
  String get needAgree => 'Αποδέξου τους Όρους και την Πολιτική Απορρήτου.';

  @override
  String get soloMainLegend => '👍 = καλό κυρίως πιάτο για έναν';

  @override
  String get noRatingsHint => 'Καμία αξιολόγηση ακόμα. Αν έχεις πάει, άφησε την πρώτη.';

  @override
  String get navDefault => 'Χάρτες';

  @override
  String get tooMany => 'Πάρα πολλά αιτήματα. Δοκίμασε ξανά αργότερα.';

  @override
  String get tierCertified => 'Πιστοποιημένο';

  @override
  String get tierPartner => 'Συνεργαζόμενο brand';

  @override
  String get tierFranchise => 'Κατάλληλο';

  @override
  String get tierCandidate => 'Υποψήφιο';

  @override
  String get kindHonbap => 'Φαγητό μόνος';

  @override
  String get kindHonsul => 'Ποτό μόνος';

  @override
  String get kindBoth => 'Φαγητό & ποτό';

  @override
  String get cuisineKorean => 'Κορεατική';

  @override
  String get cuisineChinese => 'Κινέζικη';

  @override
  String get cuisineJapanese => 'Ιαπωνική';

  @override
  String get cuisineWestern => 'Δυτική';

  @override
  String get cuisineSnack => 'Κορεατικό street food';

  @override
  String get cuisineMeat => 'Κρέας & ψητά';

  @override
  String get cuisineChicken => 'Κοτόπουλο';

  @override
  String get cuisineBurgerPizza => 'Μπέργκερ & πίτσα';

  @override
  String get cuisineAsian => 'Ασιατική';

  @override
  String get cuisineCafe => 'Καφέ & γλυκά';

  @override
  String get cuisineBar => 'Μπαρ';

  @override
  String get drinkSoju => 'Σότζου';

  @override
  String get drinkBeer => 'Μπίρα';

  @override
  String get drinkMakgeolli => 'Μακγκόλι';

  @override
  String get drinkWine => 'Κρασί';

  @override
  String get drinkWhisky => 'Ουίσκι';

  @override
  String get drinkSake => 'Σάκε';

  @override
  String get drinkCocktail => 'Κοκτέιλ';

  @override
  String get reportNoSolo => 'Όχι για μόνους';

  @override
  String get reportClosed => 'Έκλεισε';

  @override
  String get reportMoved => 'Μετακόμισε';

  @override
  String get reportOther => 'Άλλο';

  @override
  String get shareNever => 'Χωρίς κοινό τραπέζι';

  @override
  String get shareBusyHours => 'Κοινό τραπέζι μόνο σε ώρες αιχμής';

  @override
  String get shareSometimes => 'Ίσως ζητηθεί κοινό τραπέζι';

  @override
  String get rateTwoDown => 'Δεν ξαναπάω';

  @override
  String get rateOneDown => 'Μόνο αν πεινάω και δεν έχω άλλη επιλογή';

  @override
  String get rateOneUp => 'Θα γίνω θαμώνας';

  @override
  String get rateTwoUp => 'Θα φέρω φίλο. Τέτοια μέρη πρέπει να μείνουν';

  @override
  String get rateTwoDownShort => 'Όχι ξανά';

  @override
  String get rateOneDownShort => 'Αν δεν υπάρχει άλλο';

  @override
  String get rateOneUpShort => 'Στέκι';

  @override
  String get rateTwoUpShort => 'Με φίλο';

  @override
  String get genderF => 'Γυναίκες';

  @override
  String get genderM => 'Άνδρες';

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
