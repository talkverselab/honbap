import '../models/dish.dart';
import 'dart:convert';
import 'dart:typed_data';

import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';

import '../models/owner.dart';
import '../models/rating.dart';
import '../models/recommendation.dart';
import '../models/store.dart';
import 'auth.dart';
import 'device.dart';
import 'store_repository.dart';

/// 실제 DB = Cloudflare Worker `honbap-api`(D1 `honbap-db`·R2). 2026-10-26 Supabase 에서 이관.
/// 응답 모양은 예전 Supabase 집계 뷰 `honbap_store_summary` 와 같다.
class ApiStoreRepository implements StoreRepository {
  ApiStoreRepository(this.base, {this.backup = '', http.Client? client}) : _http = client ?? http.Client();

  final String base;

  /// 보조 서버 주소(M6 사본, tools/backup/README.md). 비어 있으면 쓰지 않는다.
  final String backup;
  DateTime? _backupUntil;
  bool get _onBackup => _backupUntil != null && DateTime.now().isBefore(_backupUntil!);

  /// 보조 서버가 받는 요청만 넘긴다: 손님 화면의 읽기, 그리고 쓰기 5가지. 로그인·사장님·등록·결제·사진은 절대 보내지 않는다.
  static const _backupWrites = {'/rate', '/report', '/visit', '/usage', '/profile'};
  static final _backupReads = RegExp(r'^/(stores(/|$)|foods(/|$)|geo/|recommend$|places$|me/(ratings|visits|status)$)');
  static bool _canBackup(String method, String path) => method == 'POST' ? _backupWrites.contains(path) : _backupReads.hasMatch(path);

  /// 본 서버가 응답하지 않거나(연결 실패·시간 초과) 서버 자체가 죽은 응답(502·504, 또는 우리 서버의 오류 문구가 없는 5xx)일 때만
  /// 5분 동안 보조 서버로 보낸다. 서버가 일부러 낸 오류(JSON `error`)는 장애가 아니므로 넘기지 않는다.
  Future<T> _withBackup<T>(String method, String path, Future<T> Function(String base) f) async {
    if (backup.isEmpty || !_canBackup(method, path)) return f(base);
    if (_onBackup) return f(backup);
    try {
      return await f(base);
    } on ApiException {
      rethrow;
    } catch (_) {}
    _backupUntil = DateTime.now().add(const Duration(minutes: 5));
    try {
      return await f(backup);
    } catch (_) {
      _backupUntil = null; // 보조 서버도 안 됨(기기가 오프라인일 수 있음) → 다음에는 본 서버부터
      rethrow;
    }
  }
  final http.Client _http;
  String _lang = 'ko';

  @override
  set lang(String v) => _lang = v;

  /// 한국어·영어가 아닌 화면이면 화면 언어(dl)도 같이 보낸다 — 서버가 추천 이유·배지·장소 종류를 그 언어로 준다.
  Uri _u(String path, [Map<String, String>? q, String? at]) => Uri.parse('${at ?? base}$path').replace(
      queryParameters: {'lang': _lang, if (_lang != 'ko' && !_dishLang.startsWith('en') && !_dishLang.startsWith('ko')) 'dl': _dishLang, ...?q});

  /// 사장님 토큰이 있으면 항상 붙인다(등록·광고 신청에 owner 가 연결됨). 보조 서버로는 보내지 않는다.
  Map<String, String> get _auth => Auth.token == null ? const {} : {'authorization': 'Bearer ${Auth.token}'};
  Map<String, String> _authAt(String at) => at == base ? _auth : const {};

  /// 통신이 끊겼을 때 화면이 끝없이 기다리지 않게.
  static const _timeout = Duration(seconds: 15);

  /// 200 이 아니면 던진다. 우리 서버가 낸 오류(JSON `error`)와 4xx 는 ApiException, 그 밖의 5xx 는 "서버가 죽음"으로 본다.
  static Never _fail(http.Response r) {
    if (r.statusCode >= 500) {
      var ours = false;
      try {
        ours = (jsonDecode(utf8.decode(r.bodyBytes)) as Map)['error'] is String;
      } catch (_) {}
      if (!ours || r.statusCode == 502 || r.statusCode == 504) throw _ServerDown(r.statusCode);
    }
    throw ApiException(r.statusCode, _msg(r));
  }

