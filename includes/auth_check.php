<?php
declare(strict_types=1);

require_once __DIR__ . '/../config/session.php';
require_once __DIR__ . '/../config/helper.php';

// Guard file for pages that require authenticated user session.
if (!is_logged_in()) {
    $_SESSION['flash_error'] = 'Kamu harus login dulu untuk melanjutkan.';
    redirect('/login');
}
