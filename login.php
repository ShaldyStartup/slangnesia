<?php
declare(strict_types=1);

require_once __DIR__ . '/config/session.php';
require_once __DIR__ . '/config/helper.php';
require_once __DIR__ . '/config/database.php';

$requestPath = basename(parse_url($_SERVER['REQUEST_URI'] ?? '', PHP_URL_PATH) ?: '');

// Form state and flash message from register success redirect.
$pageTitle = 'Login | Slangnesia';
$pageDescription = 'Masuk ke Slangnesia untuk menambah slang, vote, dan melaporkan konten.';
$canonicalUrl = seo_url('login');
$ogType = 'website';
$robotsMeta = 'noindex,follow';
$errors = [];
$email = '';
$successMessage = $_SESSION['flash_success'] ?? null;
unset($_SESSION['flash_success']);
$errorMessage = $_SESSION['flash_error'] ?? null;
unset($_SESSION['flash_error']);

if ($_SERVER['REQUEST_METHOD'] === 'GET' && $requestPath === 'login.php') {
    header('Location: ' . app_url('login'), true, 301);
    exit;
}

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // CSRF guard for login POST.
    if (!verify_csrf_token($_POST['csrf_token'] ?? null)) {
        $errors[] = 'Sesi form tidak valid. Silakan muat ulang halaman.';
    }

    // Read credential input.
    $email = trim($_POST['email'] ?? '');
    $password = $_POST['password'] ?? '';

    // Basic credential validation.
    if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
        $errors[] = 'Email tidak valid.';
    }
    if ($password === '') {
        $errors[] = 'Password wajib diisi.';
    }

    if (!$errors) {
        // Look up account by email and verify active status + password hash.
        $selectFields = 'id, name, email, password, role, status';
        $optionalFields = ['username', 'phone', 'contact_info', 'bio', 'profile_picture'];
        foreach ($optionalFields as $optionalField) {
            if (column_exists($pdo, 'users', $optionalField)) {
                $selectFields .= ', ' . $optionalField;
            }
        }
        if (column_exists($pdo, 'users', 'is_primary_admin')) {
            $selectFields .= ', is_primary_admin';
        }
        $stmt = $pdo->prepare("SELECT {$selectFields} FROM users WHERE email = ? LIMIT 1");
        $stmt->execute([$email]);
        $user = $stmt->fetch();

        if (!$user || !password_verify($password, $user['password'])) {
            $errors[] = 'Email atau password salah.';
        } elseif (!can_login_with_status((string) $user['status'])) {
            $errors[] = login_status_message((string) $user['status']);
        } else {
            // Regenerate session id to reduce session fixation risk after login.
            session_regenerate_id(true);
            if (column_exists($pdo, 'users', 'last_login_at')) {
                $lastLoginStmt = $pdo->prepare('UPDATE users SET last_login_at = NOW(), updated_at = NOW() WHERE id = ?');
                $lastLoginStmt->execute([(int) $user['id']]);
                $user['last_login_at'] = date('Y-m-d H:i:s');
            }
            store_user_session($user);

            if ($user['role'] === 'admin') {
                redirect('/admin/');
            }
            redirect('/');
        }
    }
}
?>
<?php require __DIR__ . '/includes/header.php'; ?>
<?php require __DIR__ . '/includes/navbar.php'; ?>
<main class="container py-5" style="max-width: 640px;">
    <div class="card surface-card">
        <div class="card-body p-4 p-md-5">
            <h1 class="auth-title mb-2">Masuk ke Slangnesia</h1>
            <p class="text-muted mb-4">Login untuk menambahkan slang, memberi vote, atau melaporkan konten.</p>

            <?php if ($successMessage): ?>
                <div class="alert alert-success"><?= e($successMessage); ?></div>
            <?php endif; ?>
            <?php if ($errorMessage): ?>
                <div class="alert alert-warning"><?= e($errorMessage); ?></div>
            <?php endif; ?>

            <?php foreach ($errors as $error): ?>
                <div class="alert alert-danger"><?= e($error); ?></div>
            <?php endforeach; ?>

            <form method="post">
                <!-- Hidden CSRF token for POST protection. -->
                <input type="hidden" name="csrf_token" value="<?= e(csrf_token()); ?>">
                <div class="mb-3">
                    <label class="form-label">Email</label>
                    <input type="email" name="email" class="form-control" value="<?= e($email); ?>" required>
                </div>
                <div class="mb-3">
                    <label class="form-label">Password</label>
                    <input type="password" name="password" class="form-control" required>
                </div>
                <button type="submit" class="btn btn-primary w-100">Masuk</button>
            </form>
            <div class="text-center my-3 text-muted small">atau</div>
            <a href="<?= e(app_url('auth/google')); ?>" class="btn btn-outline-dark w-100">
                <i class="bi bi-google me-2"></i>Continue with Google
            </a>
            <?php if (!is_google_oauth_configured() && is_local_environment()): ?>
                <div class="small text-muted mt-2">Google OAuth belum dikonfigurasi. Isi `config/app.php` sebelum menguji login Google.</div>
            <?php endif; ?>
            <p class="small text-muted mt-3 mb-0">Belum punya akun? <a href="<?= e(app_url('register')); ?>" class="text-decoration-none">Daftar di sini.</a></p>
        </div>
    </div>
</main>
<?php require __DIR__ . '/includes/footer.php'; ?>
