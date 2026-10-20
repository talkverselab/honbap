import 'dart:math';

import 'package:shared_preferences/shared_preferences.dart';

/// 로그인 전 이용자 식별자. 처음 실행 때 만들어 기기에 보관한다(앱 삭제 시 사라짐 — 로그인 붙이면 이전).
class Device {
  static String? _id;

  static String get id => _id ?? (throw StateError('Device.init() 먼저'));

  static Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    var id = prefs.getString('device_id');
    if (id == null) {
      final r = Random.secure();
      id = List.generate(32, (_) => r.nextInt(16).toRadixString(16)).join();
      await prefs.setString('device_id', id);
    }
    _id = id;
  }
}
