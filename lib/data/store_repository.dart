import '../models/dish.dart';
import 'dart:typed_data';

import '../models/owner.dart';
import '../models/rating.dart';
import '../models/recommendation.dart';
import '../models/store.dart';

/// 지금은 예시 데이터. Supabase 연결 때 같은 인터페이스로 구현을 바꾼다.
abstract class StoreRepository {
  /// [bounds] 가 있으면 그 범위 안 가게만(지도 화면). 순위 보정 점수 순.
  Future<List<Store>> fetchStores({Bounds? bounds});

  /// 가게 이름·분류·메뉴·업종으로 찾기. [near] 가 있으면 그 주변을 우선. 스폰서 먼저.
  Future<List<Store>> searchStores(String query, {Bounds? near});

  /// 지역·주소·역 이름 → 좌표 후보.
  Future<List<GeoPlace>> geoSearch(String query);

  /// 화면 언어(서버 문구용). 기본 ko.
  set lang(String v);

  /// 음식 이름·설명을 받을 언어(화면 언어 코드, 예: ja, zh_Hant).
  set dishLang(String v);

  /// 가게 이름·업종에서 찾은 대표 음식(3개까지).
  Future<List<Dish>> storeDishes(String storeId);

  // ---- 사장님 계정·결제 ----
  Future<(String token, Owner owner)> signup({required String email, required String password, String? name, String? phone});
  Future<(String token, Owner owner)> login({required String email, required String password});

  /// 서버에 키가 들어 있어 쓸 수 있는 로그인 회사(apple·google·kakao·naver).
  Future<List<String>> authProviders();

  /// 웹 로그인(구글·카카오·네이버)을 시작하는 주소. challenge = 앱이 만든 비밀 값의 SHA-256.
  String oauthStartUrl(String provider, String challenge);

  /// 웹 로그인 마무리: 돌아온 한 번용 값 + 비밀 값.
  Future<(String token, Owner owner)> oauthFinish({required String code, required String verifier});

  /// 앱 안에서 받은 ID 토큰으로 로그인(아이폰의 애플 로그인).
  Future<(String token, Owner owner)> socialLogin({required String provider, required String idToken, String? name});
  Future<void> logout();
  Future<void> deleteAccount();

  /// 손님 기록(평가·방문·포인트·성별/나이대)을 서버에서 모두 지운다.
  Future<void> deleteMyData();
  Future<OwnerDashboard> ownerDashboard();

  /// QR 스티커를 내 가게에 연결. label = 'door' 또는 테이블 번호.
  Future<void> linkQr({required String code, required String storeId, required String label});

  /// 스티커 없이 내 가게 QR 번호를 새로 만든다. 번호(6자)를 돌려준다.
  Future<String> createQr({required String storeId, required String label});

  /// 내 가게 메뉴(상품)와 [lang] 언어로 번역된 모습.
  Future<OwnerMenuSheet> ownerMenus(String storeId, {required String lang});

  /// 가게 메뉴를 이 목록으로 바꾸고 번역 결과를 돌려준다.
  Future<OwnerMenuSheet> saveOwnerMenus(String storeId, List<OwnerMenu> items, {required String lang});

  /// 제휴 요청(상품·결제 없음, 서류는 사업자등록증 사진 하나). 요청 번호를 돌려준다. 운영자가 직접 승인한다.
  Future<String> requestPartner({Uint8List? bizDoc, required String storeName, required String phone, required String contactName, required String kind, required String note});

  /// 요청 뒤에 사업자등록증·메뉴판 사진을 붙인다.
  Future<void> attachPartner(String no, {Uint8List? bizDoc, List<Uint8List> menus = const []});
  Future<List<Product>> products();
  Future<Order> createOrder({required String productId, String? storeId, int months = 1});
  Future<Order> order(String id);
  Future<Store> rate(Store store, ThumbRating thumb, {ThumbRating? previous});

  /// 이 기기가 준 평가 (가게 id → 평가).
  Future<Map<String, ThumbRating>> myRatings();

  /// 신고. 같은 사유의 누적 건수를 돌려준다.
  Future<int> report(Store store, ReportReason reason, {String? note});

