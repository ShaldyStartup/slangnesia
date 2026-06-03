<?php
declare(strict_types=1);

// Profile page is only for authenticated users and reuses the shared app setup.
require_once __DIR__ . '/includes/auth_check.php';
require_once __DIR__ . '/config/database.php';
require_once __DIR__ . '/config/helper.php';

sync_current_user_session($pdo);

$requestPath = basename(parse_url($_SERVER['REQUEST_URI'] ?? '', PHP_URL_PATH) ?: '');
if ($_SERVER['REQUEST_METHOD'] === 'GET' && $requestPath === 'profile.php') {
    header('Location: ' . profile_url(), true, 301);
    exit;
}

// Load the freshest profile data so the page reflects admin edits or avatar changes immediately.
$selectFields = 'id, name, email, role, status, created_at';
foreach (['username', 'phone', 'contact_info', 'bio', 'profile_picture', 'avatar_url', 'last_login_at'] as $optionalField) {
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

$pageTitle = 'Profil Saya | Slangnesia';
$pageDescription = 'Lihat profil akun Slangnesia Anda.';
$canonicalUrl = absolute_url('profile');
$profileImage = profile_picture_url((string) ($profile['profile_picture'] ?? ($profile['avatar_url'] ?? '')));
$displayName = user_display_name($profile);
$initial = strtoupper(substr($displayName, 0, 1));
?>
<?php require __DIR__ . '/includes/header.php'; ?>
<?php require __DIR__ . '/includes/navbar.php'; ?>
<main class="container py-5">
    <div class="d-flex flex-column flex-lg-row justify-content-between align-items-lg-center gap-3 mb-4">
        <div>
            <h1 class="h3 mb-1">Profil Saya</h1>
            <p class="text-muted mb-0">Kelola informasi akun yang tampil di Slangnesia.</p>
        </div>
        <a href="<?= e(profile_edit_url()); ?>" class="btn btn-primary">
            <i class="bi bi-pencil-square me-2"></i>Edit Profil
        </a>
    </div>

    <div class="row g-4">
        <div class="col-lg-4">
            <section class="card surface-card h-100">
                <div class="card-body text-center p-4">
                    <?php if ($profileImage !== ''): ?>
                        <img src="<?= e($profileImage); ?>" alt="<?= e($displayName); ?>" class="profile-avatar-lg mb-3">
                    <?php else: ?>
                        <div class="profile-avatar-placeholder profile-avatar-lg mx-auto mb-3"><?= e($initial); ?></div>
                    <?php endif; ?>
                    <h2 class="h4 mb-1"><?= e($displayName); ?></h2>
                    <p class="text-muted mb-3"><?= e((string) $profile['email']); ?></p>
                    <div class="d-flex flex-wrap justify-content-center gap-2">
                        <span class="badge <?= e(badge_class('status', (string) $profile['status'])); ?>"><?= e(badge_label('status', (string) $profile['status'])); ?></span>
                        <span class="badge badge-soft-secondary"><?= e(ucfirst((string) $profile['role'])); ?></span>
                    </div>
                </div>
            </section>
        </div>

        <div class="col-lg-8">
            <section class="card surface-card mb-4">
                <div class="card-body p-4">
                    <h2 class="h5 mb-3">Informasi Akun</h2>
                    <div class="row g-3">
                        <div class="col-md-6">
                            <div class="small text-muted">Nama</div>
                            <div><?= e((string) $profile['name']); ?></div>
                        </div>
                        <div class="col-md-6">
                            <div class="small text-muted">Email</div>
                            <div><?= e((string) $profile['email']); ?></div>
                        </div>
                        <div class="col-md-6">
                            <div class="small text-muted">Username</div>
                            <div><?= e((string) ($profile['username'] ?? '-')); ?></div>
                        </div>
                        <div class="col-md-6">
                            <div class="small text-muted">Telepon</div>
                            <div><?= e((string) ($profile['phone'] ?? '-')); ?></div>
                        </div>
                        <div class="col-md-6">
                            <div class="small text-muted">Bergabung</div>
                            <div><?= e(format_date((string) $profile['created_at'])); ?></div>
                        </div>
                        <div class="col-md-6">
                            <div class="small text-muted">Login terakhir</div>
                            <div><?= e(format_date((string) ($profile['last_login_at'] ?? ''))); ?></div>
                        </div>
                    </div>
                </div>
            </section>

            <section class="card surface-card">
                <div class="card-body p-4">
                    <h2 class="h5 mb-3">Kontak & Bio</h2>
                    <div class="mb-3">
                        <div class="small text-muted">Informasi kontak</div>
                        <div><?= nl2br(e((string) ($profile['contact_info'] ?? '-'))); ?></div>
                    </div>
                    <div>
                        <div class="small text-muted">Bio</div>
                        <div><?= nl2br(e((string) ($profile['bio'] ?? '-'))); ?></div>
                    </div>
                </div>
            </section>
        </div>
    </div>
</main>
<?php require __DIR__ . '/includes/footer.php'; ?>
