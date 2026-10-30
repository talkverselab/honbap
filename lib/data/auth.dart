import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/owner.dart';

/// 사장님 로그인 세션(토큰은 기기에 보관, Worker sessions 180일).
class Auth {
  static String? _token;
  static final owner = ValueNotifier<Owner?>(null);

  static String? get token => _token;
  static bool get loggedIn => _token != null;

  static Future<void> init() async {
    final p = await SharedPreferences.getInstance();
    _token = p.getString('owner_token');
    final email = p.getString('owner_email');
    final id = p.getString('owner_id');
    if (_token != null && email != null && id != null) {
      owner.value = Owner(id: id, email: email, name: p.getString('owner_name'));
    }
  }

  static Future<void> save(String token, Owner o) async {
    final p = await SharedPreferences.getInstance();
    await p.setString('owner_token', token);
    await p.setString('owner_email', o.email);
    await p.setString('owner_id', o.id);
    if (o.name != null) await p.setString('owner_name', o.name!);
    _token = token;
    owner.value = o;
  }

  static Future<void> clear() async {
    final p = await SharedPreferences.getInstance();
    for (final k in ['owner_token', 'owner_email', 'owner_id', 'owner_name']) {
      await p.remove(k);
    }
    _token = null;
    owner.value = null;
  }
}