  Future<dynamic> _get(String path, [Map<String, String>? q]) => _withBackup('GET', path, (at) async {
        final r = await _http.get(_u(path, q, at), headers: _authAt(at)).timeout(_timeout);
        if (r.statusCode != 200) _fail(r);
        return jsonDecode(utf8.decode(r.bodyBytes));
      });

  Future<dynamic> _post(String path, Map<String, Object?> body) => _withBackup('POST', path, (at) async {
        final r = await _http.post(_u(path, null, at), headers: {'content-type': 'application/json', ..._authAt(at)}, body: jsonEncode(body)).timeout(_timeout);
        if (r.statusCode != 200) _fail(r);
        return jsonDecode(utf8.decode(r.bodyBytes));
      });

  static String _msg(http.Response r) {
    try {
      return (jsonDecode(utf8.decode(r.bodyBytes)) as Map)['error'] as String? ?? r.body;
    } catch (_) {
      return r.body;
    }
  }

  List<Store> _stores(dynamic rows) => [for (final r in (rows as List).cast<Map<String, dynamic>>()) storeFromRow(r)];

  @override
  Future<List<Store>> fetchStores({Bounds? bounds}) async {
    // 범위가 없으면(지도 없이 실행) 서울시청 주변
    final b = bounds ?? const Bounds(south: 37.54, north: 37.59, west: 126.95, east: 127.01);
    return _stores(await _get('/stores', {'bbox': '${b.south},${b.west},${b.north},${b.east}', 'device': Device.id}));
  }

  @override
  Future<List<Store>> searchStores(String query, {Bounds? near}) async {
    final q = query.trim();
    if (q.isEmpty) return [];
    return _stores(await _get('/stores/search', {
      'q': q,
      if (near != null) 'bbox': '${near.south},${near.west},${near.north},${near.east}',
    }));
  }

  @override
  Future<List<GeoPlace>> geoSearch(String query) async {
    final q = query.trim();
    if (q.isEmpty) return [];
    final rows = await _get('/geo/search', {'q': q}) as List;
    return [
      for (final r in rows.cast<Map<String, dynamic>>())
        GeoPlace(kind: r['kind'] as String, name: r['name'] as String, sub: (r['sub'] ?? '') as String,
            lat: (r['lat'] as num).toDouble(), lng: (r['lng'] as num).toDouble(), zoom: ((r['zoom'] ?? 14) as num).toDouble()),
    ];
  }

  // ---- 사장님 계정·결제 ----
  (String, Owner) _session(dynamic j) => ((j as Map)['token'] as String, Owner.fromJson(j['owner'] as Map<String, dynamic>));

  @override
  Future<(String, Owner)> signup({required String email, required String password, String? name, String? phone}) async =>
      _session(await _post('/auth/signup', {'email': email, 'password': password, 'name': name, 'phone': phone}));

  @override
  Future<(String, Owner)> login({required String email, required String password}) async =>
      _session(await _post('/auth/login', {'email': email, 'password': password}));

  @override
  Future<List<String>> authProviders() async => [for (final x in await _get('/auth/providers') as List) '$x'];

  @override
  String oauthStartUrl(String provider, String challenge) => '$base/auth/oauth/$provider/start?ch=$challenge';

  @override
  Future<(String, Owner)> oauthFinish({required String code, required String verifier}) async =>
      _session(await _post('/auth/oauth/finish', {'code': code, 'verifier': verifier}));

  @override
  Future<(String, Owner)> socialLogin({required String provider, required String idToken, String? name}) async =>
      _session(await _post('/auth/social', {'provider': provider, 'id_token': idToken, 'name': name}));

  @override
  Future<void> logout() async {
    try {
      await _post('/auth/logout', {});
    } catch (_) {}
  }

  @override
  Future<void> deleteAccount() async {
    await _post('/auth/delete', {});
  }

