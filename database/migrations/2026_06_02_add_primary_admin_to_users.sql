USE slangnesia;

ALTER TABLE users
    ADD COLUMN IF NOT EXISTS is_primary_admin TINYINT(1) DEFAULT 0;

UPDATE users
SET is_primary_admin = 1
WHERE email = 'admin@slangnesia.local';

-- If your real production primary admin uses another email, update it manually:
-- UPDATE users SET is_primary_admin = 1 WHERE email = 'your-real-admin@domain.com';
