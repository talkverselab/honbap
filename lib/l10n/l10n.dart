import 'package:flutter/widgets.dart';

import 'app_localizations.dart';

export 'app_localizations.dart';

extension L10nX on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);

  /// 영어 화면인지(서버에 lang=en 을 보내고, 열거형 라벨을 영어로).
  bool get isEn => Localizations.localeOf(this).languageCode == 'en';
}
