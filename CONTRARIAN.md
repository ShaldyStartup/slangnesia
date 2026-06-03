# CONTRARIAN

Dokumen ini menjelaskan progress Slangnesia dan cara kerjanya secara garis besar, dengan detail teknis hanya pada bagian yang memang perlu dipahami untuk maintenance dan pengembangan berikutnya.

## 1. Apa itu Slangnesia

Slangnesia adalah kamus slang Indonesia berbasis PHP + MySQL yang fokus pada:

- arti kata gaul
- konteks penggunaan
- padanan bahasa baku
- kategori dan tag
- moderasi admin
- kontribusi komunitas

Targetnya bukan sekadar daftar istilah, tapi kamus hidup yang bisa dipakai untuk memahami makna, nuansa, dan kapan sebuah slang aman atau tidak aman dipakai.

## 2. Progress Saat Ini

Secara praktis, project ini sudah melewati fondasi MVP dan beberapa layer tambahan.

### Sudah ada

- struktur project dasar
- koneksi database PDO
- auth user dan admin
- register, login, logout
- homepage publik
- search slang
- detail slang
- kategori
- trending
- submit slang oleh user
- dashboard admin
- import slang via CSV untuk admin
- seed data 100 entry
- komentar pada slang
- like komentar
- report komentar
- moderasi komentar oleh admin
- voting akurat / kurang akurat
- report slang
- profile user dasar
- Google login scaffolding
- clean URL dengan `.htaccess`
- sitemap dinamis
- robots.txt
- SEO meta dasar sampai menengah

### Sudah dirapikan

- folder seed dan template import
- helper SEO
- canonical URL
- Open Graph
- Twitter Card
- JSON-LD sederhana
- onboarding README per folder penting
- pembersihan mojibake/encoding rusak pada file teks yang terdeteksi

### Belum jadi fokus utama

- AI features
- upload/media selain avatar
- API publik
- leaderboard
- notification system
- advanced analytics
- direct XLSX import
- comment reply/threading

## 3. Arsitektur Singkat

Slangnesia memakai pola PHP procedural sederhana.

Artinya:

- setiap halaman publik adalah file PHP langsung
- shared logic diletakkan di `config/` dan `includes/`
- database diakses langsung lewat PDO
- routing bersih ditangani oleh `.htaccess`

Ini sengaja dibuat sederhana supaya:

- cocok untuk XAMPP
- mudah dipahami tanpa framework
- cepat di-maintain untuk MVP

## 4. Struktur Folder Yang Perlu Dipahami

### Root penting

- `index.php`
- `search.php`
- `slang_detail.php`
- `submit_slang.php`
- `login.php`
- `register.php`
- `logout.php`
- `category.php`
- `trending.php`
- `sitemap.php`
- `robots.txt`
- `.htaccess`

### Folder penting

- `admin/`
  Semua halaman admin dan aksi admin.

- `assets/`
  CSS, JS, logo, favicon, ilustrasi.

- `config/`
  Konfigurasi inti seperti database, helper, session, app config.

- `includes/`
  Potongan layout dan guard seperti header, navbar, footer, auth check, admin check.

- `database/`
  Migrations, seed, dan template import.

- `uploads/`
  File runtime hasil upload.

- `tmp/`
  Runtime sementara seperti session lokal.

## 5. Cara Kerja Aplikasi Secara Garis Besar

### 5.1 Pengunjung publik

User publik bisa:

- buka homepage
- cari slang
- lihat detail slang
- lihat kategori
- lihat trending
- baca komentar

Publik hanya boleh melihat slang dengan status `published`.

### 5.2 User login

Setelah login, user bisa:

- submit slang baru
- vote akurat / kurang akurat
- report slang
- komentar
- like komentar
- report komentar
- hapus komentar miliknya sendiri
- edit profil dasar

Kontribusi user normal masuk lewat jalur yang aman:

- slang baru masuk sebagai `pending`
- komentar tampil `published` langsung, tapi bisa di-hide admin

### 5.3 Admin

Admin bisa:

- buka dashboard
- lihat statistik dasar
- import slang via CSV
- review dan moderasi konten
- lihat report
- moderasi komentar bermasalah
- hide komentar
- hapus komentar dari tampilan publik
- kelola user

Ada juga konsep `primary admin` untuk aksi admin tertentu yang lebih sensitif.

## 6. Database Secara Konseptual

Beberapa tabel inti:

- `users`
- `categories`
- `slang_terms`
- `tags`
- `slang_tags`
- `votes`
- `reports`
- `slang_comments`
- `comment_likes`
- `comment_reports`
- `slang_sources`
- `import_logs`
- `import_log_errors`

Relasi penting:

