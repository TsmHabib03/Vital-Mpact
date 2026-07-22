-- RepCore Fitness - Correct Database Schema for HestiaCP
-- This file contains the CORRECT schema - run this instead of the previous import

-- Drop existing tables (if needed) - BE CAREFUL!
-- Uncomment only if you want to start fresh:
-- DROP TABLE IF EXISTS email_logs;
-- DROP TABLE IF EXISTS audit_logs;
-- DROP TABLE IF EXISTS member_sequence;
-- DROP TABLE IF EXISTS app_settings;
-- DROP TABLE IF EXISTS rate_limits;
-- DROP TABLE IF EXISTS attendance_logs;
-- DROP TABLE IF EXISTS members;
-- DROP TABLE IF EXISTS admins;

-- ============================================================================
-- TABLE 1: ADMINS (Admin/Staff User Accounts)
-- ============================================================================
CREATE TABLE IF NOT EXISTS admins (
  id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  username VARCHAR(60) NOT NULL UNIQUE,
  password_hash VARCHAR(255) NOT NULL,
  created_at DATETIME NOT NULL,
  updated_at DATETIME NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================================================
-- TABLE 2: MEMBERS (Gym Members)
-- ============================================================================
CREATE TABLE IF NOT EXISTS members (
  id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  member_code VARCHAR(30) NOT NULL UNIQUE,
  qr_token VARCHAR(64) NOT NULL UNIQUE,
  full_name VARCHAR(120) NOT NULL,
  email VARCHAR(160) NULL,
  gender ENUM('male', 'female', 'other', 'prefer_not_say') NOT NULL DEFAULT 'prefer_not_say',
  photo_path VARCHAR(255) NULL,
  qr_payload JSON NULL,
  membership_end_date DATE NOT NULL,
  created_at DATETIME NOT NULL,
  updated_at DATETIME NOT NULL,
  INDEX idx_membership_end_date (membership_end_date),
  INDEX idx_full_name (full_name)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================================================
-- TABLE 3: ATTENDANCE_LOGS (Check-in/Check-out Records)
-- ============================================================================
CREATE TABLE IF NOT EXISTS attendance_logs (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  member_id INT UNSIGNED NOT NULL,
  status ENUM('accepted', 'expired_denied', 'duplicate_denied', 'invalid_denied') NOT NULL,
  note VARCHAR(255) NULL,
  ip_address VARCHAR(45) NOT NULL,
  checkin_photo_path VARCHAR(255) NULL,
  scanned_at DATETIME NOT NULL,
  INDEX idx_member_scanned_at (member_id, scanned_at),
  INDEX idx_status_scanned_at (status, scanned_at),
  CONSTRAINT fk_attendance_member FOREIGN KEY (member_id) REFERENCES members(id) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================================================
-- TABLE 4: RATE_LIMITS (Login/API Rate Limiting)
-- ============================================================================
CREATE TABLE IF NOT EXISTS rate_limits (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  action VARCHAR(60) NOT NULL,
  key_hash CHAR(64) NOT NULL,
  attempts INT UNSIGNED NOT NULL,
  window_started_at DATETIME NOT NULL,
  blocked_until DATETIME NULL,
  updated_at DATETIME NOT NULL,
  UNIQUE KEY uq_action_key_hash (action, key_hash),
  INDEX idx_blocked_until (blocked_until)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================================================
-- TABLE 5: APP_SETTINGS (Application Configuration)
-- ============================================================================
CREATE TABLE IF NOT EXISTS app_settings (
  setting_key VARCHAR(100) PRIMARY KEY,
  setting_value TEXT NOT NULL,
  updated_at DATETIME NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================================================
-- TABLE 6: MEMBER_SEQUENCE (Counter for Member Codes)
-- ============================================================================
CREATE TABLE IF NOT EXISTS member_sequence (
  id TINYINT UNSIGNED PRIMARY KEY DEFAULT 1,
  next_member_number INT UNSIGNED NOT NULL DEFAULT 1,
  last_updated DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Insert initial sequence value
INSERT IGNORE INTO member_sequence (id, next_member_number) VALUES (1, 1);

-- ============================================================================
-- TABLE 7: AUDIT_LOGS (Security Audit Trail)
-- ============================================================================
CREATE TABLE IF NOT EXISTS audit_logs (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  admin_id INT UNSIGNED NULL,
  event_type VARCHAR(100) NOT NULL,
  event_context JSON NULL,
  created_at DATETIME NOT NULL,
  INDEX idx_event_type_created_at (event_type, created_at),
  CONSTRAINT fk_audit_admin FOREIGN KEY (admin_id) REFERENCES admins(id) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================================================
-- TABLE 8: EMAIL_LOGS (Email Sending History)
-- ============================================================================
CREATE TABLE IF NOT EXISTS email_logs (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  recipient_email VARCHAR(160) NOT NULL,
  subject_line VARCHAR(255) NOT NULL,
  body_text MEDIUMTEXT NOT NULL,
  was_sent TINYINT(1) NOT NULL,
  error_message TEXT NULL,
  context_json JSON NULL,
  created_at DATETIME NOT NULL,
  INDEX idx_email_logs_created_at (created_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================================================
-- CREATE ADMIN USER (Default)
-- ============================================================================
-- Password: admin123 (bcrypt hash with cost 12)
INSERT IGNORE INTO admins (username, password_hash, created_at, updated_at)
VALUES ('admin', '$2y$12$X4u7kJDvdYLKmX3JvS3rA.hC2XQPe5e5Vz7YQ8bQ5z3KfQ1dQ9bYi', NOW(), NOW());

-- ============================================================================
-- Notes:
-- ============================================================================
-- 1. The admin user has username 'admin' and password 'admin123'
-- 2. Change this password immediately after first login
-- 3. All timestamps use DATETIME format (UTC or server local time)
-- 4. Rate limits use UNIQUE constraint on (action, key_hash) for concurrent safety
-- 5. Membership and scanning logs have indexes for fast queries
