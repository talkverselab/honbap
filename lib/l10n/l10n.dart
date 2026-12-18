import 'package:flutter/widgets.dart';

import 'app_localizations.dart';

export 'app_localizations.dart';

extension L10nX on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);

  /// 한국어가 아닌 화면인지(서버에 lang=en 을 보내고, 가게 이름·열거형 라벨을 로마자·영어로).
  /// 이름은 영어판만 있던 때의 것 — 지금은 한국어 밖의 모든 언어.
  bool get isEn => Localizations.localeOf(this).languageCode != 'ko';
}
