import 'dart:async';

import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../data/store_repository.dart';
import '../l10n/l10n.dart';
import '../util/layout.dart';
import '../widgets/illust.dart';
import '../models/owner.dart';
import '../models/store.dart';
import 'ad_request_screen.dart';

/// 스폰서 노출 결제: 가게 → 상품 → 기간 → 토스페이먼츠 결제창(브라우저) → 결제 확인(3초마다 조회).
class PayScreen extends StatefulWidget {
  const PayScreen({super.key, required this.repository, required this.stores, this.storeId});

  final StoreRepository repository;
  final List<Store> stores;
  final String? storeId;

  @override
  State<PayScreen> createState() => _PayScreenState();
}

class _PayScreenState extends State<PayScreen> {
  List<Product>? _products;
  Product? _product;
  late String? _storeId = widget.storeId ?? (widget.stores.isEmpty ? null : widget.stores.first.id);
  int _months = 1;
  Order? _order;
  Timer? _poll;
  String? _status; // 안내 문구
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    widget.repository.products().then((p) {
      if (!mounted) return;
      final ads = p.where((x) => x.kind == 'ad').toList();
      setState(() {
        _products = ads;
        _product = ads.where((x) => x.price > 0).firstOrNull;
      });
    });
  }

  @override
  void dispose() {
    _poll?.cancel();
    super.dispose();
  }

  int get _total => (_product?.price ?? 0) * (_product?.perMonth == true ? _months : 1);

  Future<void> _pay() async {
    final l = context.l10n;
    final p = _product;
    if (p == null) return;
    if (_storeId == null) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l.payNeedStore)));
      return;
    }
    setState(() => _busy = true);
    try {
      final o = await widget.repository.createOrder(productId: p.id, storeId: _storeId, months: _months);
      setState(() {
        _order = o;
        _status = l.payOpening;
      });
      if (o.checkoutUrl != null) await launchUrl(Uri.parse(o.checkoutUrl!), mode: LaunchMode.externalApplication);
      _poll?.cancel();
      var ticks = 0;
      _poll = Timer.periodic(const Duration(seconds: 3), (t) async {
        if (!mounted || ++ticks > 200) return t.cancel();
        try {
          final cur = await widget.repository.order(o.id);
          if (!mounted) return;
          if (cur.status == 'paid') {
            t.cancel();
            setState(() => _status = l.payDone);
            await showDialog<void>(
              context: context,
              builder: (ctx) => AlertDialog(
                title: Text(l.payDone),
                actions: [TextButton(onPressed: () => Navigator.pop(ctx), child: Text(l.confirm))],
              ),
            );
            if (mounted) Navigator.pop(context, true);
          } else if (cur.status == 'failed') {
            t.cancel();
            setState(() => _status = l.payFailed(cur.failReason ?? ''));
          }
        } catch (_) {}
      });
    } catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l.payFailed('$e'))));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final en = context.isEn;
    final theme = Theme.of(context);
    final products = _products;
    return Scaffold(
      appBar: AppBar(title: Text(l.payTitle)),
      body: ListView(
        padding: pagePadding(context, 16),
        children: [
          const Center(child: Illust(14, height: 130, radius: 65)),
          const SizedBox(height: 12),
          Text(l.sponsorExplain, style: theme.textTheme.bodySmall),
          const SizedBox(height: 16),
          Text(l.chooseStore, style: theme.textTheme.titleSmall),
          if (widget.stores.isEmpty) Text(l.payNeedStore, style: TextStyle(color: theme.colorScheme.error)),
          Wrap(spacing: 6, runSpacing: 4, children: [
            for (final s in widget.stores)
              ChoiceChip(label: Text(s.name), selected: _storeId == s.id, onSelected: (_) => setState(() => _storeId = s.id)),
          ]),
          const SizedBox(height: 16),
          Text(l.chooseProduct, style: theme.textTheme.titleSmall),
          if (products == null) const Padding(padding: EdgeInsets.all(24), child: Center(child: CircularProgressIndicator())),
          if (products != null)
            for (final p in products)
              Card(
                color: _product?.id == p.id ? theme.colorScheme.primaryContainer : null,
                child: ListTile(
                  title: Text(en ? p.nameEn : p.name),
                  subtitle: Text(en ? p.descriptionEn : p.description),
                  trailing: Text(p.price > 0 ? (p.perMonth ? l.perMonth(_won(p.price, en)) : _won(p.price, en)) : l.priceOnRequest,
                      style: theme.textTheme.titleSmall),
                  onTap: () {
                    if (p.price > 0) {
                      setState(() => _product = p);
                    } else {
                      final st = widget.stores.where((s) => s.id == _storeId).firstOrNull;
                      Navigator.of(context).push(MaterialPageRoute(
                          builder: (_) => AdRequestScreen(repository: widget.repository, storeId: st?.id, storeName: st?.name, plan: p.id)));
                    }
                  },
                ),
              ),
          if (_product?.perMonth == true) ...[
            const SizedBox(height: 12),
            Row(
              children: [
                Text(l.duration),
                const SizedBox(width: 12),
                for (final m in [1, 3, 6])
                  Padding(
                    padding: const EdgeInsetsDirectional.only(end: 6),
                    child: ChoiceChip(label: Text(l.monthsN(m)), selected: _months == m, onSelected: (_) => setState(() => _months = m)),
                  ),
              ],
            ),
          ],
          const SizedBox(height: 20),
          Text(l.total(_won(_total, en)), style: theme.textTheme.titleLarge),
          const SizedBox(height: 12),
          FilledButton(
            onPressed: _busy || _product == null || _total == 0 || widget.stores.isEmpty ? null : _pay,
            child: Padding(padding: const EdgeInsets.symmetric(vertical: 12), child: Text(l.payNow)),
          ),
          const SizedBox(height: 8),
          Text(l.payTestNote, style: theme.textTheme.bodySmall, textAlign: TextAlign.center),
          if (_status != null) ...[
            const SizedBox(height: 16),
            Row(
              children: [
                if (_order != null && _status == l.payOpening) const SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2)),
                const SizedBox(width: 8),
                Expanded(child: Text(_status!)),
              ],
            ),
            if (_order?.checkoutUrl != null && _status == l.payOpening)
              TextButton(onPressed: () => launchUrl(Uri.parse(_order!.checkoutUrl!), mode: LaunchMode.externalApplication), child: Text(l.retry)),
          ],
        ],
      ),
    );
  }

  static String _won(int v, bool en) {
    final s = v.toString();
    final b = StringBuffer();
    for (var i = 0; i < s.length; i++) {
      if (i > 0 && (s.length - i) % 3 == 0) b.write(',');
      b.write(s[i]);
    }
    return en ? '₩$b' : '$b원';
  }
}
