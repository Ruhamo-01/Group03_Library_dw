-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jan 27, 2026 at 03:14 PM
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
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
