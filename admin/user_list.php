<?php
declare(strict_types=1);

// Admin list page for searching and filtering users without exposing password data.
require_once __DIR__ . '/../includes/admin_check.php';
require_once __DIR__ . '/../config/database.php';
require_once __DIR__ . '/../config/helper.php';

sync_current_user_session($pdo);

$pageTitle = 'Manajemen Pengguna | Slangnesia';
$pageDescription = 'Kelola akun pengguna Slangnesia.';
$statusOptions = [
    '' => 'Semua status',
    'active' => 'Active',
    'inactive' => 'Inactive',
    'muted' => 'Muted',
    'banned' => 'Banned',
];

$query = trim((string) ($_GET['q'] ?? ''));
$statusFilter = (string) ($_GET['status'] ?? '');
if (!array_key_exists($statusFilter, $statusOptions)) {
    $statusFilter = '';
}

// Build the user query incrementally so optional filters stay prepared-statement safe.
$selectFields = 'id, name, email, role, status, created_at';
foreach (['username', 'phone', 'profile_picture', 'avatar_url', 'last_login_at'] as $optionalField) {
    if (column_exists($pdo, 'users', $optionalField)) {
        $selectFields .= ', ' . $optionalField;
    }
}
if (column_exists($pdo, 'users', 'is_primary_admin')) {
    $selectFields .= ', is_primary_admin';
}

$sql = "SELECT {$selectFields} FROM users WHERE 1=1";
$params = [];
if ($query !== '') {
    $sql .= ' AND (name LIKE ? OR email LIKE ?)';
    $params[] = '%' . $query . '%';
    $params[] = '%' . $query . '%';
}
if ($statusFilter !== '') {
    $sql .= ' AND status = ?';
    $params[] = $statusFilter;
}
$sql .= ' ORDER BY created_at DESC, id DESC';

$userStmt = $pdo->prepare($sql);
$userStmt->execute($params);
$users = $userStmt->fetchAll();

// Summary cards make status distribution visible at a glance for admin review.
$summaryCounts = [
    'total' => (int) $pdo->query('SELECT COUNT(*) FROM users')->fetchColumn(),
    'active' => 0,
    'inactive' => 0,
    'muted' => 0,
    'banned' => 0,
];
$summaryStmt = $pdo->query('SELECT status, COUNT(*) AS total_count FROM users GROUP BY status');
foreach ($summaryStmt as $row) {
    $statusKey = (string) $row['status'];
    if (array_key_exists($statusKey, $summaryCounts)) {
        $summaryCounts[$statusKey] = (int) $row['total_count'];
    }
}

