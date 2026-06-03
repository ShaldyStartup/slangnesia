<?php
declare(strict_types=1);

// User create/edit form keeps admin management in one place without exposing hashes.
require_once __DIR__ . '/../includes/admin_check.php';
require_once __DIR__ . '/../config/database.php';
require_once __DIR__ . '/../config/helper.php';

sync_current_user_session($pdo);

$userId = (int) ($_GET['id'] ?? 0);
$isEdit = $userId > 0;
$pageTitle = $isEdit ? 'Edit Pengguna | Slangnesia' : 'Buat Pengguna | Slangnesia';
$pageDescription = 'Form admin untuk mengelola akun pengguna.';
$errors = [];
$statusOptions = [
    'active' => 'Active',
    'inactive' => 'Inactive',
    'muted' => 'Muted',
    'banned' => 'Banned',
];

$user = null;
if ($isEdit) {
    $selectFields = 'id, name, email, role, status';
    foreach (['username', 'phone', 'contact_info', 'bio', 'muted_until', 'banned_reason'] as $optionalField) {
        if (column_exists($pdo, 'users', $optionalField)) {
            $selectFields .= ', ' . $optionalField;
        }
    }
    if (column_exists($pdo, 'users', 'is_primary_admin')) {
        $selectFields .= ', is_primary_admin';
    }

    $userStmt = $pdo->prepare("SELECT {$selectFields} FROM users WHERE id = ? LIMIT 1");
    $userStmt->execute([$userId]);
    $user = $userStmt->fetch();

    if (!$user) {
        $_SESSION['flash_error'] = 'Pengguna tidak ditemukan.';
        redirect('/admin/user_list.php');
    }

    if (!is_primary_admin() && !empty($user['is_primary_admin'])) {
        http_response_code(403);
        exit('403 Forbidden');
    }
}

