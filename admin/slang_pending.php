<?php
declare(strict_types=1);

// Admin-only page listing all pending submissions.
require_once __DIR__ . '/../includes/admin_check.php';
require_once __DIR__ . '/../config/database.php';
require_once __DIR__ . '/../config/helper.php';

$pageTitle = 'Slang Pending';

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    if (!verify_csrf_token($_POST['csrf_token'] ?? null)) {
        $_SESSION['flash_error'] = 'Sesi form tidak valid. Silakan muat ulang halaman.';
        redirect('/admin/slang_pending.php');
    }

    $action = (string) ($_POST['action'] ?? '');
    $slangId = (int) ($_POST['slang_id'] ?? 0);

    if ($action !== 'delete' || $slangId <= 0) {
        $_SESSION['flash_error'] = 'Aksi tidak valid.';
        redirect('/admin/slang_pending.php');
    }

    // Quick-delete is restricted to pending entries only.
    $deleteStmt = $pdo->prepare("DELETE FROM slang_terms WHERE id = ? AND status = 'pending' LIMIT 1");
    $deleteStmt->execute([$slangId]);

    if ($deleteStmt->rowCount() > 0) {
        $_SESSION['flash_success'] = 'Entry pending berhasil dihapus.';
    } else {
        $_SESSION['flash_error'] = 'Entry tidak ditemukan atau statusnya sudah berubah.';
    }

    redirect('/admin/slang_pending.php');
}

$pendingStmt = $pdo->query("
    SELECT st.id, st.term, st.sensitivity_level, st.confidence_level, st.created_at, c.name AS category_name, u.name AS submitter_name
    FROM slang_terms st
    LEFT JOIN categories c ON c.id = st.category_id
    LEFT JOIN users u ON u.id = st.created_by
    WHERE st.status = 'pending'
    ORDER BY st.created_at DESC
");
$pendingRows = $pendingStmt->fetchAll();
?>
<?php require __DIR__ . '/../includes/header.php'; ?>
<?php require __DIR__ . '/../includes/navbar.php'; ?>
<main class="container py-5">
    <?php $successMessage = $_SESSION['flash_success'] ?? null; unset($_SESSION['flash_success']); ?>
    <?php $errorMessage = $_SESSION['flash_error'] ?? null; unset($_SESSION['flash_error']); ?>
    <?php if ($successMessage): ?>
        <div class="alert alert-success"><?= e($successMessage); ?></div>
    <?php endif; ?>
    <?php if ($errorMessage): ?>
        <div class="alert alert-danger"><?= e($errorMessage); ?></div>
    <?php endif; ?>

    <div class="d-flex justify-content-between align-items-center mb-3">
        <h1 class="h3 mb-0">Menunggu Review</h1>
        <a href="dashboard.php" class="btn btn-outline-secondary btn-sm">Kembali ke Dashboard</a>
    </div>

    <div class="card surface-card">
        <div class="card-body">
            <?php if (!$pendingRows): ?>
                <div class="alert alert-secondary mb-0">Tidak ada slang yang menunggu review.</div>
            <?php else: ?>
                <div class="table-responsive">
                    <table class="table table-hover align-middle mb-0">
                        <thead>
                        <tr>
                            <th>Kata</th>
                            <th>Kategori</th>
                            <th>Pengirim</th>
                            <th>Tanggal submit</th>
                            <th>Sensitivitas</th>
                            <th>Confidence</th>
                            <th>Aksi</th>
                        </tr>
                        </thead>
                        <tbody>
                        <?php foreach ($pendingRows as $row): ?>
                            <tr>
                                <td><?= e($row['term']); ?></td>
                                <td><?= e($row['category_name'] ?? '-'); ?></td>
                                <td><?= e($row['submitter_name'] ?? '-'); ?></td>
                                <td><?= e(format_date($row['created_at'])); ?></td>
                                <td><span class="badge <?= e(badge_class('sensitivity', $row['sensitivity_level'])); ?>"><?= e(badge_label('sensitivity', $row['sensitivity_level'])); ?></span></td>
                                <td><span class="badge <?= e(badge_class('confidence', $row['confidence_level'])); ?>"><?= e(badge_label('confidence', $row['confidence_level'])); ?></span></td>
                                <td>
                                    <div class="d-flex flex-wrap gap-1">
                                        <a class="btn btn-sm btn-outline-primary" href="slang_review.php?id=<?= e((string) $row['id']); ?>">Review</a>
                                        <form method="post" class="d-inline" onsubmit="return confirm('Yakin ingin menghapus entry pending ini? Aksi ini tidak bisa dibatalkan.');">
                                            <input type="hidden" name="csrf_token" value="<?= e(csrf_token()); ?>">
                                            <input type="hidden" name="action" value="delete">
                                            <input type="hidden" name="slang_id" value="<?= e((string) $row['id']); ?>">
                                            <button type="submit" class="btn btn-sm btn-outline-danger">Hapus</button>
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
