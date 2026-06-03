USE slangnesia;

ALTER TABLE users
    ADD COLUMN IF NOT EXISTS google_id VARCHAR(100) NULL,
    ADD COLUMN IF NOT EXISTS avatar_url TEXT NULL,
    ADD COLUMN IF NOT EXISTS auth_provider ENUM('local','google') DEFAULT 'local';

SET @users_google_index_sql = (
    SELECT IF(
        EXISTS (
            SELECT 1
            FROM INFORMATION_SCHEMA.STATISTICS
            WHERE TABLE_SCHEMA = DATABASE()
              AND TABLE_NAME = 'users'
              AND INDEX_NAME = 'idx_users_google_id'
        ),
        'SELECT 1',
        'CREATE UNIQUE INDEX idx_users_google_id ON users(google_id)'
    )
);
PREPARE users_google_index_stmt FROM @users_google_index_sql;
EXECUTE users_google_index_stmt;
DEALLOCATE PREPARE users_google_index_stmt;