  /// AI 추천(서버 규칙 점수). 3km 안, 광고 → 점수 순. [surprise] = "뭐 먹지?" 모드(상위 중 무작위 섞음).
  Future<List<Recommendation>> recommend({required double lat, required double lng, Set<Cuisine> cuisines = const {}, StoreKind? kind, bool surprise = false, bool traveler = false});

  /// 반경 안 가장 가까운 가게(방문 감지).
  Future<NearStore?> nearest(double lat, double lng, int meters);

  /// 방문 기록(GPS 자동 또는 수동). [removed] 면 해제.
  Future<void> visit(String storeId, {bool removed = false, String source = 'gps'});

  /// 앱에 머문 시간(초)과 열었는지를 서버에 보낸다(사용 현황 합계용).
  Future<void> usage(int seconds, {bool opened = false});

  /// 가게 메뉴(없으면 브랜드 공용).
  Future<List<MenuItem>> menus(String storeId);

  /// 내가 간 곳.
  Future<List<Visit>> myVisits();

  /// 내 등록 요청 목록.
  Future<List<RegistrationStatus>> myRegistrations();

  /// 광고 신청.
  Future<int> requestAd({String? storeId, required String storeName, required String plan, required int months, required String contact, required String note});

  /// 성별·나이대(선택) 저장.
  Future<void> setProfile(Profile profile);

  /// 이 가게 평가의 국적별 요약(국적을 고른 사람의 평가만).
  Future<List<CountryRating>> ratingsByCountry(String storeId);

  /// 내 포인트·평가 수·방문 수·배지.
  Future<MyStatus> myStatus();

  /// id 목록으로 가게 가져오기(내 기록장).
  Future<List<Store>> fetchByIds(List<String> ids);

  /// 사장님 직접 등록: 사진을 올리고 요청을 남긴다. 승인은 맥미니 워커가 한다.
  Future<int> register({
    required String name, required String phone, required StoreKind kind,
    required Set<Cuisine> cuisines, required Set<Drink> drinks, required SharePolicy sharePolicy,
    required String shareNote, required String soloNote, required Uint8List bizDoc, required List<Uint8List> menuPhotos,
  });
}

class SampleStoreRepository implements StoreRepository {
  final _stores = <String, Store>{for (final s in sampleStores) s.id: s};

  final _mine = <String, ThumbRating>{};

  @override
  Future<List<Store>> fetchStores({Bounds? bounds}) async {
    final list = _stores.values.toList()
      ..sort((a, b) => b.ratings.rankScore.compareTo(a.ratings.rankScore));
    return list;
  }

  @override
  Future<Store> rate(Store store, ThumbRating thumb, {ThumbRating? previous}) async {
    var r = store.ratings;
    if (previous != null) r = r.remove(previous);
    final updated = store.copyWith(ratings: r.add(thumb));
    _stores[store.id] = updated;
    _mine[store.id] = thumb;
    return updated;
  }

  @override
  Future<List<Store>> searchStores(String query, {Bounds? near}) async =>
      _stores.values.where((s) => s.name.contains(query) || s.category.contains(query)).toList();

  @override
  Future<List<GeoPlace>> geoSearch(String query) async =>
      query.contains('시청') ? const [GeoPlace(kind: 'station', name: '시청역', sub: '지하철역 · 1호선', lat: 37.5657, lng: 126.9769, zoom: 15)] : [];

  @override
  set lang(String v) {}

  @override
  set dishLang(String v) {}

  @override
  Future<List<Dish>> storeDishes(String storeId) async => const [];

  static const _owner = Owner(id: 'sample', email: 'sample@example.com', name: '예시 사장님');

  @override
  Future<(String, Owner)> signup({required String email, required String password, String? name, String? phone}) async => ('sample-token', _owner);

  @override
  Future<(String, Owner)> login({required String email, required String password}) async => ('sample-token', _owner);

  @override
  Future<List<String>> authProviders() async => const [];

  @override
  String oauthStartUrl(String provider, String challenge) => '';

