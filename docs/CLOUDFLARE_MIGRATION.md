# 혼술혼밥 Supabase → Cloudflare 이관 (1단계 조사 · 2단계 설계)

작성 2026-10-26 · 지침 `~/cloudflare-migration/GUIDE.md` · 범위 = 앱 `~/honbap`(M6) + 서버 도구 `M4:~/honbap-server`(등록 워커·주간 갱신)
상태: **조사·설계까지 완료. 데이터 적재·전환은 Supabase 제한 해제 + 요금제 결정 뒤.**

---

## 1. 조사 — 지금 Supabase 에서 쓰는 것 (공용 프로젝트 `jqtwqzxozfryjlzulxzl`, 2026-10-26 기준)

### 1-1. 표
| 표 | 행 수 | 용량 | 쓰는 곳 | 비고 |
|---|---:|---:|---|---|
| `honbap_leads` | 495,830 | **145 MB** | M4 도구만(영업 리스트) | 앱은 안 씀. 상가정보 원본으로 언제든 다시 만들 수 있음 |
| `place_keywords` | 18,345 | 15 MB | M4 도구 + **다른 앱(외국인·할랄)** | 혼밥·혼술·할랄·외국인/영어 메뉴·비건 키워드 장소. anon 읽기 허용 |
| `honbap_stores` | 6,328 | 4.8 MB | 앱·도구 | 가게(자동 등록·후보·인증). uuid, `cuisines`·`drinks` = text[] |
| `honbap_menus` | 28 | 64 kB | 앱·도구 | 브랜드 공용 메뉴(추정가) |
| `honbap_ratings` | 0 | — | 앱 | 기기당 가게 1건 |
| `honbap_visits` | 0 | — | 앱 | GPS 자동/수동, removed |
| `honbap_reports` | 0 | — | 앱 | 신고 |
| `honbap_points` | 0 | — | 앱(평가 시) | 포인트 원장 |
| `honbap_profiles` | 0 | — | 앱 | 성별·나이대 |
| `honbap_registrations` | 0 | — | 앱·M4 워커 | 사장님 등록 요청 |
| `honbap_ad_requests` | 0 | — | 앱 | 광고 신청 |
| `honbap_store_requests` | 0 | — | (미사용) | 초기 설계 잔재 — 옮기지 않음 |
| `honbap_private.admin_key` | 1 | — | 관리 RPC | 관리 키 sha256 |
| 뷰 `honbap_store_summary` | — | — | 앱 | 공개 가게 + 평점·신고 집계 |

→ 실사용자 데이터(평가·방문·포인트 등)는 **아직 0건**. 옮길 실데이터는 가게·메뉴·키워드뿐이라 이관 위험이 낮다.

### 1-2. 저장소 버킷
| 버킷 | 공개 | 객체 | 쓰는 곳 |
|---|---|---:|---|
| `honbap-biz` | 비공개 | 0 | 앱이 사업자등록증·메뉴판 사진 업로드 → M4 워커가 서비스 키로 읽음 (**민감**) |
| `honbap-menus` | 공개 | 0 | 승인된 가게의 메뉴판 사진(워커가 복사) |
| `tts` (3,622개 · 53 MB) | 공개 | — | **혼밥 아님** — Talkverse 언어앱(`~/talkverse/_legacy/ar` 오디오 재생)에서 씀. 해당 앱 세션 담당 |

### 1-3. RPC · 트리거
- 앱이 부르는 RPC 13개: `honbap_rate`·`honbap_report`·`honbap_visit`·`honbap_set_profile`·`honbap_register`·`honbap_request_ad`·`honbap_recommend`·`honbap_nearest`·`honbap_store_menus`·`honbap_my_ratings`·`honbap_my_visits`·`honbap_my_status`·`honbap_my_registrations` + 뷰 직접 조회(지도 범위·이름 검색·id 목록).
- 관리 RPC `honbap_admin(p_key, action, rows)` 액션 15개: upsert_sdsc · close_missing · upsert_menus · upsert_leads · next_leads · update_lead · lead_stats · pending_registrations · set_registration · stats · reports · upsert_keywords · dedupe_kakao · import_candidates (+ 내부 함수 6개).
- 트리거 4개: `updated_at` 자동 갱신(stores·ratings·registrations), **신고 3건 누적 시 자동 등록·후보 가게 숨김**(reports).
- Postgres 전용 기능 사용: `percentile_cont`(대표 메뉴 가격 중간값·소비 패턴), `acos` 거리 계산, `random()`(뭐 먹지), text[] 겹침(`&&`), jsonb, `distinct on`, 창 함수(`bool_or over`).

