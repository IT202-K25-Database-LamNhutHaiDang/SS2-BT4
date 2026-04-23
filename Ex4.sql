CREATE DATABASE UsersDB;

USE UsersDB;

CREATE TABLE USERS (
    UserID INT PRIMARY KEY,
    FullName VARCHAR(100),
    Phone INT
);

ALTER TABLE USERS
ADD Phone_new VARCHAR(15);

-- Copy dữ liệu từ cột cũ sang cột mới
UPDATE USERS
SET Phone_new = CAST(Phone AS CHAR);

-- Xóa cột sai thiết kế
ALTER TABLE USERS
DROP COLUMN Phone;

-- Đổi tên cột mới thành Phone
ALTER TABLE USERS
CHANGE Phone_new Phone VARCHAR(15);