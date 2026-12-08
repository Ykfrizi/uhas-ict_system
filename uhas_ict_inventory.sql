-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 08, 2026 at 01:09 PM
-- Server version: 10.11.19-MariaDB
-- PHP Version: 8.3.37

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `uhas_ict_inventory`
--

-- --------------------------------------------------------

--
-- Table structure for table `academic_levels`
--

CREATE TABLE `academic_levels` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(50) NOT NULL,
  `sort_order` smallint(5) UNSIGNED NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `academic_levels`
--

INSERT INTO `academic_levels` (`id`, `name`, `sort_order`, `is_active`) VALUES
(1, 'Level 100', 100, 1),
(2, 'Level 200', 200, 1),
(3, 'Level 300', 300, 1),
(4, 'Level 400', 400, 1);

-- --------------------------------------------------------

--
-- Table structure for table `audit_logs`
--

CREATE TABLE `audit_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `action` varchar(100) NOT NULL,
  `entity_type` varchar(100) NOT NULL,
  `entity_id` bigint(20) UNSIGNED DEFAULT NULL,
  `details` longtext DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `bookings`
--

CREATE TABLE `bookings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `booking_reference` varchar(40) NOT NULL,
  `requester_id` bigint(20) UNSIGNED NOT NULL,
  `status` enum('pending','approved','rejected','cancelled','ready_for_collection','issued','return_requested','returned','overdue','completed') NOT NULL DEFAULT 'pending',
  `booking_date` date NOT NULL,
  `collection_at` datetime NOT NULL,
  `expected_return_at` datetime NOT NULL,
  `location` varchar(255) NOT NULL DEFAULT '',
  `purpose` varchar(500) NOT NULL,
  `additional_notes` text DEFAULT NULL,
  `decided_by` bigint(20) UNSIGNED DEFAULT NULL,
  `decided_at` datetime DEFAULT NULL,
  `decision_reason` varchar(500) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ;

--
-- Dumping data for table `bookings`
--

INSERT INTO `bookings` (`id`, `booking_reference`, `requester_id`, `status`, `booking_date`, `collection_at`, `expected_return_at`, `location`, `purpose`, `additional_notes`, `decided_by`, `decided_at`, `decision_reason`, `created_at`, `updated_at`) VALUES
(3, 'BK-E2A8CAE3-2703-4914-8063-5308203644FD', 2, 'approved', '2026-12-07', '2026-12-07 15:49:00', '2026-12-07 16:00:00', 'SBBS', 'lectuers', NULL, 1, '2026-12-07 15:43:25', NULL, '2026-12-07 15:40:42', '2026-12-07 15:43:25');

-- --------------------------------------------------------

--
-- Table structure for table `booking_classes`
--

