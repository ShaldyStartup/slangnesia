<?php
declare(strict_types=1);

require_once __DIR__ . '/config/session.php';
require_once __DIR__ . '/config/helper.php';

// Clear all session values.
$_SESSION = [];

// Remove session cookie from browser if cookies are used.
if (ini_get('session.use_cookies')) {
    $params = session_get_cookie_params();
    setcookie(session_name(), '', time() - 42000, $params['path'], $params['domain'], $params['secure'], $params['httponly']);
}

// Destroy session on server and return user to homepage.
session_destroy();

redirect('/');
