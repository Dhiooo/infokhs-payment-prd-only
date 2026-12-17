-- ============================================================================
-- SEED DATA DUMMY — INFO KHS UMM (VERSI PRD ONLY)
-- Data simulasi selaras dengan js/data/mockBillingData.js pada prototipe web.
-- ============================================================================

USE `infokhs_payment_db`;

-- Data Mahasiswa
INSERT INTO `students` (`id`, `nim`, `nama_lengkap`, `jurusan`, `fakultas`)
VALUES
  (1, '202310370311001', 'Riki Pratama', 'Informatika', 'Fakultas Teknik');

-- Data Tagihan (4 Item Aktif + 4 Item Lunas / Rp 0)
INSERT INTO `bills` (`bill_code`, `student_id`, `semester`, `periode`, `kategori`, `jenis_biaya`, `jatuh_tempo`, `total_tagihan`, `sudah_dibayar`)
VALUES
  -- Tagihan Aktif (Semester 7 — 2026/2027 Ganjil) -> Total sisa Rp 7.800.000
  ('BILL-20261-SPP-UTS',  1, 'Semester 7', '2026/2027 Ganjil', 'SPP',       'SPP Semester 7 - UTS',                                       '2026-10-15', 2250000,       0),
  ('BILL-20261-SPP-UAS',  1, 'Semester 7', '2026/2027 Ganjil', 'SPP',       'SPP Semester 7 - UAS',                                       '2026-12-20', 2250000,       0),
  ('BILL-20261-DPP',      1, 'Semester 7', '2026/2027 Ganjil', 'DPP',       'DPP (Dana Pengembangan Pendidikan) - Angsuran 4',            '2026-12-30', 3000000,       0),
  ('BILL-20261-PRK-PKPL', 1, 'Semester 7', '2026/2027 Ganjil', 'PRAKTIKUM', 'Praktikum Penjaminan Kualitas Perangkat Lunak (Semester 7)', '2026-11-30',  300000,       0),

  -- Riwayat Tagihan Lunas (Semester 5 & 6) -> Total sisa Rp 0
  ('BILL-20252-SPP',      1, 'Semester 6', '2025/2026 Genap',  'SPP',       'SPP Semester 6 - UTS & UAS',                                 '2026-06-15', 4500000, 4500000),
  ('BILL-20252-HER',      1, 'Semester 6', '2025/2026 Genap',  'HER',       'HER / Ujian Perbaikan Basis Data (Semester 6)',              '2026-07-10',  150000,  150000),
  ('BILL-20251-SPP',      1, 'Semester 5', '2025/2026 Ganjil', 'SPP',       'SPP Semester 5 - UTS & UAS',                                 '2025-12-20', 4500000, 4500000),
  ('BILL-20251-PRK',      1, 'Semester 5', '2025/2026 Ganjil', 'PRAKTIKUM', 'Praktikum Pemrograman Web (Semester 5)',                     '2025-11-25',  350000,  350000);