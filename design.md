# Slangnesia — Design Document MVP

Versi dokumen: MVP Foundation 1.1  
Target stack: PHP + MySQL via XAMPP  
Target pendekatan: simple procedural PHP, tanpa framework, tanpa Composer, tanpa build step  
Tujuan dokumen: menjadi acuan utama untuk membangun MVP Slangnesia di Codex atau environment lokal.

---

## 1. Ringkasan Produk

**Slangnesia** adalah website kamus slang Indonesia berbasis komunitas yang mendokumentasikan arti, asal-usul, konteks penggunaan, contoh kalimat, tingkat formalitas, tingkat sensitivitas, serta padanan bahasa Indonesia baku dari berbagai kata gaul, istilah internet, singkatan, meme phrase, slang daerah, dan ekspresi populer.

MVP Slangnesia akan dibangun menggunakan **PHP dan MySQL** dengan fokus pada fondasi utama:

1. pencarian slang,
2. halaman detail slang,
3. kontribusi komunitas,
4. review admin,
5. kategori dan tag,
6. voting sederhana,
7. pelaporan konten,
8. dashboard admin sederhana.

Slangnesia tidak hanya menjawab:

> “Apa arti kata ini?”

Tetapi juga menjawab:

> “Kapan kata ini dipakai?”  
> “Apakah kata ini sopan?”  
> “Apa bentuk bahasa bakunya?”  
> “Dari mana asal-usulnya?”  
> “Apakah maknanya sudah dipercaya atau masih diperdebatkan?”

---

## 2. Tujuan MVP

Tujuan MVP adalah membuat versi awal Slangnesia yang sudah bisa digunakan publik dan memiliki struktur data yang siap dikembangkan.

### 2.1 Tujuan utama MVP

1. Pengguna dapat mencari slang.
2. Pengguna dapat membaca detail arti slang.
3. Pengguna dapat melihat padanan bahasa Indonesia baku dari slang.
4. Pengguna terdaftar dapat mengirim slang baru.
5. Admin dapat mereview, mengedit, menerima, atau menolak slang.
6. Pengguna dapat memberi voting sederhana terhadap akurasi slang.
7. Pengguna dapat melaporkan konten yang salah, ofensif, spam, atau bermasalah.
8. Admin dapat mengelola kategori, slang, user, dan laporan.

### 2.2 Batasan MVP

MVP tidak membangun fitur berikut dulu:

- AI translator slang ke bahasa baku.
- AI explain slang.
- Mobile app.
- API publik.
- Leaderboard contributor.
- Badge contributor.
- Komentar threaded.
- Notifikasi.
- Follow user.
- Peta slang daerah.
- Timeline popularitas otomatis.
- Upload gambar/meme.
- Integrasi media sosial.
- Advanced analytics.

Semua fitur tersebut masuk fase pengembangan setelah struktur utama stabil.

---

## 3. Prinsip Produk

### 3.1 Fun outside, structured inside

Slangnesia harus terasa santai, modern, dan dekat dengan budaya internet, tetapi struktur datanya tetap rapi dan bisa dipercaya.

Artinya:

- Tampilan boleh playful.
- Bahasa boleh ringan.
- Komunitas boleh aktif.
- Konten boleh membahas meme dan budaya digital.
- Tetapi definisi utama harus tetap jelas, informatif, dan terkurasi.

### 3.2 Bukan hanya kamus arti

Slangnesia bukan hanya tempat mencari arti kata, tetapi juga tempat memahami konteks sosial dan bahasa baku.

Setiap slang idealnya menjawab:

- Apa artinya?
- Dipakai di mana?
- Contoh kalimatnya bagaimana?
- Bahasa bakunya apa?
- Apakah aman dipakai?
- Apakah asal-usulnya jelas?
- Apakah maknanya disepakati komunitas?

### 3.3 Community-first, editor-assisted

Komunitas boleh mengirim dan memperkaya slang, tetapi konten yang tampil sebagai entri utama harus melalui proses review agar kualitas tetap terjaga.

### 3.4 Document, not promote

Slangnesia boleh mendokumentasikan kata kasar, ofensif, atau sensitif, tetapi tidak boleh mempromosikan penggunaannya secara sembarangan. Kata seperti itu harus diberi label dan konteks yang jelas.

---

## 4. Target Pengguna

### 4.1 Guest / Pengunjung umum

Pengguna yang datang dari Google, media sosial, atau link teman untuk mencari arti slang.

Kebutuhan:

- Mencari arti slang dengan cepat.
- Memahami contoh penggunaan.
- Mengetahui apakah kata tersebut sopan atau tidak.
- Mengetahui padanan bahasa bakunya.

### 4.2 Contributor / User terdaftar

Pengguna yang ingin berkontribusi menambahkan slang baru atau memberi penilaian pada entri yang sudah ada.

Kebutuhan:

- Submit slang baru.
- Vote akurat atau kurang akurat.
- Report konten.
- Melihat status kontribusi mereka di pengembangan berikutnya.

Catatan: Pada MVP, halaman riwayat kontribusi user boleh ditunda. Namun struktur database sudah memungkinkan fitur ini dikembangkan nanti melalui `created_by` di tabel `slang_terms`.

### 4.3 Admin

Pengelola website yang bertanggung jawab terhadap kualitas konten dan keamanan komunitas.

Kebutuhan:

- Review submission slang.
- Edit slang.
- Approve/reject slang.
- Archive slang.
- Kelola kategori.
- Kelola laporan.
- Kelola user.

---

## 5. Role dan Hak Akses

Untuk MVP, role dibuat sederhana.

### 5.1 Guest

Guest adalah pengunjung tanpa login.

Hak akses:

- Melihat homepage.
- Mencari slang.
- Membuka detail slang.
- Melihat kategori.
- Melihat trending slang.
- Membuka halaman about jika ada.

Batasan:

- Tidak bisa submit slang.
- Tidak bisa vote.
- Tidak bisa report.
- Tidak bisa masuk dashboard admin.

### 5.2 User

User adalah pengguna yang sudah register dan login.

Hak akses:

- Semua akses Guest.
- Submit slang baru.
- Vote slang sebagai akurat atau kurang akurat.
- Report konten bermasalah.

Batasan:

- Tidak bisa publish langsung.
- Tidak bisa edit entri milik orang lain.
- Tidak bisa approve/reject slang.
- Tidak bisa masuk halaman admin.

### 5.3 Admin

Admin adalah pengelola utama.

Hak akses:

- Semua akses User.
- Masuk dashboard admin.
- Review slang pending.
- Edit semua slang.
- Approve/reject/archive slang.
- Kelola kategori.
- Kelola report.
- Kelola user.

---

## 6. Status Konten Slang

Setiap entri slang memiliki status.

### 6.1 pending

Status awal ketika user submit slang baru. Konten belum tampil publik.

### 6.2 published

Konten sudah disetujui admin dan tampil publik.

### 6.3 rejected

Konten ditolak admin. Tidak tampil publik.

Alasan reject dapat disimpan dalam `review_note`.

### 6.4 archived

Konten tidak aktif lagi atau disembunyikan dari publik, tetapi tetap disimpan di database.

Digunakan jika:

- Slang duplikat.
- Konten sudah tidak relevan.
- Konten bermasalah.
- Entri digabung dengan entri lain.

---

## 7. Confidence Level

Confidence level menunjukkan tingkat kepercayaan terhadap definisi atau informasi slang.

### 7.1 verified

Informasi sudah cukup kuat, jelas, dan telah direview admin/editor dengan baik.

Contoh:

- Arti umum sudah stabil.
- Asal-usul cukup jelas.
- Contoh penggunaan natural.

### 7.2 community_accepted

