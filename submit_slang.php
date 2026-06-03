<?php
declare(strict_types=1);

// Only logged-in users may submit new slang entries.
require_once __DIR__ . '/includes/auth_check.php';
require_once __DIR__ . '/config/database.php';
require_once __DIR__ . '/config/helper.php';

sync_current_user_session($pdo);

$requestPath = basename(parse_url($_SERVER['REQUEST_URI'] ?? '', PHP_URL_PATH) ?: '');
$pageTitle = 'Tambah Slang Baru | Slangnesia';
$pageDescription = 'Kirim istilah slang baru ke Slangnesia untuk direview admin sebelum dipublikasikan.';
$canonicalUrl = seo_url('submit');
$ogType = 'website';
$robotsMeta = 'noindex,follow';
$errors = [];
$successMessage = null;

if ($_SERVER['REQUEST_METHOD'] === 'GET' && $requestPath === 'submit_slang.php') {
    header('Location: ' . app_url('submit'), true, 301);
    exit;
}

if (!can_user_contribute()) {
    http_response_code(403);
    $errors[] = contribution_block_message();
}

// Load options for select inputs.
$categories = $pdo->query('SELECT id, name FROM categories ORDER BY name ASC')->fetchAll();
$tags = $pdo->query('SELECT id, name, slug FROM tags ORDER BY name ASC')->fetchAll();

// Create lookup arrays for quick validation.
$validCategoryIds = array_map(static fn(array $row): int => (int) $row['id'], $categories);
$validTagIds = array_map(static fn(array $row): int => (int) $row['id'], $tags);

// Keep form values when validation fails.
$formData = [
    'term' => '',
    'short_definition' => '',
    'long_definition' => '',
    'standard_equivalent' => '',
    'example_slang' => '',
    'example_formal' => '',
    'origin' => '',
    'category_id' => '',
    'formality_level' => 'informal',
    'sensitivity_level' => 'aman',
];
$selectedTags = [];

