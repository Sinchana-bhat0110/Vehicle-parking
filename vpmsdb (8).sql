-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: May 31, 2025 at 05:47 AM
-- Server version: 9.1.0
-- PHP Version: 8.3.14

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `vpmsdb`
--

-- --------------------------------------------------------

--
-- Table structure for table `tbladmin`
--

DROP TABLE IF EXISTS `tbladmin`;
CREATE TABLE IF NOT EXISTS `tbladmin` (
  `ID` int NOT NULL AUTO_INCREMENT,
  `AdminName` varchar(120) DEFAULT NULL,
  `UserName` varchar(120) DEFAULT NULL,
  `MobileNumber` bigint DEFAULT NULL,
  `Email` varchar(200) DEFAULT NULL,
  `Password` varchar(120) DEFAULT NULL,
  `AdminRegdate` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbladmin`
--

INSERT INTO `tbladmin` (`ID`, `AdminName`, `UserName`, `MobileNumber`, `Email`, `Password`, `AdminRegdate`) VALUES
(3, 'Sinchana Bhat', 'admin', 7795228558, 'test@gmail.com', '16cd53b2e11b67e68f9286e8dccf1663', '2025-05-11 18:20:06');

-- --------------------------------------------------------

--
-- Table structure for table `tblcategory`
--

DROP TABLE IF EXISTS `tblcategory`;
CREATE TABLE IF NOT EXISTS `tblcategory` (
  `ID` int NOT NULL AUTO_INCREMENT,
  `VehicleCat` varchar(120) DEFAULT NULL,
  `CreationDate` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`ID`),
  KEY `VehicleCat` (`VehicleCat`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tblcategory`
--

INSERT INTO `tblcategory` (`ID`, `VehicleCat`, `CreationDate`) VALUES
(1, 'Four Wheeler Vehicle', '2024-05-03 11:06:50'),
(2, 'Two Wheeler Vehicle', '2024-05-03 11:06:50'),
(4, 'Bicycles', '2024-05-03 11:06:50'),
(6, 'Electric Vehicle', '2024-08-16 06:41:40');

-- --------------------------------------------------------

--
-- Table structure for table `tblregusers`
--

DROP TABLE IF EXISTS `tblregusers`;
CREATE TABLE IF NOT EXISTS `tblregusers` (
  `ID` int NOT NULL AUTO_INCREMENT,
  `FirstName` varchar(250) DEFAULT NULL,
  `LastName` varchar(250) DEFAULT NULL,
  `MobileNumber` bigint DEFAULT NULL,
  `Email` varchar(250) DEFAULT NULL,
  `Password` varchar(250) DEFAULT NULL,
  `RegDate` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`ID`),
  KEY `MobileNumber` (`MobileNumber`)
) ENGINE=InnoDB AUTO_INCREMENT=36 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tblregusers`
--

INSERT INTO `tblregusers` (`ID`, `FirstName`, `LastName`, `MobileNumber`, `Email`, `Password`, `RegDate`) VALUES
(30, 'Sinchana', 'Bhat', 9611534765, 'nssinchana2@gmail.com', '16cd53b2e11b67e68f9286e8dccf1663', '2025-05-15 16:29:31'),
(31, 'Sahana', 'Bhat', 9449117300, 'nssahana@gmail.com', '269ac6e0ca041f056c197892ef56151c', '2025-05-15 16:30:16'),
(32, 'Varshini', 'Hegde', 8088196965, 'varshinihegde@gmail.com', '4d72bde124c7436cf837c85c0de55425', '2025-05-15 16:31:15'),
(33, 'Shreya', 'Bhat', 9483220413, 'shreyabhat@gmail.com', '131f3c43b33e8ee2ea8dcf1eb5454aa9', '2025-05-15 16:32:10'),
(34, 'Jnanesh', 'Bhat', 9036605863, 'jnaneshbhat@gmail.com', '4162be048822bf1da2d277526de8a4da', '2025-05-15 16:33:02'),
(35, 'Subray', 'Bhat', 9480718925, 'subraybhat@gmail.com', '7e5555a9e3df2260699bfc51e0ffad13', '2025-05-17 09:58:01');

-- --------------------------------------------------------

--
-- Table structure for table `tblvehicle`
--

DROP TABLE IF EXISTS `tblvehicle`;
CREATE TABLE IF NOT EXISTS `tblvehicle` (
  `ID` int NOT NULL AUTO_INCREMENT,
  `ParkingNumber` varchar(120) DEFAULT NULL,
  `VehicleCategory` varchar(120) NOT NULL,
  `VehicleCompanyname` varchar(120) DEFAULT NULL,
  `RegistrationNumber` varchar(120) DEFAULT NULL,
  `OwnerName` varchar(120) DEFAULT NULL,
  `OwnerContactNumber` bigint DEFAULT NULL,
  `InTime` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `OutTime` timestamp NULL DEFAULT NULL,
  `ParkingCharge` varchar(120) NOT NULL,
  `Remark` mediumtext NOT NULL,
  `Status` varchar(5) NOT NULL,
  `OutTime1` timestamp NOT NULL,
  `vehicle_no` varchar(10) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB AUTO_INCREMENT=55 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tblvehicle`
--

INSERT INTO `tblvehicle` (`ID`, `ParkingNumber`, `VehicleCategory`, `VehicleCompanyname`, `RegistrationNumber`, `OwnerName`, `OwnerContactNumber`, `InTime`, `OutTime`, `ParkingCharge`, `Remark`, `Status`, `OutTime1`, `vehicle_no`) VALUES
(48, '564867158', 'Two Wheeler Vehicle', 'honda', 'R20', 'Krutika Hgede', 6360636063, '2025-05-14 09:59:38', NULL, '7.00', 'NA', 'Out', '2025-05-14 10:07:31', 'KA31N9075'),
(49, '451269673', 'Two Wheeler Vehicle', 'honda', 'R01', 'jnanesh bhat', 9036605863, '2025-05-15 16:34:34', NULL, '59.00', 'NA', 'Out', '2025-05-15 17:34:00', 'KA31N1353'),
(50, '587490685', 'Four Wheeler Vehicle', 'WagonR', 'R02', 'Varshini Hegde', 8088196965, '2025-05-15 16:35:21', NULL, '', '', '', '0000-00-00 00:00:00', 'KA31N1234'),
(51, '479535949', 'Two Wheeler Vehicle', 'TVS', 'R03', 'sinchana bhat', 9611534765, '2025-05-15 16:37:53', NULL, '68.00', 'NA', 'Out', '2025-05-15 17:45:54', 'KA31M5854'),
(52, '652392558', 'Four Wheeler Vehicle', 'Celerio', 'R04', 'Shreya Bhat', 9483220412, '2025-05-15 16:40:47', NULL, '', '', '', '0000-00-00 00:00:00', 'KA31N5544'),
(53, '637892541', 'Two Wheeler Vehicle', 'Hero', 'R05', 'Sahanabhat', 9449117300, '2025-05-15 16:41:57', NULL, '', '', '', '0000-00-00 00:00:00', 'KA47G6789'),
(54, '316627505', 'Four Wheeler Vehicle', 'Celerio', 'R9', 'Subray Bhat', 9480718925, '2025-05-17 09:59:51', NULL, '20.00', 'Hello', 'Out', '2025-05-17 10:20:48', 'KA31N9076');
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
