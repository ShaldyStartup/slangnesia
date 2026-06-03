<?php
declare(strict_types=1);

// Admin guard + shared helpers/database.
require_once __DIR__ . '/../includes/admin_check.php';
require_once __DIR__ . '/../config/database.php';
require_once __DIR__ . '/../config/helper.php';

$pageTitle = 'Dashboard Admin';

// Summary stats for quick dashboard scan.
$totalPublished = (int) $pdo->query("SELECT COUNT(*) FROM slang_terms WHERE status = 'published'")->fetchColumn();
$totalPending = (int) $pdo->query("SELECT COUNT(*) FROM slang_terms WHERE status = 'pending'")->fetchColumn();
$totalRejected = (int) $pdo->query("SELECT COUNT(*) FROM slang_terms WHERE status = 'rejected'")->fetchColumn();
$totalArchived = (int) $pdo->query("SELECT COUNT(*) FROM slang_terms WHERE status = 'archived'")->fetchColumn();
$totalUsers = (int) $pdo->query('SELECT COUNT(*) FROM users')->fetchColumn();
$totalActiveUsers = (int) $pdo->query("SELECT COUNT(*) FROM users WHERE status = 'active'")->fetchColumn();
$totalInactiveUsers = (int) $pdo->query("SELECT COUNT(*) FROM users WHERE status = 'inactive'")->fetchColumn();
$totalMutedUsers = (int) $pdo->query("SELECT COUNT(*) FROM users WHERE status = 'muted'")->fetchColumn();
$totalBannedUsers = (int) $pdo->query("SELECT COUNT(*) FROM users WHERE status = 'banned'")->fetchColumn();
$totalAdmins = (int) $pdo->query("SELECT COUNT(*) FROM users WHERE role = 'admin'")->fetchColumn();
$totalOpenReports = (int) $pdo->query("SELECT COUNT(*) FROM reports WHERE status = 'open'")->fetchColumn();
$totalOpenCommentReports = 0;
$commentReportsReady = true;
$canManageAdmins = false;
try {
    $totalOpenCommentReports = (int) $pdo->query("SELECT COUNT(*) FROM comment_reports WHERE status = 'open'")->fetchColumn();
} catch (Throwable $exception) {
    // Comment tables might not be migrated yet in some local setups.
    $commentReportsReady = false;
}

if (column_exists($pdo, 'users', 'is_primary_admin')) {
    $primaryStmt = $pdo->prepare('SELECT is_primary_admin FROM users WHERE id = ? LIMIT 1');
    $primaryStmt->execute([(int) current_user_id()]);
    $canManageAdmins = (bool) $primaryStmt->fetchColumn();
}

