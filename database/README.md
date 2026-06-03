# Database Folder

Folder `database/` dipakai untuk semua file yang berhubungan dengan schema, seed, dan template import.

## Subfolder

- `migrations/`
  File SQL perubahan schema bertahap.

- `seed/`
  Dataset seed, dokumentasi seed, dan SQL/CSV import.

- `templates/`
  Template CSV yang dipakai admin untuk import data slang.

## Panduan cepat

- Schema awal MVP:
  - root file [database.sql](C:\xampp\htdocs\Slangnesia\database.sql)

- Schema komentar:
  - root file [database_comments.sql](C:\xampp\htdocs\Slangnesia\database_comments.sql)

- Seed canonical:
  - `seed/seed.md`

- Template import admin:
  - `templates/slang_import_template.csv`
  - `templates/slang_import_sample.csv`
  - `templates/slang_import_readme.md`

## Naming

Naming di folder ini sengaja dipertahankan apa adanya karena sudah cukup deskriptif dan beberapa file sudah dipakai dalam flow import/manual setup.
