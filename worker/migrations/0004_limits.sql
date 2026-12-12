-- 요청 수 제한(주소 해시 + 시간 창). 주소 자체는 남기지 않는다.
CREATE TABLE IF NOT EXISTS rate_limits (k TEXT NOT NULL, win TEXT NOT NULL, n INTEGER NOT NULL DEFAULT 0, PRIMARY KEY (k, win));
