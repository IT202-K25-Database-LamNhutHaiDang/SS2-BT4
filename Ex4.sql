CREATE DATABASE UsersDB;

USE UsersDB;

-- Bảng ban đầu (giả định đã tồn tại và sai thiết kế)
CREATE TABLE USERS (
    UserID INT PRIMARY KEY,
    FullName VARCHAR(100),
    Phone INT
);

-- Bước 1: Thêm cột mới (ít ảnh hưởng hệ thống)
ALTER TABLE USERS
ADD COLUMN Phone_new VARCHAR(15);

-- Bước 2: Chuyển dữ liệu
-- Giả định: số điện thoại chuẩn có 10 chữ số → dùng LPAD để thêm số 0 đầu (nếu thiếu)
UPDATE USERS
SET Phone_new = LPAD(CAST(Phone AS CHAR), 10, '0');

-- Bước 3: Thay thế cột (gom thao tác để giảm lock)
ALTER TABLE USERS
DROP COLUMN Phone,
CHANGE Phone_new Phone VARCHAR(15);

-- Bước 4 (khuyến nghị): đảm bảo dữ liệu hợp lệ
ALTER TABLE USERS
MODIFY Phone VARCHAR(15) NOT NULL;