-- ============================================================================
-- GYM ATTENDANCE SYSTEM - Production Database Schema
-- ============================================================================
-- Created: 2026-04-29
-- Purpose: Complete database structure with security & best practices
-- ============================================================================

-- ============================================================================
-- TABLE 1: members
-- ============================================================================
CREATE TABLE IF NOT EXISTS `members` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `member_code` varchar(30) NOT NULL,
  `qr_token` varchar(64) NOT NULL,
  `full_name` varchar(120) NOT NULL,
  `email` varchar(160),
  `gender` enum('male','female','other','prefer_not_say') DEFAULT 'prefer_not_say',
  `phone` varchar(20),
  `photo_path` varchar(255),
  `qr_payload` longtext,
  `membership_end_date` date NOT NULL,
  `status` enum('active', 'inactive', 'expired') DEFAULT 'active',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_member_code` (`member_code`),
  UNIQUE KEY `uk_qr_token` (`qr_token`),
  KEY `idx_membership_end_date` (`membership_end_date`),
  KEY `idx_full_name` (`full_name`),
  KEY `idx_status` (`status`),
  KEY `idx_email` (`email`),
  KEY `idx_created_at` (`created_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================================================
-- TABLE 2: attendance_logs
-- ============================================================================
CREATE TABLE IF NOT EXISTS `attendance_logs` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `member_id` int UNSIGNED NOT NULL,
  `qr_token` varchar(64) NOT NULL,
  `check_in_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `check_out_time` datetime,
  `device_info` json,
  `ip_address` varchar(45),
  `status` enum('checked_in', 'checked_out', 'canceled') DEFAULT 'checked_in',
  `notes` text,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_member_id` (`member_id`),
  KEY `idx_qr_token` (`qr_token`),
  KEY `idx_check_in_time` (`check_in_time`),
  KEY `idx_status` (`status`),
  FOREIGN KEY (`member_id`) REFERENCES `members`(`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================================================
-- TABLE 3: users (Admin/Staff)
-- ============================================================================
CREATE TABLE IF NOT EXISTS `users` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `username` varchar(60) NOT NULL UNIQUE,
  `email` varchar(160) NOT NULL UNIQUE,
  `password_hash` varchar(255) NOT NULL,
  `full_name` varchar(120),
  `role` enum('admin', 'staff', 'viewer') DEFAULT 'staff',
  `phone` varchar(20),
  `last_login` datetime,
  `status` enum('active', 'inactive') DEFAULT 'active',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_username` (`username`),
  UNIQUE KEY `uk_email` (`email`),
  KEY `idx_role` (`role`),
  KEY `idx_status` (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================================================
-- TABLE 4: sessions (User Sessions for Auth)
-- ============================================================================
CREATE TABLE IF NOT EXISTS `sessions` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` int UNSIGNED NOT NULL,
  `session_token` varchar(255) NOT NULL UNIQUE,
  `ip_address` varchar(45),
  `user_agent` text,
  `expires_at` datetime NOT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `last_activity` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_session_token` (`session_token`),
  KEY `idx_user_id` (`user_id`),
  KEY `idx_expires_at` (`expires_at`),
  FOREIGN KEY (`user_id`) REFERENCES `users`(`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================================================
-- TABLE 5: audit_logs (Security & Compliance)
-- ============================================================================
CREATE TABLE IF NOT EXISTS `audit_logs` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` int UNSIGNED,
  `action` varchar(100) NOT NULL,
  `entity_type` varchar(50),
  `entity_id` int UNSIGNED,
  `changes` json,
  `ip_address` varchar(45),
  `user_agent` text,
  `status` enum('success', 'failed') DEFAULT 'success',
  `details` text,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_user_id` (`user_id`),
  KEY `idx_action` (`action`),
  KEY `idx_entity_type` (`entity_type`),
  KEY `idx_created_at` (`created_at`),
  FOREIGN KEY (`user_id`) REFERENCES `users`(`id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================================================
-- TABLE 6: api_keys (For API Authentication)
-- ============================================================================
CREATE TABLE IF NOT EXISTS `api_keys` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` int UNSIGNED NOT NULL,
  `api_key` varchar(255) NOT NULL UNIQUE,
  `api_secret` varchar(255) NOT NULL,
  `name` varchar(120),
  `scopes` json,
  `last_used_at` datetime,
  `expires_at` datetime,
  `status` enum('active', 'inactive', 'revoked') DEFAULT 'active',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_api_key` (`api_key`),
  KEY `idx_user_id` (`user_id`),
  KEY `idx_status` (`status`),
  FOREIGN KEY (`user_id`) REFERENCES `users`(`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================================================
-- TABLE 7: rate_limit_tracking
-- ============================================================================
CREATE TABLE IF NOT EXISTS `rate_limit_tracking` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `ip_address` varchar(45) NOT NULL,
  `endpoint` varchar(255) NOT NULL,
  `request_count` int UNSIGNED DEFAULT 0,
  `window_start` datetime NOT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_ip_endpoint` (`ip_address`, `endpoint`),
  KEY `idx_window_start` (`window_start`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================================================
-- INDEX MAINTENANCE & OPTIMIZATION
-- ============================================================================

-- Cleanup old sessions (older than 30 days)
CREATE EVENT IF NOT EXISTS cleanup_expired_sessions
ON SCHEDULE EVERY 1 DAY
DO DELETE FROM `sessions` WHERE `expires_at` < NOW();

-- Cleanup old rate limit records
CREATE EVENT IF NOT EXISTS cleanup_rate_limits
ON SCHEDULE EVERY 1 HOUR
DO DELETE FROM `rate_limit_tracking` WHERE `window_start` < DATE_SUB(NOW(), INTERVAL 1 DAY);

-- ============================================================================
-- VIEWS FOR COMMON QUERIES
-- ============================================================================

-- Active Members View
CREATE OR REPLACE VIEW `active_members` AS
SELECT * FROM `members`
WHERE `status` = 'active' AND `membership_end_date` >= CURDATE();

-- Today's Attendance View
CREATE OR REPLACE VIEW `today_attendance` AS
SELECT
  m.`id`,
  m.`member_code`,
  m.`full_name`,
  al.`check_in_time`,
  al.`check_out_time`,
  al.`status`
FROM `members` m
LEFT JOIN `attendance_logs` al ON m.`id` = al.`member_id`
WHERE DATE(al.`check_in_time`) = CURDATE();

-- ============================================================================
-- SECURITY NOTES
-- ============================================================================
-- 1. Always hash passwords using bcrypt/argon2 in your application
-- 2. Sanitize all user inputs to prevent SQL injection
-- 3. Use prepared statements in your code
-- 4. Enable SSL/HTTPS for all connections
-- 5. Implement rate limiting at application level
-- 6. Validate all API requests with api_keys
-- 7. Log all audit events for compliance
-- 8. Regular database backups required
-- ============================================================================