Definisi diterima oleh komunitas dan tidak banyak diperdebatkan, tetapi belum tentu memiliki sumber formal.

### 7.3 emerging

Slang masih baru, sedang naik, atau maknanya belum sepenuhnya stabil.

### 7.4 disputed

Makna, asal-usul, atau konteks slang masih diperdebatkan.

Digunakan jika:

- Ada beberapa makna berbeda.
- Makna berbeda berdasarkan daerah.
- Asal-usul tidak jelas.
- Banyak report terkait akurasi.

---

## 8. Formality Level

Formality level menjelaskan seberapa formal atau informal suatu slang.

### 8.1 sangat_informal

Digunakan hanya untuk percakapan santai, tongkrongan, chat, meme, atau media sosial.

### 8.2 informal

Tidak formal, tetapi masih umum dipahami dan tidak terlalu kasar.

### 8.3 netral

Bisa digunakan cukup luas, tetapi tetap perlu melihat konteks.

### 8.4 semi_formal

Masih mungkin digunakan dalam konteks semi-formal, seperti artikel ringan, konten edukatif, atau komunikasi santai profesional.

Catatan: Slang hampir tidak pernah benar-benar formal, sehingga tidak perlu ada level `formal` pada MVP.

---

## 9. Sensitivity Level

Sensitivity level membantu pengguna memahami risiko penggunaan suatu kata.

### 9.1 aman

Tidak memiliki risiko besar. Umumnya aman untuk percakapan santai.

### 9.2 kasar

Mengandung nada kasar, tidak sopan, atau agresif.

### 9.3 vulgar

Mengandung unsur vulgar, seksual, atau tidak pantas untuk konteks umum.

### 9.4 ofensif

Berpotensi menyerang, menghina, merendahkan, atau menyakiti kelompok/orang tertentu.

### 9.5 sensitif

Berhubungan dengan topik yang memerlukan kehati-hatian, seperti identitas, agama, politik, trauma, kekerasan, atau isu sosial tertentu.

---

## 10. Kategori Awal

Kategori digunakan untuk mengelompokkan slang secara besar.

Kategori awal yang direkomendasikan:

1. Internet Slang
2. Slang Sehari-hari
3. Slang Daerah
4. Slang Game
5. Slang Sekolah/Kampus
6. Slang Kantor
7. Meme Phrase
8. Singkatan
9. Serapan Bahasa Asing
10. Kata Sensitif

Kategori bersifat satu pilihan utama pada MVP. Untuk pengelompokan tambahan, gunakan tag.

---

## 11. Tag Awal

Tag digunakan untuk memberi konteks tambahan.

Contoh tag:

- gen-z
- tiktok
- twitter
- instagram
- discord
- game
- meme
- chat
- jaksel
- jawa
- sunda
- medan
- makassar
- fandom
- kpop
- sekolah
- kampus
- kantor
- toxic
- formal-equivalent
- regional
- english-derived

Satu slang dapat memiliki banyak tag.

---

## 12. Struktur Halaman Publik

### 12.1 Homepage — `index.php`

Homepage adalah pintu utama Slangnesia.

Elemen wajib:

1. Navbar.
2. Hero section.
3. Search bar besar.
4. Tombol “Tambah Slang”.
5. Slang trending.
6. Slang terbaru.
7. Kategori populer.
8. Penjelasan singkat Slangnesia.
9. Footer.

Contoh headline:

> Slangnesia  
> Kamus hidup bahasa gaul Indonesia.

Contoh subheadline:

> Cari arti slang, asal-usul, contoh penggunaan, dan padanan bahasa bakunya.

Komponen homepage:

- Search input.
- Button search.
- Card slang trending.
- Card slang terbaru.
- Badge kategori.

Data yang ditampilkan:

- Slang dengan status `published`.
- Trending berdasarkan jumlah vote atau jumlah pencarian jika search log sudah tersedia.
- Pada MVP awal, trending boleh menggunakan jumlah vote atau data terbaru.

### 12.2 Search Page — `search.php`

Halaman search menampilkan hasil pencarian.

Parameter:

- `q` untuk keyword.

Contoh URL:

```text
/search.php?q=mager
```

Field yang dicari:

- `term`
- `short_definition`
- `long_definition`
- `standard_equivalent`

Syarat:

- Hanya menampilkan slang dengan status `published`.
- Jika keyword kosong, tampilkan pesan agar user memasukkan kata kunci.
- Jika tidak ada hasil, tampilkan empty state dan tombol submit slang.

Empty state:

> Slang ini belum ada di Slangnesia. Kamu bisa bantu menambahkannya.

### 12.3 Slang Detail Page — `slang_detail.php`

Halaman detail adalah halaman utama untuk setiap slang.

Parameter:

- Gunakan `slug`.

Contoh URL:

```text
/slang_detail.php?slug=mager
```

Elemen detail:

1. Kata slang.
2. Badge kategori.
3. Badge formalitas.
4. Badge sensitivitas.
5. Badge confidence.
6. Arti singkat.
7. Arti lengkap.
8. Padanan bahasa baku.
9. Contoh slang.
10. Contoh versi baku.
11. Asal-usul.
12. Tag.
13. Voting.
14. Tombol report.
15. Metadata: tanggal publish/update.

Catatan:

- Hanya slang `published` yang bisa diakses publik.
- Jika slug tidak ditemukan, tampilkan halaman 404 sederhana.

### 12.4 Submit Slang Page — `submit_slang.php`

Halaman untuk user mengirim slang baru.

Syarat:

- User harus login.
- Jika belum login, redirect ke `login.php`.

Field form:

- Kata slang.
- Arti singkat.
- Arti lengkap.
- Padanan bahasa baku.
- Contoh kalimat slang.
- Contoh versi baku.
- Asal-usul.
- Kategori.
- Tag.
- Formality level.
- Sensitivity level.
- Catatan tambahan jika diperlukan.

Default saat submit:

- `status = pending`
- `confidence_level = emerging`
- `created_by = user login`

Setelah submit berhasil:

> Terima kasih! Slang yang kamu kirim sedang menunggu review admin.

### 12.5 Category Page — `category.php`

Menampilkan slang berdasarkan kategori.

Parameter:

```text
/category.php?slug=internet-slang
```

Data yang tampil:

- Nama kategori.
- Deskripsi kategori.
- List slang published dalam kategori tersebut.

### 12.6 Trending Page — `trending.php`

Menampilkan slang yang sedang populer.

Untuk MVP, trending dapat dihitung berdasarkan:

- Total vote akurat.
- Slang terbaru jika vote belum banyak.

### 12.7 Login Page — `login.php`

Form login:

- Email.
- Password.

Validasi:

- Email wajib.
- Password wajib.
- User harus status `active`.
- Gunakan `password_verify()`.

Setelah login:

- Jika role admin, redirect ke `/admin/dashboard.php`.
- Jika role user, redirect ke `index.php` atau halaman sebelumnya jika implementasi sederhana memungkinkan.

### 12.8 Register Page — `register.php`

Form register:

- Nama.
- Email.
- Password.
- Konfirmasi password.

Validasi:

- Nama wajib.
- Email valid.
- Email unik.
- Password minimal 6 karakter.
- Konfirmasi password harus sama.

Password harus disimpan menggunakan `password_hash()`.

### 12.9 Report Page — `report.php`

Digunakan untuk melaporkan slang.

Syarat:

- User harus login.

Field:

- Reason.
- Description.

Reason:

- definisi_salah
- konten_ofensif
- spam
- asal_usul_meragukan
- lainnya

---

## 13. Struktur Halaman Admin

### 13.1 Admin Dashboard — `/admin/dashboard.php`

Dashboard menampilkan ringkasan.

Data wajib:

