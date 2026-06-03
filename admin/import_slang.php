<?php
declare(strict_types=1);

require_once __DIR__ . '/../includes/admin_check.php';
require_once __DIR__ . '/../config/database.php';
require_once __DIR__ . '/../config/helper.php';

sync_current_user_session($pdo);

$pageTitle = 'Import Data Slang | Slangnesia';
$pageDescription = 'Upload data slang dalam format CSV lalu review sebelum import final.';
$errors = [];
$importLogsReady = table_exists($pdo, 'import_logs');
$requiredHeaders = ['term', 'short_definition', 'category'];
$flashSuccess = $_SESSION['flash_import_success'] ?? null;
$flashError = $_SESSION['flash_import_error'] ?? null;
unset($_SESSION['flash_import_success'], $_SESSION['flash_import_error']);

if (isset($_GET['cancel_preview'])) {
    unset($_SESSION['import_preview_rows'], $_SESSION['import_preview_meta']);
    $_SESSION['flash_import_success'] = 'Preview import dibatalkan.';
    redirect('/admin/import_slang.php');
}

$importMode = (string) ($_POST['import_mode'] ?? 'pending');
$duplicateMode = (string) ($_POST['duplicate_mode'] ?? 'skip');
if (!in_array($importMode, ['pending', 'published'], true)) {
    $importMode = 'pending';
}
if (!in_array($duplicateMode, ['skip', 'update'], true)) {
    $duplicateMode = 'skip';
}

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    if (!verify_csrf_token($_POST['csrf_token'] ?? null)) {
        $errors[] = 'Sesi form tidak valid. Silakan muat ulang halaman.';
    }

    if (!isset($_FILES['import_file']) || (int) $_FILES['import_file']['error'] === UPLOAD_ERR_NO_FILE) {
        $errors[] = 'File import wajib dipilih.';
    }

    if (!$errors) {
        $upload = $_FILES['import_file'];
        $originalName = trim((string) ($upload['name'] ?? 'import.csv'));
        $extension = strtolower(pathinfo($originalName, PATHINFO_EXTENSION));

        if ($extension !== 'csv') {
            if ($extension === 'xlsx') {
                $errors[] = 'Upload XLSX belum didukung langsung. Simpan file Excel sebagai CSV UTF-8 terlebih dahulu.';
            } else {
                $errors[] = 'Format file tidak didukung. Gunakan CSV.';
            }
        }

        if ((int) ($upload['size'] ?? 0) > 5 * 1024 * 1024) {
            $errors[] = 'Ukuran file maksimal 5MB.';
        }

        if ((int) ($upload['error'] ?? UPLOAD_ERR_OK) !== UPLOAD_ERR_OK) {
            $errors[] = 'Upload file gagal.';
        }
    }

    if (!$errors) {
        $handle = fopen((string) $_FILES['import_file']['tmp_name'], 'rb');
        if ($handle === false) {
            $errors[] = 'File import tidak dapat dibaca.';
        } else {
            $headerRow = fgetcsv($handle);
            if (!$headerRow) {
                $errors[] = 'CSV kosong atau header tidak terbaca.';
            } else {
                $headerMap = [];
                foreach ($headerRow as $index => $headerValue) {
                    $headerMap[normalize_import_header((string) $headerValue)] = $index;
                }

                $missingHeaders = [];
                foreach ($requiredHeaders as $requiredHeader) {
                    if (!array_key_exists($requiredHeader, $headerMap)) {
                        $missingHeaders[] = $requiredHeader;
                    }
                }

                if ($missingHeaders) {
                    $errors[] = 'Kolom wajib tidak lengkap. Header yang hilang: ' . implode(', ', $missingHeaders) . '.';
                }

                if (!$errors) {
                    $rows = [];
                    $rowNumber = 1;
                    $knownColumns = [
                        'term',
                        'slug',
                        'short_definition',
                        'long_definition',
                        'standard_equivalent',
                        'example_slang',
                        'example_formal',
                        'origin',
                        'category',
                        'tags',
                        'formality_level',
                        'sensitivity_level',
                        'confidence_level',
                        'status',
                        'sources',
                    ];

                    while (($row = fgetcsv($handle)) !== false) {
                        $rowNumber++;
                        $mapped = [];
                        foreach ($knownColumns as $column) {
                            $mapped[$column] = trim((string) ($row[$headerMap[$column]] ?? ''));
                        }

                        if ($mapped['term'] === '' && $mapped['short_definition'] === '' && $mapped['category'] === '') {
                            continue;
                        }

                        if ($mapped['formality_level'] === '') {
                            $mapped['formality_level'] = 'informal';
                        }
                        if ($mapped['sensitivity_level'] === '') {
                            $mapped['sensitivity_level'] = 'aman';
                        }
                        if ($mapped['confidence_level'] === '') {
                            $mapped['confidence_level'] = 'emerging';
                        }
                        if ($mapped['status'] === '') {
                            $mapped['status'] = $importMode;
                        }

                        $mapped['_row_number'] = $rowNumber;
                        $rows[] = $mapped;
                    }

                    if (!$rows) {
                        $errors[] = 'Tidak ada row data yang bisa direview dari CSV ini.';
                    } else {
                        $_SESSION['import_preview_rows'] = $rows;
                        $_SESSION['import_preview_meta'] = [
                            'original_file_name' => trim((string) ($_FILES['import_file']['name'] ?? 'import.csv')),
                            'total_rows' => count($rows),
                            'detected_headers' => array_keys($headerMap),
                            'timestamp' => date('Y-m-d H:i:s'),
                            'import_mode' => $importMode,
                            'duplicate_mode' => $duplicateMode,
                        ];

                        redirect('/admin/import_review.php');
                    }
                }
            }

            fclose($handle);
        }
    }
}

