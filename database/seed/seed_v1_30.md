# Slangnesia — Seed Data MVP

Dokumen ini berisi seed awal Slangnesia sebanyak **30 entri** yang disusun untuk MVP. Seed ini bukan daftar asal-asalan: setiap entri diberi definisi operasional, padanan bahasa baku, contoh penggunaan, level formalitas, sensitivitas, confidence level, serta sumber rujukan atau catatan konsensus penggunaan.

Tanggal penyusunan: 2026-05-08

## 1. Prinsip Kurasi

Seed awal mengikuti prinsip berikut:

1. **Makna utama harus dapat dipakai oleh pengguna umum.** Definisi tidak boleh hanya berupa inside joke.
2. **Jika tersedia, prioritaskan sumber leksikografis atau media arus utama.** Contoh: KBBI/rujukan KBBI, Cambridge, Merriam-Webster, Detik, Kompas, CNN Indonesia, CNBC Indonesia, Tirto, Kumparan, Media Indonesia, dan arsip meme seperti Know Your Meme.
3. **Jika asal-usul tidak pasti, jangan dibuat seolah pasti.** Gunakan confidence `disputed` atau `emerging`.
4. **Slang sensitif tetap boleh didokumentasikan, tetapi tidak boleh dipromosikan.** Gunakan `sensitivity_level` yang sesuai dan contoh kalimat yang aman.
5. **Padanan baku harus menjelaskan makna, bukan sekadar menerjemahkan kata.**

## 2. Confidence Level

| Level | Arti | Kapan dipakai |
|---|---|---|
| `verified` | Makna cukup mapan dan didukung sumber kuat | Istilah masuk rujukan kamus/media kuat atau sangat stabil |
| `community_accepted` | Makna stabil di komunitas/media, tetapi tidak selalu punya sumber kamus formal | Slang umum, asal-usul cukup jelas, penggunaan luas |
| `emerging` | Istilah sedang naik/baru populer | Makna relatif jelas tetapi masih bergerak |
| `disputed` | Asal-usul atau batas makna diperdebatkan | Ada beberapa versi asal-usul atau pemakaian rawan stereotip |

## 3. Sensitivity Level

| Level | Arti |
|---|---|
| `aman` | Umumnya aman untuk percakapan santai |
| `kasar` | Bisa terdengar kasar/tidak sopan tergantung konteks |
| `vulgar` | Mengandung unsur vulgar |
| `ofensif` | Berpotensi menghina/merendahkan |
| `sensitif` | Perlu konteks karena dapat menyinggung, melabeli, atau meremehkan |

## 4. Daftar Ringkas 30 Seed

| No | Term | Kategori | Confidence | Sensitivity | Definisi singkat |
|---:|---|---|---|---|---|
| 1 | Mager | Singkatan | `verified` | `aman` | Malas gerak atau enggan melakukan aktivitas. |
| 2 | Salting | Singkatan | `verified` | `aman` | Salah tingkah karena malu, gugup, atau tersipu. |
| 3 | Ngegas | Slang Sehari-hari | `community_accepted` | `kasar` | Berbicara atau bereaksi dengan nada tinggi, tajam, atau terlalu bersemangat. |
| 4 | Baper | Singkatan | `verified` | `aman` | Terbawa perasaan secara emosional. |
| 5 | Gabut | Slang Sehari-hari | `community_accepted` | `aman` | Tidak ada kegiatan, bosan, atau bingung harus melakukan apa. |
| 6 | Julid | Slang Sehari-hari | `verified` | `kasar` | Suka mengomentari orang lain secara negatif, sinis, atau iri. |
| 7 | Pansos | Singkatan | `verified` | `sensitif` | Mencari perhatian atau popularitas sosial. |
| 8 | Gacor | Slang Sehari-hari | `community_accepted` | `aman` | Sangat bagus, lancar, berhasil, atau performanya sedang tinggi. |
| 9 | Nolep | Serapan Bahasa Asing | `community_accepted` | `sensitif` | Orang yang dianggap kurang memiliki kehidupan sosial atau jarang beraktivitas di luar. |
| 10 | Skena | Slang Sehari-hari | `disputed` | `sensitif` | Komunitas atau gaya yang terkait subkultur musik, fashion, dan tongkrongan tertentu. |
| 11 | Jamet | Kata Sensitif | `disputed` | `ofensif` | Label peyoratif untuk gaya atau penampilan tertentu yang dianggap norak oleh penuturnya. |
| 12 | Santuy | Slang Sehari-hari | `verified` | `aman` | Santai; tidak perlu tegang atau terburu-buru. |
| 13 | Nongki | Slang Sehari-hari | `community_accepted` | `aman` | Nongkrong atau berkumpul santai. |
| 14 | Gamon | Singkatan | `community_accepted` | `aman` | Gagal move on; belum bisa melupakan masa lalu atau mantan. |
| 15 | Anjay | Kata Sensitif | `disputed` | `kasar` | Interjeksi untuk terkejut, kagum, kesal, atau memberi penekanan; bernuansa kasar. |
| 16 | Anjir | Kata Sensitif | `community_accepted` | `kasar` | Interjeksi informal untuk terkejut, heran, kagum, kesal, atau memberi penekanan. |
| 17 | Cringe | Serapan Bahasa Asing | `verified` | `aman` | Rasa malu, geli, atau tidak nyaman karena melihat sesuatu yang canggung atau memalukan. |
| 18 | Delulu | Serapan Bahasa Asing | `community_accepted` | `sensitif` | Terlalu berkhayal atau meyakini sesuatu yang tidak realistis. |
| 19 | Rizz | Serapan Bahasa Asing | `verified` | `aman` | Daya tarik atau kemampuan memikat orang lain. |
| 20 | FOMO | Serapan Bahasa Asing | `verified` | `aman` | Rasa takut tertinggal tren, informasi, atau pengalaman yang sedang terjadi. |
| 21 | Flexing | Serapan Bahasa Asing | `verified` | `sensitif` | Memamerkan pencapaian, barang, atau status secara mencolok. |
| 22 | Ghosting | Serapan Bahasa Asing | `verified` | `aman` | Menghilang atau memutus komunikasi secara tiba-tiba tanpa penjelasan. |
| 23 | Spill | Serapan Bahasa Asing | `verified` | `aman` | Membocorkan, menceritakan, atau membagikan informasi. |
| 24 | Red Flag | Serapan Bahasa Asing | `verified` | `aman` | Tanda bahaya atau sinyal peringatan dalam perilaku, situasi, atau hubungan. |
| 25 | Touch Grass | Serapan Bahasa Asing | `verified` | `sensitif` | Sindiran agar seseorang berhenti terlalu online dan kembali menyentuh realitas. |
| 26 | Doomscrolling | Serapan Bahasa Asing | `verified` | `aman` | Kebiasaan terus menggulir konten negatif meski membuat cemas atau lelah. |
| 27 | Aura Farming | Meme Phrase | `emerging` | `aman` | Bertingkah atau tampil dengan gaya yang dianggap keren untuk membangun aura/karisma. |
| 28 | Let Him Cook | Meme Phrase | `verified` | `aman` | Biarkan seseorang melanjutkan idenya karena mungkin hasilnya bagus. |
| 29 | No Counter | Slang Game | `community_accepted` | `aman` | Tidak ada tandingan atau sulit dikalahkan. |
| 30 | Menyala Abangku | Meme Phrase | `community_accepted` | `aman` | Ungkapan pujian atau dukungan antusias kepada seseorang yang tampil hebat. |

