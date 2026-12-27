import '../edition.dart';
import '../util/languages.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// 언어(null = 기기 설정)와 역할(손님/사장님). 바뀌면 앱 전체가 다시 그려진다.
class AppSettings {
  static final locale = ValueNotifier<Locale?>(null);
  static final role = ValueNotifier<String?>(null); // 'customer' | 'owner' | null(아직 안 고름)

  /// 트래블러 모드(외국어 화면에서만 고를 수 있다): 추천을 그 지역 대표 음식 → 블로그에 많이 소개된 한국 음식 순으로.
  static final traveler = ValueNotifier<bool>(false);

  /// 스폰서 결제 메뉴. 토스 실결제 키가 들어가기 전에는 숨긴다(스토어 심사에 시험 결제 화면이 보이지 않게).
  /// 켜려면 빌드에 --dart-define=HONBAP_PAY=true.
  static const payEnabled = bool.fromEnvironment('HONBAP_PAY');

  /// 화면 캡처용: 기기 설정값 `start_tab`(0~3)이 있으면 그 탭으로 연다. 보통은 없다.
  static int? startTab;

  static Future<void> init() async {
    final p = await SharedPreferences.getInstance();
    final lang = p.getString('lang');
    // 이 판에 없는 언어가 저장돼 있으면 기기 설정을 따른다
    locale.value = lang == null || !editionLanguages.any((x) => x.$1 == lang) ? null : localeOfCode(lang);
    // 여행자용: 손님 화면만(역할 고르기 없음), 트래블러 모드 고정
    role.value = isTravel ? 'customer' : p.getString('role');
    traveler.value = isTravel || (p.getBool('traveler') ?? false);
    final t = p.get('start_tab');
    startTab = t is int ? t : int.tryParse('$t');
  }

  static Future<void> setLocale(String? lang) async {
    final p = await SharedPreferences.getInstance();
    if (lang == null) {
      await p.remove('lang');
    } else {
      await p.setString('lang', lang);
    }
    locale.value = lang == null ? null : localeOfCode(lang);
  }

  static Future<void> setRole(String role_) async {
    final p = await SharedPreferences.getInstance();
    await p.setString('role', role_);
    role.value = role_;
  }

  static Future<void> setTraveler(bool on) async {
    final p = await SharedPreferences.getInstance();
    await p.setBool('traveler', on);
    traveler.value = on;
  }
}