  @override
  Future<void> deleteMyData() async {
    await _post('/me/delete', {'p_device': Device.id});
  }

  @override
  Future<OwnerDashboard> ownerDashboard() async {
    final j = await _get('/auth/me') as Map<String, dynamic>;
    return OwnerDashboard(
      owner: Owner.fromJson(j['owner'] as Map<String, dynamic>),
      stores: _stores(j['stores']),
      registrations: [
        for (final r in (j['registrations'] as List).cast<Map<String, dynamic>>())
          RegistrationRow(id: (r['id'] as num).toInt(), name: r['name'] as String, status: r['status'] as String,
              rejectReason: r['reject_reason'] as String?, createdAt: (r['created_at'] ?? '') as String),
      ],
      orders: [for (final o in (j['orders'] as List).cast<Map<String, dynamic>>()) Order.fromJson(o)],
      partners: [
        for (final r in ((j['partners'] ?? const []) as List).cast<Map<String, dynamic>>())
          PartnerRow(no: (r['no'] ?? '') as String, storeName: (r['store_name'] ?? '') as String, status: (r['status'] ?? 'pending') as String,
              reason: r['reason'] as String?, createdAt: (r['created_at'] ?? '') as String,
              hasBiz: (r['has_biz'] ?? 1) != 0, menus: ((r['menus'] ?? 0) as num).toInt()),
      ],
      qrs: [
        for (final r in ((j['qrs'] ?? const []) as List).cast<Map<String, dynamic>>())
          QrRow(code: r['code'] as String, storeId: (r['store_id'] ?? '') as String, label: (r['label'] ?? 'door') as String,
              scans: ((r['scans'] ?? 0) as num).toInt(), scans30: ((r['scans_30'] ?? 0) as num).toInt()),
      ],
    );
  }

  @override
  Future<void> linkQr({required String code, required String storeId, required String label}) async {
    await _post('/qr/link', {'code': code, 'store_id': storeId, 'label': label});
  }

  @override
  Future<String> createQr({required String storeId, required String label}) async =>
      (await _post('/qr/create', {'store_id': storeId, 'label': label}) as Map<String, dynamic>)['code'] as String;

  OwnerMenuSheet _menuSheet(dynamic j, String lang) {
    final m = j as Map<String, dynamic>;
    final l = (m['lang'] ?? lang) as String;
    return OwnerMenuSheet(
      items: [
        for (final r in ((m['items'] ?? const []) as List).cast<Map<String, dynamic>>())
          OwnerMenu(
            name: r['name'] as String, price: ((r['price'] ?? 0) as num).toInt(), isSoloMain: r['is_solo_main'] == true, isSide: r['is_side'] == true,
            en: ((r['names'] as Map?)?['en'] ?? '') as String, how: (r['how'] ?? '') as String,
            local: ((r['local'] as Map?)?[l] ?? '') as String, summary: r['summary'] as String?),
      ],
      codes: [
        for (final r in ((m['codes'] ?? const []) as List).cast<Map<String, dynamic>>())
          QrRow(code: r['code'] as String, storeId: (m['store_id'] ?? '') as String, label: (r['label'] ?? 'door') as String, scans: ((r['scans'] ?? 0) as num).toInt(), scans30: 0),
      ],
    );
  }

  @override
  Future<OwnerMenuSheet> ownerMenus(String storeId, {required String lang}) async => _menuSheet(await _get('/owner/menus', {'store': storeId, 'dl': lang}), lang);

  @override
  Future<OwnerMenuSheet> saveOwnerMenus(String storeId, List<OwnerMenu> items, {required String lang}) async =>
      _menuSheet(await _post('/owner/menus', {'store_id': storeId, 'dl': lang, 'items': [for (final i in items) i.toJson()]}), lang);

