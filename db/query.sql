-- 1. CLEAN SLATE (Deletes old database to start fresh)
DROP DATABASE IF EXISTS bus_booking;
CREATE DATABASE bus_booking;
USE bus_booking;

-- -----------------------------------------------------
-- Table 1: User
-- Note: 'user' is a reserved keyword in MySQL, so we use backticks (` `)
-- -----------------------------------------------------
CREATE TABLE `user` (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50),
    email VARCHAR(100),
    password VARCHAR(50),
    phone VARCHAR(15),
    role VARCHAR(20)
);

-- -----------------------------------------------------
-- Table 2: Bus
-- -----------------------------------------------------
CREATE TABLE bus (
    bus_id INT AUTO_INCREMENT PRIMARY KEY,
    bus_name VARCHAR(50),
    source VARCHAR(50),
    destination VARCHAR(50),
    total_seats INT,
    available_seats INT
);

-- -----------------------------------------------------
-- Table 3: Booking
-- Includes Foreign Keys linking to User and Bus
-- -----------------------------------------------------
CREATE TABLE booking (
    booking_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    bus_id INT,
    seat_no INT,
    booking_date DATE,
    status VARCHAR(20),
    FOREIGN KEY (user_id) REFERENCES `user`(user_id),
    FOREIGN KEY (bus_id) REFERENCES bus(bus_id)
);

-- -----------------------------------------------------
-- Table 4: Payment
-- Includes Foreign Key linking to Booking
-- -----------------------------------------------------
CREATE TABLE payment (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    booking_id INT,
    amount DOUBLE,
    payment_mode VARCHAR(30),
    payment_date DATE,
    FOREIGN KEY (booking_id) REFERENCES booking(booking_id)
);

-- -----------------------------------------------------
-- Table 5: Admin
-- -----------------------------------------------------
CREATE TABLE admin (
    admin_id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50),
    password VARCHAR(50)
);
INSERT INTO bus (bus_name, source, destination, total_seats, available_seats) 
VALUES ('Super Fast Exp', 'Salem', 'Chennai', 40, 40);
USE bus_booking;


USE bus_booking;

-- Optional: Clear old buses to avoid duplicates (Uncomment if you want a fresh start)
-- DELETE FROM bus;

-- =============================================
-- ROUTES FROM CHENNAI
-- =============================================
INSERT INTO bus (bus_name, source, destination, total_seats, available_seats, price) VALUES 
('KPN Travels', 'Chennai', 'Bangalore', 40, 40, 850.00),
('Asian Xpress', 'Chennai', 'Bangalore', 40, 40, 900.00),
('Parveen Travels', 'Chennai', 'Madurai', 30, 30, 1100.00),
('IntrCity Smart', 'Chennai', 'Madurai', 40, 40, 1050.00),
('YBM Travels', 'Chennai', 'Coimbatore', 30, 30, 1200.00),
('Vignesh Tatkal', 'Chennai', 'Salem', 40, 40, 600.00),
('Ramyas Travels', 'Chennai', 'Trichy', 40, 40, 750.00);

-- =============================================
-- ROUTES FROM BANGALORE
-- =============================================
INSERT INTO bus (bus_name, source, destination, total_seats, available_seats, price) VALUES 
('SRS Travels', 'Bangalore', 'Chennai', 40, 40, 800.00),
('Jabbar Travels', 'Bangalore', 'Madurai', 40, 40, 1300.00),
('Airavat Club Class', 'Bangalore', 'Coimbatore', 40, 40, 1500.00),
('KSRTC Flybus', 'Bangalore', 'Salem', 45, 45, 950.00),
('GreenLine', 'Bangalore', 'Trichy', 35, 35, 1100.00);

-- =============================================
-- ROUTES FROM SALEM
-- =============================================
INSERT INTO bus (bus_name, source, destination, total_seats, available_seats, price) VALUES 
('Vignesh Tatkal', 'Salem', 'Chennai', 50, 50, 550.00),
('KPN Travels', 'Salem', 'Bangalore', 40, 40, 700.00),
('InterCity Express', 'Salem', 'Coimbatore', 50, 50, 300.00),
('Madurai Radham', 'Salem', 'Madurai', 40, 40, 450.00),
('Trichy Sprinter', 'Salem', 'Trichy', 40, 40, 350.00);

-- =============================================
-- ROUTES FROM COIMBATORE
-- =============================================
INSERT INTO bus (bus_name, source, destination, total_seats, available_seats, price) VALUES 
('Conti Travels', 'Coimbatore', 'Chennai', 30, 30, 1150.00),
('KSRTC Airavat', 'Coimbatore', 'Bangalore', 40, 40, 1400.00),
('City Link', 'Coimbatore', 'Salem', 50, 50, 300.00),
('Krish Travels', 'Coimbatore', 'Madurai', 40, 40, 600.00),
('Essaar', 'Coimbatore', 'Trichy', 45, 45, 500.00);

-- =============================================
-- ROUTES FROM MADURAI & TRICHY
-- =============================================
INSERT INTO bus (bus_name, source, destination, total_seats, available_seats, price) VALUES 
('Parveen Travels', 'Madurai', 'Chennai', 30, 30, 1100.00),
('SRS Travels', 'Madurai', 'Bangalore', 40, 40, 1250.00),
('City Express', 'Madurai', 'Coimbatore', 45, 45, 550.00),
('Ramyas Travels', 'Trichy', 'Chennai', 40, 40, 750.00),
('KPN Travels', 'Trichy', 'Bangalore', 40, 40, 1100.00);

-- Check all buses
SELECT * FROM bus;

-- -----------------------------------------------------
SHOW TABLES;
SELECT * FROM bus;
SELECT * FROM `user`;
SELECT * FROM booking;
SELECT name, email FROM `user`;
SELECT * FROM `user` WHERE email = 'test@example.com';
USE bus_booking;

-- Add the missing 'price' column to the bus table
ALTER TABLE bus ADD COLUMN price DOUBLE DEFAULT 500.00;

----
