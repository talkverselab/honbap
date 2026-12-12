import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// 언어(null = 기기 설정)와 역할(손님/사장님). 바뀌면 앱 전체가 다시 그려진다.
class AppSettings {
  static final locale = ValueNotifier<Locale?>(null);
  static final role = ValueNotifier<String?>(null); // 'customer' | 'owner' | null(아직 안 고름)

  /// 스폰서 결제 메뉴. 토스 실결제 키가 들어가기 전에는 숨긴다(스토어 심사에 시험 결제 화면이 보이지 않게).
  /// 켜려면 빌드에 --dart-define=HONBAP_PAY=true.
  static const payEnabled = bool.fromEnvironment('HONBAP_PAY');

  /// 화면 캡처용: 기기 설정값 `start_tab`(0~3)이 있으면 그 탭으로 연다. 보통은 없다.
  static int? startTab;

  static Future<void> init() async {
    final p = await SharedPreferences.getInstance();
    final lang = p.getString('lang');
    locale.value = lang == null ? null : parseLocale(lang);
    role.value = p.getString('role');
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
    locale.value = lang == null ? null : parseLocale(lang);
  }

  /// 저장 값('ko', 'zh_Hant' …) → Locale. 문자 체계(Hans/Hant)가 붙은 코드도 읽는다.
  static Locale parseLocale(String code) {
    final p = code.split(RegExp('[_-]'));
    if (p.length > 1 && p[1].length == 4) return Locale.fromSubtags(languageCode: p[0], scriptCode: p[1]);
    return Locale(p[0]);
  }

  /// 화면 언어 30개(Talkverse 공통 목록). 값 = 저장 코드, 이름 = 그 언어로 쓴 이름(번역하지 않음).
  static const languages = <String, String>{
    'ko': '한국어',
    'en': 'English',
    'ja': '日本語',
    'zh_Hant': '繁體中文',
    'zh_Hans': '简体中文',
    'vi': 'Tiếng Việt',
    'th': 'ไทย',
    'id': 'Bahasa Indonesia',
    'ms': 'Bahasa Melayu',
    'fil': 'Filipino',
    'my': 'မြန်မာ',
    'km': 'ខ្មែរ',
    'lo': 'ລາວ',
    'hi': 'हिन्दी',
    'uz': 'Oʻzbekcha',
    'kk': 'Қазақша',
    'mn': 'Монгол',
    'es': 'Español',
    'pt': 'Português',
    'de': 'Deutsch',
    'fr': 'Français',
    'it': 'Italiano',
    'nl': 'Nederlands',
    'ru': 'Русский',
    'tr': 'Türkçe',
    'pl': 'Polski',
    'hu': 'Magyar',
    'el': 'Ελληνικά',
    'ar': 'العربية',
    'fa': 'فارسی',
  };

  /// 기기 언어 → 화면 언어. 중국어는 문자 체계가 빠진 기기 설정(zh_TW 등)도 번체/간체로 가른다.
  static Locale resolveLocale(Locale? device, Iterable<Locale> supported) {
    if (device == null) return const Locale('en');
    // 옛 안드로이드는 필리핀어를 tl(타갈로그)로 보고한다.
    if (device.languageCode == 'tl') return const Locale('fil');
    if (device.languageCode == 'zh') {
      final hant = device.scriptCode == 'Hant' || const {'TW', 'HK', 'MO'}.contains(device.countryCode);
      return Locale.fromSubtags(languageCode: 'zh', scriptCode: hant ? 'Hant' : 'Hans');
    }
    for (final l in supported) {
      if (l.languageCode == device.languageCode) return l;
    }
    return const Locale('en');
  }

  /// 지금 화면 locale 의 저장 코드(목록에 없으면 언어 코드만).
  static String codeOf(Locale l) {
    if (l.languageCode == 'zh') return l.scriptCode == 'Hant' ? 'zh_Hant' : 'zh_Hans';
    return l.languageCode;
  }

  static Future<void> setRole(String role_) async {
    final p = await SharedPreferences.getInstance();
    await p.setString('role', role_);
    role.value = role_;
  }
}
