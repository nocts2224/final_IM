-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 14, 2025 at 04:24 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `final_project`
--

-- --------------------------------------------------------

--
-- Table structure for table `courses`
--

CREATE TABLE `courses` (
  `course_id` int(11) NOT NULL,
  `course_number` varchar(20) DEFAULT NULL,
  `course_title` varchar(100) DEFAULT NULL,
  `course_leader` varchar(100) DEFAULT NULL,
  `internal_phone` varchar(20) DEFAULT NULL,
  `room_number` varchar(20) DEFAULT NULL,
  `department_name` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `courses`
--

INSERT INTO `courses` (`course_id`, `course_number`, `course_title`, `course_leader`, `internal_phone`, `room_number`, `department_name`) VALUES
(1, 'BSIT101', 'BSIT Year 1', 'Dr. Cruz', '032-200-0001', 'R101', 'IT Department'),
(2, 'BSIT201', 'BSIT Year 2', 'Dr. Lim', '032-200-0002', 'R102', 'IT Department'),
(3, 'BSBA101', 'BSBA Year 1', 'Prof. Santos', '032-200-0003', 'R201', 'Business'),
(4, 'BSED101', 'BSED Year 1', 'Dr. Reyes', '032-200-0004', 'R301', 'Education'),
(5, 'BSECE101', 'BSECE Year 1', 'Engr. Gomez', '032-200-0005', 'R401', 'Engineering'),
(6, 'BSCRIM101', 'BSCrim Year 1', 'Prof. Dela', '032-200-0006', 'R501', 'Criminology'),
(7, 'BSN101', 'BSN Year 1', 'Dr. Castro', '032-200-0007', 'R601', 'Nursing'),
(8, 'BSHRM101', 'BSHRM Year 1', 'Prof. Tan', '032-200-0008', 'R701', 'Hospitality'),
(9, 'BSA101', 'BSA Year 1', 'Dr. Mendoza', '032-200-0009', 'R801', 'Agriculture'),
(10, 'BSARCH101', 'BSArch Year 1', 'Prof. Diaz', '032-200-0010', 'R901', 'Architecture');

-- --------------------------------------------------------

--
-- Table structure for table `flats`
--

CREATE TABLE `flats` (
  `flat_id` int(11) NOT NULL,
  `flat_number` varchar(50) DEFAULT NULL,
  `street` varchar(100) DEFAULT NULL,
  `city` varchar(50) DEFAULT NULL,
  `postcode` varchar(20) DEFAULT NULL,
  `num_bedrooms` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `flats`
--

INSERT INTO `flats` (`flat_id`, `flat_number`, `street`, `city`, `postcode`, `num_bedrooms`) VALUES
(1, 'F-101', '5 University Way', 'Tubigon', '6303', 3),
(2, 'F-102', '7 University Way', 'Tubigon', '6303', 4),
(3, 'F-103', '9 University Way', 'Tubigon', '6303', 3),
(4, 'F-104', '11 University Way', 'Tubigon', '6303', 4),
(5, 'F-105', '13 University Way', 'Tubigon', '6303', 5),
(6, 'F-106', '15 University Way', 'Tubigon', '6303', 3),
(7, 'F-107', '17 University Way', 'Tubigon', '6303', 4),
(8, 'F-108', '19 University Way', 'Tubigon', '6303', 3),
(9, 'F-109', '21 University Way', 'Tubigon', '6303', 5),
(10, 'F-110', '23 University Way', 'Tubigon', '6303', 4);

-- --------------------------------------------------------

--
-- Table structure for table `halls`
--

CREATE TABLE `halls` (
  `hall_id` int(11) NOT NULL,
  `hall_name` varchar(100) DEFAULT NULL,
  `street` varchar(100) DEFAULT NULL,
  `city` varchar(50) DEFAULT NULL,
  `postcode` varchar(20) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `manager_staff_no` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `halls`
--

INSERT INTO `halls` (`hall_id`, `hall_name`, `street`, `city`, `postcode`, `phone`, `manager_staff_no`) VALUES
(1, 'Hall A', '10 College Rd', 'Tubigon', '6303', '032-300-1001', 1),
(2, 'Hall B', '20 College Rd', 'Tubigon', '6303', '032-300-1002', 3),
(3, 'Hall C', '30 College Rd', 'Tubigon', '6303', '032-300-1003', 4),
(4, 'Hall D', '40 College Rd', 'Tubigon', '6303', '032-300-1004', 6),
(5, 'Hall E', '50 College Rd', 'Tubigon', '6303', '032-300-1005', 8),
(6, 'Hall F', '60 College Rd', 'Tubigon', '6303', '032-300-1006', 2),
(7, 'Hall G', '70 College Rd', 'Tubigon', '6303', '032-300-1007', 7),
(8, 'Hall H', '80 College Rd', 'Tubigon', '6303', '032-300-1008', 5),
(9, 'Hall I', '90 College Rd', 'Tubigon', '6303', '032-300-1009', 9),
(10, 'Hall J', '100 College Rd', 'Tubigon', '6303', '032-300-1010', 10);

-- --------------------------------------------------------

--
-- Table structure for table `inspections`
--

CREATE TABLE `inspections` (
  `inspection_id` int(11) NOT NULL,
  `flat_id` int(11) DEFAULT NULL,
  `staff_no` int(11) DEFAULT NULL,
  `inspection_date` date DEFAULT NULL,
  `satisfactory` tinyint(1) DEFAULT NULL,
  `comments` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `inspections`
--

INSERT INTO `inspections` (`inspection_id`, `flat_id`, `staff_no`, `inspection_date`, `satisfactory`, `comments`) VALUES
(3001, 1, 5, '2025-09-01', 1, 'OK'),
(3002, 1, 5, '2025-10-01', 0, 'Mold in bathroom'),
(3003, 2, 5, '2025-09-15', 1, 'Clean'),
(3004, 3, 6, '2025-08-20', 0, 'Broken window'),
(3005, 4, 6, '2025-08-25', 1, 'All good'),
(3006, 5, 7, '2025-09-10', 1, 'Good'),
(3007, 6, 8, '2025-10-05', 0, 'Pest signs'),
(3008, 7, 9, '2025-07-30', 1, 'OK'),
(3009, 8, 1, '2025-10-10', 1, 'OK'),
(3010, 9, 2, '2025-10-12', 0, 'Heater not working');

-- --------------------------------------------------------

--
-- Table structure for table `invoices`
--

CREATE TABLE `invoices` (
  `invoice_no` int(11) NOT NULL,
  `lease_no` int(11) DEFAULT NULL,
  `semester` enum('Semester1','Semester2','Summer') DEFAULT NULL,
  `amount_due` decimal(10,2) DEFAULT NULL,
  `due_date` date DEFAULT NULL,
  `paid_date` date DEFAULT NULL,
  `payment_method` varchar(50) DEFAULT NULL,
  `first_reminder_date` date DEFAULT NULL,
  `second_reminder_date` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `invoices`
--

INSERT INTO `invoices` (`invoice_no`, `lease_no`, `semester`, `amount_due`, `due_date`, `paid_date`, `payment_method`, `first_reminder_date`, `second_reminder_date`) VALUES
(9001, 5001, 'Semester1', 3500.00, '2025-08-15', '2025-08-10', 'Cash', NULL, NULL),
(9002, 5001, 'Semester2', 3500.00, '2026-01-15', NULL, NULL, '2026-01-25', NULL),
(9003, 5002, 'Semester1', 3600.00, '2025-08-15', '2025-08-12', 'Visa', NULL, NULL),
(9004, 5003, 'Summer', 3400.00, '2026-05-01', NULL, NULL, NULL, NULL),
(9005, 5004, 'Semester2', 4200.00, '2025-12-15', NULL, NULL, NULL, NULL),
(9006, 5005, 'Summer', 4300.00, '2025-05-01', '2025-04-25', 'Cheque', NULL, NULL),
(9007, 5006, 'Semester1', 4100.00, '2025-11-10', NULL, NULL, NULL, NULL),
(9008, 5007, 'Semester1', 4150.00, '2025-08-15', '2025-08-14', 'Cash', NULL, NULL),
(9009, 5008, 'Semester2', 4400.00, '2026-01-10', NULL, NULL, NULL, NULL),
(9010, 5009, 'Summer', 4500.00, '2026-05-10', NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `leases`
--

CREATE TABLE `leases` (
  `lease_no` int(11) NOT NULL,
  `matric_no` varchar(10) DEFAULT NULL,
  `place_no` int(11) DEFAULT NULL,
  `room_number` varchar(20) DEFAULT NULL,
  `entry_date` date DEFAULT NULL,
  `leave_date` date DEFAULT NULL,
  `duration_semesters` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `leases`
--

INSERT INTO `leases` (`lease_no`, `matric_no`, `place_no`, `room_number`, `entry_date`, `leave_date`, `duration_semesters`) VALUES
(5001, 'S001', 1001, '101', '2025-08-01', NULL, 2),
(5002, 'S002', 1002, '102', '2025-08-01', NULL, 2),
(5003, 'S003', 1003, '201', '2025-08-01', '2026-06-30', 3),
(5004, 'S004', 2001, 'A1', '2025-09-01', NULL, 1),
(5005, 'S005', 2002, 'A2', '2025-01-15', '2025-06-30', 1),
(5006, 'S006', 2003, 'B1', '2025-11-01', NULL, 1),
(5007, 'S007', 2004, 'C1', '2025-08-01', NULL, 2),
(5008, 'S008', 2005, 'D1', '2025-08-15', NULL, 2),
(5009, 'S009', 2006, 'E1', '2025-10-01', NULL, 1),
(5010, 'S010', 1004, '301', '2025-08-01', NULL, 2);

-- --------------------------------------------------------

--
-- Table structure for table `nextofkin`
--

CREATE TABLE `nextofkin` (
  `nok_id` int(11) NOT NULL,
  `matric_no` varchar(10) DEFAULT NULL,
  `name` varchar(100) DEFAULT NULL,
  `relationship` varchar(50) DEFAULT NULL,
  `street` varchar(100) DEFAULT NULL,
  `city` varchar(50) DEFAULT NULL,
  `postcode` varchar(20) DEFAULT NULL,
  `contact_phone` varchar(30) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `nextofkin`
--

INSERT INTO `nextofkin` (`nok_id`, `matric_no`, `name`, `relationship`, `street`, `city`, `postcode`, `contact_phone`) VALUES
(7001, 'S001', 'Rogelio Dela Cruz', 'Father', '1 Home St', 'Tubigon', '6303', '09171234567'),
(7002, 'S002', 'Elena Santos', 'Mother', '2 Home St', 'Tubigon', '6303', '09172345678'),
(7003, 'S003', 'Carmen Reyes', 'Mother', '3 Home St', 'Tubigon', '6303', '09173456789'),
(7004, 'S005', 'Lucia Torres', 'Mother', '5 Home St', 'Tubigon', '6303', '09174567890'),
(7005, 'S007', 'Antonio Garcia', 'Father', '7 Home St', 'Tubigon', '6303', '09175678901'),
(7006, 'S008', 'Rita Cruz', 'Mother', '8 Home St', 'Tubigon', '6303', '09176789012'),
(7007, 'S010', 'Lourdes Diaz', 'Mother', '10 Home St', 'Tubigon', '6303', '09177890123');

-- --------------------------------------------------------

--
-- Table structure for table `places`
--

CREATE TABLE `places` (
  `place_no` int(11) NOT NULL,
  `hall_id` int(11) DEFAULT NULL,
  `flat_id` int(11) DEFAULT NULL,
  `room_number` varchar(20) DEFAULT NULL,
  `monthly_rent` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `places`
--

INSERT INTO `places` (`place_no`, `hall_id`, `flat_id`, `room_number`, `monthly_rent`) VALUES
(1001, 1, NULL, '101', 3500.00),
(1002, 1, NULL, '102', 3600.00),
(1003, 2, NULL, '201', 3400.00),
(1004, 3, NULL, '301', 3700.00),
(2001, NULL, 1, 'A1', 4200.00),
(2002, NULL, 1, 'A2', 4300.00),
(2003, NULL, 2, 'B1', 4100.00),
(2004, NULL, 3, 'C1', 4150.00),
(2005, NULL, 4, 'D1', 4400.00),
(2006, NULL, 5, 'E1', 4500.00);

-- --------------------------------------------------------

--
-- Table structure for table `staff`
--

CREATE TABLE `staff` (
  `staff_no` int(11) NOT NULL,
  `first_name` varchar(50) NOT NULL,
  `last_name` varchar(50) NOT NULL,
  `street` varchar(100) DEFAULT NULL,
  `city` varchar(50) DEFAULT NULL,
  `postcode` varchar(20) DEFAULT NULL,
  `dob` date DEFAULT NULL,
  `sex` enum('M','F') DEFAULT NULL,
  `position` varchar(50) DEFAULT NULL,
  `location` varchar(100) DEFAULT NULL,
  `internal_phone` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `staff`
--

INSERT INTO `staff` (`staff_no`, `first_name`, `last_name`, `street`, `city`, `postcode`, `dob`, `sex`, `position`, `location`, `internal_phone`) VALUES
(1, 'Maya', 'Reyes', '12 Rizal St', 'Tubigon', '6303', '1958-05-12', 'F', 'Hall Manager', 'Hall A', '032-111-0001'),
(2, 'Arnel', 'Cruz', '34 Mabini Ave', 'Tubigon', '6303', '1970-09-20', 'M', 'Administrative Assistant', 'Office', '032-111-0002'),
(3, 'Liza', 'Garcia', '8 Del Pilar', 'Tubigon', '6303', '1988-01-15', 'F', 'Cleaner', 'Hall B', '032-111-0003'),
(4, 'Jose', 'Santos', '56 Poblacion', 'Tubigon', '6303', '1959-11-03', 'M', 'Hall Manager', 'Hall C', '032-111-0004'),
(5, 'Anna', 'Lopez', '90 Rizal', 'Tubigon', '6303', '1980-06-30', 'F', 'Inspector', 'Office', '032-111-0005'),
(6, 'Ben', 'DelaCruz', '101 Mabini', 'Tubigon', '6303', '1962-02-25', 'M', 'Maintenance', 'Hall D', '032-111-0006'),
(7, 'Rosa', 'Velasco', '2 Mabini', 'Tubigon', '6303', '1990-04-12', 'F', 'Admin', 'Office', '032-111-0007'),
(8, 'Marco', 'Lim', '88 Poblacion', 'Tubigon', '6303', '1965-07-14', 'M', 'Cleaner', 'Hall E', '032-111-0008'),
(9, 'Celine', 'Torres', '3 Plaza', 'Tubigon', '6303', '1975-12-01', 'F', 'Counselor', 'Office', '032-111-0009'),
(10, 'David', 'Rey', '11 Lopez', 'Tubigon', '6303', '1955-10-09', 'M', 'Hall Manager', 'Hall J', '032-111-0010');

-- --------------------------------------------------------

--
-- Table structure for table `students`
--

CREATE TABLE `students` (
  `matric_no` varchar(10) NOT NULL,
  `first_name` varchar(50) NOT NULL,
  `last_name` varchar(50) NOT NULL,
  `street` varchar(100) DEFAULT NULL,
  `city` varchar(50) DEFAULT NULL,
  `postcode` varchar(20) DEFAULT NULL,
  `dob` date DEFAULT NULL,
  `sex` enum('M','F') DEFAULT NULL,
  `student_category` varchar(50) DEFAULT NULL,
  `nationality` varchar(50) DEFAULT NULL,
  `smoker` tinyint(1) DEFAULT 0,
  `special_needs` text DEFAULT NULL,
  `comments` text DEFAULT NULL,
  `status` enum('placed','waiting') DEFAULT 'waiting',
  `course_id` int(11) DEFAULT NULL,
  `advisor_staff_no` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `students`
--

INSERT INTO `students` (`matric_no`, `first_name`, `last_name`, `street`, `city`, `postcode`, `dob`, `sex`, `student_category`, `nationality`, `smoker`, `special_needs`, `comments`, `status`, `course_id`, `advisor_staff_no`) VALUES
('S001', 'Juan', 'Dela Cruz', '1 Home St', 'Tubigon', '6303', '2003-02-10', 'M', 'first year undergraduate', 'Filipino', 0, NULL, 'No comments', 'placed', 1, 1),
('S002', 'Maria', 'Santos', '2 Home St', 'Tubigon', '6303', '2002-07-20', 'F', 'first year undergraduate', 'Filipino', 0, 'Wheelchair', 'Needs ground floor', 'placed', 2, 2),
('S003', 'Pedro', 'Reyes', '3 Home St', 'Tubigon', '6303', '2001-05-05', 'M', 'second year undergraduate', 'Filipino', 1, NULL, 'Allergic to dust', 'placed', 3, 3),
('S004', 'Anna', 'Lopez', '4 Home St', 'Tubigon', '6303', '2004-03-15', 'F', 'first year undergraduate', 'Filipino', 0, NULL, 'Prefers single', 'waiting', 4, 4),
('S005', 'Mark', 'Torres', '5 Home St', 'Tubigon', '6303', '2000-11-11', 'M', 'postgraduate', 'Filipino', 0, NULL, 'Exchange student', 'placed', 5, 5),
('S006', 'Lucy', 'Velasco', '6 Home St', 'Tubigon', '6303', '2003-09-09', 'F', 'first year undergraduate', 'Filipino', 0, NULL, '', 'waiting', 6, 6),
('S007', 'Ramon', 'Garcia', '7 Home St', 'Tubigon', '6303', '2002-12-12', 'M', 'second year undergraduate', 'Filipino', 1, 'Hearing impairment', 'Needs quiet room', 'placed', 7, 7),
('S008', 'Bea', 'Cruz', '8 Home St', 'Tubigon', '6303', '2003-06-06', 'F', 'first year undergraduate', 'Filipino', 0, NULL, '', 'placed', 8, 8),
('S009', 'Tina', 'Mendoza', '9 Home St', 'Tubigon', '6303', '2001-08-08', 'F', 'postgraduate', 'Filipino', 0, NULL, 'On scholarship', 'waiting', 9, 9),
('S010', 'Paul', 'Diaz', '10 Home St', 'Tubigon', '6303', '2000-01-01', 'M', 'second year undergraduate', 'Filipino', 0, NULL, '', 'placed', 10, 10);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `courses`
--
ALTER TABLE `courses`
  ADD PRIMARY KEY (`course_id`);

--
-- Indexes for table `flats`
--
ALTER TABLE `flats`
  ADD PRIMARY KEY (`flat_id`);

--
-- Indexes for table `halls`
--
ALTER TABLE `halls`
  ADD PRIMARY KEY (`hall_id`),
  ADD KEY `manager_staff_no` (`manager_staff_no`);

--
-- Indexes for table `inspections`
--
ALTER TABLE `inspections`
  ADD PRIMARY KEY (`inspection_id`),
  ADD KEY `flat_id` (`flat_id`),
  ADD KEY `staff_no` (`staff_no`);

--
-- Indexes for table `invoices`
--
ALTER TABLE `invoices`
  ADD PRIMARY KEY (`invoice_no`),
  ADD KEY `lease_no` (`lease_no`);

--
-- Indexes for table `leases`
--
ALTER TABLE `leases`
  ADD PRIMARY KEY (`lease_no`),
  ADD KEY `matric_no` (`matric_no`),
  ADD KEY `place_no` (`place_no`);

--
-- Indexes for table `nextofkin`
--
ALTER TABLE `nextofkin`
  ADD PRIMARY KEY (`nok_id`),
  ADD KEY `matric_no` (`matric_no`);

--
-- Indexes for table `places`
--
ALTER TABLE `places`
  ADD PRIMARY KEY (`place_no`),
  ADD KEY `hall_id` (`hall_id`),
  ADD KEY `flat_id` (`flat_id`);

--
-- Indexes for table `staff`
--
ALTER TABLE `staff`
  ADD PRIMARY KEY (`staff_no`);

--
-- Indexes for table `students`
--
ALTER TABLE `students`
  ADD PRIMARY KEY (`matric_no`),
  ADD KEY `course_id` (`course_id`),
  ADD KEY `advisor_staff_no` (`advisor_staff_no`);

--
-- Constraints for dumped tables
--

--
-- Constraints for table `halls`
--
ALTER TABLE `halls`
  ADD CONSTRAINT `halls_ibfk_1` FOREIGN KEY (`manager_staff_no`) REFERENCES `staff` (`staff_no`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `inspections`
--
ALTER TABLE `inspections`
  ADD CONSTRAINT `inspections_ibfk_1` FOREIGN KEY (`flat_id`) REFERENCES `flats` (`flat_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `inspections_ibfk_2` FOREIGN KEY (`staff_no`) REFERENCES `staff` (`staff_no`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `invoices`
--
ALTER TABLE `invoices`
  ADD CONSTRAINT `invoices_ibfk_1` FOREIGN KEY (`lease_no`) REFERENCES `leases` (`lease_no`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `leases`
--
ALTER TABLE `leases`
  ADD CONSTRAINT `leases_ibfk_1` FOREIGN KEY (`matric_no`) REFERENCES `students` (`matric_no`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `leases_ibfk_2` FOREIGN KEY (`place_no`) REFERENCES `places` (`place_no`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `nextofkin`
--
ALTER TABLE `nextofkin`
  ADD CONSTRAINT `nextofkin_ibfk_1` FOREIGN KEY (`matric_no`) REFERENCES `students` (`matric_no`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `places`
--
ALTER TABLE `places`
  ADD CONSTRAINT `places_ibfk_1` FOREIGN KEY (`hall_id`) REFERENCES `halls` (`hall_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `places_ibfk_2` FOREIGN KEY (`flat_id`) REFERENCES `flats` (`flat_id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `students`
--
ALTER TABLE `students`
  ADD CONSTRAINT `students_ibfk_1` FOREIGN KEY (`course_id`) REFERENCES `courses` (`course_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `students_ibfk_2` FOREIGN KEY (`advisor_staff_no`) REFERENCES `staff` (`staff_no`) ON DELETE SET NULL ON UPDATE CASCADE;

DELIMITER $$

-- A: Count of students per course
CREATE PROCEDURE A()
BEGIN
    SELECT c.course_title, COUNT(s.matric_no) AS num_students
    FROM courses c
    LEFT JOIN students s ON c.course_id = s.course_id
    GROUP BY c.course_id;
END$$

-- B: List all students with their hall/flat placement (if any)
CREATE PROCEDURE B()
BEGIN
    SELECT st.first_name, st.last_name, l.room_number, h.hall_name, f.flat_number
    FROM students st
    LEFT JOIN leases l ON st.matric_no = l.matric_no
    LEFT JOIN places p ON l.place_no = p.place_no
    LEFT JOIN halls h ON p.hall_id = h.hall_id
    LEFT JOIN flats f ON p.flat_id = f.flat_id;
END$$

-- C: Total rent per hall
CREATE PROCEDURE C()
BEGIN
    SELECT h.hall_name, SUM(p.monthly_rent) AS total_rent
    FROM places p
    JOIN halls h ON p.hall_id = h.hall_id
    GROUP BY h.hall_id;
END$$

-- D: Total inspections and unsatisfactory inspections per flat
CREATE PROCEDURE D()
BEGIN
    SELECT f.flat_number, COUNT(ins.inspection_id) AS total_inspections,
           SUM(CASE WHEN ins.satisfactory = 0 THEN 1 ELSE 0 END) AS unsatisfactory_count
    FROM flats f
    LEFT JOIN inspections ins ON f.flat_id = ins.flat_id
    GROUP BY f.flat_id;
END$$

-- E: Overdue invoices (amount_due not paid and past due date)
CREATE PROCEDURE E()
BEGIN
    SELECT i.invoice_no, s.first_name, s.last_name, i.amount_due, i.due_date
    FROM invoices i
    JOIN leases l ON i.lease_no = l.lease_no
    JOIN students s ON l.matric_no = s.matric_no
    WHERE i.paid_date IS NULL AND i.due_date < CURDATE();
END$$

-- F: Students with special needs
CREATE PROCEDURE F()
BEGIN
    SELECT matric_no, first_name, last_name, special_needs
    FROM students
    WHERE special_needs IS NOT NULL AND special_needs <> '';
END$$

-- G: Staff managing halls
CREATE PROCEDURE G()
BEGIN
    SELECT s.first_name, s.last_name, h.hall_name
    FROM staff s
    JOIN halls h ON s.staff_no = h.manager_staff_no;
END$$

-- H: Students and their advisors
CREATE PROCEDURE H()
BEGIN
    SELECT st.first_name AS student_first, st.last_name AS student_last,
           sf.first_name AS advisor_first, sf.last_name AS advisor_last
    FROM students st
    LEFT JOIN staff sf ON st.advisor_staff_no = sf.staff_no;
END$$

-- I: Flats with highest number of bedrooms
CREATE PROCEDURE I()
BEGIN
    SELECT flat_number, num_bedrooms
    FROM flats
    WHERE num_bedrooms = (SELECT MAX(num_bedrooms) FROM flats);
END$$

-- J: Next of kin contacts for students
CREATE PROCEDURE J()
BEGIN
    SELECT s.first_name AS student_first, s.last_name AS student_last,
           n.name AS nok_name, n.relationship, n.contact_phone
    FROM students s
    JOIN nextofkin n ON s.matric_no = n.matric_no;
END$$

-- K: Leases ending soon (next 30 days)
CREATE PROCEDURE K()
BEGIN
    SELECT l.lease_no, s.first_name, s.last_name, l.leave_date
    FROM leases l
    JOIN students s ON l.matric_no = s.matric_no
    WHERE l.leave_date BETWEEN CURDATE() AND DATE_ADD(CURDATE(), INTERVAL 30 DAY);
END$$

-- L: Total rent collected per semester
CREATE PROCEDURE L()
BEGIN
    SELECT i.semester, SUM(i.amount_due) AS total_due
    FROM invoices i
    GROUP BY i.semester;
END$$

-- M: Students on scholarship or special comments
CREATE PROCEDURE M()
BEGIN
    SELECT first_name, last_name, comments
    FROM students
    WHERE comments IS NOT NULL AND comments <> '';
END$$

-- N: Flats never inspected
CREATE PROCEDURE N()
BEGIN
    SELECT f.flat_number
    FROM flats f
    LEFT JOIN inspections ins ON f.flat_id = ins.flat_id
    WHERE ins.inspection_id IS NULL;
END$$

DELIMITER ;

COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
