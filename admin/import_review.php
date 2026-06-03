<?php
declare(strict_types=1);

require_once __DIR__ . '/../includes/admin_check.php';
require_once __DIR__ . '/../config/database.php';
require_once __DIR__ . '/../config/helper.php';

sync_current_user_session($pdo);

$pageTitle = 'Review Import Slang | Slangnesia';
$pageDescription = 'Review hasil parsing CSV sebelum import final.';

$previewRows = $_SESSION['import_preview_rows'] ?? [];
$previewMeta = $_SESSION['import_preview_meta'] ?? null;
if (!$previewRows || !$previewMeta) {
    $_SESSION['flash_import_error'] = 'Tidak ada data preview import untuk direview.';
    redirect('/admin/import_slang.php');
}

function normalize_review_rows(array $rows, string $importMode): array
{
    $normalized = [];
    foreach ($rows as $index => $row) {
        $normalized[] = [
            'term' => trim((string) ($row['term'] ?? '')),
            'slug' => trim((string) ($row['slug'] ?? '')),
            'short_definition' => trim((string) ($row['short_definition'] ?? '')),
            'long_definition' => trim((string) ($row['long_definition'] ?? '')),
            'standard_equivalent' => trim((string) ($row['standard_equivalent'] ?? '')),
            'example_slang' => trim((string) ($row['example_slang'] ?? '')),
            'example_formal' => trim((string) ($row['example_formal'] ?? '')),
            'origin' => trim((string) ($row['origin'] ?? '')),
            'category' => trim((string) ($row['category'] ?? '')),
            'tags' => trim((string) ($row['tags'] ?? '')),
            'formality_level' => trim((string) ($row['formality_level'] ?? '')) ?: 'informal',
            'sensitivity_level' => trim((string) ($row['sensitivity_level'] ?? '')) ?: 'aman',
            'confidence_level' => trim((string) ($row['confidence_level'] ?? '')) ?: 'emerging',
            'status' => trim((string) ($row['status'] ?? '')) ?: $importMode,
            'sources' => trim((string) ($row['sources'] ?? '')),
            'skip' => !empty($row['skip']) ? '1' : '0',
            '_row_number' => (int) ($row['_row_number'] ?? ($index + 2)),
        ];
    }

    return $normalized;
}

$rows = normalize_review_rows(is_array($previewRows) ? $previewRows : [], (string) ($previewMeta['import_mode'] ?? 'pending'));
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    if (!verify_csrf_token($_POST['csrf_token'] ?? null)) {
        $_SESSION['flash_import_error'] = 'Sesi form tidak valid. Silakan upload ulang CSV.';
        redirect('/admin/import_slang.php');
    }

    $rows = normalize_review_rows($_POST['rows'] ?? [], (string) ($previewMeta['import_mode'] ?? 'pending'));
}

$existingSlugMap = [];
$slugStmt = $pdo->query('SELECT id, slug FROM slang_terms');
foreach ($slugStmt->fetchAll() as $slugRow) {
    $existingSlugMap[(string) $slugRow['slug']] = (int) $slugRow['id'];
}

$existingCategoryLookup = [];
$categoryStmt = $pdo->query('SELECT name, slug FROM categories');
$categories = $categoryStmt->fetchAll();
foreach ($categories as $category) {
    $existingCategoryLookup[(string) $category['slug']] = true;
    $existingCategoryLookup[strtolower((string) $category['name'])] = true;
}

$fileSlugCounts = [];
foreach ($rows as $row) {
    $effectiveSlug = import_effective_slug($row);
    if ($effectiveSlug === '') {
        continue;
    }
    $fileSlugCounts[$effectiveSlug] = ($fileSlugCounts[$effectiveSlug] ?? 0) + 1;
}