- Total slang published.
- Total slang pending.
- Total slang rejected.
- Total slang archived.
- Total user.
- Total report open.

Komponen:

- Card statistik.
- Tabel slang pending terbaru.
- Tabel report open terbaru.

### 13.2 Pending Slang — `/admin/slang_pending.php`

Menampilkan semua slang dengan status `pending`.

Kolom:

- Kata slang.
- Kategori.
- Pengirim.
- Tanggal submit.
- Sensitivity level.
- Confidence level.
- Aksi review.

Aksi:

- View/review.
- Edit.
- Reject cepat jika implementasi tetap aman dan memakai POST.

### 13.3 Review Slang — `/admin/slang_review.php`

Halaman untuk mereview satu slang.

Admin dapat:

- Melihat detail submission.
- Mengedit term.
- Mengedit slug.
- Mengedit short definition.
- Mengedit long definition.
- Mengedit padanan baku.
- Mengedit contoh slang.
- Mengedit contoh formal.
- Mengedit origin.
- Mengubah kategori.
- Mengubah formality level.
- Mengubah sensitivity level.
- Mengubah confidence level.
- Menambahkan review note.
- Approve.
- Reject.

Jika approve:

- `status = published`
- `reviewed_by = admin id`
- `published_at = current datetime`
- `updated_at = current datetime`

Jika reject:

- `status = rejected`
- `reviewed_by = admin id`
- `review_note = alasan reject`
- `updated_at = current datetime`

### 13.4 Edit Slang — `/admin/slang_edit.php`

Untuk mengedit slang yang sudah ada.

Digunakan untuk:

- Memperbaiki typo.
- Mengupdate definisi.
- Mengubah status.
- Mengubah kategori.
- Mengubah sensitivity/confidence.

### 13.5 Category List — `/admin/category_list.php`

Menampilkan semua kategori.

Kolom:

- Nama kategori.
- Slug.
- Deskripsi.
- Jumlah slang.
- Aksi edit.

### 13.6 Category Form — `/admin/category_form.php`

Form tambah/edit kategori.

Field:

- Name.
- Slug.
- Description.

Slug bisa dibuat otomatis dari name, tetapi tetap bisa diedit admin.

### 13.7 Report List — `/admin/report_list.php`

Menampilkan laporan dari user.

Kolom:

- Slang.
- Pelapor.
- Reason.
- Description.
- Status.
- Tanggal.
- Aksi.

Aksi:

- Mark reviewed.
- Close.
- Open slang detail.
- Archive slang jika perlu.

### 13.8 User List — `/admin/user_list.php`

Menampilkan user.

Kolom:

- Nama.
- Email.
- Role.
- Status.
- Tanggal daftar.

Aksi:

- Block user.
- Activate user.
- Ubah role jika diperlukan.

Untuk MVP, fitur ubah role bisa dibatasi hanya admin utama.

---

## 14. Struktur Folder Project

```text
slangnesia/
│
├── index.php
├── search.php
├── slang_detail.php
├── submit_slang.php
├── login.php
├── register.php
├── logout.php
├── category.php
├── trending.php
├── report.php
├── vote.php
│
├── config/
│   ├── database.php
│   ├── session.php
│   └── helper.php
│
├── includes/
│   ├── header.php
│   ├── navbar.php
│   ├── footer.php
│   ├── auth_check.php
│   └── admin_check.php
│
├── admin/
│   ├── index.php
│   ├── dashboard.php
│   ├── slang_pending.php
│   ├── slang_review.php
│   ├── slang_edit.php
│   ├── category_list.php
│   ├── category_form.php
│   ├── report_list.php
│   ├── user_list.php
│   └── logout.php
│
├── assets/
│   ├── css/
│   │   └── style.css
│   ├── js/
│   │   └── main.js
│   └── img/
│
└── uploads/
```

Catatan:

- Folder `uploads` disiapkan untuk pengembangan nanti jika ingin menambahkan gambar/meme/source screenshot.
- Pada MVP awal, upload file belum wajib.

---

## 15. File Konfigurasi

### 15.1 `config/database.php`

Berisi koneksi database menggunakan PDO.

Standar koneksi:

- Host.
- Database name.
- Username.
- Password.
- Charset UTF-8.
- Error mode exception.

Wajib menggunakan prepared statement untuk query yang menerima input user.

Konfigurasi default XAMPP yang boleh digunakan untuk development lokal:

```php
$host = 'localhost';
$dbname = 'slangnesia';
$username = 'root';
$password = '';
```

Catatan penting:

- Jangan hardcode credential production.
- Untuk MVP lokal XAMPP, credential di atas boleh dipakai jika memang sesuai environment user.
- Jika koneksi gagal, tampilkan pesan error development yang jelas, lalu minta user memeriksa service MySQL dan credential.

### 15.2 `config/session.php`

Berisi konfigurasi session.

Fungsi:

- Start session.
- Cek login.
- Ambil user login.
- Destroy session.

### 15.3 `config/helper.php`

Berisi helper umum.

Fungsi yang direkomendasikan:

- `e($string)` untuk escaping HTML.
- `slugify($string)` untuk membuat slug.
- `redirect($url)`.
- `is_logged_in()`.
- `is_admin()`.
- `current_user_id()`.
- `format_date($date)`.
- `badge_class($type, $value)`.
- `csrf_token()`.
- `verify_csrf_token($token)`.

---

## 16. Database Design

Database utama MVP menggunakan 7 tabel:

1. `users`
2. `categories`
3. `slang_terms`
4. `tags`
5. `slang_tags`
6. `votes`
7. `reports`

---

## 17. SQL Schema

### 17.1 Table `users`

```sql
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    role ENUM('user','admin') DEFAULT 'user',
    status ENUM('active','blocked') DEFAULT 'active',
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME NULL
);
```

### 17.2 Table `categories`

```sql
CREATE TABLE categories (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    slug VARCHAR(120) NOT NULL UNIQUE,
    description TEXT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME NULL
);
```

### 17.3 Table `slang_terms`

```sql
CREATE TABLE slang_terms (
    id INT AUTO_INCREMENT PRIMARY KEY,
    term VARCHAR(150) NOT NULL,
    slug VARCHAR(180) NOT NULL UNIQUE,
    short_definition VARCHAR(255) NOT NULL,
    long_definition TEXT NULL,
    standard_equivalent VARCHAR(255) NULL,
    example_slang TEXT NULL,
    example_formal TEXT NULL,
    origin TEXT NULL,
    category_id INT NULL,

    formality_level ENUM('sangat_informal','informal','netral','semi_formal') DEFAULT 'informal',
    sensitivity_level ENUM('aman','kasar','vulgar','ofensif','sensitif') DEFAULT 'aman',
    confidence_level ENUM('verified','community_accepted','emerging','disputed') DEFAULT 'emerging',

    status ENUM('pending','published','rejected','archived') DEFAULT 'pending',

    created_by INT NULL,
    reviewed_by INT NULL,
    review_note TEXT NULL,

    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME NULL,
    published_at DATETIME NULL,

    FOREIGN KEY (category_id) REFERENCES categories(id) ON DELETE SET NULL,
    FOREIGN KEY (created_by) REFERENCES users(id) ON DELETE SET NULL,
    FOREIGN KEY (reviewed_by) REFERENCES users(id) ON DELETE SET NULL
);
```

### 17.4 Table `tags`

```sql
CREATE TABLE tags (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    slug VARCHAR(120) NOT NULL UNIQUE,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);
```

### 17.5 Table `slang_tags`

```sql
CREATE TABLE slang_tags (
    id INT AUTO_INCREMENT PRIMARY KEY,
    slang_id INT NOT NULL,
    tag_id INT NOT NULL,
    FOREIGN KEY (slang_id) REFERENCES slang_terms(id) ON DELETE CASCADE,
    FOREIGN KEY (tag_id) REFERENCES tags(id) ON DELETE CASCADE
);
```

