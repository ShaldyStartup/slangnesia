USE `u595566254_slangnesia`;

CREATE TABLE IF NOT EXISTS import_logs (
    id INT AUTO_INCREMENT PRIMARY KEY,
    imported_by INT NULL,
    file_name VARCHAR(255) NOT NULL,
    file_type ENUM('csv','xlsx') DEFAULT 'csv',
    total_rows INT DEFAULT 0,
    inserted_rows INT DEFAULT 0,
    updated_rows INT DEFAULT 0,
    skipped_rows INT DEFAULT 0,
    error_rows INT DEFAULT 0,
    status ENUM('success','partial','failed') DEFAULT 'success',
    notes TEXT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_import_logs_user
        FOREIGN KEY (imported_by) REFERENCES users(id) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

SET @import_logs_user_index_sql = (
    SELECT IF(
        EXISTS (
            SELECT 1
            FROM INFORMATION_SCHEMA.STATISTICS
            WHERE TABLE_SCHEMA = DATABASE()
              AND TABLE_NAME = 'import_logs'
              AND INDEX_NAME = 'idx_import_logs_user'
        ),
        'SELECT 1',
        'CREATE INDEX idx_import_logs_user ON import_logs(imported_by)'
    )
);
PREPARE import_logs_user_index_stmt FROM @import_logs_user_index_sql;
EXECUTE import_logs_user_index_stmt;
DEALLOCATE PREPARE import_logs_user_index_stmt;

CREATE TABLE IF NOT EXISTS import_log_errors (
    id INT AUTO_INCREMENT PRIMARY KEY,
    import_log_id INT NOT NULL,
    row_number INT NOT NULL,
    error_message TEXT NOT NULL,
    raw_data TEXT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_import_log_errors_log
        FOREIGN KEY (import_log_id) REFERENCES import_logs(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

SET @import_log_errors_log_index_sql = (
    SELECT IF(
        EXISTS (
            SELECT 1
            FROM INFORMATION_SCHEMA.STATISTICS
            WHERE TABLE_SCHEMA = DATABASE()
              AND TABLE_NAME = 'import_log_errors'
              AND INDEX_NAME = 'idx_import_log_errors_log'
        ),
        'SELECT 1',
        'CREATE INDEX idx_import_log_errors_log ON import_log_errors(import_log_id)'
    )
);
PREPARE import_log_errors_log_index_stmt FROM @import_log_errors_log_index_sql;
EXECUTE import_log_errors_log_index_stmt;
DEALLOCATE PREPARE import_log_errors_log_index_stmt;
