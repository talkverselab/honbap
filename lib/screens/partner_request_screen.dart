import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../data/store_repository.dart';
import '../l10n/l10n.dart';
import '../models/store.dart';

/// 사장님 제휴 요청: 세 가지 원칙에 동의하고 사업자등록증 사진을 보내면 요청 번호가 나온다(가게 이름·주소는 등록증에서 읽는다).
/// 상품·결제는 없고, 운영자가 번호를 보고 직접 승인한다.
class PartnerRequestScreen extends StatefulWidget {
  const PartnerRequestScreen({super.key, required this.repository});
  final StoreRepository repository;

  @override
  State<PartnerRequestScreen> createState() => _PartnerRequestScreenState();
}

class _PartnerRequestScreenState extends State<PartnerRequestScreen> {
  final _name = TextEditingController(), _phone = TextEditingController(), _contact = TextEditingController(), _note = TextEditingController();
  final _picker = ImagePicker();
  Uint8List? _doc;
  final _agree = [false, false, false];
  var _kind = StoreKind.honbap;
  bool _busy = false;
  String? _doneNo;

  @override
  void dispose() {
    for (final c in [_name, _phone, _contact, _note]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _pickDoc(ImageSource src) async {
    final x = await _picker.pickImage(source: src, imageQuality: 85, maxWidth: 2000);
    final b = await x?.readAsBytes();
    if (b != null && mounted) setState(() => _doc = b);
  }

  Future<void> _submit() async {
    final l = context.l10n, m = ScaffoldMessenger.of(context);
    final doc = _doc;
    if (_name.text.trim().length < 2 || _phone.text.trim().isEmpty) {
      m.showSnackBar(SnackBar(content: Text(l.partnerNeedName)));
      return;
    }
    if (_agree.contains(false)) {
      m.showSnackBar(SnackBar(content: Text(l.partnerNeedAgree)));
      return;
    }
    setState(() => _busy = true);
    try {
      final no = await widget.repository.requestPartner(
        bizDoc: doc,
        storeName: _name.text.trim(),
        phone: _phone.text.trim(),
        contactName: _contact.text.trim(),
        kind: _kind.name,
        note: _note.text.trim(),
      );
      if (mounted) setState(() => _doneNo = no);
    } catch (_) {
      m.showSnackBar(SnackBar(content: Text(l.partnerFailed)));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n, theme = Theme.of(context);
    final done = _doneNo;
    if (done != null) {
      return Scaffold(
        appBar: AppBar(title: Text(l.partnerTitle)),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(32),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.mark_email_read_outlined, size: 56, color: theme.colorScheme.primary),
                const SizedBox(height: 16),
                SelectableText(l.partnerDone(done), textAlign: TextAlign.center, style: theme.textTheme.titleMedium),
                const SizedBox(height: 24),
                FilledButton(onPressed: () => Navigator.of(context).pop(true), child: Text(MaterialLocalizations.of(context).okButtonLabel)),
              ],
            ),
          ),
        ),
      );
    }
    final principles = [l.partnerP1, l.partnerP2, l.partnerP3];
    return Scaffold(
      appBar: AppBar(title: Text(l.partnerTitle)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(l.partnerIntro, style: theme.textTheme.bodyMedium),
          const SizedBox(height: 12),
          for (var i = 0; i < 3; i++)
            CheckboxListTile(
              contentPadding: EdgeInsets.zero,
              controlAffinity: ListTileControlAffinity.leading,
              value: _agree[i],
              onChanged: (v) => setState(() => _agree[i] = v ?? false),
              title: Text(principles[i], style: theme.textTheme.bodyMedium),
            ),
          const Divider(height: 28),
          TextField(controller: _name, decoration: InputDecoration(labelText: l.partnerStoreName)),
          const SizedBox(height: 12),
          TextField(controller: _phone, decoration: InputDecoration(labelText: l.partnerPhone), keyboardType: TextInputType.phone),
          const SizedBox(height: 20),
          Text(l.partnerBizDoc, style: theme.textTheme.titleSmall),
          const SizedBox(height: 4),
          Text(l.partnerBizLater, style: theme.textTheme.bodySmall),
          const SizedBox(height: 8),
          if (_doc case final d?)
            ClipRRect(borderRadius: BorderRadius.circular(12), child: Image.memory(d, height: 180, fit: BoxFit.cover)),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => _pickDoc(ImageSource.camera),
                  icon: const Icon(Icons.photo_camera_outlined, size: 18),
                  label: Text(l.takePhoto),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => _pickDoc(ImageSource.gallery),
                  icon: const Icon(Icons.photo_library_outlined, size: 18),
                  label: Text(l.fromGallery),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          TextField(controller: _contact, decoration: InputDecoration(labelText: l.partnerContact)),
          const SizedBox(height: 16),
          SegmentedButton<StoreKind>(
            segments: [for (final k in StoreKind.values) ButtonSegment(value: k, label: Text(k.lbl(context)))],
            selected: {_kind},
            onSelectionChanged: (v) => setState(() => _kind = v.first),
          ),
          const SizedBox(height: 12),
          TextField(controller: _note, decoration: InputDecoration(labelText: l.partnerNote), maxLines: 3, maxLength: 500),
          const SizedBox(height: 8),
          FilledButton(
            onPressed: _busy ? null : _submit,
            child: _busy ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2)) : Text(l.partnerSubmit),
          ),
        ],
      ),
    );
  }
}
