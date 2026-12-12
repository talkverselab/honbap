import 'package:flutter/material.dart';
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
