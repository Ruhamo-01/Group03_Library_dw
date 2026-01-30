-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jan 29, 2026 at 04:50 PM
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
-- Database: `library_dw`
--

-- --------------------------------------------------------

--
-- Table structure for table `book_transactions_stg`
--

CREATE TABLE `book_transactions_stg` (
  `TransactionID` int(11) DEFAULT NULL,
  `StudentID` varchar(20) DEFAULT NULL,
  `BookISBN` varchar(20) DEFAULT NULL,
  `CheckoutDate` date DEFAULT NULL,
  `ReturnDate` date DEFAULT NULL,
  `Department` varchar(50) DEFAULT NULL,
  `BookCategory` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `book_transactions_stg`
--

INSERT INTO `book_transactions_stg` (`TransactionID`, `StudentID`, `BookISBN`, `CheckoutDate`, `ReturnDate`, `Department`, `BookCategory`) VALUES
(1001, 'STU-2024-001', '97801', '2024-01-15', '2026-01-04', 'Computer Science', 'TextBook'),
(1002, 'STU-2024-002', '975991', '2024-02-15', '2026-01-05', 'Computer Science', 'Research'),
(1003, 'STU-2024-003', '1346991', '2025-01-15', '2026-01-01', 'Computer Science', 'TextBook'),
(1004, 'STU-2024-004', '345991', '2025-10-09', '2026-01-07', 'Electronics', 'Fiction'),
(1005, 'STU-2024-005', '80134', '2023-01-16', '2026-01-08', 'Computer Science', 'TextBook'),
(1006, 'STU-2024-006', '134685', '2024-01-16', '2026-01-02', 'Computer Science', 'Research'),
(1007, 'STU-2024-007', '346851', '2026-12-12', '2026-01-10', 'Computer Science', 'TextBook'),
(1008, 'STU-2024-008', '3466771', '2024-11-04', '2026-01-03', 'Computer Science', 'TextBook'),
(1009, 'STU-2024-009', '15991', '2025-05-17', '2026-01-12', 'Telecommunication', 'Reference'),
(10010, 'STU-2024-0010', '1341', '2026-01-04', '2026-01-13', 'Civil Engineering ', 'Fiction'),
(1001, 'STU-2024-001', '97801', '2024-01-15', '2026-01-04', 'Computer Science', 'TextBook'),
(1002, 'STU-2024-002', '975991', '2024-02-15', '2026-01-05', 'Computer Science', 'Research'),
(1003, 'STU-2024-003', '1346991', '2025-01-15', '2026-01-01', 'Computer Science', 'TextBook'),
(1004, 'STU-2024-004', '345991', '2025-10-09', '2026-01-07', 'Electronics', 'Fiction'),
(1005, 'STU-2024-005', '80134', '2023-01-16', '2026-01-08', 'Computer Science', 'TextBook'),
(1006, 'STU-2024-006', '134685', '2024-01-16', '2026-01-02', 'Computer Science', 'Research'),
(1007, 'STU-2024-007', '346851', '2026-12-12', '2026-01-10', 'Computer Science', 'TextBook'),
(1008, 'STU-2024-008', '3466771', '2024-11-04', '2026-01-03', 'Computer Science', 'TextBook'),
(1009, 'STU-2024-009', '15991', '2025-05-17', '2026-01-12', 'Telecommunication', 'Reference'),
(10010, 'STU-2024-0010', '1341', '2026-01-04', '2026-01-13', 'Civil Engineering ', 'Fiction');

-- --------------------------------------------------------

--
-- Stand-in structure for view `cs_library_usage`
-- (See below for the actual view)
--
CREATE TABLE `cs_library_usage` (
`FactID` int(11)
,`DateKey` int(11)
,`StudentKey` int(11)
,`ItemKey` int(11)
,`RoomKey` int(11)
,`DownloadCount` int(11)
,`Duration_Minutes` float
,`BookingDurationHours` float
);

-- --------------------------------------------------------

--
-- Table structure for table `digital_usage_stg`
--

CREATE TABLE `digital_usage_stg` (
  `Date` date DEFAULT NULL,
  `UserType` varchar(50) DEFAULT NULL,
  `ResourceType` varchar(50) DEFAULT NULL,
  `Faculty` varchar(50) DEFAULT NULL,
  `DownloadCount` int(11) DEFAULT NULL,
  `Duration_Minutes` float DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `digital_usage_stg`
--

INSERT INTO `digital_usage_stg` (`Date`, `UserType`, `ResourceType`, `Faculty`, `DownloadCount`, `Duration_Minutes`) VALUES
('2024-01-15', 'Student', 'E-Book', 'English', 10, 30),
('2024-01-15', 'Grad Student', 'Journal', 'English', 15, 30),
('2024-02-15', 'Student', 'Journal', 'English', 6, 40),
('2024-02-15', 'Student', 'E-Book', 'Engineering', 5, 30),
('2025-01-14', 'Faculty', 'E-Book', 'English', 10, 45),
('2024-05-15', 'Student', 'E-Book', 'Engineering', 5, 30),
('2025-12-23', 'Faculty', 'E-Book', 'Engineering', 10, 25),
('2024-07-15', 'Grad Student', 'E-Book', 'English', 4, 30),
('2024-08-15', 'Student', 'E-Book', 'Engineering', 2, 15),
('2024-09-15', 'Grad Student', 'Journal', 'Engineering', 10, 30),
('2024-01-15', 'Student', 'E-Book', 'English', 10, 30),
('2024-01-15', 'Grad Student', 'Journal', 'English', 15, 30),
('2024-02-15', 'Student', 'Journal', 'English', 6, 40),
('2024-02-15', 'Student', 'E-Book', 'Engineering', 5, 30),
('2025-01-14', 'Faculty', 'E-Book', 'English', 10, 45),
('2024-05-15', 'Student', 'E-Book', 'Engineering', 5, 30),
('2025-12-23', 'Faculty', 'E-Book', 'Engineering', 10, 25),
('2024-07-15', 'Grad Student', 'E-Book', 'English', 4, 30),
('2024-08-15', 'Student', 'E-Book', 'Engineering', 2, 15),
('2024-09-15', 'Grad Student', 'Journal', 'Engineering', 10, 30);

-- --------------------------------------------------------

--
-- Table structure for table `dim_date`
--

CREATE TABLE `dim_date` (
  `DateKey` int(11) NOT NULL,
  `Date` date DEFAULT NULL,
  `Day` int(11) DEFAULT NULL,
  `Month` int(11) DEFAULT NULL,
  `Year` int(11) DEFAULT NULL,
  `Weekday` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `dim_date`
--

INSERT INTO `dim_date` (`DateKey`, `Date`, `Day`, `Month`, `Year`, `Weekday`) VALUES
(1, '2024-01-15', 15, 1, 2024, 'Monday'),
(2, '2024-02-15', 15, 2, 2024, 'Thursday'),
(3, '2025-01-14', 14, 1, 2025, 'Tuesday'),
(4, '2024-05-15', 15, 5, 2024, 'Wednesday'),
(5, '2025-12-23', 23, 12, 2025, 'Tuesday'),
(6, '2024-07-15', 15, 7, 2024, 'Monday'),
(7, '2024-08-15', 15, 8, 2024, 'Thursday'),
(8, '2024-09-15', 15, 9, 2024, 'Sunday'),
(9, '2025-01-15', 15, 1, 2025, 'Wednesday'),
(10, '2025-10-09', 9, 10, 2025, 'Thursday'),
(11, '2023-01-16', 16, 1, 2023, 'Monday'),
(12, '2024-01-16', 16, 1, 2024, 'Tuesday'),
(13, '2026-12-12', 12, 12, 2026, 'Saturday'),
(14, '2024-11-04', 4, 11, 2024, 'Monday'),
(15, '2025-05-17', 17, 5, 2025, 'Saturday'),
(16, '2026-01-04', 4, 1, 2026, 'Sunday'),
(17, '2024-03-15', 15, 3, 2024, 'Friday'),
(18, '2024-08-02', 2, 8, 2024, 'Friday'),
(19, '2024-03-17', 17, 3, 2024, 'Sunday'),
(20, '2025-10-19', 19, 10, 2025, 'Sunday'),
(21, '2024-03-19', 19, 3, 2024, 'Tuesday'),
(22, '2024-03-20', 20, 3, 2024, 'Wednesday'),
(23, '2024-03-22', 22, 3, 2024, 'Friday'),
(24, '2024-03-23', 23, 3, 2024, 'Saturday'),
(25, '2024-03-24', 24, 3, 2024, 'Sunday');

-- --------------------------------------------------------

--
-- Table structure for table `dim_item`
--

CREATE TABLE `dim_item` (
  `ItemKey` int(11) NOT NULL,
  `ItemID` varchar(50) DEFAULT NULL,
  `ItemType` varchar(20) DEFAULT NULL,
  `Category` varchar(50) DEFAULT NULL,
  `Faculty` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `dim_item`
--

INSERT INTO `dim_item` (`ItemKey`, `ItemID`, `ItemType`, `Category`, `Faculty`) VALUES
(1, '97801', 'Book', 'TextBook', 'Computer Science'),
(2, '975991', 'Book', 'Research', 'Computer Science'),
(3, '1346991', 'Book', 'TextBook', 'Computer Science'),
(4, '345991', 'Book', 'Fiction', 'Electronics'),
(5, '80134', 'Book', 'TextBook', 'Computer Science'),
(6, '134685', 'Book', 'Research', 'Computer Science'),
(7, '346851', 'Book', 'TextBook', 'Computer Science'),
(8, '3466771', 'Book', 'TextBook', 'Computer Science'),
(9, '15991', 'Book', 'Reference', 'Telecommunication'),
(10, '1341', 'Book', 'Fiction', 'Civil Engineering '),
(11, 'E-Book_English', 'Digital', 'E-Book', 'English'),
(12, 'Journal_English', 'Digital', 'Journal', 'English'),
(13, 'E-Book_Engineering', 'Digital', 'E-Book', 'Engineering'),
(14, 'Journal_Engineering', 'Digital', 'Journal', 'Engineering');

-- --------------------------------------------------------

--
-- Table structure for table `dim_room`
--

CREATE TABLE `dim_room` (
  `RoomKey` int(11) NOT NULL,
  `RoomNumber` varchar(10) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `dim_room`
--

INSERT INTO `dim_room` (`RoomKey`, `RoomNumber`) VALUES
(2, 'R-102'),
(3, 'R-103'),
(4, 'R-104'),
(6, 'R-106'),
(7, 'R-107'),
(1, 'R101'),
(5, 'R105'),
(8, 'R108');

-- --------------------------------------------------------

--
-- Table structure for table `dim_student`
--

CREATE TABLE `dim_student` (
  `StudentKey` int(11) NOT NULL,
  `StudentID` varchar(20) DEFAULT NULL,
  `Department` varchar(50) DEFAULT NULL,
  `StudentID_enc` varbinary(256) DEFAULT NULL,
  `StudentID_raw` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `dim_student`
--

INSERT INTO `dim_student` (`StudentKey`, `StudentID`, `Department`, `StudentID_enc`, `StudentID_raw`) VALUES
(1, '}?M???F6??c??>?', 'Computer Science', 0xa46846d7cb65e341ecf9b6dcc42ed1c2dcbd04eca2e79f3227b53dbbd18f60d5, 'StudentID'),
(2, ']??*9?}?D=?9???', 'Computer Science', 0x73247cbe3c1262ffbc3abdefd304759edcbd04eca2e79f3227b53dbbd18f60d5, 'StudentID'),
(3, '?k>?k?i؍P?~F?vO', 'Computer Science', 0x56726ac111b8564cc7691aae0b6be071dcbd04eca2e79f3227b53dbbd18f60d5, 'StudentID'),
(4, '\0ɫ????9????cV', 'Electronics', 0x4fc2e3de4eec28f853c61948b9e969dddcbd04eca2e79f3227b53dbbd18f60d5, 'StudentID'),
(5, ':.?????L??a????', 'Computer Science', 0x5f7b7a5cb39feeded854323e4d815d8adcbd04eca2e79f3227b53dbbd18f60d5, 'StudentID'),
(6, '?TB̋0??s?Є1??', 'Computer Science', 0x2e9bc87d7a288f3852aa5afc4804cab1dcbd04eca2e79f3227b53dbbd18f60d5, 'StudentID'),
(7, ',z?SvH?j??F2???', 'Computer Science', 0x21404a4b9a1655eef3908133fe2bae56dcbd04eca2e79f3227b53dbbd18f60d5, 'StudentID'),
(8, '?????I?b???DyS?', 'Computer Science', 0x1efa1f48d84123b95c8096244e2c566adcbd04eca2e79f3227b53dbbd18f60d5, 'StudentID'),
(9, '??۫?W4???@????', 'Telecommunication', 0xde8afab78f568f52416973e6409ef5d7dcbd04eca2e79f3227b53dbbd18f60d5, 'StudentID'),
(10, '9????Fзw???\n?%', 'Civil Engineering ', 0x782018e49d60bc9622b66d5982248e46dcbd04eca2e79f3227b53dbbd18f60d5, 'StudentID'),
(11, '\"S!!.??|??B?$wE?', NULL, 0xd43abdf2d1b375e16026c558df0996dfdcbd04eca2e79f3227b53dbbd18f60d5, 'StudentID'),
(12, '??#??=k???on?', NULL, 0xe056a3c128ab6c8e77351418f526fe7ddcbd04eca2e79f3227b53dbbd18f60d5, 'StudentID'),
(13, '4?\0i?Y??CBD?|Z~', 'Unknown', 0x4504f1be924220cf0e17550479c04814dcbd04eca2e79f3227b53dbbd18f60d5, 'StudentID'),
(14, 'UNKNOWN', 'Unknown', NULL, NULL),
(15, 'STU-2024-001', NULL, NULL, NULL),
(16, 'STU-2024-002', NULL, NULL, NULL),
(17, 'STU-2024-003', NULL, NULL, NULL),
(18, 'STU-2024-004', NULL, NULL, NULL),
(19, 'STU-2024-005', NULL, NULL, NULL),
(20, 'STU-2024-006', NULL, NULL, NULL),
(21, 'STU-2024-007', NULL, NULL, NULL),
(22, 'STU-2024-008', NULL, NULL, NULL),
(23, 'STU-2024-009', NULL, NULL, NULL),
(24, 'STU-2024-0010', NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Stand-in structure for view `dim_student_cs`
-- (See below for the actual view)
--
CREATE TABLE `dim_student_cs` (
`StudentKey` int(11)
,`StudentID_masked` varbinary(256)
,`Department` varchar(50)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `dim_student_masked`
-- (See below for the actual view)
--
CREATE TABLE `dim_student_masked` (
`StudentKey` int(11)
,`StudentID_masked` varbinary(256)
,`Department` varchar(50)
);

-- --------------------------------------------------------

--
-- Table structure for table `fact_libraryusage`
--

CREATE TABLE `fact_libraryusage` (
  `FactID` int(11) NOT NULL,
  `DateKey` int(11) DEFAULT NULL,
  `StudentKey` int(11) DEFAULT NULL,
  `ItemKey` int(11) DEFAULT NULL,
  `RoomKey` int(11) DEFAULT NULL,
  `DownloadCount` int(11) DEFAULT 0,
  `Duration_Minutes` float DEFAULT 0,
  `BookingDurationHours` float DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `fact_libraryusage`
--

INSERT INTO `fact_libraryusage` (`FactID`, `DateKey`, `StudentKey`, `ItemKey`, `RoomKey`, `DownloadCount`, `Duration_Minutes`, `BookingDurationHours`) VALUES
(1, 1, 1, 1, NULL, 0, 0, 0),
(2, 2, 1, 2, NULL, 0, 0, 0),
(3, 9, 1, 3, NULL, 0, 0, 0),
(4, 11, 1, 5, NULL, 0, 0, 0),
(5, 12, 1, 6, NULL, 0, 0, 0),
(6, 13, 1, 7, NULL, 0, 0, 0),
(7, 14, 1, 8, NULL, 0, 0, 0),
(8, 1, 1, 1, NULL, 0, 0, 0),
(9, 2, 1, 2, NULL, 0, 0, 0),
(10, 9, 1, 3, NULL, 0, 0, 0),
(11, 11, 1, 5, NULL, 0, 0, 0),
(12, 12, 1, 6, NULL, 0, 0, 0),
(13, 13, 1, 7, NULL, 0, 0, 0),
(14, 14, 1, 8, NULL, 0, 0, 0),
(15, 1, 2, 1, NULL, 0, 0, 0),
(16, 2, 2, 2, NULL, 0, 0, 0),
(17, 9, 2, 3, NULL, 0, 0, 0),
(18, 11, 2, 5, NULL, 0, 0, 0),
(19, 12, 2, 6, NULL, 0, 0, 0),
(20, 13, 2, 7, NULL, 0, 0, 0),
(21, 14, 2, 8, NULL, 0, 0, 0),
(22, 1, 2, 1, NULL, 0, 0, 0),
(23, 2, 2, 2, NULL, 0, 0, 0),
(24, 9, 2, 3, NULL, 0, 0, 0),
(25, 11, 2, 5, NULL, 0, 0, 0),
(26, 12, 2, 6, NULL, 0, 0, 0),
(27, 13, 2, 7, NULL, 0, 0, 0),
(28, 14, 2, 8, NULL, 0, 0, 0),
(29, 1, 3, 1, NULL, 0, 0, 0),
(30, 2, 3, 2, NULL, 0, 0, 0),
(31, 9, 3, 3, NULL, 0, 0, 0),
(32, 11, 3, 5, NULL, 0, 0, 0),
(33, 12, 3, 6, NULL, 0, 0, 0),
(34, 13, 3, 7, NULL, 0, 0, 0),
(35, 14, 3, 8, NULL, 0, 0, 0),
(36, 1, 3, 1, NULL, 0, 0, 0),
(37, 2, 3, 2, NULL, 0, 0, 0),
(38, 9, 3, 3, NULL, 0, 0, 0),
(39, 11, 3, 5, NULL, 0, 0, 0),
(40, 12, 3, 6, NULL, 0, 0, 0),
(41, 13, 3, 7, NULL, 0, 0, 0),
(42, 14, 3, 8, NULL, 0, 0, 0),
(43, 10, 4, 4, NULL, 0, 0, 0),
(44, 10, 4, 4, NULL, 0, 0, 0),
(45, 1, 5, 1, NULL, 0, 0, 0),
(46, 2, 5, 2, NULL, 0, 0, 0),
(47, 9, 5, 3, NULL, 0, 0, 0),
(48, 11, 5, 5, NULL, 0, 0, 0),
(49, 12, 5, 6, NULL, 0, 0, 0),
(50, 13, 5, 7, NULL, 0, 0, 0),
(51, 14, 5, 8, NULL, 0, 0, 0),
(52, 1, 5, 1, NULL, 0, 0, 0),
(53, 2, 5, 2, NULL, 0, 0, 0),
(54, 9, 5, 3, NULL, 0, 0, 0),
(55, 11, 5, 5, NULL, 0, 0, 0),
(56, 12, 5, 6, NULL, 0, 0, 0),
(57, 13, 5, 7, NULL, 0, 0, 0),
(58, 14, 5, 8, NULL, 0, 0, 0),
(59, 1, 6, 1, NULL, 0, 0, 0),
(60, 2, 6, 2, NULL, 0, 0, 0),
(61, 9, 6, 3, NULL, 0, 0, 0),
(62, 11, 6, 5, NULL, 0, 0, 0),
(63, 12, 6, 6, NULL, 0, 0, 0),
(64, 13, 6, 7, NULL, 0, 0, 0),
(65, 14, 6, 8, NULL, 0, 0, 0),
(66, 1, 6, 1, NULL, 0, 0, 0),
(67, 2, 6, 2, NULL, 0, 0, 0),
(68, 9, 6, 3, NULL, 0, 0, 0),
(69, 11, 6, 5, NULL, 0, 0, 0),
(70, 12, 6, 6, NULL, 0, 0, 0),
(71, 13, 6, 7, NULL, 0, 0, 0),
(72, 14, 6, 8, NULL, 0, 0, 0),
(73, 1, 7, 1, NULL, 0, 0, 0),
(74, 2, 7, 2, NULL, 0, 0, 0),
(75, 9, 7, 3, NULL, 0, 0, 0),
(76, 11, 7, 5, NULL, 0, 0, 0),
(77, 12, 7, 6, NULL, 0, 0, 0),
(78, 13, 7, 7, NULL, 0, 0, 0),
(79, 14, 7, 8, NULL, 0, 0, 0),
(80, 1, 7, 1, NULL, 0, 0, 0),
(81, 2, 7, 2, NULL, 0, 0, 0),
(82, 9, 7, 3, NULL, 0, 0, 0),
(83, 11, 7, 5, NULL, 0, 0, 0),
(84, 12, 7, 6, NULL, 0, 0, 0),
(85, 13, 7, 7, NULL, 0, 0, 0),
(86, 14, 7, 8, NULL, 0, 0, 0),
(87, 1, 8, 1, NULL, 0, 0, 0),
(88, 2, 8, 2, NULL, 0, 0, 0),
(89, 9, 8, 3, NULL, 0, 0, 0),
(90, 11, 8, 5, NULL, 0, 0, 0),
(91, 12, 8, 6, NULL, 0, 0, 0),
(92, 13, 8, 7, NULL, 0, 0, 0),
(93, 14, 8, 8, NULL, 0, 0, 0),
(94, 1, 8, 1, NULL, 0, 0, 0),
(95, 2, 8, 2, NULL, 0, 0, 0),
(96, 9, 8, 3, NULL, 0, 0, 0),
(97, 11, 8, 5, NULL, 0, 0, 0),
(98, 12, 8, 6, NULL, 0, 0, 0),
(99, 13, 8, 7, NULL, 0, 0, 0),
(100, 14, 8, 8, NULL, 0, 0, 0),
(101, 15, 9, 9, NULL, 0, 0, 0),
(102, 15, 9, 9, NULL, 0, 0, 0),
(103, 16, 10, 10, NULL, 0, 0, 0),
(104, 16, 10, 10, NULL, 0, 0, 0),
(128, 1, NULL, 11, NULL, 10, 30, 0),
(129, 1, NULL, 12, NULL, 15, 30, 0),
(130, 2, NULL, 12, NULL, 6, 40, 0),
(131, 2, NULL, 13, NULL, 5, 30, 0),
(132, 3, NULL, 11, NULL, 10, 45, 0),
(133, 4, NULL, 13, NULL, 5, 30, 0),
(134, 5, NULL, 13, NULL, 10, 25, 0),
(135, 6, NULL, 11, NULL, 4, 30, 0),
(136, 7, NULL, 13, NULL, 2, 15, 0),
(137, 8, NULL, 14, NULL, 10, 30, 0),
(138, 1, NULL, 11, NULL, 10, 30, 0),
(139, 1, NULL, 12, NULL, 15, 30, 0),
(140, 2, NULL, 12, NULL, 6, 40, 0),
(141, 2, NULL, 13, NULL, 5, 30, 0),
(142, 3, NULL, 11, NULL, 10, 45, 0),
(143, 4, NULL, 13, NULL, 5, 30, 0),
(144, 5, NULL, 13, NULL, 10, 25, 0),
(145, 6, NULL, 11, NULL, 4, 30, 0),
(146, 7, NULL, 13, NULL, 2, 15, 0),
(147, 8, NULL, 14, NULL, 10, 30, 0),
(159, 17, 1, NULL, 1, 0, 0, 2),
(160, 18, 1, NULL, 1, 0, 0, 5),
(161, 19, 1, NULL, 1, 0, 0, 2),
(162, 20, 1, NULL, 2, 0, 0, 4),
(163, 21, 1, NULL, 3, 0, 0, 8),
(164, 22, 1, NULL, 4, 0, 0, 2),
(165, 17, 1, NULL, 5, 0, 0, 2),
(166, 23, 1, NULL, 6, 0, 0, 3),
(167, 24, 1, NULL, 7, 0, 0, 2),
(168, 25, 1, NULL, 8, 0, 0, 2),
(169, 17, 1, NULL, 1, 0, 0, 2),
(170, 18, 1, NULL, 1, 0, 0, 5),
(171, 19, 1, NULL, 1, 0, 0, 2),
(172, 20, 1, NULL, 2, 0, 0, 4),
(173, 21, 1, NULL, 3, 0, 0, 8),
(174, 22, 1, NULL, 4, 0, 0, 2),
(175, 17, 1, NULL, 5, 0, 0, 2),
(176, 23, 1, NULL, 6, 0, 0, 3),
(177, 24, 1, NULL, 7, 0, 0, 2),
(178, 25, 1, NULL, 8, 0, 0, 2),
(179, 17, 2, NULL, 1, 0, 0, 2),
(180, 18, 2, NULL, 1, 0, 0, 5),
(181, 19, 2, NULL, 1, 0, 0, 2),
(182, 20, 2, NULL, 2, 0, 0, 4),
(183, 21, 2, NULL, 3, 0, 0, 8),
(184, 22, 2, NULL, 4, 0, 0, 2),
(185, 17, 2, NULL, 5, 0, 0, 2),
(186, 23, 2, NULL, 6, 0, 0, 3),
(187, 24, 2, NULL, 7, 0, 0, 2),
(188, 25, 2, NULL, 8, 0, 0, 2),
(189, 17, 2, NULL, 1, 0, 0, 2),
(190, 18, 2, NULL, 1, 0, 0, 5),
(191, 19, 2, NULL, 1, 0, 0, 2),
(192, 20, 2, NULL, 2, 0, 0, 4),
(193, 21, 2, NULL, 3, 0, 0, 8),
(194, 22, 2, NULL, 4, 0, 0, 2),
(195, 17, 2, NULL, 5, 0, 0, 2),
(196, 23, 2, NULL, 6, 0, 0, 3),
(197, 24, 2, NULL, 7, 0, 0, 2),
(198, 25, 2, NULL, 8, 0, 0, 2),
(199, 17, 3, NULL, 1, 0, 0, 2),
(200, 18, 3, NULL, 1, 0, 0, 5),
(201, 19, 3, NULL, 1, 0, 0, 2),
(202, 20, 3, NULL, 2, 0, 0, 4),
(203, 21, 3, NULL, 3, 0, 0, 8),
(204, 22, 3, NULL, 4, 0, 0, 2),
(205, 17, 3, NULL, 5, 0, 0, 2),
(206, 23, 3, NULL, 6, 0, 0, 3),
(207, 24, 3, NULL, 7, 0, 0, 2),
(208, 25, 3, NULL, 8, 0, 0, 2),
(209, 17, 3, NULL, 1, 0, 0, 2),
(210, 18, 3, NULL, 1, 0, 0, 5),
(211, 19, 3, NULL, 1, 0, 0, 2),
(212, 20, 3, NULL, 2, 0, 0, 4),
(213, 21, 3, NULL, 3, 0, 0, 8),
(214, 22, 3, NULL, 4, 0, 0, 2),
(215, 17, 3, NULL, 5, 0, 0, 2),
(216, 23, 3, NULL, 6, 0, 0, 3),
(217, 24, 3, NULL, 7, 0, 0, 2),
(218, 25, 3, NULL, 8, 0, 0, 2),
(219, 17, 4, NULL, 1, 0, 0, 2),
(220, 18, 4, NULL, 1, 0, 0, 5),
(221, 19, 4, NULL, 1, 0, 0, 2),
(222, 20, 4, NULL, 2, 0, 0, 4),
(223, 21, 4, NULL, 3, 0, 0, 8),
(224, 22, 4, NULL, 4, 0, 0, 2),
(225, 17, 4, NULL, 5, 0, 0, 2),
(226, 23, 4, NULL, 6, 0, 0, 3),
(227, 24, 4, NULL, 7, 0, 0, 2),
(228, 25, 4, NULL, 8, 0, 0, 2),
(229, 17, 4, NULL, 1, 0, 0, 2),
(230, 18, 4, NULL, 1, 0, 0, 5),
(231, 19, 4, NULL, 1, 0, 0, 2),
(232, 20, 4, NULL, 2, 0, 0, 4),
(233, 21, 4, NULL, 3, 0, 0, 8),
(234, 22, 4, NULL, 4, 0, 0, 2),
(235, 17, 4, NULL, 5, 0, 0, 2),
(236, 23, 4, NULL, 6, 0, 0, 3),
(237, 24, 4, NULL, 7, 0, 0, 2),
(238, 25, 4, NULL, 8, 0, 0, 2),
(239, 17, 5, NULL, 1, 0, 0, 2),
(240, 18, 5, NULL, 1, 0, 0, 5),
(241, 19, 5, NULL, 1, 0, 0, 2),
(242, 20, 5, NULL, 2, 0, 0, 4),
(243, 21, 5, NULL, 3, 0, 0, 8),
(244, 22, 5, NULL, 4, 0, 0, 2),
(245, 17, 5, NULL, 5, 0, 0, 2),
(246, 23, 5, NULL, 6, 0, 0, 3),
(247, 24, 5, NULL, 7, 0, 0, 2),
(248, 25, 5, NULL, 8, 0, 0, 2),
(249, 17, 5, NULL, 1, 0, 0, 2),
(250, 18, 5, NULL, 1, 0, 0, 5),
(251, 19, 5, NULL, 1, 0, 0, 2),
(252, 20, 5, NULL, 2, 0, 0, 4),
(253, 21, 5, NULL, 3, 0, 0, 8),
(254, 22, 5, NULL, 4, 0, 0, 2),
(255, 17, 5, NULL, 5, 0, 0, 2),
(256, 23, 5, NULL, 6, 0, 0, 3),
(257, 24, 5, NULL, 7, 0, 0, 2),
(258, 25, 5, NULL, 8, 0, 0, 2),
(259, 17, 6, NULL, 1, 0, 0, 2),
(260, 18, 6, NULL, 1, 0, 0, 5),
(261, 19, 6, NULL, 1, 0, 0, 2),
(262, 20, 6, NULL, 2, 0, 0, 4),
(263, 21, 6, NULL, 3, 0, 0, 8),
(264, 22, 6, NULL, 4, 0, 0, 2),
(265, 17, 6, NULL, 5, 0, 0, 2),
(266, 23, 6, NULL, 6, 0, 0, 3),
(267, 24, 6, NULL, 7, 0, 0, 2),
(268, 25, 6, NULL, 8, 0, 0, 2),
(269, 17, 6, NULL, 1, 0, 0, 2),
(270, 18, 6, NULL, 1, 0, 0, 5),
(271, 19, 6, NULL, 1, 0, 0, 2),
(272, 20, 6, NULL, 2, 0, 0, 4),
(273, 21, 6, NULL, 3, 0, 0, 8),
(274, 22, 6, NULL, 4, 0, 0, 2),
(275, 17, 6, NULL, 5, 0, 0, 2),
(276, 23, 6, NULL, 6, 0, 0, 3),
(277, 24, 6, NULL, 7, 0, 0, 2),
(278, 25, 6, NULL, 8, 0, 0, 2),
(279, 17, 7, NULL, 1, 0, 0, 2),
(280, 18, 7, NULL, 1, 0, 0, 5),
(281, 19, 7, NULL, 1, 0, 0, 2),
(282, 20, 7, NULL, 2, 0, 0, 4),
(283, 21, 7, NULL, 3, 0, 0, 8),
(284, 22, 7, NULL, 4, 0, 0, 2),
(285, 17, 7, NULL, 5, 0, 0, 2),
(286, 23, 7, NULL, 6, 0, 0, 3),
(287, 24, 7, NULL, 7, 0, 0, 2),
(288, 25, 7, NULL, 8, 0, 0, 2),
(289, 17, 7, NULL, 1, 0, 0, 2),
(290, 18, 7, NULL, 1, 0, 0, 5),
(291, 19, 7, NULL, 1, 0, 0, 2),
(292, 20, 7, NULL, 2, 0, 0, 4),
(293, 21, 7, NULL, 3, 0, 0, 8),
(294, 22, 7, NULL, 4, 0, 0, 2),
(295, 17, 7, NULL, 5, 0, 0, 2),
(296, 23, 7, NULL, 6, 0, 0, 3),
(297, 24, 7, NULL, 7, 0, 0, 2),
(298, 25, 7, NULL, 8, 0, 0, 2),
(299, 17, 8, NULL, 1, 0, 0, 2),
(300, 18, 8, NULL, 1, 0, 0, 5),
(301, 19, 8, NULL, 1, 0, 0, 2),
(302, 20, 8, NULL, 2, 0, 0, 4),
(303, 21, 8, NULL, 3, 0, 0, 8),
(304, 22, 8, NULL, 4, 0, 0, 2),
(305, 17, 8, NULL, 5, 0, 0, 2),
(306, 23, 8, NULL, 6, 0, 0, 3),
(307, 24, 8, NULL, 7, 0, 0, 2),
(308, 25, 8, NULL, 8, 0, 0, 2),
(309, 17, 8, NULL, 1, 0, 0, 2),
(310, 18, 8, NULL, 1, 0, 0, 5),
(311, 19, 8, NULL, 1, 0, 0, 2),
(312, 20, 8, NULL, 2, 0, 0, 4),
(313, 21, 8, NULL, 3, 0, 0, 8),
(314, 22, 8, NULL, 4, 0, 0, 2),
(315, 17, 8, NULL, 5, 0, 0, 2),
(316, 23, 8, NULL, 6, 0, 0, 3),
(317, 24, 8, NULL, 7, 0, 0, 2),
(318, 25, 8, NULL, 8, 0, 0, 2),
(319, 17, 9, NULL, 1, 0, 0, 2),
(320, 18, 9, NULL, 1, 0, 0, 5),
(321, 19, 9, NULL, 1, 0, 0, 2),
(322, 20, 9, NULL, 2, 0, 0, 4),
(323, 21, 9, NULL, 3, 0, 0, 8),
(324, 22, 9, NULL, 4, 0, 0, 2),
(325, 17, 9, NULL, 5, 0, 0, 2),
(326, 23, 9, NULL, 6, 0, 0, 3),
(327, 24, 9, NULL, 7, 0, 0, 2),
(328, 25, 9, NULL, 8, 0, 0, 2),
(329, 17, 9, NULL, 1, 0, 0, 2),
(330, 18, 9, NULL, 1, 0, 0, 5),
(331, 19, 9, NULL, 1, 0, 0, 2),
(332, 20, 9, NULL, 2, 0, 0, 4),
(333, 21, 9, NULL, 3, 0, 0, 8),
(334, 22, 9, NULL, 4, 0, 0, 2),
(335, 17, 9, NULL, 5, 0, 0, 2),
(336, 23, 9, NULL, 6, 0, 0, 3),
(337, 24, 9, NULL, 7, 0, 0, 2),
(338, 25, 9, NULL, 8, 0, 0, 2),
(339, 17, 10, NULL, 1, 0, 0, 2),
(340, 18, 10, NULL, 1, 0, 0, 5),
(341, 19, 10, NULL, 1, 0, 0, 2),
(342, 20, 10, NULL, 2, 0, 0, 4),
(343, 21, 10, NULL, 3, 0, 0, 8),
(344, 22, 10, NULL, 4, 0, 0, 2),
(345, 17, 10, NULL, 5, 0, 0, 2),
(346, 23, 10, NULL, 6, 0, 0, 3),
(347, 24, 10, NULL, 7, 0, 0, 2),
(348, 25, 10, NULL, 8, 0, 0, 2),
(349, 17, 10, NULL, 1, 0, 0, 2),
(350, 18, 10, NULL, 1, 0, 0, 5),
(351, 19, 10, NULL, 1, 0, 0, 2),
(352, 20, 10, NULL, 2, 0, 0, 4),
(353, 21, 10, NULL, 3, 0, 0, 8),
(354, 22, 10, NULL, 4, 0, 0, 2),
(355, 17, 10, NULL, 5, 0, 0, 2),
(356, 23, 10, NULL, 6, 0, 0, 3),
(357, 24, 10, NULL, 7, 0, 0, 2),
(358, 25, 10, NULL, 8, 0, 0, 2),
(359, 17, 13, NULL, 1, 0, 0, 2),
(360, 18, 13, NULL, 1, 0, 0, 5),
(361, 19, 13, NULL, 1, 0, 0, 2),
(362, 20, 13, NULL, 2, 0, 0, 4),
(363, 21, 13, NULL, 3, 0, 0, 8),
(364, 22, 13, NULL, 4, 0, 0, 2),
(365, 17, 13, NULL, 5, 0, 0, 2),
(366, 23, 13, NULL, 6, 0, 0, 3),
(367, 24, 13, NULL, 7, 0, 0, 2),
(368, 25, 13, NULL, 8, 0, 0, 2),
(369, 17, 13, NULL, 1, 0, 0, 2),
(370, 18, 13, NULL, 1, 0, 0, 5),
(371, 19, 13, NULL, 1, 0, 0, 2),
(372, 20, 13, NULL, 2, 0, 0, 4),
(373, 21, 13, NULL, 3, 0, 0, 8),
(374, 22, 13, NULL, 4, 0, 0, 2),
(375, 17, 13, NULL, 5, 0, 0, 2),
(376, 23, 13, NULL, 6, 0, 0, 3),
(377, 24, 13, NULL, 7, 0, 0, 2),
(378, 25, 13, NULL, 8, 0, 0, 2),
(379, 17, 14, NULL, 1, 0, 0, 2),
(380, 18, 14, NULL, 1, 0, 0, 5),
(381, 19, 14, NULL, 1, 0, 0, 2),
(382, 20, 14, NULL, 2, 0, 0, 4),
(383, 21, 14, NULL, 3, 0, 0, 8),
(384, 22, 14, NULL, 4, 0, 0, 2),
(385, 17, 14, NULL, 5, 0, 0, 2),
(386, 23, 14, NULL, 6, 0, 0, 3),
(387, 24, 14, NULL, 7, 0, 0, 2),
(388, 25, 14, NULL, 8, 0, 0, 2),
(389, 17, 14, NULL, 1, 0, 0, 2),
(390, 18, 14, NULL, 1, 0, 0, 5),
(391, 19, 14, NULL, 1, 0, 0, 2),
(392, 20, 14, NULL, 2, 0, 0, 4),
(393, 21, 14, NULL, 3, 0, 0, 8),
(394, 22, 14, NULL, 4, 0, 0, 2),
(395, 17, 14, NULL, 5, 0, 0, 2),
(396, 23, 14, NULL, 6, 0, 0, 3),
(397, 24, 14, NULL, 7, 0, 0, 2),
(398, 25, 14, NULL, 8, 0, 0, 2),
(414, 18, 16, NULL, 1, 0, 0, 5),
(415, 19, 17, NULL, 1, 0, 0, 2),
(416, 21, 19, NULL, 3, 0, 0, 8),
(417, 22, 20, NULL, 4, 0, 0, 2),
(418, 17, 21, NULL, 5, 0, 0, 2),
(419, 23, 21, NULL, 6, 0, 0, 3),
(420, 24, 23, NULL, 7, 0, 0, 2),
(421, 18, 16, NULL, 1, 0, 0, 5),
(422, 19, 17, NULL, 1, 0, 0, 2),
(423, 21, 19, NULL, 3, 0, 0, 8),
(424, 22, 20, NULL, 4, 0, 0, 2),
(425, 17, 21, NULL, 5, 0, 0, 2),
(426, 23, 21, NULL, 6, 0, 0, 3),
(427, 24, 23, NULL, 7, 0, 0, 2),
(429, 18, 16, NULL, 1, 0, 0, 5),
(430, 19, 17, NULL, 1, 0, 0, 2),
(431, 21, 19, NULL, 3, 0, 0, 8),
(432, 22, 20, NULL, 4, 0, 0, 2),
(433, 17, 21, NULL, 5, 0, 0, 2),
(434, 23, 21, NULL, 6, 0, 0, 3),
(435, 24, 23, NULL, 7, 0, 0, 2),
(436, 18, 16, NULL, 1, 0, 0, 5),
(437, 19, 17, NULL, 1, 0, 0, 2),
(438, 21, 19, NULL, 3, 0, 0, 8),
(439, 22, 20, NULL, 4, 0, 0, 2),
(440, 17, 21, NULL, 5, 0, 0, 2),
(441, 23, 21, NULL, 6, 0, 0, 3),
(442, 24, 23, NULL, 7, 0, 0, 2),
(444, 18, 16, NULL, 1, 0, 0, 5),
(445, 19, 17, NULL, 1, 0, 0, 2),
(446, 21, 19, NULL, 3, 0, 0, 8),
(447, 22, 20, NULL, 4, 0, 0, 2),
(448, 17, 21, NULL, 5, 0, 0, 2),
(449, 23, 21, NULL, 6, 0, 0, 3),
(450, 24, 23, NULL, 7, 0, 0, 2),
(451, 18, 16, NULL, 1, 0, 0, 5),
(452, 19, 17, NULL, 1, 0, 0, 2),
(453, 21, 19, NULL, 3, 0, 0, 8),
(454, 22, 20, NULL, 4, 0, 0, 2),
(455, 17, 21, NULL, 5, 0, 0, 2),
(456, 23, 21, NULL, 6, 0, 0, 3),
(457, 24, 23, NULL, 7, 0, 0, 2);

-- --------------------------------------------------------

--
-- Table structure for table `fact_libraryusage_backup`
--

CREATE TABLE `fact_libraryusage_backup` (
  `FactID` int(11) NOT NULL DEFAULT 0,
  `DateKey` int(11) DEFAULT NULL,
  `StudentKey` int(11) DEFAULT NULL,
  `ItemKey` int(11) DEFAULT NULL,
  `RoomKey` int(11) DEFAULT NULL,
  `DownloadCount` int(11) DEFAULT 0,
  `Duration_Minutes` float DEFAULT 0,
  `BookingDurationHours` float DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `fact_libraryusage_backup`
--

INSERT INTO `fact_libraryusage_backup` (`FactID`, `DateKey`, `StudentKey`, `ItemKey`, `RoomKey`, `DownloadCount`, `Duration_Minutes`, `BookingDurationHours`) VALUES
(1, 1, 1, 1, NULL, 0, 0, 0),
(2, 2, 1, 2, NULL, 0, 0, 0),
(3, 9, 1, 3, NULL, 0, 0, 0),
(4, 11, 1, 5, NULL, 0, 0, 0),
(5, 12, 1, 6, NULL, 0, 0, 0),
(6, 13, 1, 7, NULL, 0, 0, 0),
(7, 14, 1, 8, NULL, 0, 0, 0),
(8, 1, 1, 1, NULL, 0, 0, 0),
(9, 2, 1, 2, NULL, 0, 0, 0),
(10, 9, 1, 3, NULL, 0, 0, 0),
(11, 11, 1, 5, NULL, 0, 0, 0),
(12, 12, 1, 6, NULL, 0, 0, 0),
(13, 13, 1, 7, NULL, 0, 0, 0),
(14, 14, 1, 8, NULL, 0, 0, 0),
(15, 1, 2, 1, NULL, 0, 0, 0),
(16, 2, 2, 2, NULL, 0, 0, 0),
(17, 9, 2, 3, NULL, 0, 0, 0),
(18, 11, 2, 5, NULL, 0, 0, 0),
(19, 12, 2, 6, NULL, 0, 0, 0),
(20, 13, 2, 7, NULL, 0, 0, 0),
(21, 14, 2, 8, NULL, 0, 0, 0),
(22, 1, 2, 1, NULL, 0, 0, 0),
(23, 2, 2, 2, NULL, 0, 0, 0),
(24, 9, 2, 3, NULL, 0, 0, 0),
(25, 11, 2, 5, NULL, 0, 0, 0),
(26, 12, 2, 6, NULL, 0, 0, 0),
(27, 13, 2, 7, NULL, 0, 0, 0),
(28, 14, 2, 8, NULL, 0, 0, 0),
(29, 1, 3, 1, NULL, 0, 0, 0),
(30, 2, 3, 2, NULL, 0, 0, 0),
(31, 9, 3, 3, NULL, 0, 0, 0),
(32, 11, 3, 5, NULL, 0, 0, 0),
(33, 12, 3, 6, NULL, 0, 0, 0),
(34, 13, 3, 7, NULL, 0, 0, 0),
(35, 14, 3, 8, NULL, 0, 0, 0),
(36, 1, 3, 1, NULL, 0, 0, 0),
(37, 2, 3, 2, NULL, 0, 0, 0),
(38, 9, 3, 3, NULL, 0, 0, 0),
(39, 11, 3, 5, NULL, 0, 0, 0),
(40, 12, 3, 6, NULL, 0, 0, 0),
(41, 13, 3, 7, NULL, 0, 0, 0),
(42, 14, 3, 8, NULL, 0, 0, 0),
(43, 10, 4, 4, NULL, 0, 0, 0),
(44, 10, 4, 4, NULL, 0, 0, 0),
(45, 1, 5, 1, NULL, 0, 0, 0),
(46, 2, 5, 2, NULL, 0, 0, 0),
(47, 9, 5, 3, NULL, 0, 0, 0),
(48, 11, 5, 5, NULL, 0, 0, 0),
(49, 12, 5, 6, NULL, 0, 0, 0),
(50, 13, 5, 7, NULL, 0, 0, 0),
(51, 14, 5, 8, NULL, 0, 0, 0),
(52, 1, 5, 1, NULL, 0, 0, 0),
(53, 2, 5, 2, NULL, 0, 0, 0),
(54, 9, 5, 3, NULL, 0, 0, 0),
(55, 11, 5, 5, NULL, 0, 0, 0),
(56, 12, 5, 6, NULL, 0, 0, 0),
(57, 13, 5, 7, NULL, 0, 0, 0),
(58, 14, 5, 8, NULL, 0, 0, 0),
(59, 1, 6, 1, NULL, 0, 0, 0),
(60, 2, 6, 2, NULL, 0, 0, 0),
(61, 9, 6, 3, NULL, 0, 0, 0),
(62, 11, 6, 5, NULL, 0, 0, 0),
(63, 12, 6, 6, NULL, 0, 0, 0),
(64, 13, 6, 7, NULL, 0, 0, 0),
(65, 14, 6, 8, NULL, 0, 0, 0),
(66, 1, 6, 1, NULL, 0, 0, 0),
(67, 2, 6, 2, NULL, 0, 0, 0),
(68, 9, 6, 3, NULL, 0, 0, 0),
(69, 11, 6, 5, NULL, 0, 0, 0),
(70, 12, 6, 6, NULL, 0, 0, 0),
(71, 13, 6, 7, NULL, 0, 0, 0),
(72, 14, 6, 8, NULL, 0, 0, 0),
(73, 1, 7, 1, NULL, 0, 0, 0),
(74, 2, 7, 2, NULL, 0, 0, 0),
(75, 9, 7, 3, NULL, 0, 0, 0),
(76, 11, 7, 5, NULL, 0, 0, 0),
(77, 12, 7, 6, NULL, 0, 0, 0),
(78, 13, 7, 7, NULL, 0, 0, 0),
(79, 14, 7, 8, NULL, 0, 0, 0),
(80, 1, 7, 1, NULL, 0, 0, 0),
(81, 2, 7, 2, NULL, 0, 0, 0),
(82, 9, 7, 3, NULL, 0, 0, 0),
(83, 11, 7, 5, NULL, 0, 0, 0),
(84, 12, 7, 6, NULL, 0, 0, 0),
(85, 13, 7, 7, NULL, 0, 0, 0),
(86, 14, 7, 8, NULL, 0, 0, 0),
(87, 1, 8, 1, NULL, 0, 0, 0),
(88, 2, 8, 2, NULL, 0, 0, 0),
(89, 9, 8, 3, NULL, 0, 0, 0),
(90, 11, 8, 5, NULL, 0, 0, 0),
(91, 12, 8, 6, NULL, 0, 0, 0),
(92, 13, 8, 7, NULL, 0, 0, 0),
(93, 14, 8, 8, NULL, 0, 0, 0),
(94, 1, 8, 1, NULL, 0, 0, 0),
(95, 2, 8, 2, NULL, 0, 0, 0),
(96, 9, 8, 3, NULL, 0, 0, 0),
(97, 11, 8, 5, NULL, 0, 0, 0),
(98, 12, 8, 6, NULL, 0, 0, 0),
(99, 13, 8, 7, NULL, 0, 0, 0),
(100, 14, 8, 8, NULL, 0, 0, 0),
(101, 15, 9, 9, NULL, 0, 0, 0),
(102, 15, 9, 9, NULL, 0, 0, 0),
(103, 16, 10, 10, NULL, 0, 0, 0),
(104, 16, 10, 10, NULL, 0, 0, 0),
(128, 1, NULL, 11, NULL, 10, 30, 0),
(129, 1, NULL, 12, NULL, 15, 30, 0),
(130, 2, NULL, 12, NULL, 6, 40, 0),
(131, 2, NULL, 13, NULL, 5, 30, 0),
(132, 3, NULL, 11, NULL, 10, 45, 0),
(133, 4, NULL, 13, NULL, 5, 30, 0),
(134, 5, NULL, 13, NULL, 10, 25, 0),
(135, 6, NULL, 11, NULL, 4, 30, 0),
(136, 7, NULL, 13, NULL, 2, 15, 0),
(137, 8, NULL, 14, NULL, 10, 30, 0),
(138, 1, NULL, 11, NULL, 10, 30, 0),
(139, 1, NULL, 12, NULL, 15, 30, 0),
(140, 2, NULL, 12, NULL, 6, 40, 0),
(141, 2, NULL, 13, NULL, 5, 30, 0),
(142, 3, NULL, 11, NULL, 10, 45, 0),
(143, 4, NULL, 13, NULL, 5, 30, 0),
(144, 5, NULL, 13, NULL, 10, 25, 0),
(145, 6, NULL, 11, NULL, 4, 30, 0),
(146, 7, NULL, 13, NULL, 2, 15, 0),
(147, 8, NULL, 14, NULL, 10, 30, 0),
(159, 17, 1, NULL, 1, 0, 0, 2),
(160, 18, 1, NULL, 1, 0, 0, 5),
(161, 19, 1, NULL, 1, 0, 0, 2),
(162, 20, 1, NULL, 2, 0, 0, 4),
(163, 21, 1, NULL, 3, 0, 0, 8),
(164, 22, 1, NULL, 4, 0, 0, 2),
(165, 17, 1, NULL, 5, 0, 0, 2),
(166, 23, 1, NULL, 6, 0, 0, 3),
(167, 24, 1, NULL, 7, 0, 0, 2),
(168, 25, 1, NULL, 8, 0, 0, 2),
(169, 17, 1, NULL, 1, 0, 0, 2),
(170, 18, 1, NULL, 1, 0, 0, 5),
(171, 19, 1, NULL, 1, 0, 0, 2),
(172, 20, 1, NULL, 2, 0, 0, 4),
(173, 21, 1, NULL, 3, 0, 0, 8),
(174, 22, 1, NULL, 4, 0, 0, 2),
(175, 17, 1, NULL, 5, 0, 0, 2),
(176, 23, 1, NULL, 6, 0, 0, 3),
(177, 24, 1, NULL, 7, 0, 0, 2),
(178, 25, 1, NULL, 8, 0, 0, 2),
(179, 17, 2, NULL, 1, 0, 0, 2),
(180, 18, 2, NULL, 1, 0, 0, 5),
(181, 19, 2, NULL, 1, 0, 0, 2),
(182, 20, 2, NULL, 2, 0, 0, 4),
(183, 21, 2, NULL, 3, 0, 0, 8),
(184, 22, 2, NULL, 4, 0, 0, 2),
(185, 17, 2, NULL, 5, 0, 0, 2),
(186, 23, 2, NULL, 6, 0, 0, 3),
(187, 24, 2, NULL, 7, 0, 0, 2),
(188, 25, 2, NULL, 8, 0, 0, 2),
(189, 17, 2, NULL, 1, 0, 0, 2),
(190, 18, 2, NULL, 1, 0, 0, 5),
(191, 19, 2, NULL, 1, 0, 0, 2),
(192, 20, 2, NULL, 2, 0, 0, 4),
(193, 21, 2, NULL, 3, 0, 0, 8),
(194, 22, 2, NULL, 4, 0, 0, 2),
(195, 17, 2, NULL, 5, 0, 0, 2),
(196, 23, 2, NULL, 6, 0, 0, 3),
(197, 24, 2, NULL, 7, 0, 0, 2),
(198, 25, 2, NULL, 8, 0, 0, 2),
(199, 17, 3, NULL, 1, 0, 0, 2),
(200, 18, 3, NULL, 1, 0, 0, 5),
(201, 19, 3, NULL, 1, 0, 0, 2),
(202, 20, 3, NULL, 2, 0, 0, 4),
(203, 21, 3, NULL, 3, 0, 0, 8),
(204, 22, 3, NULL, 4, 0, 0, 2),
(205, 17, 3, NULL, 5, 0, 0, 2),
(206, 23, 3, NULL, 6, 0, 0, 3),
(207, 24, 3, NULL, 7, 0, 0, 2),
(208, 25, 3, NULL, 8, 0, 0, 2),
(209, 17, 3, NULL, 1, 0, 0, 2),
(210, 18, 3, NULL, 1, 0, 0, 5),
(211, 19, 3, NULL, 1, 0, 0, 2),
(212, 20, 3, NULL, 2, 0, 0, 4),
(213, 21, 3, NULL, 3, 0, 0, 8),
(214, 22, 3, NULL, 4, 0, 0, 2),
(215, 17, 3, NULL, 5, 0, 0, 2),
(216, 23, 3, NULL, 6, 0, 0, 3),
(217, 24, 3, NULL, 7, 0, 0, 2),
(218, 25, 3, NULL, 8, 0, 0, 2),
(219, 17, 4, NULL, 1, 0, 0, 2),
(220, 18, 4, NULL, 1, 0, 0, 5),
(221, 19, 4, NULL, 1, 0, 0, 2),
(222, 20, 4, NULL, 2, 0, 0, 4),
(223, 21, 4, NULL, 3, 0, 0, 8),
(224, 22, 4, NULL, 4, 0, 0, 2),
(225, 17, 4, NULL, 5, 0, 0, 2),
(226, 23, 4, NULL, 6, 0, 0, 3),
(227, 24, 4, NULL, 7, 0, 0, 2),
(228, 25, 4, NULL, 8, 0, 0, 2),
(229, 17, 4, NULL, 1, 0, 0, 2),
(230, 18, 4, NULL, 1, 0, 0, 5),
(231, 19, 4, NULL, 1, 0, 0, 2),
(232, 20, 4, NULL, 2, 0, 0, 4),
(233, 21, 4, NULL, 3, 0, 0, 8),
(234, 22, 4, NULL, 4, 0, 0, 2),
(235, 17, 4, NULL, 5, 0, 0, 2),
(236, 23, 4, NULL, 6, 0, 0, 3),
(237, 24, 4, NULL, 7, 0, 0, 2),
(238, 25, 4, NULL, 8, 0, 0, 2),
(239, 17, 5, NULL, 1, 0, 0, 2),
(240, 18, 5, NULL, 1, 0, 0, 5),
(241, 19, 5, NULL, 1, 0, 0, 2),
(242, 20, 5, NULL, 2, 0, 0, 4),
(243, 21, 5, NULL, 3, 0, 0, 8),
(244, 22, 5, NULL, 4, 0, 0, 2),
(245, 17, 5, NULL, 5, 0, 0, 2),
(246, 23, 5, NULL, 6, 0, 0, 3),
(247, 24, 5, NULL, 7, 0, 0, 2),
(248, 25, 5, NULL, 8, 0, 0, 2),
(249, 17, 5, NULL, 1, 0, 0, 2),
(250, 18, 5, NULL, 1, 0, 0, 5),
(251, 19, 5, NULL, 1, 0, 0, 2),
(252, 20, 5, NULL, 2, 0, 0, 4),
(253, 21, 5, NULL, 3, 0, 0, 8),
(254, 22, 5, NULL, 4, 0, 0, 2),
(255, 17, 5, NULL, 5, 0, 0, 2),
(256, 23, 5, NULL, 6, 0, 0, 3),
(257, 24, 5, NULL, 7, 0, 0, 2),
(258, 25, 5, NULL, 8, 0, 0, 2),
(259, 17, 6, NULL, 1, 0, 0, 2),
(260, 18, 6, NULL, 1, 0, 0, 5),
(261, 19, 6, NULL, 1, 0, 0, 2),
(262, 20, 6, NULL, 2, 0, 0, 4),
(263, 21, 6, NULL, 3, 0, 0, 8),
(264, 22, 6, NULL, 4, 0, 0, 2),
(265, 17, 6, NULL, 5, 0, 0, 2),
(266, 23, 6, NULL, 6, 0, 0, 3),
(267, 24, 6, NULL, 7, 0, 0, 2),
(268, 25, 6, NULL, 8, 0, 0, 2),
(269, 17, 6, NULL, 1, 0, 0, 2),
(270, 18, 6, NULL, 1, 0, 0, 5),
(271, 19, 6, NULL, 1, 0, 0, 2),
(272, 20, 6, NULL, 2, 0, 0, 4),
(273, 21, 6, NULL, 3, 0, 0, 8),
(274, 22, 6, NULL, 4, 0, 0, 2),
(275, 17, 6, NULL, 5, 0, 0, 2),
(276, 23, 6, NULL, 6, 0, 0, 3),
(277, 24, 6, NULL, 7, 0, 0, 2),
(278, 25, 6, NULL, 8, 0, 0, 2),
(279, 17, 7, NULL, 1, 0, 0, 2),
(280, 18, 7, NULL, 1, 0, 0, 5),
(281, 19, 7, NULL, 1, 0, 0, 2),
(282, 20, 7, NULL, 2, 0, 0, 4),
(283, 21, 7, NULL, 3, 0, 0, 8),
(284, 22, 7, NULL, 4, 0, 0, 2),
(285, 17, 7, NULL, 5, 0, 0, 2),
(286, 23, 7, NULL, 6, 0, 0, 3),
(287, 24, 7, NULL, 7, 0, 0, 2),
(288, 25, 7, NULL, 8, 0, 0, 2),
(289, 17, 7, NULL, 1, 0, 0, 2),
(290, 18, 7, NULL, 1, 0, 0, 5),
(291, 19, 7, NULL, 1, 0, 0, 2),
(292, 20, 7, NULL, 2, 0, 0, 4),
(293, 21, 7, NULL, 3, 0, 0, 8),
(294, 22, 7, NULL, 4, 0, 0, 2),
(295, 17, 7, NULL, 5, 0, 0, 2),
(296, 23, 7, NULL, 6, 0, 0, 3),
(297, 24, 7, NULL, 7, 0, 0, 2),
(298, 25, 7, NULL, 8, 0, 0, 2),
(299, 17, 8, NULL, 1, 0, 0, 2),
(300, 18, 8, NULL, 1, 0, 0, 5),
(301, 19, 8, NULL, 1, 0, 0, 2),
(302, 20, 8, NULL, 2, 0, 0, 4),
(303, 21, 8, NULL, 3, 0, 0, 8),
(304, 22, 8, NULL, 4, 0, 0, 2),
(305, 17, 8, NULL, 5, 0, 0, 2),
(306, 23, 8, NULL, 6, 0, 0, 3),
(307, 24, 8, NULL, 7, 0, 0, 2),
(308, 25, 8, NULL, 8, 0, 0, 2),
(309, 17, 8, NULL, 1, 0, 0, 2),
(310, 18, 8, NULL, 1, 0, 0, 5),
(311, 19, 8, NULL, 1, 0, 0, 2),
(312, 20, 8, NULL, 2, 0, 0, 4),
(313, 21, 8, NULL, 3, 0, 0, 8),
(314, 22, 8, NULL, 4, 0, 0, 2),
(315, 17, 8, NULL, 5, 0, 0, 2),
(316, 23, 8, NULL, 6, 0, 0, 3),
(317, 24, 8, NULL, 7, 0, 0, 2),
(318, 25, 8, NULL, 8, 0, 0, 2),
(319, 17, 9, NULL, 1, 0, 0, 2),
(320, 18, 9, NULL, 1, 0, 0, 5),
(321, 19, 9, NULL, 1, 0, 0, 2),
(322, 20, 9, NULL, 2, 0, 0, 4),
(323, 21, 9, NULL, 3, 0, 0, 8),
(324, 22, 9, NULL, 4, 0, 0, 2),
(325, 17, 9, NULL, 5, 0, 0, 2),
(326, 23, 9, NULL, 6, 0, 0, 3),
(327, 24, 9, NULL, 7, 0, 0, 2),
(328, 25, 9, NULL, 8, 0, 0, 2),
(329, 17, 9, NULL, 1, 0, 0, 2),
(330, 18, 9, NULL, 1, 0, 0, 5),
(331, 19, 9, NULL, 1, 0, 0, 2),
(332, 20, 9, NULL, 2, 0, 0, 4),
(333, 21, 9, NULL, 3, 0, 0, 8),
(334, 22, 9, NULL, 4, 0, 0, 2),
(335, 17, 9, NULL, 5, 0, 0, 2),
(336, 23, 9, NULL, 6, 0, 0, 3),
(337, 24, 9, NULL, 7, 0, 0, 2),
(338, 25, 9, NULL, 8, 0, 0, 2),
(339, 17, 10, NULL, 1, 0, 0, 2),
(340, 18, 10, NULL, 1, 0, 0, 5),
(341, 19, 10, NULL, 1, 0, 0, 2),
(342, 20, 10, NULL, 2, 0, 0, 4),
(343, 21, 10, NULL, 3, 0, 0, 8),
(344, 22, 10, NULL, 4, 0, 0, 2),
(345, 17, 10, NULL, 5, 0, 0, 2),
(346, 23, 10, NULL, 6, 0, 0, 3),
(347, 24, 10, NULL, 7, 0, 0, 2),
(348, 25, 10, NULL, 8, 0, 0, 2),
(349, 17, 10, NULL, 1, 0, 0, 2),
(350, 18, 10, NULL, 1, 0, 0, 5),
(351, 19, 10, NULL, 1, 0, 0, 2),
(352, 20, 10, NULL, 2, 0, 0, 4),
(353, 21, 10, NULL, 3, 0, 0, 8),
(354, 22, 10, NULL, 4, 0, 0, 2),
(355, 17, 10, NULL, 5, 0, 0, 2),
(356, 23, 10, NULL, 6, 0, 0, 3),
(357, 24, 10, NULL, 7, 0, 0, 2),
(358, 25, 10, NULL, 8, 0, 0, 2),
(359, 17, 13, NULL, 1, 0, 0, 2),
(360, 18, 13, NULL, 1, 0, 0, 5),
(361, 19, 13, NULL, 1, 0, 0, 2),
(362, 20, 13, NULL, 2, 0, 0, 4),
(363, 21, 13, NULL, 3, 0, 0, 8),
(364, 22, 13, NULL, 4, 0, 0, 2),
(365, 17, 13, NULL, 5, 0, 0, 2),
(366, 23, 13, NULL, 6, 0, 0, 3),
(367, 24, 13, NULL, 7, 0, 0, 2),
(368, 25, 13, NULL, 8, 0, 0, 2),
(369, 17, 13, NULL, 1, 0, 0, 2),
(370, 18, 13, NULL, 1, 0, 0, 5),
(371, 19, 13, NULL, 1, 0, 0, 2),
(372, 20, 13, NULL, 2, 0, 0, 4),
(373, 21, 13, NULL, 3, 0, 0, 8),
(374, 22, 13, NULL, 4, 0, 0, 2),
(375, 17, 13, NULL, 5, 0, 0, 2),
(376, 23, 13, NULL, 6, 0, 0, 3),
(377, 24, 13, NULL, 7, 0, 0, 2),
(378, 25, 13, NULL, 8, 0, 0, 2),
(379, 17, 14, NULL, 1, 0, 0, 2),
(380, 18, 14, NULL, 1, 0, 0, 5),
(381, 19, 14, NULL, 1, 0, 0, 2),
(382, 20, 14, NULL, 2, 0, 0, 4),
(383, 21, 14, NULL, 3, 0, 0, 8),
(384, 22, 14, NULL, 4, 0, 0, 2),
(385, 17, 14, NULL, 5, 0, 0, 2),
(386, 23, 14, NULL, 6, 0, 0, 3),
(387, 24, 14, NULL, 7, 0, 0, 2),
(388, 25, 14, NULL, 8, 0, 0, 2),
(389, 17, 14, NULL, 1, 0, 0, 2),
(390, 18, 14, NULL, 1, 0, 0, 5),
(391, 19, 14, NULL, 1, 0, 0, 2),
(392, 20, 14, NULL, 2, 0, 0, 4),
(393, 21, 14, NULL, 3, 0, 0, 8),
(394, 22, 14, NULL, 4, 0, 0, 2),
(395, 17, 14, NULL, 5, 0, 0, 2),
(396, 23, 14, NULL, 6, 0, 0, 3),
(397, 24, 14, NULL, 7, 0, 0, 2),
(398, 25, 14, NULL, 8, 0, 0, 2);

-- --------------------------------------------------------

--
-- Table structure for table `room_bookings_stg`
--

CREATE TABLE `room_bookings_stg` (
  `BookingID` int(11) DEFAULT NULL,
  `RoomNumber` varchar(10) DEFAULT NULL,
  `BookingDate` date DEFAULT NULL,
  `TimeSlot` varchar(20) DEFAULT NULL,
  `StudentID` varchar(20) DEFAULT NULL,
  `DurationHours` float DEFAULT NULL,
  `Purpose` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `room_bookings_stg`
--

INSERT INTO `room_bookings_stg` (`BookingID`, `RoomNumber`, `BookingDate`, `TimeSlot`, `StudentID`, `DurationHours`, `Purpose`) VALUES
(5001, 'R101', '2024-03-15', '08:00-12:00', 'STU-2024-011', 2, 'Study'),
(5002, 'R101', '2024-08-02', '08:00-12:00', 'STU-2024-002', 5, 'Group Project'),
(5003, 'R101', '2024-03-17', '08:00-12:00', 'STU-2024-003', 2, 'Study'),
(5004, 'R-102', '2025-10-19', '08:00-12:00', 'STU-2024-011', 4, 'Meeting'),
(5005, 'R-103', '2024-03-19', '08:00-12:00', 'STU-2024-005', 8, 'Study'),
(5006, 'R-104', '2024-03-20', '13:00-17:00', 'STU-2024-006', 2, 'Group Project'),
(5007, 'R105', '2024-03-15', '08:00-10:00', 'STU-2024-007', 2, 'Study'),
(5008, 'R-106', '2024-03-22', '08:00-12:00', 'STU-2024-007', 3, 'Group study'),
(5009, 'R-107', '2024-03-23', '08:00-10:00', 'STU-2024-009', 2, 'Meeting'),
(50010, 'R108', '2024-03-24', '09:00-11:00', 'STU-2024-010', 2, 'Study'),
(5001, 'R101', '2024-03-15', '08:00-12:00', 'STU-2024-011', 2, 'Study'),
(5002, 'R101', '2024-08-02', '08:00-12:00', 'STU-2024-002', 5, 'Group Project'),
(5003, 'R101', '2024-03-17', '08:00-12:00', 'STU-2024-003', 2, 'Study'),
(5004, 'R-102', '2025-10-19', '08:00-12:00', 'STU-2024-011', 4, 'Meeting'),
(5005, 'R-103', '2024-03-19', '08:00-12:00', 'STU-2024-005', 8, 'Study'),
(5006, 'R-104', '2024-03-20', '13:00-17:00', 'STU-2024-006', 2, 'Group Project'),
(5007, 'R105', '2024-03-15', '08:00-10:00', 'STU-2024-007', 2, 'Study'),
(5008, 'R-106', '2024-03-22', '08:00-12:00', 'STU-2024-007', 3, 'Group study'),
(5009, 'R-107', '2024-03-23', '08:00-10:00', 'STU-2024-009', 2, 'Meeting'),
(50010, 'R108', '2024-03-24', '09:00-11:00', 'STU-2024-010', 2, 'Study');

-- --------------------------------------------------------

--
-- Table structure for table `stg_book_transactions`
--

CREATE TABLE `stg_book_transactions` (
  `TransactionID` int(11) DEFAULT NULL,
  `StudentID` varchar(20) DEFAULT NULL,
  `BookISBN` varchar(20) DEFAULT NULL,
  `CheckoutDate` varchar(50) DEFAULT NULL,
  `ReturnDate` varchar(50) DEFAULT NULL,
  `Department` varchar(50) DEFAULT NULL,
  `BookCategory` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `stg_book_transactions`
--

INSERT INTO `stg_book_transactions` (`TransactionID`, `StudentID`, `BookISBN`, `CheckoutDate`, `ReturnDate`, `Department`, `BookCategory`) VALUES
(0, 'StudentID', 'BookISBN', 'CheckoutDate', 'ReturnDate', 'Department', 'BookCategory'),
(1001, 'STU-2024-001', '97801', '15/01/2024', '04/01/2026', 'Computer science', 'TextBook'),
(1002, 'STU-2024-002', '975991', '15/02/2024', '05/01/2026', 'CS', 'Research'),
(1003, 'STU-2024-003', '1346991', '15/01/2025', '', 'Computer science', 'TextBook'),
(1004, 'STU-2024-004', '345991', '2025-09-10', '07/01/2026', 'Electronics', 'Fiction'),
(1005, 'STU-2024-005', '80134', '16-01-2023', '08/01/2026', 'Computer science', 'TextBook'),
(1006, 'STU-2024-006', '134685', 'Jan 16, 2024', '', 'CS', 'Research'),
(1007, 'STU-2024-007', '346851', 'Dec 12,2025', '10/01/2026', 'Computer science', 'TextBook'),
(1008, 'STU-2024-008', '3466771', 'Nov 04, 2024', '', 'Computer science', 'TextBook'),
(1009, 'STU-2024-009', '15991', '17/05/2025', '12/01/2026', 'Telecommunication', 'Reference'),
(10010, 'STU-2024-0010', '1341', '04-01-2026', '13/01/2026', 'Civil Engineering ', 'Fiction');

-- --------------------------------------------------------

--
-- Table structure for table `stg_digital_usage`
--

CREATE TABLE `stg_digital_usage` (
  `Date` varchar(50) DEFAULT NULL,
  `UserType` varchar(30) DEFAULT NULL,
  `ResourceType` varchar(30) DEFAULT NULL,
  `Faculty` varchar(50) DEFAULT NULL,
  `DownloadCount` int(11) DEFAULT NULL,
  `Duration_Minutes` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `stg_digital_usage`
--

INSERT INTO `stg_digital_usage` (`Date`, `UserType`, `ResourceType`, `Faculty`, `DownloadCount`, `Duration_Minutes`) VALUES
('Date', 'UserType', 'ResourceType', 'Faculty', 0, 0),
('01/15/2024', 'Student', 'E-book', 'English', 10, 30),
(' 2024-15-01', 'Grad Student', 'Journal', 'English', 15, 30),
(' 2024-15-02', 'Student', 'Journal', 'English', 6, 40),
('2024./15/02', 'Student', 'E-book', 'Engineering', 5, 30),
('Jan 14, 2025', 'Faculty', 'E-book', 'English', 10, 0),
(' 2024-15-05', 'Student', 'e-Book', 'Eng', 5, 30),
('Dec 23, 2025', 'faculty', 'E-book', 'Engineering', 10, 25),
(' 2024-15-07', 'Grad Student', 'e-Book', 'English', 4, 30),
(' 2024-15-08', 'Student', 'E-book', 'Eng', 2, 15),
(' 2024-15-09', 'Grad Student', 'Journal', 'Engineering', 10, 30);

-- --------------------------------------------------------

--
-- Table structure for table `stg_room_bookings`
--

CREATE TABLE `stg_room_bookings` (
  `BookingID` int(11) DEFAULT NULL,
  `RoomNumber` varchar(20) DEFAULT NULL,
  `BookingDate` varchar(50) DEFAULT NULL,
  `TimeSlot` varchar(50) DEFAULT NULL,
  `StudentID` varchar(20) DEFAULT NULL,
  `DurationHours` varchar(20) DEFAULT NULL,
  `Purpose` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `stg_room_bookings`
--

INSERT INTO `stg_room_bookings` (`BookingID`, `RoomNumber`, `BookingDate`, `TimeSlot`, `StudentID`, `DurationHours`, `Purpose`) VALUES
(0, 'RoomNumber', 'BookingDate', 'TimeSlot', 'StudentID', 'DurationHours', 'Purpose'),
(5001, 'R101', '15/03/2024', 'Morning', '', '2', 'Study'),
(5002, 'Room101', '02/08/2024', 'Morning', 'STU-2024-002', '5', 'Group Project'),
(5003, 'R-101', '17/03/2024', 'AM', 'STU-2024-003', '2', 'Study'),
(5004, 'R-102', 'Oct 19, 2025', 'Morning', '', '4', 'Meeting'),
(5005, 'R-103', '19/03/2024', 'Morning', 'STU-2024-005', '8', 'Study'),
(5006, 'R-104', '20/03/2024', 'PM', 'STU-2024-006', '2', 'Group Project'),
(5007, 'R105', '15-Mar-24', '8AM-10AM', 'STU-2024-007', '2', 'Study'),
(5008, 'R-106', '22/03/2024', 'Morning', 'STU-2024-007', '3', 'Group study'),
(5009, 'R-107', '23/03/2024', '8AM-10AM', 'STU-2024-009', '2', 'Meeting'),
(50010, 'Room108', '24/03/2024', '9AM-11AM', 'STU-2024-010', '2', 'Study');

-- --------------------------------------------------------

--
-- Structure for view `cs_library_usage`
--
DROP TABLE IF EXISTS `cs_library_usage`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `cs_library_usage`  AS SELECT `f`.`FactID` AS `FactID`, `f`.`DateKey` AS `DateKey`, `f`.`StudentKey` AS `StudentKey`, `f`.`ItemKey` AS `ItemKey`, `f`.`RoomKey` AS `RoomKey`, `f`.`DownloadCount` AS `DownloadCount`, `f`.`Duration_Minutes` AS `Duration_Minutes`, `f`.`BookingDurationHours` AS `BookingDurationHours` FROM (`fact_libraryusage` `f` join `dim_student` `s` on(`f`.`StudentKey` = `s`.`StudentKey`)) WHERE `s`.`Department` = 'Computer Science' ;

-- --------------------------------------------------------

--
-- Structure for view `dim_student_cs`
--
DROP TABLE IF EXISTS `dim_student_cs`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `dim_student_cs`  AS SELECT `dim_student`.`StudentKey` AS `StudentKey`, aes_decrypt(`dim_student`.`StudentID_enc`,'MySecretKey123') AS `StudentID_masked`, `dim_student`.`Department` AS `Department` FROM `dim_student` WHERE `dim_student`.`Department` = 'Computer Science' ;

-- --------------------------------------------------------

--
-- Structure for view `dim_student_masked`
--
DROP TABLE IF EXISTS `dim_student_masked`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `dim_student_masked`  AS SELECT `dim_student`.`StudentKey` AS `StudentKey`, aes_decrypt(`dim_student`.`StudentID_enc`,'MySecretKey123') AS `StudentID_masked`, `dim_student`.`Department` AS `Department` FROM `dim_student` ;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `dim_date`
--
ALTER TABLE `dim_date`
  ADD PRIMARY KEY (`DateKey`),
  ADD UNIQUE KEY `Date` (`Date`);

--
-- Indexes for table `dim_item`
--
ALTER TABLE `dim_item`
  ADD PRIMARY KEY (`ItemKey`),
  ADD UNIQUE KEY `ItemID` (`ItemID`,`ItemType`);

--
-- Indexes for table `dim_room`
--
ALTER TABLE `dim_room`
  ADD PRIMARY KEY (`RoomKey`),
  ADD UNIQUE KEY `RoomNumber` (`RoomNumber`);

--
-- Indexes for table `dim_student`
--
ALTER TABLE `dim_student`
  ADD PRIMARY KEY (`StudentKey`),
  ADD UNIQUE KEY `StudentID` (`StudentID`);

--
-- Indexes for table `fact_libraryusage`
--
ALTER TABLE `fact_libraryusage`
  ADD PRIMARY KEY (`FactID`),
  ADD KEY `fk_date` (`DateKey`),
  ADD KEY `fk_student` (`StudentKey`),
  ADD KEY `fk_item` (`ItemKey`),
  ADD KEY `fk_room` (`RoomKey`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `dim_date`
--
ALTER TABLE `dim_date`
  MODIFY `DateKey` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT for table `dim_item`
--
ALTER TABLE `dim_item`
  MODIFY `ItemKey` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `dim_room`
--
ALTER TABLE `dim_room`
  MODIFY `RoomKey` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `dim_student`
--
ALTER TABLE `dim_student`
  MODIFY `StudentKey` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `fact_libraryusage`
--
ALTER TABLE `fact_libraryusage`
  MODIFY `FactID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=458;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `fact_libraryusage`
--
ALTER TABLE `fact_libraryusage`
  ADD CONSTRAINT `fk_date` FOREIGN KEY (`DateKey`) REFERENCES `dim_date` (`DateKey`),
  ADD CONSTRAINT `fk_item` FOREIGN KEY (`ItemKey`) REFERENCES `dim_item` (`ItemKey`),
  ADD CONSTRAINT `fk_room` FOREIGN KEY (`RoomKey`) REFERENCES `dim_room` (`RoomKey`),
  ADD CONSTRAINT `fk_student` FOREIGN KEY (`StudentKey`) REFERENCES `dim_student` (`StudentKey`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
