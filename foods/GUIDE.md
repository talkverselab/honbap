# 음식 설명 만들기 + 사진 모으기 — 작업 안내

혼술혼밥(Honbap: Table for One) 앱은 한국 식당의 메뉴를 외국인에게도 설명하려고 한다.
이 폴더의 음식 이름 목록에 **외국인이 먹기 전에 알아야 할 것**을 붙이는 것이 이 작업이다.

## 받는 것
| 파일 | 내용 |
|---|---|
| `foods_common_500.csv` | **1차 작업 대상.** 한국에서 흔히 파는 음식 앞쪽 500개(번호·대표 이름·다른 이름·영어 이름·종류) |
| `foods_final.csv` / `.json` | 전체 4,929개. 구분: 한국에서 흔함 1,265 / 외국 음식 756 / 드묾 2,227 / 재료·분류 351 / 상표·제품 330 |

목록은 위키데이터의 요리·음료 이름과 전국 음식점 상호에서 뽑았고, 구분과 "다른 이름" 묶음은 모델이 판정했다(사람 검수 전). 언급 수는 네이버 블로그 검색 결과 수라 부정확하다 — 순서 참고용으로만 쓴다.

## 할 일
1. `foods_common_500.csv` 의 500개 음식마다 아래 항목을 채워 `foods/desc/descriptions.jsonl` 에 한 줄에 한 음식씩 쓴다(UTF-8).
2. 목록 자체의 잘못(음식이 아님, 다른 음식끼리 묶임, 대표 이름이 어색함, 빠진 흔한 음식)은 `foods/desc/list_fixes.md` 에 적는다. 목록 파일은 직접 고치지 않는다.
3. 끝나면 500개를 다 채웠는지, 필수 항목이 비지 않았는지, JSON 이 줄마다 올바른지 확인하고 풀 리퀘스트로 올린다.

## 한 줄의 모양
```json
{
  "name": "순대국",
  "name_en": "Sundae-guk",
  "gloss_en": "Blood sausage and pork offal soup",
  "summary_ko": "돼지 뼈 육수에 순대와 머릿고기·내장을 넣어 끓인 국밥.",
  "summary_en": "A milky pork-bone soup with Korean blood sausage, head meat and offal, served boiling with rice.",
  "ingredients": [
    {"ko": "돼지 사골 육수", "en": "pork bone broth", "main": true},
    {"ko": "순대", "en": "sundae — pork intestine stuffed with blood, glass noodles and vegetables", "main": true},
    {"ko": "머릿고기·내장", "en": "pork head meat and offal", "main": true},
    {"ko": "들깨가루", "en": "ground perilla seeds"},
    {"ko": "새우젓", "en": "salted fermented shrimp (added at the table)", "hidden": true}
  ],
  "taste": {"spicy": 1, "salty": 2, "sweet": 0, "sour": 0, "fermented": 1, "rich": 3},
  "smell": {"strong": 2, "note_ko": "돼지 내장 특유의 냄새가 난다.", "note_en": "Noticeable pork offal smell."},
  "texture_ko": "순대는 쫀득하고 내장은 쫄깃하다.",
  "texture_en": "Chewy sausage and springy offal.",
  "temperature": "boiling",
  "raw": false,
  "allergens": ["pork", "crustacean", "soy", "wheat", "sesame"],
  "diet": {"vegetarian": false, "vegan": false, "pork": true, "beef": false, "alcohol": false, "seafood": true,
           "halal": "no", "halal_note_en": "Contains pork and pork blood."},
  "how_to_eat_ko": "밥을 말아 먹고, 새우젓·다대기·들깨가루로 간을 맞춘다.",
  "how_to_eat_en": "Put the rice into the soup and season it yourself with salted shrimp, chili paste and perilla powder.",
  "solo": "yes",
  "caution_en": "Arrives boiling in a stone pot. Offal can be a surprise if you expected plain sausage.",
  "confidence": "high"
}
```

