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
  String get tabRecommend => 'Για εσάς';

  @override
  String get tabMy => 'Το ημερολόγιό μου';

  @override
  String get tabOwner => 'Ιδιοκτήτες';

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
  String get retry => 'Δοκιμή ξανά';

  @override
  String get onboardTitle => 'Μόνο μέρη που καλωσορίζουν όσους τρώνε μόνοι';

  @override
  String get onboardSub =>
      'Τα πιστοποιημένα καταστήματα έχουν υποσχεθεί αυτά τα τρία. Τα υπόλοιπα είναι υποψήφια που φαίνονται κατάλληλα για φαγητό για έναν.';

  @override
  String get principleSeatTitle => 'Οποιαδήποτε θέση';

  @override
  String get principleSeatBody =>
      'Όποιος έρχεται μόνος μπορεί να καθίσει σε τραπέζι για 2 ή 4 όταν είναι ελεύθερο. Τα καταστήματα που ίσως ζητήσουν να μοιραστείτε τραπέζι το λένε από πριν.';

  @override
  String get principleMealTitle => 'Κανονική μερίδα για έναν';

  @override
  String get principleMealBody =>
      'Οι μερίδες για έναν είναι ευπρόσδεκτες. Τα καταστήματα που σερβίρουν λιγότερα συνοδευτικά το λένε από πριν.';

  @override
  String get principleRespectTitle => 'Χωρίς πίεση';

  @override
  String get principleRespectBody =>
      'Κανείς δεν σας βιάζει ούτε σας ζητά να αλλάξετε θέση.';

  @override
  String get onboardLocation =>
      'Επιτρέψτε την τοποθεσία για προτάσεις κοντά σας. Όσο η εφαρμογή είναι ανοιχτή, αν μείνετε 10+ λεπτά κοντά σε ένα κατάστημα, καταγράφεται ως «Έχω πάει» — μπορείτε να διαγράψετε κάθε επίσκεψη στο ημερολόγιό σας.';

  @override
  String get start => 'Ξεκινήστε';

  @override
  String get roleTitle => 'Πώς θα χρησιμοποιήσετε την εφαρμογή;';

  @override
  String get roleCustomer => 'Είμαι πελάτης';

  @override
  String get roleCustomerBody =>
      'Χωρίς εγγραφή. Οι βαθμολογίες και οι επισκέψεις αποθηκεύονται στον διακομιστή μας με ανώνυμο αναγνωριστικό συσκευής και μπορείτε να τις διαγράψετε όλες στο ημερολόγιό σας.';

  @override
  String get roleOwner => 'Σύνδεση ιδιοκτήτη';

  @override
  String get roleOwnerBody =>
      'Καταχωρίστε το κατάστημά σας με την άδεια επιχείρησης και διαχειριστείτε το μενού και τους κωδικούς QR.';

  @override
  String get ownerLoginTitle => 'Σύνδεση ιδιοκτήτη';

  @override
  String get ownerSignupTitle => 'Εγγραφή ιδιοκτήτη';

  @override
  String get email => 'Email';

  @override
  String get password => 'Κωδικός';

  @override
  String get passwordHint => '8+ χαρακτήρες';

  @override
  String get ownerName => 'Όνομα ή επωνυμία καταστήματος';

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
  String get emailExists => 'Αυτό το email είναι ήδη καταχωρισμένο';

  @override
  String authFailed(String error) {
    return 'Η σύνδεση απέτυχε: $error';
  }

  @override
  String get ownerTerms =>
      'Με την εγγραφή συμφωνείτε να ελεγχθούν τα στοιχεία της επιχείρησής σας στην Εθνική Φορολογική Υπηρεσία της Κορέας.';

  @override
  String get ownerHomeTitle => 'Ιδιοκτήτες';

  @override
  String get howItWorks =>
      'Καταχωρίστε το κατάστημα (δωρεάν) → η βεβαίωση επιχείρησης ελέγχεται αυτόματα → μετά την έγκριση εμφανίζεται στον χάρτη ως πιστοποιημένο κατάστημα «Για έναν».';

  @override
  String get myStores => 'Τα καταστήματά μου';

  @override
  String get noStores =>
      'Δεν υπάρχουν ακόμη καταστήματα. Ανεβάστε μια φωτογραφία της άδειας επιχείρησης και θα εμφανιστείτε σε λίγα λεπτά.';

  @override
  String get registerStore => 'Καταχώριση καταστήματος';

  @override
  String get free => 'Δωρεάν';

  @override
  String get sponsorBuy => 'Αγορά θέσης χορηγίας';

  @override
  String sponsoredUntil(String date) {
    return 'Χορηγία έως $date';
  }

  @override
  String get notSponsored => 'Χωρίς χορηγία';

  @override
  String get registrationsHeader => 'Αιτήματα καταχώρισης';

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
  String get deleteAccountBody =>
      'Το email, ο κωδικός, το όνομα, το τηλέφωνο, τα αιτήματα καταχώρισης (μαζί με τις φωτογραφίες βεβαίωσης και μενού) και τα αιτήματα διαφήμισης διαγράφονται αμέσως και δεν ανακτώνται. Τα εγκεκριμένα καταστήματα μένουν στον χάρτη αλλά δεν συνδέονται πλέον με αυτόν τον λογαριασμό. Τα αρχεία πληρωμών τηρούνται για το διάστημα που ορίζει ο νόμος.';

  @override
  String get deleteAccountDone => 'Ο λογαριασμός σας διαγράφηκε.';

  @override
  String get deleteAccountFailed =>
      'Δεν ήταν δυνατή η διαγραφή του λογαριασμού. Δοκιμάστε ξανά σε λίγο.';

  @override
  String get privacyPolicy => 'Απόρρητο';

  @override
  String get termsOfUse => 'Όροι';

  @override
  String get support => 'Υποστήριξη';

  @override
  String get signOut => 'Αποσύνδεση';

  @override
  String get adInquiry => 'Κουπόνια & διαφήμιση στο Instagram';

  @override
  String loggedInAs(String email) {
    return 'Συνδεδεμένοι ως $email';
  }

  @override
  String get payTitle => 'Θέση χορηγίας';

  @override
  String get chooseStore => 'Ποιο κατάστημα;';

  @override
  String get chooseProduct => 'Προϊόν';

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
  String get payOpening =>
      'Η σελίδα πληρωμής άνοιξε στο πρόγραμμα περιήγησης. Επιστρέψτε εδώ όταν τελειώσετε.';

  @override
  String get payWaiting => 'Αναμονή πληρωμής…';

  @override
  String get payDone => 'Πληρώθηκε. Η θέση χορηγίας είναι ενεργή.';

  @override
  String payFailed(String reason) {
    return 'Η πληρωμή απέτυχε: $reason';
  }

  @override
  String get payNeedStore =>
      'Καταχωρίστε πρώτα ένα κατάστημα και περιμένετε την έγκριση.';

  @override
  String get payTestNote => 'Δοκιμαστική πληρωμή — καμία πραγματική χρέωση.';

  @override
  String get priceOnRequest => 'Κατόπιν αιτήματος';

  @override
  String get sponsorExplain =>
      'Τα χορηγούμενα καταστήματα εμφανίζονται πρώτα στην αναζήτηση και στις προτάσεις «Για εσάς», πάντα με την ένδειξη «Χορηγούμενο». Δεν αναμειγνύονται ποτέ με τις βαθμολογίες πελατών.';

  @override
  String get searchHint => 'Κατάστημα, πιάτο, περιοχή ή σταθμός';

  @override
  String get placesHeader => 'Μέρη';

  @override
  String get storesHeader => 'Καταστήματα';

  @override
  String get noStoresYet => 'Δεν υπάρχουν ακόμη καταστήματα που ταιριάζουν';

  @override
  String searchNothing(String q) {
    return 'Κανένα αποτέλεσμα για «$q»';
  }

  @override
  String get filterHonbap => 'Φαγητό για έναν';

  @override
  String get filterHonsul => 'Ποτό για έναν';

  @override
  String get reset => 'Επαναφορά';

  @override
  String get registerMyStore => 'Καταχώριση του καταστήματός μου';

  @override
  String get sponsored => 'Χορηγούμενο';

  @override
  String get visitedBefore => 'Έχω πάει';

  @override
  String menuMatch(String menu) {
    return 'Μενού: $menu';
  }

  @override
  String get mapNeedsKey =>
      'Προσθέστε το Client ID του Naver Map για να εμφανιστεί εδώ ο χάρτης.\n(--dart-define-from-file=config/dart_defines.json)';

  @override
  String get promise => 'Υπόσχεση «Για έναν»';

  @override
  String get soloMenu => 'Μενού για έναν';

  @override
  String get approx => 'περ. ';

  @override
  String get estimateNote =>
      'Οι τιμές με «περ.» είναι εκτιμήσεις που δεν έχει επιβεβαιώσει ακόμη το κατάστημα. Οι πραγματικές τιμές μπορεί να διαφέρουν.';

  @override
  String get ourRatings => 'Βαθμολογίες πελατών';

  @override
  String get naverReviews => 'Κριτικές στο Naver';

  @override
  String get directions => 'Οδηγίες';

  @override
  String get didYouVisit => 'Έχετε πάει;';

  @override
  String get myRating => 'Η βαθμολογία μου (πατήστε για αλλαγή)';

  @override
  String get markVisited => 'Σήμανση ως επίσκεψη';

  @override
  String get markedVisited => 'Σημειώθηκε επίσκεψη (πατήστε για αφαίρεση)';

  @override
  String get visitedSaved => 'Αποθηκεύτηκε ως επίσκεψη';

  @override
  String get visitedRemoved => 'Η επίσκεψη αφαιρέθηκε';

  @override
  String get reportButton => 'Δεν είναι για έναν ή έκλεισε';

  @override
  String get reportWhat => 'Τι δεν πήγε καλά;';

  @override
  String reportDone(String reason, int n) {
    return 'Η αναφορά καταχωρίστηκε ($reason, $n μέχρι τώρα). Θα το ελέγξουμε και θα ενημερώσουμε.';
  }

  @override
  String get preCertCandidate =>
      'Δεν έχει πιστοποιηθεί ακόμη. Εμφανίζεται ως υποψήφιο επειδή το αναζητούν με «φαγητό για έναν». Αν δεν ισχύει, πείτε μας παρακάτω.';

  @override
  String get preCertFranchise =>
      'Δεν έχει πιστοποιηθεί ακόμη, αλλά εδώ είναι συνηθισμένο να τρώει κανείς μόνος.';

  @override
  String get seat => 'Θέση';

  @override
  String get seatPromise => 'Καθίστε όπου θέλετε';

  @override
  String get meal => 'Γεύμα';

  @override
  String get mealPromise => 'Κανονική μερίδα για έναν';

  @override
  String get sameForSolo => 'Οι παραγγελίες για έναν σερβίρονται το ίδιο';

  @override
  String get service => 'Εξυπηρέτηση';

  @override
  String get servicePromise => 'Χωρίς πίεση';

  @override
  String headsUp(Object note) {
    return 'Σημείωση: $note';
  }

  @override
  String get noRatingsYet => 'Δεν υπάρχουν βαθμολογίες ακόμη';

  @override
  String ratingLine(String avg, int n) {
    return '$avg · $n βαθμολογίες';
  }

  @override
  String howWasIt(String name) {
    return 'Πώς ήταν το $name;';
  }

  @override
  String get tapOnce => 'Μόνο ένα πάτημα. Η πρώτη βαθμολογία δίνει 100p.';

  @override
  String get later => 'Αργότερα';

  @override
  String get recTitle => 'Πού θα φάτε μόνοι σήμερα;';

  @override
  String get recSub =>
      'Σε ακτίνα 3 km λαμβάνουμε υπόψη το συνηθισμένο εύρος τιμών σας, την απόσταση, τις βαθμολογίες και τα μέρη όπου έχετε πάει.';

  @override
  String get surpriseButton => 'Εκπλήξτε με';

  @override
  String get byScore => 'Κατά βαθμολογία';

  @override
  String get all => 'Όλα';

  @override
  String recError(String error) {
    return 'Δεν ήταν δυνατή η φόρτωση προτάσεων: $error';
  }

  @override
  String get recEmpty =>
      'Δεν υπάρχουν ακόμη καταχωρισμένα καταστήματα κοντά σας';

  @override
  String get profileTitle => 'Δείτε πού πηγαίνουν άτομα σαν εσάς (προαιρετικό)';

  @override
  String get similarTooltip => 'Προτάσεις από άτομα σαν εμένα';

  @override
  String soloMenuPrice(String price) {
    return 'μενού για έναν περ. $price';
  }

  @override
  String get myTitle => 'Το ημερολόγιό μου «για έναν»';

  @override
  String get points => 'Πόντοι';

  @override
  String get ratings => 'Βαθμολογίες';

  @override
  String get visits => 'Επισκέψεις';

  @override
  String get badge => 'Σήμα';

  @override
  String get notYet => 'κανένα';

  @override
  String get pointsNote =>
      '100p για την πρώτη βαθμολογία κάθε καταστήματος, σήματα και μπόνους στις 5 · 20 · 50 βαθμολογίες.';

  @override
  String get favorites => 'Τα αγαπημένα μου (👍 και πάνω)';

  @override
  String get favoritesEmpty =>
      'Τίποτα ακόμη. Δώστε 👍 σε ένα κατάστημα που επισκεφτήκατε και θα εμφανιστεί εδώ.';

  @override
  String get notAgain => 'Όχι ξανά';

  @override
  String get visitsHeader => 'Επισκέψεις (αυτόματα με GPS)';

  @override
  String get visitsNote =>
      'Καταγράφεται όσο η εφαρμογή είναι ανοιχτή, με βάση το πλησιέστερο κατάστημα. Λάθος μέρος; Πατήστε ✕ — διαγράφεται και από τον διακομιστή.';

  @override
  String get auto => 'αυτόματα';

  @override
  String get manual => 'χειροκίνητα';

  @override
  String get areYouOwner => 'Είστε ιδιοκτήτης καταστήματος;';

  @override
  String get ownerArea => 'Σελίδα ιδιοκτήτη';

  @override
  String get adRequest => 'Αίτημα διαφήμισης';

  @override
  String get registerTitle => 'Καταχώριση του καταστήματός μου';

  @override
  String get myRegistrations => 'Τα αιτήματά μου';

  @override
  String get promise3 => 'Οι τρεις υποσχέσεις «Για έναν»';

  @override
  String get promise3Body =>
      '① Όποιος έρχεται μόνος είναι ευπρόσδεκτος σε κάθε θέση ② Κανονική μερίδα για έναν (ό,τι αλλάζει λέγεται από πριν) ③ Χωρίς πίεση';

  @override
  String get storeName => 'Όνομα καταστήματος';

  @override
  String get phoneOptional => 'Τηλέφωνο (προαιρετικό)';

  @override
  String get kind => 'Τύπος';

  @override
  String get cuisinesMulti => 'Κουζίνα (επιλέξτε πολλές)';

  @override
  String get drinksMulti => 'Ποτά (επιλέξτε πολλά)';

  @override
  String get seatQuestion =>
      'Θέσεις — μπορεί να ζητήσετε από όσους έρχονται μόνοι να μοιραστούν τραπέζι όταν έχει κόσμο;';

  @override
  String get shareNoteHint =>
      'Πότε και σε ποια τραπέζια (π.χ. μεσημέρι καθημερινών, τραπέζια για 4)';

  @override
  String get soloNoteHint =>
      'Τι αλλάζει σε παραγγελία για έναν (π.χ. 4 συνοδευτικά → 3). Αφήστε κενό αν τίποτα';

  @override
  String get bizDocRequired => 'Φωτογραφία άδειας επιχείρησης (υποχρεωτικό)';

  @override
  String get bizDocNote =>
      'Η φωτογραφία ανεβαίνει και διαβάζεται αυτόματα στον διακομιστή μας (αριθμός μητρώου, επωνυμία, ιδιοκτήτης) και διασταυρώνεται με την Εθνική Φορολογική Υπηρεσία της Κορέας. Φυλάσσεται ιδιωτικά, χρησιμοποιείται μόνο για αυτόν τον έλεγχο και διαγράφεται όταν διαγράψετε τον λογαριασμό σας.';

  @override
  String get bizDocUpload => 'Ανέβασμα άδειας επιχείρησης';

  @override
  String get menuPhotosOptional => 'Φωτογραφίες μενού (προαιρετικό, πολλές)';

  @override
  String get menuPhotosNote =>
      'Διαβάζουμε ονόματα πιάτων και τιμές για το «Μενού για έναν» και τις προτάσεις.';

  @override
  String get submitRegister => 'Υποβολή';

  @override
  String get registering => 'Ανέβασμα…';

  @override
  String get registerFree =>
      'Η καταχώριση είναι δωρεάν. Όταν ένα κατάστημα συγκεντρώσει ορισμένο αριθμό βαθμολογιών, ίσως εισαγάγουμε χρέωση — θα ενημερωθείτε από πριν.';

  @override
  String get needNameAndDoc =>
      'Απαιτούνται όνομα καταστήματος και φωτογραφία άδειας επιχείρησης';

  @override
  String get accepted => 'Παραλήφθηκε';

  @override
  String get acceptedBody =>
      'Ελέγχουμε την άδεια επιχείρησης και το κατάστημα συνήθως εμφανίζεται σε λίγα λεπτά. Δείτε το αποτέλεσμα παρακάτω στα «Τα αιτήματά μου».';

  @override
  String registerFailed(String error) {
    return 'Η υποβολή απέτυχε: $error';
  }

  @override
  String get takePhoto => 'Λήψη φωτογραφίας';

  @override
  String get fromGallery => 'Επιλογή από τη συλλογή';

  @override
  String get regApproved => 'Εγκρίθηκε · στον χάρτη';

  @override
  String regRejected(String reason) {
    return 'Απορρίφθηκε · $reason';
  }

  @override
  String get regError => 'Έλεγχος (νέα προσπάθεια μετά από σφάλμα)';

  @override
  String get regPending => 'Έλεγχος · συνήθως ολοκληρώνεται σε λίγα λεπτά';

  @override
  String get adTitle => 'Αίτημα διαφήμισης';

  @override
  String get adWhich => 'Ποια διαφήμιση θέλετε;';

  @override
  String get adPlanTopLocal => 'Θέση χορηγίας γειτονιάς';

  @override
  String get adPlanTopLocalDesc =>
      '5–10 κοντινά καταστήματα εναλλάσσονται στην κορυφή του «Τι να φάω;» και της αναζήτησης. Η φθηνότερη επιλογή.';

  @override
  String get adPlanTopSolo => 'Αποκλειστική θέση χορηγίας';

  @override
  String get adPlanTopSoloDesc =>
      'Μόνο το κατάστημά σας στην κορυφή της αναζήτησης και των προτάσεων «Για εσάς», με την ένδειξη «Χορηγούμενο».';

  @override
  String get adPlanCoupon => 'Κουπόνι έκπτωσης';

  @override
  String get adPlanCouponDesc =>
      'Ένα κουπόνι στη σελίδα του καταστήματος που οι πελάτες εξαργυρώνουν με πόντους κριτικών.';

  @override
  String get adPlanInsta => 'Τοπική διαφήμιση στο Instagram';

  @override
  String get adPlanInstaDesc =>
      'Δημιουργούμε και τρέχουμε για εσάς καμπάνια Instagram με γεωγραφική στόχευση.';

  @override
  String get period => 'Περίοδος';

  @override
  String get contact => 'Επικοινωνία (τηλέφωνο ή email)';

  @override
  String get noteOptional => 'Σημείωση (προαιρετικό)';

  @override
  String get submit => 'Υποβολή';

  @override
  String get sending => 'Αποστολή…';

  @override
  String get adNote =>
      'Τα χορηγούμενα καταστήματα φέρουν την ένδειξη «Χορηγούμενο» και δεν αναμειγνύονται ποτέ με τις βαθμολογίες πελατών ή την κατάταξη πιστοποίησης. Θα σας πούμε την τιμή όταν σας καλέσουμε.';

  @override
  String get adAccepted => 'Το αίτημα στάλθηκε';

  @override
  String get adAcceptedBody =>
      'Θα επικοινωνήσουμε μαζί σας μέσα σε μία ημέρα για να ορίσουμε τιμή και ημερομηνία έναρξης και θα σας εξηγήσουμε τότε την πληρωμή.';

  @override
  String get adNeedNameContact =>
      'Συμπληρώστε το όνομα του καταστήματος και στοιχεία επικοινωνίας';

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
    return 'Συνεργαζόμενη μάρκα · $kind';
  }

  @override
  String badgeOk(String kind) {
    return 'Κατάλληλο για έναν';
  }

  @override
  String badgeCandidate(String kind) {
    return 'Μη επαληθευμένο';
  }

  @override
  String get myLocation => 'Η τοποθεσία μου';

  @override
  String get locationDenied =>
      'Η άδεια τοποθεσίας είναι απενεργοποιημένη, οπότε δεν μπορούμε να βρούμε πού είστε. Επιτρέψτε την στις Ρυθμίσεις.';

  @override
  String get locationOff =>
      'Οι υπηρεσίες τοποθεσίας είναι απενεργοποιημένες. Ενεργοποιήστε τες στις Ρυθμίσεις.';

  @override
  String get locationFailed =>
      'Δεν ήταν δυνατός ο εντοπισμός σας. Δοκιμάστε ξανά σε λίγο.';

  @override
  String get openSettings => 'Άνοιγμα Ρυθμίσεων';

  @override
  String get findNearby => 'Βρείτε μέρη κοντά σας';

  @override
  String get noStoresHint =>
      'Δοκιμάστε να μετακινήσετε τον χάρτη ή να μειώσετε τα φίλτρα.';

  @override
  String get deleteMyData => 'Διαγραφή όλων των καταγραφών μου';

  @override
  String get deleteMyDataBody =>
      'Οι βαθμολογίες, οι επισκέψεις, οι πόντοι, το φύλο και η ηλικιακή σας ομάδα διαγράφονται από τον διακομιστή μας και δεν ανακτώνται.';

  @override
  String get deleteMyDataDone => 'Όλες οι καταγραφές σας διαγράφηκαν.';

  @override
  String get loadFailed => 'Δεν ήταν δυνατή η φόρτωση. Ελέγξτε τη σύνδεσή σας.';

  @override
  String get ownerSignIn => 'Σύνδεση ιδιοκτήτη';

  @override
  String get ownerGate =>
      'Συνδεθείτε για να καταχωρίσετε και να διαχειριστείτε το κατάστημά σας. Η καταχώριση είναι δωρεάν.';

  @override
  String get agreeTerms =>
      'Αποδέχομαι τους Όρους χρήσης και την Πολιτική απορρήτου';

  @override
  String get needAgree => 'Αποδεχτείτε τους Όρους και την Πολιτική απορρήτου.';

  @override
  String get soloMainLegend => '👍 = καλό κυρίως πιάτο για έναν';

  @override
  String get noRatingsHint =>
      'Δεν υπάρχουν βαθμολογίες ακόμη. Αν έχετε πάει, αφήστε την πρώτη.';

  @override
  String get navDefault => 'Χάρτες';

  @override
  String get tooMany => 'Πάρα πολλά αιτήματα. Δοκιμάστε ξανά αργότερα.';

  @override
  String get reachWalk => 'Με τα πόδια';

  @override
  String reachCar(int n) {
    return '$n λεπτά με αυτοκίνητο';
  }

  @override
  String get reachCarHour => '1 ώρα με αυτοκίνητο';

  @override
  String etaCar(int n) {
    return '~$n λεπτά με αυτοκίνητο';
  }

  @override
  String etaWalk(int n) {
    return '~$n λεπτά με τα πόδια';
  }

  @override
  String get navTransit => 'ΜΜΜ & περπάτημα';

  @override
  String get navCar => 'Με αυτοκίνητο (πλοήγηση)';

  @override
  String get partnerRequest => 'Αίτημα συνεργασίας';

  @override
  String get partnerTitle => 'Αίτημα συνεργασίας';

  @override
  String get partnerIntro =>
      'Τα καταστήματα που υπόσχονται τις τρεις αρχές παίρνουν τη σήμανση «Πιστοποίηση για έναν» και ένα αυτοκόλλητο για την πόρτα. Προς το παρόν είναι δωρεάν. Το μόνο έγγραφο που χρειάζεται είναι μια φωτογραφία της βεβαίωσης εγγραφής επιχείρησης. Το όνομα και τη διεύθυνση τα παίρνουμε από εκεί.';

  @override
  String get partnerP1 =>
      'Θέσεις — όποιος έρχεται μόνος μπορεί να πάρει οποιαδήποτε ελεύθερη θέση. Αν ίσως ζητήσουμε να μοιραστεί τραπέζι, το λέμε από πριν.';

  @override
  String get partnerP2 =>
      'Μερίδες — δεχόμαστε παραγγελίες για έναν. Κάθε διαφορά αναφέρεται στο μενού και στην εφαρμογή.';

  @override
  String get partnerP3 =>
      'Εξυπηρέτηση — χωρίς πίεση, χωρίς βιασύνη, με την ίδια φιλοξενία.';

  @override
  String get partnerPhone => 'Τηλέφωνο';

  @override
  String get partnerContact => 'Υπεύθυνος επικοινωνίας';

  @override
  String get partnerNote => 'Σημείωση (προαιρετικό)';

  @override
  String get partnerSubmit => 'Αποστολή αιτήματος';

  @override
  String get partnerNeedAgree => 'Συμφωνήστε και με τις τρεις αρχές.';

  @override
  String partnerDone(String no) {
    return 'Αριθμός αιτήματος $no\nΗ ομάδα μας θα το ελέγξει και θα το εγκρίνει. Αναφέρετε αυτόν τον αριθμό όταν επικοινωνείτε μαζί μας.';
  }

  @override
  String get partnersHeader => 'Αιτήματα συνεργασίας';

  @override
  String get partnerPending => 'Υπό έλεγχο';

  @override
  String get partnerApproved => 'Εγκρίθηκε';

  @override
  String partnerRejected(String reason) {
    return 'Σε αναμονή: $reason';
  }

  @override
  String get partnerFailed =>
      'Δεν ήταν δυνατή η αποστολή του αιτήματος. Δοκιμάστε ξανά σε λίγο.';

  @override
  String get partnerBizDoc => 'Βεβαίωση εγγραφής επιχείρησης';

  @override
  String get partnerBizHint =>
      'Φωτογραφίστε την ευθεία ώστε το κείμενο να είναι ευανάγνωστο.';

  @override
  String get partnerNeedDoc =>
      'Προσθέστε τη φωτογραφία της βεβαίωσης και ένα τηλέφωνο.';

  @override
  String get qrLink => 'Σύνδεση αυτοκόλλητων QR';

  @override
  String get qrIntro =>
      'Κολλήστε το και μετά σαρώστε το εδώ για να το συνδέσετε με αυτό το κατάστημα. Για αυτοκόλλητα τραπεζιών επιλέξτε πρώτα τον αριθμό· αυξάνεται κατά ένα μετά από κάθε σάρωση.';

  @override
  String get qrDoor => 'Πόρτα';

  @override
  String get qrTable => 'Τραπέζι';

  @override
  String get qrCodeHint =>
      'Κωδικός αυτοκόλλητου 6 χαρακτήρων (αν η κάμερα δεν λειτουργεί)';

  @override
  String get qrLinkManual => 'Σύνδεση με κωδικό';

  @override
  String get qrNone => 'Δεν έχουν συνδεθεί ακόμη αυτοκόλλητα.';

  @override
  String get qrFail =>
      'Η σύνδεση απέτυχε. Ελέγξτε τον κωδικό του αυτοκόλλητου.';

  @override
  String qrLinked(String where, String code) {
    return 'Συνδέθηκε με $where ($code)';
  }

  @override
  String qrTableN(String n) {
    return 'Τραπέζι $n';
  }

  @override
  String qrScans(String n, String m) {
    return '$n σαρώσεις · $m σε 30 ημέρες';
  }

  @override
  String get travelerMode => 'Λειτουργία ταξιδιώτη';

  @override
  String get travelerHint =>
      'Πρώτα τα τοπικά χαρακτηριστικά πιάτα, μετά τα κορεατικά πιάτα που προβάλλονται περισσότερο στα food blog.';

  @override
  String get googleReviews => 'Κριτικές στους Χάρτες Google';

  @override
  String get countryLabel => 'Από πού είστε; (προαιρετικό)';

  @override
  String get ratingsByCountry => 'Βαθμολογίες ανά εθνικότητα';

  @override
  String dishFind(String name) {
    return 'Βρείτε μέρη που σερβίρουν $name';
  }

  @override
  String get dishKnownFor => 'Γνωστό για';

  @override
  String get dishKoreanName => 'Κορεατική ονομασία';

  @override
  String get dishGuess =>
      'Εκτιμάται από το όνομα και την κατηγορία του καταστήματος, οπότε το πραγματικό μενού μπορεί να διαφέρει.';

  @override
  String get partnerStoreName => 'Όνομα καταστήματος';

  @override
  String get partnerBizLater =>
      'Δεν χρειάζεται το πιστοποιητικό επιχείρησης τώρα. Μπορείτε να το προσθέσετε αργότερα.';

  @override
  String get partnerNeedName =>
      'Εισάγετε το όνομα του καταστήματος και έναν αριθμό τηλεφώνου.';

  @override
  String get partnerAddBiz => 'Ανέβασμα πιστοποιητικού';

  @override
  String get partnerAddMenu => 'Ανέβασμα φωτογραφιών μενού';

  @override
  String get partnerAttached => 'Ανέβηκε.';

  @override
  String get closedNow => 'Κλειστό τώρα';

  @override
  String get openOnly => 'Μόνο ανοιχτά μέρη';

  @override
  String showClosed(int n) {
    return 'Εμφάνιση και $n κλειστών μερών';
  }

  @override
  String continueWith(String name) {
    return 'Συνέχεια με $name';
  }

  @override
  String get orEmail => 'ή με email';

  @override
  String get socialAgree =>
      'Συνεχίζοντας αποδέχεστε τους Όρους Χρήσης και την Πολιτική Απορρήτου.';

  @override
  String get loginCancelled => 'Η σύνδεση ακυρώθηκε.';

  @override
  String get viewAsGuest => 'Δείτε την οθόνη των πελατών';

  @override
  String get ownerAlsoGuest =>
      'Ο λογαριασμός ιδιοκτήτη λειτουργεί και ως λογαριασμός πελάτη. Περιηγηθείτε στις καρτέλες Εύρεση, Προτάσεις και Το ημερολόγιό μου.';

  @override
  String get menuManage => 'Μενού και μετάφραση';

  @override
  String get menuIntro =>
      'Προσθέστε τα πιάτα και τις τιμές σας. Αναζητούμε κάθε όνομα στο λεξικό φαγητών μας και το δείχνουμε στους πελάτες σε 30 γλώσσες.';

  @override
  String get menuAdd => 'Προσθήκη πιάτου';

  @override
  String get menuEdit => 'Επεξεργασία πιάτου';

  @override
  String get menuName => 'Όνομα (στα κορεατικά)';

  @override
  String get menuPrice => 'Τιμή (γουόν)';

  @override
  String get menuEnName => 'Αγγλικό όνομα (προαιρετικό)';

  @override
  String get menuEnHint =>
      'Συμπληρώστε το αν η μετάφραση είναι λάθος ή λείπει.';

  @override
  String get menuSolo => 'ΟΚ για έναν';

  @override
  String get menuSide => 'Συνοδευτικό ή ποτό';

  @override
  String get menuSave => 'Αποθήκευση και μετάφραση';

  @override
  String get menuSaved => 'Αποθηκεύτηκε.';

  @override
  String get menuUnsaved => 'Έχετε αλλαγές που δεν αποθηκεύτηκαν ακόμη.';

  @override
  String get menuEmpty => 'Δεν υπάρχουν πιάτα ακόμη. Προσθέστε το πρώτο σας.';

  @override
  String get menuPreviewLang => 'Γλώσσα προεπισκόπησης';

  @override
  String get menuHowDict => 'Λεξικό';

  @override
  String get menuHowPart => 'Ελέγξτε το';

  @override
  String get menuHowOwner => 'Δικό σας κείμενο';

  @override
  String get menuHowRoman => 'Μόνο ήχος';

  @override
  String get menuHowHelp =>
      'Τα πιάτα με την ένδειξη «Ελέγξτε το» ή «Μόνο ήχος» δεν βρέθηκαν ακριβώς στο λεξικό. Πατήστε το πιάτο και προσθέστε αγγλικό όνομα.';

  @override
  String get menuOpenGuest => 'Μενού πελατών';

  @override
  String get menuOpenPrint => 'Εκτύπωση μενού (PDF)';

  @override
  String get menuNeedQr =>
      'Φτιάξτε πρώτα ένα QR — το μενού ανοίγει από τον σύνδεσμό του.';

  @override
  String get menuBadInput => 'Εισαγάγετε όνομα και τιμή.';

  @override
  String menuSaveFail(String reason) {
    return 'Δεν ήταν δυνατή η αποθήκευση. $reason';
  }

  @override
  String get menuDelete => 'Διαγραφή';

  @override
  String get menuDone => 'Τέλος';

  @override
  String get qrMake => 'Δημιουργία QR';

  @override
  String get qrMakeIntro =>
      'Φτιάξτε ένα QR για την πόρτα ή για κάθε τραπέζι και εκτυπώστε το μόνοι σας. Οι πελάτες το σκανάρουν για να διαβάσουν το μενού στη γλώσσα τους.';

  @override
  String qrMakeButton(String where) {
    return 'Δημιουργία QR για $where';
  }

  @override
  String get qrMadeNone => 'Δεν υπάρχει QR ακόμη.';

  @override
  String get qrOpenImage => 'Άνοιγμα εικόνας QR';

  @override
  String get qrCopy => 'Αντιγραφή συνδέσμου';

  @override
  String get qrCopied => 'Αντιγράφηκε.';

  @override
  String get qrMakeFail => 'Δεν ήταν δυνατή η δημιουργία QR. Δοκιμάστε ξανά.';
}