  @override
  Future<String> requestPartner({Uint8List? bizDoc, required String storeName, required String phone, required String contactName, required String kind, required String note}) async {
    final req = http.MultipartRequest('POST', _u('/partner/request'))
      ..headers.addAll(_auth)
      ..fields.addAll({'device': Device.id, 'store_name': storeName, 'phone': phone, 'contact_name': contactName, 'kind': kind, 'note': note, 'agreed': '1'});
    if (bizDoc != null) req.files.add(http.MultipartFile.fromBytes('biz', bizDoc, filename: 'biz.jpg', contentType: _jpeg));
    final r = await http.Response.fromStream(await _http.send(req));
    if (r.statusCode != 200) throw Exception('${r.statusCode} ${r.body}');
    return (jsonDecode(r.body) as Map<String, dynamic>)['no'] as String;
  }

  @override
  Future<void> attachPartner(String no, {Uint8List? bizDoc, List<Uint8List> menus = const []}) async {
    final req = http.MultipartRequest('POST', _u('/partner/attach'))
      ..headers.addAll(_auth)
      ..fields['no'] = no;
    if (bizDoc != null) req.files.add(http.MultipartFile.fromBytes('biz', bizDoc, filename: 'biz.jpg', contentType: _jpeg));
    for (final m in menus) {
      req.files.add(http.MultipartFile.fromBytes('menu', m, filename: 'menu.jpg', contentType: _jpeg));
    }
    final r = await http.Response.fromStream(await _http.send(req));
    if (r.statusCode != 200) throw Exception('${r.statusCode} ${r.body}');
  }

  @override
  Future<List<Product>> products() async =>
      [for (final p in (await _get('/pay/products') as List).cast<Map<String, dynamic>>()) Product.fromJson(p)];

  @override
  Future<Order> createOrder({required String productId, String? storeId, int months = 1}) async =>
      Order.fromJson(await _post('/pay/order', {'product_id': productId, 'store_id': storeId, 'months': months}) as Map<String, dynamic>);

  @override
  Future<Order> order(String id) async => Order.fromJson(await _get('/pay/order/$id') as Map<String, dynamic>);

  @override
  Future<List<Store>> fetchByIds(List<String> ids) async {
    if (ids.isEmpty) return [];
    final out = <Store>[];
    for (var i = 0; i < ids.length; i += 100) {
      out.addAll(_stores(await _get('/stores', {'ids': ids.sublist(i, (i + 100).clamp(0, ids.length)).join(',')})));
    }
    return out;
  }

  @override
  Future<Store> rate(Store store, ThumbRating thumb, {ThumbRating? previous}) async =>
      storeFromRow(await _post('/rate', {'p_store': store.id, 'p_device': Device.id, 'p_score': thumb.score}) as Map<String, dynamic>);

  @override
  Future<Map<String, ThumbRating>> myRatings() async {
    final rows = await _get('/me/ratings', {'device': Device.id}) as List;
    return {
      for (final r in rows.cast<Map<String, dynamic>>())
        r['store_id'] as String: ThumbRating.values.firstWhere((t) => t.score == r['score']),
    };
  }

  @override
  Future<int> report(Store store, ReportReason reason, {String? note}) async =>
      (await _post('/report', {'p_store': store.id, 'p_device': Device.id, 'p_reason': reason.db, 'p_note': note}) as num).toInt();

  @override
  Future<List<MenuItem>> menus(String storeId) async {
    final rows = await _get('/stores/$storeId/menus') as List;
    return [
      for (final r in rows.cast<Map<String, dynamic>>())
        MenuItem(name: r['name'] as String, price: (r['price'] as num).toInt(), isSoloMain: r['is_solo_main'] as bool,
            isSide: r['is_side'] as bool, source: r['source'] as String),
    ];
  }

  @override
  Future<List<Visit>> myVisits() async {
    final rows = await _get('/me/visits', {'device': Device.id}) as List;
    return [
      for (final r in rows.cast<Map<String, dynamic>>())
        Visit(storeId: r['store_id'] as String, date: DateTime.parse(r['visited_on'] as String), source: r['source'] as String),
    ];
  }

