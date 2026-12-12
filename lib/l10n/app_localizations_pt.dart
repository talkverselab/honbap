// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appTitle => 'Honbap: Table for One';

  @override
  String get appShortName => 'Honbap';

  @override
  String get tabFind => 'Buscar';

  @override
  String get tabRecommend => 'Para você';

  @override
  String get tabMy => 'Meu diário';

  @override
  String get tabOwner => 'Donos';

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
  String get confirm => 'OK';

  @override
  String get close => 'Fechar';

  @override
  String get retry => 'Tentar de novo';

  @override
  String get onboardTitle => 'Só lugares onde é tranquilo ir sozinho';

  @override
  String get onboardSub => 'Os locais certificados prometem estas três coisas. Os demais são candidatos que parecem bons para ir sozinho.';

  @override
  String get principleSeatTitle => 'Qualquer mesa';

  @override
  String get principleSeatBody => 'Quem vai sozinho pode sentar numa mesa de 2 ou 4 se estiver livre. Locais que podem pedir para dividir a mesa avisam antes.';

  @override
  String get principleMealTitle => 'Uma porção caprichada';

  @override
  String get principleMealBody => 'Aceitam pedido de uma porção. Locais que servem menos acompanhamentos avisam antes.';

  @override
  String get principleRespectTitle => 'Sem pressão';

  @override
  String get principleRespectBody => 'Ninguém te apressa nem pede para trocar de lugar.';

  @override
  String get onboardLocation => 'Permita a localização para ver sugestões por perto. Com o app aberto, ficar mais de 10 minutos perto de um local registra como \"visitado\". Você pode apagar qualquer visita em Meu diário.';

  @override
  String get start => 'Começar';

  @override
  String get roleTitle => 'Como você vai usar o app?';

  @override
  String get roleCustomer => 'Sou cliente';

  @override
  String get roleCustomerBody => 'Sem cadastro. Avaliações e visitas ficam no nosso servidor com um ID anônimo do aparelho, e você pode apagar tudo em Meu diário.';

  @override
  String get roleOwner => 'Entrar como dono';

  @override
  String get roleOwnerBody => 'Cadastre seu local com o comprovante de registro empresarial e compre espaços patrocinados.';

  @override
  String get ownerLoginTitle => 'Login de donos';

  @override
  String get ownerSignupTitle => 'Cadastro de donos';

  @override
  String get email => 'E-mail';

  @override
  String get password => 'Senha';

  @override
  String get passwordHint => 'Mín. 8 caracteres';

  @override
  String get ownerName => 'Nome ou nome do local';

  @override
  String get phone => 'Telefone';

  @override
  String get signIn => 'Entrar';

  @override
  String get signUp => 'Cadastrar';

  @override
  String get switchToSignup => 'Não tenho conta · Cadastrar';

  @override
  String get switchToLogin => 'Já tenho conta · Entrar';

  @override
  String get loginFailed => 'E-mail ou senha incorretos';

  @override
  String get emailExists => 'Este e-mail já está cadastrado';

  @override
  String authFailed(String error) {
    return 'Não foi possível entrar: $error';
  }

  @override
  String get ownerTerms => 'Ao se cadastrar, você concorda com a consulta dos dados da empresa na Receita Federal da Coreia.';

  @override
  String get ownerHomeTitle => 'Donos';

  @override
  String get howItWorks => 'Cadastre seu local (grátis) → o comprovante é verificado automaticamente → após aprovado, aparece no mapa como local \"certificado para comer sozinho\".';

  @override
  String get myStores => 'Meus locais';

  @override
  String get noStores => 'Nenhum local ainda. Envie uma foto do comprovante de registro empresarial e ele entra no mapa em minutos.';

  @override
  String get registerStore => 'Cadastrar local';

  @override
  String get free => 'Grátis';

  @override
  String get sponsorBuy => 'Comprar patrocínio';

  @override
  String sponsoredUntil(String date) {
    return 'Patrocinado até $date';
  }

  @override
  String get notSponsored => 'Sem patrocínio';

  @override
  String get registrationsHeader => 'Pedidos de cadastro';

  @override
  String get ordersHeader => 'Pagamentos';

  @override
  String get orderPaid => 'Pago';

  @override
  String get orderPending => 'Pendente';

  @override
  String get orderFailed => 'Falhou';

  @override
  String get deleteAccount => 'Excluir conta';

  @override
  String get deleteAccountBody => 'Seu e-mail, senha, nome, telefone, pedidos de cadastro (incluindo fotos do comprovante e do cardápio) e pedidos de anúncio são apagados na hora e não podem ser recuperados. Locais aprovados continuam no mapa, mas deixam de estar ligados a esta conta. O histórico de pagamentos é mantido pelo prazo exigido por lei.';

  @override
  String get deleteAccountDone => 'Sua conta foi excluída.';

  @override
  String get deleteAccountFailed => 'Não foi possível excluir a conta. Tente de novo daqui a pouco.';

  @override
  String get privacyPolicy => 'Privacidade';

  @override
  String get termsOfUse => 'Termos';

  @override
  String get support => 'Suporte';

  @override
  String get signOut => 'Sair';

  @override
  String get adInquiry => 'Consulta sobre cupons e anúncios no Instagram';

  @override
  String loggedInAs(String email) {
    return 'Conectado como $email';
  }

  @override
  String get payTitle => 'Espaço patrocinado';

  @override
  String get chooseStore => 'Qual local?';

  @override
  String get chooseProduct => 'Produto';

  @override
  String get duration => 'Duração';

  @override
  String monthsN(int n) {
    return '$n meses';
  }

  @override
  String perMonth(String price) {
    return '$price/mês';
  }

  @override
  String total(String amount) {
    return 'Total $amount';
  }

  @override
  String get payNow => 'Pagar';

  @override
  String get payOpening => 'A página de pagamento abriu no navegador. Volte aqui quando terminar.';

  @override
  String get payWaiting => 'Confirmando pagamento…';

  @override
  String get payDone => 'Pagamento concluído. Seu patrocínio já está no ar.';

  @override
  String payFailed(String reason) {
    return 'Falha no pagamento: $reason';
  }

  @override
  String get payNeedStore => 'Primeiro cadastre um local e aguarde a aprovação.';

  @override
  String get payTestNote => 'Modo de pagamento de teste: nada é cobrado.';

  @override
  String get priceOnRequest => 'Sob consulta';

  @override
  String get sponsorExplain => 'Locais patrocinados aparecem primeiro na busca e em Para você, sempre marcados como \"Patrocinado\". Nunca se misturam com as avaliações dos clientes.';

  @override
  String get searchHint => 'Local, prato, região ou estação';

  @override
  String get placesHeader => 'Lugares';

  @override
  String get storesHeader => 'Locais';

  @override
  String get noStoresYet => 'Ainda não há locais que combinem';

  @override
  String searchNothing(String q) {
    return 'Nenhum resultado para \"$q\"';
  }

  @override
  String get filterHonbap => 'Comer só';

  @override
  String get filterHonsul => 'Beber só';

  @override
  String get reset => 'Limpar';

  @override
  String get registerMyStore => 'Cadastrar meu local';

  @override
  String get sponsored => 'Patrocinado';

  @override
  String get visitedBefore => 'Já fui';

  @override
  String menuMatch(String menu) {
    return 'Cardápio: $menu';
  }

  @override
  String get mapNeedsKey => 'Adicione o Client ID do Naver Map para ver o mapa aqui.\n(--dart-define-from-file=config/dart_defines.json)';

  @override
  String get promise => 'Promessa para quem vai só';

  @override
  String get soloMenu => 'Prato individual';

  @override
  String get approx => 'aprox. ';

  @override
  String get estimateNote => 'Preços com \"aprox.\" são estimativas ainda não confirmadas pelo local. O preço real pode ser diferente.';

  @override
  String get ourRatings => 'Avaliações dos clientes';

  @override
  String get naverReviews => 'Avaliações no Naver';

  @override
  String get directions => 'Como chegar';

  @override
  String get didYouVisit => 'Já foi lá?';

  @override
  String get myRating => 'Minha avaliação (toque para mudar)';

  @override
  String get markVisited => 'Marcar como visitado';

  @override
  String get markedVisited => 'Visitado (toque para remover)';

  @override
  String get visitedSaved => 'Salvo como visitado';

  @override
  String get visitedRemoved => 'Visita removida';

  @override
  String get reportButton => 'Não aceita quem vai só ou fechou';

  @override
  String get reportWhat => 'Qual foi o problema?';

  @override
  String reportDone(String reason, int n) {
    return 'Denúncia recebida ($reason, $n até agora). Vamos verificar e atualizar.';
  }

  @override
  String get preCertCandidate => 'Ainda não certificado. Aparece como candidato porque as pessoas o buscam com \"comer sozinho\". Se não for o caso, avise abaixo.';

  @override
  String get preCertFranchise => 'Ainda não certificado, mas aqui é comum ver clientes sozinhos.';

  @override
  String get seat => 'Mesa';

  @override
  String get seatPromise => 'Sente onde quiser';

  @override
  String get meal => 'Refeição';

  @override
  String get mealPromise => 'Uma porção caprichada';

  @override
  String get sameForSolo => 'Pedido individual vem igual';

  @override
  String get service => 'Atendimento';

  @override
  String get servicePromise => 'Sem pressão';

  @override
  String get headsUp => 'Aviso: {note}';

  @override
  String get noRatingsYet => 'Sem avaliações';

  @override
  String ratingLine(String avg, int n) {
    return '$avg · $n avaliações';
  }

  @override
  String howWasIt(String name) {
    return 'O que achou de $name?';
  }

  @override
  String get tapOnce => 'Só um toque. A primeira avaliação vale 100p.';

  @override
  String get later => 'Depois';

  @override
  String get recTitle => 'Onde você vai comer sozinho hoje?';

  @override
  String get recSub => 'Num raio de 3 km, consideramos sua faixa de preço habitual, a distância, as avaliações e os lugares onde você já foi.';

  @override
  String get surpriseButton => 'Me surpreenda';

  @override
  String get byScore => 'Por nota';

  @override
  String get all => 'Tudo';

  @override
  String recError(String error) {
    return 'Não foi possível carregar as sugestões: $error';
  }

  @override
  String get recEmpty => 'Ainda não há locais cadastrados por perto';

  @override
  String get profileTitle => 'Veja aonde vão pessoas como você (opcional)';

  @override
  String get similarTooltip => 'Sugestões de pessoas como você';

  @override
  String soloMenuPrice(String price) {
    return 'prato individual aprox. $price';
  }

  @override
  String get myTitle => 'Meu diário de refeições a sós';

  @override
  String get points => 'Pontos';

  @override
  String get ratings => 'Avaliações';

  @override
  String get visits => 'Visitados';

  @override
  String get badge => 'Selo';

  @override
  String get notYet => 'nenhum';

  @override
  String get pointsNote => '100p pela primeira avaliação de cada local, e selos e bônus ao chegar a 5 · 20 · 50 avaliações.';

  @override
  String get favorites => 'Meus lugares de sempre (👍 ou mais)';

  @override
  String get favoritesEmpty => 'Nada ainda. Dê 👍 a um local que você visitou e ele aparece aqui.';

  @override
  String get notAgain => 'Não volto';

  @override
  String get visitsHeader => 'Visitados (auto por GPS)';

  @override
  String get visitsNote => 'Registrado com o app aberto, usando o local mais próximo. Lugar errado? Toque em ✕ e ele também é apagado do servidor.';

  @override
  String get auto => 'auto';

  @override
  String get manual => 'manual';

  @override
  String get areYouOwner => 'Você é dono de um local?';

  @override
  String get ownerArea => 'Página do dono';

  @override
  String get adRequest => 'Pedir anúncios';

  @override
  String get registerTitle => 'Cadastrar meu local';

  @override
  String get myRegistrations => 'Meus pedidos';

  @override
  String get promise3 => 'As três promessas para quem vai só';

  @override
  String get promise3Body => '① Clientes sozinhos bem-vindos em qualquer mesa ② Porção individual caprichada (avise antes o que muda) ③ Sem pressão';

  @override
  String get storeName => 'Nome do local';

  @override
  String get phoneOptional => 'Telefone (opcional)';

  @override
  String get kind => 'Tipo';

  @override
  String get cuisinesMulti => 'Culinária (escolha várias)';

  @override
  String get drinksMulti => 'Bebidas (escolha várias)';

  @override
  String get seatQuestion => 'Mesas: você pode pedir a clientes sozinhos que dividam a mesa quando estiver cheio?';

  @override
  String get shareNoteHint => 'Quando e quais mesas (ex.: almoço em dia útil, mesas de 4)';

  @override
  String get soloNoteHint => 'O que muda num pedido individual (ex.: 4 acompanhamentos → 3). Deixe em branco se nada mudar';

  @override
  String get bizDocRequired => 'Foto do comprovante de registro empresarial (obrigatória)';

  @override
  String get bizDocNote => 'A foto é enviada ao nosso servidor, que lê automaticamente o número de registro, o nome da empresa e o responsável e confere com a Receita Federal da Coreia antes de aprovar. Ela fica guardada de forma privada, é usada só para essa verificação e é apagada se você excluir a conta.';

  @override
  String get bizDocUpload => 'Enviar comprovante';

  @override
  String get menuPhotosOptional => 'Fotos do cardápio (opcional, várias)';

  @override
  String get menuPhotosNote => 'Lemos os pratos e preços para o \"prato individual\" e as sugestões.';

  @override
  String get submitRegister => 'Enviar';

  @override
  String get registering => 'Enviando…';

  @override
  String get registerFree => 'O cadastro é grátis. Quando o local juntar um certo número de avaliações, podemos cobrar uma taxa, e avisaremos antes.';

  @override
  String get needNameAndDoc => 'O nome do local e a foto do comprovante são obrigatórios';

  @override
  String get accepted => 'Recebido';

  @override
  String get acceptedBody => 'Verificamos o comprovante e o local costuma entrar no ar em minutos. Veja o resultado abaixo em \"Meus pedidos\".';

  @override
  String registerFailed(String error) {
    return 'Não foi possível enviar: $error';
  }

  @override
  String get takePhoto => 'Tirar foto';

  @override
  String get fromGallery => 'Escolher da galeria';

  @override
  String get regApproved => 'Aprovado · no mapa';

  @override
  String regRejected(String reason) {
    return 'Recusado · $reason';
  }

  @override
  String get regError => 'Verificando (nova tentativa após erro)';

  @override
  String get regPending => 'Verificando · costuma levar minutos';

  @override
  String get adTitle => 'Pedir anúncios';

  @override
  String get adWhich => 'Qual anúncio você quer?';

  @override
  String get adPlanTopLocal => 'Patrocínio de bairro';

  @override
  String get adPlanTopLocalDesc => 'De 5 a 10 locais do bairro se revezam no topo de \"O que eu como?\" e da busca. O mais barato.';

  @override
  String get adPlanTopSolo => 'Patrocínio exclusivo';

  @override
  String get adPlanTopSoloDesc => 'Só o seu local no topo da busca e de Para você, marcado como \"Patrocinado\".';

  @override
  String get adPlanCoupon => 'Cupom de desconto';

  @override
  String get adPlanCouponDesc => 'Um cupom na página do seu local que os clientes resgatam com pontos de avaliação.';

  @override
  String get adPlanInsta => 'Anúncios locais no Instagram';

  @override
  String get adPlanInstaDesc => 'Criamos e gerenciamos para você uma campanha no Instagram segmentada por região.';

  @override
  String get period => 'Período';

  @override
  String get contact => 'Contato (telefone ou e-mail)';

  @override
  String get noteOptional => 'Observação (opcional)';

  @override
  String get submit => 'Enviar';

  @override
  String get sending => 'Enviando…';

  @override
  String get adNote => 'Locais patrocinados são marcados como \"Patrocinado\" e nunca se misturam com as avaliações nem com o ranking de certificação. Informamos o preço quando entrarmos em contato.';

  @override
  String get adAccepted => 'Pedido enviado';

  @override
  String get adAcceptedBody => 'Entraremos em contato em até um dia para definir preço e data de início, e explicaremos o pagamento.';

  @override
  String get adNeedNameContact => 'Informe o nome do local e um contato';

  @override
  String adFailed(String error) {
    return 'Não foi possível enviar: $error';
  }

  @override
  String badgeCertified(String kind) {
    return '$kind certificado';
  }

  @override
  String badgePartner(String kind) {
    return 'Marca parceira · $kind';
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
  String get myLocation => 'Minha localização';

  @override
  String get locationDenied => 'A permissão de localização está desativada, então não sabemos onde você está. Permita nos Ajustes.';

  @override
  String get locationOff => 'Os serviços de localização estão desligados. Ative-os nos Ajustes.';

  @override
  String get locationFailed => 'Não conseguimos sua localização. Tente de novo daqui a pouco.';

  @override
  String get openSettings => 'Abrir Ajustes';

  @override
  String get findNearby => 'Buscar por perto';

  @override
  String get noStoresHint => 'Mova o mapa ou use menos filtros.';

  @override
  String get deleteMyData => 'Apagar todos os meus dados';

  @override
  String get deleteMyDataBody => 'Suas avaliações, visitas, pontos, gênero e faixa etária são apagados do nosso servidor e não podem ser recuperados.';

  @override
  String get deleteMyDataDone => 'Todos os seus dados foram apagados.';

  @override
  String get loadFailed => 'Não foi possível carregar. Verifique sua conexão.';

  @override
  String get ownerSignIn => 'Entrar como dono';

  @override
  String get ownerGate => 'Entre para cadastrar e gerenciar seu local. O cadastro é grátis.';

  @override
  String get agreeTerms => 'Concordo com os Termos de uso e a Política de privacidade';

  @override
  String get needAgree => 'Aceite os Termos e a Política de privacidade.';

  @override
  String get soloMainLegend => '👍 = bom prato principal para um';

  @override
  String get noRatingsHint => 'Ainda não há avaliações. Se você já foi, deixe a primeira.';

  @override
  String get navDefault => 'Mapas';

  @override
  String get tooMany => 'Muitas solicitações. Tente mais tarde.';

  @override
  String get tierCertified => 'Certificado';

  @override
  String get tierPartner => 'Marca parceira';

  @override
  String get tierFranchise => 'Solo OK';

  @override
  String get tierCandidate => 'Candidato';

  @override
  String get kindHonbap => 'Comer só';

  @override
  String get kindHonsul => 'Beber só';

  @override
  String get kindBoth => 'Comer e beber';

  @override
  String get cuisineKorean => 'Coreana';

  @override
  String get cuisineChinese => 'Chinesa';

  @override
  String get cuisineJapanese => 'Japonesa';

  @override
  String get cuisineWestern => 'Ocidental';

  @override
  String get cuisineSnack => 'Petiscos coreanos';

  @override
  String get cuisineMeat => 'Carnes e grelhados';

  @override
  String get cuisineChicken => 'Frango frito';

  @override
  String get cuisineBurgerPizza => 'Hambúrguer e pizza';

  @override
  String get cuisineAsian => 'Asiática';

  @override
  String get cuisineCafe => 'Café e sobremesas';

  @override
  String get cuisineBar => 'Bar';

  @override
  String get drinkSoju => 'Soju';

  @override
  String get drinkBeer => 'Cerveja';

  @override
  String get drinkMakgeolli => 'Makgeolli';

  @override
  String get drinkWine => 'Vinho';

  @override
  String get drinkWhisky => 'Uísque';

  @override
  String get drinkSake => 'Saquê';

  @override
  String get drinkCocktail => 'Coquetel';

  @override
  String get reportNoSolo => 'Não aceita quem vai só';

  @override
  String get reportClosed => 'Fechou';

  @override
  String get reportMoved => 'Mudou de endereço';

  @override
  String get reportOther => 'Outro';

  @override
  String get shareNever => 'Sem dividir mesa';

  @override
  String get shareBusyHours => 'Pode pedir para dividir mesa em horário de pico';

  @override
  String get shareSometimes => 'Pode pedir para dividir mesa';

  @override
  String get rateTwoDown => 'Não volto';

  @override
  String get rateOneDown => 'Só se estiver com fome e sem opção';

  @override
  String get rateOneUp => 'Viraria cliente fiel';

  @override
  String get rateTwoUp => 'Traria um amigo. Lugares assim têm que durar';

  @override
  String get rateTwoDownShort => 'Não volto';

  @override
  String get rateOneDownShort => 'Se não houver opção';

  @override
  String get rateOneUpShort => 'Cliente fiel';

  @override
  String get rateTwoUpShort => 'Trazer um amigo';

  @override
  String get genderF => 'Mulheres';

  @override
  String get genderM => 'Homens';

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
