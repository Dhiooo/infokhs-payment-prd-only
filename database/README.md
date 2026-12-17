# Database Dummy — Info KHS UMM (Multi-Selection & Checkout)

Folder ini berisi rancangan skema basis data relasional MySQL dan data simulasi (*seed*) untuk fitur Multi-Selection & Checkout Menu Pembayaran Info KHS UMM.

- **`schema.sql`** — Definisi tabel `students`, `bills`, `payment_tickets`, dan `payment_ticket_items` beserta *foreign key*, serta kolom terhitung (`GENERATED`) untuk `sisa_kekurangan` dan `status_lunas`.
- **`seed_dummy.sql`** — Data *dummy* mahasiswa dan 8 item tagihan (4 aktif dengan total sisa `Rp 7.800.000`, 4 lunas dengan sisa `Rp 0`).

> **Catatan Implementasi:** Prototipe web yang berjalan saat ini merupakan aplikasi *client-side* statis (HTML/CSS/JS) agar dapat di-*deploy* dan diakses langsung melalui Vercel/GitHub Pages tanpa server *backend*. Oleh karena itu, data runtime pada antarmuka web dimuat dari data simulasi JavaScript lokal. Berkas `.sql` di folder ini disiapkan sebagai rancangan basis data siap pakai apabila proyek diintegrasikan ke *backend* (PHP/Laravel + MySQL).