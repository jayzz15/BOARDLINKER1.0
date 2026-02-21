-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Feb 21, 2026 at 11:36 AM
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
-- Database: `boardlinker2.0db`
--

-- --------------------------------------------------------

--
-- Table structure for table `comments`
--

CREATE TABLE `comments` (
  `comment_id` int(11) NOT NULL,
  `post_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `comment` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `messages`
--

CREATE TABLE `messages` (
  `msg_id` int(11) NOT NULL,
  `incoming_msg_id` int(11) DEFAULT NULL,
  `outgoing_msg_id` int(11) DEFAULT NULL,
  `msg` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `messages`
--

INSERT INTO `messages` (`msg_id`, `incoming_msg_id`, `outgoing_msg_id`, `msg`, `created_at`) VALUES
(1, 3, 1, 'heyyy', '2026-02-19 16:00:09'),
(2, 1, 1, 'yoo', '2026-02-19 16:03:37'),
(3, 3, 1, 'yooookaty', '2026-02-19 16:38:34'),
(4, 1, 3, 'pakyu', '2026-02-19 16:39:03'),
(5, 1, 3, 'sheshhhhh', '2026-02-19 16:40:00'),
(6, 1, 3, 'mwahwa', '2026-02-19 16:40:38'),
(7, 3, 1, 'huhhh?', '2026-02-19 16:49:54'),
(8, 3, 1, 'asfafaafa', '2026-02-19 16:51:40'),
(9, 5, 1, 'bayot ka', '2026-02-19 17:10:21'),
(10, 1, 5, 'ullll', '2026-02-19 17:11:24'),
(11, 5, 1, 'wewsss', '2026-02-19 17:13:56'),
(12, 1, 5, 'e7yyy gumana', '2026-02-19 17:14:23'),
(13, 5, 6, 'bading', '2026-02-20 04:39:11'),
(14, 6, 5, 'ikaw bading', '2026-02-20 04:39:27'),
(15, 6, 5, 'pakyu', '2026-02-20 04:39:35'),
(16, 5, 6, 'eyyy panis yarn', '2026-02-20 04:39:42'),
(17, 1, 6, 'mwah', '2026-02-20 05:13:59'),
(18, 5, 6, 'mwah', '2026-02-20 05:14:25'),
(19, 5, 6, 'labyou', '2026-02-20 05:14:32'),
(20, 6, 5, 'labyoutoo', '2026-02-20 05:14:43'),
(21, 6, 5, 'hett', '2026-02-21 09:23:21'),
(22, 5, 6, 'imissyou', '2026-02-21 09:24:09');

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `notification_id` int(11) NOT NULL,
  `UserID` int(11) NOT NULL,
  `message` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `is_read` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `notifications`
--

INSERT INTO `notifications` (`notification_id`, `UserID`, `message`, `created_at`, `is_read`) VALUES
(2, 1, 'Your boarding house post \"borders\" has been successfully postted!', '2026-02-19 15:55:07', 0),
(4, 1, 'user123  sent you a new message! <a href=\'tach.php?user_id=1\' class=\'text-violet-600 underline\'>View Message</a>', '2026-02-19 16:03:37', 0),
(6, 1, 'renter@gmail.com  sent you a new message! <a href=\'tach.php?user_id=3\' class=\'text-violet-600 underline\'>View Message</a>', '2026-02-19 16:39:03', 0),
(7, 1, 'renter@gmail.com  sent you a new message! <a href=\'tach.php?user_id=3\' class=\'text-violet-600 underline\'>View Message</a>', '2026-02-19 16:40:00', 0),
(8, 1, 'renter@gmail.com  sent you a new message! <a href=\'tach.php?user_id=3\' class=\'text-violet-600 underline\'>View Message</a>', '2026-02-19 16:40:38', 0),
(9, 3, 'user123  sent you a new message! <a href=\'tach.php?user_id=1\' class=\'text-violet-600 underline\'>View Message</a>', '2026-02-19 16:49:54', 0),
(10, 3, 'user123  sent you a new message! <a href=\'tach.php?user_id=1\' class=\'text-violet-600 underline\'>View Message</a>', '2026-02-19 16:51:40', 0),
(11, 5, 'Your boarding house post \"basta balay\" has been successfully postted!', '2026-02-19 17:07:55', 0),
(12, 5, 'user123  sent you a new message! <a href=\'tach.php?user_id=1\' class=\'text-violet-600 underline\'>View Message</a>', '2026-02-19 17:10:21', 0),
(13, 1, 'propertyown  sent you a new message! <a href=\'tach.php?user_id=5\' class=\'text-violet-600 underline\'>View Message</a>', '2026-02-19 17:11:24', 0),
(14, 5, 'user123  sent you a new message! <a href=\'tach.php?user_id=1\' class=\'text-violet-600 underline\'>View Message</a>', '2026-02-19 17:13:56', 0),
(15, 1, 'propertyown  sent you a new message! <a href=\'tach.php?user_id=5\' class=\'text-violet-600 underline\'>View Message</a>', '2026-02-19 17:14:23', 0),
(16, 5, 'renter  sent you a new message! <a href=\'tach.php?user_id=6\' class=\'text-violet-600 underline\'>View Message</a>', '2026-02-20 04:39:11', 0),
(17, 6, 'propertyown  sent you a new message! <a href=\'tach.php?user_id=5\' class=\'text-violet-600 underline\'>View Message</a>', '2026-02-20 04:39:27', 0),
(18, 6, 'propertyown  sent you a new message! <a href=\'tach.php?user_id=5\' class=\'text-violet-600 underline\'>View Message</a>', '2026-02-20 04:39:35', 0),
(19, 5, 'renter  sent you a new message! <a href=\'tach.php?user_id=6\' class=\'text-violet-600 underline\'>View Message</a>', '2026-02-20 04:39:42', 0),
(20, 1, 'renter  sent you a new message! <a href=\'tach.php?user_id=6\' class=\'text-violet-600 underline\'>View Message</a>', '2026-02-20 05:13:59', 0),
(21, 5, 'renter  sent you a new message! <a href=\'tach.php?user_id=6\' class=\'text-violet-600 underline\'>View Message</a>', '2026-02-20 05:14:25', 0),
(22, 5, 'renter  sent you a new message! <a href=\'tach.php?user_id=6\' class=\'text-violet-600 underline\'>View Message</a>', '2026-02-20 05:14:32', 0),
(23, 6, 'propertyown  sent you a new message! <a href=\'tach.php?user_id=5\' class=\'text-violet-600 underline\'>View Message</a>', '2026-02-20 05:14:43', 0),
(24, 5, 'Your boarding house post \"BAORDING HOUSE\" has been successfully postted!', '2026-02-21 08:58:34', 0),
(25, 6, 'propertyown  sent you a new message! <a href=\'tach.php?user_id=5\' class=\'text-violet-600 underline\'>View Message</a>', '2026-02-21 09:23:21', 0),
(26, 5, 'renter  sent you a new message! <a href=\'tach.php?user_id=6\' class=\'text-violet-600 underline\'>View Message</a>', '2026-02-21 09:24:09', 0);

-- --------------------------------------------------------

--
-- Table structure for table `postimage`
--

CREATE TABLE `postimage` (
  `image_id` int(11) NOT NULL,
  `post_id` int(11) NOT NULL,
  `image_path` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `postimage`
--

INSERT INTO `postimage` (`image_id`, `post_id`, `image_path`) VALUES
(3, 4, 'uploads/1771664314_33.jpg'),
(4, 4, 'uploads/1771664314_44.jpg'),
(5, 4, 'uploads/1771664314_55.jpg'),
(6, 4, 'uploads/1771664314_66.jpg'),
(7, 4, 'uploads/1771664314_77.jpg'),
(8, 4, 'uploads/1771664314_88.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `posttable`
--

CREATE TABLE `posttable` (
  `post_id` int(11) NOT NULL,
  `UserID` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `rules` text DEFAULT NULL,
  `amenities` text DEFAULT NULL,
  `roomLocation` varchar(255) DEFAULT NULL,
  `availability` varchar(50) DEFAULT NULL,
  `price` decimal(10,2) DEFAULT NULL,
  `Near_landmark` varchar(255) DEFAULT NULL,
  `Gender_preference` varchar(50) DEFAULT NULL,
  `Bathroom_type` varchar(50) DEFAULT NULL,
  `contact` varchar(50) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `Max_occupants` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `posttable`
--

INSERT INTO `posttable` (`post_id`, `UserID`, `title`, `description`, `rules`, `amenities`, `roomLocation`, `availability`, `price`, `Near_landmark`, `Gender_preference`, `Bathroom_type`, `contact`, `created_at`, `Max_occupants`) VALUES
(4, 5, 'BAORDING HOUSE', 'new boarding house', 'no smoking', 'Wi-Fi, Electricity Included, Water &amp; Drinking Water Included, Shared Kitchen, Laundry Area, Bed Frame Included, Study Table, Secure Gate', 'Calbayog City', 'Available', 2000.00, 'nwssu', 'Any', 'Shared', '09286386323', '2026-02-21 08:58:34', 10);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `UserID` int(11) NOT NULL,
  `unique_id` bigint(20) NOT NULL,
  `fname` varchar(100) NOT NULL,
  `lname` varchar(100) NOT NULL,
  `username` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `property_type` enum('renter','PropertyOwner') DEFAULT NULL,
  `photo_path` varchar(255) DEFAULT NULL,
  `status` varchar(50) DEFAULT 'Active now',
  `usertype` enum('user','ADMIN') DEFAULT 'user',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `reset_token_hash` varchar(64) DEFAULT NULL,
  `reset_token_expires` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`UserID`, `unique_id`, `fname`, `lname`, `username`, `email`, `password`, `property_type`, `photo_path`, `status`, `usertype`, `created_at`, `reset_token_hash`, `reset_token_expires`) VALUES
(1, 1163766593, 'jay', 'comendador', 'user123', 'jcomendador120@gmail.com', '$2y$10$vvvImyQpbRvjPIXtcaAcf.ShIu4uPiRj.v7Zc09Fu8S/TarzQqN9C', 'renter', 'profile/1771508668_cutegirl.jpg', 'Active now', 'ADMIN', '2026-02-19 13:44:28', 'd251d8899cc14589183402a35c6fd56c8ddca4e10040ff4a70a079a70efd4961', '2026-02-20 01:37:26'),
(3, 552647498, 'renter', 'to', 'renter@gmail.com', 'jayzz@gmail.com', '$2y$10$tE4SfP6py813udiREJBUK.vyJEzPfJq9N7ji7K3choH6BR4PJr3/i', 'PropertyOwner', 'profile/1771516322_cutegirl.jpg', 'Active now', 'user', '2026-02-19 15:52:02', NULL, NULL),
(5, 1686874158, 'property', 'ownwe', 'propertyown', 'shesh@gmail.com', '$2y$10$gfoP0Sr5eN8ByC2zVyVFZejVBAtt0cUcOJRlXhCtWd.zKRmpr/sCe', 'PropertyOwner', 'profile/1771520766_IMG_20250328_161359.jpg', 'Active now', 'user', '2026-02-19 17:06:06', NULL, NULL),
(6, 1067526993, 'renter', 'rents', 'renter', 'renter@gmail.com', '$2y$10$zlX9QWq4FysDBwlR.4s7weR.dllkrCEJnmmjp53vvJM4Bt1iFdd8i', 'renter', 'profile/1771562323_cutegirl.jpg', 'Active now', 'user', '2026-02-20 04:38:43', NULL, NULL),
(10, 0, 'fasfsfaf', 'asfafasas', 'asfasfasfasf', 'afasf@gmail.com', '$2y$10$ISToIsZ0yVwsfEeESVeemOs83FuQtbNuJ6Xtv8slGgyb70l2.rKE.', '', NULL, 'Active now', 'user', '2026-02-20 05:24:41', NULL, NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `comments`
--
ALTER TABLE `comments`
  ADD PRIMARY KEY (`comment_id`),
  ADD KEY `idx_post_id` (`post_id`),
  ADD KEY `idx_user_id` (`user_id`);

--
-- Indexes for table `messages`
--
ALTER TABLE `messages`
  ADD PRIMARY KEY (`msg_id`),
  ADD KEY `incoming_msg_id` (`incoming_msg_id`),
  ADD KEY `outgoing_msg_id` (`outgoing_msg_id`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`notification_id`),
  ADD KEY `UserID` (`UserID`);

--
-- Indexes for table `postimage`
--
ALTER TABLE `postimage`
  ADD PRIMARY KEY (`image_id`),
  ADD KEY `idx_post_id` (`post_id`);

--
-- Indexes for table `posttable`
--
ALTER TABLE `posttable`
  ADD PRIMARY KEY (`post_id`),
  ADD KEY `idx_userid` (`UserID`),
  ADD KEY `idx_post_id` (`post_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`UserID`),
  ADD UNIQUE KEY `unique_id` (`unique_id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `idx_userid` (`UserID`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `comments`
--
ALTER TABLE `comments`
  MODIFY `comment_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `messages`
--
ALTER TABLE `messages`
  MODIFY `msg_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `notification_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT for table `postimage`
--
ALTER TABLE `postimage`
  MODIFY `image_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `posttable`
--
ALTER TABLE `posttable`
  MODIFY `post_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `UserID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `comments`
--
ALTER TABLE `comments`
  ADD CONSTRAINT `comments_ibfk_1` FOREIGN KEY (`post_id`) REFERENCES `posttable` (`post_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `comments_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`UserID`) ON DELETE CASCADE;

--
-- Constraints for table `messages`
--
ALTER TABLE `messages`
  ADD CONSTRAINT `messages_ibfk_1` FOREIGN KEY (`incoming_msg_id`) REFERENCES `users` (`UserID`) ON DELETE CASCADE,
  ADD CONSTRAINT `messages_ibfk_2` FOREIGN KEY (`outgoing_msg_id`) REFERENCES `users` (`UserID`) ON DELETE CASCADE;

--
-- Constraints for table `notifications`
--
ALTER TABLE `notifications`
  ADD CONSTRAINT `notifications_ibfk_1` FOREIGN KEY (`UserID`) REFERENCES `users` (`UserID`) ON DELETE CASCADE;

--
-- Constraints for table `postimage`
--
ALTER TABLE `postimage`
  ADD CONSTRAINT `postimage_ibfk_1` FOREIGN KEY (`post_id`) REFERENCES `posttable` (`post_id`) ON DELETE CASCADE;

--
-- Constraints for table `posttable`
--
ALTER TABLE `posttable`
  ADD CONSTRAINT `fk_post_user` FOREIGN KEY (`UserID`) REFERENCES `users` (`UserID`),
  ADD CONSTRAINT `posttable_ibfk_1` FOREIGN KEY (`UserID`) REFERENCES `users` (`UserID`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
