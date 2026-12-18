#!/usr/bin/python3
"""트래블러 모드(외국어 화면)의 추천 기준 표 → worker/src/traveler.js.
  /usr/bin/python3 tools/traveler_dishes.py
가게 이름·업종에 고유 음식 이름이 들어 있으면 위로 올린다. 순서 = 그 지역 대표 음식 > 블로그에 많이 소개된 한국 음식.
블로그 수 = foods/foods_final.csv 의 "블로그 언급"(음식 이름별 네이버 블로그 검색 결과 수, 가게별 수가 아님).
줄: 지역|음식(가게 이름에서 찾을 말, 쉼표로 여러 개)|영어 이름|영어 한 줄"""
import csv, json, math, os, re
ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
REGION = {  # 주소 앞머리 정규식
 '부산': '^부산', '대구': '^대구', '서울': '^서울', '인천': '^인천', '대전': '^대전', '울산': '^울산', '제주': '^제주',
 '전북': '^(전북|전라북도)', '광주전남': '^(전남|전라남도|광주)', '강원': '^(강원)', '경남': '^(경남|경상남도)', '경북': '^(경북|경상북도)',
 '충남': '^(충남|충청남도|세종)', '충북': '^(충북|충청북도)', '경기': '^(경기)',
 '춘천': '^강원.*춘천', '강릉': '^강원.*강릉', '속초': '^강원.*속초', '전주': '^(전북|전라북도).*전주', '통영': '^(경남|경상남도).*통영',
 '안동': '^(경북|경상북도).*안동', '포항': '^(경북|경상북도).*포항', '수원': '^경기.*수원', '의정부': '^경기.*의정부', '목포': '^(전남|전라남도).*목포', '여수': '^(전남|전라남도).*여수',
}
RAW = '''
부산|돼지국밥|Dwaeji-gukbap|Busan's signature pork and rice soup
부산|밀면|Milmyeon|Busan-style cold wheat noodles
부산|낙곱새|Nakgopsae|Spicy octopus, tripe and shrimp hot pot from Busan
부산|꼼장어,곰장어|Kkomjangeo|Grilled hagfish, a Busan specialty
부산|복국,복어|Bokguk|Clear pufferfish soup
부산|어묵,오뎅|Eomuk|Busan fish cake
부산|재첩|Jaecheop-guk|Small freshwater clam soup
대구|막창|Makchang|Grilled pork or beef intestine, Daegu's favorite
대구|뭉티기|Mungtigi|Daegu-style thick-cut raw beef
대구|납작만두|Napjak-mandu|Flat pan-fried dumplings from Daegu
대구|찜갈비|Jjim-galbi|Daegu's spicy garlic braised short ribs
대구|따로국밥|Ttaro-gukbap|Daegu beef soup served with rice on the side
서울|설렁탕|Seolleongtang|Milky ox-bone soup, a Seoul classic
서울|닭한마리|Dak-hanmari|Whole chicken hot pot from Seoul
서울|평양냉면|Pyeongyang naengmyeon|Mild buckwheat cold noodles
서울|빈대떡|Bindae-tteok|Mung bean pancake
인천|쫄면|Jjolmyeon|Chewy spicy cold noodles, born in Incheon
인천|닭강정|Dakgangjeong|Sweet crispy fried chicken bites
대전|칼국수|Kalguksu|Knife-cut noodle soup, Daejeon's everyday dish
대전|두부두루치기|Dubu-duruchigi|Daejeon's spicy stir-fried tofu
울산|언양불고기|Eonyang bulgogi|Thin grilled beef patties from Eonyang
제주|고기국수|Gogi-guksu|Jeju pork noodle soup
제주|흑돼지|Jeju black pork|Grilled Jeju black pork
제주|갈치|Galchi|Jeju cutlassfish, grilled or braised
제주|몸국|Momguk|Jeju pork and seaweed soup
제주|전복|Jeonbok|Jeju abalone porridge or hot pot
제주|해물뚝배기|Haemul-ttukbaegi|Jeju seafood stew in an earthen pot
제주|보말|Bomal|Jeju top-shell noodle soup or porridge
전주|비빔밥|Jeonju bibimbap|Bibimbap in its hometown
전북|콩나물국밥|Kongnamul-gukbap|Bean sprout and rice soup
전북|피순대|Pi-sundae|Jeonju-style blood sausage
광주전남|떡갈비|Tteok-galbi|Grilled minced short rib patties
광주전남|오리탕|Ori-tang|Gwangju duck stew with perilla
광주전남|육전|Yukjeon|Pan-fried beef slices in egg batter
광주전남|상추튀김|Sangchu-twigim|Fritters wrapped in lettuce, a Gwangju snack
광주전남|꼬막|Kkomak|Cockles, a South Jeolla specialty
광주전남|홍어|Hongeo|Fermented skate, a bold local taste
목포|낙지|Nakji|Mokpo small octopus
여수|게장|Gejang|Marinated crab, Yeosu style
춘천|닭갈비|Dak-galbi|Spicy stir-fried chicken, in its hometown
강원|막국수|Makguksu|Buckwheat noodles from Gangwon
강릉|순두부|Chodang sundubu|Gangneung's soft tofu
강원|옹심이|Gamja-ongsimi|Potato dumpling soup
강원|황태|Hwangtae|Dried pollock soup or grill
속초|오징어순대|Ojingeo-sundae|Stuffed squid from Sokcho
강원|곤드레|Gondre-bap|Rice with thistle greens
통영|충무김밥|Chungmu-gimbap|Plain mini rice rolls with spicy squid
통영|굴|Gul|Tongyeong oysters
경남|아구찜,아귀찜|Agu-jjim|Spicy braised monkfish from Masan
경남|진주냉면|Jinju naengmyeon|Jinju-style cold noodles with beef pancake
안동|찜닭|Andong jjimdak|Soy-braised chicken with glass noodles, in its hometown
안동|간고등어|Gan-godeungeo|Andong salted mackerel
포항|물회|Mulhoe|Cold raw fish soup from Pohang
포항|과메기|Gwamegi|Half-dried herring or saury
충남|어죽|Eojuk|Freshwater fish porridge
충북|올갱이,다슬기|Olgaengi-guk|Freshwater snail soup
충북|도리뱅뱅|Doribaengbaeng|Pan-fried small river fish in spicy glaze
수원|왕갈비|Suwon wang-galbi|Suwon's king-size grilled short ribs
수원|통닭|Suwon tongdak|Old-style whole fried chicken
의정부|부대찌개|Budae-jjigae|Army base stew, in its hometown
-|국밥|Gukbap|Hot soup with rice
-|순대국,순댓국|Sundae-guk|Blood sausage and pork soup
-|해장국|Haejang-guk|Hearty "hangover" soup
-|설렁탕|Seolleongtang|Milky ox-bone soup
-|곰탕|Gomtang|Clear beef bone soup
-|갈비탕|Galbi-tang|Beef short rib soup
-|삼계탕|Samgye-tang|Ginseng chicken soup
-|감자탕|Gamja-tang|Pork backbone and potato stew
-|추어탕|Chueo-tang|Loach soup
-|육개장|Yukgaejang|Spicy shredded beef soup
-|김치찌개|Kimchi-jjigae|Kimchi stew
-|된장찌개|Doenjang-jjigae|Soybean paste stew
-|순두부|Sundubu-jjigae|Soft tofu stew
-|부대찌개|Budae-jjigae|Army base stew
-|비빔밥|Bibimbap|Rice mixed with vegetables and chili paste
-|불고기|Bulgogi|Marinated grilled beef
-|삼겹살|Samgyeopsal|Grilled pork belly
-|갈비|Galbi|Grilled short ribs
-|닭갈비|Dak-galbi|Spicy stir-fried chicken
-|찜닭|Jjimdak|Soy-braised chicken with glass noodles
-|보쌈|Bossam|Boiled pork wraps
-|족발|Jokbal|Braised pig's trotters
-|곱창|Gopchang|Grilled intestines
-|냉면|Naengmyeon|Cold buckwheat noodles
-|칼국수|Kalguksu|Knife-cut noodle soup
-|수제비|Sujebi|Hand-torn dough soup
-|콩국수|Kong-guksu|Cold soy milk noodles
-|국수|Guksu|Korean noodles
-|만두|Mandu|Korean dumplings
-|떡볶이|Tteokbokki|Spicy rice cakes
-|김밥|Gimbap|Seaweed rice rolls
-|죽|Juk|Rice porridge
-|쌈밥|Ssambap|Rice with leaf wraps
-|백반|Baekban|Home-style set meal with side dishes
-|한정식|Hanjeongsik|Korean full-course table
-|보리밥|Bori-bap|Barley rice with vegetables
-|낙지|Nakji|Spicy small octopus
-|쭈꾸미|Jjukkumi|Spicy webfoot octopus
-|아구찜,아귀찜|Agu-jjim|Spicy braised monkfish
-|게장|Gejang|Marinated raw crab
-|장어|Jangeo|Grilled eel
-|조개구이|Jogae-gui|Grilled shellfish
-|닭한마리|Dak-hanmari|Whole chicken hot pot
-|전집,파전,빈대떡|Jeon|Korean savory pancakes
-|막걸리|Makgeolli|Korean rice wine house
-|통닭|Tongdak|Old-style whole fried chicken
'''
blog = {}
for r in csv.DictReader(open(os.path.join(ROOT, 'foods', 'foods_final.csv'), encoding='utf-8-sig')):
    try: blog[r['대표 이름']] = int(r['블로그 언급'] or 0)
    except ValueError: pass
