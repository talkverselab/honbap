import '../util/languages.dart';
import 'package:flutter/material.dart';

import 'package:shared_preferences/shared_preferences.dart';

import '../data/app_settings.dart';
import '../models/recommendation.dart';
import '../widgets/country_picker.dart';
import '../data/store_repository.dart';
import '../l10n/l10n.dart';
import '../util/layout.dart';
import 'owner_login_screen.dart';
import '../widgets/illust.dart';

/// 온보딩 다음 화면: 손님 / 사장님 고르기 + 언어. 사장님은 로그인·가입으로 이어진다.
class RoleScreen extends StatelessWidget {
  const RoleScreen({super.key, required this.repository, required this.onDone});

  final StoreRepository repository;
  final VoidCallback onDone;

  Future<void> _customer() async {
    await AppSettings.setRole('customer');
    final c = (await SharedPreferences.getInstance()).getString('country');
    if (c != null) repository.setProfile(Profile(country: c)).catchError((_) {});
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
          padding: pagePadding(context, 24, maxWidth: 560),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Align(alignment: Alignment.centerRight, child: LanguageMenu()),
              if (context.isEn) Padding(padding: const EdgeInsets.only(bottom: 8), child: _CountryField()),
              const Spacer(),
              const Illust(2, wide: true),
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
        for (final (c, n) in editionLanguages) PopupMenuItem(value: c, child: Text(n)),
      ],
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          const Icon(Icons.language, size: 20),
          const SizedBox(width: 4),
          Text(languageName(Localizations.localeOf(context))),
        ]),
      ),
    );
  }
}

/// 외국어 화면에서만: 국적 고르기(선택). 고른 값은 기기에 두었다가 손님으로 시작할 때 서버에 보낸다.
class _CountryField extends StatefulWidget {
  @override
  State<_CountryField> createState() => _CountryFieldState();
}

class _CountryFieldState extends State<_CountryField> {
  String? _v;

  @override
  void initState() {
    super.initState();
    SharedPreferences.getInstance().then((p) {
      if (mounted) setState(() => _v = p.getString('country'));
    });
  }

  @override
  Widget build(BuildContext context) => CountryPicker(
        key: ValueKey(_v),
        value: _v,
        onChanged: (v) async {
          (await SharedPreferences.getInstance()).setString('country', v);
          if (mounted) setState(() => _v = v);
        },
      );
}
