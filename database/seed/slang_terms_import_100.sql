-- Slangnesia seed import generated on 2026-05-09
-- Safe import: no DROP, no TRUNCATE, no duplicate slugs.

CREATE DATABASE IF NOT EXISTS slangnesia CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE slangnesia;

START TRANSACTION;

-- Ensure MVP categories exist
INSERT INTO categories (name, slug, description)
SELECT 'Internet Slang', 'internet-slang', 'Slang yang populer di internet, media sosial, forum, dan platform digital.'
WHERE NOT EXISTS (SELECT 1 FROM categories WHERE slug = 'internet-slang');
INSERT INTO categories (name, slug, description)
SELECT 'Slang Sehari-hari', 'slang-sehari-hari', 'Slang yang umum digunakan dalam percakapan santai sehari-hari.'
WHERE NOT EXISTS (SELECT 1 FROM categories WHERE slug = 'slang-sehari-hari');
INSERT INTO categories (name, slug, description)
SELECT 'Slang Daerah', 'slang-daerah', 'Slang yang berasal dari daerah atau komunitas lokal tertentu di Indonesia.'
WHERE NOT EXISTS (SELECT 1 FROM categories WHERE slug = 'slang-daerah');
INSERT INTO categories (name, slug, description)
SELECT 'Slang Game', 'slang-game', 'Istilah slang yang sering digunakan dalam dunia game dan komunitas gamer.'
WHERE NOT EXISTS (SELECT 1 FROM categories WHERE slug = 'slang-game');
INSERT INTO categories (name, slug, description)
SELECT 'Slang Sekolah/Kampus', 'slang-sekolah-kampus', 'Slang yang sering digunakan di lingkungan sekolah, kampus, atau pergaulan pelajar.'
WHERE NOT EXISTS (SELECT 1 FROM categories WHERE slug = 'slang-sekolah-kampus');
INSERT INTO categories (name, slug, description)
SELECT 'Slang Kantor', 'slang-kantor', 'Slang yang sering muncul di lingkungan kerja atau percakapan profesional santai.'
WHERE NOT EXISTS (SELECT 1 FROM categories WHERE slug = 'slang-kantor');
INSERT INTO categories (name, slug, description)
SELECT 'Meme Phrase', 'meme-phrase', 'Frasa populer yang berasal dari meme atau budaya internet.'
WHERE NOT EXISTS (SELECT 1 FROM categories WHERE slug = 'meme-phrase');
INSERT INTO categories (name, slug, description)
SELECT 'Singkatan', 'singkatan', 'Slang berbentuk singkatan atau akronim.'
WHERE NOT EXISTS (SELECT 1 FROM categories WHERE slug = 'singkatan');
INSERT INTO categories (name, slug, description)
SELECT 'Serapan Bahasa Asing', 'serapan-bahasa-asing', 'Slang yang berasal dari bahasa asing dan digunakan dalam konteks Indonesia.'
WHERE NOT EXISTS (SELECT 1 FROM categories WHERE slug = 'serapan-bahasa-asing');
INSERT INTO categories (name, slug, description)
SELECT 'Kata Sensitif', 'kata-sensitif', 'Kata atau istilah yang memerlukan kehati-hatian dalam penggunaan.'
WHERE NOT EXISTS (SELECT 1 FROM categories WHERE slug = 'kata-sensitif');

-- Ensure tags exist
INSERT INTO tags (name, slug) SELECT 'aesthetic', 'aesthetic' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'aesthetic');
INSERT INTO tags (name, slug) SELECT 'ajakan', 'ajakan' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'ajakan');
INSERT INTO tags (name, slug) SELECT 'akronim', 'akronim' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'akronim');
INSERT INTO tags (name, slug) SELECT 'aura', 'aura' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'aura');
INSERT INTO tags (name, slug) SELECT 'back-slang', 'back-slang' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'back-slang');
INSERT INTO tags (name, slug) SELECT 'balance', 'balance' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'balance');
INSERT INTO tags (name, slug) SELECT 'body-comment', 'body-comment' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'body-comment');
INSERT INTO tags (name, slug) SELECT 'chat', 'chat' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'chat');
INSERT INTO tags (name, slug) SELECT 'curhat', 'curhat' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'curhat');
INSERT INTO tags (name, slug) SELECT 'dating', 'dating' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'dating');
INSERT INTO tags (name, slug) SELECT 'disputed-origin', 'disputed-origin' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'disputed-origin');
INSERT INTO tags (name, slug) SELECT 'ejekan', 'ejekan' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'ejekan');
INSERT INTO tags (name, slug) SELECT 'ekspresi', 'ekspresi' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'ekspresi');
INSERT INTO tags (name, slug) SELECT 'emerging', 'emerging' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'emerging');
INSERT INTO tags (name, slug) SELECT 'emosi', 'emosi' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'emosi');
INSERT INTO tags (name, slug) SELECT 'english-derived', 'english-derived' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'english-derived');
INSERT INTO tags (name, slug) SELECT 'estetika', 'estetika' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'estetika');
INSERT INTO tags (name, slug) SELECT 'fandom', 'fandom' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'fandom');
INSERT INTO tags (name, slug) SELECT 'fashion', 'fashion' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'fashion');
INSERT INTO tags (name, slug) SELECT 'game', 'game' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'game');
INSERT INTO tags (name, slug) SELECT 'gaya', 'gaya' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'gaya');
INSERT INTO tags (name, slug) SELECT 'gen-alpha', 'gen-alpha' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'gen-alpha');
INSERT INTO tags (name, slug) SELECT 'gen-z', 'gen-z' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'gen-z');
INSERT INTO tags (name, slug) SELECT 'gender', 'gender' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'gender');
INSERT INTO tags (name, slug) SELECT 'gesture', 'gesture' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'gesture');
INSERT INTO tags (name, slug) SELECT 'goda', 'goda' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'goda');
INSERT INTO tags (name, slug) SELECT 'halusinasi', 'halusinasi' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'halusinasi');
INSERT INTO tags (name, slug) SELECT 'hiperbola', 'hiperbola' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'hiperbola');
INSERT INTO tags (name, slug) SELECT 'hubungan', 'hubungan' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'hubungan');
INSERT INTO tags (name, slug) SELECT 'humor', 'humor' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'humor');
INSERT INTO tags (name, slug) SELECT 'identitas', 'identitas' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'identitas');
INSERT INTO tags (name, slug) SELECT 'informasi', 'informasi' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'informasi');
INSERT INTO tags (name, slug) SELECT 'intensifier', 'intensifier' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'intensifier');
INSERT INTO tags (name, slug) SELECT 'interjeksi', 'interjeksi' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'interjeksi');
INSERT INTO tags (name, slug) SELECT 'internet-slang', 'internet-slang' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'internet-slang');
INSERT INTO tags (name, slug) SELECT 'jakarta', 'jakarta' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'jakarta');
INSERT INTO tags (name, slug) SELECT 'janji', 'janji' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'janji');
INSERT INTO tags (name, slug) SELECT 'jawa', 'jawa' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'jawa');
INSERT INTO tags (name, slug) SELECT 'kbbi', 'kbbi' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'kbbi');
INSERT INTO tags (name, slug) SELECT 'keahlian', 'keahlian' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'keahlian');
INSERT INTO tags (name, slug) SELECT 'kebiasaan-digital', 'kebiasaan-digital' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'kebiasaan-digital');
INSERT INTO tags (name, slug) SELECT 'keluarga', 'keluarga' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'keluarga');
INSERT INTO tags (name, slug) SELECT 'kepribadian', 'kepribadian' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'kepribadian');
INSERT INTO tags (name, slug) SELECT 'kerja', 'kerja' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'kerja');
INSERT INTO tags (name, slug) SELECT 'kesehatan-mental', 'kesehatan-mental' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'kesehatan-mental');
INSERT INTO tags (name, slug) SELECT 'komedi', 'komedi' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'komedi');
INSERT INTO tags (name, slug) SELECT 'komentar', 'komentar' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'komentar');
INSERT INTO tags (name, slug) SELECT 'kompetitif', 'kompetitif' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'kompetitif');
INSERT INTO tags (name, slug) SELECT 'komunitas', 'komunitas' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'komunitas');
INSERT INTO tags (name, slug) SELECT 'konten', 'konten' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'konten');
INSERT INTO tags (name, slug) SELECT 'kpop', 'kpop' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'kpop');
INSERT INTO tags (name, slug) SELECT 'label', 'label' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'label');
INSERT INTO tags (name, slug) SELECT 'label-sosial', 'label-sosial' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'label-sosial');
INSERT INTO tags (name, slug) SELECT 'lawas', 'lawas' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'lawas');
INSERT INTO tags (name, slug) SELECT 'makan', 'makan' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'makan');
INSERT INTO tags (name, slug) SELECT 'media-sosial', 'media-sosial' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'media-sosial');
INSERT INTO tags (name, slug) SELECT 'meme', 'meme' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'meme');
INSERT INTO tags (name, slug) SELECT 'mental-health', 'mental-health' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'mental-health');
INSERT INTO tags (name, slug) SELECT 'metafora', 'metafora' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'metafora');
INSERT INTO tags (name, slug) SELECT 'mimpi', 'mimpi' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'mimpi');
INSERT INTO tags (name, slug) SELECT 'minced-oath', 'minced-oath' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'minced-oath');
INSERT INTO tags (name, slug) SELECT 'musik', 'musik' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'musik');
INSERT INTO tags (name, slug) SELECT 'nongkrong', 'nongkrong' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'nongkrong');
INSERT INTO tags (name, slug) SELECT 'nonsense', 'nonsense' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'nonsense');
INSERT INTO tags (name, slug) SELECT 'pacu-jalur', 'pacu-jalur' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'pacu-jalur');
INSERT INTO tags (name, slug) SELECT 'patch', 'patch' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'patch');
INSERT INTO tags (name, slug) SELECT 'penampilan', 'penampilan' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'penampilan');
INSERT INTO tags (name, slug) SELECT 'pengadu', 'pengadu' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'pengadu');
INSERT INTO tags (name, slug) SELECT 'penilaian', 'penilaian' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'penilaian');
INSERT INTO tags (name, slug) SELECT 'percakapan', 'percakapan' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'percakapan');
INSERT INTO tags (name, slug) SELECT 'percintaan', 'percintaan' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'percintaan');
INSERT INTO tags (name, slug) SELECT 'pergaulan', 'pergaulan' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'pergaulan');
INSERT INTO tags (name, slug) SELECT 'perhatian', 'perhatian' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'perhatian');
INSERT INTO tags (name, slug) SELECT 'perjalanan', 'perjalanan' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'perjalanan');
INSERT INTO tags (name, slug) SELECT 'pertemanan', 'pertemanan' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'pertemanan');
INSERT INTO tags (name, slug) SELECT 'perubahan-diri', 'perubahan-diri' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'perubahan-diri');
INSERT INTO tags (name, slug) SELECT 'peyoratif', 'peyoratif' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'peyoratif');
INSERT INTO tags (name, slug) SELECT 'plesetan', 'plesetan' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'plesetan');
INSERT INTO tags (name, slug) SELECT 'pop-culture', 'pop-culture' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'pop-culture');
INSERT INTO tags (name, slug) SELECT 'privasi', 'privasi' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'privasi');
INSERT INTO tags (name, slug) SELECT 'pronomina', 'pronomina' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'pronomina');
INSERT INTO tags (name, slug) SELECT 'pujian', 'pujian' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'pujian');
INSERT INTO tags (name, slug) SELECT 'rahasia', 'rahasia' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'rahasia');
INSERT INTO tags (name, slug) SELECT 'rank', 'rank' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'rank');
INSERT INTO tags (name, slug) SELECT 'rasa-ingin-tahu', 'rasa-ingin-tahu' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'rasa-ingin-tahu');
INSERT INTO tags (name, slug) SELECT 'remaja', 'remaja' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'remaja');
INSERT INTO tags (name, slug) SELECT 'reputasi', 'reputasi' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'reputasi');
INSERT INTO tags (name, slug) SELECT 'santai', 'santai' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'santai');
INSERT INTO tags (name, slug) SELECT 'sapaan', 'sapaan' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'sapaan');
INSERT INTO tags (name, slug) SELECT 'sehari-hari', 'sehari-hari' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'sehari-hari');
INSERT INTO tags (name, slug) SELECT 'semantic-shift', 'semantic-shift' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'semantic-shift');
INSERT INTO tags (name, slug) SELECT 'sensitif', 'sensitif' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'sensitif');
INSERT INTO tags (name, slug) SELECT 'sepak-bola', 'sepak-bola' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'sepak-bola');
INSERT INTO tags (name, slug) SELECT 'sindiran', 'sindiran' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'sindiran');
INSERT INTO tags (name, slug) SELECT 'singkatan', 'singkatan' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'singkatan');
INSERT INTO tags (name, slug) SELECT 'skill', 'skill' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'skill');
INSERT INTO tags (name, slug) SELECT 'sosial', 'sosial' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'sosial');
INSERT INTO tags (name, slug) SELECT 'suasana', 'suasana' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'suasana');
INSERT INTO tags (name, slug) SELECT 'sunda', 'sunda' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'sunda');
INSERT INTO tags (name, slug) SELECT 'takut', 'takut' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'takut');
INSERT INTO tags (name, slug) SELECT 'tiktok', 'tiktok' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'tiktok');
INSERT INTO tags (name, slug) SELECT 'tongkrongan', 'tongkrongan' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'tongkrongan');
INSERT INTO tags (name, slug) SELECT 'toxic', 'toxic' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'toxic');
INSERT INTO tags (name, slug) SELECT 'transisi', 'transisi' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'transisi');
INSERT INTO tags (name, slug) SELECT 'travel', 'travel' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'travel');
INSERT INTO tags (name, slug) SELECT 'trend', 'trend' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'trend');
INSERT INTO tags (name, slug) SELECT 'truth', 'truth' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'truth');
INSERT INTO tags (name, slug) SELECT 'typing', 'typing' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'typing');
INSERT INTO tags (name, slug) SELECT 'uang', 'uang' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'uang');
INSERT INTO tags (name, slug) SELECT 'warning', 'warning' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'warning');
INSERT INTO tags (name, slug) SELECT 'whatsapp', 'whatsapp' WHERE NOT EXISTS (SELECT 1 FROM tags WHERE slug = 'whatsapp');

