import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../data/store_repository.dart';
import '../models/recommendation.dart';
import '../models/store.dart';

/// 사장님 직접 등록. 사업자등록증 사진만 올리면 맥미니 워커가 로컬 VLM 으로 읽고
/// 국세청 상태·진위조회와 맞춰 바로 승인한다(사람 확인 없음).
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
            ListTile(leading: const Icon(Icons.photo_camera), title: const Text('촬영'), onTap: () => Navigator.pop(ctx, ImageSource.camera)),
            ListTile(leading: const Icon(Icons.photo_library), title: const Text('앨범에서 고르기'), onTap: () => Navigator.pop(ctx, ImageSource.gallery)),
          ]),
        ),
      );

  Future<void> _submit() async {
    if (_name.text.trim().isEmpty || _bizDoc == null) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('가게 이름과 사업자등록증 사진은 꼭 필요해요')));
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
          title: const Text('접수됐어요'),
          content: const Text('사업자등록증을 확인해 보통 몇 분 안에 지도에 올라가요. 결과는 이 화면 아래 "내 등록"에서 볼 수 있어요.'),
          actions: [TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('확인'))],
        ),
      );
      if (mounted) Navigator.pop(context);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('접수 실패: $e')));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('우리 가게 등록')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (_mine.isNotEmpty) ...[
            Text('내 등록', style: theme.textTheme.titleMedium),
            for (final r in _mine)
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Icon(
                  r.status == 'approved' ? Icons.check_circle : r.status == 'rejected' ? Icons.cancel : Icons.hourglass_top,
                  color: r.status == 'approved' ? Colors.green : r.status == 'rejected' ? theme.colorScheme.error : theme.colorScheme.outline,
                ),
                title: Text(r.name),
                subtitle: Text(r.label),
              ),
            const Divider(height: 24),
          ],
          Text('혼밥 약속 3가지', style: theme.textTheme.titleMedium),
          const SizedBox(height: 4),
          Text('① 어느 자리든 1인 손님 환영 ② 1인분도 제대로(달라지는 점은 미리 알림) ③ 눈치 주지 않기',
              style: theme.textTheme.bodySmall),
          const SizedBox(height: 16),
          TextField(controller: _name, decoration: const InputDecoration(labelText: '가게 이름', border: OutlineInputBorder())),
          const SizedBox(height: 10),
          TextField(controller: _phone, keyboardType: TextInputType.phone,
              decoration: const InputDecoration(labelText: '연락처 (선택)', border: OutlineInputBorder())),
          const SizedBox(height: 16),
          Text('종류', style: theme.textTheme.titleSmall),
          Wrap(spacing: 6, children: [
            for (final k in StoreKind.values)
              ChoiceChip(label: Text(k.label), selected: _kind == k, onSelected: (_) => setState(() => _kind = k)),
          ]),
          const SizedBox(height: 10),
          Text('음식 분류 (여러 개 가능)', style: theme.textTheme.titleSmall),
          Wrap(spacing: 6, runSpacing: 4, children: [
            for (final c in Cuisine.values)
              FilterChip(label: Text(c.label), selected: _cuisines.contains(c),
                  onSelected: (v) => setState(() => v ? _cuisines.add(c) : _cuisines.remove(c))),
          ]),
          if (_kind != StoreKind.honbap) ...[
            const SizedBox(height: 10),
            Text('술 (여러 개 가능)', style: theme.textTheme.titleSmall),
            Wrap(spacing: 6, runSpacing: 4, children: [
              for (final d in Drink.values)
                FilterChip(label: Text(d.label), selected: _drinks.contains(d),
                    onSelected: (v) => setState(() => v ? _drinks.add(d) : _drinks.remove(d))),
            ]),
          ],
          const SizedBox(height: 16),
          Text('자리 — 붐빌 때 합석을 부탁드릴 수 있나요?', style: theme.textTheme.titleSmall),
          Wrap(spacing: 6, runSpacing: 4, children: [
            for (final p in SharePolicy.values)
              ChoiceChip(label: Text(p.label), selected: _share == p, onSelected: (_) => setState(() => _share = p)),
          ]),
          const SizedBox(height: 8),
          if (_share != SharePolicy.never)
            TextField(controller: _shareNote,
                decoration: const InputDecoration(labelText: '언제·어떤 자리인지 (예: 평일 점심 4인석)', border: OutlineInputBorder())),
          const SizedBox(height: 12),
          TextField(controller: _soloNote,
              decoration: const InputDecoration(
                  labelText: '1인 주문 때 달라지는 점 (예: 반찬 4가지 → 3가지). 없으면 비워 두세요',
                  border: OutlineInputBorder())),
          const SizedBox(height: 20),
          Text('사업자등록증 사진 (필수)', style: theme.textTheme.titleSmall),
          const SizedBox(height: 4),
          Text('사업자번호·상호·대표자를 읽어 국세청 등록 정보와 맞춰 보고 바로 승인해요. 사진은 확인에만 쓰고 공개하지 않아요.',
              style: theme.textTheme.bodySmall),
          const SizedBox(height: 8),
          _photoTile(_bizDoc, _pickBiz, '사업자등록증 올리기'),
          const SizedBox(height: 16),
          Text('메뉴판 사진 (선택, 여러 장)', style: theme.textTheme.titleSmall),
          const SizedBox(height: 4),
          Text('메뉴와 가격을 읽어 "1인 메뉴" 안내와 추천에 써요.', style: theme.textTheme.bodySmall),
          const SizedBox(height: 8),
          Wrap(spacing: 8, runSpacing: 8, children: [
            for (final (i, m) in _menus.indexed)
              Stack(children: [
                ClipRRect(borderRadius: BorderRadius.circular(8), child: Image.memory(m, width: 90, height: 90, fit: BoxFit.cover)),
                Positioned(right: 0, top: 0, child: InkWell(onTap: () => setState(() => _menus.removeAt(i)),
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
                child: Text(_busy ? '올리는 중…' : '등록 요청')),
          ),
          const SizedBox(height: 8),
          Text('등록은 무료예요. 손님 평가가 일정 수 이상 쌓이면 가입비를 안내드릴 수 있고, 그때는 미리 알려 드려요.',
              style: theme.textTheme.bodySmall, textAlign: TextAlign.center),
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
