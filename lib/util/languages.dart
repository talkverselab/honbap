import 'package:flutter/widgets.dart';

/// 앱 화면 언어(코드, 그 언어로 쓴 이름). 홈페이지와 같은 30개.
const appLanguages = <(String, String)>[
  ('ko', '한국어'), ('en', 'English'), ('ja', '日本語'), ('zh', '简体中文'), ('zh_Hant', '繁體中文'),
  ('vi', 'Tiếng Việt'), ('th', 'ไทย'), ('id', 'Bahasa Indonesia'), ('ms', 'Bahasa Melayu'), ('fil', 'Filipino'),
  ('my', 'မြန်မာ'), ('km', 'ខ្មែរ'), ('lo', 'ລາວ'), ('hi', 'हिन्दी'), ('uz', 'Oʻzbekcha'), ('kk', 'Қазақша'),
  ('mn', 'Монгол'), ('tr', 'Türkçe'), ('ru', 'Русский'), ('ar', 'العربية'), ('fa', 'فارسی'),
  ('es', 'Español'), ('pt', 'Português'), ('fr', 'Français'), ('it', 'Italiano'), ('de', 'Deutsch'),
  ('nl', 'Nederlands'), ('pl', 'Polski'), ('hu', 'Magyar'), ('el', 'Ελληνικά'),
];

/// 저장해 둔 코드(ja, zh_Hant) → Locale.
Locale localeOfCode(String code) {
  final p = code.split('_');
  return p.length > 1 ? Locale.fromSubtags(languageCode: p[0], scriptCode: p[1]) : Locale(p[0]);
}

String languageName(Locale l) {
  final code = l.scriptCode == 'Hant' ? 'zh_Hant' : l.languageCode;
  for (final (c, n) in appLanguages) {
    if (c == code) return n;
  }
  return 'English';
}
