-- 구글·애플 로그인: 계정에 각 회사의 이용자 번호(sub)를 붙인다. 비밀번호 없는 계정은 pw_hash '-'.
ALTER TABLE owners ADD COLUMN google_sub TEXT;
ALTER TABLE owners ADD COLUMN apple_sub TEXT;
CREATE UNIQUE INDEX IF NOT EXISTS owners_google_sub ON owners(google_sub) WHERE google_sub IS NOT NULL;
CREATE UNIQUE INDEX IF NOT EXISTS owners_apple_sub ON owners(apple_sub) WHERE apple_sub IS NOT NULL;
ALTER TABLE owners ADD COLUMN kakao_sub TEXT;
ALTER TABLE owners ADD COLUMN naver_sub TEXT;
CREATE UNIQUE INDEX IF NOT EXISTS owners_kakao_sub ON owners(kakao_sub) WHERE kakao_sub IS NOT NULL;
CREATE UNIQUE INDEX IF NOT EXISTS owners_naver_sub ON owners(naver_sub) WHERE naver_sub IS NOT NULL;
-- 웹 로그인(구글·카카오·네이버) 진행 상태. kind 'state' = 회사로 보낸 뒤 돌아오기 전, 'code' = 앱에 한 번 건네는 값(owner_id 있음).
-- challenge = 앱이 만든 비밀 값의 SHA-256. 앱이 그 비밀 값을 내야 로그인이 끝난다(남이 보낸 링크로는 가로챌 수 없음).
CREATE TABLE IF NOT EXISTS oauth_flow (k TEXT PRIMARY KEY, kind TEXT NOT NULL, provider TEXT NOT NULL, challenge TEXT NOT NULL, owner_id TEXT, created_at TEXT NOT NULL DEFAULT (datetime('now')));
