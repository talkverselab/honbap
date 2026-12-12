import 'package:flutter/material.dart';

/// 앱 기본 테마 — 2026-11-25 사용자 선택 「3안 쿨 오프화이트」(Grok 추천 3안 중, 비교 `design/theme/palette_compare.png`).
/// 베이지·아이보리 톤이 촌스럽다는 의견으로 교체: 살짝 푸른 회색 바탕 + 흰 카드 + 진회색 글자, 강조는 로고 주황 그대로.
abstract final class HonbapColors {
  static const apricot = Color(0xFFF4801C); // 앱 아이콘 주황(강조, 2026-12-12 빌드 27 — 아이콘 원의 색과 똑같이)
  static const apricotDeep = Color(0xFFC25E00); // 글자로 쓰는 진한 주황(바탕 위 대비 4.5:1 이상 — 글자 단추·링크)
  static const apricotSoft = Color(0xFFFFE8D2); // 주황 옅은 배경(태그·선택 칩)
  static const bg = Color(0xFFF5F6F8); // 화면 바탕
  static const card = Color(0xFFFFFFFF); // 카드·시트
  static const ink = Color(0xFF1F2937); // 글자
  static const inkSoft = Color(0xFF6B7280); // 보조 글자
  static const line = Color(0xFFE5E7EB); // 구분선·테두리
  static const lineStrong = Color(0xFFD1D5DB);
  static const fill = Color(0xFFF3F4F6); // 옅은 채움(입력칸·빈 막대)
}

ThemeData honbapTheme() {
  const scheme = ColorScheme(
    brightness: Brightness.light,
    primary: HonbapColors.apricot,
    onPrimary: Colors.white,
    primaryContainer: HonbapColors.apricotSoft,
    onPrimaryContainer: Color(0xFF7A3600),
    secondary: Color(0xFF4B5563),
    onSecondary: Colors.white,
    secondaryContainer: HonbapColors.fill,
    onSecondaryContainer: HonbapColors.ink,
    tertiary: Color(0xFF6B7280),
    onTertiary: Colors.white,
    error: Color(0xFFB3261E),
    onError: Colors.white,
    surface: HonbapColors.card,
    onSurface: HonbapColors.ink,
    surfaceContainerLowest: HonbapColors.card,
    surfaceContainerLow: HonbapColors.card,
    surfaceContainer: HonbapColors.card,
    surfaceContainerHigh: HonbapColors.fill,
    surfaceContainerHighest: HonbapColors.fill,
    onSurfaceVariant: HonbapColors.inkSoft,
    outline: HonbapColors.lineStrong,
    outlineVariant: HonbapColors.line,
  );
  final base = ThemeData(colorScheme: scheme, useMaterial3: true);
  return base.copyWith(
    scaffoldBackgroundColor: HonbapColors.bg,
    appBarTheme: const AppBarTheme(
      backgroundColor: HonbapColors.bg,
      foregroundColor: HonbapColors.ink,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: false,
      titleTextStyle: TextStyle(color: HonbapColors.ink, fontSize: 20, fontWeight: FontWeight.w700),
    ),
    cardTheme: CardThemeData(
      color: HonbapColors.card,
      elevation: 0,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: const BorderSide(color: HonbapColors.line),
      ),
    ),
    chipTheme: base.chipTheme.copyWith(
      backgroundColor: HonbapColors.card,
      selectedColor: HonbapColors.apricotSoft,
      side: const BorderSide(color: HonbapColors.line),
      labelStyle: const TextStyle(color: HonbapColors.ink),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      showCheckmark: false,
    ),
    navigationBarTheme: const NavigationBarThemeData(
      backgroundColor: HonbapColors.card,
      surfaceTintColor: Colors.transparent,
      indicatorColor: HonbapColors.apricotSoft,
    ),
    inputDecorationTheme: const InputDecorationTheme(
      filled: true,
      fillColor: HonbapColors.card,
    ),
    dividerTheme: const DividerThemeData(color: HonbapColors.line),
    listTileTheme: const ListTileThemeData(tileColor: Colors.transparent),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: HonbapColors.apricot,
        foregroundColor: Colors.white,
        textStyle: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    ),
    textButtonTheme: TextButtonThemeData(style: TextButton.styleFrom(foregroundColor: HonbapColors.apricotDeep)),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: HonbapColors.ink,
        backgroundColor: HonbapColors.card,
        side: const BorderSide(color: HonbapColors.lineStrong),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    ),
    progressIndicatorTheme: const ProgressIndicatorThemeData(color: HonbapColors.apricot),
    textTheme: base.textTheme.apply(bodyColor: HonbapColors.ink, displayColor: HonbapColors.ink),
  );
}
