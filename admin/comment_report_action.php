<?php
declare(strict_types=1);

// Admin-only action handler for comment report moderation.
require_once __DIR__ . '/../includes/admin_check.php';
require_once __DIR__ . '/../config/database.php';
require_once __DIR__ . '/../config/helper.php';

if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    redirect('/admin/comment_reports.php');
}

if (!verify_csrf_token($_POST['csrf_token'] ?? null)) {
    $_SESSION['flash_comment_report_admin_error'] = 'Sesi form tidak valid. Silakan muat ulang halaman.';
    redirect('/admin/comment_reports.php');
}

$reportId = (int) ($_POST['report_id'] ?? 0);
$action = (string) ($_POST['action'] ?? '');
$backStatus = (string) ($_POST['back_status'] ?? 'open');
$allowedBackStatus = ['open', 'reviewed', 'closed', 'all'];
if (!in_array($backStatus, $allowedBackStatus, true)) {
    $backStatus = 'open';
}
$redirectUrl = '/admin/comment_reports.php?status=' . urlencode($backStatus);

$reportStmt = $pdo->prepare('
    SELECT cr.id, cr.comment_id, cr.status, sc.status AS comment_status
    FROM comment_reports cr
    INNER JOIN slang_comments sc ON sc.id = cr.comment_id
    WHERE cr.id = ?
    LIMIT 1
');
$reportStmt->execute([$reportId]);
$report = $reportStmt->fetch();

if (!$report) {
    $_SESSION['flash_comment_report_admin_error'] = 'Report komentar tidak ditemukan.';
    redirect($redirectUrl);
}

$adminId = (int) current_user_id();

if ($action === 'mark_reviewed') {
    $updateStmt = $pdo->prepare("UPDATE comment_reports SET status = 'reviewed', reviewed_by = ?, reviewed_at = NOW() WHERE id = ?");
    $updateStmt->execute([$adminId, $reportId]);
    $_SESSION['flash_comment_report_admin_success'] = 'Report komentar ditandai sebagai reviewed.';
    redirect($redirectUrl);
}

if ($action === 'close') {
    $updateStmt = $pdo->prepare("UPDATE comment_reports SET status = 'closed', reviewed_by = ?, reviewed_at = NOW() WHERE id = ?");
    $updateStmt->execute([$adminId, $reportId]);
    $_SESSION['flash_comment_report_admin_success'] = 'Report komentar berhasil ditutup.';
    redirect($redirectUrl);
}

if ($action === 'hide_comment') {
    // Hide the comment and close all open reports on that comment in one transaction.
    $pdo->beginTransaction();
    try {
        $hideCommentStmt = $pdo->prepare("UPDATE slang_comments SET status = 'hidden', updated_at = NOW() WHERE id = ?");
        $hideCommentStmt->execute([(int) $report['comment_id']]);

        $closeReportsStmt = $pdo->prepare("UPDATE comment_reports SET status = 'closed', reviewed_by = ?, reviewed_at = NOW() WHERE comment_id = ? AND status = 'open'");
        $closeReportsStmt->execute([$adminId, (int) $report['comment_id']]);

        // Ensure current report is closed and marked by current reviewer too.
        $currentReportStmt = $pdo->prepare("UPDATE comment_reports SET status = 'closed', reviewed_by = ?, reviewed_at = NOW() WHERE id = ?");
        $currentReportStmt->execute([$adminId, $reportId]);

        $pdo->commit();
        $_SESSION['flash_comment_report_admin_success'] = 'Komentar disembunyikan dan report terkait ditutup.';
        redirect($redirectUrl);
    } catch (Throwable $exception) {
        $pdo->rollBack();
        $_SESSION['flash_comment_report_admin_error'] = 'Gagal menyembunyikan komentar.';
        redirect($redirectUrl);
    }
}

if ($action === 'delete_comment') {
    // Soft delete keeps moderation history while removing the comment from public view.
    $pdo->beginTransaction();
    try {
        $hideCommentStmt = $pdo->prepare("UPDATE slang_comments SET status = 'hidden', updated_at = NOW() WHERE id = ?");
        $hideCommentStmt->execute([(int) $report['comment_id']]);

        $closeReportsStmt = $pdo->prepare("UPDATE comment_reports SET status = 'closed', reviewed_by = ?, reviewed_at = NOW() WHERE comment_id = ? AND status IN ('open', 'reviewed')");
        $closeReportsStmt->execute([$adminId, (int) $report['comment_id']]);

        $pdo->commit();
        $_SESSION['flash_comment_report_admin_success'] = 'Komentar dihapus dari tampilan publik.';
        redirect($redirectUrl);
    } catch (Throwable $exception) {
        $pdo->rollBack();
        $_SESSION['flash_comment_report_admin_error'] = 'Gagal menghapus komentar.';
        redirect($redirectUrl);
    }
}

$_SESSION['flash_comment_report_admin_error'] = 'Aksi tidak valid.';
redirect($redirectUrl);
