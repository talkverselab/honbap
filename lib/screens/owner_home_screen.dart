import 'partner_request_screen.dart';
import 'menu_edit_screen.dart';
import 'qr_link_screen.dart';
import 'qr_make_screen.dart';
import 'store_detail_screen.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../data/app_settings.dart';
import '../data/auth.dart';
import '../data/store_repository.dart';
import '../l10n/l10n.dart';
import '../util/layout.dart';
import '../models/owner.dart';
import '../models/store.dart';
import 'ad_request_screen.dart';
import 'owner_login_screen.dart';
import 'pay_screen.dart';
import 'register_screen.dart';
import 'role_screen.dart';
import '../widgets/illust.dart';

/// 사장님 첫 화면 — 배달앱의 사장님 앱처럼: 내 가게 · 가게 등록 · 스폰서 결제 · 결제 내역.
class OwnerHomeScreen extends StatefulWidget {
  const OwnerHomeScreen({super.key, required this.repository});

  final StoreRepository repository;

  @override
  State<OwnerHomeScreen> createState() => _OwnerHomeScreenState();
}

class _OwnerHomeScreenState extends State<OwnerHomeScreen> {
  OwnerDashboard? _dash;
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  /// 제휴 요청에 사업자등록증(한 장)이나 메뉴판 사진(여러 장)을 나중에 붙인다.
  Future<void> _attach(String no, String what) async {
    final l = context.l10n, m = ScaffoldMessenger.of(context);
    final picker = ImagePicker();
    try {
      if (what == 'biz') {
        final x = await picker.pickImage(source: ImageSource.camera, imageQuality: 85, maxWidth: 2000);
        final b = await x?.readAsBytes();
        if (b == null) return;
        await widget.repository.attachPartner(no, bizDoc: b);
      } else {
        final xs = await picker.pickMultiImage(imageQuality: 85, maxWidth: 2000);
        if (xs.isEmpty) return;
        await widget.repository.attachPartner(no, menus: [for (final x in xs.take(6)) await x.readAsBytes()]);
      }
      m.showSnackBar(SnackBar(content: Text(l.partnerAttached)));
      _load();
    } catch (_) {
      m.showSnackBar(SnackBar(content: Text(l.partnerFailed)));
    }
  }

