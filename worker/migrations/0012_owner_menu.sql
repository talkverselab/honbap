-- 사장님 메뉴(상품)·외국어 메뉴판(2026-12-27): 사장님이 직접 넣은 메뉴에 사전 음식·외국어 이름을 붙인다.
ALTER TABLE menus ADD COLUMN names TEXT;                      -- 사장님이 직접 넣은 외국어 이름 {"en":"…"}
ALTER TABLE menus ADD COLUMN dish TEXT;                       -- 음식 사전에서 찾은 음식(foods.main)
ALTER TABLE menus ADD COLUMN how TEXT;                        -- dict = 이름 전체가 사전 음식 / part = 이름 일부만 / NULL = 못 찾음
ALTER TABLE menus ADD COLUMN sort INTEGER NOT NULL DEFAULT 0; -- 사장님이 정한 순서
ALTER TABLE menus ADD COLUMN note TEXT;                       -- 한 줄 설명(한국어, 선택)
