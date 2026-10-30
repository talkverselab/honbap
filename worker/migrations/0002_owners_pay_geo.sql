-- 2026-10-30 사장님 계정·결제·장소 검색(지역·역 이름)·설정
CREATE TABLE IF NOT EXISTS owners (id TEXT PRIMARY KEY, email TEXT UNIQUE NOT NULL, pw_hash TEXT NOT NULL, salt TEXT NOT NULL,
  name TEXT, phone TEXT, created_at TEXT NOT NULL DEFAULT (datetime('now')));
CREATE TABLE IF NOT EXISTS sessions (token TEXT PRIMARY KEY, owner_id TEXT NOT NULL, created_at TEXT NOT NULL DEFAULT (datetime('now')),
  expires_at TEXT NOT NULL);
CREATE INDEX IF NOT EXISTS sessions_owner ON sessions(owner_id);

-- 상품: 가게 등록(지금은 0원) + 광고. 가격은 관리자가 바꾼다(/admin/set_product).
CREATE TABLE IF NOT EXISTS products (id TEXT PRIMARY KEY, kind TEXT NOT NULL CHECK (kind IN ('registration','ad')), plan TEXT,
  name TEXT NOT NULL, name_en TEXT NOT NULL, description TEXT, description_en TEXT, price INTEGER NOT NULL, per_month INTEGER NOT NULL DEFAULT 1,
  active INTEGER NOT NULL DEFAULT 1, sort INTEGER NOT NULL DEFAULT 0);
INSERT OR IGNORE INTO products VALUES
  ('registration', 'registration', NULL, '가게 등록', 'Store registration', '사업자등록증 확인 후 지도에 올라가요. 지금은 무료예요.',
   'Verified with your business license, then listed on the map. Free for now.', 0, 0, 1, 0),
  ('top_local', 'ad', 'top_local', '동네 공동 상위 노출', 'Neighborhood sponsored slot',
   '같은 동네 가게 5~10곳이 함께 "뭐 먹지?"·검색 결과 맨 위에 번갈아 떠요(스폰서 표시).',
   'Rotates with 5–10 nearby stores at the top of search and "What should I eat?" (marked Sponsored).', 30000, 1, 1, 1),
  ('top_solo', 'ad', 'top_solo', '단독 상위 노출', 'Solo sponsored slot',
   '우리 가게만 검색·AI 추천 맨 위에 "스폰서" 표시와 함께 떠요.', 'Your store alone at the top of search and AI picks, marked Sponsored.', 100000, 1, 1, 2),
  ('coupon', 'ad', 'coupon', '할인쿠폰', 'Discount coupon', '가게 상세에 쿠폰을 걸고, 손님이 리뷰 포인트로 받아 가요. 단가는 상담 후.',
   'Coupon on your store page, redeemed with review points. Price on request.', 0, 1, 1, 3),
  ('insta', 'ad', 'insta', '인스타 지역 광고 대행', 'Instagram local ads', '"○○동 혼술혼밥 맛집" 지역 타깃 광고를 대신 만들어 돌려요. 단가는 상담 후.',
   'We run a geo-targeted Instagram campaign for you. Price on request.', 0, 1, 1, 4);

CREATE TABLE IF NOT EXISTS orders (id TEXT PRIMARY KEY, owner_id TEXT NOT NULL, store_id TEXT, product_id TEXT NOT NULL, amount INTEGER NOT NULL,
  months INTEGER NOT NULL DEFAULT 1, status TEXT NOT NULL DEFAULT 'pending', pg TEXT, payment_key TEXT, paid_at TEXT, fail_reason TEXT,
  created_at TEXT NOT NULL DEFAULT (datetime('now')), updated_at TEXT NOT NULL DEFAULT (datetime('now')));
CREATE INDEX IF NOT EXISTS orders_owner ON orders(owner_id, created_at);

-- 지역·역 이름 검색용 지명 사전(M4 tools/gazetteer_build.py 가 채움): station / dong / sigungu
CREATE TABLE IF NOT EXISTS gazetteer (id INTEGER PRIMARY KEY, kind TEXT NOT NULL, name TEXT NOT NULL, alias TEXT, sido TEXT, sigungu TEXT,
  line TEXT, lat REAL NOT NULL, lng REAL NOT NULL, UNIQUE (kind, name, sigungu, line));
CREATE INDEX IF NOT EXISTS gazetteer_name ON gazetteer(name);

CREATE TABLE IF NOT EXISTS config (k TEXT PRIMARY KEY, v TEXT NOT NULL);

ALTER TABLE registrations ADD COLUMN owner_id TEXT;
ALTER TABLE stores ADD COLUMN owner_id TEXT;
ALTER TABLE ad_requests ADD COLUMN owner_id TEXT;