## 항목 규칙
- **name**: 목록의 대표 이름 그대로(이것이 키). 바꾸고 싶으면 `list_fixes.md` 에.
- **name_en**: 국립국어원 로마자 표기(하이픈으로 음절 덩어리 구분 가능). 이미 굳은 영어 이름이 있으면 그것(Kimchi, Bibimbap, Tteokbokki). **gloss_en**: 무슨 음식인지 영어로 여섯 낱말 안쪽.
- **summary**: 무엇으로 어떻게 만든 음식인지 한 문장. 광고 문구·감탄 금지.
- **ingredients**: 보통 들어가는 재료를 **빠짐없이**. `main` = 중심 재료. `hidden` = 겉으로 안 보이지만 들어가는 것(멸치·사골 육수, 새우젓, 액젓, 돼지기름, 맛술, 굴소스) — 채식·할랄을 따지는 사람에게 가장 중요하니 꼭 적는다. 외국인이 모를 재료(선지, 막창, 들깨, 젓갈, 청국장)는 `en` 에 한 줄 풀이를 붙인다.
- **taste**: 0~3 정수(0 없음, 1 약함, 2 뚜렷함, 3 강함). `spicy` 3 = 불닭·낙지볶음 수준. `rich` = 기름지고 진한 정도.
- **smell.strong**: 0~3. 2 이상이면 `note` 필수(청국장, 홍어, 곱창, 취두부, 과메기, 젓갈류).
- **temperature**: `boiling`(끓는 채로 나옴) / `hot` / `warm` / `room` / `cold` / `iced`.
- **raw**: 익히지 않은 고기·해산물·달걀이 들어가면 true(육회, 회, 간장게장, 산낙지, 날달걀 올린 것). true 면 `caution_en` 에 무엇이 날것인지.
- **allergens**: `wheat` `egg` `milk` `peanut` `tree_nut` `soy` `crustacean` `shellfish` `fish` `buckwheat` `sesame` `pork` `beef` `chicken` 가운데 해당하는 것 전부. 간장·된장·고추장이 들어가면 `soy` 와 `wheat`.
- **diet.halal**: `no`(돼지·술·돼지기름·선지가 들어감) / `meat_not_certified`(소·닭 등 육류가 들어가며 할랄 도축 여부는 가게마다 다름) / `no_issue_ingredients`(걸리는 재료가 없음 — **인증이 아니다**). `halal` 이라는 값은 쓰지 않는다. 맛술·미림·청주가 보통 들어가는 음식은 `alcohol: true`.
- **solo**: `yes`(1인분이 보통) / `min2`(보통 2인분부터: 닭갈비, 전골, 찜류, 구이 일부) / `varies`.
- **caution_en**: 먹기 전에 알면 좋은 것 한두 문장(뼈째 나옴, 가위로 잘라 먹음, 매우 뜨거움, 살아 움직임). 없으면 빈 문자열.
- **confidence**: `high` / `medium` / `low`. 가게마다 조리법 차이가 큰 음식, 잘 모르는 음식은 낮게. **모르면 지어내지 말고 low 로 두고 `list_fixes.md` 에 적는다.**

## 사진 모으기 (2026-12-13 추가)

설명과 함께, 음식마다 **쓸 수 있는 이용 조건의 사진**을 한 장씩 모은다. 이 사진은 앱에 그대로 싣는 것이 아니라, 우리 화풍의 그림을 만들 때 **참고 사진**으로 넣는다(사진을 보고 다시 그리는 것 = 2차 저작물). 그래서 "고쳐 써도 되는" 조건이어야 한다.

### 어디에 무엇을
- 사진: `foods/photos/<번호 4자리>.jpg` (예: 3번 음식 → `0003.jpg`). 번호는 `foods_common_500.csv` 의 번호.
- 출처 기록: `foods/photos/sources.jsonl` — 사진 한 장에 한 줄.

```json
{"no": 3, "name": "돈가스", "file": "0003.jpg", "source_page": "https://commons.wikimedia.org/wiki/File:…", "author": "작성자 이름", "license": "CC BY-SA 4.0", "license_url": "https://creativecommons.org/licenses/by-sa/4.0/", "attribution": "작성자 이름, CC BY-SA 4.0, Wikimedia Commons", "changed": "긴 변 1600 으로 줄임", "checked_on": "2026-12-13", "note": ""}
```

