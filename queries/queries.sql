-- 06:00 부터 12:00 시간 동안 오픈돼있는 헬스장 검색
SELECT * FROM gym
WHERE open_time >= '06:00:00' AND close_time <= '12:00:00';

-- 가격이 5000원 이하인 item 검색
SELECT * FROM item
WHERE price <= 5000;

-- 헬스장 주소에 "강남"이 포함된 헬스장 검색
SELECT * FROM gym
WHERE MATCH(address) AGAINST('강남');

-- 트레이너 소개에서 "근력 운동" 관련 키워드 검색
SELECT * FROM trainer
WHERE MATCH(introduction) AGAINST('근력 운동');

-- 트레이너 리뷰 중 "친절"이라는 단어가 포함된 리뷰 검색
SELECT * FROM trainer_review
WHERE MATCH(content) AGAINST('친절');

-- 헬스장 리뷰에 "청결"이라는 단어는 포함되고 "시끄러움"은 없는 리뷰 검색
SELECT * FROM gym_review
WHERE MATCH(content) AGAINST('+청결 -시끄러움' IN BOOLEAN MODE);





-- 헬스장 별 평균 리뷰 점수 조회
SELECT g.id AS gym_id, g.address, AVG(r.score) AS avg_score
FROM gym g
JOIN gym_review r ON g.id = r.gym_id
GROUP BY g.id, g.address
ORDER BY avg_score DESC;

-- 트레이너 정보와 스케줄 정보 조회
SELECT t.name AS trainer_name, g.address AS gym_address, s.day_of_week, s.start_time, s.end_time
FROM trainer t
JOIN gym g ON t.gym_id = g.id
JOIN trainer_schedule s ON t.id = s.trainer_id
ORDER BY t.name, s.day_of_week;

-- 유저가 등록한 모든 트레이너 리뷰 조회
SELECT u.user_name, t.name AS trainer_name, r.score, r.content
FROM trainer_review r
JOIN user u ON r.user_id = u.id
JOIN trainer t ON r.trainer_id = t.id
ORDER BY u.user_name;

-- 유저가 예약한 수업 스케줄 상세 조회
SELECT u.user_name, t.name AS trainer_name, l.date, l.start_time, l.end_time, l.progress_status
FROM lesson_schedule l
JOIN user u ON l.user_id = u.id
JOIN trainer t ON l.trainer_id = t.id
ORDER BY l.date DESC;

-- 유저의 주문 내역과 포함된 주문 상품 조회
SELECT u.user_name, o.id AS order_id, o.total_price, i.item_kind, oi.total_price AS item_price
FROM orders o
JOIN user u ON o.user_id = u.id
JOIN order_item oi ON o.id = oi.order_id
JOIN item i ON oi.item_id = i.id
ORDER BY o.id DESC;