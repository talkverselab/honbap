import 'package:flutter/material.dart';

import '../data/app_settings.dart';
import '../data/store_repository.dart';
import '../l10n/l10n.dart';
import 'owner_login_screen.dart';

/// 온보딩 다음 화면: 손님 / 사장님 고르기 + 언어. 사장님은 로그인·가입으로 이어진다.
class RoleScreen extends StatelessWidget {
  const RoleScreen({super.key, required this.repository, required this.onDone});

  final StoreRepository repository;
  final VoidCallback onDone;

  Future<void> _customer() async {
    await AppSettings.setRole('customer');
    onDone();
  }

  Future<void> _owner(BuildContext context) async {
    final ok = await Navigator.of(context).push<bool>(MaterialPageRoute(builder: (_) => OwnerLoginScreen(repository: repository)));
    if (ok == true) onDone();
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final theme = Theme.of(context);
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Align(alignment: Alignment.centerRight, child: LanguageMenu()),
              const Spacer(),
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.asset('assets/character/face_happy.jpg', height: 180, fit: BoxFit.cover, alignment: const Alignment(0, -0.3)),
              ),
              const SizedBox(height: 20),
              Text(l.roleTitle, style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w700), textAlign: TextAlign.center),
              const SizedBox(height: 24),
              _choice(context, Icons.restaurant, l.roleCustomer, l.roleCustomerBody, _customer, filled: true),
              const SizedBox(height: 12),
              _choice(context, Icons.storefront, l.roleOwner, l.roleOwnerBody, () => _owner(context)),
              const Spacer(flex: 2),
            ],
          ),
        ),
      ),
    );
  }

  Widget _choice(BuildContext context, IconData icon, String title, String body, VoidCallback onTap, {bool filled = false}) {
    final scheme = Theme.of(context).colorScheme;
    return Material(
      color: filled ? scheme.primaryContainer : scheme.surfaceContainerHighest,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Icon(icon, size: 32, color: scheme.primary),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: Theme.of(context).textTheme.titleMedium),
                    const SizedBox(height: 2),
                    Text(body, style: Theme.of(context).textTheme.bodySmall),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right),
            ],
          ),
        ),
      ),
    );
  }
}

/// 언어 고르기(기기 설정 / 한국어 / English). 어디서든 쓸 수 있는 작은 메뉴.
class LanguageMenu extends StatelessWidget {
  const LanguageMenu({super.key});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return PopupMenuButton<String>(
      tooltip: l.language,
      onSelected: (v) => AppSettings.setLocale(v == 'system' ? null : v),
      itemBuilder: (_) => [
        PopupMenuItem(value: 'system', child: Text(l.langSystem)),
        PopupMenuItem(value: 'ko', child: Text(l.langKo)),
        PopupMenuItem(value: 'en', child: Text(l.langEn)),
      ],
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          const Icon(Icons.language, size: 20),
          const SizedBox(width: 4),
          Text(context.isEn ? 'EN' : '한국어'),
        ]),
      ),
    );
  }
}