### 쓸 수 있는 조건
| 조건 | 써도 되나 | 비고 |
|---|---|---|
| CC0 · 퍼블릭 도메인 | 됨 (가장 좋음) | 표시 의무 없음 |
| CC BY | 됨 | 작성자 표시 필요 → `attribution` 을 꼭 채운다 |
| CC BY-SA | 됨, 단 `note` 에 "SA" 표시 | 만든 그림도 같은 조건으로 공개해야 할 수 있어, CC0·BY 가 있으면 그쪽을 먼저 고른다 |
| 공공누리 제1유형 | 됨 | 출처 표시. 2~4유형(상업 금지·변경 금지)은 안 됨 |
| CC BY-NC, BY-ND, BY-NC-ND, BY-NC-SA | **안 됨** | 상업 이용 금지 또는 변경 금지 |
| 조건 표시가 없거나 "All rights reserved" | **안 됨** | |

### 찾을 곳
- 위키미디어 공용(commons.wikimedia.org) — 파일 쪽의 이용 조건을 직접 확인.
- 한국관광공사·공공누리(kogl.or.kr) 등 공공 사진 — 제1유형만.
- Openverse(openverse.org) — 검색 조건을 "상업 이용 가능 + 수정 가능"으로.
- 조건이 CC0 인 Pixabay·Unsplash 계열은 **그 사이트의 자체 이용 약관**을 따르므로, 쓸 때는 `license` 에 "Pixabay License" 처럼 사이트 이름을 그대로 적고 `note` 에 약관 주소를 적는다.

### 쓰면 안 되는 곳
네이버·다음 블로그와 지도, 인스타그램, 배달앱, 가게 홈페이지, 뉴스 기사 사진, 유료 스톡 사이트, 구글 이미지 검색 결과를 그대로 받은 것. 화면을 자동으로 긁어오는 것도 하지 않는다.

### 사진 고르는 기준
- 그 음식 **한 가지**가 가운데에 크게, 위에서 비스듬히 본 각도면 가장 좋다.
- 사람 얼굴·손, 가게 간판·상표·포장 로고, 글자가 크게 들어간 사진은 피한다.
- 원본 긴 변 1,000 픽셀 이상. 저장할 때는 긴 변 1,600 으로 줄이고 JPEG, 한 장 500KB 이하.
- 우리 목록의 이름과 사진의 음식이 정말 같은지 확인한다(예: "냉면"에 비빔냉면 사진을 쓰면 `note` 에 적는다).
- 맞는 사진이 없으면 **억지로 채우지 않는다.** `sources.jsonl` 에 `{"no": 12, "name": "…", "file": null, "note": "쓸 수 있는 사진 없음"}` 으로 남긴다.

### 범위
먼저 `foods_common_500.csv` 의 500개만. 전체 4,929개는 사진 용량이 커서(2GB 안팎) 저장소에 넣지 않는다 — 500개 결과를 본 뒤에 정한다.

## 지켜야 할 것
- 설명은 "보통의 조리법 기준"이다. 가게마다 다를 수 있는 것(육수 재료, 고명)은 흔한 쪽으로 쓰되 단정하기 어려우면 confidence 를 낮춘다.
- 알레르기·할랄은 **빠뜨리는 것이 틀리게 넣는 것보다 나쁘다.** 의심되면 넣는다.
- 맛집 추천, 가게 이름, 가격, 효능("몸에 좋다")은 쓰지 않는다.
- 네이버 등 사이트 화면을 긁어 오지 않는다. 공개 자료(위키백과·위키데이터, 한식진흥원 한식 메뉴 외국어 표기 자료, 국립국어원 로마자 표기법)는 참고해도 된다.
- 영어는 쉬운 문장으로. 한국어 낱말을 그대로 쓸 때는 처음에 한 번 풀어 준다.

## 그다음(2차, 지금은 하지 않음)
나머지 흔한 음식 965개 → 외국 음식 756개 순으로 같은 형식. 일본어·중국어 설명은 영어가 확정된 뒤.

## 2차 요청 (2026-12-13, 1차 설명 500개를 받은 뒤)

1차 설명(`foods/desc/descriptions.jsonl` 499줄)은 main 에 합쳤다. 목록에서는 452 보신탕을 지우고(번호는 당기지 않는다 — 452 는 빈 번호), 45 와인을 beverage 로 고쳤다. 아래 세 가지를 더 부탁한다. 급한 순서대로다.

