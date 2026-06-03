# Panduan Import Slangnesia

## Cara import dari Excel
1. Download `slang_import_template.csv` atau `slang_import_sample.csv`.
2. Buka file di Excel, Google Sheets, atau LibreOffice.
3. Isi data sesuai nama kolom yang tersedia.
4. Simpan atau export ulang sebagai **CSV UTF-8**.
5. Upload file CSV di halaman admin import.
6. Pilih mode import:
   - `pending` untuk direview dulu
   - `published` untuk langsung tampil
7. Pilih duplicate handling:
   - `skip` untuk melewati slug yang sudah ada
   - `update` untuk memperbarui data slang yang slug-nya sama

## Kolom wajib minimum
- `term`
- `short_definition`
- `category`

## Catatan format
- `slug` boleh dikosongkan, sistem akan membuat slug otomatis.
- `tags` dipisahkan dengan koma.
- `sources` dipisahkan dengan titik koma.
- Format sources: `Label|URL`

Contoh:
`Detik|https://www.detik.com/...; Cambridge Dictionary|https://dictionary.cambridge.org/...`

## Nilai enum yang disarankan

### formality_level
- `sangat_informal`
- `informal`
- `netral`
- `semi_formal`

### sensitivity_level
- `aman`
- `kasar`
- `vulgar`
- `ofensif`
- `sensitif`

### confidence_level
- `verified`
- `community_accepted`
- `emerging`
- `disputed`

### status
- `pending`
- `published`
- `rejected`
- `archived`
