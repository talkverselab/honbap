import 'dart:convert';
import 'dart:io' show Platform;
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show PlatformException;
import 'package:flutter_web_auth_2/flutter_web_auth_2.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';
import 'package:url_launcher/url_launcher.dart';

import '../data/api_store_repository.dart';
import '../data/app_settings.dart';
import '../data/auth.dart';
import '../data/store_repository.dart';
import '../l10n/l10n.dart';
import '../util/layout.dart';
import '../widgets/illust.dart';

/// 사장님 이메일 로그인·가입. 성공하면 true 를 돌려주고 역할을 owner 로 바꾼다.
class OwnerLoginScreen extends StatefulWidget {
  const OwnerLoginScreen({super.key, required this.repository});

  final StoreRepository repository;

  @override
  State<OwnerLoginScreen> createState() => _OwnerLoginScreenState();
}

class _OwnerLoginScreenState extends State<OwnerLoginScreen> {
  bool _signup = false;
  bool _busy = false;
  bool _hide = true;
  bool _agree = false;
  final _email = TextEditingController();
  final _pw = TextEditingController();
  final _name = TextEditingController();
  final _phone = TextEditingController();

  List<String> _providers = const [];

  bool get _ios => !kIsWeb && Platform.isIOS;

  @override
  void initState() {
    super.initState();
    widget.repository.authProviders().then((v) {
      if (mounted) setState(() => _providers = v);
    }).catchError((_) {});
  }

  /// 이 기기에 보여 줄 로그인 회사: 아이폰은 애플·구글, 안드로이드는 구글·네이버·카카오(서버에 키가 있는 것만).
  List<String> get _shown => [
        for (final p in _ios ? const ['apple', 'google'] : const ['google', 'naver', 'kakao'])
          if (p == 'apple' || _providers.contains(p)) p,
      ];