top = math.log(max(blog.values()) + 1)
rows = []
for l in RAW.strip().splitlines():
    reg, ko, en, why = l.split('|'); words = ko.split(',')
    b = max((blog.get(w, 0) for w in words), default=0)
    rows.append({'re': '|'.join(re.escape(w) for w in words), 'ko': words[0], 'en': en, 'why': why,
                 'region': REGION[reg] if reg != '-' else None, 'area': reg if reg != '-' else None,
                 'pop': round(math.log(b + 1) / top, 3) if b else 0.3})
AREA_EN = {'부산': 'Busan', '대구': 'Daegu', '서울': 'Seoul', '인천': 'Incheon', '대전': 'Daejeon', '울산': 'Ulsan', '제주': 'Jeju', '전북': 'Jeonbuk', '광주전남': 'Gwangju·Jeonnam',
           '강원': 'Gangwon', '경남': 'Gyeongnam', '경북': 'Gyeongbuk', '충남': 'Chungnam', '충북': 'Chungbuk', '경기': 'Gyeonggi', '춘천': 'Chuncheon', '강릉': 'Gangneung', '속초': 'Sokcho',
           '전주': 'Jeonju', '통영': 'Tongyeong', '안동': 'Andong', '포항': 'Pohang', '수원': 'Suwon', '의정부': 'Uijeongbu', '목포': 'Mokpo', '여수': 'Yeosu'}
for r in rows: r['area_en'] = AREA_EN.get(r['area'])
out = '// tools/traveler_dishes.py 가 만든 파일 — 직접 고치지 말 것.\nexport const TRAVELER_DISHES = ' + json.dumps(rows, ensure_ascii=False, indent=0).replace('\n', '') + ';\n'
open(os.path.join(ROOT, 'worker', 'src', 'traveler.js'), 'w', encoding='utf-8').write(out)
print(len(rows), '종', sum(1 for r in rows if r['region']), '지역', [(r['ko'], r['pop']) for r in rows[:4]])
