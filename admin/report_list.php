<?php
declare(strict_types=1);

// Admin-only report management page for Phase 4 trust & safety.
require_once __DIR__ . '/../includes/admin_check.php';
require_once __DIR__ . '/../config/database.php';
require_once __DIR__ . '/../config/helper.php';

$pageTitle = 'Report List';
$errors = [];

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    if (!verify_csrf_token($_POST['csrf_token'] ?? null)) {
        $errors[] = 'Sesi form tidak valid. Silakan muat ulang halaman.';
    } else {
        $reportId = (int) ($_POST['report_id'] ?? 0);
        $action = (string) ($_POST['action'] ?? '');

        $reportStmt = $pdo->prepare('SELECT id, slang_id, status FROM reports WHERE id = ? LIMIT 1');
        $reportStmt->execute([$reportId]);
        $report = $reportStmt->fetch();

        if (!$report) {
            $errors[] = 'Report tidak ditemukan.';
        } elseif ($action === 'mark_reviewed') {
            $updateStmt = $pdo->prepare("UPDATE reports SET status = 'reviewed', reviewed_by = ?, reviewed_at = NOW() WHERE id = ?");
            $updateStmt->execute([(int) current_user_id(), $reportId]);
            $_SESSION['flash_report_admin'] = 'Report ditandai sebagai reviewed.';
            redirect('/admin/report_list.php');
        } elseif ($action === 'close') {
            $updateStmt = $pdo->prepare("UPDATE reports SET status = 'closed', reviewed_by = ?, reviewed_at = NOW() WHERE id = ?");
            $updateStmt->execute([(int) current_user_id(), $reportId]);
            $_SESSION['flash_report_admin'] = 'Report berhasil ditutup.';
            redirect('/admin/report_list.php');
        } elseif ($action === 'archive_slang') {
            // Archive slang and close this report in one transaction.
            $pdo->beginTransaction();
            try {
                $archiveStmt = $pdo->prepare("UPDATE slang_terms SET status = 'archived', updated_at = NOW() WHERE id = ?");
                $archiveStmt->execute([(int) $report['slang_id']]);

                $closeStmt = $pdo->prepare("UPDATE reports SET status = 'closed', reviewed_by = ?, reviewed_at = NOW() WHERE id = ?");
                $closeStmt->execute([(int) current_user_id(), $reportId]);

                $pdo->commit();
                $_SESSION['flash_report_admin'] = 'Slang diarsipkan dan report ditutup.';
                redirect('/admin/report_list.php');
            } catch (Throwable $e) {
                $pdo->rollBack();
                $errors[] = 'Gagal mengarsipkan slang.';
            }
        } else {
            $errors[] = 'Aksi report tidak valid.';
        }
    }
}

$reportListStmt = $pdo->query("
    SELECT r.id, r.reason, r.description, r.status, r.created_at, r.reviewed_at,
           st.id AS slang_id, st.term AS slang_term, st.slug AS slang_slug,
           u.name AS reporter_name, rv.name AS reviewer_name
    FROM reports r
    LEFT JOIN slang_terms st ON st.id = r.slang_id
    LEFT JOIN users u ON u.id = r.user_id
    LEFT JOIN users rv ON rv.id = r.reviewed_by
    ORDER BY
        CASE r.status
            WHEN 'open' THEN 1
            WHEN 'reviewed' THEN 2
            ELSE 3
        END,
        r.created_at DESC
");
$reports = $reportListStmt->fetchAll();
?>
<?php require __DIR__ . '/../includes/header.php'; ?>
<?php require __DIR__ . '/../includes/navbar.php'; ?>
<main class="container py-5">
    <?php $successMessage = $_SESSION['flash_report_admin'] ?? null; unset($_SESSION['flash_report_admin']); ?>
    <?php if ($successMessage): ?>
        <div class="alert alert-success"><?= e($successMessage); ?></div>
    <?php endif; ?>

    <?php if ($errors): ?>
        <div class="alert alert-danger">
            <ul class="mb-0">
                <?php foreach ($errors as $error): ?>
                    <li><?= e($error); ?></li>
                <?php endforeach; ?>
            </ul>
        </div>
    <?php endif; ?>

    <div class="d-flex justify-content-between align-items-center mb-3">
        <h1 class="h3 mb-0">Report List</h1>
        <a href="dashboard.php" class="btn btn-outline-secondary btn-sm">Kembali ke Dashboard</a>
    </div>

    <div class="card surface-card">
        <div class="card-body">
            <?php if (!$reports): ?>
                <div class="alert alert-secondary mb-0">Tidak ada laporan terbuka.</div>
            <?php else: ?>
                <div class="table-responsive">
                    <table class="table table-hover align-middle mb-0">
                        <thead>
                        <tr>
                            <th>Slang</th>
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
                                    <?php if (!empty($report['slang_slug'])): ?>
                                        <a href="<?= e(slang_url((string) $report['slang_slug'])); ?>" target="_blank"><?= e((string) $report['slang_term']); ?></a>
                                    <?php else: ?>
                                        -
                                    <?php endif; ?>
                                </td>
                                <td><?= e((string) ($report['reporter_name'] ?? '-')); ?></td>
                                <td><?= e((string) $report['reason']); ?></td>
                                <td><?= e((string) ($report['description'] ?? '-')); ?></td>
                                <td>
                                    <span class="badge <?= e($report['status'] === 'open' ? 'badge-soft-warning' : ($report['status'] === 'reviewed' ? 'badge-soft-primary' : 'badge-soft-success')); ?>">
                                        <?= e((string) ucfirst($report['status'])); ?>
                                    </span>
                                </td>
                                <td><?= e(format_date((string) $report['created_at'])); ?></td>
                                <td>
                                    <div class="d-flex flex-wrap gap-1">
                                        <form method="post" class="d-inline">
                                            <input type="hidden" name="csrf_token" value="<?= e(csrf_token()); ?>">
                                            <input type="hidden" name="report_id" value="<?= e((string) $report['id']); ?>">
                                            <input type="hidden" name="action" value="mark_reviewed">
                                            <button type="submit" class="btn btn-sm btn-outline-primary">Mark reviewed</button>
                                        </form>
                                        <form method="post" class="d-inline">
                                            <input type="hidden" name="csrf_token" value="<?= e(csrf_token()); ?>">
                                            <input type="hidden" name="report_id" value="<?= e((string) $report['id']); ?>">
                                            <input type="hidden" name="action" value="close">
                                            <button type="submit" class="btn btn-sm btn-outline-success">Close</button>
                                        </form>
                                        <form method="post" class="d-inline">
                                            <input type="hidden" name="csrf_token" value="<?= e(csrf_token()); ?>">
                                            <input type="hidden" name="report_id" value="<?= e((string) $report['id']); ?>">
                                            <input type="hidden" name="action" value="archive_slang">
                                            <button type="submit" class="btn btn-sm btn-outline-danger">Archive slang</button>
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