  Future<void> _social(String provider) async {
    final l = context.l10n;
    setState(() => _busy = true);
    try {
      final (String, dynamic) r;
      if (provider == 'apple') {
        final c = await SignInWithApple.getAppleIDCredential(scopes: [AppleIDAuthorizationScopes.email, AppleIDAuthorizationScopes.fullName]);
        final name = [c.familyName, c.givenName].whereType<String>().join(' ').trim();
        r = await widget.repository.socialLogin(provider: 'apple', idToken: c.identityToken ?? '', name: name.isEmpty ? null : name);
      } else {
        final rnd = Random.secure();
        final verifier = [for (var i = 0; i < 48; i++) rnd.nextInt(256).toRadixString(16).padLeft(2, '0')].join();
        final back = await FlutterWebAuth2.authenticate(
          url: widget.repository.oauthStartUrl(provider, sha256.convert(utf8.encode(verifier)).toString()),
          callbackUrlScheme: 'honbap',
        );
        final code = Uri.parse(back).queryParameters['code'];
        if (code == null) throw PlatformException(code: 'CANCELED');
        r = await widget.repository.oauthFinish(code: code, verifier: verifier);
      }
      await Auth.save(r.$1, r.$2);
      await AppSettings.setRole('owner');
      if (mounted) Navigator.pop(context, true);
    } on SignInWithAppleAuthorizationException catch (e) {
      if (mounted && e.code != AuthorizationErrorCode.canceled) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l.authFailed(e.message))));
    } on PlatformException catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.code == 'CANCELED' ? l.loginCancelled : l.authFailed(e.message ?? e.code))));
    } on ApiException catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.status == 429 ? l.tooMany : l.authFailed(e.message))));
    } catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l.authFailed('$e'))));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  static const _brand = {
    'apple': ('Apple', Color(0xFF000000), Color(0xFFFFFFFF), Icons.apple),
    'google': ('Google', Color(0xFFFFFFFF), Color(0xFF1F1F1F), Icons.g_mobiledata),
    'naver': ('Naver', Color(0xFF03C75A), Color(0xFFFFFFFF), Icons.north_east),
    'kakao': ('Kakao', Color(0xFFFEE500), Color(0xFF191600), Icons.chat_bubble),
  };

  Future<void> _submit() async {
    final l = context.l10n;
    final email = _email.text.trim(), pw = _pw.text;
    if (!email.contains('@') || pw.length < 8) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('${l.email} · ${l.password} (${l.passwordHint})')));
      return;
    }
    if (_signup && !_agree) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l.needAgree)));
      return;
    }
    setState(() => _busy = true);
    try {
      final (token, owner) = _signup
          ? await widget.repository.signup(email: email, password: pw, name: _name.text.trim(), phone: _phone.text.trim())
          : await widget.repository.login(email: email, password: pw);
      await Auth.save(token, owner);
      await AppSettings.setRole('owner');
      if (mounted) Navigator.pop(context, true);
    } on ApiException catch (e) {
      if (!mounted) return;
      final msg = e.status == 401 ? l.loginFailed : e.status == 409 ? l.emailExists : e.status == 429 ? l.tooMany : l.authFailed(e.message);
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
    } catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l.authFailed('$e'))));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(_signup ? l.ownerSignupTitle : l.ownerLoginTitle)),
      body: ListView(
        padding: pagePadding(context, 20, maxWidth: 420),
        children: [
          const Center(child: Illust(12, height: 150, radius: 75)),
          const SizedBox(height: 16),
          for (final p in _shown)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: FilledButton.icon(
                style: FilledButton.styleFrom(
                  backgroundColor: _brand[p]!.$2,
                  foregroundColor: _brand[p]!.$3,
                  side: p == 'google' ? BorderSide(color: theme.colorScheme.outlineVariant) : null,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                ),
                onPressed: _busy ? null : () => _social(p),
                icon: p == 'naver' ? const Text('N', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 18)) : Icon(_brand[p]!.$4, size: p == 'google' ? 28 : 20),
                label: Text(l.continueWith(context.isEn ? _brand[p]!.$1 : const {'apple': 'Apple', 'google': 'Google', 'naver': '네이버', 'kakao': '카카오'}[p]!)),
              ),
            ),
          if (_shown.isNotEmpty) ...[
            Text(l.socialAgree, style: theme.textTheme.bodySmall, textAlign: TextAlign.center),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Row(children: [const Expanded(child: Divider()), Padding(padding: const EdgeInsets.symmetric(horizontal: 12), child: Text(l.orEmail, style: theme.textTheme.bodySmall)), const Expanded(child: Divider())]),
            ),
          ],
          TextField(
            controller: _email, keyboardType: TextInputType.emailAddress, autocorrect: false,
            decoration: InputDecoration(labelText: l.email, border: const OutlineInputBorder()),
          ),
          const SizedBox(height: 10),
          TextField(
            controller: _pw, obscureText: _hide,
            decoration: InputDecoration(
              labelText: l.password, helperText: l.passwordHint, border: const OutlineInputBorder(),
              suffixIcon: IconButton(icon: Icon(_hide ? Icons.visibility_off : Icons.visibility), onPressed: () => setState(() => _hide = !_hide)),
            ),
          ),
          if (_signup) ...[
            const SizedBox(height: 10),
            TextField(controller: _name, decoration: InputDecoration(labelText: l.ownerName, border: const OutlineInputBorder())),
            const SizedBox(height: 10),
            TextField(controller: _phone, keyboardType: TextInputType.phone, decoration: InputDecoration(labelText: l.phone, border: const OutlineInputBorder())),
            const SizedBox(height: 8),
            Text(l.ownerTerms, style: theme.textTheme.bodySmall),
            CheckboxListTile(
              value: _agree,
              onChanged: (v) => setState(() => _agree = v ?? false),
              contentPadding: EdgeInsets.zero,
              controlAffinity: ListTileControlAffinity.leading,
              dense: true,
              title: Text(l.agreeTerms, style: theme.textTheme.bodyMedium),
            ),
            Wrap(
              children: [
                for (final (label, path) in [(l.termsOfUse, 'terms/'), (l.privacyPolicy, 'privacy/')])
                  TextButton(
                    onPressed: () => launchUrl(Uri.parse('https://honbob.app/${context.isEn ? 'en/' : ''}$path'), mode: LaunchMode.externalApplication),
                    child: Text(label, style: const TextStyle(decoration: TextDecoration.underline)),
                  ),
              ],
            ),
          ],
          const SizedBox(height: 20),
          FilledButton(
            onPressed: _busy ? null : _submit,
            child: Padding(padding: const EdgeInsets.symmetric(vertical: 12), child: Text(_signup ? l.signUp : l.signIn)),
          ),
          TextButton(
            onPressed: () => setState(() => _signup = !_signup),
            child: Text(_signup ? l.switchToLogin : l.switchToSignup),
          ),
        ],
      ),
    );
  }
}