-- Insert slang terms if slug does not exist
INSERT INTO slang_terms (term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin, category_id, formality_level, sensitivity_level, confidence_level, status, created_by, reviewed_by, review_note, created_at, updated_at, published_at)
SELECT 'Mager', 'mager', 'Malas gerak atau enggan melakukan aktivitas.', 'Mager adalah singkatan dari "malas gerak". Istilah ini digunakan untuk menggambarkan keadaan ketika seseorang enggan bergerak, keluar, atau melakukan aktivitas tertentu.', 'Enggan beraktivitas; malas bergerak; tidak bersemangat melakukan kegiatan.', 'Aku mager keluar rumah hari ini.', 'Saya sedang enggan keluar rumah hari ini.', 'Singkatan dari "malas gerak". Sudah sangat umum dalam percakapan informal dan sering dicatat dalam pembahasan kosakata gaul Indonesia.', c.id, 'informal', 'aman', 'verified', 'published', NULL, NULL, NULL, CURRENT_TIMESTAMP, NULL, CURRENT_TIMESTAMP
FROM categories c WHERE c.slug = 'singkatan' AND NOT EXISTS (SELECT 1 FROM slang_terms WHERE slug = 'mager');
INSERT INTO slang_terms (term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin, category_id, formality_level, sensitivity_level, confidence_level, status, created_by, reviewed_by, review_note, created_at, updated_at, published_at)
SELECT 'Salting', 'salting', 'Salah tingkah karena malu, gugup, atau tersipu.', 'Salting adalah singkatan dari "salah tingkah". Istilah ini dipakai ketika seseorang menjadi canggung, grogi, malu, atau bertingkah tidak seperti biasa dalam situasi tertentu.', 'Salah tingkah; gugup; canggung; tersipu.', 'Dia salting pas dipuji di depan teman-temannya.', 'Dia menjadi salah tingkah ketika dipuji di depan teman-temannya.', 'Singkatan dari "salah tingkah"; banyak digunakan oleh generasi muda dalam percakapan sehari-hari dan media sosial.', c.id, 'informal', 'aman', 'verified', 'published', NULL, NULL, NULL, CURRENT_TIMESTAMP, NULL, CURRENT_TIMESTAMP
FROM categories c WHERE c.slug = 'singkatan' AND NOT EXISTS (SELECT 1 FROM slang_terms WHERE slug = 'salting');
INSERT INTO slang_terms (term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin, category_id, formality_level, sensitivity_level, confidence_level, status, created_by, reviewed_by, review_note, created_at, updated_at, published_at)
SELECT 'Ngegas', 'ngegas', 'Berbicara atau bereaksi dengan nada tinggi, tajam, atau terlalu bersemangat.', 'Ngegas digunakan untuk menggambarkan seseorang yang berbicara dengan nada tinggi, terasa tajam, emosional, atau terlalu cepat bereaksi. Dalam konteks lain, kata ini juga bisa berarti sangat bersemangat untuk segera melakukan sesuatu.', 'Berbicara dengan nada tinggi; bereaksi berlebihan; terlalu bersemangat.', 'Baru ditanya sedikit kok langsung ngegas?', 'Mengapa kamu langsung bereaksi dengan nada tinggi ketika baru ditanya sedikit?', 'Berasal dari kata "gas" dengan prefiks informal "nge-". Maknanya berkembang dari metafora menekan gas/meningkatkan intensitas menjadi nada bicara yang meningkat.', c.id, 'informal', 'kasar', 'community_accepted', 'published', NULL, NULL, NULL, CURRENT_TIMESTAMP, NULL, CURRENT_TIMESTAMP
FROM categories c WHERE c.slug = 'slang-sehari-hari' AND NOT EXISTS (SELECT 1 FROM slang_terms WHERE slug = 'ngegas');
INSERT INTO slang_terms (term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin, category_id, formality_level, sensitivity_level, confidence_level, status, created_by, reviewed_by, review_note, created_at, updated_at, published_at)
SELECT 'Baper', 'baper', 'Terbawa perasaan secara emosional.', 'Baper adalah singkatan dari "bawa perasaan". Istilah ini dipakai ketika seseorang menanggapi sesuatu secara emosional, tersinggung, tersentuh, atau menganggap sesuatu terlalu personal.', 'Terbawa perasaan; menanggapi secara emosional; terlalu sensitif terhadap situasi.', 'Jangan baper, aku cuma bercanda.', 'Jangan terlalu terbawa perasaan; saya hanya bercanda.', 'Singkatan dari "bawa perasaan". Sudah mapan dalam percakapan informal Indonesia dan dicatat dalam rujukan kosakata gaul/KBBI sekunder.', c.id, 'informal', 'aman', 'verified', 'published', NULL, NULL, NULL, CURRENT_TIMESTAMP, NULL, CURRENT_TIMESTAMP
FROM categories c WHERE c.slug = 'singkatan' AND NOT EXISTS (SELECT 1 FROM slang_terms WHERE slug = 'baper');
INSERT INTO slang_terms (term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin, category_id, formality_level, sensitivity_level, confidence_level, status, created_by, reviewed_by, review_note, created_at, updated_at, published_at)
SELECT 'Gabut', 'gabut', 'Tidak ada kegiatan, bosan, atau bingung harus melakukan apa.', 'Gabut awalnya sering dijelaskan sebagai akronim "gaji buta", lalu dalam penggunaan gaul meluas menjadi keadaan tidak melakukan apa-apa, bosan, atau merasa kosong karena tidak ada aktivitas.', 'Tidak memiliki kegiatan; merasa bosan; sedang tidak produktif.', 'Aku gabut banget dari tadi di rumah.', 'Saya merasa bosan karena tidak memiliki kegiatan sejak tadi di rumah.', 'Sering dijelaskan sebagai akronim dari "gaji buta". Maknanya mengalami perluasan dari konteks kerja menjadi istilah umum untuk kebosanan atau tidak ada aktivitas.', c.id, 'informal', 'aman', 'community_accepted', 'published', NULL, NULL, NULL, CURRENT_TIMESTAMP, NULL, CURRENT_TIMESTAMP
FROM categories c WHERE c.slug = 'slang-sehari-hari' AND NOT EXISTS (SELECT 1 FROM slang_terms WHERE slug = 'gabut');
INSERT INTO slang_terms (term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin, category_id, formality_level, sensitivity_level, confidence_level, status, created_by, reviewed_by, review_note, created_at, updated_at, published_at)
SELECT 'Julid', 'julid', 'Suka mengomentari orang lain secara negatif, sinis, atau iri.', 'Julid digunakan untuk menggambarkan sikap suka berkomentar sinis, nyinyir, iri, atau terlalu mencampuri urusan orang lain dengan nada negatif.', 'Sinis; nyinyir; iri; suka berkomentar negatif terhadap orang lain.', 'Netizen julid banget lihat orang lain bahagia.', 'Sebagian warganet memberi komentar sinis ketika melihat orang lain bahagia.', 'Sering dikaitkan dengan bahasa Sunda "binjulid" yang bermakna iri atau dengki. Istilah ini kemudian meluas dalam bahasa gaul internet Indonesia.', c.id, 'informal', 'kasar', 'verified', 'published', NULL, NULL, NULL, CURRENT_TIMESTAMP, NULL, CURRENT_TIMESTAMP
FROM categories c WHERE c.slug = 'slang-sehari-hari' AND NOT EXISTS (SELECT 1 FROM slang_terms WHERE slug = 'julid');
INSERT INTO slang_terms (term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin, category_id, formality_level, sensitivity_level, confidence_level, status, created_by, reviewed_by, review_note, created_at, updated_at, published_at)
SELECT 'Pansos', 'pansos', 'Mencari perhatian atau popularitas sosial.', 'Pansos adalah singkatan dari "panjat sosial". Istilah ini digunakan untuk menyebut tindakan mencari perhatian, pengakuan, atau popularitas dengan memanfaatkan orang, isu, atau situasi tertentu.', 'Mencari perhatian publik; mencari popularitas; memanfaatkan situasi untuk menaikkan citra diri.', 'Dia dituduh pansos karena ikut komentar di isu yang sedang viral.', 'Ia dianggap mencari perhatian publik karena ikut berkomentar pada isu yang sedang viral.', 'Singkatan dari "panjat sosial". Sudah banyak digunakan dalam media sosial dan tercatat dalam rujukan kosakata gaul/KBBI sekunder.', c.id, 'informal', 'sensitif', 'verified', 'published', NULL, NULL, NULL, CURRENT_TIMESTAMP, NULL, CURRENT_TIMESTAMP
FROM categories c WHERE c.slug = 'singkatan' AND NOT EXISTS (SELECT 1 FROM slang_terms WHERE slug = 'pansos');
INSERT INTO slang_terms (term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin, category_id, formality_level, sensitivity_level, confidence_level, status, created_by, reviewed_by, review_note, created_at, updated_at, published_at)
SELECT 'Gacor', 'gacor', 'Sangat bagus, lancar, berhasil, atau performanya sedang tinggi.', 'Gacor awalnya dikenal dalam konteks burung yang rajin berkicau. Dalam bahasa gaul, maknanya meluas untuk memuji sesuatu yang bekerja sangat baik, lancar, produktif, atau sedang berada pada performa tinggi.', 'Berkinerja sangat baik; sangat lancar; berhasil dengan baik.', 'Presentasimu tadi gacor banget.', 'Presentasimu tadi berjalan sangat baik.', 'Berawal dari istilah untuk burung yang rajin berkicau, lalu meluas ke konteks ojek online, performa kerja, game, dan percakapan umum.', c.id, 'informal', 'aman', 'community_accepted', 'published', NULL, NULL, NULL, CURRENT_TIMESTAMP, NULL, CURRENT_TIMESTAMP
FROM categories c WHERE c.slug = 'slang-sehari-hari' AND NOT EXISTS (SELECT 1 FROM slang_terms WHERE slug = 'gacor');
INSERT INTO slang_terms (term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin, category_id, formality_level, sensitivity_level, confidence_level, status, created_by, reviewed_by, review_note, created_at, updated_at, published_at)
SELECT 'Nolep', 'nolep', 'Orang yang dianggap kurang memiliki kehidupan sosial atau jarang beraktivitas di luar.', 'Nolep berasal dari pelafalan Indonesia atas "no life". Istilah ini digunakan untuk menggambarkan seseorang yang dianggap jarang bersosialisasi, lebih banyak diam di rumah, atau tidak punya banyak aktivitas sosial.', 'Kurang bersosialisasi; minim aktivitas sosial; lebih banyak menyendiri.', 'Jangan terus-terusan nolep, sesekali ikut nongkrong.', 'Jangan terus-menerus menyendiri; sesekali ikutlah beraktivitas sosial.', 'Serapan pelafalan dari bahasa Inggris "no life". Populer dalam percakapan anak muda dan media sosial.', c.id, 'sangat_informal', 'sensitif', 'community_accepted', 'published', NULL, NULL, NULL, CURRENT_TIMESTAMP, NULL, CURRENT_TIMESTAMP
FROM categories c WHERE c.slug = 'serapan-bahasa-asing' AND NOT EXISTS (SELECT 1 FROM slang_terms WHERE slug = 'nolep');
INSERT INTO slang_terms (term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin, category_id, formality_level, sensitivity_level, confidence_level, status, created_by, reviewed_by, review_note, created_at, updated_at, published_at)
SELECT 'Skena', 'skena', 'Komunitas atau gaya yang terkait subkultur musik, fashion, dan tongkrongan tertentu.', 'Skena digunakan untuk menyebut lingkungan, komunitas, atau gaya yang berhubungan dengan subkultur tertentu, terutama musik, fashion, dan tongkrongan alternatif. Dalam penggunaan internet, kata ini juga bisa bernada stereotip terhadap gaya tertentu.', 'Komunitas subkultur; lingkungan pergaulan tertentu; gaya komunitas tertentu.', 'Dia sering datang ke acara musik independen, jadi sering disebut anak skena.', 'Ia sering mengikuti acara musik independen dan dikenal dalam komunitas subkultur tersebut.', 'Asal-usulnya diperdebatkan. Ada yang menghubungkannya dengan kata Inggris "scene", ada pula folk etymology seperti singkatan "sua, cengkerama, kelana". Karena itu, asal-usul perlu diberi catatan tidak final.', c.id, 'informal', 'sensitif', 'disputed', 'published', NULL, NULL, NULL, CURRENT_TIMESTAMP, NULL, CURRENT_TIMESTAMP
FROM categories c WHERE c.slug = 'slang-sehari-hari' AND NOT EXISTS (SELECT 1 FROM slang_terms WHERE slug = 'skena');
INSERT INTO slang_terms (term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin, category_id, formality_level, sensitivity_level, confidence_level, status, created_by, reviewed_by, review_note, created_at, updated_at, published_at)
SELECT 'Jamet', 'jamet', 'Label peyoratif untuk gaya atau penampilan tertentu yang dianggap norak oleh penuturnya.', 'Jamet sering digunakan sebagai label terhadap orang dengan gaya tertentu yang dianggap norak, berlebihan, atau kampungan oleh penuturnya. Karena cenderung merendahkan, istilah ini perlu diberi konteks dan peringatan penggunaan.', 'Label merendahkan terhadap gaya/penampilan tertentu; sebutan bernada peyoratif.', 'Jangan asal menyebut orang jamet hanya karena gaya pakaiannya berbeda.', 'Jangan merendahkan seseorang hanya karena gaya berpakaian atau penampilannya berbeda.', 'Asal-usulnya diperdebatkan. Beberapa sumber menyebut "jajal metal", sementara sumber lain menyebut "Jawa metal". Makna sosialnya lebih penting daripada etimologi pastinya.', c.id, 'sangat_informal', 'ofensif', 'disputed', 'published', NULL, NULL, NULL, CURRENT_TIMESTAMP, NULL, CURRENT_TIMESTAMP
FROM categories c WHERE c.slug = 'kata-sensitif' AND NOT EXISTS (SELECT 1 FROM slang_terms WHERE slug = 'jamet');
INSERT INTO slang_terms (term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin, category_id, formality_level, sensitivity_level, confidence_level, status, created_by, reviewed_by, review_note, created_at, updated_at, published_at)
SELECT 'Santuy', 'santuy', 'Santai; tidak perlu tegang atau terburu-buru.', 'Santuy adalah bentuk slang dari "santai". Dipakai untuk menenangkan suasana, menyuruh orang tidak panik, atau menggambarkan sikap rileks.', 'Santai; tenang; tidak terburu-buru.', 'Santuy aja, masih ada waktu buat ngerjain tugas.', 'Tenang saja, masih ada waktu untuk mengerjakan tugas.', 'Pelesetan dari kata "santai" dengan gaya pengucapan gaul. Maknanya sudah stabil dalam percakapan informal.', c.id, 'informal', 'aman', 'verified', 'published', NULL, NULL, NULL, CURRENT_TIMESTAMP, NULL, CURRENT_TIMESTAMP
FROM categories c WHERE c.slug = 'slang-sehari-hari' AND NOT EXISTS (SELECT 1 FROM slang_terms WHERE slug = 'santuy');
INSERT INTO slang_terms (term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin, category_id, formality_level, sensitivity_level, confidence_level, status, created_by, reviewed_by, review_note, created_at, updated_at, published_at)
SELECT 'Nongki', 'nongki', 'Nongkrong atau berkumpul santai.', 'Nongki adalah bentuk slang/plesetan dari "nongkrong". Dipakai untuk mengajak atau menyebut aktivitas berkumpul santai dengan teman.', 'Nongkrong; berkumpul santai; duduk-duduk bersama.', 'Sore ini nongki di kafe biasa, yuk.', 'Sore ini mari berkumpul santai di kafe biasa.', 'Pelesetan dari kata "nongkrong". Bentuk ini populer dalam chat dan media sosial karena terdengar lebih ringan dan santai.', c.id, 'sangat_informal', 'aman', 'community_accepted', 'published', NULL, NULL, NULL, CURRENT_TIMESTAMP, NULL, CURRENT_TIMESTAMP
FROM categories c WHERE c.slug = 'slang-sehari-hari' AND NOT EXISTS (SELECT 1 FROM slang_terms WHERE slug = 'nongki');
INSERT INTO slang_terms (term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin, category_id, formality_level, sensitivity_level, confidence_level, status, created_by, reviewed_by, review_note, created_at, updated_at, published_at)
SELECT 'Gamon', 'gamon', 'Gagal move on; belum bisa melupakan masa lalu atau mantan.', 'Gamon adalah singkatan dari "gagal move on". Istilah ini paling sering dipakai dalam konteks percintaan, tetapi juga bisa merujuk pada kesulitan melepaskan masa lalu atau pengalaman tertentu.', 'Belum bisa melupakan; sulit menerima keadaan yang telah berlalu.', 'Dia masih gamon sama mantannya.', 'Dia masih belum bisa melupakan mantan pasangannya.', 'Gabungan kata Indonesia "gagal" dan frasa Inggris "move on". Populer di media sosial dan percakapan anak muda.', c.id, 'informal', 'aman', 'community_accepted', 'published', NULL, NULL, NULL, CURRENT_TIMESTAMP, NULL, CURRENT_TIMESTAMP
FROM categories c WHERE c.slug = 'singkatan' AND NOT EXISTS (SELECT 1 FROM slang_terms WHERE slug = 'gamon');
INSERT INTO slang_terms (term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin, category_id, formality_level, sensitivity_level, confidence_level, status, created_by, reviewed_by, review_note, created_at, updated_at, published_at)
SELECT 'Anjay', 'anjay', 'Interjeksi untuk terkejut, kagum, kesal, atau memberi penekanan; bernuansa kasar.', 'Anjay adalah interjeksi slang yang sering dipakai untuk mengekspresikan keterkejutan, kekaguman, kekesalan, atau penekanan emosional. Karena berasal dari variasi/plesetan kata kasar, penggunaannya perlu hati-hati.', 'Astaga; wah; luar biasa; ungkapan keterkejutan atau penekanan emosional.', 'Anjay, keren banget hasilnya!', 'Wah, hasilnya sangat bagus!', 'Umumnya dipahami sebagai variasi halus/plesetan dari kata kasar "anjing". Pernah menjadi perdebatan publik terkait apakah kata ini sekadar gurauan atau berpotensi tidak pantas.', c.id, 'sangat_informal', 'kasar', 'disputed', 'published', NULL, NULL, NULL, CURRENT_TIMESTAMP, NULL, CURRENT_TIMESTAMP
FROM categories c WHERE c.slug = 'kata-sensitif' AND NOT EXISTS (SELECT 1 FROM slang_terms WHERE slug = 'anjay');
INSERT INTO slang_terms (term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin, category_id, formality_level, sensitivity_level, confidence_level, status, created_by, reviewed_by, review_note, created_at, updated_at, published_at)
SELECT 'Anjir', 'anjir', 'Interjeksi informal untuk terkejut, heran, kagum, kesal, atau memberi penekanan.', 'Anjir dalam bahasa gaul dipakai sebagai ungkapan spontan untuk keterkejutan, keheranan, kekaguman, atau kekesalan. Makna gaulnya berbeda dari lema KBBI tradisional yang berarti saluran air/kanal.', 'Astaga; wah; aduh; ungkapan keterkejutan atau keheranan.', 'Anjir, aku lupa bawa dompet.', 'Astaga, saya lupa membawa dompet.', 'Dalam KBBI, "anjir" bermakna saluran air/kanal. Dalam bahasa gaul, kata ini berkembang sebagai interjeksi yang mirip dengan variasi kasar/halus dari umpatan.', c.id, 'sangat_informal', 'kasar', 'community_accepted', 'published', NULL, NULL, NULL, CURRENT_TIMESTAMP, NULL, CURRENT_TIMESTAMP
FROM categories c WHERE c.slug = 'kata-sensitif' AND NOT EXISTS (SELECT 1 FROM slang_terms WHERE slug = 'anjir');
INSERT INTO slang_terms (term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin, category_id, formality_level, sensitivity_level, confidence_level, status, created_by, reviewed_by, review_note, created_at, updated_at, published_at)
SELECT 'Cringe', 'cringe', 'Rasa malu, geli, atau tidak nyaman karena melihat sesuatu yang canggung atau memalukan.', 'Cringe digunakan untuk menggambarkan rasa tidak nyaman, malu sendiri, atau geli karena melihat perilaku, konten, atau situasi yang dianggap canggung, memalukan, atau terlalu dibuat-buat.', 'Canggung; memalukan; membuat tidak nyaman; membuat malu sendiri.', 'Video itu agak cringe karena aktingnya terlalu dipaksakan.', 'Video itu terasa canggung karena aktingnya tampak terlalu dipaksakan.', 'Serapan dari bahasa Inggris "cringe". Dalam internet slang, maknanya bergeser dari reaksi fisik/emosional menjadi penilaian terhadap konten atau perilaku yang dianggap memalukan.', c.id, 'informal', 'aman', 'verified', 'published', NULL, NULL, NULL, CURRENT_TIMESTAMP, NULL, CURRENT_TIMESTAMP
FROM categories c WHERE c.slug = 'serapan-bahasa-asing' AND NOT EXISTS (SELECT 1 FROM slang_terms WHERE slug = 'cringe');
INSERT INTO slang_terms (term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin, category_id, formality_level, sensitivity_level, confidence_level, status, created_by, reviewed_by, review_note, created_at, updated_at, published_at)
SELECT 'Delulu', 'delulu', 'Terlalu berkhayal atau meyakini sesuatu yang tidak realistis.', 'Delulu berasal dari "delusional". Dalam slang fandom dan media sosial, istilah ini dipakai untuk menyebut keyakinan atau harapan yang terlalu tidak realistis, sering kali dalam konteks percintaan, idola, atau fantasi pribadi.', 'Berkhayal secara tidak realistis; memiliki harapan yang tidak masuk akal.', 'Dia delulu banget kalau merasa idolanya bakal kenal dia pribadi.', 'Dia memiliki harapan yang tidak realistis bahwa idolanya akan mengenalnya secara pribadi.', 'Serapan dan pemendekan dari "delusional". Populer di komunitas K-pop dan kemudian meluas ke media sosial umum.', c.id, 'sangat_informal', 'sensitif', 'community_accepted', 'published', NULL, NULL, NULL, CURRENT_TIMESTAMP, NULL, CURRENT_TIMESTAMP
FROM categories c WHERE c.slug = 'serapan-bahasa-asing' AND NOT EXISTS (SELECT 1 FROM slang_terms WHERE slug = 'delulu');
INSERT INTO slang_terms (term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin, category_id, formality_level, sensitivity_level, confidence_level, status, created_by, reviewed_by, review_note, created_at, updated_at, published_at)
SELECT 'Rizz', 'rizz', 'Daya tarik atau kemampuan memikat orang lain.', 'Rizz adalah slang bahasa Inggris yang berarti karisma, pesona, atau kemampuan menarik perhatian dan memikat orang lain, terutama dalam konteks romantis atau sosial.', 'Karisma; daya tarik; kemampuan memikat.', 'Dia punya rizz yang kuat waktu ngobrol.', 'Dia memiliki daya tarik yang kuat ketika berbicara.', 'Dipopulerkan sebagai slang Gen Z berbahasa Inggris dan dikenal luas setelah Oxford memilih "rizz" sebagai Word of the Year 2023.', c.id, 'sangat_informal', 'aman', 'verified', 'published', NULL, NULL, NULL, CURRENT_TIMESTAMP, NULL, CURRENT_TIMESTAMP
FROM categories c WHERE c.slug = 'serapan-bahasa-asing' AND NOT EXISTS (SELECT 1 FROM slang_terms WHERE slug = 'rizz');
INSERT INTO slang_terms (term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin, category_id, formality_level, sensitivity_level, confidence_level, status, created_by, reviewed_by, review_note, created_at, updated_at, published_at)
SELECT 'FOMO', 'fomo', 'Rasa takut tertinggal tren, informasi, atau pengalaman yang sedang terjadi.', 'FOMO adalah singkatan dari "fear of missing out". Istilah ini menggambarkan rasa khawatir tertinggal pengalaman, informasi, tren, acara, atau kesempatan yang sedang dinikmati orang lain.', 'Takut tertinggal; khawatir melewatkan kesempatan atau pengalaman.', 'Aku beli tiket itu karena FOMO lihat teman-teman pada datang.', 'Saya membeli tiket itu karena khawatir tertinggal pengalaman yang diikuti teman-teman.', 'Akronim bahasa Inggris "fear of missing out". Banyak digunakan dalam konteks media sosial, gaya hidup, dan perilaku konsumsi.', c.id, 'informal', 'aman', 'verified', 'published', NULL, NULL, NULL, CURRENT_TIMESTAMP, NULL, CURRENT_TIMESTAMP
FROM categories c WHERE c.slug = 'serapan-bahasa-asing' AND NOT EXISTS (SELECT 1 FROM slang_terms WHERE slug = 'fomo');
INSERT INTO slang_terms (term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin, category_id, formality_level, sensitivity_level, confidence_level, status, created_by, reviewed_by, review_note, created_at, updated_at, published_at)
SELECT 'Flexing', 'flexing', 'Memamerkan pencapaian, barang, atau status secara mencolok.', 'Flexing dalam bahasa gaul berarti memamerkan kekayaan, pencapaian, barang, tubuh, relasi, atau status sosial secara mencolok, terutama di media sosial.', 'Memamerkan; menunjukkan secara berlebihan; pamer status atau pencapaian.', 'Dia sering flexing jam tangan mahal di Instagram.', 'Ia sering memamerkan jam tangan mahal di Instagram.', 'Serapan dari bahasa Inggris "flex" yang dalam slang berarti pamer atau menunjukkan kelebihan. Istilah ini luas dipakai di media sosial Indonesia.', c.id, 'informal', 'sensitif', 'verified', 'published', NULL, NULL, NULL, CURRENT_TIMESTAMP, NULL, CURRENT_TIMESTAMP
FROM categories c WHERE c.slug = 'serapan-bahasa-asing' AND NOT EXISTS (SELECT 1 FROM slang_terms WHERE slug = 'flexing');
INSERT INTO slang_terms (term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin, category_id, formality_level, sensitivity_level, confidence_level, status, created_by, reviewed_by, review_note, created_at, updated_at, published_at)
SELECT 'Ghosting', 'ghosting', 'Menghilang atau memutus komunikasi secara tiba-tiba tanpa penjelasan.', 'Ghosting adalah tindakan berhenti membalas, menghilang, atau memutus komunikasi secara tiba-tiba tanpa memberi penjelasan, biasanya dalam konteks hubungan personal atau percakapan daring.', 'Menghilang tanpa penjelasan; memutus komunikasi sepihak.', 'Setelah beberapa kali jalan bareng, dia tiba-tiba ghosting.', 'Setelah beberapa kali bertemu, ia tiba-tiba memutus komunikasi tanpa penjelasan.', 'Serapan dari slang bahasa Inggris "ghosting". Populer dalam konteks dating app, media sosial, dan relasi personal.', c.id, 'informal', 'aman', 'verified', 'published', NULL, NULL, NULL, CURRENT_TIMESTAMP, NULL, CURRENT_TIMESTAMP
FROM categories c WHERE c.slug = 'serapan-bahasa-asing' AND NOT EXISTS (SELECT 1 FROM slang_terms WHERE slug = 'ghosting');
INSERT INTO slang_terms (term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin, category_id, formality_level, sensitivity_level, confidence_level, status, created_by, reviewed_by, review_note, created_at, updated_at, published_at)
SELECT 'Spill', 'spill', 'Membocorkan, menceritakan, atau membagikan informasi.', 'Spill berasal dari frasa "spill the tea". Dalam media sosial Indonesia, spill berarti membagikan informasi, cerita, rahasia, rekomendasi, atau detail yang ingin diketahui orang lain.', 'Membagikan informasi; menceritakan; membocorkan; memberi tahu detail.', 'Spill tempat makan enak yang kamu datangi kemarin.', 'Tolong beri tahu nama tempat makan enak yang kamu datangi kemarin.', 'Serapan dari idiom/slang Inggris "spill the tea", yang berarti membagikan gosip atau informasi. Maknanya di Indonesia meluas menjadi meminta rekomendasi atau detail.', c.id, 'informal', 'aman', 'verified', 'published', NULL, NULL, NULL, CURRENT_TIMESTAMP, NULL, CURRENT_TIMESTAMP
FROM categories c WHERE c.slug = 'serapan-bahasa-asing' AND NOT EXISTS (SELECT 1 FROM slang_terms WHERE slug = 'spill');
INSERT INTO slang_terms (term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin, category_id, formality_level, sensitivity_level, confidence_level, status, created_by, reviewed_by, review_note, created_at, updated_at, published_at)
SELECT 'Red Flag', 'red-flag', 'Tanda bahaya atau sinyal peringatan dalam perilaku, situasi, atau hubungan.', 'Red flag digunakan untuk menyebut tanda bahaya, sinyal peringatan, atau indikasi bahwa seseorang, situasi, hubungan, atau keputusan memiliki risiko yang perlu diwaspadai.', 'Tanda bahaya; sinyal peringatan; indikasi risiko.', 'Kalau dia sering merendahkan orang lain, itu red flag.', 'Jika ia sering merendahkan orang lain, itu merupakan tanda peringatan yang perlu diperhatikan.', 'Serapan dari bahasa Inggris "red flag" yang secara umum berarti tanda peringatan. Dalam slang internet, istilah ini banyak dipakai untuk hubungan dan perilaku sosial.', c.id, 'informal', 'aman', 'verified', 'published', NULL, NULL, NULL, CURRENT_TIMESTAMP, NULL, CURRENT_TIMESTAMP
FROM categories c WHERE c.slug = 'serapan-bahasa-asing' AND NOT EXISTS (SELECT 1 FROM slang_terms WHERE slug = 'red-flag');
INSERT INTO slang_terms (term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin, category_id, formality_level, sensitivity_level, confidence_level, status, created_by, reviewed_by, review_note, created_at, updated_at, published_at)
SELECT 'Touch Grass', 'touch-grass', 'Sindiran agar seseorang berhenti terlalu online dan kembali menyentuh realitas.', 'Touch grass adalah ungkapan internet untuk menyindir seseorang yang dianggap terlalu lama berada di dunia online, terlalu serius menanggapi hal internet, atau kehilangan kontak dengan realitas sehari-hari.', 'Beristirahat dari internet; kembali ke aktivitas nyata; jangan terlalu larut di dunia online.', 'Kamu debat soal hal kecil dari tadi, touch grass dulu deh.', 'Sebaiknya kamu beristirahat sejenak dari internet dan kembali pada aktivitas nyata.', 'Slang internet berbahasa Inggris. Secara literal berarti "menyentuh rumput", tetapi maknanya adalah kembali ke dunia nyata.', c.id, 'sangat_informal', 'sensitif', 'verified', 'published', NULL, NULL, NULL, CURRENT_TIMESTAMP, NULL, CURRENT_TIMESTAMP
FROM categories c WHERE c.slug = 'serapan-bahasa-asing' AND NOT EXISTS (SELECT 1 FROM slang_terms WHERE slug = 'touch-grass');
INSERT INTO slang_terms (term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin, category_id, formality_level, sensitivity_level, confidence_level, status, created_by, reviewed_by, review_note, created_at, updated_at, published_at)
SELECT 'Doomscrolling', 'doomscrolling', 'Kebiasaan terus menggulir konten negatif meski membuat cemas atau lelah.', 'Doomscrolling adalah kebiasaan terus membaca atau menggulir berita dan konten negatif di internet, meskipun konten tersebut membuat cemas, lelah, atau tidak nyaman.', 'Terus membaca konten negatif secara berlebihan; menggulir berita buruk tanpa henti.', 'Aku doomscrolling berita buruk sampai susah tidur.', 'Saya terus membaca berita negatif secara berlebihan hingga sulit tidur.', 'Serapan internet slang bahasa Inggris yang populer terutama sejak periode pandemi dan meningkatnya konsumsi berita buruk secara daring.', c.id, 'informal', 'aman', 'verified', 'published', NULL, NULL, NULL, CURRENT_TIMESTAMP, NULL, CURRENT_TIMESTAMP
FROM categories c WHERE c.slug = 'serapan-bahasa-asing' AND NOT EXISTS (SELECT 1 FROM slang_terms WHERE slug = 'doomscrolling');
INSERT INTO slang_terms (term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin, category_id, formality_level, sensitivity_level, confidence_level, status, created_by, reviewed_by, review_note, created_at, updated_at, published_at)
SELECT 'Aura Farming', 'aura-farming', 'Bertingkah atau tampil dengan gaya yang dianggap keren untuk membangun aura/karisma.', 'Aura farming adalah meme phrase untuk menggambarkan tindakan membangun kesan keren, karismatik, atau berwibawa melalui gaya, pose, ekspresi, atau gestur tertentu. Istilah ini menjadi sangat menonjol dalam konteks tren Pacu Jalur Indonesia.', 'Membangun kesan karismatik; menampilkan gaya yang terlihat keren atau berwibawa.', 'Dia cuma berdiri diam, tapi aura farming-nya kuat banget.', 'Ia hanya berdiri diam, tetapi tampak memiliki kesan karismatik yang kuat.', 'Istilah internet slang yang terdokumentasi di Merriam-Webster dan meledak dalam konteks Indonesia melalui tren Pacu Jalur pada 2025.', c.id, 'sangat_informal', 'aman', 'emerging', 'published', NULL, NULL, NULL, CURRENT_TIMESTAMP, NULL, CURRENT_TIMESTAMP
FROM categories c WHERE c.slug = 'meme-phrase' AND NOT EXISTS (SELECT 1 FROM slang_terms WHERE slug = 'aura-farming');
INSERT INTO slang_terms (term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin, category_id, formality_level, sensitivity_level, confidence_level, status, created_by, reviewed_by, review_note, created_at, updated_at, published_at)
SELECT 'Let Him Cook', 'let-him-cook', 'Biarkan seseorang melanjutkan idenya karena mungkin hasilnya bagus.', 'Let him cook berarti memberi ruang kepada seseorang untuk melanjutkan ide, aksi, atau strateginya sebelum dinilai. Dalam meme, frasa ini sering dipakai ketika seseorang tampak sedang melakukan sesuatu yang berpotensi menarik atau berhasil.', 'Biarkan dia melanjutkan; beri kesempatan dulu; tunggu hasilnya.', 'Awalnya idenya terdengar aneh, tapi let him cook dulu.', 'Meskipun idenya terdengar tidak biasa, beri dia kesempatan untuk menjelaskannya terlebih dahulu.', 'Meme phrase berbahasa Inggris yang banyak didokumentasikan oleh Know Your Meme dan populer dalam kultur internet sebagai ungkapan memberi kesempatan.', c.id, 'sangat_informal', 'aman', 'verified', 'published', NULL, NULL, NULL, CURRENT_TIMESTAMP, NULL, CURRENT_TIMESTAMP
FROM categories c WHERE c.slug = 'meme-phrase' AND NOT EXISTS (SELECT 1 FROM slang_terms WHERE slug = 'let-him-cook');
INSERT INTO slang_terms (term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin, category_id, formality_level, sensitivity_level, confidence_level, status, created_by, reviewed_by, review_note, created_at, updated_at, published_at)
SELECT 'No Counter', 'no-counter', 'Tidak ada tandingan atau sulit dikalahkan.', 'No counter awalnya dekat dengan konteks game, yaitu sesuatu yang sulit dilawan atau tidak punya penangkal efektif. Dalam bahasa gaul, maknanya meluas menjadi pujian hiperbolik untuk sesuatu yang dianggap tidak ada lawannya.', 'Tidak ada tandingan; sangat unggul; sulit dikalahkan.', 'Skill dia di game itu no counter.', 'Kemampuannya dalam permainan itu sangat unggul dan sulit dikalahkan.', 'Berasal dari istilah gaming "counter" yang berarti strategi/karakter/aksi penangkal. Penggunaan lokalnya meluas sebagai ekspresi pujian.', c.id, 'sangat_informal', 'aman', 'community_accepted', 'published', NULL, NULL, NULL, CURRENT_TIMESTAMP, NULL, CURRENT_TIMESTAMP
FROM categories c WHERE c.slug = 'slang-game' AND NOT EXISTS (SELECT 1 FROM slang_terms WHERE slug = 'no-counter');
INSERT INTO slang_terms (term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin, category_id, formality_level, sensitivity_level, confidence_level, status, created_by, reviewed_by, review_note, created_at, updated_at, published_at)
SELECT 'Menyala Abangku', 'menyala-abangku', 'Ungkapan pujian atau dukungan antusias kepada seseorang yang tampil hebat.', 'Menyala abangku adalah frasa pujian dan dukungan yang dipakai untuk menyemangati atau mengapresiasi seseorang yang tampil keren, percaya diri, atau berhasil. Frasa ini kuat sebagai budaya komentar media sosial.', 'Luar biasa; hebat sekali; tetap semangat; penampilanmu sangat baik.', 'Golnya keren banget, menyala abangku!', 'Golnya sangat bagus; penampilanmu luar biasa.', 'Menurut laporan CNBC Indonesia, tren ini ditelusuri ke konten TikTok @mamangwinner pada 2021 dan populer dalam konteks sepak bola/futsal sebelum meluas sebagai komentar pujian umum.', c.id, 'sangat_informal', 'aman', 'community_accepted', 'published', NULL, NULL, NULL, CURRENT_TIMESTAMP, NULL, CURRENT_TIMESTAMP
FROM categories c WHERE c.slug = 'meme-phrase' AND NOT EXISTS (SELECT 1 FROM slang_terms WHERE slug = 'menyala-abangku');
INSERT INTO slang_terms (term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin, category_id, formality_level, sensitivity_level, confidence_level, status, created_by, reviewed_by, review_note, created_at, updated_at, published_at)
SELECT 'Alay', 'alay', 'Gaya atau perilaku yang dianggap berlebihan untuk menarik perhatian.', 'Alay digunakan untuk menyebut gaya hidup, tampilan, tulisan, atau perilaku yang dianggap terlalu berlebihan, norak, atau dibuat-buat untuk menarik perhatian.', 'Berlebihan; dibuat-buat; mencari perhatian dengan gaya yang tidak wajar.', 'Tulisan chat-nya alay banget sampai susah dibaca.', 'Gaya penulisan pesannya terlalu berlebihan sehingga sulit dibaca.', 'Tercatat sebagai kosakata gaul dalam pembahasan KBBI; sering dijelaskan sebagai "anak layangan" atau gaya berlebihan untuk menarik perhatian.', c.id, 'informal', 'sensitif', 'verified', 'published', NULL, NULL, NULL, CURRENT_TIMESTAMP, NULL, CURRENT_TIMESTAMP
FROM categories c WHERE c.slug = 'kata-sensitif' AND NOT EXISTS (SELECT 1 FROM slang_terms WHERE slug = 'alay');
INSERT INTO slang_terms (term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin, category_id, formality_level, sensitivity_level, confidence_level, status, created_by, reviewed_by, review_note, created_at, updated_at, published_at)
SELECT 'Ambyar', 'ambyar', 'Hancur, berantakan, atau tidak fokus; sering dipakai untuk perasaan patah hati.', 'Ambyar berarti bercerai-berai, berpisah-pisah, atau tidak terkonsentrasi. Dalam budaya populer, kata ini sering dipakai untuk menggambarkan perasaan yang hancur atau kacau.', 'Berantakan; hancur; tidak terkonsentrasi; patah hati.', 'Dengar lagu itu bikin hati aku ambyar.', 'Mendengar lagu itu membuat perasaan saya menjadi sangat sedih dan tidak tenang.', 'Kata ini berasal dari bahasa Jawa dan telah dicatat dalam rujukan KBBI/media sebagai kosakata cakapan.', c.id, 'informal', 'aman', 'verified', 'published', NULL, NULL, NULL, CURRENT_TIMESTAMP, NULL, CURRENT_TIMESTAMP
FROM categories c WHERE c.slug = 'slang-sehari-hari' AND NOT EXISTS (SELECT 1 FROM slang_terms WHERE slug = 'ambyar');
INSERT INTO slang_terms (term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin, category_id, formality_level, sensitivity_level, confidence_level, status, created_by, reviewed_by, review_note, created_at, updated_at, published_at)
SELECT 'Bokap', 'bokap', 'Ayah dalam bahasa gaul.', 'Bokap adalah sebutan informal untuk ayah, umum dalam bahasa gaul perkotaan dan percakapan santai.', 'Ayah; bapak.', 'Bokap gue lagi kerja di luar kota.', 'Ayah saya sedang bekerja di luar kota.', 'Tercatat dalam daftar kosakata gaul yang masuk KBBI menurut laporan media.', c.id, 'sangat_informal', 'aman', 'verified', 'published', NULL, NULL, NULL, CURRENT_TIMESTAMP, NULL, CURRENT_TIMESTAMP
FROM categories c WHERE c.slug = 'slang-sehari-hari' AND NOT EXISTS (SELECT 1 FROM slang_terms WHERE slug = 'bokap');
INSERT INTO slang_terms (term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin, category_id, formality_level, sensitivity_level, confidence_level, status, created_by, reviewed_by, review_note, created_at, updated_at, published_at)
SELECT 'Nyokap', 'nyokap', 'Ibu dalam bahasa gaul.', 'Nyokap adalah sebutan informal untuk ibu, sering digunakan dalam percakapan santai.', 'Ibu.', 'Nyokap lagi masak di dapur.', 'Ibu sedang memasak di dapur.', 'Tercatat dalam daftar kosakata gaul yang masuk KBBI menurut laporan media.', c.id, 'sangat_informal', 'aman', 'verified', 'published', NULL, NULL, NULL, CURRENT_TIMESTAMP, NULL, CURRENT_TIMESTAMP
FROM categories c WHERE c.slug = 'slang-sehari-hari' AND NOT EXISTS (SELECT 1 FROM slang_terms WHERE slug = 'nyokap');
INSERT INTO slang_terms (term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin, category_id, formality_level, sensitivity_level, confidence_level, status, created_by, reviewed_by, review_note, created_at, updated_at, published_at)
SELECT 'Bokek', 'bokek', 'Tidak punya uang atau sedang kehabisan uang.', 'Bokek digunakan untuk menyatakan kondisi tidak punya uang, uang menipis, atau sedang tidak mampu membeli sesuatu.', 'Tidak punya uang; kehabisan uang; dana terbatas.', 'Aku lagi bokek, jadi nggak ikut nongkrong dulu.', 'Saya sedang tidak memiliki cukup uang, jadi belum bisa ikut berkumpul.', 'Tercatat dalam daftar kosakata gaul yang masuk KBBI menurut laporan media.', c.id, 'informal', 'aman', 'verified', 'published', NULL, NULL, NULL, CURRENT_TIMESTAMP, NULL, CURRENT_TIMESTAMP
FROM categories c WHERE c.slug = 'slang-sehari-hari' AND NOT EXISTS (SELECT 1 FROM slang_terms WHERE slug = 'bokek');
INSERT INTO slang_terms (term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin, category_id, formality_level, sensitivity_level, confidence_level, status, created_by, reviewed_by, review_note, created_at, updated_at, published_at)
SELECT 'Cie', 'cie', 'Kata seru untuk menggoda atau memuji agar seseorang tersipu.', 'Cie dipakai sebagai seruan menggoda, biasanya ketika seseorang sedang dekat dengan orang lain, mendapat pujian, atau mengalami momen yang membuat malu-malu.', 'Wah; ungkapan menggoda; ungkapan memberi selamat secara bercanda.', 'Cie, yang baru jadian!', 'Wah, selamat untuk yang baru menjalin hubungan.', 'Tercatat dalam daftar kosakata gaul yang masuk KBBI menurut laporan media.', c.id, 'sangat_informal', 'aman', 'verified', 'published', NULL, NULL, NULL, CURRENT_TIMESTAMP, NULL, CURRENT_TIMESTAMP
FROM categories c WHERE c.slug = 'slang-sehari-hari' AND NOT EXISTS (SELECT 1 FROM slang_terms WHERE slug = 'cie');
INSERT INTO slang_terms (term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin, category_id, formality_level, sensitivity_level, confidence_level, status, created_by, reviewed_by, review_note, created_at, updated_at, published_at)
SELECT 'Doi', 'doi', 'Pacar, pasangan, atau orang yang sedang dibicarakan.', 'Doi dipakai secara informal untuk merujuk pada pacar, pasangan, gebetan, atau orang ketiga yang sedang dibicarakan.', 'Dia; pacar; pasangan; orang tersebut.', 'Doi katanya mau datang malam ini.', 'Dia mengatakan akan datang malam ini.', 'Tercatat dalam daftar kosakata gaul yang masuk KBBI menurut laporan media.', c.id, 'sangat_informal', 'aman', 'verified', 'published', NULL, NULL, NULL, CURRENT_TIMESTAMP, NULL, CURRENT_TIMESTAMP
FROM categories c WHERE c.slug = 'slang-sehari-hari' AND NOT EXISTS (SELECT 1 FROM slang_terms WHERE slug = 'doi');
INSERT INTO slang_terms (term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin, category_id, formality_level, sensitivity_level, confidence_level, status, created_by, reviewed_by, review_note, created_at, updated_at, published_at)
SELECT 'Gebetan', 'gebetan', 'Orang yang sedang ditaksir atau disukai.', 'Gebetan adalah orang yang sedang menarik perhatian atau disukai secara romantis, tetapi belum tentu menjadi pasangan.', 'Orang yang ditaksir; orang yang disukai.', 'Gebetan aku balas chat tadi malam.', 'Orang yang saya sukai membalas pesan saya tadi malam.', 'Tercatat dalam daftar kosakata gaul yang masuk KBBI menurut laporan media.', c.id, 'informal', 'aman', 'verified', 'published', NULL, NULL, NULL, CURRENT_TIMESTAMP, NULL, CURRENT_TIMESTAMP
FROM categories c WHERE c.slug = 'slang-sehari-hari' AND NOT EXISTS (SELECT 1 FROM slang_terms WHERE slug = 'gebetan');
INSERT INTO slang_terms (term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin, category_id, formality_level, sensitivity_level, confidence_level, status, created_by, reviewed_by, review_note, created_at, updated_at, published_at)
SELECT 'Kece', 'kece', 'Keren, menarik, cantik, atau tampan.', 'Kece digunakan sebagai pujian untuk orang, penampilan, pakaian, gaya, atau sesuatu yang terlihat menarik dan keren.', 'Keren; menarik; bagus; menawan.', 'Outfit kamu hari ini kece banget.', 'Pakaianmu hari ini sangat bagus dan menarik.', 'Tercatat dalam daftar kosakata gaul yang masuk KBBI menurut laporan media.', c.id, 'informal', 'aman', 'verified', 'published', NULL, NULL, NULL, CURRENT_TIMESTAMP, NULL, CURRENT_TIMESTAMP
FROM categories c WHERE c.slug = 'slang-sehari-hari' AND NOT EXISTS (SELECT 1 FROM slang_terms WHERE slug = 'kece');
INSERT INTO slang_terms (term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin, category_id, formality_level, sensitivity_level, confidence_level, status, created_by, reviewed_by, review_note, created_at, updated_at, published_at)
SELECT 'Kepo', 'kepo', 'Rasa ingin tahu yang berlebihan terhadap urusan orang lain.', 'Kepo dipakai untuk menyebut orang yang terlalu ingin mengetahui urusan, masalah, atau informasi pribadi orang lain.', 'Terlalu ingin tahu; mencampuri urusan orang lain.', 'Jangan kepo sama chat orang lain.', 'Jangan terlalu ingin mengetahui pesan pribadi orang lain.', 'Tercatat dalam daftar kosakata gaul yang masuk KBBI menurut laporan media.', c.id, 'informal', 'sensitif', 'verified', 'published', NULL, NULL, NULL, CURRENT_TIMESTAMP, NULL, CURRENT_TIMESTAMP
FROM categories c WHERE c.slug = 'slang-sehari-hari' AND NOT EXISTS (SELECT 1 FROM slang_terms WHERE slug = 'kepo');
INSERT INTO slang_terms (term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin, category_id, formality_level, sensitivity_level, confidence_level, status, created_by, reviewed_by, review_note, created_at, updated_at, published_at)
SELECT 'Kicep', 'kicep', 'Diam atau tidak bisa berkata-kata karena takut, malu, atau kalah argumen.', 'Kicep digunakan ketika seseorang tiba-tiba diam, kehilangan keberanian, atau tidak mampu menanggapi karena tertekan, takut, malu, atau kalah dalam perdebatan.', 'Terdiam; tidak berkutik; tidak mampu menjawab.', 'Dia langsung kicep waktu ditanya bukti.', 'Dia langsung terdiam ketika diminta menunjukkan bukti.', 'Tercatat dalam daftar kosakata gaul yang masuk KBBI menurut laporan media.', c.id, 'informal', 'aman', 'verified', 'published', NULL, NULL, NULL, CURRENT_TIMESTAMP, NULL, CURRENT_TIMESTAMP
FROM categories c WHERE c.slug = 'slang-sehari-hari' AND NOT EXISTS (SELECT 1 FROM slang_terms WHERE slug = 'kicep');
INSERT INTO slang_terms (term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin, category_id, formality_level, sensitivity_level, confidence_level, status, created_by, reviewed_by, review_note, created_at, updated_at, published_at)
SELECT 'Lebay', 'lebay', 'Berlebihan dalam sikap, ucapan, atau ekspresi.', 'Lebay digunakan untuk menggambarkan reaksi, gaya bicara, cerita, atau perilaku yang dianggap terlalu berlebihan dari keadaan sebenarnya.', 'Berlebihan; terlalu dramatis; tidak proporsional.', 'Reaksinya lebay banget padahal masalahnya kecil.', 'Reaksinya terlalu berlebihan, padahal masalahnya kecil.', 'Tercatat dalam daftar kosakata gaul KBBI; bentuk baku yang juga muncul adalah "lebai".', c.id, 'informal', 'aman', 'verified', 'published', NULL, NULL, NULL, CURRENT_TIMESTAMP, NULL, CURRENT_TIMESTAMP
FROM categories c WHERE c.slug = 'slang-sehari-hari' AND NOT EXISTS (SELECT 1 FROM slang_terms WHERE slug = 'lebay');
INSERT INTO slang_terms (term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin, category_id, formality_level, sensitivity_level, confidence_level, status, created_by, reviewed_by, review_note, created_at, updated_at, published_at)
SELECT 'Maksi', 'maksi', 'Makan siang.', 'Maksi adalah bentuk singkat dari "makan siang", biasa dipakai dalam chat atau obrolan santai.', 'Makan siang.', 'Maksi di mana hari ini?', 'Kita makan siang di mana hari ini?', 'Tercatat dalam daftar kosakata gaul yang masuk KBBI menurut laporan media.', c.id, 'sangat_informal', 'aman', 'verified', 'published', NULL, NULL, NULL, CURRENT_TIMESTAMP, NULL, CURRENT_TIMESTAMP
FROM categories c WHERE c.slug = 'singkatan' AND NOT EXISTS (SELECT 1 FROM slang_terms WHERE slug = 'maksi');
INSERT INTO slang_terms (term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin, category_id, formality_level, sensitivity_level, confidence_level, status, created_by, reviewed_by, review_note, created_at, updated_at, published_at)
SELECT 'Pulkam', 'pulkam', 'Pulang kampung.', 'Pulkam adalah singkatan dari "pulang kampung", biasanya dipakai saat membicarakan perjalanan ke daerah asal atau kampung halaman.', 'Pulang kampung; kembali ke daerah asal.', 'Lebaran nanti aku pulkam.', 'Saat Lebaran nanti saya akan pulang ke kampung halaman.', 'Tercatat dalam daftar kosakata gaul yang masuk KBBI menurut laporan media.', c.id, 'informal', 'aman', 'verified', 'published', NULL, NULL, NULL, CURRENT_TIMESTAMP, NULL, CURRENT_TIMESTAMP
FROM categories c WHERE c.slug = 'singkatan' AND NOT EXISTS (SELECT 1 FROM slang_terms WHERE slug = 'pulkam');
INSERT INTO slang_terms (term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin, category_id, formality_level, sensitivity_level, confidence_level, status, created_by, reviewed_by, review_note, created_at, updated_at, published_at)
SELECT 'Saltik', 'saltik', 'Salah tik atau salah mengetik.', 'Saltik adalah singkatan dari "salah tik", digunakan saat seseorang melakukan kesalahan mengetik dalam pesan atau tulisan.', 'Salah mengetik; salah tik.', 'Maaf saltik, maksudku besok bukan sekarang.', 'Maaf, saya salah mengetik; maksud saya besok, bukan sekarang.', 'Tercatat dalam daftar kosakata gaul yang masuk KBBI menurut laporan media.', c.id, 'informal', 'aman', 'verified', 'published', NULL, NULL, NULL, CURRENT_TIMESTAMP, NULL, CURRENT_TIMESTAMP
FROM categories c WHERE c.slug = 'singkatan' AND NOT EXISTS (SELECT 1 FROM slang_terms WHERE slug = 'saltik');
INSERT INTO slang_terms (term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin, category_id, formality_level, sensitivity_level, confidence_level, status, created_by, reviewed_by, review_note, created_at, updated_at, published_at)
SELECT 'Mantul', 'mantul', 'Mantap betul; sangat bagus atau memuaskan.', 'Mantul adalah akronim dari "mantap betul". Istilah ini dipakai untuk memberi apresiasi terhadap sesuatu yang dianggap bagus, pas, atau memuaskan.', 'Sangat bagus; sangat memuaskan; luar biasa.', 'Makanannya mantul banget.', 'Makanannya sangat enak dan memuaskan.', 'Banyak dibahas sebagai bahasa gaul populer dan dijelaskan sebagai akronim "mantap betul".', c.id, 'informal', 'aman', 'community_accepted', 'published', NULL, NULL, NULL, CURRENT_TIMESTAMP, NULL, CURRENT_TIMESTAMP
FROM categories c WHERE c.slug = 'singkatan' AND NOT EXISTS (SELECT 1 FROM slang_terms WHERE slug = 'mantul');
INSERT INTO slang_terms (term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin, category_id, formality_level, sensitivity_level, confidence_level, status, created_by, reviewed_by, review_note, created_at, updated_at, published_at)
SELECT 'Sabi', 'sabi', 'Bisa, oke, atau setuju.', 'Sabi berasal dari kata "bisa" yang dibalik susunan suku katanya. Dalam percakapan, sabi berarti bisa, oke, setuju, atau mampu.', 'Bisa; setuju; boleh; oke.', 'Nanti malam nongki, sabi nggak?', 'Apakah kamu bisa berkumpul santai nanti malam?', 'Terbentuk dari pembalikan kata "bisa" menjadi "sabi", umum dalam bahasa gaul anak muda.', c.id, 'sangat_informal', 'aman', 'community_accepted', 'published', NULL, NULL, NULL, CURRENT_TIMESTAMP, NULL, CURRENT_TIMESTAMP
FROM categories c WHERE c.slug = 'slang-sehari-hari' AND NOT EXISTS (SELECT 1 FROM slang_terms WHERE slug = 'sabi');
INSERT INTO slang_terms (term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin, category_id, formality_level, sensitivity_level, confidence_level, status, created_by, reviewed_by, review_note, created_at, updated_at, published_at)
SELECT 'Bucin', 'bucin', 'Budak cinta; orang yang terlalu mengutamakan pasangan atau cinta.', 'Bucin adalah singkatan dari "budak cinta". Istilah ini menggambarkan seseorang yang dianggap terlalu menuruti, memprioritaskan, atau berkorban berlebihan demi pasangan atau orang yang disukai.', 'Terlalu dimabuk cinta; terlalu mengutamakan pasangan.', 'Dia bucin banget sampai batal nongkrong tiap pacarnya minta ditemani.', 'Dia terlalu memprioritaskan pasangannya hingga sering membatalkan kegiatan dengan teman.', 'Dijelaskan luas sebagai akronim "budak cinta" dalam media dan kamus gaul.', c.id, 'informal', 'sensitif', 'community_accepted', 'published', NULL, NULL, NULL, CURRENT_TIMESTAMP, NULL, CURRENT_TIMESTAMP
FROM categories c WHERE c.slug = 'singkatan' AND NOT EXISTS (SELECT 1 FROM slang_terms WHERE slug = 'bucin');
INSERT INTO slang_terms (term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin, category_id, formality_level, sensitivity_level, confidence_level, status, created_by, reviewed_by, review_note, created_at, updated_at, published_at)
SELECT 'Halu', 'halu', 'Berkhayal terlalu jauh atau tidak realistis.', 'Halu berasal dari "halusinasi" dan dipakai untuk menyebut pikiran, harapan, atau keyakinan yang dianggap terlalu mengada-ada atau tidak realistis.', 'Berkhayal; tidak realistis; berangan-angan berlebihan.', 'Jangan halu, dia balas chat bukan berarti suka.', 'Jangan menarik kesimpulan tidak realistis; dia membalas pesan belum tentu berarti menyukai kamu.', 'Umum dijelaskan sebagai pemendekan dari "halusinasi" dalam daftar bahasa gaul populer.', c.id, 'informal', 'sensitif', 'community_accepted', 'published', NULL, NULL, NULL, CURRENT_TIMESTAMP, NULL, CURRENT_TIMESTAMP
FROM categories c WHERE c.slug = 'slang-sehari-hari' AND NOT EXISTS (SELECT 1 FROM slang_terms WHERE slug = 'halu');
INSERT INTO slang_terms (term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin, category_id, formality_level, sensitivity_level, confidence_level, status, created_by, reviewed_by, review_note, created_at, updated_at, published_at)
SELECT 'Gercep', 'gercep', 'Gerak cepat; bertindak atau merespons dengan cepat.', 'Gercep adalah singkatan dari "gerak cepat". Istilah ini digunakan untuk meminta atau memuji tindakan yang cepat, sigap, dan responsif.', 'Bertindak cepat; responsif; sigap.', 'Kalau ada promo tiket, harus gercep.', 'Jika ada promosi tiket, kita harus segera bertindak.', 'Dibahas luas sebagai singkatan populer dalam komunikasi informal.', c.id, 'informal', 'aman', 'community_accepted', 'published', NULL, NULL, NULL, CURRENT_TIMESTAMP, NULL, CURRENT_TIMESTAMP
FROM categories c WHERE c.slug = 'singkatan' AND NOT EXISTS (SELECT 1 FROM slang_terms WHERE slug = 'gercep');
INSERT INTO slang_terms (term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin, category_id, formality_level, sensitivity_level, confidence_level, status, created_by, reviewed_by, review_note, created_at, updated_at, published_at)
SELECT 'Gaje', 'gaje', 'Tidak jelas, aneh, atau sulit dipahami.', 'Gaje adalah singkatan dari "nggak jelas" atau "enggak jelas". Dipakai untuk menilai ucapan, tindakan, cerita, atau situasi yang tidak masuk akal atau sulit dipahami.', 'Tidak jelas; tidak masuk akal; membingungkan.', 'Postingan dia agak gaje, aku nggak ngerti maksudnya.', 'Unggahannya agak tidak jelas, sehingga saya tidak memahami maksudnya.', 'Banyak dijelaskan dalam sumber bahasa gaul sebagai singkatan "enggak jelas".', c.id, 'informal', 'aman', 'community_accepted', 'published', NULL, NULL, NULL, CURRENT_TIMESTAMP, NULL, CURRENT_TIMESTAMP
FROM categories c WHERE c.slug = 'singkatan' AND NOT EXISTS (SELECT 1 FROM slang_terms WHERE slug = 'gaje');
INSERT INTO slang_terms (term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin, category_id, formality_level, sensitivity_level, confidence_level, status, created_by, reviewed_by, review_note, created_at, updated_at, published_at)
SELECT 'Receh', 'receh', 'Lucu secara sederhana, ringan, atau dangkal.', 'Receh dalam bahasa gaul sering digunakan untuk lelucon atau konten yang lucu karena sederhana, ringan, atau tidak terlalu berbobot.', 'Humor ringan; sederhana; tidak terlalu penting.', 'Jokes-nya receh, tapi tetap bikin ketawa.', 'Leluconnya sederhana, tetapi tetap membuat tertawa.', 'Dijelaskan dalam daftar bahasa gaul populer sebagai sesuatu yang lucu tetapi ringan/dangkal.', c.id, 'informal', 'aman', 'community_accepted', 'published', NULL, NULL, NULL, CURRENT_TIMESTAMP, NULL, CURRENT_TIMESTAMP
FROM categories c WHERE c.slug = 'slang-sehari-hari' AND NOT EXISTS (SELECT 1 FROM slang_terms WHERE slug = 'receh');
INSERT INTO slang_terms (term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin, category_id, formality_level, sensitivity_level, confidence_level, status, created_by, reviewed_by, review_note, created_at, updated_at, published_at)
SELECT 'Caper', 'caper', 'Cari perhatian.', 'Caper adalah singkatan dari "cari perhatian". Istilah ini dipakai untuk menyebut tindakan yang terlihat sengaja dilakukan agar diperhatikan orang lain.', 'Mencari perhatian; ingin diperhatikan.', 'Dia sengaja ribut biar caper.', 'Dia sengaja membuat keributan agar mendapat perhatian.', 'Dijelaskan dalam kamus bahasa gaul dan sumber media sebagai singkatan "cari perhatian".', c.id, 'informal', 'sensitif', 'community_accepted', 'published', NULL, NULL, NULL, CURRENT_TIMESTAMP, NULL, CURRENT_TIMESTAMP
FROM categories c WHERE c.slug = 'singkatan' AND NOT EXISTS (SELECT 1 FROM slang_terms WHERE slug = 'caper');
INSERT INTO slang_terms (term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin, category_id, formality_level, sensitivity_level, confidence_level, status, created_by, reviewed_by, review_note, created_at, updated_at, published_at)
SELECT 'Curcol', 'curcol', 'Curhat colongan; menyelipkan curahan hati di luar topik utama.', 'Curcol adalah akronim dari "curhat colongan", yaitu menyampaikan curahan hati secara terselip dalam pembicaraan atau situasi yang sebenarnya membahas hal lain.', 'Mencurahkan isi hati secara terselip; menyampaikan keluhan pribadi di luar topik.', 'Rapat tugas malah jadi ajang curcol soal mantan.', 'Rapat tugas berubah menjadi kesempatan untuk membicarakan masalah pribadi tentang mantan pasangan.', 'Dijelaskan secara eksplisit oleh sumber media sebagai akronim "curhat colongan".', c.id, 'informal', 'aman', 'community_accepted', 'published', NULL, NULL, NULL, CURRENT_TIMESTAMP, NULL, CURRENT_TIMESTAMP
FROM categories c WHERE c.slug = 'singkatan' AND NOT EXISTS (SELECT 1 FROM slang_terms WHERE slug = 'curcol');
INSERT INTO slang_terms (term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin, category_id, formality_level, sensitivity_level, confidence_level, status, created_by, reviewed_by, review_note, created_at, updated_at, published_at)
SELECT 'PHP', 'php', 'Pemberi harapan palsu.', 'PHP dalam bahasa gaul berarti "pemberi harapan palsu", yaitu orang atau tindakan yang membuat orang lain berharap tetapi tidak benar-benar berniat memenuhi harapan itu.', 'Memberi harapan palsu; membuat orang berharap tanpa kepastian.', 'Dia sering ngajak jalan tapi nggak pernah jadi, PHP banget.', 'Ia sering mengajak bertemu tetapi tidak pernah menepati, sehingga memberi harapan palsu.', 'Makna ini mapan dalam penggunaan bahasa gaul percintaan dan chat Indonesia.', c.id, 'informal', 'sensitif', 'community_accepted', 'published', NULL, NULL, NULL, CURRENT_TIMESTAMP, NULL, CURRENT_TIMESTAMP
FROM categories c WHERE c.slug = 'singkatan' AND NOT EXISTS (SELECT 1 FROM slang_terms WHERE slug = 'php');
INSERT INTO slang_terms (term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin, category_id, formality_level, sensitivity_level, confidence_level, status, created_by, reviewed_by, review_note, created_at, updated_at, published_at)
SELECT 'OTW', 'otw', 'Sedang dalam perjalanan.', 'OTW adalah singkatan dari "on the way". Dalam chat Indonesia, istilah ini berarti sedang dalam perjalanan menuju suatu tempat, meski kadang dipakai bercanda ketika belum benar-benar berangkat.', 'Sedang dalam perjalanan; menuju lokasi.', 'Aku otw ke kampus sekarang.', 'Saya sedang dalam perjalanan menuju kampus sekarang.', 'Dijelaskan sebagai istilah chatting populer dari frasa Inggris "on the way".', c.id, 'informal', 'aman', 'community_accepted', 'published', NULL, NULL, NULL, CURRENT_TIMESTAMP, NULL, CURRENT_TIMESTAMP
FROM categories c WHERE c.slug = 'singkatan' AND NOT EXISTS (SELECT 1 FROM slang_terms WHERE slug = 'otw');
INSERT INTO slang_terms (term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin, category_id, formality_level, sensitivity_level, confidence_level, status, created_by, reviewed_by, review_note, created_at, updated_at, published_at)
SELECT 'BTW', 'btw', 'By the way; ngomong-ngomong.', 'BTW adalah singkatan dari "by the way", digunakan untuk mengganti topik atau menambahkan informasi sampingan dalam percakapan.', 'Ngomong-ngomong; sebagai tambahan informasi.', 'BTW, besok jadi kumpul jam berapa?', 'Ngomong-ngomong, besok kita jadi berkumpul pukul berapa?', 'Singkatan Inggris yang umum dipakai dalam chat dan percakapan informal Indonesia.', c.id, 'informal', 'aman', 'verified', 'published', NULL, NULL, NULL, CURRENT_TIMESTAMP, NULL, CURRENT_TIMESTAMP
FROM categories c WHERE c.slug = 'singkatan' AND NOT EXISTS (SELECT 1 FROM slang_terms WHERE slug = 'btw');
INSERT INTO slang_terms (term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin, category_id, formality_level, sensitivity_level, confidence_level, status, created_by, reviewed_by, review_note, created_at, updated_at, published_at)
SELECT 'FYI', 'fyi', 'For your information; sebagai informasi.', 'FYI adalah singkatan dari "for your information", dipakai untuk memberi informasi tambahan atau pemberitahuan kepada orang lain.', 'Sebagai informasi; untuk diketahui.', 'FYI, deadline tugasnya maju jadi Jumat.', 'Sebagai informasi, tenggat tugas dimajukan menjadi hari Jumat.', 'Dijelaskan dalam sumber media sebagai singkatan populer dari frasa Inggris "for your information".', c.id, 'semi_formal', 'aman', 'verified', 'published', NULL, NULL, NULL, CURRENT_TIMESTAMP, NULL, CURRENT_TIMESTAMP
FROM categories c WHERE c.slug = 'singkatan' AND NOT EXISTS (SELECT 1 FROM slang_terms WHERE slug = 'fyi');
INSERT INTO slang_terms (term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin, category_id, formality_level, sensitivity_level, confidence_level, status, created_by, reviewed_by, review_note, created_at, updated_at, published_at)
SELECT 'ASAP', 'asap', 'As soon as possible; sesegera mungkin.', 'ASAP adalah singkatan dari "as soon as possible", digunakan untuk meminta sesuatu dilakukan secepat mungkin.', 'Sesegera mungkin; secepat mungkin.', 'Tolong kirim file itu ASAP.', 'Tolong kirimkan berkas itu sesegera mungkin.', 'Dijelaskan dalam sumber media sebagai singkatan populer dari frasa Inggris "as soon as possible".', c.id, 'semi_formal', 'aman', 'verified', 'published', NULL, NULL, NULL, CURRENT_TIMESTAMP, NULL, CURRENT_TIMESTAMP
FROM categories c WHERE c.slug = 'singkatan' AND NOT EXISTS (SELECT 1 FROM slang_terms WHERE slug = 'asap');
INSERT INTO slang_terms (term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin, category_id, formality_level, sensitivity_level, confidence_level, status, created_by, reviewed_by, review_note, created_at, updated_at, published_at)
SELECT 'AFK', 'afk', 'Away from keyboard; sedang tidak aktif atau menjauh dari permainan/chat.', 'AFK adalah singkatan dari "away from keyboard". Dalam game dan chat, istilah ini berarti seseorang sedang tidak aktif, meninggalkan perangkat, atau tidak dapat merespons sementara waktu.', 'Tidak aktif sementara; sedang menjauh dari perangkat.', 'Maaf tadi AFK, aku angkat telepon dulu.', 'Maaf tadi saya tidak aktif sementara karena harus menjawab telepon.', 'Dijelaskan dalam artikel game online sebagai istilah yang disepakati pemain game.', c.id, 'informal', 'aman', 'verified', 'published', NULL, NULL, NULL, CURRENT_TIMESTAMP, NULL, CURRENT_TIMESTAMP
FROM categories c WHERE c.slug = 'slang-game' AND NOT EXISTS (SELECT 1 FROM slang_terms WHERE slug = 'afk');
INSERT INTO slang_terms (term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin, category_id, formality_level, sensitivity_level, confidence_level, status, created_by, reviewed_by, review_note, created_at, updated_at, published_at)
SELECT 'GG', 'gg', 'Good game; permainan bagus atau pujian terhadap performa.', 'GG adalah singkatan dari "good game". Dalam game, istilah ini dipakai untuk memuji permainan yang baik, performa bagus, atau kadang sebagai komentar sarkastik.', 'Permainan bagus; performa baik; sangat bagus.', 'GG banget tadi clutch-nya.', 'Permainan atau aksi terakhirnya tadi sangat bagus.', 'Dijelaskan luas dalam artikel game online sebagai istilah umum gamer.', c.id, 'sangat_informal', 'aman', 'verified', 'published', NULL, NULL, NULL, CURRENT_TIMESTAMP, NULL, CURRENT_TIMESTAMP
FROM categories c WHERE c.slug = 'slang-game' AND NOT EXISTS (SELECT 1 FROM slang_terms WHERE slug = 'gg');
INSERT INTO slang_terms (term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin, category_id, formality_level, sensitivity_level, confidence_level, status, created_by, reviewed_by, review_note, created_at, updated_at, published_at)
SELECT 'Noob', 'noob', 'Pemain baru atau pemain yang dianggap belum mahir.', 'Noob digunakan dalam komunitas game untuk menyebut pemain pemula atau pemain yang dianggap belum mahir. Kata ini bisa netral tetapi sering terdengar meremehkan.', 'Pemula; belum mahir; pemain baru.', 'Jangan marahin dia, dia masih noob.', 'Jangan memarahinya; dia masih pemula.', 'Dijelaskan dalam artikel game online sebagai istilah untuk pemain baru atau kurang mahir.', c.id, 'sangat_informal', 'sensitif', 'verified', 'published', NULL, NULL, NULL, CURRENT_TIMESTAMP, NULL, CURRENT_TIMESTAMP
FROM categories c WHERE c.slug = 'slang-game' AND NOT EXISTS (SELECT 1 FROM slang_terms WHERE slug = 'noob');
INSERT INTO slang_terms (term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin, category_id, formality_level, sensitivity_level, confidence_level, status, created_by, reviewed_by, review_note, created_at, updated_at, published_at)
SELECT 'Pro', 'pro', 'Pemain yang sangat mahir atau jago.', 'Pro adalah kebalikan dari noob; digunakan untuk menyebut pemain yang sangat mahir, berpengalaman, atau bermain dengan kemampuan tinggi.', 'Mahir; jago; berpengalaman.', 'Cara mainnya pro banget.', 'Cara bermainnya sangat mahir.', 'Dijelaskan dalam artikel game online sebagai istilah untuk pemain yang andal.', c.id, 'sangat_informal', 'aman', 'verified', 'published', NULL, NULL, NULL, CURRENT_TIMESTAMP, NULL, CURRENT_TIMESTAMP
FROM categories c WHERE c.slug = 'slang-game' AND NOT EXISTS (SELECT 1 FROM slang_terms WHERE slug = 'pro');
INSERT INTO slang_terms (term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin, category_id, formality_level, sensitivity_level, confidence_level, status, created_by, reviewed_by, review_note, created_at, updated_at, published_at)
SELECT 'OP', 'op', 'Overpowered; terlalu kuat atau tidak seimbang.', 'OP berarti "overpowered", yaitu karakter, item, kemampuan, senjata, atau strategi yang dianggap terlalu kuat dibanding pilihan lain sehingga mengganggu keseimbangan permainan.', 'Terlalu kuat; tidak seimbang; memiliki keunggulan berlebihan.', 'Hero baru itu OP banget sebelum kena nerf.', 'Karakter baru itu terlalu kuat sebelum dilemahkan oleh pembaruan.', 'Istilah umum dalam game online dan MOBA untuk menyebut elemen yang terlalu kuat.', c.id, 'sangat_informal', 'aman', 'community_accepted', 'published', NULL, NULL, NULL, CURRENT_TIMESTAMP, NULL, CURRENT_TIMESTAMP
FROM categories c WHERE c.slug = 'slang-game' AND NOT EXISTS (SELECT 1 FROM slang_terms WHERE slug = 'op');
INSERT INTO slang_terms (term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin, category_id, formality_level, sensitivity_level, confidence_level, status, created_by, reviewed_by, review_note, created_at, updated_at, published_at)
SELECT 'Buff', 'buff', 'Peningkatan kekuatan karakter, item, atau kemampuan dalam game.', 'Buff adalah peningkatan statistik, kemampuan, atau efektivitas suatu elemen game, baik sementara maupun melalui pembaruan.', 'Peningkatan kekuatan; penguatan karakter/item.', 'Hero itu dapat buff di patch terbaru.', 'Karakter itu mendapat peningkatan kekuatan pada pembaruan terbaru.', 'Dijelaskan dalam artikel game sebagai istilah untuk penguatan karakter atau elemen game.', c.id, 'sangat_informal', 'aman', 'community_accepted', 'published', NULL, NULL, NULL, CURRENT_TIMESTAMP, NULL, CURRENT_TIMESTAMP
FROM categories c WHERE c.slug = 'slang-game' AND NOT EXISTS (SELECT 1 FROM slang_terms WHERE slug = 'buff');
INSERT INTO slang_terms (term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin, category_id, formality_level, sensitivity_level, confidence_level, status, created_by, reviewed_by, review_note, created_at, updated_at, published_at)
SELECT 'Nerf', 'nerf', 'Pelemahan karakter, item, atau kemampuan dalam game.', 'Nerf adalah penurunan kekuatan atau efektivitas suatu karakter, item, kemampuan, atau strategi dalam game untuk menjaga keseimbangan permainan.', 'Pelemahan; penurunan kekuatan.', 'Senjata itu akhirnya kena nerf karena terlalu kuat.', 'Senjata itu akhirnya dilemahkan karena terlalu kuat.', 'Dijelaskan dalam artikel game sebagai kebalikan dari buff.', c.id, 'sangat_informal', 'aman', 'community_accepted', 'published', NULL, NULL, NULL, CURRENT_TIMESTAMP, NULL, CURRENT_TIMESTAMP
FROM categories c WHERE c.slug = 'slang-game' AND NOT EXISTS (SELECT 1 FROM slang_terms WHERE slug = 'nerf');
INSERT INTO slang_terms (term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin, category_id, formality_level, sensitivity_level, confidence_level, status, created_by, reviewed_by, review_note, created_at, updated_at, published_at)
SELECT 'Mabar', 'mabar', 'Main bareng.', 'Mabar adalah singkatan dari "main bareng", biasanya dipakai untuk mengajak bermain game bersama, tetapi juga bisa meluas ke aktivitas santai lain.', 'Bermain bersama; melakukan aktivitas bersama.', 'Nanti malam mabar Mobile Legends, yuk.', 'Mari bermain Mobile Legends bersama nanti malam.', 'Istilah umum komunitas game Indonesia dan sering muncul dalam daftar istilah game/bahasa gaul.', c.id, 'sangat_informal', 'aman', 'community_accepted', 'published', NULL, NULL, NULL, CURRENT_TIMESTAMP, NULL, CURRENT_TIMESTAMP
FROM categories c WHERE c.slug = 'slang-game' AND NOT EXISTS (SELECT 1 FROM slang_terms WHERE slug = 'mabar');
INSERT INTO slang_terms (term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin, category_id, formality_level, sensitivity_level, confidence_level, status, created_by, reviewed_by, review_note, created_at, updated_at, published_at)
SELECT 'Push Rank', 'push-rank', 'Bermain untuk menaikkan peringkat.', 'Push rank berarti bermain game kompetitif dengan tujuan menaikkan peringkat, tier, atau ranking akun.', 'Mengejar kenaikan peringkat; meningkatkan ranking.', 'Malam ini aku mau push rank sampai Mythic.', 'Malam ini saya akan bermain kompetitif untuk menaikkan peringkat hingga Mythic.', 'Umum di komunitas game kompetitif, terutama game mobile dan MOBA.', c.id, 'sangat_informal', 'aman', 'community_accepted', 'published', NULL, NULL, NULL, CURRENT_TIMESTAMP, NULL, CURRENT_TIMESTAMP
FROM categories c WHERE c.slug = 'slang-game' AND NOT EXISTS (SELECT 1 FROM slang_terms WHERE slug = 'push-rank');
INSERT INTO slang_terms (term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin, category_id, formality_level, sensitivity_level, confidence_level, status, created_by, reviewed_by, review_note, created_at, updated_at, published_at)
SELECT 'Toxic', 'toxic', 'Negatif, merusak, atau tidak sehat dalam perilaku/hubungan.', 'Toxic dalam bahasa gaul digunakan untuk menyebut orang, hubungan, lingkungan, atau perilaku yang membawa pengaruh negatif, menyakiti, atau tidak sehat.', 'Tidak sehat; negatif; merusak; berpengaruh buruk.', 'Aku mulai menjauh dari circle yang toxic.', 'Saya mulai menjauh dari lingkungan pergaulan yang tidak sehat.', 'Dijelaskan oleh Kompas sebagai istilah bahasa gaul di media sosial untuk sifat/hubungan yang tidak baik.', c.id, 'informal', 'sensitif', 'verified', 'published', NULL, NULL, NULL, CURRENT_TIMESTAMP, NULL, CURRENT_TIMESTAMP
FROM categories c WHERE c.slug = 'serapan-bahasa-asing' AND NOT EXISTS (SELECT 1 FROM slang_terms WHERE slug = 'toxic');
INSERT INTO slang_terms (term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin, category_id, formality_level, sensitivity_level, confidence_level, status, created_by, reviewed_by, review_note, created_at, updated_at, published_at)
SELECT 'Savage', 'savage', 'Keren, berani, atau menakjubkan dalam melakukan sesuatu.', 'Savage secara harfiah bernuansa negatif, tetapi dalam bahasa gaul media sosial sering dipakai sebagai pujian untuk tindakan yang dianggap sangat keren, berani, tajam, atau menakjubkan.', 'Sangat keren; berani; menakjubkan; blak-blakan.', 'Balasan dia savage banget tapi tetap sopan.', 'Tanggapannya sangat tajam dan berani, tetapi tetap sopan.', 'Kompas menjelaskan adanya pergeseran makna savage dari arti harfiah ke pujian di media sosial.', c.id, 'informal', 'aman', 'verified', 'published', NULL, NULL, NULL, CURRENT_TIMESTAMP, NULL, CURRENT_TIMESTAMP
FROM categories c WHERE c.slug = 'serapan-bahasa-asing' AND NOT EXISTS (SELECT 1 FROM slang_terms WHERE slug = 'savage');
INSERT INTO slang_terms (term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin, category_id, formality_level, sensitivity_level, confidence_level, status, created_by, reviewed_by, review_note, created_at, updated_at, published_at)
SELECT 'Roasting', 'roasting', 'Mengolok atau menyindir seseorang secara humoris.', 'Roasting adalah gaya bercanda yang berisi sindiran, kritik, atau olok-olok terhadap seseorang dengan tujuan humor. Dalam konteks yang salah, roasting bisa terasa menyerang.', 'Menyindir secara humoris; mengolok dalam konteks komedi.', 'Dia kena roasting teman-temannya waktu ulang tahun.', 'Ia mendapat candaan sindiran dari teman-temannya saat ulang tahun.', 'Istilah komedi bahasa Inggris yang umum dipakai dalam konten Indonesia; maknanya stabil sebagai sindiran humoris.', c.id, 'informal', 'sensitif', 'community_accepted', 'published', NULL, NULL, NULL, CURRENT_TIMESTAMP, NULL, CURRENT_TIMESTAMP
FROM categories c WHERE c.slug = 'serapan-bahasa-asing' AND NOT EXISTS (SELECT 1 FROM slang_terms WHERE slug = 'roasting');
INSERT INTO slang_terms (term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin, category_id, formality_level, sensitivity_level, confidence_level, status, created_by, reviewed_by, review_note, created_at, updated_at, published_at)
SELECT 'Bestie', 'bestie', 'Sahabat dekat atau sapaan akrab.', 'Bestie berasal dari bahasa Inggris yang berarti sahabat dekat. Di media sosial Indonesia, kata ini juga sering dipakai sebagai sapaan akrab bahkan kepada orang yang belum terlalu dekat.', 'Sahabat; teman dekat; sapaan akrab.', 'Makasih sudah bantu, bestie!', 'Terima kasih sudah membantu, sahabatku!', 'Dijelaskan oleh Kompas sebagai kata gaul viral di media sosial untuk sahabat/orang dekat.', c.id, 'informal', 'aman', 'verified', 'published', NULL, NULL, NULL, CURRENT_TIMESTAMP, NULL, CURRENT_TIMESTAMP
FROM categories c WHERE c.slug = 'serapan-bahasa-asing' AND NOT EXISTS (SELECT 1 FROM slang_terms WHERE slug = 'bestie');
INSERT INTO slang_terms (term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin, category_id, formality_level, sensitivity_level, confidence_level, status, created_by, reviewed_by, review_note, created_at, updated_at, published_at)
SELECT 'Clingy', 'clingy', 'Terlalu ingin selalu dekat atau bergantung secara emosional.', 'Clingy digunakan untuk menggambarkan seseorang yang sangat ingin dekat, sulit berjauhan, atau terlalu membutuhkan perhatian/dukungan emosional dari orang lain, terutama pasangan.', 'Terlalu bergantung; terlalu melekat; sulit berjauhan.', 'Pacarku agak clingy kalau aku lama balas chat.', 'Pasangan saya cenderung terlalu bergantung ketika saya lama membalas pesan.', 'Kompas mengaitkan penggunaan clingy dengan hubungan dan merujuk makna kamus Inggris.', c.id, 'informal', 'sensitif', 'verified', 'published', NULL, NULL, NULL, CURRENT_TIMESTAMP, NULL, CURRENT_TIMESTAMP
FROM categories c WHERE c.slug = 'serapan-bahasa-asing' AND NOT EXISTS (SELECT 1 FROM slang_terms WHERE slug = 'clingy');
INSERT INTO slang_terms (term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin, category_id, formality_level, sensitivity_level, confidence_level, status, created_by, reviewed_by, review_note, created_at, updated_at, published_at)
SELECT 'Pick Me', 'pick-me', 'Seseorang yang berusaha terlihat berbeda demi validasi atau perhatian.', 'Pick me digunakan untuk menyindir orang yang berusaha tampil berbeda dari kelompoknya agar mendapatkan perhatian, validasi, atau disukai orang tertentu.', 'Mencari validasi; berusaha terlihat berbeda demi perhatian.', 'Komentarnya terkesan pick me karena merendahkan orang lain agar dipuji.', 'Komentarnya terkesan mencari validasi karena merendahkan orang lain agar mendapat pujian.', 'Dijelaskan oleh Kompas/Detik sebagai istilah yang sering dipakai di media sosial dengan konotasi negatif.', c.id, 'informal', 'sensitif', 'verified', 'published', NULL, NULL, NULL, CURRENT_TIMESTAMP, NULL, CURRENT_TIMESTAMP
FROM categories c WHERE c.slug = 'serapan-bahasa-asing' AND NOT EXISTS (SELECT 1 FROM slang_terms WHERE slug = 'pick-me');
INSERT INTO slang_terms (term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin, category_id, formality_level, sensitivity_level, confidence_level, status, created_by, reviewed_by, review_note, created_at, updated_at, published_at)
SELECT 'Simp', 'simp', 'Orang yang terlalu berlebihan mengagumi atau mengejar seseorang.', 'Simp digunakan untuk menyebut seseorang yang dianggap terlalu tunduk, berlebihan memuja, atau terlalu mengejar perhatian orang yang disukai.', 'Terlalu mengagumi; terlalu mengejar perhatian; bersikap berlebihan demi orang yang disukai.', 'Dia dibilang simp karena selalu membela idolanya tanpa kritik.', 'Ia disebut terlalu berlebihan mengagumi idolanya karena selalu membela tanpa kritik.', 'Dijelaskan oleh Kompas sebagai bahasa gaul yang sering digunakan di media sosial.', c.id, 'sangat_informal', 'sensitif', 'verified', 'published', NULL, NULL, NULL, CURRENT_TIMESTAMP, NULL, CURRENT_TIMESTAMP
FROM categories c WHERE c.slug = 'serapan-bahasa-asing' AND NOT EXISTS (SELECT 1 FROM slang_terms WHERE slug = 'simp');
INSERT INTO slang_terms (term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin, category_id, formality_level, sensitivity_level, confidence_level, status, created_by, reviewed_by, review_note, created_at, updated_at, published_at)
SELECT 'Stan', 'stan', 'Penggemar yang sangat berdedikasi terhadap idola atau figur publik.', 'Stan berarti penggemar yang sangat antusias dan berdedikasi. Istilah ini bisa positif sebagai dukungan aktif, tetapi bisa negatif jika berubah menjadi perilaku obsesif atau toxic.', 'Penggemar setia; pendukung fanatik; pengagum berdedikasi.', 'Aku stan grup itu sejak debut.', 'Saya sudah menjadi penggemar setia grup itu sejak debut.', 'Kompas menjelaskan istilah stan dalam konteks fandom dan asal-usulnya dari budaya pop.', c.id, 'informal', 'sensitif', 'verified', 'published', NULL, NULL, NULL, CURRENT_TIMESTAMP, NULL, CURRENT_TIMESTAMP
FROM categories c WHERE c.slug = 'serapan-bahasa-asing' AND NOT EXISTS (SELECT 1 FROM slang_terms WHERE slug = 'stan');
INSERT INTO slang_terms (term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin, category_id, formality_level, sensitivity_level, confidence_level, status, created_by, reviewed_by, review_note, created_at, updated_at, published_at)
SELECT 'POV', 'pov', 'Point of view; sudut pandang dalam konten atau cerita.', 'POV adalah singkatan dari "point of view". Di media sosial, istilah ini dipakai untuk menandai konten yang dibuat dari sudut pandang tertentu atau situasi yang sedang diperankan.', 'Sudut pandang; cara pandang; posisi penceritaan.', 'POV: kamu telat masuk kelas dan semua orang melihat.', 'Sudut pandangnya adalah ketika seseorang terlambat masuk kelas dan semua orang memperhatikan.', 'Dijelaskan oleh Kompas sebagai bahasa gaul yang sering dipakai di media sosial.', c.id, 'informal', 'aman', 'verified', 'published', NULL, NULL, NULL, CURRENT_TIMESTAMP, NULL, CURRENT_TIMESTAMP
FROM categories c WHERE c.slug = 'serapan-bahasa-asing' AND NOT EXISTS (SELECT 1 FROM slang_terms WHERE slug = 'pov');
INSERT INTO slang_terms (term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin, category_id, formality_level, sensitivity_level, confidence_level, status, created_by, reviewed_by, review_note, created_at, updated_at, published_at)
SELECT 'Core', 'core', 'Kumpulan momen, gaya, atau suasana yang menjadi ciri suatu peristiwa/estetika.', 'Core dalam media sosial dipakai untuk menamai kumpulan foto/video yang mewakili momen, suasana, estetika, atau karakter tertentu, misalnya "Lebaran core" atau "kampus core".', 'Kumpulan momen khas; suasana inti; estetika tertentu.', 'Video itu isinya Lebaran core keluarga besar.', 'Video itu berisi kumpulan momen khas Lebaran bersama keluarga besar.', 'Kompas menjelaskan pemakaian core di medsos sebagai judul konten kumpulan momen/peristiwa.', c.id, 'sangat_informal', 'aman', 'emerging', 'published', NULL, NULL, NULL, CURRENT_TIMESTAMP, NULL, CURRENT_TIMESTAMP
FROM categories c WHERE c.slug = 'meme-phrase' AND NOT EXISTS (SELECT 1 FROM slang_terms WHERE slug = 'core');
INSERT INTO slang_terms (term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin, category_id, formality_level, sensitivity_level, confidence_level, status, created_by, reviewed_by, review_note, created_at, updated_at, published_at)
SELECT 'Skibidi', 'skibidi', 'Istilah meme Gen Alpha yang maknanya sangat bergantung konteks.', 'Skibidi adalah kata meme yang bisa digunakan tanpa makna tetap, atau sebagai kata sifat untuk sesuatu yang keren, buruk, aneh, atau tidak biasa, tergantung konteks.', 'Ungkapan meme tanpa arti tetap; aneh/keren/buruk sesuai konteks.', 'Hari ini skibidi banget, semua rencana berubah.', 'Hari ini sangat tidak biasa karena semua rencana berubah.', 'Kompas menjelaskan bahwa skibidi tidak memiliki arti jelas dan dipengaruhi tren Skibidi Toilet serta Gen Alpha.', c.id, 'sangat_informal', 'aman', 'emerging', 'published', NULL, NULL, NULL, CURRENT_TIMESTAMP, NULL, CURRENT_TIMESTAMP
FROM categories c WHERE c.slug = 'meme-phrase' AND NOT EXISTS (SELECT 1 FROM slang_terms WHERE slug = 'skibidi');
INSERT INTO slang_terms (term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin, category_id, formality_level, sensitivity_level, confidence_level, status, created_by, reviewed_by, review_note, created_at, updated_at, published_at)
SELECT 'Sigma', 'sigma', 'Sosok yang dianggap independen, anti-mainstream, atau menjalani hidup dengan caranya sendiri.', 'Sigma dalam media sosial sering merujuk pada "sigma male" atau figur yang dianggap mandiri, tidak mengikuti struktur sosial umum, dan diposisikan sebagai simbol kebebasan individu. Istilah ini sering dipakai secara serius maupun ironis.', 'Mandiri; anti-mainstream; tidak terikat norma sosial umum.', 'Dia jalan sendiri terus, katanya sigma.', 'Ia sering bertindak mandiri dan dianggap tidak mengikuti pola sosial umum.', 'Kompas menjelaskan sigma sebagai istilah media sosial terkait karakter/kepribadian; penggunaannya sering tergantung perspektif.', c.id, 'sangat_informal', 'sensitif', 'emerging', 'published', NULL, NULL, NULL, CURRENT_TIMESTAMP, NULL, CURRENT_TIMESTAMP
FROM categories c WHERE c.slug = 'serapan-bahasa-asing' AND NOT EXISTS (SELECT 1 FROM slang_terms WHERE slug = 'sigma');
INSERT INTO slang_terms (term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin, category_id, formality_level, sensitivity_level, confidence_level, status, created_by, reviewed_by, review_note, created_at, updated_at, published_at)
SELECT 'Mewing', 'mewing', 'Teknik/gestur menempatkan lidah ke langit-langit mulut; di tren remaja bisa berarti menolak berbicara.', 'Mewing awalnya merujuk pada teknik posisi lidah yang diklaim memperbaiki bentuk rahang. Dalam tren media sosial, mewing juga dipakai sebagai gestur nonverbal untuk menunjukkan sedang tidak ingin berbicara atau membungkam lawan bicara.', 'Teknik posisi lidah; gestur menolak berbicara.', 'Dia cuma nunjuk rahang sambil mewing waktu ditanya guru.', 'Ia membuat gestur mewing dan tidak menjawab ketika ditanya guru.', 'Kompas dan Merriam-Webster menjelaskan makna teknik serta tren gestur sosialnya.', c.id, 'sangat_informal', 'sensitif', 'emerging', 'published', NULL, NULL, NULL, CURRENT_TIMESTAMP, NULL, CURRENT_TIMESTAMP
FROM categories c WHERE c.slug = 'serapan-bahasa-asing' AND NOT EXISTS (SELECT 1 FROM slang_terms WHERE slug = 'mewing');
INSERT INTO slang_terms (term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin, category_id, formality_level, sensitivity_level, confidence_level, status, created_by, reviewed_by, review_note, created_at, updated_at, published_at)
SELECT 'Gyatt', 'gyatt', 'Seruan untuk menanggapi tubuh, biasanya bernuansa objektifikasi.', 'Gyatt adalah slang Gen Alpha yang sering dipakai sebagai reaksi terhadap tubuh atau penampilan fisik seseorang. Karena bisa mengarah pada objektifikasi atau komentar tubuh, penggunaannya perlu hati-hati.', 'Seruan terhadap penampilan fisik; komentar tubuh yang berisiko tidak pantas.', 'Komentar gyatt ke orang asing bisa bikin tidak nyaman.', 'Komentar tentang tubuh orang asing dapat membuat orang tersebut tidak nyaman.', 'Kompas membahas gyatt sebagai bahasa gaul Gen Alpha di media sosial; penggunaannya berisiko sensitif.', c.id, 'sangat_informal', 'vulgar', 'emerging', 'published', NULL, NULL, NULL, CURRENT_TIMESTAMP, NULL, CURRENT_TIMESTAMP
FROM categories c WHERE c.slug = 'kata-sensitif' AND NOT EXISTS (SELECT 1 FROM slang_terms WHERE slug = 'gyatt');
INSERT INTO slang_terms (term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin, category_id, formality_level, sensitivity_level, confidence_level, status, created_by, reviewed_by, review_note, created_at, updated_at, published_at)
SELECT 'No Cap', 'no-cap', 'Tidak bohong; serius; benar adanya.', 'No cap berarti tidak bohong atau sungguh-sungguh. Kebalikannya, cap berarti kebohongan atau omong kosong dalam slang internet.', 'Tidak bohong; sungguh-sungguh; benar.', 'No cap, tempat makan itu enak banget.', 'Saya serius, tempat makan itu sangat enak.', 'Kompas menjelaskan cap/no cap sebagai bahasa gaul yang ramai digunakan di media sosial.', c.id, 'sangat_informal', 'aman', 'verified', 'published', NULL, NULL, NULL, CURRENT_TIMESTAMP, NULL, CURRENT_TIMESTAMP
FROM categories c WHERE c.slug = 'serapan-bahasa-asing' AND NOT EXISTS (SELECT 1 FROM slang_terms WHERE slug = 'no-cap');
INSERT INTO slang_terms (term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin, category_id, formality_level, sensitivity_level, confidence_level, status, created_by, reviewed_by, review_note, created_at, updated_at, published_at)
SELECT 'Lowkey', 'lowkey', 'Agak, diam-diam, atau tidak ingin terlalu ditekankan.', 'Lowkey digunakan saat seseorang menyampaikan pendapat atau perasaan secara tidak terlalu ditekankan, misalnya "lowkey suka" berarti agak/diam-diam suka.', 'Agak; diam-diam; tidak terlalu terang-terangan.', 'Aku lowkey suka lagu itu.', 'Saya diam-diam cukup menyukai lagu itu.', 'Cambridge mencatat low-key/lowkey sebagai adverb slang untuk menyatakan pendapat tanpa terlalu menekankannya.', c.id, 'sangat_informal', 'aman', 'verified', 'published', NULL, NULL, NULL, CURRENT_TIMESTAMP, NULL, CURRENT_TIMESTAMP
FROM categories c WHERE c.slug = 'serapan-bahasa-asing' AND NOT EXISTS (SELECT 1 FROM slang_terms WHERE slug = 'lowkey');
INSERT INTO slang_terms (term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin, category_id, formality_level, sensitivity_level, confidence_level, status, created_by, reviewed_by, review_note, created_at, updated_at, published_at)
SELECT 'Highkey', 'highkey', 'Sangat, benar-benar, atau terang-terangan.', 'Highkey adalah kebalikan dari lowkey. Istilah ini digunakan untuk menekankan perasaan atau pendapat secara kuat dan terang-terangan.', 'Sangat; benar-benar; secara terang-terangan.', 'Aku highkey pengen liburan sekarang.', 'Saya benar-benar ingin berlibur sekarang.', 'Merriam-Webster mencatat high-key sebagai slang untuk menyatakan sesuatu secara serius, kuat, atau intens.', c.id, 'sangat_informal', 'aman', 'verified', 'published', NULL, NULL, NULL, CURRENT_TIMESTAMP, NULL, CURRENT_TIMESTAMP
FROM categories c WHERE c.slug = 'serapan-bahasa-asing' AND NOT EXISTS (SELECT 1 FROM slang_terms WHERE slug = 'highkey');
INSERT INTO slang_terms (term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin, category_id, formality_level, sensitivity_level, confidence_level, status, created_by, reviewed_by, review_note, created_at, updated_at, published_at)
SELECT 'Slay', 'slay', 'Tampil atau melakukan sesuatu dengan sangat baik dan mengesankan.', 'Slay dalam slang berarti tampil sangat bagus, berhasil, keren, atau mengesankan. Dipakai sebagai pujian terhadap penampilan, aksi, atau karya.', 'Sangat mengesankan; tampil luar biasa; berhasil dengan baik.', 'Presentasi kamu slay banget hari ini.', 'Presentasimu hari ini sangat mengesankan.', 'Merriam-Webster mencatat makna informal slay sebagai melakukan sesuatu dengan sangat baik atau mengesankan.', c.id, 'sangat_informal', 'aman', 'verified', 'published', NULL, NULL, NULL, CURRENT_TIMESTAMP, NULL, CURRENT_TIMESTAMP
FROM categories c WHERE c.slug = 'serapan-bahasa-asing' AND NOT EXISTS (SELECT 1 FROM slang_terms WHERE slug = 'slay');
INSERT INTO slang_terms (term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin, category_id, formality_level, sensitivity_level, confidence_level, status, created_by, reviewed_by, review_note, created_at, updated_at, published_at)
SELECT 'Vibes', 'vibes', 'Suasana, energi, atau kesan yang terasa dari seseorang/tempat/situasi.', 'Vibes digunakan untuk menggambarkan suasana, perasaan, energi, atau kesan intuitif yang muncul dari suatu momen, tempat, orang, konten, atau gaya.', 'Suasana; kesan; nuansa; energi.', 'Kafe ini vibes-nya nyaman banget.', 'Kafe ini memiliki suasana yang sangat nyaman.', 'Kompas menjelaskan vibes sebagai slang yang menggambarkan suasana, perasaan, atau energi.', c.id, 'informal', 'aman', 'verified', 'published', NULL, NULL, NULL, CURRENT_TIMESTAMP, NULL, CURRENT_TIMESTAMP
FROM categories c WHERE c.slug = 'serapan-bahasa-asing' AND NOT EXISTS (SELECT 1 FROM slang_terms WHERE slug = 'vibes');
INSERT INTO slang_terms (term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin, category_id, formality_level, sensitivity_level, confidence_level, status, created_by, reviewed_by, review_note, created_at, updated_at, published_at)
SELECT 'Healing', 'healing', 'Memulihkan diri secara emosional; sering dipakai untuk istirahat atau liburan.', 'Healing secara harfiah berarti penyembuhan. Dalam bahasa gaul Indonesia, healing sering dipakai untuk menyebut kegiatan menenangkan diri, beristirahat, atau bepergian agar kondisi batin terasa lebih baik.', 'Pemulihan diri; menenangkan diri; beristirahat untuk memulihkan keadaan.', 'Aku butuh healing ke pantai setelah minggu yang berat.', 'Saya membutuhkan waktu beristirahat di pantai setelah minggu yang berat.', 'Kompas dan Detik menjelaskan healing dalam konteks pergaulan dan self-healing.', c.id, 'informal', 'aman', 'verified', 'published', NULL, NULL, NULL, CURRENT_TIMESTAMP, NULL, CURRENT_TIMESTAMP
FROM categories c WHERE c.slug = 'serapan-bahasa-asing' AND NOT EXISTS (SELECT 1 FROM slang_terms WHERE slug = 'healing');
INSERT INTO slang_terms (term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin, category_id, formality_level, sensitivity_level, confidence_level, status, created_by, reviewed_by, review_note, created_at, updated_at, published_at)
SELECT 'Glow Up', 'glow-up', 'Perubahan diri yang terlihat lebih baik, terutama penampilan atau kepercayaan diri.', 'Glow up adalah transformasi positif seseorang, biasanya dalam penampilan, gaya, kesehatan, kepercayaan diri, atau perkembangan diri secara umum.', 'Transformasi positif; perubahan diri menjadi lebih baik.', 'Dia glow up banget setelah rajin olahraga dan merawat diri.', 'Ia mengalami perubahan positif setelah rutin berolahraga dan merawat diri.', 'Kompas dan Later menjelaskan glow up sebagai perubahan/transformasi yang dianggap lebih baik.', c.id, 'informal', 'aman', 'verified', 'published', NULL, NULL, NULL, CURRENT_TIMESTAMP, NULL, CURRENT_TIMESTAMP
FROM categories c WHERE c.slug = 'serapan-bahasa-asing' AND NOT EXISTS (SELECT 1 FROM slang_terms WHERE slug = 'glow-up');
INSERT INTO slang_terms (term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin, category_id, formality_level, sensitivity_level, confidence_level, status, created_by, reviewed_by, review_note, created_at, updated_at, published_at)
SELECT 'Overthinking', 'overthinking', 'Memikirkan sesuatu secara berlebihan.', 'Overthinking adalah kebiasaan memikirkan, menganalisis, atau mengkhawatirkan sesuatu secara berlebihan hingga mengganggu ketenangan atau pengambilan keputusan.', 'Berpikir berlebihan; lewah pikir; terlalu mengkhawatirkan.', 'Aku overthinking gara-gara chat belum dibalas.', 'Saya berpikir berlebihan karena pesan saya belum dibalas.', 'KompasTV membahas padanan "lewah pikir" untuk overthinking; Kompas Edu juga menjelaskan dampak berpikir berlebihan.', c.id, 'informal', 'sensitif', 'verified', 'published', NULL, NULL, NULL, CURRENT_TIMESTAMP, NULL, CURRENT_TIMESTAMP
FROM categories c WHERE c.slug = 'serapan-bahasa-asing' AND NOT EXISTS (SELECT 1 FROM slang_terms WHERE slug = 'overthinking');
INSERT INTO slang_terms (term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin, category_id, formality_level, sensitivity_level, confidence_level, status, created_by, reviewed_by, review_note, created_at, updated_at, published_at)
SELECT 'Insecure', 'insecure', 'Merasa tidak aman, rendah diri, atau tidak percaya diri.', 'Insecure dipakai untuk menggambarkan perasaan tidak aman, tidak percaya diri, minder, atau khawatir terhadap penilaian orang lain.', 'Tidak percaya diri; minder; merasa tidak aman.', 'Aku lagi insecure lihat pencapaian orang lain.', 'Saya sedang merasa tidak percaya diri setelah melihat pencapaian orang lain.', 'Kompas menjelaskan insecure sebagai rasa tidak aman dan tidak percaya diri; Halodoc juga menjelaskan penggunaan bahasa gaulnya.', c.id, 'informal', 'sensitif', 'verified', 'published', NULL, NULL, NULL, CURRENT_TIMESTAMP, NULL, CURRENT_TIMESTAMP
FROM categories c WHERE c.slug = 'serapan-bahasa-asing' AND NOT EXISTS (SELECT 1 FROM slang_terms WHERE slug = 'insecure');
INSERT INTO slang_terms (term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin, category_id, formality_level, sensitivity_level, confidence_level, status, created_by, reviewed_by, review_note, created_at, updated_at, published_at)
SELECT 'Salfok', 'salfok', 'Salah fokus; perhatian teralihkan ke hal lain.', 'Salfok adalah singkatan dari "salah fokus". Istilah ini dipakai ketika perhatian seseorang berpindah dari hal utama ke detail lain yang mencolok atau menarik.', 'Salah fokus; perhatian teralihkan.', 'Aku salfok sama kucing di belakang videonya.', 'Perhatian saya teralihkan kepada kucing yang terlihat di belakang video tersebut.', 'Dijelaskan dalam kamus bahasa gaul sebagai singkatan "salah fokus".', c.id, 'informal', 'aman', 'community_accepted', 'published', NULL, NULL, NULL, CURRENT_TIMESTAMP, NULL, CURRENT_TIMESTAMP
FROM categories c WHERE c.slug = 'singkatan' AND NOT EXISTS (SELECT 1 FROM slang_terms WHERE slug = 'salfok');
INSERT INTO slang_terms (term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin, category_id, formality_level, sensitivity_level, confidence_level, status, created_by, reviewed_by, review_note, created_at, updated_at, published_at)
SELECT 'Japri', 'japri', 'Jalur pribadi atau pesan pribadi.', 'Japri adalah singkatan dari "jalur pribadi" atau "jaringan pribadi". Digunakan untuk meminta percakapan dilanjutkan melalui pesan pribadi, bukan di ruang publik/grup.', 'Pesan pribadi; percakapan pribadi; jalur komunikasi pribadi.', 'Kalau mau detail harga, japri aja ya.', 'Jika ingin mengetahui rincian harga, silakan hubungi saya melalui pesan pribadi.', 'Kumparan menjelaskan japri sebagai istilah chatting untuk pesan/jalur pribadi.', c.id, 'informal', 'aman', 'community_accepted', 'published', NULL, NULL, NULL, CURRENT_TIMESTAMP, NULL, CURRENT_TIMESTAMP
FROM categories c WHERE c.slug = 'singkatan' AND NOT EXISTS (SELECT 1 FROM slang_terms WHERE slug = 'japri');
INSERT INTO slang_terms (term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin, category_id, formality_level, sensitivity_level, confidence_level, status, created_by, reviewed_by, review_note, created_at, updated_at, published_at)
SELECT 'Woles', 'woles', 'Santai, tenang, atau tidak terburu-buru.', 'Woles berasal dari pembalikan "selow/slow". Istilah ini digunakan untuk menyuruh atau menggambarkan sikap santai, tenang, dan tidak terburu-buru.', 'Santai; tenang; tidak tergesa-gesa.', 'Woles aja, masih ada waktu.', 'Tenang saja, masih ada waktu.', 'Wiktionary dan sumber bahasa gaul menjelaskan woles sebagai backslang dari selow/slow yang berarti santai.', c.id, 'sangat_informal', 'aman', 'community_accepted', 'published', NULL, NULL, NULL, CURRENT_TIMESTAMP, NULL, CURRENT_TIMESTAMP
FROM categories c WHERE c.slug = 'slang-sehari-hari' AND NOT EXISTS (SELECT 1 FROM slang_terms WHERE slug = 'woles');
INSERT INTO slang_terms (term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin, category_id, formality_level, sensitivity_level, confidence_level, status, created_by, reviewed_by, review_note, created_at, updated_at, published_at)
SELECT 'Ngab', 'ngab', 'Sapaan akrab dari pembalikan kata "bang".', 'Ngab adalah bentuk balik dari "bang/abang", dipakai sebagai sapaan akrab kepada teman atau orang lain dalam konteks santai.', 'Bang; bro; sapaan akrab.', 'Santai dulu, ngab.', 'Santai dulu, teman.', 'Sumber bahasa gaul menjelaskan "ngab" sebagai kebalikan dari "bang".', c.id, 'sangat_informal', 'aman', 'community_accepted', 'published', NULL, NULL, NULL, CURRENT_TIMESTAMP, NULL, CURRENT_TIMESTAMP
FROM categories c WHERE c.slug = 'slang-sehari-hari' AND NOT EXISTS (SELECT 1 FROM slang_terms WHERE slug = 'ngab');
INSERT INTO slang_terms (term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin, category_id, formality_level, sensitivity_level, confidence_level, status, created_by, reviewed_by, review_note, created_at, updated_at, published_at)
SELECT 'Katro', 'katro', 'Ketinggalan zaman, kampungan, atau tidak mengikuti perkembangan.', 'Katro digunakan untuk menggambarkan orang, gaya, atau perilaku yang dianggap ketinggalan zaman atau kampungan. Karena bisa merendahkan, penggunaannya perlu hati-hati.', 'Ketinggalan zaman; kampungan; kurang mengikuti perkembangan.', 'Jangan bilang gaya orang katro cuma karena berbeda.', 'Jangan merendahkan gaya seseorang hanya karena berbeda dari kebiasaan umum.', 'Kompas menjelaskan katro sebagai istilah gaul yang dipopulerkan Tukul Arwana dan bermakna ketinggalan zaman/kampungan.', c.id, 'informal', 'ofensif', 'verified', 'published', NULL, NULL, NULL, CURRENT_TIMESTAMP, NULL, CURRENT_TIMESTAMP
FROM categories c WHERE c.slug = 'kata-sensitif' AND NOT EXISTS (SELECT 1 FROM slang_terms WHERE slug = 'katro');
INSERT INTO slang_terms (term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin, category_id, formality_level, sensitivity_level, confidence_level, status, created_by, reviewed_by, review_note, created_at, updated_at, published_at)
SELECT 'Suhu', 'suhu', 'Orang yang sangat ahli atau berpengalaman dalam suatu bidang.', 'Suhu dalam bahasa gaul berarti master, guru, atau orang yang dianggap sangat hebat dan berpengalaman dalam suatu bidang tertentu.', 'Ahli; pakar; orang berpengalaman; master.', 'Tanya ke dia aja, dia suhu fotografi.', 'Tanyakan kepadanya saja; ia sangat ahli dalam fotografi.', 'Kompas menjelaskan pergeseran makna suhu dari temperatur menjadi julukan untuk orang ahli dalam bahasa gaul.', c.id, 'informal', 'aman', 'verified', 'published', NULL, NULL, NULL, CURRENT_TIMESTAMP, NULL, CURRENT_TIMESTAMP
FROM categories c WHERE c.slug = 'slang-sehari-hari' AND NOT EXISTS (SELECT 1 FROM slang_terms WHERE slug = 'suhu');
INSERT INTO slang_terms (term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin, category_id, formality_level, sensitivity_level, confidence_level, status, created_by, reviewed_by, review_note, created_at, updated_at, published_at)
SELECT 'Cepu', 'cepu', 'Orang yang suka mengadu atau membocorkan rahasia.', 'Cepu secara KBBI berkaitan dengan informan polisi, tetapi dalam bahasa gaul sering dipakai untuk menyebut orang yang mengadu, membocorkan rahasia, atau menyebarkan informasi pribadi orang lain.', 'Pengadu; pembocor rahasia; informan.', 'Jangan cepu soal rencana kejutan itu.', 'Jangan membocorkan rencana kejutan tersebut.', 'Kompas menjelaskan pergeseran makna cepu dari informan menjadi orang yang suka mengadu/membocorkan rahasia.', c.id, 'informal', 'sensitif', 'verified', 'published', NULL, NULL, NULL, CURRENT_TIMESTAMP, NULL, CURRENT_TIMESTAMP
FROM categories c WHERE c.slug = 'kata-sensitif' AND NOT EXISTS (SELECT 1 FROM slang_terms WHERE slug = 'cepu');
INSERT INTO slang_terms (term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin, category_id, formality_level, sensitivity_level, confidence_level, status, created_by, reviewed_by, review_note, created_at, updated_at, published_at)
SELECT 'YTTA', 'ytta', 'Yang tau tau aja; hanya untuk orang yang mengerti konteksnya.', 'YTTA adalah singkatan dari "yang tau tau aja". Digunakan untuk menandai pembahasan yang tidak dijelaskan detailnya dan hanya dimengerti oleh kelompok/orang yang mengetahui konteks.', 'Hanya yang tahu konteksnya yang memahami; khusus orang tertentu.', 'Caption-nya cuma "YTTA", jadi nggak semua orang paham.', 'Keterangannya hanya ditulis "yang tahu saja", sehingga tidak semua orang memahami konteksnya.', 'Kompas menjelaskan YTTA sebagai bahasa gaul TikTok/media sosial untuk topik yang hanya dimengerti orang tertentu.', c.id, 'sangat_informal', 'aman', 'community_accepted', 'published', NULL, NULL, NULL, CURRENT_TIMESTAMP, NULL, CURRENT_TIMESTAMP
FROM categories c WHERE c.slug = 'singkatan' AND NOT EXISTS (SELECT 1 FROM slang_terms WHERE slug = 'ytta');
INSERT INTO slang_terms (term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin, category_id, formality_level, sensitivity_level, confidence_level, status, created_by, reviewed_by, review_note, created_at, updated_at, published_at)
SELECT 'Kiw Kiw', 'kiw-kiw', 'Seruan bercanda untuk menggoda, mirip "cie-cie", tetapi bisa tidak pantas jika diarahkan ke orang asing.', 'Kiw kiw adalah frasa bernada yang digunakan untuk menggoda atau bercanda. Karena bisa terdengar seperti catcalling jika diarahkan kepada orang asing, penggunaannya perlu sangat memperhatikan konteks.', 'Seruan menggoda; sapaan bercanda; ungkapan bernada godaan.', 'Kiw kiw, yang lagi jalan bareng!', 'Wah, sepertinya kalian sedang berjalan bersama.', 'Kompas menjelaskan kiw kiw tidak punya arti literal dan digunakan untuk menggoda; catatan risiko catcalling juga disebutkan.', c.id, 'sangat_informal', 'sensitif', 'community_accepted', 'published', NULL, NULL, NULL, CURRENT_TIMESTAMP, NULL, CURRENT_TIMESTAMP
FROM categories c WHERE c.slug = 'kata-sensitif' AND NOT EXISTS (SELECT 1 FROM slang_terms WHERE slug = 'kiw-kiw');

