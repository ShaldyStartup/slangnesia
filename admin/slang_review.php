<?php
declare(strict_types=1);

// Admin-only review page for pending slang submissions.
require_once __DIR__ . '/../includes/admin_check.php';
require_once __DIR__ . '/../config/database.php';
require_once __DIR__ . '/../config/helper.php';

$id = (int) ($_GET['id'] ?? 0);
$pageTitle = 'Review Slang';
$errors = [];

// Dropdown options that match database enum values.
$formalityOptions = [
    'sangat_informal' => 'Sangat informal',
    'informal' => 'Informal',
    'netral' => 'Netral',
    'semi_formal' => 'Semi-formal',
];
$sensitivityOptions = [
    'aman' => 'Aman',
    'kasar' => 'Kasar',
    'vulgar' => 'Vulgar',
    'ofensif' => 'Ofensif',
    'sensitif' => 'Sensitif',
];
$confidenceOptions = [
    'verified' => 'Verified',
    'community_accepted' => 'Community Accepted',
    'emerging' => 'Emerging',
    'disputed' => 'Disputed',
];

$categories = $pdo->query('SELECT id, name FROM categories ORDER BY name ASC')->fetchAll();
$validCategoryIds = array_map(static fn(array $row): int => (int) $row['id'], $categories);

