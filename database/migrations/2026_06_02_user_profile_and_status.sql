USE `u595566254_slangnesia`;

-- Normalize legacy blocked status before enum expansion.
UPDATE users
SET status = 'active'
WHERE status IS NULL OR status = '';

UPDATE users
SET status = 'blocked'
WHERE status NOT IN ('active', 'blocked');

ALTER TABLE users
    MODIFY COLUMN status ENUM('active','inactive','muted','banned') DEFAULT 'active';

UPDATE users
SET status = 'banned'
WHERE status = 'blocked';

ALTER TABLE users
    ADD COLUMN IF NOT EXISTS username VARCHAR(100) NULL AFTER name,
    ADD COLUMN IF NOT EXISTS phone VARCHAR(50) NULL AFTER email,
    ADD COLUMN IF NOT EXISTS contact_info TEXT NULL AFTER phone,
    ADD COLUMN IF NOT EXISTS bio TEXT NULL AFTER contact_info,
    ADD COLUMN IF NOT EXISTS profile_picture VARCHAR(255) NULL AFTER bio,
    ADD COLUMN IF NOT EXISTS muted_until DATETIME NULL AFTER status,
    ADD COLUMN IF NOT EXISTS banned_reason TEXT NULL AFTER muted_until,
    ADD COLUMN IF NOT EXISTS last_login_at DATETIME NULL AFTER banned_reason;

SET @users_username_index_sql = (
    SELECT IF(
        EXISTS (
            SELECT 1
            FROM INFORMATION_SCHEMA.STATISTICS
            WHERE TABLE_SCHEMA = DATABASE()
              AND TABLE_NAME = 'users'
              AND INDEX_NAME = 'idx_users_username'
        ),
        'SELECT 1',
        'CREATE INDEX idx_users_username ON users(username)'
    )
);
PREPARE users_username_index_stmt FROM @users_username_index_sql;
EXECUTE users_username_index_stmt;
DEALLOCATE PREPARE users_username_index_stmt;

SET @users_status_index_sql = (
    SELECT IF(
        EXISTS (
            SELECT 1
            FROM INFORMATION_SCHEMA.STATISTICS
            WHERE TABLE_SCHEMA = DATABASE()
              AND TABLE_NAME = 'users'
              AND INDEX_NAME = 'idx_users_status'
        ),
        'SELECT 1',
        'CREATE INDEX idx_users_status ON users(status)'
    )
);
PREPARE users_status_index_stmt FROM @users_status_index_sql;
EXECUTE users_status_index_stmt;
DEALLOCATE PREPARE users_status_index_stmt;
