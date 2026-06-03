<?php
declare(strict_types=1);

require_once __DIR__ . '/includes/auth_check.php';
require_once __DIR__ . '/config/database.php';
require_once __DIR__ . '/config/helper.php';

sync_current_user_session($pdo);

// Accept comment creation only from form POST.
if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    redirect('/');
}

// Reuse existing CSRF helper used across other Slangnesia POST endpoints.
if (!verify_csrf_token($_POST['csrf_token'] ?? null)) {
    $_SESSION['flash_comment_error'] = 'Sesi form tidak valid. Silakan muat ulang halaman.';
    redirect('/');
}

if (!can_user_contribute()) {
    $_SESSION['flash_comment_error'] = contribution_block_message();
    redirect('/');
}

$slangId = (int) ($_POST['slang_id'] ?? 0);
$commentText = trim((string) ($_POST['comment_text'] ?? ''));
$commentLength = function_exists('mb_strlen') ? mb_strlen($commentText) : strlen($commentText);

// Ensure comment is attached only to a published slang entry.
$slangStmt = $pdo->prepare("SELECT id, slug FROM slang_terms WHERE id = ? AND status = 'published' LIMIT 1");
$slangStmt->execute([$slangId]);
$slang = $slangStmt->fetch();

if (!$slang) {
    $_SESSION['flash_comment_error'] = 'Slang tidak ditemukan atau belum dipublikasikan.';
    redirect('/');
}

if ($commentLength < 3 || $commentLength > 1000) {
    $_SESSION['flash_comment_error'] = 'Komentar harus 3 sampai 1000 karakter.';
    redirect('/slang/' . rawurlencode((string) $slang['slug']));
}

// Comment is visible immediately as published for MVP simplicity.
$insertStmt = $pdo->prepare("
    INSERT INTO slang_comments (slang_id, user_id, comment_text, status)
    VALUES (?, ?, ?, 'published')
");
$insertStmt->execute([
    $slangId,
    (int) current_user_id(),
    $commentText,
]);

$_SESSION['flash_comment_success'] = 'Komentar berhasil dikirim.';
redirect('/slang/' . rawurlencode((string) $slang['slug']));
