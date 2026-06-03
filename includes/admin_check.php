<?php
declare(strict_types=1);

require_once __DIR__ . '/../config/session.php';
require_once __DIR__ . '/../config/helper.php';

// Step 1: force login for any admin page.
if (!is_logged_in()) {
    redirect('/login');
}

// Step 2: block authenticated non-admin users.
if (!is_admin()) {
    http_response_code(403);
    echo '403 Forbidden';
    exit;
}
