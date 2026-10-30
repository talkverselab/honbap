import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../l10n/l10n.dart';

/// 현재 위치 한 곳에서 처리. 권한·위치 서비스 확인 → 현재 위치(시간 제한) → 안 되면 마지막 위치 → 안 되면 저장해 둔 위치.
/// 얻은 위치는 기기에 저장해 다음 실행 때 지도 첫 화면으로 쓴다(서울시청 대신).
class LocationService {
  static (double, double)? _last;

  /// 마지막으로 알아낸 위치(이번 실행 또는 저장본). 없으면 null.
  static Future<(double, double)?> cached() async {
    if (_last != null) return _last;
    final p = await SharedPreferences.getInstance();
    final lat = p.getDouble('last_lat'), lng = p.getDouble('last_lng');
    if (lat == null || lng == null) return null;
    return _last = (lat, lng);
  }

  static Future<void> _remember(double lat, double lng) async {
    _last = (lat, lng);
    final p = await SharedPreferences.getInstance();
    await p.setDouble('last_lat', lat);
    await p.setDouble('last_lng', lng);
  }

  /// 권한이 있는지(없으면 [ask] 일 때만 묻는다).
  static Future<LocationPermission> permission({bool ask = false}) async {
    var perm = await Geolocator.checkPermission();
    if (perm == LocationPermission.denied && ask) perm = await Geolocator.requestPermission();
    return perm;
  }

  static bool _granted(LocationPermission p) => p == LocationPermission.always || p == LocationPermission.whileInUse;

  /// 현재 위치. [accuracy] 는 지도 이동엔 medium, 방문 감지엔 high.
  /// 실패하면 마지막 위치 → 저장본 순으로 돌려주고, 그래도 없으면 null.
  static Future<(double, double)?> current({
    bool ask = false,
    LocationAccuracy accuracy = LocationAccuracy.medium,
    Duration timeout = const Duration(seconds: 8),
  }) async {
    try {
      final perm = await permission(ask: ask);
      if (!_granted(perm)) return await cached();
      if (!await Geolocator.isLocationServiceEnabled()) return await cached();
      try {
        final pos = await Geolocator.getCurrentPosition(
          locationSettings: LocationSettings(accuracy: accuracy, timeLimit: timeout),
        );
        await _remember(pos.latitude, pos.longitude);
        return (pos.latitude, pos.longitude);
      } catch (_) {
        final last = await Geolocator.getLastKnownPosition();
        if (last != null) {
          await _remember(last.latitude, last.longitude);
          return (last.latitude, last.longitude);
        }
        return await cached();
      }
    } catch (_) {
      return await cached();
    }
  }

  /// 내 위치 버튼용: 권한을 묻고, 거부됐거나 위치가 꺼져 있으면 설정으로 안내한다. 위치를 못 얻으면 null.
  static Future<(double, double)?> locate(BuildContext context) async {
    final l = context.l10n;
    final messenger = ScaffoldMessenger.of(context);
    final perm = await permission(ask: true);
    if (perm == LocationPermission.deniedForever || perm == LocationPermission.denied) {
      messenger.showSnackBar(SnackBar(
        content: Text(l.locationDenied),
        action: SnackBarAction(label: l.openSettings, onPressed: Geolocator.openAppSettings),
      ));
      return null;
    }
    if (!await Geolocator.isLocationServiceEnabled()) {
      messenger.showSnackBar(SnackBar(
        content: Text(l.locationOff),
        action: SnackBarAction(label: l.openSettings, onPressed: Geolocator.openLocationSettings),
      ));
      return null;
    }
    final pos = await current(accuracy: LocationAccuracy.high, timeout: const Duration(seconds: 12));
    if (pos == null) messenger.showSnackBar(SnackBar(content: Text(l.locationFailed)));
    return pos;
  }
}
