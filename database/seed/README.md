# Slangnesia Seed Folder

Canonical seed folder for Slangnesia is `database/seed/`.

## Canonical Seed File
- `seed.md` -> canonical 100-entry seed documentation (copied from `seed_100.md`).

## Main Seed Files
- `seed_v1_30.md` -> original 30-entry seed documentation.
- `seed_additional_70.md` -> additional 70-entry seed documentation.
- `seed_100.md` -> combined 100-entry reference documentation.

## CSV Data Files
- `slangnesia_seed_30_enriched.csv`
- `slangnesia_seed_additional_70.csv`
- `slangnesia_seed_100.csv`
- `slang_terms_import_30.csv`
- `slang_terms_import_additional_70.csv`
- `slang_terms_import_100.csv`

## SQL Import Files
- `slang_terms_import_30.sql` -> insert 30 seed entries.
- `slang_terms_import_additional_70.sql` -> insert additional 70 entries (for DB that already has first 30).
- `slang_terms_import_100.sql` -> full 100-entry seed import.
- `slang_sources_seed_100.sql` -> insert source labels and source URLs for seeded slang entries.

## Which SQL to Use
1. Use `slang_terms_import_additional_70.sql` when database already contains the initial 30 entries.
2. Use `slang_terms_import_100.sql` when database is empty or needs full 100 entries.

## Safety Notes
- Do not `DROP` or `TRUNCATE` tables.
- Do not delete user-created slang entries.
- Import should only add missing entries and avoid duplicate slugs.

## Expected Seed Result
- Final curated seed size: **100 slang entries**.
