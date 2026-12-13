-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 13, 2026 at 01:00 AM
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
-- Database: `rileksin`
--

-- --------------------------------------------------------

--
-- Table structure for table `articles`
--

CREATE TABLE `articles` (
  `id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `category` varchar(100) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `content` longtext DEFAULT NULL,
  `image_url` varchar(500) DEFAULT NULL,
  `pdf_url` varchar(500) DEFAULT NULL,
  `author` varchar(150) DEFAULT NULL,
  `is_published` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `articles`
--

INSERT INTO `articles` (`id`, `title`, `category`, `description`, `content`, `image_url`, `pdf_url`, `author`, `is_published`, `created_at`, `updated_at`) VALUES
(1, 'Pentingnya Menjaga Kesehatan Mental', 'Mental Health', 'Mengenal pentingnya kesehatan mental bagi remaja.', 'Kesehatan mental merupakan bagian penting dari kesejahteraan seseorang. Menjaga kesehatan mental dapat dimulai dengan mengenali emosi dan menjaga pola hidup sehat.', NULL, NULL, 'Admin Rileksin', 1, '2026-12-12 01:02:44', '2026-12-12 01:02:44'),
(2, 'Cara Mengelola Stres pada Remaja', 'Stress Management', 'Tips mengelola stres dalam kehidupan sehari-hari.', 'Mengelola stres dapat dilakukan dengan beristirahat cukup, melakukan aktivitas positif, dan berbicara dengan orang yang dipercaya.', NULL, NULL, 'Admin Rileksin', 1, '2026-12-12 01:02:44', '2026-12-12 01:02:44'),
(3, 'Pentingnya Self Care', 'Self Care', 'Mengenal cara merawat diri sendiri.', 'Self care adalah kegiatan menjaga kesehatan fisik dan mental melalui aktivitas yang positif dan bermanfaat.', NULL, NULL, 'Admin Rileksin', 1, '2026-12-12 01:02:44', '2026-12-12 01:02:44');

-- --------------------------------------------------------

--
-- Table structure for table `breathing_exercise`
--

CREATE TABLE `breathing_exercise` (
  `id` int(11) NOT NULL,
  `title` varchar(200) NOT NULL,
  `description` text DEFAULT NULL,
  `technique` varchar(100) DEFAULT NULL,
  `inhale_duration` int(11) DEFAULT 0,
  `hold_duration` int(11) DEFAULT 0,
  `exhale_duration` int(11) DEFAULT 0,
  `total_rounds` int(11) DEFAULT 1,
  `image_url` varchar(500) DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `breathing_exercise`
--

INSERT INTO `breathing_exercise` (`id`, `title`, `description`, `technique`, `inhale_duration`, `hold_duration`, `exhale_duration`, `total_rounds`, `image_url`, `is_active`, `created_at`) VALUES
(1, 'Box Breathing', 'Teknik pernapasan untuk mengurangi stres', 'Box Breathing', 4, 4, 4, 6, 'box.png', 1, '2026-12-12 01:02:44'),
(2, 'Deep Breathing', 'Latihan menarik dan menghembuskan napas secara perlahan.', 'Deep Breathing', 4, 2, 6, 5, NULL, 1, '2026-12-12 01:02:44'),
(3, 'q', 'w', 'e', 1, 2, 3, 6, 'd', 1, '2026-12-12 23:23:47'),
(4, '1', '1', '1', 1, 1, 1, 1, '1', 1, '2026-12-12 23:55:36'),
(5, '1', '1', '1', 1, 1, 1, 1, '1', 1, '2026-12-12 23:55:38'),
(6, '2', '2', '2', 2, 2, 2, 2, '2', 2, '2026-12-12 23:56:59'),
(7, 'Box Breathing', 'Teknik pernapasan untuk relaksasi', 'Box Breathing', 4, 4, 4, 5, 'box.png', 1, '2026-12-12 23:59:03'),
(8, '9', '9', '9', 9, 9, 9, 9, '9', 9, '2026-12-12 23:59:48');

-- --------------------------------------------------------

--
-- Table structure for table `journaling`
--

CREATE TABLE `journaling` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `title` varchar(200) NOT NULL,
  `content` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `moods`
--

CREATE TABLE `moods` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `mood` varchar(50) NOT NULL,
  `mood_level` tinyint(4) DEFAULT NULL,
  `note` text DEFAULT NULL,
  `mood_date` date NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `relaksasi`
--

CREATE TABLE `relaksasi` (
  `id` int(11) NOT NULL,
  `title` varchar(200) NOT NULL,
  `type` enum('music','visualisasi','stretching') NOT NULL,
  `description` text DEFAULT NULL,
  `image_url` varchar(500) DEFAULT NULL,
  `audio_url` varchar(500) DEFAULT NULL,
  `video_url` varchar(500) DEFAULT NULL,
  `duration` int(11) DEFAULT 0,
  `is_active` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `relaksasi`
--

INSERT INTO `relaksasi` (`id`, `title`, `type`, `description`, `image_url`, `audio_url`, `video_url`, `duration`, `is_active`, `created_at`) VALUES
(1, 'Musik Relaksasi', 'music', 'Musik untuk membantu menciptakan suasana tenang.', NULL, NULL, NULL, 300, 1, '2026-12-12 01:02:44'),
(2, 'Visualisasi Pantai', 'visualisasi', 'Latihan membayangkan suasana pantai yang menenangkan.', NULL, NULL, NULL, 300, 1, '2026-12-12 01:02:44'),
(3, 'Stretching Ringan', 'stretching', 'Gerakan peregangan sederhana untuk membantu merilekskan tubuh.', NULL, NULL, NULL, 180, 1, '2026-12-12 01:02:44');

-- --------------------------------------------------------

--
-- Table structure for table `rewards`
--

CREATE TABLE `rewards` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `title` varchar(200) NOT NULL,
  `description` text DEFAULT NULL,
  `mission_type` enum('daily','weekly','special') DEFAULT 'daily',
  `points` int(11) DEFAULT 0,
  `status` enum('pending','completed') DEFAULT 'pending',
  `completed_at` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `activity_type` varchar(100) NOT NULL,
  `activity_id` int(11) DEFAULT NULL,
  `duration` int(11) DEFAULT 0,
  `completed` tinyint(1) DEFAULT 0,
  `points_earned` int(11) DEFAULT 0,
  `started_at` datetime DEFAULT NULL,
  `completed_at` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `age` int(11) DEFAULT NULL,
  `gender` enum('Laki-laki','Perempuan') DEFAULT NULL,
  `photo` varchar(255) DEFAULT NULL,
  `total_points` int(11) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `articles`
--
ALTER TABLE `articles`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `breathing_exercise`
--
ALTER TABLE `breathing_exercise`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `journaling`
--
ALTER TABLE `journaling`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_journaling_user` (`user_id`);

--
-- Indexes for table `moods`
--
ALTER TABLE `moods`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_moods_user_date` (`user_id`,`mood_date`);

--
-- Indexes for table `relaksasi`
--
ALTER TABLE `relaksasi`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `rewards`
--
ALTER TABLE `rewards`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_rewards_user_status` (`user_id`,`status`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_sessions_user` (`user_id`),
  ADD KEY `idx_sessions_activity` (`activity_type`,`activity_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD UNIQUE KEY `username` (`username`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `articles`
--
ALTER TABLE `articles`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `breathing_exercise`
--
ALTER TABLE `breathing_exercise`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `journaling`
--
ALTER TABLE `journaling`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `moods`
--
ALTER TABLE `moods`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `relaksasi`
--
ALTER TABLE `relaksasi`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `rewards`
--
ALTER TABLE `rewards`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `sessions`
--
ALTER TABLE `sessions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `journaling`
--
ALTER TABLE `journaling`
  ADD CONSTRAINT `fk_journaling_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `moods`
--
ALTER TABLE `moods`
  ADD CONSTRAINT `fk_moods_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `rewards`
--
ALTER TABLE `rewards`
  ADD CONSTRAINT `fk_rewards_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `sessions`
--
ALTER TABLE `sessions`
  ADD CONSTRAINT `fk_sessions_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
