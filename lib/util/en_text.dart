// 영어 화면용 표기: 가게 이름(로마자 + 아는 브랜드·음식 낱말 띄어쓰기), 업종, 주소.
// 서버에는 한글 이름만 있어 앱에서 바꾼다. 로마자는 국어의 로마자 표기법(소리 나는 대로)의 기본 규칙만 적용.

const _ini = [
  'g',
  'kk',
  'n',
  'd',
  'tt',
  'r',
  'm',
  'b',
  'pp',
  's',
  'ss',
  '',
  'j',
  'jj',
  'ch',
  'k',
  't',
  'p',
  'h',
];
const _vow = [
  'a',
  'ae',
  'ya',
  'yae',
  'eo',
  'e',
  'yeo',
  'ye',
  'o',
  'wa',
  'wae',
  'oe',
  'yo',
  'u',
  'wo',
  'we',
  'wi',
  'yu',
  'eu',
  'ui',
  'i',
];
// 받침: [끝소리, 뒤에 모음이 올 때 넘어가는 소리]
const _fin = [
  ['', ''],
  ['k', 'g'],
  ['k', 'kk'],
  ['k', 'ks'],
  ['n', 'n'],
  ['n', 'nj'],
  ['n', 'n'],
  ['t', 'd'],
  ['l', 'r'],
  ['k', 'lg'],
  ['m', 'lm'],
  ['l', 'lb'],
  ['l', 'ls'],
  ['l', 'lt'],
  ['p', 'lp'],
  ['l', 'r'],
  ['m', 'm'],
  ['p', 'b'],
  ['p', 'ps'],
  ['t', 's'],
  ['t', 'ss'],
  ['ng', 'ng'],
  ['t', 'j'],
  ['t', 'ch'],
  ['k', 'k'],
  ['t', 't'],
  ['p', 'p'],
  ['t', 'h'],
];

bool _isHangul(int c) => c >= 0xAC00 && c <= 0xD7A3;

/// 한글 한 덩어리를 로마자로(첫 글자 대문자).
String romanize(String s) {
  final b = StringBuffer();
  final r = s.runes.toList();
  for (var i = 0; i < r.length; i++) {
    final c = r[i];
    if (!_isHangul(c)) {
      b.writeCharCode(c);
      continue;
    }
    final k = c - 0xAC00, f = k % 28;
    var ini = _ini[k ~/ 588];
    final prev = i > 0 && _isHangul(r[i - 1]) ? (r[i - 1] - 0xAC00) % 28 : 0;
    if (ini == 'r' && (prev == 8 || prev == 4)) ini = 'l'; // ㄹㄹ·ㄴㄹ → ll
    if (ini == 'n' && prev == 8) ini = 'l'; // ㄹㄴ → ll
    b.write(ini);
    b.write(_vow[(k % 588) ~/ 28]);
    if (f == 0) continue;
    final next = i + 1 < r.length && _isHangul(r[i + 1])
        ? r[i + 1] - 0xAC00
        : -1;
    if (next < 0) {
      b.write(_fin[f][0]);
      continue;
    }
    final ni = next ~/ 588;
    if (ni == 11) {
      b.write(f == 21 ? 'ng' : _fin[f][1]); // 뒤가 모음: 받침이 넘어간다
    } else if (ni == 2 || ni == 6) {
      b.write(
        const {'k': 'ng', 't': 'n', 'p': 'm'}[_fin[f][0]] ?? _fin[f][0],
      ); // 콧소리 앞
    } else if (ni == 5 && (f == 4 || f == 8)) {
      b.write('l');
    } else {
      b.write(_fin[f][0]);
    }
  }
  final o = b.toString();
  return o.isEmpty ? o : o[0].toUpperCase() + o.substring(1);
}

