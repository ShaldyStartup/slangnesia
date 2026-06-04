# Slangnesia

**Slangnesia** adalah website kamus slang dan bahasa gaul Indonesia berbasis komunitas.
Project ini dibuat untuk membantu pengguna memahami arti kata gaul, istilah viral, meme phrase, slang internet, slang daerah, serta padanan bahasa Indonesia bakunya.

Website ini tidak hanya menjelaskan “apa arti kata ini?”, tetapi juga memberi konteks:

* bagaimana kata tersebut digunakan,
* apakah kata tersebut aman atau sensitif,
* contoh penggunaan dalam percakapan,
* versi bahasa Indonesia bakunya,
* kategori slang,
* tingkat kepercayaan definisi,
* serta sumber rujukan dari setiap entry.

Website live:

```text
https://slangnesia.com
```

---

## Tentang Slangnesia

Bahasa gaul terus berubah. Banyak istilah muncul dari media sosial, komunitas game, fandom, daerah, sekolah, kampus, tempat kerja, hingga budaya meme internet.

Slangnesia hadir sebagai upaya untuk mendokumentasikan perkembangan tersebut dengan cara yang lebih rapi, terbuka, dan bertanggung jawab.

Tujuan utamanya adalah membuat kamus slang Indonesia yang:

* mudah digunakan,
* bisa dikembangkan komunitas,
* punya proses review,
* tidak asal mendefinisikan istilah,
* dan tetap memberi penjelasan bahasa baku.

---

## Fitur Utama

### Kamus Slang Indonesia

Pengguna dapat mencari arti slang, bahasa gaul, istilah viral, dan meme phrase yang umum digunakan di Indonesia.

Setiap entry dapat berisi:

* arti singkat,
* penjelasan lengkap,
* padanan bahasa Indonesia baku,
* contoh penggunaan slang,
* contoh versi formal,
* asal-usul atau catatan konteks,
* kategori,
* tags,
* sensitivity level,
* formality level,
* confidence level,
* dan sumber rujukan.

### Kontribusi Komunitas

User terdaftar dapat mengirim slang baru untuk ditinjau oleh admin.
Entry tidak langsung dipublikasikan agar kualitas data tetap terjaga.

### Review Admin

Admin dapat mereview, mengedit, menerima, menolak, atau mengarsipkan slang yang dikirim oleh pengguna.

### Voting Akurasi

User dapat memberi penilaian apakah definisi slang terasa akurat atau kurang akurat.

### Komentar Komunitas

Pada halaman detail slang, user dapat berdiskusi melalui komentar, memberi like, dan melaporkan komentar yang bermasalah.

### Report Konten

User dapat melaporkan slang atau komentar yang dianggap salah, ofensif, spam, atau perlu ditinjau ulang.

### Sumber Rujukan

Setiap entry slang dapat menampilkan sumber rujukan yang disederhanakan, misalnya:

* Detik
* Kompas
* Kumparan
* Cambridge Dictionary
* Merriam-Webster
* Know Your Meme

Tujuannya agar pengguna tahu bahwa definisi tidak dibuat sembarangan.

### Import Data Slang

Admin dapat mengimpor data slang melalui CSV.
Sebelum data benar-benar masuk ke database, admin dapat mereview dan mengedit data terlebih dahulu.

Alur import:

```text
Upload CSV → Review/Edit → Final Import
```

### Manajemen User

Admin dapat melihat dan mengelola user terdaftar, termasuk status:

* aktif,
* non-aktif,
* mute,
* ban.

### Profile User

User dapat mengedit profil mereka, seperti nama, foto profil, dan informasi kontak.

### SEO dan Clean URL

Slangnesia menggunakan URL yang lebih rapi untuk kebutuhan SEO, misalnya:

```text
/slang/mager
/category/internet-slang
/search?q=mager
/trending
```

---

## Tech Stack

Project ini dibangun dengan teknologi sederhana agar mudah dijalankan di shared hosting dan dipahami oleh developer pemula sampai menengah.

* PHP
* MySQL
* PDO
* Bootstrap 5
* HTML
* CSS
* JavaScript ringan
* Apache `.htaccess`
* Google OAuth
* Hostinger deployment

---

## Struktur Project

```text
slangnesia/
├── admin/
├── assets/
├── config/
├── database/
├── docs/
├── includes/
├── tmp/
├── uploads/
├── index.php
├── search.php
├── slang_detail.php
├── submit_slang.php
├── login.php
├── register.php
├── logout.php
├── category.php
├── trending.php
├── sitemap.php
├── robots.txt
├── database.sql
├── design.md
├── ui.md
└── README.md
```

---

## Penjelasan Folder

### `admin/`

Berisi halaman dan aksi admin, seperti dashboard, import data, review slang, moderasi, statistik, dan manajemen user.

### `assets/`

Berisi aset front-end seperti CSS, JavaScript ringan, logo, favicon, dan gambar pendukung.

### `config/`

Berisi konfigurasi utama aplikasi, termasuk database, session, helper, app config, dan OAuth.

### `database/`

Berisi file database seperti migration, seed data, SQL import, CSV, dan template import.

### `docs/`

Berisi dokumentasi tambahan dan referensi desain.

### `includes/`

