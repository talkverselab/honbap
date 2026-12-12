// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'Honbap: Table for One';

  @override
  String get appShortName => 'Honbap';

  @override
  String get tabFind => 'Trouver';

  @override
  String get tabRecommend => 'Pour vous';

  @override
  String get tabMy => 'Mon carnet';

  @override
  String get tabOwner => 'Gérants';

  @override
  String get language => 'Langue';

  @override
  String get langSystem => 'Système';

  @override
  String get langKo => '한국어';

  @override
  String get langEn => 'English';

  @override
  String get cancel => 'Annuler';

  @override
  String get confirm => 'OK';

  @override
  String get close => 'Fermer';

  @override
  String get retry => 'Réessayer';

  @override
  String get onboardTitle => 'Uniquement des lieux où venir seul est agréable';

  @override
  String get onboardSub => 'Les établissements certifiés ont promis ces trois choses. Les autres sont des candidats qui semblent adaptés aux personnes seules.';

  @override
  String get principleSeatTitle => 'N\'importe quelle place';

  @override
  String get principleSeatBody => 'Seul, vous pouvez vous asseoir à une table de 2 ou 4 si elle est libre. Les lieux qui peuvent demander de partager une table le signalent à l\'avance.';

  @override
  String get principleMealTitle => 'Une vraie portion individuelle';

  @override
  String get principleMealBody => 'Les portions individuelles sont acceptées. Les lieux qui servent moins d\'accompagnements le signalent à l\'avance.';

  @override
  String get principleRespectTitle => 'Sans pression';

  @override
  String get principleRespectBody => 'Personne ne vous presse ni ne vous demande de changer de place.';

  @override
  String get onboardLocation => 'Autorisez la localisation pour des suggestions à proximité. Quand l\'app est ouverte, rester plus de 10 minutes près d\'un lieu l\'enregistre comme « visité ». Vous pouvez supprimer toute visite dans Mon carnet.';

  @override
  String get start => 'Commencer';

  @override
  String get roleTitle => 'Comment allez-vous utiliser l\'app ?';

  @override
  String get roleCustomer => 'Je suis client';

  @override
  String get roleCustomerBody => 'Sans inscription. Vos avis et visites sont enregistrés sur notre serveur avec un identifiant d\'appareil anonyme, et vous pouvez tout supprimer dans Mon carnet.';

  @override
  String get roleOwner => 'Espace gérant';

  @override
  String get roleOwnerBody => 'Inscrivez votre établissement avec votre certificat d\'immatriculation et achetez des emplacements sponsorisés.';

  @override
  String get ownerLoginTitle => 'Connexion gérant';

  @override
  String get ownerSignupTitle => 'Inscription gérant';

  @override
  String get email => 'E-mail';

  @override
  String get password => 'Mot de passe';

  @override
  String get passwordHint => '8 caractères min.';

  @override
  String get ownerName => 'Nom ou nom de l\'établissement';

  @override
  String get phone => 'Téléphone';

  @override
  String get signIn => 'Se connecter';

  @override
  String get signUp => 'S\'inscrire';

  @override
  String get switchToSignup => 'Pas de compte · S\'inscrire';

  @override
  String get switchToLogin => 'Déjà un compte · Se connecter';

  @override
  String get loginFailed => 'E-mail ou mot de passe incorrect';

  @override
  String get emailExists => 'Cet e-mail est déjà enregistré';

  @override
  String authFailed(String error) {
    return 'Connexion impossible : $error';
  }

  @override
  String get ownerTerms => 'En vous inscrivant, vous acceptez que vos informations d\'entreprise soient vérifiées auprès de l\'administration fiscale coréenne.';

  @override
  String get ownerHomeTitle => 'Gérants';

  @override
  String get howItWorks => 'Inscrivez votre établissement (gratuit) → votre certificat est vérifié automatiquement → une fois approuvé, il apparaît sur la carte comme lieu « certifié solo ».';

  @override
  String get myStores => 'Mes établissements';

  @override
  String get noStores => 'Aucun établissement pour l\'instant. Envoyez une photo de votre certificat d\'immatriculation et vous serez sur la carte en quelques minutes.';

  @override
  String get registerStore => 'Inscrire un lieu';

  @override
  String get free => 'Gratuit';

  @override
  String get sponsorBuy => 'Acheter un sponsoring';

  @override
  String sponsoredUntil(String date) {
    return 'Sponsorisé jusqu\'au $date';
  }

  @override
  String get notSponsored => 'Non sponsorisé';

  @override
  String get registrationsHeader => 'Demandes d\'inscription';

  @override
  String get ordersHeader => 'Paiements';

  @override
  String get orderPaid => 'Payé';

  @override
  String get orderPending => 'En attente';

  @override
  String get orderFailed => 'Échec';

  @override
  String get deleteAccount => 'Supprimer le compte';

  @override
  String get deleteAccountBody => 'Votre e-mail, mot de passe, nom, numéro de téléphone, demandes d\'inscription (y compris les photos du certificat et du menu) et demandes de publicité sont effacés immédiatement et définitivement. Les établissements approuvés restent sur la carte mais ne sont plus liés à ce compte. L\'historique des paiements est conservé pendant la durée prévue par la loi.';

  @override
  String get deleteAccountDone => 'Votre compte a été supprimé.';

  @override
  String get deleteAccountFailed => 'Impossible de supprimer le compte. Veuillez réessayer dans un instant.';

  @override
  String get privacyPolicy => 'Confidentialité';

  @override
  String get termsOfUse => 'Conditions';

  @override
  String get support => 'Assistance';

  @override
  String get signOut => 'Se déconnecter';

  @override
  String get adInquiry => 'Demande coupons & pubs Instagram';

  @override
  String loggedInAs(String email) {
    return 'Connecté en tant que $email';
  }

  @override
  String get payTitle => 'Emplacement sponsorisé';

  @override
  String get chooseStore => 'Quel établissement ?';

  @override
  String get chooseProduct => 'Produit';

  @override
  String get duration => 'Durée';

  @override
  String monthsN(int n) {
    return '$n mois';
  }

  @override
  String perMonth(String price) {
    return '$price/mois';
  }

  @override
  String total(String amount) {
    return 'Total $amount';
  }

  @override
  String get payNow => 'Payer';

  @override
  String get payOpening => 'La page de paiement s\'est ouverte dans votre navigateur. Revenez ici une fois terminé.';

  @override
  String get payWaiting => 'Vérification du paiement…';

  @override
  String get payDone => 'Paiement effectué. Votre sponsoring est actif.';

  @override
  String payFailed(String reason) {
    return 'Échec du paiement : $reason';
  }

  @override
  String get payNeedStore => 'Inscrivez d\'abord un établissement et attendez son approbation.';

  @override
  String get payTestNote => 'Mode paiement test : aucun débit réel.';

  @override
  String get priceOnRequest => 'Sur demande';

  @override
  String get sponsorExplain => 'Les établissements sponsorisés apparaissent en premier dans la recherche et Pour vous, toujours marqués « Sponsorisé ». Ils ne sont jamais mélangés aux avis des clients.';

  @override
  String get searchHint => 'Lieu, plat, quartier ou station';

  @override
  String get placesHeader => 'Lieux';

  @override
  String get storesHeader => 'Établissements';

  @override
  String get noStoresYet => 'Aucun établissement ne correspond pour l\'instant';

  @override
  String searchNothing(String q) {
    return 'Aucun résultat pour « $q »';
  }

  @override
  String get filterHonbap => 'Repas solo';

  @override
  String get filterHonsul => 'Verre solo';

  @override
  String get reset => 'Réinitialiser';

  @override
  String get registerMyStore => 'Inscrire mon établissement';

  @override
  String get sponsored => 'Sponsorisé';

  @override
  String get visitedBefore => 'Déjà visité';

  @override
  String menuMatch(String menu) {
    return 'Menu : $menu';
  }

  @override
  String get mapNeedsKey => 'Ajoutez le Client ID de Naver Map pour afficher la carte ici.\n(--dart-define-from-file=config/dart_defines.json)';

  @override
  String get promise => 'Promesse solo';

  @override
  String get soloMenu => 'Menu solo';

  @override
  String get approx => 'env. ';

  @override
  String get estimateNote => 'Les prix marqués « env. » sont des estimations pas encore confirmées par l\'établissement. Le prix réel peut varier.';

  @override
  String get ourRatings => 'Avis des clients';

  @override
  String get naverReviews => 'Avis Naver';

  @override
  String get directions => 'Itinéraire';

  @override
  String get didYouVisit => 'Vous y êtes allé ?';

  @override
  String get myRating => 'Mon avis (touchez pour modifier)';

  @override
  String get markVisited => 'Marquer comme visité';

  @override
  String get markedVisited => 'Visité (touchez pour retirer)';

  @override
  String get visitedSaved => 'Enregistré comme visité';

  @override
  String get visitedRemoved => 'Visite supprimée';

  @override
  String get reportButton => 'Pas adapté aux solos ou fermé';

  @override
  String get reportWhat => 'Quel était le problème ?';

  @override
  String reportDone(String reason, int n) {
    return 'Signalé ($reason, $n jusqu\'ici). Nous allons vérifier et mettre à jour.';
  }

  @override
  String get preCertCandidate => 'Pas encore certifié. Affiché comme candidat car on le recherche avec « manger seul ». Si ce n\'est pas le cas, dites-le-nous ci-dessous.';

  @override
  String get preCertFranchise => 'Pas encore certifié, mais les clients seuls y sont courants.';

  @override
  String get seat => 'Place';

  @override
  String get seatPromise => 'Asseyez-vous où vous voulez';

  @override
  String get meal => 'Repas';

  @override
  String get mealPromise => 'Une vraie portion individuelle';

  @override
  String get sameForSolo => 'Les commandes solo sont servies pareil';

  @override
  String get service => 'Accueil';

  @override
  String get servicePromise => 'Sans pression';

  @override
  String get headsUp => 'À savoir : {note}';

  @override
  String get noRatingsYet => 'Aucun avis';

  @override
  String ratingLine(String avg, int n) {
    return '$avg · $n avis';
  }

  @override
  String howWasIt(String name) {
    return 'Comment était $name ?';
  }

  @override
  String get tapOnce => 'Un seul toucher. Votre premier avis rapporte 100p.';

  @override
  String get later => 'Plus tard';

  @override
  String get recTitle => 'Où mangez-vous seul aujourd\'hui ?';

  @override
  String get recSub => 'Dans un rayon de 3 km, nous tenons compte de votre budget habituel, de la distance, des avis et des lieux où vous êtes déjà allé.';

  @override
  String get surpriseButton => 'Surprenez-moi';

  @override
  String get byScore => 'Par note';

  @override
  String get all => 'Tout';

  @override
  String recError(String error) {
    return 'Impossible de charger les suggestions : $error';
  }

  @override
  String get recEmpty => 'Aucun établissement inscrit à proximité pour l\'instant';

  @override
  String get profileTitle => 'Voir où vont les gens comme vous (facultatif)';

  @override
  String get similarTooltip => 'Suggestions de gens comme vous';

  @override
  String soloMenuPrice(String price) {
    return 'menu solo env. $price';
  }

  @override
  String get myTitle => 'Mon carnet solo';

  @override
  String get points => 'Points';

  @override
  String get ratings => 'Avis';

  @override
  String get visits => 'Visités';

  @override
  String get badge => 'Badge';

  @override
  String get notYet => 'aucun';

  @override
  String get pointsNote => '100p pour votre premier avis sur chaque lieu, badges et bonus à 5 · 20 · 50 avis.';

  @override
  String get favorites => 'Mes adresses fétiches (👍 et plus)';

  @override
  String get favoritesEmpty => 'Rien pour l\'instant. Donnez un 👍 à un lieu visité et il apparaîtra ici.';

  @override
  String get notAgain => 'Plus jamais';

  @override
  String get visitsHeader => 'Visités (auto par GPS)';

  @override
  String get visitsNote => 'Enregistré quand l\'app est ouverte, avec le lieu le plus proche. Mauvais lieu ? Touchez ✕ : il est aussi supprimé du serveur.';

  @override
  String get auto => 'auto';

  @override
  String get manual => 'manuel';

  @override
  String get areYouOwner => 'Vous êtes gérant ?';

  @override
  String get ownerArea => 'Espace gérant';

  @override
  String get adRequest => 'Demander une pub';

  @override
  String get registerTitle => 'Inscrire mon établissement';

  @override
  String get myRegistrations => 'Mes demandes';

  @override
  String get promise3 => 'Les trois promesses solo';

  @override
  String get promise3Body => '① Clients seuls bienvenus à toute table ② Une vraie portion individuelle (signaler à l\'avance ce qui change) ③ Sans pression';

  @override
  String get storeName => 'Nom de l\'établissement';

  @override
  String get phoneOptional => 'Téléphone (facultatif)';

  @override
  String get kind => 'Type';

  @override
  String get cuisinesMulti => 'Cuisine (plusieurs choix)';

  @override
  String get drinksMulti => 'Boissons (plusieurs choix)';

  @override
  String get seatQuestion => 'Tables : pourriez-vous demander aux clients seuls de partager une table en cas d\'affluence ?';

  @override
  String get shareNoteHint => 'Quand et quelles tables (ex. : midi en semaine, tables de 4)';

  @override
  String get soloNoteHint => 'Ce qui change pour une commande solo (ex. : 4 accompagnements → 3). Laissez vide si rien ne change';

  @override
  String get bizDocRequired => 'Photo du certificat d\'immatriculation (obligatoire)';

  @override
  String get bizDocNote => 'La photo est envoyée sur notre serveur, qui lit automatiquement le numéro d\'immatriculation, le nom commercial et le représentant, puis les compare avec l\'administration fiscale coréenne avant approbation. Elle est conservée de façon confidentielle, utilisée uniquement pour cette vérification et supprimée avec votre compte.';

  @override
  String get bizDocUpload => 'Envoyer le certificat';

  @override
  String get menuPhotosOptional => 'Photos du menu (facultatif, plusieurs)';

  @override
  String get menuPhotosNote => 'Nous lisons les plats et les prix pour le « menu solo » et les suggestions.';

  @override
  String get submitRegister => 'Envoyer';

  @override
  String get registering => 'Envoi…';

  @override
  String get registerFree => 'L\'inscription est gratuite. Au-delà d\'un certain nombre d\'avis, des frais pourraient être introduits ; vous serez prévenu à l\'avance.';

  @override
  String get needNameAndDoc => 'Le nom de l\'établissement et la photo du certificat sont obligatoires';

  @override
  String get accepted => 'Reçu';

  @override
  String get acceptedBody => 'Nous vérifions le certificat et l\'établissement est généralement en ligne en quelques minutes. Voir le résultat ci-dessous dans « Mes demandes ».';

  @override
  String registerFailed(String error) {
    return 'Envoi impossible : $error';
  }

  @override
  String get takePhoto => 'Prendre une photo';

  @override
  String get fromGallery => 'Choisir dans la galerie';

  @override
  String get regApproved => 'Approuvé · sur la carte';

  @override
  String regRejected(String reason) {
    return 'Refusé · $reason';
  }

  @override
  String get regError => 'Vérification (nouvel essai après erreur)';

  @override
  String get regPending => 'Vérification · quelques minutes en général';

  @override
  String get adTitle => 'Demander une pub';

  @override
  String get adWhich => 'Quelle publicité souhaitez-vous ?';

  @override
  String get adPlanTopLocal => 'Sponsoring de quartier';

  @override
  String get adPlanTopLocalDesc => '5 à 10 lieux voisins s\'affichent à tour de rôle en haut de « Je mange quoi ? » et de la recherche. Le moins cher.';

  @override
  String get adPlanTopSolo => 'Sponsoring exclusif';

  @override
  String get adPlanTopSoloDesc => 'Votre établissement seul en haut de la recherche et de Pour vous, marqué « Sponsorisé ».';

  @override
  String get adPlanCoupon => 'Coupon de réduction';

  @override
  String get adPlanCouponDesc => 'Un coupon sur la page de votre établissement, que les clients obtiennent avec leurs points d\'avis.';

  @override
  String get adPlanInsta => 'Pubs Instagram locales';

  @override
  String get adPlanInstaDesc => 'Nous créons et diffusons pour vous une campagne Instagram ciblée localement.';

  @override
  String get period => 'Période';

  @override
  String get contact => 'Contact (téléphone ou e-mail)';

  @override
  String get noteOptional => 'Note (facultatif)';

  @override
  String get submit => 'Envoyer';

  @override
  String get sending => 'Envoi…';

  @override
  String get adNote => 'Les établissements sponsorisés sont marqués « Sponsorisé » et jamais mélangés aux avis ni au classement de certification. Nous vous indiquerons le prix lors de notre contact.';

  @override
  String get adAccepted => 'Demande envoyée';

  @override
  String get adAcceptedBody => 'Nous vous contacterons sous un jour pour fixer le prix et la date de début, et vous expliquer le paiement.';

  @override
  String get adNeedNameContact => 'Veuillez indiquer le nom de l\'établissement et un contact';

  @override
  String adFailed(String error) {
    return 'Envoi impossible : $error';
  }

  @override
  String badgeCertified(String kind) {
    return '$kind certifié';
  }

  @override
  String badgePartner(String kind) {
    return 'Marque partenaire · $kind';
  }

  @override
  String badgeOk(String kind) {
    return '$kind OK';
  }

  @override
  String badgeCandidate(String kind) {
    return '$kind : candidat';
  }

  @override
  String get myLocation => 'Ma position';

  @override
  String get locationDenied => 'L\'autorisation de localisation est désactivée, nous ne pouvons pas vous situer. Autorisez-la dans les Réglages.';

  @override
  String get locationOff => 'Les services de localisation sont désactivés. Activez-les dans les Réglages.';

  @override
  String get locationFailed => 'Position introuvable. Réessayez dans un instant.';

  @override
  String get openSettings => 'Ouvrir les Réglages';

  @override
  String get findNearby => 'Trouver à proximité';

  @override
  String get noStoresHint => 'Déplacez la carte ou utilisez moins de filtres.';

  @override
  String get deleteMyData => 'Supprimer toutes mes données';

  @override
  String get deleteMyDataBody => 'Vos avis, visites, points, genre et tranche d\'âge sont effacés de notre serveur et ne peuvent pas être restaurés.';

  @override
  String get deleteMyDataDone => 'Toutes vos données ont été supprimées.';

  @override
  String get loadFailed => 'Chargement impossible. Vérifiez votre connexion.';

  @override
  String get ownerSignIn => 'Espace gérant';

  @override
  String get ownerGate => 'Connectez-vous pour inscrire et gérer votre établissement. L\'inscription est gratuite.';

  @override
  String get agreeTerms => 'J\'accepte les Conditions d\'utilisation et la Politique de confidentialité';

  @override
  String get needAgree => 'Veuillez accepter les Conditions et la Politique de confidentialité.';

  @override
  String get soloMainLegend => '👍 = bon plat principal pour une personne';

  @override
  String get noRatingsHint => 'Aucun avis pour l\'instant. Si vous y êtes allé, laissez le premier.';

  @override
  String get navDefault => 'Plans';

  @override
  String get tooMany => 'Trop de requêtes. Veuillez réessayer plus tard.';

  @override
  String get tierCertified => 'Certifié';

  @override
  String get tierPartner => 'Marque partenaire';

  @override
  String get tierFranchise => 'Solo OK';

  @override
  String get tierCandidate => 'Candidat';

  @override
  String get kindHonbap => 'Repas solo';

  @override
  String get kindHonsul => 'Verre solo';

  @override
  String get kindBoth => 'Repas & verre';

  @override
  String get cuisineKorean => 'Coréenne';

  @override
  String get cuisineChinese => 'Chinoise';

  @override
  String get cuisineJapanese => 'Japonaise';

  @override
  String get cuisineWestern => 'Occidentale';

  @override
  String get cuisineSnack => 'Snacks coréens';

  @override
  String get cuisineMeat => 'Viande & grill';

  @override
  String get cuisineChicken => 'Poulet frit';

  @override
  String get cuisineBurgerPizza => 'Burger & pizza';

  @override
  String get cuisineAsian => 'Asiatique';

  @override
  String get cuisineCafe => 'Café & desserts';

  @override
  String get cuisineBar => 'Bar';

  @override
  String get drinkSoju => 'Soju';

  @override
  String get drinkBeer => 'Bière';

  @override
  String get drinkMakgeolli => 'Makgeolli';

  @override
  String get drinkWine => 'Vin';

  @override
  String get drinkWhisky => 'Whisky';

  @override
  String get drinkSake => 'Saké';

  @override
  String get drinkCocktail => 'Cocktail';

  @override
  String get reportNoSolo => 'Pas adapté aux solos';

  @override
  String get reportClosed => 'Fermé';

  @override
  String get reportMoved => 'A déménagé';

  @override
  String get reportOther => 'Autre';

  @override
  String get shareNever => 'Pas de table partagée';

  @override
  String get shareBusyHours => 'Table partagée possible aux heures de pointe';

  @override
  String get shareSometimes => 'Peut demander de partager une table';

  @override
  String get rateTwoDown => 'Je n\'y retourne pas';

  @override
  String get rateOneDown => 'Seulement si j\'ai faim et rien d\'autre';

  @override
  String get rateOneUp => 'J\'y deviendrais un habitué';

  @override
  String get rateTwoUp => 'J\'y amènerais un ami. Ce genre d\'endroit doit durer';

  @override
  String get rateTwoDownShort => 'Plus jamais';

  @override
  String get rateOneDownShort => 'Faute de mieux';

  @override
  String get rateOneUpShort => 'Habitué';

  @override
  String get rateTwoUpShort => 'Avec un ami';

  @override
  String get genderF => 'Femmes';

  @override
  String get genderM => 'Hommes';

  @override
  String get age10s => 'Ados';

  @override
  String get age20s => '20-29 ans';

  @override
  String get age30s => '30-39 ans';

  @override
  String get age40s => '40-49 ans';

  @override
  String get age50s => '50-59 ans';

  @override
  String get age60s => '60+';
}
