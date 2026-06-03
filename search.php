<?php
declare(strict_types=1);

require_once __DIR__ . '/config/session.php';
require_once __DIR__ . '/config/helper.php';
require_once __DIR__ . '/config/database.php';

$requestPath = basename(parse_url($_SERVER['REQUEST_URI'] ?? '', PHP_URL_PATH) ?: '');
$query = trim($_GET['q'] ?? '');
$categorySlug = trim($_GET['category'] ?? '');
$sort = (string) ($_GET['sort'] ?? 'terbaru');
$page = max(1, (int) ($_GET['page'] ?? 1));
$perPage = 10;

$pageTitle = 'Cari Arti Kata Gaul & Slang Indonesia | Slangnesia';
$pageDescription = 'Cari arti kata gaul, slang Indonesia, istilah viral, dan padanan bahasa bakunya di Slangnesia.';
if ($query !== '') {
    $pageTitle = 'Arti "' . $query . '" dalam Kamus Slang Indonesia | Slangnesia';
    $pageDescription = 'Lihat hasil pencarian arti "' . $query . '" dalam kamus slang Indonesia, bahasa gaul, istilah viral, dan padanan bahasa baku di Slangnesia.';
}
$canonicalUrl = seo_url('search');
$ogType = 'website';
$jsonLd = [
    '@context' => 'https://schema.org',
    '@type' => 'SearchResultsPage',
    'name' => $pageTitle,
    'url' => $canonicalUrl,
    'description' => $pageDescription,
    'inLanguage' => 'id-ID',
];

$categories = $pdo->query('SELECT name, slug FROM categories ORDER BY name ASC')->fetchAll();

