CREATE DATABASE HotelDB;
USE HotelDB;

-- bảng Guests
CREATE TABLE Guests (
    guest_id INT AUTO_INCREMENT PRIMARY KEY,
    guest_name VARCHAR(100) NOT NULL,
    birthday DATE,
    gender VARCHAR(10),
    phone VARCHAR(15)
);

-- bảng Rooms
CREATE TABLE Rooms (
    room_id INT AUTO_INCREMENT PRIMARY KEY,
    room_number VARCHAR(10),
    type VARCHAR(50),
    price_per_night DECIMAL(10,2)
);

-- bảng Bookings
CREATE TABLE Bookings (
    booking_id INT AUTO_INCREMENT PRIMARY KEY,
    guest_id INT,
    room_id INT,
    check_in_date DATE,
    check_out_date DATE,
    FOREIGN KEY (guest_id) REFERENCES Guests(guest_id),
    FOREIGN KEY (room_id) REFERENCES Rooms(room_id)
);

INSERT INTO Guests (guest_name, birthday, gender, phone)
VALUES
('Nguyen Van An', '1990-01-01', 'Nam', '0901111111'),
('Tran Thi Binh', '1995-05-05', 'Nu', '0902222222'),
('Le Van Cuong', '1988-08-08', 'Nam', '0903333333'),
('Pham Thi Dung', '1992-02-02', 'Nu', '0904444444'),
('Hoang Van Em', '2000-10-10', 'Nam', '0905555555'),
('Do Thi Hoa', '1998-12-12', 'Nu', '0906666666'),
('Vu Van Giang', '1985-03-03', 'Nam', '0907777777'),
('Bui Thi Hang', '1993-07-07', 'Nu', '0908888888'),
('Ngo Van Hung', '1991-09-09', 'Nam', '0909999999'),
('Trinh Thi Khoi', '1996-04-04', 'Nu', '0910000000');

INSERT INTO Rooms (room_number, type, price_per_night) 
VALUES
('101', 'Standard', 500000),
('102', 'Standard', 500000),
('201', 'Deluxe', 1000000),
('202', 'Deluxe', 1000000),
('301', 'VIP', 2000000),
('302', 'VIP', 2000000),
('401', 'Standard', 550000),
('402', 'Deluxe', 1100000),
('501', 'President', 5000000),
('103', 'Standard', 450000);

INSERT INTO Bookings (booking_id, guest_id, room_id, check_in_date, check_out_date) 
 VALUES
(1, 1, 1, '2024-02-01', '2024-02-05'),
(2, 2, 2, '2024-02-02', '2024-02-04'),
(3, 3, 3, '2024-02-10', '2024-02-15'),
(4, 4, 4, '2024-02-12', '2024-02-14'),
(5, 5, 5, '2024-03-01', '2024-03-03'),
(6, 6, 6, '2024-03-05', '2024-03-10'),
(7, 7, 7, '2024-03-15', '2024-03-18'),
(8, 8, 8, '2024-04-01', '2024-04-05'),
(9, 9, 9, '2024-04-10', '2024-04-12'),

-- Cập nhật giá phòng (price_per_night) của phòng có loại "VIP" thành 2500000. (Lưu ý: Có nhiều phòng VIP, lệnh này sẽ update tất cả các phòng VIP).
update Rooms set VIP=2500000 where price_per_nigh ;
-- Cập nhật số điện thoại (phone) của khách hàng "Nguyen Van An" thành "0999999999".
update guests set phone='0999999999' where guest_name = 'Nguyen Van A';
-- Xóa các bản ghi đặt phòng trong bảng Bookings có ngày nhận phòng (check_in_date) trước ngày '2024-01-01'.
delete from Bookings where check_in_date < '2024-01-01';
-- Xóa phòng có số phòng (room_number) là "103" khỏi bảng Rooms.
delete from  Rooms where room_number='103';
-- Lấy ra danh sách các phòng có loại (type) là "Deluxe".
select room_id,room_number,type from Rooms where type='Deluxe' ;
-- Lấy ra danh sách các khách hàng có giới tính (gender) là "Nam".
select guest_id,guest_name,birthday,gender,phone from guests where gender= "Nam";
-- Lấy ra các phòng có giá (price_per_night) từ 1,000,000 trở lên.
select room_id, room_number,price_per_night from rooms where price_per_night > 1,000,000 ;
-- Tìm kiếm các khách hàng có tên chứa chữ "Hoa".
select guest_id,guest_name,birthday,gender,phone from guests where guest_name Like 'Hoa';
-- Lấy ra thông tin của 5 lần đặt phòng mới nhất 
select * from bookings order by check_in_date desc limit 5 ; 
-- Lấy ra danh sách gồm: Tên khách hàng (guest_name), Số phòng (room_number), Ngày nhận phòng (check_in_date) và Ngày trả phòng (check_out_date).
SELECT g.guest_name, r.room_number, b.check_in_date, b.check_out_date
FROM Bookings b
JOIN Guests g ON b.guest_id = g.guest_id
JOIN Rooms r ON b.room_id = r.room_id;

-- Lấy ra tên khách hàng và loại phòng (type) mà họ đã đặt cho những đơn đặt phòng có giá trên 1,500,000.
SELECT g.guest_name, r.type
FROM Bookings b
JOIN Guests g ON b.guest_id = g.guest_id
JOIN Rooms r ON b.room_id = r.room_id
WHERE r.price_per_night > 1500000;
-- Hiển thị tên khách hàng và số ngày ở lại của từng lần đặt phòng (Gợi ý: Dùng hàm DATEDIFF(check_out_date, check_in_date) để tính số ngày, đặt tên cột là TotalDays).
SELECT g.guest_name, 
       DATEDIFF(b.check_out_date, b.check_in_date) AS TotalDays
FROM Bookings b
JOIN Guests g ON b.guest_id = g.guest_id;

-- Hiển thị danh sách các phòng thuộc loại "Standard" và tên khách hàng đang đặt chúng.
SELECT r.room_number, g.guest_name
FROM Rooms r
JOIN Bookings b ON r.room_id = b.room_id
JOIN Guests g ON b.guest_id = g.guest_id
WHERE r.type = 'Standard';
-- Thống kê số lượng phòng theo từng loại phòng (type).
SELECT type, COUNT(*) AS total_rooms
FROM Rooms
GROUP BY type;
-- Tính giá phòng trung bình (price_per_night) của từng loại phòng.
SELECT type, AVG(price_per_night) AS avg_price
FROM Rooms
GROUP BY type
-- Tìm những loại phòng (type) có số lượng phòng lớn hơn hoặc bằng 2.
SELECT type, COUNT(*) AS total_rooms
FROM Rooms
GROUP BY type
HAVING COUNT(*) >= 2;
-- Tìm thông tin phòng (room_number, price_per_night) có giá thấp nhất khách sạn.
SELECT room_number, price_per_night
FROM Rooms
WHERE price_per_night = (SELECT MIN(price_per_night) FROM Rooms);
-- Lấy ra danh sách các khách hàng chưa đặt bất cứ phòng nào.
SELECT guest_name
FROM Guests
WHERE guest_id NOT IN (SELECT guest_id FROM Bookings);











