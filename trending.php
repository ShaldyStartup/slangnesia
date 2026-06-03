<?php
declare(strict_types=1);

require_once __DIR__ . '/config/session.php';
require_once __DIR__ . '/config/helper.php';
require_once __DIR__ . '/config/database.php';

// Trending page lists published slang ranked by accurate votes.
$requestPath = basename(parse_url($_SERVER['REQUEST_URI'] ?? '', PHP_URL_PATH) ?: '');
$pageTitle = 'Trending Slang & Bahasa Gaul Indonesia Terbaru | Slangnesia';
$pageDescription = 'Lihat daftar slang, bahasa gaul, istilah viral, dan meme phrase yang sedang populer di Slangnesia.';
$canonicalUrl = seo_url('trending');
$ogType = 'website';
$jsonLd = [
    '@context' => 'https://schema.org',
    '@type' => 'CollectionPage',
    'name' => $pageTitle,
    'url' => $canonicalUrl,
    'description' => $pageDescription,
    'inLanguage' => 'id-ID',
];

if ($requestPath === 'trending.php') {
    header('Location: ' . app_url('trending'), true, 301);
    exit;
}

$stmt = $pdo->query("
    SELECT st.term, st.slug, st.short_definition, st.standard_equivalent, st.sensitivity_level, st.confidence_level, st.published_at,
           c.name AS category_name,
           SUM(CASE WHEN v.vote_type = 'accurate' THEN 1 ELSE 0 END) AS accurate_votes
    FROM slang_terms st
    LEFT JOIN categories c ON c.id = st.category_id
    LEFT JOIN votes v ON v.slang_id = st.id
    WHERE st.status = 'published'
    GROUP BY st.id, st.term, st.slug, st.short_definition, st.standard_equivalent, st.sensitivity_level, st.confidence_level, st.published_at, c.name
    ORDER BY accurate_votes DESC, st.published_at DESC
    LIMIT 30
");
$trendingList = $stmt->fetchAll();
?>
<?php require __DIR__ . '/includes/header.php'; ?>
<?php require __DIR__ . '/includes/navbar.php'; ?>
<main class="container py-5">
    <!-- Simple explanation keeps claim grounded to app-local activity. -->
    <h1 class="h3 mb-2">Trending Slang & Bahasa Gaul</h1>
    <p class="text-muted mb-4">Lihat daftar slang, bahasa gaul, istilah viral, dan meme phrase yang sedang populer di komunitas Slangnesia.</p>

    <?php if (!$trendingList): ?>
        <div class="alert alert-secondary">Belum ada data trending. Coba cek slang terbaru di beranda.</div>
    <?php else: ?>
        <div class="row g-3">
            <?php foreach ($trendingList as $item): ?>
                <div class="col-md-6 col-lg-4">
                    <div class="card slang-card h-100">
                        <div class="card-body">
                            <div class="d-flex justify-content-between align-items-start gap-2 mb-2">
                                <h2 class="h5 mb-0"><?= e($item['term']); ?></h2>
                                <span class="badge rounded-pill text-bg-light border"><?= e($item['category_name'] ?? 'Tanpa Kategori'); ?></span>
                            </div>
                            <p class="mb-2"><?= e($item['short_definition']); ?></p>
                            <?php if (!empty($item['standard_equivalent'])): ?>
                                <p class="small text-muted mb-3">Padanan baku: <?= e($item['standard_equivalent']); ?></p>
                            <?php endif; ?>
                            <div class="d-flex flex-wrap gap-2 mb-3">
                                <span class="badge <?= e(badge_class('sensitivity', $item['sensitivity_level'])); ?>"><?= e(badge_label('sensitivity', $item['sensitivity_level'])); ?></span>
                                <span class="badge <?= e(badge_class('confidence', $item['confidence_level'])); ?>"><?= e(badge_label('confidence', $item['confidence_level'])); ?></span>
                                <span class="badge badge-soft-secondary">Akurat: <?= e((string) $item['accurate_votes']); ?></span>
                            </div>
                            <a href="<?= e(slang_url((string) $item['slug'])); ?>" class="stretched-link">Lihat detail</a>
                        </div>
                    </div>
                </div>
            <?php endforeach; ?>
        </div>
    <?php endif; ?>
</main>
<?php require __DIR__ . '/includes/footer.php'; ?>