### 1-4. 로그인
- **Supabase Auth 안 씀.** 이용자 = 앱이 처음 실행 때 만든 기기 ID(32자 hex, SharedPreferences). → 로그인 이관 문제 없음(지침 5번 해당 없음).

### 1-5. M4 서버 도구가 쓰는 키
- `HONBAP_ADMIN_KEY`(관리 RPC), `HONBAP_SUPABASE_SERVICE_KEY`(비공개 버킷 읽기·메뉴판 복사). 이관 뒤 둘 다 Worker 관리 키 하나로 대체.

---

## 2. 설계

### 2-1. 구성
| 항목 | 이름 | 내용 |
|---|---|---|
| DB | **D1 `honbap-db`** | 가게·메뉴·평가·방문·신고·포인트·프로필·등록·광고·관리 키 + `place_keywords` |
| 파일(비공개) | **R2 `honbap-biz`** | 사업자등록증·등록 시 메뉴판 원본. 공개 도메인 **붙이지 않음**, Worker 만 읽고 씀 |
| 파일(공개) | **R2 `honbap-files`** | 승인된 메뉴판 사진(`menus/<사업자번호>/…`). 사용자가 커스텀 도메인 `honbap-files.talkverse.uk` 연결 |
| API | **Worker `honbap-api`** | 앱·M4 도구 공용. 사용자가 `honbap-api.talkverse.uk` 연결(전엔 `*.workers.dev`) |
| 영업 리스트 | **M4 로컬 SQLite `~/honbap-server/data/leads.db`** | D1 에 안 올림(아래 이유) |

**영업 리스트를 D1 에서 빼는 이유**: 앱이 안 쓰는 관리 전용 자료이고, 상가정보 원본에서 매주 다시 만들 수 있다. 50만 행을 매주 upsert 하면 D1 쓰기량(무료 하루 10만 행)을 혼자 다 쓰고, 145MB 로 DB 를 키운다. M4 도구(`leads_build.py next/stats/update`)만 쓰므로 로컬 SQLite 로 충분. 진행 상태(status·기장 문의)는 같은 파일에 남고, 백업은 PC `D:\api_db\honbap\`.

**`place_keywords` 위치**: 다른 앱(외국인·할랄)도 읽지만 쓰기는 혼밥 도구만 한다 → `honbap-db` 에 두고 Worker 에 **공개 읽기 경로** `GET /places?keyword=할랄&bbox=…` 를 연다. 공용 DB 로 뺄지는 한자 세션 판단에 따름(빼더라도 표 하나라 옮기기 쉬움).

### 2-2. D1 스키마 (SQLite)
변환 규칙: uuid → TEXT(기존 값 유지) · timestamptz/date → TEXT(ISO, KST 기준 날짜는 'YYYY-MM-DD') · boolean → INTEGER 0/1 · text[] → **TEXT(JSON 배열) + 필터용 비트마스크 INTEGER** · jsonb → TEXT(JSON).

```sql
CREATE TABLE stores (
  id TEXT PRIMARY KEY,                 -- 기존 uuid 그대로(앱 기록·딥링크 유지)
  sdsc_id TEXT UNIQUE,                 -- 상가정보 bizesId / 'kakao:<id>' / 'naver:<link>'
  name TEXT NOT NULL, category TEXT, address TEXT,
  lat REAL, lng REAL,
  tier TEXT NOT NULL CHECK (tier IN ('certified','brand_partner','franchise','candidate')),
  kind TEXT NOT NULL CHECK (kind IN ('honbap','honsul','both')),
  cuisines TEXT NOT NULL DEFAULT '[]', cuisine_mask INTEGER NOT NULL DEFAULT 0,
  drinks   TEXT NOT NULL DEFAULT '[]', drink_mask   INTEGER NOT NULL DEFAULT 0,
  share_policy TEXT NOT NULL DEFAULT 'never', share_note TEXT, solo_note TEXT,
  naver_place_id TEXT, source_url TEXT, brand TEXT, biz_no TEXT,
  menu_photos TEXT NOT NULL DEFAULT '[]', solo_price INTEGER,
  founding INTEGER NOT NULL DEFAULT 0, joined_at TEXT, ad_until TEXT,
  status TEXT NOT NULL DEFAULT 'draft', closed_at TEXT, sdsc_seen_at TEXT,
  -- 뷰 대신 저장해 두는 집계(평가·신고 때 Worker 가 같은 트랜잭션에서 갱신)
  n1 INTEGER NOT NULL DEFAULT 0, n2 INTEGER NOT NULL DEFAULT 0, n4 INTEGER NOT NULL DEFAULT 0, n5 INTEGER NOT NULL DEFAULT 0,
  reports_no_solo INTEGER NOT NULL DEFAULT 0,
  created_at TEXT NOT NULL DEFAULT (datetime('now')), updated_at TEXT NOT NULL DEFAULT (datetime('now'))
);
CREATE INDEX stores_geo ON stores(status, lat, lng);
CREATE INDEX stores_name ON stores(name);
CREATE INDEX stores_brand ON stores(brand);

