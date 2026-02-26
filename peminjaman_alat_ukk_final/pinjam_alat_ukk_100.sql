-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Feb 26, 2026 at 10:23 PM
-- Server version: 10.4.28-MariaDB
-- PHP Version: 8.2.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `pinjam_alat_ukk`
--

-- --------------------------------------------------------

--
-- Table structure for table `activity_logs`
--

CREATE TABLE `activity_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `action` varchar(255) NOT NULL,
  `module` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `ip_address` varchar(255) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `activity_logs`
--

INSERT INTO `activity_logs` (`id`, `user_id`, `action`, `module`, `description`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES
(1, 67, 'logout', 'alat_motor', 'User Julia Rahman performed logout on alat_motor - Entry 1', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', '2026-02-22 19:05:20', '2026-02-26 21:10:20'),
(2, 18, 'delete', 'pengembalian', 'User Toni Kusuma performed delete on pengembalian - Entry 2', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', '2026-02-22 17:22:20', '2026-02-26 21:10:20'),
(3, 54, 'login', 'user', 'User Lia Marlina performed login on user - Entry 3', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', '2026-02-22 08:47:20', '2026-02-26 21:10:20'),
(4, 96, 'create', 'kategori', 'User Maman Abdurahman performed create on kategori - Entry 4', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', '2026-02-23 16:15:20', '2026-02-26 21:10:20'),
(5, 10, 'update', 'user', 'User Fajar Nugroho performed update on user - Entry 5', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', '2026-02-24 00:01:20', '2026-02-26 21:10:20'),
(6, 62, 'delete', 'alat_motor', 'User Eva Permata performed delete on alat_motor - Entry 6', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', '2026-02-25 08:06:20', '2026-02-26 21:10:20'),
(7, 72, 'login', 'peminjaman', 'User Omar Hakim performed login on peminjaman - Entry 7', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', '2026-02-21 03:46:20', '2026-02-26 21:10:20'),
(8, 88, 'login', 'kategori', 'User Eko Setiawan performed login on kategori - Entry 8', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', '2026-02-22 03:39:20', '2026-02-26 21:10:20'),
(9, 49, 'login', 'pengembalian', 'User Joko Susilo performed login on pengembalian - Entry 9', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', '2026-02-20 00:47:20', '2026-02-26 21:10:20'),
(10, 51, 'logout', 'pengembalian', 'User Hadi Prabowo performed logout on pengembalian - Entry 10', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', '2026-02-22 01:33:20', '2026-02-26 21:10:20'),
(11, 70, 'create', 'peminjaman', 'User Muhammad Yusuf performed create on peminjaman - Entry 11', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', '2026-02-25 14:01:20', '2026-02-26 21:10:20'),
(12, 21, 'login', 'kategori', 'User Andi Wijaya performed login on kategori - Entry 12', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', '2026-02-21 12:59:20', '2026-02-26 21:10:20'),
(13, 58, 'login', 'peminjaman', 'User Sandra Dewi performed login on peminjaman - Entry 13', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', '2026-02-26 04:54:20', '2026-02-26 21:10:20'),
(14, 43, 'login', 'user', 'User Firman Hidayat performed login on user - Entry 14', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', '2026-02-20 00:50:20', '2026-02-26 21:10:20'),
(15, 14, 'delete', 'pengembalian', 'User Agus Salim performed delete on pengembalian - Entry 15', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', '2026-02-25 01:18:20', '2026-02-26 21:10:20'),
(16, 63, 'login', 'alat_motor', 'User Fajar Sidik performed login on alat_motor - Entry 16', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', '2026-02-22 08:23:20', '2026-02-26 21:10:20'),
(17, 57, 'login', 'pengembalian', 'User Ricky Fernando performed login on pengembalian - Entry 17', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', '2026-02-21 22:05:20', '2026-02-26 21:10:20'),
(18, 79, 'delete', 'peminjaman', 'User Vina Oktavia performed delete on peminjaman - Entry 18', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', '2026-02-21 04:21:20', '2026-02-26 21:10:20'),
(19, 46, 'update', 'user', 'User Dewi Kartika performed update on user - Entry 19', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', '2026-02-22 09:48:20', '2026-02-26 21:10:20'),
(20, 99, 'login', 'pengembalian', 'User Paijo Sutrisno performed login on pengembalian - Entry 20', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', '2026-02-26 20:44:20', '2026-02-26 21:10:20'),
(21, 28, 'logout', 'user', 'User Maya Anggraini performed logout on user - Entry 21', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', '2026-02-26 03:54:20', '2026-02-26 21:10:20'),
(22, 38, 'update', 'peminjaman', 'User Citra Dewi performed update on peminjaman - Entry 22', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', '2026-02-25 21:50:20', '2026-02-26 21:10:20'),
(23, 60, 'login', 'alat_motor', 'User Chintya Rahma performed login on alat_motor - Entry 23', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', '2026-02-19 23:15:20', '2026-02-26 21:10:20'),
(24, 47, 'delete', 'pengembalian', 'User Eko Wibowo performed delete on pengembalian - Entry 24', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', '2026-02-24 07:23:20', '2026-02-26 21:10:20'),
(25, 31, 'delete', 'alat_motor', 'User Reza Pratama performed delete on alat_motor - Entry 25', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', '2026-02-20 19:08:20', '2026-02-26 21:10:20'),
(26, 27, 'login', 'alat_motor', 'User Hendra Kusumo performed login on alat_motor - Entry 26', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', '2026-02-22 03:22:20', '2026-02-26 21:10:20'),
(27, 65, 'delete', 'pengembalian', 'User Hendra Gunawan performed delete on pengembalian - Entry 27', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', '2026-02-23 19:17:20', '2026-02-26 21:10:20'),
(28, 5, 'delete', 'peminjaman', 'User Eko Prasetyo performed delete on peminjaman - Entry 28', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', '2026-02-20 12:18:20', '2026-02-26 21:10:20'),
(29, 10, 'delete', 'user', 'User Fajar Nugroho performed delete on user - Entry 29', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', '2026-02-26 05:06:20', '2026-02-26 21:10:20'),
(30, 26, 'update', 'alat_motor', 'User Rina Susanti performed update on alat_motor - Entry 30', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', '2026-02-22 01:06:20', '2026-02-26 21:10:20'),
(31, 100, 'delete', 'user', 'User Qosim Salim performed delete on user - Entry 31', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', '2026-02-22 17:54:20', '2026-02-26 21:10:20'),
(32, 100, 'create', 'user', 'User Qosim Salim performed create on user - Entry 32', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', '2026-02-24 02:46:20', '2026-02-26 21:10:20'),
(33, 59, 'login', 'pengembalian', 'User Antonius Budi performed login on pengembalian - Entry 33', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', '2026-02-23 15:58:20', '2026-02-26 21:10:20'),
(34, 7, 'delete', 'pengembalian', 'User Indah Permata performed delete on pengembalian - Entry 34', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', '2026-02-20 00:40:20', '2026-02-26 21:10:20'),
(35, 40, 'delete', 'alat_motor', 'User Nita Susanti performed delete on alat_motor - Entry 35', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', '2026-02-25 02:42:20', '2026-02-26 21:10:20'),
(36, 67, 'login', 'alat_motor', 'User Julia Rahman performed login on alat_motor - Entry 36', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', '2026-02-24 19:25:20', '2026-02-26 21:10:20'),
(37, 17, 'logout', 'peminjaman', 'User Lina Marlina performed logout on peminjaman - Entry 37', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', '2026-02-24 20:51:20', '2026-02-26 21:10:20'),
(38, 27, 'delete', 'user', 'User Hendra Kusumo performed delete on user - Entry 38', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', '2026-02-21 13:49:20', '2026-02-26 21:10:20'),
(39, 85, 'update', 'user', 'User Bella Santika performed update on user - Entry 39', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', '2026-02-22 13:01:20', '2026-02-26 21:10:20'),
(40, 6, 'create', 'alat_motor', 'User Rudi Hermawan performed create on alat_motor - Entry 40', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', '2026-02-21 13:21:20', '2026-02-26 21:10:20'),
(41, 3, 'logout', 'pengembalian', 'User Ahmad Fauzi performed logout on pengembalian - Entry 41', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', '2026-02-24 17:37:20', '2026-02-26 21:10:20'),
(42, 61, 'login', 'user', 'User David Susanto performed login on user - Entry 42', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', '2026-02-26 17:16:20', '2026-02-26 21:10:20'),
(43, 67, 'create', 'alat_motor', 'User Julia Rahman performed create on alat_motor - Entry 43', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', '2026-02-21 04:34:20', '2026-02-26 21:10:20'),
(44, 65, 'delete', 'alat_motor', 'User Hendra Gunawan performed delete on alat_motor - Entry 44', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', '2026-02-26 01:55:20', '2026-02-26 21:10:20'),
(45, 22, 'update', 'kategori', 'User Siti Aminah performed update on kategori - Entry 45', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', '2026-02-22 23:17:20', '2026-02-26 21:10:20'),
(46, 13, 'update', 'kategori', 'User Wati Susilawati performed update on kategori - Entry 46', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', '2026-02-19 23:01:20', '2026-02-26 21:10:20'),
(47, 10, 'delete', 'alat_motor', 'User Fajar Nugroho performed delete on alat_motor - Entry 47', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', '2026-02-23 18:26:20', '2026-02-26 21:10:20'),
(48, 13, 'create', 'peminjaman', 'User Wati Susilawati performed create on peminjaman - Entry 48', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', '2026-02-24 17:57:20', '2026-02-26 21:10:20'),
(49, 21, 'create', 'kategori', 'User Andi Wijaya performed create on kategori - Entry 49', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', '2026-02-23 16:27:20', '2026-02-26 21:10:20'),
(50, 55, 'update', 'alat_motor', 'User Doni Saputra performed update on alat_motor - Entry 50', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', '2026-02-24 06:00:20', '2026-02-26 21:10:20'),
(51, 91, 'create', 'user', 'User Hesti Wulandari performed create on user - Entry 51', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', '2026-02-23 07:33:20', '2026-02-26 21:10:20'),
(52, 97, 'delete', 'alat_motor', 'User Nani Suryani performed delete on alat_motor - Entry 52', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', '2026-02-21 11:16:20', '2026-02-26 21:10:20'),
(53, 70, 'logout', 'pengembalian', 'User Muhammad Yusuf performed logout on pengembalian - Entry 53', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', '2026-02-24 08:38:20', '2026-02-26 21:10:20'),
(54, 89, 'update', 'peminjaman', 'User Fitri Handayani performed update on peminjaman - Entry 54', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', '2026-02-21 00:28:20', '2026-02-26 21:10:20'),
(55, 57, 'create', 'alat_motor', 'User Ricky Fernando performed create on alat_motor - Entry 55', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', '2026-02-23 03:41:20', '2026-02-26 21:10:20'),
(56, 19, 'delete', 'pengembalian', 'User Sri Rezeki performed delete on pengembalian - Entry 56', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', '2026-02-22 12:37:20', '2026-02-26 21:10:20'),
(57, 51, 'logout', 'alat_motor', 'User Hadi Prabowo performed logout on alat_motor - Entry 57', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', '2026-02-20 22:20:20', '2026-02-26 21:10:20'),
(58, 97, 'logout', 'kategori', 'User Nani Suryani performed logout on kategori - Entry 58', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', '2026-02-22 07:46:20', '2026-02-26 21:10:20'),
(59, 60, 'logout', 'user', 'User Chintya Rahma performed logout on user - Entry 59', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', '2026-02-20 16:55:20', '2026-02-26 21:10:20'),
(60, 1, 'update', 'kategori', 'User Budi Santoso performed update on kategori - Entry 60', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', '2026-02-26 19:37:20', '2026-02-26 21:10:20'),
(61, 68, 'delete', 'alat_motor', 'User Kevin Pratama performed delete on alat_motor - Entry 61', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', '2026-02-24 17:16:20', '2026-02-26 21:10:20'),
(62, 13, 'create', 'kategori', 'User Wati Susilawati performed create on kategori - Entry 62', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', '2026-02-20 05:38:20', '2026-02-26 21:10:20'),
(63, 95, 'delete', 'kategori', 'User Lestari Permata performed delete on kategori - Entry 63', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', '2026-02-21 20:48:20', '2026-02-26 21:10:20'),
(64, 15, 'create', 'kategori', 'User Fitri Handayani performed create on kategori - Entry 64', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', '2026-02-24 19:44:20', '2026-02-26 21:10:20'),
(65, 24, 'login', 'peminjaman', 'User Diana Putri performed login on peminjaman - Entry 65', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', '2026-02-24 18:00:20', '2026-02-26 21:10:20'),
(66, 97, 'delete', 'alat_motor', 'User Nani Suryani performed delete on alat_motor - Entry 66', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', '2026-02-24 17:35:20', '2026-02-26 21:10:20'),
(67, 67, 'create', 'peminjaman', 'User Julia Rahman performed create on peminjaman - Entry 67', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', '2026-02-20 13:44:20', '2026-02-26 21:10:20'),
(68, 62, 'create', 'pengembalian', 'User Eva Permata performed create on pengembalian - Entry 68', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', '2026-02-22 06:01:20', '2026-02-26 21:10:20'),
(69, 99, 'login', 'user', 'User Paijo Sutrisno performed login on user - Entry 69', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', '2026-02-24 17:13:20', '2026-02-26 21:10:20'),
(70, 23, 'login', 'peminjaman', 'User Muhammad Rizki performed login on peminjaman - Entry 70', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', '2026-02-26 06:25:20', '2026-02-26 21:10:20'),
(71, 32, 'create', 'user', 'User Fitri Rahayu performed create on user - Entry 71', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', '2026-02-22 18:48:20', '2026-02-26 21:10:20'),
(72, 78, 'delete', 'alat_motor', 'User Umar Khayam performed delete on alat_motor - Entry 72', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', '2026-02-24 21:48:20', '2026-02-26 21:10:20'),
(73, 3, 'delete', 'kategori', 'User Ahmad Fauzi performed delete on kategori - Entry 73', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', '2026-02-21 13:17:20', '2026-02-26 21:10:20'),
(74, 36, 'create', 'alat_motor', 'User Lisa Permata performed create on alat_motor - Entry 74', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', '2026-02-24 12:24:20', '2026-02-26 21:10:20'),
(75, 63, 'update', 'kategori', 'User Fajar Sidik performed update on kategori - Entry 75', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', '2026-02-24 11:58:20', '2026-02-26 21:10:20'),
(76, 100, 'delete', 'kategori', 'User Qosim Salim performed delete on kategori - Entry 76', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', '2026-02-25 23:44:20', '2026-02-26 21:10:20'),
(77, 53, 'update', 'peminjaman', 'User Irfan Hakim performed update on peminjaman - Entry 77', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', '2026-02-19 22:50:20', '2026-02-26 21:10:20'),
(78, 78, 'login', 'pengembalian', 'User Umar Khayam performed login on pengembalian - Entry 78', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', '2026-02-20 09:53:20', '2026-02-26 21:10:20'),
(79, 12, 'update', 'alat_motor', 'User Bambang Sutrisno performed update on alat_motor - Entry 79', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', '2026-02-21 21:46:20', '2026-02-26 21:10:20'),
(80, 48, 'login', 'peminjaman', 'User Siti Nurjanah performed login on peminjaman - Entry 80', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', '2026-02-26 16:42:20', '2026-02-26 21:10:20'),
(81, 16, 'update', 'user', 'User Doni Pratama performed update on user - Entry 81', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', '2026-02-25 11:46:20', '2026-02-26 21:10:20'),
(82, 55, 'logout', 'pengembalian', 'User Doni Saputra performed logout on pengembalian - Entry 82', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', '2026-02-26 11:29:20', '2026-02-26 21:10:20'),
(83, 92, 'delete', 'alat_motor', 'User Iwan Setiawan performed delete on alat_motor - Entry 83', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', '2026-02-26 10:52:20', '2026-02-26 21:10:20'),
(84, 3, 'login', 'peminjaman', 'User Ahmad Fauzi performed login on peminjaman - Entry 84', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', '2026-02-21 04:06:20', '2026-02-26 21:10:20'),
(85, 44, 'logout', 'kategori', 'User Ratna Asmara performed logout on kategori - Entry 85', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', '2026-02-21 04:47:20', '2026-02-26 21:10:20'),
(86, 53, 'logout', 'alat_motor', 'User Irfan Hakim performed logout on alat_motor - Entry 86', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', '2026-02-22 03:00:20', '2026-02-26 21:10:20'),
(87, 29, 'logout', 'peminjaman', 'User Fadli Muhammad performed logout on peminjaman - Entry 87', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', '2026-02-20 07:41:20', '2026-02-26 21:10:20'),
(88, 8, 'logout', 'kategori', 'User Hendra Wijaya performed logout on kategori - Entry 88', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', '2026-02-25 19:15:20', '2026-02-26 21:10:20'),
(89, 28, 'create', 'user', 'User Maya Anggraini performed create on user - Entry 89', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', '2026-02-21 19:03:20', '2026-02-26 21:10:20'),
(90, 52, 'delete', 'user', 'User Yuni Astuti performed delete on user - Entry 90', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', '2026-02-22 14:50:20', '2026-02-26 21:10:20'),
(91, 16, 'create', 'kategori', 'User Doni Pratama performed create on kategori - Entry 91', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', '2026-02-22 22:31:20', '2026-02-26 21:10:20'),
(92, 67, 'login', 'pengembalian', 'User Julia Rahman performed login on pengembalian - Entry 92', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', '2026-02-23 06:10:20', '2026-02-26 21:10:20'),
(93, 73, 'login', 'alat_motor', 'User Putri Permata performed login on alat_motor - Entry 93', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', '2026-02-23 20:56:20', '2026-02-26 21:10:20'),
(94, 48, 'update', 'alat_motor', 'User Siti Nurjanah performed update on alat_motor - Entry 94', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', '2026-02-23 03:21:20', '2026-02-26 21:10:20'),
(95, 53, 'create', 'user', 'User Irfan Hakim performed create on user - Entry 95', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', '2026-02-25 08:09:20', '2026-02-26 21:10:20'),
(96, 27, 'create', 'peminjaman', 'User Hendra Kusumo performed create on peminjaman - Entry 96', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', '2026-02-23 06:48:20', '2026-02-26 21:10:20'),
(97, 98, 'login', 'user', 'User Opang Saefudin performed login on user - Entry 97', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', '2026-02-25 15:54:20', '2026-02-26 21:10:20'),
(98, 77, 'login', 'kategori', 'User Toni Sutrisno performed login on kategori - Entry 98', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', '2026-02-21 05:31:20', '2026-02-26 21:10:20'),
(99, 13, 'delete', 'alat_motor', 'User Wati Susilawati performed delete on alat_motor - Entry 99', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', '2026-02-20 15:32:20', '2026-02-26 21:10:20'),
(100, 97, 'update', 'kategori', 'User Nani Suryani performed update on kategori - Entry 100', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', '2026-02-24 09:17:20', '2026-02-26 21:10:20'),
(101, 1, 'update', 'alat_motor', 'Updated tool: Mesin Honda Beat FI 110cc', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-26 21:16:21', '2026-02-26 21:16:21'),
(102, 1, 'create', 'alat_motor', 'Created tool: Motor Honda PCX 160', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-26 21:17:41', '2026-02-26 21:17:41'),
(103, 1, 'update', 'alat_motor', 'Updated tool: Motor Honda PCX 160', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-26 21:17:52', '2026-02-26 21:17:52');

-- --------------------------------------------------------

--
-- Table structure for table `alat_motors`
--

CREATE TABLE `alat_motors` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `code` varchar(255) NOT NULL,
  `kategori_id` bigint(20) UNSIGNED NOT NULL,
  `description` text DEFAULT NULL,
  `stock` int(11) NOT NULL DEFAULT 1,
  `available` int(11) NOT NULL DEFAULT 0,
  `late_fee_per_day` decimal(10,2) NOT NULL,
  `image` varchar(255) DEFAULT NULL,
  `status` enum('available','maintenance','unavailable') NOT NULL DEFAULT 'available',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `alat_motors`
--

INSERT INTO `alat_motors` (`id`, `name`, `code`, `kategori_id`, `description`, `stock`, `available`, `late_fee_per_day`, `image`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Mesin Honda Beat FI 110cc', 'MES001', 1, 'Mesin Honda Beat Fuel Injection 110cc original', 3, 0, 15000.00, 'alat-motors/motor.jpg', 'available', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(2, 'Mesin Honda Vario 125cc', 'MES002', 1, 'Mesin Honda Vario 125cc original', 2, 0, 18000.00, 'alat-motors/motor.jpg', 'available', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(3, 'Mesin Honda PCX 150cc', 'MES003', 1, 'Mesin Honda PCX 150cc eSP original', 2, 0, 20000.00, 'alat-motors/motor.jpg', 'available', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(4, 'Mesin Yamaha Mio 115cc', 'MES004', 1, 'Mesin Yamaha Mio 115cc original', 4, 0, 15000.00, 'alat-motors/motor.jpg', 'available', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(5, 'Mesin Yamaha NMAX 155cc', 'MES005', 1, 'Mesin Yamaha NMAX 155cc VVA original', 2, 0, 22000.00, 'alat-motors/motor.jpg', 'available', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(6, 'Mesin Yamaha Aerox 155cc', 'MES006', 1, 'Mesin Yamaha Aerox 155cc VVA original', 3, 0, 20000.00, 'alat-motors/motor.jpg', 'available', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(7, 'Mesin Suzuki Satria FU 150cc', 'MES007', 1, 'Mesin Suzuki Satria FU 150cc DOHC', 2, 0, 18000.00, 'alat-motors/motor.jpg', 'available', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(8, 'Mesin Kawasaki Ninja 150RR', 'MES008', 1, 'Mesin Kawasaki Ninja 150RR 2-tak', 1, 0, 25000.00, 'alat-motors/motor.jpg', 'available', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(9, 'Mesin Kawasaki Ninja 250FI', 'MES009', 1, 'Mesin Kawasaki Ninja 250FI 4-tak', 1, 0, 30000.00, 'alat-motors/motor.jpg', 'available', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(10, 'Mesin Honda CBR 150R', 'MES010', 1, 'Mesin Honda CBR 150R DOHC', 2, 0, 25000.00, 'alat-motors/motor.jpg', 'available', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(11, 'Set Body Honda Beat Karbu', 'BDY001', 2, 'Full body set Honda Beat karburator', 5, 0, 8000.00, 'alat-motors/motor.jpg', 'available', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(12, 'Set Body Honda Beat FI', 'BDY002', 2, 'Full body set Honda Beat Fuel Injection', 6, 0, 8000.00, 'alat-motors/motor.jpg', 'available', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(13, 'Set Body Honda Vario 110', 'BDY003', 2, 'Full body set Honda Vario 110cc', 4, 0, 9000.00, 'alat-motors/motor.jpg', 'available', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(14, 'Set Body Honda Vario 125', 'BDY004', 2, 'Full body set Honda Vario 125cc', 5, 0, 9000.00, 'alat-motors/motor.jpg', 'available', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(15, 'Set Body Honda PCX', 'BDY005', 2, 'Full body set Honda PCX 150cc', 3, 0, 12000.00, 'alat-motors/motor.jpg', 'available', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(16, 'Set Body Yamaha Mio', 'BDY006', 2, 'Full body set Yamaha Mio', 7, 0, 8000.00, 'alat-motors/motor.jpg', 'available', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(17, 'Set Body Yamaha Mio J', 'BDY007', 2, 'Full body set Yamaha Mio J', 6, 0, 8000.00, 'alat-motors/motor.jpg', 'available', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(18, 'Set Body Yamaha Mio M3', 'BDY008', 2, 'Full body set Yamaha Mio M3', 5, 0, 8000.00, 'alat-motors/motor.jpg', 'available', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(19, 'Set Body Yamaha NMAX', 'BDY009', 2, 'Full body set Yamaha NMAX', 3, 0, 12000.00, 'alat-motors/motor.jpg', 'available', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(20, 'Set Body Yamaha Aerox', 'BDY010', 2, 'Full body set Yamaha Aerox', 4, 0, 12000.00, 'alat-motors/motor.jpg', 'available', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(21, 'Toolkit Set Yamaha', 'TLS001', 3, 'Complete toolkit Yamaha original', 10, 0, 5000.00, 'alat-motors/motor.jpg', 'available', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(22, 'Toolkit Set Honda', 'TLS002', 3, 'Complete toolkit Honda original', 12, 0, 5000.00, 'alat-motors/motor.jpg', 'available', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(23, 'Impact Wrench 650W', 'TLS003', 3, 'Impact wrench 650W for heavy duty', 5, 0, 7000.00, 'alat-motors/motor.jpg', 'available', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(24, 'Impact Wrench 1000W', 'TLS004', 3, 'Impact wrench 1000W industrial', 3, 0, 10000.00, 'alat-motors/motor.jpg', 'available', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(25, 'Socket Set 1/2 inch 40pcs', 'TLS005', 3, 'Complete socket set 1/2 inch 40 pieces', 8, 0, 6000.00, 'alat-motors/motor.jpg', 'available', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(26, 'Socket Set 3/8 inch 32pcs', 'TLS006', 3, 'Complete socket set 3/8 inch 32 pieces', 8, 0, 6000.00, 'alat-motors/motor.jpg', 'available', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(27, 'Screwdriver Set 15pcs', 'TLS007', 3, 'Professional screwdriver set 15 pieces', 15, 0, 4000.00, 'alat-motors/motor.jpg', 'available', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(28, 'Torque Wrench 1/2 inch', 'TLS008', 3, 'Torque wrench 1/2 inch 5-100Nm', 6, 0, 8000.00, 'alat-motors/motor.jpg', 'available', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(29, 'Torque Wrench 3/8 inch', 'TLS009', 3, 'Torque wrench 3/8 inch 3-60Nm', 6, 0, 8000.00, 'alat-motors/motor.jpg', 'available', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(30, 'Plier Set 8pcs', 'TLS010', 3, 'Complete plier set 8 pieces', 10, 0, 5000.00, 'alat-motors/motor.jpg', 'available', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(31, 'CDI Honda Beat FI', 'ELK001', 4, 'CDI unit Honda Beat Fuel Injection', 8, 0, 6000.00, 'alat-motors/motor.jpg', 'available', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(32, 'CDI Honda Vario 125', 'ELK002', 4, 'CDI unit Honda Vario 125cc', 7, 0, 6000.00, 'alat-motors/motor.jpg', 'available', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(33, 'CDI Yamaha Mio J', 'ELK003', 4, 'CDI unit Yamaha Mio J', 9, 0, 6000.00, 'alat-motors/motor.jpg', 'available', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(34, 'CDI Yamaha NMAX', 'ELK004', 4, 'CDI unit Yamaha NMAX', 5, 0, 8000.00, 'alat-motors/motor.jpg', 'available', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(35, 'Spool Coil Honda', 'ELK005', 4, 'High performance spool coil Honda', 12, 0, 4000.00, 'alat-motors/motor.jpg', 'available', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(36, 'Spool Coil Yamaha', 'ELK006', 4, 'High performance spool coil Yamaha', 12, 0, 4000.00, 'alat-motors/motor.jpg', 'available', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(37, 'Regulator Rectifier Honda', 'ELK007', 4, 'Voltage regulator rectifier Honda', 10, 0, 5000.00, 'alat-motors/motor.jpg', 'available', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(38, 'Regulator Rectifier Yamaha', 'ELK008', 4, 'Voltage regulator rectifier Yamaha', 10, 0, 5000.00, 'alat-motors/motor.jpg', 'available', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(39, 'Starter Motor Honda', 'ELK009', 4, 'Electric starter motor Honda', 6, 0, 8000.00, 'alat-motors/motor.jpg', 'available', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(40, 'Starter Motor Yamaha', 'ELK010', 4, 'Electric starter motor Yamaha', 6, 0, 8000.00, 'alat-motors/motor.jpg', 'available', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(41, 'Knalpot Honda Beat STD', 'KNP001', 5, 'Knalpot standard Honda Beat', 8, 0, 5000.00, 'alat-motors/motor.jpg', 'available', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(42, 'Knalpot Honda Beat Racing', 'KNP002', 5, 'Knalpot racing Honda Beat', 6, 0, 7000.00, 'alat-motors/motor.jpg', 'available', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(43, 'Knalpot Honda Vario STD', 'KNP003', 5, 'Knalpot standard Honda Vario', 7, 0, 5000.00, 'alat-motors/motor.jpg', 'available', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(44, 'Knalpot Yamaha Mio STD', 'KNP004', 5, 'Knalpot standard Yamaha Mio', 9, 0, 5000.00, 'alat-motors/motor.jpg', 'available', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(45, 'Knalpot Yamaha Mio Racing', 'KNP005', 5, 'Knalpot racing Yamaha Mio', 5, 0, 7000.00, 'alat-motors/motor.jpg', 'available', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(46, 'Knalpot Yamaha NMAX STD', 'KNP006', 5, 'Knalpot standard Yamaha NMAX', 6, 0, 8000.00, 'alat-motors/motor.jpg', 'available', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(47, 'Knalpot Yamaha NMAX Racing', 'KNP007', 5, 'Knalpot racing Yamaha NMAX', 4, 0, 10000.00, 'alat-motors/motor.jpg', 'available', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(48, 'Knalpot Suzuki Satria FU', 'KNP008', 5, 'Knalpot Suzuki Satria FU', 5, 0, 7000.00, 'alat-motors/motor.jpg', 'available', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(49, 'Knalpot Kawasaki Ninja 150', 'KNP009', 5, 'Knalpot Kawasaki Ninja 150', 3, 0, 9000.00, 'alat-motors/motor.jpg', 'available', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(50, 'Knalpot Kawasaki Ninja 250', 'KNP010', 5, 'Knalpot Kawasaki Ninja 250', 2, 0, 12000.00, 'alat-motors/motor.jpg', 'available', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(51, 'Ban Depan IRC 80/80-17', 'RDA001', 6, 'Ban depan IRC ukuran 80/80-17', 15, 0, 4000.00, 'alat-motors/motor.jpg', 'available', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(52, 'Ban Belakang IRC 100/80-17', 'RDA002', 6, 'Ban belakang IRC ukuran 100/80-17', 15, 0, 4000.00, 'alat-motors/motor.jpg', 'available', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(53, 'Ban Depan Corsa 90/80-17', 'RDA003', 6, 'Ban depan Corsa ukuran 90/80-17', 12, 0, 4000.00, 'alat-motors/motor.jpg', 'available', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(54, 'Ban Belakang Corsa 110/80-17', 'RDA004', 6, 'Ban belakang Corsa ukuran 110/80-17', 12, 0, 4000.00, 'alat-motors/motor.jpg', 'available', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(55, 'Velg Racing Honda Beat', 'RDA005', 6, 'Velg racing aluminum Honda Beat', 8, 0, 6000.00, 'alat-motors/motor.jpg', 'available', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(56, 'Velg Racing Yamaha Mio', 'RDA006', 6, 'Velg racing aluminum Yamaha Mio', 8, 0, 6000.00, 'alat-motors/motor.jpg', 'available', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(57, 'Velg Racing Honda Vario', 'RDA007', 6, 'Velg racing aluminum Honda Vario', 7, 0, 6000.00, 'alat-motors/motor.jpg', 'available', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(58, 'Velg Racing Yamaha NMAX', 'RDA008', 6, 'Velg racing aluminum Yamaha NMAX', 5, 0, 8000.00, 'alat-motors/motor.jpg', 'available', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(59, 'Ban Dalam 17 inch', 'RDA009', 6, 'Ban dalam ukuran 17 inch', 20, 0, 2000.00, 'alat-motors/motor.jpg', 'available', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(60, 'Ban Luar Tubeless 17 inch', 'RDA010', 6, 'Ban luar tubeless 17 inch', 20, 0, 3000.00, 'alat-motors/motor.jpg', 'available', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(61, 'Disc Brake Depan Honda', 'REM001', 7, 'Disc brake system depan Honda', 10, 0, 7000.00, 'alat-motors/motor.jpg', 'available', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(62, 'Disc Brake Belakang Honda', 'REM002', 7, 'Disc brake system belakang Honda', 8, 0, 7000.00, 'alat-motors/motor.jpg', 'available', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(63, 'Disc Brake Depan Yamaha', 'REM003', 7, 'Disc brake system depan Yamaha', 10, 0, 7000.00, 'alat-motors/motor.jpg', 'available', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(64, 'Disc Brake Belakang Yamaha', 'REM004', 7, 'Disc brake system belakang Yamaha', 8, 0, 7000.00, 'alat-motors/motor.jpg', 'available', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(65, 'Brake Pad Depan Honda', 'REM005', 7, 'Brake pad depan Honda', 15, 0, 3000.00, 'alat-motors/motor.jpg', 'available', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(66, 'Brake Pad Belakang Honda', 'REM006', 7, 'Brake pad belakang Honda', 15, 0, 3000.00, 'alat-motors/motor.jpg', 'available', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(67, 'Brake Pad Depan Yamaha', 'REM007', 7, 'Brake pad depan Yamaha', 15, 0, 3000.00, 'alat-motors/motor.jpg', 'available', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(68, 'Brake Pad Belakang Yamaha', 'REM008', 7, 'Brake pad belakang Yamaha', 15, 0, 3000.00, 'alat-motors/motor.jpg', 'available', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(69, 'Master Cylinder Depan', 'REM009', 7, 'Brake master cylinder depan', 8, 0, 5000.00, 'alat-motors/motor.jpg', 'available', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(70, 'Master Cylinder Belakang', 'REM010', 7, 'Brake master cylinder belakang', 8, 0, 5000.00, 'alat-motors/motor.jpg', 'available', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(71, 'Shock Depan Honda Beat', 'SPS001', 8, 'Shock absorber depan Honda Beat', 10, 0, 6000.00, 'alat-motors/motor.jpg', 'available', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(72, 'Shock Belakang Honda Beat', 'SPS002', 8, 'Shock absorber belakang Honda Beat', 10, 0, 6000.00, 'alat-motors/motor.jpg', 'available', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(73, 'Shock Depan Yamaha Mio', 'SPS003', 8, 'Shock absorber depan Yamaha Mio', 10, 0, 6000.00, 'alat-motors/motor.jpg', 'available', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(74, 'Shock Belakang Yamaha Mio', 'SPS004', 8, 'Shock absorber belakang Yamaha Mio', 10, 0, 6000.00, 'alat-motors/motor.jpg', 'available', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(75, 'Shock Depan Yamaha NMAX', 'SPS005', 8, 'Shock absorber depan Yamaha NMAX', 6, 0, 8000.00, 'alat-motors/motor.jpg', 'available', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(76, 'Shock Belakang Yamaha NMAX', 'SPS006', 8, 'Shock absorber belakang Yamaha NMAX', 6, 0, 8000.00, 'alat-motors/motor.jpg', 'available', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(77, 'Shock Depan Honda Vario', 'SPS007', 8, 'Shock absorber depan Honda Vario', 8, 0, 7000.00, 'alat-motors/motor.jpg', 'available', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(78, 'Shock Belakang Honda Vario', 'SPS008', 8, 'Shock absorber belakang Honda Vario', 8, 0, 7000.00, 'alat-motors/motor.jpg', 'available', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(79, 'Shock Depan Suzuki Satria', 'SPS009', 8, 'Shock absorber depan Suzuki Satria', 5, 0, 8000.00, 'alat-motors/motor.jpg', 'available', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(80, 'Shock Belakang Suzuki Satria', 'SPS010', 8, 'Shock absorber belakang Suzuki Satria', 5, 0, 8000.00, 'alat-motors/motor.jpg', 'available', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(81, 'Gear Set Honda Beat', 'TRM001', 9, 'Complete gear set Honda Beat', 12, 0, 5000.00, 'alat-motors/motor.jpg', 'available', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(82, 'Gear Set Yamaha Mio', 'TRM002', 9, 'Complete gear set Yamaha Mio', 12, 0, 5000.00, 'alat-motors/motor.jpg', 'available', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(83, 'Gear Set Honda Vario', 'TRM003', 9, 'Complete gear set Honda Vario', 10, 0, 5000.00, 'alat-motors/motor.jpg', 'available', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(84, 'Gear Set Yamaha NMAX', 'TRM004', 9, 'Complete gear set Yamaha NMAX', 8, 0, 7000.00, 'alat-motors/motor.jpg', 'available', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(85, 'Rantai Honda 428', 'TRM005', 9, 'Rantai keteng Honda 428', 15, 0, 4000.00, 'alat-motors/motor.jpg', 'available', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(86, 'Rantai Yamaha 428', 'TRM006', 9, 'Rantai keteng Yamaha 428', 15, 0, 4000.00, 'alat-motors/motor.jpg', 'available', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(87, 'Rantai Kawasaki 520', 'TRM007', 9, 'Rantai keteng Kawasaki 520', 10, 0, 6000.00, 'alat-motors/motor.jpg', 'available', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(88, 'Gear Depan 14T Honda', 'TRM008', 9, 'Gear depan 14T Honda', 20, 0, 3000.00, 'alat-motors/motor.jpg', 'available', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(89, 'Gear Belakang 38T Honda', 'TRM009', 9, 'Gear belakang 38T Honda', 20, 0, 3000.00, 'alat-motors/motor.jpg', 'available', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(90, 'Kampas Kopling Honda', 'TRM010', 9, 'Kampas kopling Honda', 15, 0, 4000.00, 'alat-motors/motor.jpg', 'available', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(91, 'Headlamp LED Honda Beat', 'LMP001', 10, 'LED headlamp Honda Beat', 8, 0, 6000.00, 'alat-motors/motor.jpg', 'available', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(92, 'Headlamp LED Yamaha Mio', 'LMP002', 10, 'LED headlamp Yamaha Mio', 8, 0, 6000.00, 'alat-motors/motor.jpg', 'available', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(93, 'Headlamp LED Honda Vario', 'LMP003', 10, 'LED headlamp Honda Vario', 6, 0, 7000.00, 'alat-motors/motor.jpg', 'available', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(94, 'Headlamp LED Yamaha NMAX', 'LMP004', 10, 'LED headlamp Yamaha NMAX', 5, 0, 8000.00, 'alat-motors/motor.jpg', 'available', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(95, 'Stoplamp LED Honda', 'LMP005', 10, 'LED stoplamp Honda', 10, 0, 5000.00, 'alat-motors/motor.jpg', 'available', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(96, 'Stoplamp LED Yamaha', 'LMP006', 10, 'LED stoplamp Yamaha', 10, 0, 5000.00, 'alat-motors/motor.jpg', 'available', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(97, 'Sein LED Honda', 'LMP007', 10, 'LED sein Honda', 12, 0, 3000.00, 'alat-motors/motor.jpg', 'available', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(98, 'Sein LED Yamaha', 'LMP008', 10, 'LED sein Yamaha', 12, 0, 3000.00, 'alat-motors/motor.jpg', 'available', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(99, 'Mika Lampu Depan', 'LMP009', 10, 'Mika lampu depan', 15, 0, 2000.00, 'alat-motors/motor.jpg', 'available', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(100, 'Mika Lampu Belakang', 'LMP010', 10, 'Mika lampu belakang', 15, 0, 2000.00, 'alat-motors/motor.jpg', 'available', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(101, 'Motor Honda PCX 160', 'MHX001', 4, 'original motor', 20, 0, 4000.00, 'alat-motors/motor.jpg', 'available', '2026-02-26 21:17:41', '2026-02-26 21:17:52');

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `kategoris`
--

CREATE TABLE `kategoris` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `code` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `kategoris`
--

INSERT INTO `kategoris` (`id`, `name`, `description`, `code`, `created_at`, `updated_at`) VALUES
(1, 'Mesin', 'Berbagai macam mesin motor', 'MES', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(2, 'Body Parts', 'Sparepart body motor', 'BDY', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(3, 'Tools', 'Alat-alat perkakas', 'TLS', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(4, 'Elektrikal', 'Komponen elektrikal motor', 'ELK', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(5, 'Knalpot', 'Knalpot dan exhaust system', 'KNP', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(6, 'Roda', 'Ban, velg, dan komponen roda', 'RDA', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(7, 'Rem', 'Sistem pengereman', 'REM', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(8, 'Suspensi', 'Shock absorber dan suspensi', 'SPS', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(9, 'Transmisi', 'Gear dan transmisi', 'TRM', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(10, 'Lampu', 'Lampu dan sistem penerangan', 'LMP', '2026-02-26 21:10:19', '2026-02-26 21:10:19');

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '2024_02_25_000001_create_kategoris_table', 1),
(4, '2024_02_25_000002_create_alat_motors_table', 1),
(5, '2024_02_25_000003_create_peminjamen_table', 1),
(6, '2024_02_25_000004_create_activity_logs_table', 1),
(7, '2024_02_25_000005_create_pengembalians_table', 1),
(8, '2026_02_26_021506_remove_condition_and_damage_fee_from_pengembalians_table', 1),
(9, '2026_02_26_030000_remove_payment_columns_from_tables', 1),
(10, '2026_02_26_183226_add_available_to_alat_motors_table', 1),
(11, '2026_02_27_060000_add_tanggal_pengembalian_datetime_nullable', 1);

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `peminjamen`
--

CREATE TABLE `peminjamen` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `code` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `alat_motor_id` bigint(20) UNSIGNED NOT NULL,
  `tanggal_pinjam` date NOT NULL,
  `tanggal_kembali` date NOT NULL,
  `tanggal_pengembalian` datetime DEFAULT NULL,
  `status` enum('pending','approved','borrowed','returned','returned_request','rejected') NOT NULL DEFAULT 'pending',
  `late_fee` decimal(10,2) NOT NULL DEFAULT 0.00,
  `notes` text DEFAULT NULL,
  `approved_by` bigint(20) UNSIGNED DEFAULT NULL,
  `approved_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `peminjamen`
