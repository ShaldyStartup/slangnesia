<?php
declare(strict_types=1);

// Statistics page keeps SQL-derived admin insights in one place.
require_once __DIR__ . '/../includes/admin_check.php';
require_once __DIR__ . '/../config/database.php';
require_once __DIR__ . '/../config/helper.php';

sync_current_user_session($pdo);

$pageTitle = 'Statistik Admin | Slangnesia';
$pageDescription = 'Ringkasan statistik kontribusi, vote, dan aktivitas pengguna.';

$accurateVotes = 0;
$inaccurateVotes = 0;
if (table_exists($pdo, 'votes')) {
    $voteSummaryStmt = $pdo->query("
        SELECT
            SUM(CASE WHEN vote_type = 'accurate' THEN 1 ELSE 0 END) AS accurate_votes,
            SUM(CASE WHEN vote_type = 'inaccurate' THEN 1 ELSE 0 END) AS inaccurate_votes
        FROM votes
    ");
    $voteSummary = $voteSummaryStmt->fetch() ?: [];
    $accurateVotes = (int) ($voteSummary['accurate_votes'] ?? 0);
    $inaccurateVotes = (int) ($voteSummary['inaccurate_votes'] ?? 0);
}
$totalVotes = $accurateVotes + $inaccurateVotes;
$accuratePercent = $totalVotes > 0 ? round(($accurateVotes / $totalVotes) * 100, 1) : 0;
$inaccuratePercent = $totalVotes > 0 ? round(($inaccurateVotes / $totalVotes) * 100, 1) : 0;

$mostCommented = [];
if (table_exists($pdo, 'slang_comments')) {
    $commentedStmt = $pdo->query("
        SELECT st.id, st.term, st.slug, c.name AS category_name, COUNT(sc.id) AS comment_count
        FROM slang_terms st
        INNER JOIN slang_comments sc ON sc.slang_id = st.id AND sc.status = 'published'
        LEFT JOIN categories c ON c.id = st.category_id
        GROUP BY st.id, st.term, st.slug, c.name
        ORDER BY comment_count DESC, st.term ASC
        LIMIT 10
    ");
    $mostCommented = $commentedStmt->fetchAll();
}

$topContributors = [];
if (column_exists($pdo, 'slang_terms', 'created_by')) {
    $contributorsStmt = $pdo->query("
        SELECT
            u.id,
            u.name,
            u.email,
            COUNT(st.id) AS submitted_count,
            SUM(CASE WHEN st.status = 'published' THEN 1 ELSE 0 END) AS published_count,
            SUM(CASE WHEN st.status = 'pending' THEN 1 ELSE 0 END) AS pending_count
        FROM users u
        INNER JOIN slang_terms st ON st.created_by = u.id
        GROUP BY u.id, u.name, u.email
        ORDER BY submitted_count DESC, published_count DESC, u.name ASC
        LIMIT 10
    ");
    $topContributors = $contributorsStmt->fetchAll();
}

$summaryCards = [
    'Total Users' => (int) $pdo->query('SELECT COUNT(*) FROM users')->fetchColumn(),
    'Active Users' => (int) $pdo->query("SELECT COUNT(*) FROM users WHERE status = 'active'")->fetchColumn(),
    'Inactive Users' => (int) $pdo->query("SELECT COUNT(*) FROM users WHERE status = 'inactive'")->fetchColumn(),
    'Muted Users' => (int) $pdo->query("SELECT COUNT(*) FROM users WHERE status = 'muted'")->fetchColumn(),
    'Banned Users' => (int) $pdo->query("SELECT COUNT(*) FROM users WHERE status = 'banned'")->fetchColumn(),
    'Total Slang' => (int) $pdo->query('SELECT COUNT(*) FROM slang_terms')->fetchColumn(),
    'Published Slang' => (int) $pdo->query("SELECT COUNT(*) FROM slang_terms WHERE status = 'published'")->fetchColumn(),
    'Pending Slang' => (int) $pdo->query("SELECT COUNT(*) FROM slang_terms WHERE status = 'pending'")->fetchColumn(),
    'Open Reports' => (int) $pdo->query("SELECT COUNT(*) FROM reports WHERE status = 'open'")->fetchColumn(),
];
if (table_exists($pdo, 'comment_reports')) {
    $summaryCards['Open Comment Reports'] = (int) $pdo->query("SELECT COUNT(*) FROM comment_reports WHERE status = 'open'")->fetchColumn();
}
?>
<?php require __DIR__ . '/../includes/header.php'; ?>
<?php require __DIR__ . '/../includes/navbar.php'; ?>
<main class="container py-5">
    <div class="d-flex flex-column flex-lg-row justify-content-between align-items-lg-center gap-3 mb-4">
        <div>
            <h1 class="h3 mb-1">Statistik Admin</h1>
            <p class="text-muted mb-0">Semua angka di halaman ini dihitung langsung dari database saat ini.</p>
        </div>
        <a href="dashboard.php" class="btn btn-outline-secondary">Kembali ke Dashboard</a>
    </div>

    <div class="row g-3 mb-4">
        <?php foreach ($summaryCards as $label => $value): ?>
            <div class="col-sm-6 col-lg-3">
                <div class="card slang-card h-100">
                    <div class="card-body">
                        <div class="small text-muted mb-1"><?= e($label); ?></div>
                        <div class="h3 mb-0"><?= e((string) $value); ?></div>
                    </div>
                </div>
            </div>
        <?php endforeach; ?>
    </div>

    <section class="card surface-card mb-4">
        <div class="card-body">
            <h2 class="h5 mb-3">Vote Akurat vs Kurang Akurat</h2>
            <div class="row g-3">
                <div class="col-md-6">
                    <div class="p-3 rounded border h-100">
                        <div class="text-muted small mb-1">Akurat</div>
                        <div class="h3 mb-1"><?= e((string) $accurateVotes); ?></div>
                        <div class="text-muted"><?= e((string) $accuratePercent); ?>%</div>
                    </div>
                </div>
                <div class="col-md-6">
                    <div class="p-3 rounded border h-100">
                        <div class="text-muted small mb-1">Kurang Akurat</div>
                        <div class="h3 mb-1"><?= e((string) $inaccurateVotes); ?></div>
                        <div class="text-muted"><?= e((string) $inaccuratePercent); ?>%</div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <section class="card surface-card mb-4">
        <div class="card-body">
            <h2 class="h5 mb-3">Slang Paling Banyak Dikomentari</h2>
            <?php if (!table_exists($pdo, 'slang_comments')): ?>
                <div class="alert alert-secondary mb-0">Fitur komentar belum tersedia.</div>
            <?php elseif (!$mostCommented): ?>
                <div class="alert alert-secondary mb-0">Belum ada komentar published yang dapat dihitung.</div>
            <?php else: ?>
                <div class="table-responsive">
                    <table class="table table-hover align-middle mb-0">
                        <thead><tr><th>Term</th><th>Kategori</th><th>Jumlah komentar</th><th>Link</th></tr></thead>
                        <tbody>
                        <?php foreach ($mostCommented as $row): ?>
                            <tr>
                                <td><?= e((string) $row['term']); ?></td>
                                <td><?= e((string) ($row['category_name'] ?? '-')); ?></td>
                                <td><?= e((string) $row['comment_count']); ?></td>
                                <td><a href="<?= e(slang_url((string) $row['slug'])); ?>" class="btn btn-sm btn-outline-primary">Lihat detail</a></td>
                            </tr>
                        <?php endforeach; ?>
                        </tbody>
                    </table>
                </div>
            <?php endif; ?>
        </div>
    </section>

    <section class="card surface-card">
        <div class="card-body">
            <h2 class="h5 mb-3">Top Kontributor Slang</h2>
            <?php if (!$topContributors): ?>
                <div class="alert alert-secondary mb-0">Belum ada data kontributor yang dapat dihitung.</div>
            <?php else: ?>
                <div class="table-responsive">
                    <table class="table table-hover align-middle mb-0">
                        <thead><tr><th>Nama</th><th>Email</th><th>Total submit</th><th>Published</th><th>Pending</th></tr></thead>
                        <tbody>
                        <?php foreach ($topContributors as $row): ?>
                            <tr>
                                <td><?= e((string) $row['name']); ?></td>
                                <td><?= e((string) $row['email']); ?></td>
                                <td><?= e((string) $row['submitted_count']); ?></td>
                                <td><?= e((string) $row['published_count']); ?></td>
                                <td><?= e((string) $row['pending_count']); ?></td>
                            </tr>
                        <?php endforeach; ?>
                        </tbody>
                    </table>
                </div>
            <?php endif; ?>
        </div>
    </section>
</main>
<?php require __DIR__ . '/../includes/footer.php'; ?>
