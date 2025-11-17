-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 18, 2025 at 12:06 AM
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
-- Database: `demo_app`
--

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(10) UNSIGNED NOT NULL,
  `username` varchar(191) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `ip` varchar(45) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `password_hash`, `created_at`, `ip`) VALUES
(4, 'usuario', 'senha123', '2025-11-15 20:32:59', '::1'),
(5, 'jorge', '123', '2025-11-15 20:33:32', '::1'),
(6, 'asd', '123', '2025-11-15 20:33:41', '::1'),
(7, 'Leticia', '1234', '2025-11-15 20:34:02', '::1'),
(8, 'Fernanda', 'a', '2025-11-15 20:34:23', '::1'),
(9, 'Gabriel', '123', '2025-11-15 20:34:56', '::1'),
(10, 'Leo', '123', '2025-11-15 20:35:03', '::1'),
(11, 'Leo2', '123', '2025-11-15 20:35:39', '::1'),
(12, 'Leo23', '123', '2025-11-15 20:35:57', '::1'),
(13, 'asd2', 'asd', '2025-11-15 20:36:08', '::1'),
(14, 'fsdfs', '15435', '2025-11-15 20:36:58', '::1'),
(15, 'gfdgdfdsgfsdgs', '534534', '2025-11-15 20:38:20', '::1'),
(16, 'fdhgdhfgdlfjh', '534534', '2025-11-15 20:43:32', '::1'),
(17, 'fdhgdhfgdlfjh2', '534534', '2025-11-15 20:44:24', '::1'),
(18, '877878', '123', '2025-11-15 20:45:36', '::1'),
(20, '8778787', '123', '2025-11-15 20:46:10', '::1'),
(21, 'leo5656456744', '23', '2025-11-15 20:46:21', '::1'),
(22, 'fdgdfgdflçgjdljgldçfgjdl', '53454534', '2025-11-17 22:48:02', '::1'),
(23, 'gpoeiterpijlsdflçsdflçsjflj', '46756757', '2025-11-17 22:48:22', '::1'),
(24, 'gjepitip´trerp´tierp´ti3409482304', 'hfghfg', '2025-11-17 22:49:14', '::1');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
