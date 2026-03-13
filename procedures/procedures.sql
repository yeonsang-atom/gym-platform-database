-- 특정 유저의 주문 내역 및 주문한 아이템 목록 조회
DELIMITER $$ 
CREATE PROCEDURE GetUserOrderItems(IN in_user_id BIGINT)
BEGIN
    SELECT u.user_name, o.id AS order_id, oi.total_price, i.item_kind
    FROM user u
    JOIN orders o ON u.id = o.user_id
    JOIN order_item oi ON o.id = oi.order_id
    JOIN item i ON oi.item_id = i.id
    WHERE u.id = in_user_id;
END $$
DELIMITER ;

-- 트레이너별 등록된 레슨 정보 검색
DELIMITER $$ 
CREATE PROCEDURE GetTrainerLessons(IN in_trainer_id BIGINT)
BEGIN
    SELECT t.name, l.date, l.start_time, l.end_time, l.progress_status
    FROM trainer t
    JOIN lesson_schedule l ON t.id = l.trainer_id
    WHERE t.id = in_trainer_id;
END $$
DELIMITER ;

-- 헬스장 리뷰 내용으로 검색
DELIMITER $$
CREATE PROCEDURE SearchGymReviewByContent(IN in_keyword TEXT)
BEGIN
    SELECT id, gym_id, user_id, content
    FROM gym_review
    WHERE MATCH(content) AGAINST(in_keyword IN NATURAL LANGUAGE MODE);
END $$
DELIMITER ;