<?php
declare(strict_types=1);

// Detail page gives admins a fuller read-only view before they edit or change status.
require_once __DIR__ . '/../includes/admin_check.php';
require_once __DIR__ . '/../config/database.php';
require_once __DIR__ . '/../config/helper.php';

sync_current_user_session($pdo);

$userId = (int) ($_GET['id'] ?? 0);
if ($userId <= 0) {
    redirect('/admin/user_list.php');
}

$selectFields = 'id, name, email, role, status, created_at';
foreach (['username', 'phone', 'contact_info', 'bio', 'profile_picture', 'avatar_url', 'last_login_at', 'muted_until', 'banned_reason', 'updated_at'] as $optionalField) {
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

$pageTitle = 'Detail Pengguna | Slangnesia';
$pageDescription = 'Ringkasan akun pengguna Slangnesia.';
$userImage = profile_picture_url((string) ($user['profile_picture'] ?? ($user['avatar_url'] ?? '')));

// Small contributor metrics help admin quickly understand the user's activity.
$submittedStats = ['total' => 0, 'published' => 0, 'pending' => 0];
if (column_exists($pdo, 'slang_terms', 'created_by')) {
    $contribStmt = $pdo->prepare("
        SELECT
            COUNT(*) AS total_count,
            SUM(CASE WHEN status = 'published' THEN 1 ELSE 0 END) AS published_count,
            SUM(CASE WHEN status = 'pending' THEN 1 ELSE 0 END) AS pending_count
        FROM slang_terms
        WHERE created_by = ?
    ");
    $contribStmt->execute([$userId]);
    $submittedStats = $contribStmt->fetch() ?: $submittedStats;
}

$commentCount = 0;
if (table_exists($pdo, 'slang_comments')) {
    $commentStmt = $pdo->prepare('SELECT COUNT(*) FROM slang_comments WHERE user_id = ?');
    $commentStmt->execute([$userId]);
    $commentCount = (int) $commentStmt->fetchColumn();
}
?>
<?php require __DIR__ . '/../includes/header.php'; ?>
<?php require __DIR__ . '/../includes/navbar.php'; ?>
<main class="container py-5">
    <div class="d-flex flex-column flex-lg-row justify-content-between align-items-lg-center gap-3 mb-4">
        <div>
            <h1 class="h3 mb-1">Detail Pengguna</h1>
            <p class="text-muted mb-0">Lihat ringkasan profil dan aktivitas pengguna.</p>
        </div>
        <div class="d-flex flex-wrap gap-2">
            <a href="user_form.php?id=<?= e((string) $user['id']); ?>" class="btn btn-primary">Edit Pengguna</a>
            <a href="user_list.php" class="btn btn-outline-secondary">Kembali</a>
        </div>
    </div>

    <div class="row g-4">
        <div class="col-lg-4">
            <section class="card surface-card h-100">
                <div class="card-body text-center p-4">
                    <?php if ($userImage !== ''): ?>
                        <img src="<?= e($userImage); ?>" alt="<?= e(user_display_name($user)); ?>" class="profile-avatar-lg mb-3">
                    <?php else: ?>
                        <div class="profile-avatar-placeholder profile-avatar-lg mx-auto mb-3"><?= e(strtoupper(substr(user_display_name($user), 0, 1))); ?></div>
                    <?php endif; ?>
                    <h2 class="h4 mb-1"><?= e(user_display_name($user)); ?></h2>
                    <p class="text-muted mb-3"><?= e((string) $user['email']); ?></p>
                    <div class="d-flex flex-wrap justify-content-center gap-2">
                        <span class="badge <?= e(badge_class('status', (string) $user['status'])); ?>"><?= e(badge_label('status', (string) $user['status'])); ?></span>
                        <span class="badge badge-soft-secondary"><?= e(ucfirst((string) $user['role'])); ?></span>
                        <?php if (!empty($user['is_primary_admin'])): ?>
                            <span class="badge badge-soft-primary">Primary Admin</span>
                        <?php endif; ?>
                    </div>
                </div>
            </section>
        </div>

        <div class="col-lg-8">
            <section class="card surface-card mb-4">
                <div class="card-body p-4">
                    <h2 class="h5 mb-3">Informasi Akun</h2>
                    <div class="row g-3">
                        <div class="col-md-6"><div class="small text-muted">ID</div><div><?= e((string) $user['id']); ?></div></div>
                        <div class="col-md-6"><div class="small text-muted">Username</div><div><?= e((string) ($user['username'] ?? '-')); ?></div></div>
                        <div class="col-md-6"><div class="small text-muted">Telepon</div><div><?= e((string) ($user['phone'] ?? '-')); ?></div></div>
                        <div class="col-md-6"><div class="small text-muted">Dibuat</div><div><?= e(format_date((string) $user['created_at'])); ?></div></div>
                        <div class="col-md-6"><div class="small text-muted">Login terakhir</div><div><?= e(format_date((string) ($user['last_login_at'] ?? ''))); ?></div></div>
                        <div class="col-md-6"><div class="small text-muted">Terakhir diubah</div><div><?= e(format_date((string) ($user['updated_at'] ?? ''))); ?></div></div>
                        <div class="col-12"><div class="small text-muted">Informasi kontak</div><div><?= nl2br(e((string) ($user['contact_info'] ?? '-'))); ?></div></div>
                        <div class="col-12"><div class="small text-muted">Bio</div><div><?= nl2br(e((string) ($user['bio'] ?? '-'))); ?></div></div>
                        <?php if (!empty($user['muted_until'])): ?>
                            <div class="col-md-6"><div class="small text-muted">Muted sampai</div><div><?= e(format_date((string) $user['muted_until'])); ?></div></div>
                        <?php endif; ?>
                        <?php if (!empty($user['banned_reason'])): ?>
                            <div class="col-12"><div class="small text-muted">Alasan ban</div><div><?= nl2br(e((string) $user['banned_reason'])); ?></div></div>
                        <?php endif; ?>
                    </div>
                </div>
            </section>

            <section class="card surface-card mb-4">
                <div class="card-body p-4">
                    <h2 class="h5 mb-3">Aktivitas Kontribusi</h2>
                    <div class="row g-3">
                        <div class="col-sm-4"><div class="small text-muted">Total slang</div><div class="h4 mb-0"><?= e((string) ($submittedStats['total_count'] ?? 0)); ?></div></div>
                        <div class="col-sm-4"><div class="small text-muted">Published</div><div class="h4 mb-0"><?= e((string) ($submittedStats['published_count'] ?? 0)); ?></div></div>
                        <div class="col-sm-4"><div class="small text-muted">Pending</div><div class="h4 mb-0"><?= e((string) ($submittedStats['pending_count'] ?? 0)); ?></div></div>
                        <div class="col-sm-4"><div class="small text-muted">Komentar</div><div class="h4 mb-0"><?= e((string) $commentCount); ?></div></div>
                    </div>
                </div>
            </section>

            <?php if ((int) $user['id'] !== (int) current_user_id()): ?>
                <section class="card surface-card">
                    <div class="card-body p-4">
                        <h2 class="h5 mb-3">Aksi Cepat</h2>
                        <form method="post" action="user_action.php" class="d-flex flex-wrap gap-2">
                            <input type="hidden" name="csrf_token" value="<?= e(csrf_token()); ?>">
                            <input type="hidden" name="user_id" value="<?= e((string) $user['id']); ?>">
                            <input type="hidden" name="return_to" value="/admin/user_detail.php?id=<?= e((string) $user['id']); ?>">
                            <?php if ($user['status'] !== 'active'): ?><button type="submit" name="action" value="activate" class="btn btn-success">Activate</button><?php endif; ?>
                            <?php if ($user['status'] !== 'inactive'): ?><button type="submit" name="action" value="deactivate" class="btn btn-outline-secondary">Deactivate</button><?php endif; ?>
                            <?php if ($user['status'] !== 'muted'): ?><button type="submit" name="action" value="mute" class="btn btn-outline-warning">Mute 7 Hari</button><?php endif; ?>
                            <?php if ($user['status'] !== 'banned'): ?><button type="submit" name="action" value="ban" class="btn btn-outline-danger">Ban</button><?php endif; ?>
                        </form>
                    </div>
                </section>
            <?php endif; ?>
        </div>
    </div>
</main>
<?php require __DIR__ . '/../includes/footer.php'; ?>
