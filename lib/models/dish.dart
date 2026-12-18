/// 음식 사전의 한 음식(가게 이름·업종에서 찾은 대표 음식).
class Dish {
  const Dish({required this.name, required this.local, required this.summary, this.img});

  /// 한국어 이름(대표 표기) — 찾기에 쓴다.
  final String name;

  /// 화면 언어의 이름.
  final String local;
  final String summary;
  final String? img;

  static Dish fromJson(Map<String, dynamic> j) => Dish(
        name: j['name'] as String,
        local: (j['local'] ?? j['name']) as String,
        summary: (j['summary'] ?? '') as String,
        img: j['img'] as String?,
      );
}
