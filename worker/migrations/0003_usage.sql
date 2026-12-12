-- 사용 현황(2026-12-12, 어플관리 앱 수집용): 기기 익명 번호별 날짜별 머문 초·연 횟수, 접속 국가(두 글자 코드만 — 도시·좌표·IP 는 저장하지 않는다).
CREATE TABLE IF NOT EXISTS usage_daily (device_id TEXT NOT NULL, day TEXT NOT NULL, seconds INTEGER NOT NULL DEFAULT 0, opens INTEGER NOT NULL DEFAULT 0,
  PRIMARY KEY (device_id, day));
CREATE INDEX IF NOT EXISTS usage_day ON usage_daily(day);
CREATE TABLE IF NOT EXISTS devices (device_id TEXT PRIMARY KEY, first_country TEXT, last_country TEXT,
  first_seen TEXT NOT NULL DEFAULT (datetime('now')), last_seen TEXT NOT NULL DEFAULT (datetime('now')));
ALTER TABLE owners ADD COLUMN signup_country TEXT;
ALTER TABLE owners ADD COLUMN last_country TEXT;
