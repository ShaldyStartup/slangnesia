<?php
declare(strict_types=1);

// Only logged-in users can vote.
require_once __DIR__ . '/includes/auth_check.php';
require_once __DIR__ . '/config/database.php';
require_once __DIR__ . '/config/helper.php';

sync_current_user_session($pdo);

if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    redirect('/');
}

if (!verify_csrf_token($_POST['csrf_token'] ?? null)) {
    $_SESSION['flash_vote'] = 'Sesi form tidak valid. Silakan coba lagi.';
    redirect('/');
}

if (!can_user_contribute()) {
    $_SESSION['flash_vote'] = contribution_block_message();
    redirect('/');
}

$slangId = (int) ($_POST['slang_id'] ?? 0);
$slug = trim((string) ($_POST['slug'] ?? ''));
$voteType = (string) ($_POST['vote_type'] ?? '');

if ($slangId <= 0 || !in_array($voteType, ['accurate', 'inaccurate'], true)) {
    $_SESSION['flash_vote'] = 'Data vote tidak valid.';
    redirect('/');
}

// Ensure user can only vote on published slang.
$slangStmt = $pdo->prepare("SELECT slug FROM slang_terms WHERE id = ? AND status = 'published' LIMIT 1");
$slangStmt->execute([$slangId]);
$slangRow = $slangStmt->fetch();
if (!$slangRow) {
    $_SESSION['flash_vote'] = 'Slang tidak ditemukan atau belum dipublikasikan.';
    redirect('/');
}

$targetSlug = $slug !== '' ? $slug : (string) $slangRow['slug'];

// Upsert vote so one user has one active vote per slang.
$voteStmt = $pdo->prepare("
    INSERT INTO votes (slang_id, user_id, vote_type)
    VALUES (?, ?, ?)
    ON DUPLICATE KEY UPDATE
        vote_type = VALUES(vote_type),
        created_at = CURRENT_TIMESTAMP
");
$voteStmt->execute([$slangId, (int) current_user_id(), $voteType]);

$_SESSION['flash_vote'] = 'Vote kamu berhasil disimpan.';
redirect('/slang/' . rawurlencode($targetSlug));
