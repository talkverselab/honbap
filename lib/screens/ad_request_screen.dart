import 'package:flutter/material.dart';

import '../data/store_repository.dart';
import '../l10n/l10n.dart';
import '../util/layout.dart';

/// 광고 상담 신청(단가가 상담 후인 상품 — 쿠폰·인스타, 또는 결제 전 문의): 상품을 고르고 연락처를 남기면 우리가 연락해 진행한다.
/// 상위 노출은 사장님 페이지에서 바로 결제할 수 있다(PayScreen).
class AdRequestScreen extends StatefulWidget {
  const AdRequestScreen({super.key, required this.repository, this.storeId, this.storeName, this.plan});

  final StoreRepository repository;
  final String? storeId;
  final String? storeName;
  final String? plan;

  @override
  State<AdRequestScreen> createState() => _AdRequestScreenState();
}

class _AdRequestScreenState extends State<AdRequestScreen> {
  late String _plan = widget.plan ?? 'top_local';
  int _months = 1;
  late final _name = TextEditingController(text: widget.storeName ?? '');
  final _contact = TextEditingController();
  final _note = TextEditingController();
  bool _busy = false;

  Future<void> _submit() async {
    final l = context.l10n;
    if (_name.text.trim().isEmpty || _contact.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l.adNeedNameContact)));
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
          title: Text(l.adAccepted),
          content: Text(l.adAcceptedBody),
          actions: [TextButton(onPressed: () => Navigator.pop(ctx), child: Text(l.confirm))],
        ),
      );
      if (mounted) Navigator.pop(context);
    } catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l.adFailed('$e'))));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final theme = Theme.of(context);
    final plans = [
      ('top_local', l.adPlanTopLocal, l.adPlanTopLocalDesc),
      ('top_solo', l.adPlanTopSolo, l.adPlanTopSoloDesc),
      ('coupon', l.adPlanCoupon, l.adPlanCouponDesc),
      ('insta', l.adPlanInsta, l.adPlanInstaDesc),
    ];
    return Scaffold(
      appBar: AppBar(title: Text(l.adTitle)),
      body: ListView(
        padding: pagePadding(context, 16),
        children: [
          Text(l.adWhich, style: theme.textTheme.titleMedium),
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
              Text(l.period),
              const SizedBox(width: 12),
              for (final m in [1, 3, 6])
                Padding(
                  padding: const EdgeInsetsDirectional.only(end: 6),
                  child: ChoiceChip(label: Text(l.monthsN(m)), selected: _months == m, onSelected: (_) => setState(() => _months = m)),
                ),
            ],
          ),
          const SizedBox(height: 12),
          TextField(controller: _name, decoration: InputDecoration(labelText: l.storeName, border: const OutlineInputBorder())),
          const SizedBox(height: 10),
          TextField(controller: _contact, keyboardType: TextInputType.phone,
              decoration: InputDecoration(labelText: l.contact, border: const OutlineInputBorder())),
          const SizedBox(height: 10),
          TextField(controller: _note, maxLines: 3,
              decoration: InputDecoration(labelText: l.noteOptional, border: const OutlineInputBorder())),
          const SizedBox(height: 20),
          FilledButton(
            onPressed: _busy ? null : _submit,
            child: Padding(padding: const EdgeInsets.symmetric(vertical: 12), child: Text(_busy ? l.sending : l.submit)),
          ),
          const SizedBox(height: 8),
          Text(l.adNote, style: theme.textTheme.bodySmall, textAlign: TextAlign.center),
        ],
      ),
    );
  }
}
