create database gym_management;

use gym_management;


-- GYM-MANAGEMENT SCHEMA DESIGN


-- =========================================
-- 1. MEMBERS TABLE
-- =========================================

CREATE TABLE members (
    member_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    gender VARCHAR(15),
    date_of_birth DATE,
    phone VARCHAR(15) UNIQUE,
    email VARCHAR(100) UNIQUE,
    address VARCHAR(255),
    joining_date DATE DEFAULT (CURRENT_DATE),
    status ENUM('Active','Inactive','Suspended') DEFAULT 'Active'
);


-- =========================================
-- 2. TRAINERS TABLE
-- =========================================

CREATE TABLE trainers (
    trainer_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    phone VARCHAR(15) UNIQUE,
    email VARCHAR(100) UNIQUE,
    specialization VARCHAR(100),
    experience_years INT,
    trainer_type ENUM('Paid','Free') DEFAULT 'Paid',
    monthly_salary DECIMAL(10,2),
    availability VARCHAR(100),
    status ENUM('Active','Inactive') DEFAULT 'Active'
);


-- =========================================
-- 3. MEMBERSHIPS TABLE
-- =========================================

CREATE TABLE memberships (
    membership_id INT PRIMARY KEY AUTO_INCREMENT,
    plan_name VARCHAR(50) NOT NULL,
    duration_months INT NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    description VARCHAR(255),
    status ENUM('Active','Inactive') DEFAULT 'Active'
);


-- =========================================
-- 4. MEMBER MEMBERSHIPS TABLE
-- =========================================

CREATE TABLE member_memberships (
    member_membership_id INT PRIMARY KEY AUTO_INCREMENT,
    member_id INT NOT NULL,
    membership_id INT NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    membership_status ENUM('Active','Expired','Cancelled') DEFAULT 'Active',

    FOREIGN KEY (member_id) REFERENCES members(member_id),
    FOREIGN KEY (membership_id) REFERENCES memberships(membership_id)
);


-- =========================================
-- 5. ATTENDANCE TABLE
-- =========================================

CREATE TABLE attendance (
    attendance_id INT PRIMARY KEY AUTO_INCREMENT,
    member_id INT NOT NULL,
    check_in DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    check_out DATETIME,

    FOREIGN KEY (member_id) REFERENCES members(member_id)
);


-- =========================================
-- 6. WORKOUT PLANS TABLE
-- =========================================

CREATE TABLE workout_plans (
    workout_id INT PRIMARY KEY AUTO_INCREMENT,
    workout_name VARCHAR(100) NOT NULL,
    workout_type VARCHAR(50),
    difficulty_level ENUM('Beginner','Intermediate','Advanced'),
    description TEXT
);


-- =========================================
-- 7. MEMBER WORKOUTS TABLE
-- =========================================

CREATE TABLE member_workouts (
    member_workout_id INT PRIMARY KEY AUTO_INCREMENT,
    member_id INT NOT NULL,
    workout_id INT NOT NULL,
    assigned_date DATE DEFAULT (CURRENT_DATE),
    end_date DATE,

    FOREIGN KEY (member_id) REFERENCES members(member_id),
    FOREIGN KEY (workout_id) REFERENCES workout_plans(workout_id)
);


-- =========================================
-- 8. TRAINER ASSIGNMENTS TABLE
-- =========================================

CREATE TABLE trainer_assignments (
    assignment_id INT PRIMARY KEY AUTO_INCREMENT,
    trainer_id INT NOT NULL,
    member_id INT NOT NULL,
    assigned_date DATE DEFAULT (CURRENT_DATE),
    end_date DATE,
    assignment_type ENUM('Personal','Group','Free') DEFAULT 'Personal',

    FOREIGN KEY (trainer_id) REFERENCES trainers(trainer_id),
    FOREIGN KEY (member_id) REFERENCES members(member_id)
);


-- =========================================
-- 9. PAYMENTS TABLE
-- =========================================

CREATE TABLE payments (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    member_membership_id INT NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    payment_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    payment_method ENUM('Cash','UPI','Card','Net Banking'),
    payment_status ENUM('Paid','Pending','Failed') DEFAULT 'Pending',
    transaction_id VARCHAR(100),

    FOREIGN KEY (member_membership_id)
    REFERENCES member_memberships(member_membership_id)
);


