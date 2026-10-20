import 'store.dart';

/// 추천 한 줄: 가게 + 점수 + 이유. 점수는 서버 규칙(소비 패턴 → 거리 → 평점 → 간 곳 → 비슷한 이용자).
class Recommendation {
  const Recommendation({
    required this.store,
    required this.score,
    required this.reasons,
    required this.km,
    this.soloPrice,
  });

  final Store store;
  final double score;
  final List<String> reasons;
  final double km;

  /// 1인 대표 메뉴 가격 중간값(원). 없으면 null.
  final int? soloPrice;
}

/// 성별·나이대(선택). 비슷한 이용자가 간 곳 추천에만 쓴다.
class Profile {
  const Profile({this.gender, this.ageBand});

  final String? gender; // 'f' | 'm'
  final String? ageBand; // '10s'..'60s+'

  static const genders = {'f': '여성', 'm': '남성'};
  static const ageBands = {'10s': '10대', '20s': '20대', '30s': '30대', '40s': '40대', '50s': '50대', '60s+': '60대+'};
}

/// 내 포인트·배지(서버 `honbap_my_status`).
class MyStatus {
  const MyStatus({required this.points, required this.ratings, required this.visits, this.badge});

  final int points;
  final int ratings;
  final int visits;
  final String? badge;
}

/// 사장님 등록 요청 상태.
class RegistrationStatus {
  const RegistrationStatus({required this.id, required this.name, required this.status, this.rejectReason, required this.createdAt});
  final int id;
  final String name;
  final String status; // pending reading checking approved rejected error
  final String? rejectReason;
  final DateTime createdAt;

  String get label => switch (status) {
        'approved' => '승인됨 · 지도에 올라갔어요',
        'rejected' => '반려 · ${rejectReason ?? ''}',
        'error' => '확인 중(오류 재시도)',
        _ => '확인 중 · 보통 몇 분 안에 끝나요',
      };
}