CREATE TABLE menus (id INTEGER PRIMARY KEY, store_id TEXT, brand TEXT, name TEXT NOT NULL, price INTEGER NOT NULL,
  is_solo_main INTEGER NOT NULL DEFAULT 0, is_side INTEGER NOT NULL DEFAULT 0, source TEXT NOT NULL DEFAULT 'owner', photo_url TEXT,
  created_at TEXT NOT NULL DEFAULT (datetime('now')));
CREATE INDEX menus_store ON menus(store_id); CREATE INDEX menus_brand ON menus(brand);

CREATE TABLE ratings (store_id TEXT NOT NULL, device_id TEXT NOT NULL, score INTEGER NOT NULL CHECK (score IN (1,2,4,5)),
  created_at TEXT NOT NULL DEFAULT (datetime('now')), updated_at TEXT NOT NULL DEFAULT (datetime('now')), PRIMARY KEY (store_id, device_id));
CREATE INDEX ratings_device ON ratings(device_id);

CREATE TABLE visits (id INTEGER PRIMARY KEY, device_id TEXT NOT NULL, store_id TEXT NOT NULL, visited_on TEXT NOT NULL,
  source TEXT NOT NULL DEFAULT 'gps', removed INTEGER NOT NULL DEFAULT 0, created_at TEXT NOT NULL DEFAULT (datetime('now')),
  UNIQUE (device_id, store_id, visited_on));
CREATE INDEX visits_store ON visits(store_id);

CREATE TABLE reports (id INTEGER PRIMARY KEY, store_id TEXT NOT NULL, device_id TEXT NOT NULL, reason TEXT NOT NULL, note TEXT,
  created_at TEXT NOT NULL DEFAULT (datetime('now')), UNIQUE (store_id, device_id, reason));
CREATE TABLE points (id INTEGER PRIMARY KEY, device_id TEXT NOT NULL, points INTEGER NOT NULL, reason TEXT NOT NULL, store_id TEXT,
  created_at TEXT NOT NULL DEFAULT (datetime('now')));
CREATE INDEX points_device ON points(device_id);
CREATE TABLE profiles (device_id TEXT PRIMARY KEY, gender TEXT, age_band TEXT, updated_at TEXT NOT NULL DEFAULT (datetime('now')));
CREATE TABLE registrations (id INTEGER PRIMARY KEY, device_id TEXT NOT NULL, status TEXT NOT NULL DEFAULT 'pending',
  biz_doc_key TEXT NOT NULL, menu_photo_keys TEXT NOT NULL DEFAULT '[]', name TEXT NOT NULL, kind TEXT NOT NULL,
  cuisines TEXT NOT NULL DEFAULT '[]', drinks TEXT NOT NULL DEFAULT '[]', share_policy TEXT NOT NULL DEFAULT 'never',
  share_note TEXT, solo_note TEXT, phone TEXT, extracted TEXT, nts_result TEXT, reject_reason TEXT, store_id TEXT,
  created_at TEXT NOT NULL DEFAULT (datetime('now')), updated_at TEXT NOT NULL DEFAULT (datetime('now')));
CREATE INDEX registrations_status ON registrations(status, created_at);
CREATE TABLE ad_requests (id INTEGER PRIMARY KEY, device_id TEXT NOT NULL, store_id TEXT, store_name TEXT, plan TEXT NOT NULL,
  months INTEGER NOT NULL DEFAULT 1, contact TEXT, note TEXT, status TEXT NOT NULL DEFAULT 'new', created_at TEXT NOT NULL DEFAULT (datetime('now')));
