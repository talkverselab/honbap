-- 음식 사전(1,091종 × 11개 언어) + 다른 표기(이름이 ~ 로 시작하는 줄, key = 붙여 쓴 표기, main = 사전 이름)
CREATE TABLE IF NOT EXISTS foods (
  name TEXT PRIMARY KEY,
  key  TEXT NOT NULL,
  main TEXT NOT NULL,
  img  TEXT,
  data TEXT
);
CREATE INDEX IF NOT EXISTS foods_key ON foods(key);
