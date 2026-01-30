-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jan 28, 2026 at 12:32 PM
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

INSERT INTO `room_bookings_stg` VALUES(5001, 'R101', '2024-03-15', '08:00-12:00', 'STU-2024-011', 2, 'Study');
INSERT INTO `room_bookings_stg` VALUES(5002, 'R101', '2024-08-02', '08:00-12:00', 'STU-2024-002', 5, 'Group Project');
INSERT INTO `room_bookings_stg` VALUES(5003, 'R101', '2024-03-17', '08:00-12:00', 'STU-2024-003', 2, 'Study');
INSERT INTO `room_bookings_stg` VALUES(5004, 'R-102', '2025-10-19', '08:00-12:00', 'STU-2024-011', 4, 'Meeting');
INSERT INTO `room_bookings_stg` VALUES(5005, 'R-103', '2024-03-19', '08:00-12:00', 'STU-2024-005', 8, 'Study');
INSERT INTO `room_bookings_stg` VALUES(5006, 'R-104', '2024-03-20', '13:00-17:00', 'STU-2024-006', 2, 'Group Project');
INSERT INTO `room_bookings_stg` VALUES(5007, 'R105', '2024-03-15', '08:00-10:00', 'STU-2024-007', 2, 'Study');
INSERT INTO `room_bookings_stg` VALUES(5008, 'R-106', '2024-03-22', '08:00-12:00', 'STU-2024-007', 3, 'Group study');
INSERT INTO `room_bookings_stg` VALUES(5009, 'R-107', '2024-03-23', '08:00-10:00', 'STU-2024-009', 2, 'Meeting');
INSERT INTO `room_bookings_stg` VALUES(50010, 'R108', '2024-03-24', '09:00-11:00', 'STU-2024-010', 2, 'Study');
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
