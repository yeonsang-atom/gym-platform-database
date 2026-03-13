CREATE FULLTEXT INDEX idx_gym_address ON gym (address);
CREATE FULLTEXT INDEX idx_trainer_intro ON trainer (introduction);
CREATE FULLTEXT INDEX idx_gym_review_content ON gym_review (content);
CREATE FULLTEXT INDEX idx_trainer_review_content ON trainer_review (content);
CREATE INDEX idx_gym_open_close_time ON gym (open_time ASC, close_time ASC);
CREATE INDEX idx_item_price ON item(price);