### 17.6 Table `votes`

```sql
CREATE TABLE votes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    slang_id INT NOT NULL,
    user_id INT NOT NULL,
    vote_type ENUM('accurate','inaccurate') NOT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,

    UNIQUE KEY unique_vote (slang_id, user_id),
    FOREIGN KEY (slang_id) REFERENCES slang_terms(id) ON DELETE CASCADE,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);
```

### 17.7 Table `reports`

```sql
CREATE TABLE reports (
    id INT AUTO_INCREMENT PRIMARY KEY,
    slang_id INT NOT NULL,
    user_id INT NULL,
    reason ENUM('definisi_salah','konten_ofensif','spam','asal_usul_meragukan','lainnya') NOT NULL,
    description TEXT NULL,
    status ENUM('open','reviewed','closed') DEFAULT 'open',
    reviewed_by INT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    reviewed_at DATETIME NULL,

    FOREIGN KEY (slang_id) REFERENCES slang_terms(id) ON DELETE CASCADE,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE SET NULL,
    FOREIGN KEY (reviewed_by) REFERENCES users(id) ON DELETE SET NULL
);
```

---

## 18. Index Database yang Direkomendasikan

Untuk performa MVP, tambahkan index berikut.

```sql
CREATE INDEX idx_slang_status ON slang_terms(status);
CREATE INDEX idx_slang_slug ON slang_terms(slug);
CREATE INDEX idx_slang_term ON slang_terms(term);
CREATE INDEX idx_slang_category ON slang_terms(category_id);
CREATE INDEX idx_slang_created_at ON slang_terms(created_at);
CREATE INDEX idx_reports_status ON reports(status);
CREATE INDEX idx_votes_slang ON votes(slang_id);
```

Jika MySQL/MariaDB mendukung fulltext dan data mulai banyak, bisa tambahkan nanti:

```sql
ALTER TABLE slang_terms
ADD FULLTEXT fulltext_slang_search (term, short_definition, long_definition, standard_equivalent);
```

Untuk MVP paling awal, `LIKE` sudah cukup.

---

## 19. Data Awal Kategori

Seed kategori awal:

```sql
INSERT INTO categories (name, slug, description) VALUES
('Internet Slang', 'internet-slang', 'Slang yang populer di internet, media sosial, forum, dan platform digital.'),
('Slang Sehari-hari', 'slang-sehari-hari', 'Slang yang umum digunakan dalam percakapan santai sehari-hari.'),
('Slang Daerah', 'slang-daerah', 'Slang yang berasal dari daerah atau komunitas lokal tertentu di Indonesia.'),
('Slang Game', 'slang-game', 'Istilah slang yang sering digunakan dalam dunia game dan komunitas gamer.'),
('Slang Sekolah/Kampus', 'slang-sekolah-kampus', 'Slang yang sering digunakan di lingkungan sekolah, kampus, atau pergaulan pelajar.'),
('Slang Kantor', 'slang-kantor', 'Slang yang sering muncul di lingkungan kerja atau percakapan profesional santai.'),
('Meme Phrase', 'meme-phrase', 'Frasa populer yang berasal dari meme atau budaya internet.'),
('Singkatan', 'singkatan', 'Slang berbentuk singkatan atau akronim.'),
('Serapan Bahasa Asing', 'serapan-bahasa-asing', 'Slang yang berasal dari bahasa asing dan digunakan dalam konteks Indonesia.'),
('Kata Sensitif', 'kata-sensitif', 'Kata atau istilah yang memerlukan kehati-hatian dalam penggunaan.');
```

---

## 20. Data Awal Tag

Seed tag awal:

```sql
INSERT INTO tags (name, slug) VALUES
('gen-z', 'gen-z'),
('tiktok', 'tiktok'),
('twitter', 'twitter'),
('instagram', 'instagram'),
('discord', 'discord'),
('game', 'game'),
('meme', 'meme'),
('chat', 'chat'),
('jaksel', 'jaksel'),
('jawa', 'jawa'),
('sunda', 'sunda'),
('medan', 'medan'),
('makassar', 'makassar'),
('fandom', 'fandom'),
('kpop', 'kpop'),
('sekolah', 'sekolah'),
('kampus', 'kampus'),
('kantor', 'kantor'),
('toxic', 'toxic'),
('formal-equivalent', 'formal-equivalent'),
('regional', 'regional'),
('english-derived', 'english-derived');
```

---

## 21. Contoh Data Slang Awal

Seed lengkap akan dibuat di `seed.md` nanti. Untuk testing awal, minimal siapkan 3 sampai 10 slang.

### 21.1 Mager

- Term: Mager
- Slug: mager
- Short definition: Malas gerak atau enggan melakukan aktivitas.
- Long definition: Mager adalah slang dari “malas gerak”, digunakan untuk menggambarkan keadaan ketika seseorang merasa enggan melakukan aktivitas atau bergerak dari tempatnya.
- Standard equivalent: Enggan beraktivitas / malas bergerak.
- Example slang: Aku mager keluar rumah hari ini.
- Example formal: Saya sedang enggan keluar rumah hari ini.
- Origin: Singkatan dari “malas gerak”.
- Category: Slang Sehari-hari
- Formality: informal
- Sensitivity: aman
- Confidence: verified
- Status: published

### 21.2 Salting

- Term: Salting
- Slug: salting
- Short definition: Salah tingkah karena malu, gugup, atau tersipu.
- Standard equivalent: Salah tingkah / gugup.
- Example slang: Dia salting pas dipuji.
- Example formal: Dia menjadi salah tingkah ketika dipuji.
- Origin: Singkatan dari “salah tingkah”.
- Category: Singkatan
- Formality: informal
- Sensitivity: aman
- Confidence: community_accepted
- Status: published

### 21.3 Ngegas

- Term: Ngegas
- Slug: ngegas
- Short definition: Bereaksi terlalu keras, marah, atau defensif secara tiba-tiba.
- Standard equivalent: Bereaksi berlebihan / berbicara dengan nada tinggi.
- Example slang: Baru ditanya dikit kok ngegas?
- Example formal: Mengapa kamu bereaksi begitu keras padahal hanya ditanya sedikit?
- Origin: Berasal dari metafora “gas” sebagai dorongan atau peningkatan intensitas.
- Category: Slang Sehari-hari
- Formality: informal
- Sensitivity: aman
- Confidence: community_accepted
- Status: published

---

## 22. Flow Sistem

### 22.1 Flow Pencarian Slang

```text
User membuka homepage
        ↓
User mengetik keyword di search bar
        ↓
Sistem redirect ke search.php?q=keyword
        ↓
Sistem mencari slang published berdasarkan keyword
        ↓
Jika hasil ada: tampilkan list slang
        ↓
User klik slang
        ↓
Sistem membuka slang_detail.php?slug=slug
```

### 22.2 Flow Submit Slang

```text
User login
        ↓
User membuka submit_slang.php
        ↓
User mengisi form slang
        ↓
Sistem validasi input
        ↓
Jika valid: simpan ke slang_terms
        ↓
Status = pending
        ↓
User melihat pesan sukses
        ↓
Admin mereview di dashboard
```

### 22.3 Flow Review Admin

```text
Admin login
        ↓
Admin membuka slang_pending.php
        ↓
Admin memilih salah satu submission
        ↓
Admin membuka slang_review.php?id=ID
        ↓
Admin membaca dan mengedit data jika perlu
        ↓
Admin memilih approve atau reject
        ↓
Jika approve: status = published
        ↓
Jika reject: status = rejected dan review_note disimpan
```

### 22.4 Flow Voting

