<?php
declare(strict_types=1);

require_once __DIR__ . '/config/session.php';
require_once __DIR__ . '/config/helper.php';
require_once __DIR__ . '/config/database.php';

function google_oauth_error(string $message): void
{
    $_SESSION['flash_error'] = $message;
    redirect('/login');
}

if (!is_google_oauth_configured()) {
    google_oauth_error('Login Google belum dikonfigurasi oleh administrator.');
}

if (!hash_equals((string) ($_SESSION['google_oauth_state'] ?? ''), (string) ($_GET['state'] ?? ''))) {
    google_oauth_error('State OAuth Google tidak valid.');
}
unset($_SESSION['google_oauth_state']);

$authorizationCode = trim((string) ($_GET['code'] ?? ''));
if ($authorizationCode === '') {
    google_oauth_error('Google tidak mengembalikan authorization code.');
}

if (!column_exists($pdo, 'users', 'google_id') || !column_exists($pdo, 'users', 'auth_provider') || !column_exists($pdo, 'users', 'avatar_url')) {
    google_oauth_error('Migration Google auth pada tabel users belum dijalankan.');
}

$googleConfig = google_oauth_config();
$tokenPayload = http_build_query([
    'code' => $authorizationCode,
    'client_id' => $googleConfig['client_id'],
    'client_secret' => $googleConfig['client_secret'],
    'redirect_uri' => absolute_url($googleConfig['redirect_path']),
    'grant_type' => 'authorization_code',
]);

$tokenHandle = curl_init('https://oauth2.googleapis.com/token');
curl_setopt_array($tokenHandle, [
    CURLOPT_POST => true,
    CURLOPT_POSTFIELDS => $tokenPayload,
    CURLOPT_RETURNTRANSFER => true,
    CURLOPT_TIMEOUT => 20,
    CURLOPT_HTTPHEADER => ['Content-Type: application/x-www-form-urlencoded'],
]);
$tokenResponse = curl_exec($tokenHandle);
$tokenStatus = (int) curl_getinfo($tokenHandle, CURLINFO_HTTP_CODE);
$tokenCurlError = curl_error($tokenHandle);
curl_close($tokenHandle);

if ($tokenResponse === false || $tokenStatus >= 400) {
    google_oauth_error('Gagal menukar authorization code Google.' . ($tokenCurlError !== '' ? ' ' . $tokenCurlError : ''));
}

$tokenData = json_decode($tokenResponse, true);
$accessToken = (string) ($tokenData['access_token'] ?? '');
if ($accessToken === '') {
    google_oauth_error('Google tidak mengembalikan access token.');
}

$userHandle = curl_init('https://www.googleapis.com/oauth2/v3/userinfo');
curl_setopt_array($userHandle, [
    CURLOPT_RETURNTRANSFER => true,
    CURLOPT_TIMEOUT => 20,
    CURLOPT_HTTPHEADER => ['Authorization: Bearer ' . $accessToken],
]);
$userResponse = curl_exec($userHandle);
$userStatus = (int) curl_getinfo($userHandle, CURLINFO_HTTP_CODE);
$userCurlError = curl_error($userHandle);
curl_close($userHandle);

if ($userResponse === false || $userStatus >= 400) {
    google_oauth_error('Gagal mengambil profil Google.' . ($userCurlError !== '' ? ' ' . $userCurlError : ''));
}

$googleUser = json_decode($userResponse, true);
$googleId = trim((string) ($googleUser['sub'] ?? ''));
$email = trim((string) ($googleUser['email'] ?? ''));
$name = trim((string) ($googleUser['name'] ?? 'Pengguna Google'));
$avatarUrl = trim((string) ($googleUser['picture'] ?? ''));
$emailVerified = !empty($googleUser['email_verified']);

if ($googleId === '' || $email === '' || !$emailVerified) {
    google_oauth_error('Akun Google harus memiliki email terverifikasi.');
}

