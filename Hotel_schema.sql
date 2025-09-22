-- 1. Database Creation
CREATE DATABASE HotelDB;
USE HotelDB;

-- 2. Room_Types Table
CREATE TABLE Room_Types (
    room_type_id INT AUTO_INCREMENT PRIMARY KEY,
    type_name VARCHAR(50) NOT NULL
);

INSERT INTO Room_Types (type_name) VALUES
('Standard'),
('Deluxe'),
('Suite'),
('Presidential'),
('Economy');

-- 3. Rooms Table
CREATE TABLE Rooms (
    room_id INT AUTO_INCREMENT PRIMARY KEY,
    room_number VARCHAR(10) NOT NULL,
    room_type_id INT,
    price DECIMAL(8,2),
    availability BOOLEAN DEFAULT TRUE,
    FOREIGN KEY (room_type_id) REFERENCES Room_Types(room_type_id)
);

INSERT INTO Rooms (room_number, room_type_id, price, availability) VALUES
('101',1,1500.00,TRUE),
('102',1,1500.00,TRUE),
('103',2,2500.00,TRUE),
('104',2,2500.00,TRUE),
('105',3,5000.00,TRUE),
('106',3,5000.00,TRUE),
('107',4,10000.00,TRUE),
('108',4,10000.00,TRUE),
('109',5,1200.00,TRUE),
('110',5,1200.00,TRUE);

-- 4. Guests Table
CREATE TABLE Guests (
    guest_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15),
    address VARCHAR(200)
);

INSERT INTO Guests (name, email, phone, address) VALUES
('Vivek Kumar', 'Vivek@gmail.com', '9876543210', 'Indore, MP'),
('Ankit Sharma', 'ankit@gmail.com', '9876543211', 'Bhopal, MP'),
('Priya Singh', 'priya@gmail.com', '9876543212', 'Ujjain, MP'),
('Neha Verma', 'neha@gmail.com', '9876543213', 'Gwalior, MP'),
('Rahul Jain', 'rahul@gmail.com', '9876543214', 'Indore, MP'),
('Amit Kumar', 'amit@gmail.com', '9876543215', 'Bhopal, MP'),
('Sneha Gupta', 'sneha@gmail.com', '9876543216', 'Jabalpur, MP'),
('Vikram Singh', 'vikram@gmail.com', '9876543217', 'Indore, MP'),
('Kavita Joshi', 'kavita@gmail.com', '9876543218', 'Bhopal, MP'),
('Manish Patel', 'manish@gmail.com', '9876543219', 'Indore, MP');

-- 5. Bookings Table
CREATE TABLE Bookings (
    booking_id INT AUTO_INCREMENT PRIMARY KEY,
    guest_id INT,
    room_id INT,
    check_in_date DATE,
    check_out_date DATE,
    total_amount DECIMAL(8,2),
    FOREIGN KEY (guest_id) REFERENCES Guests(guest_id),
    FOREIGN KEY (room_id) REFERENCES Rooms(room_id)
);

INSERT INTO Bookings (guest_id, room_id, check_in_date, check_out_date, total_amount) VALUES
(1, 1, '2025-09-22', '2025-09-25', 4500.00),
(2, 2, '2025-09-20', '2025-09-23', 4500.00),
(3, 3, '2025-09-18', '2025-09-21', 7500.00),
(4, 4, '2025-09-15', '2025-09-18', 7500.00),
(5, 5, '2025-09-12', '2025-09-15', 15000.00),
(6, 6, '2025-09-10', '2025-09-13', 15000.00),
(7, 7, '2025-09-08', '2025-09-11', 100000.00),
(8, 8, '2025-09-05', '2025-09-08', 100000.00),
(9, 9, '2025-09-03', '2025-09-06', 3600.00),
(10, 10, '2025-09-01', '2025-09-04', 3600.00);

-- 6. Staff Table
CREATE TABLE Staff (
    staff_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    role VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15)
);

INSERT INTO Staff (name, role, email, phone) VALUES
('Mohit Verma', 'Manager', 'mohit@hotel.com', '9876543200'),
('Santosh Singh', 'Receptionist', 'santosh@hotel.com', '9876543201'),
('Praveen Kumar', 'Housekeeping', 'praveen@hotel.com', '9876543202');