$popularCategories = $pdo->query("
    SELECT c.name, c.slug, COUNT(st.id) AS total_slang
    FROM categories c
    LEFT JOIN slang_terms st ON st.category_id = c.id AND st.status = 'published'
    GROUP BY c.id, c.name, c.slug
    ORDER BY total_slang DESC, c.name ASC
    LIMIT 6
")->fetchAll();

$popularTags = $pdo->query("
    SELECT t.name, t.slug, COUNT(st.id) AS total_slang
    FROM tags t
    LEFT JOIN slang_tags rel ON rel.tag_id = t.id
    LEFT JOIN slang_terms st ON st.id = rel.slang_id AND st.status = 'published'
    GROUP BY t.id, t.name, t.slug
    HAVING total_slang > 0
    ORDER BY total_slang DESC, t.name ASC
    LIMIT 14
")->fetchAll();

$params = [];
$where = ["st.status = 'published'"];

if ($query !== '') {
    $like = '%' . $query . '%';
    $where[] = "(st.term LIKE ? OR st.short_definition LIKE ? OR st.long_definition LIKE ? OR st.standard_equivalent LIKE ?)";
    $params[] = $like;
    $params[] = $like;
    $params[] = $like;
    $params[] = $like;
}

if ($categorySlug !== '') {
    $where[] = 'c.slug = ?';
    $params[] = $categorySlug;
}

$orderBy = match ($sort) {
    'terlama' => 'st.published_at ASC, st.id ASC',
    'az' => 'st.term ASC',
    default => 'st.published_at DESC, st.id DESC',
};

$whereSql = implode(' AND ', $where);

$countStmt = $pdo->prepare("
    SELECT COUNT(*) AS total
    FROM slang_terms st
    LEFT JOIN categories c ON c.id = st.category_id
    WHERE {$whereSql}
");
$countStmt->execute($params);
$resultCount = (int) $countStmt->fetchColumn();

$totalPages = max(1, (int) ceil($resultCount / $perPage));
if ($page > $totalPages) {
    $page = $totalPages;
}
$offset = ($page - 1) * $perPage;

$searchStmt = $pdo->prepare("
    SELECT st.term, st.slug, st.short_definition, st.standard_equivalent, st.sensitivity_level, st.confidence_level, st.published_at, c.name AS category_name
    FROM slang_terms st
    LEFT JOIN categories c ON c.id = st.category_id
    WHERE {$whereSql}
    ORDER BY {$orderBy}
    LIMIT {$perPage} OFFSET {$offset}
");
$searchStmt->execute($params);
$results = $searchStmt->fetchAll();

if ($requestPath === 'search.php') {
    header('Location: ' . search_page_url(array_filter([
        'q' => $query,
        'category' => $categorySlug,
        'sort' => $sort !== 'terbaru' ? $sort : '',
        'page' => $page > 1 ? (string) $page : '',
    ], static fn($value): bool => $value !== '')), true, 301);
    exit;
}

function paginated_search_url(string $q, string $categorySlug, string $sort, int $page): string
{
    $queryParams = array_filter([
        'q' => $q,
        'category' => $categorySlug,
        'sort' => $sort !== 'terbaru' ? $sort : '',
        'page' => $page > 1 ? (string) $page : '',
    ], static fn($value): bool => $value !== '');
    return search_page_url($queryParams);
}
?>
<?php require __DIR__ . '/includes/header.php'; ?>
<?php require __DIR__ . '/includes/navbar.php'; ?>

<main class="container py-5">
    <section class="search-hero p-4 p-md-5 mb-4">
        <h1 class="display-5 fw-bold mb-2 text-center">Daftar Slang</h1>
        <p class="text-muted text-center mb-4">Cari arti kata gaul, slang Indonesia, istilah viral, dan padanan bahasa bakunya.</p>
        <form class="row g-2 align-items-center justify-content-center" method="get" action="<?= e(app_url('search')); ?>">
            <div class="col-lg-4">
                <div class="position-relative">
                    <input
                        type="text"
                        name="q"
                        class="form-control"
                        value="<?= e($query); ?>"
                        placeholder="Cari slang..."
                        autocomplete="off"
                        data-live-search="1"
                        data-suggest-endpoint="<?= e(app_url('search_suggest.php')); ?>"
                    >
                    <div class="list-group live-suggest-box d-none" data-live-suggest-results></div>
                </div>
            </div>
            <div class="col-lg-3">
                <select class="form-select" name="category">
                    <option value="">Semua kategori</option>
                    <?php foreach ($categories as $category): ?>
                        <option value="<?= e($category['slug']); ?>"<?= $categorySlug === $category['slug'] ? ' selected' : ''; ?>><?= e($category['name']); ?></option>
                    <?php endforeach; ?>
                </select>
            </div>
            <div class="col-lg-2">
                <select class="form-select" name="sort">
                    <option value="terbaru"<?= $sort === 'terbaru' ? ' selected' : ''; ?>>Terbaru</option>
                    <option value="terlama"<?= $sort === 'terlama' ? ' selected' : ''; ?>>Terlama</option>
                    <option value="az"<?= $sort === 'az' ? ' selected' : ''; ?>>A-Z</option>
                </select>
            </div>
            <div class="col-lg-2 d-grid">
                <button class="btn btn-primary" type="submit">Terapkan</button>
            </div>
        </form>
    </section>

    <div class="row g-4 align-items-start">
        <div class="col-lg-9">
            <?php if ($query === '' && $categorySlug === '' && $resultCount === 0): ?>
                <div class="alert alert-secondary">Masukkan kata kunci untuk mulai mencari slang.</div>
            <?php elseif (!$results): ?>
                <div class="alert alert-warning mb-3">Belum ada slang dengan kata tersebut. Kamu bisa bantu menambahkannya.</div>
                <a href="<?= e(is_logged_in() ? app_url('submit') : app_url('login')); ?>" class="btn btn-outline-primary">Tambah Slang Ini</a>
            <?php else: ?>
                <div class="d-flex justify-content-between align-items-center mb-3">
                    <p class="mb-0 text-muted">Menampilkan <?= e((string) count($results)); ?> dari <?= e((string) $resultCount); ?> slang.</p>
                    <div class="result-meta">
                        <span class="badge badge-soft-secondary">Kategori: <?= e($categorySlug === '' ? 'Semua' : $categorySlug); ?></span>
                        <span class="badge badge-soft-secondary">Urut: <?= e($sort); ?></span>
                    </div>
                </div>

                <div class="search-rows-card">
                    <?php foreach ($results as $row): ?>
                        <article class="result-row">
                            <div class="result-initial"><?= e(strtoupper(substr($row['term'], 0, 1))); ?></div>
                            <div>
                                <h2 class="h4 mb-1"><?= e($row['term']); ?></h2>
                                <p class="mb-1"><?= e($row['short_definition']); ?></p>
                                <?php if (!empty($row['standard_equivalent'])): ?>
                                    <p class="small text-muted mb-2">Padanan baku: <?= e($row['standard_equivalent']); ?></p>
                                <?php endif; ?>
                                <div class="result-meta">
                                    <span class="badge badge-soft-primary"><?= e($row['category_name'] ?? 'Tanpa Kategori'); ?></span>
                                    <span class="badge <?= e(badge_class('sensitivity', $row['sensitivity_level'])); ?>"><?= e(badge_label('sensitivity', $row['sensitivity_level'])); ?></span>
                                    <span class="badge <?= e(badge_class('confidence', $row['confidence_level'])); ?>"><?= e(badge_label('confidence', $row['confidence_level'])); ?></span>
                                </div>
                            </div>
                            <div class="result-action">
                                <a href="<?= e(slang_url((string) $row['slug'])); ?>" class="btn btn-outline-primary">Lihat detail <i class="bi bi-arrow-right ms-1"></i></a>
                            </div>
                        </article>
                    <?php endforeach; ?>
                </div>

                <?php if ($totalPages > 1): ?>
                    <nav class="mt-4">
                        <ul class="pagination justify-content-center">
                            <li class="page-item<?= $page <= 1 ? ' disabled' : ''; ?>">
                                <a class="page-link" href="<?= e(paginated_search_url($query, $categorySlug, $sort, max(1, $page - 1))); ?>">Sebelumnya</a>
                            </li>
                            <?php for ($p = 1; $p <= $totalPages; $p++): ?>
                                <?php if ($p === 1 || $p === $totalPages || abs($p - $page) <= 1): ?>
                                    <li class="page-item<?= $p === $page ? ' active' : ''; ?>">
                                        <a class="page-link" href="<?= e(paginated_search_url($query, $categorySlug, $sort, $p)); ?>"><?= e((string) $p); ?></a>
                                    </li>
                                <?php endif; ?>
                            <?php endfor; ?>
                            <li class="page-item<?= $page >= $totalPages ? ' disabled' : ''; ?>">
                                <a class="page-link" href="<?= e(paginated_search_url($query, $categorySlug, $sort, min($totalPages, $page + 1))); ?>">Selanjutnya</a>
                            </li>
                        </ul>
                    </nav>
                <?php endif; ?>
            <?php endif; ?>
        </div>

        <aside class="col-lg-3">
            <section class="sidebar-card p-3 mb-3">
                <h2 class="h5 mb-3">Kategori populer</h2>
                <div class="d-grid gap-2">
                    <?php foreach ($popularCategories as $category): ?>
                        <a href="<?= e(search_page_url(['category' => (string) $category['slug']])); ?>" class="d-flex justify-content-between text-decoration-none">
                            <span><?= e($category['name']); ?></span>
                            <span class="badge badge-soft-secondary"><?= e((string) $category['total_slang']); ?></span>
                        </a>
                    <?php endforeach; ?>
                </div>
            </section>

            <section class="sidebar-card p-3">
                <h2 class="h5 mb-3">Tag populer</h2>
                <div class="d-flex flex-wrap gap-2">
                    <?php foreach ($popularTags as $tag): ?>
                        <span class="badge tag-pill">#<?= e($tag['slug']); ?></span>
                    <?php endforeach; ?>
                </div>
            </section>
        </aside>
    </div>
</main>
<?php require __DIR__ . '/includes/footer.php'; ?>
