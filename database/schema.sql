-- ============================================================================
-- SCHEMA DATABASE DUMMY — INFO KHS UMM (MULTI-SELECTION & CHECKOUT PEMBAYARAN)
-- Rancangan relasional MySQL untuk kebutuhan integrasi backend (PHP / Laravel)
-- ============================================================================

CREATE DATABASE IF NOT EXISTS `infokhs_payment_db`
  DEFAULT CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE `infokhs_payment_db`;

-- 1. Tabel Mahasiswa (FR-05 & UI-04)
CREATE TABLE `students` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `nim` VARCHAR(20) NOT NULL,
  `nama_lengkap` VARCHAR(120) NOT NULL,
  `jurusan` VARCHAR(100) NOT NULL,
  `fakultas` VARCHAR(100) NOT NULL,
  `created_at` TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_students_nim` (`nim`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 2. Tabel Tagihan Akademik (FR-01, FR-03, FR-04, UI-01, UI-02, UI-05)
CREATE TABLE `bills` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `bill_code` VARCHAR(40) NOT NULL,
  `student_id` BIGINT UNSIGNED NOT NULL,
  `semester` VARCHAR(30) NOT NULL,
  `periode` VARCHAR(30) NOT NULL,
  `kategori` ENUM('SPP', 'DPP', 'PRAKTIKUM', 'HER') NOT NULL,
  `jenis_biaya` VARCHAR(150) NOT NULL,
  `jatuh_tempo` DATE NULL,
  `total_tagihan` BIGINT UNSIGNED NOT NULL DEFAULT 0,
  `sudah_dibayar` BIGINT UNSIGNED NOT NULL DEFAULT 0,
  `sisa_kekurangan` BIGINT UNSIGNED GENERATED ALWAYS AS (`total_tagihan` - `sudah_dibayar`) STORED,
  `status_lunas` ENUM('BELUM_LUNAS', 'LUNAS') GENERATED ALWAYS AS (
    CASE WHEN (`total_tagihan` - `sudah_dibayar`) = 0 THEN 'LUNAS' ELSE 'BELUM_LUNAS' END
  ) STORED,
  `created_at` TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_bills_code` (`bill_code`),
  KEY `idx_bills_student` (`student_id`),
  CONSTRAINT `fk_bills_student`
    FOREIGN KEY (`student_id`) REFERENCES `students` (`id`)
    ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 3. Tabel Transaksi Checkout / Tiket Kesiapan Bank (AC-04 & Out of Scope 5.2)
CREATE TABLE `payment_tickets` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `reference_code` VARCHAR(40) NOT NULL,
  `student_id` BIGINT UNSIGNED NOT NULL,
  `total_pembayaran` BIGINT UNSIGNED NOT NULL,
  `bank_channel` VARCHAR(120) NOT NULL DEFAULT 'Virtual Account Bank Mitra UMM (BNI / BRI / Mandiri / BSI)',
  `identity_verified` TINYINT(1) NOT NULL DEFAULT 0,
  `status` ENUM('MENUNGGU_TRANSFER', 'TERVERIFIKASI', 'KEDALUWARSA') NOT NULL DEFAULT 'MENUNGGU_TRANSFER',
  `created_at` TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_payment_tickets_ref` (`reference_code`),
  KEY `idx_tickets_student` (`student_id`),
  CONSTRAINT `fk_tickets_student`
    FOREIGN KEY (`student_id`) REFERENCES `students` (`id`)
    ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 4. Tabel Relasi Item pada Tiket Checkout (Multi-Selection FR-01 & FR-02)
CREATE TABLE `payment_ticket_items` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `ticket_id` BIGINT UNSIGNED NOT NULL,
  `bill_id` BIGINT UNSIGNED NOT NULL,
  `nominal_dibayar` BIGINT UNSIGNED NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_ticket_bill` (`ticket_id`, `bill_id`),
  KEY `idx_ticket_items_bill` (`bill_id`),
  CONSTRAINT `fk_ticket_items_ticket`
    FOREIGN KEY (`ticket_id`) REFERENCES `payment_tickets` (`id`)
    ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_ticket_items_bill`
    FOREIGN KEY (`bill_id`) REFERENCES `bills` (`id`)
    ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;