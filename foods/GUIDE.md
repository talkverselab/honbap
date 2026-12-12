# 음식 설명 만들기 — 작업 안내

혼술혼밥(Honbap: Table for One) 앱은 한국 식당의 메뉴를 외국인에게도 설명하려고 한다.
이 폴더의 음식 이름 목록에 **외국인이 먹기 전에 알아야 할 것**을 붙이는 것이 이 작업이다.

## 받는 것
| 파일 | 내용 |
|---|---|
| `foods_common_300.csv` | **1차 작업 대상.** 한국에서 흔히 파는 음식 앞쪽 300개(번호·대표 이름·다른 이름·영어 이름·종류) |
| `foods_final.csv` / `.json` | 전체 4,929개. 구분: 한국에서 흔함 1,265 / 외국 음식 756 / 드묾 2,227 / 재료·분류 351 / 상표·제품 330 |

목록은 위키데이터의 요리·음료 이름과 전국 음식점 상호에서 뽑았고, 구분과 "다른 이름" 묶음은 모델이 판정했다(사람 검수 전). 언급 수는 네이버 블로그 검색 결과 수라 부정확하다 — 순서 참고용으로만 쓴다.

## 할 일
1. `foods_common_300.csv` 의 300개 음식마다 아래 항목을 채워 `foods/desc/descriptions.jsonl` 에 한 줄에 한 음식씩 쓴다(UTF-8).
2. 목록 자체의 잘못(음식이 아님, 다른 음식끼리 묶임, 대표 이름이 어색함, 빠진 흔한 음식)은 `foods/desc/list_fixes.md` 에 적는다. 목록 파일은 직접 고치지 않는다.
3. 끝나면 300개를 다 채웠는지, 필수 항목이 비지 않았는지, JSON 이 줄마다 올바른지 확인하고 풀 리퀘스트로 올린다.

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

## 지켜야 할 것
- 설명은 "보통의 조리법 기준"이다. 가게마다 다를 수 있는 것(육수 재료, 고명)은 흔한 쪽으로 쓰되 단정하기 어려우면 confidence 를 낮춘다.
- 알레르기·할랄은 **빠뜨리는 것이 틀리게 넣는 것보다 나쁘다.** 의심되면 넣는다.
- 맛집 추천, 가게 이름, 가격, 효능("몸에 좋다")은 쓰지 않는다.
- 네이버 등 사이트 화면을 긁어 오지 않는다. 공개 자료(위키백과·위키데이터, 한식진흥원 한식 메뉴 외국어 표기 자료, 국립국어원 로마자 표기법)는 참고해도 된다.
- 영어는 쉬운 문장으로. 한국어 낱말을 그대로 쓸 때는 처음에 한 번 풀어 준다.

## 그다음(2차, 지금은 하지 않음)
나머지 흔한 음식 965개 → 외국 음식 756개 순으로 같은 형식. 일본어·중국어 설명은 영어가 확정된 뒤.
