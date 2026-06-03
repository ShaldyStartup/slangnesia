<?php
declare(strict_types=1);

// Profile editing stays separate so the public profile page remains read-focused and simple.
require_once __DIR__ . '/includes/auth_check.php';
require_once __DIR__ . '/config/database.php';
require_once __DIR__ . '/config/helper.php';

sync_current_user_session($pdo);

$requestPath = basename(parse_url($_SERVER['REQUEST_URI'] ?? '', PHP_URL_PATH) ?: '');
if ($_SERVER['REQUEST_METHOD'] === 'GET' && $requestPath === 'profile_edit.php') {
    header('Location: ' . profile_edit_url(), true, 301);
    exit;
}

$pageTitle = 'Edit Profil | Slangnesia';
$pageDescription = 'Perbarui informasi profil akun Slangnesia Anda.';
$canonicalUrl = absolute_url('profile/edit');
$errors = [];
$successMessage = $_SESSION['flash_success'] ?? null;
unset($_SESSION['flash_success']);

// Fetch current profile data to prefill the edit form.
$selectFields = 'id, name, email';
foreach (['username', 'phone', 'contact_info', 'bio', 'profile_picture', 'avatar_url'] as $optionalField) {
    if (column_exists($pdo, 'users', $optionalField)) {
        $selectFields .= ', ' . $optionalField;
    }
}
$profileStmt = $pdo->prepare("SELECT {$selectFields} FROM users WHERE id = ? LIMIT 1");
$profileStmt->execute([(int) current_user_id()]);
$profile = $profileStmt->fetch();

if (!$profile) {
    $_SESSION['flash_error'] = 'Profil pengguna tidak ditemukan.';
    redirect('/logout');
}