## 5. Detail Seed per Entri

### 1. Mager

- **slug:** `mager`
- **category:** Singkatan (`category_id`: 8)
- **tags:** singkatan, chat, gen-z
- **short_definition:** Malas gerak atau enggan melakukan aktivitas.
- **long_definition:** Mager adalah singkatan dari "malas gerak". Istilah ini digunakan untuk menggambarkan keadaan ketika seseorang enggan bergerak, keluar, atau melakukan aktivitas tertentu.
- **standard_equivalent:** Enggan beraktivitas; malas bergerak; tidak bersemangat melakukan kegiatan.
- **example_slang:** Aku mager keluar rumah hari ini.
- **example_formal:** Saya sedang enggan keluar rumah hari ini.
- **origin:** Singkatan dari "malas gerak". Sudah sangat umum dalam percakapan informal dan sering dicatat dalam pembahasan kosakata gaul Indonesia.
- **formality_level:** `informal`
- **sensitivity_level:** `aman`
- **confidence_level:** `verified`
- **status:** `published`
- **source_quality:** KBBI/media mainstream/usage consensus
- **sources:**
  - https://www.detik.com/edu/detikpedia/d-6409945/19-kosakata-gaul-masuk-kbbi-dari-kepo-hingga-julid
  - https://www.detik.com/bali/berita/d-6496207/nolep-adalah-bahasa-gaul-no-life-begini-ciri-cirinya

### 2. Salting

- **slug:** `salting`
- **category:** Singkatan (`category_id`: 8)
- **tags:** singkatan, gen-z, percintaan
- **short_definition:** Salah tingkah karena malu, gugup, atau tersipu.
- **long_definition:** Salting adalah singkatan dari "salah tingkah". Istilah ini dipakai ketika seseorang menjadi canggung, grogi, malu, atau bertingkah tidak seperti biasa dalam situasi tertentu.
- **standard_equivalent:** Salah tingkah; gugup; canggung; tersipu.
- **example_slang:** Dia salting pas dipuji di depan teman-temannya.
- **example_formal:** Dia menjadi salah tingkah ketika dipuji di depan teman-temannya.
- **origin:** Singkatan dari "salah tingkah"; banyak digunakan oleh generasi muda dalam percakapan sehari-hari dan media sosial.
- **formality_level:** `informal`
- **sensitivity_level:** `aman`
- **confidence_level:** `verified`
- **status:** `published`
- **source_quality:** KBBI/media usage consensus
- **sources:**
  - https://kumparan.com/pengertian-dan-istilah/arti-salting-dan-istilah-bahasa-gaul-lainnya-20YpesCY7vO
  - https://kumparan.com/berita-hari-ini/arti-salting-dan-contoh-penggunaannya-beserta-istilah-gaul-lainnya-1yH9wQIfQGM

### 3. Ngegas

- **slug:** `ngegas`
- **category:** Slang Sehari-hari (`category_id`: 2)
- **tags:** chat, emosi, internet-slang
- **short_definition:** Berbicara atau bereaksi dengan nada tinggi, tajam, atau terlalu bersemangat.
- **long_definition:** Ngegas digunakan untuk menggambarkan seseorang yang berbicara dengan nada tinggi, terasa tajam, emosional, atau terlalu cepat bereaksi. Dalam konteks lain, kata ini juga bisa berarti sangat bersemangat untuk segera melakukan sesuatu.
- **standard_equivalent:** Berbicara dengan nada tinggi; bereaksi berlebihan; terlalu bersemangat.
- **example_slang:** Baru ditanya sedikit kok langsung ngegas?
- **example_formal:** Mengapa kamu langsung bereaksi dengan nada tinggi ketika baru ditanya sedikit?
- **origin:** Berasal dari kata "gas" dengan prefiks informal "nge-". Maknanya berkembang dari metafora menekan gas/meningkatkan intensitas menjadi nada bicara yang meningkat.
- **formality_level:** `informal`
- **sensitivity_level:** `kasar`
- **confidence_level:** `community_accepted`
- **status:** `published`
- **source_quality:** media + linguistic commentary + usage consensus
- **sources:**
  - https://kumparan.com/pengertian-dan-istilah/arti-butkon-dan-istilah-bahasa-gaul-lainnya-di-whatsapp-21GIqFcfdNv
  - https://staff.unand.ac.id/ikerevita/2019/07/14/bahasa-ngegas/
  - https://kumparan.com/pengertian-dan-istilah/arti-sabi-dalam-bahasa-gaul-dan-contoh-penggunaannya-209XSQCHci2/

### 4. Baper

- **slug:** `baper`
- **category:** Singkatan (`category_id`: 8)
- **tags:** singkatan, emosi, chat
- **short_definition:** Terbawa perasaan secara emosional.
- **long_definition:** Baper adalah singkatan dari "bawa perasaan". Istilah ini dipakai ketika seseorang menanggapi sesuatu secara emosional, tersinggung, tersentuh, atau menganggap sesuatu terlalu personal.
- **standard_equivalent:** Terbawa perasaan; menanggapi secara emosional; terlalu sensitif terhadap situasi.
- **example_slang:** Jangan baper, aku cuma bercanda.
- **example_formal:** Jangan terlalu terbawa perasaan; saya hanya bercanda.
- **origin:** Singkatan dari "bawa perasaan". Sudah mapan dalam percakapan informal Indonesia dan dicatat dalam rujukan kosakata gaul/KBBI sekunder.
- **formality_level:** `informal`
- **sensitivity_level:** `aman`
- **confidence_level:** `verified`
- **status:** `published`
- **source_quality:** KBBI secondary reference + usage consensus
- **sources:**
  - https://kamuskita.id/kbbi/baper
  - https://www.detik.com/bali/berita/d-6496207/nolep-adalah-bahasa-gaul-no-life-begini-ciri-cirinya