  @override
  Future<(String, Owner)> oauthFinish({required String code, required String verifier}) async => ('sample-token', _owner);

  @override
  Future<(String, Owner)> socialLogin({required String provider, required String idToken, String? name}) async => ('sample-token', _owner);

  @override
  Future<void> logout() async {}

  @override
  Future<void> deleteAccount() async {}

  @override
  Future<void> deleteMyData() async => _mine.clear();

  @override
  Future<OwnerDashboard> ownerDashboard() async =>
      OwnerDashboard(owner: _owner, stores: [_stores['s1']!], registrations: const [], orders: const []);

  @override
  Future<void> linkQr({required String code, required String storeId, required String label}) async {}

  @override
  Future<String> createQr({required String storeId, required String label}) async => 'ABCDEF';

  @override
  Future<OwnerMenuSheet> ownerMenus(String storeId, {required String lang}) async => const OwnerMenuSheet(items: [], codes: []);

  @override
  Future<OwnerMenuSheet> saveOwnerMenus(String storeId, List<OwnerMenu> items, {required String lang}) async => OwnerMenuSheet(items: items, codes: const []);

  @override
  Future<String> requestPartner({Uint8List? bizDoc, required String storeName, required String phone, required String contactName, required String kind, required String note}) async =>
      'HB-000000-0000';

  @override
  Future<void> attachPartner(String no, {Uint8List? bizDoc, List<Uint8List> menus = const []}) async {}

  @override
  Future<List<Product>> products() async => const [
        Product(id: 'top_local', kind: 'ad', name: '동네 공동 상위 노출', nameEn: 'Neighborhood sponsored slot', description: '', descriptionEn: '', price: 30000, perMonth: true),
      ];

  @override
  Future<Order> createOrder({required String productId, String? storeId, int months = 1}) async =>
      Order(id: 'o1', productId: productId, productName: '예시', productNameEn: 'Sample', amount: 30000 * months, months: months, status: 'pending', createdAt: '');

  @override
  Future<Order> order(String id) async =>
      Order(id: id, productId: 'top_local', productName: '예시', productNameEn: 'Sample', amount: 30000, months: 1, status: 'paid', createdAt: '');

  @override
  Future<Map<String, ThumbRating>> myRatings() async => Map.of(_mine);

  @override
  Future<int> report(Store store, ReportReason reason, {String? note}) async => 1;

  @override
  Future<List<MenuItem>> menus(String storeId) async => const [MenuItem(name: '예시 대표 메뉴', price: 9000, isSoloMain: true, isSide: false, source: 'estimate')];

  @override
  Future<List<Visit>> myVisits() async => [];

  @override
  Future<List<RegistrationStatus>> myRegistrations() async => [];

  @override
  Future<NearStore?> nearest(double lat, double lng, int meters) async => null;

  @override
  Future<void> visit(String storeId, {bool removed = false, String source = 'gps'}) async {}

  @override
  Future<void> usage(int seconds, {bool opened = false}) async {}

  @override
  Future<int> requestAd({String? storeId, required String storeName, required String plan, required int months, required String contact, required String note}) async => 1;

  @override
  Future<List<Recommendation>> recommend({required double lat, required double lng, Set<Cuisine> cuisines = const {}, StoreKind? kind, bool surprise = false, bool traveler = false}) async {
    final list = await fetchStores();
    return [
      for (final s in list)
        if (cuisines.isEmpty || s.cuisines.any(cuisines.contains))
          if (kind == null || s.kind == kind || s.kind == StoreKind.both)
            Recommendation(store: s, score: s.ratings.rankScore, reasons: const ['예시 데이터'], km: 0.3, soloPrice: 9000),
    ];
  }

  @override
  Future<void> setProfile(Profile profile) async {}

  @override
  Future<List<CountryRating>> ratingsByCountry(String storeId) async => const [];

  @override
  Future<MyStatus> myStatus() async =>
      MyStatus(points: _mine.length * 100, ratings: _mine.length, visits: 0, badge: _mine.length >= 5 ? '혼밥 입문' : null);

