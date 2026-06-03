USE slangnesia;

CREATE TABLE IF NOT EXISTS slang_comments (
    id INT AUTO_INCREMENT PRIMARY KEY,
    slang_id INT NOT NULL,
    user_id INT NULL,
    comment_text TEXT NOT NULL,
    status ENUM('published','hidden') DEFAULT 'published',
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME NULL,
    CONSTRAINT fk_slang_comments_slang
        FOREIGN KEY (slang_id) REFERENCES slang_terms(id) ON DELETE CASCADE,
    CONSTRAINT fk_slang_comments_user
        FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE SET NULL,
    INDEX idx_comments_slang (slang_id),
    INDEX idx_comments_status (status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS comment_likes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    comment_id INT NOT NULL,
    user_id INT NOT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_comment_likes_comment
        FOREIGN KEY (comment_id) REFERENCES slang_comments(id) ON DELETE CASCADE,
    CONSTRAINT fk_comment_likes_user
        FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    UNIQUE KEY unique_comment_like (comment_id, user_id),
    INDEX idx_comment_likes_comment (comment_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS comment_reports (
    id INT AUTO_INCREMENT PRIMARY KEY,
    comment_id INT NOT NULL,
    user_id INT NULL,
    reason ENUM('spam','konten_ofensif','pelecehan','tidak_relevan','lainnya') NOT NULL,
    description TEXT NULL,
    status ENUM('open','reviewed','closed') DEFAULT 'open',
    reviewed_by INT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    reviewed_at DATETIME NULL,
    CONSTRAINT fk_comment_reports_comment
        FOREIGN KEY (comment_id) REFERENCES slang_comments(id) ON DELETE CASCADE,
    CONSTRAINT fk_comment_reports_user
        FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE SET NULL,
    CONSTRAINT fk_comment_reports_reviewer
        FOREIGN KEY (reviewed_by) REFERENCES users(id) ON DELETE SET NULL,
    INDEX idx_comment_reports_status (status),
    INDEX idx_comment_reports_comment (comment_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
