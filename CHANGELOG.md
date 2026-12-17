# Changelog

Semua perubahan penting pada prototipe **Menu Pembayaran Info KHS (Versi PRD Only)** didokumentasikan di file ini.

## [1.3.4] - 2026-12-17
### Added
- Menambahkan folder `database/` berisi rancangan skema relasional MySQL (`schema.sql`), data simulasi (`seed_dummy.sql`) yang selaras dengan `js/data/mockBillingData.js`, serta dokumentasi singkat (`database/README.md`).

### Fixed
- Melengkapi bagian akhir Bab 10.2 `README.md` yang terpotong, memperbaiki sintaks perintah `git clone`, dan menambahkan `database/` pada daftar struktur file Bab 10.1.

## [1.3.3] - 2026-12-17
### Changed
- Menambahkan tautan *repository* GitHub pada bagian header `README.md`.
- Melengkapi Bab 10 `README.md` dengan daftar struktur file yang utuh serta panduan menjalankan proyek secara online dan lokal.
- Menyelaraskan catatan versi `1.2.0`, `1.3.0`, dan `1.3.1` dengan isi `README.md`, `index.html`, dan `docs/ACCEPTANCE_TEST.md`.

## [1.3.2] - 2026-11-29
### Fixed
- Mengunci *scroll* halaman utama (`body`) dan menambahkan `overscroll-contain` saat modal konfirmasi akhir terbuka agar halaman latar belakang tidak ikut bergulir.

## [1.3.1] - 2026-11-27
### Added
- Menambahkan tautan *live deployment* produksi pada server Vercel (`https://infokhs-payment-prd-only-fylu.vercel.app/`) dan GitHub Pages (`https://dhiooo.github.io/infokhs-payment-prd-only/`) di `README.md`.

## [1.3.0] - 2026-11-27
### Changed
- Memindahkan seluruh dokumen PRD ke dalam `README.md` utama repository sesuai ketentuan pengumpulan.
- Melakukan *refactoring* arsitektur kode dari satu berkas monolitik menjadi struktur modular (`css/`, `js/data/`, `js/utils/`, dan `js/components/`).

### Added
- Menambahkan dokumentasi pengujian `docs/ACCEPTANCE_TEST.md` untuk memverifikasi seluruh *Acceptance Criteria* (`AC-01` s/d `AC-07`).

## [1.2.0] - 2026-11-22
### Fixed
- Memastikan label jenis biaya (seperti "UTS" dan "UAS") tampil utuh pada panel ringkasan pembayaran (`UI-05`).
- Menonaktifkan tombol "Lanjut Konfirmasi" saat belum ada item tagihan yang dicentang (Total Rp0).

## [1.1.0] - 2026-11-22
### Added
- Menambahkan halaman/modal konfirmasi akhir yang menampilkan identitas mahasiswa (Nama, NIM, Jurusan) secara tebal di bagian atas (`FR-05`, `UI-04`).
- Menambahkan *state* transisi menuju portal bank sebagai batas akhir alur (*Out of Scope*).

## [1.0.0] - 2026-11-22
### Added
- Dokumen spesifikasi PRD sebagai acuan utama pengembangan.
- Struktur awal antarmuka daftar tagihan dengan fitur *checkbox multi-select* (`FR-01`) dan kalkulasi total *real-time* (`FR-02`).
- Penguncian kolom nominal (*read-only*) dan *badge* status "LUNAS" untuk tagihan bersisa Rp0 (`FR-03`, `FR-04`, `UI-01`, `UI-02`).