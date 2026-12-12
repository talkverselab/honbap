import 'dart:async';

import '../data/store_repository.dart';

/// 앱에 머문 시간을 폰에 쌓아 두지 않고 1분마다(그리고 앱이 뒤로 갈 때) 서버에 보낸다.
/// 서버에는 기기 익명 번호·날짜별 머문 초·연 횟수·접속 국가 코드만 남는다.
class UsageTracker {
  UsageTracker(this.repository);
  final StoreRepository repository;
  Timer? _timer;
  DateTime? _since;

  void start() {
    if (_timer != null) return;
    _since = DateTime.now();
    _send(0, opened: true);
    _timer = Timer.periodic(const Duration(minutes: 1), (_) => _flush());
  }

  void stop() {
    if (_timer == null) return;
    _timer?.cancel();
    _timer = null;
    _flush();
    _since = null;
  }

  void _flush() {
    final s = _since;
    if (s == null) return;
    final now = DateTime.now();
    _since = now;
    final sec = now.difference(s).inSeconds;
    if (sec > 0) _send(sec);
  }

  void _send(int seconds, {bool opened = false}) {
    repository.usage(seconds, opened: opened).catchError((_) {});
  }
}