$recentLogs = [];
if ($importLogsReady) {
    $logsStmt = $pdo->query("
        SELECT il.*, u.name AS importer_name
        FROM import_logs il
        LEFT JOIN users u ON u.id = il.imported_by
        ORDER BY il.created_at DESC, il.id DESC
        LIMIT 10
    ");
    $recentLogs = $logsStmt->fetchAll();
}
?>
<?php require __DIR__ . '/../includes/header.php'; ?>
<?php require __DIR__ . '/../includes/navbar.php'; ?>
<main class="container py-5">
    <div class="d-flex flex-column flex-lg-row justify-content-between align-items-lg-center gap-3 mb-4">
        <div>
            <h1 class="h3 mb-1">Import Data Slang</h1>
            <p class="text-muted mb-0">Upload CSV, review hasil parsing, edit row yang perlu, lalu lakukan import final.</p>
        </div>
        <a href="dashboard.php" class="btn btn-outline-secondary">Kembali ke Dashboard</a>
    </div>

    <?php if ($flashSuccess): ?>
        <div class="alert alert-success"><?= e($flashSuccess); ?></div>
    <?php endif; ?>
    <?php if ($flashError): ?>
        <div class="alert alert-danger"><?= e($flashError); ?></div>
    <?php endif; ?>

    <?php if (!$importLogsReady): ?>
        <div class="alert alert-warning">Tabel <code>import_logs</code> belum ada. Jalankan migration import log agar riwayat impor tersimpan.</div>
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

    <div class="row g-4">
        <div class="col-lg-7">
            <section class="card surface-card mb-4">
                <div class="card-body p-4">
                    <h2 class="h5 mb-3">Template Import</h2>
                    <p class="text-muted mb-3">Gunakan Contoh CSV sebagai acuan format, lalu ubah isinya sesuai kebutuhan.</p>
                    <div class="d-flex flex-wrap gap-2 mb-3">
                        <a href="download_template.php?file=sample" class="btn btn-outline-primary">Download Contoh CSV</a>
                        <a href="download_template.php?file=readme" class="btn btn-outline-secondary" target="_blank" rel="noopener noreferrer">Panduan Format</a>
                    </div>
                    <div class="small text-muted">
                        Excel `.xlsx` belum diimport langsung. Isi contoh CSV di Excel atau Google Sheets, lalu export sebagai CSV UTF-8 sebelum diupload.
                    </div>
                </div>
            </section>

            <section class="card surface-card mb-4">
                <div class="card-body p-4">
                    <form method="post" enctype="multipart/form-data" class="row g-3">
                        <input type="hidden" name="csrf_token" value="<?= e(csrf_token()); ?>">
                        <div class="col-12">
                            <label class="form-label">File CSV *</label>
                            <input type="file" name="import_file" class="form-control" accept=".csv,text/csv,application/vnd.ms-excel">
                            <div class="form-text">Upload tidak akan langsung mengubah database. Data akan masuk ke halaman review terlebih dahulu.</div>
                        </div>
                        <div class="col-md-6">
                            <label class="form-label">Mode import</label>
                            <select name="import_mode" class="form-select">
                                <option value="pending"<?= $importMode === 'pending' ? ' selected' : ''; ?>>Import as pending</option>
                                <option value="published"<?= $importMode === 'published' ? ' selected' : ''; ?>>Import as published</option>
                            </select>
                        </div>
                        <div class="col-md-6">
                            <label class="form-label">Penanganan duplikat</label>
                            <select name="duplicate_mode" class="form-select">
                                <option value="skip"<?= $duplicateMode === 'skip' ? ' selected' : ''; ?>>Skip duplicates</option>
                                <option value="update"<?= $duplicateMode === 'update' ? ' selected' : ''; ?>>Update existing by slug</option>
                            </select>
                        </div>
                        <div class="col-12">
                            <button type="submit" class="btn btn-primary">Upload untuk Direview</button>
                        </div>
                    </form>
                </div>
            </section>

            <section class="card surface-card">
                <div class="card-body p-4">
                    <h2 class="h5 mb-3">Cara Import dari Excel</h2>
                    <ol class="mb-3">
                        <li>Download Contoh CSV.</li>
                        <li>Buka file di Excel atau Google Sheets.</li>
                        <li>Isi data sesuai kolom.</li>
                        <li>Simpan atau export sebagai CSV UTF-8.</li>
                        <li>Upload CSV di halaman ini.</li>
                        <li>Review dan edit row yang diperlukan.</li>
                        <li>Klik import final setelah semua data siap.</li>
                    </ol>
                    <div class="alert alert-warning small mb-0">
                        Jangan mengubah nama kolom header. Jangan menghapus kolom wajib. Gunakan koma untuk memisahkan tags. Gunakan titik koma untuk memisahkan beberapa sources. Format sources: <code>Label|URL</code>.
                    </div>
                </div>
            </section>
        </div>

        <div class="col-lg-5">
            <section class="card surface-card mb-4">
                <div class="card-body p-4">
                    <h2 class="h5 mb-3">Flow Import Baru</h2>
                    <ol class="mb-0 small">
                        <li>Upload CSV.</li>
                        <li>Sistem parse CSV dan simpan preview sementara di session.</li>
                        <li>Admin review, edit, atau skip row.</li>
                        <li>Validasi final dijalankan ulang di server.</li>
                        <li>Hanya row yang lolos yang masuk ke database.</li>
                    </ol>
                </div>
            </section>

            <section class="card surface-card">
                <div class="card-body p-4">
                    <h2 class="h5 mb-3">Riwayat Import Terakhir</h2>
                    <?php if (!$importLogsReady): ?>
                        <div class="alert alert-secondary mb-0">Riwayat import akan muncul setelah migration log dijalankan.</div>
                    <?php elseif (!$recentLogs): ?>
                        <div class="alert alert-secondary mb-0">Belum ada log import.</div>
                    <?php else: ?>
                        <div class="vstack gap-3">
                            <?php foreach ($recentLogs as $log): ?>
                                <div class="border rounded p-3">
                                    <div class="d-flex justify-content-between align-items-start gap-2 mb-2">
                                        <div class="fw-semibold"><?= e((string) $log['file_name']); ?></div>
                                        <span class="badge <?= e(badge_class('status', (string) $log['status'])); ?>"><?= e(ucfirst((string) $log['status'])); ?></span>
                                    </div>
                                    <div class="small text-muted mb-2">
                                        Oleh <?= e((string) ($log['importer_name'] ?? 'Admin')); ?> &middot; <?= e(format_date((string) $log['created_at'])); ?>
                                    </div>
                                    <div class="small">Rows <?= e((string) $log['total_rows']); ?> &middot; Insert <?= e((string) $log['inserted_rows']); ?> &middot; Update <?= e((string) $log['updated_rows']); ?> &middot; Skip <?= e((string) $log['skipped_rows']); ?> &middot; Error <?= e((string) $log['error_rows']); ?></div>
                                    <?php if (!empty($log['notes'])): ?>
                                        <div class="small text-muted mt-2"><?= nl2br(e((string) $log['notes'])); ?></div>
                                    <?php endif; ?>
                                </div>
                            <?php endforeach; ?>
                        </div>
                    <?php endif; ?>
                </div>
            </section>
        </div>
    </div>
</main>
<?php require __DIR__ . '/../includes/footer.php'; ?>
