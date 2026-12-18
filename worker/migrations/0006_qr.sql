-- 번호 QR 스티커(2026-12-18): 미리 찍어 둔 스티커(honbob.app/q/<번호>)를 사장님 앱으로 찍어 가게에 연결한다.
-- 한 가게에 여러 번호를 붙일 수 있고(문·테이블), 같은 번호를 한 묶음으로 찍어도 된다. scans = 손님이 찍은 횟수.
CREATE TABLE IF NOT EXISTS qr_codes (
  code TEXT PRIMARY KEY, batch TEXT, store_id TEXT, owner_id TEXT, linked_at TEXT,
  label TEXT,  -- 붙인 자리: 'door' 또는 테이블 번호('1'~). 스티커에는 인쇄하지 않고 사장님이 연결할 때 고른다.
  scans INTEGER NOT NULL DEFAULT 0, created_at TEXT NOT NULL DEFAULT (datetime('now')));
CREATE INDEX IF NOT EXISTS qr_codes_store ON qr_codes(store_id);
CREATE INDEX IF NOT EXISTS qr_codes_owner ON qr_codes(owner_id);
CREATE TABLE IF NOT EXISTS qr_scan_days (code TEXT NOT NULL, day TEXT NOT NULL, n INTEGER NOT NULL DEFAULT 0, PRIMARY KEY (code, day));
