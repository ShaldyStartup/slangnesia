<?php
declare(strict_types=1);

require_once __DIR__ . '/../includes/admin_check.php';
require_once __DIR__ . '/../config/database.php';
require_once __DIR__ . '/../config/helper.php';

sync_current_user_session($pdo);

$pageTitle = 'Hasil Import Slang | Slangnesia';
$pageDescription = 'Ringkasan import slang setelah review final.';

function normalize_review_rows_for_import(array $rows): array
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
            'status' => trim((string) ($row['status'] ?? '')) ?: 'pending',
            'sources' => trim((string) ($row['sources'] ?? '')),
            'skip' => !empty($row['skip']) ? '1' : '0',
            '_row_number' => (int) ($row['_row_number'] ?? ($index + 2)),
        ];
    }

    return $normalized;
}

function resolve_import_category_id(PDO $pdo, string $categoryValue): ?int
{
    $categoryValue = trim($categoryValue);
    if ($categoryValue === '') {
        return null;
    }

    $slug = slugify($categoryValue);
    $findStmt = $pdo->prepare('SELECT id FROM categories WHERE slug = ? OR LOWER(name) = ? LIMIT 1');
    $findStmt->execute([$slug, strtolower($categoryValue)]);
    $foundId = $findStmt->fetchColumn();
    if ($foundId) {
        return (int) $foundId;
    }

    $insertStmt = $pdo->prepare('INSERT INTO categories (name, slug, description, created_at, updated_at) VALUES (?, ?, NULL, NOW(), NOW())');
    $insertStmt->execute([$categoryValue, $slug]);
    return (int) $pdo->lastInsertId();
}

function ensure_import_tag_id(PDO $pdo, string $tagName): ?int
{
    $tagName = trim($tagName);
    if ($tagName === '') {
        return null;
    }

    $slug = slugify($tagName);
    $findStmt = $pdo->prepare('SELECT id FROM tags WHERE slug = ? OR LOWER(name) = ? LIMIT 1');
    $findStmt->execute([$slug, strtolower($tagName)]);
    $foundId = $findStmt->fetchColumn();
    if ($foundId) {
        return (int) $foundId;
    }

    $insertStmt = $pdo->prepare('INSERT INTO tags (name, slug, created_at) VALUES (?, ?, NOW())');
    $insertStmt->execute([$tagName, $slug]);
    return (int) $pdo->lastInsertId();
}

if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    $_SESSION['flash_import_error'] = 'Import final hanya bisa dilakukan dari halaman review.';
    redirect('/admin/import_slang.php');
}

if (!verify_csrf_token($_POST['csrf_token'] ?? null)) {
    $_SESSION['flash_import_error'] = 'Sesi form tidak valid. Silakan upload ulang CSV.';
    redirect('/admin/import_slang.php');
}

$previewMeta = $_SESSION['import_preview_meta'] ?? null;
if (!$previewMeta) {
    $_SESSION['flash_import_error'] = 'Preview import sudah tidak tersedia. Upload ulang CSV untuk melanjutkan.';
    redirect('/admin/import_slang.php');
}

$rows = normalize_review_rows_for_import($_POST['rows'] ?? []);
if (!$rows) {
    $_SESSION['flash_import_error'] = 'Tidak ada row review yang dikirim untuk import final.';
    redirect('/admin/import_slang.php');
}

$existingSlugMap = [];
$slugStmt = $pdo->query('SELECT id, slug FROM slang_terms');
foreach ($slugStmt->fetchAll() as $slugRow) {
    $existingSlugMap[(string) $slugRow['slug']] = (int) $slugRow['id'];
}

$existingCategoryLookup = [];
$categoryStmt = $pdo->query('SELECT name, slug FROM categories');
foreach ($categoryStmt->fetchAll() as $categoryRow) {
    $existingCategoryLookup[(string) $categoryRow['slug']] = true;
    $existingCategoryLookup[strtolower((string) $categoryRow['name'])] = true;
}

$fileSlugCounts = [];
foreach ($rows as $row) {
    $effectiveSlug = import_effective_slug($row);
    if ($effectiveSlug === '') {
        continue;
    }
    $fileSlugCounts[$effectiveSlug] = ($fileSlugCounts[$effectiveSlug] ?? 0) + 1;
}

