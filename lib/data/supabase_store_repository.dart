import 'dart:typed_data';

import 'package:supabase_flutter/supabase_flutter.dart';

import '../models/rating.dart';
import '../models/recommendation.dart';
import '../models/store.dart';
import 'device.dart';
import 'store_repository.dart';

/// 실제 DB. 앱은 집계 뷰 `honbap_store_summary` 와 RPC 만 쓴다(표 직접 접근 불가).
class SupabaseStoreRepository implements StoreRepository {
  SupabaseStoreRepository(this._client);

  final SupabaseClient _client;

  @override
  Future<List<Store>> fetchStores({Bounds? bounds}) async {
    var q = _client.from('honbap_store_summary').select();
    if (bounds != null) {
      q = q.gte('lat', bounds.south).lte('lat', bounds.north).gte('lng', bounds.west).lte('lng', bounds.east);
    }
    final rows = await q.order('rank_score', ascending: false).limit(300);
    return [for (final r in rows) storeFromRow(r)];
  }

  @override
  Future<Store> rate(Store store, ThumbRating thumb, {ThumbRating? previous}) async {
    final r = await _client.rpc('honbap_rate', params: {
      'p_store': store.id,
      'p_device': Device.id,
      'p_score': thumb.score,
    });
    return storeFromRow(r as Map<String, dynamic>);
  }

  @override
  Future<Map<String, ThumbRating>> myRatings() async {
    final rows = await _client.rpc('honbap_my_ratings', params: {'p_device': Device.id}) as List;
    return {
      for (final r in rows)
        r['store_id'] as String: ThumbRating.values.firstWhere((t) => t.score == r['score']),
    };
  }

  @override
  Future<int> report(Store store, ReportReason reason, {String? note}) async {
    final n = await _client.rpc('honbap_report', params: {
      'p_store': store.id,
      'p_device': Device.id,
      'p_reason': reason.db,
      'p_note': note,
    });
    return n as int;
  }

  @override
  Future<List<Recommendation>> recommend({required double lat, required double lng, Set<Cuisine> cuisines = const {}, StoreKind? kind}) async {
    final rows = await _client.rpc('honbap_recommend', params: {
      'p_device': Device.id,
      'p_lat': lat,
      'p_lng': lng,
      'p_cuisines': cuisines.isEmpty ? null : [for (final c in cuisines) c.db],
      'p_kind': kind?.name,
      'p_limit': 15,
    }) as List;
    return [
      for (final r in rows.cast<Map<String, dynamic>>())
        Recommendation(
          store: storeFromRow(r),
          score: (r['score'] as num).toDouble(),
          reasons: [for (final x in (r['reasons'] as List? ?? const [])) x as String],
          km: (r['km'] as num).toDouble(),
          soloPrice: r['solo_price'] as int?,
        ),
    ];
  }

  @override
  Future<void> setProfile(Profile profile) => _client.rpc('honbap_set_profile', params: {
        'p_device': Device.id,
        'p_gender': profile.gender ?? '',
        'p_age_band': profile.ageBand ?? '',
      });

  @override
  Future<MyStatus> myStatus() async {
    final r = await _client.rpc('honbap_my_status', params: {'p_device': Device.id}) as Map<String, dynamic>;
    return MyStatus(
      points: (r['points'] as num?)?.toInt() ?? 0,
      ratings: (r['ratings'] as num?)?.toInt() ?? 0,
      visits: (r['visits'] as num?)?.toInt() ?? 0,
      badge: r['badge'] as String?,
    );
  }

  @override
  Future<List<Store>> fetchByIds(List<String> ids) async {
    if (ids.isEmpty) return [];
    final rows = await _client.from('honbap_store_summary').select().inFilter('id', ids);
    return [for (final r in rows) storeFromRow(r)];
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
    // 비공개 버킷에 올린다(읽기는 맥미니 워커의 서비스 키만).
    final ts = DateTime.now().millisecondsSinceEpoch;
    final dir = 'reg/${Device.id}/$ts';
    final bucket = _client.storage.from('honbap-biz');
    final bizPath = '$dir/biz.jpg';
    await bucket.uploadBinary(bizPath, bizDoc, fileOptions: const FileOptions(contentType: 'image/jpeg'));
    final menuPaths = <String>[];
    for (final (i, m) in menuPhotos.indexed) {
      final p = '$dir/menu_$i.jpg';
      await bucket.uploadBinary(p, m, fileOptions: const FileOptions(contentType: 'image/jpeg'));
      menuPaths.add(p);
    }
    final id = await _client.rpc('honbap_register', params: {
      'p_device': Device.id,
      'p_biz_doc': bizPath,
      'p_menu_photos': menuPaths,
      'p_name': name,
      'p_kind': kind.name,
      'p_cuisines': [for (final c in cuisines) c.db],
      'p_drinks': [for (final d in drinks) d.name],
      'p_share_policy': _sharePolicyDb(sharePolicy),
      'p_share_note': shareNote,
      'p_solo_note': soloNote,
      'p_phone': phone,
    });
    return id as int;
  }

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
        _ => StoreTier.certified,
      },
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
    );
  }
}
