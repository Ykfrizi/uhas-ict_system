CREATE DATABASE IF NOT EXISTS `uhas_ict_inventory`
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE `uhas_ict_inventory`;

CREATE TABLE IF NOT EXISTS schools (
    id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    name VARCHAR(150) NOT NULL,
    code VARCHAR(30) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (id),
    UNIQUE KEY uq_schools_name (name),
    UNIQUE KEY uq_schools_code (code)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS departments (
    id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    school_id BIGINT UNSIGNED NOT NULL,
    name VARCHAR(150) NOT NULL,
    code VARCHAR(30) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (id),
    UNIQUE KEY uq_departments_school_name (school_id, name),
    UNIQUE KEY uq_departments_code (code),
    CONSTRAINT fk_departments_school
        FOREIGN KEY (school_id) REFERENCES schools (id)
        ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS programmes (
    id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    department_id BIGINT UNSIGNED NOT NULL,
    name VARCHAR(180) NOT NULL,
    code VARCHAR(40) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (id),
    UNIQUE KEY uq_programmes_department_name (department_id, name),
    UNIQUE KEY uq_programmes_code (code),
    CONSTRAINT fk_programmes_department
        FOREIGN KEY (department_id) REFERENCES departments (id)
        ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS academic_levels (
    id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    name VARCHAR(50) NOT NULL,
    sort_order SMALLINT UNSIGNED NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    PRIMARY KEY (id),
    UNIQUE KEY uq_academic_levels_name (name),
    UNIQUE KEY uq_academic_levels_sort_order (sort_order)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS courses (
    id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    department_id BIGINT UNSIGNED NOT NULL,
    name VARCHAR(180) NOT NULL,
    code VARCHAR(40) NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (id),
    UNIQUE KEY uq_courses_code (code),
    KEY ix_courses_department_name (department_id, name),
    CONSTRAINT fk_courses_department
        FOREIGN KEY (department_id) REFERENCES departments (id)
        ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS class_groups (
    id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    programme_id BIGINT UNSIGNED NOT NULL,
    academic_level_id BIGINT UNSIGNED NOT NULL,
    course_id BIGINT UNSIGNED NOT NULL,
    group_name VARCHAR(80) NOT NULL,
    academic_year VARCHAR(20) NOT NULL,
    semester VARCHAR(30) NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    PRIMARY KEY (id),
    UNIQUE KEY uq_class_groups_course_term
        (programme_id, academic_level_id, course_id, group_name, academic_year, semester),
    KEY ix_class_groups_level (academic_level_id),
    CONSTRAINT fk_class_groups_programme
        FOREIGN KEY (programme_id) REFERENCES programmes (id)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_class_groups_level
        FOREIGN KEY (academic_level_id) REFERENCES academic_levels (id)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_class_groups_course
        FOREIGN KEY (course_id) REFERENCES courses (id)
        ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS users (
    id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    role ENUM('student', 'lecturer', 'ict_officer', 'administrator') NOT NULL,
    full_name VARCHAR(180) NOT NULL,
    email VARCHAR(254) NOT NULL,
    phone VARCHAR(30) NULL,
    password_hash VARCHAR(255) NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (id),
    UNIQUE KEY uq_users_email (email),
    KEY ix_users_role_active (role, is_active)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS student_profiles (
    user_id BIGINT UNSIGNED NOT NULL,
    index_number VARCHAR(50) NOT NULL,
    school_id BIGINT UNSIGNED NULL,
    department_id BIGINT UNSIGNED NULL,
    programme_id BIGINT UNSIGNED NULL,
    academic_level_id BIGINT UNSIGNED NULL,
    PRIMARY KEY (user_id),
    UNIQUE KEY uq_student_profiles_index (index_number),
    KEY ix_student_profiles_department (department_id),
    KEY ix_student_profiles_programme (programme_id),
    KEY ix_student_profiles_level (academic_level_id),
    CONSTRAINT fk_student_profiles_user
        FOREIGN KEY (user_id) REFERENCES users (id)
        ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT fk_student_profiles_school
        FOREIGN KEY (school_id) REFERENCES schools (id)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_student_profiles_department
        FOREIGN KEY (department_id) REFERENCES departments (id)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_student_profiles_programme
        FOREIGN KEY (programme_id) REFERENCES programmes (id)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_student_profiles_level
        FOREIGN KEY (academic_level_id) REFERENCES academic_levels (id)
        ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS lecturer_profiles (
    user_id BIGINT UNSIGNED NOT NULL,
    staff_id VARCHAR(50) NOT NULL,
    department_id BIGINT UNSIGNED NULL,
    PRIMARY KEY (user_id),
    UNIQUE KEY uq_lecturer_profiles_staff (staff_id),
    KEY ix_lecturer_profiles_department (department_id),
    CONSTRAINT fk_lecturer_profiles_user
        FOREIGN KEY (user_id) REFERENCES users (id)
        ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT fk_lecturer_profiles_department
        FOREIGN KEY (department_id) REFERENCES departments (id)
        ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS student_courses (
    id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    student_id BIGINT UNSIGNED NOT NULL,
    course_id BIGINT UNSIGNED NOT NULL,
    class_group_id BIGINT UNSIGNED NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (id),
    UNIQUE KEY uq_student_courses_membership (student_id, course_id, class_group_id),
    KEY ix_student_courses_course (course_id),
    CONSTRAINT fk_student_courses_student
        FOREIGN KEY (student_id) REFERENCES student_profiles (user_id)
        ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT fk_student_courses_course
        FOREIGN KEY (course_id) REFERENCES courses (id)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_student_courses_class_group
        FOREIGN KEY (class_group_id) REFERENCES class_groups (id)
        ON UPDATE CASCADE ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS equipment (
    id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    equipment_name VARCHAR(180) NOT NULL,
    asset_tag VARCHAR(100) NULL,
    description TEXT NULL,
    image_path VARCHAR(255) NULL,
    tracking_mode ENUM('bulk', 'individual') NOT NULL DEFAULT 'bulk',
    total_quantity INT NOT NULL DEFAULT 0,
    reserved_quantity INT NOT NULL DEFAULT 0,
    issued_quantity INT NOT NULL DEFAULT 0,
    damaged_quantity INT NOT NULL DEFAULT 0,
    maintenance_quantity INT NOT NULL DEFAULT 0,
    retired_quantity INT NOT NULL DEFAULT 0,
    available_quantity INT GENERATED ALWAYS AS
        (total_quantity - reserved_quantity - issued_quantity - damaged_quantity
         - maintenance_quantity - retired_quantity) STORED,
    location VARCHAR(180) NULL,
    condition_status ENUM(
        'new', 'good', 'fair', 'damaged', 'faulty', 'under_maintenance', 'retired'
    ) NOT NULL DEFAULT 'good',
    status ENUM('active', 'maintenance', 'retired') NOT NULL DEFAULT 'active',
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (id),
    UNIQUE KEY uq_equipment_asset_tag (asset_tag),
    KEY ix_equipment_name (equipment_name),
    CONSTRAINT chk_equipment_quantities_nonnegative CHECK (
        total_quantity >= 0
        AND reserved_quantity >= 0
        AND issued_quantity >= 0
        AND damaged_quantity >= 0
        AND maintenance_quantity >= 0
        AND retired_quantity >= 0
    ),
    CONSTRAINT chk_equipment_quantity_balance CHECK (
        total_quantity >= reserved_quantity + issued_quantity + damaged_quantity
            + maintenance_quantity + retired_quantity
    )
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS equipment_units (
    id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    equipment_id BIGINT UNSIGNED NOT NULL,
    asset_tag VARCHAR(100) NOT NULL,
    unit_status ENUM(
        'available', 'reserved', 'issued', 'damaged', 'under_maintenance', 'retired', 'missing'
    ) NOT NULL DEFAULT 'available',
    condition_status ENUM(
        'new', 'good', 'fair', 'damaged', 'faulty', 'under_maintenance', 'retired'
    ) NOT NULL DEFAULT 'good',
    qr_code_token CHAR(36) NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (id),
    UNIQUE KEY uq_equipment_units_asset_tag (asset_tag),
    UNIQUE KEY uq_equipment_units_qr_token (qr_code_token),
    KEY ix_equipment_units_equipment_status (equipment_id, unit_status),
    CONSTRAINT fk_equipment_units_equipment
        FOREIGN KEY (equipment_id) REFERENCES equipment (id)
        ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS bookings (
    id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    booking_reference VARCHAR(40) NOT NULL,
    requester_id BIGINT UNSIGNED NOT NULL,
    status ENUM(
        'pending', 'approved', 'rejected', 'cancelled', 'ready_for_collection',
        'issued', 'return_requested', 'returned', 'overdue', 'completed'
    ) NOT NULL DEFAULT 'pending',
    booking_date DATE NOT NULL,
    collection_at DATETIME NOT NULL,
    expected_return_at DATETIME NOT NULL,
    location VARCHAR(255) NOT NULL DEFAULT '',
    purpose VARCHAR(500) NOT NULL,
    additional_notes TEXT NULL,
    decided_by BIGINT UNSIGNED NULL,
    decided_at DATETIME NULL,
    decision_reason VARCHAR(500) NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (id),
    UNIQUE KEY uq_bookings_reference (booking_reference),
    KEY ix_bookings_requester_status (requester_id, status),
    KEY ix_bookings_status_collection (status, collection_at),
    KEY ix_bookings_return_at (expected_return_at, status),
    KEY ix_bookings_decided_by (decided_by),
    CONSTRAINT fk_bookings_requester
        FOREIGN KEY (requester_id) REFERENCES users (id)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_bookings_decider
        FOREIGN KEY (decided_by) REFERENCES users (id)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT chk_bookings_time_order CHECK (expected_return_at > collection_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS booking_classes (
    booking_id BIGINT UNSIGNED NOT NULL,
    class_group_id BIGINT UNSIGNED NOT NULL,
    course_id BIGINT UNSIGNED NOT NULL,
    PRIMARY KEY (booking_id, class_group_id),
    KEY ix_booking_classes_course (course_id),
    CONSTRAINT fk_booking_classes_booking
        FOREIGN KEY (booking_id) REFERENCES bookings (id)
        ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT fk_booking_classes_group
        FOREIGN KEY (class_group_id) REFERENCES class_groups (id)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_booking_classes_course
        FOREIGN KEY (course_id) REFERENCES courses (id)
        ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS booking_items (
    id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    booking_id BIGINT UNSIGNED NOT NULL,
    equipment_id BIGINT UNSIGNED NOT NULL,
    quantity INT UNSIGNED NOT NULL,
    issued_quantity INT UNSIGNED NOT NULL DEFAULT 0,
    returned_quantity INT UNSIGNED NOT NULL DEFAULT 0,
    PRIMARY KEY (id),
    UNIQUE KEY uq_booking_items_equipment (booking_id, equipment_id),
    KEY ix_booking_items_equipment (equipment_id),
    CONSTRAINT fk_booking_items_booking
        FOREIGN KEY (booking_id) REFERENCES bookings (id)
        ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT fk_booking_items_equipment
        FOREIGN KEY (equipment_id) REFERENCES equipment (id)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT chk_booking_items_quantities CHECK (
        quantity > 0 AND issued_quantity <= quantity AND returned_quantity <= issued_quantity
    )
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS equipment_transactions (
    id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    booking_id BIGINT UNSIGNED NOT NULL,
    booking_item_id BIGINT UNSIGNED NOT NULL,
    equipment_unit_id BIGINT UNSIGNED NULL,
    transaction_type ENUM('issued', 'returned', 'damaged', 'missing', 'adjusted') NOT NULL,
    quantity INT UNSIGNED NOT NULL,
    condition_before ENUM(
        'new', 'good', 'fair', 'damaged', 'faulty', 'under_maintenance', 'retired'
    ) NULL,
    condition_after ENUM(
        'new', 'good', 'fair', 'damaged', 'faulty', 'under_maintenance', 'retired'
    ) NULL,
    recorded_by BIGINT UNSIGNED NOT NULL,
    occurred_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    remarks TEXT NULL,
    PRIMARY KEY (id),
    KEY ix_transactions_booking_date (booking_id, occurred_at),
    KEY ix_transactions_item (booking_item_id),
    KEY ix_transactions_unit (equipment_unit_id),
    KEY ix_transactions_recorded_by (recorded_by),
    CONSTRAINT fk_transactions_booking
        FOREIGN KEY (booking_id) REFERENCES bookings (id)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_transactions_booking_item
        FOREIGN KEY (booking_item_id) REFERENCES booking_items (id)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_transactions_unit
        FOREIGN KEY (equipment_unit_id) REFERENCES equipment_units (id)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_transactions_recorder
        FOREIGN KEY (recorded_by) REFERENCES users (id)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT chk_transactions_quantity CHECK (quantity > 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS maintenance_records (
    id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    equipment_id BIGINT UNSIGNED NOT NULL,
    equipment_unit_id BIGINT UNSIGNED NULL,
    reported_by BIGINT UNSIGNED NOT NULL,
    status ENUM('open', 'in_progress', 'completed', 'cancelled') NOT NULL DEFAULT 'open',
    description TEXT NOT NULL,
    started_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    completed_at DATETIME NULL,
    remarks TEXT NULL,
    PRIMARY KEY (id),
    KEY ix_maintenance_equipment_status (equipment_id, status),
    KEY ix_maintenance_unit (equipment_unit_id),
    KEY ix_maintenance_reporter (reported_by),
    CONSTRAINT fk_maintenance_equipment
        FOREIGN KEY (equipment_id) REFERENCES equipment (id)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_maintenance_unit
        FOREIGN KEY (equipment_unit_id) REFERENCES equipment_units (id)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_maintenance_reporter
        FOREIGN KEY (reported_by) REFERENCES users (id)
        ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS notifications (
    id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    user_id BIGINT UNSIGNED NOT NULL,
    title VARCHAR(180) NOT NULL,
    message TEXT NOT NULL,
    notification_type VARCHAR(50) NOT NULL,
    related_booking_id BIGINT UNSIGNED NULL,
    read_at DATETIME NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (id),
    KEY ix_notifications_user_read (user_id, read_at, created_at),
    KEY ix_notifications_booking (related_booking_id),
    CONSTRAINT fk_notifications_user
        FOREIGN KEY (user_id) REFERENCES users (id)
        ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT fk_notifications_booking
        FOREIGN KEY (related_booking_id) REFERENCES bookings (id)
        ON UPDATE CASCADE ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS audit_logs (
    id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    user_id BIGINT UNSIGNED NULL,
    action VARCHAR(100) NOT NULL,
    entity_type VARCHAR(100) NOT NULL,
    entity_id BIGINT UNSIGNED NULL,
    details LONGTEXT NULL,
    ip_address VARCHAR(45) NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (id),
    KEY ix_audit_logs_user_date (user_id, created_at),
    KEY ix_audit_logs_entity (entity_type, entity_id, created_at),
    CONSTRAINT fk_audit_logs_user
        FOREIGN KEY (user_id) REFERENCES users (id)
        ON UPDATE CASCADE ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS system_settings (
    setting_key VARCHAR(100) NOT NULL,
    setting_value TEXT NOT NULL,
    updated_by BIGINT UNSIGNED NULL,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (setting_key),
    KEY ix_system_settings_updated_by (updated_by),
    CONSTRAINT fk_system_settings_user
        FOREIGN KEY (updated_by) REFERENCES users (id)
        ON UPDATE CASCADE ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