if ($_SERVER['REQUEST_METHOD'] === 'POST' && can_user_contribute()) {
    // CSRF check for submission form.
    if (!verify_csrf_token($_POST['csrf_token'] ?? null)) {
        $errors[] = 'Sesi form tidak valid. Silakan muat ulang halaman.';
    }

    // Read and normalize form input.
    $formData['term'] = trim($_POST['term'] ?? '');
    $formData['short_definition'] = trim($_POST['short_definition'] ?? '');
    $formData['long_definition'] = trim($_POST['long_definition'] ?? '');
    $formData['standard_equivalent'] = trim($_POST['standard_equivalent'] ?? '');
    $formData['example_slang'] = trim($_POST['example_slang'] ?? '');
    $formData['example_formal'] = trim($_POST['example_formal'] ?? '');
    $formData['origin'] = trim($_POST['origin'] ?? '');
    $formData['category_id'] = (string) ($_POST['category_id'] ?? '');
    $formData['formality_level'] = (string) ($_POST['formality_level'] ?? 'informal');
    $formData['sensitivity_level'] = (string) ($_POST['sensitivity_level'] ?? 'aman');
    $selectedTags = array_map('intval', $_POST['tag_ids'] ?? []);

    // Required field validation.
    if ($formData['term'] === '') {
        $errors[] = 'Kata slang wajib diisi.';
    }
    if ($formData['short_definition'] === '') {
        $errors[] = 'Arti singkat wajib diisi.';
    }
    if ($formData['category_id'] === '' || !in_array((int) $formData['category_id'], $validCategoryIds, true)) {
        $errors[] = 'Kategori wajib dipilih.';
    }

    // Enum validation to keep values consistent with database schema.
    $validFormality = ['sangat_informal', 'informal', 'netral', 'semi_formal'];
    if (!in_array($formData['formality_level'], $validFormality, true)) {
        $errors[] = 'Formality level tidak valid.';
    }
    $validSensitivity = ['aman', 'kasar', 'vulgar', 'ofensif', 'sensitif'];
    if (!in_array($formData['sensitivity_level'], $validSensitivity, true)) {
        $errors[] = 'Sensitivity level tidak valid.';
    }

    // Filter selected tags to known IDs only.
    $selectedTags = array_values(array_unique(array_filter(
        $selectedTags,
        static fn(int $id): bool => in_array($id, $validTagIds, true)
    )));

    // Generate slug and ensure it does not already exist.
    $slug = slugify($formData['term']);
    if (!$errors) {
        $slugCheckStmt = $pdo->prepare('SELECT id FROM slang_terms WHERE slug = ? LIMIT 1');
        $slugCheckStmt->execute([$slug]);
        if ($slugCheckStmt->fetch()) {
            $errors[] = 'Kata slang dengan slug yang sama sudah ada. Coba gunakan variasi istilah lain.';
        }
    }

    if (!$errors) {
        // Insert slang as pending and link optional tags.
        $pdo->beginTransaction();
        try {
            $insertStmt = $pdo->prepare("
                INSERT INTO slang_terms (
                    term, slug, short_definition, long_definition, standard_equivalent, example_slang, example_formal, origin,
                    category_id, formality_level, sensitivity_level, confidence_level, status, created_by
                ) VALUES (
                    ?, ?, ?, ?, ?, ?, ?, ?,
                    ?, ?, ?, 'emerging', 'pending', ?
                )
            ");
            $insertStmt->execute([
                $formData['term'],
                $slug,
                $formData['short_definition'],
                $formData['long_definition'] !== '' ? $formData['long_definition'] : null,
                $formData['standard_equivalent'] !== '' ? $formData['standard_equivalent'] : null,
                $formData['example_slang'] !== '' ? $formData['example_slang'] : null,
                $formData['example_formal'] !== '' ? $formData['example_formal'] : null,
                $formData['origin'] !== '' ? $formData['origin'] : null,
                (int) $formData['category_id'],
                $formData['formality_level'],
                $formData['sensitivity_level'],
                current_user_id(),
            ]);

            $slangId = (int) $pdo->lastInsertId();

            if ($selectedTags) {
                $tagInsertStmt = $pdo->prepare('INSERT INTO slang_tags (slang_id, tag_id) VALUES (?, ?)');
                foreach ($selectedTags as $tagId) {
                    $tagInsertStmt->execute([$slangId, $tagId]);
                }
            }

            $pdo->commit();

            $successMessage = 'Terima kasih! Slang yang kamu kirim sedang menunggu review admin.';
            $formData = [
                'term' => '',
                'short_definition' => '',
                'long_definition' => '',
                'standard_equivalent' => '',
                'example_slang' => '',
                'example_formal' => '',
                'origin' => '',
                'category_id' => '',
                'formality_level' => 'informal',
                'sensitivity_level' => 'aman',
            ];
            $selectedTags = [];
        } catch (Throwable $e) {
            $pdo->rollBack();
            $errors[] = 'Gagal menyimpan slang. Coba lagi.';
        }
    }
}
?>
<?php require __DIR__ . '/includes/header.php'; ?>
<?php require __DIR__ . '/includes/navbar.php'; ?>
<main class="container py-5" style="max-width: 960px;">
    <h1 class="h3 mb-3">Tambah Slang Baru</h1>

    <div class="card surface-card mb-4">
        <div class="card-body">
            Bantu Slangnesia mendokumentasikan bahasa gaul Indonesia. Isi data sejelas mungkin. Slang yang kamu kirim akan direview admin sebelum tampil publik.
        </div>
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
        <div class="card-body p-4">
            <form method="post">
                <!-- Hidden CSRF token for POST protection. -->
                <input type="hidden" name="csrf_token" value="<?= e(csrf_token()); ?>">

                <h2 class="h5 mb-3">Informasi utama</h2>
                <div class="mb-3">
                    <label class="form-label">Kata slang *</label>
                    <input type="text" name="term" class="form-control" value="<?= e($formData['term']); ?>" required>
                </div>
                <div class="mb-3">
                    <label class="form-label">Arti singkat *</label>
                    <input type="text" name="short_definition" class="form-control" value="<?= e($formData['short_definition']); ?>" required>
                </div>
                <div class="mb-3">
                    <label class="form-label">Arti lengkap</label>
                    <textarea name="long_definition" class="form-control" rows="4"><?= e($formData['long_definition']); ?></textarea>
                </div>
                <div class="mb-4">
                    <label class="form-label">Kategori *</label>
                    <select name="category_id" class="form-select" required>
                        <option value="">Pilih kategori</option>
                        <?php foreach ($categories as $category): ?>
                            <option value="<?= e((string) $category['id']); ?>"<?= $formData['category_id'] === (string) $category['id'] ? ' selected' : ''; ?>>
                                <?= e($category['name']); ?>
                            </option>
                        <?php endforeach; ?>
                    </select>
                </div>

                <h2 class="h5 mb-3">Bahasa baku dan contoh</h2>
                <div class="mb-3">
                    <label class="form-label">Padanan bahasa baku</label>
                    <input type="text" name="standard_equivalent" class="form-control" value="<?= e($formData['standard_equivalent']); ?>">
                </div>
                <div class="mb-3">
                    <label class="form-label">Contoh kalimat slang</label>
                    <textarea name="example_slang" class="form-control" rows="3"><?= e($formData['example_slang']); ?></textarea>
                </div>
                <div class="mb-4">
                    <label class="form-label">Contoh versi baku</label>
                    <textarea name="example_formal" class="form-control" rows="3"><?= e($formData['example_formal']); ?></textarea>
                </div>

                <h2 class="h5 mb-3">Konteks tambahan</h2>
                <div class="mb-3">
                    <label class="form-label">Asal-usul</label>
                    <textarea name="origin" class="form-control" rows="3"><?= e($formData['origin']); ?></textarea>
                </div>
                <div class="mb-3">
                    <label class="form-label">Tag</label>
                    <select name="tag_ids[]" class="form-select" multiple size="6">
                        <?php foreach ($tags as $tag): ?>
                            <option value="<?= e((string) $tag['id']); ?>"<?= in_array((int) $tag['id'], $selectedTags, true) ? ' selected' : ''; ?>>
                                <?= e($tag['name']); ?> (<?= e($tag['slug']); ?>)
                            </option>
                        <?php endforeach; ?>
                    </select>
                    <div class="form-text">Boleh pilih lebih dari satu tag.</div>
                </div>
                <div class="row g-3 mb-4">
                    <div class="col-md-6">
                        <label class="form-label">Formality level</label>
                        <select name="formality_level" class="form-select">
                            <option value="sangat_informal"<?= $formData['formality_level'] === 'sangat_informal' ? ' selected' : ''; ?>>Sangat informal</option>
                            <option value="informal"<?= $formData['formality_level'] === 'informal' ? ' selected' : ''; ?>>Informal</option>
                            <option value="netral"<?= $formData['formality_level'] === 'netral' ? ' selected' : ''; ?>>Netral</option>
                            <option value="semi_formal"<?= $formData['formality_level'] === 'semi_formal' ? ' selected' : ''; ?>>Semi-formal</option>
                        </select>
                    </div>
                    <div class="col-md-6">
                        <label class="form-label">Sensitivity level</label>
                        <select name="sensitivity_level" class="form-select">
                            <option value="aman"<?= $formData['sensitivity_level'] === 'aman' ? ' selected' : ''; ?>>Aman</option>
                            <option value="kasar"<?= $formData['sensitivity_level'] === 'kasar' ? ' selected' : ''; ?>>Kasar</option>
                            <option value="vulgar"<?= $formData['sensitivity_level'] === 'vulgar' ? ' selected' : ''; ?>>Vulgar</option>
                            <option value="ofensif"<?= $formData['sensitivity_level'] === 'ofensif' ? ' selected' : ''; ?>>Ofensif</option>
                            <option value="sensitif"<?= $formData['sensitivity_level'] === 'sensitif' ? ' selected' : ''; ?>>Sensitif</option>
                        </select>
                    </div>
                </div>

                <button type="submit" class="btn btn-primary">Kirim untuk Review</button>
            </form>
        </div>
    </div>
</main>
<?php require __DIR__ . '/includes/footer.php'; ?>
