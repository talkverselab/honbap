import 'dart:io';

import 'package:url_launcher/url_launcher.dart';

import '../models/store.dart';

/// 길찾기는 직접 만들지 않고(Directions API 유료) 지도 앱으로 넘긴다.
/// 앱이 없으면 웹 또는 스토어로 간다.
enum NavApp {
  naver('네이버 지도', 'Naver Map'),
  kakao('카카오맵', 'KakaoMap'),
  tmap('T맵', 'TMAP', car: true),

  /// 자동차 내비(도착지까지 바로 안내 시작).
  naverNavi('네이버 내비', 'Naver Navi', car: true),
  kakaoCar('카카오맵 자동차', 'KakaoMap drive', car: true),
  google('구글 지도', 'Google Maps', car: true),

  /// 기기 기본 지도(아이폰 = 애플 지도, 안드로이드 = 구글 지도) — 한국 지도 앱이 없는 외국인용.
  system('기본 지도', 'Maps');

  const NavApp(this.label, this.labelEn, {this.car = false});
  final String label;
  final String labelEn;

  /// 차로 가는 길 안내(내비)인지 — 화면에서 따로 묶어 보여 준다.
  final bool car;
}

class Directions {
  static const _appName = 'com.talkverse.honbap';

  /// 앱 URL 스킴. 도착지만 넣고 출발지는 앱이 현재 위치로 잡는다.
  static Uri app(NavApp a, Store s) {
    final name = Uri.encodeComponent(s.name);
    return switch (a) {
      NavApp.naver => Uri.parse(
        'nmap://route/public?dlat=${s.lat}&dlng=${s.lng}&dname=$name&appname=$_appName',
      ),
      NavApp.kakao => Uri.parse(
        'kakaomap://route?ep=${s.lat},${s.lng}&by=PUBLICTRANSIT',
      ),
      NavApp.tmap => Uri.parse(
        'tmap://route?goalx=${s.lng}&goaly=${s.lat}&goalname=$name',
      ),
      NavApp.naverNavi => Uri.parse(
        'nmap://navigation?dlat=${s.lat}&dlng=${s.lng}&dname=$name&appname=$_appName',
      ),
      NavApp.kakaoCar => Uri.parse(
        'kakaomap://route?ep=${s.lat},${s.lng}&by=CAR',
      ),
      NavApp.google =>
        Platform.isIOS
            ? Uri.parse(
                'comgooglemaps://?daddr=${s.lat},${s.lng}&directionsmode=driving',
              )
            : Uri.parse('google.navigation:q=${s.lat},${s.lng}&mode=d'),
      NavApp.system => fallback(a, s),
    };
  }

  /// 앱이 없을 때. 네이버·카카오는 웹 지도, T맵은 웹이 없어 스토어.
  static Uri fallback(NavApp a, Store s) {
    final name = Uri.encodeComponent(s.name);
    return switch (a) {
      // 이름만으로 찾으면 같은 이름의 다른 가게가 나올 수 있어 좌표를 함께 넘긴다
      NavApp.naver => Uri.parse(
        'https://map.naver.com/p/search/$name?c=${s.lng},${s.lat},17,0,0,0,dh',
      ),
      NavApp.kakao => Uri.parse(
        'https://map.kakao.com/link/to/$name,${s.lat},${s.lng}',
      ),
      NavApp.tmap =>
        Platform.isIOS
            ? Uri.parse('https://apps.apple.com/kr/app/id431589174')
            : Uri.parse('market://details?id=com.skt.tmap.ku'),
      NavApp.naverNavi => Uri.parse(
        'https://map.naver.com/p/search/$name?c=${s.lng},${s.lat},17,0,0,0,dh',
      ),
      NavApp.kakaoCar => Uri.parse(
        'https://map.kakao.com/link/to/$name,${s.lat},${s.lng}',
      ),
      NavApp.google => Uri.parse(
        'https://www.google.com/maps/dir/?api=1&destination=${s.lat},${s.lng}&travelmode=driving',
      ),
      NavApp.system =>
        Platform.isIOS
            ? Uri.parse(
                'https://maps.apple.com/?daddr=${s.lat},${s.lng}&q=$name',
              )
            : Uri.parse(
                'https://www.google.com/maps/dir/?api=1&destination=${s.lat},${s.lng}',
              ),
    };
  }

  static Future<void> open(NavApp a, Store s) async {
    try {
      if (await launchUrl(app(a, s), mode: LaunchMode.externalApplication))
        return;
    } catch (_) {
      // 앱이 설치돼 있지 않으면 플랫폼에 따라 false 또는 예외 → 아래 폴백.
    }
    await launchUrl(fallback(a, s), mode: LaunchMode.externalApplication);
  }
}