### 5. Gabut

- **slug:** `gabut`
- **category:** Slang Sehari-hari (`category_id`: 2)
- **tags:** chat, gen-z, semantic-shift
- **short_definition:** Tidak ada kegiatan, bosan, atau bingung harus melakukan apa.
- **long_definition:** Gabut awalnya sering dijelaskan sebagai akronim "gaji buta", lalu dalam penggunaan gaul meluas menjadi keadaan tidak melakukan apa-apa, bosan, atau merasa kosong karena tidak ada aktivitas.
- **standard_equivalent:** Tidak memiliki kegiatan; merasa bosan; sedang tidak produktif.
- **example_slang:** Aku gabut banget dari tadi di rumah.
- **example_formal:** Saya merasa bosan karena tidak memiliki kegiatan sejak tadi di rumah.
- **origin:** Sering dijelaskan sebagai akronim dari "gaji buta". Maknanya mengalami perluasan dari konteks kerja menjadi istilah umum untuk kebosanan atau tidak ada aktivitas.
- **formality_level:** `informal`
- **sensitivity_level:** `aman`
- **confidence_level:** `community_accepted`
- **status:** `published`
- **source_quality:** media explanation + usage consensus
- **sources:**
  - https://www.detik.com/edu/detikpedia/d-7748678/sering-dipakai-jadi-bahasa-gaul-ini-asal-usul-dan-kepanjangan-gabut
  - https://kumparan.com/pengertian-dan-istilah/apa-arti-gabut-ini-makna-dan-contoh-penggunaannya-20CgI5ittMd

### 6. Julid

- **slug:** `julid`
- **category:** Slang Sehari-hari (`category_id`: 2)
- **tags:** sunda, komentar, toxic
- **short_definition:** Suka mengomentari orang lain secara negatif, sinis, atau iri.
- **long_definition:** Julid digunakan untuk menggambarkan sikap suka berkomentar sinis, nyinyir, iri, atau terlalu mencampuri urusan orang lain dengan nada negatif.
- **standard_equivalent:** Sinis; nyinyir; iri; suka berkomentar negatif terhadap orang lain.
- **example_slang:** Netizen julid banget lihat orang lain bahagia.
- **example_formal:** Sebagian warganet memberi komentar sinis ketika melihat orang lain bahagia.
- **origin:** Sering dikaitkan dengan bahasa Sunda "binjulid" yang bermakna iri atau dengki. Istilah ini kemudian meluas dalam bahasa gaul internet Indonesia.
- **formality_level:** `informal`
- **sensitivity_level:** `kasar`
- **confidence_level:** `verified`
- **status:** `published`
- **source_quality:** KBBI/media + regional origin reporting
- **sources:**
  - https://www.detik.com/edu/detikpedia/d-6409945/19-kosakata-gaul-masuk-kbbi-dari-kepo-hingga-julid
  - https://www.detik.com/edu/detikpedia/d-7965780/kata-bahasa-gaul-ini-ternyata-berasal-dari-bahasa-daerah
  - https://www.cnnindonesia.com/gaya-hidup/20230505111826-277-945637/kenapa-netizen-indonesia-julid-ini-kata-sosiolog

### 7. Pansos

- **slug:** `pansos`
- **category:** Singkatan (`category_id`: 8)
- **tags:** singkatan, media-sosial, reputasi
- **short_definition:** Mencari perhatian atau popularitas sosial.
- **long_definition:** Pansos adalah singkatan dari "panjat sosial". Istilah ini digunakan untuk menyebut tindakan mencari perhatian, pengakuan, atau popularitas dengan memanfaatkan orang, isu, atau situasi tertentu.
- **standard_equivalent:** Mencari perhatian publik; mencari popularitas; memanfaatkan situasi untuk menaikkan citra diri.
- **example_slang:** Dia dituduh pansos karena ikut komentar di isu yang sedang viral.
- **example_formal:** Ia dianggap mencari perhatian publik karena ikut berkomentar pada isu yang sedang viral.
- **origin:** Singkatan dari "panjat sosial". Sudah banyak digunakan dalam media sosial dan tercatat dalam rujukan kosakata gaul/KBBI sekunder.
- **formality_level:** `informal`
- **sensitivity_level:** `sensitif`
- **confidence_level:** `verified`
- **status:** `published`
- **source_quality:** KBBI secondary reference + media usage
- **sources:**
  - https://kamuskita.id/kbbi/pansos
  - https://www.detik.com/bali/berita/d-6496207/nolep-adalah-bahasa-gaul-no-life-begini-ciri-cirinya

### 8. Gacor

- **slug:** `gacor`
- **category:** Slang Sehari-hari (`category_id`: 2)
- **tags:** semantic-shift, pujian, internet-slang
- **short_definition:** Sangat bagus, lancar, berhasil, atau performanya sedang tinggi.
- **long_definition:** Gacor awalnya dikenal dalam konteks burung yang rajin berkicau. Dalam bahasa gaul, maknanya meluas untuk memuji sesuatu yang bekerja sangat baik, lancar, produktif, atau sedang berada pada performa tinggi.
- **standard_equivalent:** Berkinerja sangat baik; sangat lancar; berhasil dengan baik.
- **example_slang:** Presentasimu tadi gacor banget.
- **example_formal:** Presentasimu tadi berjalan sangat baik.
- **origin:** Berawal dari istilah untuk burung yang rajin berkicau, lalu meluas ke konteks ojek online, performa kerja, game, dan percakapan umum.
- **formality_level:** `informal`
- **sensitivity_level:** `aman`
- **confidence_level:** `community_accepted`
- **status:** `published`
- **source_quality:** media reporting + semantic shift consensus
- **sources:**
  - https://kumparan.com/berita-hari-ini/memahami-arti-gacor-menurut-kbbi-dan-di-kalangan-ojek-online-1yKgrcaQiPX
  - https://mediaindonesia.com/humaniora/844214/arti-gacor-dari-istilah-burung-ojol-hingga-bahasa-gaul

### 9. Nolep

