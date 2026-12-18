import 'package:flutter/material.dart';

import '../models/store.dart';

/// 가게 상세 머리 그림: 업종(음식 분류)·술 종류에 맞는 캐릭터 장면. 이자카야·일식은 일본 느낌.
class SceneImage extends StatelessWidget {
  const SceneImage(this.store, {super.key, this.height = 200, this.url, this.waiting = false});

  /// 대표 음식을 먹는 캐릭터 장면(서버 그림). 없으면 업종별 기본 그림.
  final String? url;

  /// 대표 음식을 아직 받는 중 — 기본 그림을 잠깐 보였다 바뀌지 않게 빈 바탕만.
  final bool waiting;

  final Store store;
  final double height;

  static String assetFor(Store s) {
    // 술집이면서 사케가 있으면 이자카야 장면, 혼술 전용은 대표 술 장면
    if (s.kind == StoreKind.honsul || (s.cuisines.contains(Cuisine.bar) && s.cuisines.length == 1)) {
      if (s.drinks.contains(Drink.sake) || s.cuisines.contains(Cuisine.japanese)) return 'assets/scenes/drink_sake.jpg';
      for (final d in [Drink.soju, Drink.beer, Drink.makgeolli, Drink.wine, Drink.whisky]) {
        if (s.drinks.contains(d)) return 'assets/scenes/drink_${d.name}.jpg';
      }
      return 'assets/scenes/cuisine_bar.jpg';
    }
    const order = [
      Cuisine.korean, Cuisine.japanese, Cuisine.chinese, Cuisine.western, Cuisine.snack, Cuisine.meat,
      Cuisine.chicken, Cuisine.burgerPizza, Cuisine.asian, Cuisine.cafe, Cuisine.bar,
    ];
    for (final c in order) {
      if (s.cuisines.contains(c)) {
        return switch (c) {
          Cuisine.burgerPizza => 'assets/scenes/cuisine_burger.jpg',
          _ => 'assets/scenes/cuisine_${c.name}.jpg',
        };
      }
    }
    // 분류가 없는 자동 등록 가게: 이름으로 추정
    final n = s.name;
    if (RegExp(r'이자카야|이자까야').hasMatch(n)) return 'assets/scenes/drink_sake.jpg';
    if (RegExp(r'버거|맥도날드|KFC|롯데리아|맘스터치', caseSensitive: false).hasMatch(n)) return 'assets/scenes/cuisine_burger.jpg';
    return 'assets/scenes/cuisine_korean.jpg';
  }

  Widget _asset() => Image.asset(assetFor(store), height: height, width: double.infinity, fit: BoxFit.cover, alignment: const Alignment(0, -0.3));

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: SizedBox(
        height: height,
        width: double.infinity,
        child: waiting
            ? const ColoredBox(color: Color(0xFFEDEFF2))
            : url == null
                ? _asset()
                : Image.network(
                    url!,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => _asset(),
                    frameBuilder: (_, child, frame, sync) => sync || frame != null
                        ? child
                        : const ColoredBox(color: Color(0xFFEDEFF2)),
                  ),
      ),
    );
  }
}