-- Link tags to slang terms if not already linked
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'singkatan' WHERE s.slug = 'mager' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'chat' WHERE s.slug = 'mager' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'gen-z' WHERE s.slug = 'mager' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'singkatan' WHERE s.slug = 'salting' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'gen-z' WHERE s.slug = 'salting' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'percintaan' WHERE s.slug = 'salting' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'chat' WHERE s.slug = 'ngegas' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'emosi' WHERE s.slug = 'ngegas' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'internet-slang' WHERE s.slug = 'ngegas' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'singkatan' WHERE s.slug = 'baper' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'emosi' WHERE s.slug = 'baper' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'chat' WHERE s.slug = 'baper' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'chat' WHERE s.slug = 'gabut' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'gen-z' WHERE s.slug = 'gabut' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'semantic-shift' WHERE s.slug = 'gabut' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'sunda' WHERE s.slug = 'julid' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'komentar' WHERE s.slug = 'julid' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'toxic' WHERE s.slug = 'julid' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'singkatan' WHERE s.slug = 'pansos' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'media-sosial' WHERE s.slug = 'pansos' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'reputasi' WHERE s.slug = 'pansos' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'semantic-shift' WHERE s.slug = 'gacor' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'pujian' WHERE s.slug = 'gacor' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'internet-slang' WHERE s.slug = 'gacor' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'english-derived' WHERE s.slug = 'nolep' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'tiktok' WHERE s.slug = 'nolep' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'identitas' WHERE s.slug = 'nolep' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'musik' WHERE s.slug = 'skena' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'fashion' WHERE s.slug = 'skena' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'komunitas' WHERE s.slug = 'skena' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'disputed-origin' WHERE s.slug = 'skena' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'label-sosial' WHERE s.slug = 'jamet' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'peyoratif' WHERE s.slug = 'jamet' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'disputed-origin' WHERE s.slug = 'jamet' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'plesetan' WHERE s.slug = 'santuy' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'chat' WHERE s.slug = 'santuy' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'gen-z' WHERE s.slug = 'santuy' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'nongkrong' WHERE s.slug = 'nongki' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'chat' WHERE s.slug = 'nongki' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'pergaulan' WHERE s.slug = 'nongki' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'percintaan' WHERE s.slug = 'gamon' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'chat' WHERE s.slug = 'gamon' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'gen-z' WHERE s.slug = 'gamon' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'interjeksi' WHERE s.slug = 'anjay' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'minced-oath' WHERE s.slug = 'anjay' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'sensitif' WHERE s.slug = 'anjay' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'interjeksi' WHERE s.slug = 'anjir' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'minced-oath' WHERE s.slug = 'anjir' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'sensitif' WHERE s.slug = 'anjir' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'english-derived' WHERE s.slug = 'cringe' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'internet-slang' WHERE s.slug = 'cringe' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'emosi' WHERE s.slug = 'cringe' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'kpop' WHERE s.slug = 'delulu' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'fandom' WHERE s.slug = 'delulu' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'english-derived' WHERE s.slug = 'delulu' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'english-derived' WHERE s.slug = 'rizz' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'gen-z' WHERE s.slug = 'rizz' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'dating' WHERE s.slug = 'rizz' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'akronim' WHERE s.slug = 'fomo' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'english-derived' WHERE s.slug = 'fomo' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'media-sosial' WHERE s.slug = 'fomo' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'english-derived' WHERE s.slug = 'flexing' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'media-sosial' WHERE s.slug = 'flexing' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'reputasi' WHERE s.slug = 'flexing' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'english-derived' WHERE s.slug = 'ghosting' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'dating' WHERE s.slug = 'ghosting' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'chat' WHERE s.slug = 'ghosting' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'english-derived' WHERE s.slug = 'spill' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'media-sosial' WHERE s.slug = 'spill' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'informasi' WHERE s.slug = 'spill' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'english-derived' WHERE s.slug = 'red-flag' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'dating' WHERE s.slug = 'red-flag' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'warning' WHERE s.slug = 'red-flag' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'english-derived' WHERE s.slug = 'touch-grass' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'internet-slang' WHERE s.slug = 'touch-grass' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'sindiran' WHERE s.slug = 'touch-grass' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'english-derived' WHERE s.slug = 'doomscrolling' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'media-sosial' WHERE s.slug = 'doomscrolling' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'kebiasaan-digital' WHERE s.slug = 'doomscrolling' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'meme' WHERE s.slug = 'aura-farming' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'aura' WHERE s.slug = 'aura-farming' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'pacu-jalur' WHERE s.slug = 'aura-farming' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'emerging' WHERE s.slug = 'aura-farming' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'meme' WHERE s.slug = 'let-him-cook' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'english-derived' WHERE s.slug = 'let-him-cook' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'internet-slang' WHERE s.slug = 'let-him-cook' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'game' WHERE s.slug = 'no-counter' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'pujian' WHERE s.slug = 'no-counter' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'hiperbola' WHERE s.slug = 'no-counter' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'meme' WHERE s.slug = 'menyala-abangku' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'tiktok' WHERE s.slug = 'menyala-abangku' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'pujian' WHERE s.slug = 'menyala-abangku' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'sepak-bola' WHERE s.slug = 'menyala-abangku' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'kbbi' WHERE s.slug = 'alay' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'label-sosial' WHERE s.slug = 'alay' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'gaya' WHERE s.slug = 'alay' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'kbbi' WHERE s.slug = 'ambyar' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'jawa' WHERE s.slug = 'ambyar' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'emosi' WHERE s.slug = 'ambyar' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'kbbi' WHERE s.slug = 'bokap' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'keluarga' WHERE s.slug = 'bokap' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'jakarta' WHERE s.slug = 'bokap' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'kbbi' WHERE s.slug = 'nyokap' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'keluarga' WHERE s.slug = 'nyokap' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'jakarta' WHERE s.slug = 'nyokap' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'kbbi' WHERE s.slug = 'bokek' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'uang' WHERE s.slug = 'bokek' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'sehari-hari' WHERE s.slug = 'bokek' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'kbbi' WHERE s.slug = 'cie' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'interjeksi' WHERE s.slug = 'cie' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'goda' WHERE s.slug = 'cie' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'kbbi' WHERE s.slug = 'doi' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'percintaan' WHERE s.slug = 'doi' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'pronomina' WHERE s.slug = 'doi' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'kbbi' WHERE s.slug = 'gebetan' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'percintaan' WHERE s.slug = 'gebetan' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'remaja' WHERE s.slug = 'gebetan' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'kbbi' WHERE s.slug = 'kece' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'pujian' WHERE s.slug = 'kece' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'gaya' WHERE s.slug = 'kece' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'kbbi' WHERE s.slug = 'kepo' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'rasa-ingin-tahu' WHERE s.slug = 'kepo' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'sosial' WHERE s.slug = 'kepo' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'kbbi' WHERE s.slug = 'kicep' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'emosi' WHERE s.slug = 'kicep' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'takut' WHERE s.slug = 'kicep' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'kbbi' WHERE s.slug = 'lebay' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'gaya' WHERE s.slug = 'lebay' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'ekspresi' WHERE s.slug = 'lebay' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'kbbi' WHERE s.slug = 'maksi' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'makan' WHERE s.slug = 'maksi' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'sehari-hari' WHERE s.slug = 'maksi' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'kbbi' WHERE s.slug = 'pulkam' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'perjalanan' WHERE s.slug = 'pulkam' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'keluarga' WHERE s.slug = 'pulkam' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'kbbi' WHERE s.slug = 'saltik' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'typing' WHERE s.slug = 'saltik' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'chat' WHERE s.slug = 'saltik' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'pujian' WHERE s.slug = 'mantul' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'tiktok' WHERE s.slug = 'mantul' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'chat' WHERE s.slug = 'mantul' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'back-slang' WHERE s.slug = 'sabi' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'chat' WHERE s.slug = 'sabi' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'ajakan' WHERE s.slug = 'sabi' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'percintaan' WHERE s.slug = 'bucin' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'gen-z' WHERE s.slug = 'bucin' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'label' WHERE s.slug = 'bucin' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'halusinasi' WHERE s.slug = 'halu' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'mimpi' WHERE s.slug = 'halu' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'gen-z' WHERE s.slug = 'halu' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'singkatan' WHERE s.slug = 'gercep' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'kerja' WHERE s.slug = 'gercep' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'chat' WHERE s.slug = 'gercep' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'singkatan' WHERE s.slug = 'gaje' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'chat' WHERE s.slug = 'gaje' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'penilaian' WHERE s.slug = 'gaje' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'humor' WHERE s.slug = 'receh' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'komentar' WHERE s.slug = 'receh' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'meme' WHERE s.slug = 'receh' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'singkatan' WHERE s.slug = 'caper' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'label-sosial' WHERE s.slug = 'caper' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'perhatian' WHERE s.slug = 'caper' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'curhat' WHERE s.slug = 'curcol' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'percakapan' WHERE s.slug = 'curcol' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'emosi' WHERE s.slug = 'curcol' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'percintaan' WHERE s.slug = 'php' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'chat' WHERE s.slug = 'php' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'janji' WHERE s.slug = 'php' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'english-derived' WHERE s.slug = 'otw' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'chat' WHERE s.slug = 'otw' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'perjalanan' WHERE s.slug = 'otw' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'english-derived' WHERE s.slug = 'btw' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'chat' WHERE s.slug = 'btw' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'transisi' WHERE s.slug = 'btw' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'english-derived' WHERE s.slug = 'fyi' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'chat' WHERE s.slug = 'fyi' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'informasi' WHERE s.slug = 'fyi' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'english-derived' WHERE s.slug = 'asap' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'kerja' WHERE s.slug = 'asap' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'chat' WHERE s.slug = 'asap' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'game' WHERE s.slug = 'afk' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'english-derived' WHERE s.slug = 'afk' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'chat' WHERE s.slug = 'afk' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'game' WHERE s.slug = 'gg' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'english-derived' WHERE s.slug = 'gg' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'pujian' WHERE s.slug = 'gg' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'game' WHERE s.slug = 'noob' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'label' WHERE s.slug = 'noob' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'skill' WHERE s.slug = 'noob' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'game' WHERE s.slug = 'pro' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'skill' WHERE s.slug = 'pro' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'pujian' WHERE s.slug = 'pro' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'game' WHERE s.slug = 'op' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'english-derived' WHERE s.slug = 'op' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'balance' WHERE s.slug = 'op' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'game' WHERE s.slug = 'buff' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'patch' WHERE s.slug = 'buff' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'balance' WHERE s.slug = 'buff' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'game' WHERE s.slug = 'nerf' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'patch' WHERE s.slug = 'nerf' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'balance' WHERE s.slug = 'nerf' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'game' WHERE s.slug = 'mabar' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'singkatan' WHERE s.slug = 'mabar' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'komunitas' WHERE s.slug = 'mabar' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'game' WHERE s.slug = 'push-rank' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'rank' WHERE s.slug = 'push-rank' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'kompetitif' WHERE s.slug = 'push-rank' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'english-derived' WHERE s.slug = 'toxic' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'hubungan' WHERE s.slug = 'toxic' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'media-sosial' WHERE s.slug = 'toxic' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'english-derived' WHERE s.slug = 'savage' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'pujian' WHERE s.slug = 'savage' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'media-sosial' WHERE s.slug = 'savage' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'english-derived' WHERE s.slug = 'roasting' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'komedi' WHERE s.slug = 'roasting' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'sindiran' WHERE s.slug = 'roasting' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'english-derived' WHERE s.slug = 'bestie' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'pertemanan' WHERE s.slug = 'bestie' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'sapaan' WHERE s.slug = 'bestie' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'english-derived' WHERE s.slug = 'clingy' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'percintaan' WHERE s.slug = 'clingy' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'hubungan' WHERE s.slug = 'clingy' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'english-derived' WHERE s.slug = 'pick-me' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'label-sosial' WHERE s.slug = 'pick-me' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'gender' WHERE s.slug = 'pick-me' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'english-derived' WHERE s.slug = 'simp' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'percintaan' WHERE s.slug = 'simp' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'label' WHERE s.slug = 'simp' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'english-derived' WHERE s.slug = 'stan' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'fandom' WHERE s.slug = 'stan' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'kpop' WHERE s.slug = 'stan' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'english-derived' WHERE s.slug = 'pov' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'konten' WHERE s.slug = 'pov' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'tiktok' WHERE s.slug = 'pov' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'english-derived' WHERE s.slug = 'core' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'konten' WHERE s.slug = 'core' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'aesthetic' WHERE s.slug = 'core' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'gen-alpha' WHERE s.slug = 'skibidi' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'meme' WHERE s.slug = 'skibidi' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'nonsense' WHERE s.slug = 'skibidi' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'gen-alpha' WHERE s.slug = 'sigma' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'kepribadian' WHERE s.slug = 'sigma' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'meme' WHERE s.slug = 'sigma' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'gen-alpha' WHERE s.slug = 'mewing' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'gesture' WHERE s.slug = 'mewing' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'trend' WHERE s.slug = 'mewing' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'gen-alpha' WHERE s.slug = 'gyatt' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'body-comment' WHERE s.slug = 'gyatt' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'english-derived' WHERE s.slug = 'gyatt' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'english-derived' WHERE s.slug = 'no-cap' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'truth' WHERE s.slug = 'no-cap' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'chat' WHERE s.slug = 'no-cap' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'english-derived' WHERE s.slug = 'lowkey' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'chat' WHERE s.slug = 'lowkey' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'intensifier' WHERE s.slug = 'lowkey' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'english-derived' WHERE s.slug = 'highkey' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'chat' WHERE s.slug = 'highkey' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'intensifier' WHERE s.slug = 'highkey' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'english-derived' WHERE s.slug = 'slay' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'pujian' WHERE s.slug = 'slay' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'pop-culture' WHERE s.slug = 'slay' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'english-derived' WHERE s.slug = 'vibes' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'suasana' WHERE s.slug = 'vibes' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'estetika' WHERE s.slug = 'vibes' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'english-derived' WHERE s.slug = 'healing' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'kesehatan-mental' WHERE s.slug = 'healing' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'travel' WHERE s.slug = 'healing' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'english-derived' WHERE s.slug = 'glow-up' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'perubahan-diri' WHERE s.slug = 'glow-up' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'penampilan' WHERE s.slug = 'glow-up' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'english-derived' WHERE s.slug = 'overthinking' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'mental-health' WHERE s.slug = 'overthinking' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'emosi' WHERE s.slug = 'overthinking' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'english-derived' WHERE s.slug = 'insecure' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'mental-health' WHERE s.slug = 'insecure' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'emosi' WHERE s.slug = 'insecure' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'singkatan' WHERE s.slug = 'salfok' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'chat' WHERE s.slug = 'salfok' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'perhatian' WHERE s.slug = 'salfok' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'chat' WHERE s.slug = 'japri' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'whatsapp' WHERE s.slug = 'japri' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'privasi' WHERE s.slug = 'japri' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'back-slang' WHERE s.slug = 'woles' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'santai' WHERE s.slug = 'woles' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'chat' WHERE s.slug = 'woles' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'back-slang' WHERE s.slug = 'ngab' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'sapaan' WHERE s.slug = 'ngab' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'tongkrongan' WHERE s.slug = 'ngab' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'label-sosial' WHERE s.slug = 'katro' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'lawas' WHERE s.slug = 'katro' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'ejekan' WHERE s.slug = 'katro' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'metafora' WHERE s.slug = 'suhu' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'komunitas' WHERE s.slug = 'suhu' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'keahlian' WHERE s.slug = 'suhu' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'pengadu' WHERE s.slug = 'cepu' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'rahasia' WHERE s.slug = 'cepu' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'label' WHERE s.slug = 'cepu' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'tiktok' WHERE s.slug = 'ytta' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'rahasia' WHERE s.slug = 'ytta' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'komunitas' WHERE s.slug = 'ytta' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'tiktok' WHERE s.slug = 'kiw-kiw' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'goda' WHERE s.slug = 'kiw-kiw' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);
INSERT INTO slang_tags (slang_id, tag_id)
SELECT s.id, t.id FROM slang_terms s JOIN tags t ON t.slug = 'interjeksi' WHERE s.slug = 'kiw-kiw' AND NOT EXISTS (SELECT 1 FROM slang_tags st WHERE st.slang_id = s.id AND st.tag_id = t.id);

COMMIT;