- **slug:** `nolep`
- **category:** Serapan Bahasa Asing (`category_id`: 9)
- **tags:** english-derived, tiktok, identitas
- **short_definition:** Orang yang dianggap kurang memiliki kehidupan sosial atau jarang beraktivitas di luar.
- **long_definition:** Nolep berasal dari pelafalan Indonesia atas "no life". Istilah ini digunakan untuk menggambarkan seseorang yang dianggap jarang bersosialisasi, lebih banyak diam di rumah, atau tidak punya banyak aktivitas sosial.
- **standard_equivalent:** Kurang bersosialisasi; minim aktivitas sosial; lebih banyak menyendiri.
- **example_slang:** Jangan terus-terusan nolep, sesekali ikut nongkrong.
- **example_formal:** Jangan terus-menerus menyendiri; sesekali ikutlah beraktivitas sosial.
- **origin:** Serapan pelafalan dari bahasa Inggris "no life". Populer dalam percakapan anak muda dan media sosial.
- **formality_level:** `sangat_informal`
- **sensitivity_level:** `sensitif`
- **confidence_level:** `community_accepted`
- **status:** `published`
- **source_quality:** media explanation + usage consensus
- **sources:**
  - https://www.detik.com/bali/berita/d-6496207/nolep-adalah-bahasa-gaul-no-life-begini-ciri-cirinya
  - https://www.cnnindonesia.com/gaya-hidup/20250219181853-277-1200189/apa-itu-nolep-kenali-ciri-cirinya-dan-perbedaan-dengan-introvert

### 10. Skena

- **slug:** `skena`
- **category:** Slang Sehari-hari (`category_id`: 2)
- **tags:** musik, fashion, komunitas, disputed-origin
- **short_definition:** Komunitas atau gaya yang terkait subkultur musik, fashion, dan tongkrongan tertentu.
- **long_definition:** Skena digunakan untuk menyebut lingkungan, komunitas, atau gaya yang berhubungan dengan subkultur tertentu, terutama musik, fashion, dan tongkrongan alternatif. Dalam penggunaan internet, kata ini juga bisa bernada stereotip terhadap gaya tertentu.
- **standard_equivalent:** Komunitas subkultur; lingkungan pergaulan tertentu; gaya komunitas tertentu.
- **example_slang:** Dia sering datang ke acara musik independen, jadi sering disebut anak skena.
- **example_formal:** Ia sering mengikuti acara musik independen dan dikenal dalam komunitas subkultur tersebut.
- **origin:** Asal-usulnya diperdebatkan. Ada yang menghubungkannya dengan kata Inggris "scene", ada pula folk etymology seperti singkatan "sua, cengkerama, kelana". Karena itu, asal-usul perlu diberi catatan tidak final.
- **formality_level:** `informal`
- **sensitivity_level:** `sensitif`
- **confidence_level:** `disputed`
- **status:** `published`
- **source_quality:** media reporting with disputed etymology
- **sources:**
  - https://wolipop.detik.com/entertainment-news/d-7000710/mengenal-apa-arti-skena-istilah-viral-di-media-sosial
  - https://kumparan.com/berita-hari-ini/arti-skena-dalam-bahasa-gaul-yang-berkaitan-dengan-musik-dan-fashion-20bEVnIDVg2
  - https://kumparan.com/seputar-hobi/apa-arti-skena-berikut-dua-penjelasan-yang-berbeda-22nmg1qLwDN

### 11. Jamet

- **slug:** `jamet`
- **category:** Kata Sensitif (`category_id`: 10)
- **tags:** label-sosial, peyoratif, disputed-origin
- **short_definition:** Label peyoratif untuk gaya atau penampilan tertentu yang dianggap norak oleh penuturnya.
- **long_definition:** Jamet sering digunakan sebagai label terhadap orang dengan gaya tertentu yang dianggap norak, berlebihan, atau kampungan oleh penuturnya. Karena cenderung merendahkan, istilah ini perlu diberi konteks dan peringatan penggunaan.
- **standard_equivalent:** Label merendahkan terhadap gaya/penampilan tertentu; sebutan bernada peyoratif.
- **example_slang:** Jangan asal menyebut orang jamet hanya karena gaya pakaiannya berbeda.
- **example_formal:** Jangan merendahkan seseorang hanya karena gaya berpakaian atau penampilannya berbeda.
- **origin:** Asal-usulnya diperdebatkan. Beberapa sumber menyebut "jajal metal", sementara sumber lain menyebut "Jawa metal". Makna sosialnya lebih penting daripada etimologi pastinya.
- **formality_level:** `sangat_informal`
- **sensitivity_level:** `ofensif`
- **confidence_level:** `disputed`
- **status:** `published`
- **source_quality:** media reporting with disputed etymology
- **sources:**
  - https://www.detik.com/bali/berita/d-6500260/jamet-adalah-istilah-gaul-viral-apa-arti-dan-ciri-cirinya
  - https://kumparan.com/berita-hari-ini/arti-jamet-istilah-gaul-yang-banyak-digunakan-millenial-di-media-sosial-1wIXteiF4H5

### 12. Santuy

- **slug:** `santuy`
- **category:** Slang Sehari-hari (`category_id`: 2)
- **tags:** plesetan, chat, gen-z
- **short_definition:** Santai; tidak perlu tegang atau terburu-buru.
- **long_definition:** Santuy adalah bentuk slang dari "santai". Dipakai untuk menenangkan suasana, menyuruh orang tidak panik, atau menggambarkan sikap rileks.
- **standard_equivalent:** Santai; tenang; tidak terburu-buru.
- **example_slang:** Santuy aja, masih ada waktu buat ngerjain tugas.
- **example_formal:** Tenang saja, masih ada waktu untuk mengerjakan tugas.
- **origin:** Pelesetan dari kata "santai" dengan gaya pengucapan gaul. Maknanya sudah stabil dalam percakapan informal.
- **formality_level:** `informal`
- **sensitivity_level:** `aman`
- **confidence_level:** `verified`
- **status:** `published`
- **source_quality:** KBBI secondary reference + usage consensus
- **sources:**
  - https://kamuskita.id/kbbi/santuy
  - https://www.detik.com/edu/detikpedia/d-6409945/19-kosakata-gaul-masuk-kbbi-dari-kepo-hingga-julid

### 13. Nongki

- **slug:** `nongki`
- **category:** Slang Sehari-hari (`category_id`: 2)
- **tags:** nongkrong, chat, pergaulan
- **short_definition:** Nongkrong atau berkumpul santai.
- **long_definition:** Nongki adalah bentuk slang/plesetan dari "nongkrong". Dipakai untuk mengajak atau menyebut aktivitas berkumpul santai dengan teman.
- **standard_equivalent:** Nongkrong; berkumpul santai; duduk-duduk bersama.
- **example_slang:** Sore ini nongki di kafe biasa, yuk.
- **example_formal:** Sore ini mari berkumpul santai di kafe biasa.
- **origin:** Pelesetan dari kata "nongkrong". Bentuk ini populer dalam chat dan media sosial karena terdengar lebih ringan dan santai.
- **formality_level:** `sangat_informal`
- **sensitivity_level:** `aman`
- **confidence_level:** `community_accepted`
- **status:** `published`
- **source_quality:** media explanation + usage consensus
- **sources:**
  - https://kumparan.com/berita-hari-ini/arti-nongki-dan-bahasa-gaul-lainnya-yang-sering-muncul-di-media-sosial-1xsfqlGr6Iu

