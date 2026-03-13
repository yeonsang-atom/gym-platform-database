INSERT INTO gym (close_time, open_time, address) VALUES ('22:00:00', '06:00:00', '서울시 강남구 1번지');
INSERT INTO user (password, user_name, role) VALUES ('pass1', 'user1', 'USER');
INSERT INTO trainer (gym_id, name, introduction) VALUES (1, 'Trainer1', 'Hello I am Trainer1');
INSERT INTO item (price, stock, gym_id, item_kind) VALUES (2683, 78, 4, 'PROTEIN');
INSERT INTO trainer_schedule (end_time, start_time, trainer_id, day_of_week) VALUES ('20:00:00', '18:00:00', 25, 'SATURDAY');
INSERT INTO gym_review (score, gym_id, user_id, content) VALUES (4, 3, 24, 'Gym Review 1');
INSERT INTO trainer_review (score, trainer_id, user_id, content) VALUES (3, 7, 21, 'Trainer Review 1');
INSERT INTO lesson_schedule (date, end_time, start_time, trainer_id, user_id, progress_status) VALUES ('2025-06-08', 12, 9, 21, 12, 'CANCELLED');
INSERT INTO orders (total_price, user_id, progress_status) VALUES (3440, 10, 'PENDING');
INSERT INTO order_item (total_price, item_id, order_id) VALUES (2974, 11, 19);



DELETE FROM order_item 
WHERE total_price = 2974 AND item_id = 11 AND order_id = 19;
DELETE FROM orders 
WHERE total_price = 3440 AND user_id = 10 AND progress_status = 'PENDING';
DELETE FROM lesson_schedule 
WHERE date = '2025-06-08' AND end_time = 12 AND start_time = 9 AND trainer_id = 21 AND user_id = 12 AND progress_status = 'CANCELLED';
DELETE FROM trainer_review 
WHERE score = 3 AND trainer_id = 7 AND user_id = 21 AND content = 'Trainer Review 1';
DELETE FROM gym_review 
WHERE score = 4 AND gym_id = 3 AND user_id = 24 AND content = 'Gym Review 1';
DELETE FROM trainer_schedule 
WHERE end_time = '20:00:00' AND start_time = '18:00:00' AND trainer_id = 25 AND day_of_week = 'SATURDAY';
DELETE FROM item 
WHERE price = 2683 AND stock = 78 AND gym_id = 4 AND item_kind = 'PROTEIN';
DELETE FROM trainer 
WHERE gym_id = 1 AND name = 'Trainer1' AND introduction = 'Hello I am Trainer1';
DELETE FROM user
WHERE id = 1;
DELETE FROM gym 
WHERE close_time = '22:00:00' AND open_time = '06:00:00' AND address = '서울시 강남구 1번지';



-- gym: 주소와 오픈 시간을 수정
UPDATE gym 
SET address = '서울시 서초구 2번지', open_time = '07:00:00' 
WHERE close_time = '22:00:00' AND open_time = '06:00:00' AND address = '서울시 강남구 1번지';

-- user: 비밀번호와 이름을 수정
UPDATE user 
SET password = 'newpass1', user_name = 'user1_updated' 
WHERE password = 'pass1' AND user_name = 'user1' AND role = 'USER';

-- trainer: 소개 변경
UPDATE trainer 
SET introduction = 'Updated introduction for Trainer1' 
WHERE gym_id = 1 AND name = 'Trainer1' AND introduction = 'Hello I am Trainer1';

-- item: 가격과 재고 수정
UPDATE item 
SET price = 3000, stock = 100 
WHERE price = 2683 AND stock = 78 AND gym_id = 4 AND item_kind = 'PROTEIN';

-- trainer_schedule: 시간 수정
UPDATE trainer_schedule 
SET end_time = '21:00:00', start_time = '17:00:00' 
WHERE end_time = '20:00:00' AND start_time = '18:00:00' AND trainer_id = 25 AND day_of_week = 'SATURDAY';

-- gym_review: 점수와 내용 수정
UPDATE gym_review 
SET score = 5, content = 'Updated Gym Review' 
WHERE score = 4 AND gym_id = 3 AND user_id = 24 AND content = 'Gym Review 1';

-- trainer_review: 점수와 내용 수정
UPDATE trainer_review 
SET score = 4, content = 'Updated Trainer Review' 
WHERE score = 3 AND trainer_id = 7 AND user_id = 21 AND content = 'Trainer Review 1';

-- lesson_schedule: 상태 및 시간 변경
UPDATE lesson_schedule 
SET progress_status = 'COMPLETED', start_time = 10, end_time = 13 
WHERE date = '2025-06-08' AND end_time = 12 AND start_time = 9 AND trainer_id = 21 AND user_id = 12 AND progress_status = 'CANCELLED';

-- orders: 가격 및 상태 수정
UPDATE orders 
SET total_price = 4000, progress_status = 'COMPLETED' 
WHERE total_price = 3440 AND user_id = 10 AND progress_status = 'PENDING';

-- order_item: 가격 변경
UPDATE order_item 
SET total_price = 3200 
WHERE total_price = 2974 AND item_id = 11 AND order_id = 19;