$formData = [
    'name' => (string) ($profile['name'] ?? ''),
    'username' => (string) ($profile['username'] ?? ''),
    'phone' => (string) ($profile['phone'] ?? ''),
    'contact_info' => (string) ($profile['contact_info'] ?? ''),
    'bio' => (string) ($profile['bio'] ?? ''),
];
$currentImage = profile_picture_url((string) ($profile['profile_picture'] ?? ($profile['avatar_url'] ?? '')));

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Reuse the existing CSRF approach used across the app.
    if (!verify_csrf_token($_POST['csrf_token'] ?? null)) {
        $errors[] = 'Sesi form tidak valid. Silakan muat ulang halaman.';
    }

    $formData['name'] = trim((string) ($_POST['name'] ?? ''));
    $formData['username'] = trim((string) ($_POST['username'] ?? ''));
    $formData['phone'] = trim((string) ($_POST['phone'] ?? ''));
    $formData['contact_info'] = trim((string) ($_POST['contact_info'] ?? ''));
    $formData['bio'] = trim((string) ($_POST['bio'] ?? ''));

    if ($formData['name'] === '') {
        $errors[] = 'Nama wajib diisi.';
    }

    if ($formData['username'] !== '' && function_exists('mb_strlen') && mb_strlen($formData['username']) > 100) {
        $errors[] = 'Username maksimal 100 karakter.';
    }

    if (function_exists('mb_strlen') && mb_strlen($formData['bio']) > 1000) {
        $errors[] = 'Bio maksimal 1000 karakter.';
    }

    // Keep username unique when the optional column exists and the user fills it.
    if (!$errors && $formData['username'] !== '' && column_exists($pdo, 'users', 'username')) {
        $usernameStmt = $pdo->prepare('SELECT id FROM users WHERE username = ? AND id != ? LIMIT 1');
        $usernameStmt->execute([$formData['username'], (int) current_user_id()]);
        if ($usernameStmt->fetch()) {
            $errors[] = 'Username sudah digunakan pengguna lain.';
        }
    }

    $savedProfilePicture = (string) ($profile['profile_picture'] ?? '');
    // Validate avatar upload cautiously and store a renamed image file in uploads/profiles/.
    if (!$errors && isset($_FILES['profile_picture']) && (int) ($_FILES['profile_picture']['error'] ?? UPLOAD_ERR_NO_FILE) !== UPLOAD_ERR_NO_FILE) {
        $upload = $_FILES['profile_picture'];
        if ((int) $upload['error'] !== UPLOAD_ERR_OK) {
            $errors[] = 'Upload foto profil gagal.';
        } else {
            $extension = strtolower(pathinfo((string) $upload['name'], PATHINFO_EXTENSION));
            $allowedExtensions = ['jpg', 'jpeg', 'png', 'webp'];
            if (!in_array($extension, $allowedExtensions, true)) {
                $errors[] = 'Foto profil harus berupa JPG, JPEG, PNG, atau WEBP.';
            }

            if ((int) $upload['size'] > 2 * 1024 * 1024) {
                $errors[] = 'Ukuran foto profil maksimal 2MB.';
            }

            $imageInfo = @getimagesize((string) $upload['tmp_name']);
            if ($imageInfo === false) {
                $errors[] = 'File foto profil tidak valid.';
            }

            if (!$errors) {
                $targetDirectory = __DIR__ . '/uploads/profiles';
                if (!is_dir($targetDirectory)) {
                    mkdir($targetDirectory, 0775, true);
                }

                $fileName = 'uploads/profiles/user_' . (int) current_user_id() . '_' . time() . '.' . $extension;
                $targetPath = __DIR__ . '/' . $fileName;
                if (!move_uploaded_file((string) $upload['tmp_name'], $targetPath)) {
                    $errors[] = 'Gagal menyimpan foto profil.';
                } else {
                    $savedProfilePicture = $fileName;
                    $currentImage = profile_picture_url($savedProfilePicture);
                }
            }
        }
    }

    if (!$errors) {
        $updateColumns = ['name = ?', 'updated_at = NOW()'];
        $updateValues = [$formData['name']];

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
        if (column_exists($pdo, 'users', 'profile_picture')) {
            $updateColumns[] = 'profile_picture = ?';
            $updateValues[] = $savedProfilePicture !== '' ? $savedProfilePicture : null;
        }

        $updateValues[] = (int) current_user_id();
        $updateStmt = $pdo->prepare('UPDATE users SET ' . implode(', ', $updateColumns) . ' WHERE id = ?');
        $updateStmt->execute($updateValues);

        sync_current_user_session($pdo);
        $_SESSION['flash_success'] = 'Profil berhasil diperbarui.';
        redirect('/profile/edit');
    }
}
?>
<?php require __DIR__ . '/includes/header.php'; ?>
<?php require __DIR__ . '/includes/navbar.php'; ?>
<main class="container py-5" style="max-width: 900px;">
    <div class="d-flex flex-column flex-lg-row justify-content-between align-items-lg-center gap-3 mb-4">
        <div>
            <h1 class="h3 mb-1">Edit Profil</h1>
            <p class="text-muted mb-0">Perbarui identitas publik dan informasi kontak akun Anda.</p>
        </div>
        <a href="<?= e(profile_url()); ?>" class="btn btn-outline-primary">Lihat Profil</a>
    </div>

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

    <div class="card surface-card">
        <div class="card-body p-4 p-md-5">
            <form method="post" enctype="multipart/form-data" class="row g-4">
                <input type="hidden" name="csrf_token" value="<?= e(csrf_token()); ?>">

                <div class="col-lg-4">
                    <div class="text-center">
                        <?php if ($currentImage !== ''): ?>
                            <img src="<?= e($currentImage); ?>" alt="<?= e((string) $formData['name']); ?>" class="profile-avatar-lg mb-3">
                        <?php else: ?>
                            <div class="profile-avatar-placeholder profile-avatar-lg mx-auto mb-3"><?= e(strtoupper(substr($formData['name'] !== '' ? $formData['name'] : 'P', 0, 1))); ?></div>
                        <?php endif; ?>
                        <label class="form-label text-start w-100">Foto Profil</label>
                        <input type="file" name="profile_picture" class="form-control" accept=".jpg,.jpeg,.png,.webp,image/jpeg,image/png,image/webp">
                        <div class="form-text text-start">Format: JPG, JPEG, PNG, atau WEBP. Maksimal 2MB.</div>
                    </div>
                </div>

                <div class="col-lg-8">
                    <div class="row g-3">
                        <div class="col-md-6">
                            <label class="form-label">Nama *</label>
                            <input type="text" name="name" class="form-control" value="<?= e($formData['name']); ?>" required>
                        </div>
                        <div class="col-md-6">
                            <label class="form-label">Username</label>
                            <input type="text" name="username" class="form-control" value="<?= e($formData['username']); ?>">
                        </div>
                        <div class="col-md-6">
                            <label class="form-label">Email</label>
                            <input type="email" class="form-control" value="<?= e((string) ($profile['email'] ?? '')); ?>" disabled>
                            <div class="form-text">Email diubah melalui admin jika diperlukan.</div>
                        </div>
                        <div class="col-md-6">
                            <label class="form-label">Telepon</label>
                            <input type="text" name="phone" class="form-control" value="<?= e($formData['phone']); ?>">
                        </div>
                        <div class="col-12">
                            <label class="form-label">Informasi Kontak</label>
                            <textarea name="contact_info" class="form-control" rows="3"><?= e($formData['contact_info']); ?></textarea>
                        </div>
                        <div class="col-12">
                            <label class="form-label">Bio</label>
                            <textarea name="bio" class="form-control" rows="5"><?= e($formData['bio']); ?></textarea>
                        </div>
                    </div>
                </div>

                <div class="col-12 d-flex flex-wrap gap-2">
                    <button type="submit" class="btn btn-primary">Simpan Perubahan</button>
                    <a href="<?= e(profile_url()); ?>" class="btn btn-outline-secondary">Batal</a>
                </div>
            </form>
        </div>
    </div>
</main>
<?php require __DIR__ . '/includes/footer.php'; ?>
