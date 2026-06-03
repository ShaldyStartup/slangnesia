<?php
declare(strict_types=1);

// Admin-only page to review and moderate comment reports.
require_once __DIR__ . '/../includes/admin_check.php';
require_once __DIR__ . '/../config/database.php';
require_once __DIR__ . '/../config/helper.php';

$pageTitle = 'Comment Reports';

$statusFilter = (string) ($_GET['status'] ?? 'open');
$allowedStatus = ['open', 'reviewed', 'closed', 'all'];
if (!in_array($statusFilter, $allowedStatus, true)) {
    $statusFilter = 'open';
}

$params = [];
$statusWhere = '';
if ($statusFilter !== 'all') {
    $statusWhere = 'WHERE cr.status = ?';
    $params[] = $statusFilter;
}

// Load reports with related comment, slang, and reporter/reviewer data.
$reportsStmt = $pdo->prepare("
    SELECT
        cr.id,
        cr.comment_id,
        cr.reason,
        cr.description,
        cr.status,
        cr.created_at,
        cr.reviewed_at,
        sc.comment_text,
        sc.status AS comment_status,
        st.term AS slang_term,
        st.slug AS slang_slug,
        u.name AS reporter_name,
        rv.name AS reviewer_name
    FROM comment_reports cr
    INNER JOIN slang_comments sc ON sc.id = cr.comment_id
    INNER JOIN slang_terms st ON st.id = sc.slang_id
    LEFT JOIN users u ON u.id = cr.user_id
    LEFT JOIN users rv ON rv.id = cr.reviewed_by
    $statusWhere
    ORDER BY
        CASE cr.status
            WHEN 'open' THEN 1
            WHEN 'reviewed' THEN 2
            ELSE 3
        END,
        cr.created_at DESC
");
$reportsStmt->execute($params);
$reports = $reportsStmt->fetchAll();

// Small badges for status chips in table.
$statusBadge = [
    'open' => 'badge-soft-warning',
    'reviewed' => 'badge-soft-primary',
    'closed' => 'badge-soft-success',
];
?>
<?php require __DIR__ . '/../includes/header.php'; ?>
<?php require __DIR__ . '/../includes/navbar.php'; ?>
<main class="container py-5">
    <?php $successMessage = $_SESSION['flash_comment_report_admin_success'] ?? null; unset($_SESSION['flash_comment_report_admin_success']); ?>
    <?php $errorMessage = $_SESSION['flash_comment_report_admin_error'] ?? null; unset($_SESSION['flash_comment_report_admin_error']); ?>

    <?php if ($successMessage): ?>
        <div class="alert alert-success"><?= e($successMessage); ?></div>
    <?php endif; ?>
    <?php if ($errorMessage): ?>
        <div class="alert alert-danger"><?= e($errorMessage); ?></div>
    <?php endif; ?>

    <div class="d-flex flex-wrap justify-content-between align-items-center gap-2 mb-3">
        <h1 class="h3 mb-0">Comment Reports</h1>
        <a href="dashboard.php" class="btn btn-outline-secondary btn-sm">Kembali ke Dashboard</a>
    </div>

    <div class="d-flex flex-wrap gap-2 mb-3">
        <a class="btn btn-sm <?= $statusFilter === 'open' ? 'btn-primary' : 'btn-outline-primary'; ?>" href="comment_reports.php?status=open">Open</a>
        <a class="btn btn-sm <?= $statusFilter === 'reviewed' ? 'btn-primary' : 'btn-outline-primary'; ?>" href="comment_reports.php?status=reviewed">Reviewed</a>
        <a class="btn btn-sm <?= $statusFilter === 'closed' ? 'btn-primary' : 'btn-outline-primary'; ?>" href="comment_reports.php?status=closed">Closed</a>
        <a class="btn btn-sm <?= $statusFilter === 'all' ? 'btn-primary' : 'btn-outline-primary'; ?>" href="comment_reports.php?status=all">Semua</a>
    </div>

    <div class="card surface-card">
        <div class="card-body">
            <?php if (!$reports): ?>
                <div class="alert alert-secondary mb-0">Tidak ada laporan komentar untuk filter ini.</div>
            <?php else: ?>
                <div class="table-responsive">
                    <table class="table table-hover align-middle mb-0">
                        <thead>
                        <tr>
                            <th>Slang</th>
                            <th>Komentar</th>
                            <th>Pelapor</th>
                            <th>Alasan</th>
                            <th>Deskripsi</th>
                            <th>Status</th>
                            <th>Tanggal</th>
                            <th>Aksi</th>
                        </tr>
                        </thead>
                        <tbody>
                        <?php foreach ($reports as $report): ?>
                            <tr>
                                <td>
                                    <a href="<?= e(slang_url((string) $report['slang_slug'])); ?>" target="_blank" rel="noopener noreferrer"><?= e((string) $report['slang_term']); ?></a>
                                </td>
                                <td>
                                    <div class="small"><?= e((string) $report['comment_text']); ?></div>
                                    <div class="mt-1">
                                        <span class="badge <?= $report['comment_status'] === 'hidden' ? 'badge-soft-secondary' : 'badge-soft-success'; ?>">
                                            <?= e($report['comment_status'] === 'hidden' ? 'Comment Hidden' : 'Comment Published'); ?>
                                        </span>
                                    </div>
                                </td>
                                <td><?= e((string) ($report['reporter_name'] ?? '-')); ?></td>
                                <td><?= e((string) $report['reason']); ?></td>
                                <td><?= e((string) ($report['description'] ?? '-')); ?></td>
                                <td>
                                    <span class="badge <?= e($statusBadge[$report['status']] ?? 'badge-soft-secondary'); ?>">
                                        <?= e((string) ucfirst($report['status'])); ?>
                                    </span>
                                </td>
                                <td>
                                    <div><?= e(format_date((string) $report['created_at'])); ?></div>
                                    <?php if (!empty($report['reviewed_at'])): ?>
                                        <div class="small text-muted">Reviewed: <?= e(format_date((string) $report['reviewed_at'])); ?></div>
                                    <?php endif; ?>
                                    <?php if (!empty($report['reviewer_name'])): ?>
                                        <div class="small text-muted">By: <?= e((string) $report['reviewer_name']); ?></div>
                                    <?php endif; ?>
                                </td>
                                <td>
                                    <div class="d-flex flex-wrap gap-1">
                                        <form method="post" action="comment_report_action.php" class="d-inline">
                                            <input type="hidden" name="csrf_token" value="<?= e(csrf_token()); ?>">
                                            <input type="hidden" name="report_id" value="<?= e((string) $report['id']); ?>">
                                            <input type="hidden" name="back_status" value="<?= e($statusFilter); ?>">
                                            <input type="hidden" name="action" value="mark_reviewed">
                                            <button type="submit" class="btn btn-sm btn-outline-primary">Mark reviewed</button>
                                        </form>

                                        <form method="post" action="comment_report_action.php" class="d-inline">
                                            <input type="hidden" name="csrf_token" value="<?= e(csrf_token()); ?>">
                                            <input type="hidden" name="report_id" value="<?= e((string) $report['id']); ?>">
                                            <input type="hidden" name="back_status" value="<?= e($statusFilter); ?>">
                                            <input type="hidden" name="action" value="close">
                                            <button type="submit" class="btn btn-sm btn-outline-success">Close</button>
                                        </form>

                                        <form method="post" action="comment_report_action.php" class="d-inline">
                                            <input type="hidden" name="csrf_token" value="<?= e(csrf_token()); ?>">
                                            <input type="hidden" name="report_id" value="<?= e((string) $report['id']); ?>">
                                            <input type="hidden" name="back_status" value="<?= e($statusFilter); ?>">
                                            <input type="hidden" name="action" value="hide_comment">
                                            <button type="submit" class="btn btn-sm btn-outline-danger">Hide comment</button>
                                        </form>

                                        <form method="post" action="comment_report_action.php" class="d-inline">
                                            <input type="hidden" name="csrf_token" value="<?= e(csrf_token()); ?>">
                                            <input type="hidden" name="report_id" value="<?= e((string) $report['id']); ?>">
                                            <input type="hidden" name="back_status" value="<?= e($statusFilter); ?>">
                                            <input type="hidden" name="action" value="delete_comment">
                                            <button type="submit" class="btn btn-sm btn-outline-secondary" onclick="return confirm('Hapus komentar ini dari tampilan publik?');">Delete comment</button>
                                        </form>
                                    </div>
                                </td>
                            </tr>
                        <?php endforeach; ?>
                        </tbody>
                    </table>
                </div>
            <?php endif; ?>
        </div>
    </div>
</main>
<?php require __DIR__ . '/../includes/footer.php'; ?>
