<?php
declare(strict_types=1);

require_once __DIR__ . '/config/session.php';
require_once __DIR__ . '/config/helper.php';
require_once __DIR__ . '/config/database.php';

// Optional category slug filter.
$slug = trim($_GET['slug'] ?? '');
$requestPath = basename(parse_url($_SERVER['REQUEST_URI'] ?? '', PHP_URL_PATH) ?: '');
$pageTitle = 'Kategori Slang - Kamus Bahasa Gaul Indonesia | Slangnesia';
$pageDescription = 'Jelajahi kategori istilah gaul, arti kata viral, dan slang Indonesia di Slangnesia.';
$canonicalUrl = seo_url($slug !== '' ? 'category/' . rawurlencode($slug) : 'category');
$ogType = 'website';
$jsonLd = [
    '@context' => 'https://schema.org',
    '@type' => 'CollectionPage',
    'name' => $pageTitle,
    'url' => $canonicalUrl,
    'description' => $pageDescription,
    'inLanguage' => 'id-ID',
];

// Always load category list for chips/overview mode.
$categoryListStmt = $pdo->query("
    SELECT c.name, c.slug, c.description, COUNT(st.id) AS total_slang
    FROM categories c
    LEFT JOIN slang_terms st ON st.category_id = c.id AND st.status = 'published'
    GROUP BY c.id, c.name, c.slug, c.description
    ORDER BY c.name ASC
");
$allCategories = $categoryListStmt->fetchAll();

$selectedCategory = null;
$slangList = [];
$notFound = false;

if ($slug !== '') {
    // Load selected category first, then its published slang list.
    $categoryStmt = $pdo->prepare('SELECT id, name, slug, description FROM categories WHERE slug = ? LIMIT 1');
    $categoryStmt->execute([$slug]);
    $selectedCategory = $categoryStmt->fetch();

    if (!$selectedCategory) {
        $notFound = true;
    } else {
        $pageTitle = $selectedCategory['name'] . ' - Kamus Bahasa Gaul Indonesia | Slangnesia';
        $pageDescription = 'Jelajahi kumpulan istilah ' . $selectedCategory['name'] . ', arti kata gaul, slang Indonesia, contoh penggunaan, dan padanan bahasa bakunya di Slangnesia.';
        $jsonLd = [
            '@context' => 'https://schema.org',
            '@type' => 'CollectionPage',
            'name' => 'Kategori ' . $selectedCategory['name'],
            'url' => $canonicalUrl,
            'description' => $pageDescription,
            'inLanguage' => 'id-ID',
        ];
        $slangStmt = $pdo->prepare("
            SELECT st.term, st.slug, st.short_definition, st.standard_equivalent, st.sensitivity_level, st.confidence_level, st.published_at
            FROM slang_terms st
            WHERE st.status = 'published' AND st.category_id = ?
            ORDER BY st.published_at DESC, st.id DESC
        ");
        $slangStmt->execute([(int) $selectedCategory['id']]);
        $slangList = $slangStmt->fetchAll();
    }
}

if ($requestPath === 'category.php' && $slug !== '') {
    header('Location: ' . category_url($slug), true, 301);
    exit;
}

if ($notFound) {
    // Proper not-found status for invalid category slug.
    http_response_code(404);
}
?>
<?php require __DIR__ . '/includes/header.php'; ?>
<?php require __DIR__ . '/includes/navbar.php'; ?>
<main class="container py-5">
    <!-- Mode 1: no slug => show category index. -->
    <?php if ($slug === ''): ?>
        <h1 class="h3 mb-3">Kategori Bahasa Gaul Indonesia</h1>
        <p class="text-muted">Pilih kategori untuk melihat kumpulan istilah viral, arti kata gaul, dan slang Indonesia yang sudah dipublikasikan.</p>
        <div class="row g-3">
            <?php if (!$allCategories): ?>
                <div class="col-12">
                    <div class="alert alert-secondary mb-0">Belum ada kategori tersedia.</div>
                </div>
            <?php else: ?>
                <?php foreach ($allCategories as $category): ?>
                    <div class="col-md-6 col-lg-4">
                        <div class="card slang-card h-100">
                            <div class="card-body">
                                <h2 class="h5 mb-2"><?= e($category['name']); ?></h2>
                                <p class="text-muted small mb-3"><?= e((string) $category['description']); ?></p>
                                <div class="small mb-3">Total slang: <?= e((string) $category['total_slang']); ?></div>
                                <a href="<?= e(category_url((string) $category['slug'])); ?>" class="stretched-link">Lihat kategori</a>
                            </div>
                        </div>
                    </div>
                <?php endforeach; ?>
            <?php endif; ?>
        </div>
    <!-- Mode 2: slug exists but category not found. -->
    <?php elseif (!$selectedCategory): ?>
        <div class="alert alert-warning">Kategori tidak ditemukan.</div>
    <?php else: ?>
        <!-- Mode 3: show selected category and its published slang cards. -->
        <h1 class="h3 mb-2">Kategori <?= e($selectedCategory['name']); ?></h1>
        <p class="text-muted mb-4"><?= e((string) ($selectedCategory['description'] ?: 'Jelajahi kumpulan slang Indonesia dalam kategori ini, lengkap dengan arti, konteks penggunaan, dan padanan bahasa bakunya.')); ?></p>
        <div class="d-flex flex-wrap gap-2 mb-4">
            <?php foreach ($allCategories as $category): ?>
                <a href="<?= e(category_url((string) $category['slug'])); ?>" class="badge rounded-pill text-bg-light border text-decoration-none<?= $category['slug'] === $selectedCategory['slug'] ? ' fw-semibold' : ''; ?>">
                    <?= e($category['name']); ?>
                </a>
            <?php endforeach; ?>
        </div>

        <?php if (!$slangList): ?>
            <div class="alert alert-secondary">Kategori ini belum memiliki slang published.</div>
        <?php else: ?>
            <div class="row g-3">
                <?php foreach ($slangList as $row): ?>
                    <div class="col-md-6 col-lg-4">
                        <div class="card slang-card h-100">
                            <div class="card-body">
                                <h2 class="h5 mb-2"><?= e($row['term']); ?></h2>
                                <p class="mb-2"><?= e($row['short_definition']); ?></p>
                                <?php if (!empty($row['standard_equivalent'])): ?>
                                    <p class="small text-muted mb-3">Padanan baku: <?= e($row['standard_equivalent']); ?></p>
                                <?php endif; ?>
                                <div class="d-flex flex-wrap gap-2 mb-3">
                                    <span class="badge <?= e(badge_class('sensitivity', $row['sensitivity_level'])); ?>"><?= e(badge_label('sensitivity', $row['sensitivity_level'])); ?></span>
                                    <span class="badge <?= e(badge_class('confidence', $row['confidence_level'])); ?>"><?= e(badge_label('confidence', $row['confidence_level'])); ?></span>
                                </div>
                                <a href="<?= e(slang_url((string) $row['slug'])); ?>" class="stretched-link">Lihat detail</a>
                            </div>
                        </div>
                    </div>
                <?php endforeach; ?>
            </div>
        <?php endif; ?>
    <?php endif; ?>
</main>
<?php require __DIR__ . '/includes/footer.php'; ?>
