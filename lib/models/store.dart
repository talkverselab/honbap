import 'rating.dart';

/// 지도에 뜨는 가게의 세 갈래.
enum StoreTier {
  /// 가게가 원칙 3가지를 지키겠다고 인증받음.
  certified('혼밥 인증'),

  /// 본사 마케팅팀과 협의해 브랜드 단위로 등록(백종원 브랜드 같은 프랜차이즈).
  brandPartner('제휴 브랜드'),

  /// 인증 없이도 혼밥이 당연한 전국 프랜차이즈(맥도날드·버거킹…) 와 이름에 "이자카야" 가 붙은 곳.
  /// 공공데이터로 자동 등록.
  franchise('혼밥 OK'),

  /// 네이버·카카오 "혼밥·혼술" 키워드 검색에서 온 후보. 표시 없음.
  candidate('혼밥 후보');

  const StoreTier(this.label);
  final String label;
}

/// 가게가 고르는 종류. 이용자도 이걸로 걸러 찾는다.
enum StoreKind {
  honbap('혼밥'),
  honsul('혼술'),
  both('혼술혼밥');

  const StoreKind(this.label);
  final String label;

  bool get hasHonbap => this != honsul;
  bool get hasHonsul => this != honbap;

  static StoreKind fromDb(String v) => switch (v) {
        'honsul' => honsul,
        'both' => both,
        _ => honbap,
      };
}

/// 음식 분류. 가게는 여러 개를 고를 수 있고, 이용자도 여러 개를 골라 찾는다.
enum Cuisine {
  korean('한식'),
  chinese('중식'),
  japanese('일식'),
  western('양식'),
  snack('분식'),
  meat('고기·구이'),
  chicken('치킨'),
  burgerPizza('버거·피자'),
  asian('아시안'),
  cafe('카페·디저트'),
  bar('술집');

  const Cuisine(this.label);
  final String label;

  /// DB 의 text[] 값(snake_case).
  String get db => switch (this) {
        Cuisine.burgerPizza => 'burger_pizza',
        _ => name,
      };

  static Cuisine? fromDb(String v) {
    for (final c in Cuisine.values) {
      if (c.db == v) return c;
    }
    return null;
  }
}

/// 술 분류. 혼술 가게가 여러 개 고르고, 이용자도 여러 개 골라 찾는다.
enum Drink {
  soju('소주'),
  beer('맥주'),
  makgeolli('막걸리'),
  wine('와인'),
  whisky('양주'),
  sake('사케'),
  cocktail('칵테일');

  const Drink(this.label);
  final String label;

  static Drink? fromDb(String v) {
    for (final d in Drink.values) {
      if (d.name == v) return d;
    }
    return null;
  }
}

/// 이용자 신고 사유.
enum ReportReason {
  noSolo('혼술혼밥 안 됨'),
  closed('없어진 가게'),
  moved('옮긴 가게'),
  other('기타');

  const ReportReason(this.label);
  final String label;

  /// DB 값.
  String get db => this == noSolo ? 'no_solo' : name;
}

/// 지도 화면 범위(위도·경도).
class Bounds {
  const Bounds({required this.south, required this.north, required this.west, required this.east});
  final double south, north, west, east;
}

/// 원칙 1: 붐빌 때 합석을 부탁할 수 있는지 미리 알린다.
enum SharePolicy {
  never('합석 요청 없음'),
  busyHours('붐비는 시간에만 합석 요청'),
  sometimes('합석 요청 있을 수 있음');

  const SharePolicy(this.label);
  final String label;
}

class Store {
  const Store({
    required this.id,
    required this.name,
    required this.category,
    required this.address,
    required this.lat,
    required this.lng,
    required this.tier,
    required this.kind,
    this.cuisines = const {},
    this.drinks = const {},
    required this.sharePolicy,
    this.shareNote,
    this.soloNote,
    this.naverPlaceId,
    this.ratings = const RatingSummary({}),
    this.isAd = false,
    this.sourceUrl,
    this.menuPhotos = const [],
  });

  final String id;
  final String name;

  /// 가게가 적는 한 줄 분류(예: 국밥). 걸러 찾기는 [cuisines] 로 한다.
  final String category;
  final String address;
  final double lat;
  final double lng;
  final StoreTier tier;
  final StoreKind kind;
  final Set<Cuisine> cuisines;
  final Set<Drink> drinks;
  final SharePolicy sharePolicy;
  final String? shareNote;

  /// 원칙 2: 1인 주문 때 달라지는 점(예: "반찬 3가지로 줄어듦"). 없으면 null.
  final String? soloNote;

  /// 네이버 플레이스 ID. 리뷰는 API 가 없어 이 ID 로 네이버 지도로 넘긴다.
  final String? naverPlaceId;
  final RatingSummary ratings;

  /// 광고 기간 중(상위 노출). 결과에 "광고" 표시.
  final bool isAd;

  /// 수집 출처 링크(네이버 플레이스 등). 있으면 "네이버 리뷰 보기" 가 이걸 연다.
  final String? sourceUrl;

  /// 메뉴판 사진 URL(인증 가게).
  final List<String> menuPhotos;

  Store copyWith({RatingSummary? ratings}) => Store(
        id: id,
        name: name,
        category: category,
        address: address,
        lat: lat,
        lng: lng,
        tier: tier,
        kind: kind,
        cuisines: cuisines,
        drinks: drinks,
        sharePolicy: sharePolicy,
        shareNote: shareNote,
        soloNote: soloNote,
        naverPlaceId: naverPlaceId,
        ratings: ratings ?? this.ratings,
        isAd: isAd,
        sourceUrl: sourceUrl,
        menuPhotos: menuPhotos,
      );
}

/// 방문 감지용 근처 가게.
class NearStore {
  const NearStore({required this.id, required this.name, required this.meters});
  final String id;
  final String name;
  final int meters;
}

/// 메뉴 한 줄(가게 메뉴 또는 브랜드 공용 메뉴).
class MenuItem {
  const MenuItem({required this.name, required this.price, required this.isSoloMain, required this.isSide, required this.source});
  final String name;
  final int price;
  final bool isSoloMain;
  final bool isSide;
  final String source; // owner | claude | estimate | sdsc
  bool get isEstimate => source == 'estimate';
}

/// 간 곳 한 줄.
class Visit {
  const Visit({required this.storeId, required this.date, required this.source});
  final String storeId;
  final DateTime date;
  final String source;
}
