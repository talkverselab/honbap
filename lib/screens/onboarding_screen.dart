import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../l10n/l10n.dart';
import 'role_screen.dart';

/// 첫 실행 안내: 캐릭터 + 혼밥 약속 3가지 + 위치 권한 설명. 한 번만 보여 준다. 다음은 손님/사장님 고르기.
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
    final l = context.l10n;
    final theme = Theme.of(context);
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
          child: Column(
            children: [
              const Align(alignment: Alignment.centerRight, child: LanguageMenu()),
              Expanded(
                child: ListView(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: Image.asset('assets/character/waving.jpg', height: 240, fit: BoxFit.cover, alignment: const Alignment(0, -0.4)),
                    ),
                    const SizedBox(height: 20),
                    Text(l.onboardTitle, style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w700)),
                    const SizedBox(height: 6),
                    Text(l.onboardSub, style: theme.textTheme.bodyMedium),
                    const SizedBox(height: 16),
                    _row(theme, Icons.event_seat, l.principleSeatTitle, l.principleSeatBody),
                    _row(theme, Icons.rice_bowl, l.principleMealTitle, l.principleMealBody),
                    _row(theme, Icons.sentiment_satisfied, l.principleRespectTitle, l.principleRespectBody),
                    const SizedBox(height: 16),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(color: theme.colorScheme.primaryContainer, borderRadius: BorderRadius.circular(12)),
                      child: Text(l.onboardLocation, style: theme.textTheme.bodySmall),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () => _finish(context),
                  child: Padding(padding: const EdgeInsets.symmetric(vertical: 12), child: Text(l.start)),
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
