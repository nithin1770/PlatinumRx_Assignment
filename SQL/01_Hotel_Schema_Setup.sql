CREATE DATABASE HOTEL_QUERIES;
USE QUERIES;

CREATE TABLE users (
    user_id VARCHAR(50) PRIMARY KEY,
    name VARCHAR(100),
    phone_number VARCHAR(20),
    mail_id VARCHAR(100),
    billing_address TEXT
);

CREATE TABLE bookings (
    booking_id VARCHAR(50) PRIMARY KEY,
    booking_date DATETIME,
    room_no VARCHAR(50),
    user_id VARCHAR(50)
);

CREATE TABLE items (
    item_id VARCHAR(50) PRIMARY KEY,
    item_name VARCHAR(100),
    item_rate DECIMAL(10,2)
);

CREATE TABLE booking_commercials (
    id VARCHAR(50) PRIMARY KEY,
    booking_id VARCHAR(50),
    bill_id VARCHAR(50),
    bill_date DATETIME,
    item_id VARCHAR(50),
    item_quantity DECIMAL(10,2)
);

INSERT INTO users VALUES 
('user1', 'Nithin', '9876543210', 'nithin@example.com', '123 Main St'),
('user2', 'Charan', '9876543211', 'charan@example.com', '456 Oak Ave');

INSERT INTO bookings VALUES 
('bk1', '2021-09-15 10:30:00', 'rm101', 'user1'),
('bk2', '2021-10-05 14:20:00', 'rm102', 'user2'),
('bk3', '2021-11-12 09:15:00', 'rm103', 'user1');

INSERT INTO items VALUES 
('itm1', 'Tawa Paratha', 18),
('itm2', 'Mix Veg', 89),
('itm3', 'Dal Tadka', 120);

INSERT INTO booking_commercials VALUES 
('bc1', 'bk1', 'bill1', '2021-09-15 12:00:00', 'itm1', 3),
('bc2', 'bk1', 'bill1', '2021-09-15 12:00:00', 'itm2', 2),
('bc3', 'bk2', 'bill2', '2021-10-05 15:00:00', 'itm3', 5),
('bc4', 'bk3', 'bill3', '2021-11-12 11:00:00', 'itm1', 10);