- satu slang punya satu kategori
- satu slang bisa punya banyak tag
- satu slang bisa punya banyak komentar
- satu slang bisa punya banyak source
- satu user bisa vote satu slang satu kali
- satu user bisa like satu komentar satu kali

## 7. Status Yang Penting

### Status slang

- `pending`
- `published`
- `rejected`
- `archived`

### Status user

- `active`
- `inactive`
- `muted`
- `banned`

Makna praktis:

- `active`: bisa login dan kontribusi
- `muted`: bisa login tapi dibatasi untuk kontribusi
- `inactive`: tidak bisa dipakai normal
- `banned`: diblokir

### Status komentar

- `published`
- `hidden`

Komentar yang "dihapus" saat ini diperlakukan sebagai `hidden`, bukan hard delete. Ini penting karena histori moderasi dan relasi report tetap aman.

## 8. Jalur Utama Konten

### 8.1 Submit slang manual

1. User login buka `submit`
2. Isi form slang
3. Data masuk ke `slang_terms` dengan status `pending`
4. Admin review
5. Jika disetujui, slang jadi `published`
6. Slang baru muncul di halaman publik

### 8.2 Import slang admin

1. Admin buka halaman import
2. Download template CSV
3. Isi lewat Excel / Google Sheets
4. Simpan sebagai CSV UTF-8
5. Upload ke importer
6. Importer validasi header
7. Import berjalan dengan mode:
   - `pending`
   - `published`
8. Duplikat ditangani dengan:
   - `skip`
   - `update`

### 8.3 Komentar

1. User login kirim komentar pada detail slang
2. Komentar tampil di halaman detail
3. User lain bisa like atau report
4. Admin bisa review report
5. Jika perlu, admin hide komentar

## 9. Bagian Teknis Yang Penting Saja

### 9.1 Routing

Routing bersih ditangani oleh `.htaccess`.

Contoh route:

- `/search`
- `/trending`
- `/submit`
- `/login`
- `/register`
- `/slang/{slug}`
- `/category/{slug}`
- `/admin/`
- `/sitemap.xml`

File `.php` lama tetap ada sebagai entry point dan fallback.

### 9.2 Helper inti

File yang paling penting untuk perilaku umum:

- `config/helper.php`

Helper di sana menangani:

- escaping output
- URL generation
- SEO URL
- redirect
- auth state
- role check
- badge mapping
- CSRF token
- schema existence checks

Kalau ada perilaku global yang terasa "aneh", file ini biasanya tempat pertama yang perlu dicek.

### 9.3 Layout shared

File shared utama:

- `includes/header.php`
- `includes/navbar.php`
- `includes/footer.php`

Header sekarang menangani:

- title
- meta description
- canonical
- OG tags
- Twitter tags
- robots meta
- JSON-LD jika variabel halaman disediakan

### 9.4 SEO

Public page sekarang memakai pendekatan sederhana:

- setiap halaman set variabel SEO sendiri
- `includes/header.php` merender tag-nya

Public pages penting:

- homepage
- search
- slang detail
- category
- trending

Page non-index:

- login
- register
- submit
- admin pages

### 9.5 Sitemap

`sitemap.php` menghasilkan sitemap dinamis untuk:

- homepage
- search
- trending
- category yang punya slang published
- slang published

Halaman admin dan auth tidak ikut.

### 9.6 Import CSV

Importer saat ini fokus ke CSV, bukan XLSX langsung.

Alasannya sederhana:

- lebih ringan
- tidak butuh library tambahan
- stabil untuk XAMPP/Hostinger

Header minimum yang wajib:

- `term`
- `short_definition`
- `category`

## 10. Hal Yang Sebaiknya Jangan Diubah Sembarangan

- path upload runtime
- session path lokal
- helper URL global tanpa cek route lain
- struktur seed canonical tanpa update dokumentasi
- field status tanpa cek query terkait
- route `.htaccess` tanpa smoke test setelah edit

## 11. Urutan Debug Kalau Ada Masalah

Kalau ada bug, urutan cek yang paling masuk akal:

1. Cek page PHP yang error
2. Cek `config/helper.php`
3. Cek query PDO di halaman terkait
4. Cek apakah schema/kolom tabel yang dibutuhkan sudah ada
5. Cek `.htaccess` jika masalahnya route
6. Cek asset path jika masalahnya UI
7. Cek seed/import jika masalahnya isi data

## 12. Kesimpulan

Slangnesia saat ini sudah lebih dari sekadar skeleton MVP. Fondasinya sudah cukup kuat untuk:

- dipresentasikan
- diuji lokal
- di-host
- dikembangkan bertahap

Arsitekturnya masih sengaja sederhana. Itu justru kekuatannya saat ini, karena onboarding cepat, debugging mudah, dan perubahan bisa dilakukan secara bertahap tanpa overhead framework.