  @override
  Future<List<Store>> fetchByIds(List<String> ids) async => [for (final id in ids) if (_stores[id] != null) _stores[id]!];

  @override
  Future<int> register({
    required String name, required String phone, required StoreKind kind,
    required Set<Cuisine> cuisines, required Set<Drink> drinks, required SharePolicy sharePolicy,
    required String shareNote, required String soloNote, required Uint8List bizDoc, required List<Uint8List> menuPhotos,
  }) async => 1;
}

/// 화면 확인용 가상 가게(실제 업체 아님).
const sampleStores = [
  Store(
    id: 's1',
    name: '한그릇 국밥',
    category: '국밥',
    address: '서울 중구 세종대로 110 인근',
    lat: 37.5672,
    lng: 126.9775,
    tier: StoreTier.certified,
    kind: StoreKind.both,
    cuisines: {Cuisine.korean},
    drinks: {Drink.soju, Drink.makgeolli},
    sharePolicy: SharePolicy.busyHours,
    shareNote: '평일 12:00~13:00 4인석은 합석을 부탁드릴 수 있어요',
    soloNote: '1인 주문 시 반찬 4가지 → 3가지',
    ratings: RatingSummary({ThumbRating.twoUp: 23, ThumbRating.oneUp: 11, ThumbRating.oneDown: 3, ThumbRating.twoDown: 1}),
  ),
  Store(
    id: 's2',
    name: '혼자서도 이자카야',
    category: '이자카야',
    address: '서울 중구 무교로 인근',
    lat: 37.5684,
    lng: 126.9800,
    tier: StoreTier.certified,
    kind: StoreKind.honsul,
    cuisines: {Cuisine.japanese, Cuisine.bar},
    drinks: {Drink.sake, Drink.beer, Drink.soju},
    sharePolicy: SharePolicy.never,
    ratings: RatingSummary({ThumbRating.twoUp: 9, ThumbRating.oneUp: 6, ThumbRating.oneDown: 1}),
  ),
  Store(
    id: 's3',
    name: '오늘의 백반',
    category: '백반',
    address: '서울 중구 을지로 인근',
    lat: 37.5660,
    lng: 126.9822,
    tier: StoreTier.certified,
    kind: StoreKind.honbap,
    cuisines: {Cuisine.korean},
    sharePolicy: SharePolicy.sometimes,
    shareNote: '좌석이 적어 합석을 부탁드릴 수 있어요',
    soloNote: '1인분은 생선구이 반 마리',
    ratings: RatingSummary({ThumbRating.twoUp: 1}),
  ),
  Store(
    id: 's4',
    name: '1인 화로 고깃집',
    category: '고기',
    address: '서울 중구 남대문로 인근',
    lat: 37.5648,
    lng: 126.9768,
    tier: StoreTier.brandPartner,
    kind: StoreKind.both,
    cuisines: {Cuisine.meat, Cuisine.korean},
    drinks: {Drink.soju, Drink.beer},
    sharePolicy: SharePolicy.never,
    soloNote: '1인분 주문 가능(200g)',
    ratings: RatingSummary({ThumbRating.twoUp: 14, ThumbRating.oneUp: 18, ThumbRating.oneDown: 6, ThumbRating.twoDown: 2}),
  ),
  Store(
    id: 's5',
    name: '버거 프랜차이즈 시청점',
    category: '패스트푸드',
    address: '서울 중구 태평로 인근',
    lat: 37.5658,
    lng: 126.9790,
    tier: StoreTier.franchise,
    kind: StoreKind.honbap,
    cuisines: {Cuisine.burgerPizza},
    sharePolicy: SharePolicy.never,
  ),
  Store(
    id: 's6',
    name: '짬뽕 한 그릇',
    category: '중화요리',
    address: '서울 중구 명동길 인근',
    lat: 37.5636,
    lng: 126.9838,
    tier: StoreTier.certified,
    kind: StoreKind.honbap,
    cuisines: {Cuisine.chinese},
    sharePolicy: SharePolicy.never,
    ratings: RatingSummary({ThumbRating.oneUp: 4, ThumbRating.twoUp: 2}),
  ),
];
