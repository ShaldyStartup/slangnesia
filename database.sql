-- Create database with UTF-8 support for Indonesian text and internet symbols.
CREATE DATABASE IF NOT EXISTS slangnesia
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

-- Make sure all following statements target slangnesia database.
USE slangnesia;

-- Core user table for authentication and role checks.
CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    role ENUM('user','admin') DEFAULT 'user',
    status ENUM('active','blocked') DEFAULT 'active',
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME NULL
);

-- Category master table for grouping slang entries.
CREATE TABLE IF NOT EXISTS categories (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    slug VARCHAR(120) NOT NULL UNIQUE,
    description TEXT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME NULL
);

-- Main dictionary table for slang content and moderation fields.
CREATE TABLE IF NOT EXISTS slang_terms (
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

-- Tag master table for optional context labels.
CREATE TABLE IF NOT EXISTS tags (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    slug VARCHAR(120) NOT NULL UNIQUE,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- Many-to-many relation between slang entries and tags.
CREATE TABLE IF NOT EXISTS slang_tags (
    id INT AUTO_INCREMENT PRIMARY KEY,
    slang_id INT NOT NULL,
    tag_id INT NOT NULL,
    FOREIGN KEY (slang_id) REFERENCES slang_terms(id) ON DELETE CASCADE,
    FOREIGN KEY (tag_id) REFERENCES tags(id) ON DELETE CASCADE
);

-- Vote table prepared for Phase 4 trust signals.
CREATE TABLE IF NOT EXISTS votes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    slang_id INT NOT NULL,
    user_id INT NOT NULL,
    vote_type ENUM('accurate','inaccurate') NOT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    UNIQUE KEY unique_vote (slang_id, user_id),
    FOREIGN KEY (slang_id) REFERENCES slang_terms(id) ON DELETE CASCADE,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

-- Report table prepared for Phase 4 trust & safety flow.
CREATE TABLE IF NOT EXISTS reports (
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

-- Recommended indexes for common public/admin queries.
CREATE INDEX idx_slang_status ON slang_terms(status);
CREATE INDEX idx_slang_slug ON slang_terms(slug);
CREATE INDEX idx_slang_term ON slang_terms(term);
CREATE INDEX idx_slang_category ON slang_terms(category_id);
CREATE INDEX idx_slang_created_at ON slang_terms(created_at);
CREATE INDEX idx_reports_status ON reports(status);
CREATE INDEX idx_votes_slang ON votes(slang_id);

-- Initial category seed data.
INSERT IGNORE INTO categories (id, name, slug, description) VALUES
(1, 'Internet Slang', 'internet-slang', 'Slang yang populer di internet, media sosial, forum, dan platform digital.'),
(2, 'Slang Sehari-hari', 'slang-sehari-hari', 'Slang yang umum digunakan dalam percakapan santai sehari-hari.'),
(3, 'Slang Daerah', 'slang-daerah', 'Slang yang berasal dari daerah atau komunitas lokal tertentu di Indonesia.'),
(4, 'Slang Game', 'slang-game', 'Istilah slang yang sering digunakan dalam dunia game dan komunitas gamer.'),
(5, 'Slang Sekolah/Kampus', 'slang-sekolah-kampus', 'Slang yang sering digunakan di lingkungan sekolah, kampus, atau pergaulan pelajar.'),
(6, 'Slang Kantor', 'slang-kantor', 'Slang yang sering muncul di lingkungan kerja atau percakapan profesional santai.'),
(7, 'Meme Phrase', 'meme-phrase', 'Frasa populer yang berasal dari meme atau budaya internet.'),
(8, 'Singkatan', 'singkatan', 'Slang berbentuk singkatan atau akronim.'),
(9, 'Serapan Bahasa Asing', 'serapan-bahasa-asing', 'Slang yang berasal dari bahasa asing dan digunakan dalam konteks Indonesia.'),
(10, 'Kata Sensitif', 'kata-sensitif', 'Kata atau istilah yang memerlukan kehati-hatian dalam penggunaan.');

-- Initial tag seed data.
INSERT IGNORE INTO tags (id, name, slug) VALUES
(1, 'gen-z', 'gen-z'),
(2, 'tiktok', 'tiktok'),
(3, 'twitter', 'twitter'),
(4, 'instagram', 'instagram'),
(5, 'discord', 'discord'),
(6, 'game', 'game'),
(7, 'meme', 'meme'),
(8, 'chat', 'chat'),
(9, 'jaksel', 'jaksel'),
(10, 'jawa', 'jawa'),
(11, 'sunda', 'sunda'),
(12, 'medan', 'medan'),
(13, 'makassar', 'makassar'),
(14, 'fandom', 'fandom'),
(15, 'kpop', 'kpop'),
(16, 'sekolah', 'sekolah'),
(17, 'kampus', 'kampus'),
(18, 'kantor', 'kantor'),
(19, 'toxic', 'toxic'),
(20, 'formal-equivalent', 'formal-equivalent'),
(21, 'regional', 'regional'),
(22, 'english-derived', 'english-derived');

-- Seed one admin account for local MVP access.
INSERT INTO users (name, email, password, role, status)
SELECT 'Administrator', 'admin@slangnesia.local', '$2y$10$gQr82xe6UPbF.pjIB8zxwegsyPx4iM/cuzzKaMgGmTbyBKb3pj7uG', 'admin', 'active'
WHERE NOT EXISTS (
    SELECT 1 FROM users WHERE email = 'admin@slangnesia.local'
);

-- Small published slang seed for dictionary testing.
INSERT IGNORE INTO slang_terms (
    id, term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin,
    category_id, formality_level, sensitivity_level, confidence_level, status, published_at
) VALUES
(1, 'Mager', 'mager', 'Malas gerak atau enggan melakukan aktivitas.',
 'Mager adalah slang dari "malas gerak", digunakan untuk menggambarkan keadaan ketika seseorang merasa enggan melakukan aktivitas atau bergerak dari tempatnya.',
 'Enggan beraktivitas / malas bergerak.', 'Aku mager keluar rumah hari ini.', 'Saya sedang enggan keluar rumah hari ini.', 'Singkatan dari "malas gerak".',
 2, 'informal', 'aman', 'verified', 'published', NOW()),
(2, 'Salting', 'salting', 'Salah tingkah karena malu, gugup, atau tersipu.',
 'Salting dipakai saat seseorang jadi canggung atau salah tingkah karena situasi sosial tertentu.',
 'Salah tingkah / gugup.', 'Dia salting pas dipuji.', 'Dia menjadi salah tingkah ketika dipuji.', 'Singkatan dari "salah tingkah".',
 8, 'informal', 'aman', 'community_accepted', 'published', NOW()),
(3, 'Ngegas', 'ngegas', 'Bereaksi terlalu keras, marah, atau defensif secara tiba-tiba.',
 'Ngegas menggambarkan respons yang terlalu emosional atau nada bicara tinggi secara mendadak.',
 'Bereaksi berlebihan / berbicara dengan nada tinggi.', 'Baru ditanya dikit kok ngegas?', 'Mengapa kamu bereaksi begitu keras padahal hanya ditanya sedikit?', 'Metafora dari "gas" sebagai dorongan intensitas.',
 2, 'informal', 'aman', 'community_accepted', 'published', NOW()),
(4, 'Baper', 'baper', 'Membawa perasaan berlebihan terhadap ucapan atau situasi.',
 'Baper biasanya digunakan saat seseorang terlalu sensitif atau emosional terhadap hal yang disampaikan orang lain.',
 'Terlalu sensitif secara emosional.', 'Jangan baper, itu cuma bercanda.', 'Jangan terlalu terbawa emosi, itu hanya candaan.', 'Singkatan dari "bawa perasaan".',
 2, 'informal', 'aman', 'verified', 'published', NOW()),
(5, 'Gabut', 'gabut', 'Tidak ada kegiatan, bosan, dan bingung mau melakukan apa.',
 'Gabut dipakai saat seseorang merasa kosong kegiatan dan mencari sesuatu untuk dilakukan.',
 'Sedang tidak ada kegiatan / merasa bosan.', 'Lagi gabut nih, nongkrong yuk.', 'Saya sedang tidak ada kegiatan, mari bertemu.', 'Populer di percakapan internet dan sehari-hari.',
 2, 'informal', 'aman', 'community_accepted', 'published', NOW());
