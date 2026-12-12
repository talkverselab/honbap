import 'package:flutter/widgets.dart';

import 'app_localizations.dart';

export 'app_localizations.dart';

extension L10nX on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);

  /// 한국어 화면인지.
  bool get isKo => Localizations.localeOf(this).languageCode == 'ko';

  /// 영어 자료를 쓸 화면인지 = 한국어가 아닌 모든 언어.
  /// 서버 문구(추천 이유·배지·장소 종류)·정책 페이지·상품 이름은 한국어/영어만 있으므로
  /// 한국어가 아니면 영어(lang=en, honbob.app/en/)를 보여 준다. 화면 문구는 ARB 로 각 언어.
  bool get isEn => !isKo;
}
