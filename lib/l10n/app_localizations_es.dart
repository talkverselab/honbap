// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Honbap: Table for One';

  @override
  String get appShortName => 'Honbap';

  @override
  String get tabFind => 'Buscar';

  @override
  String get tabRecommend => 'Para ti';

  @override
  String get tabMy => 'Mi registro';

  @override
  String get tabOwner => 'Dueños';

  @override
  String get language => 'Idioma';

  @override
  String get langSystem => 'Sistema';

  @override
  String get langKo => '한국어';

  @override
  String get langEn => 'English';

  @override
  String get cancel => 'Cancelar';

  @override
  String get confirm => 'Aceptar';

  @override
  String get close => 'Cerrar';

  @override
  String get retry => 'Reintentar';

  @override
  String get onboardTitle => 'Solo lugares donde comer solo es cómodo';

  @override
  String get onboardSub => 'Los locales certificados prometen estas tres cosas. Los demás son candidatos que parecen buenos para ir solo.';

  @override
  String get principleSeatTitle => 'Cualquier mesa';

  @override
  String get principleSeatBody => 'Si vas solo, puedes sentarte en una mesa de 2 o 4 si está libre. Los locales que pueden pedirte compartir mesa lo avisan antes.';

  @override
  String get principleMealTitle => 'Una ración completa';

  @override
  String get principleMealBody => 'Aceptan pedidos de una ración. Los locales que sirven menos acompañamientos lo avisan antes.';

  @override
  String get principleRespectTitle => 'Sin presión';

  @override
  String get principleRespectBody => 'Nadie te mete prisa ni te pide cambiar de mesa.';

  @override
  String get onboardLocation => 'Permite la ubicación para ver recomendaciones cercanas. Con la app abierta, si pasas más de 10 minutos cerca de un local, se registra como \"visitado\". Puedes borrar cualquier visita en Mi registro.';

  @override
  String get start => 'Empezar';

  @override
  String get roleTitle => '¿Cómo vas a usar la app?';

  @override
  String get roleCustomer => 'Soy cliente';

  @override
  String get roleCustomerBody => 'Sin registro. Tus valoraciones y visitas se guardan en nuestro servidor con un ID anónimo del dispositivo y puedes borrarlas todas en Mi registro.';

  @override
  String get roleOwner => 'Acceso para dueños';

  @override
  String get roleOwnerBody => 'Registra tu local con tu certificado de registro mercantil y compra espacios patrocinados.';

  @override
  String get ownerLoginTitle => 'Acceso para dueños';

  @override
  String get ownerSignupTitle => 'Registro de dueños';

  @override
  String get email => 'Correo';

  @override
  String get password => 'Contraseña';

  @override
  String get passwordHint => 'Mín. 8 caracteres';

  @override
  String get ownerName => 'Nombre o nombre del local';

  @override
  String get phone => 'Teléfono';

  @override
  String get signIn => 'Iniciar sesión';

  @override
  String get signUp => 'Registrarse';

  @override
  String get switchToSignup => 'No tengo cuenta · Registrarse';

  @override
  String get switchToLogin => 'Ya tengo cuenta · Iniciar sesión';

  @override
  String get loginFailed => 'Correo o contraseña incorrectos';

  @override
  String get emailExists => 'Este correo ya está registrado';

  @override
  String authFailed(String error) {
    return 'No se pudo iniciar sesión: $error';
  }

  @override
  String get ownerTerms => 'Al registrarte, aceptas que verifiquemos tus datos de empresa con la Agencia Tributaria de Corea.';

  @override
  String get ownerHomeTitle => 'Dueños';

  @override
  String get howItWorks => 'Registra tu local (gratis) → verificamos tu certificado automáticamente → una vez aprobado, aparece en el mapa como local \"certificado para comer solo\".';

  @override
  String get myStores => 'Mis locales';

  @override
  String get noStores => 'Aún no tienes locales. Sube una foto de tu certificado de registro mercantil y aparecerás en el mapa en minutos.';

  @override
  String get registerStore => 'Registrar local';

  @override
  String get free => 'Gratis';

  @override
  String get sponsorBuy => 'Comprar patrocinio';

  @override
  String sponsoredUntil(String date) {
    return 'Patrocinado hasta $date';
  }

  @override
  String get notSponsored => 'Sin patrocinio';

  @override
  String get registrationsHeader => 'Solicitudes de registro';

  @override
  String get ordersHeader => 'Pagos';

  @override
  String get orderPaid => 'Pagado';

  @override
  String get orderPending => 'Pendiente';

  @override
  String get orderFailed => 'Fallido';

  @override
  String get deleteAccount => 'Eliminar cuenta';

  @override
  String get deleteAccountBody => 'Tu correo, contraseña, nombre, teléfono, solicitudes de registro (incluidas las fotos del certificado y de la carta) y solicitudes de anuncios se borran al instante y no se pueden recuperar. Los locales aprobados siguen en el mapa, pero dejan de estar vinculados a esta cuenta. Los registros de pago se conservan durante el plazo que exige la ley.';

  @override
  String get deleteAccountDone => 'Tu cuenta se ha eliminado.';

  @override
  String get deleteAccountFailed => 'No se pudo eliminar la cuenta. Inténtalo de nuevo en un momento.';

  @override
  String get privacyPolicy => 'Privacidad';

  @override
  String get termsOfUse => 'Términos';

  @override
  String get support => 'Ayuda';

  @override
  String get signOut => 'Cerrar sesión';

  @override
  String get adInquiry => 'Consulta de cupones y anuncios en Instagram';

  @override
  String loggedInAs(String email) {
    return 'Sesión iniciada como $email';
  }

  @override
  String get payTitle => 'Espacio patrocinado';

  @override
  String get chooseStore => '¿Qué local?';

  @override
  String get chooseProduct => 'Producto';

  @override
  String get duration => 'Duración';

  @override
  String monthsN(int n) {
    return '$n meses';
  }

  @override
  String perMonth(String price) {
    return '$price/mes';
  }

  @override
  String total(String amount) {
    return 'Total $amount';
  }

  @override
  String get payNow => 'Pagar';

  @override
  String get payOpening => 'Abrimos la página de pago en tu navegador. Vuelve aquí cuando termines.';

  @override
  String get payWaiting => 'Confirmando el pago…';

  @override
  String get payDone => 'Pago completado. Tu patrocinio ya está activo.';

  @override
  String payFailed(String reason) {
    return 'Pago fallido: $reason';
  }

  @override
  String get payNeedStore => 'Primero registra un local y espera a que se apruebe.';

  @override
  String get payTestNote => 'Modo de pago de prueba: no se cobra nada.';

  @override
  String get priceOnRequest => 'A consultar';

  @override
  String get sponsorExplain => 'Los locales patrocinados aparecen primero en la búsqueda y en Para ti, siempre marcados como \"Patrocinado\". Nunca se mezclan con las valoraciones de clientes.';

  @override
  String get searchHint => 'Local, plato, zona o estación';

  @override
  String get placesHeader => 'Lugares';

  @override
  String get storesHeader => 'Locales';

  @override
  String get noStoresYet => 'Aún no hay locales que coincidan';

  @override
  String searchNothing(String q) {
    return 'Sin resultados para \"$q\"';
  }

  @override
  String get filterHonbap => 'Comer solo';

  @override
  String get filterHonsul => 'Beber solo';

  @override
  String get reset => 'Restablecer';

  @override
  String get registerMyStore => 'Registrar mi local';

  @override
  String get sponsored => 'Patrocinado';

  @override
  String get visitedBefore => 'Ya fuiste';

  @override
  String menuMatch(String menu) {
    return 'Menú: $menu';
  }

  @override
  String get mapNeedsKey => 'Añade el Client ID de Naver Map para ver el mapa aquí.\n(--dart-define-from-file=config/dart_defines.json)';

  @override
  String get promise => 'Promesa para ir solo';

  @override
  String get soloMenu => 'Menú individual';

  @override
  String get approx => 'aprox. ';

  @override
  String get estimateNote => 'Los precios marcados con \"aprox.\" son estimaciones aún no confirmadas por el local. El precio real puede variar.';

  @override
  String get ourRatings => 'Valoraciones de clientes';

  @override
  String get naverReviews => 'Reseñas en Naver';

  @override
  String get directions => 'Cómo llegar';

  @override
  String get didYouVisit => '¿Ya fuiste?';

  @override
  String get myRating => 'Mi valoración (toca para cambiar)';

  @override
  String get markVisited => 'Marcar como visitado';

  @override
  String get markedVisited => 'Visitado (toca para quitar)';

  @override
  String get visitedSaved => 'Guardado como visitado';

  @override
  String get visitedRemoved => 'Visita eliminada';

  @override
  String get reportButton => 'No es apto para ir solo o ha cerrado';

  @override
  String get reportWhat => '¿Cuál fue el problema?';

  @override
  String reportDone(String reason, int n) {
    return 'Reportado ($reason, $n hasta ahora). Lo revisaremos y actualizaremos.';
  }

  @override
  String get preCertCandidate => 'Aún no certificado. Se muestra como candidato porque la gente lo busca con \"comer solo\". Si no es así, avísanos abajo.';

  @override
  String get preCertFranchise => 'Aún no certificado, pero aquí es habitual ver clientes solos.';

  @override
  String get seat => 'Mesa';

  @override
  String get seatPromise => 'Siéntate donde quieras';

  @override
  String get meal => 'Comida';

  @override
  String get mealPromise => 'Una ración completa';

  @override
  String get sameForSolo => 'Los pedidos individuales se sirven igual';

  @override
  String get service => 'Trato';

  @override
  String get servicePromise => 'Sin presión';

  @override
  String get headsUp => 'Aviso: {note}';

  @override
  String get noRatingsYet => 'Sin valoraciones';

  @override
  String ratingLine(String avg, int n) {
    return '$avg · $n valoraciones';
  }

  @override
  String howWasIt(String name) {
    return '¿Qué tal $name?';
  }

  @override
  String get tapOnce => 'Solo un toque. Tu primera valoración da 100p.';

  @override
  String get later => 'Más tarde';

  @override
  String get recTitle => '¿Dónde comes solo hoy?';

  @override
  String get recSub => 'En un radio de 3 km tenemos en cuenta tu rango de precios habitual, la distancia, las valoraciones y los sitios donde ya fuiste.';

  @override
  String get surpriseButton => 'Sorpréndeme';

  @override
  String get byScore => 'Por puntuación';

  @override
  String get all => 'Todo';

  @override
  String recError(String error) {
    return 'No se pudieron cargar las recomendaciones: $error';
  }

  @override
  String get recEmpty => 'Aún no hay locales registrados cerca';

  @override
  String get profileTitle => 'Ver a dónde va gente como tú (opcional)';

  @override
  String get similarTooltip => 'Recomendado por gente como tú';

  @override
  String soloMenuPrice(String price) {
    return 'menú individual aprox. $price';
  }

  @override
  String get myTitle => 'Mi registro de comidas solo';

  @override
  String get points => 'Puntos';

  @override
  String get ratings => 'Valoraciones';

  @override
  String get visits => 'Visitados';

  @override
  String get badge => 'Insignia';

  @override
  String get notYet => 'ninguna';

  @override
  String get pointsNote => '100p por tu primera valoración de cada local, e insignias y bonos al llegar a 5 · 20 · 50 valoraciones.';

  @override
  String get favorites => 'Mis sitios habituales (👍 o más)';

  @override
  String get favoritesEmpty => 'Aún nada. Dale 👍 a un local que hayas visitado y aparecerá aquí.';

  @override
  String get notAgain => 'No vuelvo';

  @override
  String get visitsHeader => 'Visitados (auto por GPS)';

  @override
  String get visitsNote => 'Se registra con la app abierta, usando el local más cercano. ¿Lugar equivocado? Toca ✕ y también se borra del servidor.';

  @override
  String get auto => 'auto';

  @override
  String get manual => 'manual';

  @override
  String get areYouOwner => '¿Tienes un local?';

  @override
  String get ownerArea => 'Página de dueños';

  @override
  String get adRequest => 'Pedir anuncios';

  @override
  String get registerTitle => 'Registrar mi local';

  @override
  String get myRegistrations => 'Mis solicitudes';

  @override
  String get promise3 => 'Las tres promesas para ir solo';

  @override
  String get promise3Body => '① Clientes solos bienvenidos en cualquier mesa ② Una ración completa (avisa antes de lo que cambia) ③ Sin presión';

  @override
  String get storeName => 'Nombre del local';

  @override
  String get phoneOptional => 'Teléfono (opcional)';

  @override
  String get kind => 'Tipo';

  @override
  String get cuisinesMulti => 'Cocina (elige varias)';

  @override
  String get drinksMulti => 'Bebidas (elige varias)';

  @override
  String get seatQuestion => 'Mesas: ¿podrías pedir a clientes solos que compartan mesa en horas punta?';

  @override
  String get shareNoteHint => 'Cuándo y qué mesas (p. ej., almuerzo entre semana, mesas de 4)';

  @override
  String get soloNoteHint => 'Qué cambia en un pedido individual (p. ej., 4 acompañamientos → 3). Déjalo vacío si nada cambia';

  @override
  String get bizDocRequired => 'Foto del certificado de registro mercantil (obligatoria)';

  @override
  String get bizDocNote => 'La foto se sube a nuestro servidor, que lee automáticamente el número de registro, el nombre del negocio y el titular, y los coteja con la Agencia Tributaria de Corea antes de aprobar. Se guarda de forma privada, solo se usa para esta verificación y se borra si eliminas tu cuenta.';

  @override
  String get bizDocUpload => 'Subir certificado';

  @override
  String get menuPhotosOptional => 'Fotos de la carta (opcional, varias)';

  @override
  String get menuPhotosNote => 'Leemos los platos y precios para el \"menú individual\" y las recomendaciones.';

  @override
  String get submitRegister => 'Enviar';

  @override
  String get registering => 'Subiendo…';

  @override
  String get registerFree => 'El registro es gratis. Cuando un local reúna cierto número de valoraciones, podríamos introducir una cuota; te avisaremos con antelación.';

  @override
  String get needNameAndDoc => 'Se necesitan el nombre del local y la foto del certificado';

  @override
  String get accepted => 'Recibido';

  @override
  String get acceptedBody => 'Verificamos el certificado y normalmente el local aparece en minutos. Consulta el resultado abajo en \"Mis solicitudes\".';

  @override
  String registerFailed(String error) {
    return 'No se pudo enviar: $error';
  }

  @override
  String get takePhoto => 'Hacer foto';

  @override
  String get fromGallery => 'Elegir de la galería';

  @override
  String get regApproved => 'Aprobado · en el mapa';

  @override
  String regRejected(String reason) {
    return 'Rechazado · $reason';
  }

  @override
  String get regError => 'Verificando (reintento tras un error)';

  @override
  String get regPending => 'Verificando · suele tardar minutos';

  @override
  String get adTitle => 'Pedir anuncios';

  @override
  String get adWhich => '¿Qué anuncio quieres?';

  @override
  String get adPlanTopLocal => 'Patrocinio de barrio';

  @override
  String get adPlanTopLocalDesc => 'De 5 a 10 locales cercanos se turnan arriba en \"¿Qué como?\" y en la búsqueda. El más barato.';

  @override
  String get adPlanTopSolo => 'Patrocinio exclusivo';

  @override
  String get adPlanTopSoloDesc => 'Solo tu local arriba en la búsqueda y en Para ti, marcado como \"Patrocinado\".';

  @override
  String get adPlanCoupon => 'Cupón de descuento';

  @override
  String get adPlanCouponDesc => 'Un cupón en la página de tu local que los clientes canjean con puntos de reseña.';

  @override
  String get adPlanInsta => 'Anuncios locales en Instagram';

  @override
  String get adPlanInstaDesc => 'Creamos y gestionamos por ti una campaña de Instagram segmentada por zona.';

  @override
  String get period => 'Periodo';

  @override
  String get contact => 'Contacto (teléfono o correo)';

  @override
  String get noteOptional => 'Nota (opcional)';

  @override
  String get submit => 'Enviar';

  @override
  String get sending => 'Enviando…';

  @override
  String get adNote => 'Los locales patrocinados se marcan como \"Patrocinado\" y nunca se mezclan con las valoraciones ni la clasificación de certificación. Te diremos el precio cuando te contactemos.';

  @override
  String get adAccepted => 'Solicitud enviada';

  @override
  String get adAcceptedBody => 'Te contactaremos en un día para fijar el precio y la fecha de inicio, y te explicaremos el pago.';

  @override
  String get adNeedNameContact => 'Introduce el nombre del local y un contacto';

  @override
  String adFailed(String error) {
    return 'No se pudo enviar: $error';
  }

  @override
  String badgeCertified(String kind) {
    return '$kind certificado';
  }

  @override
  String badgePartner(String kind) {
    return 'Marca asociada · $kind';
  }

  @override
  String badgeOk(String kind) {
    return '$kind OK';
  }

  @override
  String badgeCandidate(String kind) {
    return '$kind: candidato';
  }

  @override
  String get myLocation => 'Mi ubicación';

  @override
  String get locationDenied => 'El permiso de ubicación está desactivado y no podemos saber dónde estás. Actívalo en Ajustes.';

  @override
  String get locationOff => 'Los servicios de ubicación están desactivados. Actívalos en Ajustes.';

  @override
  String get locationFailed => 'No pudimos obtener tu ubicación. Inténtalo de nuevo en un momento.';

  @override
  String get openSettings => 'Abrir Ajustes';

  @override
  String get findNearby => 'Buscar cerca';

  @override
  String get noStoresHint => 'Mueve el mapa o usa menos filtros.';

  @override
  String get deleteMyData => 'Borrar todos mis datos';

  @override
  String get deleteMyDataBody => 'Tus valoraciones, visitas, puntos, género y franja de edad se borran de nuestro servidor y no se pueden recuperar.';

  @override
  String get deleteMyDataDone => 'Se borraron todos tus datos.';

  @override
  String get loadFailed => 'No se pudo cargar. Revisa tu conexión.';

  @override
  String get ownerSignIn => 'Acceso para dueños';

  @override
  String get ownerGate => 'Inicia sesión para registrar y gestionar tu local. El registro es gratis.';

  @override
  String get agreeTerms => 'Acepto los Términos de uso y la Política de privacidad';

  @override
  String get needAgree => 'Acepta los Términos y la Política de privacidad.';

  @override
  String get soloMainLegend => '👍 = buen plato principal para uno';

  @override
  String get noRatingsHint => 'Aún no hay valoraciones. Si ya fuiste, deja la primera.';

  @override
  String get navDefault => 'Mapas';

  @override
  String get tooMany => 'Demasiadas solicitudes. Inténtalo más tarde.';

  @override
  String get tierCertified => 'Certificado';

  @override
  String get tierPartner => 'Marca asociada';

  @override
  String get tierFranchise => 'Solo OK';

  @override
  String get tierCandidate => 'Candidato';

  @override
  String get kindHonbap => 'Comer solo';

  @override
  String get kindHonsul => 'Beber solo';

  @override
  String get kindBoth => 'Comer y beber';

  @override
  String get cuisineKorean => 'Coreana';

  @override
  String get cuisineChinese => 'China';

  @override
  String get cuisineJapanese => 'Japonesa';

  @override
  String get cuisineWestern => 'Occidental';

  @override
  String get cuisineSnack => 'Snacks coreanos';

  @override
  String get cuisineMeat => 'Carne y parrilla';

  @override
  String get cuisineChicken => 'Pollo frito';

  @override
  String get cuisineBurgerPizza => 'Hamburguesa y pizza';

  @override
  String get cuisineAsian => 'Asiática';

  @override
  String get cuisineCafe => 'Café y postres';

  @override
  String get cuisineBar => 'Bar';

  @override
  String get drinkSoju => 'Soju';

  @override
  String get drinkBeer => 'Cerveza';

  @override
  String get drinkMakgeolli => 'Makgeolli';

  @override
  String get drinkWine => 'Vino';

  @override
  String get drinkWhisky => 'Whisky';

  @override
  String get drinkSake => 'Sake';

  @override
  String get drinkCocktail => 'Cóctel';

  @override
  String get reportNoSolo => 'No apto para ir solo';

  @override
  String get reportClosed => 'Cerrado';

  @override
  String get reportMoved => 'Se mudó';

  @override
  String get reportOther => 'Otro';

  @override
  String get shareNever => 'Sin compartir mesa';

  @override
  String get shareBusyHours => 'Puede pedir compartir mesa en horas punta';

  @override
  String get shareSometimes => 'Puede pedir compartir mesa';

  @override
  String get rateTwoDown => 'No vuelvo';

  @override
  String get rateOneDown => 'Solo si tengo hambre y no hay otra opción';

  @override
  String get rateOneUp => 'Me haría cliente habitual';

  @override
  String get rateTwoUp => 'Traería a un amigo. Sitios así tienen que durar';

  @override
  String get rateTwoDownShort => 'No vuelvo';

  @override
  String get rateOneDownShort => 'Si no hay otra';

  @override
  String get rateOneUpShort => 'Habitual';

  @override
  String get rateTwoUpShort => 'Traer a un amigo';

  @override
  String get genderF => 'Mujeres';

  @override
  String get genderM => 'Hombres';

  @override
  String get age10s => 'Adolescentes';

  @override
  String get age20s => '20-29';

  @override
  String get age30s => '30-39';

  @override
  String get age40s => '40-49';

  @override
  String get age50s => '50-59';

  @override
  String get age60s => '60+';
}
