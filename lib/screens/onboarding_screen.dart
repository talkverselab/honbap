import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// 첫 실행 안내: 캐릭터 + 혼밥 약속 3가지 + 위치 권한 설명. 한 번만 보여 준다.
class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key, required this.onDone});

  final VoidCallback onDone;

  static Future<bool> needed() async {
    final p = await SharedPreferences.getInstance();
    return p.getBool('onboarded') != true;
  }

  Future<void> _finish(BuildContext context) async {
    final p = await SharedPreferences.getInstance();
    await p.setBool('onboarded', true);
    try {
      var perm = await Geolocator.checkPermission();
      if (perm == LocationPermission.denied) await Geolocator.requestPermission();
    } catch (_) {}
    onDone();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
          child: Column(
            children: [
              Expanded(
                child: ListView(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: Image.asset('assets/character/waving.jpg', height: 260, fit: BoxFit.cover, alignment: const Alignment(0, -0.4)),
                    ),
                    const SizedBox(height: 20),
                    Text('혼자 가도 편한 가게만', style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w700)),
                    const SizedBox(height: 6),
                    Text('혼술혼밥에 뜨는 가게는 이 세 가지를 약속했어요.', style: theme.textTheme.bodyMedium),
                    const SizedBox(height: 16),
                    _row(theme, Icons.event_seat, '어느 자리든', '1인 손님도 빈자리라면 2인석·4인석에 앉을 수 있어요. 합석을 부탁할 수 있는 가게는 미리 알려요.'),
                    _row(theme, Icons.rice_bowl, '1인분도 제대로', '1인분 주문을 받아요. 반찬이 줄어드는 가게는 미리 알려요.'),
                    _row(theme, Icons.sentiment_satisfied, '눈치 없이', '재촉하거나 자리를 옮기라고 하지 않아요.'),
                    const SizedBox(height: 16),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(color: theme.colorScheme.primaryContainer, borderRadius: BorderRadius.circular(12)),
                      child: Text(
                        '위치 권한을 허용하면 근처 가게를 추천하고, 가게에 10분 넘게 머물면 "간 곳"으로 자동 기록해요. '
                        '기록은 내 기록장에서 언제든 지울 수 있어요.',
                        style: theme.textTheme.bodySmall,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () => _finish(context),
                  child: const Padding(padding: EdgeInsets.symmetric(vertical: 12), child: Text('시작하기')),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _row(ThemeData theme, IconData icon, String title, String body) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: theme.colorScheme.primary),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [Text(title, style: theme.textTheme.titleSmall), Text(body, style: theme.textTheme.bodySmall)],
              ),
            ),
          ],
        ),
      );
}
