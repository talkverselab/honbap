-- 국적(선택, ISO 3166-1 두 글자): 프로필에 저장하고, 가게 평가를 국적별로 묶어 보여 준다.
ALTER TABLE profiles ADD COLUMN country TEXT;