-- =========================================
-- 10. SUPPLEMENTS TABLE
-- =========================================

CREATE TABLE supplements (
    supplement_id INT PRIMARY KEY AUTO_INCREMENT,
    supplement_name VARCHAR(100) NOT NULL,
    brand VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2) NOT NULL,
    stock_quantity INT DEFAULT 0,
    description TEXT
);


-- =========================================
-- 11. SUPPLEMENT ORDERS TABLE
-- =========================================

CREATE TABLE supplement_orders (
    supplement_order_id INT PRIMARY KEY AUTO_INCREMENT,
    member_id INT NOT NULL,
    supplement_id INT NOT NULL,
    quantity INT NOT NULL,
    total_amount DECIMAL(10,2) NOT NULL,
    order_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    payment_status ENUM('Paid','Pending') DEFAULT 'Pending',

    FOREIGN KEY (member_id) REFERENCES members(member_id),
    FOREIGN KEY (supplement_id) REFERENCES supplements(supplement_id)
);


-- =========================================
-- 12. GYM EQUIPMENT TABLE
-- =========================================

CREATE TABLE gym_equipment (
    equipment_id INT PRIMARY KEY AUTO_INCREMENT,
    equipment_name VARCHAR(100) NOT NULL,
    equipment_type VARCHAR(50),
    purchase_date DATE,
    quantity INT DEFAULT 1,
    condition_status ENUM('Good','Maintenance','Damaged') DEFAULT 'Good'
);


-- =========================================
-- INSERT MEMBERSHIP PLANS
-- =========================================

INSERT INTO memberships
(plan_name, duration_months, price, description)
VALUES
('Monthly', 1, 1500, 'One month gym access'),
('Quarterly', 3, 4000, 'Three months gym access'),
('Half Yearly', 6, 7500, 'Six months gym access'),
('Yearly', 12, 12000, 'One year gym access'),
('Student Plan', 6, 5000, 'Discounted student membership');


-- =========================================
-- INSERT TRAINERS
-- =========================================

INSERT INTO trainers
(first_name, last_name, phone, specialization,
experience_years, trainer_type, monthly_salary)
VALUES
('Rahul', 'Sharma', '9876543210', 'Weight Training', 5, 'Paid', 25000),
('Amit', 'Patil', '9876543211', 'Cardio', 3, 'Paid', 18000),
('Rohit', 'Kumar', '9876543212', 'General Fitness', 2, 'Free', 0);


-- =========================================
-- VERIFY TABLES
-- =========================================

SHOW TABLES;

-- Check membership plans
SELECT * FROM memberships;

-- Check trainers
SELECT * FROM trainers;


SHOW TABLES;

SELECT DATABASE();

SELECT * FROM members;

SELECT * FROM trainers;

SELECT * FROM gym_equipment;

DESCRIBE members;


-- Command	Purpose
-- SELECT * FROM members;	View all member records
-- SELECT * FROM trainers;	View all trainers
-- SELECT * FROM memberships;	View membership plans
-- SELECT * FROM attendance;	View attendance
-- SHOW TABLES;	View all table names
-- DESCRIBE members;	View table structure


USE gym_management;

INSERT INTO members
(first_name, last_name, gender, date_of_birth, phone, email, address, joining_date, status)
VALUES

('Aarav', 'Sharma', 'Male', '2001-05-12', '9876500001', 'aarav.sharma@gmail.com', 'Kothrud, Pune', '2026-01-05', 'Active'),

('Priya', 'Patil', 'Female', '2002-08-21', '9876500002', 'priya.patil@gmail.com', 'Baner, Pune', '2026-01-10', 'Active'),

('Rohan', 'Deshmukh', 'Male', '1999-11-15', '9876500003', 'rohan.deshmukh@gmail.com', 'Wakad, Pune', '2026-01-12', 'Active'),

('Sneha', 'Kulkarni', 'Female', '2000-03-18', '9876500004', 'sneha.kulkarni@gmail.com', 'Aundh, Pune', '2026-01-15', 'Active'),

('Aditya', 'Joshi', 'Male', '1998-07-25', '9876500005', 'aditya.joshi@gmail.com', 'Hinjewadi, Pune', '2026-01-18', 'Active'),