// 널리 쓰는 영어 이름이 있는 브랜드.
const _brands = {
  '맘스터치': "Mom's Touch",
  '롯데리아': 'Lotteria',
  '버거킹': 'Burger King',
  '맥도날드': "McDonald's",
  '서브웨이': 'Subway',
  '노브랜드버거': 'No Brand Burger',
  '프랭크버거': 'Frank Burger',
  '한솥도시락': 'Hansot Dosirak',
  '투다리': 'Tudari',
  '백화점': 'Dept. Store',
  '이자카야': 'Izakaya',
  '포장마차': 'Pocha',
  '식당': 'Sikdang',
  '전문점': '',
  '본점': 'Main Branch',
};
// 이름 속에서 따로 띄어 쓸 음식 낱말(긴 것부터 찾는다).
const _foods = [
  '돼지국밥',
  '순대국밥',
  '콩나물국밥',
  '소고기국밥',
  '굴국밥',
  '뼈해장국',
  '해장국',
  '순대국',
  '설렁탕',
  '갈비탕',
  '추어탕',
  '삼계탕',
  '감자탕',
  '곰탕',
  '육개장',
  '칼국수',
  '수제비',
  '냉면',
  '국수',
  '국밥',
  '뚝배기',
  '돈까스',
  '돈가스',
  '초밥',
  '라멘',
  '우동',
  '짬뽕',
  '짜장',
  '족발',
  '보쌈',
  '삼겹살',
  '갈비',
  '곱창',
  '막창',
  '순대',
  '떡볶이',
  '김밥',
  '만두',
  '치킨',
  '통닭',
  '횟집',
  '찌개',
  '두부',
  '비빔밥',
  '백반',
  '분식',
  '할매',
  '할머니',
];

/// 가게 이름의 영어 표기. 예: 석가네갈비탕 → Seokgane Galbitang, 맘스터치 부산대점 → Mom's Touch Busandae Branch
String storeNameEn(String name) {
  final out = <String>[];
  for (var w in name.split(RegExp(r'\s+'))) {
    if (w.isEmpty) continue;
    var branch = false;
    if (w.length > 2 &&
        w.endsWith('점') &&
        !w.endsWith('전문점') &&
        !w.endsWith('백화점') &&
        !w.endsWith('본점')) {
      w = w.substring(0, w.length - 1);
      branch = true;
    }
    var i = 0;
    final buf = StringBuffer();
    void flush() {
      if (buf.isNotEmpty) out.add(romanize(buf.toString()));
      buf.clear();
    }

    while (i < w.length) {
      final rest = w.substring(i);
      final brand = _brands.keys
          .where(rest.startsWith)
          .fold<String?>(
            null,
            (a, k) => a == null || k.length > a.length ? k : a,
          );
      if (brand != null) {
        flush();
        if (_brands[brand]!.isNotEmpty) out.add(_brands[brand]!);
        i += brand.length;
        continue;
      }
      final food = _foods
          .where(rest.startsWith)
          .fold<String?>(
            null,
            (a, k) => a == null || k.length > a.length ? k : a,
          );
      if (food != null) {
        flush();
        out.add(romanize(food));
        i += food.length;
        continue;
      }
      buf.write(w[i]);
      i++;
    }
    flush();
    if (branch) out.add('Branch');
  }
  return out.join(' ');
}

const _cats = {
  '국/탕/찌개류': 'Soups & stews',
  '백반/한정식': 'Korean set meals',
  '버거': 'Burgers',
  '햄버거': 'Burgers',
  '한식': 'Korean',
  '호프,요리주점': 'Pub',
  '일본식주점': 'Izakaya',
  '이자카야': 'Izakaya',
  '중국요리': 'Chinese',
  '중식': 'Chinese',
  '일식': 'Japanese',
  '일식당': 'Japanese',
  '일식집': 'Japanese',
  '토스트/샌드위치/샐러드': 'Sandwiches & salads',
  '분식': 'Snack food',
  '돈까스,우동': 'Pork cutlet & udon',
  '돈가스': 'Pork cutlet',
  '초밥,롤': 'Sushi',
  '술집': 'Bar',
  '국밥': 'Rice soup',
  '바(BAR)': 'Bar',
  '국수': 'Noodles',
  '국수/칼국수': 'Noodles',
  '칼국수': 'Knife-cut noodles',
  '칵테일바': 'Cocktail bar',
  '일본식라면': 'Ramen',
  '육류,고기': 'Grilled meat',
  '순대': 'Sundae (blood sausage)',
  '해물,생선': 'Seafood',
  '참치회': 'Tuna sashimi',
  '회': 'Sashimi',
  '일식 회/초밥': 'Sashimi & sushi',
  '양식': 'Western',
  '감자탕': 'Pork bone stew',
  '베트남음식': 'Vietnamese',
  '실내포장마차': 'Pocha (casual bar)',
  '찌개,전골': 'Stews & hot pots',
  '요리주점': 'Pub',
  '요리 주점': 'Pub',
  '와인바': 'Wine bar',
  '한식뷔페': 'Korean buffet',
  '닭요리': 'Chicken',
  '해장국': 'Hangover soup',
  '카페': 'Cafe',
  '냉면': 'Cold noodles',
  '두부전문점': 'Tofu',
  '치킨': 'Fried chicken',
  '오뎅바': 'Fish cake bar',
  '갈비': 'Grilled ribs',
  '샤브샤브': 'Shabu-shabu',
  '족발,보쌈': 'Pork trotters & bossam',
  '설렁탕': 'Ox bone soup',
  '맥주,호프': 'Beer pub',
  '음식점': 'Restaurant',
  '곱창,막창': 'Grilled intestines',
  '이탈리안': 'Italian',
  '삼겹살': 'Grilled pork belly',
  '곰탕': 'Beef bone soup',
  '떡볶이': 'Tteokbokki',
};

