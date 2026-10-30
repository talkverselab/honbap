import 'dart:async';

import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../data/store_repository.dart';
import '../l10n/l10n.dart';
import 'location.dart';
import '../models/rating.dart';

/// 방문 자동 감지(앱이 열려 있는 동안): 가게 좌표 250m 안에 10분 이상 머물면 "간 곳"으로 기록하고
/// 한 번 누르기(👎👎 👎 👍 👍👍) 창을 띄운다. 사용자는 기록장에서 해제할 수 있다.
/// 백그라운드 감지(앱을 닫은 뒤)는 아직 아님 — QUESTIONS.md 참고.
class VisitTracker {
  VisitTracker(this.repository, {this.radiusM = 250, this.dwell = const Duration(minutes: 10)});

  final StoreRepository repository;
  final int radiusM;
  final Duration dwell;

  Timer? _timer;
  String? _candidateId;
  String? _candidateName;
  DateTime? _since;
  final _doneToday = <String>{};
  void Function(String storeId, String name)? onVisit;

  void start() {
    _timer?.cancel();
    _tick();
    _timer = Timer.periodic(const Duration(seconds: 60), (_) => _tick());
  }

  void stop() => _timer?.cancel();

  Future<void> _tick() async {
    try {
      final perm = await LocationService.permission();
      if (perm == LocationPermission.denied || perm == LocationPermission.deniedForever) return;
      // 방문 감지는 실제 현재 위치만(저장본으로 '간 곳'을 만들면 안 됨)
      final pos = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(accuracy: LocationAccuracy.high, timeLimit: Duration(seconds: 15)),
      );
      final near = await repository.nearest(pos.latitude, pos.longitude, radiusM);
      if (near == null) {
        _candidateId = null;
        _since = null;
        return;
      }
      if (near.id != _candidateId) {
        _candidateId = near.id;
        _candidateName = near.name;
        _since = DateTime.now();
        return;
      }
      if (_since != null && DateTime.now().difference(_since!) >= dwell && !_doneToday.contains(near.id)) {
        _doneToday.add(near.id);
        await repository.visit(near.id);
        onVisit?.call(near.id, _candidateName ?? near.name);
      }
    } catch (_) {
      // 위치를 못 잡으면 다음 틱에 다시
    }
  }

  /// 방문 직후 묻는 한 줄 평가. 이미 평가한 가게면 안 묻는다.
  static Future<void> askRating(BuildContext context, StoreRepository repo, String storeId, String name) async {
    final mine = await repo.myRatings();
    if (mine.containsKey(storeId) || !context.mounted) return;
    final prefs = await SharedPreferences.getInstance();
    final key = 'asked_$storeId';
    if (prefs.getBool(key) == true || !context.mounted) return;
    await prefs.setBool(key, true);
    if (!context.mounted) return;
    final picked = await showModalBottomSheet<ThumbRating>(
      context: context,
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(ctx.l10n.howWasIt(name), style: Theme.of(ctx).textTheme.titleMedium),
              const SizedBox(height: 4),
              Text(ctx.l10n.tapOnce, style: Theme.of(ctx).textTheme.bodySmall),
              const SizedBox(height: 12),
              Row(
                children: [
                  for (final t in ThumbRating.values.reversed)
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 3),
                        child: OutlinedButton(
                          onPressed: () => Navigator.pop(ctx, t),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            child: Text(t.emoji, style: const TextStyle(fontSize: 20)),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
              TextButton(onPressed: () => Navigator.pop(ctx), child: Text(ctx.l10n.later)),
            ],
          ),
        ),
      ),
    );
    if (picked == null) return;
    final store = await repo.fetchByIds([storeId]);
    if (store.isEmpty) return;
    await repo.rate(store.first, picked);
  }
}