('Ananya', 'Mehta', 'Female', '2003-02-10', '9876500006', 'ananya.mehta@gmail.com', 'Viman Nagar, Pune', '2026-01-20', 'Active'),

('Karan', 'Shinde', 'Male', '1997-09-08', '9876500007', 'karan.shinde@gmail.com', 'Hadapsar, Pune', '2026-01-22', 'Active'),

('Pooja', 'Desai', 'Female', '2001-12-05', '9876500008', 'pooja.desai@gmail.com', 'Pimple Saudagar, Pune', '2026-01-25', 'Active'),

('Vikram', 'Reddy', 'Male', '1996-04-14', '9876500009', 'vikram.reddy@gmail.com', 'Kharadi, Pune', '2026-02-01', 'Active'),

('Neha', 'Verma', 'Female', '2002-06-30', '9876500010', 'neha.verma@gmail.com', 'Magarpatta, Pune', '2026-02-05', 'Active'),

('Siddharth', 'More', 'Male', '1999-01-19', '9876500011', 'siddharth.more@gmail.com', 'Deccan, Pune', '2026-02-08', 'Active'),

('Isha', 'Kapoor', 'Female', '2000-10-11', '9876500012', 'isha.kapoor@gmail.com', 'Koregaon Park, Pune', '2026-02-12', 'Active'),

('Rahul', 'Jadhav', 'Male', '1995-08-16', '9876500013', 'rahul.jadhav@gmail.com', 'Pashan, Pune', '2026-02-15', 'Inactive'),

('Meera', 'Nair', 'Female', '2001-04-22', '9876500014', 'meera.nair@gmail.com', 'Wagholi, Pune', '2026-02-18', 'Active'),

('Arjun', 'Malhotra', 'Male', '1998-12-09', '9876500015', 'arjun.malhotra@gmail.com', 'Bavdhan, Pune', '2026-02-20', 'Suspended');

USE gym_management;

INSERT INTO members
(first_name, last_name, gender, date_of_birth, phone, email, address, joining_date, status)
VALUES

('Manish', 'Chavan', 'Male', '1997-03-14', '9876500016', 'manish.chavan@gmail.com', 'Warje, Pune', '2026-03-01', 'Active'),

('Kavya', 'Iyer', 'Female', '2002-07-19', '9876500017', 'kavya.iyer@gmail.com', 'NIBM, Pune', '2026-03-03', 'Active'),

('Saurabh', 'Kadam', 'Male', '1999-09-22', '9876500018', 'saurabh.kadam@gmail.com', 'Karve Nagar, Pune', '2026-03-05', 'Active'),

('Riya', 'Shah', 'Female', '2001-11-08', '9876500019', 'riya.shah@gmail.com', 'Pimple Nilakh, Pune', '2026-03-07', 'Active'),

('Akash', 'Bhosale', 'Male', '1998-05-17', '9876500020', 'akash.bhosale@gmail.com', 'Sinhagad Road, Pune', '2026-03-09', 'Inactive'),

('Tanvi', 'Gokhale', 'Female', '2003-01-25', '9876500021', 'tanvi.gokhale@gmail.com', 'Kalyani Nagar, Pune', '2026-03-11', 'Active'),

('Nikhil', 'Pawar', 'Male', '1996-10-12', '9876500022', 'nikhil.pawar@gmail.com', 'Dhanori, Pune', '2026-03-13', 'Active'),

('Simran', 'Kaur', 'Female', '2000-06-16', '9876500023', 'simran.kaur@gmail.com', 'Model Colony, Pune', '2026-03-15', 'Active'),

('Varun', 'Singh', 'Male', '1997-12-03', '9876500024', 'varun.singh@gmail.com', 'Mundhwa, Pune', '2026-03-17', 'Suspended'),

('Aditi', 'Deshpande', 'Female', '2002-04-28', '9876500025', 'aditi.deshpande@gmail.com', 'Bibwewadi, Pune', '2026-03-19', 'Active');



-- display all member

SELECT * FROM members;


-- Check total members

SELECT COUNT(*) AS total_members
FROM members;

-- Count members by status

SELECT status, COUNT(*) AS total_members
FROM members
GROUP BY status;

-- display alphabetically

SELECT *
FROM members
ORDER BY first_name ASC;

-- display male and female members separately

SELECT gender, COUNT(*) AS total
FROM members
GROUP BY gender;



