$successMessage = $_SESSION['flash_success'] ?? null;
$errorMessage = $_SESSION['flash_error'] ?? null;
unset($_SESSION['flash_success'], $_SESSION['flash_error']);
?>
<?php require __DIR__ . '/../includes/header.php'; ?>
<?php require __DIR__ . '/../includes/navbar.php'; ?>
<main class="container py-5">
    <div class="d-flex flex-column flex-lg-row justify-content-between align-items-lg-center gap-3 mb-4">
        <div>
            <h1 class="h3 mb-1">Manajemen Pengguna</h1>
            <p class="text-muted mb-0">Lihat, cari, dan ubah status akun pengguna Slangnesia.</p>
        </div>
        <div class="d-flex flex-wrap gap-2">
            <a href="statistics.php" class="btn btn-outline-primary">Lihat Statistik</a>
            <a href="user_form.php" class="btn btn-primary">Buat Pengguna</a>
        </div>
    </div>

    <?php if ($successMessage): ?>
        <div class="alert alert-success"><?= e($successMessage); ?></div>
    <?php endif; ?>
    <?php if ($errorMessage): ?>
        <div class="alert alert-danger"><?= e($errorMessage); ?></div>
    <?php endif; ?>

    <div class="row g-3 mb-4">
        <div class="col-sm-6 col-lg-2">
            <div class="card slang-card h-100"><div class="card-body"><div class="text-muted small mb-1">Total User</div><div class="h3 mb-0"><?= e((string) $summaryCounts['total']); ?></div></div></div>
        </div>
        <div class="col-sm-6 col-lg-2">
            <div class="card slang-card h-100"><div class="card-body"><div class="text-muted small mb-1">Active</div><div class="h3 mb-0"><?= e((string) $summaryCounts['active']); ?></div></div></div>
        </div>
        <div class="col-sm-6 col-lg-2">
            <div class="card slang-card h-100"><div class="card-body"><div class="text-muted small mb-1">Inactive</div><div class="h3 mb-0"><?= e((string) $summaryCounts['inactive']); ?></div></div></div>
        </div>
        <div class="col-sm-6 col-lg-2">
            <div class="card slang-card h-100"><div class="card-body"><div class="text-muted small mb-1">Muted</div><div class="h3 mb-0"><?= e((string) $summaryCounts['muted']); ?></div></div></div>
        </div>
        <div class="col-sm-6 col-lg-2">
            <div class="card slang-card h-100"><div class="card-body"><div class="text-muted small mb-1">Banned</div><div class="h3 mb-0"><?= e((string) $summaryCounts['banned']); ?></div></div></div>
        </div>
    </div>

    <section class="card surface-card mb-4">
        <div class="card-body">
            <form method="get" class="row g-3 align-items-end">
                <div class="col-md-6">
                    <label class="form-label">Cari nama atau email</label>
                    <input type="text" name="q" class="form-control" value="<?= e($query); ?>">
                </div>
                <div class="col-md-3">
                    <label class="form-label">Filter status</label>
                    <select name="status" class="form-select">
                        <?php foreach ($statusOptions as $value => $label): ?>
                            <option value="<?= e($value); ?>"<?= $statusFilter === $value ? ' selected' : ''; ?>><?= e($label); ?></option>
                        <?php endforeach; ?>
                    </select>
                </div>
                <div class="col-md-3 d-flex gap-2">
                    <button type="submit" class="btn btn-primary flex-grow-1">Terapkan</button>
                    <a href="user_list.php" class="btn btn-outline-secondary">Reset</a>
                </div>
            </form>
        </div>
    </section>

    <section class="card surface-card">
        <div class="card-body">
            <?php if (!$users): ?>
                <div class="alert alert-secondary mb-0">Tidak ada pengguna yang cocok dengan filter saat ini.</div>
            <?php else: ?>
                <div class="table-responsive">
                    <table class="table table-hover align-middle mb-0">
                        <thead>
                        <tr>
                            <th>ID</th>
                            <th>Profil</th>
                            <th>Nama</th>
                            <th>Email</th>
                            <th>Role</th>
                            <th>Status</th>
                            <th>Dibuat</th>
                            <th>Login terakhir</th>
                            <th>Aksi</th>
                        </tr>
                        </thead>
                        <tbody>
                        <?php foreach ($users as $user): ?>
                            <?php $userImage = profile_picture_url((string) ($user['profile_picture'] ?? ($user['avatar_url'] ?? ''))); ?>
                            <tr>
                                <td><?= e((string) $user['id']); ?></td>
                                <td>
                                    <?php if ($userImage !== ''): ?>
                                        <img src="<?= e($userImage); ?>" alt="<?= e(user_display_name($user)); ?>" class="profile-avatar-thumb">
                                    <?php else: ?>
                                        <div class="profile-avatar-placeholder profile-avatar-thumb"><?= e(strtoupper(substr(user_display_name($user), 0, 1))); ?></div>
                                    <?php endif; ?>
                                </td>
                                <td>
                                    <div class="fw-semibold"><?= e(user_display_name($user)); ?></div>
                                    <?php if (!empty($user['is_primary_admin'])): ?>
                                        <div class="small text-muted">Primary admin</div>
                                    <?php elseif (!empty($user['username'])): ?>
                                        <div class="small text-muted">@<?= e((string) $user['username']); ?></div>
                                    <?php endif; ?>
                                </td>
                                <td><?= e((string) $user['email']); ?></td>
                                <td><?= e(ucfirst((string) $user['role'])); ?></td>
                                <td><span class="badge <?= e(badge_class('status', (string) $user['status'])); ?>"><?= e(badge_label('status', (string) $user['status'])); ?></span></td>
                                <td><?= e(format_date((string) $user['created_at'])); ?></td>
                                <td><?= e(format_date((string) ($user['last_login_at'] ?? ''))); ?></td>
                                <td>
                                    <div class="d-flex flex-wrap gap-2">
                                        <a href="user_detail.php?id=<?= e((string) $user['id']); ?>" class="btn btn-sm btn-outline-primary">View</a>
                                        <a href="user_form.php?id=<?= e((string) $user['id']); ?>" class="btn btn-sm btn-outline-secondary">Edit</a>
                                        <?php if ((int) $user['id'] !== (int) current_user_id()): ?>
                                            <form method="post" action="user_action.php" class="d-inline">
                                                <input type="hidden" name="csrf_token" value="<?= e(csrf_token()); ?>">
                                                <input type="hidden" name="user_id" value="<?= e((string) $user['id']); ?>">
                                                <input type="hidden" name="return_to" value="/admin/user_list.php">
                                                <?php if ($user['status'] !== 'active'): ?>
                                                    <button type="submit" name="action" value="activate" class="btn btn-sm btn-success">Activate</button>
                                                <?php endif; ?>
                                                <?php if ($user['status'] !== 'inactive'): ?>
                                                    <button type="submit" name="action" value="deactivate" class="btn btn-sm btn-outline-secondary">Deactivate</button>
                                                <?php endif; ?>
                                                <?php if ($user['status'] !== 'muted'): ?>
                                                    <button type="submit" name="action" value="mute" class="btn btn-sm btn-outline-warning">Mute</button>
                                                <?php endif; ?>
                                                <?php if ($user['status'] !== 'banned'): ?>
                                                    <button type="submit" name="action" value="ban" class="btn btn-sm btn-outline-danger">Ban</button>
                                                <?php endif; ?>
                                            </form>
                                        <?php else: ?>
                                            <span class="small text-muted">Akun Anda</span>
                                        <?php endif; ?>
                                    </div>
                                </td>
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