// Load pending submission with submitter and category context.
$stmt = $pdo->prepare("
    SELECT st.*, c.name AS category_name, u.name AS submitter_name, u.email AS submitter_email
    FROM slang_terms st
    LEFT JOIN categories c ON c.id = st.category_id
    LEFT JOIN users u ON u.id = st.created_by
    WHERE st.id = ?
    LIMIT 1
");
$stmt->execute([$id]);
$slang = $stmt->fetch();

if (!$slang) {
    http_response_code(404);
}

if ($_SERVER['REQUEST_METHOD'] === 'POST' && $slang) {
    // CSRF guard for admin review actions.
    if (!verify_csrf_token($_POST['csrf_token'] ?? null)) {
        $errors[] = 'Sesi form tidak valid. Silakan muat ulang halaman.';
    }

    $action = (string) ($_POST['action'] ?? 'save');

    // Read editable fields from form.
    $term = trim($_POST['term'] ?? '');
    $slug = trim($_POST['slug'] ?? '');
    $shortDefinition = trim($_POST['short_definition'] ?? '');
    $longDefinition = trim($_POST['long_definition'] ?? '');
    $standardEquivalent = trim($_POST['standard_equivalent'] ?? '');
    $exampleSlang = trim($_POST['example_slang'] ?? '');
    $exampleFormal = trim($_POST['example_formal'] ?? '');
    $origin = trim($_POST['origin'] ?? '');
    $reviewNote = trim($_POST['review_note'] ?? '');
    $categoryId = (int) ($_POST['category_id'] ?? 0);
    $formalityLevel = (string) ($_POST['formality_level'] ?? 'informal');
    $sensitivityLevel = (string) ($_POST['sensitivity_level'] ?? 'aman');
    $confidenceLevel = (string) ($_POST['confidence_level'] ?? 'emerging');

    // Input validation for required and enum fields.
    if ($term === '') {
        $errors[] = 'Kata slang wajib diisi.';
    }
    if ($slug === '') {
        $errors[] = 'Slug wajib diisi.';
    }
    if ($shortDefinition === '') {
        $errors[] = 'Arti singkat wajib diisi.';
    }
    if (!in_array($categoryId, $validCategoryIds, true)) {
        $errors[] = 'Kategori tidak valid.';
    }
    if (!array_key_exists($formalityLevel, $formalityOptions)) {
        $errors[] = 'Formality level tidak valid.';
    }
    if (!array_key_exists($sensitivityLevel, $sensitivityOptions)) {
        $errors[] = 'Sensitivity level tidak valid.';
    }
    if (!array_key_exists($confidenceLevel, $confidenceOptions)) {
        $errors[] = 'Confidence level tidak valid.';
    }
    if ($action === 'reject' && $reviewNote === '') {
        $errors[] = 'Alasan reject wajib diisi.';
    }

    // Slug uniqueness check excluding current row.
    if (!$errors) {
        $slugCheckStmt = $pdo->prepare('SELECT id FROM slang_terms WHERE slug = ? AND id <> ? LIMIT 1');
        $slugCheckStmt->execute([$slug, $id]);
        if ($slugCheckStmt->fetch()) {
            $errors[] = 'Slug sudah dipakai slang lain.';
        }
    }

    if (!$errors) {
        if ($action === 'approve') {
            // Approve flow: publish and stamp reviewer + published timestamp.
            $updateStmt = $pdo->prepare("
                UPDATE slang_terms
                SET term = ?, slug = ?, short_definition = ?, long_definition = ?, standard_equivalent = ?,
                    example_slang = ?, example_formal = ?, origin = ?, category_id = ?, formality_level = ?,
                    sensitivity_level = ?, confidence_level = ?, review_note = ?, status = 'published',
                    reviewed_by = ?, published_at = NOW(), updated_at = NOW()
                WHERE id = ?
            ");
            $updateStmt->execute([
                $term,
                $slug,
                $shortDefinition,
                $longDefinition !== '' ? $longDefinition : null,
                $standardEquivalent !== '' ? $standardEquivalent : null,
                $exampleSlang !== '' ? $exampleSlang : null,
                $exampleFormal !== '' ? $exampleFormal : null,
                $origin !== '' ? $origin : null,
                $categoryId,
                $formalityLevel,
                $sensitivityLevel,
                $confidenceLevel,
                $reviewNote !== '' ? $reviewNote : null,
                current_user_id(),
                $id,
            ]);
            $_SESSION['flash_success'] = 'Slang berhasil di-approve dan dipublish.';
            redirect('/admin/slang_pending.php');
        } elseif ($action === 'reject') {
            // Reject flow: keep review note and stamp reviewer.
            $updateStmt = $pdo->prepare("
                UPDATE slang_terms
                SET term = ?, slug = ?, short_definition = ?, long_definition = ?, standard_equivalent = ?,
                    example_slang = ?, example_formal = ?, origin = ?, category_id = ?, formality_level = ?,
                    sensitivity_level = ?, confidence_level = ?, review_note = ?, status = 'rejected',
                    reviewed_by = ?, updated_at = NOW()
                WHERE id = ?
            ");
            $updateStmt->execute([
                $term,
                $slug,
                $shortDefinition,
                $longDefinition !== '' ? $longDefinition : null,
                $standardEquivalent !== '' ? $standardEquivalent : null,
                $exampleSlang !== '' ? $exampleSlang : null,
                $exampleFormal !== '' ? $exampleFormal : null,
                $origin !== '' ? $origin : null,
                $categoryId,
                $formalityLevel,
                $sensitivityLevel,
                $confidenceLevel,
                $reviewNote,
                current_user_id(),
                $id,
            ]);
            $_SESSION['flash_success'] = 'Slang berhasil di-reject.';
            redirect('/admin/slang_pending.php');
        } else {
            // Save flow: keep status pending while admin edits draft fields.
            $updateStmt = $pdo->prepare("
                UPDATE slang_terms
                SET term = ?, slug = ?, short_definition = ?, long_definition = ?, standard_equivalent = ?,
                    example_slang = ?, example_formal = ?, origin = ?, category_id = ?, formality_level = ?,
                    sensitivity_level = ?, confidence_level = ?, review_note = ?, updated_at = NOW()
                WHERE id = ?
            ");
            $updateStmt->execute([
                $term,
                $slug,
                $shortDefinition,
                $longDefinition !== '' ? $longDefinition : null,
                $standardEquivalent !== '' ? $standardEquivalent : null,
                $exampleSlang !== '' ? $exampleSlang : null,
                $exampleFormal !== '' ? $exampleFormal : null,
                $origin !== '' ? $origin : null,
                $categoryId,
                $formalityLevel,
                $sensitivityLevel,
                $confidenceLevel,
                $reviewNote !== '' ? $reviewNote : null,
                $id,
            ]);
            $_SESSION['flash_success'] = 'Perubahan draft review berhasil disimpan.';
            redirect('/admin/slang_review.php?id=' . $id);
        }
    }
}

// Reload current data after save (or for initial page render).
if ($slang) {
    $stmt->execute([$id]);
    $slang = $stmt->fetch();
    $pageTitle = 'Review: ' . $slang['term'];
}
?>
<?php require __DIR__ . '/../includes/header.php'; ?>
<?php require __DIR__ . '/../includes/navbar.php'; ?>
<main class="container py-5" style="max-width: 1000px;">
    <?php if (!$slang): ?>
        <div class="alert alert-warning">Data slang tidak ditemukan.</div>
    <?php else: ?>
        <?php $successMessage = $_SESSION['flash_success'] ?? null; unset($_SESSION['flash_success']); ?>
        <?php if ($successMessage): ?>
            <div class="alert alert-success"><?= e($successMessage); ?></div>
        <?php endif; ?>

        <div class="d-flex justify-content-between align-items-center mb-3">
            <h1 class="h3 mb-0">Review Slang</h1>
            <div class="d-flex gap-2">
                <a href="slang_pending.php" class="btn btn-outline-secondary btn-sm">Kembali</a>
                <a href="slang_edit.php?id=<?= e((string) $slang['id']); ?>" class="btn btn-outline-primary btn-sm">Edit Mode</a>
            </div>
        </div>

        <div class="card surface-card mb-4">
            <div class="card-body">
                <div class="row g-3">
                    <div class="col-md-4"><strong>Status:</strong> <span class="badge <?= e(badge_class('status', $slang['status'])); ?>"><?= e(badge_label('status', $slang['status'])); ?></span></div>
                    <div class="col-md-4"><strong>Pengirim:</strong> <?= e($slang['submitter_name'] ?? '-'); ?></div>
                    <div class="col-md-4"><strong>Email:</strong> <?= e($slang['submitter_email'] ?? '-'); ?></div>
                </div>
                <div class="small text-muted mt-2">Pastikan definisi, padanan baku, sensitivitas, dan confidence level sudah sesuai sebelum publish.</div>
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
            <div class="card-body p-4">
                <form method="post">
                    <!-- Hidden CSRF token for POST protection. -->
                    <input type="hidden" name="csrf_token" value="<?= e(csrf_token()); ?>">

                    <div class="row g-3">
                        <div class="col-md-6">
                            <label class="form-label">Kata slang *</label>
                            <input type="text" name="term" class="form-control" value="<?= e($slang['term']); ?>" required>
                        </div>
                        <div class="col-md-6">
                            <label class="form-label">Slug *</label>
                            <input type="text" name="slug" class="form-control" value="<?= e($slang['slug']); ?>" required>
                        </div>
                    </div>

                    <div class="mt-3">
                        <label class="form-label">Arti singkat *</label>
                        <input type="text" name="short_definition" class="form-control" value="<?= e($slang['short_definition']); ?>" required>
                    </div>

                    <div class="mt-3">
                        <label class="form-label">Arti lengkap</label>
                        <textarea name="long_definition" class="form-control" rows="4"><?= e((string) $slang['long_definition']); ?></textarea>
                    </div>

                    <div class="row g-3 mt-1">
                        <div class="col-md-6">
                            <label class="form-label">Padanan bahasa baku</label>
                            <input type="text" name="standard_equivalent" class="form-control" value="<?= e((string) $slang['standard_equivalent']); ?>">
                        </div>
                        <div class="col-md-6">
                            <label class="form-label">Kategori</label>
                            <select name="category_id" class="form-select">
                                <?php foreach ($categories as $category): ?>
                                    <option value="<?= e((string) $category['id']); ?>"<?= (int) $slang['category_id'] === (int) $category['id'] ? ' selected' : ''; ?>>
                                        <?= e($category['name']); ?>
                                    </option>
                                <?php endforeach; ?>
                            </select>
                        </div>
                    </div>

                    <div class="row g-3 mt-1">
                        <div class="col-md-6">
                            <label class="form-label">Contoh slang</label>
                            <textarea name="example_slang" class="form-control" rows="3"><?= e((string) $slang['example_slang']); ?></textarea>
                        </div>
                        <div class="col-md-6">
                            <label class="form-label">Contoh versi baku</label>
                            <textarea name="example_formal" class="form-control" rows="3"><?= e((string) $slang['example_formal']); ?></textarea>
                        </div>
                    </div>

                    <div class="mt-3">
                        <label class="form-label">Asal-usul</label>
                        <textarea name="origin" class="form-control" rows="3"><?= e((string) $slang['origin']); ?></textarea>
                    </div>

                    <div class="row g-3 mt-1">
                        <div class="col-md-4">
                            <label class="form-label">Formality</label>
                            <select name="formality_level" class="form-select">
                                <?php foreach ($formalityOptions as $value => $label): ?>
                                    <option value="<?= e($value); ?>"<?= $slang['formality_level'] === $value ? ' selected' : ''; ?>><?= e($label); ?></option>
                                <?php endforeach; ?>
                            </select>
                        </div>
                        <div class="col-md-4">
                            <label class="form-label">Sensitivity</label>
                            <select name="sensitivity_level" class="form-select">
                                <?php foreach ($sensitivityOptions as $value => $label): ?>
                                    <option value="<?= e($value); ?>"<?= $slang['sensitivity_level'] === $value ? ' selected' : ''; ?>><?= e($label); ?></option>
                                <?php endforeach; ?>
                            </select>
                        </div>
                        <div class="col-md-4">
                            <label class="form-label">Confidence</label>
                            <select name="confidence_level" class="form-select">
                                <?php foreach ($confidenceOptions as $value => $label): ?>
                                    <option value="<?= e($value); ?>"<?= $slang['confidence_level'] === $value ? ' selected' : ''; ?>><?= e($label); ?></option>
                                <?php endforeach; ?>
                            </select>
                        </div>
                    </div>

                    <div class="mt-3">
                        <label class="form-label">Review note</label>
                        <textarea name="review_note" class="form-control" rows="3"><?= e((string) $slang['review_note']); ?></textarea>
                    </div>

                    <div class="d-flex flex-wrap gap-2 mt-4">
                        <button type="submit" name="action" value="save" class="btn btn-outline-secondary">Simpan Draft Review</button>
                        <button type="submit" name="action" value="approve" class="btn btn-success">Approve & Publish</button>
                        <button type="submit" name="action" value="reject" class="btn btn-outline-danger">Reject</button>
                    </div>
                </form>
            </div>
        </div>
    <?php endif; ?>
</main>
<?php require __DIR__ . '/../includes/footer.php'; ?>
