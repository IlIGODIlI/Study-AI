-- Study-AI Database Schema Initialization
-- MySQL/MariaDB compatible database setup script.

CREATE DATABASE IF NOT EXISTS `ai_study_planner`;
USE `ai_study_planner`;

-- 1. Subjects Table: Stores user course metadata and scoring performance
CREATE TABLE IF NOT EXISTS `subjects` (
    `id` INT AUTO_INCREMENT PRIMARY KEY,
    `name` VARCHAR(100) NOT NULL,
    `difficulty` INT DEFAULT 3 CHECK (`difficulty` BETWEEN 1 AND 5),
    `mastery_score` INT DEFAULT 0 CHECK (`mastery_score` BETWEEN 0 AND 100),
    `accuracy` DECIMAL(5,2) DEFAULT 0.00 CHECK (`accuracy` BETWEEN 0.00 AND 100.00),
    `exam_date` DATE NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 2. Study Sessions Table: Stores daily study session logs for tracking consistency
-- CRITICAL FIX: Column renamed from 'hours_spent' (incorrect in GUIDE) to 'hours' to match servlet queries.
CREATE TABLE IF NOT EXISTS `study_sessions` (
    `id` INT AUTO_INCREMENT PRIMARY KEY,
    `study_date` DATE UNIQUE DEFAULT (CURRENT_DATE),
    `hours` DECIMAL(4,2) NOT NULL DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Seed Today's Log
-- Since the application performs only an UPDATE query when saving daily hours, 
-- a record for the current date must exist. This seed statement ensures a starting point.
INSERT INTO `study_sessions` (`study_date`, `hours`) 
VALUES (CURRENT_DATE(), 0.00)
ON DUPLICATE KEY UPDATE `hours` = `hours`;
