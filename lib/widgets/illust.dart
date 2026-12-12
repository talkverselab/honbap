import 'package:flutter/material.dart';

/// 고양이 그림(`assets/illust/NN.jpg`) — 2026-12-12 빌드 25 부터 전부 새 2D 화풍(스타일 I, 원본 `design/grok/ux/uNN.jpg`).
/// 01 온보딩(u01) · 02 역할(u02) · 03 빈 목록(u03) · 05 평가 유도(u05) · 06 AI 추천(u06) · 07 기록장(u07) · 08 단골 지도(u08)
/// · 09 사장님 탭(u09) · 10 로딩(u10) · 11 검색 결과 없음(u12) · 12 사장님 로그인(u29) · 13 가게 등록(u18) · 14 스폰서 결제(u20).
class Illust extends StatelessWidget {
  const Illust(this.n, {super.key, this.height, this.wide = false, this.radius = 20});

  final int n;
  final double? height;

  /// 16:9 그림(01·02·06)을 가로로 꽉 채워 보여 줄 때.
  final bool wide;
  final double radius;

  String get _path => 'assets/illust/${n.toString().padLeft(2, '0')}.jpg';

  @override
  Widget build(BuildContext context) {
    final img = Image.asset(_path, height: wide ? null : height, fit: wide ? BoxFit.cover : BoxFit.contain);
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: ColoredBox(
        color: Colors.white,
        child: wide ? AspectRatio(aspectRatio: 16 / 9, child: img) : img,
      ),
    );
  }
}

/// 빈 화면: 그림 + 한 줄 안내 + (있으면) 다음 행동 버튼.
class EmptyState extends StatelessWidget {
  const EmptyState({super.key, required this.illust, required this.text, this.hint, this.actionLabel, this.actionIcon, this.onAction, this.size = 140});

  final int illust;
  final String text;
  final String? hint;
  final String? actionLabel;
  final IconData? actionIcon;
  final VoidCallback? onAction;
  final double size;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
      child: Column(
        children: [
          Illust(illust, height: size, radius: size / 2),
          const SizedBox(height: 12),
          Text(text, style: theme.textTheme.bodyMedium, textAlign: TextAlign.center),
          if (hint != null) ...[
            const SizedBox(height: 4),
            Text(hint!, style: theme.textTheme.bodySmall, textAlign: TextAlign.center),
          ],
          if (actionLabel != null && onAction != null) ...[
            const SizedBox(height: 12),
            FilledButton.tonalIcon(onPressed: onAction, icon: Icon(actionIcon ?? Icons.arrow_forward, size: 18), label: Text(actionLabel!)),
          ],
        ],
      ),
    );
  }
}
