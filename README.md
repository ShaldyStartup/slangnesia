# Slangnesia

Struktur project ini dirapikan supaya file penting lebih mudah ditemukan tanpa mengubah arsitektur PHP + MySQL yang sudah jalan.

## Folder utama

- `admin/`
  Halaman dan aksi admin seperti dashboard, import, moderasi, statistik, dan manajemen user.

- `assets/`
  Aset front-end:
  - `css/` untuk styling
  - `img/` untuk logo, favicon, dan ilustrasi
  - `js/` untuk script browser ringan

- `config/`
  Konfigurasi inti aplikasi:
  - koneksi database
  - session
  - helper umum
  - konfigurasi app/OAuth

- `database/`
  Semua file terkait database:
  - `migrations/` untuk perubahan schema bertahap
  - `seed/` untuk dataset seed dan import SQL/CSV
  - `templates/` untuk template CSV import admin

- `docs/`
  Referensi desain dan gambar acuan UI.

- `includes/`
  Komponen shared seperti header, navbar, footer, auth check, dan admin check.

- `tmp/`
  File runtime sementara, termasuk session lokal. Tidak perlu dirapikan manual saat aplikasi sedang dipakai.

- `uploads/`
  File hasil upload aplikasi:
  - `imports/` untuk CSV import admin
  - `profiles/` untuk avatar/profile picture user

## File root penting

- `index.php`
  Homepage publik.

- `search.php`
  Halaman pencarian slang.

- `slang_detail.php`
  Halaman detail slang.

- `submit_slang.php`
  Form submit slang oleh user login.

- `login.php`, `register.php`, `logout.php`
  Halaman autentikasi.

- `category.php`
  Halaman kategori slang.

- `trending.php`
  Halaman trending slang.

- `sitemap.php`
  Generator sitemap XML dinamis.

- `robots.txt`
  Aturan crawl SEO.

- `database.sql`
  Schema awal database MVP.

- `database_comments.sql`
  Schema tambahan untuk fitur komentar.

- `design.md`
  Source of truth untuk product scope dan acceptance criteria.

- `ui.md`
  Source of truth untuk arah UI.

## Catatan

- File seed canonical ada di `database/seed/seed.md`.
- Template import admin ada di `database/templates/`.
- Folder `tmp/` dan `uploads/` berisi file runtime, jadi sebaiknya tidak dipindah-pindah manual.