CREATE TABLE `booking_classes` (
  `booking_id` bigint(20) UNSIGNED NOT NULL,
  `class_group_id` bigint(20) UNSIGNED NOT NULL,
  `course_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `booking_items`
--

CREATE TABLE `booking_items` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `booking_id` bigint(20) UNSIGNED NOT NULL,
  `equipment_id` bigint(20) UNSIGNED NOT NULL,
  `quantity` int(10) UNSIGNED NOT NULL,
  `issued_quantity` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `returned_quantity` int(10) UNSIGNED NOT NULL DEFAULT 0
) ;

--
-- Dumping data for table `booking_items`
--

INSERT INTO `booking_items` (`id`, `booking_id`, `equipment_id`, `quantity`, `issued_quantity`, `returned_quantity`) VALUES
(3, 3, 1, 1, 0, 0);

-- --------------------------------------------------------

--
-- Table structure for table `class_groups`
--

CREATE TABLE `class_groups` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `programme_id` bigint(20) UNSIGNED NOT NULL,
  `academic_level_id` bigint(20) UNSIGNED NOT NULL,
  `course_id` bigint(20) UNSIGNED NOT NULL,
  `group_name` varchar(80) NOT NULL,
  `academic_year` varchar(20) NOT NULL,
  `semester` varchar(30) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `courses`
--

CREATE TABLE `courses` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `department_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(180) NOT NULL,
  `code` varchar(40) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `departments`
--

CREATE TABLE `departments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `school_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(150) NOT NULL,
  `code` varchar(30) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `departments`
--

INSERT INTO `departments` (`id`, `school_id`, `name`, `code`, `created_at`) VALUES
(1, 1, 'Basic Medical Sciences', 'SOM-BMS', '2026-12-07 10:13:10'),
(2, 1, 'Microbiology and Immunology', 'SOM-MI', '2026-12-07 10:13:10'),
(3, 1, 'Pathology', 'SOM-PATH', '2026-12-07 10:13:10'),
(4, 1, 'Pharmacology', 'SOM-PHARM', '2026-12-07 10:13:10'),
(5, 1, 'Anaesthesia and Critical Care', 'SOM-ACC', '2026-12-07 10:13:10'),
(6, 1, 'Community Health', 'SOM-CH', '2026-12-07 10:13:10'),
(7, 1, 'Eye, Ear, Nose, and Throat (EENT)', 'SOM-EENT', '2026-12-07 10:13:10'),
(8, 1, 'Internal Medicine and Therapeutics', 'SOM-IMT', '2026-12-07 10:13:10'),
(9, 1, 'Obstetrics and Gynaecology', 'SOM-OBG', '2026-12-07 10:13:10'),
(10, 1, 'Paediatrics and Child Health', 'SOM-PCH', '2026-12-07 10:13:10'),
(11, 1, 'Psychological Medicine and Mental Health', 'SOM-PMMH', '2026-12-07 10:13:10'),
(12, 1, 'Radiology', 'SOM-RAD', '2026-12-07 10:13:10'),
(13, 1, 'Surgery', 'SOM-SURG', '2026-12-07 10:13:10'),
(14, 2, 'Pharmaceutical Chemistry', 'SOP-PCHEM', '2026-12-07 10:13:10'),
(15, 2, 'Pharmaceutical Microbiology', 'SOP-PMICRO', '2026-12-07 10:13:10'),
(16, 2, 'Pharmaceutics', 'SOP-PHARM', '2026-12-07 10:13:10'),
(17, 2, 'Pharmacognosy and Herbal Medicine', 'SOP-PHM', '2026-12-07 10:13:10'),
(18, 2, 'Pharmacology and Toxicology', 'SOP-PTOX', '2026-12-07 10:13:10'),
(19, 2, 'Pharmacy Practice', 'SOP-PRACT', '2026-12-07 10:13:10'),
(20, 3, 'Basic Sciences', 'SBBS-BASIC', '2026-12-07 10:13:10'),
(21, 3, 'Biomedical Sciences', 'SBBS-BIOMED', '2026-12-07 10:13:10'),
(22, 3, 'General and Liberal Studies', 'SBBS-GLS', '2026-12-07 10:13:10'),
(23, 4, 'Medical Laboratory Sciences', 'SAHS-MLS', '2026-12-07 10:13:10'),
(24, 4, 'Nutrition and Dietetics', 'SAHS-ND', '2026-12-07 10:13:10'),
(25, 4, 'Physiotherapy and Rehabilitation Sciences', 'SAHS-PRS', '2026-12-07 10:13:10'),
(26, 4, 'Orthotics and Prosthetics', 'SAHS-OP', '2026-12-07 10:13:10'),
(27, 4, 'Speech, Language and Hearing Sciences', 'SAHS-SLHS', '2026-12-07 10:13:10'),
(28, 4, 'Medical Imaging (Radiography)', 'SAHS-MI', '2026-12-07 10:13:10'),
(29, 5, 'Epidemiology and Biostatistics', 'FNBSPH-EB', '2026-12-07 10:13:10'),
(30, 5, 'Family and Community Health', 'FNBSPH-FCH', '2026-12-07 10:13:10'),
(31, 5, 'Health Policy, Planning and Management', 'FNBSPH-HPPM', '2026-12-07 10:13:10'),
(32, 5, 'Population and Behavioural Sciences', 'FNBSPH-PBS', '2026-12-07 10:13:10'),
(33, 6, 'Nursing', 'SONAM-N', '2026-12-07 10:13:10'),
(34, 6, 'Midwifery', 'SONAM-M', '2026-12-07 10:13:10'),
(35, 6, 'Public Health Nursing', 'SONAM-PHN', '2026-12-07 10:13:10'),
(36, 6, 'Health Service Administration', 'SONAM-HSA', '2026-12-07 10:13:10'),
(37, 7, 'Adult Oral Health', 'SOD-AOH', '2026-12-07 10:54:24'),
(38, 7, 'Basic and Diagnostic Oral Health Science', 'SOD-BDOHS', '2026-12-07 10:54:24'),
(39, 7, 'Child Oral Health and Orthodontics', 'SOD-COHO', '2026-12-07 10:54:24'),
(40, 7, 'Community Dentistry', 'SOD-CD', '2026-12-07 10:54:24'),
(41, 7, 'Maxillofacial Sciences', 'SOD-MS', '2026-12-07 10:54:24'),
(42, 8, 'Sports and Exercise Medical Sciences', 'SSEM-SEMS', '2026-12-07 10:54:24'),
(43, 8, 'Sports Marketing and Management', 'SSEM-SMM', '2026-12-07 10:54:24'),
(44, 8, 'Sports Nutrition', 'SSEM-SN', '2026-12-07 10:54:24'),
(45, 8, 'Sports Psychology and Rehabilitation', 'SSEM-SPR', '2026-12-07 10:54:24'),
(46, 9, 'Clinical Department', 'ITAM-CD', '2026-12-07 10:54:24'),
(47, 9, 'Complementary & Alternative Medicine', 'ITAM-CAM', '2026-12-07 10:54:24'),
(48, 9, 'Drug Formulation and Development', 'ITAM-DFD', '2026-12-07 10:54:24'),
(49, 9, 'Education and Advocacy', 'ITAM-EA', '2026-12-07 10:54:24'),
(50, 9, 'Natural Product Sourcing', 'ITAM-NPS', '2026-12-07 10:54:24'),
(51, 9, 'Traditional Medicine', 'ITAM-TM', '2026-12-07 10:54:24');

-- --------------------------------------------------------

--
-- Table structure for table `equipment`
--

CREATE TABLE `equipment` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `equipment_name` varchar(180) NOT NULL,
  `asset_tag` varchar(100) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `image_path` varchar(255) DEFAULT NULL,
  `tracking_mode` enum('bulk','individual') NOT NULL DEFAULT 'bulk',
  `total_quantity` int(11) NOT NULL DEFAULT 0,
  `reserved_quantity` int(11) NOT NULL DEFAULT 0,
  `issued_quantity` int(11) NOT NULL DEFAULT 0,
  `damaged_quantity` int(11) NOT NULL DEFAULT 0,
  `maintenance_quantity` int(11) NOT NULL DEFAULT 0,
  `retired_quantity` int(11) NOT NULL DEFAULT 0,
  `available_quantity` int(11) GENERATED ALWAYS AS (`total_quantity` - `reserved_quantity` - `issued_quantity` - `damaged_quantity` - `maintenance_quantity` - `retired_quantity`) STORED,
  `location` varchar(180) DEFAULT NULL,
  `condition_status` enum('new','good','fair','damaged','faulty','under_maintenance','retired') NOT NULL DEFAULT 'good',
  `status` enum('active','maintenance','retired') NOT NULL DEFAULT 'active',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ;

--
-- Dumping data for table `equipment`
--

INSERT INTO `equipment` (`id`, `equipment_name`, `asset_tag`, `description`, `image_path`, `tracking_mode`, `total_quantity`, `reserved_quantity`, `issued_quantity`, `damaged_quantity`, `maintenance_quantity`, `retired_quantity`, `location`, `condition_status`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Projector', NULL, NULL, 'equipment/jI3nPFQIlJyPofvK4d1vLPhrNPqsBKJZImh28X4H.webp', 'bulk', 2, 0, 0, 0, 0, 0, NULL, 'good', 'active', '2026-12-07 11:54:31', '2026-12-07 15:25:28'),
(2, 'VGA cables', NULL, NULL, NULL, 'bulk', 1, 0, 0, 0, 0, 0, NULL, 'good', 'active', '2026-12-07 15:25:13', '2026-12-07 15:25:13');

-- --------------------------------------------------------

--
-- Table structure for table `equipment_transactions`
--

CREATE TABLE `equipment_transactions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `booking_id` bigint(20) UNSIGNED NOT NULL,
  `booking_item_id` bigint(20) UNSIGNED NOT NULL,
  `equipment_unit_id` bigint(20) UNSIGNED DEFAULT NULL,
  `transaction_type` enum('issued','returned','damaged','missing','adjusted') NOT NULL,
  `quantity` int(10) UNSIGNED NOT NULL,
  `condition_before` enum('new','good','fair','damaged','faulty','under_maintenance','retired') DEFAULT NULL,
  `condition_after` enum('new','good','fair','damaged','faulty','under_maintenance','retired') DEFAULT NULL,
  `recorded_by` bigint(20) UNSIGNED NOT NULL,
  `occurred_at` datetime NOT NULL DEFAULT current_timestamp(),
  `remarks` text DEFAULT NULL
) ;

-- --------------------------------------------------------

--
-- Table structure for table `equipment_units`
--

CREATE TABLE `equipment_units` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `equipment_id` bigint(20) UNSIGNED NOT NULL,
  `asset_tag` varchar(100) NOT NULL,
  `unit_status` enum('available','reserved','issued','damaged','under_maintenance','retired','missing') NOT NULL DEFAULT 'available',
  `condition_status` enum('new','good','fair','damaged','faulty','under_maintenance','retired') NOT NULL DEFAULT 'good',
  `qr_code_token` char(36) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `lecturer_profiles`
--

CREATE TABLE `lecturer_profiles` (
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `staff_id` varchar(50) NOT NULL,
  `department_id` bigint(20) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `maintenance_records`
--

CREATE TABLE `maintenance_records` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `equipment_id` bigint(20) UNSIGNED NOT NULL,
  `equipment_unit_id` bigint(20) UNSIGNED DEFAULT NULL,
  `reported_by` bigint(20) UNSIGNED NOT NULL,
  `status` enum('open','in_progress','completed','cancelled') NOT NULL DEFAULT 'open',
  `description` text NOT NULL,
  `started_at` datetime NOT NULL DEFAULT current_timestamp(),
  `completed_at` datetime DEFAULT NULL,
  `remarks` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(180) NOT NULL,
  `message` text NOT NULL,
  `notification_type` varchar(50) NOT NULL,
  `related_booking_id` bigint(20) UNSIGNED DEFAULT NULL,
  `read_at` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `notifications`
--

INSERT INTO `notifications` (`id`, `user_id`, `title`, `message`, `notification_type`, `related_booking_id`, `read_at`, `created_at`) VALUES
(6, 2, 'Booking request submitted', 'Your request BK-E2A8CAE3-2703-4914-8063-5308203644FD is awaiting review.', 'booking_submitted', 3, NULL, '2026-12-07 15:40:42'),
(7, 2, 'Congratulations! Booking approved', 'Congratulations! Your request BK-E2A8CAE3-2703-4914-8063-5308203644FD has been approved. You can collect the equipment at the scheduled time.', 'booking_approved', 3, NULL, '2026-12-07 15:43:25');

-- --------------------------------------------------------

--
-- Table structure for table `programmes`
--

CREATE TABLE `programmes` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `department_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(180) NOT NULL,
  `code` varchar(40) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `schools`
--

CREATE TABLE `schools` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(150) NOT NULL,
  `code` varchar(30) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `schools`
--

INSERT INTO `schools` (`id`, `name`, `code`, `created_at`) VALUES
(1, 'School of Medicine', 'SOM', '2026-12-07 10:13:10'),
(2, 'School of Pharmacy', 'SOP', '2026-12-07 10:13:10'),
(3, 'School of Basic and Biomedical Sciences', 'SBBS', '2026-12-07 10:13:10'),
(4, 'School of Allied Health Sciences', 'SAHS', '2026-12-07 10:13:10'),
(5, 'Fred N. Binka School of Public Health', 'FNBSPH', '2026-12-07 10:13:10'),
(6, 'School of Nursing and Midwifery', 'SONAM', '2026-12-07 10:13:10'),
(7, 'School of Dentistry', 'SOD', '2026-12-07 10:54:24'),
(8, 'School of Sports and Exercise Medicine', 'SSEM', '2026-12-07 10:54:24'),
(9, 'Institute of Traditional and Alternative Medicine', 'ITAM', '2026-12-07 10:54:24');

-- --------------------------------------------------------

--
-- Table structure for table `student_courses`
--

CREATE TABLE `student_courses` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `student_id` bigint(20) UNSIGNED NOT NULL,
  `course_id` bigint(20) UNSIGNED NOT NULL,
  `class_group_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `student_profiles`
--

CREATE TABLE `student_profiles` (
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `index_number` varchar(50) NOT NULL,
  `school_id` bigint(20) UNSIGNED DEFAULT NULL,
  `department_id` bigint(20) UNSIGNED DEFAULT NULL,
  `programme_id` bigint(20) UNSIGNED DEFAULT NULL,
  `academic_level_id` bigint(20) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `student_profiles`
--

INSERT INTO `student_profiles` (`user_id`, `index_number`, `school_id`, `department_id`, `programme_id`, `academic_level_id`) VALUES
(2, '233943348', 1, 13, NULL, 2);

-- --------------------------------------------------------

--
-- Table structure for table `system_settings`
--

CREATE TABLE `system_settings` (
  `setting_key` varchar(100) NOT NULL,
  `setting_value` text NOT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `role` enum('student','lecturer','ict_officer','administrator') NOT NULL,
  `full_name` varchar(180) NOT NULL,
  `email` varchar(254) NOT NULL,
  `phone` varchar(30) DEFAULT NULL,
  `password_hash` varchar(255) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `role`, `full_name`, `email`, `phone`, `password_hash`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'administrator', 'System Administrator', 'admin@example.com', NULL, '$2y$12$Gxt849GmRNamUjuN0exT.O/lpqKJJpN/P349MuhfgqWAozK4hMGqC', 1, '2026-12-07 10:13:12', '2026-12-07 10:13:12'),
(2, 'student', 'Bless Axame', 'yungkingfrizi@gmail.com', 'yungkingfrizi@gmail.com', '$2y$12$Uezb3bB4x9vOwmvhAgIVcOlCvMogh2c6QCBDuDb18n9dNRe3GzNcG', 1, '2026-12-07 11:25:20', '2026-12-07 11:25:20');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `academic_levels`
--
ALTER TABLE `academic_levels`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_academic_levels_name` (`name`),
  ADD UNIQUE KEY `uq_academic_levels_sort_order` (`sort_order`);

--
-- Indexes for table `audit_logs`
--
ALTER TABLE `audit_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ix_audit_logs_user_date` (`user_id`,`created_at`),
  ADD KEY `ix_audit_logs_entity` (`entity_type`,`entity_id`,`created_at`);

--
-- Indexes for table `bookings`
--
ALTER TABLE `bookings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_bookings_reference` (`booking_reference`),
  ADD KEY `ix_bookings_requester_status` (`requester_id`,`status`),
  ADD KEY `ix_bookings_status_collection` (`status`,`collection_at`),
  ADD KEY `ix_bookings_return_at` (`expected_return_at`,`status`),
  ADD KEY `ix_bookings_decided_by` (`decided_by`);

--
-- Indexes for table `booking_classes`
--
ALTER TABLE `booking_classes`
  ADD PRIMARY KEY (`booking_id`,`class_group_id`),
  ADD KEY `ix_booking_classes_course` (`course_id`),
  ADD KEY `fk_booking_classes_group` (`class_group_id`);

--
-- Indexes for table `booking_items`
--
ALTER TABLE `booking_items`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_booking_items_equipment` (`booking_id`,`equipment_id`),
  ADD KEY `ix_booking_items_equipment` (`equipment_id`);

--
-- Indexes for table `class_groups`
--
ALTER TABLE `class_groups`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_class_groups_course_term` (`programme_id`,`academic_level_id`,`course_id`,`group_name`,`academic_year`,`semester`),
  ADD KEY `ix_class_groups_level` (`academic_level_id`),
  ADD KEY `fk_class_groups_course` (`course_id`);

--
-- Indexes for table `courses`
--
ALTER TABLE `courses`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_courses_code` (`code`),
  ADD KEY `ix_courses_department_name` (`department_id`,`name`);

--
-- Indexes for table `departments`
--
ALTER TABLE `departments`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_departments_school_name` (`school_id`,`name`),
  ADD UNIQUE KEY `uq_departments_code` (`code`);

--
-- Indexes for table `equipment`
--
ALTER TABLE `equipment`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_equipment_asset_tag` (`asset_tag`),
  ADD KEY `ix_equipment_name` (`equipment_name`);

--
-- Indexes for table `equipment_transactions`
--
ALTER TABLE `equipment_transactions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ix_transactions_booking_date` (`booking_id`,`occurred_at`),
  ADD KEY `ix_transactions_item` (`booking_item_id`),
  ADD KEY `ix_transactions_unit` (`equipment_unit_id`),
  ADD KEY `ix_transactions_recorded_by` (`recorded_by`);

--
-- Indexes for table `equipment_units`
--
ALTER TABLE `equipment_units`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_equipment_units_asset_tag` (`asset_tag`),
  ADD UNIQUE KEY `uq_equipment_units_qr_token` (`qr_code_token`),
  ADD KEY `ix_equipment_units_equipment_status` (`equipment_id`,`unit_status`);

--
-- Indexes for table `lecturer_profiles`
--
ALTER TABLE `lecturer_profiles`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `uq_lecturer_profiles_staff` (`staff_id`),
  ADD KEY `ix_lecturer_profiles_department` (`department_id`);

--
-- Indexes for table `maintenance_records`
--
ALTER TABLE `maintenance_records`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ix_maintenance_equipment_status` (`equipment_id`,`status`),
  ADD KEY `ix_maintenance_unit` (`equipment_unit_id`),
  ADD KEY `ix_maintenance_reporter` (`reported_by`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ix_notifications_user_read` (`user_id`,`read_at`,`created_at`),
  ADD KEY `ix_notifications_booking` (`related_booking_id`);

--
-- Indexes for table `programmes`
--
ALTER TABLE `programmes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_programmes_department_name` (`department_id`,`name`),
  ADD UNIQUE KEY `uq_programmes_code` (`code`);

--
-- Indexes for table `schools`
--
ALTER TABLE `schools`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_schools_name` (`name`),
  ADD UNIQUE KEY `uq_schools_code` (`code`);

--
-- Indexes for table `student_courses`
--
ALTER TABLE `student_courses`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_student_courses_membership` (`student_id`,`course_id`,`class_group_id`),
  ADD KEY `ix_student_courses_course` (`course_id`),
  ADD KEY `fk_student_courses_class_group` (`class_group_id`);

--
-- Indexes for table `student_profiles`
--
ALTER TABLE `student_profiles`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `uq_student_profiles_index` (`index_number`),
  ADD KEY `ix_student_profiles_department` (`department_id`),
  ADD KEY `ix_student_profiles_programme` (`programme_id`),
  ADD KEY `ix_student_profiles_level` (`academic_level_id`),
  ADD KEY `fk_student_profiles_school` (`school_id`);

--
-- Indexes for table `system_settings`
--
ALTER TABLE `system_settings`
  ADD PRIMARY KEY (`setting_key`),
  ADD KEY `ix_system_settings_updated_by` (`updated_by`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_users_email` (`email`),
  ADD KEY `ix_users_role_active` (`role`,`is_active`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `academic_levels`
--
ALTER TABLE `academic_levels`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `audit_logs`
--
ALTER TABLE `audit_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `bookings`
--
ALTER TABLE `bookings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `booking_items`
--
ALTER TABLE `booking_items`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `class_groups`
--
ALTER TABLE `class_groups`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `courses`
--
ALTER TABLE `courses`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `departments`
--
ALTER TABLE `departments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=52;

--
-- AUTO_INCREMENT for table `equipment`
--
ALTER TABLE `equipment`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `equipment_transactions`
--
ALTER TABLE `equipment_transactions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `equipment_units`
--
ALTER TABLE `equipment_units`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `maintenance_records`
--
ALTER TABLE `maintenance_records`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `programmes`
--
ALTER TABLE `programmes`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `schools`
--
ALTER TABLE `schools`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `student_courses`
--
ALTER TABLE `student_courses`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `audit_logs`
--
ALTER TABLE `audit_logs`
  ADD CONSTRAINT `fk_audit_logs_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `bookings`
--
ALTER TABLE `bookings`
  ADD CONSTRAINT `fk_bookings_decider` FOREIGN KEY (`decided_by`) REFERENCES `users` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_bookings_requester` FOREIGN KEY (`requester_id`) REFERENCES `users` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `booking_classes`
--
ALTER TABLE `booking_classes`
  ADD CONSTRAINT `fk_booking_classes_booking` FOREIGN KEY (`booking_id`) REFERENCES `bookings` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_booking_classes_course` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_booking_classes_group` FOREIGN KEY (`class_group_id`) REFERENCES `class_groups` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `booking_items`
--
ALTER TABLE `booking_items`
  ADD CONSTRAINT `fk_booking_items_booking` FOREIGN KEY (`booking_id`) REFERENCES `bookings` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_booking_items_equipment` FOREIGN KEY (`equipment_id`) REFERENCES `equipment` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `class_groups`
--
ALTER TABLE `class_groups`
  ADD CONSTRAINT `fk_class_groups_course` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_class_groups_level` FOREIGN KEY (`academic_level_id`) REFERENCES `academic_levels` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_class_groups_programme` FOREIGN KEY (`programme_id`) REFERENCES `programmes` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `courses`
--
ALTER TABLE `courses`
  ADD CONSTRAINT `fk_courses_department` FOREIGN KEY (`department_id`) REFERENCES `departments` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `departments`
--
ALTER TABLE `departments`
  ADD CONSTRAINT `fk_departments_school` FOREIGN KEY (`school_id`) REFERENCES `schools` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `equipment_transactions`
--
ALTER TABLE `equipment_transactions`
  ADD CONSTRAINT `fk_transactions_booking` FOREIGN KEY (`booking_id`) REFERENCES `bookings` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_transactions_booking_item` FOREIGN KEY (`booking_item_id`) REFERENCES `booking_items` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_transactions_recorder` FOREIGN KEY (`recorded_by`) REFERENCES `users` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_transactions_unit` FOREIGN KEY (`equipment_unit_id`) REFERENCES `equipment_units` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `equipment_units`
--
ALTER TABLE `equipment_units`
  ADD CONSTRAINT `fk_equipment_units_equipment` FOREIGN KEY (`equipment_id`) REFERENCES `equipment` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `lecturer_profiles`
--
ALTER TABLE `lecturer_profiles`
  ADD CONSTRAINT `fk_lecturer_profiles_department` FOREIGN KEY (`department_id`) REFERENCES `departments` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_lecturer_profiles_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `maintenance_records`
--
ALTER TABLE `maintenance_records`
  ADD CONSTRAINT `fk_maintenance_equipment` FOREIGN KEY (`equipment_id`) REFERENCES `equipment` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_maintenance_reporter` FOREIGN KEY (`reported_by`) REFERENCES `users` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_maintenance_unit` FOREIGN KEY (`equipment_unit_id`) REFERENCES `equipment_units` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `notifications`
--
ALTER TABLE `notifications`
  ADD CONSTRAINT `fk_notifications_booking` FOREIGN KEY (`related_booking_id`) REFERENCES `bookings` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_notifications_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `programmes`
--
ALTER TABLE `programmes`
  ADD CONSTRAINT `fk_programmes_department` FOREIGN KEY (`department_id`) REFERENCES `departments` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `student_courses`
--
ALTER TABLE `student_courses`
  ADD CONSTRAINT `fk_student_courses_class_group` FOREIGN KEY (`class_group_id`) REFERENCES `class_groups` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_student_courses_course` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_student_courses_student` FOREIGN KEY (`student_id`) REFERENCES `student_profiles` (`user_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `student_profiles`
--
ALTER TABLE `student_profiles`
  ADD CONSTRAINT `fk_student_profiles_department` FOREIGN KEY (`department_id`) REFERENCES `departments` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_student_profiles_level` FOREIGN KEY (`academic_level_id`) REFERENCES `academic_levels` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_student_profiles_programme` FOREIGN KEY (`programme_id`) REFERENCES `programmes` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_student_profiles_school` FOREIGN KEY (`school_id`) REFERENCES `schools` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_student_profiles_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `system_settings`
--
ALTER TABLE `system_settings`
  ADD CONSTRAINT `fk_system_settings_user` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
