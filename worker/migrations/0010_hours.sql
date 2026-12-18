-- 영업시간: JSON 배열 7칸(월~일), 칸마다 [[여는 분, 닫는 분], …]. 닫는 분이 1440 을 넘으면 자정 넘김. 쉬는 날은 []. 모르면 NULL.
ALTER TABLE stores ADD COLUMN hours TEXT;
ALTER TABLE stores ADD COLUMN hours_src TEXT;
