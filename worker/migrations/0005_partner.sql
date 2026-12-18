-- 제휴 요청(2026-12-18): 사장님이 사업자등록증 사진만 올리면 요청 번호가 나가고, 운영자가 직접 승인한다(상품·결제 없음).
-- 가게 이름·주소·사업자번호는 등록증에서 읽어(extracted) 승인 때 채운다.
CREATE TABLE IF NOT EXISTS partner_requests (
  id INTEGER PRIMARY KEY, no TEXT UNIQUE, owner_id TEXT NOT NULL, device_id TEXT,
  biz_doc_key TEXT, extracted TEXT,
  store_id TEXT, store_name TEXT, address TEXT, phone TEXT, contact_name TEXT,
  kind TEXT NOT NULL DEFAULT 'honbap', note TEXT, agreed INTEGER NOT NULL DEFAULT 0,
  status TEXT NOT NULL DEFAULT 'pending', reason TEXT,
  created_at TEXT NOT NULL DEFAULT (datetime('now')), decided_at TEXT);
CREATE INDEX IF NOT EXISTS partner_requests_owner ON partner_requests(owner_id, created_at);
CREATE INDEX IF NOT EXISTS partner_requests_status ON partner_requests(status, created_at);