CREATE TABLE place_keywords (id INTEGER PRIMARY KEY, keyword TEXT NOT NULL, source TEXT NOT NULL, source_id TEXT, name TEXT NOT NULL,
  category TEXT, address TEXT, road_address TEXT, phone TEXT, lat REAL, lng REAL, url TEXT, query TEXT, sido TEXT, sigungu TEXT, dong TEXT,
  first_seen TEXT NOT NULL, last_seen TEXT NOT NULL, UNIQUE (keyword, source, name, road_address));
CREATE INDEX place_keywords_geo ON place_keywords(keyword, lat, lng);
CREATE TABLE admin_key (id INTEGER PRIMARY KEY CHECK (id = 1), sha256 TEXT NOT NULL);   -- 지금 값 그대로 옮김
```
비트마스크: cuisine = korean 1, chinese 2, japanese 4, western 8, snack 16, meat 32, chicken 64, burger_pizza 128, asian 256, cafe 512, bar 1024 / drink = soju 1, beer 2, makgeolli 4, wine 8, whisky 16, sake 32, cocktail 64. 필터 = `cuisine_mask & ? != 0`.

예상 크기: 가게 6,328 + 키워드 18,345 + 메뉴 → **수 MB**(D1 무료 DB 한도 500MB 의 1~2%).

### 2-3. Worker `honbap-api` 경로 (RPC 1:1 대응)
**앱(기기 ID, 지금과 같은 수준의 권한 — 표 직접 접근 없음)**
| 경로 | 대체하는 것 | 메모 |
|---|---|---|
| `GET /stores?bbox=s,w,n,e` | 뷰 지도 범위 조회 | published 만, rank_score(집계 열로 계산) 순 300건 |
| `GET /stores/search?q=` | 뷰 이름 검색 | `name LIKE` 50건 |
| `GET /stores?ids=a,b,…` | 뷰 id 목록 | 내 기록장 |
| `GET /stores/:id/menus` | `honbap_store_menus` | 가게 메뉴 없으면 브랜드 공용 |
| `POST /rate` | `honbap_rate` | **batch**: ratings upsert + stores 집계(n1~n5) 증감 + 첫 평가면 points 100 + 5/20/50건 배지 |
| `POST /report` | `honbap_report` + 자동 숨김 트리거 | batch: reports insert + reports_no_solo 증가 + 3건↑ & franchise/candidate 면 status 변경 |
| `POST /visit` · `GET /me/visits` | `honbap_visit`·`honbap_my_visits` | |
| `POST /profile` | `honbap_set_profile` | |
| `GET /me/ratings` · `/me/status` · `/me/registrations` | `honbap_my_*` | |
| `GET /nearest?lat&lng&m` | `honbap_nearest` | bbox 로 좁힌 뒤 Worker 에서 하버사인 |
| `GET /recommend?lat&lng&cuisines&kind&surprise` | `honbap_recommend` | 3km bbox 후보만 D1 에서 가져와 **점수·중간값·이유 문구는 Worker(JS)** 에서 계산 — 지금 식 그대로(소비 패턴 3.0 → 거리 2.5 → 평점 2.0 → 간 곳 ±1 → 비슷한 성별·나이대 1.5, 광고 먼저) |
| `POST /register` (multipart) | Storage 업로드 + `honbap_register` | 사진은 Worker 가 받아 R2 `honbap-biz` 에 저장(10MB·jpeg/png/webp 검사) — 앱은 R2 키를 모름 |
| `POST /ads` | `honbap_request_ad` | |
| `GET /places?keyword&bbox` | (다른 앱용) `place_keywords` 읽기 | 공개, 캐시 1시간 |

**관리(M4 도구, 헤더 `X-Admin-Key` — Worker 가 sha256 을 D1 `admin_key` 와 비교)**: `POST /admin/<action>` 으로 지금 액션 이름 그대로(upsert_sdsc · close_missing · upsert_menus · upsert_keywords · import_candidates · dedupe_kakao · pending_registrations · set_registration · stats · reports). `GET /admin/biz/<key>` 비공개 사진 읽기, `POST /admin/publish-menu` 메뉴판을 `honbap-files` 로 복사. → **Supabase 서비스 키 불필요.**
leads 관련 액션(upsert_leads·next_leads·update_lead·lead_stats)은 M4 로컬 SQLite 로 옮기므로 Worker 에 없음.

**D1 에서 대신 처리할 Postgres 기능**: `percentile_cont`·`acos`·`random`·창 함수 → Worker JS. `import_candidates`(distinct on·bool_or over) → M4 도구가 키워드를 묶어 행을 만든 뒤 `upsert_sdsc` 형태로 보냄. 트리거 → 쓰기 경로 안에서 `db.batch()` 로 한 번에.

**쓰기 묶음 크기**: D1 은 요청당 바인딩 수 제한이 있어 upsert 는 100행 단위로 나눠 `batch()`(도구 쪽 500 → 100).

### 2-4. 앱 바꿀 곳
- `supabase_flutter` 제거 → `http` 로 Worker 호출. `StoreRepository` 인터페이스가 이미 있으므로 **`CloudflareStoreRepository` 하나만 새로** 쓰고 `main.dart` 에서 교체(화면 코드 무변경).
- `config/dart_defines.json` 에 `HONBAP_API_BASE` 추가. 메뉴판 사진 URL 은 Worker 가 `honbap-files` 공개 주소로 돌려줌.
- 빌드 번호 +1, split-per-abi 릴리스, Zealot.

### 2-5. M4 도구 바꿀 곳
- `sdsc_sync.rpc()` 한 곳만 바꾸면 대부분 따라옴(주소 `honbap-api …/admin/<action>`, 헤더 `X-Admin-Key`, 100행 단위).
- `register_worker.py` 의 `storage_get`·`storage_copy_public` → `/admin/biz/<key>`·`/admin/publish-menu`.
- `leads_build.py` → `data/leads.db`(sqlite3 표준 라이브러리) 로 저장·조회. 지금 Supabase 의 영업 진행 상태(status·interest_tax·note)는 0건이 아닐 수 있으니 이관 때 함께 내려받아 합침.
- `_KEYS.env` 의 `HONBAP_SUPABASE_SERVICE_KEY` 는 이관 뒤 지워도 됨(사용자).

### 2-6. 순서(제한 해제 + 요금제 결정 뒤)
1. `wrangler d1 create honbap-db` · `wrangler r2 bucket create honbap-biz` · `honbap-files` · 스키마 적용.
2. Worker 작성·배포(workers.dev) → 경로별 시험(빈 DB).
3. Supabase 에서 내보내기(stores·menus·place_keywords·admin_key·leads 진행 상태; 사용자 데이터 0건이면 그대로 0) → D1 적재 → 개수 대조.
4. M4 도구 전환 → 시험 실행(stats·dry-run).
5. 앱 `CloudflareStoreRepository` 전환 → 빌드 → 폰에서 지도·평가·등록 확인.
6. 사용자: 커스텀 도메인 2개 연결(`honbap-api`·`honbap-files`).
7. 확인 뒤 Supabase 의 `honbap_*` 표 14개·`place_keywords`·함수 22개·버킷 2개(비어 있음) 삭제 목록을 **사용자에게 보고 → 사용자가 실행**.

### 2-7. 요금(참고)
- 무료로도 혼밥 단독은 충분: D1 읽기 하루 500만 행 / 쓰기 10만 행, Worker 요청 하루 10만. 주간 갱신의 가게 upsert(약 6천~1만 행)는 무료 안. 영업 리스트를 D1 에서 뺀 덕분.
- 이용자가 늘어 Worker 요청이 하루 10만을 넘으면 유료($5) 필요 — 전체 앱 공통 결정에 따름.

## 결정
- **확정(한자 세션 2026-10-26)**: `place_keywords` 는 `honbap-db` 에 두고 `honbap-api` 에 공개 읽기 `GET /places` — 쓰는 쪽이 혼밥뿐이라 주인은 혼밥. 다른 앱도 쓰기를 하게 되면 그때 공용 DB 로 뺀다.
- **확정(한자 세션)**: 영업 리스트 = M4 로컬 SQLite.
- `tts` 버킷 담당은 한자 세션이 사용자에게 올림(혼밥 몫 아님).
- 사용자 확인 대기: 커스텀 도메인 이름 `honbap-api.talkverse.uk` · `honbap-files.talkverse.uk`(연결은 사용자가 대시보드에서).