```text
User login
        ↓
User membuka halaman detail slang
        ↓
User klik Akurat atau Kurang Akurat
        ↓
Sistem cek apakah user sudah pernah vote
        ↓
Jika belum: insert vote
        ↓
Jika sudah: update vote_type
        ↓
Sistem kembali ke halaman detail
```

### 22.5 Flow Report

```text
User login
        ↓
User membuka halaman detail slang
        ↓
User klik Laporkan
        ↓
User memilih alasan dan mengisi deskripsi
        ↓
Sistem menyimpan report status open
        ↓
Admin melihat report di dashboard
        ↓
Admin review dan close jika selesai
```

---

## 23. Aturan Validasi Input

### 23.1 Register

- Name wajib.
- Email wajib.
- Email harus valid.
- Email harus unik.
- Password wajib.
- Password minimal 6 karakter.
- Konfirmasi password harus sama.

### 23.2 Login

- Email wajib.
- Password wajib.
- User harus ditemukan.
- Password harus sesuai `password_verify()`.
- Status user harus `active`.

### 23.3 Submit Slang

Field wajib:

- term
- short_definition
- category_id

Field sangat direkomendasikan:

- standard_equivalent
- example_slang
- example_formal

Validasi:

- Term minimal 2 karakter.
- Term maksimal 150 karakter.
- Short definition maksimal 255 karakter.
- Slug harus unik.
- Category harus valid.
- Formality harus salah satu enum valid.
- Sensitivity harus salah satu enum valid.

Jika slug sudah ada:

- Tampilkan pesan bahwa slang sudah ada.
- Arahkan user ke halaman slang tersebut.

### 23.4 Report

- User harus login.
- Slang harus valid.
- Reason wajib.
- Description opsional, tetapi disarankan.

### 23.5 Vote

- User harus login.
- Slang harus valid.
- Vote type harus `accurate` atau `inaccurate`.
- Satu user hanya boleh punya satu vote per slang.

---

## 24. Security Requirement

### 24.1 Password

Password wajib disimpan menggunakan:

```php
password_hash($password, PASSWORD_DEFAULT)
```

Verifikasi menggunakan:

```php
password_verify($password, $hash)
```

### 24.2 SQL Injection Protection

Semua query yang menerima input user wajib menggunakan prepared statement.

Tidak boleh menggabungkan input user langsung ke SQL.

### 24.3 XSS Protection

Semua output dari database yang ditampilkan ke HTML wajib di-escape.

Gunakan helper:

```php
function e($value) {
    return htmlspecialchars($value ?? '', ENT_QUOTES, 'UTF-8');
}
```

### 24.4 Session Protection

- Gunakan `session_start()` di file session.
- Regenerate session ID setelah login.
- Cek role sebelum masuk admin.
- Logout harus destroy session.

### 24.5 Admin Protection

Semua halaman `/admin/` wajib include `admin_check.php`.

Jika user belum login:

- Redirect ke login.

Jika user bukan admin:

- Redirect ke homepage atau tampilkan 403.

### 24.6 CSRF Protection

Untuk MVP awal, minimal gunakan token CSRF sederhana pada form penting:

- Login.
- Register.
- Submit slang.
- Review slang.
- Vote.
- Report.

Token disimpan di session dan divalidasi saat POST.

---

## 25. UI/UX Guideline Ringkas

UI detail akan dibuat di `ui.md` nanti. Untuk MVP awal, gunakan arahan berikut agar implementasi tidak kosong secara visual.

### 25.1 Style Umum

Gunakan Bootstrap 5 untuk mempercepat development.

Karakter visual:

- Modern.
- Bersih.
- Playful secukupnya.
- Banyak card.
- Badge untuk kategori/status.
- Search bar besar.
- Mobile friendly.

### 25.2 Badge

Badge wajib ada untuk:

- Category.
- Formality level.
- Sensitivity level.
- Confidence level.

Contoh:

```text
Internet Slang | Informal | Aman | Community Accepted
```

### 25.3 Empty State

Search tidak ditemukan:

> Belum ada slang dengan kata tersebut. Jadilah yang pertama menambahkannya.

Pending kosong:

> Tidak ada slang yang menunggu review.

Report kosong:

> Tidak ada laporan terbuka.

### 25.4 Mobile First

Karena pengguna kemungkinan besar datang dari mobile, semua halaman harus nyaman dibuka dari HP.

Prioritas mobile:

- Search bar besar.
- Card slang mudah dibaca.
- Tombol vote/report tidak terlalu kecil.
- Form submit tidak terlalu padat.

---

## 26. SEO Requirement

SEO sangat penting karena banyak pengguna akan mencari dari Google.

### 26.1 Title Page

Detail slang:

```text
Arti [term] dalam Bahasa Gaul | Slangnesia
```

Contoh:

```text
Arti Mager dalam Bahasa Gaul | Slangnesia
```

### 26.2 Meta Description

Gunakan short definition + padanan baku.

Contoh:

```text
Mager adalah slang dari malas gerak. Pelajari arti, contoh penggunaan, asal-usul, dan padanan bahasa bakunya di Slangnesia.
```

### 26.3 URL Slug

MVP:

```text
slang_detail.php?slug=mager
```

Pengembangan berikutnya:

```text
/slang/mager
```

### 26.4 Heading

Setiap detail slang harus punya:

- H1: Term.
- H2: Arti.
- H2: Padanan Bahasa Baku.
- H2: Contoh Penggunaan.
- H2: Asal-usul.

---

## 27. Voting Logic

Voting MVP hanya dua jenis:

- accurate
- inaccurate

### 27.1 Aturan

- Hanya user login yang bisa vote.
- Satu user satu vote per slang.
- Jika user mengganti vote, update data lama.

### 27.2 Tampilan

Di halaman detail slang:

```text
Apakah definisi ini akurat?
[ Akurat ] [ Kurang Akurat ]
```

Tampilkan jumlah:

```text
23 pengguna menilai akurat
4 pengguna menilai kurang akurat
```

---

## 28. Report Logic

Report digunakan untuk menjaga kualitas.

### 28.1 Alasan Report

- definisi_salah
- konten_ofensif
- spam
- asal_usul_meragukan
- lainnya

### 28.2 Status Report

- open
- reviewed
- closed

### 28.3 Admin Action

Admin dapat:

- Membaca report.
- Membuka slang terkait.
- Mengedit slang.
- Mengarsipkan slang.
- Menutup report.

---

## 29. Slug Logic

Slug dibuat dari term.

Contoh:

- “Mager” → `mager`
- “Menyala Abangku” → `menyala-abangku`
- “No Counter” → `no-counter`

Jika slug sudah ada, opsi:

1. Tolak submit dan arahkan user ke entri yang sudah ada.
2. Tambahkan suffix angka otomatis.

Untuk MVP, rekomendasi:

- Jika slug sudah ada, tolak submit dan tampilkan link ke entri yang sudah ada.

Alasannya:

- Menghindari duplikasi.
- Lebih mudah untuk kurasi.

---

## 30. Search Logic

Untuk MVP awal, gunakan SQL LIKE.

Field dicari:

- term
- short_definition
- long_definition
- standard_equivalent

Query dasar:

```sql
SELECT * FROM slang_terms
WHERE status = 'published'
AND (
    term LIKE :keyword
    OR short_definition LIKE :keyword
    OR long_definition LIKE :keyword
    OR standard_equivalent LIKE :keyword
)
ORDER BY published_at DESC;
```

Jika data mulai banyak, upgrade ke FULLTEXT.

---

## 31. Trending Logic

MVP trending dapat dihitung sederhana.

Opsi 1: berdasarkan total vote akurat.