  @override
  Future<List<RegistrationStatus>> myRegistrations() async {
    final rows = await _get('/me/registrations', {'device': Device.id}) as List;
    return [
      for (final r in rows.cast<Map<String, dynamic>>())
        RegistrationStatus(
          id: (r['id'] as num).toInt(), name: r['name'] as String, status: r['status'] as String,
          rejectReason: r['reject_reason'] as String?, createdAt: DateTime.parse('${r['created_at']}Z'.replaceFirst(' ', 'T')),
        ),
    ];
  }

  @override
  Future<NearStore?> nearest(double lat, double lng, int meters) async {
    final rows = await _get('/nearest', {'lat': '$lat', 'lng': '$lng', 'm': '$meters', 'limit': '1'}) as List;
    if (rows.isEmpty) return null;
    final r = rows.first as Map<String, dynamic>;
    return NearStore(id: r['id'] as String, name: r['name'] as String, meters: (r['m'] as num).toInt());
  }

  @override
  Future<void> usage(int seconds, {bool opened = false}) => _post('/usage', {'p_device': Device.id, 'p_seconds': seconds, 'p_opened': opened});

  @override
  Future<void> visit(String storeId, {bool removed = false, String source = 'gps'}) =>
      _post('/visit', {'p_device': Device.id, 'p_store': storeId, 'p_source': source, 'p_removed': removed});

  @override
  Future<int> requestAd({String? storeId, required String storeName, required String plan, required int months, required String contact, required String note}) async =>
      (await _post('/ads', {
        'p_device': Device.id, 'p_store': storeId, 'p_store_name': storeName, 'p_plan': plan, 'p_months': months,
        'p_contact': contact, 'p_note': note,
      }) as num).toInt();

  @override
  Future<List<Recommendation>> recommend({required double lat, required double lng, Set<Cuisine> cuisines = const {}, StoreKind? kind, bool surprise = false, bool traveler = false}) async {
    final rows = await _get('/recommend', {
      'device': Device.id,
      'lat': '$lat',
      'lng': '$lng',
      if (cuisines.isNotEmpty) 'cuisines': [for (final c in cuisines) c.db].join(','),
      if (kind != null) 'kind': kind.name,
      'limit': '15',
      'surprise': '$surprise',
      if (traveler) 'traveler': '1',
    }) as List;
    return [
      for (final r in rows.cast<Map<String, dynamic>>())
        Recommendation(
          store: storeFromRow(r),
          score: (r['score'] as num).toDouble(),
          reasons: [for (final x in (r['reasons'] as List? ?? const [])) x as String],
          km: (r['km'] as num).toDouble(),
          soloPrice: (r['solo_price'] as num?)?.toInt(),
        ),
    ];
  }

  @override
  Future<void> setProfile(Profile profile) =>
      _post('/profile', {'p_device': Device.id, 'p_gender': profile.gender ?? '', 'p_age_band': profile.ageBand ?? '', 'p_country': profile.country ?? ''});

  String _dishLang = 'en';
  @override
  set dishLang(String v) => _dishLang = v;

  @override
  Future<List<Dish>> storeDishes(String storeId) async {
    final rows = await _get('/stores/$storeId/dishes', {'dl': _dishLang}) as List;
    return [for (final r in rows.cast<Map<String, dynamic>>()) Dish.fromJson(r)];
  }

  @override
  Future<List<CountryRating>> ratingsByCountry(String storeId) async {
    final rows = await _get('/stores/$storeId/ratings/countries') as List;
    return [
      for (final r in rows.cast<Map<String, dynamic>>())
        CountryRating(country: r['country'] as String, n: (r['n'] as num).toInt(), avg: (r['avg'] as num).toDouble()),
    ];
  }

  @override
  Future<MyStatus> myStatus() async {
    final r = await _get('/me/status', {'device': Device.id}) as Map<String, dynamic>;
    return MyStatus(
      points: (r['points'] as num?)?.toInt() ?? 0,
      ratings: (r['ratings'] as num?)?.toInt() ?? 0,
      visits: (r['visits'] as num?)?.toInt() ?? 0,
      badge: r['badge'] as String?,
    );
  }

  static String _sharePolicyDb(SharePolicy p) => switch (p) {
        SharePolicy.busyHours => 'busy_hours',
        SharePolicy.sometimes => 'sometimes',
        SharePolicy.never => 'never',
      };