$reviewResults = [];
$summary = ['valid' => 0, 'warning' => 0, 'error' => 0];
foreach ($rows as $index => $row) {
    $validation = validate_import_row($row, $existingSlugMap, $fileSlugCounts, $existingCategoryLookup, (string) ($previewMeta['duplicate_mode'] ?? 'skip'));
    $reviewResults[$index] = $validation;
    $summary[$validation['status']]++;
}
?>
<?php require __DIR__ . '/../includes/header.php'; ?>
<?php require __DIR__ . '/../includes/navbar.php'; ?>
<main class="container py-5">
    <div class="d-flex flex-column flex-lg-row justify-content-between align-items-lg-center gap-3 mb-4">
        <div>
            <h1 class="h3 mb-1">Review Import Slang</h1>
            <p class="text-muted mb-0">Periksa, edit, dan skip row yang diperlukan sebelum import final.</p>
        </div>
        <div class="d-flex flex-wrap gap-2">
            <a href="<?= e(app_url('admin/import_slang.php')); ?>" class="btn btn-outline-secondary">Kembali</a>
            <a href="<?= e(app_url('admin/import_slang.php?cancel_preview=1')); ?>" class="btn btn-outline-danger">Batalkan Import</a>
        </div>
    </div>

    <div class="row g-3 mb-4">
        <div class="col-lg-8">
            <div class="card surface-card h-100">
                <div class="card-body p-4">
                    <div class="small text-muted mb-1">File asli</div>
                    <div class="fw-semibold mb-3"><?= e((string) ($previewMeta['original_file_name'] ?? 'import.csv')); ?></div>
                    <div class="small text-muted mb-1">Mode import</div>
                    <div class="mb-3"><?= e((string) ($previewMeta['import_mode'] ?? 'pending')); ?> &middot; duplikat: <?= e((string) ($previewMeta['duplicate_mode'] ?? 'skip')); ?></div>
                    <div class="small text-muted">Validasi akhir tetap dijalankan lagi di server saat import final.</div>
                </div>
            </div>
        </div>
        <div class="col-lg-4">
            <div class="card surface-card h-100">
                <div class="card-body p-4">
                    <div class="fw-semibold mb-3">Ringkasan Preview</div>
                    <div class="d-flex flex-wrap gap-2">
                        <span class="badge badge-soft-success">Valid: <?= e((string) $summary['valid']); ?></span>
                        <span class="badge badge-soft-warning">Warning: <?= e((string) $summary['warning']); ?></span>
                        <span class="badge badge-soft-danger">Error: <?= e((string) $summary['error']); ?></span>
                        <span class="badge badge-soft-secondary">Total: <?= e((string) count($rows)); ?></span>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <form method="post" action="<?= e(app_url('admin/import_confirm.php')); ?>">
        <input type="hidden" name="csrf_token" value="<?= e(csrf_token()); ?>">
        <div class="card surface-card">
            <div class="card-body p-0">
                <div class="table-responsive review-import-table">
                    <table class="table table-hover align-top mb-0">
                        <thead>
                            <tr>
                                <th>Skip</th>
                                <th>Row</th>
                                <th>Status</th>
                                <th>Term</th>
                                <th>Slug</th>
                                <th>Short Definition</th>
                                <th>Long Definition</th>
                                <th>Standard Equivalent</th>
                                <th>Example Slang</th>
                                <th>Example Formal</th>
                                <th>Origin</th>
                                <th>Category</th>
                                <th>Tags</th>
                                <th>Formality</th>
                                <th>Sensitivity</th>
                                <th>Confidence</th>
                                <th>Status</th>
                                <th>Sources</th>
                                <th>Pesan Validasi</th>
                            </tr>
                        </thead>
                        <tbody>
                            <?php foreach ($rows as $index => $row): ?>
                                <?php $validation = $reviewResults[$index]; ?>
                                <?php
                                    $statusBadgeClass = match ($validation['status']) {
                                        'valid' => 'badge-soft-success',
                                        'warning' => 'badge-soft-warning',
                                        default => 'badge-soft-danger',
                                    };
                                ?>
                                <tr>
                                    <td>
                                        <input type="checkbox" class="form-check-input" name="rows[<?= e((string) $index); ?>][skip]" value="1"<?= $row['skip'] === '1' ? ' checked' : ''; ?>>
                                    </td>
                                    <td>
                                        <?= e((string) $row['_row_number']); ?>
                                        <input type="hidden" name="rows[<?= e((string) $index); ?>][_row_number]" value="<?= e((string) $row['_row_number']); ?>">
                                    </td>
                                    <td><span class="badge <?= e($statusBadgeClass); ?>"><?= e(ucfirst($validation['status'])); ?></span></td>
                                    <td><input type="text" class="form-control form-control-sm import-field import-field-md" name="rows[<?= e((string) $index); ?>][term]" value="<?= e($row['term']); ?>"></td>
                                    <td><input type="text" class="form-control form-control-sm import-field import-field-md" name="rows[<?= e((string) $index); ?>][slug]" value="<?= e($row['slug']); ?>"></td>
                                    <td><textarea class="form-control form-control-sm import-field import-field-lg import-field-compact" rows="2" name="rows[<?= e((string) $index); ?>][short_definition]"><?= e($row['short_definition']); ?></textarea></td>
                                    <td><textarea class="form-control form-control-sm import-field import-field-xl import-field-compact" rows="2" name="rows[<?= e((string) $index); ?>][long_definition]"><?= e($row['long_definition']); ?></textarea></td>
                                    <td><textarea class="form-control form-control-sm import-field import-field-lg import-field-compact" rows="2" name="rows[<?= e((string) $index); ?>][standard_equivalent]"><?= e($row['standard_equivalent']); ?></textarea></td>
                                    <td><textarea class="form-control form-control-sm import-field import-field-lg import-field-compact" rows="2" name="rows[<?= e((string) $index); ?>][example_slang]"><?= e($row['example_slang']); ?></textarea></td>
                                    <td><textarea class="form-control form-control-sm import-field import-field-lg import-field-compact" rows="2" name="rows[<?= e((string) $index); ?>][example_formal]"><?= e($row['example_formal']); ?></textarea></td>
                                    <td><textarea class="form-control form-control-sm import-field import-field-lg import-field-compact" rows="2" name="rows[<?= e((string) $index); ?>][origin]"><?= e($row['origin']); ?></textarea></td>
                                    <td><input type="text" class="form-control form-control-sm import-field import-field-md" name="rows[<?= e((string) $index); ?>][category]" value="<?= e($row['category']); ?>" list="category-options"></td>
                                    <td><input type="text" class="form-control form-control-sm import-field import-field-sm" name="rows[<?= e((string) $index); ?>][tags]" value="<?= e($row['tags']); ?>"></td>
                                    <td>
                                        <select class="form-select form-select-sm import-field import-field-select" name="rows[<?= e((string) $index); ?>][formality_level]">
                                            <?php foreach (import_allowed_formality_levels() as $option): ?>
                                                <option value="<?= e($option); ?>"<?= $row['formality_level'] === $option ? ' selected' : ''; ?>><?= e($option); ?></option>
                                            <?php endforeach; ?>
                                        </select>
                                    </td>
                                    <td>
                                        <select class="form-select form-select-sm import-field import-field-select" name="rows[<?= e((string) $index); ?>][sensitivity_level]">
                                            <?php foreach (import_allowed_sensitivity_levels() as $option): ?>
                                                <option value="<?= e($option); ?>"<?= $row['sensitivity_level'] === $option ? ' selected' : ''; ?>><?= e($option); ?></option>
                                            <?php endforeach; ?>
                                        </select>
                                    </td>
                                    <td>
                                        <select class="form-select form-select-sm import-field import-field-select" name="rows[<?= e((string) $index); ?>][confidence_level]">
                                            <?php foreach (import_allowed_confidence_levels() as $option): ?>
                                                <option value="<?= e($option); ?>"<?= $row['confidence_level'] === $option ? ' selected' : ''; ?>><?= e($option); ?></option>
                                            <?php endforeach; ?>
                                        </select>
                                    </td>
                                    <td>
                                        <select class="form-select form-select-sm import-field import-field-select" name="rows[<?= e((string) $index); ?>][status]">
                                            <?php foreach (import_allowed_statuses() as $option): ?>
                                                <option value="<?= e($option); ?>"<?= $row['status'] === $option ? ' selected' : ''; ?>><?= e($option); ?></option>
                                            <?php endforeach; ?>
                                        </select>
                                    </td>
                                    <td><textarea class="form-control form-control-sm import-field import-field-xl import-field-compact" rows="2" name="rows[<?= e((string) $index); ?>][sources]"><?= e($row['sources']); ?></textarea></td>
                                    <td class="small">
                                        <?php if (!$validation['messages']): ?>
                                            <div class="review-validation-box">
                                                <span class="text-success">Siap diimport.</span>
                                            </div>
                                        <?php else: ?>
                                            <div class="review-validation-box">
                                                <ul class="mb-0 ps-3">
                                                    <?php foreach ($validation['messages'] as $message): ?>
                                                        <li><?= e($message); ?></li>
                                                    <?php endforeach; ?>
                                                </ul>
                                            </div>
                                        <?php endif; ?>
                                    </td>
                                </tr>
                            <?php endforeach; ?>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>

        <datalist id="category-options">
            <?php foreach ($categories as $category): ?>
                <option value="<?= e((string) $category['name']); ?>"></option>
                <option value="<?= e((string) $category['slug']); ?>"></option>
            <?php endforeach; ?>
        </datalist>

        <div class="d-flex flex-column flex-md-row gap-2 justify-content-between align-items-md-center mt-4">
            <div class="small text-muted">Row dengan status error tidak akan diimport sampai diperbaiki atau di-skip.</div>
            <div class="d-flex flex-wrap gap-2">
                <button type="submit" formaction="<?= e(app_url('admin/import_review.php')); ?>" class="btn btn-outline-secondary">Perbarui Validasi</button>
                <button type="submit" class="btn btn-primary">Import Data yang Sudah Direview</button>
            </div>
        </div>
    </form>
</main>
<?php require __DIR__ . '/../includes/footer.php'; ?>
