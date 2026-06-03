<?php
declare(strict_types=1);

require_once __DIR__ . '/config/session.php';
require_once __DIR__ . '/config/helper.php';
require_once __DIR__ . '/config/database.php';

header('Content-Type: application/xml; charset=UTF-8');

function xml_value(?string $value): string
{
    return htmlspecialchars((string) $value, ENT_XML1 | ENT_QUOTES, 'UTF-8');
}

$urls = [
    [
        'loc' => seo_url(),
        'lastmod' => date('c'),
    ],
    [
        'loc' => seo_url('search'),
        'lastmod' => date('c'),
    ],
    [
        'loc' => seo_url('trending'),
        'lastmod' => date('c'),
    ],
];

$categoryDateColumn = column_exists($pdo, 'categories', 'updated_at') ? 'c.updated_at' : 'NULL';
$categoryStmt = $pdo->query("
    SELECT c.slug, {$categoryDateColumn} AS last_modified, COUNT(st.id) AS total_slang
    FROM categories c
    LEFT JOIN slang_terms st ON st.category_id = c.id AND st.status = 'published'
    GROUP BY c.id, c.slug, last_modified
    HAVING total_slang > 0
    ORDER BY c.slug ASC
");

foreach ($categoryStmt->fetchAll() as $category) {
    $urls[] = [
        'loc' => seo_url('category/' . rawurlencode((string) $category['slug'])),
        'lastmod' => !empty($category['last_modified']) ? date('c', strtotime((string) $category['last_modified'])) : date('c'),
    ];
}

$slangLastmodExpr = column_exists($pdo, 'slang_terms', 'updated_at')
    ? 'COALESCE(st.updated_at, st.published_at, st.created_at)'
    : (column_exists($pdo, 'slang_terms', 'published_at') ? 'COALESCE(st.published_at, st.created_at)' : 'st.created_at');

$slangStmt = $pdo->query("
    SELECT st.slug, {$slangLastmodExpr} AS last_modified
    FROM slang_terms st
    WHERE st.status = 'published'
    ORDER BY st.slug ASC
");

foreach ($slangStmt->fetchAll() as $slang) {
    $urls[] = [
        'loc' => seo_url('slang/' . rawurlencode((string) $slang['slug'])),
        'lastmod' => !empty($slang['last_modified']) ? date('c', strtotime((string) $slang['last_modified'])) : date('c'),
    ];
}

echo "<?xml version=\"1.0\" encoding=\"UTF-8\"?>\n";
?>
<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">
<?php foreach ($urls as $url): ?>
  <url>
    <loc><?= xml_value((string) $url['loc']); ?></loc>
    <lastmod><?= xml_value((string) $url['lastmod']); ?></lastmod>
  </url>
<?php endforeach; ?>
</urlset>
