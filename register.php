<?php
declare(strict_types=1);

require_once __DIR__ . '/config/session.php';
require_once __DIR__ . '/config/helper.php';
require_once __DIR__ . '/config/database.php';

$requestPath = basename(parse_url($_SERVER['REQUEST_URI'] ?? '', PHP_URL_PATH) ?: '');

// Form state: keeps previous inputs and validation feedback.
$pageTitle = 'Register | Slangnesia';
$pageDescription = 'Buat akun Slangnesia untuk ikut berkontribusi menambah istilah bahasa gaul.';
$canonicalUrl = seo_url('register');
$ogType = 'website';
$robotsMeta = 'noindex,follow';
$errors = [];
$name = '';
$email = '';

if ($_SERVER['REQUEST_METHOD'] === 'GET' && $requestPath === 'register.php') {
    header('Location: ' . app_url('register'), true, 301);
    exit;
}

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // CSRF guard for registration POST.
    if (!verify_csrf_token($_POST['csrf_token'] ?? null)) {
        $errors[] = 'Sesi form tidak valid. Silakan muat ulang halaman.';
    }

    // Read user input from POST and normalize basic text fields.
    $name = trim($_POST['name'] ?? '');
    $email = trim($_POST['email'] ?? '');
    $password = $_POST['password'] ?? '';
    $confirmPassword = $_POST['confirm_password'] ?? '';

    // Basic validation rules from design.md.
    if ($name === '') {
        $errors[] = 'Nama wajib diisi.';
    }
    if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
        $errors[] = 'Format email tidak valid.';
    }
    if (strlen($password) < 6) {
        $errors[] = 'Password minimal 6 karakter.';
    }
    if ($password !== $confirmPassword) {
        $errors[] = 'Konfirmasi password tidak sama.';
    }

    if (!$errors) {
        // Ensure email stays unique before insert.
        $checkStmt = $pdo->prepare('SELECT id FROM users WHERE email = ? LIMIT 1');
        $checkStmt->execute([$email]);
        if ($checkStmt->fetch()) {
            $errors[] = 'Email sudah terdaftar.';
        }
    }

    if (!$errors) {
        // Store password securely using PHP native hashing.
        $hash = password_hash($password, PASSWORD_DEFAULT);
        $insertStmt = $pdo->prepare("INSERT INTO users (name, email, password, role, status) VALUES (?, ?, ?, 'user', 'active')");
        $insertStmt->execute([$name, $email, $hash]);
        $_SESSION['flash_success'] = 'Registrasi berhasil. Silakan login.';
        redirect('/login');
    }
}
?>
<?php require __DIR__ . '/includes/header.php'; ?>
<?php require __DIR__ . '/includes/navbar.php'; ?>
<main class="container py-5" style="max-width: 640px;">
    <div class="card surface-card">
        <div class="card-body p-4 p-md-5">
            <h1 class="auth-title mb-2">Buat akun Slangnesia</h1>
            <p class="text-muted mb-4">Dengan akun, kamu bisa ikut menambahkan dan menjaga kualitas slang di Slangnesia.</p>

            <?php foreach ($errors as $error): ?>
                <div class="alert alert-danger"><?= e($error); ?></div>
            <?php endforeach; ?>

            <form method="post">
                <!-- Hidden CSRF token for POST protection. -->
                <input type="hidden" name="csrf_token" value="<?= e(csrf_token()); ?>">
                <div class="mb-3">
                    <label class="form-label">Nama</label>
                    <input type="text" name="name" class="form-control" value="<?= e($name); ?>" required>
                </div>
                <div class="mb-3">
                    <label class="form-label">Email</label>
                    <input type="email" name="email" class="form-control" value="<?= e($email); ?>" required>
                </div>
                <div class="mb-3">
                    <label class="form-label">Password</label>
                    <input type="password" name="password" class="form-control" required>
                </div>
                <div class="mb-3">
                    <label class="form-label">Konfirmasi Password</label>
                    <input type="password" name="confirm_password" class="form-control" required>
                </div>
                <button type="submit" class="btn btn-primary w-100">Daftar</button>
            </form>
            <div class="text-center my-3 text-muted small">atau</div>
            <a href="<?= e(app_url('auth/google')); ?>" class="btn btn-outline-dark w-100">
                <i class="bi bi-google me-2"></i>Continue with Google
            </a>
            <?php if (!is_google_oauth_configured() && is_local_environment()): ?>
                <div class="small text-muted mt-2">Google OAuth belum dikonfigurasi. Isi `config/app.php` sebelum menguji registrasi Google.</div>
            <?php endif; ?>
            <p class="small text-muted mt-3 mb-0">Sudah punya akun? <a href="<?= e(app_url('login')); ?>" class="text-decoration-none">Login di sini.</a></p>
        </div>
    </div>
</main>
<?php require __DIR__ . '/includes/footer.php'; ?>
