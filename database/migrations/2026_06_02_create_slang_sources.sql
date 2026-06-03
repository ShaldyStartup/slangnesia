USE slangnesia;

CREATE TABLE IF NOT EXISTS slang_sources (
    id INT AUTO_INCREMENT PRIMARY KEY,
    slang_id INT NOT NULL,
    source_label VARCHAR(150) NOT NULL,
    source_url TEXT NOT NULL,
    source_type ENUM('dictionary','media','academic','meme_archive','community','other') DEFAULT 'media',
    display_order INT DEFAULT 0,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_slang_sources_slang
        FOREIGN KEY (slang_id) REFERENCES slang_terms(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

SET @slang_sources_index_sql = (
    SELECT IF(
        EXISTS (
            SELECT 1
            FROM INFORMATION_SCHEMA.STATISTICS
            WHERE TABLE_SCHEMA = DATABASE()
              AND TABLE_NAME = 'slang_sources'
              AND INDEX_NAME = 'idx_slang_sources_slang'
        ),
        'SELECT 1',
        'CREATE INDEX idx_slang_sources_slang ON slang_sources(slang_id)'
    )
);
PREPARE slang_sources_index_stmt FROM @slang_sources_index_sql;
EXECUTE slang_sources_index_stmt;
DEALLOCATE PREPARE slang_sources_index_stmt;
