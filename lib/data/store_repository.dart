import 'dart:typed_data';

import '../models/rating.dart';
import '../models/recommendation.dart';
import '../models/store.dart';

/// 지금은 예시 데이터. Supabase 연결 때 같은 인터페이스로 구현을 바꾼다.
abstract class StoreRepository {
  /// [bounds] 가 있으면 그 범위 안 가게만(지도 화면). 순위 보정 점수 순.
  Future<List<Store>> fetchStores({Bounds? bounds});

  /// 이름으로 찾기(범위 무시, 최대 50건).
  Future<List<Store>> searchStores(String query);
  Future<Store> rate(Store store, ThumbRating thumb, {ThumbRating? previous});

  /// 이 기기가 준 평가 (가게 id → 평가).
  Future<Map<String, ThumbRating>> myRatings();

  /// 신고. 같은 사유의 누적 건수를 돌려준다.
  Future<int> report(Store store, ReportReason reason, {String? note});

  /// AI 추천(서버 규칙 점수). 3km 안, 광고 → 점수 순. [surprise] = "뭐 먹지?" 모드(상위 중 무작위 섞음).
  Future<List<Recommendation>> recommend({required double lat, required double lng, Set<Cuisine> cuisines = const {}, StoreKind? kind, bool surprise = false});

  /// 반경 안 가장 가까운 가게(방문 감지).
  Future<NearStore?> nearest(double lat, double lng, int meters);

  /// 방문 기록(GPS 자동 또는 수동). [removed] 면 해제.
  Future<void> visit(String storeId, {bool removed = false, String source = 'gps'});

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
  Future<List<Store>> searchStores(String query) async =>
      _stores.values.where((s) => s.name.contains(query) || s.category.contains(query)).toList();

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
  Future<int> requestAd({String? storeId, required String storeName, required String plan, required int months, required String contact, required String note}) async => 1;

  @override
  Future<List<Recommendation>> recommend({required double lat, required double lng, Set<Cuisine> cuisines = const {}, StoreKind? kind, bool surprise = false}) async {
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
