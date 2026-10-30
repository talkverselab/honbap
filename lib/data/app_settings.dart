import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// 언어(null = 기기 설정)와 역할(손님/사장님). 바뀌면 앱 전체가 다시 그려진다.
class AppSettings {
  static final locale = ValueNotifier<Locale?>(null);
  static final role = ValueNotifier<String?>(null); // 'customer' | 'owner' | null(아직 안 고름)

  static Future<void> init() async {
    final p = await SharedPreferences.getInstance();
    final lang = p.getString('lang');
    locale.value = lang == null ? null : Locale(lang);
    role.value = p.getString('role');
  }

  static Future<void> setLocale(String? lang) async {
    final p = await SharedPreferences.getInstance();
    if (lang == null) {
      await p.remove('lang');
    } else {
      await p.setString('lang', lang);
    }
    locale.value = lang == null ? null : Locale(lang);
  }

  static Future<void> setRole(String role_) async {
    final p = await SharedPreferences.getInstance();
    await p.setString('role', role_);
    role.value = role_;
  }
}