### 14. Gamon

- **slug:** `gamon`
- **category:** Singkatan (`category_id`: 8)
- **tags:** percintaan, chat, gen-z
- **short_definition:** Gagal move on; belum bisa melupakan masa lalu atau mantan.
- **long_definition:** Gamon adalah singkatan dari "gagal move on". Istilah ini paling sering dipakai dalam konteks percintaan, tetapi juga bisa merujuk pada kesulitan melepaskan masa lalu atau pengalaman tertentu.
- **standard_equivalent:** Belum bisa melupakan; sulit menerima keadaan yang telah berlalu.
- **example_slang:** Dia masih gamon sama mantannya.
- **example_formal:** Dia masih belum bisa melupakan mantan pasangannya.
- **origin:** Gabungan kata Indonesia "gagal" dan frasa Inggris "move on". Populer di media sosial dan percakapan anak muda.
- **formality_level:** `informal`
- **sensitivity_level:** `aman`
- **confidence_level:** `community_accepted`
- **status:** `published`
- **source_quality:** media explanation + usage consensus
- **sources:**
  - https://kumparan.com/berita-terkini/arti-kata-gamon-dalam-bahasa-gaul-1zxgXTThGRa
  - https://kumparan.com/pengertian-dan-istilah/apa-itu-gamon-ini-arti-dan-penjelasannya-24CohbUyWJ4

### 15. Anjay

- **slug:** `anjay`
- **category:** Kata Sensitif (`category_id`: 10)
- **tags:** interjeksi, minced-oath, sensitif
- **short_definition:** Interjeksi untuk terkejut, kagum, kesal, atau memberi penekanan; bernuansa kasar.
- **long_definition:** Anjay adalah interjeksi slang yang sering dipakai untuk mengekspresikan keterkejutan, kekaguman, kekesalan, atau penekanan emosional. Karena berasal dari variasi/plesetan kata kasar, penggunaannya perlu hati-hati.
- **standard_equivalent:** Astaga; wah; luar biasa; ungkapan keterkejutan atau penekanan emosional.
- **example_slang:** Anjay, keren banget hasilnya!
- **example_formal:** Wah, hasilnya sangat bagus!
- **origin:** Umumnya dipahami sebagai variasi halus/plesetan dari kata kasar "anjing". Pernah menjadi perdebatan publik terkait apakah kata ini sekadar gurauan atau berpotensi tidak pantas.
- **formality_level:** `sangat_informal`
- **sensitivity_level:** `kasar`
- **confidence_level:** `disputed`
- **status:** `published`
- **source_quality:** linguistic article + public debate + dictionary/community references
- **sources:**
  - https://ejournal.ressi.id/index.php/JalinTraLi/article/view/398
  - https://en.wiktionary.org/wiki/anjay
  - https://news.detik.com/berita/d-5151278/komisi-viii-dpr-heran-bocah-bilang-anjay-diadukan-ke-kpai-itu-bahasa-gaul

### 16. Anjir

- **slug:** `anjir`
- **category:** Kata Sensitif (`category_id`: 10)
- **tags:** interjeksi, minced-oath, sensitif
- **short_definition:** Interjeksi informal untuk terkejut, heran, kagum, kesal, atau memberi penekanan.
- **long_definition:** Anjir dalam bahasa gaul dipakai sebagai ungkapan spontan untuk keterkejutan, keheranan, kekaguman, atau kekesalan. Makna gaulnya berbeda dari lema KBBI tradisional yang berarti saluran air/kanal.
- **standard_equivalent:** Astaga; wah; aduh; ungkapan keterkejutan atau keheranan.
- **example_slang:** Anjir, aku lupa bawa dompet.
- **example_formal:** Astaga, saya lupa membawa dompet.
- **origin:** Dalam KBBI, "anjir" bermakna saluran air/kanal. Dalam bahasa gaul, kata ini berkembang sebagai interjeksi yang mirip dengan variasi kasar/halus dari umpatan.
- **formality_level:** `sangat_informal`
- **sensitivity_level:** `kasar`
- **confidence_level:** `community_accepted`
- **status:** `published`
- **source_quality:** media + linguistic article + dictionary contrast
- **sources:**
  - https://www.kompas.tv/article/385346/beda-arti-kata-anjir-dalam-kbbi-dan-bahasa-gaul-selasa-bahasa
  - https://ejournal.ressi.id/index.php/JalinTraLi/article/view/398
  - https://kbbi.co.id/arti-kata/anjir

### 17. Cringe

- **slug:** `cringe`
- **category:** Serapan Bahasa Asing (`category_id`: 9)
- **tags:** english-derived, internet-slang, emosi
- **short_definition:** Rasa malu, geli, atau tidak nyaman karena melihat sesuatu yang canggung atau memalukan.
- **long_definition:** Cringe digunakan untuk menggambarkan rasa tidak nyaman, malu sendiri, atau geli karena melihat perilaku, konten, atau situasi yang dianggap canggung, memalukan, atau terlalu dibuat-buat.
- **standard_equivalent:** Canggung; memalukan; membuat tidak nyaman; membuat malu sendiri.
- **example_slang:** Video itu agak cringe karena aktingnya terlalu dipaksakan.
- **example_formal:** Video itu terasa canggung karena aktingnya tampak terlalu dipaksakan.
- **origin:** Serapan dari bahasa Inggris "cringe". Dalam internet slang, maknanya bergeser dari reaksi fisik/emosional menjadi penilaian terhadap konten atau perilaku yang dianggap memalukan.
- **formality_level:** `informal`
- **sensitivity_level:** `aman`
- **confidence_level:** `verified`
- **status:** `published`
- **source_quality:** Cambridge dictionary + usage consensus
- **sources:**
  - https://dictionary.cambridge.org/dictionary/english/cringe
  - https://dictionary.cambridge.org/us/dictionary/english/cringe

### 18. Delulu

