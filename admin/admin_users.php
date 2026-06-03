<?php
declare(strict_types=1);

require_once __DIR__ . '/../includes/admin_check.php';
require_once __DIR__ . '/../config/database.php';
require_once __DIR__ . '/../config/helper.php';

$pageTitle = 'Kelola Administrator | Slangnesia';
$pageDescription = 'Kelola akun administrator Slangnesia.';
$errors = [];
$name = '';
$email = '';

if (!column_exists($pdo, 'users', 'is_primary_admin')) {
    http_response_code(500);
    $errors[] = 'Kolom is_primary_admin belum tersedia. Jalankan migration primary admin terlebih dahulu.';
}

$currentIsPrimaryAdmin = false;
if (!$errors) {
    $primaryStmt = $pdo->prepare('SELECT is_primary_admin FROM users WHERE id = ? LIMIT 1');
    $primaryStmt->execute([(int) current_user_id()]);
    $currentIsPrimaryAdmin = (bool) $primaryStmt->fetchColumn();
    if (!$currentIsPrimaryAdmin) {
        http_response_code(403);
        $errors[] = 'Hanya primary administrator yang dapat membuat admin baru.';
    }
}

if ($_SERVER['REQUEST_METHOD'] === 'POST' && !$errors) {
    if (!verify_csrf_token($_POST['csrf_token'] ?? null)) {
        $errors[] = 'Sesi form tidak valid. Silakan muat ulang halaman.';
    }

    $name = trim((string) ($_POST['name'] ?? ''));
    $email = trim((string) ($_POST['email'] ?? ''));
    $password = (string) ($_POST['password'] ?? '');
    $confirmPassword = (string) ($_POST['confirm_password'] ?? '');

    if ($name === '') {
        $errors[] = 'Nama wajib diisi.';
    }
    if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
        $errors[] = 'Email tidak valid.';
    }
    if (strlen($password) < 8) {
        $errors[] = 'Password minimal 8 karakter.';
    }
    if ($password !== $confirmPassword) {
        $errors[] = 'Konfirmasi password tidak sama.';
    }

    if (!$errors) {
        $emailStmt = $pdo->prepare('SELECT id FROM users WHERE email = ? LIMIT 1');
        $emailStmt->execute([$email]);
        if ($emailStmt->fetch()) {
            $errors[] = 'Email sudah digunakan.';
        }
    }

    if (!$errors) {
        $insertStmt = $pdo->prepare("
            INSERT INTO users (name, email, password, role, status, is_primary_admin)
            VALUES (?, ?, ?, 'admin', 'active', 0)
        ");
        $insertStmt->execute([
            $name,
            $email,
            password_hash($password, PASSWORD_DEFAULT),
        ]);

        $_SESSION['flash_success'] = 'Administrator baru berhasil dibuat.';
        redirect('/admin/admin_users.php');
    }
}

$adminListStmt = $pdo->query("
    SELECT id, name, email, role, status, is_primary_admin, created_at
    FROM users
    WHERE role = 'admin'
    ORDER BY is_primary_admin DESC, created_at ASC, id ASC
");
$admins = $adminListStmt->fetchAll();
?>
<?php require __DIR__ . '/../includes/header.php'; ?>
<?php require __DIR__ . '/../includes/navbar.php'; ?>
<main class="container py-5">
    <?php $successMessage = $_SESSION['flash_success'] ?? null; unset($_SESSION['flash_success']); ?>
    <?php if ($successMessage): ?>
        <div class="alert alert-success"><?= e($successMessage); ?></div>
    <?php endif; ?>

    <?php foreach ($errors as $error): ?>
        <div class="alert alert-danger"><?= e($error); ?></div>
    <?php endforeach; ?>

    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h1 class="h3 mb-1">Kelola Administrator</h1>
            <p class="text-muted mb-0">Primary administrator dapat membuat akun admin baru tanpa edit database manual.</p>
        </div>
        <a href="dashboard.php" class="btn btn-outline-secondary btn-sm">Kembali ke Dashboard</a>
    </div>

    <?php if ($currentIsPrimaryAdmin): ?>
        <section class="card surface-card mb-4">
            <div class="card-body">
                <h2 class="h5 mb-3">Buat admin baru</h2>
                <form method="post" class="row g-3">
                    <input type="hidden" name="csrf_token" value="<?= e(csrf_token()); ?>">
                    <div class="col-md-6">
                        <label class="form-label">Nama</label>
                        <input type="text" name="name" class="form-control" value="<?= e($name); ?>" required>
                    </div>
                    <div class="col-md-6">
                        <label class="form-label">Email</label>
                        <input type="email" name="email" class="form-control" value="<?= e($email); ?>" required>
                    </div>
                    <div class="col-md-6">
                        <label class="form-label">Password</label>
                        <input type="password" name="password" class="form-control" required>
                    </div>
                    <div class="col-md-6">
                        <label class="form-label">Konfirmasi Password</label>
                        <input type="password" name="confirm_password" class="form-control" required>
                    </div>
                    <div class="col-12">
                        <button type="submit" class="btn btn-primary">Buat Administrator</button>
                    </div>
                </form>
            </div>
        </section>
    <?php endif; ?>

    <section class="card surface-card">
        <div class="card-body">
            <h2 class="h5 mb-3">Daftar administrator</h2>
            <?php if (!$admins): ?>
                <div class="alert alert-secondary mb-0">Belum ada administrator yang terdaftar.</div>
            <?php else: ?>
                <div class="table-responsive">
                    <table class="table table-hover align-middle mb-0">
                        <thead>
                        <tr>
                            <th>Nama</th>
                            <th>Email</th>
                            <th>Role</th>
                            <th>Status</th>
                            <th>Primary</th>
                        </tr>
                        </thead>
                        <tbody>
                        <?php foreach ($admins as $admin): ?>
                            <tr>
                                <td><?= e((string) $admin['name']); ?></td>
                                <td><?= e((string) $admin['email']); ?></td>
                                <td><?= e((string) $admin['role']); ?></td>
                                <td><span class="badge <?= e((string) ($admin['status'] === 'active' ? 'badge-soft-success' : 'badge-soft-warning')); ?>"><?= e((string) ucfirst($admin['status'])); ?></span></td>
                                <td>
                                    <?php if (!empty($admin['is_primary_admin'])): ?>
                                        <span class="badge badge-soft-primary">Primary Admin</span>
                                    <?php else: ?>
                                        <span class="text-muted small">No</span>
                                    <?php endif; ?>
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