Berisi komponen shared seperti header, navbar, footer, auth check, dan admin check.

### `tmp/`

Berisi file runtime sementara.

### `uploads/`

Berisi file upload aplikasi, seperti CSV import dan foto profil user.

---

## Seed Data

Slangnesia menggunakan seed data yang dikurasi agar entry awal tidak asal-asalan.

Seed data mencakup:

* term,
* slug,
* definisi,
* padanan bahasa baku,
* contoh slang,
* contoh formal,
* kategori,
* tags,
* confidence level,
* sensitivity level,
* dan sumber rujukan.

File seed utama berada di:

```text
database/seed/seed.md
```

---

## Import CSV

Admin dapat mengimpor slang melalui CSV.

Format umum kolom:

```text
term
slug
short_definition
long_definition
standard_equivalent
example_slang
example_formal
origin
category
tags
formality_level
sensitivity_level
confidence_level
status
sources
```

Untuk pengguna Excel, alur yang disarankan adalah:

```text
Buka contoh CSV → isi di Excel/Google Sheets → export sebagai CSV UTF-8 → upload ke Slangnesia
```

---

## Instalasi Lokal

### 1. Clone repository

```bash
git clone https://github.com/ShaldyStartup/slangnesia.git
```

Letakkan folder project di dalam folder `htdocs` jika menggunakan XAMPP.

Contoh:

```text
C:\xampp\htdocs\slangnesia
```

### 2. Jalankan XAMPP

Aktifkan:

* Apache
* MySQL

### 3. Buat database

Buka phpMyAdmin:

```text
http://localhost/phpmyadmin
```

Buat database:

```text
slangnesia
```

Lalu import file database utama:

```text
database.sql
```

Jika ada file migration tambahan di folder `database/migrations/`, jalankan sesuai urutan.

### 4. Sesuaikan konfigurasi database

Pastikan konfigurasi database mengarah ke environment lokal.

Contoh default XAMPP:

```text
host: localhost
database: slangnesia
username: root
password:
```

### 5. Buka website

```text
http://localhost/slangnesia/
```

---

## Deployment

Project ini dirancang agar bisa berjalan di shared hosting berbasis Apache seperti Hostinger.

Langkah umum deployment:

1. Upload file project ke hosting.
2. Import database melalui phpMyAdmin.
3. Sesuaikan konfigurasi database di folder `config/`.
4. Pastikan `.htaccess` aktif.
5. Pastikan folder `uploads/` dan `tmp/` dapat ditulis.
6. Cek halaman utama, search, detail slang, login, admin, dan import.

---

## Google OAuth

Slangnesia mendukung login menggunakan Google OAuth.

Redirect URI production:

```text
https://slangnesia.com/auth/google/callback
```

Credential yang diperlukan:

* Google Client ID
* Google Client Secret
* Google Redirect URI

Jangan commit credential asli ke repository publik.

---

## SEO

Slangnesia menargetkan kata kunci seperti:

* Kamus Slang Indonesia
* Kamus Bahasa Gaul Indonesia
* Arti Kata Gaul
* Arti Slang Indonesia
* Kamus Istilah Gaul
* Istilah Viral Indonesia

SEO didukung melalui:

* clean URL,
* meta title,
* meta description,
* canonical URL,
* Open Graph,
* Twitter Card,
* sitemap,
* robots.txt.

---

## Dokumen Penting

Beberapa dokumen penting dalam project:

```text
design.md
ui.md
database/seed/seed.md
```

`design.md` berisi scope produk, struktur sistem, fitur, database, dan acceptance criteria.
`ui.md` berisi arah visual, layout, warna, komponen, dan style guideline.
`seed.md` berisi data slang yang dikurasi.

---

## Catatan Pengembangan

Project ini sengaja mempertahankan arsitektur PHP + MySQL sederhana agar:

* mudah dijalankan di shared hosting,
* mudah dipahami,
* cocok untuk MVP,
* dan tidak bergantung pada framework besar.

Beberapa pengembangan lanjutan yang bisa dilakukan:

* API publik untuk data slang,
* sistem reputasi kontributor,
* revision history setiap slang,
* dashboard analytics,
* advanced moderation,
* AI slang explainer,
* peta slang daerah,
* structured source management yang lebih lengkap.

---

## Kontribusi

Kontribusi sangat terbuka, terutama untuk:

* perbaikan bug,
* perbaikan UI,
* penambahan dokumentasi,
* penambahan seed slang yang valid,
* peningkatan SEO,
* penguatan keamanan,
* dan perbaikan flow admin.

Jika ingin menambahkan data slang, pastikan definisinya tidak asal-asalan dan memiliki konteks atau sumber yang bisa dipertanggungjawabkan.

---

## Lisensi

Lisensi belum ditentukan.

Jika project ini akan dibuka untuk publik secara penuh, tambahkan file `LICENSE`.

---

## Tentang

Slangnesia dibuat sebagai project kamus slang Indonesia yang mencoba mendokumentasikan perkembangan bahasa gaul, budaya internet, dan istilah populer secara lebih rapi, terbuka, dan bertanggung jawab.

Bahasa gaul bukan sekadar bahasa tidak baku.
Ia adalah bagian dari kreativitas, identitas, komunitas, dan perubahan budaya digital.