- **slug:** `delulu`
- **category:** Serapan Bahasa Asing (`category_id`: 9)
- **tags:** kpop, fandom, english-derived
- **short_definition:** Terlalu berkhayal atau meyakini sesuatu yang tidak realistis.
- **long_definition:** Delulu berasal dari "delusional". Dalam slang fandom dan media sosial, istilah ini dipakai untuk menyebut keyakinan atau harapan yang terlalu tidak realistis, sering kali dalam konteks percintaan, idola, atau fantasi pribadi.
- **standard_equivalent:** Berkhayal secara tidak realistis; memiliki harapan yang tidak masuk akal.
- **example_slang:** Dia delulu banget kalau merasa idolanya bakal kenal dia pribadi.
- **example_formal:** Dia memiliki harapan yang tidak realistis bahwa idolanya akan mengenalnya secara pribadi.
- **origin:** Serapan dan pemendekan dari "delusional". Populer di komunitas K-pop dan kemudian meluas ke media sosial umum.
- **formality_level:** `sangat_informal`
- **sensitivity_level:** `sensitif`
- **confidence_level:** `community_accepted`
- **status:** `published`
- **source_quality:** media explanation + fandom usage consensus
- **sources:**
  - https://wolipop.detik.com/entertainment-news/d-7099958/istilah-delulu-solulu-trululu-yang-viral-dipakai-pecinta-k-pop-ini-artinya

### 19. Rizz

- **slug:** `rizz`
- **category:** Serapan Bahasa Asing (`category_id`: 9)
- **tags:** english-derived, gen-z, dating
- **short_definition:** Daya tarik atau kemampuan memikat orang lain.
- **long_definition:** Rizz adalah slang bahasa Inggris yang berarti karisma, pesona, atau kemampuan menarik perhatian dan memikat orang lain, terutama dalam konteks romantis atau sosial.
- **standard_equivalent:** Karisma; daya tarik; kemampuan memikat.
- **example_slang:** Dia punya rizz yang kuat waktu ngobrol.
- **example_formal:** Dia memiliki daya tarik yang kuat ketika berbicara.
- **origin:** Dipopulerkan sebagai slang Gen Z berbahasa Inggris dan dikenal luas setelah Oxford memilih "rizz" sebagai Word of the Year 2023.
- **formality_level:** `sangat_informal`
- **sensitivity_level:** `aman`
- **confidence_level:** `verified`
- **status:** `published`
- **source_quality:** Oxford/Cambridge-level lexical reference + media consensus
- **sources:**
  - https://corp.oup.com/news/rizz-crowned-oxford-word-of-the-year-2023/
  - https://dictionary.cambridge.org/dictionary/english/rizz

### 20. FOMO

- **slug:** `fomo`
- **category:** Serapan Bahasa Asing (`category_id`: 9)
- **tags:** akronim, english-derived, media-sosial
- **short_definition:** Rasa takut tertinggal tren, informasi, atau pengalaman yang sedang terjadi.
- **long_definition:** FOMO adalah singkatan dari "fear of missing out". Istilah ini menggambarkan rasa khawatir tertinggal pengalaman, informasi, tren, acara, atau kesempatan yang sedang dinikmati orang lain.
- **standard_equivalent:** Takut tertinggal; khawatir melewatkan kesempatan atau pengalaman.
- **example_slang:** Aku beli tiket itu karena FOMO lihat teman-teman pada datang.
- **example_formal:** Saya membeli tiket itu karena khawatir tertinggal pengalaman yang diikuti teman-teman.
- **origin:** Akronim bahasa Inggris "fear of missing out". Banyak digunakan dalam konteks media sosial, gaya hidup, dan perilaku konsumsi.
- **formality_level:** `informal`
- **sensitivity_level:** `aman`
- **confidence_level:** `verified`
- **status:** `published`
- **source_quality:** Cambridge dictionary + usage consensus
- **sources:**
  - https://dictionary.cambridge.org/dictionary/english/fomo

### 21. Flexing

- **slug:** `flexing`
- **category:** Serapan Bahasa Asing (`category_id`: 9)
- **tags:** english-derived, media-sosial, reputasi
- **short_definition:** Memamerkan pencapaian, barang, atau status secara mencolok.
- **long_definition:** Flexing dalam bahasa gaul berarti memamerkan kekayaan, pencapaian, barang, tubuh, relasi, atau status sosial secara mencolok, terutama di media sosial.
- **standard_equivalent:** Memamerkan; menunjukkan secara berlebihan; pamer status atau pencapaian.
- **example_slang:** Dia sering flexing jam tangan mahal di Instagram.
- **example_formal:** Ia sering memamerkan jam tangan mahal di Instagram.
- **origin:** Serapan dari bahasa Inggris "flex" yang dalam slang berarti pamer atau menunjukkan kelebihan. Istilah ini luas dipakai di media sosial Indonesia.
- **formality_level:** `informal`
- **sensitivity_level:** `sensitif`
- **confidence_level:** `verified`
- **status:** `published`
- **source_quality:** media explanation + English slang consensus
- **sources:**
  - https://tirto.id/arti-flexing-asal-usul-katanya-yang-ramai-di-media-sosial-gpgJ
  - https://www.cnnindonesia.com/gaya-hidup/20250310135434-284-1207052/bagaimana-islam-memandang-flexing-di-media-sosial

### 22. Ghosting

- **slug:** `ghosting`
- **category:** Serapan Bahasa Asing (`category_id`: 9)
- **tags:** english-derived, dating, chat
- **short_definition:** Menghilang atau memutus komunikasi secara tiba-tiba tanpa penjelasan.
- **long_definition:** Ghosting adalah tindakan berhenti membalas, menghilang, atau memutus komunikasi secara tiba-tiba tanpa memberi penjelasan, biasanya dalam konteks hubungan personal atau percakapan daring.
- **standard_equivalent:** Menghilang tanpa penjelasan; memutus komunikasi sepihak.
- **example_slang:** Setelah beberapa kali jalan bareng, dia tiba-tiba ghosting.
- **example_formal:** Setelah beberapa kali bertemu, ia tiba-tiba memutus komunikasi tanpa penjelasan.
- **origin:** Serapan dari slang bahasa Inggris "ghosting". Populer dalam konteks dating app, media sosial, dan relasi personal.
- **formality_level:** `informal`
- **sensitivity_level:** `aman`
- **confidence_level:** `verified`
- **status:** `published`
- **source_quality:** media explanation + usage consensus
- **sources:**
  - https://www.cnnindonesia.com/gaya-hidup/20210804093419-282-676141/mengenal-arti-ghosting-dan-cara-menyikapinya

### 23. Spill

