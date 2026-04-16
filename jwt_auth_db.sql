-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Apr 16, 2026 at 01:00 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `jwt_auth_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `token_blacklist`
--

CREATE TABLE `token_blacklist` (
  `id` int(11) NOT NULL,
  `token` varchar(512) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `token_blacklist`
--

INSERT INTO `token_blacklist` (`id`, `token`, `created_at`) VALUES
(1, 'eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJsb2NhbGhvc3QiLCJhdWQiOiJsb2NhbGhvc3QiLCJpYXQiOjE3NzYzMTc1NzMsImV4cCI6MTc3NjMyMTE3MywiZGF0YSI6eyJpZCI6MSwiZW1haWwiOiJqb2huQGV4YW1wbGUuY29tIn19.cbV5n-7iwIL4yWSGIyB8Cq1MrTF_Ib-vrhpFQxxRD6A', '2026-04-16 05:41:52'),
(2, 'eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJsb2NhbGhvc3QiLCJhdWQiOiJsb2NhbGhvc3QiLCJpYXQiOjE3NzYzMTc1NzMsImV4cCI6MTc3NjMyMTE3MywiZGF0YSI6eyJpZCI6MSwiZW1haWwiOiJqb2huQGV4YW1wbGUuY29tIn19.cbV5n-7iwIL4yWSGIyB8Cq1MrTF_Ib-vrhpFQxxRD6A', '2026-04-16 05:42:11'),
(3, 'eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJsb2NhbGhvc3QiLCJhdWQiOiJsb2NhbGhvc3QiLCJpYXQiOjE3NzYzMTg3MTYsImV4cCI6MTc3NjMyMjMxNiwiZGF0YSI6eyJpZCI6MiwiZW1haWwiOiJhbHlAZXhhbXBsZS5jb20ifX0.48lautQvtOQhZiZ1Q44Ff5ZyovFrF09BxpqkmoM82V4', '2026-04-16 05:53:51'),
(4, 'eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJsb2NhbGhvc3QiLCJhdWQiOiJsb2NhbGhvc3QiLCJpYXQiOjE3NzYzMTkzMjIsImV4cCI6MTc3NjMyMjkyMiwiZGF0YSI6eyJpZCI6MywiZW1haWwiOiJhbGlAZXhhbXBsZS5jb20ifX0.SUHUlm_gLkxZZgl5DHgQRCmez5CXf_uOQKcRbcQfrWU', '2026-04-16 06:03:58');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `password` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `password`, `created_at`) VALUES
(1, 'John Doe', 'john@example.com', '$2y$10$Tk04Rp2FL0Ig2KYIdcqByOnSpSzszkLu0QIVpjH4rLiQDNXvJKG82', '2026-04-16 05:27:06'),
(2, 'Aly', 'aly@example.com', '$2y$10$KDfy98cRVVskKAcgIuhl1./hMqCmUIOZY4GcXwi7uiCiVKNtnx/7K', '2026-04-16 05:49:54'),
(3, 'Ali', 'ali@example.com', '$2y$10$fqlDtq2zq1h5IN4qnNLO8u9sRK.w0U0XH.P18s7NDwp5kVG2ShC0C', '2026-04-16 06:01:35');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `token_blacklist`
--
ALTER TABLE `token_blacklist`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_token` (`token`(255));

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `token_blacklist`
--
ALTER TABLE `token_blacklist`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
