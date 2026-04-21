-- 1. Tạo Database mới 
CREATE DATABASE IF NOT EXISTS ss6;
USE ss6;

-- 2. Tạo bảng Rooms 
CREATE TABLE IF NOT EXISTS Rooms (
    room_id INT PRIMARY KEY AUTO_INCREMENT,
    room_name VARCHAR(255) NOT NULL
);

-- 3. Tạo bảng Bookings 
CREATE TABLE IF NOT EXISTS Bookings (
    booking_id INT PRIMARY KEY AUTO_INCREMENT,
    room_id INT,
    status VARCHAR(50),
    FOREIGN KEY (room_id) REFERENCES Rooms(room_id)
);

-- Xóa dữ liệu cũ nếu bạn chạy lại nhiều lần 
TRUNCATE TABLE Bookings;
SET FOREIGN_KEY_CHECKS = 0; TRUNCATE TABLE Rooms; SET FOREIGN_KEY_CHECKS = 1;

-- 4. Chèn dữ liệu mẫu để test
-- Thêm 4 phòng vào hệ thống
INSERT INTO Rooms (room_name) VALUES 
('Phòng Standard 101'), 
('Phòng Deluxe 202'), 
('Phòng Suite VIP 303'), -- Phòng này sẽ KHÔNG ai đặt (Phòng Chết)
('Phòng Family 404');    -- Phòng này cũng KHÔNG ai đặt (Phòng Chết)

-- Thêm đơn đặt phòng (Khách chỉ đặt phòng 101 và 202)
INSERT INTO Bookings (room_id, status) VALUES 
(1, 'COMPLETED'), 
(1, 'COMPLETED'), 
(2, 'CANCELLED');

-- 5. CÂU LỆNH TÌM "PHÒNG CHẾT" 
SELECT 
    r.room_id, 
    r.room_name
FROM 
    Rooms r
LEFT JOIN 
    Bookings b ON r.room_id = b.room_id
WHERE 
    b.room_id IS NULL;