<?php
declare(strict_types=1);

// Quick status changes use a dedicated POST endpoint so list/detail pages stay simple.
require_once __DIR__ . '/../includes/admin_check.php';
require_once __DIR__ . '/../config/database.php';
require_once __DIR__ . '/../config/helper.php';

sync_current_user_session($pdo);

if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    redirect('/admin/user_list.php');
}

if (!verify_csrf_token($_POST['csrf_token'] ?? null)) {
    $_SESSION['flash_error'] = 'Sesi form tidak valid. Silakan muat ulang halaman.';
    redirect('/admin/user_list.php');
}

$targetUserId = (int) ($_POST['user_id'] ?? 0);
$action = (string) ($_POST['action'] ?? '');
$returnTo = (string) ($_POST['return_to'] ?? '/admin/user_list.php');

if ($targetUserId <= 0 || !in_array($action, ['activate', 'deactivate', 'mute', 'ban'], true)) {
    $_SESSION['flash_error'] = 'Aksi pengguna tidak valid.';
    redirect('/admin/user_list.php');
}

$selectFields = 'id, name, email, role, status';
if (column_exists($pdo, 'users', 'is_primary_admin')) {
    $selectFields .= ', is_primary_admin';
}
$targetStmt = $pdo->prepare("SELECT {$selectFields} FROM users WHERE id = ? LIMIT 1");
$targetStmt->execute([$targetUserId]);
$targetUser = $targetStmt->fetch();

if (!$targetUser) {
    $_SESSION['flash_error'] = 'Pengguna tidak ditemukan.';
    redirect('/admin/user_list.php');
}

// Prevent self lockout and protect the primary admin from non-primary admins.
if ((int) current_user_id() === (int) $targetUser['id'] && $action !== 'activate') {
    $_SESSION['flash_error'] = 'Anda tidak dapat mengubah status akun Anda sendiri lewat aksi cepat.';
    redirect($returnTo);
}

if (!is_primary_admin() && !empty($targetUser['is_primary_admin'])) {
    $_SESSION['flash_error'] = 'Primary admin hanya dapat dikelola oleh primary admin lain.';
    redirect($returnTo);
}

$newStatus = 'active';
$mutedUntil = null;
$bannedReason = null;

if ($action === 'deactivate') {
    $newStatus = 'inactive';
}
if ($action === 'mute') {
    $newStatus = 'muted';
    $mutedUntil = date('Y-m-d H:i:s', strtotime('+7 days'));
}
if ($action === 'ban') {
    $newStatus = 'banned';
    $bannedReason = 'Diblokir oleh admin pada ' . date('d M Y H:i');
}

$updateColumns = ['status = ?'];
$updateValues = [$newStatus];

if (column_exists($pdo, 'users', 'muted_until')) {
    $updateColumns[] = 'muted_until = ?';
    $updateValues[] = $mutedUntil;
}
if (column_exists($pdo, 'users', 'banned_reason')) {
    $updateColumns[] = 'banned_reason = ?';
    $updateValues[] = $bannedReason;
}
if (column_exists($pdo, 'users', 'updated_at')) {
    $updateColumns[] = 'updated_at = NOW()';
}

$updateValues[] = $targetUserId;
$updateStmt = $pdo->prepare('UPDATE users SET ' . implode(', ', $updateColumns) . ' WHERE id = ?');
$updateStmt->execute($updateValues);

$_SESSION['flash_success'] = 'Status pengguna berhasil diperbarui menjadi ' . badge_label('status', $newStatus) . '.';
redirect($returnTo);