$formData = [
    'name' => (string) ($user['name'] ?? ''),
    'email' => (string) ($user['email'] ?? ''),
    'username' => (string) ($user['username'] ?? ''),
    'phone' => (string) ($user['phone'] ?? ''),
    'contact_info' => (string) ($user['contact_info'] ?? ''),
    'bio' => (string) ($user['bio'] ?? ''),
    'status' => (string) ($user['status'] ?? 'active'),
    'muted_until' => (string) ($user['muted_until'] ?? ''),
    'banned_reason' => (string) ($user['banned_reason'] ?? ''),
];

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    if (!verify_csrf_token($_POST['csrf_token'] ?? null)) {
        $errors[] = 'Sesi form tidak valid. Silakan muat ulang halaman.';
    }

    $formData['name'] = trim((string) ($_POST['name'] ?? ''));
    $formData['email'] = trim((string) ($_POST['email'] ?? ''));
    $formData['username'] = trim((string) ($_POST['username'] ?? ''));
    $formData['phone'] = trim((string) ($_POST['phone'] ?? ''));
    $formData['contact_info'] = trim((string) ($_POST['contact_info'] ?? ''));
    $formData['bio'] = trim((string) ($_POST['bio'] ?? ''));
    $formData['status'] = (string) ($_POST['status'] ?? 'active');
    $formData['muted_until'] = trim((string) ($_POST['muted_until'] ?? ''));
    $formData['banned_reason'] = trim((string) ($_POST['banned_reason'] ?? ''));
    $newPassword = (string) ($_POST['new_password'] ?? '');

    if ($formData['name'] === '') {
        $errors[] = 'Nama wajib diisi.';
    }
    if (!filter_var($formData['email'], FILTER_VALIDATE_EMAIL)) {
        $errors[] = 'Email tidak valid.';
    }
    if (!array_key_exists($formData['status'], $statusOptions)) {
        $errors[] = 'Status pengguna tidak valid.';
    }
    if (function_exists('mb_strlen') && mb_strlen($formData['bio']) > 1000) {
        $errors[] = 'Bio maksimal 1000 karakter.';
    }
    if ($newPassword !== '' && strlen($newPassword) < 8) {
        $errors[] = 'Password baru minimal 8 karakter.';
    }

    if ($isEdit && (int) current_user_id() === $userId && in_array($formData['status'], ['inactive', 'muted', 'banned'], true)) {
        $errors[] = 'Anda tidak dapat mengubah akun Anda sendiri menjadi inactive, muted, atau banned.';
    }

    if (!$errors) {
        $emailStmt = $pdo->prepare('SELECT id FROM users WHERE email = ? AND id != ? LIMIT 1');
        $emailStmt->execute([$formData['email'], $isEdit ? $userId : 0]);
        if ($emailStmt->fetch()) {
            $errors[] = 'Email sudah digunakan.';
        }
    }

    if (!$errors && $formData['username'] !== '' && column_exists($pdo, 'users', 'username')) {
        $usernameStmt = $pdo->prepare('SELECT id FROM users WHERE username = ? AND id != ? LIMIT 1');
        $usernameStmt->execute([$formData['username'], $isEdit ? $userId : 0]);
        if ($usernameStmt->fetch()) {
            $errors[] = 'Username sudah digunakan.';
        }
    }

    if (!$errors) {
        if ($isEdit) {
            $updateColumns = ['name = ?', 'email = ?', 'status = ?'];
            $updateValues = [$formData['name'], $formData['email'], $formData['status']];

            if (column_exists($pdo, 'users', 'username')) {
                $updateColumns[] = 'username = ?';
                $updateValues[] = $formData['username'] !== '' ? $formData['username'] : null;
            }
            if (column_exists($pdo, 'users', 'phone')) {
                $updateColumns[] = 'phone = ?';
                $updateValues[] = $formData['phone'] !== '' ? $formData['phone'] : null;
            }
            if (column_exists($pdo, 'users', 'contact_info')) {
                $updateColumns[] = 'contact_info = ?';
                $updateValues[] = $formData['contact_info'] !== '' ? $formData['contact_info'] : null;
            }
            if (column_exists($pdo, 'users', 'bio')) {
                $updateColumns[] = 'bio = ?';
                $updateValues[] = $formData['bio'] !== '' ? $formData['bio'] : null;
            }
            if (column_exists($pdo, 'users', 'muted_until')) {
                $updateColumns[] = 'muted_until = ?';
                $updateValues[] = $formData['status'] === 'muted' && $formData['muted_until'] !== '' ? $formData['muted_until'] : null;
            }
            if (column_exists($pdo, 'users', 'banned_reason')) {
                $updateColumns[] = 'banned_reason = ?';
                $updateValues[] = $formData['status'] === 'banned' && $formData['banned_reason'] !== '' ? $formData['banned_reason'] : null;
            }
            if ($newPassword !== '') {
                $updateColumns[] = 'password = ?';
                $updateValues[] = password_hash($newPassword, PASSWORD_DEFAULT);
            }
            if (column_exists($pdo, 'users', 'updated_at')) {
                $updateColumns[] = 'updated_at = NOW()';
            }

            $updateValues[] = $userId;
            $updateStmt = $pdo->prepare('UPDATE users SET ' . implode(', ', $updateColumns) . ' WHERE id = ?');
            $updateStmt->execute($updateValues);

            $_SESSION['flash_success'] = 'Data pengguna berhasil diperbarui.';
            redirect('/admin/user_detail.php?id=' . $userId);
        } else {
            $insertColumns = ['name', 'email', 'password', 'role', 'status'];
            $insertValues = ['?', '?', '?', "'user'", '?'];
            $insertParams = [$formData['name'], $formData['email'], password_hash($newPassword !== '' ? $newPassword : bin2hex(random_bytes(8)), PASSWORD_DEFAULT), $formData['status']];

            if (column_exists($pdo, 'users', 'username')) {
                $insertColumns[] = 'username';
                $insertValues[] = '?';
                $insertParams[] = $formData['username'] !== '' ? $formData['username'] : null;
            }
            if (column_exists($pdo, 'users', 'phone')) {
                $insertColumns[] = 'phone';
                $insertValues[] = '?';
                $insertParams[] = $formData['phone'] !== '' ? $formData['phone'] : null;
            }
            if (column_exists($pdo, 'users', 'contact_info')) {
                $insertColumns[] = 'contact_info';
                $insertValues[] = '?';
                $insertParams[] = $formData['contact_info'] !== '' ? $formData['contact_info'] : null;
            }
            if (column_exists($pdo, 'users', 'bio')) {
                $insertColumns[] = 'bio';
                $insertValues[] = '?';
                $insertParams[] = $formData['bio'] !== '' ? $formData['bio'] : null;
            }
            if (column_exists($pdo, 'users', 'muted_until')) {
                $insertColumns[] = 'muted_until';
                $insertValues[] = '?';
                $insertParams[] = $formData['status'] === 'muted' && $formData['muted_until'] !== '' ? $formData['muted_until'] : null;
            }
            if (column_exists($pdo, 'users', 'banned_reason')) {
                $insertColumns[] = 'banned_reason';
                $insertValues[] = '?';
                $insertParams[] = $formData['status'] === 'banned' && $formData['banned_reason'] !== '' ? $formData['banned_reason'] : null;
            }

            $insertStmt = $pdo->prepare('INSERT INTO users (' . implode(', ', $insertColumns) . ') VALUES (' . implode(', ', $insertValues) . ')');
            $insertStmt->execute($insertParams);

            $_SESSION['flash_success'] = 'Pengguna baru berhasil dibuat.';
            redirect('/admin/user_detail.php?id=' . (int) $pdo->lastInsertId());
        }
    }
}
?>
<?php require __DIR__ . '/../includes/header.php'; ?>
<?php require __DIR__ . '/../includes/navbar.php'; ?>
<main class="container py-5" style="max-width: 980px;">
    <div class="d-flex flex-column flex-lg-row justify-content-between align-items-lg-center gap-3 mb-4">
        <div>
            <h1 class="h3 mb-1"><?= e($isEdit ? 'Edit Pengguna' : 'Buat Pengguna Baru'); ?></h1>
            <p class="text-muted mb-0">Kelola field aman pengguna tanpa mengekspos password hash.</p>
        </div>
        <a href="<?= e($isEdit ? 'user_detail.php?id=' . $userId : 'user_list.php'); ?>" class="btn btn-outline-secondary">Kembali</a>
    </div>

    <?php if ($errors): ?>
        <div class="alert alert-danger">
            <ul class="mb-0">
                <?php foreach ($errors as $error): ?>
                    <li><?= e($error); ?></li>
                <?php endforeach; ?>
            </ul>
        </div>
    <?php endif; ?>

    <div class="card surface-card">
        <div class="card-body p-4 p-md-5">
            <form method="post" class="row g-3">
                <input type="hidden" name="csrf_token" value="<?= e(csrf_token()); ?>">

                <div class="col-md-6">
                    <label class="form-label">Nama *</label>
                    <input type="text" name="name" class="form-control" value="<?= e($formData['name']); ?>" required>
                </div>
                <div class="col-md-6">
                    <label class="form-label">Email *</label>
                    <input type="email" name="email" class="form-control" value="<?= e($formData['email']); ?>" required>
                </div>
                <div class="col-md-6">
                    <label class="form-label">Username</label>
                    <input type="text" name="username" class="form-control" value="<?= e($formData['username']); ?>">
                </div>
                <div class="col-md-6">
                    <label class="form-label">Telepon</label>
                    <input type="text" name="phone" class="form-control" value="<?= e($formData['phone']); ?>">
                </div>
                <div class="col-md-6">
                    <label class="form-label">Status</label>
                    <select name="status" class="form-select">
                        <?php foreach ($statusOptions as $value => $label): ?>
                            <option value="<?= e($value); ?>"<?= $formData['status'] === $value ? ' selected' : ''; ?>><?= e($label); ?></option>
                        <?php endforeach; ?>
                    </select>
                </div>
                <div class="col-md-6">
                    <label class="form-label"><?= e($isEdit ? 'Reset Password (opsional)' : 'Password awal (opsional)'); ?></label>
                    <input type="password" name="new_password" class="form-control">
                    <div class="form-text">Jika dikosongkan saat create, sistem akan membuat password acak yang bisa di-reset nanti.</div>
                </div>
                <div class="col-md-6">
                    <label class="form-label">Muted until</label>
                    <input type="datetime-local" name="muted_until" class="form-control" value="<?= e($formData['muted_until'] !== '' ? date('Y-m-d\TH:i', strtotime($formData['muted_until'])) : ''); ?>">
                </div>
                <div class="col-md-6">
                    <label class="form-label">Alasan ban</label>
                    <input type="text" name="banned_reason" class="form-control" value="<?= e($formData['banned_reason']); ?>">
                </div>
                <div class="col-12">
                    <label class="form-label">Informasi kontak</label>
                    <textarea name="contact_info" class="form-control" rows="3"><?= e($formData['contact_info']); ?></textarea>
                </div>
                <div class="col-12">
                    <label class="form-label">Bio</label>
                    <textarea name="bio" class="form-control" rows="4"><?= e($formData['bio']); ?></textarea>
                </div>
                <div class="col-12 d-flex flex-wrap gap-2">
                    <button type="submit" class="btn btn-primary"><?= e($isEdit ? 'Simpan Perubahan' : 'Buat Pengguna'); ?></button>
                    <a href="<?= e($isEdit ? 'user_detail.php?id=' . $userId : 'user_list.php'); ?>" class="btn btn-outline-secondary">Batal</a>
                </div>
            </form>
        </div>
    </div>
</main>
<?php require __DIR__ . '/../includes/footer.php'; ?>
