-- Kiểu INT:
-- Không lưu được số 0 ở đầu
-- Khi đổi sang VARCHAR:
-- Dữ liệu đã mất số 0 → không thể tự phục hồi
-- Giai phap 1
ALTER TABLE USERS
MODIFY Phone VARCHAR(15);
-- giải pháp 2
ALTER TABLE USERS
ADD COLUMN Phone_new VARCHAR(15) NULL; -- thêm cột 
UPDATE USERS
SET Phone_new = CAST(Phone AS CHAR)
WHERE Phone_new IS NULL
LIMIT 10000; -- Migrate dữ liệu
SELECT *
FROM USERS
WHERE CAST(Phone AS CHAR) <> Phone_new; -- kiểm tra dữ liệu  
