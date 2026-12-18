import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../data/store_repository.dart';
import '../l10n/l10n.dart';
import '../models/owner.dart';
import '../models/store.dart';

/// 사장님: 미리 찍어 둔 번호 QR 스티커를 내 가게에 연결한다.
/// 자리(문 / 테이블 번호)를 고르고 스티커를 찍는다 — 테이블 번호는 찍을 때마다 하나씩 올라가 연달아 붙일 수 있다.
class QrLinkScreen extends StatefulWidget {
  const QrLinkScreen({super.key, required this.repository, required this.store, this.linked = const []});
  final StoreRepository repository;
  final Store store;
  final List<QrRow> linked;

  @override
  State<QrLinkScreen> createState() => _QrLinkScreenState();
}

class _QrLinkScreenState extends State<QrLinkScreen> {
  final _scanner = MobileScannerController(formats: const [BarcodeFormat.qrCode]);
  final _code = TextEditingController();
  final _done = <String, String>{}; // code → label
  bool _door = true, _busy = false;
  int _table = 1;
  String? _last;

  @override
  void initState() {
    super.initState();
    for (final q in widget.linked) {
      _done[q.code] = q.label;
    }
    final tables = [for (final q in widget.linked) int.tryParse(q.label) ?? 0];
    if (widget.linked.any((q) => q.label == 'door')) _door = false;
    if (tables.isNotEmpty) _table = tables.reduce((a, b) => a > b ? a : b) + 1;
  }

  @override
  void dispose() {
    _scanner.dispose();
    _code.dispose();
    super.dispose();
  }

  String _where(String label) => label == 'door' ? context.l10n.qrDoor : context.l10n.qrTableN(label);

  Future<void> _link(String raw) async {
    final code = raw.replaceFirst(RegExp(r'^.*/q/', caseSensitive: false), '').toUpperCase().replaceAll(RegExp('[^A-Z0-9]'), '');
    if (_busy || code.length != 6 || code == _last) return;
    final l = context.l10n;
    final m = ScaffoldMessenger.of(context);
    final label = _door ? 'door' : '$_table';
    setState(() => _busy = true);
    try {
      await widget.repository.linkQr(code: code, storeId: widget.store.id, label: label);
      if (!mounted) return;
      setState(() {
        _last = code;
        _done[code] = label;
        _code.clear();
        if (_door) {
          _door = false;
        } else {
          _table++;
        }
      });
      m.showSnackBar(SnackBar(content: Text(l.qrLinked(_where(label), code))));
    } catch (_) {
      _last = code; // 같은 스티커를 계속 다시 보내지 않게
      m.showSnackBar(SnackBar(content: Text(l.qrFail)));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l.qrLink)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(widget.store.name, style: theme.textTheme.titleMedium),
          const SizedBox(height: 4),
          Text(l.qrIntro, style: theme.textTheme.bodySmall),
          const SizedBox(height: 12),
          Row(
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
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: SizedBox(
              height: 260,
              child: MobileScanner(
                controller: _scanner,
                onDetect: (c) {
                  final v = c.barcodes.isEmpty ? null : c.barcodes.first.rawValue;
                  if (v != null) _link(v);
                },
                errorBuilder: (_, _) => Container(color: Colors.black12, alignment: Alignment.center, child: const Icon(Icons.no_photography_outlined, size: 40)),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _code,
                  textCapitalization: TextCapitalization.characters,
                  maxLength: 6,
                  decoration: InputDecoration(labelText: l.qrCodeHint, counterText: ''),
                ),
              ),
              const SizedBox(width: 8),
              FilledButton(onPressed: _busy ? null : () { _last = null; _link(_code.text); }, child: Text(l.qrLinkManual)),
            ],
          ),
          const SizedBox(height: 16),
          if (_done.isEmpty) Text(l.qrNone, style: theme.textTheme.bodySmall),
          for (final e in _done.entries)
            ListTile(dense: true, contentPadding: EdgeInsets.zero, leading: const Icon(Icons.qr_code_2), title: Text(_where(e.value)), trailing: Text(e.key)),
        ],
      ),
    );
  }
}
