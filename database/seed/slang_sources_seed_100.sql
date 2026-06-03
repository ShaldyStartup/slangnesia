USE slangnesia;

-- Insert source labels/URLs extracted from database/seed/seed.md.
INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Detik', 'https://www.detik.com/edu/detikpedia/d-6409945/19-kosakata-gaul-masuk-kbbi-dari-kepo-hingga-julid', 'media', 1
FROM slang_terms st
WHERE st.slug = 'mager'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://www.detik.com/edu/detikpedia/d-6409945/19-kosakata-gaul-masuk-kbbi-dari-kepo-hingga-julid'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Detik', 'https://www.detik.com/bali/berita/d-6496207/nolep-adalah-bahasa-gaul-no-life-begini-ciri-cirinya', 'media', 2
FROM slang_terms st
WHERE st.slug = 'mager'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://www.detik.com/bali/berita/d-6496207/nolep-adalah-bahasa-gaul-no-life-begini-ciri-cirinya'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Kumparan', 'https://kumparan.com/pengertian-dan-istilah/arti-salting-dan-istilah-bahasa-gaul-lainnya-20YpesCY7vO', 'media', 1
FROM slang_terms st
WHERE st.slug = 'salting'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://kumparan.com/pengertian-dan-istilah/arti-salting-dan-istilah-bahasa-gaul-lainnya-20YpesCY7vO'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Kumparan', 'https://kumparan.com/berita-hari-ini/arti-salting-dan-contoh-penggunaannya-beserta-istilah-gaul-lainnya-1yH9wQIfQGM', 'media', 2
FROM slang_terms st
WHERE st.slug = 'salting'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://kumparan.com/berita-hari-ini/arti-salting-dan-contoh-penggunaannya-beserta-istilah-gaul-lainnya-1yH9wQIfQGM'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Kumparan', 'https://kumparan.com/pengertian-dan-istilah/arti-butkon-dan-istilah-bahasa-gaul-lainnya-di-whatsapp-21GIqFcfdNv', 'media', 1
FROM slang_terms st
WHERE st.slug = 'ngegas'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://kumparan.com/pengertian-dan-istilah/arti-butkon-dan-istilah-bahasa-gaul-lainnya-di-whatsapp-21GIqFcfdNv'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Staff Unand Ac', 'https://staff.unand.ac.id/ikerevita/2019/07/14/bahasa-ngegas/', 'academic', 2
FROM slang_terms st
WHERE st.slug = 'ngegas'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://staff.unand.ac.id/ikerevita/2019/07/14/bahasa-ngegas/'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Kumparan', 'https://kumparan.com/pengertian-dan-istilah/arti-sabi-dalam-bahasa-gaul-dan-contoh-penggunaannya-209XSQCHci2/', 'media', 3
FROM slang_terms st
WHERE st.slug = 'ngegas'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://kumparan.com/pengertian-dan-istilah/arti-sabi-dalam-bahasa-gaul-dan-contoh-penggunaannya-209XSQCHci2/'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'KBBI', 'https://kamuskita.id/kbbi/baper', 'dictionary', 1
FROM slang_terms st
WHERE st.slug = 'baper'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://kamuskita.id/kbbi/baper'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Detik', 'https://www.detik.com/bali/berita/d-6496207/nolep-adalah-bahasa-gaul-no-life-begini-ciri-cirinya', 'media', 2
FROM slang_terms st
WHERE st.slug = 'baper'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://www.detik.com/bali/berita/d-6496207/nolep-adalah-bahasa-gaul-no-life-begini-ciri-cirinya'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Detik', 'https://www.detik.com/edu/detikpedia/d-7748678/sering-dipakai-jadi-bahasa-gaul-ini-asal-usul-dan-kepanjangan-gabut', 'media', 1
FROM slang_terms st
WHERE st.slug = 'gabut'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://www.detik.com/edu/detikpedia/d-7748678/sering-dipakai-jadi-bahasa-gaul-ini-asal-usul-dan-kepanjangan-gabut'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Kumparan', 'https://kumparan.com/pengertian-dan-istilah/apa-arti-gabut-ini-makna-dan-contoh-penggunaannya-20CgI5ittMd', 'media', 2
FROM slang_terms st
WHERE st.slug = 'gabut'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://kumparan.com/pengertian-dan-istilah/apa-arti-gabut-ini-makna-dan-contoh-penggunaannya-20CgI5ittMd'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Detik', 'https://www.detik.com/edu/detikpedia/d-6409945/19-kosakata-gaul-masuk-kbbi-dari-kepo-hingga-julid', 'media', 1
FROM slang_terms st
WHERE st.slug = 'julid'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://www.detik.com/edu/detikpedia/d-6409945/19-kosakata-gaul-masuk-kbbi-dari-kepo-hingga-julid'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Detik', 'https://www.detik.com/edu/detikpedia/d-7965780/kata-bahasa-gaul-ini-ternyata-berasal-dari-bahasa-daerah', 'media', 2
FROM slang_terms st
WHERE st.slug = 'julid'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://www.detik.com/edu/detikpedia/d-7965780/kata-bahasa-gaul-ini-ternyata-berasal-dari-bahasa-daerah'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'CNN Indonesia', 'https://www.cnnindonesia.com/gaya-hidup/20230505111826-277-945637/kenapa-netizen-indonesia-julid-ini-kata-sosiolog', 'media', 3
FROM slang_terms st
WHERE st.slug = 'julid'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://www.cnnindonesia.com/gaya-hidup/20230505111826-277-945637/kenapa-netizen-indonesia-julid-ini-kata-sosiolog'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'KBBI', 'https://kamuskita.id/kbbi/pansos', 'dictionary', 1
FROM slang_terms st
WHERE st.slug = 'pansos'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://kamuskita.id/kbbi/pansos'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Detik', 'https://www.detik.com/bali/berita/d-6496207/nolep-adalah-bahasa-gaul-no-life-begini-ciri-cirinya', 'media', 2
FROM slang_terms st
WHERE st.slug = 'pansos'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://www.detik.com/bali/berita/d-6496207/nolep-adalah-bahasa-gaul-no-life-begini-ciri-cirinya'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Kumparan', 'https://kumparan.com/berita-hari-ini/memahami-arti-gacor-menurut-kbbi-dan-di-kalangan-ojek-online-1yKgrcaQiPX', 'media', 1
FROM slang_terms st
WHERE st.slug = 'gacor'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://kumparan.com/berita-hari-ini/memahami-arti-gacor-menurut-kbbi-dan-di-kalangan-ojek-online-1yKgrcaQiPX'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Media Indonesia', 'https://mediaindonesia.com/humaniora/844214/arti-gacor-dari-istilah-burung-ojol-hingga-bahasa-gaul', 'media', 2
FROM slang_terms st
WHERE st.slug = 'gacor'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://mediaindonesia.com/humaniora/844214/arti-gacor-dari-istilah-burung-ojol-hingga-bahasa-gaul'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Detik', 'https://www.detik.com/bali/berita/d-6496207/nolep-adalah-bahasa-gaul-no-life-begini-ciri-cirinya', 'media', 1
FROM slang_terms st
WHERE st.slug = 'nolep'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://www.detik.com/bali/berita/d-6496207/nolep-adalah-bahasa-gaul-no-life-begini-ciri-cirinya'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'CNN Indonesia', 'https://www.cnnindonesia.com/gaya-hidup/20250219181853-277-1200189/apa-itu-nolep-kenali-ciri-cirinya-dan-perbedaan-dengan-introvert', 'media', 2
FROM slang_terms st
WHERE st.slug = 'nolep'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://www.cnnindonesia.com/gaya-hidup/20250219181853-277-1200189/apa-itu-nolep-kenali-ciri-cirinya-dan-perbedaan-dengan-introvert'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Detik', 'https://wolipop.detik.com/entertainment-news/d-7000710/mengenal-apa-arti-skena-istilah-viral-di-media-sosial', 'media', 1
FROM slang_terms st
WHERE st.slug = 'skena'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://wolipop.detik.com/entertainment-news/d-7000710/mengenal-apa-arti-skena-istilah-viral-di-media-sosial'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Kumparan', 'https://kumparan.com/berita-hari-ini/arti-skena-dalam-bahasa-gaul-yang-berkaitan-dengan-musik-dan-fashion-20bEVnIDVg2', 'media', 2
FROM slang_terms st
WHERE st.slug = 'skena'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://kumparan.com/berita-hari-ini/arti-skena-dalam-bahasa-gaul-yang-berkaitan-dengan-musik-dan-fashion-20bEVnIDVg2'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Kumparan', 'https://kumparan.com/seputar-hobi/apa-arti-skena-berikut-dua-penjelasan-yang-berbeda-22nmg1qLwDN', 'media', 3
FROM slang_terms st
WHERE st.slug = 'skena'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://kumparan.com/seputar-hobi/apa-arti-skena-berikut-dua-penjelasan-yang-berbeda-22nmg1qLwDN'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Detik', 'https://www.detik.com/bali/berita/d-6500260/jamet-adalah-istilah-gaul-viral-apa-arti-dan-ciri-cirinya', 'media', 1
FROM slang_terms st
WHERE st.slug = 'jamet'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://www.detik.com/bali/berita/d-6500260/jamet-adalah-istilah-gaul-viral-apa-arti-dan-ciri-cirinya'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Kumparan', 'https://kumparan.com/berita-hari-ini/arti-jamet-istilah-gaul-yang-banyak-digunakan-millenial-di-media-sosial-1wIXteiF4H5', 'media', 2
FROM slang_terms st
WHERE st.slug = 'jamet'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://kumparan.com/berita-hari-ini/arti-jamet-istilah-gaul-yang-banyak-digunakan-millenial-di-media-sosial-1wIXteiF4H5'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'KBBI', 'https://kamuskita.id/kbbi/santuy', 'dictionary', 1
FROM slang_terms st
WHERE st.slug = 'santuy'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://kamuskita.id/kbbi/santuy'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Detik', 'https://www.detik.com/edu/detikpedia/d-6409945/19-kosakata-gaul-masuk-kbbi-dari-kepo-hingga-julid', 'media', 2
FROM slang_terms st
WHERE st.slug = 'santuy'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://www.detik.com/edu/detikpedia/d-6409945/19-kosakata-gaul-masuk-kbbi-dari-kepo-hingga-julid'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Kumparan', 'https://kumparan.com/berita-hari-ini/arti-nongki-dan-bahasa-gaul-lainnya-yang-sering-muncul-di-media-sosial-1xsfqlGr6Iu', 'media', 1
FROM slang_terms st
WHERE st.slug = 'nongki'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://kumparan.com/berita-hari-ini/arti-nongki-dan-bahasa-gaul-lainnya-yang-sering-muncul-di-media-sosial-1xsfqlGr6Iu'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Kumparan', 'https://kumparan.com/berita-terkini/arti-kata-gamon-dalam-bahasa-gaul-1zxgXTThGRa', 'media', 1
FROM slang_terms st
WHERE st.slug = 'gamon'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://kumparan.com/berita-terkini/arti-kata-gamon-dalam-bahasa-gaul-1zxgXTThGRa'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Kumparan', 'https://kumparan.com/pengertian-dan-istilah/apa-itu-gamon-ini-arti-dan-penjelasannya-24CohbUyWJ4', 'media', 2
FROM slang_terms st
WHERE st.slug = 'gamon'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://kumparan.com/pengertian-dan-istilah/apa-itu-gamon-ini-arti-dan-penjelasannya-24CohbUyWJ4'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Jurnal Akademik', 'https://ejournal.ressi.id/index.php/JalinTraLi/article/view/398', 'academic', 1
FROM slang_terms st
WHERE st.slug = 'anjay'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://ejournal.ressi.id/index.php/JalinTraLi/article/view/398'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Wiktionary', 'https://en.wiktionary.org/wiki/anjay', 'dictionary', 2
FROM slang_terms st
WHERE st.slug = 'anjay'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://en.wiktionary.org/wiki/anjay'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Detik', 'https://news.detik.com/berita/d-5151278/komisi-viii-dpr-heran-bocah-bilang-anjay-diadukan-ke-kpai-itu-bahasa-gaul', 'media', 3
FROM slang_terms st
WHERE st.slug = 'anjay'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://news.detik.com/berita/d-5151278/komisi-viii-dpr-heran-bocah-bilang-anjay-diadukan-ke-kpai-itu-bahasa-gaul'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Kompas', 'https://www.kompas.tv/article/385346/beda-arti-kata-anjir-dalam-kbbi-dan-bahasa-gaul-selasa-bahasa', 'media', 1
FROM slang_terms st
WHERE st.slug = 'anjir'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://www.kompas.tv/article/385346/beda-arti-kata-anjir-dalam-kbbi-dan-bahasa-gaul-selasa-bahasa'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Jurnal Akademik', 'https://ejournal.ressi.id/index.php/JalinTraLi/article/view/398', 'academic', 2
FROM slang_terms st
WHERE st.slug = 'anjir'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://ejournal.ressi.id/index.php/JalinTraLi/article/view/398'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'KBBI', 'https://kbbi.co.id/arti-kata/anjir', 'dictionary', 3
FROM slang_terms st
WHERE st.slug = 'anjir'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://kbbi.co.id/arti-kata/anjir'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Cambridge Dictionary', 'https://dictionary.cambridge.org/dictionary/english/cringe', 'dictionary', 1
FROM slang_terms st
WHERE st.slug = 'cringe'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://dictionary.cambridge.org/dictionary/english/cringe'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Cambridge Dictionary', 'https://dictionary.cambridge.org/us/dictionary/english/cringe', 'dictionary', 2
FROM slang_terms st
WHERE st.slug = 'cringe'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://dictionary.cambridge.org/us/dictionary/english/cringe'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Detik', 'https://wolipop.detik.com/entertainment-news/d-7099958/istilah-delulu-solulu-trululu-yang-viral-dipakai-pecinta-k-pop-ini-artinya', 'media', 1
FROM slang_terms st
WHERE st.slug = 'delulu'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://wolipop.detik.com/entertainment-news/d-7099958/istilah-delulu-solulu-trululu-yang-viral-dipakai-pecinta-k-pop-ini-artinya'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Oxford', 'https://corp.oup.com/news/rizz-crowned-oxford-word-of-the-year-2023/', 'dictionary', 1
FROM slang_terms st
WHERE st.slug = 'rizz'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://corp.oup.com/news/rizz-crowned-oxford-word-of-the-year-2023/'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Cambridge Dictionary', 'https://dictionary.cambridge.org/dictionary/english/rizz', 'dictionary', 2
FROM slang_terms st
WHERE st.slug = 'rizz'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://dictionary.cambridge.org/dictionary/english/rizz'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Cambridge Dictionary', 'https://dictionary.cambridge.org/dictionary/english/fomo', 'dictionary', 1
FROM slang_terms st
WHERE st.slug = 'fomo'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://dictionary.cambridge.org/dictionary/english/fomo'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Tirto', 'https://tirto.id/arti-flexing-asal-usul-katanya-yang-ramai-di-media-sosial-gpgJ', 'media', 1
FROM slang_terms st
WHERE st.slug = 'flexing'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://tirto.id/arti-flexing-asal-usul-katanya-yang-ramai-di-media-sosial-gpgJ'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'CNN Indonesia', 'https://www.cnnindonesia.com/gaya-hidup/20250310135434-284-1207052/bagaimana-islam-memandang-flexing-di-media-sosial', 'media', 2
FROM slang_terms st
WHERE st.slug = 'flexing'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://www.cnnindonesia.com/gaya-hidup/20250310135434-284-1207052/bagaimana-islam-memandang-flexing-di-media-sosial'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'CNN Indonesia', 'https://www.cnnindonesia.com/gaya-hidup/20210804093419-282-676141/mengenal-arti-ghosting-dan-cara-menyikapinya', 'media', 1
FROM slang_terms st
WHERE st.slug = 'ghosting'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://www.cnnindonesia.com/gaya-hidup/20210804093419-282-676141/mengenal-arti-ghosting-dan-cara-menyikapinya'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Tirto', 'https://tirto.id/mengenal-spill-the-tea-istilah-gaul-di-media-sosial-g17x', 'media', 1
FROM slang_terms st
WHERE st.slug = 'spill'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://tirto.id/mengenal-spill-the-tea-istilah-gaul-di-media-sosial-g17x'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Merriam-Webster', 'https://www.merriam-webster.com/dictionary/red-flag', 'dictionary', 1
FROM slang_terms st
WHERE st.slug = 'red-flag'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://www.merriam-webster.com/dictionary/red-flag'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Cambridge Dictionary', 'https://dictionary.cambridge.org/dictionary/english/touch-grass', 'dictionary', 1
FROM slang_terms st
WHERE st.slug = 'touch-grass'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://dictionary.cambridge.org/dictionary/english/touch-grass'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Merriam-Webster', 'https://www.merriam-webster.com/wordplay/doomsurfing-doomscrolling-words-were-watching', 'dictionary', 1
FROM slang_terms st
WHERE st.slug = 'doomscrolling'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://www.merriam-webster.com/wordplay/doomsurfing-doomscrolling-words-were-watching'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Cambridge Dictionary', 'https://dictionary.cambridge.org/dictionary/english/doomscrolling', 'dictionary', 2
FROM slang_terms st
WHERE st.slug = 'doomscrolling'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://dictionary.cambridge.org/dictionary/english/doomscrolling'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Merriam-Webster', 'https://www.merriam-webster.com/slang/aura-farming', 'dictionary', 1
FROM slang_terms st
WHERE st.slug = 'aura-farming'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://www.merriam-webster.com/slang/aura-farming'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'CNN Indonesia', 'https://www.cnnindonesia.com/hiburan/20250703112410-241-1246393/viral-istilah-aura-farming-dari-tren-penari-pacu-jalur-apa-artinya', 'media', 2
FROM slang_terms st
WHERE st.slug = 'aura-farming'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://www.cnnindonesia.com/hiburan/20250703112410-241-1246393/viral-istilah-aura-farming-dari-tren-penari-pacu-jalur-apa-artinya'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'CNN Indonesia', 'https://www.cnnindonesia.com/gaya-hidup/20250703115822-269-1246422/viral-tren-aura-farming-bocah-penari-pacu-jalur-begini-sejarahnya', 'media', 3
FROM slang_terms st
WHERE st.slug = 'aura-farming'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://www.cnnindonesia.com/gaya-hidup/20250703115822-269-1246422/viral-tren-aura-farming-bocah-penari-pacu-jalur-begini-sejarahnya'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Know Your Meme', 'https://knowyourmeme.com/memes/let-him-cook-let-that-boy-cook', 'meme_archive', 1
FROM slang_terms st
WHERE st.slug = 'let-him-cook'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://knowyourmeme.com/memes/let-him-cook-let-that-boy-cook'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Know Your Meme', 'https://knowyourmeme.com/editorials/guides/what-does-let-him-cook-mean-the-slang-phrase-and-its-memes-explained', 'meme_archive', 2
FROM slang_terms st
WHERE st.slug = 'let-him-cook'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://knowyourmeme.com/editorials/guides/what-does-let-him-cook-mean-the-slang-phrase-and-its-memes-explained'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Idntimes', 'https://www.idntimes.com/life/education/no-counter-artinya-00-s5z9f-60nxnk', 'media', 1
FROM slang_terms st
WHERE st.slug = 'no-counter'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://www.idntimes.com/life/education/no-counter-artinya-00-s5z9f-60nxnk'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'CNBC Indonesia', 'https://www.cnbcindonesia.com/lifestyle/20240404144315-33-528358/asal-usul-tren-menyala-abangku-di-medsos-serta-artinya', 'media', 1
FROM slang_terms st
WHERE st.slug = 'menyala-abangku'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://www.cnbcindonesia.com/lifestyle/20240404144315-33-528358/asal-usul-tren-menyala-abangku-di-medsos-serta-artinya'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Detik', 'https://www.detik.com/edu/detikpedia/d-6409945/19-kosakata-gaul-masuk-kbbi-dari-kepo-hingga-julid', 'media', 1
FROM slang_terms st
WHERE st.slug = 'alay'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://www.detik.com/edu/detikpedia/d-6409945/19-kosakata-gaul-masuk-kbbi-dari-kepo-hingga-julid'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Detik', 'https://www.detik.com/edu/detikpedia/d-6409945/19-kosakata-gaul-masuk-kbbi-dari-kepo-hingga-julid', 'media', 1
FROM slang_terms st
WHERE st.slug = 'ambyar'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://www.detik.com/edu/detikpedia/d-6409945/19-kosakata-gaul-masuk-kbbi-dari-kepo-hingga-julid'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'KBBI', 'https://kbbi.web.id/ambyar', 'dictionary', 2
FROM slang_terms st
WHERE st.slug = 'ambyar'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://kbbi.web.id/ambyar'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Detik', 'https://www.detik.com/edu/detikpedia/d-6409945/19-kosakata-gaul-masuk-kbbi-dari-kepo-hingga-julid', 'media', 1
FROM slang_terms st
WHERE st.slug = 'bokap'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://www.detik.com/edu/detikpedia/d-6409945/19-kosakata-gaul-masuk-kbbi-dari-kepo-hingga-julid'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Detik', 'https://www.detik.com/edu/detikpedia/d-6409945/19-kosakata-gaul-masuk-kbbi-dari-kepo-hingga-julid', 'media', 1
FROM slang_terms st
WHERE st.slug = 'nyokap'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://www.detik.com/edu/detikpedia/d-6409945/19-kosakata-gaul-masuk-kbbi-dari-kepo-hingga-julid'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Detik', 'https://www.detik.com/edu/detikpedia/d-6409945/19-kosakata-gaul-masuk-kbbi-dari-kepo-hingga-julid', 'media', 1
FROM slang_terms st
WHERE st.slug = 'bokek'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://www.detik.com/edu/detikpedia/d-6409945/19-kosakata-gaul-masuk-kbbi-dari-kepo-hingga-julid'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Detik', 'https://www.detik.com/edu/detikpedia/d-6409945/19-kosakata-gaul-masuk-kbbi-dari-kepo-hingga-julid', 'media', 1
FROM slang_terms st
WHERE st.slug = 'cie'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://www.detik.com/edu/detikpedia/d-6409945/19-kosakata-gaul-masuk-kbbi-dari-kepo-hingga-julid'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Detik', 'https://www.detik.com/edu/detikpedia/d-6409945/19-kosakata-gaul-masuk-kbbi-dari-kepo-hingga-julid', 'media', 1
FROM slang_terms st
WHERE st.slug = 'doi'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://www.detik.com/edu/detikpedia/d-6409945/19-kosakata-gaul-masuk-kbbi-dari-kepo-hingga-julid'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Detik', 'https://www.detik.com/edu/detikpedia/d-6409945/19-kosakata-gaul-masuk-kbbi-dari-kepo-hingga-julid', 'media', 1
FROM slang_terms st
WHERE st.slug = 'gebetan'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://www.detik.com/edu/detikpedia/d-6409945/19-kosakata-gaul-masuk-kbbi-dari-kepo-hingga-julid'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Detik', 'https://www.detik.com/edu/detikpedia/d-6409945/19-kosakata-gaul-masuk-kbbi-dari-kepo-hingga-julid', 'media', 1
FROM slang_terms st
WHERE st.slug = 'kece'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://www.detik.com/edu/detikpedia/d-6409945/19-kosakata-gaul-masuk-kbbi-dari-kepo-hingga-julid'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Detik', 'https://www.detik.com/edu/detikpedia/d-6409945/19-kosakata-gaul-masuk-kbbi-dari-kepo-hingga-julid', 'media', 1
FROM slang_terms st
WHERE st.slug = 'kepo'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://www.detik.com/edu/detikpedia/d-6409945/19-kosakata-gaul-masuk-kbbi-dari-kepo-hingga-julid'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Detik', 'https://www.detik.com/edu/detikpedia/d-6409945/19-kosakata-gaul-masuk-kbbi-dari-kepo-hingga-julid', 'media', 1
FROM slang_terms st
WHERE st.slug = 'kicep'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://www.detik.com/edu/detikpedia/d-6409945/19-kosakata-gaul-masuk-kbbi-dari-kepo-hingga-julid'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Detik', 'https://www.detik.com/edu/detikpedia/d-6409945/19-kosakata-gaul-masuk-kbbi-dari-kepo-hingga-julid', 'media', 1
FROM slang_terms st
WHERE st.slug = 'lebay'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://www.detik.com/edu/detikpedia/d-6409945/19-kosakata-gaul-masuk-kbbi-dari-kepo-hingga-julid'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'KBBI', 'https://kamuskita.id/kbbi/lebai', 'dictionary', 2
FROM slang_terms st
WHERE st.slug = 'lebay'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://kamuskita.id/kbbi/lebai'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Detik', 'https://www.detik.com/edu/detikpedia/d-6409945/19-kosakata-gaul-masuk-kbbi-dari-kepo-hingga-julid', 'media', 1
FROM slang_terms st
WHERE st.slug = 'maksi'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://www.detik.com/edu/detikpedia/d-6409945/19-kosakata-gaul-masuk-kbbi-dari-kepo-hingga-julid'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Detik', 'https://www.detik.com/edu/detikpedia/d-6409945/19-kosakata-gaul-masuk-kbbi-dari-kepo-hingga-julid', 'media', 1
FROM slang_terms st
WHERE st.slug = 'pulkam'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://www.detik.com/edu/detikpedia/d-6409945/19-kosakata-gaul-masuk-kbbi-dari-kepo-hingga-julid'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Detik', 'https://www.detik.com/edu/detikpedia/d-6409945/19-kosakata-gaul-masuk-kbbi-dari-kepo-hingga-julid', 'media', 1
FROM slang_terms st
WHERE st.slug = 'saltik'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://www.detik.com/edu/detikpedia/d-6409945/19-kosakata-gaul-masuk-kbbi-dari-kepo-hingga-julid'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Kumparan', 'https://kumparan.com/kabar-harian/150-bahasa-gaul-yang-viral-di-tiktok-2025-dan-artinya-24x4hji6Xgv', 'media', 1
FROM slang_terms st
WHERE st.slug = 'mantul'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://kumparan.com/kabar-harian/150-bahasa-gaul-yang-viral-di-tiktok-2025-dan-artinya-24x4hji6Xgv'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Kumparan', 'https://kumparan.com/pengertian-dan-istilah/arti-gacor-dalam-bahasa-gaul-dan-contoh-penggunaannya-20YmX3aaW50', 'media', 2
FROM slang_terms st
WHERE st.slug = 'mantul'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://kumparan.com/pengertian-dan-istilah/arti-gacor-dalam-bahasa-gaul-dan-contoh-penggunaannya-20YmX3aaW50'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Kompas', 'https://buku.kompas.com/read/1807/apa-itu-sabi-dalam-bahasa-gaul-cek-artinya-di-sini', 'media', 1
FROM slang_terms st
WHERE st.slug = 'sabi'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://buku.kompas.com/read/1807/apa-itu-sabi-dalam-bahasa-gaul-cek-artinya-di-sini'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Wiktionary', 'https://id.wiktionary.org/wiki/Lampiran:Bahasa_slang_dalam_bahasa_Indonesia', 'dictionary', 2
FROM slang_terms st
WHERE st.slug = 'sabi'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://id.wiktionary.org/wiki/Lampiran:Bahasa_slang_dalam_bahasa_Indonesia'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Kompas', 'https://lifestyle.kompas.com/read/2023/04/25/183300920/makna-kata-bucin-yang-sering-dibicarakan-orang', 'media', 1
FROM slang_terms st
WHERE st.slug = 'bucin'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://lifestyle.kompas.com/read/2023/04/25/183300920/makna-kata-bucin-yang-sering-dibicarakan-orang'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Kamuslengkap', 'https://kamuslengkap.com/kamus/gaul/arti-kata/bucin', 'media', 2
FROM slang_terms st
WHERE st.slug = 'bucin'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://kamuslengkap.com/kamus/gaul/arti-kata/bucin'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Kumparan', 'https://kumparan.com/kabar-harian/150-bahasa-gaul-yang-viral-di-tiktok-2025-dan-artinya-24x4hji6Xgv', 'media', 1
FROM slang_terms st
WHERE st.slug = 'halu'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://kumparan.com/kabar-harian/150-bahasa-gaul-yang-viral-di-tiktok-2025-dan-artinya-24x4hji6Xgv'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Kumparan', 'https://kumparan.com/pengertian-dan-istilah/arti-sokap-dalam-bahasa-gaul-dan-istilah-lainnya-20pPKGqlyjO', 'media', 2
FROM slang_terms st
WHERE st.slug = 'halu'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://kumparan.com/pengertian-dan-istilah/arti-sokap-dalam-bahasa-gaul-dan-istilah-lainnya-20pPKGqlyjO'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Kumparan', 'https://kumparan.com/kabar-harian/150-bahasa-gaul-yang-viral-di-tiktok-2025-dan-artinya-24x4hji6Xgv', 'media', 1
FROM slang_terms st
WHERE st.slug = 'gercep'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://kumparan.com/kabar-harian/150-bahasa-gaul-yang-viral-di-tiktok-2025-dan-artinya-24x4hji6Xgv'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Kumparan', 'https://kumparan.com/pengertian-dan-istilah/arti-gacor-dalam-bahasa-gaul-dan-contoh-penggunaannya-20YmX3aaW50', 'media', 2
FROM slang_terms st
WHERE st.slug = 'gercep'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://kumparan.com/pengertian-dan-istilah/arti-gacor-dalam-bahasa-gaul-dan-contoh-penggunaannya-20YmX3aaW50'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Kumparan', 'https://kumparan.com/pengertian-dan-istilah/arti-gercep-singkatan-populer-dalam-komunikasi-21o3j0S3z8d', 'media', 3
FROM slang_terms st
WHERE st.slug = 'gercep'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://kumparan.com/pengertian-dan-istilah/arti-gercep-singkatan-populer-dalam-komunikasi-21o3j0S3z8d'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Kumparan', 'https://kumparan.com/kabar-harian/150-bahasa-gaul-yang-viral-di-tiktok-2025-dan-artinya-24x4hji6Xgv', 'media', 1
FROM slang_terms st
WHERE st.slug = 'gaje'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://kumparan.com/kabar-harian/150-bahasa-gaul-yang-viral-di-tiktok-2025-dan-artinya-24x4hji6Xgv'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Kumparan', 'https://kumparan.com/pengertian-dan-istilah/arti-gacor-dalam-bahasa-gaul-dan-contoh-penggunaannya-20YmX3aaW50', 'media', 2
FROM slang_terms st
WHERE st.slug = 'gaje'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://kumparan.com/pengertian-dan-istilah/arti-gacor-dalam-bahasa-gaul-dan-contoh-penggunaannya-20YmX3aaW50'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Kumparan', 'https://kumparan.com/berita-hari-ini/arti-curcol-dan-contohnya-dalam-kehidupan-21RuG5OVLI4', 'media', 3
FROM slang_terms st
WHERE st.slug = 'gaje'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://kumparan.com/berita-hari-ini/arti-curcol-dan-contohnya-dalam-kehidupan-21RuG5OVLI4'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Kumparan', 'https://kumparan.com/kabar-harian/150-bahasa-gaul-yang-viral-di-tiktok-2025-dan-artinya-24x4hji6Xgv', 'media', 1
FROM slang_terms st
WHERE st.slug = 'receh'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://kumparan.com/kabar-harian/150-bahasa-gaul-yang-viral-di-tiktok-2025-dan-artinya-24x4hji6Xgv'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Kamuslengkap', 'https://kamuslengkap.com/kamus/gaul/arti-kata/caper', 'media', 1
FROM slang_terms st
WHERE st.slug = 'caper'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://kamuslengkap.com/kamus/gaul/arti-kata/caper'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Kumparan', 'https://kumparan.com/berita-hari-ini/arti-curcol-dan-contohnya-dalam-kehidupan-21RuG5OVLI4', 'media', 2
FROM slang_terms st
WHERE st.slug = 'caper'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://kumparan.com/berita-hari-ini/arti-curcol-dan-contohnya-dalam-kehidupan-21RuG5OVLI4'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Kumparan', 'https://kumparan.com/berita-hari-ini/arti-curcol-dan-contohnya-dalam-kehidupan-21RuG5OVLI4', 'media', 1
FROM slang_terms st
WHERE st.slug = 'curcol'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://kumparan.com/berita-hari-ini/arti-curcol-dan-contohnya-dalam-kehidupan-21RuG5OVLI4'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Kamuslengkap', 'https://kamuslengkap.com/kamus/gaul/arti-kata/php', 'media', 1
FROM slang_terms st
WHERE st.slug = 'php'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://kamuslengkap.com/kamus/gaul/arti-kata/php'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Kumparan', 'https://kumparan.com/kabar-harian/150-bahasa-gaul-yang-viral-di-tiktok-2025-dan-artinya-24x4hji6Xgv', 'media', 2
FROM slang_terms st
WHERE st.slug = 'php'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://kumparan.com/kabar-harian/150-bahasa-gaul-yang-viral-di-tiktok-2025-dan-artinya-24x4hji6Xgv'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Kumparan', 'https://kumparan.com/kabar-harian/150-bahasa-gaul-yang-viral-di-tiktok-2025-dan-artinya-24x4hji6Xgv', 'media', 1
FROM slang_terms st
WHERE st.slug = 'otw'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://kumparan.com/kabar-harian/150-bahasa-gaul-yang-viral-di-tiktok-2025-dan-artinya-24x4hji6Xgv'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Kumparan', 'https://kumparan.com/pengertian-dan-istilah/arti-japri-dalam-bahasa-gaul-dan-istilah-lain-dalam-chatting-20QtvgzguOL', 'media', 2
FROM slang_terms st
WHERE st.slug = 'otw'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://kumparan.com/pengertian-dan-istilah/arti-japri-dalam-bahasa-gaul-dan-istilah-lain-dalam-chatting-20QtvgzguOL'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Cambridge Dictionary', 'https://dictionary.cambridge.org/dictionary/english/btw', 'dictionary', 1
FROM slang_terms st
WHERE st.slug = 'btw'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://dictionary.cambridge.org/dictionary/english/btw'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Kompas', 'https://buku.kompas.com/read/1517/arti-kata-cepu-dan-istilah-populer-lain-yang-banyak-digunakan-dalam-bahasa-gaul', 'media', 2
FROM slang_terms st
WHERE st.slug = 'btw'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://buku.kompas.com/read/1517/arti-kata-cepu-dan-istilah-populer-lain-yang-banyak-digunakan-dalam-bahasa-gaul'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Kompas', 'https://buku.kompas.com/read/1517/arti-kata-cepu-dan-istilah-populer-lain-yang-banyak-digunakan-dalam-bahasa-gaul', 'media', 1
FROM slang_terms st
WHERE st.slug = 'fyi'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://buku.kompas.com/read/1517/arti-kata-cepu-dan-istilah-populer-lain-yang-banyak-digunakan-dalam-bahasa-gaul'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Cambridge Dictionary', 'https://dictionary.cambridge.org/dictionary/english/fyi', 'dictionary', 2
FROM slang_terms st
WHERE st.slug = 'fyi'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://dictionary.cambridge.org/dictionary/english/fyi'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Kompas', 'https://buku.kompas.com/read/1517/arti-kata-cepu-dan-istilah-populer-lain-yang-banyak-digunakan-dalam-bahasa-gaul', 'media', 1
FROM slang_terms st
WHERE st.slug = 'asap'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://buku.kompas.com/read/1517/arti-kata-cepu-dan-istilah-populer-lain-yang-banyak-digunakan-dalam-bahasa-gaul'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Cambridge Dictionary', 'https://dictionary.cambridge.org/dictionary/english/asap', 'dictionary', 2
FROM slang_terms st
WHERE st.slug = 'asap'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://dictionary.cambridge.org/dictionary/english/asap'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Kompas', 'https://www.kompas.com/tren/read/2021/11/13/205300965/daftar-istilah-yang-sering-dipakai-di-game-online--afk-noob-gg-ggwp?page=all', 'media', 1
FROM slang_terms st
WHERE st.slug = 'afk'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://www.kompas.com/tren/read/2021/11/13/205300965/daftar-istilah-yang-sering-dipakai-di-game-online--afk-noob-gg-ggwp?page=all'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Detik', 'https://inet.detik.com/games-news/d-6692883/arti-gg-dalam-bahasa-gaul-ml-dan-kata-lainnya-di-game-online', 'media', 2
FROM slang_terms st
WHERE st.slug = 'afk'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://inet.detik.com/games-news/d-6692883/arti-gg-dalam-bahasa-gaul-ml-dan-kata-lainnya-di-game-online'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Kompas', 'https://www.kompas.com/tren/read/2021/11/13/205300965/daftar-istilah-yang-sering-dipakai-di-game-online--afk-noob-gg-ggwp?page=all', 'media', 1
FROM slang_terms st
WHERE st.slug = 'gg'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://www.kompas.com/tren/read/2021/11/13/205300965/daftar-istilah-yang-sering-dipakai-di-game-online--afk-noob-gg-ggwp?page=all'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Detik', 'https://inet.detik.com/games-news/d-6692883/arti-gg-dalam-bahasa-gaul-ml-dan-kata-lainnya-di-game-online', 'media', 2
FROM slang_terms st
WHERE st.slug = 'gg'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://inet.detik.com/games-news/d-6692883/arti-gg-dalam-bahasa-gaul-ml-dan-kata-lainnya-di-game-online'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Kompas', 'https://www.kompas.com/tren/read/2021/11/13/205300965/daftar-istilah-yang-sering-dipakai-di-game-online--afk-noob-gg-ggwp?page=all', 'media', 1
FROM slang_terms st
WHERE st.slug = 'noob'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://www.kompas.com/tren/read/2021/11/13/205300965/daftar-istilah-yang-sering-dipakai-di-game-online--afk-noob-gg-ggwp?page=all'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Detik', 'https://inet.detik.com/games-news/d-6692883/arti-gg-dalam-bahasa-gaul-ml-dan-kata-lainnya-di-game-online', 'media', 2
FROM slang_terms st
WHERE st.slug = 'noob'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://inet.detik.com/games-news/d-6692883/arti-gg-dalam-bahasa-gaul-ml-dan-kata-lainnya-di-game-online'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Kompas', 'https://www.kompas.com/tren/read/2021/11/13/205300965/daftar-istilah-yang-sering-dipakai-di-game-online--afk-noob-gg-ggwp?page=all', 'media', 1
FROM slang_terms st
WHERE st.slug = 'pro'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://www.kompas.com/tren/read/2021/11/13/205300965/daftar-istilah-yang-sering-dipakai-di-game-online--afk-noob-gg-ggwp?page=all'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Detik', 'https://inet.detik.com/games-news/d-6692883/arti-gg-dalam-bahasa-gaul-ml-dan-kata-lainnya-di-game-online', 'media', 2
FROM slang_terms st
WHERE st.slug = 'pro'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://inet.detik.com/games-news/d-6692883/arti-gg-dalam-bahasa-gaul-ml-dan-kata-lainnya-di-game-online'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Cademedia', 'https://www.cademedia.com/istilah-game-mobile-legends', 'media', 1
FROM slang_terms st
WHERE st.slug = 'op'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://www.cademedia.com/istilah-game-mobile-legends'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Gametree', 'https://gametree.me/gaming-terms/op/', 'media', 2
FROM slang_terms st
WHERE st.slug = 'op'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://gametree.me/gaming-terms/op/'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Hitekno', 'https://www.hitekno.com/games/2022/09/26/164500/', 'media', 1
FROM slang_terms st
WHERE st.slug = 'buff'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://www.hitekno.com/games/2022/09/26/164500/'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Cademedia', 'https://www.cademedia.com/istilah-game-mobile-legends', 'media', 2
FROM slang_terms st
WHERE st.slug = 'buff'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://www.cademedia.com/istilah-game-mobile-legends'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Hitekno', 'https://www.hitekno.com/games/2022/09/26/164500/', 'media', 1
FROM slang_terms st
WHERE st.slug = 'nerf'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://www.hitekno.com/games/2022/09/26/164500/'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Cademedia', 'https://www.cademedia.com/istilah-game-mobile-legends', 'media', 2
FROM slang_terms st
WHERE st.slug = 'nerf'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://www.cademedia.com/istilah-game-mobile-legends'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Kompas', 'https://www.kompas.com/tren/read/2021/11/13/205300965/daftar-istilah-yang-sering-dipakai-di-game-online--afk-noob-gg-ggwp?page=all', 'media', 1
FROM slang_terms st
WHERE st.slug = 'mabar'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://www.kompas.com/tren/read/2021/11/13/205300965/daftar-istilah-yang-sering-dipakai-di-game-online--afk-noob-gg-ggwp?page=all'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Kumparan', 'https://kumparan.com/kabar-harian/150-bahasa-gaul-yang-viral-di-tiktok-2025-dan-artinya-24x4hji6Xgv', 'media', 2
FROM slang_terms st
WHERE st.slug = 'mabar'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://kumparan.com/kabar-harian/150-bahasa-gaul-yang-viral-di-tiktok-2025-dan-artinya-24x4hji6Xgv'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Cademedia', 'https://www.cademedia.com/istilah-game-mobile-legends', 'media', 1
FROM slang_terms st
WHERE st.slug = 'push-rank'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://www.cademedia.com/istilah-game-mobile-legends'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Kompas', 'https://www.kompas.com/tren/read/2021/11/13/205300965/daftar-istilah-yang-sering-dipakai-di-game-online--afk-noob-gg-ggwp?page=all', 'media', 2
FROM slang_terms st
WHERE st.slug = 'push-rank'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://www.kompas.com/tren/read/2021/11/13/205300965/daftar-istilah-yang-sering-dipakai-di-game-online--afk-noob-gg-ggwp?page=all'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Kompas', 'https://tekno.kompas.com/read/2023/08/26/10310057/arti-kata-toxic-bahasa-gaul-yang-sering-dipakai-di-medsos', 'media', 1
FROM slang_terms st
WHERE st.slug = 'toxic'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://tekno.kompas.com/read/2023/08/26/10310057/arti-kata-toxic-bahasa-gaul-yang-sering-dipakai-di-medsos'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Kompas', 'https://tekno.kompas.com/read/2024/01/22/12150067/arti-kata-savage-bahasa-gaul-yang-sering-dipakai-di-medsos', 'media', 1
FROM slang_terms st
WHERE st.slug = 'savage'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://tekno.kompas.com/read/2024/01/22/12150067/arti-kata-savage-bahasa-gaul-yang-sering-dipakai-di-medsos'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Merriam-Webster', 'https://www.merriam-webster.com/dictionary/slay', 'dictionary', 2
FROM slang_terms st
WHERE st.slug = 'savage'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://www.merriam-webster.com/dictionary/slay'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Cambridge Dictionary', 'https://dictionary.cambridge.org/dictionary/english/roast', 'dictionary', 1
FROM slang_terms st
WHERE st.slug = 'roasting'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://dictionary.cambridge.org/dictionary/english/roast'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Merriam-Webster', 'https://www.merriam-webster.com/dictionary/roast', 'dictionary', 2
FROM slang_terms st
WHERE st.slug = 'roasting'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://www.merriam-webster.com/dictionary/roast'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Kompas', 'https://lifestyle.kompas.com/read/2022/10/25/081715820/arti-kata-bestie-yang-viral-di-media-sosial', 'media', 1
FROM slang_terms st
WHERE st.slug = 'bestie'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://lifestyle.kompas.com/read/2022/10/25/081715820/arti-kata-bestie-yang-viral-di-media-sosial'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Cambridge Dictionary', 'https://dictionary.cambridge.org/dictionary/english/bestie', 'dictionary', 2
FROM slang_terms st
WHERE st.slug = 'bestie'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://dictionary.cambridge.org/dictionary/english/bestie'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Kompas', 'https://tekno.kompas.com/read/2025/02/12/18050017/arti-clingy-bahasa-gaul-yang-sering-digunakan-di-media-sosial', 'media', 1
FROM slang_terms st
WHERE st.slug = 'clingy'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://tekno.kompas.com/read/2025/02/12/18050017/arti-clingy-bahasa-gaul-yang-sering-digunakan-di-media-sosial'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Kompas', 'https://tekno.kompas.com/read/2024/04/19/17300017/arti-pick-me-bahasa-gaul-yang-sering-dipakai-di-media-sosial', 'media', 1
FROM slang_terms st
WHERE st.slug = 'pick-me'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://tekno.kompas.com/read/2024/04/19/17300017/arti-pick-me-bahasa-gaul-yang-sering-dipakai-di-media-sosial'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Detik', 'https://www.detik.com/edu/detikpedia/d-7700170/apa-itu-pick-me-dalam-bahasa-gaul-ini-arti-dan-ciri-cirinya-menurut-psikolog', 'media', 2
FROM slang_terms st
WHERE st.slug = 'pick-me'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://www.detik.com/edu/detikpedia/d-7700170/apa-itu-pick-me-dalam-bahasa-gaul-ini-arti-dan-ciri-cirinya-menurut-psikolog'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Kompas', 'https://tekno.kompas.com/read/2024/11/12/18040017/arti-kata-simp-bahasa-gaul-yang-sering-digunakan-di-media-sosial', 'media', 1
FROM slang_terms st
WHERE st.slug = 'simp'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://tekno.kompas.com/read/2024/11/12/18040017/arti-kata-simp-bahasa-gaul-yang-sering-digunakan-di-media-sosial'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Kompas', 'https://tekno.kompas.com/read/2024/10/17/13350057/arti-kata-stan-bahasa-slang-yang-sering-muncul-di-media-sosial', 'media', 1
FROM slang_terms st
WHERE st.slug = 'stan'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://tekno.kompas.com/read/2024/10/17/13350057/arti-kata-stan-bahasa-slang-yang-sering-muncul-di-media-sosial'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Kompas', 'https://tekno.kompas.com/read/2024/04/28/14150047/arti-pov-bahasa-gaul-yang-sering-dipakai-di-media-sosial', 'media', 1
FROM slang_terms st
WHERE st.slug = 'pov'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://tekno.kompas.com/read/2024/04/28/14150047/arti-pov-bahasa-gaul-yang-sering-dipakai-di-media-sosial'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Kompas', 'https://tekno.kompas.com/read/2024/04/22/16150097/arti-kata-core-bahasa-gaul-yang-lagi-viral-di-media-sosial', 'media', 1
FROM slang_terms st
WHERE st.slug = 'core'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://tekno.kompas.com/read/2024/04/22/16150097/arti-kata-core-bahasa-gaul-yang-lagi-viral-di-media-sosial'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Kompas', 'https://tekno.kompas.com/read/2024/07/17/16350087/arti-kata-skibidi-bahasa-gaul-yang-lagi-tren-di-media-sosial', 'media', 1
FROM slang_terms st
WHERE st.slug = 'skibidi'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://tekno.kompas.com/read/2024/07/17/16350087/arti-kata-skibidi-bahasa-gaul-yang-lagi-tren-di-media-sosial'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Kompas', 'https://tekno.kompas.com/read/2024/07/31/16350047/arti-kata-sigma-di-media-sosial-bahasa-gaul-yang-identik-dengan-kepribadian', 'media', 1
FROM slang_terms st
WHERE st.slug = 'sigma'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://tekno.kompas.com/read/2024/07/31/16350047/arti-kata-sigma-di-media-sosial-bahasa-gaul-yang-identik-dengan-kepribadian'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Kompas', 'https://tekno.kompas.com/read/2024/07/21/17150057/arti-kata-mewing-yang-sering-muncul-di-media-sosial', 'media', 1
FROM slang_terms st
WHERE st.slug = 'mewing'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://tekno.kompas.com/read/2024/07/21/17150057/arti-kata-mewing-yang-sering-muncul-di-media-sosial'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Merriam-Webster', 'https://www.merriam-webster.com/slang/mewing', 'dictionary', 2
FROM slang_terms st
WHERE st.slug = 'mewing'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://www.merriam-webster.com/slang/mewing'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Kompas', 'https://tekno.kompas.com/read/2024/08/18/09090047/arti-kata-gyatt-bahasa-gaul-gen-alpha-yang-sering-muncul-di-media-sosial', 'media', 1
FROM slang_terms st
WHERE st.slug = 'gyatt'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://tekno.kompas.com/read/2024/08/18/09090047/arti-kata-gyatt-bahasa-gaul-gen-alpha-yang-sering-muncul-di-media-sosial'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Kompas', 'https://tekno.kompas.com/read/2024/08/10/14350037/arti-kata-cap-atau-no-cap-yang-ramai-digunakan-di-media-sosial', 'media', 1
FROM slang_terms st
WHERE st.slug = 'no-cap'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://tekno.kompas.com/read/2024/08/10/14350037/arti-kata-cap-atau-no-cap-yang-ramai-digunakan-di-media-sosial'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Cambridge Dictionary', 'https://dictionary.cambridge.org/dictionary/english/low-key', 'dictionary', 1
FROM slang_terms st
WHERE st.slug = 'lowkey'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://dictionary.cambridge.org/dictionary/english/low-key'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Merriam-Webster', 'https://www.merriam-webster.com/slang/high-key', 'dictionary', 1
FROM slang_terms st
WHERE st.slug = 'highkey'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://www.merriam-webster.com/slang/high-key'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Merriam-Webster', 'https://www.merriam-webster.com/dictionary/slay', 'dictionary', 1
FROM slang_terms st
WHERE st.slug = 'slay'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://www.merriam-webster.com/dictionary/slay'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Kompas', 'https://tekno.kompas.com/read/2024/10/29/17350057/arti-kata-vibes-bahasa-slang-yang-sering-muncul-di-media-sosial', 'media', 1
FROM slang_terms st
WHERE st.slug = 'vibes'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://tekno.kompas.com/read/2024/10/29/17350057/arti-kata-vibes-bahasa-slang-yang-sering-muncul-di-media-sosial'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Kompas', 'https://www.kompas.com/tren/read/2022/09/15/080400065/apa-itu-healing-ini-artinya-dan-cara-melakukan-self-healing', 'media', 1
FROM slang_terms st
WHERE st.slug = 'healing'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://www.kompas.com/tren/read/2022/09/15/080400065/apa-itu-healing-ini-artinya-dan-cara-melakukan-self-healing'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Detik', 'https://www.detik.com/edu/detikpedia/d-6488464/ini-arti-kata-healing-bahasa-gaul-yang-populer-di-media-sosial', 'media', 2
FROM slang_terms st
WHERE st.slug = 'healing'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://www.detik.com/edu/detikpedia/d-6488464/ini-arti-kata-healing-bahasa-gaul-yang-populer-di-media-sosial'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Kompas', 'https://buku.kompas.com/read/1250/apa-itu-glow-up-berikut-daftar-yang-perlu-kamu-lakukan-untuk-mendapatkannya', 'media', 1
FROM slang_terms st
WHERE st.slug = 'glow-up'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://buku.kompas.com/read/1250/apa-itu-glow-up-berikut-daftar-yang-perlu-kamu-lakukan-untuk-mendapatkannya'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Later', 'https://later.com/social-media-glossary/glow-up/', 'media', 2
FROM slang_terms st
WHERE st.slug = 'glow-up'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://later.com/social-media-glossary/glow-up/'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Kompas', 'https://www.kompas.tv/article/337162/selasa-bahasa-yuk-cari-tahu-padanan-kata-overthinking-dan-artinya', 'media', 1
FROM slang_terms st
WHERE st.slug = 'overthinking'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://www.kompas.tv/article/337162/selasa-bahasa-yuk-cari-tahu-padanan-kata-overthinking-dan-artinya'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Kompas', 'https://edukasi.kompas.com/read/2021/06/21/115725971/apa-itu-overthinking-simak-penjelasan-peneliti-ugm', 'media', 2
FROM slang_terms st
WHERE st.slug = 'overthinking'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://edukasi.kompas.com/read/2021/06/21/115725971/apa-itu-overthinking-simak-penjelasan-peneliti-ugm'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Kompas', 'https://www.kompas.com/tren/read/2022/09/16/133000365/apa-itu-insecure-berikut-tanda-tanda-dan-cara-mengatasinya?page=all', 'media', 1
FROM slang_terms st
WHERE st.slug = 'insecure'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://www.kompas.com/tren/read/2022/09/16/133000365/apa-itu-insecure-berikut-tanda-tanda-dan-cara-mengatasinya?page=all'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Halodoc', 'https://www.halodoc.com/kesehatan/insecure', 'media', 2
FROM slang_terms st
WHERE st.slug = 'insecure'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://www.halodoc.com/kesehatan/insecure'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Kamuslengkap', 'https://kamuslengkap.com/kamus/gaul/arti-kata/salfok', 'media', 1
FROM slang_terms st
WHERE st.slug = 'salfok'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://kamuslengkap.com/kamus/gaul/arti-kata/salfok'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Bacaterus', 'https://bacaterus.com/salfok/', 'media', 2
FROM slang_terms st
WHERE st.slug = 'salfok'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://bacaterus.com/salfok/'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Kumparan', 'https://kumparan.com/pengertian-dan-istilah/arti-japri-dalam-bahasa-gaul-dan-istilah-lain-dalam-chatting-20QtvgzguOL', 'media', 1
FROM slang_terms st
WHERE st.slug = 'japri'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://kumparan.com/pengertian-dan-istilah/arti-japri-dalam-bahasa-gaul-dan-istilah-lain-dalam-chatting-20QtvgzguOL'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Kamuslengkap', 'https://kamuslengkap.com/kamus/gaul/arti-kata/japri', 'media', 2
FROM slang_terms st
WHERE st.slug = 'japri'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://kamuslengkap.com/kamus/gaul/arti-kata/japri'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Wiktionary', 'https://en.wiktionary.org/wiki/woles', 'dictionary', 1
FROM slang_terms st
WHERE st.slug = 'woles'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://en.wiktionary.org/wiki/woles'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Kamuslengkap', 'https://kamuslengkap.com/kamus/gaul/arti-kata/woles', 'media', 2
FROM slang_terms st
WHERE st.slug = 'woles'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://kamuslengkap.com/kamus/gaul/arti-kata/woles'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Kumparan', 'https://kumparan.com/pengertian-dan-istilah/arti-sokap-dalam-bahasa-gaul-dan-istilah-lainnya-20pPKGqlyjO', 'media', 3
FROM slang_terms st
WHERE st.slug = 'woles'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://kumparan.com/pengertian-dan-istilah/arti-sokap-dalam-bahasa-gaul-dan-istilah-lainnya-20pPKGqlyjO'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Kumparan', 'https://kumparan.com/pengertian-dan-istilah/apa-arti-ngabers-dalam-bahasa-gaul-ini-jawabannya-20QAYYWeogR', 'media', 1
FROM slang_terms st
WHERE st.slug = 'ngab'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://kumparan.com/pengertian-dan-istilah/apa-arti-ngabers-dalam-bahasa-gaul-ini-jawabannya-20QAYYWeogR'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Wiktionary', 'https://id.wiktionary.org/wiki/Lampiran:Bahasa_slang_dalam_bahasa_Indonesia', 'dictionary', 2
FROM slang_terms st
WHERE st.slug = 'ngab'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://id.wiktionary.org/wiki/Lampiran:Bahasa_slang_dalam_bahasa_Indonesia'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Kompas', 'https://lifestyle.kompas.com/read/2023/08/22/120000620/menilik-arti-kata-katro-yang-dipopulerkan-tukul-arwana', 'media', 1
FROM slang_terms st
WHERE st.slug = 'katro'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://lifestyle.kompas.com/read/2023/08/22/120000620/menilik-arti-kata-katro-yang-dipopulerkan-tukul-arwana'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Kompas', 'https://buku.kompas.com/read/1914/apa-arti-kata-suhu-dalam-bahasa-gaul-di-media-sosial', 'media', 1
FROM slang_terms st
WHERE st.slug = 'suhu'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://buku.kompas.com/read/1914/apa-arti-kata-suhu-dalam-bahasa-gaul-di-media-sosial'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Kompas', 'https://buku.kompas.com/read/1517/arti-kata-cepu-dan-istilah-populer-lain-yang-banyak-digunakan-dalam-bahasa-gaul', 'media', 1
FROM slang_terms st
WHERE st.slug = 'cepu'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://buku.kompas.com/read/1517/arti-kata-cepu-dan-istilah-populer-lain-yang-banyak-digunakan-dalam-bahasa-gaul'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Kompas', 'https://tekno.kompas.com/read/2022/11/24/12150037/arti-kata-ytta-yang-tengah-ramai-di-media-sosial-belakangan', 'media', 1
FROM slang_terms st
WHERE st.slug = 'ytta'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://tekno.kompas.com/read/2022/11/24/12150037/arti-kata-ytta-yang-tengah-ramai-di-media-sosial-belakangan'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Kompas', 'https://entertainment.kompas.com/read/2022/09/02/150152266/arti-ytta-bahasa-gaul-di-tiktok', 'media', 2
FROM slang_terms st
WHERE st.slug = 'ytta'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://entertainment.kompas.com/read/2022/09/02/150152266/arti-ytta-bahasa-gaul-di-tiktok'
  );

INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order)
SELECT st.id, 'Kompas', 'https://entertainment.kompas.com/read/2023/01/09/174310266/arti-kiw-kiw-bahasa-gaul-yang-viral-di-tiktok', 'media', 1
FROM slang_terms st
WHERE st.slug = 'kiw-kiw'
  AND NOT EXISTS (
      SELECT 1 FROM slang_sources ss
      WHERE ss.slang_id = st.id AND ss.source_url = 'https://entertainment.kompas.com/read/2023/01/09/174310266/arti-kiw-kiw-bahasa-gaul-yang-viral-di-tiktok'
  );



