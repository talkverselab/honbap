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

INSERT OR REPLACE INTO admin_key (id, sha256) VALUES (1, '9926161de6b416fb3d3cc88500ea86e7c7c769ba2f8d2eab59e33254e5a2759c');
