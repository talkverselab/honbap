/// 국적 고르기(선택). 코드는 ISO 3166-1 두 글자, 순서는 방한객이 많은 나라부터.
const countries = <String, (String, String)>{
  'KR': ('한국', 'Korea'),
  'CN': ('중국', 'China'),
  'JP': ('일본', 'Japan'),
  'TW': ('대만', 'Taiwan'),
  'US': ('미국', 'United States'),
  'HK': ('홍콩', 'Hong Kong'),
  'PH': ('필리핀', 'Philippines'),
  'VN': ('베트남', 'Vietnam'),
  'TH': ('태국', 'Thailand'),
  'ID': ('인도네시아', 'Indonesia'),
  'MY': ('말레이시아', 'Malaysia'),
  'SG': ('싱가포르', 'Singapore'),
  'IN': ('인도', 'India'),
  'AU': ('호주', 'Australia'),
  'CA': ('캐나다', 'Canada'),
  'GB': ('영국', 'United Kingdom'),
  'DE': ('독일', 'Germany'),
  'FR': ('프랑스', 'France'),
  'ES': ('스페인', 'Spain'),
  'IT': ('이탈리아', 'Italy'),
  'RU': ('러시아', 'Russia'),
  'MN': ('몽골', 'Mongolia'),
  'UZ': ('우즈베키스탄', 'Uzbekistan'),
  'KZ': ('카자흐스탄', 'Kazakhstan'),
  'SA': ('사우디아라비아', 'Saudi Arabia'),
  'AE': ('아랍에미리트', 'UAE'),
  'TR': ('튀르키예', 'Türkiye'),
  'BR': ('브라질', 'Brazil'),
  'MX': ('멕시코', 'Mexico'),
  'ZZ': ('그 밖의 나라', 'Other'),
};

/// 국기 그림 글자(ZZ 는 지구본).
String flagOf(String code) => code == 'ZZ' || code.length != 2
    ? '🌍'
    : String.fromCharCodes([for (final c in code.codeUnits) 0x1F1E6 + c - 0x41]);

String countryName(String code, {required bool en}) {
  final c = countries[code];
  return c == null ? code : (en ? c.$2 : c.$1);
}
