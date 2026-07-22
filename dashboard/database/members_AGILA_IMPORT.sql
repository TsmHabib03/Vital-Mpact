-- ============================================================================
-- Gym Attendance Members Data Import
-- For: jaudianhBaXl_gym_attendance_db (or gym_attendance_db)
-- ============================================================================

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

-- ============================================================================
-- First, create the members table if it doesn't exist
-- ============================================================================
CREATE TABLE IF NOT EXISTS `members` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `member_code` varchar(30) NOT NULL UNIQUE,
  `qr_token` varchar(64) NOT NULL UNIQUE,
  `full_name` varchar(120) NOT NULL,
  `email` varchar(160),
  `gender` enum('male','female','other','prefer_not_say') DEFAULT 'prefer_not_say',
  `photo_path` varchar(255),
  `qr_payload` longtext,
  `membership_end_date` date NOT NULL,
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_membership_end_date` (`membership_end_date`),
  KEY `idx_full_name` (`full_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================================================
-- Insert sample members data
-- ============================================================================
INSERT INTO `members` (`id`, `member_code`, `qr_token`, `full_name`, `email`, `gender`, `photo_path`, `qr_payload`, `membership_end_date`, `created_at`, `updated_at`) VALUES
(1, 'REP-000001', '7a3f24c89e4a6341db1fce863118a00f3f96a7150b542417', 'Juan Dela Cruz', 'juan@example.com', 'male', NULL, '{\"v\": 1, \"type\": \"gym_member\", \"email\": \"juan@example.com\", \"gender\": \"male\", \"qr_token\": \"7a3f24c89e4a6341db1fce863118a00f3f96a7150b542417\", \"full_name\": \"Juan Dela Cruz\", \"photo_path\": null, \"member_code\": \"REP-000001\"}', '2026-05-29', '2026-04-19 13:56:15', '2026-04-27 18:55:19'),
(3, 'REP-000002', 'f15ad3a7df0131d9bdb30aaf8cd9f1f8cb14859cd2e6759b', 'Pedro Reyes', 'pedro@example.com', 'male', NULL, '{\"v\": 1, \"type\": \"gym_member\", \"email\": \"pedro@example.com\", \"gender\": \"male\", \"qr_token\": \"f15ad3a7df0131d9bdb30aaf8cd9f1f8cb14859cd2e6759b\", \"full_name\": \"Pedro Reyes\", \"photo_path\": null, \"member_code\": \"REP-000002\"}', '2026-05-14', '2026-04-19 13:56:15', '2026-04-27 18:55:19'),
(25, 'REP-000003', '705c1ad7b09e7813d94fab6e6cecfff7813a71b7d18184bc', 'Habib Jaudian', 'jaudianhabib879@gmail.com', 'male', '/uploads/member_photos/member_5754c75ff60b4a8d0669.jpg', '{\"v\": 1, \"type\": \"gym_member\", \"email\": \"jaudianhabib879@gmail.com\", \"gender\": \"male\", \"qr_token\": \"705c1ad7b09e7813d94fab6e6cecfff7813a71b7d18184bc\", \"full_name\": \"Habib Jaudian\", \"photo_path\": \"/uploads/member_photos/member_5754c75ff60b4a8d0669.jpg\", \"member_code\": \"REP-000003\", \"generated_at\": \"2026-04-26 19:50:17\", \"membership_end_date\": \"2026-05-29\"}', '2026-05-29', '2026-04-26 19:50:17', '2026-04-27 18:55:19'),
(26, 'REP-000004', '22d85e5f6e8e519634c804bd1daa04120a1c8ac173265b91', 'Rep Core', NULL, 'male', '/uploads/member_photos/member_0739a3ccb236eb9508d0.png', '{\"v\": 1, \"type\": \"gym_member\", \"email\": null, \"gender\": \"male\", \"qr_token\": \"22d85e5f6e8e519634c804bd1daa04120a1c8ac173265b91\", \"full_name\": \"Rep Core\", \"photo_path\": \"/uploads/member_photos/member_0739a3ccb236eb9508d0.png\", \"member_code\": \"REP-000004\", \"generated_at\": \"2026-04-26 20:03:11\", \"membership_end_date\": \"2026-05-26\"}', '2026-05-26', '2026-04-26 20:03:11', '2026-04-27 18:55:19');

-- ============================================================================
-- Update AUTO_INCREMENT for members table
-- ============================================================================
ALTER TABLE `members` AUTO_INCREMENT=27;

-- ============================================================================
-- Complete - all members imported successfully!
-- ============================================================================
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
