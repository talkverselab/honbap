import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

import '../util/layout.dart';
import '../data/store_repository.dart';
import '../l10n/l10n.dart';
import '../models/owner.dart';
import '../models/store.dart';

/// 사장님: 스티커를 받지 않아도 내 가게 QR 을 직접 만든다(문·테이블마다 하나씩).
/// 손님이 찍으면 honbob.app/q/<번호> 의 외국어 메뉴판이 열린다.
class QrMakeScreen extends StatefulWidget {
  const QrMakeScreen({super.key, required this.repository, required this.store});
  final StoreRepository repository;
  final Store store;

  @override
  State<QrMakeScreen> createState() => _QrMakeScreenState();
}

class _QrMakeScreenState extends State<QrMakeScreen> {
  List<QrRow> _codes = [];
  bool _loading = true, _busy = false, _door = true, _failed = false;
  int _table = 1;
  String? _show;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    _failed = false;
    try {
      final s = await widget.repository.ownerMenus(widget.store.id, lang: 'en');
      if (!mounted) return;
      _codes = s.codes;
      _next();
      if (_codes.isNotEmpty) _show ??= _codes.first.code;
    } catch (_) {
      _failed = true; // 목록을 못 불러왔는데 "없다"고 보이면 같은 QR 을 또 만들게 된다
    }
    if (mounted) setState(() => _loading = false);
  }

  void _next() {
    _door = !_codes.any((q) => q.label == 'door');
    final t = [for (final q in _codes) int.tryParse(q.label) ?? 0];
    _table = t.isEmpty ? 1 : t.reduce((a, b) => a > b ? a : b) + 1;
  }

  String _where(String label) => label == 'door' ? context.l10n.qrDoor : context.l10n.qrTableN(label);
  String _url(String code) => 'https://honbob.app/q/$code';

  Future<void> _make() async {
    final l = context.l10n;
    final m = ScaffoldMessenger.of(context);
    final label = _door ? 'door' : '$_table';
    setState(() => _busy = true);
    try {
      final code = await widget.repository.createQr(storeId: widget.store.id, label: label);
      if (!mounted) return;
      setState(() {
        _codes = [..._codes, QrRow(code: code, storeId: widget.store.id, label: label, scans: 0, scans30: 0)];
        _show = code;
        _next();
      });
    } catch (_) {
      m.showSnackBar(SnackBar(content: Text(l.qrMakeFail)));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final theme = Theme.of(context);
    final shown = _show == null ? null : _codes.where((q) => q.code == _show).firstOrNull;
    return Scaffold(
      appBar: AppBar(title: Text(l.qrMake)),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: pagePadding(context, 16),
              children: [
                Text(widget.store.name, style: theme.textTheme.titleMedium),
                const SizedBox(height: 4),
                Text(l.qrMakeIntro, style: theme.textTheme.bodySmall),
                const SizedBox(height: 12),
                Wrap(
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    ChoiceChip(label: Text(l.qrDoor), selected: _door, onSelected: (_) => setState(() => _door = true)),
                    const SizedBox(width: 8),
                    ChoiceChip(label: Text(l.qrTableN('$_table')), selected: !_door, onSelected: (_) => setState(() => _door = false)),
                    if (!_door) ...[
                      IconButton(onPressed: _table > 1 ? () => setState(() => _table--) : null, icon: const Icon(Icons.remove_circle_outline)),
                      IconButton(onPressed: () => setState(() => _table++), icon: const Icon(Icons.add_circle_outline)),
                    ],
                  ],
                ),
                const SizedBox(height: 8),
                FilledButton.icon(
                  onPressed: _busy || _failed ? null : _make,
                  icon: const Icon(Icons.qr_code_2),
                  label: Text(l.qrMakeButton(_where(_door ? 'door' : '$_table'))),
                ),
                if (shown != null) ...[
                  const SizedBox(height: 20),
                  Center(
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: theme.dividerColor)),
                      child: QrImageView(data: _url(shown.code), size: 220, backgroundColor: Colors.white),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Center(child: Text('${_where(shown.label)} · ${shown.code}', style: theme.textTheme.titleSmall)),
                  Center(child: Text(_url(shown.code).replaceFirst('https://', ''), style: theme.textTheme.bodySmall)),
                  const SizedBox(height: 8),
                  Wrap(
                    alignment: WrapAlignment.center,
                    spacing: 8,
                    children: [
                      OutlinedButton.icon(
                        onPressed: () => launchUrl(Uri.parse('${_url(shown.code)}/qr.svg'), mode: LaunchMode.externalApplication),
                        icon: const Icon(Icons.open_in_new, size: 18),
                        label: Text(l.qrOpenImage),
                      ),
                      OutlinedButton.icon(
                        onPressed: () async {
                          final m = ScaffoldMessenger.of(context);
                          await Clipboard.setData(ClipboardData(text: _url(shown.code)));
                          m.showSnackBar(SnackBar(content: Text(l.qrCopied)));
                        },
                        icon: const Icon(Icons.copy, size: 18),
                        label: Text(l.qrCopy),
                      ),
                    ],
                  ),
                ],
                const SizedBox(height: 16),
                if (_failed) ...[
                  Text(l.loadFailed, style: theme.textTheme.bodySmall),
                  Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: TextButton(onPressed: () { setState(() => _loading = true); _load(); }, child: Text(l.retry)),
                  ),
                ] else if (_codes.isEmpty)
                  Text(l.qrMadeNone, style: theme.textTheme.bodySmall),
                for (final q in _codes)
                  ListTile(
                    dense: true,
                    contentPadding: EdgeInsets.zero,
                    selected: q.code == _show,
                    leading: const Icon(Icons.qr_code_2),
                    title: Text(_where(q.label)),
                    trailing: Text(q.code),
                    onTap: () => setState(() => _show = q.code),
                  ),
              ],
            ),
    );
  }
}
