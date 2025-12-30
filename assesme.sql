-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 30, 2025 at 07:36 AM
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
-- Database: `assesme`
--

-- --------------------------------------------------------

--
-- Table structure for table `exam`
--

CREATE TABLE `exam` (
  `id` int(50) NOT NULL,
  `exam_typ` varchar(50) NOT NULL,
  `insert_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `exam`
--

INSERT INTO `exam` (`id`, `exam_typ`, `insert_at`) VALUES
(1, 'Mid Term', '2025-12-30 00:18:23'),
(2, 'Fast Exam', '2025-12-30 00:19:56'),
(4, 'Basic Level', '2025-12-30 00:22:58'),
(5, 'Inter Mediate level', '2025-12-30 00:23:13'),
(6, 'Advanced Level', '2025-12-30 00:23:26'),
(7, 'Rapid Test', '2025-12-30 00:24:55'),
(8, 'Master Level', '2025-12-30 00:25:11'),
(9, 'Qualifier Test', '2025-12-30 00:25:40');

-- --------------------------------------------------------

--
-- Table structure for table `options`
--

CREATE TABLE `options` (
  `id` int(50) NOT NULL,
  `q_id` int(50) NOT NULL,
  `options` varchar(50) NOT NULL,
  `inser_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `options`
--

INSERT INTO `options` (`id`, `q_id`, `options`, `inser_at`) VALUES
(6, 4, '2', '2025-12-29 21:41:25'),
(7, 4, '3', '2025-12-29 21:41:25'),
(8, 4, '4', '2025-12-29 21:41:25'),
(9, 5, '1', '2025-12-29 21:42:02'),
(10, 5, '2', '2025-12-29 21:42:02'),
(11, 5, '3', '2025-12-29 21:42:02'),
(12, 5, '4', '2025-12-29 21:42:02'),
(13, 6, 't', '2025-12-29 21:46:37'),
(14, 6, 'ry', '2025-12-29 21:46:37'),
(15, 6, 'e', '2025-12-29 21:46:37'),
(16, 6, 'ub', '2025-12-29 21:46:37'),
(17, 7, 'Question 1 opnt 1', '2025-12-30 03:32:50'),
(18, 7, 'Question 1 opnt 2', '2025-12-30 03:32:50'),
(19, 7, 'Question 1 opnt 3', '2025-12-30 03:32:50'),
(20, 7, 'Question 1 opnt 4', '2025-12-30 03:32:50'),
(21, 8, 'Question 2 opnt 1', '2025-12-30 03:33:30'),
(22, 8, 'Question 2 opnt 2', '2025-12-30 03:33:30'),
(23, 8, 'Question 2 opnt 3', '2025-12-30 03:33:30'),
(24, 8, 'Question 2 opnt 4', '2025-12-30 03:33:30'),
(25, 9, 'Question 3 opnt 1', '2025-12-30 03:33:59'),
(26, 9, 'Question 3 opnt 2', '2025-12-30 03:33:59'),
(27, 9, 'Question 3 opnt 3', '2025-12-30 03:33:59'),
(28, 9, 'Question 3 opnt 4', '2025-12-30 03:33:59'),
(29, 10, 'Question 4 opnt 1', '2025-12-30 03:34:29'),
(30, 10, 'Question 4 opnt 2', '2025-12-30 03:34:29'),
(31, 10, 'Question 4 opnt 3', '2025-12-30 03:34:29'),
(32, 10, 'Question 4 opnt 4', '2025-12-30 03:34:29');

-- --------------------------------------------------------

--
-- Table structure for table `question`
--

CREATE TABLE `question` (
  `id` int(50) NOT NULL,
  `schedule_id` int(50) NOT NULL,
  `qust` varchar(50) NOT NULL,
  `answer` varchar(50) NOT NULL,
  `insert_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `question`
--

INSERT INTO `question` (`id`, `schedule_id`, `qust`, `answer`, `insert_at`) VALUES
(7, 3, 'Question 1', 'Question 1 opnt 1', '2025-12-30 03:32:50'),
(8, 3, 'Question 2 ', 'Question 2 opnt 2', '2025-12-30 03:33:30'),
(9, 3, 'Question 3 ', 'Question 3 opnt 3', '2025-12-30 03:33:59'),
(10, 3, 'Question 4 ', 'Question 4 opnt 4', '2025-12-30 03:34:29');

-- --------------------------------------------------------

--
-- Table structure for table `run_exam`
--

CREATE TABLE `run_exam` (
  `id` int(50) NOT NULL,
  `user_id` int(50) NOT NULL,
  `sch_id` int(50) NOT NULL,
  `score` varchar(50) NOT NULL,
  `insert_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `schedule`
--

CREATE TABLE `schedule` (
  `id` int(50) NOT NULL,
  `sub_id` int(50) NOT NULL,
  `ex_id` int(50) NOT NULL,
  `duration` varchar(50) NOT NULL,
  `q_count` int(50) NOT NULL,
  `active_from` date NOT NULL,
  `active_to` date NOT NULL,
  `insert_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `schedule`
--

INSERT INTO `schedule` (`id`, `sub_id`, `ex_id`, `duration`, `q_count`, `active_from`, `active_to`, `insert_at`) VALUES
(3, 10, 6, '30', 25, '2026-01-01', '2026-01-02', '2025-12-30 03:31:57'),
(4, 5, 4, '30', 25, '2026-02-01', '2026-02-02', '2025-12-30 03:35:24');

-- --------------------------------------------------------

--
-- Table structure for table `subject`
--

CREATE TABLE `subject` (
  `id` int(50) NOT NULL,
  `sub_name` varchar(50) NOT NULL,
  `insert_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `subject`
--

INSERT INTO `subject` (`id`, `sub_name`, `insert_at`) VALUES
(4, 'PHYSICS', '2025-12-29 18:17:53'),
(5, 'CHEMISTRY', '2025-12-29 18:26:04'),
(6, 'MATHEMATICS', '2025-12-29 18:26:08'),
(7, 'SCIENCE', '2025-12-29 18:26:12'),
(8, 'MALAYALAM', '2025-12-29 18:36:06'),
(9, 'ENGLISH', '2025-12-29 18:36:13'),
(10, 'BOTONY', '2025-12-29 18:36:54'),
(11, 'ZOLOGY', '2025-12-29 18:37:01'),
(12, 'INFORMATION TECHNOLOGY', '2025-12-29 18:37:29');

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

CREATE TABLE `user` (
  `id` int(50) NOT NULL,
  `user_name` varchar(50) NOT NULL,
  `email` varchar(50) NOT NULL,
  `pword` varchar(50) NOT NULL,
  `user_id` varchar(50) NOT NULL,
  `user_typ` int(11) NOT NULL DEFAULT 0,
  `inser_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user`
--

INSERT INTO `user` (`id`, `user_name`, `email`, `pword`, `user_id`, `user_typ`, `inser_at`) VALUES
(3, 'TEST', 'muhasina399@gmail.com', 'test', 'TEST_75569b53', 1, '2025-12-29 13:13:50'),
(4, 'ADMIN', 'admin@gmail.com', 'admin', 'admin', 0, '2025-12-29 14:20:47');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `exam`
--
ALTER TABLE `exam`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `options`
--
ALTER TABLE `options`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `question`
--
ALTER TABLE `question`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `run_exam`
--
ALTER TABLE `run_exam`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `schedule`
--
ALTER TABLE `schedule`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `subject`
--
ALTER TABLE `subject`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `exam`
--
ALTER TABLE `exam`
  MODIFY `id` int(50) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `options`
--
ALTER TABLE `options`
  MODIFY `id` int(50) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT for table `question`
--
ALTER TABLE `question`
  MODIFY `id` int(50) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `run_exam`
--
ALTER TABLE `run_exam`
  MODIFY `id` int(50) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `schedule`
--
ALTER TABLE `schedule`
  MODIFY `id` int(50) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `subject`
--
ALTER TABLE `subject`
  MODIFY `id` int(50) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `user`
--
ALTER TABLE `user`
  MODIFY `id` int(50) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
