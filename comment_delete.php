<?php
declare(strict_types=1);

// Allow comment owners and admins to hide comments without breaking related moderation data.
require_once __DIR__ . '/includes/auth_check.php';
require_once __DIR__ . '/config/database.php';
require_once __DIR__ . '/config/helper.php';

sync_current_user_session($pdo);

if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    redirect('/');
}

if (!verify_csrf_token($_POST['csrf_token'] ?? null)) {
    $_SESSION['flash_comment_error'] = 'Sesi form tidak valid. Silakan muat ulang halaman.';
    redirect('/');
}

$commentId = (int) ($_POST['comment_id'] ?? 0);
if ($commentId <= 0) {
    $_SESSION['flash_comment_error'] = 'Komentar tidak valid.';
    redirect('/');
}

// Load ownership and redirect context from a published slang detail page.
$commentStmt = $pdo->prepare("
    SELECT sc.id, sc.user_id, sc.status, st.slug
    FROM slang_comments sc
    INNER JOIN slang_terms st ON st.id = sc.slang_id
    WHERE sc.id = ?
    LIMIT 1
");
$commentStmt->execute([$commentId]);
$comment = $commentStmt->fetch();

if (!$comment) {
    $_SESSION['flash_comment_error'] = 'Komentar tidak ditemukan.';
    redirect('/');
}

$redirectUrl = '/slang/' . rawurlencode((string) $comment['slug']);
$isOwner = (int) ($comment['user_id'] ?? 0) === (int) current_user_id();

if (!$isOwner && !is_admin()) {
    $_SESSION['flash_comment_error'] = 'Anda tidak memiliki izin untuk menghapus komentar ini.';
    redirect($redirectUrl);
}

if ((string) $comment['status'] === 'hidden') {
    $_SESSION['flash_comment_success'] = 'Komentar sudah tidak tampil publik.';
    redirect($redirectUrl);
}

// Soft delete keeps report/like history intact while removing the comment from public pages.
$pdo->beginTransaction();
try {
    $hideStmt = $pdo->prepare("UPDATE slang_comments SET status = 'hidden', updated_at = NOW() WHERE id = ?");
    $hideStmt->execute([$commentId]);

    if (table_exists($pdo, 'comment_reports')) {
        $closeReportsStmt = $pdo->prepare("
            UPDATE comment_reports
            SET status = 'closed', reviewed_by = ?, reviewed_at = NOW()
            WHERE comment_id = ? AND status = 'open'
        ");
        $closeReportsStmt->execute([is_admin() ? (int) current_user_id() : null, $commentId]);
    }

    $pdo->commit();
    $_SESSION['flash_comment_success'] = 'Komentar berhasil dihapus.';
} catch (Throwable $exception) {
    $pdo->rollBack();
    $_SESSION['flash_comment_error'] = 'Gagal menghapus komentar.';
}

redirect($redirectUrl);