/// 업종의 영어 표기. 모르는 업종(브랜드 이름 등)은 가게 이름 규칙으로 옮긴다.
String categoryEn(String c) => _cats[c] ?? storeNameEn(c);

const _sido = {
  '서울특별시': 'Seoul',
  '서울': 'Seoul',
  '부산광역시': 'Busan',
  '부산': 'Busan',
  '대구광역시': 'Daegu',
  '대구': 'Daegu',
  '인천광역시': 'Incheon',
  '인천': 'Incheon',
  '광주광역시': 'Gwangju',
  '광주': 'Gwangju',
  '대전광역시': 'Daejeon',
  '대전': 'Daejeon',
  '울산광역시': 'Ulsan',
  '울산': 'Ulsan',
  '세종특별자치시': 'Sejong',
  '경기도': 'Gyeonggi-do',
  '경기': 'Gyeonggi-do',
  '강원특별자치도': 'Gangwon-do',
  '강원도': 'Gangwon-do',
  '강원': 'Gangwon-do',
  '충청북도': 'Chungcheongbuk-do',
  '충북': 'Chungcheongbuk-do',
  '충청남도': 'Chungcheongnam-do',
  '충남': 'Chungcheongnam-do',
  '전북특별자치도': 'Jeollabuk-do',
  '전라북도': 'Jeollabuk-do',
  '전북': 'Jeollabuk-do',
  '전라남도': 'Jeollanam-do',
  '전남': 'Jeollanam-do',
  '경상북도': 'Gyeongsangbuk-do',
  '경북': 'Gyeongsangbuk-do',
  '경상남도': 'Gyeongsangnam-do',
  '경남': 'Gyeongsangnam-do',
  '제주특별자치도': 'Jeju-do',
  '제주': 'Jeju-do',
};

/// 도로명 주소의 영어 표기(작은 단위부터). 예: 대구광역시 서구 북비산로 112 → 112 Bukbisan-ro, Seo-gu, Daegu
String addressEn(String a) {
  final t = a.split(RegExp(r'\s+')).where((x) => x.isNotEmpty).toList();
  if (t.isEmpty) return a;
  final parts = <String>[];
  var tail = '';
  for (var i = 0; i < t.length; i++) {
    final w = t[i];
    if (_sido.containsKey(w)) {
      parts.add(_sido[w]!);
    } else if (RegExp(r'^[가-힣0-9]+(로|길)$').hasMatch(w)) {
      final m = RegExp(r'^([가-힣]+?)(대로|로)?(\d+)?(번)?(길)?$').firstMatch(w);
      if (m == null || (m[2] == null && m[5] == null)) {
        parts.add(romanize(w));
      } else {
        var s = romanize(m[1]!);
        if (m[2] != null) s += '-${m[2] == '대로' ? 'daero' : 'ro'}';
        if (m[5] != null)
          s += m[3] != null
              ? ' ${m[3]}${m[4] != null ? 'beon' : ''}-gil'
              : '-gil';
        parts.add(s);
      }
    } else if (RegExp(r'^[가-힣]+(시|군|구|읍|면|동|리)$').hasMatch(w)) {
      parts.add(
        '${romanize(w.substring(0, w.length - 1))}-${romanize(w.substring(w.length - 1)).toLowerCase()}',
      );
    } else {
      tail = t
          .sublist(i)
          .map((x) => RegExp(r'[가-힣]').hasMatch(x) ? romanize(x) : x)
          .join(' '); // 건물 번호·층·호
      break;
    }
  }
  final rev = parts.reversed.join(', ');
  return tail.isEmpty ? rev : '$tail $rev';
}
