import 'package:flutter/material.dart';

/// Grok 입체 고양이 그림(흰 바탕, `assets/illust/NN.jpg`, 원본 `design/grok/uxui/d3_NN.jpg`).
/// 01 온보딩 · 02 역할 · 03 위치/빈 목록 · 05 평가 유도 · 06 AI 추천 · 07 기록장 · 08 단골 지도 · 09 사장님 · 10 로딩.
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
