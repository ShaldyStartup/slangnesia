<?php
declare(strict_types=1);

require_once __DIR__ . '/config/session.php';
require_once __DIR__ . '/config/helper.php';
require_once __DIR__ . '/config/database.php';

$requestPath = basename(parse_url($_SERVER['REQUEST_URI'] ?? '', PHP_URL_PATH) ?: '');
$pageTitle = 'Detail Slang | Slangnesia';
$pageDescription = 'Lihat detail arti slang, contoh pemakaian, tingkat sensitivitas, dan padanan bahasa baku.';
$slug = trim($_GET['slug'] ?? '');
$slang = null;
$tags = [];
$relatedSlang = [];
$sources = [];
$voteSummary = ['accurate' => 0, 'inaccurate' => 0];
$userVoteType = null;
$comments = [];
$userLikedCommentIds = [];
$notFound = false;

if ($slug !== '') {
    $stmt = $pdo->prepare("
        SELECT st.id, st.term, st.slug, st.short_definition, st.long_definition, st.standard_equivalent, st.example_slang, st.example_formal, st.origin,
               st.formality_level, st.sensitivity_level, st.confidence_level, st.published_at, st.updated_at, c.id AS category_id, c.name AS category_name, c.slug AS category_slug
        FROM slang_terms st
        LEFT JOIN categories c ON c.id = st.category_id
        WHERE st.status = 'published' AND st.slug = ?
        LIMIT 1
    ");
    $stmt->execute([$slug]);
    $slang = $stmt->fetch();

    if ($slang) {
        $tagStmt = $pdo->prepare("
            SELECT t.name, t.slug
            FROM slang_tags st
            INNER JOIN tags t ON t.id = st.tag_id
            WHERE st.slang_id = ?
            ORDER BY t.name ASC
        ");
        $tagStmt->execute([(int) $slang['id']]);
        $tags = $tagStmt->fetchAll();

        $voteStmt = $pdo->prepare("
            SELECT
                SUM(CASE WHEN vote_type = 'accurate' THEN 1 ELSE 0 END) AS accurate_count,
                SUM(CASE WHEN vote_type = 'inaccurate' THEN 1 ELSE 0 END) AS inaccurate_count
            FROM votes
            WHERE slang_id = ?
        ");
        $voteStmt->execute([(int) $slang['id']]);
        $voteRow = $voteStmt->fetch() ?: ['accurate_count' => 0, 'inaccurate_count' => 0];
        $voteSummary = [
            'accurate' => (int) ($voteRow['accurate_count'] ?? 0),
            'inaccurate' => (int) ($voteRow['inaccurate_count'] ?? 0),
        ];

        if (is_logged_in()) {
            $userVoteStmt = $pdo->prepare('SELECT vote_type FROM votes WHERE slang_id = ? AND user_id = ? LIMIT 1');
            $userVoteStmt->execute([(int) $slang['id'], (int) current_user_id()]);
            $userVoteType = $userVoteStmt->fetchColumn() ?: null;
        }

        if (!empty($slang['category_id'])) {
            $relatedStmt = $pdo->prepare("
                SELECT term, slug, short_definition
                FROM slang_terms
                WHERE status = 'published' AND category_id = ? AND id <> ?
                ORDER BY published_at DESC, id DESC
                LIMIT 4
            ");
            $relatedStmt->execute([(int) $slang['category_id'], (int) $slang['id']]);
            $relatedSlang = $relatedStmt->fetchAll();
        }

        if (table_exists($pdo, 'slang_sources')) {
            $sourceStmt = $pdo->prepare("
                SELECT source_label, source_url, source_type, display_order
                FROM slang_sources
                WHERE slang_id = ?
                ORDER BY display_order ASC, id ASC
            ");
            $sourceStmt->execute([(int) $slang['id']]);
            $sources = $sourceStmt->fetchAll();
        }

        // Load only published comments for public display.
        $commentStmt = $pdo->prepare("
            SELECT sc.id, sc.user_id, sc.comment_text, sc.created_at, u.name AS author_name, COUNT(cl.id) AS like_count
            FROM slang_comments sc
            LEFT JOIN users u ON u.id = sc.user_id
            LEFT JOIN comment_likes cl ON cl.comment_id = sc.id
            WHERE sc.slang_id = ? AND sc.status = 'published'
            GROUP BY sc.id, sc.user_id, sc.comment_text, sc.created_at, u.name
            ORDER BY sc.created_at DESC
        ");
        $commentStmt->execute([(int) $slang['id']]);
        $comments = $commentStmt->fetchAll();

        if (is_logged_in() && $comments) {
            $commentIds = array_map(static fn(array $row): int => (int) $row['id'], $comments);
            $placeholders = implode(',', array_fill(0, count($commentIds), '?'));
            $likedStmt = $pdo->prepare("
                SELECT comment_id
                FROM comment_likes
                WHERE user_id = ? AND comment_id IN ($placeholders)
            ");
            $likedStmt->execute(array_merge([(int) current_user_id()], $commentIds));
            foreach ($likedStmt->fetchAll() as $likedRow) {
                $userLikedCommentIds[(int) $likedRow['comment_id']] = true;
            }
        }

        $pageTitle = 'Arti ' . $slang['term'] . ' dalam Bahasa Gaul & Slang Indonesia | Slangnesia';
        $pageDescription = $slang['term'] . ' artinya ' . $slang['short_definition'] . '. Pelajari contoh penggunaan, padanan bahasa baku, asal-usul, dan sumber rujukannya di Slangnesia.';
        $canonicalUrl = seo_url('slang/' . rawurlencode((string) $slang['slug']));
        $ogType = 'article';
        $jsonLd = [
            '@context' => 'https://schema.org',
            '@type' => 'DefinedTerm',
            'name' => $slang['term'],
            'description' => $slang['short_definition'],
            'url' => seo_url('slang/' . rawurlencode((string) $slang['slug'])),
            'inDefinedTermSet' => 'Slangnesia - Kamus Slang Indonesia',
            'inLanguage' => 'id-ID',
            'termCode' => $slang['slug'],
        ];
    } else {
        $notFound = true;
    }
} else {
    $notFound = true;
}

if ($requestPath === 'slang_detail.php' && $slug !== '') {
    header('Location: ' . slang_url($slug), true, 301);
    exit;
}

if ($notFound) {
    http_response_code(404);
}
?>
<?php require __DIR__ . '/includes/header.php'; ?>
<?php require __DIR__ . '/includes/navbar.php'; ?>
<main class="container py-5">
    <?php $voteFlash = $_SESSION['flash_vote'] ?? null; unset($_SESSION['flash_vote']); ?>
    <?php $reportFlash = $_SESSION['flash_report'] ?? null; unset($_SESSION['flash_report']); ?>
    <?php $commentFlashSuccess = $_SESSION['flash_comment_success'] ?? null; unset($_SESSION['flash_comment_success']); ?>
    <?php $commentFlashError = $_SESSION['flash_comment_error'] ?? null; unset($_SESSION['flash_comment_error']); ?>
    <?php if ($voteFlash): ?>
        <div class="alert alert-success"><?= e($voteFlash); ?></div>
    <?php endif; ?>
    <?php if ($reportFlash): ?>
        <div class="alert alert-success"><?= e($reportFlash); ?></div>
    <?php endif; ?>
    <?php if ($commentFlashSuccess): ?>
        <div class="alert alert-success"><?= e($commentFlashSuccess); ?></div>
    <?php endif; ?>
    <?php if ($commentFlashError): ?>
        <div class="alert alert-danger"><?= e($commentFlashError); ?></div>
    <?php endif; ?>

    <?php if (!$slang): ?>
        <div class="alert alert-warning">Slang tidak ditemukan atau belum dipublikasikan.</div>
    <?php else: ?>
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="<?= e(app_url()); ?>">Home</a></li>
                <li class="breadcrumb-item"><a href="<?= e(app_url('search')); ?>">Search</a></li>
                <li class="breadcrumb-item active" aria-current="page"><?= e($slang['term']); ?></li>
            </ol>
        </nav>

        <div class="detail-layout">
            <article class="detail-main-card">
                <div class="card-body">
                    <h1 class="display-5 fw-bold mb-1">Arti <?= e($slang['term']); ?></h1>
                    <p class="lead mb-2"><?= e($slang['short_definition']); ?></p>
                    <p class="text-muted mb-3"><?= e($slang['term']); ?> adalah istilah dalam bahasa gaul atau slang Indonesia yang berarti <?= e(mb_strtolower((string) $slang['short_definition'])); ?></p>

                    <div class="d-flex flex-wrap gap-2 mb-4">
                        <?php if (!empty($slang['category_name'])): ?>
                            <a href="<?= e(category_url((string) $slang['category_slug'])); ?>" class="badge badge-soft-primary text-decoration-none"><?= e($slang['category_name']); ?></a>
                        <?php endif; ?>
                        <span class="badge <?= e(badge_class('formality', $slang['formality_level'])); ?>"><?= e(badge_label('formality', $slang['formality_level'])); ?></span>
                        <span class="badge <?= e(badge_class('sensitivity', $slang['sensitivity_level'])); ?>"><?= e(badge_label('sensitivity', $slang['sensitivity_level'])); ?></span>
                        <span class="badge <?= e(badge_class('confidence', $slang['confidence_level'])); ?>"><?= e(badge_label('confidence', $slang['confidence_level'])); ?></span>
                    </div>

                    <section class="mb-4">
                        <h2 class="detail-section-title mb-2">Arti singkat</h2>
                        <p class="mb-0"><?= e($slang['short_definition']); ?></p>
                    </section>

                    <section class="mb-4">
                        <h2 class="detail-section-title mb-2">Padanan bahasa baku</h2>
                        <div class="standard-box p-3">
                            <?= !empty($slang['standard_equivalent']) ? e($slang['standard_equivalent']) : 'Padanan bahasa baku belum tersedia.'; ?>
                        </div>
                    </section>

                    <section class="mb-4">
                        <h2 class="detail-section-title mb-2">Contoh penggunaan</h2>
                        <div class="row g-3">
                            <div class="col-md-6">
                                <div class="surface-card rounded-4 p-3 h-100">
                                    <div class="small text-muted mb-2">Contoh slang</div>
                                    <div><?= !empty($slang['example_slang']) ? e($slang['example_slang']) : 'Contoh slang belum tersedia.'; ?></div>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="surface-card rounded-4 p-3 h-100">
                                    <div class="small text-muted mb-2">Versi baku</div>
                                    <div><?= !empty($slang['example_formal']) ? e($slang['example_formal']) : 'Contoh versi baku belum tersedia.'; ?></div>
                                </div>
                            </div>
                        </div>
                    </section>

                    <section class="mb-4">
                        <h2 class="detail-section-title mb-2">Penjelasan lengkap</h2>
                        <p class="mb-0"><?= !empty($slang['long_definition']) ? nl2br(e($slang['long_definition'])) : 'Penjelasan lengkap belum tersedia.'; ?></p>
                    </section>

                    <section class="mb-4">
                        <h2 class="detail-section-title mb-2">Asal-usul</h2>
                        <p class="mb-0"><?= !empty($slang['origin']) ? nl2br(e($slang['origin'])) : 'Asal-usul slang ini belum tersedia.'; ?></p>
                    </section>

                    <?php if ($sources): ?>
                        <section class="mb-4">
                            <h2 class="detail-section-title mb-2">Sumber</h2>
                            <div class="d-flex flex-wrap gap-2">
                                <?php foreach ($sources as $source): ?>
                                    <?php $sourceUrl = (string) $source['source_url']; ?>
                                    <?php $sourceLabel = $sourceUrl !== '' ? source_label_from_url($sourceUrl) : (string) $source['source_label']; ?>
                                    <a
                                        href="<?= e($sourceUrl); ?>"
                                        target="_blank"
                                        rel="noopener noreferrer"
                                        class="badge tag-pill text-decoration-none"
                                    ><?= e($sourceLabel); ?></a>
                                <?php endforeach; ?>
                            </div>
                        </section>
                    <?php endif; ?>

                    <section class="mb-4">
                        <h2 class="detail-section-title mb-2">Tag</h2>
                        <?php if (!$tags): ?>
                            <p class="text-muted mb-0">Belum ada tag untuk slang ini.</p>
                        <?php else: ?>
                            <div class="d-flex flex-wrap gap-2">
                                <?php foreach ($tags as $tag): ?>
                                    <span class="badge tag-pill">#<?= e($tag['slug']); ?></span>
                                <?php endforeach; ?>
                            </div>
                        <?php endif; ?>
                    </section>

                    <?php if ($slang['sensitivity_level'] !== 'aman'): ?>
                        <section class="mb-4">
                            <div class="note-box p-3">
                                <div class="fw-semibold mb-1">Catatan penggunaan</div>
                                <div>Slang ini bisa terdengar kasar atau menyinggung dalam konteks tertentu. Gunakan dengan hati-hati.</div>
                            </div>
                        </section>
                    <?php endif; ?>

                    <section class="mb-4 surface-card rounded-4 p-3">
                        <h2 class="detail-section-title mb-2">Apakah definisi ini akurat?</h2>
                        <div class="d-flex flex-wrap gap-2 mb-2">
                            <span class="badge badge-soft-success">Akurat: <?= e((string) $voteSummary['accurate']); ?></span>
                            <span class="badge badge-soft-danger">Kurang akurat: <?= e((string) $voteSummary['inaccurate']); ?></span>
                        </div>
                        <?php if (!is_logged_in()): ?>
                            <p class="mb-0">Login untuk memberi penilaian.</p>
                        <?php else: ?>
                            <div class="mb-3 small text-muted">Vote kamu saat ini: <?= $userVoteType ? e($userVoteType === 'accurate' ? 'Akurat' : 'Kurang akurat') : 'Belum memilih'; ?></div>
                            <div class="d-flex flex-wrap gap-2">
                                <form method="post" action="<?= e(app_url('vote.php')); ?>">
                                    <input type="hidden" name="csrf_token" value="<?= e(csrf_token()); ?>">
                                    <input type="hidden" name="slang_id" value="<?= e((string) $slang['id']); ?>">
                                    <input type="hidden" name="slug" value="<?= e($slang['slug']); ?>">
                                    <input type="hidden" name="vote_type" value="accurate">
                                    <button type="submit" class="btn btn-success"><i class="bi bi-hand-thumbs-up me-1"></i>Akurat</button>
                                </form>
                                <form method="post" action="<?= e(app_url('vote.php')); ?>">
                                    <input type="hidden" name="csrf_token" value="<?= e(csrf_token()); ?>">
                                    <input type="hidden" name="slang_id" value="<?= e((string) $slang['id']); ?>">
                                    <input type="hidden" name="slug" value="<?= e($slang['slug']); ?>">
                                    <input type="hidden" name="vote_type" value="inaccurate">
                                    <button type="submit" class="btn btn-outline-danger"><i class="bi bi-hand-thumbs-down me-1"></i>Kurang akurat</button>
                                </form>
                            </div>
                        <?php endif; ?>
                    </section>

                    <section class="mb-4">
                        <?php if (!is_logged_in()): ?>
                            <a href="<?= e(app_url('login')); ?>" class="btn btn-outline-danger btn-sm"><i class="bi bi-flag me-1"></i>Login untuk laporkan konten bermasalah</a>
                        <?php else: ?>
                            <a href="<?= e(app_url('report.php?slug=' . urlencode((string) $slang['slug']))); ?>" class="btn btn-outline-danger btn-sm"><i class="bi bi-flag me-1"></i>Laporkan konten bermasalah</a>
                        <?php endif; ?>
                    </section>

                    <section class="mb-4">
                        <h2 class="detail-section-title mb-3">Komentar Komunitas</h2>

                        <?php if (!is_logged_in()): ?>
                            <div class="alert alert-light border mb-3">
                                Login untuk ikut berkomentar.
                                <a href="<?= e(app_url('login')); ?>">Masuk sekarang</a>.
                            </div>
                        <?php else: ?>
                            <div class="surface-card rounded-4 p-3 mb-3">
                                <form method="post" action="<?= e(app_url('comment_post.php')); ?>">
                                    <input type="hidden" name="csrf_token" value="<?= e(csrf_token()); ?>">
                                    <input type="hidden" name="slang_id" value="<?= e((string) $slang['id']); ?>">
                                    <label for="comment_text" class="form-label fw-semibold">Tambah komentar</label>
                                    <textarea id="comment_text" name="comment_text" class="form-control mb-2" rows="3" minlength="3" maxlength="1000" required placeholder="Tulis konteks, contoh, atau pendapatmu tentang slang ini..."></textarea>
                                    <button type="submit" class="btn btn-primary btn-sm">Kirim Komentar</button>
                                </form>
                            </div>
                        <?php endif; ?>

                        <?php if (!$comments): ?>
                            <div class="alert alert-secondary mb-0">Belum ada komentar. Jadilah yang pertama memberi konteks tambahan.</div>
                        <?php else: ?>
                            <div class="d-grid gap-3">
                                <?php foreach ($comments as $comment): ?>
                                    <?php $commentId = (int) $comment['id']; ?>
                                    <?php $isLiked = isset($userLikedCommentIds[$commentId]); ?>
                                    <article class="surface-card rounded-4 p-3">
                                        <div class="d-flex flex-wrap justify-content-between gap-2 mb-2">
                                            <div>
                                                <div class="fw-semibold"><?= e($comment['author_name'] ?: 'Pengguna'); ?></div>
                                                <div class="small text-muted"><?= e(format_date((string) $comment['created_at'])); ?></div>
                                            </div>
                                            <span class="badge badge-soft-primary"><i class="bi bi-hand-thumbs-up me-1"></i><?= e((string) ((int) $comment['like_count'])); ?></span>
                                        </div>

                                        <p class="mb-3"><?= nl2br(e((string) $comment['comment_text'])); ?></p>

                                        <div class="d-flex flex-wrap gap-2">
                                            <?php if (!is_logged_in()): ?>
                                                <a href="<?= e(app_url('login')); ?>" class="btn btn-outline-primary btn-sm">Login untuk Like</a>
                                                <a href="<?= e(app_url('login')); ?>" class="btn btn-outline-danger btn-sm">Login untuk Report</a>
                                            <?php else: ?>
                                                <form method="post" action="<?= e(app_url('comment_like.php')); ?>" class="d-inline">
                                                    <input type="hidden" name="csrf_token" value="<?= e(csrf_token()); ?>">
                                                    <input type="hidden" name="comment_id" value="<?= e((string) $commentId); ?>">
                                                    <button type="submit" class="btn btn-sm <?= $isLiked ? 'btn-primary' : 'btn-outline-primary'; ?>">
                                                        <?= $isLiked ? 'Disukai' : 'Like'; ?>
                                                    </button>
                                                </form>

                                                <button class="btn btn-outline-danger btn-sm" type="button" data-bs-toggle="collapse" data-bs-target="#comment-report-<?= e((string) $commentId); ?>" aria-expanded="false" aria-controls="comment-report-<?= e((string) $commentId); ?>">
                                                    Report
                                                </button>

                                                <?php if ((int) current_user_id() === (int) ($comment['user_id'] ?? 0) || is_admin()): ?>
                                                    <form method="post" action="<?= e(app_url('comment_delete.php')); ?>" class="d-inline">
                                                        <input type="hidden" name="csrf_token" value="<?= e(csrf_token()); ?>">
                                                        <input type="hidden" name="comment_id" value="<?= e((string) $commentId); ?>">
                                                        <button type="submit" class="btn btn-outline-secondary btn-sm" onclick="return confirm('Hapus komentar ini dari tampilan publik?');">
                                                            Hapus
                                                        </button>
                                                    </form>
                                                <?php endif; ?>
                                            <?php endif; ?>
                                        </div>

                                        <?php if (is_logged_in()): ?>
                                            <div class="collapse mt-3" id="comment-report-<?= e((string) $commentId); ?>">
                                                <form method="post" action="<?= e(app_url('comment_report.php')); ?>" class="border rounded-4 p-3">
                                                    <input type="hidden" name="csrf_token" value="<?= e(csrf_token()); ?>">
                                                    <input type="hidden" name="comment_id" value="<?= e((string) $commentId); ?>">
                                                    <div class="mb-2">
                                                        <label class="form-label small fw-semibold">Alasan laporan</label>
                                                        <select name="reason" class="form-select form-select-sm" required>
                                                            <option value="spam">Spam</option>
                                                            <option value="konten_ofensif">Konten ofensif</option>
                                                            <option value="pelecehan">Pelecehan</option>
                                                            <option value="tidak_relevan">Tidak relevan</option>
                                                            <option value="lainnya">Lainnya</option>
                                                        </select>
                                                    </div>
                                                    <div class="mb-2">
                                                        <label class="form-label small fw-semibold">Deskripsi (opsional)</label>
                                                        <textarea name="description" class="form-control form-control-sm" rows="2" maxlength="1000" placeholder="Jelaskan singkat jika diperlukan..."></textarea>
                                                    </div>
                                                    <button type="submit" class="btn btn-outline-danger btn-sm">Kirim Report</button>
                                                </form>
                                            </div>
                                        <?php endif; ?>
                                    </article>
                                <?php endforeach; ?>
                            </div>
                        <?php endif; ?>
                    </section>

                    <section class="border-top pt-3">
                        <div class="small text-muted">
                            Dipublikasikan: <?= e(format_date($slang['published_at'])); ?>
                            <?php if (!empty($slang['updated_at'])): ?>
                                &middot; Diperbarui: <?= e(format_date($slang['updated_at'])); ?>
                            <?php endif; ?>
                        </div>
                    </section>
                </div>
            </article>

            <aside class="detail-side-card">
                <div class="card-body">
                    <h2 class="h4 mb-3">Slang terkait</h2>
                    <?php if (!$relatedSlang): ?>
                        <p class="text-muted mb-0">Belum ada slang terkait pada kategori ini.</p>
                    <?php else: ?>
                        <div class="d-grid gap-3">
                            <?php foreach ($relatedSlang as $item): ?>
                                <a href="<?= e(slang_url((string) $item['slug'])); ?>" class="text-decoration-none d-flex justify-content-between align-items-start gap-2 pb-3 border-bottom">
                                    <span>
                                        <span class="d-block fw-semibold text-dark"><?= e($item['term']); ?></span>
                                        <span class="small text-muted"><?= e($item['short_definition']); ?></span>
                                    </span>
                                    <i class="bi bi-arrow-right"></i>
                                </a>
                            <?php endforeach; ?>
                        </div>
                    <?php endif; ?>
                </div>
            </aside>
        </div>
    <?php endif; ?>
</main>
<?php require __DIR__ . '/includes/footer.php'; ?>
