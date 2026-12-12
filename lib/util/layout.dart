import 'package:flutter/widgets.dart';

/// 넓은 화면(아이패드·안드로이드 태블릿·펼친 폴더블/듀얼 화면) 기준 — 2026-12-12 빌드 26.
/// 폭 600 이상이면 넓은 배치(빌드 31: 720 → 600, 펼친 갤럭시 폴드가 기본 화면 크기에서 690 이라 폰 배치로 나왔음): 왼쪽 탭 레일, 찾기 탭은 지도와 목록을 나란히, 나머지 화면은 가운데 640 폭.
const double kWideBreakpoint = 600;

bool isWide(BuildContext context) => MediaQuery.sizeOf(context).width >= kWideBreakpoint;

/// 목록 화면 여백: 좁은 화면은 [base], 넓은 화면은 내용이 가운데 [maxWidth] 폭이 되도록 좌우를 늘린다.
EdgeInsets pagePadding(BuildContext context, double base, {double maxWidth = 640, double reserved = 0}) {
  final w = MediaQuery.sizeOf(context).width - reserved;
  final side = w > maxWidth + base * 2 ? (w - maxWidth) / 2 : base;
  return EdgeInsets.fromLTRB(side, base, side, base);
}
