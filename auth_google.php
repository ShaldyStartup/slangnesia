<?php
declare(strict_types=1);

require_once __DIR__ . '/config/session.php';
require_once __DIR__ . '/config/helper.php';

if (!is_google_oauth_configured()) {
    $_SESSION['flash_error'] = 'Login Google belum dikonfigurasi oleh administrator.';
    redirect('/login');
}

$googleConfig = google_oauth_config();
$state = bin2hex(random_bytes(16));
$_SESSION['google_oauth_state'] = $state;

$params = [
    'client_id' => $googleConfig['client_id'],
    'redirect_uri' => absolute_url($googleConfig['redirect_path']),
    'response_type' => 'code',
    'scope' => 'openid email profile',
    'state' => $state,
    'prompt' => 'select_account',
];

redirect('https://accounts.google.com/o/oauth2/v2/auth?' . http_build_query($params));
