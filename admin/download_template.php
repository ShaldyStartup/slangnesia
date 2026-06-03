<?php
declare(strict_types=1);

// Admin-only template download endpoint with a strict allowlist.
require_once __DIR__ . '/../includes/admin_check.php';
require_once __DIR__ . '/../config/helper.php';

$fileKey = (string) ($_GET['file'] ?? '');
$allowedFiles = [
    'template' => [
        'path' => __DIR__ . '/../database/templates/slang_import_template.csv',
        'download_name' => 'slang_import_template.csv',
        'content_type' => 'text/csv; charset=UTF-8',
        'force_download' => true,
    ],
    'sample' => [
        'path' => __DIR__ . '/../database/templates/slang_import_sample.csv',
        'download_name' => 'slang_import_sample.csv',
        'content_type' => 'text/csv; charset=UTF-8',
        'force_download' => true,
    ],
    'readme' => [
        'path' => __DIR__ . '/../database/templates/slang_import_readme.md',
        'download_name' => 'slang_import_readme.md',
        'content_type' => 'text/markdown; charset=UTF-8',
        'force_download' => false,
    ],
];

if (!array_key_exists($fileKey, $allowedFiles)) {
    http_response_code(404);
    exit('Template tidak ditemukan.');
}

$file = $allowedFiles[$fileKey];
if (!is_file($file['path'])) {
    http_response_code(404);
    exit('File template belum tersedia.');
}

header('Content-Type: ' . $file['content_type']);
header('Content-Length: ' . (string) filesize($file['path']));
if ($file['force_download']) {
    header('Content-Disposition: attachment; filename="' . $file['download_name'] . '"');
} else {
    header('Content-Disposition: inline; filename="' . $file['download_name'] . '"');
}

readfile($file['path']);
exit;
