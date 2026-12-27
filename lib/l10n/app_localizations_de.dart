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
  String get tabRecommend => 'Für Sie';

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
  String get onboardTitle => 'Nur Lokale, in denen Sie allein willkommen sind';

  @override
  String get onboardSub =>
      'Zertifizierte Lokale haben diese drei Dinge versprochen. Andere Lokale sind Kandidaten, die sich gut zum Alleinessen eignen.';

  @override
  String get principleSeatTitle => 'Jeder Platz';

  @override
  String get principleSeatBody =>
      'Auch allein dürfen Sie einen freien 2er- oder 4er-Tisch nehmen. Lokale, die Sie eventuell an einen geteilten Tisch bitten, sagen das vorher.';

  @override
  String get principleMealTitle => 'Eine richtige Einzelportion';

  @override
  String get principleMealBody =>
      'Einzelportionen sind willkommen. Lokale, die dann weniger Beilagen servieren, sagen das vorher.';

  @override
  String get principleRespectTitle => 'Kein Druck';

  @override
  String get principleRespectBody =>
      'Niemand drängt Sie oder bittet Sie, den Platz zu wechseln.';

  @override
  String get onboardLocation =>
      'Erlauben Sie den Standortzugriff für Tipps in der Nähe. Solange die App geöffnet ist, wird ein Aufenthalt von 10+ Minuten bei einem Lokal als „besucht“ gespeichert – jeden Besuch können Sie in „Mein Log“ löschen.';

  @override
  String get start => 'Los geht’s';

  @override
  String get roleTitle => 'Wie möchten Sie die App nutzen?';

  @override
  String get roleCustomer => 'Ich bin Gast';

  @override
  String get roleCustomerBody =>
      'Keine Registrierung. Bewertungen und Besuche werden unter einer anonymen Geräte-ID auf unserem Server gespeichert. Sie können alles in „Mein Log“ löschen.';

  @override
  String get roleOwner => 'Anmeldung für Inhaber';

  @override
  String get roleOwnerBody =>
      'Registrieren Sie Ihr Lokal mit Ihrer Gewerbeanmeldung und verwalten Sie Speisekarte und QR-Codes.';

  @override
  String get ownerLoginTitle => 'Anmeldung für Inhaber';

  @override
  String get ownerSignupTitle => 'Registrierung für Inhaber';

  @override
  String get email => 'E-Mail';

  @override
  String get password => 'Passwort';

  @override
  String get passwordHint => 'Mind. 8 Zeichen';

  @override
  String get ownerName => 'Name oder Name des Lokals';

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
  String get ownerTerms =>
      'Mit der Registrierung stimmen Sie zu, dass Ihre Unternehmensdaten beim koreanischen Finanzamt (NTS) geprüft werden.';

  @override
  String get ownerHomeTitle => 'Inhaber';

  @override
  String get howItWorks =>
      'Lokal registrieren (kostenlos) → Ihre Gewerbeanmeldung wird automatisch geprüft → nach der Freigabe erscheint es auf der Karte als „Solo-freundlich zertifiziert“.';

  @override
  String get myStores => 'Meine Lokale';

  @override
  String get noStores =>
      'Noch keine Lokale. Laden Sie ein Foto Ihrer Gewerbeanmeldung hoch – in wenigen Minuten sind Sie gelistet.';

  @override
  String get registerStore => 'Lokal registrieren';

  @override
  String get free => 'Kostenlos';

  @override
  String get sponsorBuy => 'Gesponserten Platz buchen';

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
  String get orderPending => 'Ausstehend';

  @override
  String get orderFailed => 'Fehlgeschlagen';

  @override
  String get deleteAccount => 'Konto löschen';

  @override
  String get deleteAccountBody =>
      'E-Mail, Passwort, Name, Telefonnummer, Registrierungsanfragen (inkl. Gewerbeanmeldung und Menüfotos) und Werbeanfragen werden sofort gelöscht und können nicht wiederhergestellt werden. Freigegebene Lokale bleiben auf der Karte, sind aber nicht mehr mit diesem Konto verknüpft. Zahlungsbelege werden für die gesetzlich vorgeschriebene Dauer aufbewahrt.';

  @override
  String get deleteAccountDone => 'Ihr Konto wurde gelöscht.';

  @override
  String get deleteAccountFailed =>
      'Das Konto konnte nicht gelöscht werden. Bitte versuchen Sie es gleich noch einmal.';

  @override
  String get privacyPolicy => 'Datenschutz';

  @override
  String get termsOfUse => 'Nutzungsbedingungen';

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
    return '$price/Mon.';
  }

  @override
  String total(String amount) {
    return 'Gesamt $amount';
  }

  @override
  String get payNow => 'Bezahlen';

  @override
  String get payOpening =>
      'Die Zahlungsseite wurde im Browser geöffnet. Kommen Sie danach hierher zurück.';

  @override
  String get payWaiting => 'Warte auf Zahlung…';

  @override
  String get payDone => 'Bezahlt. Ihr gesponserter Platz ist aktiv.';

  @override
  String payFailed(String reason) {
    return 'Zahlung fehlgeschlagen: $reason';
  }

  @override
  String get payNeedStore =>
      'Registrieren Sie zuerst ein Lokal und lassen Sie es freigeben.';

  @override
  String get payTestNote => 'Testzahlung – es wird nichts belastet.';

  @override
  String get priceOnRequest => 'Auf Anfrage';

  @override
  String get sponsorExplain =>
      'Gesponserte Lokale erscheinen in der Suche und bei „Für Sie“ zuerst und sind immer als „Gesponsert“ markiert. Gästebewertungen werden davon nie beeinflusst.';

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
  String get registerMyStore => 'Mein Lokal registrieren';

  @override
  String get sponsored => 'Gesponsert';

  @override
  String get visitedBefore => 'Schon besucht';

  @override
  String menuMatch(String menu) {
    return 'Gericht: $menu';
  }

  @override
  String get mapNeedsKey =>
      'Fügen Sie die Naver Map Client ID hinzu, um hier die Karte zu sehen.\n(--dart-define-from-file=config/dart_defines.json)';

  @override
  String get promise => 'Solo-Versprechen';

  @override
  String get soloMenu => 'Gericht für eine Person';

  @override
  String get approx => 'ca. ';

  @override
  String get estimateNote =>
      'Mit „ca.“ markierte Preise sind Schätzungen, die das Lokal noch nicht bestätigt hat. Die tatsächlichen Preise können abweichen.';

  @override
  String get ourRatings => 'Gästebewertungen';

  @override
  String get naverReviews => 'Naver-Bewertungen';

  @override
  String get directions => 'Route';

  @override
  String get didYouVisit => 'Schon hier gewesen?';

  @override
  String get myRating => 'Meine Bewertung (zum Ändern tippen)';

  @override
  String get markVisited => 'Als besucht markieren';

  @override
  String get markedVisited => 'Als besucht markiert (zum Entfernen tippen)';

  @override
  String get visitedSaved => 'Als besucht gespeichert';

  @override
  String get visitedRemoved => 'Besuch entfernt';

  @override
  String get reportButton => 'Nicht solo-freundlich oder geschlossen';

  @override
  String get reportWhat => 'Was stimmt nicht?';

  @override
  String reportDone(String reason, int n) {
    return 'Gemeldet ($reason, bisher $n). Wir prüfen und aktualisieren das.';
  }

  @override
  String get preCertCandidate =>
      'Noch nicht zertifiziert. Als Kandidat angezeigt, weil viele es mit „allein essen“ suchen. Falls das nicht stimmt, melden Sie es unten.';

  @override
  String get preCertFranchise =>
      'Noch nicht zertifiziert, aber hier essen oft Leute allein.';

  @override
  String get seat => 'Platz';

  @override
  String get seatPromise => 'Freie Platzwahl';

  @override
  String get meal => 'Essen';

  @override
  String get mealPromise => 'Eine richtige Einzelportion';

  @override
  String get sameForSolo => 'Einzelbestellungen werden gleich serviert';

  @override
  String get service => 'Service';

  @override
  String get servicePromise => 'Kein Druck';

  @override
  String headsUp(Object note) {
    return 'Hinweis: $note';
  }

  @override
  String get noRatingsYet => 'Noch keine Bewertungen';

  @override
  String ratingLine(String avg, int n) {
    return '$avg · $n Bewertungen';
  }

  @override
  String howWasIt(String name) {
    return 'Wie war es bei $name?';
  }

  @override
  String get tapOnce => 'Nur ein Tipp. Die erste Bewertung bringt 100p.';

  @override
  String get later => 'Später';

  @override
  String get recTitle => 'Wo essen Sie heute allein?';

  @override
  String get recSub =>
      'Im Umkreis von 3 km berücksichtigen wir Ihre übliche Preisklasse, Entfernung, Bewertungen und Orte, an denen Sie schon waren.';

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
  String get recEmpty => 'In der Nähe sind noch keine Lokale registriert';

  @override
  String get profileTitle => 'Sehen, wohin Leute wie Sie gehen (optional)';

  @override
  String get similarTooltip => 'Tipps von Leuten wie mir';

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
  String get pointsNote =>
      '100p für Ihre erste Bewertung jedes Lokals, Abzeichen und Bonus bei 5 · 20 · 50 Bewertungen.';

  @override
  String get favorites => 'Meine Stammlokale (ab 👍)';

  @override
  String get favoritesEmpty =>
      'Noch nichts. Geben Sie einem besuchten Lokal ein 👍, dann erscheint es hier.';

  @override
  String get notAgain => 'Nie wieder';

  @override
  String get visitsHeader => 'Besucht (automatisch per GPS)';

  @override
  String get visitsNote =>
      'Wird bei geöffneter App mit dem nächstgelegenen Lokal gespeichert. Falscher Ort? Tippen Sie auf ✕ – der Eintrag wird auch vom Server gelöscht.';

  @override
  String get auto => 'automatisch';

  @override
  String get manual => 'manuell';

  @override
  String get areYouOwner => 'Sind Sie Inhaber eines Lokals?';

  @override
  String get ownerArea => 'Inhaberbereich';

  @override
  String get adRequest => 'Werbung anfragen';

  @override
  String get registerTitle => 'Mein Lokal registrieren';

  @override
  String get myRegistrations => 'Meine Anfragen';

  @override
  String get promise3 => 'Die drei Solo-Versprechen';

  @override
  String get promise3Body =>
      '① Alleinessende an jedem Platz willkommen ② Eine richtige Einzelportion (Änderungen vorher angeben) ③ Kein Druck';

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
  String get seatQuestion =>
      'Plätze – bitten Sie Alleinessende bei vollem Haus eventuell, einen Tisch zu teilen?';

  @override
  String get shareNoteHint =>
      'Wann und welche Tische (z. B. werktags mittags, 4er-Tische)';

  @override
  String get soloNoteHint =>
      'Was sich bei einer Einzelbestellung ändert (z. B. 4 Beilagen → 3). Leer lassen, wenn nichts';

  @override
  String get bizDocRequired => 'Foto der Gewerbeanmeldung (Pflicht)';

  @override
  String get bizDocNote =>
      'Das Foto wird hochgeladen und auf unserem Server automatisch ausgelesen (Registrierungsnummer, Name, Inhaber) und dann mit dem koreanischen Finanzamt (NTS) abgeglichen. Es wird nicht öffentlich gespeichert, nur für diese Prüfung verwendet und beim Löschen Ihres Kontos gelöscht.';

  @override
  String get bizDocUpload => 'Gewerbeanmeldung hochladen';

  @override
  String get menuPhotosOptional => 'Fotos der Speisekarte (optional, mehrere)';

  @override
  String get menuPhotosNote =>
      'Wir lesen Gerichte und Preise für „Gericht für eine Person“ und die Tipps aus.';

  @override
  String get submitRegister => 'Absenden';

  @override
  String get registering => 'Wird hochgeladen…';

  @override
  String get registerFree =>
      'Die Registrierung ist kostenlos. Sobald ein Lokal eine bestimmte Zahl an Bewertungen hat, führen wir eventuell eine Gebühr ein – Sie werden vorher informiert.';

  @override
  String get needNameAndDoc =>
      'Name des Lokals und Foto der Gewerbeanmeldung sind erforderlich';

  @override
  String get accepted => 'Eingegangen';

  @override
  String get acceptedBody =>
      'Wir prüfen die Gewerbeanmeldung, meist ist das Lokal nach wenigen Minuten online. Das Ergebnis sehen Sie unten unter „Meine Anfragen“.';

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
  String get adWhich => 'Welche Werbung möchten Sie?';

  @override
  String get adPlanTopLocal => 'Gesponserter Platz in der Nachbarschaft';

  @override
  String get adPlanTopLocalDesc =>
      '5–10 Lokale in der Nähe wechseln sich oben bei „Was soll ich essen?“ und in der Suche ab. Am günstigsten.';

  @override
  String get adPlanTopSolo => 'Exklusiver gesponserter Platz';

  @override
  String get adPlanTopSoloDesc =>
      'Nur Ihr Lokal ganz oben in der Suche und bei „Für Sie“, markiert als „Gesponsert“.';

  @override
  String get adPlanCoupon => 'Rabattgutschein';

  @override
  String get adPlanCouponDesc =>
      'Ein Gutschein auf Ihrer Lokalseite, den Gäste mit Bewertungspunkten einlösen.';

  @override
  String get adPlanInsta => 'Lokale Instagram-Werbung';

  @override
  String get adPlanInstaDesc =>
      'Wir erstellen und schalten für Sie eine ortsbezogene Instagram-Kampagne.';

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
  String get adNote =>
      'Gesponserte Lokale sind als „Gesponsert“ markiert und werden nie mit Gästebewertungen oder dem Zertifizierungsrang vermischt. Den Preis nennen wir Ihnen telefonisch.';

  @override
  String get adAccepted => 'Anfrage gesendet';

  @override
  String get adAcceptedBody =>
      'Wir melden uns innerhalb eines Tages, um Preis und Startdatum festzulegen, und erklären dann die Zahlung.';

  @override
  String get adNeedNameContact =>
      'Bitte geben Sie den Namen des Lokals und einen Kontakt ein';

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
    return 'Solo-freundlich';
  }

  @override
  String badgeCandidate(String kind) {
    return 'Nicht geprüft';
  }

  @override
  String get myLocation => 'Mein Standort';

  @override
  String get locationDenied =>
      'Der Standortzugriff ist aus, daher können wir Sie nicht finden. Erlauben Sie ihn in den Einstellungen.';

  @override
  String get locationOff =>
      'Die Ortungsdienste sind ausgeschaltet. Schalten Sie sie in den Einstellungen ein.';

  @override
  String get locationFailed =>
      'Standort konnte nicht ermittelt werden. Versuchen Sie es gleich noch einmal.';

  @override
  String get openSettings => 'Einstellungen öffnen';

  @override
  String get findNearby => 'Lokale in der Nähe finden';

  @override
  String get noStoresHint =>
      'Verschieben Sie die Karte oder nutzen Sie weniger Filter.';

  @override
  String get deleteMyData => 'Alle meine Daten löschen';

  @override
  String get deleteMyDataBody =>
      'Ihre Bewertungen, Besuche, Punkte, Ihr Geschlecht und Ihre Altersgruppe werden von unserem Server gelöscht und können nicht wiederhergestellt werden.';

  @override
  String get deleteMyDataDone => 'Alle Ihre Daten wurden gelöscht.';

  @override
  String get loadFailed => 'Laden fehlgeschlagen. Prüfen Sie Ihre Verbindung.';

  @override
  String get ownerSignIn => 'Anmeldung für Inhaber';

  @override
  String get ownerGate =>
      'Melden Sie sich an, um Ihr Lokal zu registrieren und zu verwalten. Die Registrierung ist kostenlos.';

  @override
  String get agreeTerms =>
      'Ich stimme den Nutzungsbedingungen und der Datenschutzerklärung zu';

  @override
  String get needAgree =>
      'Bitte stimmen Sie den Nutzungsbedingungen und der Datenschutzerklärung zu.';

  @override
  String get soloMainLegend => '👍 = gutes Hauptgericht für eine Person';

  @override
  String get noRatingsHint =>
      'Noch keine Bewertungen. Wenn Sie schon hier waren, geben Sie die erste ab.';

  @override
  String get navDefault => 'Karten';

  @override
  String get tooMany =>
      'Zu viele Anfragen. Bitte versuchen Sie es später noch einmal.';

  @override
  String get reachWalk => 'Zu Fuß';

  @override
  String reachCar(int n) {
    return '$n Min. Fahrt';
  }

  @override
  String get reachCarHour => '1 Std. Fahrt';

  @override
  String etaCar(int n) {
    return 'ca. $n Min. mit dem Auto';
  }

  @override
  String etaWalk(int n) {
    return 'ca. $n Min. zu Fuß';
  }

  @override
  String get navTransit => 'ÖPNV & zu Fuß';

  @override
  String get navCar => 'Auto (Navigation)';

  @override
  String get partnerRequest => 'Partnerschaft anfragen';

  @override
  String get partnerTitle => 'Partnerschaftsanfrage';

  @override
  String get partnerIntro =>
      'Lokale, die die drei Grundsätze versprechen, erhalten das Zeichen „Solo-freundlich zertifiziert“ und einen Aufkleber für die Tür. Das ist derzeit kostenlos. Sie brauchen nur ein Foto Ihrer Gewerbeanmeldung. Wir lesen daraus Name und Adresse des Lokals.';

  @override
  String get partnerP1 =>
      'Plätze – Alleinessende können jeden freien Platz nehmen. Falls wir um einen geteilten Tisch bitten könnten, sagen wir das vorher.';

  @override
  String get partnerP2 =>
      'Portionen – wir nehmen Einzelbestellungen an. Unterschiede stehen auf der Speisekarte und in der App.';

  @override
  String get partnerP3 =>
      'Service – kein Druck, kein Drängen, derselbe freundliche Empfang.';

  @override
  String get partnerPhone => 'Telefon';

  @override
  String get partnerContact => 'Ansprechperson';

  @override
  String get partnerNote => 'Notiz (optional)';

  @override
  String get partnerSubmit => 'Anfrage senden';

  @override
  String get partnerNeedAgree => 'Bitte stimmen Sie allen drei Grundsätzen zu.';

  @override
  String partnerDone(String no) {
    return 'Anfragenummer $no\nUnser Team prüft und genehmigt sie. Bitte nennen Sie diese Nummer, wenn Sie uns kontaktieren.';
  }

  @override
  String get partnersHeader => 'Partnerschaftsanfragen';

  @override
  String get partnerPending => 'In Prüfung';

  @override
  String get partnerApproved => 'Genehmigt';

  @override
  String partnerRejected(String reason) {
    return 'Zurückgestellt: $reason';
  }

  @override
  String get partnerFailed =>
      'Die Anfrage konnte nicht gesendet werden. Bitte versuchen Sie es gleich noch einmal.';

  @override
  String get partnerBizDoc => 'Gewerbeanmeldung';

  @override
  String get partnerBizHint =>
      'Gerade von vorn fotografieren, damit der Text gut lesbar ist.';

  @override
  String get partnerNeedDoc =>
      'Bitte fügen Sie das Foto der Bescheinigung und eine Telefonnummer hinzu.';

  @override
  String get qrLink => 'QR-Aufkleber verknüpfen';

  @override
  String get qrIntro =>
      'Aufkleber anbringen und hier scannen, um ihn mit diesem Lokal zu verknüpfen. Bei Tischaufklebern zuerst die Nummer wählen; nach jedem Scan erhöht sie sich um eins.';

  @override
  String get qrDoor => 'Tür';

  @override
  String get qrTable => 'Tisch';

  @override
  String get qrCodeHint =>
      '6-stelliger Aufkleber-Code (falls die Kamera nicht klappt)';

  @override
  String get qrLinkManual => 'Per Code verknüpfen';

  @override
  String get qrNone => 'Noch keine Aufkleber verknüpft.';

  @override
  String get qrFail =>
      'Verknüpfen fehlgeschlagen. Bitte prüfen Sie den Aufkleber-Code.';

  @override
  String qrLinked(String where, String code) {
    return 'Verknüpft mit $where ($code)';
  }

  @override
  String qrTableN(String n) {
    return 'Tisch $n';
  }

  @override
  String qrScans(String n, String m) {
    return '$n Scans · $m in 30 Tagen';
  }

  @override
  String get travelerMode => 'Reisemodus';

  @override
  String get travelerHint =>
      'Zuerst regionale Spezialitäten, dann koreanische Gerichte, die in Food-Blogs am häufigsten vorkommen.';

  @override
  String get googleReviews => 'Google-Maps-Bewertungen';

  @override
  String get countryLabel => 'Woher kommen Sie? (optional)';

  @override
  String get ratingsByCountry => 'Bewertungen nach Herkunftsland';

  @override
  String dishFind(String name) {
    return 'Lokale mit $name finden';
  }

  @override
  String get dishKnownFor => 'Bekannt für';

  @override
  String get dishKoreanName => 'Koreanischer Name';

  @override
  String get dishGuess =>
      'Anhand von Name und Kategorie des Lokals geschätzt – die tatsächliche Speisekarte kann abweichen.';

  @override
  String get partnerStoreName => 'Name des Lokals';

  @override
  String get partnerBizLater =>
      'Die Gewerbeanmeldung ist jetzt nicht nötig. Sie können sie später hochladen.';

  @override
  String get partnerNeedName =>
      'Bitte Namen des Lokals und Telefonnummer eingeben.';

  @override
  String get partnerAddBiz => 'Gewerbeschein hochladen';

  @override
  String get partnerAddMenu => 'Fotos der Speisekarte hochladen';

  @override
  String get partnerAttached => 'Hochgeladen.';

  @override
  String get closedNow => 'Jetzt geschlossen';

  @override
  String get openOnly => 'Nur geöffnete Orte zeigen';

  @override
  String showClosed(int n) {
    return 'Auch $n geschlossene Orte zeigen';
  }

  @override
  String continueWith(String name) {
    return 'Weiter mit $name';
  }

  @override
  String get orEmail => 'oder mit E-Mail';

  @override
  String get socialAgree =>
      'Mit dem Fortfahren stimmst du den Nutzungsbedingungen und der Datenschutzerklärung zu.';

  @override
  String get loginCancelled => 'Anmeldung abgebrochen.';

  @override
  String get viewAsGuest => 'Gästeansicht ansehen';

  @override
  String get ownerAlsoGuest =>
      'Dein Inhaberkonto funktioniert auch als Gästekonto – stöbere in den Tabs Suchen, Tipps und Mein Log wie ein Gast.';

  @override
  String get menuManage => 'Speisekarte & Übersetzung';

  @override
  String get menuIntro =>
      'Fügen Sie Ihre Gerichte und Preise hinzu. Wir schlagen jeden Namen in unserem Speisenwörterbuch nach und zeigen ihn Gästen in 30 Sprachen.';

  @override
  String get menuAdd => 'Gericht hinzufügen';

  @override
  String get menuEdit => 'Gericht bearbeiten';

  @override
  String get menuName => 'Name (auf Koreanisch)';

  @override
  String get menuPrice => 'Preis (Won)';

  @override
  String get menuEnName => 'Englischer Name (optional)';

  @override
  String get menuEnHint =>
      'Ausfüllen, wenn die Übersetzung falsch ist oder fehlt.';

  @override
  String get menuSolo => 'Für eine Person OK';

  @override
  String get menuSide => 'Beilage oder Getränk';

  @override
  String get menuSave => 'Speichern und übersetzen';

  @override
  String get menuSaved => 'Gespeichert.';

  @override
  String get menuUnsaved => 'Sie haben noch nicht gespeicherte Änderungen.';

  @override
  String get menuEmpty => 'Noch keine Gerichte. Fügen Sie Ihr erstes hinzu.';

  @override
  String get menuPreviewLang => 'Vorschausprache';

  @override
  String get menuHowDict => 'Wörterbuch';

  @override
  String get menuHowPart => 'Bitte prüfen';

  @override
  String get menuHowOwner => 'Ihr Text';

  @override
  String get menuHowRoman => 'Nur Lautschrift';

  @override
  String get menuHowHelp =>
      'Gerichte mit „Bitte prüfen“ oder „Nur Lautschrift“ wurden im Wörterbuch nicht genau gefunden. Tippen Sie auf das Gericht und fügen Sie einen englischen Namen hinzu.';

  @override
  String get menuOpenGuest => 'Gästekarte';

  @override
  String get menuOpenPrint => 'Karte drucken (PDF)';

  @override
  String get menuNeedQr =>
      'Erstellen Sie zuerst einen QR – die Karte öffnet sich über seinen Link.';

  @override
  String get menuBadInput => 'Geben Sie einen Namen und einen Preis ein.';

  @override
  String menuSaveFail(String reason) {
    return 'Speichern fehlgeschlagen. $reason';
  }

  @override
  String get menuDelete => 'Löschen';

  @override
  String get menuDone => 'Fertig';

  @override
  String get qrMake => 'QR erstellen';

  @override
  String get qrMakeIntro =>
      'Erstellen Sie einen QR für die Tür oder für jeden Tisch und drucken Sie ihn selbst. Gäste scannen ihn und lesen Ihre Karte in ihrer Sprache.';

  @override
  String qrMakeButton(String where) {
    return 'QR für $where erstellen';
  }

  @override
  String get qrMadeNone => 'Noch kein QR.';

  @override
  String get qrOpenImage => 'QR-Bild öffnen';

  @override
  String get qrCopy => 'Link kopieren';

  @override
  String get qrCopied => 'Kopiert.';

  @override
  String get qrMakeFail =>
      'QR konnte nicht erstellt werden. Bitte versuchen Sie es erneut.';
}