### ① 겉모습 설명 `look_en` — 그림 만들 때 쓴다 (가장 급함)
우리 그림 모델은 한국 음식 이름을 모른다(떡볶이를 밥 덩어리로, 순대국을 완자탕으로 그렸다). 이름 대신 **눈에 보이는 모습을 영어로 풀어 쓰면** 24종 중 22종이 맞게 나왔다. 그래서 음식마다 겉모습 설명이 필요하다. `summary_en` 은 "무엇으로 만드는가"라서 그림에는 모자란다.

`foods/desc/look.jsonl` 에 한 줄에 한 음식(설명이 있는 499개 전부):
```json
{"name": "떡볶이", "look_en": "A shallow white bowl of thick finger-length cylindrical white rice cakes and flat triangular fish cake slices coated in glossy bright red sauce, topped with a halved boiled egg and chopped green onion.", "vessel": "shallow bowl", "view": "three-quarter", "look_confidence": "high"}
```
- **look_en**: 한두 문장, 25~45 낱말. 순서는 **그릇 → 주된 덩어리의 모양·크기·색 → 국물이나 소스의 색과 윤기 → 위에 올린 것**.
- 한국어 로마자 이름(tteok, sundae, gochujang)은 쓰지 않는다. 모델이 모른다. "cylindrical white rice cakes", "dark blood sausage slices", "red chili sauce" 처럼 **모양과 색**으로 쓴다. 영어로 굳은 이름(kimchi, tofu, ramen, sushi)은 써도 된다.
- 1인분 한 그릇만. 곁들임 반찬·수저·사람·상표·글자는 쓰지 않는다. 술·음료는 잔이나 병 하나(상표 없음).
- 맛·냄새·먹는 법은 쓰지 않는다(눈에 안 보인다).
- **vessel**: `bowl` `shallow bowl` `stone pot` `plate` `platter` `tray` `basket` `skewer` `cup` `glass` `bottle` `hand-held`(버거·김밥 한 줄처럼 그릇이 없는 것) 가운데 하나.
- **view**: `three-quarter`(보통) / `top`(피자·전·비빔밥처럼 위에서 봐야 알아보는 것) / `side`(버거·샌드위치·잔에 담긴 음료).
- 넓은 분류(국수, 찌개, 케이크)는 1차 설명에서 기준으로 삼은 음식의 모습을 쓴다.
- 어떻게 생겼는지 확신이 없으면 지어내지 말고 `look_confidence: "low"`.

### ② 사진 (위 "사진 모으기" 그대로, 아직 안 받음)
바뀐 것 두 가지만 더한다.
- 사진 속에 **음식이 하나만** 있어야 한다. 시험해 보니 그림 모델이 사진의 병·화분·옆 접시까지 그대로 따라 그렸고, 음식만 잘라 내는 도구(`tools/food_crop.swift`)도 음식이 둘이면 엉뚱한 쪽을 골랐다. 여러 접시가 놓인 상차림 사진은 고르지 않는다.
- 흐리거나 재료가 안 보이는 사진(국물만 보이는 순대국)은 쓰지 않는다. 주재료가 눈에 보여야 한다.
- ①로도 잘 그려지는 음식(버거·피자·파스타·라면·초밥 같은 세계 공통 음식)보다 **한국에만 있는 음식을 먼저** 모은다.

### ③ 묶음 `foods/desc/groups.jsonl`
`list_fixes.md` 의 "같은 음식이 두 번 있음"을 기계가 읽을 수 있게 정리한다. 그림을 묶음마다 한 장만 그리고, 앱에서 같은 음식을 한 번만 보여 주려는 것이다.
```json
{"main": "돈가스", "same": ["카츠", "수제돈까스", "옛날돈까스"], "variants": ["왕돈까스"], "note": ""}
```
- **same** = 사실상 같은 음식(그림·설명을 함께 써도 됨). **variants** = 모습이나 재료가 눈에 띄게 다른 하위 메뉴(그림은 따로).
- 조리 방식·가게 형태·조합(숯불구이, 회전초밥, 치맥)은 `{"main": "숯불구이", "not_a_dish": true, "note": "조리 방식"}` 으로 표시한다.
- 확실한 것만 묶는다. 애매하면 묶지 말고 `note` 에 적는다.

끝나면 1차와 같은 방식으로 스스로 검사하고(줄 수, 이름이 설명 파일과 일치, 값 목록, 낱말 수) 풀 리퀘스트로 올린다.