```sql
SELECT s.*, COUNT(v.id) AS vote_count
FROM slang_terms s
LEFT JOIN votes v ON s.id = v.slang_id AND v.vote_type = 'accurate'
WHERE s.status = 'published'
GROUP BY s.id
ORDER BY vote_count DESC, s.published_at DESC
LIMIT 10;
```

Opsi 2: berdasarkan slang terbaru.

Rekomendasi MVP:

- Gunakan vote count.
- Jika vote belum banyak, fallback ke published terbaru.

---

## 32. Editorial Guideline

### 32.1 Definisi Baik

Definisi yang baik harus:

- Jelas.
- Ringkas.
- Tidak terlalu bercanda.
- Bisa dipahami orang luar komunitas.
- Menjelaskan konteks.
- Tidak menyerang individu/kelompok.

Contoh baik:

> Mager adalah slang dari “malas gerak”, digunakan untuk menggambarkan rasa enggan melakukan aktivitas.

### 32.2 Definisi Buruk

Definisi buruk:

- Terlalu bercanda.
- Terlalu internal joke.
- Tidak menjelaskan arti.
- Menghina orang atau kelompok.
- Tidak memberi konteks.

Contoh buruk:

> Mager adalah penyakit kaum rebahan.

Kalimat seperti ini boleh menjadi komentar lucu, tetapi tidak cocok sebagai definisi utama.

### 32.3 Asal-usul

Jika asal-usul tidak pasti, jangan ditulis seolah-olah pasti.

Gunakan frasa:

- “Diduga berasal dari...”
- “Kemungkinan populer melalui...”
- “Belum ada asal-usul yang pasti...”
- “Dalam penggunaan komunitas...”

### 32.4 Kata Sensitif

Untuk slang sensitif:

- Jangan berikan contoh yang menyerang langsung kelompok tertentu.
- Jelaskan bahwa kata tersebut berisiko menyinggung.
- Gunakan sensitivity level yang sesuai.
- Gunakan tone edukatif.

---

## 33. Roadmap Development

### Phase 1 — Foundation

Target: website bisa login, register, dan terkoneksi database.

Task:

1. Setup project folder.
2. Setup database.
3. Buat `database.php`.
4. Buat `session.php`.
5. Buat `helper.php`.
6. Buat layout header, navbar, footer.
7. Buat register.
8. Buat login.
9. Buat logout.
10. Buat role check admin.

### Phase 2 — Dictionary Core

Target: slang bisa ditampilkan dan dicari.

Task:

1. Buat tabel slang.
2. Seed kategori.
3. Seed beberapa slang awal.
4. Buat homepage.
5. Buat search.
6. Buat detail slang.
7. Buat category page.
8. Buat trending sederhana.

### Phase 3 — Community Contribution

Target: user bisa submit slang dan admin bisa review.

Task:

1. Buat submit slang.
2. Simpan submission sebagai pending.
3. Buat admin dashboard.
4. Buat pending slang list.
5. Buat review slang.
6. Buat approve/reject.
7. Buat edit slang admin.

### Phase 4 — Trust & Safety

Target: user bisa vote dan report.

Task:

1. Buat vote.php.
2. Tampilkan vote count di detail.
3. Buat report form.
4. Buat report list admin.
5. Buat close/review report.
6. Buat archive slang.

### Phase 5 — Polish MVP

Target: MVP nyaman digunakan.

Task:

1. Perbaiki tampilan Bootstrap.
2. Tambahkan badge visual.
3. Tambahkan SEO title dan meta description.
4. Tambahkan empty state.
5. Tambahkan validasi form lebih rapi.
6. Tambahkan responsive check.
7. Tambahkan sample content 50 sampai 100 slang awal setelah `seed.md` tersedia.

---

## 34. Acceptance Criteria MVP

MVP dianggap selesai jika:

1. User dapat register dan login.
2. Admin dapat login dan masuk dashboard.
3. Homepage menampilkan search bar, slang terbaru, dan kategori.
4. User dapat mencari slang published.
5. User dapat membuka detail slang.
6. Detail slang menampilkan arti, padanan baku, contoh, origin, kategori, formalitas, sensitivitas, dan confidence.
7. User login dapat submit slang.
8. Slang submit masuk sebagai pending.
9. Admin dapat approve/reject slang.
10. Slang approved tampil publik.
11. User login dapat vote slang.
12. User login dapat report slang.
13. Admin dapat melihat dan menutup report.
14. Admin dapat mengelola kategori.
15. Halaman terlindungi dari akses role yang salah.
16. Input user menggunakan prepared statement.
17. Output user di-escape untuk mencegah XSS.
18. CSRF token digunakan pada form POST penting.
19. Website berjalan di XAMPP lokal melalui folder `htdocs/slangnesia`.

---

## 35. XAMPP, PHP, dan MySQL Environment Check

Bagian ini wajib dilakukan sebelum coding atau sebelum menjalankan hasil dari Codex.

### 35.1 Asumsi environment lokal

Asumsi default:

- User menggunakan XAMPP.
- Project ditempatkan di folder `htdocs/slangnesia`.
- Apache dijalankan dari XAMPP Control Panel.
- MySQL/MariaDB dijalankan dari XAMPP Control Panel.
- Database name: `slangnesia`.
- Development DB user: `root`.
- Development DB password: kosong, kecuali user sudah mengubahnya.

Jika salah satu asumsi tidak sesuai, jangan menebak. Tanyakan atau minta user mengonfirmasi.

### 35.2 PHP version check

Sebelum implementasi, cek versi PHP.

Command umum:

```bash
php -v
```

Jika PHP tidak terbaca dari PATH dan XAMPP ada di Windows, gunakan:

```text
C:\xampp\php\php.exe -v
```

PowerShell:

```powershell
& "C:\xampp\php\php.exe" -v
```

Target rekomendasi:

- PHP 8.0 atau lebih baru.
- Jika PHP di bawah 8.0, hentikan implementasi dan laporkan, karena proyek sebaiknya ditulis untuk PHP modern.

### 35.3 PHP extension check

Pastikan extension berikut aktif:

- PDO
- pdo_mysql
- mbstring, jika tersedia

Command umum:

```bash
php -m
```

Windows XAMPP:

```text
C:\xampp\php\php.exe -m
```

PowerShell:

```powershell
& "C:\xampp\php\php.exe" -m
```

Yang harus terlihat minimal:

```text
PDO
pdo_mysql
```

Jika `pdo_mysql` tidak aktif, jangan lanjut coding database. Minta user mengaktifkan extension di `php.ini` atau memastikan PHP XAMPP yang benar digunakan.

### 35.4 MySQL/MariaDB version check

Command umum:

```bash
mysql --version
```

Windows XAMPP:

```text
C:\xampp\mysql\bin\mysql.exe --version
```

PowerShell:

```powershell
& "C:\xampp\mysql\bin\mysql.exe" --version
```

Target:

- MySQL 5.7+ atau MariaDB 10.3+ sudah cukup untuk MVP.
- Hindari fitur SQL modern yang tidak perlu.
- Gunakan syntax MySQL/MariaDB standar.

### 35.5 Database connection check

Setelah MySQL berjalan, cek koneksi database.

Jika memakai XAMPP default:

```bash
mysql -u root -e "SELECT VERSION();"
```

Windows XAMPP:

```text
C:\xampp\mysql\bin\mysql.exe -u root -e "SELECT VERSION();"
```

Jika root memiliki password, gunakan:

```bash
mysql -u root -p -e "SELECT VERSION();"
```

Jika command gagal:

- Jangan mengasumsikan password.
- Pastikan MySQL aktif di XAMPP Control Panel.
- Minta user memberikan credential database lokal.

### 35.6 Project URL lokal

Jika project berada di:

```text
C:\xampp\htdocs\slangnesia
```

