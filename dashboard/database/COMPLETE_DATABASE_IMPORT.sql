-- ============================================================================
-- COMPLETE GYM ATTENDANCE CHECKER DATABASE
-- For: jaudianhBaXl_gym_attendance_db (or gym_attendance_db)
-- All Tables with Sample Data
-- ============================================================================

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

-- ============================================================================
-- TABLE 1: members
-- ============================================================================
CREATE TABLE IF NOT EXISTS `members` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `member_code` varchar(30) NOT NULL UNIQUE,
  `qr_token` varchar(64) NOT NULL UNIQUE,
  `full_name` varchar(120) NOT NULL,
  `email` varchar(160),
  `gender` enum('male','female','other','prefer_not_say') DEFAULT 'prefer_not_say',
  `phone` varchar(20),
  `photo_path` varchar(255),
  `qr_payload` longtext,
  `membership_end_date` date NOT NULL,
  `status` enum('active', 'inactive', 'expired') DEFAULT 'active',
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `member_code` (`member_code`),
  UNIQUE KEY `qr_token` (`qr_token`),
  KEY `idx_membership_end_date` (`membership_end_date`),
  KEY `idx_full_name` (`full_name`),
  KEY `idx_status` (`status`),
  KEY `idx_email` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================================================
-- TABLE 2: attendance
-- ============================================================================
CREATE TABLE IF NOT EXISTS `attendance` (
  `id` int PRIMARY KEY AUTO_INCREMENT,
  `member_id` int UNSIGNED NOT NULL,
  `check_in_time` datetime NOT NULL,
  `check_out_time` datetime,
  `photo_path` varchar(255),
  `check_in_ip` varchar(45),
  `created_at` timestamp DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (member_id) REFERENCES members(id) ON DELETE CASCADE,
  KEY `idx_member_id` (`member_id`),
  KEY `idx_check_in_time` (`check_in_time`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================================================
-- TABLE 3: admin_users
-- ============================================================================
CREATE TABLE IF NOT EXISTS `admin_users` (
  `id` int PRIMARY KEY AUTO_INCREMENT,
  `username` varchar(255) UNIQUE NOT NULL,
  `email` varchar(255) UNIQUE NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `role` enum('admin', 'manager', 'viewer') DEFAULT 'manager',
  `last_login` datetime,
  `created_at` timestamp DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  KEY `idx_username` (`username`),
  KEY `idx_email` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================================================
-- TABLE 4: member_sequence
-- ============================================================================
CREATE TABLE IF NOT EXISTS `member_sequence` (
  `id` tinyint UNSIGNED PRIMARY KEY DEFAULT 1,
  `next_member_number` int UNSIGNED NOT NULL DEFAULT 5,
  `last_updated` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================================================
-- TABLE 5: rate_limit_cache
-- ============================================================================
CREATE TABLE IF NOT EXISTS `rate_limit_cache` (
  `id` int PRIMARY KEY AUTO_INCREMENT,
  `identifier` varchar(255) NOT NULL,
  `attempts` int NOT NULL DEFAULT 1,
  `first_attempt` datetime NOT NULL,
  `last_attempt` datetime NOT NULL,
  `action_type` varchar(50) NOT NULL,
  KEY `idx_identifier` (`identifier`),
  KEY `idx_action_type` (`action_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================================================
-- SAMPLE DATA: members (4 members)
-- ============================================================================
INSERT INTO `members` (`id`, `member_code`, `qr_token`, `full_name`, `email`, `gender`, `phone`, `photo_path`, `qr_payload`, `membership_end_date`, `status`, `created_at`, `updated_at`) VALUES
(1, 'REP-000001', '7a3f24c89e4a6341db1fce863118a00f3f96a7150b542417', 'Juan Dela Cruz', 'juan@example.com', 'male', '09123456789', NULL, '{\"v\": 1, \"type\": \"gym_member\", \"email\": \"juan@example.com\", \"gender\": \"male\", \"qr_token\": \"7a3f24c89e4a6341db1fce863118a00f3f96a7150b542417\", \"full_name\": \"Juan Dela Cruz\", \"member_code\": \"REP-000001\", \"membership_end_date\": \"2026-05-29\"}', '2026-05-29', 'active', '2026-04-19 13:56:15', '2026-04-27 18:55:19'),

(3, 'REP-000002', 'f15ad3a7df0131d9bdb30aaf8cd9f1f8cb14859cd2e6759b', 'Pedro Reyes', 'pedro@example.com', 'male', '09234567890', NULL, '{\"v\": 1, \"type\": \"gym_member\", \"email\": \"pedro@example.com\", \"gender\": \"male\", \"qr_token\": \"f15ad3a7df0131d9bdb30aaf8cd9f1f8cb14859cd2e6759b\", \"full_name\": \"Pedro Reyes\", \"member_code\": \"REP-000002\", \"membership_end_date\": \"2026-05-14\"}', '2026-05-14', 'active', '2026-04-19 13:56:15', '2026-04-27 18:55:19'),

(25, 'REP-000003', '705c1ad7b09e7813d94fab6e6cecfff7813a71b7d18184bc', 'Habib Jaudian', 'jaudianhabib879@gmail.com', 'male', '09345678901', '/uploads/member_photos/member_5754c75ff60b4a8d0669.jpg', '{\"v\": 1, \"type\": \"gym_member\", \"email\": \"jaudianhabib879@gmail.com\", \"gender\": \"male\", \"qr_token\": \"705c1ad7b09e7813d94fab6e6cecfff7813a71b7d18184bc\", \"full_name\": \"Habib Jaudian\", \"photo_path\": \"/uploads/member_photos/member_5754c75ff60b4a8d0669.jpg\", \"member_code\": \"REP-000003\", \"membership_end_date\": \"2026-05-29\"}', '2026-05-29', 'active', '2026-04-26 19:50:17', '2026-04-27 18:55:19'),

(26, 'REP-000004', '22d85e5f6e8e519634c804bd1daa04120a1c8ac173265b91', 'Rep Core', 'repcore@example.com', 'male', '09456789012', '/uploads/member_photos/member_0739a3ccb236eb9508d0.png', '{\"v\": 1, \"type\": \"gym_member\", \"email\": \"repcore@example.com\", \"gender\": \"male\", \"qr_token\": \"22d85e5f6e8e519634c804bd1daa04120a1c8ac173265b91\", \"full_name\": \"Rep Core\", \"photo_path\": \"/uploads/member_photos/member_0739a3ccb236eb9508d0.png\", \"member_code\": \"REP-000004\", \"membership_end_date\": \"2026-05-26\"}', '2026-05-26', 'active', '2026-04-26 20:03:11', '2026-04-27 18:55:19');

-- ============================================================================
-- SAMPLE DATA: attendance (8 check-in records)
-- ============================================================================
INSERT INTO `attendance` (`id`, `member_id`, `check_in_time`, `check_out_time`, `photo_path`, `check_in_ip`, `created_at`) VALUES
(1, 1, '2026-04-27 06:30:00', '2026-04-27 08:30:00', NULL, '192.168.1.100', '2026-04-27 06:30:00'),
(2, 3, '2026-04-27 06:45:00', '2026-04-27 08:15:00', NULL, '192.168.1.101', '2026-04-27 06:45:00'),
(3, 25, '2026-04-27 07:00:00', NULL, '/uploads/attendance_photos/photo_1234.jpg', '192.168.1.102', '2026-04-27 07:00:00'),
(4, 26, '2026-04-27 07:15:00', '2026-04-27 09:00:00', '/uploads/attendance_photos/photo_5678.jpg', '192.168.1.103', '2026-04-27 07:15:00'),
(5, 1, '2026-04-26 06:30:00', '2026-04-26 08:30:00', NULL, '192.168.1.100', '2026-04-26 06:30:00'),
(6, 3, '2026-04-26 06:45:00', '2026-04-26 08:15:00', NULL, '192.168.1.101', '2026-04-26 06:45:00'),
(7, 25, '2026-04-26 07:00:00', '2026-04-26 09:00:00', NULL, '192.168.1.102', '2026-04-26 07:00:00'),
(8, 26, '2026-04-26 07:15:00', '2026-04-26 09:00:00', NULL, '192.168.1.103', '2026-04-26 07:15:00');

-- ============================================================================
-- SAMPLE DATA: admin_users (1 admin user)
-- NOTE: Password hash is: password_hash('admin123', PASSWORD_BCRYPT)
-- ============================================================================
INSERT INTO `admin_users` (`id`, `username`, `email`, `password_hash`, `role`, `last_login`, `created_at`, `updated_at`) VALUES
(1, 'admin', 'admin@example.com', '$2y$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcg7b3XeKeUxWdeS86E36DxQ6uC', 'admin', '2026-04-27 12:00:00', '2026-04-19 10:00:00', '2026-04-27 12:00:00');

-- ============================================================================
-- SAMPLE DATA: member_sequence (initialization)
-- ============================================================================
INSERT INTO `member_sequence` (`id`, `next_member_number`) VALUES
(1, 5);

-- ============================================================================
-- AUTO_INCREMENT values
-- ============================================================================
ALTER TABLE `members` AUTO_INCREMENT=27;
ALTER TABLE `attendance` AUTO_INCREMENT=9;
ALTER TABLE `admin_users` AUTO_INCREMENT=2;
ALTER TABLE `rate_limit_cache` AUTO_INCREMENT=1;

-- ============================================================================
-- DATABASE SETUP COMPLETE
-- ============================================================================
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET CHARACTER_SET_CONNECTION=@OLD_COLLATION_CONNECTION */;

-- ============================================================================
-- VERIFICATION QUERIES (run these after import to verify)
-- ============================================================================
-- SELECT COUNT(*) as members FROM members;           -- Should show: 4
-- SELECT COUNT(*) as attendance FROM attendance;     -- Should show: 8
-- SELECT COUNT(*) as admins FROM admin_users;        -- Should show: 1
-- SELECT * FROM member_sequence;                     -- Should show: id=1, next_member_number=5
