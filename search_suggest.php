<?php
declare(strict_types=1);

// AJAX endpoint for live search suggestions.
require_once __DIR__ . '/config/session.php';
require_once __DIR__ . '/config/database.php';

header('Content-Type: application/json; charset=utf-8');

$query = trim((string) ($_GET['q'] ?? ''));

// Return empty suggestion list unless user typed at least 3 characters.
if (mb_strlen($query) < 3) {
    echo json_encode(['suggestions' => []], JSON_UNESCAPED_UNICODE);
    exit;
}

// Fetch published slang suggestions matching typed keyword.
$like = '%' . $query . '%';
$stmt = $pdo->prepare("
    SELECT term, slug
    FROM slang_terms
    WHERE status = 'published'
      AND term LIKE ?
    ORDER BY term ASC
    LIMIT 10
");
$stmt->execute([$like]);
$rows = $stmt->fetchAll();

$suggestions = [];
foreach ($rows as $row) {
    $suggestions[] = [
        'term' => (string) $row['term'],
        'slug' => (string) $row['slug'],
    ];
}

echo json_encode(['suggestions' => $suggestions], JSON_UNESCAPED_UNICODE);
