-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jan 29, 2026 at 04:55 PM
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
(2, 2, 1, 2, NULL, 0, 0, 0),
(9, 2, 1, 2, NULL, 0, 0, 0),
(16, 2, 2, 2, NULL, 0, 0, 0),
(23, 2, 2, 2, NULL, 0, 0, 0),
(30, 2, 3, 2, NULL, 0, 0, 0),
(37, 2, 3, 2, NULL, 0, 0, 0),
(46, 2, 5, 2, NULL, 0, 0, 0);

--
-- Indexes for dumped tables
--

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