- **slug:** `spill`
- **category:** Serapan Bahasa Asing (`category_id`: 9)
- **tags:** english-derived, media-sosial, informasi
- **short_definition:** Membocorkan, menceritakan, atau membagikan informasi.
- **long_definition:** Spill berasal dari frasa "spill the tea". Dalam media sosial Indonesia, spill berarti membagikan informasi, cerita, rahasia, rekomendasi, atau detail yang ingin diketahui orang lain.
- **standard_equivalent:** Membagikan informasi; menceritakan; membocorkan; memberi tahu detail.
- **example_slang:** Spill tempat makan enak yang kamu datangi kemarin.
- **example_formal:** Tolong beri tahu nama tempat makan enak yang kamu datangi kemarin.
- **origin:** Serapan dari idiom/slang Inggris "spill the tea", yang berarti membagikan gosip atau informasi. Maknanya di Indonesia meluas menjadi meminta rekomendasi atau detail.
- **formality_level:** `informal`
- **sensitivity_level:** `aman`
- **confidence_level:** `verified`
- **status:** `published`
- **source_quality:** media explanation + English idiom consensus
- **sources:**
  - https://tirto.id/mengenal-spill-the-tea-istilah-gaul-di-media-sosial-g17x

### 24. Red Flag

- **slug:** `red-flag`
- **category:** Serapan Bahasa Asing (`category_id`: 9)
- **tags:** english-derived, dating, warning
- **short_definition:** Tanda bahaya atau sinyal peringatan dalam perilaku, situasi, atau hubungan.
- **long_definition:** Red flag digunakan untuk menyebut tanda bahaya, sinyal peringatan, atau indikasi bahwa seseorang, situasi, hubungan, atau keputusan memiliki risiko yang perlu diwaspadai.
- **standard_equivalent:** Tanda bahaya; sinyal peringatan; indikasi risiko.
- **example_slang:** Kalau dia sering merendahkan orang lain, itu red flag.
- **example_formal:** Jika ia sering merendahkan orang lain, itu merupakan tanda peringatan yang perlu diperhatikan.
- **origin:** Serapan dari bahasa Inggris "red flag" yang secara umum berarti tanda peringatan. Dalam slang internet, istilah ini banyak dipakai untuk hubungan dan perilaku sosial.
- **formality_level:** `informal`
- **sensitivity_level:** `aman`
- **confidence_level:** `verified`
- **status:** `published`
- **source_quality:** Merriam-Webster + usage consensus
- **sources:**
  - https://www.merriam-webster.com/dictionary/red-flag

### 25. Touch Grass

- **slug:** `touch-grass`
- **category:** Serapan Bahasa Asing (`category_id`: 9)
- **tags:** english-derived, internet-slang, sindiran
- **short_definition:** Sindiran agar seseorang berhenti terlalu online dan kembali menyentuh realitas.
- **long_definition:** Touch grass adalah ungkapan internet untuk menyindir seseorang yang dianggap terlalu lama berada di dunia online, terlalu serius menanggapi hal internet, atau kehilangan kontak dengan realitas sehari-hari.
- **standard_equivalent:** Beristirahat dari internet; kembali ke aktivitas nyata; jangan terlalu larut di dunia online.
- **example_slang:** Kamu debat soal hal kecil dari tadi, touch grass dulu deh.
- **example_formal:** Sebaiknya kamu beristirahat sejenak dari internet dan kembali pada aktivitas nyata.
- **origin:** Slang internet berbahasa Inggris. Secara literal berarti "menyentuh rumput", tetapi maknanya adalah kembali ke dunia nyata.
- **formality_level:** `sangat_informal`
- **sensitivity_level:** `sensitif`
- **confidence_level:** `verified`
- **status:** `published`
- **source_quality:** Cambridge dictionary + internet usage consensus
- **sources:**
  - https://dictionary.cambridge.org/dictionary/english/touch-grass

### 26. Doomscrolling

- **slug:** `doomscrolling`
- **category:** Serapan Bahasa Asing (`category_id`: 9)
- **tags:** english-derived, media-sosial, kebiasaan-digital
- **short_definition:** Kebiasaan terus menggulir konten negatif meski membuat cemas atau lelah.
- **long_definition:** Doomscrolling adalah kebiasaan terus membaca atau menggulir berita dan konten negatif di internet, meskipun konten tersebut membuat cemas, lelah, atau tidak nyaman.
- **standard_equivalent:** Terus membaca konten negatif secara berlebihan; menggulir berita buruk tanpa henti.
- **example_slang:** Aku doomscrolling berita buruk sampai susah tidur.
- **example_formal:** Saya terus membaca berita negatif secara berlebihan hingga sulit tidur.
- **origin:** Serapan internet slang bahasa Inggris yang populer terutama sejak periode pandemi dan meningkatnya konsumsi berita buruk secara daring.
- **formality_level:** `informal`
- **sensitivity_level:** `aman`
- **confidence_level:** `verified`
- **status:** `published`
- **source_quality:** dictionary/media consensus
- **sources:**
  - https://www.merriam-webster.com/wordplay/doomsurfing-doomscrolling-words-were-watching
  - https://dictionary.cambridge.org/dictionary/english/doomscrolling

### 27. Aura Farming

- **slug:** `aura-farming`
- **category:** Meme Phrase (`category_id`: 7)
- **tags:** meme, aura, pacu-jalur, emerging
- **short_definition:** Bertingkah atau tampil dengan gaya yang dianggap keren untuk membangun aura/karisma.
- **long_definition:** Aura farming adalah meme phrase untuk menggambarkan tindakan membangun kesan keren, karismatik, atau berwibawa melalui gaya, pose, ekspresi, atau gestur tertentu. Istilah ini menjadi sangat menonjol dalam konteks tren Pacu Jalur Indonesia.
- **standard_equivalent:** Membangun kesan karismatik; menampilkan gaya yang terlihat keren atau berwibawa.
- **example_slang:** Dia cuma berdiri diam, tapi aura farming-nya kuat banget.
- **example_formal:** Ia hanya berdiri diam, tetapi tampak memiliki kesan karismatik yang kuat.
- **origin:** Istilah internet slang yang terdokumentasi di Merriam-Webster dan meledak dalam konteks Indonesia melalui tren Pacu Jalur pada 2025.
- **formality_level:** `sangat_informal`
- **sensitivity_level:** `aman`
- **confidence_level:** `emerging`
- **status:** `published`
- **source_quality:** dictionary slang entry + recent media trend reporting
- **sources:**
  - https://www.merriam-webster.com/slang/aura-farming
  - https://www.cnnindonesia.com/hiburan/20250703112410-241-1246393/viral-istilah-aura-farming-dari-tren-penari-pacu-jalur-apa-artinya
  - https://www.cnnindonesia.com/gaya-hidup/20250703115822-269-1246422/viral-tren-aura-farming-bocah-penari-pacu-jalur-begini-sejarahnya

### 28. Let Him Cook

