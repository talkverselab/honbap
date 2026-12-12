import 'package:flutter/widgets.dart';

import '../l10n/l10n.dart';
import 'rating.dart';

/// 지도에 뜨는 가게의 세 갈래.
enum StoreTier {
  /// 가게가 원칙 3가지를 지키겠다고 인증받음.
  certified('혼밥 인증', 'Certified'),

  /// 본사 마케팅팀과 협의해 브랜드 단위로 등록(백종원 브랜드 같은 프랜차이즈).
  brandPartner('제휴 브랜드', 'Partner brand'),

  /// 인증 없이도 혼밥이 당연한 전국 프랜차이즈(맥도날드·버거킹…) 와 이름에 "이자카야" 가 붙은 곳.
  /// 공공데이터로 자동 등록.
  franchise('혼밥 OK', 'Solo OK'),

  /// 네이버·카카오 "혼밥·혼술" 키워드 검색에서 온 후보. 표시 없음.
  candidate('혼밥 후보', 'Candidate');

  const StoreTier(this.label, this.labelEn);
  final String label;
  final String labelEn;
  String lbl(BuildContext c) {
    final l = c.l10n;
    return switch (this) {
      StoreTier.certified => l.tierCertified,
      StoreTier.brandPartner => l.tierPartner,
      StoreTier.franchise => l.tierFranchise,
      StoreTier.candidate => l.tierCandidate,
    };
  }
}

/// 가게가 고르는 종류. 이용자도 이걸로 걸러 찾는다.
enum StoreKind {
  honbap('혼밥', 'Solo meal'),
  honsul('혼술', 'Solo drink'),
  both('혼술혼밥', 'Meal & drink');

  const StoreKind(this.label, this.labelEn);
  final String label;
  final String labelEn;
  String lbl(BuildContext c) {
    final l = c.l10n;
    return switch (this) {
      StoreKind.honbap => l.kindHonbap,
      StoreKind.honsul => l.kindHonsul,
      StoreKind.both => l.kindBoth,
    };
  }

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
  korean('한식', 'Korean'),
  chinese('중식', 'Chinese'),
  japanese('일식', 'Japanese'),
  western('양식', 'Western'),
  snack('분식', 'Snacks'),
  meat('고기·구이', 'BBQ & grill'),
  chicken('치킨', 'Chicken'),
  burgerPizza('버거·피자', 'Burger & pizza'),
  asian('아시안', 'Asian'),
  cafe('카페·디저트', 'Cafe & dessert'),
  bar('술집', 'Bar');

  const Cuisine(this.label, this.labelEn);
  final String label;
  final String labelEn;
  String lbl(BuildContext c) {
    final l = c.l10n;
    return switch (this) {
      Cuisine.korean => l.cuisineKorean,
      Cuisine.chinese => l.cuisineChinese,
      Cuisine.japanese => l.cuisineJapanese,
      Cuisine.western => l.cuisineWestern,
      Cuisine.snack => l.cuisineSnack,
      Cuisine.meat => l.cuisineMeat,
      Cuisine.chicken => l.cuisineChicken,
      Cuisine.burgerPizza => l.cuisineBurgerPizza,
      Cuisine.asian => l.cuisineAsian,
      Cuisine.cafe => l.cuisineCafe,
      Cuisine.bar => l.cuisineBar,
    };
  }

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
  soju('소주', 'Soju'),
  beer('맥주', 'Beer'),
  makgeolli('막걸리', 'Makgeolli'),
  wine('와인', 'Wine'),
  whisky('양주', 'Whisky'),
  sake('사케', 'Sake'),
  cocktail('칵테일', 'Cocktail');

  const Drink(this.label, this.labelEn);
  final String label;
  final String labelEn;
  String lbl(BuildContext c) {
    final l = c.l10n;
    return switch (this) {
      Drink.soju => l.drinkSoju,
      Drink.beer => l.drinkBeer,
      Drink.makgeolli => l.drinkMakgeolli,
      Drink.wine => l.drinkWine,
      Drink.whisky => l.drinkWhisky,
      Drink.sake => l.drinkSake,
      Drink.cocktail => l.drinkCocktail,
    };
  }

  static Drink? fromDb(String v) {
    for (final d in Drink.values) {
      if (d.name == v) return d;
    }
    return null;
  }
}

/// 이용자 신고 사유.
enum ReportReason {
  noSolo('혼술혼밥 안 됨', 'Not solo-friendly'),
  closed('없어진 가게', 'Closed down'),
  moved('옮긴 가게', 'Moved'),
  other('기타', 'Other');

  const ReportReason(this.label, this.labelEn);
  final String label;
  final String labelEn;
  String lbl(BuildContext c) {
    final l = c.l10n;
    return switch (this) {
      ReportReason.noSolo => l.reportNoSolo,
      ReportReason.closed => l.reportClosed,
      ReportReason.moved => l.reportMoved,
      ReportReason.other => l.reportOther,
    };
  }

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
  never('합석 요청 없음', 'No table sharing'),
  busyHours('붐비는 시간에만 합석 요청', 'May share tables at busy hours'),
  sometimes('합석 요청 있을 수 있음', 'May ask to share a table');

  const SharePolicy(this.label, this.labelEn);
  final String label;
  final String labelEn;
  String lbl(BuildContext c) {
    final l = c.l10n;
    return switch (this) {
      SharePolicy.never => l.shareNever,
      SharePolicy.busyHours => l.shareBusyHours,
      SharePolicy.sometimes => l.shareSometimes,
    };
  }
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
    this.matchedMenu,
    this.adUntil,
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

  /// 메뉴 이름으로 검색했을 때 맞은 메뉴(검색 결과에만).
  final String? matchedMenu;

  /// 스폰서 노출 끝나는 날(사장님 화면).
  final String? adUntil;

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
        matchedMenu: matchedMenu,
        adUntil: adUntil,
      );
}

/// 지역·주소·역 이름 검색 결과(Worker /geo/search).
class GeoPlace {
  const GeoPlace({required this.kind, required this.name, required this.sub, required this.lat, required this.lng, required this.zoom});
  final String kind; // station | dong | sigungu | sido | area | address
  final String name;
  final String sub;
  final double lat;
  final double lng;
  final double zoom;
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
