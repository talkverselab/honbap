// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appTitle => 'Honbap: Table for One';

  @override
  String get appShortName => 'Honbap';

  @override
  String get tabFind => 'Suchen';

  @override
  String get tabRecommend => 'Für dich';

  @override
  String get tabMy => 'Mein Log';

  @override
  String get tabOwner => 'Inhaber';

  @override
  String get language => 'Sprache';

  @override
  String get langSystem => 'System';

  @override
  String get langKo => '한국어';

  @override
  String get langEn => 'English';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get confirm => 'OK';

  @override
  String get close => 'Schließen';

  @override
  String get retry => 'Erneut versuchen';

  @override
  String get onboardTitle => 'Nur Lokale, in denen du allein willkommen bist';

  @override
  String get onboardSub => 'Zertifizierte Lokale versprechen diese drei Dinge. Alle anderen sind Kandidaten, die sich gut für Alleinesser eignen dürften.';

  @override
  String get principleSeatTitle => 'Jeder Platz';

  @override
  String get principleSeatBody => 'Auch allein kannst du dich an einen freien 2er- oder 4er-Tisch setzen. Lokale, die dich evtl. um Tischteilen bitten, sagen das vorher.';

  @override
  String get principleMealTitle => 'Eine richtige Einzelportion';

  @override
  String get principleMealBody => 'Einzelportionen sind willkommen. Lokale, die dann weniger Beilagen servieren, sagen das vorher.';

  @override
  String get principleRespectTitle => 'Ganz entspannt';

  @override
  String get principleRespectBody => 'Niemand drängt dich oder bittet dich, den Platz zu wechseln.';

  @override
  String get onboardLocation => 'Erlaube den Standort für Tipps in der Nähe. Bei geöffneter App wird ein Lokal als „besucht“ gespeichert, wenn du über 10 Minuten in der Nähe bleibst. Besuche kannst du in Mein Log jederzeit löschen.';

  @override
  String get start => 'Los geht\'s';

  @override
  String get roleTitle => 'Wie möchtest du die App nutzen?';

  @override
  String get roleCustomer => 'Ich bin Gast';

  @override
  String get roleCustomerBody => 'Ohne Anmeldung. Bewertungen und Besuche werden nur unter einer anonymen Geräte-ID auf unserem Server gespeichert. Du kannst alles in Mein Log löschen.';

  @override
  String get roleOwner => 'Login für Inhaber';

  @override
  String get roleOwnerBody => 'Registriere dein Lokal mit deiner Gewerbeanmeldung und buche gesponserte Plätze.';

  @override
  String get ownerLoginTitle => 'Inhaber-Login';

  @override
  String get ownerSignupTitle => 'Inhaber-Registrierung';

  @override
  String get email => 'E-Mail';

  @override
  String get password => 'Passwort';

  @override
  String get passwordHint => 'Mind. 8 Zeichen';

  @override
  String get ownerName => 'Name oder Lokalname';

  @override
  String get phone => 'Telefon';

  @override
  String get signIn => 'Anmelden';

  @override
  String get signUp => 'Registrieren';

  @override
  String get switchToSignup => 'Noch kein Konto · Registrieren';

  @override
  String get switchToLogin => 'Schon ein Konto · Anmelden';

  @override
  String get loginFailed => 'E-Mail oder Passwort falsch';

  @override
  String get emailExists => 'Diese E-Mail ist bereits registriert';

  @override
  String authFailed(String error) {
    return 'Anmeldung fehlgeschlagen: $error';
  }

  @override
  String get ownerTerms => 'Mit der Registrierung stimmst du zu, dass deine Unternehmensdaten beim koreanischen Finanzamt (NTS) geprüft werden.';

  @override
  String get ownerHomeTitle => 'Inhaber';

  @override
  String get howItWorks => 'Lokal registrieren (kostenlos) → Gewerbeanmeldung wird automatisch geprüft → nach Freigabe erscheint es auf der Karte als „zertifiziert für Alleinesser“.';

  @override
  String get myStores => 'Meine Lokale';

  @override
  String get noStores => 'Noch keine Lokale. Lade ein Foto deiner Gewerbeanmeldung hoch und du bist in wenigen Minuten auf der Karte.';

  @override
  String get registerStore => 'Lokal registrieren';

  @override
  String get free => 'Kostenlos';

  @override
  String get sponsorBuy => 'Sponsoring buchen';

  @override
  String sponsoredUntil(String date) {
    return 'Gesponsert bis $date';
  }

  @override
  String get notSponsored => 'Nicht gesponsert';

  @override
  String get registrationsHeader => 'Registrierungsanfragen';

  @override
  String get ordersHeader => 'Zahlungen';

  @override
  String get orderPaid => 'Bezahlt';

  @override
  String get orderPending => 'Offen';

  @override
  String get orderFailed => 'Fehlgeschlagen';

  @override
  String get deleteAccount => 'Konto löschen';

  @override
  String get deleteAccountBody => 'Deine E-Mail, dein Passwort, Name, Telefonnummer, Registrierungsanfragen (inkl. Fotos der Gewerbeanmeldung und Speisekarte) und Werbeanfragen werden sofort gelöscht und können nicht wiederhergestellt werden. Freigegebene Lokale bleiben auf der Karte, sind aber nicht mehr mit diesem Konto verknüpft. Zahlungsdaten werden so lange aufbewahrt, wie es das Gesetz verlangt.';

  @override
  String get deleteAccountDone => 'Dein Konto wurde gelöscht.';

  @override
  String get deleteAccountFailed => 'Konto konnte nicht gelöscht werden. Bitte versuche es gleich noch einmal.';

  @override
  String get privacyPolicy => 'Datenschutz';

  @override
  String get termsOfUse => 'AGB';

  @override
  String get support => 'Support';

  @override
  String get signOut => 'Abmelden';

  @override
  String get adInquiry => 'Anfrage zu Gutscheinen & Instagram-Werbung';

  @override
  String loggedInAs(String email) {
    return 'Angemeldet als $email';
  }

  @override
  String get payTitle => 'Gesponserter Platz';

  @override
  String get chooseStore => 'Welches Lokal?';

  @override
  String get chooseProduct => 'Produkt';

  @override
  String get duration => 'Laufzeit';

  @override
  String monthsN(int n) {
    return '$n Mon.';
  }

  @override
  String perMonth(String price) {
    return '$price/Monat';
  }

  @override
  String total(String amount) {
    return 'Gesamt $amount';
  }

  @override
  String get payNow => 'Bezahlen';

  @override
  String get payOpening => 'Die Zahlungsseite wurde im Browser geöffnet. Komm danach hierher zurück.';

  @override
  String get payWaiting => 'Zahlung wird geprüft…';

  @override
  String get payDone => 'Bezahlt. Dein Sponsoring ist jetzt aktiv.';

  @override
  String payFailed(String reason) {
    return 'Zahlung fehlgeschlagen: $reason';
  }

  @override
  String get payNeedStore => 'Registriere zuerst ein Lokal und warte auf die Freigabe.';

  @override
  String get payTestNote => 'Testzahlungsmodus – es wird nichts berechnet.';

  @override
  String get priceOnRequest => 'Auf Anfrage';

  @override
  String get sponsorExplain => 'Gesponserte Lokale erscheinen zuerst in der Suche und unter Für dich, immer mit „Gesponsert“ markiert. Gästebewertungen werden nie damit vermischt.';

  @override
  String get searchHint => 'Lokal, Gericht, Gegend oder Station';

  @override
  String get placesHeader => 'Orte';

  @override
  String get storesHeader => 'Lokale';

  @override
  String get noStoresYet => 'Noch keine passenden Lokale';

  @override
  String searchNothing(String q) {
    return 'Keine Ergebnisse für „$q“';
  }

  @override
  String get filterHonbap => 'Allein essen';

  @override
  String get filterHonsul => 'Allein trinken';

  @override
  String get reset => 'Zurücksetzen';

  @override
  String get registerMyStore => 'Mein Lokal eintragen';

  @override
  String get sponsored => 'Gesponsert';

  @override
  String get visitedBefore => 'Schon besucht';

  @override
  String menuMatch(String menu) {
    return 'Speisekarte: $menu';
  }

  @override
  String get mapNeedsKey => 'Trage die Naver Map Client ID ein, um hier die Karte zu sehen.\n(--dart-define-from-file=config/dart_defines.json)';

  @override
  String get promise => 'Versprechen für Alleinesser';

  @override
  String get soloMenu => 'Einzelgericht';

  @override
  String get approx => 'ca. ';

  @override
  String get estimateNote => 'Preise mit „ca.“ sind Schätzungen, die das Lokal noch nicht bestätigt hat. Der tatsächliche Preis kann abweichen.';

  @override
  String get ourRatings => 'Gästebewertungen';

  @override
  String get naverReviews => 'Naver-Bewertungen';

  @override
  String get directions => 'Route';

  @override
  String get didYouVisit => 'Warst du schon hier?';

  @override
  String get myRating => 'Meine Bewertung (zum Ändern tippen)';

  @override
  String get markVisited => 'Als besucht markieren';

  @override
  String get markedVisited => 'Besucht (zum Entfernen tippen)';

  @override
  String get visitedSaved => 'Als besucht gespeichert';

  @override
  String get visitedRemoved => 'Besuch entfernt';

  @override
  String get reportButton => 'Nicht für Alleinesser oder geschlossen';

  @override
  String get reportWhat => 'Was war das Problem?';

  @override
  String reportDone(String reason, int n) {
    return 'Gemeldet ($reason, bisher $n). Wir prüfen das und passen es an.';
  }

  @override
  String get preCertCandidate => 'Noch nicht zertifiziert. Wird als Kandidat gezeigt, weil Leute es mit „allein essen“ suchen. Falls das nicht stimmt, sag es uns unten.';

  @override
  String get preCertFranchise => 'Noch nicht zertifiziert, aber Alleinesser sind hier üblich.';

  @override
  String get seat => 'Platz';

  @override
  String get seatPromise => 'Setz dich, wo du willst';

  @override
  String get meal => 'Essen';

  @override
  String get mealPromise => 'Eine richtige Einzelportion';

  @override
  String get sameForSolo => 'Einzelbestellungen kommen genauso';

  @override
  String get service => 'Service';

  @override
  String get servicePromise => 'Ganz entspannt';

  @override
  String get headsUp => 'Hinweis: {note}';

  @override
  String get noRatingsYet => 'Noch keine Bewertungen';

  @override
  String ratingLine(String avg, int n) {
    return '$avg · $n Bewertungen';
  }

  @override
  String howWasIt(String name) {
    return 'Wie war $name?';
  }

  @override
  String get tapOnce => 'Nur einmal tippen. Die erste Bewertung bringt 100p.';

  @override
  String get later => 'Später';

  @override
  String get recTitle => 'Wo isst du heute allein?';

  @override
  String get recSub => 'Im Umkreis von 3 km berücksichtigen wir deine übliche Preisklasse, die Entfernung, Bewertungen und Orte, an denen du schon warst.';

  @override
  String get surpriseButton => 'Überrasch mich';

  @override
  String get byScore => 'Nach Punkten';

  @override
  String get all => 'Alle';

  @override
  String recError(String error) {
    return 'Tipps konnten nicht geladen werden: $error';
  }

  @override
  String get recEmpty => 'In der Nähe sind noch keine Lokale eingetragen';

  @override
  String get profileTitle => 'Sieh, wohin Leute wie du gehen (optional)';

  @override
  String get similarTooltip => 'Tipps von Leuten wie dir';

  @override
  String soloMenuPrice(String price) {
    return 'Einzelgericht ca. $price';
  }

  @override
  String get myTitle => 'Mein Solo-Log';

  @override
  String get points => 'Punkte';

  @override
  String get ratings => 'Bewertungen';

  @override
  String get visits => 'Besucht';

  @override
  String get badge => 'Abzeichen';

  @override
  String get notYet => 'keins';

  @override
  String get pointsNote => '100p für deine erste Bewertung pro Lokal, Abzeichen und Bonus bei 5 · 20 · 50 Bewertungen.';

  @override
  String get favorites => 'Meine Stammlokale (ab 👍)';

  @override
  String get favoritesEmpty => 'Noch nichts. Gib einem besuchten Lokal ein 👍 und es erscheint hier.';

  @override
  String get notAgain => 'Nie wieder';

  @override
  String get visitsHeader => 'Besucht (automatisch per GPS)';

  @override
  String get visitsNote => 'Wird bei geöffneter App mit dem nächstgelegenen Lokal erfasst. Falscher Ort? Tippe auf ✕ – dann wird er auch vom Server gelöscht.';

  @override
  String get auto => 'auto';

  @override
  String get manual => 'manuell';

  @override
  String get areYouOwner => 'Hast du ein Lokal?';

  @override
  String get ownerArea => 'Inhaberbereich';

  @override
  String get adRequest => 'Werbung anfragen';

  @override
  String get registerTitle => 'Mein Lokal eintragen';

  @override
  String get myRegistrations => 'Meine Anfragen';

  @override
  String get promise3 => 'Die drei Solo-Versprechen';

  @override
  String get promise3Body => '① Alleinesser an jedem Tisch willkommen ② Richtige Einzelportion (Änderungen vorher sagen) ③ Ganz entspannt';

  @override
  String get storeName => 'Name des Lokals';

  @override
  String get phoneOptional => 'Telefon (optional)';

  @override
  String get kind => 'Art';

  @override
  String get cuisinesMulti => 'Küche (mehrere möglich)';

  @override
  String get drinksMulti => 'Getränke (mehrere möglich)';

  @override
  String get seatQuestion => 'Plätze: Bittest du Alleinesser bei viel Betrieb evtl., einen Tisch zu teilen?';

  @override
  String get shareNoteHint => 'Wann und welche Tische (z. B. werktags mittags, 4er-Tische)';

  @override
  String get soloNoteHint => 'Was sich bei Einzelbestellungen ändert (z. B. 4 Beilagen → 3). Leer lassen, wenn nichts';

  @override
  String get bizDocRequired => 'Foto der Gewerbeanmeldung (Pflicht)';

  @override
  String get bizDocNote => 'Das Foto wird auf unseren Server hochgeladen. Dort werden Registriernummer, Firmenname und Inhaber automatisch ausgelesen und vor der Freigabe mit dem koreanischen Finanzamt (NTS) abgeglichen. Es wird vertraulich gespeichert, nur dafür genutzt und mit deinem Konto gelöscht.';

  @override
  String get bizDocUpload => 'Gewerbeanmeldung hochladen';

  @override
  String get menuPhotosOptional => 'Fotos der Speisekarte (optional, mehrere)';

  @override
  String get menuPhotosNote => 'Wir lesen Gerichte und Preise für das „Einzelgericht“ und die Tipps aus.';

  @override
  String get submitRegister => 'Absenden';

  @override
  String get registering => 'Wird hochgeladen…';

  @override
  String get registerFree => 'Die Registrierung ist kostenlos. Ab einer bestimmten Zahl an Bewertungen führen wir evtl. eine Gebühr ein – das sagen wir dir vorher.';

  @override
  String get needNameAndDoc => 'Name des Lokals und Foto der Gewerbeanmeldung sind Pflicht';

  @override
  String get accepted => 'Eingegangen';

  @override
  String get acceptedBody => 'Wir prüfen die Gewerbeanmeldung, meist ist das Lokal in wenigen Minuten online. Das Ergebnis siehst du unten unter „Meine Anfragen“.';

  @override
  String registerFailed(String error) {
    return 'Senden fehlgeschlagen: $error';
  }

  @override
  String get takePhoto => 'Foto aufnehmen';

  @override
  String get fromGallery => 'Aus Galerie wählen';

  @override
  String get regApproved => 'Freigegeben · auf der Karte';

  @override
  String regRejected(String reason) {
    return 'Abgelehnt · $reason';
  }

  @override
  String get regError => 'Wird geprüft (neuer Versuch nach Fehler)';

  @override
  String get regPending => 'Wird geprüft · meist in wenigen Minuten';

  @override
  String get adTitle => 'Werbung anfragen';

  @override
  String get adWhich => 'Welche Werbung möchtest du?';

  @override
  String get adPlanTopLocal => 'Viertel-Sponsoring';

  @override
  String get adPlanTopLocalDesc => '5–10 Lokale aus der Nähe wechseln sich oben bei „Was esse ich?“ und in der Suche ab. Am günstigsten.';

  @override
  String get adPlanTopSolo => 'Exklusiv-Sponsoring';

  @override
  String get adPlanTopSoloDesc => 'Nur dein Lokal oben in der Suche und unter Für dich, markiert als „Gesponsert“.';

  @override
  String get adPlanCoupon => 'Rabattgutschein';

  @override
  String get adPlanCouponDesc => 'Ein Gutschein auf der Seite deines Lokals, den Gäste mit Bewertungspunkten einlösen.';

  @override
  String get adPlanInsta => 'Lokale Instagram-Werbung';

  @override
  String get adPlanInstaDesc => 'Wir erstellen und schalten für dich eine regional ausgerichtete Instagram-Kampagne.';

  @override
  String get period => 'Zeitraum';

  @override
  String get contact => 'Kontakt (Telefon oder E-Mail)';

  @override
  String get noteOptional => 'Notiz (optional)';

  @override
  String get submit => 'Absenden';

  @override
  String get sending => 'Wird gesendet…';

  @override
  String get adNote => 'Gesponserte Lokale sind als „Gesponsert“ markiert und werden nie mit Gästebewertungen oder Zertifizierungsrang vermischt. Den Preis nennen wir dir beim Kontakt.';

  @override
  String get adAccepted => 'Anfrage gesendet';

  @override
  String get adAcceptedBody => 'Wir melden uns innerhalb eines Tages, um Preis und Startdatum festzulegen, und erklären dir dann die Zahlung.';

  @override
  String get adNeedNameContact => 'Bitte Name des Lokals und Kontakt angeben';

  @override
  String adFailed(String error) {
    return 'Senden fehlgeschlagen: $error';
  }

  @override
  String badgeCertified(String kind) {
    return '$kind zertifiziert';
  }

  @override
  String badgePartner(String kind) {
    return 'Partnermarke · $kind';
  }

  @override
  String badgeOk(String kind) {
    return '$kind OK';
  }

  @override
  String badgeCandidate(String kind) {
    return '$kind: Kandidat';
  }

  @override
  String get myLocation => 'Mein Standort';

  @override
  String get locationDenied => 'Die Standortberechtigung ist aus, daher wissen wir nicht, wo du bist. Erlaube sie in den Einstellungen.';

  @override
  String get locationOff => 'Ortungsdienste sind ausgeschaltet. Schalte sie in den Einstellungen ein.';

  @override
  String get locationFailed => 'Standort nicht gefunden. Versuch es gleich noch einmal.';

  @override
  String get openSettings => 'Einstellungen öffnen';

  @override
  String get findNearby => 'In der Nähe suchen';

  @override
  String get noStoresHint => 'Verschiebe die Karte oder nutze weniger Filter.';

  @override
  String get deleteMyData => 'Alle meine Daten löschen';

  @override
  String get deleteMyDataBody => 'Deine Bewertungen, Besuche, Punkte, dein Geschlecht und deine Altersgruppe werden von unserem Server gelöscht und können nicht wiederhergestellt werden.';

  @override
  String get deleteMyDataDone => 'Alle deine Daten wurden gelöscht.';

  @override
  String get loadFailed => 'Laden fehlgeschlagen. Prüfe deine Verbindung.';

  @override
  String get ownerSignIn => 'Login für Inhaber';

  @override
  String get ownerGate => 'Melde dich an, um dein Lokal einzutragen und zu verwalten. Die Registrierung ist kostenlos.';

  @override
  String get agreeTerms => 'Ich stimme den Nutzungsbedingungen und der Datenschutzerklärung zu';

  @override
  String get needAgree => 'Bitte stimme den Bedingungen und der Datenschutzerklärung zu.';

  @override
  String get soloMainLegend => '👍 = gutes Hauptgericht für eine Person';

  @override
  String get noRatingsHint => 'Noch keine Bewertungen. Warst du schon hier? Gib die erste ab.';

  @override
  String get navDefault => 'Karten';

  @override
  String get tooMany => 'Zu viele Anfragen. Bitte versuch es später.';

  @override
  String get tierCertified => 'Zertifiziert';

  @override
  String get tierPartner => 'Partnermarke';

  @override
  String get tierFranchise => 'Solo OK';

  @override
  String get tierCandidate => 'Kandidat';

  @override
  String get kindHonbap => 'Allein essen';

  @override
  String get kindHonsul => 'Allein trinken';

  @override
  String get kindBoth => 'Essen & Trinken';

  @override
  String get cuisineKorean => 'Koreanisch';

  @override
  String get cuisineChinese => 'Chinesisch';

  @override
  String get cuisineJapanese => 'Japanisch';

  @override
  String get cuisineWestern => 'Westlich';

  @override
  String get cuisineSnack => 'Koreanische Snacks';

  @override
  String get cuisineMeat => 'Fleisch & Grill';

  @override
  String get cuisineChicken => 'Hähnchen';

  @override
  String get cuisineBurgerPizza => 'Burger & Pizza';

  @override
  String get cuisineAsian => 'Asiatisch';

  @override
  String get cuisineCafe => 'Café & Dessert';

  @override
  String get cuisineBar => 'Bar';

  @override
  String get drinkSoju => 'Soju';

  @override
  String get drinkBeer => 'Bier';

  @override
  String get drinkMakgeolli => 'Makgeolli';

  @override
  String get drinkWine => 'Wein';

  @override
  String get drinkWhisky => 'Whisky';

  @override
  String get drinkSake => 'Sake';

  @override
  String get drinkCocktail => 'Cocktail';

  @override
  String get reportNoSolo => 'Nicht für Alleinesser';

  @override
  String get reportClosed => 'Geschlossen';

  @override
  String get reportMoved => 'Umgezogen';

  @override
  String get reportOther => 'Sonstiges';

  @override
  String get shareNever => 'Kein Tischteilen';

  @override
  String get shareBusyHours => 'Tischteilen evtl. zu Stoßzeiten';

  @override
  String get shareSometimes => 'Evtl. Bitte um Tischteilen';

  @override
  String get rateTwoDown => 'Komme nicht wieder';

  @override
  String get rateOneDown => 'Nur, wenn ich Hunger hab und nichts anderes da ist';

  @override
  String get rateOneUp => 'Würde Stammgast werden';

  @override
  String get rateTwoUp => 'Würde Freunde mitbringen. So ein Lokal muss bleiben';

  @override
  String get rateTwoDownShort => 'Nie wieder';

  @override
  String get rateOneDownShort => 'Notlösung';

  @override
  String get rateOneUpShort => 'Stammlokal';

  @override
  String get rateTwoUpShort => 'Mit Freunden';

  @override
  String get genderF => 'Frauen';

  @override
  String get genderM => 'Männer';

  @override
  String get age10s => 'Teenager';

  @override
  String get age20s => '20er';

  @override
  String get age30s => '30er';

  @override
  String get age40s => '40er';

  @override
  String get age50s => '50er';

  @override
  String get age60s => '60+';
}
