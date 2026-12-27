import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

import '../data/app_settings.dart';
import '../data/store_repository.dart';
import '../l10n/l10n.dart';
import '../models/owner.dart';
import '../models/store.dart';
import '../theme.dart';
import '../util/languages.dart';
import '../util/layout.dart';
import 'qr_make_screen.dart';

/// 사장님: 내 가게 메뉴(상품)를 넣고, 손님에게 외국어로 어떻게 보이는지 확인한다.
/// 저장하면 서버가 음식 사전에서 이름을 찾아 번역을 붙인다. 못 찾은 메뉴는 영어 이름을 직접 넣을 수 있다.
class MenuEditScreen extends StatefulWidget {
  const MenuEditScreen({super.key, required this.repository, required this.store});
  final StoreRepository repository;
  final Store store;

  @override
  State<MenuEditScreen> createState() => _MenuEditScreenState();
}

class _MenuEditScreenState extends State<MenuEditScreen> {
  List<OwnerMenu> _items = [];
  List<QrRow> _codes = [];
  bool _loading = true, _saving = false, _dirty = false, _failed = false;
  late String _lang;

  @override
  void initState() {
    super.initState();
    final l = AppSettings.locale.value ?? WidgetsBinding.instance.platformDispatcher.locale;
    final code = l.scriptCode == 'Hant' ? 'zh_Hant' : l.languageCode;
    _lang = code == 'ko' || !appLanguages.any((x) => x.$1 == code) ? 'en' : code;
    _load();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _failed = false;
    });
    try {
      final s = await widget.repository.ownerMenus(widget.store.id, lang: _lang);
      if (!mounted) return;
      setState(() {
        _items = s.items;
        _codes = s.codes;
        _dirty = false;
      });
    } catch (_) {
      if (mounted) setState(() => _failed = true);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _save() async {
    final l = context.l10n;
    final m = ScaffoldMessenger.of(context);
    setState(() => _saving = true);
    try {
      final s = await widget.repository.saveOwnerMenus(widget.store.id, _items, lang: _lang);
      if (!mounted) return;
      setState(() {
        _items = s.items;
        _codes = s.codes;
        _dirty = false;
      });
      m.showSnackBar(SnackBar(content: Text(l.menuSaved)));
    } catch (e) {
      m.showSnackBar(SnackBar(content: Text(l.menuSaveFail('$e'))));
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<void> _edit([int? index]) async {
    final r = await showModalBottomSheet<Object>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => _MenuForm(item: index == null ? null : _items[index]),
    );
    if (r == null || !mounted) return;
    setState(() {
      if (r is OwnerMenu) {
        if (index == null) {
          _items = [..._items, r];
        } else {
          _items = [..._items]..[index] = r;
        }
      } else if (index != null) {
        _items = [..._items]..removeAt(index);
      }
      _dirty = true;
    });
  }

  /// 메뉴판은 QR 주소로 열린다 — QR 이 없으면 먼저 만들게 한다.
  Future<void> _open({required bool print}) async {
    final l = context.l10n;
    if (_codes.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l.menuNeedQr)));
      await _makeQr();
      if (_codes.isEmpty) return;
    }
    final code = _codes.firstWhere((q) => q.label == 'door', orElse: () => _codes.first).code;
    final lang = _lang.replaceAll('_', '-');
    final three = <String>{if (_lang != 'ko') lang, 'en', 'zh', 'ja'}.take(3).join(',');
    await launchUrl(Uri.parse(print ? 'https://honbob.app/q/$code/print?l=$three' : 'https://honbob.app/q/$code?l=$lang'), mode: LaunchMode.externalApplication);
  }

  Future<void> _makeQr() async {
    await Navigator.push(context, MaterialPageRoute<void>(builder: (_) => QrMakeScreen(repository: widget.repository, store: widget.store)));
    if (!mounted) return;
    try {
      final s = await widget.repository.ownerMenus(widget.store.id, lang: _lang);
      if (mounted) setState(() => _codes = s.codes);
    } catch (_) {}
  }

  (String, Color) _how(String how) {
    final l = context.l10n;
    return switch (how) {
      'dict' => (l.menuHowDict, const Color(0xFF15803D)),
      'owner' => (l.menuHowOwner, const Color(0xFF1D4ED8)),
      'part' => (l.menuHowPart, HonbapColors.apricotDeep),
      'roman' => (l.menuHowRoman, const Color(0xFFB91C1C)),
      _ => ('', HonbapColors.inkSoft),
    };
  }

  String _won(int v) => '₩${v.toString().replaceAllMapped(RegExp(r'\B(?=(\d{3})+$)'), (_) => ',')}';

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return PopScope(
      canPop: !_dirty,
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop) return;
        final nav = Navigator.of(context);
        final r = await showDialog<String>(
          context: context,
          builder: (c) => AlertDialog(
            content: Text(l.menuUnsaved),
            actions: [
              TextButton(onPressed: () => Navigator.pop(c, 'leave'), child: Text(MaterialLocalizations.of(c).closeButtonLabel)),
              FilledButton(onPressed: () => Navigator.pop(c, 'save'), child: Text(l.menuSave)),
            ],
          ),
        );
        if (r == 'save') {
          await _save();
          if (_dirty) return; // 저장 실패 — 화면에 남는다
        } else if (r != 'leave') {
          return;
        }
        if (mounted) setState(() => _dirty = false);
        nav.pop();
      },
      child: _body(context),
    );
  }

  Widget _body(BuildContext context) {
    final l = context.l10n;
    final theme = Theme.of(context);
    final needsHelp = _items.any((i) => i.how == 'part' || i.how == 'roman');
    return Scaffold(
      appBar: AppBar(title: Text(l.menuManage)),
      floatingActionButton: _loading || _failed ? null : FloatingActionButton.extended(onPressed: _edit, icon: const Icon(Icons.add), label: Text(l.menuAdd)),
      bottomNavigationBar: _loading || _failed
          ? null
          : SafeArea(
              child: Padding(
                padding: pagePadding(context, 16).copyWith(top: 8, bottom: 12),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (_dirty)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Text(l.menuUnsaved, style: theme.textTheme.bodySmall?.copyWith(color: HonbapColors.apricotDeep)),
                      ),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton(
                        onPressed: _saving || !_dirty ? null : _save,
                        child: _saving ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2)) : Text(l.menuSave),
                      ),
                    ),
                  ],
                ),
              ),
            ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _failed
              ? Center(child: TextButton.icon(onPressed: _load, icon: const Icon(Icons.refresh), label: Text(l.retry)))
              : ListView(
                  padding: pagePadding(context, 16).copyWith(top: 12, bottom: 96),
                  children: [
                    Text(widget.store.name, style: theme.textTheme.titleMedium),
                    const SizedBox(height: 4),
                    Text(l.menuIntro, style: theme.textTheme.bodySmall),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<String>(
                      initialValue: _lang,
                      isExpanded: true,
                      decoration: InputDecoration(labelText: l.menuPreviewLang),
                      items: [
                        for (final (code, name) in appLanguages)
                          if (code != 'ko') DropdownMenuItem(value: code, child: Text(name)),
                      ],
                      onChanged: _dirty
                          ? null
                          : (v) {
                              if (v == null) return;
                              _lang = v;
                              _load();
                            },
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      children: [
                        OutlinedButton.icon(onPressed: _dirty ? null : () => _open(print: false), icon: const Icon(Icons.restaurant_menu, size: 18), label: Text(l.menuOpenGuest)),
                        OutlinedButton.icon(onPressed: _dirty ? null : () => _open(print: true), icon: const Icon(Icons.print_outlined, size: 18), label: Text(l.menuOpenPrint)),
                        OutlinedButton.icon(onPressed: _makeQr, icon: const Icon(Icons.qr_code_2, size: 18), label: Text(l.qrMake)),
                      ],
                    ),
                    if (needsHelp)
                      Padding(
                        padding: const EdgeInsets.only(top: 10),
                        child: Text(l.menuHowHelp, style: theme.textTheme.bodySmall?.copyWith(color: HonbapColors.apricotDeep)),
                      ),
                    const SizedBox(height: 8),
                    if (_items.isEmpty) Padding(padding: const EdgeInsets.symmetric(vertical: 32), child: Center(child: Text(l.menuEmpty, style: theme.textTheme.bodyMedium))),
                    for (var i = 0; i < _items.length; i++) _row(i, theme),
                  ],
                ),
    );
  }

  Widget _row(int i, ThemeData theme) {
    final l = context.l10n;
    final m = _items[i];
    final (label, color) = _how(m.how);
    return Card(
      margin: const EdgeInsets.only(top: 8),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () => _edit(i),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(14, 12, 6, 12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(m.name, style: theme.textTheme.titleSmall),
                    if (m.local.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(top: 3),
                        child: Text(m.local, style: theme.textTheme.bodyMedium),
                      ),
                    const SizedBox(height: 6),
                    Wrap(
                      spacing: 6,
                      runSpacing: 4,
                      children: [
                        if (label.isNotEmpty) _tag(label, color),
                        if (m.isSoloMain) _tag(l.menuSolo, HonbapColors.apricotDeep),
                        if (m.isSide) _tag(l.menuSide, HonbapColors.inkSoft),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Text(_won(m.price), style: theme.textTheme.titleSmall),
              Column(
                children: [
                  IconButton(
                    visualDensity: VisualDensity.compact,
                    onPressed: i == 0 ? null : () => setState(() { final x = [..._items]; x.insert(i - 1, x.removeAt(i)); _items = x; _dirty = true; }),
                    icon: const Icon(Icons.keyboard_arrow_up),
                  ),
                  IconButton(
                    visualDensity: VisualDensity.compact,
                    onPressed: i == _items.length - 1 ? null : () => setState(() { final x = [..._items]; x.insert(i + 1, x.removeAt(i)); _items = x; _dirty = true; }),
                    icon: const Icon(Icons.keyboard_arrow_down),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _tag(String s, Color c) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
        decoration: BoxDecoration(border: Border.all(color: c), borderRadius: BorderRadius.circular(999)),
        child: Text(s, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: c)),
      );
}

/// 메뉴 한 줄 넣기·고치기. 돌려주는 값: OwnerMenu(저장) 또는 false(삭제).
class _MenuForm extends StatefulWidget {
  const _MenuForm({this.item});
  final OwnerMenu? item;

  @override
  State<_MenuForm> createState() => _MenuFormState();
}

class _MenuFormState extends State<_MenuForm> {
  late final _name = TextEditingController(text: widget.item?.name ?? '');
  late final _price = TextEditingController(text: widget.item == null ? '' : '${widget.item!.price}');
  late final _en = TextEditingController(text: widget.item?.en ?? '');
  late bool _solo = widget.item?.isSoloMain ?? true;
  late bool _side = widget.item?.isSide ?? false;
  bool _bad = false;

  @override
  void dispose() {
    _name.dispose();
    _price.dispose();
    _en.dispose();
    super.dispose();
  }

  void _done() {
    final name = _name.text.trim();
    final price = int.tryParse(_price.text.trim());
    if (name.isEmpty || price == null) {
      setState(() => _bad = true);
      return;
    }
    Navigator.pop(context, OwnerMenu(name: name, price: price, isSoloMain: _solo && !_side, isSide: _side, en: _en.text.trim()));
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Padding(
      padding: EdgeInsets.fromLTRB(16, 0, 16, 16 + MediaQuery.viewInsetsOf(context).bottom),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(widget.item == null ? l.menuAdd : l.menuEdit, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 12),
            TextField(controller: _name, maxLength: 40, autofocus: widget.item == null, decoration: InputDecoration(labelText: l.menuName, counterText: '')),
            const SizedBox(height: 10),
            TextField(
              controller: _price,
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(8)],
              decoration: InputDecoration(labelText: l.menuPrice),
            ),
            const SizedBox(height: 10),
            TextField(controller: _en, maxLength: 60, decoration: InputDecoration(labelText: l.menuEnName, helperText: l.menuEnHint, helperMaxLines: 2, counterText: '')),
            SwitchListTile(contentPadding: EdgeInsets.zero, title: Text(l.menuSolo), value: _solo && !_side, onChanged: _side ? null : (v) => setState(() => _solo = v)),
            SwitchListTile(contentPadding: EdgeInsets.zero, title: Text(l.menuSide), value: _side, onChanged: (v) => setState(() => _side = v)),
            if (_bad) Padding(padding: const EdgeInsets.only(bottom: 8), child: Text(l.menuBadInput, style: const TextStyle(color: Color(0xFFB91C1C)))),
            Row(
              children: [
                if (widget.item != null) TextButton(onPressed: () => Navigator.pop(context, false), child: Text(l.menuDelete, style: const TextStyle(color: Color(0xFFB91C1C)))),
                const Spacer(),
                TextButton(onPressed: () => Navigator.pop(context), child: Text(l.cancel)),
                const SizedBox(width: 8),
                FilledButton(onPressed: _done, child: Text(l.menuDone)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
