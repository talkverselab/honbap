import 'package:flutter/material.dart';

import '../data/store_repository.dart';

/// 광고 신청(결제 연동 전): 상품을 고르고 연락처를 남기면 우리가 연락해 진행한다.
class AdRequestScreen extends StatefulWidget {
  const AdRequestScreen({super.key, required this.repository, this.storeId, this.storeName});

  final StoreRepository repository;
  final String? storeId;
  final String? storeName;

  @override
  State<AdRequestScreen> createState() => _AdRequestScreenState();
}

class _AdRequestScreenState extends State<AdRequestScreen> {
  static const plans = [
    ('top_local', '동네 공동 상위 노출', '같은 동네 가게 5~10곳이 함께 "뭐 먹지?" 결과 맨 위에 번갈아 뜹니다. 가장 저렴.'),
    ('top_solo', '단독 상위 노출', '우리 가게만 "뭐 먹지?"·AI 추천 맨 위에 "광고" 표시와 함께.'),
    ('coupon', '할인쿠폰', '가게 상세에 쿠폰을 걸고, 손님이 리뷰 포인트로 받아 갑니다.'),
    ('insta', '인스타 지역 광고 대행', '"○○동 혼술혼밥 맛집" 지역 타깃 광고를 대신 만들어 돌립니다.'),
  ];
  String _plan = 'top_local';
  int _months = 1;
  late final _name = TextEditingController(text: widget.storeName ?? '');
  final _contact = TextEditingController();
  final _note = TextEditingController();
  bool _busy = false;

  Future<void> _submit() async {
    if (_name.text.trim().isEmpty || _contact.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('가게 이름과 연락처를 적어 주세요')));
      return;
    }
    setState(() => _busy = true);
    try {
      await widget.repository.requestAd(
        storeId: widget.storeId, storeName: _name.text.trim(), plan: _plan, months: _months,
        contact: _contact.text.trim(), note: _note.text.trim(),
      );
      if (!mounted) return;
      await showDialog<void>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text('신청됐어요'),
          content: const Text('하루 안에 연락드려 단가와 시작일을 정하고, 결제는 그때 안내드립니다.'),
          actions: [TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('확인'))],
        ),
      );
      if (mounted) Navigator.pop(context);
    } catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('신청 실패: $e')));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('광고 신청')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text('어떤 광고를 원하세요?', style: theme.textTheme.titleMedium),
          const SizedBox(height: 8),
          for (final (id, title, desc) in plans)
            Card(
              color: _plan == id ? theme.colorScheme.primaryContainer : null,
              child: ListTile(
                title: Text(title),
                subtitle: Text(desc),
                trailing: _plan == id ? Icon(Icons.check_circle, color: theme.colorScheme.primary) : null,
                onTap: () => setState(() => _plan = id),
              ),
            ),
          const SizedBox(height: 12),
          Row(
            children: [
              const Text('기간'),
              const SizedBox(width: 12),
              for (final m in [1, 3, 6])
                Padding(
                  padding: const EdgeInsets.only(right: 6),
                  child: ChoiceChip(label: Text('$m개월'), selected: _months == m, onSelected: (_) => setState(() => _months = m)),
                ),
            ],
          ),
          const SizedBox(height: 12),
          TextField(controller: _name, decoration: const InputDecoration(labelText: '가게 이름', border: OutlineInputBorder())),
          const SizedBox(height: 10),
          TextField(controller: _contact, keyboardType: TextInputType.phone,
              decoration: const InputDecoration(labelText: '연락처(전화 또는 이메일)', border: OutlineInputBorder())),
          const SizedBox(height: 10),
          TextField(controller: _note, maxLines: 3,
              decoration: const InputDecoration(labelText: '남길 말 (선택)', border: OutlineInputBorder())),
          const SizedBox(height: 20),
          FilledButton(
            onPressed: _busy ? null : _submit,
            child: Padding(padding: const EdgeInsets.symmetric(vertical: 12), child: Text(_busy ? '보내는 중…' : '신청하기')),
          ),
          const SizedBox(height: 8),
          Text('광고 가게는 결과에 "광고"로 표시되고, 손님 평가·인증 순위와는 섞지 않습니다. 단가는 연락 후 안내합니다.',
              style: theme.textTheme.bodySmall, textAlign: TextAlign.center),
        ],
      ),
    );
  }
}