  @override
  Future<int> register({
    required String name, required String phone, required StoreKind kind,
    required Set<Cuisine> cuisines, required Set<Drink> drinks, required SharePolicy sharePolicy,
    required String shareNote, required String soloNote, required Uint8List bizDoc, required List<Uint8List> menuPhotos,
  }) async {
    // 사진은 Worker 가 받아 비공개 R2 honbap-biz 에 넣는다(앱은 저장 위치를 모름).
    final req = http.MultipartRequest('POST', _u('/register'))
      ..headers.addAll(_auth)
      ..fields.addAll({
        'device': Device.id,
        'name': name,
        'phone': phone,
        'kind': kind.name,
        'cuisines': [for (final c in cuisines) c.db].join(','),
        'drinks': [for (final d in drinks) d.name].join(','),
        'share_policy': _sharePolicyDb(sharePolicy),
        'share_note': shareNote,
        'solo_note': soloNote,
      })
      ..files.add(http.MultipartFile.fromBytes('biz', bizDoc, filename: 'biz.jpg', contentType: _jpeg))
      ..files.addAll([
        for (final (i, m) in menuPhotos.indexed) http.MultipartFile.fromBytes('menu', m, filename: 'menu_$i.jpg', contentType: _jpeg),
      ]);
    final r = await http.Response.fromStream(await _http.send(req));
    if (r.statusCode != 200) throw Exception('${r.statusCode} ${r.body}');
    return (jsonDecode(r.body) as num).toInt();
  }

  static final _jpeg = MediaType('image', 'jpeg');

  static Store storeFromRow(Map<String, dynamic> r) {
    final counts = {
      ThumbRating.twoDown: (r['n_two_down'] ?? 0) as int,
      ThumbRating.oneDown: (r['n_one_down'] ?? 0) as int,
      ThumbRating.oneUp: (r['n_one_up'] ?? 0) as int,
      ThumbRating.twoUp: (r['n_two_up'] ?? 0) as int,
    };
    return Store(
      id: r['id'] as String,
      name: r['name'] as String,
      category: (r['category'] ?? '') as String,
      address: (r['address'] ?? '') as String,
      lat: (r['lat'] as num).toDouble(),
      lng: (r['lng'] as num).toDouble(),
      tier: switch (r['tier']) {
        'brand_partner' => StoreTier.brandPartner,
        'franchise' => StoreTier.franchise,
        'candidate' => StoreTier.candidate,
        _ => StoreTier.certified,
      },
      isAd: (r['is_ad'] as bool?) ?? false,
      openNow: r['open_now'] as bool?,
      sourceUrl: r['source_url'] as String?,
      menuPhotos: [for (final u in (r['menu_photos'] as List? ?? const [])) u as String],
      kind: StoreKind.fromDb((r['kind'] ?? 'honbap') as String),
      cuisines: {
        for (final c in (r['cuisines'] as List? ?? const [])) ?Cuisine.fromDb(c as String),
      },
      drinks: {
        for (final d in (r['drinks'] as List? ?? const [])) ?Drink.fromDb(d as String),
      },
      sharePolicy: switch (r['share_policy']) {
        'busy_hours' => SharePolicy.busyHours,
        'sometimes' => SharePolicy.sometimes,
        _ => SharePolicy.never,
      },
      shareNote: r['share_note'] as String?,
      soloNote: r['solo_note'] as String?,
      naverPlaceId: r['naver_place_id'] as String?,
      ratings: RatingSummary(counts),
      matchedMenu: r['matched_menu'] as String?,
      adUntil: r['ad_until'] as String?,
    );
  }
}

/// 본 서버가 죽은 응답을 냈다(보조 서버로 넘길 신호). 보조 서버가 없으면 화면에는 일반 오류로 보인다.
class _ServerDown implements Exception {
  _ServerDown(this.status);
  final int status;
  @override
  String toString() => 'server down ($status)';
}

class ApiException implements Exception {
  ApiException(this.status, this.message);
  final int status;
  final String message;
  @override
  String toString() => message;
}
