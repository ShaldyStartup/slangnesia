<?php
declare(strict_types=1);

require_once __DIR__ . '/config/session.php';
require_once __DIR__ . '/config/helper.php';
require_once __DIR__ . '/config/database.php';

$requestPath = basename(parse_url($_SERVER['REQUEST_URI'] ?? '', PHP_URL_PATH) ?: '');
if ($requestPath === 'index.php') {
    header('Location: ' . app_url(), true, 301);
    exit;
}

$pageTitle = 'Kamus Slang Indonesia & Bahasa Gaul Terbaru | Slangnesia';
$pageDescription = 'Cari arti kata gaul, slang Indonesia, istilah viral, meme phrase, dan padanan bahasa baku di Slangnesia. Kamus bahasa gaul Indonesia berbasis komunitas.';
$canonicalUrl = seo_url();
$ogType = 'website';
$jsonLd = [
    '@context' => 'https://schema.org',
    '@type' => 'WebSite',
    'name' => 'Slangnesia',
    'url' => seo_url(),
    'description' => $pageDescription,
    'inLanguage' => 'id-ID',
    'potentialAction' => [
        '@type' => 'SearchAction',
        'target' => seo_url('search') . '?q={search_term_string}',
        'query-input' => 'required name=search_term_string',
    ],
];

