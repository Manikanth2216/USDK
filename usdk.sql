-- phpMyAdmin SQL Dump
-- Sanitized schema and demo seed data for USDK

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `usdk`
--
CREATE DATABASE IF NOT EXISTS `usdk`;
USE `usdk`;

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `username` varchar(20) NOT NULL,
  `password` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO `admin` (`username`, `password`) VALUES
('admin', 'admin123');

-- --------------------------------------------------------

--
-- Table structure for table `banking_details`
--

CREATE TABLE `banking_details` (
  `cust_id` int(10) NOT NULL,
  `name` varchar(70) NOT NULL,
  `cvv` varchar(10) NOT NULL,
  `account_number` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO `banking_details` (`cust_id`, `name`, `cvv`, `account_number`) VALUES
(6, 'customer1', '123', '111122223333'),
(7, 'customer2', '456', '444455556666');

-- --------------------------------------------------------

--
-- Table structure for table `customer_reg`
--

CREATE TABLE `customer_reg` (
  `cust_id` int(11) NOT NULL,
  `name` varchar(70) NOT NULL,
  `password` varchar(40) NOT NULL,
  `email` varchar(70) NOT NULL,
  `phone_no` varchar(10) NOT NULL,
  `gender` varchar(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO `customer_reg` (`cust_id`, `name`, `password`, `email`, `phone_no`, `gender`) VALUES
(6, 'customer1', 'password1', 'customer1@example.com', '0000000001', 'female'),
(7, 'customer2', 'password2', 'customer2@example.com', '0000000002', 'male');

-- --------------------------------------------------------

--
-- Table structure for table `feedback`
--

CREATE TABLE `feedback` (
  `feedback_id` int(10) NOT NULL,
  `cust_id` int(10) NOT NULL,
  `food_id` int(10) NOT NULL,
  `food_name` varchar(70) NOT NULL,
  `rating` int(20) NOT NULL,
  `comment` varchar(500) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO `feedback` (`feedback_id`, `cust_id`, `food_id`, `food_name`, `rating`, `comment`) VALUES
(24, 7, 1, 'icecream', 4, 'love it'),
(26, 7, 2, 'groundnuts', 5, 'good quality'),
(27, 7, 4, 'oreo biscuit', 5, 'good'),
(29, 6, 1, 'icecream', 5, 'good');

-- --------------------------------------------------------

--
-- Table structure for table `menu`
--

CREATE TABLE `menu` (
  `food_id` varchar(10) NOT NULL,
  `food_name` varchar(70) NOT NULL,
  `food_price` float NOT NULL,
  `expire` varchar(20) NOT NULL,
  `quantity` float NOT NULL,
  `name` varchar(70) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO `menu` (`food_id`, `food_name`, `food_price`, `expire`, `quantity`, `name`) VALUES
('1', 'icecream', 20, '22-09-2023', 32, 'icecream_cQz39UX.jpeg'),
('2', 'groundnuts', 160, '22-09-2023', 32, 'groundnuts.jpeg'),
('3', 'Freedom Oil 1L', 120, '22-09-2023', 32, 'freedomoil1l.jpeg'),
('4', 'oreo biscuit', 10, '22-09-2023', 3, 'oreo.jpg'),
('9', 'Bingo_10', 10, '22-09-2023', 51, 'bingo_rN01FjR.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `order_details`
--

CREATE TABLE `order_details` (
  `orderdetails_id` int(10) NOT NULL,
  `order_id` int(10) NOT NULL,
  `cust_id` int(10) NOT NULL,
  `food_id` int(10) NOT NULL,
  `food_name` varchar(70) NOT NULL,
  `quantity` float NOT NULL,
  `total_price` float NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO `order_details` (`orderdetails_id`, `order_id`, `cust_id`, `food_id`, `food_name`, `quantity`, `total_price`) VALUES
(62, 51, 7, 1, 'icecream', 2, 40),
(63, 51, 7, 2, 'groundnuts', 2, 320),
(64, 51, 7, 3, 'Freedom Oil 1L', 3, 360),
(164, 127, 6, 1, 'icecream', 3, 60);

-- --------------------------------------------------------

--
-- Table structure for table `order_list`
--

CREATE TABLE `order_list` (
  `order_id` int(10) NOT NULL,
  `cust_id` int(10) NOT NULL,
  `total_price` float NOT NULL,
  `order_date` date NOT NULL,
  `payment_status` int(10) NOT NULL,
  `order_status` varchar(20) NOT NULL DEFAULT 'waiting',
  `estimated_time` time NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO `order_list` (`order_id`, `cust_id`, `total_price`, `order_date`, `payment_status`, `order_status`, `estimated_time`) VALUES
(51, 7, 720, '2023-06-03', 1, 'delivered ', '00:00:00'),
(127, 6, 60, '2023-12-18', 1, 'packing', '00:00:00');

--
-- Indexes for dumped tables
--

ALTER TABLE `admin`
  ADD PRIMARY KEY (`username`);

ALTER TABLE `customer_reg`
  ADD PRIMARY KEY (`cust_id`);

ALTER TABLE `feedback`
  ADD PRIMARY KEY (`feedback_id`);

ALTER TABLE `menu`
  ADD PRIMARY KEY (`food_id`);

ALTER TABLE `order_details`
  ADD PRIMARY KEY (`orderdetails_id`);

ALTER TABLE `order_list`
  ADD PRIMARY KEY (`order_id`);

--
-- AUTO_INCREMENT for dumped tables
--

ALTER TABLE `customer_reg`
  MODIFY `cust_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=59;

ALTER TABLE `feedback`
  MODIFY `feedback_id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=38;

ALTER TABLE `order_details`
  MODIFY `orderdetails_id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=170;

ALTER TABLE `order_list`
  MODIFY `order_id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=131;

COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
