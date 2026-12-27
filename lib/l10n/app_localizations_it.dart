// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get appTitle => 'Honbap: Table for One';

  @override
  String get appShortName => 'Honbap';

  @override
  String get tabFind => 'Cerca';

  @override
  String get tabRecommend => 'Per te';

  @override
  String get tabMy => 'Il mio diario';

  @override
  String get tabOwner => 'Titolare';

  @override
  String get language => 'Lingua';

  @override
  String get langSystem => 'Sistema';

  @override
  String get langKo => '한국어';

  @override
  String get langEn => 'English';

  @override
  String get cancel => 'Annulla';

  @override
  String get confirm => 'OK';

  @override
  String get close => 'Chiudi';

  @override
  String get retry => 'Riprova';

  @override
  String get onboardTitle =>
      'Solo locali che accolgono bene chi mangia da solo';

  @override
  String get onboardSub =>
      'I locali certificati si impegnano su queste tre cose. Gli altri sono candidati che sembrano adatti a chi mangia da solo.';

  @override
  String get principleSeatTitle => 'Qualsiasi tavolo';

  @override
  String get principleSeatBody =>
      'Se sei da solo puoi sederti a un tavolo da 2 o da 4, se è libero. I locali che potrebbero chiederti di condividere il tavolo lo dicono in anticipo.';

  @override
  String get principleMealTitle => 'Una vera porzione singola';

  @override
  String get principleMealBody =>
      'Le porzioni singole sono benvenute. I locali che servono meno contorni lo dicono in anticipo.';

  @override
  String get principleRespectTitle => 'Nessuna pressione';

  @override
  String get principleRespectBody =>
      'Nessuno ti mette fretta o ti chiede di cambiare posto.';

  @override
  String get onboardLocation =>
      'Consenti la posizione per vedere suggerimenti vicini. Con l\'app aperta, se resti più di 10 minuti vicino a un locale viene registrato come \"visitato\": puoi eliminare ogni visita nel Mio diario.';

  @override
  String get start => 'Inizia';

  @override
  String get roleTitle => 'Come userai l\'app?';

  @override
  String get roleCustomer => 'Sono un cliente';

  @override
  String get roleCustomerBody =>
      'Nessuna registrazione. Valutazioni e visite sono salvate sul nostro server con un ID dispositivo anonimo e puoi eliminarle tutte nel Mio diario.';

  @override
  String get roleOwner => 'Accesso titolari';

  @override
  String get roleOwnerBody =>
      'Registra il tuo locale con la licenza commerciale e acquista spazi sponsorizzati.';

  @override
  String get ownerLoginTitle => 'Accesso titolari';

  @override
  String get ownerSignupTitle => 'Registrazione titolari';

  @override
  String get email => 'Email';

  @override
  String get password => 'Password';

  @override
  String get passwordHint => 'Almeno 8 caratteri';

  @override
  String get ownerName => 'Nome o nome del locale';

  @override
  String get phone => 'Telefono';

  @override
  String get signIn => 'Accedi';

  @override
  String get signUp => 'Registrati';

  @override
  String get switchToSignup => 'Non hai un account? Registrati';

  @override
  String get switchToLogin => 'Hai già un account? Accedi';

  @override
  String get loginFailed => 'Email o password errati';

  @override
  String get emailExists => 'Questa email è già registrata';

  @override
  String authFailed(String error) {
    return 'Accesso non riuscito: $error';
  }

  @override
  String get ownerTerms =>
      'Registrandoti accetti che i dati della tua attività vengano verificati presso l\'Agenzia delle Entrate coreana (NTS).';

  @override
  String get ownerHomeTitle => 'Titolare';

  @override
  String get howItWorks =>
      'Registra il tuo locale (gratis) → il certificato d\'impresa viene verificato automaticamente → una volta approvato, compare sulla mappa come locale certificato per chi mangia da solo.';

  @override
  String get myStores => 'I miei locali';

  @override
  String get noStores =>
      'Ancora nessun locale. Carica una foto della licenza commerciale e sarai visibile in pochi minuti.';

  @override
  String get registerStore => 'Registra un locale';

  @override
  String get free => 'Gratis';

  @override
  String get sponsorBuy => 'Acquista uno spazio sponsorizzato';

  @override
  String sponsoredUntil(String date) {
    return 'Sponsorizzato fino al $date';
  }

  @override
  String get notSponsored => 'Non sponsorizzato';

  @override
  String get registrationsHeader => 'Richieste di registrazione';

  @override
  String get ordersHeader => 'Pagamenti';

  @override
  String get orderPaid => 'Pagato';

  @override
  String get orderPending => 'In attesa';

  @override
  String get orderFailed => 'Non riuscito';

  @override
  String get deleteAccount => 'Elimina account';

  @override
  String get deleteAccountBody =>
      'Email, password, nome, numero di telefono, richieste di registrazione (inclusi certificato d\'impresa e foto del menu) e richieste di pubblicità vengono cancellati subito e non si possono recuperare. I locali approvati restano sulla mappa ma non sono più collegati a questo account. I dati dei pagamenti sono conservati per il periodo previsto dalla legge.';

  @override
  String get deleteAccountDone => 'Il tuo account è stato eliminato.';

  @override
  String get deleteAccountFailed =>
      'Impossibile eliminare l\'account. Riprova tra poco.';

  @override
  String get privacyPolicy => 'Privacy';

  @override
  String get termsOfUse => 'Termini';

  @override
  String get support => 'Assistenza';

  @override
  String get signOut => 'Esci';

  @override
  String get adInquiry => 'Info su coupon e pubblicità Instagram';

  @override
  String loggedInAs(String email) {
    return 'Accesso come $email';
  }

  @override
  String get payTitle => 'Spazio sponsorizzato';

  @override
  String get chooseStore => 'Quale locale?';

  @override
  String get chooseProduct => 'Prodotto';

  @override
  String get duration => 'Durata';

  @override
  String monthsN(int n) {
    return '$n mese/i';
  }

  @override
  String perMonth(String price) {
    return '$price/mese';
  }

  @override
  String total(String amount) {
    return 'Totale $amount';
  }

  @override
  String get payNow => 'Paga';

  @override
  String get payOpening =>
      'La pagina di pagamento si è aperta nel browser. Torna qui quando hai finito.';

  @override
  String get payWaiting => 'In attesa del pagamento…';

  @override
  String get payDone => 'Pagato. Il tuo spazio sponsorizzato è attivo.';

  @override
  String payFailed(String reason) {
    return 'Pagamento non riuscito: $reason';
  }

  @override
  String get payNeedStore =>
      'Prima registra un locale e attendi l\'approvazione.';

  @override
  String get payTestNote =>
      'Modalità di pagamento di prova: nessun addebito reale.';

  @override
  String get priceOnRequest => 'Su richiesta';

  @override
  String get sponsorExplain =>
      'I locali sponsorizzati compaiono per primi nella ricerca e in Per te, sempre con la dicitura \"Sponsorizzato\". Non vengono mai mescolati con le valutazioni dei clienti.';

  @override
  String get searchHint => 'Locale, piatto, zona o stazione';

  @override
  String get placesHeader => 'Luoghi';

  @override
  String get storesHeader => 'Locali';

  @override
  String get noStoresYet => 'Ancora nessun locale corrispondente';

  @override
  String searchNothing(String q) {
    return 'Nessun risultato per \"$q\"';
  }

  @override
  String get filterHonbap => 'Mangiare da soli';

  @override
  String get filterHonsul => 'Bere da soli';

  @override
  String get reset => 'Azzera';

  @override
  String get registerMyStore => 'Registra il mio locale';

  @override
  String get sponsored => 'Sponsorizzato';

  @override
  String get visitedBefore => 'Già stato';

  @override
  String menuMatch(String menu) {
    return 'Menu: $menu';
  }

  @override
  String get mapNeedsKey =>
      'Aggiungi il Client ID di Naver Map per vedere la mappa qui.\n(--dart-define-from-file=config/dart_defines.json)';

  @override
  String get promise => 'Impegno solo';

  @override
  String get soloMenu => 'Piatto per uno';

  @override
  String get approx => 'circa ';

  @override
  String get estimateNote =>
      'I prezzi indicati con \"circa\" sono stime non ancora confermate dal locale. Il prezzo reale può variare.';

  @override
  String get ourRatings => 'Valutazioni dei clienti';

  @override
  String get naverReviews => 'Recensioni Naver';

  @override
  String get directions => 'Indicazioni';

  @override
  String get didYouVisit => 'Ci sei stato?';

  @override
  String get myRating => 'La mia valutazione (tocca per cambiarla)';

  @override
  String get markVisited => 'Segna come visitato';

  @override
  String get markedVisited => 'Visitato (tocca per rimuovere)';

  @override
  String get visitedSaved => 'Salvato come visitato';

  @override
  String get visitedRemoved => 'Visita rimossa';

  @override
  String get reportButton => 'Non accetta chi è da solo, o ha chiuso';

  @override
  String get reportWhat => 'Qual era il problema?';

  @override
  String reportDone(String reason, int n) {
    return 'Segnalazione inviata ($reason, $n finora). Verificheremo e aggiorneremo.';
  }

  @override
  String get preCertCandidate =>
      'Non ancora certificato. Compare come candidato perché viene cercato con \"mangiare da soli\". Se non è così, segnalacelo qui sotto.';

  @override
  String get preCertFranchise =>
      'Non ancora certificato, ma qui è normale mangiare da soli.';

  @override
  String get seat => 'Posto';

  @override
  String get seatPromise => 'Siediti dove vuoi';

  @override
  String get meal => 'Pasto';

  @override
  String get mealPromise => 'Una vera porzione singola';

  @override
  String get sameForSolo => 'Gli ordini singoli sono serviti allo stesso modo';

  @override
  String get service => 'Servizio';

  @override
  String get servicePromise => 'Nessuna pressione';

  @override
  String headsUp(Object note) {
    return 'Da sapere: $note';
  }

  @override
  String get noRatingsYet => 'Ancora nessuna valutazione';

  @override
  String ratingLine(String avg, int n) {
    return '$avg · $n valutazioni';
  }

  @override
  String howWasIt(String name) {
    return 'Com\'era $name?';
  }

  @override
  String get tapOnce => 'Basta un tocco. La prima valutazione vale 100p.';

  @override
  String get later => 'Più tardi';

  @override
  String get recTitle => 'Dove mangi da solo oggi?';

  @override
  String get recSub =>
      'Entro 3 km consideriamo la tua fascia di prezzo abituale, la distanza, le valutazioni e i posti dove sei già stato.';

  @override
  String get surpriseButton => 'Sorprendimi';

  @override
  String get byScore => 'Per punteggio';

  @override
  String get all => 'Tutti';

  @override
  String recError(String error) {
    return 'Impossibile caricare i suggerimenti: $error';
  }

  @override
  String get recEmpty => 'Ancora nessun locale registrato nelle vicinanze';

  @override
  String get profileTitle => 'Scopri dove vanno persone come te (facoltativo)';

  @override
  String get similarTooltip => 'Suggerimenti da persone come me';

  @override
  String soloMenuPrice(String price) {
    return 'piatto per uno circa $price';
  }

  @override
  String get myTitle => 'Il mio diario dei pasti da solo';

  @override
  String get points => 'Punti';

  @override
  String get ratings => 'Valutazioni';

  @override
  String get visits => 'Visitati';

  @override
  String get badge => 'Badge';

  @override
  String get notYet => 'nessuno';

  @override
  String get pointsNote =>
      '100p per la prima valutazione di ogni locale, più badge e bonus a 5 · 20 · 50 valutazioni.';

  @override
  String get favorites => 'I miei preferiti (👍 e oltre)';

  @override
  String get favoritesEmpty =>
      'Ancora niente. Dai 👍 a un locale che hai visitato e comparirà qui.';

  @override
  String get notAgain => 'Mai più';

  @override
  String get visitsHeader => 'Visitati (automatico con GPS)';

  @override
  String get visitsNote =>
      'Registrato con l\'app aperta, usando il locale più vicino. Posto sbagliato? Tocca ✕: viene eliminato anche dal server.';

  @override
  String get auto => 'auto';

  @override
  String get manual => 'manuale';

  @override
  String get areYouOwner => 'Hai un locale?';

  @override
  String get ownerArea => 'Pagina del titolare';

  @override
  String get adRequest => 'Richiedi pubblicità';

  @override
  String get registerTitle => 'Registra il mio locale';

  @override
  String get myRegistrations => 'Le mie richieste';

  @override
  String get promise3 => 'I tre impegni per chi è da solo';

  @override
  String get promise3Body =>
      '① Chi è da solo è benvenuto a qualsiasi tavolo ② Una vera porzione singola (indica in anticipo cosa cambia) ③ Nessuna pressione';

  @override
  String get storeName => 'Nome del locale';

  @override
  String get phoneOptional => 'Telefono (facoltativo)';

  @override
  String get kind => 'Tipo';

  @override
  String get cuisinesMulti => 'Cucina (scelta multipla)';

  @override
  String get drinksMulti => 'Bevande (scelta multipla)';

  @override
  String get seatQuestion =>
      'Posti: potresti chiedere a chi è da solo di condividere il tavolo nelle ore di punta?';

  @override
  String get shareNoteHint =>
      'Quando e quali tavoli (es. pranzo nei giorni feriali, tavoli da 4)';

  @override
  String get soloNoteHint =>
      'Cosa cambia per un ordine singolo (es. 4 contorni → 3). Lascia vuoto se niente';

  @override
  String get bizDocRequired => 'Foto della licenza commerciale (obbligatoria)';

  @override
  String get bizDocNote =>
      'La foto viene caricata e letta automaticamente sul nostro server (numero di registrazione, nome, titolare) e verificata presso l\'Agenzia delle Entrate coreana (NTS). È conservata in modo privato, usata solo per questa verifica ed eliminata quando elimini l\'account.';

  @override
  String get bizDocUpload => 'Carica licenza commerciale';

  @override
  String get menuPhotosOptional =>
      'Foto del menu (facoltative, anche più di una)';

  @override
  String get menuPhotosNote =>
      'Leggiamo nomi e prezzi dei piatti per il \"Piatto per uno\" e i suggerimenti.';

  @override
  String get submitRegister => 'Invia';

  @override
  String get registering => 'Caricamento…';

  @override
  String get registerFree =>
      'La registrazione è gratuita. Quando un locale raggiungerà un certo numero di valutazioni potremmo introdurre una tariffa: ti avviseremo in anticipo.';

  @override
  String get needNameAndDoc =>
      'Nome del locale e foto della licenza sono obbligatori';

  @override
  String get accepted => 'Ricevuto';

  @override
  String get acceptedBody =>
      'Verifichiamo la licenza e di solito il locale è visibile in pochi minuti. Vedi l\'esito in \"Le mie richieste\" qui sotto.';

  @override
  String registerFailed(String error) {
    return 'Invio non riuscito: $error';
  }

  @override
  String get takePhoto => 'Scatta una foto';

  @override
  String get fromGallery => 'Scegli dalla galleria';

  @override
  String get regApproved => 'Approvato · sulla mappa';

  @override
  String regRejected(String reason) {
    return 'Rifiutato · $reason';
  }

  @override
  String get regError => 'In verifica (nuovo tentativo dopo un errore)';

  @override
  String get regPending => 'In verifica · di solito pochi minuti';

  @override
  String get adTitle => 'Richiedi pubblicità';

  @override
  String get adWhich => 'Che pubblicità vuoi?';

  @override
  String get adPlanTopLocal => 'Spazio sponsorizzato di quartiere';

  @override
  String get adPlanTopLocalDesc =>
      '5–10 locali vicini si alternano in cima a \"Cosa mangio?\" e alla ricerca. Il più economico.';

  @override
  String get adPlanTopSolo => 'Spazio sponsorizzato esclusivo';

  @override
  String get adPlanTopSoloDesc =>
      'Solo il tuo locale in cima alla ricerca e a Per te, con la dicitura \"Sponsorizzato\".';

  @override
  String get adPlanCoupon => 'Coupon sconto';

  @override
  String get adPlanCouponDesc =>
      'Un coupon sulla pagina del tuo locale che i clienti riscattano con i punti delle recensioni.';

  @override
  String get adPlanInsta => 'Pubblicità locale su Instagram';

  @override
  String get adPlanInstaDesc =>
      'Creiamo e gestiamo per te una campagna Instagram mirata sulla zona.';

  @override
  String get period => 'Periodo';

  @override
  String get contact => 'Contatto (telefono o email)';

  @override
  String get noteOptional => 'Nota (facoltativa)';

  @override
  String get submit => 'Invia';

  @override
  String get sending => 'Invio…';

  @override
  String get adNote =>
      'I locali sponsorizzati hanno la dicitura \"Sponsorizzato\" e non vengono mai mescolati con le valutazioni dei clienti o con l\'ordine di certificazione. Ti diremo il prezzo quando ti chiameremo.';

  @override
  String get adAccepted => 'Richiesta inviata';

  @override
  String get adAcceptedBody =>
      'Ti contatteremo entro un giorno per fissare prezzo e data di inizio, e ti spiegheremo il pagamento.';

  @override
  String get adNeedNameContact => 'Inserisci il nome del locale e un contatto';

  @override
  String adFailed(String error) {
    return 'Invio non riuscito: $error';
  }

  @override
  String badgeCertified(String kind) {
    return 'Certificato $kind';
  }

  @override
  String badgePartner(String kind) {
    return 'Marchio partner · $kind';
  }

  @override
  String badgeOk(String kind) {
    return 'Adatto da soli';
  }

  @override
  String badgeCandidate(String kind) {
    return 'Non verificato';
  }

  @override
  String get myLocation => 'La mia posizione';

  @override
  String get locationDenied =>
      'L\'autorizzazione alla posizione è disattivata, quindi non sappiamo dove sei. Attivala nelle Impostazioni.';

  @override
  String get locationOff =>
      'I servizi di localizzazione sono disattivati. Attivali nelle Impostazioni.';

  @override
  String get locationFailed =>
      'Impossibile rilevare la tua posizione. Riprova tra poco.';

  @override
  String get openSettings => 'Apri Impostazioni';

  @override
  String get findNearby => 'Trova locali vicini';

  @override
  String get noStoresHint => 'Prova a spostare la mappa o a usare meno filtri.';

  @override
  String get deleteMyData => 'Elimina tutti i miei dati';

  @override
  String get deleteMyDataBody =>
      'Valutazioni, visite, punti, genere e fascia d\'età vengono cancellati dal nostro server e non si possono recuperare.';

  @override
  String get deleteMyDataDone => 'Tutti i tuoi dati sono stati eliminati.';

  @override
  String get loadFailed =>
      'Caricamento non riuscito. Controlla la connessione.';

  @override
  String get ownerSignIn => 'Accesso titolari';

  @override
  String get ownerGate =>
      'Accedi per registrare e gestire il tuo locale. La registrazione è gratuita.';

  @override
  String get agreeTerms =>
      'Accetto i Termini d\'uso e l\'Informativa sulla privacy';

  @override
  String get needAgree => 'Accetta i Termini e l\'Informativa sulla privacy.';

  @override
  String get soloMainLegend => '👍 = buon piatto principale per uno';

  @override
  String get noRatingsHint =>
      'Ancora nessuna valutazione. Se ci sei stato, lascia la prima.';

  @override
  String get navDefault => 'Mappe';

  @override
  String get tooMany => 'Troppe richieste. Riprova più tardi.';

  @override
  String get reachWalk => 'A piedi';

  @override
  String reachCar(int n) {
    return '$n min in auto';
  }

  @override
  String get reachCarHour => '1 h in auto';

  @override
  String etaCar(int n) {
    return '~$n min in auto';
  }

  @override
  String etaWalk(int n) {
    return '~$n min a piedi';
  }

  @override
  String get navTransit => 'Mezzi pubblici e a piedi';

  @override
  String get navCar => 'In auto (navigatore)';

  @override
  String get partnerRequest => 'Richiedi partnership';

  @override
  String get partnerTitle => 'Richiesta di partnership';

  @override
  String get partnerIntro =>
      'I locali che si impegnano sui tre principi ricevono il marchio \"Certificato per chi mangia da solo\" e un adesivo per la porta. Per ora è gratis. Serve solo una foto del certificato di iscrizione dell\'impresa, da cui leggiamo nome e indirizzo del locale.';

  @override
  String get partnerP1 =>
      'Posti: chi è da solo può sedersi a qualsiasi tavolo libero. Se potremmo chiedere di condividere il tavolo, lo diciamo in anticipo.';

  @override
  String get partnerP2 =>
      'Porzioni: accettiamo ordini singoli. Ogni differenza è indicata nel menu e nell\'app.';

  @override
  String get partnerP3 =>
      'Servizio: nessuna pressione, nessuna fretta, la stessa accoglienza.';

  @override
  String get partnerPhone => 'Telefono';

  @override
  String get partnerContact => 'Nome del referente';

  @override
  String get partnerNote => 'Nota (facoltativa)';

  @override
  String get partnerSubmit => 'Invia richiesta';

  @override
  String get partnerNeedAgree => 'Accetta tutti e tre i principi.';

  @override
  String partnerDone(String no) {
    return 'Numero di richiesta $no\nIl nostro team la esaminerà e approverà. Indica questo numero quando ci contatti.';
  }

  @override
  String get partnersHeader => 'Richieste di partnership';

  @override
  String get partnerPending => 'In esame';

  @override
  String get partnerApproved => 'Approvata';

  @override
  String partnerRejected(String reason) {
    return 'In sospeso: $reason';
  }

  @override
  String get partnerFailed =>
      'Impossibile inviare la richiesta. Riprova tra poco.';

  @override
  String get partnerBizDoc => 'Certificato di iscrizione dell\'impresa';

  @override
  String get partnerBizHint =>
      'Fotografalo di fronte, così il testo si legge bene.';

  @override
  String get partnerNeedDoc =>
      'Aggiungi la foto del certificato e un numero di telefono.';

  @override
  String get qrLink => 'Collega adesivi QR';

  @override
  String get qrIntro =>
      'Attacca l\'adesivo, poi scansionalo qui per collegarlo a questo locale. Per gli adesivi da tavolo scegli prima il numero: aumenta di uno dopo ogni scansione.';

  @override
  String get qrDoor => 'Porta';

  @override
  String get qrTable => 'Tavolo';

  @override
  String get qrCodeHint =>
      'Codice adesivo di 6 caratteri (se la fotocamera non funziona)';

  @override
  String get qrLinkManual => 'Collega con il codice';

  @override
  String get qrNone => 'Ancora nessun adesivo collegato.';

  @override
  String get qrFail =>
      'Collegamento non riuscito. Controlla il codice dell\'adesivo.';

  @override
  String qrLinked(String where, String code) {
    return 'Collegato a $where ($code)';
  }

  @override
  String qrTableN(String n) {
    return 'Tavolo $n';
  }

  @override
  String qrScans(String n, String m) {
    return '$n scansioni · $m in 30 giorni';
  }

  @override
  String get travelerMode => 'Modalità viaggiatore';

  @override
  String get travelerHint =>
      'Prima le specialità locali, poi i piatti coreani più presenti nei food blog.';

  @override
  String get googleReviews => 'Recensioni Google Maps';

  @override
  String get countryLabel => 'Da dove vieni? (facoltativo)';

  @override
  String get ratingsByCountry => 'Valutazioni per nazionalità';

  @override
  String dishFind(String name) {
    return 'Trova locali con $name';
  }

  @override
  String get dishKnownFor => 'Specialità';

  @override
  String get dishKoreanName => 'Nome coreano';

  @override
  String get dishGuess =>
      'Dedotto dal nome e dalla categoria del locale, quindi il menu reale può essere diverso.';

  @override
  String get partnerStoreName => 'Nome del locale';

  @override
  String get partnerBizLater =>
      'Il certificato aziendale non serve ora. Puoi caricarlo più tardi.';

  @override
  String get partnerNeedName =>
      'Inserisci il nome del locale e un numero di telefono.';

  @override
  String get partnerAddBiz => 'Carica certificato aziendale';

  @override
  String get partnerAddMenu => 'Carica foto del menu';

  @override
  String get partnerAttached => 'Caricato.';

  @override
  String get closedNow => 'Chiuso ora';

  @override
  String get openOnly => 'Mostra solo i locali aperti';

  @override
  String showClosed(int n) {
    return 'Mostra anche $n locali chiusi';
  }

  @override
  String continueWith(String name) {
    return 'Continua con $name';
  }

  @override
  String get orEmail => 'oppure con e-mail';

  @override
  String get socialAgree =>
      'Continuando accetti i Termini d\'uso e l\'Informativa sulla privacy.';

  @override
  String get loginCancelled => 'Accesso annullato.';

  @override
  String get viewAsGuest => 'Vedi la schermata degli ospiti';

  @override
  String get ownerAlsoGuest =>
      'Il tuo account titolare funziona anche come account cliente: esplora le schede Cerca, Consigli e Il mio diario.';

  @override
  String get menuManage => 'Menu e traduzione';

  @override
  String get menuIntro =>
      'Aggiungi piatti e prezzi. Cerchiamo ogni nome nel nostro dizionario dei cibi e lo mostriamo ai clienti in 30 lingue.';

  @override
  String get menuAdd => 'Aggiungi piatto';

  @override
  String get menuEdit => 'Modifica piatto';

  @override
  String get menuName => 'Nome (in coreano)';

  @override
  String get menuPrice => 'Prezzo (won)';

  @override
  String get menuEnName => 'Nome inglese (facoltativo)';

  @override
  String get menuEnHint => 'Compilalo se la traduzione è sbagliata o manca.';

  @override
  String get menuSolo => 'OK per uno';

  @override
  String get menuSide => 'Contorno o bevanda';

  @override
  String get menuSave => 'Salva e traduci';

  @override
  String get menuSaved => 'Salvato.';

  @override
  String get menuUnsaved => 'Hai modifiche non ancora salvate.';

  @override
  String get menuEmpty => 'Ancora nessun piatto. Aggiungi il primo.';

  @override
  String get menuPreviewLang => 'Lingua dell’anteprima';

  @override
  String get menuHowDict => 'Dizionario';

  @override
  String get menuHowPart => 'Da controllare';

  @override
  String get menuHowOwner => 'Testo tuo';

  @override
  String get menuHowRoman => 'Solo suono';

  @override
  String get menuHowHelp =>
      'I piatti con «Da controllare» o «Solo suono» non sono stati trovati con esattezza nel dizionario. Tocca il piatto e aggiungi un nome inglese.';

  @override
  String get menuOpenGuest => 'Menu per i clienti';

  @override
  String get menuOpenPrint => 'Stampa menu (PDF)';

  @override
  String get menuNeedQr => 'Crea prima un QR: il menu si apre dal suo link.';

  @override
  String get menuBadInput => 'Inserisci un nome e un prezzo.';

  @override
  String menuSaveFail(String reason) {
    return 'Impossibile salvare. $reason';
  }

  @override
  String get menuDelete => 'Elimina';

  @override
  String get menuDone => 'Fine';

  @override
  String get qrMake => 'Crea un QR';

  @override
  String get qrMakeIntro =>
      'Crea un QR per la porta o per ogni tavolo e stampalo da te. I clienti lo scansionano per leggere il menu nella loro lingua.';

  @override
  String qrMakeButton(String where) {
    return 'Crea QR per $where';
  }

  @override
  String get qrMadeNone => 'Ancora nessun QR.';

  @override
  String get qrOpenImage => 'Apri immagine QR';

  @override
  String get qrCopy => 'Copia link';

  @override
  String get qrCopied => 'Copiato.';

  @override
  String get qrMakeFail => 'Impossibile creare il QR. Riprova.';
}
