import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:honbap/data/app_settings.dart';
import 'package:honbap/l10n/app_localizations.dart';
import 'package:intl/intl.dart' show Bidi;

void main() {
  test('화면 언어 30개가 모두 번역돼 있다', () {
    expect(AppSettings.languages.length, 30);
    final supported = AppLocalizations.supportedLocales;
    for (final code in AppSettings.languages.keys) {
      final l = AppSettings.parseLocale(code);
      expect(supported.contains(l), isTrue, reason: code);
      expect(lookupAppLocalizations(l).tabFind, isNotEmpty, reason: code);
    }
  });

  test('기기 언어 고르기', () {
    final s = AppLocalizations.supportedLocales;
    Locale r(Locale l) => AppSettings.resolveLocale(l, s);
    expect(r(const Locale('zh', 'TW')), Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant'));
    expect(r(const Locale('zh', 'CN')), Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans'));
    expect(r(const Locale('ar', 'SA')), const Locale('ar'));
    expect(r(const Locale('tl')), const Locale('fil'));
    expect(r(const Locale('sw')), const Locale('en'));
  });

  test('아랍어·페르시아어는 오른쪽에서 왼쪽', () {
    for (final c in ['ar', 'fa']) {
      expect(Bidi.isRtlLanguage(c), isTrue);
    }
  });
}