Maka URL lokal:

```text
http://localhost/slangnesia/
```

Admin URL:

```text
http://localhost/slangnesia/admin/dashboard.php
```

### 35.7 Database setup manual

Database bisa dibuat lewat phpMyAdmin atau CLI.

CLI:

```sql
CREATE DATABASE slangnesia CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
```

Semua tabel harus dibuat dengan charset `utf8mb4` agar aman untuk teks Indonesia, emoji, dan simbol internet.

---

## 36. Implementation Rules for Codex or Any Coding Agent

Bagian ini wajib dibaca sebelum implementasi. Tujuannya agar hasil coding tetap sederhana, tidak melebar, dan mudah dicek.

### 36.1 Think Before Coding

Don't assume. Don't hide confusion. Surface tradeoffs.

Before implementing:

- State your assumptions explicitly. If uncertain, ask.
- If multiple interpretations exist, present them; don't pick silently.
- If a simpler approach exists, say so. Push back when warranted.
- If something is unclear, stop. Name what's confusing. Ask.

Dalam konteks Slangnesia:

- Jangan mengasumsikan versi PHP/MySQL sebelum dicek.
- Jangan mengasumsikan password database.
- Jangan mengasumsikan framework dipakai. MVP ini tidak memakai framework.
- Jangan mengubah scope dari PHP + MySQL procedural kecuali diminta.
- Jangan menambahkan fitur yang belum ada di design document.

### 36.2 Simplicity First

Minimum code that solves the problem. Nothing speculative.

Rules:

- No features beyond what was asked.
- No abstractions for single-use code.
- No flexibility or configurability that wasn't requested.
- No error handling for impossible scenarios.
- If you write 200 lines and it could be 50, rewrite it.
- Ask yourself: "Would a senior engineer say this is overcomplicated?" If yes, simplify.

Dalam konteks Slangnesia:

- Gunakan PHP procedural sederhana.
- Tidak perlu membuat custom framework.
- Tidak perlu membuat router kompleks.
- Tidak perlu memakai Composer.
- Tidak perlu ORM.
- Tidak perlu class/service layer jika fungsi helper sederhana cukup.
- Tidak perlu sistem permission kompleks di luar role `user` dan `admin`.
- Tidak perlu build pipeline frontend.

### 36.3 Surgical Changes

Touch only what you must. Clean up only your own mess.

When editing existing code:

- Don't improve adjacent code, comments, or formatting.
- Don't refactor things that aren't broken.
- Match existing style, even if you'd do it differently.
- If you notice unrelated dead code, mention it; don't delete it.

When your changes create orphans:

- Remove imports/variables/functions that YOUR changes made unused.
- Don't remove pre-existing dead code unless asked.

The test:

> Every changed line should trace directly to the user's request.

Dalam konteks Slangnesia:

- Jika hanya memperbaiki vote, jangan ubah login.
- Jika hanya memperbaiki search, jangan ubah dashboard admin.
- Jika hanya menambah report, jangan refactor semua file include.
- Jika menemukan potensi masalah lain, catat sebagai rekomendasi, bukan langsung diubah.

### 36.4 Goal-Driven Execution

Define success criteria. Loop until verified.

Transform tasks into verifiable goals:

- "Add validation" → "Write checks for invalid inputs, then make them pass."
- "Fix the bug" → "Reproduce the bug, then make it pass."
- "Refactor X" → "Ensure behavior works before and after."

For multi-step tasks, state a brief plan:

1. [Step] → verify: [check]
2. [Step] → verify: [check]
3. [Step] → verify: [check]

Strong success criteria let you loop independently. Weak criteria like "make it work" require constant clarification.

Dalam konteks Slangnesia, setiap implementasi harus punya verifikasi manual minimal:

- Register berhasil.
- Login berhasil.
- Admin bisa masuk dashboard.
- Search hanya menampilkan `published`.
- Submit user masuk sebagai `pending`.
- Admin bisa approve.
- Setelah approve, slang tampil publik.
- Vote hanya bisa dilakukan user login.
- Report hanya bisa dilakukan user login.
- Non-admin tidak bisa membuka `/admin/`.

---

## 37. Codex Implementation Prompt

Gunakan prompt berikut ketika meminta Codex membangun website dari dokumen ini.

```text
You are implementing the Slangnesia MVP based on design.md.

Before coding, do not assume the environment. First check and report:
1. PHP version.
2. PHP modules, especially PDO and pdo_mysql.
3. MySQL/MariaDB version.
4. Whether this project is intended to run under XAMPP htdocs.

Use these checks where applicable:
- php -v
- php -m
- mysql --version
- mysql -u root -e "SELECT VERSION();"

If PHP or MySQL is not available from PATH and this is Windows XAMPP, use:
- C:\xampp\php\php.exe -v
- C:\xampp\php\php.exe -m
- C:\xampp\mysql\bin\mysql.exe --version
- C:\xampp\mysql\bin\mysql.exe -u root -e "SELECT VERSION();"

Assumptions for implementation:
- Use PHP + MySQL only.
- Use simple procedural PHP.
- No framework.
- No Composer.
- No ORM.
- No frontend build tooling.
- Bootstrap via CDN is acceptable for MVP.
- Use PDO prepared statements for database access.
- Use password_hash and password_verify.
- Escape HTML output using a helper function.
- Use CSRF token helpers for POST forms.
- Keep URLs query-based, for example slang_detail.php?slug=mager.
- Put the project in a slangnesia folder suitable for XAMPP htdocs.

Implementation order:
1. Create folder structure.
   Verify: files and folders match design.md.
2. Create database.sql with schema, indexes, and seed categories/tags.
   Verify: SQL can be imported without errors.
3. Create config/database.php, config/session.php, and config/helper.php.
   Verify: database connection works.
4. Create shared includes: header, navbar, footer, auth_check, admin_check.
   Verify: pages can include them without errors.
5. Implement register, login, logout.
   Verify: user can register, login, and logout.
6. Implement homepage, search, category, trending, slang_detail.
   Verify: published slang appears and search works.
7. Implement submit_slang for logged-in users.
   Verify: submitted slang becomes pending.
8. Implement admin dashboard and slang review.
   Verify: admin can approve/reject slang.
9. Implement voting.
   Verify: one vote per user per slang, vote can be updated.
10. Implement reporting.
   Verify: user can report slang and admin can close reports.

Engineering rules:
- Think before coding.
- State assumptions explicitly.
- If unclear, ask instead of guessing.
- Keep the implementation simple.
- Do not build features outside the MVP.
- Make surgical changes only.
- Do not refactor unrelated code.
- Every changed line should support the requested task.

Success criteria:
- The site runs locally at http://localhost/slangnesia/.
- Register/login/logout work.
- Admin dashboard is protected.
- Published slang can be searched and opened.
- Users can submit slang.
- Admin can approve/reject slang.
- Approved slang becomes public.
- Users can vote and report.
- Basic security is implemented: prepared statements, escaping, password hashing, session checks, and CSRF for POST forms.
```

---

## 38. Initial Admin Account Strategy

MVP membutuhkan minimal satu admin.

Jangan hardcode password admin di repository.

Rekomendasi cara paling sederhana:

1. Jalankan website.
2. Register user pertama lewat `register.php`.
3. Ubah role user tersebut menjadi admin melalui phpMyAdmin atau CLI.

Contoh SQL:

```sql
UPDATE users
SET role = 'admin'
WHERE email = 'email-admin@example.com';
```

Setelah itu, login kembali sebagai admin.

Alternatif:

- Buat script `create_admin.php` sementara untuk development.
- Setelah admin berhasil dibuat, hapus script tersebut.

Untuk MVP, cara update role manual lebih sederhana dan lebih aman daripada menyimpan default admin password di kode.