$selectFields = 'id, name, email, role, status, google_id, auth_provider, avatar_url';
foreach (['username', 'phone', 'contact_info', 'bio', 'profile_picture', 'last_login_at'] as $optionalField) {
    if (column_exists($pdo, 'users', $optionalField)) {
        $selectFields .= ', ' . $optionalField;
    }
}
if (column_exists($pdo, 'users', 'is_primary_admin')) {
    $selectFields .= ', is_primary_admin';
}

$googleStmt = $pdo->prepare("SELECT {$selectFields} FROM users WHERE google_id = ? LIMIT 1");
$googleStmt->execute([$googleId]);
$existingGoogleUser = $googleStmt->fetch();

if ($existingGoogleUser) {
    if (!can_login_with_status((string) $existingGoogleUser['status'])) {
        google_oauth_error(login_status_message((string) $existingGoogleUser['status']));
    }

    if (column_exists($pdo, 'users', 'last_login_at')) {
        $lastLoginStmt = $pdo->prepare('UPDATE users SET last_login_at = NOW(), updated_at = NOW() WHERE id = ?');
        $lastLoginStmt->execute([(int) $existingGoogleUser['id']]);
        $existingGoogleUser['last_login_at'] = date('Y-m-d H:i:s');
    }
    session_regenerate_id(true);
    store_user_session($existingGoogleUser);
    redirect($existingGoogleUser['role'] === 'admin' ? '/admin/' : '/');
}

$emailStmt = $pdo->prepare("SELECT {$selectFields}, password FROM users WHERE email = ? LIMIT 1");
$emailStmt->execute([$email]);
$existingEmailUser = $emailStmt->fetch();

if ($existingEmailUser) {
    if (!can_login_with_status((string) $existingEmailUser['status'])) {
        google_oauth_error(login_status_message((string) $existingEmailUser['status']));
    }

    $updateStmt = $pdo->prepare("
        UPDATE users
        SET google_id = ?, avatar_url = ?, auth_provider = 'google', last_login_at = NOW(), updated_at = NOW()
        WHERE id = ?
    ");
    $updateStmt->execute([$googleId, $avatarUrl !== '' ? $avatarUrl : null, (int) $existingEmailUser['id']]);

    $existingEmailUser['google_id'] = $googleId;
    $existingEmailUser['auth_provider'] = 'google';
    $existingEmailUser['avatar_url'] = $avatarUrl !== '' ? $avatarUrl : ($existingEmailUser['avatar_url'] ?? '');
    session_regenerate_id(true);
    store_user_session($existingEmailUser);
    redirect($existingEmailUser['role'] === 'admin' ? '/admin/' : '/');
}

$generatedPasswordHash = password_hash(bin2hex(random_bytes(32)), PASSWORD_DEFAULT);
$insertColumns = 'name, email, password, role, status, google_id, avatar_url, auth_provider';
$insertValues = '?, ?, ?, \'user\', \'active\', ?, ?, \'google\'';
$insertParams = [$name, $email, $generatedPasswordHash, $googleId, $avatarUrl !== '' ? $avatarUrl : null];

if (column_exists($pdo, 'users', 'last_login_at')) {
    $insertColumns .= ', last_login_at';
    $insertValues .= ', NOW()';
}

if (column_exists($pdo, 'users', 'is_primary_admin')) {
    $insertColumns .= ', is_primary_admin';
    $insertValues .= ', 0';
}

$insertStmt = $pdo->prepare("INSERT INTO users ({$insertColumns}) VALUES ({$insertValues})");
$insertStmt->execute($insertParams);

$newUserId = (int) $pdo->lastInsertId();
$newUser = [
    'id' => $newUserId,
    'name' => $name,
    'email' => $email,
    'avatar_url' => $avatarUrl,
    'role' => 'user',
    'status' => 'active',
    'is_primary_admin' => 0,
];

session_regenerate_id(true);
store_user_session($newUser);
redirect('/');