// Latest published slang for "Slang terbaru" section.
$latestStmt = $pdo->query("
    SELECT st.term, st.slug, st.short_definition, st.standard_equivalent, st.sensitivity_level, st.confidence_level, st.published_at, c.name AS category_name
    FROM slang_terms st
    LEFT JOIN categories c ON c.id = st.category_id
    WHERE st.status = 'published'
    ORDER BY st.published_at DESC, st.id DESC
    LIMIT 3
");
$latestSlang = $latestStmt->fetchAll();

// Trending fallback: accurate vote count first, then newest publish date.
$trendingStmt = $pdo->query("
    SELECT st.term, st.slug, st.short_definition, st.standard_equivalent, st.sensitivity_level, st.confidence_level, st.published_at, c.name AS category_name,
           SUM(CASE WHEN v.vote_type = 'accurate' THEN 1 ELSE 0 END) AS accurate_votes
    FROM slang_terms st
    LEFT JOIN categories c ON c.id = st.category_id
    LEFT JOIN votes v ON v.slang_id = st.id
    WHERE st.status = 'published'
    GROUP BY st.id, st.term, st.slug, st.short_definition, st.standard_equivalent, st.sensitivity_level, st.confidence_level, st.published_at, c.name
    ORDER BY accurate_votes DESC, st.published_at DESC
    LIMIT 6
");
$trendingSlang = $trendingStmt->fetchAll();

// Category chips ordered by number of published slang.
$categoryStmt = $pdo->query("
    SELECT c.name, c.slug, COUNT(st.id) AS total_slang
    FROM categories c
    LEFT JOIN slang_terms st ON st.category_id = c.id AND st.status = 'published'
    GROUP BY c.id, c.name, c.slug
    ORDER BY total_slang DESC, c.name ASC
    LIMIT 10
");
$categories = $categoryStmt->fetchAll();
?>
<?php require __DIR__ . '/includes/header.php'; ?>
<?php require __DIR__ . '/includes/navbar.php'; ?>

<main class="container py-5">
    <!-- Hero: quick explanation + primary search action. -->
    <section class="hero-section p-4 p-md-5 mb-5">
        <div class="row justify-content-center">
            <div class="col-xl-10 text-center">
                <h1 class="hero-title fw-bold mb-3">Kamus Slang Indonesia & Bahasa Gaul</h1>
                <p class="mb-4 text-muted fs-5">Temukan arti kata gaul, slang internet, istilah viral, meme phrase, dan padanan bahasa bakunya dalam bahasa Indonesia.</p>
            </div>
        </div>
        <form class="row g-2 justify-content-center" method="get" action="<?= e(app_url('search')); ?>">
            <div class="col-lg-8">
                <div class="position-relative">
                    <input
                        type="text"
                        name="q"
                        class="form-control form-control-lg"
                        placeholder="Cari slang, kata gaul, singkatan, atau padanan bakunya..."
                        autocomplete="off"
                        data-live-search="1"
                        data-suggest-endpoint="<?= e(app_url('search_suggest.php')); ?>"
                    >
                    <div class="list-group live-suggest-box d-none" data-live-suggest-results></div>
                </div>
            </div>
            <div class="col-lg-2 d-grid">
                <button class="btn btn-primary btn-lg" type="submit">Cari</button>
            </div>
        </form>
        <div class="mt-3 text-center">
            <a class="btn btn-outline-primary btn-lg" href="<?= e(is_logged_in() ? app_url('submit') : app_url('login')); ?>"><i class="bi bi-plus-lg me-1"></i>Tambah Slang</a>
        </div>
    </section>

    <!-- Trending section preview. -->
    <section class="mb-5">
        <div class="d-flex justify-content-between align-items-center mb-3">
            <h2 class="h4 mb-0">Trending di Slangnesia</h2>
            <a href="<?= e(app_url('trending')); ?>" class="small text-decoration-none">Lihat semua</a>
        </div>
        <p class="text-muted">Berdasarkan aktivitas di Slangnesia.</p>
        <div class="row g-3">
            <?php if (!$trendingSlang): ?>
                <div class="col-12">
                    <div class="alert alert-secondary mb-0">Belum ada data trending.</div>
                </div>
            <?php else: ?>
                <?php foreach ($trendingSlang as $slang): ?>
                    <div class="col-md-6 col-lg-4">
                        <div class="card slang-card h-100">
                            <div class="card-body">
                                <div class="d-flex justify-content-between align-items-start gap-2 mb-2">
                                    <h3 class="h5 mb-0"><?= e($slang['term']); ?></h3>
                                    <span class="badge rounded-pill text-bg-light border"><?= e($slang['category_name'] ?? 'Tanpa Kategori'); ?></span>
                                </div>
                                <p class="mb-2"><?= e($slang['short_definition']); ?></p>
                                <?php if (!empty($slang['standard_equivalent'])): ?>
                                    <p class="small text-muted mb-3">Padanan baku: <?= e($slang['standard_equivalent']); ?></p>
                                <?php endif; ?>
                                <div class="d-flex flex-wrap gap-2 mb-3">
                                    <span class="badge <?= e(badge_class('sensitivity', $slang['sensitivity_level'])); ?>"><?= e(badge_label('sensitivity', $slang['sensitivity_level'])); ?></span>
                                    <span class="badge <?= e(badge_class('confidence', $slang['confidence_level'])); ?>"><?= e(badge_label('confidence', $slang['confidence_level'])); ?></span>
                                </div>
                                <a href="<?= e(slang_url((string) $slang['slug'])); ?>" class="stretched-link">Lihat detail</a>
                            </div>
                        </div>
                    </div>
                <?php endforeach; ?>
            <?php endif; ?>
        </div>
    </section>

    <!-- Latest published slang grid. -->
    <section class="mb-5">
        <h2 class="h4 mb-2">Slang terbaru</h2>
        <p class="text-muted">Istilah terbaru yang sudah masuk dan direview di Slangnesia.</p>
        <div class="row g-3">
            <?php if (!$latestSlang): ?>
                <div class="col-12">
                    <div class="alert alert-secondary mb-0">Belum ada slang yang dipublikasikan.</div>
                </div>
            <?php else: ?>
                <?php foreach ($latestSlang as $slang): ?>
                    <div class="col-md-6 col-lg-4">
                        <div class="card slang-card h-100">
                            <div class="card-body">
                                <div class="d-flex justify-content-between align-items-start gap-2 mb-2">
                                    <h3 class="h5 mb-0"><?= e($slang['term']); ?></h3>
                                    <span class="badge rounded-pill text-bg-light border"><?= e($slang['category_name'] ?? 'Tanpa Kategori'); ?></span>
                                </div>
                                <p class="mb-2"><?= e($slang['short_definition']); ?></p>
                                <?php if (!empty($slang['standard_equivalent'])): ?>
                                    <p class="small text-muted mb-2">Padanan baku: <?= e($slang['standard_equivalent']); ?></p>
                                <?php endif; ?>
                                <div class="d-flex flex-wrap gap-2 mb-3">
                                    <span class="badge <?= e(badge_class('sensitivity', $slang['sensitivity_level'])); ?>"><?= e(badge_label('sensitivity', $slang['sensitivity_level'])); ?></span>
                                    <span class="badge <?= e(badge_class('confidence', $slang['confidence_level'])); ?>"><?= e(badge_label('confidence', $slang['confidence_level'])); ?></span>
                                </div>
                                <small class="text-muted d-block mb-2"><?= e(format_date($slang['published_at'])); ?></small>
                                <a href="<?= e(slang_url((string) $slang['slug'])); ?>" class="stretched-link">Lihat detail</a>
                            </div>
                        </div>
                    </div>
                <?php endforeach; ?>
            <?php endif; ?>
        </div>
    </section>

    <!-- Category discovery chips. -->
    <section class="mb-5">
        <h2 class="h4 mb-3">Jelajahi berdasarkan kategori</h2>
        <div class="row g-3">
            <?php foreach (array_slice($categories, 0, 4) as $category): ?>
                <div class="col-md-6 col-xl-3">
                    <a href="<?= e(category_url((string) $category['slug'])); ?>" class="category-tile">
                        <span class="icon-wrap"><i class="bi bi-grid"></i></span>
                        <span class="flex-grow-1">
                            <span class="d-block fw-semibold"><?= e($category['name']); ?></span>
                            <span class="small text-muted"><?= e((string) $category['total_slang']); ?> slang</span>
                        </span>
                        <span><i class="bi bi-arrow-right"></i></span>
                    </a>
                </div>
            <?php endforeach; ?>
        </div>
    </section>

    <!-- Product value statement. -->
    <section class="value-band p-4 p-md-5">
        <div class="row g-4 align-items-center">
            <div class="col-lg-4">
                <div class="value-visual">
                    <img src="<?= e(asset_url('img/Image01.png')); ?>" alt="Ilustrasi Slangnesia" class="value-visual-image">
                </div>
            </div>
            <div class="col-lg-8">
                <h2 class="h3 mb-2">Bukan cuma arti, tapi juga konteks.</h2>
                <p class="text-muted mb-4">Slangnesia membantu kamu memahami arti, asal-usul, contoh penggunaan, dan padanan bahasa baku agar kamu paham cara pakainya.</p>
                <div class="row g-3">
                    <div class="col-md-4">
                        <div class="value-item">
                            <div class="fw-semibold mb-1">Konteks jelas</div>
                            <div class="small text-muted">Paham kapan dan di mana dipakai.</div>
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="value-item">
                            <div class="fw-semibold mb-1">Aman & terpercaya</div>
                            <div class="small text-muted">Konten diverifikasi dan community-driven.</div>
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="value-item">
                            <div class="fw-semibold mb-1">Update rutin</div>
                            <div class="small text-muted">Slang baru ditambahkan secara berkala.</div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>
</main>

<?php require __DIR__ . '/includes/footer.php'; ?>