// Pending preview table shown directly on dashboard.
$pendingPreviewStmt = $pdo->query("
    SELECT st.id, st.term, st.sensitivity_level, st.confidence_level, st.created_at, c.name AS category_name, u.name AS submitter_name
    FROM slang_terms st
    LEFT JOIN categories c ON c.id = st.category_id
    LEFT JOIN users u ON u.id = st.created_by
    WHERE st.status = 'pending'
    ORDER BY st.created_at DESC
    LIMIT 5
");
$pendingPreview = $pendingPreviewStmt->fetchAll();

// Report preview is read-only here, management remains for later phase.
$reportPreviewStmt = $pdo->query("
    SELECT r.id, r.reason, r.created_at, st.term AS slang_term, u.name AS reporter_name
    FROM reports r
    LEFT JOIN slang_terms st ON st.id = r.slang_id
    LEFT JOIN users u ON u.id = r.user_id
    WHERE r.status = 'open'
    ORDER BY r.created_at DESC
    LIMIT 5
");
$reportPreview = $reportPreviewStmt->fetchAll();
?>
<?php require __DIR__ . '/../includes/header.php'; ?>
<?php require __DIR__ . '/../includes/navbar.php'; ?>
<main class="container py-5">
    <h1 class="h3 mb-4">Dashboard Admin</h1>

    <div class="row g-3 mb-4">
        <div class="col-sm-6 col-lg-4">
            <div class="card slang-card h-100">
                <div class="card-body">
                    <p class="text-muted mb-1">Published Slang</p>
                    <p class="h2 mb-0"><?= e((string) $totalPublished); ?></p>
                </div>
            </div>
        </div>
        <div class="col-sm-6 col-lg-4">
            <div class="card slang-card h-100">
                <div class="card-body">
                    <p class="text-muted mb-1">Pending Review</p>
                    <p class="h2 mb-0"><?= e((string) $totalPending); ?></p>
                </div>
            </div>
        </div>
        <div class="col-sm-6 col-lg-4">
            <div class="card slang-card h-100">
                <div class="card-body">
                    <p class="text-muted mb-1">Rejected Slang</p>
                    <p class="h2 mb-0"><?= e((string) $totalRejected); ?></p>
                </div>
            </div>
        </div>
        <div class="col-sm-6 col-lg-4">
            <div class="card slang-card h-100">
                <div class="card-body">
                    <p class="text-muted mb-1">Archived Slang</p>
                    <p class="h2 mb-0"><?= e((string) $totalArchived); ?></p>
                </div>
            </div>
        </div>
        <div class="col-sm-6 col-lg-4">
            <div class="card slang-card h-100">
                <div class="card-body">
                    <p class="text-muted mb-1">User Terdaftar</p>
                    <p class="h2 mb-2"><?= e((string) $totalUsers); ?></p>
                    <a href="user_list.php" class="btn btn-sm btn-outline-primary">Kelola pengguna</a>
                </div>
            </div>
        </div>
        <div class="col-sm-6 col-lg-4">
            <div class="card slang-card h-100">
                <div class="card-body">
                    <p class="text-muted mb-1">Report Terbuka</p>
                    <p class="h2 mb-0"><?= e((string) $totalOpenReports); ?></p>
                </div>
            </div>
        </div>
        <?php if ($commentReportsReady): ?>
            <div class="col-sm-6 col-lg-4">
                <div class="card slang-card h-100">
                    <div class="card-body">
                        <p class="text-muted mb-1">Comment Report Open</p>
                        <p class="h2 mb-2"><?= e((string) $totalOpenCommentReports); ?></p>
                        <a href="comment_reports.php" class="btn btn-sm btn-outline-primary">Kelola komentar</a>
                    </div>
                </div>
            </div>
        <?php endif; ?>
        <?php if ($canManageAdmins): ?>
            <div class="col-sm-6 col-lg-4">
                <div class="card slang-card h-100">
                    <div class="card-body">
                        <p class="text-muted mb-1">Administrator</p>
                        <p class="h2 mb-2"><?= e((string) $totalAdmins); ?></p>
                        <a href="admin_users.php" class="btn btn-sm btn-outline-primary">Kelola Administrator</a>
                    </div>
                </div>
            </div>
        <?php endif; ?>
        <div class="col-sm-6 col-lg-4">
            <div class="card slang-card h-100">
                <div class="card-body">
                    <p class="text-muted mb-1">Import Data</p>
                    <p class="h2 mb-2">CSV</p>
                    <a href="import_slang.php" class="btn btn-sm btn-outline-primary">Import slang</a>
                </div>
            </div>
        </div>
        <div class="col-sm-6 col-lg-4">
            <div class="card slang-card h-100">
                <div class="card-body">
                    <p class="text-muted mb-1">Statistik</p>
                    <p class="h2 mb-2">Live</p>
                    <a href="statistics.php" class="btn btn-sm btn-outline-primary">Lihat statistik</a>
                </div>
            </div>
        </div>
    </div>

    <section class="card surface-card mb-4">
        <div class="card-body">
            <div class="d-flex justify-content-between align-items-center mb-3">
                <h2 class="h5 mb-0">Status Pengguna</h2>
                <a href="user_list.php" class="btn btn-sm btn-outline-primary">Buka manajemen user</a>
            </div>
            <div class="row g-3">
                <div class="col-sm-6 col-lg-3"><div class="border rounded p-3 h-100"><div class="text-muted small mb-1">Active</div><div class="h4 mb-0"><?= e((string) $totalActiveUsers); ?></div></div></div>
                <div class="col-sm-6 col-lg-3"><div class="border rounded p-3 h-100"><div class="text-muted small mb-1">Inactive</div><div class="h4 mb-0"><?= e((string) $totalInactiveUsers); ?></div></div></div>
                <div class="col-sm-6 col-lg-3"><div class="border rounded p-3 h-100"><div class="text-muted small mb-1">Muted</div><div class="h4 mb-0"><?= e((string) $totalMutedUsers); ?></div></div></div>
                <div class="col-sm-6 col-lg-3"><div class="border rounded p-3 h-100"><div class="text-muted small mb-1">Banned</div><div class="h4 mb-0"><?= e((string) $totalBannedUsers); ?></div></div></div>
            </div>
        </div>
    </section>

    <section class="card surface-card mb-4">
        <div class="card-body">
            <div class="d-flex justify-content-between align-items-center mb-3">
                <h2 class="h5 mb-0">Slang menunggu review</h2>
                <a href="slang_pending.php" class="btn btn-sm btn-outline-primary">Lihat semua</a>
            </div>
            <?php if (!$pendingPreview): ?>
                <div class="alert alert-secondary mb-0">Tidak ada slang yang menunggu review.</div>
            <?php else: ?>
                <div class="table-responsive">
                    <table class="table table-hover align-middle mb-0">
                        <thead>
                        <tr>
                            <th>Kata</th>
                            <th>Kategori</th>
                            <th>Pengirim</th>
                            <th>Sensitivitas</th>
                            <th>Tanggal</th>
                            <th>Aksi</th>
                        </tr>
                        </thead>
                        <tbody>
                        <?php foreach ($pendingPreview as $row): ?>
                            <tr>
                                <td><?= e($row['term']); ?></td>
                                <td><?= e($row['category_name'] ?? '-'); ?></td>
                                <td><?= e($row['submitter_name'] ?? '-'); ?></td>
                                <td><span class="badge <?= e(badge_class('sensitivity', $row['sensitivity_level'])); ?>"><?= e(badge_label('sensitivity', $row['sensitivity_level'])); ?></span></td>
                                <td><?= e(format_date($row['created_at'])); ?></td>
                                <td><a class="btn btn-sm btn-outline-primary" href="slang_review.php?id=<?= e((string) $row['id']); ?>">Review</a></td>
                            </tr>
                        <?php endforeach; ?>
                        </tbody>
                    </table>
                </div>
            <?php endif; ?>
        </div>
    </section>

    <section class="card surface-card">
        <div class="card-body">
            <div class="d-flex justify-content-between align-items-center mb-3">
                <h2 class="h5 mb-0">Report terbuka (preview)</h2>
                <a href="report_list.php" class="btn btn-sm btn-outline-primary">Kelola report</a>
            </div>
            <?php if (!$reportPreview): ?>
                <div class="alert alert-secondary mb-0">Tidak ada laporan terbuka.</div>
            <?php else: ?>
                <div class="table-responsive">
                    <table class="table table-hover align-middle mb-0">
                        <thead>
                        <tr>
                            <th>Slang</th>
                            <th>Pelapor</th>
                            <th>Alasan</th>
                            <th>Tanggal</th>
                        </tr>
                        </thead>
                        <tbody>
                        <?php foreach ($reportPreview as $report): ?>
                            <tr>
                                <td><?= e($report['slang_term'] ?? '-'); ?></td>
                                <td><?= e($report['reporter_name'] ?? '-'); ?></td>
                                <td><?= e($report['reason']); ?></td>
                                <td><?= e(format_date($report['created_at'])); ?></td>
                            </tr>
                        <?php endforeach; ?>
                        </tbody>
                    </table>
                </div>
            <?php endif; ?>
        </div>
    </section>
</main>
<?php require __DIR__ . '/../includes/footer.php'; ?>
