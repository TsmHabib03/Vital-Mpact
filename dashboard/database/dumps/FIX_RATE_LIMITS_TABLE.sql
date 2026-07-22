-- Fix rate_limits table schema for RateLimiter.php
-- This drops and recreates the rate_limits table with the correct columns

DROP TABLE IF EXISTS `rate_limits`;

CREATE TABLE `rate_limits` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `action` varchar(64) NOT NULL COMMENT 'Rate limit action (e.g., login)',
  `key_hash` varchar(64) NOT NULL COMMENT 'SHA256 hash of action|key',
  `attempts` int NOT NULL DEFAULT 0 COMMENT 'Number of attempts in current window',
  `window_started_at` datetime NOT NULL COMMENT 'When the current window started',
  `blocked_until` datetime DEFAULT NULL COMMENT 'When block expires (NULL if not blocked)',
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT 'Last update timestamp',
  UNIQUE KEY `uk_action_key` (`action`, `key_hash`),
  KEY `idx_updated_at` (`updated_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Rate limiting tracking per action and key';
