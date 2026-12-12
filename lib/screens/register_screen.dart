import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../data/store_repository.dart';
import '../l10n/l10n.dart';
import '../util/layout.dart';
import '../widgets/illust.dart';
import '../models/recommendation.dart';
import '../models/store.dart';

/// 사장님 직접 등록. 사업자등록증 사진만 올리면 M4 워커가 애플 비전으로 읽고
/// 국세청 상태·진위조회와 맞춰 바로 승인한다(사람 확인 없음). 로그인한 사장님이면 가게가 계정에 연결된다.
class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key, required this.repository});

  final StoreRepository repository;

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _name = TextEditingController();
  final _phone = TextEditingController();
  final _shareNote = TextEditingController();
  final _soloNote = TextEditingController();
  StoreKind _kind = StoreKind.honbap;
  final Set<Cuisine> _cuisines = {};
  final Set<Drink> _drinks = {};
  SharePolicy _share = SharePolicy.never;
  Uint8List? _bizDoc;
  final List<Uint8List> _menus = [];
  bool _busy = false;
  final _picker = ImagePicker();
  List<RegistrationStatus> _mine = [];

  @override
  void initState() {
    super.initState();
    widget.repository.myRegistrations().then((v) {
      if (mounted) setState(() => _mine = v);
    });
  }

  Future<Uint8List?> _pick(ImageSource src) async {
    final x = await _picker.pickImage(source: src, imageQuality: 85, maxWidth: 2000);
    return x?.readAsBytes();
  }

  Future<void> _pickBiz() async {
    final src = await _askSource();
    if (src == null) return;
    final b = await _pick(src);
    if (b != null) setState(() => _bizDoc = b);
  }

  Future<void> _pickMenu() async {
    final src = await _askSource();
    if (src == null) return;
    final b = await _pick(src);
    if (b != null) setState(() => _menus.add(b));
  }

  Future<ImageSource?> _askSource() => showModalBottomSheet<ImageSource>(
        context: context,
        builder: (ctx) => SafeArea(
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            ListTile(leading: const Icon(Icons.photo_camera), title: Text(ctx.l10n.takePhoto), onTap: () => Navigator.pop(ctx, ImageSource.camera)),
            ListTile(leading: const Icon(Icons.photo_library), title: Text(ctx.l10n.fromGallery), onTap: () => Navigator.pop(ctx, ImageSource.gallery)),
          ]),
        ),
      );

  Future<void> _submit() async {
    final l = context.l10n;
    if (_name.text.trim().isEmpty || _bizDoc == null) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l.needNameAndDoc)));
      return;
    }
    setState(() => _busy = true);
    try {
      await widget.repository.register(
        name: _name.text.trim(),
        phone: _phone.text.trim(),
        kind: _kind,
        cuisines: _cuisines,
        drinks: _drinks,
        sharePolicy: _share,
        shareNote: _shareNote.text.trim(),
        soloNote: _soloNote.text.trim(),
        bizDoc: _bizDoc!,
        menuPhotos: _menus,
      );
      if (!mounted) return;
      await showDialog<void>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: Text(l.accepted),
          content: Text(l.acceptedBody),
          actions: [TextButton(onPressed: () => Navigator.pop(ctx), child: Text(l.confirm))],
        ),
      );
      if (mounted) Navigator.pop(context);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l.registerFailed('$e'))));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l.registerTitle)),
      body: ListView(
        padding: pagePadding(context, 16),
        children: [
          const Illust(13, wide: true, radius: 16),
          const SizedBox(height: 16),
          if (_mine.isNotEmpty) ...[
            Text(l.myRegistrations, style: theme.textTheme.titleMedium),
            for (final r in _mine)
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Icon(
                  r.status == 'approved' ? Icons.check_circle : r.status == 'rejected' ? Icons.cancel : Icons.hourglass_top,
                  color: r.status == 'approved' ? Colors.green : r.status == 'rejected' ? theme.colorScheme.error : theme.colorScheme.outline,
                ),
                title: Text(r.name),
                subtitle: Text(r.label(l)),
              ),
            const Divider(height: 24),
          ],
          Text(l.promise3, style: theme.textTheme.titleMedium),
          const SizedBox(height: 4),
          Text(l.promise3Body, style: theme.textTheme.bodySmall),
          const SizedBox(height: 16),
          TextField(controller: _name, decoration: InputDecoration(labelText: l.storeName, border: const OutlineInputBorder())),
          const SizedBox(height: 10),
          TextField(controller: _phone, keyboardType: TextInputType.phone,
              decoration: InputDecoration(labelText: l.phoneOptional, border: const OutlineInputBorder())),
          const SizedBox(height: 16),
          Text(l.kind, style: theme.textTheme.titleSmall),
          Wrap(spacing: 6, children: [
            for (final k in StoreKind.values)
              ChoiceChip(label: Text(k.lbl(context)), selected: _kind == k, onSelected: (_) => setState(() => _kind = k)),
          ]),
          const SizedBox(height: 10),
          Text(l.cuisinesMulti, style: theme.textTheme.titleSmall),
          Wrap(spacing: 6, runSpacing: 4, children: [
            for (final c in Cuisine.values)
              FilterChip(label: Text(c.lbl(context)), selected: _cuisines.contains(c),
                  onSelected: (v) => setState(() => v ? _cuisines.add(c) : _cuisines.remove(c))),
          ]),
          if (_kind != StoreKind.honbap) ...[
            const SizedBox(height: 10),
            Text(l.drinksMulti, style: theme.textTheme.titleSmall),
            Wrap(spacing: 6, runSpacing: 4, children: [
              for (final d in Drink.values)
                FilterChip(label: Text(d.lbl(context)), selected: _drinks.contains(d),
                    onSelected: (v) => setState(() => v ? _drinks.add(d) : _drinks.remove(d))),
            ]),
          ],
          const SizedBox(height: 16),
          Text(l.seatQuestion, style: theme.textTheme.titleSmall),
          Wrap(spacing: 6, runSpacing: 4, children: [
            for (final p in SharePolicy.values)
              ChoiceChip(label: Text(p.lbl(context)), selected: _share == p, onSelected: (_) => setState(() => _share = p)),
          ]),
          const SizedBox(height: 8),
          if (_share != SharePolicy.never)
            TextField(controller: _shareNote,
                decoration: InputDecoration(labelText: l.shareNoteHint, border: const OutlineInputBorder())),
          const SizedBox(height: 12),
          TextField(controller: _soloNote,
              decoration: InputDecoration(labelText: l.soloNoteHint, border: const OutlineInputBorder())),
          const SizedBox(height: 20),
          Text(l.bizDocRequired, style: theme.textTheme.titleSmall),
          const SizedBox(height: 4),
          Text(l.bizDocNote, style: theme.textTheme.bodySmall),
          const SizedBox(height: 8),
          _photoTile(_bizDoc, _pickBiz, l.bizDocUpload),
          const SizedBox(height: 16),
          Text(l.menuPhotosOptional, style: theme.textTheme.titleSmall),
          const SizedBox(height: 4),
          Text(l.menuPhotosNote, style: theme.textTheme.bodySmall),
          const SizedBox(height: 8),
          Wrap(spacing: 8, runSpacing: 8, children: [
            for (final (i, m) in _menus.indexed)
              Stack(children: [
                ClipRRect(borderRadius: BorderRadius.circular(8), child: Image.memory(m, width: 90, height: 90, fit: BoxFit.cover)),
                PositionedDirectional(end: 0, top: 0, child: InkWell(onTap: () => setState(() => _menus.removeAt(i)),
                    child: const CircleAvatar(radius: 11, backgroundColor: Colors.black54, child: Icon(Icons.close, size: 14, color: Colors.white)))),
              ]),
            InkWell(onTap: _pickMenu, child: Container(width: 90, height: 90,
                decoration: BoxDecoration(border: Border.all(color: theme.colorScheme.outlineVariant), borderRadius: BorderRadius.circular(8)),
                child: const Icon(Icons.add_a_photo_outlined))),
          ]),
          const SizedBox(height: 24),
          FilledButton(
            onPressed: _busy ? null : _submit,
            child: Padding(padding: const EdgeInsets.symmetric(vertical: 12),
                child: Text(_busy ? l.registering : l.submitRegister)),
          ),
          const SizedBox(height: 8),
          Text(l.registerFree, style: theme.textTheme.bodySmall, textAlign: TextAlign.center),
        ],
      ),
    );
  }

  Widget _photoTile(Uint8List? bytes, VoidCallback onTap, String label) {
    final theme = Theme.of(context);
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 140,
        decoration: BoxDecoration(border: Border.all(color: theme.colorScheme.outlineVariant), borderRadius: BorderRadius.circular(10)),
        clipBehavior: Clip.antiAlias,
        child: bytes == null
            ? Center(child: Row(mainAxisSize: MainAxisSize.min, children: [
                const Icon(Icons.add_a_photo_outlined), const SizedBox(width: 8), Text(label)]))
            : Image.memory(bytes, fit: BoxFit.cover),
      ),
    );
  }
}
