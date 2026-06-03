<?php
declare(strict_types=1);

// Only logged-in users can submit reports.
require_once __DIR__ . '/includes/auth_check.php';
require_once __DIR__ . '/config/database.php';
require_once __DIR__ . '/config/helper.php';

sync_current_user_session($pdo);

$slug = trim((string) ($_GET['slug'] ?? ''));
$pageTitle = 'Laporkan Konten | Slangnesia';
$pageDescription = 'Laporkan konten slang yang bermasalah agar kualitas Slangnesia tetap terjaga.';
$errors = [];

// Allowed reason values must match database enum.
$reasonOptions = [
    'definisi_salah' => 'Definisi salah',
    'konten_ofensif' => 'Konten ofensif',
    'spam' => 'Spam',
    'asal_usul_meragukan' => 'Asal-usul meragukan',
    'lainnya' => 'Lainnya',
];

$slang = null;
if ($slug !== '') {
    $slangStmt = $pdo->prepare("SELECT id, term, slug, short_definition FROM slang_terms WHERE status = 'published' AND slug = ? LIMIT 1");
    $slangStmt->execute([$slug]);
    $slang = $slangStmt->fetch();
}

if (!$slang) {
    http_response_code(404);
}

if (!can_user_contribute()) {
    http_response_code(403);
    $errors[] = contribution_block_message();
}

$selectedReason = 'definisi_salah';
$description = '';

if ($_SERVER['REQUEST_METHOD'] === 'POST' && $slang && can_user_contribute()) {
    if (!verify_csrf_token($_POST['csrf_token'] ?? null)) {
        $errors[] = 'Sesi form tidak valid. Silakan muat ulang halaman.';
    }

    $selectedReason = (string) ($_POST['reason'] ?? 'definisi_salah');
    $description = trim((string) ($_POST['description'] ?? ''));

    if (!array_key_exists($selectedReason, $reasonOptions)) {
        $errors[] = 'Alasan laporan tidak valid.';
    }

    if (!$errors) {
        $insertStmt = $pdo->prepare("
            INSERT INTO reports (slang_id, user_id, reason, description, status)
            VALUES (?, ?, ?, ?, 'open')
        ");
        $insertStmt->execute([
            (int) $slang['id'],
            (int) current_user_id(),
            $selectedReason,
            $description !== '' ? $description : null,
        ]);

        $_SESSION['flash_report'] = 'Laporan kamu sudah dikirim. Terima kasih sudah membantu menjaga kualitas Slangnesia.';
        redirect('/slang/' . rawurlencode((string) $slang['slug']));
    }
}
?>
<?php require __DIR__ . '/includes/header.php'; ?>
<?php require __DIR__ . '/includes/navbar.php'; ?>
<main class="container py-5" style="max-width: 800px;">
    <?php if (!$slang): ?>
        <div class="alert alert-warning">Slang tidak ditemukan atau sudah tidak tersedia untuk dilaporkan.</div>
    <?php else: ?>
        <h1 class="h3 mb-3">Laporkan Konten</h1>
        <p class="text-muted">Laporan kamu membantu menjaga Slangnesia tetap akurat dan aman.</p>

        <div class="card surface-card mb-4">
            <div class="card-body">
                <div class="fw-semibold"><?= e($slang['term']); ?></div>
                <div class="text-muted"><?= e($slang['short_definition']); ?></div>
            </div>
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
            <div class="card-body">
                <form method="post">
                    <input type="hidden" name="csrf_token" value="<?= e(csrf_token()); ?>">
                    <div class="mb-3">
                        <label class="form-label">Alasan laporan *</label>
                        <select name="reason" class="form-select" required>
                            <?php foreach ($reasonOptions as $value => $label): ?>
                                <option value="<?= e($value); ?>"<?= $selectedReason === $value ? ' selected' : ''; ?>><?= e($label); ?></option>
                            <?php endforeach; ?>
                        </select>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Deskripsi tambahan</label>
                        <textarea name="description" class="form-control" rows="4"><?= e($description); ?></textarea>
                    </div>
                    <button type="submit" class="btn btn-primary">Kirim Laporan</button>
                    <a href="<?= e(slang_url((string) $slang['slug'])); ?>" class="btn btn-outline-secondary">Batal</a>
                </form>
            </div>
        </div>
    <?php endif; ?>
</main>
<?php require __DIR__ . '/includes/footer.php'; ?>