---

## 39. Known Risks and Common Small Errors

Dokumen ini cukup jelas untuk membangun MVP, tetapi kesalahan kecil masih mungkin terjadi. Daftar ini harus diperhatikan saat implementasi.

### 39.1 Environment mismatch

Risiko:

- PHP CLI yang dicek bukan PHP dari XAMPP.
- MySQL CLI tidak ada di PATH.
- Apache memakai PHP XAMPP, tetapi terminal memakai PHP lain.

Mitigasi:

- Cek `php -v`.
- Jika di Windows, cek `C:\xampp\php\php.exe -v`.
- Pastikan `pdo_mysql` aktif pada PHP yang dipakai Apache/XAMPP.

### 39.2 Database credential mismatch

Risiko:

- XAMPP root password tidak kosong.
- MySQL service belum berjalan.

Mitigasi:

- Jangan mengasumsikan password jika koneksi gagal.
- Cek dari XAMPP Control Panel.
- Sesuaikan `config/database.php`.

### 39.3 Enum value mismatch

Risiko:

- Form mengirim nilai yang tidak sama dengan enum database.

Mitigasi:

- Semua select option harus memakai value persis seperti enum:
  - `sangat_informal`, `informal`, `netral`, `semi_formal`
  - `aman`, `kasar`, `vulgar`, `ofensif`, `sensitif`
  - `verified`, `community_accepted`, `emerging`, `disputed`
  - `pending`, `published`, `rejected`, `archived`

### 39.4 Slug duplicate

Risiko:

- User submit slang yang sudah ada.

Mitigasi:

- Cek slug sebelum insert.
- Jika sudah ada, tampilkan pesan dan link ke entri yang sudah ada.

### 39.5 Missing admin account

Risiko:

- Website sudah berjalan tetapi tidak ada admin.

Mitigasi:

- Register user pertama.
- Update role menjadi admin via phpMyAdmin/CLI.

### 39.6 Public page accidentally shows pending slang

Risiko:

- Search/detail/category menampilkan konten `pending` atau `rejected`.

Mitigasi:

- Semua query public wajib filter `status = 'published'`.

### 39.7 Unsafe output

Risiko:

- Konten dari user ditampilkan tanpa escaping.

Mitigasi:

- Gunakan `e()` untuk semua output user-generated content.

---

## 40. Manual Verification Checklist

Setelah implementasi, lakukan checklist berikut.

### 40.1 Environment

- [ ] Apache XAMPP aktif.
- [ ] MySQL XAMPP aktif.
- [ ] PHP version sudah dicek.
- [ ] MySQL/MariaDB version sudah dicek.
- [ ] `PDO` aktif.
- [ ] `pdo_mysql` aktif.
- [ ] Database `slangnesia` sudah dibuat.
- [ ] `database.sql` berhasil diimport.

### 40.2 Auth

- [ ] User bisa register.
- [ ] Password tersimpan sebagai hash, bukan plain text.
- [ ] User bisa login.
- [ ] User bisa logout.
- [ ] Blocked user tidak bisa login.

### 40.3 Admin

- [ ] User admin bisa membuka dashboard.
- [ ] User biasa tidak bisa membuka dashboard.
- [ ] Guest tidak bisa membuka dashboard.
- [ ] Admin bisa melihat pending slang.
- [ ] Admin bisa approve slang.
- [ ] Admin bisa reject slang.

### 40.4 Public Dictionary

- [ ] Homepage terbuka.
- [ ] Search bar bekerja.
- [ ] Search hanya menampilkan published slang.
- [ ] Detail slang tampil berdasarkan slug.
- [ ] Category page tampil.
- [ ] Trending page tampil.

### 40.5 Contribution

- [ ] User login bisa submit slang.
- [ ] Guest tidak bisa submit slang.
- [ ] Submission masuk sebagai pending.
- [ ] Slug duplicate ditangani.

### 40.6 Voting and Report

- [ ] User login bisa vote.
- [ ] Guest tidak bisa vote.
- [ ] Satu user hanya punya satu vote per slang.
- [ ] User bisa mengganti vote.
- [ ] User login bisa report slang.
- [ ] Guest tidak bisa report.
- [ ] Admin bisa melihat report.
- [ ] Admin bisa close report.

### 40.7 Security

- [ ] Semua input database memakai prepared statement.
- [ ] Semua output user-generated content memakai `e()`.
- [ ] Form POST memakai CSRF token.
- [ ] Session ID regenerate setelah login.
- [ ] Admin pages dilindungi `admin_check.php`.

---

## 41. Future Development

Setelah MVP stabil, fitur berikut dapat dikembangkan.

### 41.1 AI Slang Explainer

User memasukkan kalimat slang, lalu sistem menjelaskan arti dan versi bakunya.

### 41.2 AI Formalizer

Mengubah kalimat slang menjadi bahasa Indonesia formal.

### 41.3 Regional Slang Map

Menampilkan slang berdasarkan daerah.

### 41.4 Revision History

Menyimpan riwayat perubahan setiap entri slang.

### 41.5 Contributor Profile

Menampilkan kontribusi user.

### 41.6 Leaderboard

Menampilkan kontributor aktif.

### 41.7 Advanced Voting

Vote berbasis konteks:

- Definisi akurat.
- Contoh natural.
- Salah konteks.
- Asal-usul meragukan.
- Makna regional.

### 41.8 Public API

API untuk mengambil data slang.

### 41.9 SEO Friendly Routing

Mengubah URL dari:

```text
slang_detail.php?slug=mager
```

Menjadi:

```text
/slang/mager
```

---

## 42. Manifesto Slangnesia

Slangnesia percaya bahwa bahasa gaul bukan kerusakan bahasa.

Bahasa gaul adalah cerminan kreativitas, identitas, humor, perubahan sosial, dan budaya digital masyarakat Indonesia.

Setiap kata punya cerita.  
Setiap slang punya konteks.  
Setiap generasi punya cara bicara.  
Dan Slangnesia hadir untuk mendokumentasikannya dengan rapi, terbuka, dan bertanggung jawab.

---

## 43. Ringkasan Struktur Utama

Public side:

- Homepage
- Search slang
- Detail slang
- Category
- Trending
- Submit slang
- Login
- Register

User side:

- Submit slang
- Vote
- Report

Admin side:

- Dashboard
- Review slang
- Edit slang
- Approve/reject
- Manage category
- Manage report
- Manage user

Database utama:

- users
- categories
- slang_terms
- tags
- slang_tags
- votes
- reports

Nilai unik wajib MVP:

- Padanan bahasa baku
- Contoh slang dan versi formal
- Sensitivity level
- Formality level
- Confidence level
- Review admin
- Community contribution

---

## 44. Kesimpulan

Dokumen ini menjadi acuan utama pembangunan MVP Slangnesia menggunakan PHP dan MySQL di XAMPP.

Design document ini sudah cukup kuat untuk menjadi prompt awal Codex, dengan catatan:

- Codex tetap harus mengecek versi PHP dan MySQL sebelum coding.
- Codex harus mengikuti batasan MVP dan tidak menambah fitur di luar dokumen.
- Codex harus memakai pendekatan sederhana, procedural, dan mudah diverifikasi.
- Setelah implementasi, semua acceptance criteria dan manual verification checklist harus dijalankan.

Prioritas utama adalah membangun fondasi yang rapi, bukan fitur yang terlalu banyak. Selama struktur data, role, review, security dasar, dan halaman inti sudah benar, Slangnesia dapat berkembang menjadi platform yang lebih besar di masa depan.

MVP Slangnesia harus menjawab satu kebutuhan utama:

> Membantu orang memahami bahasa gaul Indonesia secara jelas, kontekstual, dan bertanggung jawab.
