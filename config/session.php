<?php
declare(strict_types=1);

// Start session once and use a local writable folder for session files.
if (session_status() !== PHP_SESSION_ACTIVE) {
    $sessionPath = __DIR__ . '/../tmp/sessions';
    if (!is_dir($sessionPath)) {
        mkdir($sessionPath, 0777, true);
    }
    session_save_path($sessionPath);
    session_start();
}