  Future<void> _load() async {
    if (!Auth.loggedIn) return;
    try {
      final d = await widget.repository.ownerDashboard();
      if (!mounted) return;
      setState(() {
        _dash = d;
        _error = null;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => _error = '$e');
    }
  }

  Future<void> _push(Widget screen) async {
    await Navigator.of(context).push(MaterialPageRoute(builder: (_) => screen));
    _load();
  }

  Future<void> _logout() async {
    await widget.repository.logout();
    await Auth.clear();
    await AppSettings.setRole('customer');
    if (mounted) setState(() => _dash = null);
  }

  Future<void> _deleteAccount() async {
    final l = context.l10n;
    final ok = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: Text(l.deleteAccount),
        content: Text(l.deleteAccountBody),
        actions: [
          TextButton(onPressed: () => Navigator.pop(c, false), child: Text(l.cancel)),
          TextButton(
            onPressed: () => Navigator.pop(c, true),
            child: Text(l.deleteAccount, style: TextStyle(color: Theme.of(c).colorScheme.error)),
          ),
        ],
      ),
    );
    if (ok != true) return;
    try {
      await widget.repository.deleteAccount();
    } catch (_) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l.deleteAccountFailed)));
      return;
    }
    await Auth.clear();
    await AppSettings.setRole('customer');
    if (!mounted) return;
    setState(() => _dash = null);
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l.deleteAccountDone)));
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final theme = Theme.of(context);
    if (!Auth.loggedIn) {
      return Scaffold(
        appBar: AppBar(title: Text(l.ownerHomeTitle), actions: const [LanguageMenu()]),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Illust(9, height: 140, radius: 70),
                const SizedBox(height: 16),
                Text(l.ownerGate, style: theme.textTheme.bodyMedium, textAlign: TextAlign.center),
                const SizedBox(height: 16),
                FilledButton.icon(
                  onPressed: () async {
                    final ok = await Navigator.of(context).push<bool>(MaterialPageRoute(builder: (_) => OwnerLoginScreen(repository: widget.repository)));
                    if (ok == true) _load();
                  },
                  icon: const Icon(Icons.login),
                  label: Text(l.ownerSignIn),
                ),
              ],
            ),
          ),
        ),
      );
    }
    final d = _dash;
    return Scaffold(
      appBar: AppBar(
        title: Text(l.ownerHomeTitle),
        actions: [
          const LanguageMenu(),
          IconButton(icon: const Icon(Icons.logout), tooltip: l.signOut, onPressed: _logout),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _load,
        child: ListView(
          padding: pagePadding(context, 16, reserved: 80),
          children: [
            if (Auth.owner.value != null) Text(l.loggedInAs(Auth.owner.value!.email), style: theme.textTheme.bodySmall),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: theme.colorScheme.primaryContainer, borderRadius: BorderRadius.circular(12)),
              child: Row(
                children: [
                  const Illust(9, height: 64, radius: 32),
                  const SizedBox(width: 12),
                  Expanded(child: Text(l.howItWorks, style: theme.textTheme.bodySmall)),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: FilledButton.icon(
                    onPressed: () => _push(RegisterScreen(repository: widget.repository)),
                    icon: const Icon(Icons.add_business_outlined, size: 18),
                    label: Text('${l.registerStore} · ${l.free}'),
                  ),
                ),
                if (AppSettings.payEnabled) ...[
                  const SizedBox(width: 8),
                  Expanded(
                    child: FilledButton.tonalIcon(
                      onPressed: d == null ? null : () => _push(PayScreen(repository: widget.repository, stores: d.stores)),
                      icon: const Icon(Icons.campaign_outlined, size: 18),
                      label: Text(l.sponsorBuy),
                    ),
                  ),
                ],
              ],
            ),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: FilledButton.tonalIcon(
                onPressed: () => _push(PartnerRequestScreen(repository: widget.repository)),
                icon: const Icon(Icons.handshake_outlined, size: 18),
                label: Text('${l.partnerRequest} · ${l.free}'),
              ),
            ),
            if (_error != null)
              Padding(
                padding: const EdgeInsets.only(top: 12),
                child: Column(children: [
                  Text(l.loadFailed, style: TextStyle(color: theme.colorScheme.error)),
                  TextButton.icon(onPressed: _load, icon: const Icon(Icons.refresh, size: 18), label: Text(l.retry)),
                ]),
              ),
            if (d == null && _error == null) const Padding(padding: EdgeInsets.all(32), child: Center(child: CircularProgressIndicator())),
            if (d != null) ...[
              const SizedBox(height: 20),
              Text(l.ownerAlsoGuest, style: theme.textTheme.bodySmall),
              const SizedBox(height: 16),
              Text(l.myStores, style: theme.textTheme.titleMedium),
              if (d.stores.isEmpty) Padding(padding: const EdgeInsets.symmetric(vertical: 8), child: Text(l.noStores, style: theme.textTheme.bodySmall)),
              for (final s in d.stores) _storeCard(s, d),
              if (d.partners.isNotEmpty) ...[
                const SizedBox(height: 16),
                Text(l.partnersHeader, style: theme.textTheme.titleMedium),
                for (final r in d.partners)
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: Icon(
                      r.status == 'approved' ? Icons.check_circle : r.status == 'rejected' ? Icons.pause_circle : Icons.hourglass_top,
                      color: r.status == 'approved' ? Colors.green : r.status == 'rejected' ? theme.colorScheme.error : theme.colorScheme.outline,
                    ),
                    title: Text(r.storeName.isEmpty ? r.no : '${r.storeName} · ${r.no}'),
                    subtitle: Text(switch (r.status) {
                      'approved' => l.partnerApproved,
                      'rejected' => l.partnerRejected(r.reason ?? ''),
                      _ => l.partnerPending,
                    }),
                    trailing: r.status == 'rejected'
                        ? null
                        : PopupMenuButton<String>(
                            icon: Icon(Icons.add_a_photo_outlined, color: r.hasBiz ? theme.colorScheme.outline : theme.colorScheme.primary),
                            onSelected: (v) => _attach(r.no, v),
                            itemBuilder: (_) => [
                              PopupMenuItem(value: 'biz', child: Text(r.hasBiz ? '${l.partnerAddBiz} ✓' : l.partnerAddBiz)),
                              PopupMenuItem(value: 'menu', child: Text(r.menus > 0 ? '${l.partnerAddMenu} (${r.menus})' : l.partnerAddMenu)),
                            ],
                          ),
                  ),
              ],
              if (d.registrations.isNotEmpty) ...[
                const SizedBox(height: 16),
                Text(l.registrationsHeader, style: theme.textTheme.titleMedium),
                for (final r in d.registrations)
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: Icon(
                      r.status == 'approved' ? Icons.check_circle : r.status == 'rejected' ? Icons.cancel : Icons.hourglass_top,
                      color: r.status == 'approved' ? Colors.green : r.status == 'rejected' ? theme.colorScheme.error : theme.colorScheme.outline,
                    ),
                    title: Text(r.name),
                    subtitle: Text(switch (r.status) {
                      'approved' => l.regApproved,
                      'rejected' => l.regRejected(r.rejectReason ?? ''),
                      'error' => l.regError,
                      _ => l.regPending,
                    }),
                  ),
              ],
              if (d.orders.isNotEmpty) ...[
                const SizedBox(height: 16),
                Text(l.ordersHeader, style: theme.textTheme.titleMedium),
                for (final o in d.orders)
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text('${context.isEn ? o.productNameEn : o.productName}${o.storeName != null ? ' · ${o.storeName}' : ''}'),
                    subtitle: Text('${_won(o.amount, context.isEn)} · ${l.monthsN(o.months)} · ${o.createdAt.split(' ').first}'),
                    trailing: Text(
                      switch (o.status) { 'paid' => l.orderPaid, 'failed' => l.orderFailed, _ => l.orderPending },
                      style: TextStyle(color: o.status == 'paid' ? Colors.green : o.status == 'failed' ? theme.colorScheme.error : theme.colorScheme.outline),
                    ),
                  ),
              ],
              const SizedBox(height: 20),
              OutlinedButton.icon(
                onPressed: () => _push(AdRequestScreen(repository: widget.repository, storeId: d.stores.isEmpty ? null : d.stores.first.id, storeName: d.stores.isEmpty ? null : d.stores.first.name)),
                icon: const Icon(Icons.support_agent_outlined, size: 18),
                label: Text(l.adInquiry),
              ),
            ],
            const SizedBox(height: 28),
            Center(
              child: TextButton(
                onPressed: _deleteAccount,
                child: Text(l.deleteAccount, style: TextStyle(color: theme.colorScheme.error, decoration: TextDecoration.underline)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _storeCard(Store s, OwnerDashboard d) {
    final l = context.l10n;
    final theme = Theme.of(context);
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(s.name, style: theme.textTheme.titleMedium),
            Text(s.address, style: theme.textTheme.bodySmall),
            const SizedBox(height: 6),
            Row(
              children: [
                Icon(s.isAd ? Icons.star : Icons.star_border, size: 18, color: s.isAd ? theme.colorScheme.primary : theme.colorScheme.outline),
                const SizedBox(width: 4),
                Expanded(child: Text(s.isAd ? l.sponsoredUntil(s.adUntil ?? '') : l.notSponsored, style: theme.textTheme.bodySmall)),
                if (AppSettings.payEnabled)
                  TextButton(
                    onPressed: () => _push(PayScreen(repository: widget.repository, stores: d.stores, storeId: s.id)),
                    child: Text(l.sponsorBuy),
                  ),
              ],
            ),
            for (final q in d.qrs.where((q) => q.storeId == s.id))
              Padding(
                padding: const EdgeInsets.only(top: 2),
                child: Text('${q.label == 'door' ? l.qrDoor : l.qrTableN(q.label)} · ${l.qrScans('${q.scans}', '${q.scans30}')}', style: theme.textTheme.bodySmall),
              ),
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton.icon(
                onPressed: () => _push(StoreDetailScreen(store: s, repository: widget.repository)),
                icon: const Icon(Icons.visibility_outlined, size: 18),
                label: Text(l.viewAsGuest),
              ),
            ),
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton.icon(
                onPressed: () => _push(MenuEditScreen(repository: widget.repository, store: s)),
                icon: const Icon(Icons.restaurant_menu, size: 18),
                label: Text(l.menuManage),
              ),
            ),
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton.icon(
                onPressed: () => _push(QrMakeScreen(repository: widget.repository, store: s)),
                icon: const Icon(Icons.qr_code_2, size: 18),
                label: Text(l.qrMake),
              ),
            ),
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton.icon(
                onPressed: () => _push(QrLinkScreen(repository: widget.repository, store: s, linked: [for (final q in d.qrs) if (q.storeId == s.id) q])),
                icon: const Icon(Icons.qr_code_scanner, size: 18),
                label: Text(l.qrLink),
              ),
            ),
          ],
        ),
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
