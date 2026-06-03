<?php
declare(strict_types=1);

require_once __DIR__ . '/includes/auth_check.php';
require_once __DIR__ . '/config/database.php';
require_once __DIR__ . '/config/helper.php';

sync_current_user_session($pdo);

// Reports are write actions, so POST-only.
if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    redirect('/');
}

// Use existing CSRF check so report endpoint matches app security baseline.
if (!verify_csrf_token($_POST['csrf_token'] ?? null)) {
    $_SESSION['flash_comment_error'] = 'Sesi form tidak valid. Silakan muat ulang halaman.';
    redirect('/');
}

if (!can_user_contribute()) {
    $_SESSION['flash_comment_error'] = contribution_block_message();
    redirect('/');
}

$commentId = (int) ($_POST['comment_id'] ?? 0);
$reason = (string) ($_POST['reason'] ?? '');
$description = trim((string) ($_POST['description'] ?? ''));
$descriptionLength = function_exists('mb_strlen') ? mb_strlen($description) : strlen($description);

$validReasons = ['spam', 'konten_ofensif', 'pelecehan', 'tidak_relevan', 'lainnya'];
if (!in_array($reason, $validReasons, true)) {
    $_SESSION['flash_comment_error'] = 'Alasan laporan komentar tidak valid.';
    redirect('/');
}
if ($descriptionLength > 1000) {
    $_SESSION['flash_comment_error'] = 'Deskripsi laporan maksimal 1000 karakter.';
    redirect('/');
}

// Keep report target constrained to a visible published comment context.
$commentStmt = $pdo->prepare("
    SELECT sc.id, st.slug
    FROM slang_comments sc
    INNER JOIN slang_terms st ON st.id = sc.slang_id
    WHERE sc.id = ? AND sc.status = 'published' AND st.status = 'published'
    LIMIT 1
");
$commentStmt->execute([$commentId]);
$comment = $commentStmt->fetch();

if (!$comment) {
    $_SESSION['flash_comment_error'] = 'Komentar tidak ditemukan.';
    redirect('/');
}

// Store report and leave moderation decision to admin (no auto-hide).
$insertStmt = $pdo->prepare("
    INSERT INTO comment_reports (comment_id, user_id, reason, description, status)
    VALUES (?, ?, ?, ?, 'open')
");
$insertStmt->execute([
    $commentId,
    (int) current_user_id(),
    $reason,
    $description !== '' ? $description : null,
]);

$_SESSION['flash_comment_success'] = 'Laporan komentar berhasil dikirim.';
redirect('/slang/' . rawurlencode((string) $comment['slug']));
