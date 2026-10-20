import 'package:flutter/material.dart';

/// 앱 기본 테마 — 캐릭터 시안 1(복숭아빛 바탕·아이보리·금빛 장식)과 4(연회색 시트·진회색 글씨) 톤.
/// `design/character/01_fullbody_hanbok.jpg`, `04_model_sheet.jpg` 참고.
abstract final class HonbapColors {
  static const peach = Color(0xFFF7E6DD); // 시안 1 바탕
  static const ivory = Color(0xFFFCF8F4); // 시안 1 옷·시안 4 털
  static const blush = Color(0xFFF2C4C0); // 볼 터치
  static const gold = Color(0xFFC9A66B); // 노리개·목걸이
  static const apricot = Color(0xFFE8833A); // 로고 주황(강조)
  static const sheetGray = Color(0xFFECEAE8); // 시안 4 바탕
  static const ink = Color(0xFF3D3936); // 시안 4 글씨
  static const inkSoft = Color(0xFF7A736E);
}

ThemeData honbapTheme() {
  const scheme = ColorScheme(
    brightness: Brightness.light,
    primary: HonbapColors.apricot,
    onPrimary: Colors.white,
    primaryContainer: HonbapColors.peach,
    onPrimaryContainer: HonbapColors.ink,
    secondary: HonbapColors.gold,
    onSecondary: Colors.white,
    secondaryContainer: Color(0xFFF3E8D3),
    onSecondaryContainer: HonbapColors.ink,
    tertiary: HonbapColors.blush,
    onTertiary: HonbapColors.ink,
    error: Color(0xFFB3261E),
    onError: Colors.white,
    surface: HonbapColors.ivory,
    onSurface: HonbapColors.ink,
    surfaceContainerHighest: HonbapColors.sheetGray,
    onSurfaceVariant: HonbapColors.inkSoft,
    outline: Color(0xFFBDB4AE),
    outlineVariant: Color(0xFFE4DBD5),
  );
  final base = ThemeData(colorScheme: scheme, useMaterial3: true);
  return base.copyWith(
    scaffoldBackgroundColor: HonbapColors.ivory,
    appBarTheme: const AppBarTheme(
      backgroundColor: HonbapColors.ivory,
      foregroundColor: HonbapColors.ink,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: false,
      titleTextStyle: TextStyle(color: HonbapColors.ink, fontSize: 20, fontWeight: FontWeight.w700),
    ),
    chipTheme: base.chipTheme.copyWith(
      backgroundColor: Colors.white,
      selectedColor: HonbapColors.peach,
      side: const BorderSide(color: Color(0xFFE4DBD5)),
      labelStyle: const TextStyle(color: HonbapColors.ink),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      showCheckmark: false,
    ),
    dividerTheme: const DividerThemeData(color: Color(0xFFEFE7E1)),
    listTileTheme: const ListTileThemeData(tileColor: Colors.transparent),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: HonbapColors.apricot,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: HonbapColors.ink,
        side: const BorderSide(color: HonbapColors.gold),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    ),
    progressIndicatorTheme: const ProgressIndicatorThemeData(color: HonbapColors.apricot),
    textTheme: base.textTheme.apply(bodyColor: HonbapColors.ink, displayColor: HonbapColors.ink),
  );
}
