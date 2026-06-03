<?php
declare(strict_types=1);

require_once __DIR__ . '/includes/auth_check.php';
require_once __DIR__ . '/config/database.php';
require_once __DIR__ . '/config/helper.php';

sync_current_user_session($pdo);

// Accept like toggles only via POST form submit.
if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    redirect('/');
}

// Validate CSRF token before touching like data.
if (!verify_csrf_token($_POST['csrf_token'] ?? null)) {
    $_SESSION['flash_comment_error'] = 'Sesi form tidak valid. Silakan muat ulang halaman.';
    redirect('/');
}

if (!can_user_contribute()) {
    $_SESSION['flash_comment_error'] = contribution_block_message();
    redirect('/');
}

$commentId = (int) ($_POST['comment_id'] ?? 0);

// Like can only target published comments under published slang.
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
    $_SESSION['flash_comment_error'] = 'Komentar tidak ditemukan atau sudah disembunyikan.';
    redirect('/');
}

$userId = (int) current_user_id();

$likeCheckStmt = $pdo->prepare('SELECT id FROM comment_likes WHERE comment_id = ? AND user_id = ? LIMIT 1');
$likeCheckStmt->execute([$commentId, $userId]);
$existingLikeId = $likeCheckStmt->fetchColumn();

// Toggle behavior: existing like becomes unlike, otherwise create like.
if ($existingLikeId) {
    $deleteLikeStmt = $pdo->prepare('DELETE FROM comment_likes WHERE id = ?');
    $deleteLikeStmt->execute([(int) $existingLikeId]);
    $_SESSION['flash_comment_success'] = 'Like komentar dibatalkan.';
} else {
    $insertLikeStmt = $pdo->prepare('INSERT INTO comment_likes (comment_id, user_id) VALUES (?, ?)');
    $insertLikeStmt->execute([$commentId, $userId]);
    $_SESSION['flash_comment_success'] = 'Komentar disukai.';
}

redirect('/slang/' . rawurlencode((string) $comment['slug']));
