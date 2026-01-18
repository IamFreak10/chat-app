-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jan 18, 2026 at 04:07 AM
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
-- Database: `chat_app`
--

-- --------------------------------------------------------

--
-- Table structure for table `messages`
--

CREATE TABLE `messages` (
  `id` int(11) NOT NULL,
  `sender_id` int(11) NOT NULL,
  `receiver_id` int(11) NOT NULL,
  `message` text DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `messages`
--

INSERT INTO `messages` (`id`, `sender_id`, `receiver_id`, `message`, `image`, `created_at`) VALUES
(5, 1, 2, 'হহহধদ', '1768107175_cse-logo.webp', '2026-01-11 04:52:55'),
(6, 2, 1, 'gdggdgd', '', '2026-01-11 04:54:33'),
(7, 3, 2, '', '', '2026-01-11 05:11:07'),
(8, 3, 2, 'হেলো', '', '2026-01-11 05:11:31'),
(9, 2, 3, 'hello', '', '2026-01-11 05:12:03'),
(10, 3, 4, 'নিউক মারলাম', '', '2026-01-11 05:25:05'),
(11, 4, 3, 'Blayeeet', '', '2026-01-11 05:25:27'),
(12, 4, 3, 'we hav 100v', '', '2026-01-11 05:30:10'),
(13, 3, 4, 'we 200', '', '2026-01-11 05:30:34'),
(14, 4, 3, 'hello sir', '', '2026-01-11 06:27:37'),
(15, 3, 4, 'hello', '', '2026-01-11 06:27:49'),
(16, 4, 3, 'Hello  Mr.Putin', '', '2026-01-11 07:44:39'),
(17, 4, 3, 'Hello Sir i am putin from russia', '', '2026-01-11 07:45:01'),
(18, 3, 4, 'Hello I am trump from Downstair', '', '2026-01-11 07:45:25'),
(19, 4, 1, 'hello 12', '', '2026-01-11 07:48:33'),
(20, 4, 1, 'hhh', '', '2026-01-11 07:49:01'),
(21, 3, 4, 'd', '', '2026-01-11 07:49:29'),
(22, 4, 3, 'hola', '', '2026-01-11 07:49:55'),
(23, 4, 3, '3333', '', '2026-01-11 07:50:58'),
(24, 3, 4, '4444', '', '2026-01-11 07:51:07');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `profile_image` varchar(255) DEFAULT 'default.png'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `email`, `password`, `profile_image`) VALUES
(1, 'meaw1', 'mahfujabdulla91@gmail.com', '$2y$10$N3xfQS.tWj7Tq2wvlHoCxOUvWs8NcFNgUEx9UiNkn4ssZm79GGG4K', '1768106379_main-logo-rounded.png'),
(2, 'meaw2', 'nmhs101651.1963@gmail.com', '$2y$10$UBZLMNu9BsXMK8hcAtX75OAQu9nWEnP6LqM2vLkAO2ddkSu3rXKPO', '1768106629_Screenshot 2025-08-06 221003.png'),
(3, 'দোলান্ড ট্রাম্প', 'ak47@gmail.com', '$2y$10$RONPAxfyIn2V34syxGXQ0umQLg7.mh3epJGskL9IIw5Z7t/RXexoe', '1768108255_Screenshot 2026-01-11 110948.png'),
(4, ' ফুতিন ভাই', 'hogakumir@gmail.com', '$2y$10$Gz/KrZBCChD9c0MyPdnejO/LfnLz88zDVUZ6n66WHaUc4Oxw0Km0u', '1768108550_Screenshot 2026-01-11 111440.png');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `messages`
--
ALTER TABLE `messages`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sender_id` (`sender_id`),
  ADD KEY `receiver_id` (`receiver_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `messages`
--
ALTER TABLE `messages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `messages`
--
ALTER TABLE `messages`
  ADD CONSTRAINT `messages_ibfk_1` FOREIGN KEY (`sender_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `messages_ibfk_2` FOREIGN KEY (`receiver_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