--

INSERT INTO `peminjamen` (`id`, `code`, `user_id`, `alat_motor_id`, `tanggal_pinjam`, `tanggal_kembali`, `tanggal_pengembalian`, `status`, `late_fee`, `notes`, `approved_by`, `approved_at`, `created_at`, `updated_at`) VALUES
(1, 'PJ0001', 35, 96, '2026-01-12', '2026-01-14', NULL, 'pending', 19878.00, 'Notes for peminjaman 1', 4, NULL, '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(2, 'PJ0002', 96, 25, '2026-01-13', '2026-01-18', '2026-01-15 04:10:19', 'returned_request', 31596.00, 'Notes for peminjaman 2', 3, '2026-01-13 19:10:19', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(3, 'PJ0003', 81, 16, '2026-01-06', '2026-01-17', NULL, 'pending', 26752.00, 'Notes for peminjaman 3', 4, NULL, '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(4, 'PJ0004', 29, 37, '2026-01-28', '2026-02-01', '2026-02-06 04:10:19', 'returned', 3811.00, 'Notes for peminjaman 4', 5, '2026-01-28 02:10:19', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(5, 'PJ0005', 44, 26, '2026-02-02', '2026-02-10', '2026-02-12 04:10:19', 'returned', 6038.00, 'Notes for peminjaman 5', 4, '2026-02-02 03:10:19', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(6, 'PJ0006', 96, 17, '2026-01-26', '2026-01-29', NULL, 'pending', 49942.00, 'Notes for peminjaman 6', 4, NULL, '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(7, 'PJ0007', 43, 58, '2026-02-10', '2026-02-11', NULL, 'pending', 35376.00, 'Notes for peminjaman 7', 1, NULL, '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(8, 'PJ0008', 97, 86, '2026-02-18', '2026-03-03', '2026-02-26 04:10:19', 'returned_request', 26795.00, 'Notes for peminjaman 8', 1, '2026-02-18 19:10:19', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(9, 'PJ0009', 36, 28, '2025-12-29', '2026-01-12', '2026-01-11 04:10:19', 'returned_request', 37851.00, 'Notes for peminjaman 9', 3, '2025-12-29 16:10:19', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(10, 'PJ0010', 43, 92, '2025-12-31', '2026-01-11', NULL, 'rejected', 14439.00, 'Notes for peminjaman 10', 5, NULL, '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(11, 'PJ0011', 74, 35, '2026-02-26', '2026-03-02', NULL, 'borrowed', 33516.00, 'Notes for peminjaman 11', 2, '2026-02-26 04:10:19', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(12, 'PJ0012', 50, 2, '2026-01-09', '2026-01-14', '2026-01-22 04:10:19', 'returned', 44494.00, 'Notes for peminjaman 12', 4, '2026-01-09 11:10:19', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(13, 'PJ0013', 45, 5, '2026-01-03', '2026-01-13', NULL, 'borrowed', 1711.00, 'Notes for peminjaman 13', 3, '2026-01-03 10:10:19', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(14, 'PJ0014', 80, 83, '2026-01-24', '2026-01-25', NULL, 'borrowed', 22176.00, 'Notes for peminjaman 14', 2, '2026-01-24 18:10:19', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(15, 'PJ0015', 42, 51, '2026-01-22', '2026-02-04', NULL, 'pending', 30193.00, 'Notes for peminjaman 15', 1, NULL, '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(16, 'PJ0016', 59, 69, '2026-01-11', '2026-01-24', NULL, 'approved', 41798.00, 'Notes for peminjaman 16', 3, '2026-01-11 02:10:19', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(17, 'PJ0017', 46, 59, '2026-01-23', '2026-01-28', NULL, 'rejected', 128.00, 'Notes for peminjaman 17', 4, NULL, '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(18, 'PJ0018', 97, 46, '2025-12-29', '2026-01-09', '2026-01-16 04:10:19', 'returned_request', 29546.00, 'Notes for peminjaman 18', 4, '2025-12-29 16:10:19', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(19, 'PJ0019', 44, 5, '2026-01-04', '2026-01-07', NULL, 'approved', 27242.00, 'Notes for peminjaman 19', 5, '2026-01-04 18:10:19', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(20, 'PJ0020', 57, 20, '2026-01-22', '2026-01-28', '2026-02-06 04:10:19', 'returned_request', 48688.00, 'Notes for peminjaman 20', 3, '2026-01-22 00:10:19', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(21, 'PJ0021', 98, 35, '2026-02-24', '2026-02-28', '2026-03-03 04:10:19', 'returned_request', 20447.00, 'Notes for peminjaman 21', 5, '2026-02-24 19:10:19', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(22, 'PJ0022', 53, 64, '2026-01-19', '2026-01-21', '2026-01-24 04:10:19', 'returned', 38313.00, 'Notes for peminjaman 22', 4, '2026-01-19 14:10:19', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(23, 'PJ0023', 28, 45, '2026-02-07', '2026-02-19', NULL, 'rejected', 4661.00, 'Notes for peminjaman 23', 5, NULL, '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(24, 'PJ0024', 52, 26, '2026-01-20', '2026-01-29', NULL, 'borrowed', 18310.00, 'Notes for peminjaman 24', 4, '2026-01-20 09:10:19', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(25, 'PJ0025', 37, 35, '2026-01-24', '2026-01-30', '2026-02-06 04:10:19', 'returned_request', 13283.00, 'Notes for peminjaman 25', 5, '2026-01-24 12:10:19', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(26, 'PJ0026', 45, 26, '2026-01-12', '2026-01-21', NULL, 'rejected', 11603.00, 'Notes for peminjaman 26', 1, NULL, '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(27, 'PJ0027', 75, 2, '2026-01-31', '2026-02-06', NULL, 'rejected', 46853.00, 'Notes for peminjaman 27', 5, NULL, '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(28, 'PJ0028', 83, 77, '2026-02-18', '2026-03-04', NULL, 'approved', 19998.00, 'Notes for peminjaman 28', 3, '2026-02-18 14:10:19', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(29, 'PJ0029', 80, 14, '2026-01-13', '2026-01-18', NULL, 'borrowed', 29594.00, 'Notes for peminjaman 29', 5, '2026-01-13 15:10:19', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(30, 'PJ0030', 38, 69, '2026-01-25', '2026-01-31', NULL, 'rejected', 15021.00, 'Notes for peminjaman 30', 5, NULL, '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(31, 'PJ0031', 56, 96, '2026-01-10', '2026-01-12', '2026-01-22 04:10:19', 'returned_request', 35574.00, 'Notes for peminjaman 31', 1, '2026-01-09 22:10:19', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(32, 'PJ0032', 57, 3, '2026-01-15', '2026-01-23', NULL, 'pending', 13868.00, 'Notes for peminjaman 32', 1, NULL, '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(33, 'PJ0033', 39, 50, '2026-02-18', '2026-02-24', NULL, 'borrowed', 5883.00, 'Notes for peminjaman 33', 4, '2026-02-18 18:10:19', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(34, 'PJ0034', 37, 52, '2026-02-24', '2026-03-05', NULL, 'rejected', 15363.00, 'Notes for peminjaman 34', 4, NULL, '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(35, 'PJ0035', 86, 39, '2026-02-21', '2026-03-06', '2026-03-12 04:10:19', 'returned', 5425.00, 'Notes for peminjaman 35', 5, '2026-02-20 22:10:19', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(36, 'PJ0036', 52, 39, '2026-02-10', '2026-02-22', NULL, 'pending', 1495.00, 'Notes for peminjaman 36', 3, NULL, '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(37, 'PJ0037', 92, 11, '2026-02-22', '2026-02-28', NULL, 'approved', 42044.00, 'Notes for peminjaman 37', 1, '2026-02-22 18:10:19', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(38, 'PJ0038', 39, 31, '2026-01-22', '2026-02-03', NULL, 'borrowed', 28267.00, 'Notes for peminjaman 38', 2, '2026-01-22 02:10:19', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(39, 'PJ0039', 97, 100, '2026-01-06', '2026-01-13', NULL, 'rejected', 728.00, 'Notes for peminjaman 39', 5, NULL, '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(40, 'PJ0040', 61, 27, '2026-01-08', '2026-01-12', NULL, 'approved', 45622.00, 'Notes for peminjaman 40', 3, '2026-01-08 10:10:19', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(41, 'PJ0041', 51, 87, '2025-12-31', '2026-01-02', NULL, 'approved', 22752.00, 'Notes for peminjaman 41', 5, '2025-12-31 03:10:19', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(42, 'PJ0042', 73, 81, '2026-02-25', '2026-02-27', NULL, 'pending', 16201.00, 'Notes for peminjaman 42', 5, NULL, '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(43, 'PJ0043', 45, 65, '2026-01-13', '2026-01-23', NULL, 'borrowed', 14030.00, 'Notes for peminjaman 43', 3, '2026-01-13 04:10:19', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(44, 'PJ0044', 50, 32, '2026-02-21', '2026-03-02', NULL, 'pending', 3526.00, 'Notes for peminjaman 44', 5, NULL, '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(45, 'PJ0045', 32, 41, '2026-01-08', '2026-01-21', '2026-01-27 04:10:19', 'returned', 41922.00, 'Notes for peminjaman 45', 4, '2026-01-08 05:10:19', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(46, 'PJ0046', 26, 29, '2026-01-07', '2026-01-20', '2026-01-20 04:10:19', 'returned_request', 4330.00, 'Notes for peminjaman 46', 2, '2026-01-07 18:10:19', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(47, 'PJ0047', 82, 26, '2026-01-07', '2026-01-08', '2026-01-16 04:10:19', 'returned', 2410.00, 'Notes for peminjaman 47', 5, '2026-01-07 21:10:19', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(48, 'PJ0048', 82, 2, '2026-01-24', '2026-01-25', NULL, 'rejected', 1673.00, 'Notes for peminjaman 48', 2, NULL, '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(49, 'PJ0049', 40, 63, '2026-01-21', '2026-01-27', NULL, 'pending', 38315.00, 'Notes for peminjaman 49', 1, NULL, '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(50, 'PJ0050', 86, 79, '2026-02-19', '2026-02-21', NULL, 'rejected', 38031.00, 'Notes for peminjaman 50', 2, NULL, '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(51, 'PJ0051', 69, 74, '2026-01-26', '2026-02-02', NULL, 'borrowed', 5889.00, 'Notes for peminjaman 51', 2, '2026-01-26 20:10:19', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(52, 'PJ0052', 70, 30, '2026-01-08', '2026-01-17', NULL, 'rejected', 3646.00, 'Notes for peminjaman 52', 2, NULL, '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(53, 'PJ0053', 93, 50, '2026-02-25', '2026-03-09', '2026-03-17 04:10:19', 'returned_request', 32651.00, 'Notes for peminjaman 53', 3, '2026-02-25 15:10:19', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(54, 'PJ0054', 38, 48, '2026-01-06', '2026-01-16', NULL, 'pending', 1646.00, 'Notes for peminjaman 54', 1, NULL, '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(55, 'PJ0055', 79, 37, '2026-02-09', '2026-02-14', '2026-02-28 04:10:19', 'returned', 7398.00, 'Notes for peminjaman 55', 5, '2026-02-09 10:10:19', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(56, 'PJ0056', 33, 98, '2026-01-25', '2026-01-26', '2026-02-12 04:10:19', 'returned', 23324.00, 'Notes for peminjaman 56', 3, '2026-01-25 09:10:19', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(57, 'PJ0057', 79, 75, '2026-01-20', '2026-01-27', '2026-01-26 04:10:19', 'returned', 25282.00, 'Notes for peminjaman 57', 5, '2026-01-20 21:10:19', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(58, 'PJ0058', 23, 33, '2026-01-30', '2026-02-02', '2026-02-11 04:10:19', 'returned_request', 6024.00, 'Notes for peminjaman 58', 1, '2026-01-30 09:10:19', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(59, 'PJ0059', 81, 87, '2026-01-25', '2026-01-26', '2026-02-14 04:10:19', 'returned', 19593.00, 'Notes for peminjaman 59', 5, '2026-01-25 19:10:19', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(60, 'PJ0060', 96, 44, '2026-02-26', '2026-03-03', NULL, 'borrowed', 39857.00, 'Notes for peminjaman 60', 4, '2026-02-26 10:10:19', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(61, 'PJ0061', 23, 26, '2026-01-05', '2026-01-13', NULL, 'borrowed', 42113.00, 'Notes for peminjaman 61', 1, '2026-01-04 23:10:19', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(62, 'PJ0062', 34, 4, '2026-02-17', '2026-02-23', '2026-03-02 04:10:19', 'returned_request', 36604.00, 'Notes for peminjaman 62', 5, '2026-02-17 10:10:19', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(63, 'PJ0063', 34, 27, '2025-12-31', '2026-01-13', NULL, 'approved', 33985.00, 'Notes for peminjaman 63', 4, '2025-12-31 16:10:19', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(64, 'PJ0064', 92, 74, '2026-01-04', '2026-01-18', NULL, 'borrowed', 30661.00, 'Notes for peminjaman 64', 4, '2026-01-04 04:10:19', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(65, 'PJ0065', 56, 7, '2026-01-09', '2026-01-15', NULL, 'borrowed', 18832.00, 'Notes for peminjaman 65', 4, '2026-01-08 23:10:19', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(66, 'PJ0066', 42, 56, '2026-02-11', '2026-02-12', '2026-02-26 04:10:19', 'returned_request', 10753.00, 'Notes for peminjaman 66', 4, '2026-02-11 03:10:19', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(67, 'PJ0067', 92, 45, '2026-01-07', '2026-01-17', NULL, 'borrowed', 7595.00, 'Notes for peminjaman 67', 4, '2026-01-06 22:10:19', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(68, 'PJ0068', 32, 16, '2026-01-06', '2026-01-07', '2026-01-07 04:10:19', 'returned', 10822.00, 'Notes for peminjaman 68', 1, '2026-01-06 14:10:19', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(69, 'PJ0069', 40, 25, '2026-02-21', '2026-03-06', '2026-03-07 04:10:19', 'returned_request', 14893.00, 'Notes for peminjaman 69', 2, '2026-02-21 11:10:19', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(70, 'PJ0070', 96, 48, '2025-12-30', '2026-01-12', NULL, 'approved', 18628.00, 'Notes for peminjaman 70', 5, '2025-12-30 00:10:19', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(71, 'PJ0071', 98, 6, '2026-02-06', '2026-02-07', NULL, 'pending', 16615.00, 'Notes for peminjaman 71', 5, NULL, '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(72, 'PJ0072', 40, 27, '2026-02-25', '2026-03-03', NULL, 'borrowed', 17043.00, 'Notes for peminjaman 72', 4, '2026-02-25 10:10:19', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(73, 'PJ0073', 34, 4, '2026-01-04', '2026-01-08', NULL, 'pending', 34008.00, 'Notes for peminjaman 73', 1, NULL, '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(74, 'PJ0074', 39, 9, '2026-02-20', '2026-02-21', NULL, 'borrowed', 32419.00, 'Notes for peminjaman 74', 3, '2026-02-20 01:10:19', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(75, 'PJ0075', 93, 2, '2026-02-16', '2026-02-25', NULL, 'pending', 33854.00, 'Notes for peminjaman 75', 1, NULL, '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(76, 'PJ0076', 99, 49, '2026-02-25', '2026-03-06', NULL, 'borrowed', 31832.00, 'Notes for peminjaman 76', 1, '2026-02-24 22:10:19', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(77, 'PJ0077', 34, 36, '2026-01-02', '2026-01-05', NULL, 'rejected', 3491.00, 'Notes for peminjaman 77', 4, NULL, '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(78, 'PJ0078', 55, 60, '2026-01-31', '2026-02-01', NULL, 'pending', 45255.00, 'Notes for peminjaman 78', 3, NULL, '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(79, 'PJ0079', 34, 30, '2026-01-20', '2026-02-01', NULL, 'approved', 25248.00, 'Notes for peminjaman 79', 1, '2026-01-20 13:10:19', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(80, 'PJ0080', 45, 93, '2026-01-30', '2026-02-04', NULL, 'borrowed', 7616.00, 'Notes for peminjaman 80', 3, '2026-01-30 12:10:19', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(81, 'PJ0081', 57, 94, '2026-01-04', '2026-01-11', NULL, 'borrowed', 44049.00, 'Notes for peminjaman 81', 2, '2026-01-04 08:10:19', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(82, 'PJ0082', 96, 29, '2026-01-28', '2026-02-03', NULL, 'rejected', 31164.00, 'Notes for peminjaman 82', 4, NULL, '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(83, 'PJ0083', 40, 58, '2026-01-20', '2026-01-22', NULL, 'rejected', 34875.00, 'Notes for peminjaman 83', 5, NULL, '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(84, 'PJ0084', 85, 2, '2026-01-29', '2026-02-07', '2026-02-17 04:10:19', 'returned_request', 21546.00, 'Notes for peminjaman 84', 5, '2026-01-29 17:10:19', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(85, 'PJ0085', 24, 60, '2026-01-06', '2026-01-08', NULL, 'borrowed', 6178.00, 'Notes for peminjaman 85', 3, '2026-01-06 05:10:19', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(86, 'PJ0086', 55, 51, '2026-02-16', '2026-02-20', NULL, 'approved', 24329.00, 'Notes for peminjaman 86', 3, '2026-02-16 07:10:19', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(87, 'PJ0087', 38, 17, '2026-01-15', '2026-01-20', NULL, 'pending', 36659.00, 'Notes for peminjaman 87', 4, NULL, '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(88, 'PJ0088', 80, 57, '2026-01-04', '2026-01-17', '2026-01-22 04:10:19', 'returned_request', 47037.00, 'Notes for peminjaman 88', 3, '2026-01-04 19:10:19', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(89, 'PJ0089', 81, 82, '2026-02-21', '2026-03-04', NULL, 'approved', 16598.00, 'Notes for peminjaman 89', 3, '2026-02-21 20:10:19', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(90, 'PJ0090', 29, 66, '2026-02-01', '2026-02-07', NULL, 'rejected', 3684.00, 'Notes for peminjaman 90', 3, NULL, '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(91, 'PJ0091', 74, 53, '2026-02-01', '2026-02-02', NULL, 'approved', 39332.00, 'Notes for peminjaman 91', 5, '2026-02-01 19:10:19', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(92, 'PJ0092', 88, 95, '2026-01-15', '2026-01-21', NULL, 'borrowed', 33932.00, 'Notes for peminjaman 92', 3, '2026-01-15 18:10:19', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(93, 'PJ0093', 46, 6, '2026-02-14', '2026-02-26', NULL, 'approved', 24160.00, 'Notes for peminjaman 93', 1, '2026-02-14 18:10:19', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(94, 'PJ0094', 97, 37, '2026-01-06', '2026-01-12', '2026-01-13 04:10:19', 'returned', 8781.00, 'Notes for peminjaman 94', 3, '2026-01-06 19:10:19', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(95, 'PJ0095', 67, 16, '2026-02-26', '2026-03-10', '2026-03-03 04:10:19', 'returned', 24892.00, 'Notes for peminjaman 95', 3, '2026-02-26 02:10:19', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(96, 'PJ0096', 66, 30, '2026-01-04', '2026-01-09', '2026-01-13 04:10:19', 'returned', 1944.00, 'Notes for peminjaman 96', 2, '2026-01-04 09:10:19', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(97, 'PJ0097', 34, 73, '2026-02-17', '2026-03-02', NULL, 'approved', 46915.00, 'Notes for peminjaman 97', 3, '2026-02-17 02:10:19', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(98, 'PJ0098', 79, 1, '2026-01-14', '2026-01-21', NULL, 'rejected', 39404.00, 'Notes for peminjaman 98', 4, NULL, '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(99, 'PJ0099', 64, 93, '2026-01-27', '2026-02-09', '2026-02-13 04:10:19', 'returned', 47991.00, 'Notes for peminjaman 99', 5, '2026-01-27 17:10:19', '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(100, 'PJ0100', 33, 86, '2026-01-30', '2026-02-08', NULL, 'borrowed', 22038.00, 'Notes for peminjaman 100', 3, '2026-01-30 16:10:19', '2026-02-26 21:10:19', '2026-02-26 21:10:19');

-- --------------------------------------------------------

--
-- Table structure for table `pengembalians`
--

CREATE TABLE `pengembalians` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `peminjaman_id` bigint(20) UNSIGNED NOT NULL,
  `tanggal_pengembalian` datetime DEFAULT NULL,
  `late_days` int(11) NOT NULL DEFAULT 0,
  `late_fee` decimal(10,2) NOT NULL DEFAULT 0.00,
  `notes` text DEFAULT NULL,
  `processed_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `pengembalians`
--

INSERT INTO `pengembalians` (`id`, `peminjaman_id`, `tanggal_pengembalian`, `late_days`, `late_fee`, `notes`, `processed_by`, `created_at`, `updated_at`) VALUES
(1, 2, '2026-01-15 04:10:19', 0, 0.00, 'Pengembalian notes for PJ0002', 14, '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(2, 4, '2026-02-06 04:10:19', -5, -25869.16, 'Pengembalian notes for PJ0004', 14, '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(3, 5, '2026-02-12 04:10:19', -2, -13042.99, 'Pengembalian notes for PJ0005', 15, '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(4, 8, '2026-02-26 04:10:19', 0, 0.00, 'Pengembalian notes for PJ0008', 13, '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(5, 9, '2026-01-11 04:10:19', 0, 0.00, 'Pengembalian notes for PJ0009', 7, '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(6, 12, '2026-01-22 04:10:19', -8, -147128.96, 'Pengembalian notes for PJ0012', 16, '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(7, 18, '2026-01-16 04:10:19', -7, -57390.65, 'Pengembalian notes for PJ0018', 16, '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(8, 20, '2026-02-06 04:10:19', -9, -110085.97, 'Pengembalian notes for PJ0020', 18, '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(9, 21, '2026-03-03 04:10:19', -3, -12695.32, 'Pengembalian notes for PJ0021', 9, '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(10, 22, '2026-01-24 04:10:19', -3, -22216.82, 'Pengembalian notes for PJ0022', 16, '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(11, 25, '2026-02-06 04:10:19', -7, -28695.32, 'Pengembalian notes for PJ0025', 13, '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(12, 31, '2026-01-22 04:10:19', -10, -50869.16, 'Pengembalian notes for PJ0031', 20, '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(13, 35, '2026-03-12 04:10:19', -6, -49390.65, 'Pengembalian notes for PJ0035', 14, '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(14, 45, '2026-01-27 04:10:19', -6, -30869.16, 'Pengembalian notes for PJ0045', 20, '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(15, 46, '2026-01-20 04:10:19', 0, -1390.65, 'Pengembalian notes for PJ0046', 15, '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(16, 47, '2026-01-16 04:10:19', -8, -49042.99, 'Pengembalian notes for PJ0047', 20, '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(17, 53, '2026-03-17 04:10:19', -8, -98085.97, 'Pengembalian notes for PJ0053', 9, '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(18, 55, '2026-02-28 04:10:19', -14, -70869.16, 'Pengembalian notes for PJ0055', 12, '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(19, 56, '2026-02-12 04:10:19', -17, -51521.49, 'Pengembalian notes for PJ0056', 11, '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(20, 57, '2026-01-26 04:10:19', 0, 0.00, 'Pengembalian notes for PJ0057', 10, '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(21, 58, '2026-02-11 04:10:19', -9, -55042.99, 'Pengembalian notes for PJ0058', 8, '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(22, 59, '2026-02-14 04:10:19', -19, -115042.99, 'Pengembalian notes for PJ0059', 20, '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(23, 62, '2026-03-02 04:10:19', -7, -107607.47, 'Pengembalian notes for PJ0062', 8, '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(24, 66, '2026-02-26 04:10:19', -14, -85042.99, 'Pengembalian notes for PJ0066', 17, '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(25, 68, '2026-01-07 04:10:19', 0, -1390.65, 'Pengembalian notes for PJ0068', 16, '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(26, 69, '2026-03-07 04:10:19', -1, -7042.99, 'Pengembalian notes for PJ0069', 16, '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(27, 84, '2026-02-17 04:10:19', -10, -183128.96, 'Pengembalian notes for PJ0084', 12, '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(28, 88, '2026-01-22 04:10:19', -5, -31042.99, 'Pengembalian notes for PJ0088', 19, '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(29, 94, '2026-01-13 04:10:19', -1, -5869.16, 'Pengembalian notes for PJ0094', 18, '2026-02-26 21:10:19', '2026-02-26 21:10:19'),
(30, 95, '2026-03-03 04:10:19', 0, 0.00, 'Pengembalian notes for PJ0095', 7, '2026-02-26 21:10:20', '2026-02-26 21:10:20'),
(31, 96, '2026-01-13 04:10:19', -4, -20869.16, 'Pengembalian notes for PJ0096', 9, '2026-02-26 21:10:20', '2026-02-26 21:10:20'),
(32, 99, '2026-02-13 04:10:19', -4, -29216.82, 'Pengembalian notes for PJ0099', 16, '2026-02-26 21:10:20', '2026-02-26 21:10:20'),
(33, 2, '2026-01-15 04:10:19', 0, 0.00, 'Pengembalian notes for PJ0002', 13, '2026-02-26 21:10:35', '2026-02-26 21:10:35'),
(34, 4, '2026-02-06 04:10:19', -5, -25869.16, 'Pengembalian notes for PJ0004', 10, '2026-02-26 21:10:35', '2026-02-26 21:10:35'),
(35, 5, '2026-02-12 04:10:19', -2, -13042.99, 'Pengembalian notes for PJ0005', 16, '2026-02-26 21:10:35', '2026-02-26 21:10:35'),
(36, 8, '2026-02-26 04:10:19', 0, 0.00, 'Pengembalian notes for PJ0008', 8, '2026-02-26 21:10:35', '2026-02-26 21:10:35'),
(37, 9, '2026-01-11 04:10:19', 0, 0.00, 'Pengembalian notes for PJ0009', 7, '2026-02-26 21:10:35', '2026-02-26 21:10:35'),
(38, 12, '2026-01-22 04:10:19', -8, -147128.96, 'Pengembalian notes for PJ0012', 15, '2026-02-26 21:10:35', '2026-02-26 21:10:35'),
(39, 18, '2026-01-16 04:10:19', -7, -57390.65, 'Pengembalian notes for PJ0018', 7, '2026-02-26 21:10:35', '2026-02-26 21:10:35'),
(40, 20, '2026-02-06 04:10:19', -9, -110085.97, 'Pengembalian notes for PJ0020', 16, '2026-02-26 21:10:35', '2026-02-26 21:10:35'),
(41, 21, '2026-03-03 04:10:19', -3, -12695.32, 'Pengembalian notes for PJ0021', 11, '2026-02-26 21:10:35', '2026-02-26 21:10:35'),
(42, 22, '2026-01-24 04:10:19', -3, -22216.82, 'Pengembalian notes for PJ0022', 15, '2026-02-26 21:10:35', '2026-02-26 21:10:35'),
(43, 25, '2026-02-06 04:10:19', -7, -28695.32, 'Pengembalian notes for PJ0025', 12, '2026-02-26 21:10:35', '2026-02-26 21:10:35'),
(44, 31, '2026-01-22 04:10:19', -10, -50869.16, 'Pengembalian notes for PJ0031', 19, '2026-02-26 21:10:35', '2026-02-26 21:10:35'),
(45, 35, '2026-03-12 04:10:19', -6, -49390.65, 'Pengembalian notes for PJ0035', 10, '2026-02-26 21:10:35', '2026-02-26 21:10:35'),
(46, 45, '2026-01-27 04:10:19', -6, -30869.16, 'Pengembalian notes for PJ0045', 12, '2026-02-26 21:10:35', '2026-02-26 21:10:35'),
(47, 46, '2026-01-20 04:10:19', 0, -1390.65, 'Pengembalian notes for PJ0046', 9, '2026-02-26 21:10:35', '2026-02-26 21:10:35'),
(48, 47, '2026-01-16 04:10:19', -8, -49042.99, 'Pengembalian notes for PJ0047', 16, '2026-02-26 21:10:35', '2026-02-26 21:10:35'),
(49, 53, '2026-03-17 04:10:19', -8, -98085.97, 'Pengembalian notes for PJ0053', 19, '2026-02-26 21:10:35', '2026-02-26 21:10:35'),
(50, 55, '2026-02-28 04:10:19', -14, -70869.16, 'Pengembalian notes for PJ0055', 20, '2026-02-26 21:10:35', '2026-02-26 21:10:35'),
(51, 56, '2026-02-12 04:10:19', -17, -51521.49, 'Pengembalian notes for PJ0056', 14, '2026-02-26 21:10:35', '2026-02-26 21:10:35'),
(52, 57, '2026-01-26 04:10:19', 0, 0.00, 'Pengembalian notes for PJ0057', 12, '2026-02-26 21:10:35', '2026-02-26 21:10:35'),
(53, 58, '2026-02-11 04:10:19', -9, -55042.99, 'Pengembalian notes for PJ0058', 14, '2026-02-26 21:10:35', '2026-02-26 21:10:35'),
(54, 59, '2026-02-14 04:10:19', -19, -115042.99, 'Pengembalian notes for PJ0059', 6, '2026-02-26 21:10:35', '2026-02-26 21:10:35'),
(55, 62, '2026-03-02 04:10:19', -7, -107607.47, 'Pengembalian notes for PJ0062', 7, '2026-02-26 21:10:35', '2026-02-26 21:10:35'),
(56, 66, '2026-02-26 04:10:19', -14, -85042.99, 'Pengembalian notes for PJ0066', 12, '2026-02-26 21:10:35', '2026-02-26 21:10:35'),
(57, 68, '2026-01-07 04:10:19', 0, -1390.65, 'Pengembalian notes for PJ0068', 12, '2026-02-26 21:10:35', '2026-02-26 21:10:35'),
(58, 69, '2026-03-07 04:10:19', -1, -7042.99, 'Pengembalian notes for PJ0069', 13, '2026-02-26 21:10:35', '2026-02-26 21:10:35'),
(59, 84, '2026-02-17 04:10:19', -10, -183128.96, 'Pengembalian notes for PJ0084', 7, '2026-02-26 21:10:35', '2026-02-26 21:10:35'),
(60, 88, '2026-01-22 04:10:19', -5, -31042.99, 'Pengembalian notes for PJ0088', 20, '2026-02-26 21:10:35', '2026-02-26 21:10:35'),
(61, 94, '2026-01-13 04:10:19', -1, -5869.16, 'Pengembalian notes for PJ0094', 11, '2026-02-26 21:10:35', '2026-02-26 21:10:35'),
(62, 95, '2026-03-03 04:10:19', 0, 0.00, 'Pengembalian notes for PJ0095', 9, '2026-02-26 21:10:35', '2026-02-26 21:10:35'),
(63, 96, '2026-01-13 04:10:19', -4, -20869.16, 'Pengembalian notes for PJ0096', 11, '2026-02-26 21:10:35', '2026-02-26 21:10:35'),
(64, 99, '2026-02-13 04:10:19', -4, -29216.82, 'Pengembalian notes for PJ0099', 6, '2026-02-26 21:10:35', '2026-02-26 21:10:35'),
(65, 100, '2026-02-22 00:00:00', -14, -56000.00, 'Additional pengembalian 1 for PJ0100', 7, '2026-02-26 21:10:35', '2026-02-26 21:10:35'),
(66, 98, '2026-01-30 00:00:00', -9, -135000.00, 'Additional pengembalian 2 for PJ0098', 12, '2026-02-26 21:10:35', '2026-02-26 21:10:35'),
(67, 97, '2026-03-06 00:00:00', -4, -24000.00, 'Additional pengembalian 3 for PJ0097', 11, '2026-02-26 21:10:35', '2026-02-26 21:10:35'),
(68, 93, '2026-02-25 00:00:00', 0, 0.00, 'Additional pengembalian 4 for PJ0093', 17, '2026-02-26 21:10:35', '2026-02-26 21:10:35'),
(69, 92, '2026-01-21 00:00:00', 0, 0.00, 'Additional pengembalian 5 for PJ0092', 6, '2026-02-26 21:10:35', '2026-02-26 21:10:35'),
(70, 91, '2026-02-11 00:00:00', -9, -36000.00, 'Additional pengembalian 6 for PJ0091', 16, '2026-02-26 21:10:35', '2026-02-26 21:10:35'),
(71, 90, '2026-02-11 00:00:00', -4, -12000.00, 'Additional pengembalian 7 for PJ0090', 11, '2026-02-26 21:10:35', '2026-02-26 21:10:35'),
(72, 89, '2026-02-28 00:00:00', 0, 0.00, 'Additional pengembalian 8 for PJ0089', 8, '2026-02-26 21:10:35', '2026-02-26 21:10:35'),
(73, 87, '2026-01-18 00:00:00', 0, 0.00, 'Additional pengembalian 9 for PJ0087', 11, '2026-02-26 21:10:35', '2026-02-26 21:10:35'),
(74, 86, '2026-03-04 00:00:00', -12, -48000.00, 'Additional pengembalian 10 for PJ0086', 14, '2026-02-26 21:10:35', '2026-02-26 21:10:35'),
(75, 85, '2026-01-10 00:00:00', -2, -6000.00, 'Additional pengembalian 11 for PJ0085', 10, '2026-02-26 21:10:35', '2026-02-26 21:10:35'),
(76, 83, '2026-02-03 00:00:00', -12, -96000.00, 'Additional pengembalian 12 for PJ0083', 15, '2026-02-26 21:10:35', '2026-02-26 21:10:35'),
(77, 82, '2026-01-30 00:00:00', 0, 0.00, 'Additional pengembalian 13 for PJ0082', 13, '2026-02-26 21:10:35', '2026-02-26 21:10:35'),
(78, 81, '2026-01-29 00:00:00', -18, -144000.00, 'Additional pengembalian 14 for PJ0081', 9, '2026-02-26 21:10:35', '2026-02-26 21:10:35'),
(79, 80, '2026-02-03 00:00:00', 0, 0.00, 'Additional pengembalian 15 for PJ0080', 16, '2026-02-26 21:10:35', '2026-02-26 21:10:35'),
(80, 79, '2026-01-25 00:00:00', 0, 0.00, 'Additional pengembalian 16 for PJ0079', 11, '2026-02-26 21:10:35', '2026-02-26 21:10:35'),
(81, 78, '2026-02-25 00:00:00', -24, -72000.00, 'Additional pengembalian 17 for PJ0078', 18, '2026-02-26 21:10:35', '2026-02-26 21:10:35'),
(82, 77, '2026-01-23 00:00:00', -18, -72000.00, 'Additional pengembalian 18 for PJ0077', 18, '2026-02-26 21:10:35', '2026-02-26 21:10:35'),
(83, 76, '2026-03-16 00:00:00', -10, -90000.00, 'Additional pengembalian 19 for PJ0076', 14, '2026-02-26 21:10:35', '2026-02-26 21:10:35'),
(84, 75, '2026-02-24 00:00:00', 0, 0.00, 'Additional pengembalian 20 for PJ0075', 13, '2026-02-26 21:10:35', '2026-02-26 21:10:35'),
(85, 74, '2026-03-08 00:00:00', -15, -450000.00, 'Additional pengembalian 21 for PJ0074', 16, '2026-02-26 21:10:35', '2026-02-26 21:10:35'),
(86, 73, '2026-01-25 00:00:00', -17, -255000.00, 'Additional pengembalian 22 for PJ0073', 15, '2026-02-26 21:10:35', '2026-02-26 21:10:35'),
(87, 72, '2026-03-26 00:00:00', -23, -92000.00, 'Additional pengembalian 23 for PJ0072', 8, '2026-02-26 21:10:35', '2026-02-26 21:10:35'),
(88, 71, '2026-02-11 00:00:00', -4, -80000.00, 'Additional pengembalian 24 for PJ0071', 9, '2026-02-26 21:10:35', '2026-02-26 21:10:35'),
(89, 70, '2026-01-25 00:00:00', -13, -91000.00, 'Additional pengembalian 25 for PJ0070', 16, '2026-02-26 21:10:35', '2026-02-26 21:10:35'),
(90, 67, '2026-01-31 00:00:00', -14, -98000.00, 'Additional pengembalian 26 for PJ0067', 14, '2026-02-26 21:10:35', '2026-02-26 21:10:35'),
(91, 65, '2026-01-29 00:00:00', -14, -252000.00, 'Additional pengembalian 27 for PJ0065', 8, '2026-02-26 21:10:35', '2026-02-26 21:10:35'),
(92, 64, '2026-01-08 00:00:00', 0, 0.00, 'Additional pengembalian 28 for PJ0064', 18, '2026-02-26 21:10:35', '2026-02-26 21:10:35'),
(93, 63, '2026-01-19 00:00:00', -6, -24000.00, 'Additional pengembalian 29 for PJ0063', 16, '2026-02-26 21:10:35', '2026-02-26 21:10:35'),
(94, 61, '2026-01-30 00:00:00', -17, -102000.00, 'Additional pengembalian 30 for PJ0061', 15, '2026-02-26 21:10:35', '2026-02-26 21:10:35'),
(95, 60, '2026-03-26 00:00:00', -23, -115000.00, 'Additional pengembalian 31 for PJ0060', 12, '2026-02-26 21:10:35', '2026-02-26 21:10:35'),
(96, 54, '2026-01-30 00:00:00', -14, -98000.00, 'Additional pengembalian 32 for PJ0054', 12, '2026-02-26 21:10:35', '2026-02-26 21:10:35'),
(97, 52, '2026-02-06 00:00:00', -20, -100000.00, 'Additional pengembalian 33 for PJ0052', 17, '2026-02-26 21:10:35', '2026-02-26 21:10:35'),
(98, 51, '2026-02-25 00:00:00', -23, -138000.00, 'Additional pengembalian 34 for PJ0051', 18, '2026-02-26 21:10:35', '2026-02-26 21:10:35'),
(99, 50, '2026-03-12 00:00:00', -19, -152000.00, 'Additional pengembalian 35 for PJ0050', 18, '2026-02-26 21:10:35', '2026-02-26 21:10:35'),
(100, 49, '2026-02-03 00:00:00', -7, -49000.00, 'Additional pengembalian 36 for PJ0049', 12, '2026-02-26 21:10:35', '2026-02-26 21:10:35');

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('sRo9VnaztOfhC2xROA3bS0CG5qAjNj9jIJKjxG3g', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOEpqSnBXcjNpUE9acXlLZ083R3RIRnlKSGZKUDZNTnU0Qk43WVROUyI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjc6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbiI7czo1OiJyb3V0ZSI7czo1OiJsb2dpbiI7fX0=', 1772140758);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('admin','petugas','peminjam') NOT NULL DEFAULT 'peminjam',
  `phone` varchar(255) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `role`, `phone`, `address`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Budi Santoso', 'budi.santoso@workshop.com', NULL, '$2y$12$aBhRbczhdbknJ8GSmKgtRed6sqR066nveAZr4P7UsISFzcFzh.d6.', 'admin', '08123456701', 'Jl. Sudirman No. 123, Jakarta Pusat, DKI Jakarta 10110', NULL, '2026-02-26 21:09:57', '2026-02-26 21:09:57'),
(2, 'Siti Nurhaliza', 'siti.nurhaliza@workshop.com', NULL, '$2y$12$aooUH8escf4OlpfV9fK1sO4yZrX/okWUBk/EupsJoME9nSGgc2C8u', 'admin', '08123456702', 'Jl. Thamrin No. 456, Jakarta Pusat, DKI Jakarta 10250', NULL, '2026-02-26 21:09:57', '2026-02-26 21:09:57'),
(3, 'Ahmad Fauzi', 'ahmad.fauzi@workshop.com', NULL, '$2y$12$dG1/aiySm2fLHXvJ/5VRLOZdzW9pqoOnDfAA.6JWBcWejgEmouqPi', 'admin', '08123456703', 'Jl. Gatot Subroto No. 789, Jakarta Selatan, DKI Jakarta 12190', NULL, '2026-02-26 21:09:57', '2026-02-26 21:09:57'),
(4, 'Dewi Lestari', 'dewi.lestari@workshop.com', NULL, '$2y$12$CU7mqJv5Q2EnQmLFvD6LOe7odnFt2mT18o1L9Jzz3R2zJuGZRBAWS', 'admin', '08123456704', 'Jl. Rasuna Said No. 321, Jakarta Selatan, DKI Jakarta 12950', NULL, '2026-02-26 21:09:57', '2026-02-26 21:09:57'),
(5, 'Eko Prasetyo', 'eko.prasetyo@workshop.com', NULL, '$2y$12$d4OiSQQ0Ex4t.qnp9Z0mFuoW29Qhc5lOHP4pqtxWdaPTx7tsvs896', 'admin', '08123456705', 'Jl. MH Thamrin No. 654, Jakarta Pusat, DKI Jakarta 10310', NULL, '2026-02-26 21:09:58', '2026-02-26 21:09:58'),
(6, 'Rudi Hermawan', 'rudi.hermawan@workshop.com', NULL, '$2y$12$uM7Jur9PpqcfKETl0I6ObOaEB9R8lOcx7FcsX4YLqEfnM/G1wdYge', 'petugas', '08234567801', 'Jl. Dago No. 234, Bandung, Jawa Barat 40161', NULL, '2026-02-26 21:09:58', '2026-02-26 21:09:58'),
(7, 'Indah Permata', 'indah.permata@workshop.com', NULL, '$2y$12$dkHGFsdn8mTnYB0NRkeTLunuOmy4wZ./uv2Y6VRUSW8GWDojEqJMq', 'petugas', '08234567802', 'Jl. Braga No. 567, Bandung, Jawa Barat 40111', NULL, '2026-02-26 21:09:58', '2026-02-26 21:09:58'),
(8, 'Hendra Wijaya', 'hendra.wijaya@workshop.com', NULL, '$2y$12$t5x/QFGhJJ30OyYGhFn8JePJzbC0PjEfGwpzohJvfp48mU5FG.rp.', 'petugas', '08234567803', 'Jl. Sukajadi No. 890, Bandung, Jawa Barat 40162', NULL, '2026-02-26 21:09:58', '2026-02-26 21:09:58'),
(9, 'Maya Sari', 'maya.sari@workshop.com', NULL, '$2y$12$b1pvkU9pLcpz9k2s3Ll9Y.ENcD4lyxUkVeg8q4cPY.7Os38rv8yem', 'petugas', '08234567804', 'Jl. Cihampelas No. 123, Bandung, Jawa Barat 40171', NULL, '2026-02-26 21:09:58', '2026-02-26 21:09:58'),
(10, 'Fajar Nugroho', 'fajar.nugroho@workshop.com', NULL, '$2y$12$DVw4YL.eLjrYequFORb3ceDe02aPtf8.p24FMGgIqV7Zp/iK1oKhW', 'petugas', '08234567805', 'Jl. Asia Afrika No. 456, Bandung, Jawa Barat 40261', NULL, '2026-02-26 21:09:59', '2026-02-26 21:09:59'),
(11, 'Ratna Dewi', 'ratna.dewi@workshop.com', NULL, '$2y$12$CpqpfAyefqBjHq8UPxRUOOCU/8902s5Nh7X2EWLOvyw1R/EoSrPmC', 'petugas', '08234567806', 'Jl. Ir. H. Juanda No. 789, Bandung, Jawa Barat 40135', NULL, '2026-02-26 21:09:59', '2026-02-26 21:09:59'),
(12, 'Bambang Sutrisno', 'bambang.sutrisno@workshop.com', NULL, '$2y$12$FnjFOng2rWXtLHJydvQmf.dkidjuKh3Zpm4vbJcBfdGdA1zdgzW6i', 'petugas', '08234567807', 'Jl. Lembong No. 321, Bandung, Jawa Barat 40113', NULL, '2026-02-26 21:09:59', '2026-02-26 21:09:59'),
(13, 'Wati Susilawati', 'wati.susilawati@workshop.com', NULL, '$2y$12$jXmEjVqXhbI3FizTEFSz7uvD85E39bKc7n4oU0gOx3ihqHb7nu3Ta', 'petugas', '08234567808', 'Jl. Merdeka No. 654, Bandung, Jawa Barat 40117', NULL, '2026-02-26 21:09:59', '2026-02-26 21:09:59'),
(14, 'Agus Salim', 'agus.salim@workshop.com', NULL, '$2y$12$Ur0X/gZvB1YkHtZULNx7.eDokWyvhzvPwkbxxx3syQ47cBZ.b2loG', 'petugas', '08234567809', 'Jl. Riau No. 890, Bandung, Jawa Barat 40115', NULL, '2026-02-26 21:10:00', '2026-02-26 21:10:00'),
(15, 'Fitri Handayani', 'fitri.handayani@workshop.com', NULL, '$2y$12$LGTXiz8Z0XKoznHPSJfcOOneOvUNVcAR5Z7Zj.M3C2aiyeztYPYsC', 'petugas', '08234567810', 'Jl. ABC No. 111, Bandung, Jawa Barat 40112', NULL, '2026-02-26 21:10:00', '2026-02-26 21:10:00'),
(16, 'Doni Pratama', 'doni.pratama@workshop.com', NULL, '$2y$12$R2nSXKCKhhPOEkjr7rljleQfvEcxH68sGxOWFEJRXb2JxlKc5q/Im', 'petugas', '08234567811', 'Jl. Setiabudi No. 222, Bandung, Jawa Barat 40154', NULL, '2026-02-26 21:10:00', '2026-02-26 21:10:00'),
(17, 'Lina Marlina', 'lina.marlina@workshop.com', NULL, '$2y$12$CDTwtKZkdDT1y0grt/Kd3u448ySJ1UW9DkEAi8dkhZtMkK0SDO9iG', 'petugas', '08234567812', 'Jl. Ciumbuleuit No. 333, Bandung, Jawa Barat 40142', NULL, '2026-02-26 21:10:00', '2026-02-26 21:10:00'),
(18, 'Toni Kusuma', 'toni.kusuma@workshop.com', NULL, '$2y$12$7GhDrIW6jRQDXClmy.ixJeIKarh/ILl8KLgcbc9XUy7MpW5Jz.0ka', 'petugas', '08234567813', 'Jl. Dalem Kaum No. 444, Bandung, Jawa Barat 40116', NULL, '2026-02-26 21:10:00', '2026-02-26 21:10:00'),
(19, 'Sri Rezeki', 'sri.rezeki@workshop.com', NULL, '$2y$12$IRfsyIlU2mdD07r7W8cNsee3MxZUJxRRHhIK20cNJimHgyxBEp0hO', 'petugas', '08234567814', 'Jl. Pahlawan No. 555, Bandung, Jawa Barat 40116', NULL, '2026-02-26 21:10:01', '2026-02-26 21:10:01'),
(20, 'Yudi Cahyono', 'yudi.cahyono@workshop.com', NULL, '$2y$12$ftxk9ewVkcfu/BNBV.EBfOPLH2B/e4uiFvpB8TnuAcH.hHuZIWutS', 'petugas', '08234567815', 'Jl. Sumatra No. 666, Bandung, Jawa Barat 40115', NULL, '2026-02-26 21:10:01', '2026-02-26 21:10:01'),
(21, 'Andi Wijaya', 'andi.wijaya@gmail.com', NULL, '$2y$12$cmlkjTNtVKeaIFqZyxkvReLaSesCRWCt.sslLprJhdLzhqTytBTvS', 'peminjam', '08345678901', 'Jl. Rungkut Industri No. 1, Surabaya, Jawa Timur 60193', NULL, '2026-02-26 21:10:01', '2026-02-26 21:10:01'),
(22, 'Siti Aminah', 'siti.aminah@gmail.com', NULL, '$2y$12$j0TCMYc2SIqbIuxROin5suhcaLMPHHGnMo1XhkTPRTccvCi2MIih.', 'peminjam', '08345678902', 'Jl. Gubeng Pojok No. 2, Surabaya, Jawa Timur 60281', NULL, '2026-02-26 21:10:01', '2026-02-26 21:10:01'),
(23, 'Muhammad Rizki', 'muhammad.rizki@gmail.com', NULL, '$2y$12$HCAv2vO/hzLDZVm5tpGYMuNpaJbl0Y9q1S95/93ke1mCb7xNFQNYK', 'peminjam', '08345678903', 'Jl. Ahmad Yani No. 3, Surabaya, Jawa Timur 60243', NULL, '2026-02-26 21:10:01', '2026-02-26 21:10:01'),
(24, 'Diana Putri', 'diana.putri@gmail.com', NULL, '$2y$12$qhEh8b0fBY1CKzzWLq0j/uQaGTLb3efGdhvm3JYCuaFxOUFxSDRYW', 'peminjam', '08345678904', 'Jl. Diponegoro No. 4, Surabaya, Jawa Timur 60241', NULL, '2026-02-26 21:10:02', '2026-02-26 21:10:02'),
(25, 'Bambang Sutanto', 'bambang.sutanto@gmail.com', NULL, '$2y$12$XEnjI/sF3ZP0PvjKH/qxpewqBJO0.t59zlFgiZ3SVpTavNhIahIYm', 'peminjam', '08345678905', 'Jl. Basuki Rahmat No. 5, Surabaya, Jawa Timur 60271', NULL, '2026-02-26 21:10:02', '2026-02-26 21:10:02'),
(26, 'Rina Susanti', 'rina.susanti@gmail.com', NULL, '$2y$12$DJQnSIF.zPw0zTdL3mwWK.iQ.OTB93flFo4V7acIYiSOoN8WtEhem', 'peminjam', '08345678906', 'Jl. Embong Malang No. 6, Surabaya, Jawa Timur 60261', NULL, '2026-02-26 21:10:02', '2026-02-26 21:10:02'),
(27, 'Hendra Kusumo', 'hendra.kusumo@gmail.com', NULL, '$2y$12$R/hBoVBRSqgfDCkgcuL0w.rN8LudXRzT6fhk.l7kFtfIQLWz5.u3S', 'peminjam', '08345678907', 'Jl. Tunjungan No. 7, Surabaya, Jawa Timur 60275', NULL, '2026-02-26 21:10:02', '2026-02-26 21:10:02'),
(28, 'Maya Anggraini', 'maya.anggraini@gmail.com', NULL, '$2y$12$kblZjJrbuvJ/EeXXWEHEAO9pLkNUcXHq.HwP1K2Z4zJI82B9F.SYu', 'peminjam', '08345678908', 'Jl. Pemuda No. 8, Surabaya, Jawa Timur 60275', NULL, '2026-02-26 21:10:03', '2026-02-26 21:10:03'),
(29, 'Fadli Muhammad', 'fadli.muhammad@gmail.com', NULL, '$2y$12$XvnVcpnRoN0oSriJGy/LZOwsISxdTRsDhpLg1TWgkRAUSgSvwia0m', 'peminjam', '08345678909', 'Jl. Ngagel Jaya No. 9, Surabaya, Jawa Timur 60284', NULL, '2026-02-26 21:10:03', '2026-02-26 21:10:03'),
(30, 'Nurul Hidayah', 'nurul.hidayah@gmail.com', NULL, '$2y$12$oH0yzEX5t2HMuQ0viE43MuduyYjhC5AwIdaX17KmUwH0gzIS/omhy', 'peminjam', '08345678910', 'Jl. Manyar Kertoarjo No. 10, Surabaya, Jawa Timur 60185', NULL, '2026-02-26 21:10:03', '2026-02-26 21:10:03'),
(31, 'Reza Pratama', 'reza.pratama@gmail.com', NULL, '$2y$12$ixkyTpzzt53FOr3ZNPNso.z0uVfqh60jnVt4BYmBqhG4XHJ4tgW4m', 'peminjam', '08345678911', 'Jl. Sukolilo No. 11, Surabaya, Jawa Timur 60111', NULL, '2026-02-26 21:10:03', '2026-02-26 21:10:03'),
(32, 'Fitri Rahayu', 'fitri.rahayu@gmail.com', NULL, '$2y$12$RCVsd2b8QxVg4/tYWUTsPO.NxVhevnUyK4CgG6YOI7mFTTTGuM7MW', 'peminjam', '08345678912', 'Jl. Dharmahusada No. 12, Surabaya, Jawa Timur 60285', NULL, '2026-02-26 21:10:03', '2026-02-26 21:10:03'),
(33, 'Rizal Ahmad', 'rizal.ahmad@gmail.com', NULL, '$2y$12$sCR/ySNNK8b1Q43AWXOGSe47.AnBttYZPt9pwp55692Ws3BriftMa', 'peminjam', '08345678913', 'Jl. Raya Darmo No. 13, Surabaya, Jawa Timur 60241', NULL, '2026-02-26 21:10:04', '2026-02-26 21:10:04'),
(34, 'Sarah Amelia', 'sarah.amelia@gmail.com', NULL, '$2y$12$62KsTi7iFWtqHq5It0CZvuvqBK1UsG0VHHqLV73HwDsdmfH9mKDGG', 'peminjam', '08345678914', 'Jl. Kertajaya No. 14, Surabaya, Jawa Timur 60286', NULL, '2026-02-26 21:10:04', '2026-02-26 21:10:04'),
(35, 'Dedi Setiawan', 'dedi.setiawan@gmail.com', NULL, '$2y$12$kOiXkxubLPmxoDzwaT99wu7XRo5hmqCiVuvAk2WOqn1izf4taA0VS', 'peminjam', '08345678915', 'Jl. Sukomanunggal No. 15, Surabaya, Jawa Timur 60189', NULL, '2026-02-26 21:10:04', '2026-02-26 21:10:04'),
(36, 'Lisa Permata', 'lisa.permata@gmail.com', NULL, '$2y$12$Dy2cfTNUC6qY5BZEq.17x.lq06Ctk6f1VIitkHTddxaO2uczyA602', 'peminjam', '08345678916', 'Jl. Graha Family No. 16, Surabaya, Jawa Timur 60116', NULL, '2026-02-26 21:10:04', '2026-02-26 21:10:04'),
(37, 'Yogi Pratama', 'yogi.pratama@gmail.com', NULL, '$2y$12$pr9oebFSPD4uUbUXUB.KIehNzvnYhRLyYpyck2kNG/Z9s0EAh/09S', 'peminjam', '08345678917', 'Jl. HR Muhammad No. 17, Surabaya, Jawa Timur 60226', NULL, '2026-02-26 21:10:05', '2026-02-26 21:10:05'),
(38, 'Citra Dewi', 'citra.dewi@gmail.com', NULL, '$2y$12$YLmUOXb5ClT4LR/L2baNBubA3Rg9xNRQQlEBDyVK.n0agr8NPznve', 'peminjam', '08345678918', 'Jl. Mayjen Sungkono No. 18, Surabaya, Jawa Timur 60225', NULL, '2026-02-26 21:10:05', '2026-02-26 21:10:05'),
(39, 'Arif Rahman', 'arif.rahman@gmail.com', NULL, '$2y$12$kbRMEBn8NcNfpBLTQb7M5.6b2lfo0yduLophkGOl/sUqAZ9616djO', 'peminjam', '08345678919', 'Jl. Adityawarman No. 19, Surabaya, Jawa Timur 60231', NULL, '2026-02-26 21:10:05', '2026-02-26 21:10:05'),
(40, 'Nita Susanti', 'nita.susanti@gmail.com', NULL, '$2y$12$c4zKDJru2avMSORscdRVsuKzObI910F1RnQu4zL3p3O/paCyU1mvm', 'peminjam', '08345678920', 'Jl. Jemursari No. 20, Surabaya, Jawa Timur 60237', NULL, '2026-02-26 21:10:05', '2026-02-26 21:10:05'),
(41, 'Bayu Santoso', 'bayu.santoso@gmail.com', NULL, '$2y$12$6JxUo7e93rrCn3T0luG5seAd2U/rIymYInl1JblA6DFScDJp3xM7y', 'peminjam', '08345678921', 'Jl. Ketintang No. 21, Surabaya, Jawa Timur 60231', NULL, '2026-02-26 21:10:06', '2026-02-26 21:10:06'),
(42, 'Winda Anggraeni', 'winda.anggraeni@gmail.com', NULL, '$2y$12$2uOOBrxyO/M.KPRTieOEL.BXSzNxw9caoZ2UfvNYMc06gnJBCbM.q', 'peminjam', '08345678922', 'Jl. Jagir Wonokromo No. 22, Surabaya, Jawa Timur 60244', NULL, '2026-02-26 21:10:06', '2026-02-26 21:10:06'),
(43, 'Firman Hidayat', 'firman.hidayat@gmail.com', NULL, '$2y$12$Vjv1dkiyw2yEmUdIYF5D7.yYpcEKwLcGCogQT1pDggrduRP0S/Hxa', 'peminjam', '08345678923', 'Jl. Ahmad Yani No. 23, Surabaya, Jawa Timur 60243', NULL, '2026-02-26 21:10:06', '2026-02-26 21:10:06'),
(44, 'Ratna Asmara', 'ratna.asmara@gmail.com', NULL, '$2y$12$1d6vtb/9Q1Tr8LxT9TtZJuw63ZGu6WTo3mzPihrA33oDLRBdxk/F2', 'peminjam', '08345678924', 'Jl. Raya Gelora No. 24, Surabaya, Jawa Timur 60239', NULL, '2026-02-26 21:10:06', '2026-02-26 21:10:06'),
(45, 'Teguh Prasetyo', 'teguh.prasetyo@gmail.com', NULL, '$2y$12$CzXKYF114RwqLvHKTYXsieLRPP5HEjmV8Ej9B7.zpdwcYU3gQVNiu', 'peminjam', '08345678925', 'Jl. Kendangsari No. 25, Surabaya, Jawa Timur 60292', NULL, '2026-02-26 21:10:06', '2026-02-26 21:10:06'),
(46, 'Dewi Kartika', 'dewi.kartika@gmail.com', NULL, '$2y$12$oazY.Bvl8fwBObK63ic13ux068jQQSRZNK.0pDwM5PbC5O.a1JIoK', 'peminjam', '08345678926', 'Jl. Raya Merr No. 26, Surabaya, Jawa Timur 60141', NULL, '2026-02-26 21:10:07', '2026-02-26 21:10:07'),
(47, 'Eko Wibowo', 'eko.wibowo@gmail.com', NULL, '$2y$12$nj9W.Ic.RsJ2.sweZHdv4uq2M8ZLY7I8h.9EbtgjhXWMYD3Y5QPE2', 'peminjam', '08345678927', 'Jl. Kalijudan No. 27, Surabaya, Jawa Timur 60165', NULL, '2026-02-26 21:10:07', '2026-02-26 21:10:07'),
(48, 'Siti Nurjanah', 'siti.nurjanah@gmail.com', NULL, '$2y$12$gtjwxbq5lwuio17YYEpGseULarqwATWUvHvDeX8TgVlUXiB2TnGLC', 'peminjam', '08345678928', 'Jl. Dupak No. 28, Surabaya, Jawa Timur 60176', NULL, '2026-02-26 21:10:07', '2026-02-26 21:10:07'),
(49, 'Joko Susilo', 'joko.susilo@gmail.com', NULL, '$2y$12$NHsL6DZcA1TREvq83jnUD.jYfVW9RwXwtGHFI.uhJalVz0XH6SZGG', 'peminjam', '08345678929', 'Jl. Kedungdoro No. 29, Surabaya, Jawa Timur 60261', NULL, '2026-02-26 21:10:07', '2026-02-26 21:10:07'),
(50, 'Ani Wijaya', 'ani.wijaya@gmail.com', NULL, '$2y$12$ei6bIyKOXoyLYLxDuXXWs.137PWSHE0JwX9WjEtaWSr5W2GsB3C.G', 'peminjam', '08345678930', 'Jl. Bubutan No. 30, Surabaya, Jawa Timur 60174', NULL, '2026-02-26 21:10:07', '2026-02-26 21:10:07'),
(51, 'Hadi Prabowo', 'hadi.prabowo@gmail.com', NULL, '$2y$12$L2q0VgQTrIyKPRebcAbdE.okfO7Hy5qctmLSdnFa/uqGt8dL3gLOO', 'peminjam', '08345678931', 'Jl. Simokerto No. 31, Surabaya, Jawa Timur 60142', NULL, '2026-02-26 21:10:08', '2026-02-26 21:10:08'),
(52, 'Yuni Astuti', 'yuni.astuti@gmail.com', NULL, '$2y$12$rzzkw.G5nfSOQMG7GsPei.N1yhUD1ad3HJVhdc2FSwCg1KZEfixcS', 'peminjam', '08345678932', 'Jl. Tembaan No. 32, Surabaya, Jawa Timur 60175', NULL, '2026-02-26 21:10:08', '2026-02-26 21:10:08'),
(53, 'Irfan Hakim', 'irfan.hakim@gmail.com', NULL, '$2y$12$yHMyHm2Lbl1e8VjpYCDphu/4V2xiM5Km3jWVIjHBrDBGmft3Zx9mW', 'peminjam', '08345678933', 'Jl. Pacar Keling No. 33, Surabaya, Jawa Timur 60231', NULL, '2026-02-26 21:10:08', '2026-02-26 21:10:08'),
(54, 'Lia Marlina', 'lia.marlina@gmail.com', NULL, '$2y$12$rPJL65O9RiXy7qa463O02eG/NNppLzSM9hmoLzRSlASGaUcRa34zm', 'peminjam', '08345678934', 'Jl. Tambak Asri No. 34, Surabaya, Jawa Timur 60162', NULL, '2026-02-26 21:10:08', '2026-02-26 21:10:08'),
(55, 'Doni Saputra', 'doni.saputra@gmail.com', NULL, '$2y$12$f1WRAi9aa.ImR6xpXyMHGeRXRCYQRbALkgmCulICTb9obUFJTKoBO', 'peminjam', '08345678935', 'Jl. Kenjeran No. 35, Surabaya, Jawa Timur 60177', NULL, '2026-02-26 21:10:09', '2026-02-26 21:10:09'),
(56, 'Vera Susanti', 'vera.susanti@gmail.com', NULL, '$2y$12$qgCdGIkOKkGcxfP1MqPZPeWj9kup/QMJ2.UOrRI2.Myrkzc3FH0AG', 'peminjam', '08345678936', 'Jl. Kebun Bibit No. 36, Surabaya, Jawa Timur 60237', NULL, '2026-02-26 21:10:09', '2026-02-26 21:10:09'),
(57, 'Ricky Fernando', 'ricky.fernando@gmail.com', NULL, '$2y$12$B1pt3J2dpo8PHVZ4QmR0hO7PI1xJm0xDBDj6XG6QuckGhvT/rAojK', 'peminjam', '08345678937', 'Jl. Raya Prapen No. 37, Surabaya, Jawa Timur 60178', NULL, '2026-02-26 21:10:09', '2026-02-26 21:10:09'),
(58, 'Sandra Dewi', 'sandra.dewi@gmail.com', NULL, '$2y$12$jDQHSsX0qCdMHMPL/166V.ZOjqzTGnxXyn212fK9S36lploHaurKG', 'peminjam', '08345678938', 'Jl. Raya Kendung No. 38, Surabaya, Jawa Timur 60179', NULL, '2026-02-26 21:10:09', '2026-02-26 21:10:09'),
(59, 'Antonius Budi', 'antonius.budi@gmail.com', NULL, '$2y$12$fyygitNxqLLoZyB4W/nrbeJcD.UMLHSOcSDFqsxPplfZZT.IJgWvG', 'peminjam', '08345678939', 'Jl. Karah No. 39, Surabaya, Jawa Timur 60224', NULL, '2026-02-26 21:10:09', '2026-02-26 21:10:09'),
(60, 'Chintya Rahma', 'chintya.rahma@gmail.com', NULL, '$2y$12$EJd.XQuI3z.FJodk1W4vIOlswGEvYxZp.sbc9oFn/1rbQZNXfbZ5a', 'peminjam', '08345678940', 'Jl. Medokan Ayu No. 40, Surabaya, Jawa Timur 60285', NULL, '2026-02-26 21:10:10', '2026-02-26 21:10:10'),
(61, 'David Susanto', 'david.susanto@gmail.com', NULL, '$2y$12$Mbkdr.TVTc7n/HUsCF0wPeJ1tlz1pt55egARE2XCDqKDKAxjpEnUu', 'peminjam', '08345678941', 'Jl. Raya Mulyosari No. 41, Surabaya, Jawa Timur 60127', NULL, '2026-02-26 21:10:10', '2026-02-26 21:10:10'),
(62, 'Eva Permata', 'eva.permata@gmail.com', NULL, '$2y$12$R8W/K7ad7wWZD9b2vyLSEejgR7guB0WTOIjkgLjxP0rzEA85Yf1CW', 'peminjam', '08345678942', 'Jl. Raya Kalirungkut No. 42, Surabaya, Jawa Timur 60144', NULL, '2026-02-26 21:10:10', '2026-02-26 21:10:10'),
(63, 'Fajar Sidik', 'fajar.sidik@gmail.com', NULL, '$2y$12$34M3huqC7Ni4Liepb0VNgefP5q6g7Lpj0xGTTReej4OATFn7dnqPC', 'peminjam', '08345678943', 'Jl. Raya Sukodono No. 43, Surabaya, Jawa Timur 60123', NULL, '2026-02-26 21:10:10', '2026-02-26 21:10:10'),
(64, 'Gina Lestari', 'gina.lestari@gmail.com', NULL, '$2y$12$ZINekLSTf6jkqaPlWZ385ul/ulRn8PCJlM1ZH0dbZNxpK/3Hi9BQa', 'peminjam', '08345678944', 'Jl. Raya Tenggilis No. 44, Surabaya, Jawa Timur 60292', NULL, '2026-02-26 21:10:11', '2026-02-26 21:10:11'),
(65, 'Hendra Gunawan', 'hendra.gunawan@gmail.com', NULL, '$2y$12$9qrhrervvRP2Yv09T93Cj.9rTbeyI/uBySwZaupk5FCyWeyvIurvy', 'peminjam', '08345678945', 'Jl. Raya Wonorejo No. 45, Surabaya, Jawa Timur 60238', NULL, '2026-02-26 21:10:11', '2026-02-26 21:10:11'),
(66, 'Indra Lesmana', 'indra.lesmana@gmail.com', NULL, '$2y$12$J2ZlpRVuPX9pRJ984Qspuezw3p7RR6C4IMznF9N4M5Z68HAcra1nC', 'peminjam', '08345678946', 'Jl. Raya Wonorejo No. 46, Surabaya, Jawa Timur 60238', NULL, '2026-02-26 21:10:11', '2026-02-26 21:10:11'),
(67, 'Julia Rahman', 'julia.rahman@gmail.com', NULL, '$2y$12$lQ09Jm9jMY9d/UkZz5BoN.cb4kf0K9yaNrX3VEwAwlCchVRJn7TaK', 'peminjam', '08345678947', 'Jl. Raya Semolowaru No. 47, Surabaya, Jawa Timur 60178', NULL, '2026-02-26 21:10:11', '2026-02-26 21:10:11'),
(68, 'Kevin Pratama', 'kevin.pratama@gmail.com', NULL, '$2y$12$8l/wNK9jCOG23NGAnmq3qu9VdkxadzdjwiIb/NBHwIRhfFvteeIJK', 'peminjam', '08345678948', 'Jl. Raya Nginden No. 48, Surabaya, Jawa Timur 60118', NULL, '2026-02-26 21:10:11', '2026-02-26 21:10:11'),
(69, 'Linda Sari', 'linda.sari@gmail.com', NULL, '$2y$12$su4G8XvJhfXMIlySB/4BVuVZowT2BP95uG.HimP.5HI4XcjA/ISKS', 'peminjam', '08345678949', 'Jl. Raya Jemursari No. 49, Surabaya, Jawa Timur 60237', NULL, '2026-02-26 21:10:12', '2026-02-26 21:10:12'),
(70, 'Muhammad Yusuf', 'muhammad.yusuf@gmail.com', NULL, '$2y$12$ssjytDm2.Y2Jf3uUhgrId.8BbocLor5afpv19NHIAsO5sbOEpGL1K', 'peminjam', '08345678950', 'Jl. Raya Kendangsari No. 50, Surabaya, Jawa Timur 60292', NULL, '2026-02-26 21:10:12', '2026-02-26 21:10:12'),
(71, 'Novita Anggraini', 'novita.anggraini@gmail.com', NULL, '$2y$12$F7H6g8G7ToHBeXs0snLbA.4Di2D9D39D6AvNRDI0KPDWgBFSyCGke', 'peminjam', '08345678951', 'Jl. Raya Gayungan No. 51, Surabaya, Jawa Timur 60235', NULL, '2026-02-26 21:10:12', '2026-02-26 21:10:12'),
(72, 'Omar Hakim', 'omar.hakim@gmail.com', NULL, '$2y$12$hAc0LK6xGcmAN9LELCmdrODvxp2UNIfK7udkljZh2/yR5aF1VwIse', 'peminjam', '08345678952', 'Jl. Raya Darmo Harapan No. 52, Surabaya, Jawa Timur 60187', NULL, '2026-02-26 21:10:12', '2026-02-26 21:10:12'),
(73, 'Putri Permata', 'putri.permata@gmail.com', NULL, '$2y$12$/4e4kk6rhoZl9OR1ZMcOgOnU5knruAalExa5hEF0Wv2iS/zA3bOLe', 'peminjam', '08345678953', 'Jl. Raya Wiyung No. 53, Surabaya, Jawa Timur 60228', NULL, '2026-02-26 21:10:13', '2026-02-26 21:10:13'),
(74, 'Qori Amalia', 'qori.amalia@gmail.com', NULL, '$2y$12$2XKIWDLhfaVuZV3e7uAuEeWemdHmDI.m9jVt.7J3zvWRkswDyYggq', 'peminjam', '08345678954', 'Jl. Raya Manunggal No. 54, Surabaya, Jawa Timur 60189', NULL, '2026-02-26 21:10:13', '2026-02-26 21:10:13'),
(75, 'Rizky Ananda', 'rizky.ananda@gmail.com', NULL, '$2y$12$MzS4bFRECA/R7dhCIYGTPe4CgAfLC3IDSo9d8N0Qr6SIR1x8igm5m', 'peminjam', '08345678955', 'Jl. Raya Lontar No. 55, Surabaya, Jawa Timur 60216', NULL, '2026-02-26 21:10:13', '2026-02-26 21:10:13'),
(76, 'Siti Aisyah', 'siti.aisyah@gmail.com', NULL, '$2y$12$xFJc.o1GEwSpzEM.hwvQSu9De2.hB33hELW.W0VpyDSHGtSOeDAxe', 'peminjam', '08345678956', 'Jl. Raya Babatan No. 56, Surabaya, Jawa Timur 60227', NULL, '2026-02-26 21:10:13', '2026-02-26 21:10:13'),
(77, 'Toni Sutrisno', 'toni.sutrisno@gmail.com', NULL, '$2y$12$rH1krYkSvOqMaSTGP5M/R.u9VTU4/9oOr7aAr7Sofn7/svbtvimna', 'peminjam', '08345678957', 'Jl. Raya Sambikerep No. 57, Surabaya, Jawa Timur 60198', NULL, '2026-02-26 21:10:13', '2026-02-26 21:10:13'),
(78, 'Umar Khayam', 'umar.khayam@gmail.com', NULL, '$2y$12$aHRZvtxPUrWC4CxFfEWGrOdmpjxFLXjXt.IWdUUXCjigP4Wkb3Id.', 'peminjam', '08345678958', 'Jl. Raya Lakarsantri No. 58, Surabaya, Jawa Timur 60219', NULL, '2026-02-26 21:10:14', '2026-02-26 21:10:14'),
(79, 'Vina Oktavia', 'vina.oktavia@gmail.com', NULL, '$2y$12$5lMwkFFjuTcL6cPIY9s/J.PKNOZU.zV3Sm144JP6dGnPkIYjE8TFa', 'peminjam', '08345678959', 'Jl. Raya Benowo No. 59, Surabaya, Jawa Timur 60199', NULL, '2026-02-26 21:10:14', '2026-02-26 21:10:14'),
(80, 'Wahyu Hidayat', 'wahyu.hidayat@gmail.com', NULL, '$2y$12$B7JyTlau9FeypAb3QfObc.PRCxVEbSwWnAMMrcDn2I96YSJT8Or/2', 'peminjam', '08345678960', 'Jl. Raya Pakal No. 60, Surabaya, Jawa Timur 60195', NULL, '2026-02-26 21:10:14', '2026-02-26 21:10:14'),
(81, 'Xena Carolina', 'xena.carolina@gmail.com', NULL, '$2y$12$niXQ0rfYe7uRWdY42W5HreRb6haZFQmOieR4JHzW0Scg/vfYDVvTy', 'peminjam', '08345678961', 'Jl. Raya Asemrowo No. 61, Surabaya, Jawa Timur 60182', NULL, '2026-02-26 21:10:14', '2026-02-26 21:10:14'),
(82, 'Yoga Pratama', 'yoga.pratama@gmail.com', NULL, '$2y$12$VV3m/VrrLxwOBiTtSkm8cuXuDoHuNoMe8WZSpVydlCfIkI9Ub.iEO', 'peminjam', '08345678962', 'Jl. Raya Tambak Langon No. 62, Surabaya, Jawa Timur 60163', NULL, '2026-02-26 21:10:15', '2026-02-26 21:10:15'),
(83, 'Zahra Amalia', 'zahra.amalia@gmail.com', NULL, '$2y$12$NL.f5W9m07vBFS.Ng2taLureJW0PpiygLhrFUF8LGeiMPPTX.v17q', 'peminjam', '08345678963', 'Jl. Raya Morokrembangan No. 63, Surabaya, Jawa Timur 60166', NULL, '2026-02-26 21:10:15', '2026-02-26 21:10:15'),
(84, 'Adi Nugroho', 'adi.nugroho@gmail.com', NULL, '$2y$12$z9SS9FnEk/0JBY55IeYq5efKnwiJaD8r3kNh3DcVhzPkSnNn9rq2O', 'peminjam', '08345678964', 'Jl. Raya Perak Barat No. 64, Surabaya, Jawa Timur 60165', NULL, '2026-02-26 21:10:15', '2026-02-26 21:10:15'),
(85, 'Bella Santika', 'bella.santika@gmail.com', NULL, '$2y$12$/jS2LBDv86M3QmLtNd4.FO8myf00JgbLvMV15IDa5ePx1WT7E53yO', 'peminjam', '08345678965', 'Jl. Raya Krembangan No. 65, Surabaya, Jawa Timur 60175', NULL, '2026-02-26 21:10:15', '2026-02-26 21:10:15'),
(86, 'Cahyo Budi', 'cahyo.budi@gmail.com', NULL, '$2y$12$deFcfkQgd.mqxViqxfDVyOrFeTuSsM4C2R2PrD6Zm4u41sf1BRcvi', 'peminjam', '08345678966', 'Jl. Raya Dupak No. 66, Surabaya, Jawa Timur 60176', NULL, '2026-02-26 21:10:15', '2026-02-26 21:10:15'),
(87, 'Diana Kartika', 'diana.kartika@gmail.com', NULL, '$2y$12$rArLRrBY.4Yr3CfMH.D5Xeid4NGv.ocXpSDJ/Ch4JZyIqpywV7kBG', 'peminjam', '08345678967', 'Jl. Raya Moro No. 67, Surabaya, Jawa Timur 60177', NULL, '2026-02-26 21:10:16', '2026-02-26 21:10:16'),
(88, 'Eko Setiawan', 'eko.setiawan@gmail.com', NULL, '$2y$12$qBA/KrRctLzM8VdI3HXs0eOIz5/RbFWQzcD0QJaYCphdgrvJjty6W', 'peminjam', '08345678968', 'Jl. Raya Tanjung Perak No. 68, Surabaya, Jawa Timur 60165', NULL, '2026-02-26 21:10:16', '2026-02-26 21:10:16'),
(89, 'Fitri Handayani', 'fitri.handayani@gmail.com', NULL, '$2y$12$FOnc4544DqDq6Ft0ASBcVuWN8mFZjWsXm7TdXiLQzBa3CiPuxk1ay', 'peminjam', '08345678969', 'Jl. Raya Ujung No. 69, Surabaya, Jawa Timur 60155', NULL, '2026-02-26 21:10:16', '2026-02-26 21:10:16'),
(90, 'Gani Prasetyo', 'gani.prasetyo@gmail.com', NULL, '$2y$12$PssroyKpZtFtUOY1OP0tOuRD.zWvd89ZCjvCCs6DRlmSf.Eg5bvea', 'peminjam', '08345678970', 'Jl. Raya Kembang Jepun No. 70, Surabaya, Jawa Timur 60162', NULL, '2026-02-26 21:10:16', '2026-02-26 21:10:16'),
(91, 'Hesti Wulandari', 'hesti.wulandari@gmail.com', NULL, '$2y$12$12noK5guib2yKRHyBg81u.MYMNrdrNnb7mMOAesBnqsmwk7IU8Fly', 'peminjam', '08345678971', 'Jl. Raya Pecundrian No. 71, Surabaya, Jawa Timur 60162', NULL, '2026-02-26 21:10:17', '2026-02-26 21:10:17'),
(92, 'Iwan Setiawan', 'iwan.setiawan@gmail.com', NULL, '$2y$12$VL7h8qCweR6bg1YlFC7zLOUVdeJgRiVcFcJ4MJ49a8ASpaJWLBH2a', 'peminjam', '08345678972', 'Jl. Raya Bubutan No. 72, Surabaya, Jawa Timur 60174', NULL, '2026-02-26 21:10:17', '2026-02-26 21:10:17'),
(93, 'Juli Rahmawati', 'juli.rahmawati@gmail.com', NULL, '$2y$12$YWbDKrfQ1UYdIiJikdc4tetGn3clbOPD/Y/7jSqBYjUQ.TqINCol6', 'peminjam', '08345678973', 'Jl. Raya Kapasan No. 73, Surabaya, Jawa Timur 60146', NULL, '2026-02-26 21:10:17', '2026-02-26 21:10:17'),
(94, 'Kusno Wijoyo', 'kusno.wijoyo@gmail.com', NULL, '$2y$12$K6t4l6q.VlDkS9g/tMkKc.Y.7lJKVXHWVYqzTHYe6B.BBcU31x9oG', 'peminjam', '08345678974', 'Jl. Raya Simo No. 74, Surabaya, Jawa Timur 60181', NULL, '2026-02-26 21:10:17', '2026-02-26 21:10:17'),
(95, 'Lestari Permata', 'lestari.permata@gmail.com', NULL, '$2y$12$nqJ6BYcy8EFsmyNa9QeLJ.dz18DufzMUEuERK.B7KeuaqEeBuf2EW', 'peminjam', '08345678975', 'Jl. Raya Simomulyo No. 75, Surabaya, Jawa Timur 60181', NULL, '2026-02-26 21:10:17', '2026-02-26 21:10:17'),
(96, 'Maman Abdurahman', 'maman.abdurahman@gmail.com', NULL, '$2y$12$sz0sbjqF9lAVzF0d2YMWQeX2UTK3jgl/qZKVXVBNk2K8p4XmTSp4a', 'peminjam', '08345678976', 'Jl. Raya Babadan No. 76, Surabaya, Jawa Timur 60181', NULL, '2026-02-26 21:10:18', '2026-02-26 21:10:18'),
(97, 'Nani Suryani', 'nani.suryani@gmail.com', NULL, '$2y$12$X3EjT3sPBtxT7YCdIOsDp.fxbQMl34E5f/1pc4/8h4fFn5Nz7X9/a', 'peminjam', '08345678977', 'Jl. Raya Kranggan No. 77, Surabaya, Jawa Timur 60182', NULL, '2026-02-26 21:10:18', '2026-02-26 21:10:18'),
(98, 'Opang Saefudin', 'opang.saefudin@gmail.com', NULL, '$2y$12$83XhcRDCG1MwjAGke0coNeZjZRl90RvgMFtS7W8jW99w4.z/Hhh0W', 'peminjam', '08345678978', 'Jl. Raya Pagesangan No. 78, Surabaya, Jawa Timur 60231', NULL, '2026-02-26 21:10:18', '2026-02-26 21:10:18'),
(99, 'Paijo Sutrisno', 'paijo.sutrisno@gmail.com', NULL, '$2y$12$kYvEgInYKmS3XUKdiZOxHOxghX3.4WTJxT4gS4NnCAriqwopTFOFG', 'peminjam', '08345678979', 'Jl. Raya Karang Pilang No. 79, Surabaya, Jawa Timur 60221', NULL, '2026-02-26 21:10:18', '2026-02-26 21:10:18'),
(100, 'Qosim Salim', 'qosim.salim@gmail.com', NULL, '$2y$12$rj43zgcrnN.VUjW1taAGcOpgQTfb3UR.Pl41uGcQ8OWZ8mdoHQCCO', 'peminjam', '08345678980', 'Jl. Raya Waru No. 80, Surabaya, Jawa Timur 60233', NULL, '2026-02-26 21:10:19', '2026-02-26 21:10:19');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `activity_logs`
--
ALTER TABLE `activity_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `activity_logs_user_id_foreign` (`user_id`);

--
-- Indexes for table `alat_motors`
--
ALTER TABLE `alat_motors`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `alat_motors_code_unique` (`code`),
  ADD KEY `alat_motors_kategori_id_foreign` (`kategori_id`);

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_expiration_index` (`expiration`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_locks_expiration_index` (`expiration`);

--
-- Indexes for table `kategoris`
--
ALTER TABLE `kategoris`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `kategoris_code_unique` (`code`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `peminjamen`
--
ALTER TABLE `peminjamen`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `peminjamen_code_unique` (`code`),
  ADD KEY `peminjamen_user_id_foreign` (`user_id`),
  ADD KEY `peminjamen_alat_motor_id_foreign` (`alat_motor_id`),
  ADD KEY `peminjamen_approved_by_foreign` (`approved_by`);

--
-- Indexes for table `pengembalians`
--
ALTER TABLE `pengembalians`
  ADD PRIMARY KEY (`id`),
  ADD KEY `pengembalians_peminjaman_id_foreign` (`peminjaman_id`),
  ADD KEY `pengembalians_processed_by_foreign` (`processed_by`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `activity_logs`
--
ALTER TABLE `activity_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=104;

--
-- AUTO_INCREMENT for table `alat_motors`
--
ALTER TABLE `alat_motors`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=102;

--
-- AUTO_INCREMENT for table `kategoris`
--
ALTER TABLE `kategoris`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `peminjamen`
--
ALTER TABLE `peminjamen`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=101;

--
-- AUTO_INCREMENT for table `pengembalians`
--
ALTER TABLE `pengembalians`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=101;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=101;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `activity_logs`
--
ALTER TABLE `activity_logs`
  ADD CONSTRAINT `activity_logs_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `alat_motors`
--
ALTER TABLE `alat_motors`
  ADD CONSTRAINT `alat_motors_kategori_id_foreign` FOREIGN KEY (`kategori_id`) REFERENCES `kategoris` (`id`);

--
-- Constraints for table `peminjamen`
--
ALTER TABLE `peminjamen`
  ADD CONSTRAINT `peminjamen_alat_motor_id_foreign` FOREIGN KEY (`alat_motor_id`) REFERENCES `alat_motors` (`id`),
  ADD CONSTRAINT `peminjamen_approved_by_foreign` FOREIGN KEY (`approved_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `peminjamen_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `pengembalians`
--
ALTER TABLE `pengembalians`
  ADD CONSTRAINT `pengembalians_peminjaman_id_foreign` FOREIGN KEY (`peminjaman_id`) REFERENCES `peminjamen` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `pengembalians_processed_by_foreign` FOREIGN KEY (`processed_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