- **slug:** `let-him-cook`
- **category:** Meme Phrase (`category_id`: 7)
- **tags:** meme, english-derived, internet-slang
- **short_definition:** Biarkan seseorang melanjutkan idenya karena mungkin hasilnya bagus.
- **long_definition:** Let him cook berarti memberi ruang kepada seseorang untuk melanjutkan ide, aksi, atau strateginya sebelum dinilai. Dalam meme, frasa ini sering dipakai ketika seseorang tampak sedang melakukan sesuatu yang berpotensi menarik atau berhasil.
- **standard_equivalent:** Biarkan dia melanjutkan; beri kesempatan dulu; tunggu hasilnya.
- **example_slang:** Awalnya idenya terdengar aneh, tapi let him cook dulu.
- **example_formal:** Meskipun idenya terdengar tidak biasa, beri dia kesempatan untuk menjelaskannya terlebih dahulu.
- **origin:** Meme phrase berbahasa Inggris yang banyak didokumentasikan oleh Know Your Meme dan populer dalam kultur internet sebagai ungkapan memberi kesempatan.
- **formality_level:** `sangat_informal`
- **sensitivity_level:** `aman`
- **confidence_level:** `verified`
- **status:** `published`
- **source_quality:** meme archive + usage consensus
- **sources:**
  - https://knowyourmeme.com/memes/let-him-cook-let-that-boy-cook
  - https://knowyourmeme.com/editorials/guides/what-does-let-him-cook-mean-the-slang-phrase-and-its-memes-explained

### 29. No Counter

- **slug:** `no-counter`
- **category:** Slang Game (`category_id`: 4)
- **tags:** game, pujian, hiperbola
- **short_definition:** Tidak ada tandingan atau sulit dikalahkan.
- **long_definition:** No counter awalnya dekat dengan konteks game, yaitu sesuatu yang sulit dilawan atau tidak punya penangkal efektif. Dalam bahasa gaul, maknanya meluas menjadi pujian hiperbolik untuk sesuatu yang dianggap tidak ada lawannya.
- **standard_equivalent:** Tidak ada tandingan; sangat unggul; sulit dikalahkan.
- **example_slang:** Skill dia di game itu no counter.
- **example_formal:** Kemampuannya dalam permainan itu sangat unggul dan sulit dikalahkan.
- **origin:** Berasal dari istilah gaming "counter" yang berarti strategi/karakter/aksi penangkal. Penggunaan lokalnya meluas sebagai ekspresi pujian.
- **formality_level:** `sangat_informal`
- **sensitivity_level:** `aman`
- **confidence_level:** `community_accepted`
- **status:** `published`
- **source_quality:** media explanation + gaming usage consensus
- **sources:**
  - https://www.idntimes.com/life/education/no-counter-artinya-00-s5z9f-60nxnk

### 30. Menyala Abangku

- **slug:** `menyala-abangku`
- **category:** Meme Phrase (`category_id`: 7)
- **tags:** meme, tiktok, pujian, sepak-bola
- **short_definition:** Ungkapan pujian atau dukungan antusias kepada seseorang yang tampil hebat.
- **long_definition:** Menyala abangku adalah frasa pujian dan dukungan yang dipakai untuk menyemangati atau mengapresiasi seseorang yang tampil keren, percaya diri, atau berhasil. Frasa ini kuat sebagai budaya komentar media sosial.
- **standard_equivalent:** Luar biasa; hebat sekali; tetap semangat; penampilanmu sangat baik.
- **example_slang:** Golnya keren banget, menyala abangku!
- **example_formal:** Golnya sangat bagus; penampilanmu luar biasa.
- **origin:** Menurut laporan CNBC Indonesia, tren ini ditelusuri ke konten TikTok @mamangwinner pada 2021 dan populer dalam konteks sepak bola/futsal sebelum meluas sebagai komentar pujian umum.
- **formality_level:** `sangat_informal`
- **sensitivity_level:** `aman`
- **confidence_level:** `community_accepted`
- **status:** `published`
- **source_quality:** media tracing + platform usage consensus
- **sources:**
  - https://www.cnbcindonesia.com/lifestyle/20240404144315-33-528358/asal-usul-tren-menyala-abangku-di-medsos-serta-artinya

## 6. Catatan Import ke Database

Untuk MVP, `slang_terms` belum memiliki kolom khusus sumber. Karena itu:

- Data inti dapat diimpor ke tabel `slang_terms`.
- Sumber rujukan tetap disimpan di dokumen ini sebagai dasar kurasi.
- Jika nanti ingin menyimpan sumber di database, tambahkan tabel baru seperti `slang_sources` pada fase berikutnya.

Rekomendasi tabel `slang_sources` untuk fase lanjutan:

```sql
CREATE TABLE slang_sources (
    id INT AUTO_INCREMENT PRIMARY KEY,
    slang_id INT NOT NULL,
    source_url TEXT NOT NULL,
    source_label VARCHAR(150) NULL,
    source_type ENUM('dictionary','media','academic','meme_archive','community') DEFAULT 'media',
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (slang_id) REFERENCES slang_terms(id) ON DELETE CASCADE
);
```

## 7. Rekomendasi Penggunaan di Codex

Gunakan file ini setelah Phase 2 atau Phase 5, tergantung kebutuhan:

- **Phase 2:** gunakan 5-10 entri untuk mengetes search, detail, category, dan trending.
- **Phase 5:** impor semua 30 entri untuk membuat MVP terasa hidup sebelum testing final.

Instruksi untuk Codex:

```text
Read design.md, ui.md, and seed.md.
Use the seed entries from seed.md to populate slang_terms.
Do not invent new slang entries.
Do not change meanings unless the change is explicitly justified by source notes in seed.md.
Keep sensitivity_level and confidence_level exactly as listed unless asked otherwise.
If a term already exists, update it carefully instead of creating duplicates.
```

## 8. Terms Requiring Extra Care

- **Jamet:** label sosial yang bisa merendahkan; gunakan `ofensif`.
- **Anjay / Anjir:** interjeksi yang bisa dianggap kasar; gunakan contoh aman dan hindari konteks menyerang orang.
- **Skena:** asal-usul diperdebatkan; jangan klaim satu versi sebagai fakta final.
- **Nolep:** bisa meremehkan orang yang menyendiri; gunakan `sensitif`.
- **Touch Grass / Delulu:** tidak vulgar, tetapi bisa terasa meremehkan tergantung konteks.
- **Aura Farming:** masih relatif baru dalam konteks Indonesia; gunakan `emerging`.

## 9. Ringkasan

Seed ini cukup untuk membuat Slangnesia MVP terasa hidup, menguji fitur search/detail/category/trending, sekaligus menjaga kualitas awal agar tidak ngawur. Setelah MVP stabil, seed bisa diperluas menjadi 100-300 entri melalui proses riset dan review yang sama.