$summary = [
    'total_rows' => count($rows),
    'inserted_rows' => 0,
    'updated_rows' => 0,
    'skipped_rows' => 0,
    'error_rows' => 0,
    'warning_rows' => 0,
    'status' => 'success',
];
$rowResults = [];
$sourceTableReady = table_exists($pdo, 'slang_sources');
$tagTableReady = table_exists($pdo, 'tags') && table_exists($pdo, 'slang_tags');
$importLogsReady = table_exists($pdo, 'import_logs');
$importLogErrorsReady = table_exists($pdo, 'import_log_errors');
$importErrorsForLog = [];

foreach ($rows as $index => $row) {
    $validation = validate_import_row($row, $existingSlugMap, $fileSlugCounts, $existingCategoryLookup, (string) ($previewMeta['duplicate_mode'] ?? 'skip'));
    $effectiveSlug = $validation['effective_slug'];
    $rowNumber = (int) $row['_row_number'];
    $action = 'skipped';

    if ($row['skip'] === '1') {
        $summary['skipped_rows']++;
        $rowResults[] = ['row_number' => $rowNumber, 'status' => 'skipped', 'messages' => ['Row ditandai skip oleh admin.']];
        continue;
    }

    if ($validation['status'] === 'error') {
        $summary['error_rows']++;
        $importErrorsForLog[] = ['row' => $rowNumber, 'message' => implode(' ', $validation['messages']), 'raw' => json_encode($row, JSON_UNESCAPED_UNICODE)];
        $rowResults[] = ['row_number' => $rowNumber, 'status' => 'error', 'messages' => $validation['messages']];
        continue;
    }

    if ($validation['status'] === 'warning') {
        $summary['warning_rows']++;
    }

    $existingId = $effectiveSlug !== '' ? ($existingSlugMap[$effectiveSlug] ?? null) : null;
    if ($existingId && (string) ($previewMeta['duplicate_mode'] ?? 'skip') === 'skip') {
        $summary['skipped_rows']++;
        $rowResults[] = ['row_number' => $rowNumber, 'status' => 'skipped', 'messages' => ['Slug sudah ada dan mode duplikat = skip.']];
        continue;
    }

    try {
        $pdo->beginTransaction();

        $categoryId = resolve_import_category_id($pdo, $row['category']);
        if ($categoryId === null) {
            throw new RuntimeException('Kategori tidak dapat diproses.');
        }

        if ($existingId && (string) ($previewMeta['duplicate_mode'] ?? 'skip') === 'update') {
            $updateSql = "
                UPDATE slang_terms
                SET term = ?, slug = ?, short_definition = ?, long_definition = ?, standard_equivalent = ?, example_slang = ?,
                    example_formal = ?, origin = ?, category_id = ?, formality_level = ?, sensitivity_level = ?,
                    confidence_level = ?, status = ?, updated_at = NOW()
            ";
            if (column_exists($pdo, 'slang_terms', 'published_at') && $row['status'] === 'published') {
                $updateSql .= ', published_at = COALESCE(published_at, NOW())';
            }
            $updateSql .= ' WHERE id = ?';

            $updateStmt = $pdo->prepare($updateSql);
            $updateStmt->execute([
                $row['term'],
                $effectiveSlug,
                $row['short_definition'],
                $row['long_definition'] !== '' ? $row['long_definition'] : null,
                $row['standard_equivalent'] !== '' ? $row['standard_equivalent'] : null,
                $row['example_slang'] !== '' ? $row['example_slang'] : null,
                $row['example_formal'] !== '' ? $row['example_formal'] : null,
                $row['origin'] !== '' ? $row['origin'] : null,
                $categoryId,
                $row['formality_level'],
                $row['sensitivity_level'],
                $row['confidence_level'],
                $row['status'],
                (int) $existingId,
            ]);
            $slangId = (int) $existingId;
            $summary['updated_rows']++;
            $action = 'updated';
        } else {
            $insertColumns = [
                'term', 'slug', 'short_definition', 'long_definition', 'standard_equivalent',
                'example_slang', 'example_formal', 'origin', 'category_id',
                'formality_level', 'sensitivity_level', 'confidence_level', 'status', 'created_by'
            ];
            $insertValues = array_fill(0, count($insertColumns), '?');
            $insertParams = [
                $row['term'],
                $effectiveSlug,
                $row['short_definition'],
                $row['long_definition'] !== '' ? $row['long_definition'] : null,
                $row['standard_equivalent'] !== '' ? $row['standard_equivalent'] : null,
                $row['example_slang'] !== '' ? $row['example_slang'] : null,
                $row['example_formal'] !== '' ? $row['example_formal'] : null,
                $row['origin'] !== '' ? $row['origin'] : null,
                $categoryId,
                $row['formality_level'],
                $row['sensitivity_level'],
                $row['confidence_level'],
                $row['status'],
                (int) current_user_id(),
            ];
            if (column_exists($pdo, 'slang_terms', 'published_at')) {
                $insertColumns[] = 'published_at';
                $insertValues[] = $row['status'] === 'published' ? 'NOW()' : 'NULL';
            }

            $insertStmt = $pdo->prepare('INSERT INTO slang_terms (' . implode(', ', $insertColumns) . ') VALUES (' . implode(', ', $insertValues) . ')');
            $insertStmt->execute($insertParams);
            $slangId = (int) $pdo->lastInsertId();
            $summary['inserted_rows']++;
            $action = 'inserted';
        }

        if ($tagTableReady) {
            $tagNames = array_filter(array_map('trim', explode(',', $row['tags'])));
            foreach ($tagNames as $tagName) {
                $tagId = ensure_import_tag_id($pdo, $tagName);
                if ($tagId === null) {
                    continue;
                }

                $pivotStmt = $pdo->prepare('SELECT id FROM slang_tags WHERE slang_id = ? AND tag_id = ? LIMIT 1');
                $pivotStmt->execute([$slangId, $tagId]);
                if (!$pivotStmt->fetch()) {
                    $insertPivotStmt = $pdo->prepare('INSERT INTO slang_tags (slang_id, tag_id) VALUES (?, ?)');
                    $insertPivotStmt->execute([$slangId, $tagId]);
                }
            }
        }

        if ($sourceTableReady && $row['sources'] !== '') {
            $sourceItems = parse_sources_field($row['sources']);
            $order = 0;
            foreach ($sourceItems as $sourceItem) {
                $sourceCheckStmt = $pdo->prepare('SELECT id FROM slang_sources WHERE slang_id = ? AND source_url = ? LIMIT 1');
                $sourceCheckStmt->execute([$slangId, $sourceItem['url']]);
                if ($sourceCheckStmt->fetch()) {
                    $order++;
                    continue;
                }

                $sourceInsertStmt = $pdo->prepare("
                    INSERT INTO slang_sources (slang_id, source_label, source_url, source_type, display_order, created_at)
                    VALUES (?, ?, ?, ?, ?, NOW())
                ");
                $sourceInsertStmt->execute([$slangId, $sourceItem['label'], $sourceItem['url'], $sourceItem['type'], $order]);
                $order++;
            }
        }

        $pdo->commit();

        if (!$existingId && $effectiveSlug !== '') {
            $existingSlugMap[$effectiveSlug] = $slangId;
        }

        $rowResults[] = ['row_number' => $rowNumber, 'status' => $action, 'messages' => $validation['messages']];
    } catch (Throwable $exception) {
        if ($pdo->inTransaction()) {
            $pdo->rollBack();
        }
        $summary['error_rows']++;
        $importErrorsForLog[] = ['row' => $rowNumber, 'message' => $exception->getMessage(), 'raw' => json_encode($row, JSON_UNESCAPED_UNICODE)];
        $rowResults[] = ['row_number' => $rowNumber, 'status' => 'error', 'messages' => [$exception->getMessage()]];
    }
}

if ($summary['inserted_rows'] === 0 && $summary['updated_rows'] === 0) {
    $summary['status'] = 'failed';
} elseif ($summary['error_rows'] > 0 || $summary['skipped_rows'] > 0) {
    $summary['status'] = 'partial';
}

if ($importLogsReady) {
    $notes = sprintf(
        'Preview rows: %d. Warning rows: %d. Duplicate mode: %s.',
        $summary['total_rows'],
        $summary['warning_rows'],
        (string) ($previewMeta['duplicate_mode'] ?? 'skip')
    );

    $logStmt = $pdo->prepare("
        INSERT INTO import_logs (imported_by, file_name, file_type, total_rows, inserted_rows, updated_rows, skipped_rows, error_rows, status, notes)
        VALUES (?, ?, 'csv', ?, ?, ?, ?, ?, ?, ?)
    ");
    $logStmt->execute([
        (int) current_user_id(),
        (string) ($previewMeta['original_file_name'] ?? 'import.csv'),
        $summary['total_rows'],
        $summary['inserted_rows'],
        $summary['updated_rows'],
        $summary['skipped_rows'],
        $summary['error_rows'],
        $summary['status'],
        $notes,
    ]);

    if ($importLogErrorsReady && $importErrorsForLog) {
        $importLogId = (int) $pdo->lastInsertId();
        $errorInsertStmt = $pdo->prepare('INSERT INTO import_log_errors (import_log_id, row_number, error_message, raw_data) VALUES (?, ?, ?, ?)');
        foreach ($importErrorsForLog as $errorRow) {
            $errorInsertStmt->execute([$importLogId, $errorRow['row'], $errorRow['message'], $errorRow['raw']]);
        }
    }
}

unset($_SESSION['import_preview_rows'], $_SESSION['import_preview_meta']);
?>
<?php require __DIR__ . '/../includes/header.php'; ?>
<?php require __DIR__ . '/../includes/navbar.php'; ?>
<main class="container py-5">
    <div class="d-flex flex-column flex-lg-row justify-content-between align-items-lg-center gap-3 mb-4">
        <div>
            <h1 class="h3 mb-1">Hasil Import Slang</h1>
            <p class="text-muted mb-0">Import final selesai diproses. Data preview telah dibersihkan dari session.</p>
        </div>
        <a href="<?= e(app_url('admin/import_slang.php')); ?>" class="btn btn-outline-primary">Kembali ke Import</a>
    </div>

    <div class="row g-3 mb-4">
        <div class="col-md-4 col-xl-2">
            <div class="card surface-card h-100"><div class="card-body p-3"><div class="small text-muted">Total</div><div class="h4 mb-0"><?= e((string) $summary['total_rows']); ?></div></div></div>
        </div>
        <div class="col-md-4 col-xl-2">
            <div class="card surface-card h-100"><div class="card-body p-3"><div class="small text-muted">Inserted</div><div class="h4 mb-0"><?= e((string) $summary['inserted_rows']); ?></div></div></div>
        </div>
        <div class="col-md-4 col-xl-2">
            <div class="card surface-card h-100"><div class="card-body p-3"><div class="small text-muted">Updated</div><div class="h4 mb-0"><?= e((string) $summary['updated_rows']); ?></div></div></div>
        </div>
        <div class="col-md-4 col-xl-2">
            <div class="card surface-card h-100"><div class="card-body p-3"><div class="small text-muted">Skipped</div><div class="h4 mb-0"><?= e((string) $summary['skipped_rows']); ?></div></div></div>
        </div>
        <div class="col-md-4 col-xl-2">
            <div class="card surface-card h-100"><div class="card-body p-3"><div class="small text-muted">Errors</div><div class="h4 mb-0"><?= e((string) $summary['error_rows']); ?></div></div></div>
        </div>
        <div class="col-md-4 col-xl-2">
            <div class="card surface-card h-100"><div class="card-body p-3"><div class="small text-muted">Warnings</div><div class="h4 mb-0"><?= e((string) $summary['warning_rows']); ?></div></div></div>
        </div>
    </div>

    <div class="alert <?= $summary['status'] === 'success' ? 'alert-success' : ($summary['status'] === 'partial' ? 'alert-warning' : 'alert-danger'); ?>">
        Status akhir import: <strong><?= e($summary['status']); ?></strong>
    </div>

    <div class="card surface-card">
        <div class="card-body p-4">
            <h2 class="h5 mb-3">Ringkasan per row</h2>
            <div class="table-responsive">
                <table class="table table-hover align-middle mb-0">
                    <thead>
                        <tr>
                            <th>Row</th>
                            <th>Hasil</th>
                            <th>Catatan</th>
                        </tr>
                    </thead>
                    <tbody>
                        <?php foreach ($rowResults as $rowResult): ?>
                            <?php
                                $badgeClass = match ($rowResult['status']) {
                                    'inserted', 'updated' => 'badge-soft-success',
                                    'skipped' => 'badge-soft-warning',
                                    default => 'badge-soft-danger',
                                };
                            ?>
                            <tr>
                                <td><?= e((string) $rowResult['row_number']); ?></td>
                                <td><span class="badge <?= e($badgeClass); ?>"><?= e(ucfirst((string) $rowResult['status'])); ?></span></td>
                                <td>
                                    <?php if (!$rowResult['messages']): ?>
                                        <span class="text-muted">Tidak ada catatan tambahan.</span>
                                    <?php else: ?>
                                        <ul class="mb-0 ps-3">
                                            <?php foreach ($rowResult['messages'] as $message): ?>
                                                <li><?= e($message); ?></li>
                                            <?php endforeach; ?>
                                        </ul>
                                    <?php endif; ?>
                                </td>
                            </tr>
                        <?php endforeach; ?>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</main>
<?php require __DIR__ . '/../includes/footer.php'; ?>
