import 'package:flutter_test/flutter_test.dart';
import 'package:honbap/util/en_text.dart';

void main() {
  test('가게 이름', () {
    expect(storeNameEn('석가네갈비탕'), 'Seokgane Galbitang');
    expect(storeNameEn('굴국밥뚝배기'), 'Gulgukbap Ttukbaegi');
    expect(storeNameEn('맘스터치NC백화점 부산대점'), "Mom's Touch NC Dept. Store Busandae Branch");
    expect(storeNameEn('장수할매국밥'), 'Jangsu Halmae Gukbap');
    expect(storeNameEn('전주콩나물국밥 전문점'), 'Jeonju Kongnamulgukbap');
    expect(storeNameEn('실내포장마차'), 'Sillae Pocha');
  });
  test('업종·주소', () {
    expect(categoryEn('백반/한정식'), 'Korean set meals');
    expect(addressEn('대구광역시 서구 북비산로 112'), '112 Bukbisan-ro, Seo-gu, Daegu');
    expect(addressEn('부산광역시 금정구 부산대학로63번길 2'), '2 Busandaehak-ro 63beon-gil, Geumjeong-gu, Busan');
    expect(addressEn('대구광역시 북구 한강로6길 18'), '18 Hangang-ro 6-gil, Buk-gu, Daegu');
  });
}
