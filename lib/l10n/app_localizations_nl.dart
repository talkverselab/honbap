// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppLocalizationsNl extends AppLocalizations {
  AppLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get appTitle => 'Honbap: Table for One';

  @override
  String get appShortName => 'Honbap';

  @override
  String get tabFind => 'Zoeken';

  @override
  String get tabRecommend => 'Voor u';

  @override
  String get tabMy => 'Mijn logboek';

  @override
  String get tabOwner => 'Eigenaar';

  @override
  String get language => 'Taal';

  @override
  String get langSystem => 'Systeem';

  @override
  String get langKo => '한국어';

  @override
  String get langEn => 'English';

  @override
  String get cancel => 'Annuleren';

  @override
  String get confirm => 'OK';

  @override
  String get close => 'Sluiten';

  @override
  String get retry => 'Opnieuw';

  @override
  String get onboardTitle => 'Alleen zaken waar u alleen welkom bent';

  @override
  String get onboardSub =>
      'Gecertificeerde zaken hebben deze drie dingen beloofd. Andere zaken zijn kandidaten die geschikt lijken om alleen te eten.';

  @override
  String get principleSeatTitle => 'Elke plek';

  @override
  String get principleSeatBody =>
      'Ook alleen mag u een vrije tafel voor 2 of 4 nemen. Zaken die u mogelijk vragen een tafel te delen, melden dat vooraf.';

  @override
  String get principleMealTitle => 'Een volwaardige eenpersoonsportie';

  @override
  String get principleMealBody =>
      'Eenpersoonsporties zijn welkom. Zaken die dan minder bijgerechten serveren, melden dat vooraf.';

  @override
  String get principleRespectTitle => 'Geen druk';

  @override
  String get principleRespectBody =>
      'Niemand jaagt u op of vraagt u een andere plek te nemen.';

  @override
  String get onboardLocation =>
      'Sta locatie toe voor tips in de buurt. Zolang de app open is, wordt 10+ minuten bij een zaak opgeslagen als ‘bezocht’ – elk bezoek kunt u wissen in Mijn logboek.';

  @override
  String get start => 'Aan de slag';

  @override
  String get roleTitle => 'Hoe gebruikt u de app?';

  @override
  String get roleCustomer => 'Ik ben gast';

  @override
  String get roleCustomerBody =>
      'Geen account nodig. Beoordelingen en bezoeken worden op onze server bewaard onder een anonieme apparaat-ID. U kunt alles wissen in Mijn logboek.';

  @override
  String get roleOwner => 'Inloggen als eigenaar';

  @override
  String get roleOwnerBody =>
      'Registreer uw zaak met uw bedrijfsregistratie en beheer uw menu en QR-codes.';

  @override
  String get ownerLoginTitle => 'Inloggen als eigenaar';

  @override
  String get ownerSignupTitle => 'Registreren als eigenaar';

  @override
  String get email => 'E-mail';

  @override
  String get password => 'Wachtwoord';

  @override
  String get passwordHint => 'Minstens 8 tekens';

  @override
  String get ownerName => 'Naam of naam van de zaak';

  @override
  String get phone => 'Telefoon';

  @override
  String get signIn => 'Inloggen';

  @override
  String get signUp => 'Registreren';

  @override
  String get switchToSignup => 'Nog geen account · Registreren';

  @override
  String get switchToLogin => 'Al een account · Inloggen';

  @override
  String get loginFailed => 'Onjuist e-mailadres of wachtwoord';

  @override
  String get emailExists => 'Dit e-mailadres is al geregistreerd';

  @override
  String authFailed(String error) {
    return 'Inloggen mislukt: $error';
  }

  @override
  String get ownerTerms =>
      'Door te registreren gaat u ermee akkoord dat uw bedrijfsgegevens worden gecontroleerd bij de Koreaanse belastingdienst (NTS).';

  @override
  String get ownerHomeTitle => 'Eigenaar';

  @override
  String get howItWorks =>
      'Registreer uw zaak (gratis) → uw bedrijfsregistratie wordt automatisch gecontroleerd → na goedkeuring staat de zaak op de kaart als ‘solo-vriendelijk gecertificeerd’.';

  @override
  String get myStores => 'Mijn zaken';

  @override
  String get noStores =>
      'Nog geen zaken. Upload een foto van uw bedrijfsregistratie en binnen enkele minuten staat u erop.';

  @override
  String get registerStore => 'Zaak registreren';

  @override
  String get free => 'Gratis';

  @override
  String get sponsorBuy => 'Gesponsorde plaats kopen';

  @override
  String sponsoredUntil(String date) {
    return 'Gesponsord tot $date';
  }

  @override
  String get notSponsored => 'Niet gesponsord';

  @override
  String get registrationsHeader => 'Registratieaanvragen';

  @override
  String get ordersHeader => 'Betalingen';

  @override
  String get orderPaid => 'Betaald';

  @override
  String get orderPending => 'In behandeling';

  @override
  String get orderFailed => 'Mislukt';

  @override
  String get deleteAccount => 'Account verwijderen';

  @override
  String get deleteAccountBody =>
      'Uw e-mail, wachtwoord, naam, telefoonnummer, registratieaanvragen (inclusief bedrijfsregistratie en menufoto’s) en advertentieaanvragen worden direct gewist en kunnen niet worden hersteld. Goedgekeurde zaken blijven op de kaart, maar zijn niet meer aan dit account gekoppeld. Betalingsgegevens worden bewaard zolang de wet dat vereist.';

  @override
  String get deleteAccountDone => 'Uw account is verwijderd.';

  @override
  String get deleteAccountFailed =>
      'Account verwijderen mislukt. Probeer het zo opnieuw.';

  @override
  String get privacyPolicy => 'Privacy';

  @override
  String get termsOfUse => 'Voorwaarden';

  @override
  String get support => 'Support';

  @override
  String get signOut => 'Uitloggen';

  @override
  String get adInquiry => 'Vraag over kortingsbonnen & Instagram-advertenties';

  @override
  String loggedInAs(String email) {
    return 'Ingelogd als $email';
  }

  @override
  String get payTitle => 'Gesponsorde plaats';

  @override
  String get chooseStore => 'Welke zaak?';

  @override
  String get chooseProduct => 'Product';

  @override
  String get duration => 'Looptijd';

  @override
  String monthsN(int n) {
    return '$n mnd';
  }

  @override
  String perMonth(String price) {
    return '$price/mnd';
  }

  @override
  String total(String amount) {
    return 'Totaal $amount';
  }

  @override
  String get payNow => 'Betalen';

  @override
  String get payOpening =>
      'De betaalpagina is geopend in uw browser. Kom hier terug als u klaar bent.';

  @override
  String get payWaiting => 'Wachten op betaling…';

  @override
  String get payDone => 'Betaald. Uw gesponsorde plaats is actief.';

  @override
  String payFailed(String reason) {
    return 'Betaling mislukt: $reason';
  }

  @override
  String get payNeedStore =>
      'Registreer eerst een zaak en laat die goedkeuren.';

  @override
  String get payTestNote => 'Testbetaling – er wordt niets afgeschreven.';

  @override
  String get priceOnRequest => 'Op aanvraag';

  @override
  String get sponsorExplain =>
      'Gesponsorde zaken staan bovenaan in zoekresultaten en bij ‘Voor u’, altijd gemarkeerd als ‘Gesponsord’. Beoordelingen van gasten worden daar nooit mee vermengd.';

  @override
  String get searchHint => 'Zaak, gerecht, buurt of station';

  @override
  String get placesHeader => 'Plaatsen';

  @override
  String get storesHeader => 'Zaken';

  @override
  String get noStoresYet => 'Nog geen passende zaken';

  @override
  String searchNothing(String q) {
    return 'Geen resultaten voor ‘$q’';
  }

  @override
  String get filterHonbap => 'Alleen eten';

  @override
  String get filterHonsul => 'Alleen drinken';

  @override
  String get reset => 'Wissen';

  @override
  String get registerMyStore => 'Mijn zaak registreren';

  @override
  String get sponsored => 'Gesponsord';

  @override
  String get visitedBefore => 'Al geweest';

  @override
  String menuMatch(String menu) {
    return 'Gerecht: $menu';
  }

  @override
  String get mapNeedsKey =>
      'Voeg de Naver Map Client ID toe om hier de kaart te zien.\n(--dart-define-from-file=config/dart_defines.json)';

  @override
  String get promise => 'Solobelofte';

  @override
  String get soloMenu => 'Gerecht voor één';

  @override
  String get approx => 'ca. ';

  @override
  String get estimateNote =>
      'Prijzen met ‘ca.’ zijn schattingen die de zaak nog niet heeft bevestigd. De echte prijzen kunnen afwijken.';

  @override
  String get ourRatings => 'Beoordelingen van gasten';

  @override
  String get naverReviews => 'Naver-reviews';

  @override
  String get directions => 'Route';

  @override
  String get didYouVisit => 'Al eens geweest?';

  @override
  String get myRating => 'Mijn beoordeling (tik om te wijzigen)';

  @override
  String get markVisited => 'Markeren als bezocht';

  @override
  String get markedVisited => 'Gemarkeerd als bezocht (tik om te verwijderen)';

  @override
  String get visitedSaved => 'Opgeslagen als bezocht';

  @override
  String get visitedRemoved => 'Bezoek verwijderd';

  @override
  String get reportButton => 'Niet solo-vriendelijk of gesloten';

  @override
  String get reportWhat => 'Wat klopte er niet?';

  @override
  String reportDone(String reason, int n) {
    return 'Gemeld ($reason, tot nu toe $n). We controleren het en passen het aan.';
  }

  @override
  String get preCertCandidate =>
      'Nog niet gecertificeerd. Getoond als kandidaat omdat mensen het zoeken met ‘alleen eten’. Klopt dat niet, laat het ons hieronder weten.';

  @override
  String get preCertFranchise =>
      'Nog niet gecertificeerd, maar hier eten vaak mensen alleen.';

  @override
  String get seat => 'Plek';

  @override
  String get seatPromise => 'Zit waar u wilt';

  @override
  String get meal => 'Maaltijd';

  @override
  String get mealPromise => 'Een volwaardige eenpersoonsportie';

  @override
  String get sameForSolo => 'Eenpersoonsbestellingen worden net zo geserveerd';

  @override
  String get service => 'Bediening';

  @override
  String get servicePromise => 'Geen druk';

  @override
  String headsUp(Object note) {
    return 'Let op: $note';
  }

  @override
  String get noRatingsYet => 'Nog geen beoordelingen';

  @override
  String ratingLine(String avg, int n) {
    return '$avg · $n beoordelingen';
  }

  @override
  String howWasIt(String name) {
    return 'Hoe was het bij $name?';
  }

  @override
  String get tapOnce =>
      'Eén tik is genoeg. Uw eerste beoordeling levert 100p op.';

  @override
  String get later => 'Later';

  @override
  String get recTitle => 'Waar eet u vandaag alleen?';

  @override
  String get recSub =>
      'Binnen 3 km kijken we naar uw gebruikelijke prijsklasse, afstand, beoordelingen en plekken waar u al was.';

  @override
  String get surpriseButton => 'Verras me';

  @override
  String get byScore => 'Op score';

  @override
  String get all => 'Alles';

  @override
  String recError(String error) {
    return 'Tips laden mislukt: $error';
  }

  @override
  String get recEmpty => 'Nog geen zaken geregistreerd in de buurt';

  @override
  String get profileTitle => 'Zie waar mensen zoals u heen gaan (optioneel)';

  @override
  String get similarTooltip => 'Tips van mensen zoals ik';

  @override
  String soloMenuPrice(String price) {
    return 'gerecht voor één ca. $price';
  }

  @override
  String get myTitle => 'Mijn solo-logboek';

  @override
  String get points => 'Punten';

  @override
  String get ratings => 'Beoordelingen';

  @override
  String get visits => 'Bezocht';

  @override
  String get badge => 'Badge';

  @override
  String get notYet => 'geen';

  @override
  String get pointsNote =>
      '100p voor uw eerste beoordeling van elke zaak, badges en bonussen bij 5 · 20 · 50 beoordelingen.';

  @override
  String get favorites => 'Mijn vaste adresjes (👍 en hoger)';

  @override
  String get favoritesEmpty =>
      'Nog niets. Geef een bezochte zaak een 👍 en die verschijnt hier.';

  @override
  String get notAgain => 'Nooit meer';

  @override
  String get visitsHeader => 'Bezocht (automatisch via gps)';

  @override
  String get visitsNote =>
      'Opgeslagen terwijl de app open is, bij de dichtstbijzijnde zaak. Verkeerde plek? Tik op ✕ – het wordt ook van de server gewist.';

  @override
  String get auto => 'automatisch';

  @override
  String get manual => 'handmatig';

  @override
  String get areYouOwner => 'Bent u eigenaar van een zaak?';

  @override
  String get ownerArea => 'Pagina voor eigenaren';

  @override
  String get adRequest => 'Advertentie aanvragen';

  @override
  String get registerTitle => 'Mijn zaak registreren';

  @override
  String get myRegistrations => 'Mijn aanvragen';

  @override
  String get promise3 => 'De drie solobeloften';

  @override
  String get promise3Body =>
      '① Alleen-eters welkom op elke plek ② Een volwaardige eenpersoonsportie (meld verschillen vooraf) ③ Geen druk';

  @override
  String get storeName => 'Naam van de zaak';

  @override
  String get phoneOptional => 'Telefoon (optioneel)';

  @override
  String get kind => 'Soort';

  @override
  String get cuisinesMulti => 'Keuken (meerdere mogelijk)';

  @override
  String get drinksMulti => 'Drankjes (meerdere mogelijk)';

  @override
  String get seatQuestion =>
      'Plaatsen – vraagt u alleen-eters bij drukte soms een tafel te delen?';

  @override
  String get shareNoteHint =>
      'Wanneer en welke tafels (bijv. doordeweekse lunch, tafels voor 4)';

  @override
  String get soloNoteHint =>
      'Wat er verandert bij een eenpersoonsbestelling (bijv. 4 bijgerechten → 3). Leeg laten als er niets verandert';

  @override
  String get bizDocRequired => 'Foto van bedrijfsregistratie (verplicht)';

  @override
  String get bizDocNote =>
      'De foto wordt geüpload en op onze server automatisch gelezen (registratienummer, naam, eigenaar) en daarna vergeleken met de Koreaanse belastingdienst (NTS). Hij wordt niet openbaar bewaard, alleen voor deze controle gebruikt en gewist als u uw account verwijdert.';

  @override
  String get bizDocUpload => 'Bedrijfsregistratie uploaden';

  @override
  String get menuPhotosOptional => 'Foto’s van het menu (optioneel, meerdere)';

  @override
  String get menuPhotosNote =>
      'We lezen gerechten en prijzen voor ‘Gerecht voor één’ en de tips.';

  @override
  String get submitRegister => 'Versturen';

  @override
  String get registering => 'Uploaden…';

  @override
  String get registerFree =>
      'Registreren is gratis. Zodra een zaak een bepaald aantal beoordelingen heeft, voeren we mogelijk een vergoeding in – u hoort dat vooraf.';

  @override
  String get needNameAndDoc =>
      'Naam van de zaak en foto van bedrijfsregistratie zijn verplicht';

  @override
  String get accepted => 'Ontvangen';

  @override
  String get acceptedBody =>
      'We controleren de bedrijfsregistratie; meestal staat de zaak binnen enkele minuten online. Het resultaat ziet u hieronder bij ‘Mijn aanvragen’.';

  @override
  String registerFailed(String error) {
    return 'Versturen mislukt: $error';
  }

  @override
  String get takePhoto => 'Foto maken';

  @override
  String get fromGallery => 'Kiezen uit galerij';

  @override
  String get regApproved => 'Goedgekeurd · op de kaart';

  @override
  String regRejected(String reason) {
    return 'Afgewezen · $reason';
  }

  @override
  String get regError => 'Wordt gecontroleerd (nieuwe poging na fout)';

  @override
  String get regPending =>
      'Wordt gecontroleerd · meestal binnen enkele minuten';

  @override
  String get adTitle => 'Advertentie aanvragen';

  @override
  String get adWhich => 'Welke advertentie wilt u?';

  @override
  String get adPlanTopLocal => 'Gesponsorde plaats in de buurt';

  @override
  String get adPlanTopLocalDesc =>
      '5–10 zaken in de buurt wisselen elkaar af bovenaan bij ‘Wat zal ik eten?’ en in zoekresultaten. Het voordeligst.';

  @override
  String get adPlanTopSolo => 'Exclusieve gesponsorde plaats';

  @override
  String get adPlanTopSoloDesc =>
      'Alleen uw zaak bovenaan in zoekresultaten en bij ‘Voor u’, gemarkeerd als ‘Gesponsord’.';

  @override
  String get adPlanCoupon => 'Kortingsbon';

  @override
  String get adPlanCouponDesc =>
      'Een kortingsbon op de pagina van uw zaak die gasten met reviewpunten inwisselen.';

  @override
  String get adPlanInsta => 'Lokale Instagram-advertenties';

  @override
  String get adPlanInstaDesc =>
      'Wij maken en beheren een lokaal gerichte Instagram-campagne voor u.';

  @override
  String get period => 'Periode';

  @override
  String get contact => 'Contact (telefoon of e-mail)';

  @override
  String get noteOptional => 'Opmerking (optioneel)';

  @override
  String get submit => 'Versturen';

  @override
  String get sending => 'Versturen…';

  @override
  String get adNote =>
      'Gesponsorde zaken zijn gemarkeerd als ‘Gesponsord’ en worden nooit vermengd met beoordelingen van gasten of de certificeringsrang. De prijs noemen we u telefonisch.';

  @override
  String get adAccepted => 'Aanvraag verstuurd';

  @override
  String get adAcceptedBody =>
      'We nemen binnen een dag contact op om prijs en startdatum af te spreken en leggen dan de betaling uit.';

  @override
  String get adNeedNameContact => 'Vul de naam van de zaak en een contact in';

  @override
  String adFailed(String error) {
    return 'Versturen mislukt: $error';
  }

  @override
  String badgeCertified(String kind) {
    return '$kind gecertificeerd';
  }

  @override
  String badgePartner(String kind) {
    return 'Partnermerk · $kind';
  }

  @override
  String badgeOk(String kind) {
    return 'Solo-vriendelijk';
  }

  @override
  String badgeCandidate(String kind) {
    return 'Niet geverifieerd';
  }

  @override
  String get myLocation => 'Mijn locatie';

  @override
  String get locationDenied =>
      'Locatietoegang staat uit, dus we kunnen u niet vinden. Sta het toe in Instellingen.';

  @override
  String get locationOff =>
      'Locatievoorzieningen staan uit. Zet ze aan in Instellingen.';

  @override
  String get locationFailed =>
      'Locatie bepalen mislukt. Probeer het zo opnieuw.';

  @override
  String get openSettings => 'Instellingen openen';

  @override
  String get findNearby => 'Zaken in de buurt zoeken';

  @override
  String get noStoresHint => 'Verschuif de kaart of gebruik minder filters.';

  @override
  String get deleteMyData => 'Al mijn gegevens wissen';

  @override
  String get deleteMyDataBody =>
      'Uw beoordelingen, bezoeken, punten, geslacht en leeftijdsgroep worden van onze server gewist en kunnen niet worden hersteld.';

  @override
  String get deleteMyDataDone => 'Al uw gegevens zijn gewist.';

  @override
  String get loadFailed => 'Laden mislukt. Controleer uw verbinding.';

  @override
  String get ownerSignIn => 'Inloggen als eigenaar';

  @override
  String get ownerGate =>
      'Log in om uw zaak te registreren en te beheren. Registreren is gratis.';

  @override
  String get agreeTerms =>
      'Ik ga akkoord met de gebruiksvoorwaarden en het privacybeleid';

  @override
  String get needAgree => 'Ga akkoord met de voorwaarden en het privacybeleid.';

  @override
  String get soloMainLegend => '👍 = goed hoofdgerecht voor één persoon';

  @override
  String get noRatingsHint =>
      'Nog geen beoordelingen. Bent u hier al geweest? Geef dan de eerste.';

  @override
  String get navDefault => 'Kaarten';

  @override
  String get tooMany => 'Te veel verzoeken. Probeer het later opnieuw.';

  @override
  String get reachWalk => 'Lopen';

  @override
  String reachCar(int n) {
    return '$n min rijden';
  }

  @override
  String get reachCarHour => '1 uur rijden';

  @override
  String etaCar(int n) {
    return '~$n min met de auto';
  }

  @override
  String etaWalk(int n) {
    return '~$n min lopen';
  }

  @override
  String get navTransit => 'OV & lopen';

  @override
  String get navCar => 'Auto (navigatie)';

  @override
  String get partnerRequest => 'Partnerschap aanvragen';

  @override
  String get partnerTitle => 'Partnerschapsaanvraag';

  @override
  String get partnerIntro =>
      'Zaken die de drie principes beloven, krijgen het keurmerk ‘solo-vriendelijk gecertificeerd’ en een sticker voor de deur. Dat is voorlopig gratis. U hebt alleen een foto van uw bedrijfsregistratie nodig. Daaruit lezen we de naam en het adres van de zaak.';

  @override
  String get partnerP1 =>
      'Plaatsen – alleen-eters kunnen op elke vrije plek zitten. Als we mogelijk vragen een tafel te delen, melden we dat vooraf.';

  @override
  String get partnerP2 =>
      'Porties – we nemen eenpersoonsbestellingen aan. Verschillen staan op het menu en in de app.';

  @override
  String get partnerP3 =>
      'Bediening – geen druk, niet opjagen, dezelfde gastvrijheid.';

  @override
  String get partnerPhone => 'Telefoon';

  @override
  String get partnerContact => 'Contactpersoon';

  @override
  String get partnerNote => 'Opmerking (optioneel)';

  @override
  String get partnerSubmit => 'Aanvraag versturen';

  @override
  String get partnerNeedAgree => 'Ga akkoord met alle drie de principes.';

  @override
  String partnerDone(String no) {
    return 'Aanvraagnummer $no\nOns team beoordeelt en keurt het goed. Noem dit nummer als u contact met ons opneemt.';
  }

  @override
  String get partnersHeader => 'Partnerschapsaanvragen';

  @override
  String get partnerPending => 'In beoordeling';

  @override
  String get partnerApproved => 'Goedgekeurd';

  @override
  String partnerRejected(String reason) {
    return 'In de wacht: $reason';
  }

  @override
  String get partnerFailed =>
      'Aanvraag versturen mislukt. Probeer het zo opnieuw.';

  @override
  String get partnerBizDoc => 'Bedrijfsregistratie';

  @override
  String get partnerBizHint =>
      'Fotografeer recht van voren zodat de tekst goed leesbaar is.';

  @override
  String get partnerNeedDoc =>
      'Voeg de foto van de registratie en een telefoonnummer toe.';

  @override
  String get qrLink => 'QR-stickers koppelen';

  @override
  String get qrIntro =>
      'Plak de sticker en scan hem hier om hem aan deze zaak te koppelen. Kies bij tafelstickers eerst het nummer; na elke scan gaat het één omhoog.';

  @override
  String get qrDoor => 'Deur';

  @override
  String get qrTable => 'Tafel';

  @override
  String get qrCodeHint =>
      'Stickercode van 6 tekens (als de camera niet werkt)';

  @override
  String get qrLinkManual => 'Koppelen met code';

  @override
  String get qrNone => 'Nog geen stickers gekoppeld.';

  @override
  String get qrFail => 'Koppelen mislukt. Controleer de stickercode.';

  @override
  String qrLinked(String where, String code) {
    return 'Gekoppeld aan $where ($code)';
  }

  @override
  String qrTableN(String n) {
    return 'Tafel $n';
  }

  @override
  String qrScans(String n, String m) {
    return '$n scans · $m in 30 dagen';
  }

  @override
  String get travelerMode => 'Reizigersmodus';

  @override
  String get travelerHint =>
      'Eerst lokale specialiteiten, dan Koreaanse gerechten die het vaakst op foodblogs staan.';

  @override
  String get googleReviews => 'Google Maps-reviews';

  @override
  String get countryLabel => 'Waar komt u vandaan? (optioneel)';

  @override
  String get ratingsByCountry => 'Beoordelingen per nationaliteit';

  @override
  String dishFind(String name) {
    return 'Zaken met $name zoeken';
  }

  @override
  String get dishKnownFor => 'Bekend om';

  @override
  String get dishKoreanName => 'Koreaanse naam';

  @override
  String get dishGuess =>
      'Geschat op basis van de naam en categorie van de zaak, dus het echte menu kan afwijken.';

  @override
  String get partnerStoreName => 'Naam van de zaak';

  @override
  String get partnerBizLater =>
      'Je hoeft het bedrijfscertificaat nu niet te uploaden; je kunt het later toevoegen.';

  @override
  String get partnerNeedName =>
      'Vul de naam van de zaak en een telefoonnummer in.';

  @override
  String get partnerAddBiz => 'Bedrijfscertificaat uploaden';

  @override
  String get partnerAddMenu => 'Menufoto\'s uploaden';

  @override
  String get partnerAttached => 'Geüpload.';

  @override
  String get closedNow => 'Nu gesloten';

  @override
  String get openOnly => 'Alleen open zaken tonen';

  @override
  String showClosed(int n) {
    return 'Toon ook $n gesloten zaken';
  }

  @override
  String continueWith(String name) {
    return 'Doorgaan met $name';
  }

  @override
  String get orEmail => 'of gebruik e-mail';

  @override
  String get socialAgree =>
      'Door verder te gaan ga je akkoord met de Gebruiksvoorwaarden en het Privacybeleid.';

  @override
  String get loginCancelled => 'Inloggen geannuleerd.';

  @override
  String get viewAsGuest => 'Bekijk wat gasten zien';

  @override
  String get ownerAlsoGuest =>
      'Je eigenaarsaccount werkt ook als gastaccount: de tabs Zoeken, Tips en Mijn logboek zijn van jou.';

  @override
  String get menuManage => 'Menu & vertaling';

  @override
  String get menuIntro =>
      'Voeg uw gerechten en prijzen toe. We zoeken elke naam op in ons voedselwoordenboek en tonen die aan gasten in 30 talen.';

  @override
  String get menuAdd => 'Gerecht toevoegen';

  @override
  String get menuEdit => 'Gerecht bewerken';

  @override
  String get menuName => 'Naam (in het Koreaans)';

  @override
  String get menuPrice => 'Prijs (won)';

  @override
  String get menuEnName => 'Engelse naam (optioneel)';

  @override
  String get menuEnHint =>
      'Vul dit in als de vertaling niet klopt of ontbreekt.';

  @override
  String get menuSolo => 'Oké voor één';

  @override
  String get menuSide => 'Bijgerecht of drankje';

  @override
  String get menuSave => 'Opslaan en vertalen';

  @override
  String get menuSaved => 'Opgeslagen.';

  @override
  String get menuUnsaved => 'U hebt wijzigingen die nog niet zijn opgeslagen.';

  @override
  String get menuEmpty => 'Nog geen gerechten. Voeg uw eerste toe.';

  @override
  String get menuPreviewLang => 'Voorbeeldtaal';

  @override
  String get menuHowDict => 'Woordenboek';

  @override
  String get menuHowPart => 'Controleer';

  @override
  String get menuHowOwner => 'Uw tekst';

  @override
  String get menuHowRoman => 'Alleen klank';

  @override
  String get menuHowHelp =>
      'Gerechten met ‘Controleer’ of ‘Alleen klank’ zijn niet precies in het woordenboek gevonden. Tik op het gerecht en voeg een Engelse naam toe.';

  @override
  String get menuOpenGuest => 'Gastenmenu';

  @override
  String get menuOpenPrint => 'Menu afdrukken (PDF)';

  @override
  String get menuNeedQr =>
      'Maak eerst een QR – het menu opent via de link ervan.';

  @override
  String get menuBadInput => 'Vul een naam en een prijs in.';

  @override
  String menuSaveFail(String reason) {
    return 'Opslaan mislukt. $reason';
  }

  @override
  String get menuDelete => 'Verwijderen';

  @override
  String get menuDone => 'Klaar';

  @override
  String get qrMake => 'QR maken';

  @override
  String get qrMakeIntro =>
      'Maak een QR voor de deur of voor elke tafel en druk hem zelf af. Gasten scannen hem om uw menu in hun eigen taal te lezen.';

  @override
  String qrMakeButton(String where) {
    return 'QR maken voor $where';
  }

  @override
  String get qrMadeNone => 'Nog geen QR.';

  @override
  String get qrOpenImage => 'QR-afbeelding openen';

  @override
  String get qrCopy => 'Link kopiëren';

  @override
  String get qrCopied => 'Gekopieerd.';

  @override
  String get qrMakeFail => 'QR maken mislukt. Probeer het opnieuw.';
}
