<?php
declare(strict_types=1);

$appConfig = require __DIR__ . '/app.php';

// Escape output before rendering to HTML to prevent XSS from user-generated content.
function e($value): string
{
    return htmlspecialchars((string) $value, ENT_QUOTES, 'UTF-8');
}

// Detect local hosts so local XAMPP can keep working without production redirects.
function is_local_environment(): bool
{
    $host = strtolower((string) ($_SERVER['HTTP_HOST'] ?? ''));
    return $host === '' || str_contains($host, 'localhost') || str_contains($host, '127.0.0.1');
}

// Compute installed project path for canonical URLs when the app lives in a subfolder.
function app_install_path(): string
{
    $scriptName = str_replace('\\', '/', (string) ($_SERVER['SCRIPT_NAME'] ?? ''));
    if ($scriptName === '') {
        return '';
    }

    $directory = str_replace('\\', '/', dirname($scriptName));
    if ($directory === '/' || $directory === '\\' || $directory === '.') {
        return '';
    }

    if (str_ends_with($directory, '/admin')) {
        $directory = substr($directory, 0, -strlen('/admin'));
    }

    return rtrim($directory, '/');
}

// Build root-relative URLs anchored to the installed project path, so rewritten routes like /slang/{slug}
// still load CSS, JS, images, and internal links correctly.
function app_url(string $path = ''): string
{
    if ($path !== '' && preg_match('/^(?:https?:)?\/\//i', $path)) {
        return $path;
    }

    $path = ltrim($path, '/');
    $basePath = app_install_path();

    if ($path === '') {
        return $basePath !== '' ? $basePath . '/' : '/';
    }

    return ($basePath !== '' ? $basePath : '') . '/' . $path;
}

// Build asset URL under current project base path.
function asset_url(string $path): string
{
    return app_url('assets/' . ltrim($path, '/'));
}

// Resolve public base URL for canonical tags and OAuth redirect URL.
function app_base_url(): string
{
    global $appConfig;

    if (!is_local_environment()) {
        $configuredBaseUrl = trim((string) ($appConfig['base_url'] ?? ''));
        if ($configuredBaseUrl !== '') {
            return rtrim($configuredBaseUrl, '/');
        }

        $scheme = (!empty($_SERVER['HTTPS']) && $_SERVER['HTTPS'] !== 'off') ? 'https' : 'http';
        $host = (string) ($_SERVER['HTTP_HOST'] ?? 'slangnesia.com');
        return $scheme . '://' . $host . app_install_path();
    }

    $scheme = (!empty($_SERVER['HTTPS']) && $_SERVER['HTTPS'] !== 'off') ? 'https' : 'http';
    $host = (string) ($_SERVER['HTTP_HOST'] ?? 'localhost');
    return $scheme . '://' . $host . app_install_path();
}

// Build absolute public URL for SEO canonicals and OAuth callback.
function absolute_url(string $path = ''): string
{
    $baseUrl = rtrim(app_base_url(), '/');
    $path = ltrim($path, '/');

    if ($path === '') {
        return $baseUrl . '/';
    }

    return $baseUrl . '/' . $path;
}

function seo_base_url(): string
{
    global $appConfig;

    $configuredBaseUrl = trim((string) ($appConfig['base_url'] ?? ''));
    if ($configuredBaseUrl !== '') {
        return rtrim($configuredBaseUrl, '/');
    }

    return rtrim(app_base_url(), '/');
}

function seo_url(string $path = ''): string
{
    $baseUrl = seo_base_url();
    $path = ltrim($path, '/');

    if ($path === '') {
        return $baseUrl . '/';
    }

    return $baseUrl . '/' . $path;
}

function default_og_image_url(): string
{
    return seo_url('assets/img/logo-mark.png');
}

function should_noindex_page(?string $path = null): bool
{
    $requestPath = $path ?? trim((string) parse_url($_SERVER['REQUEST_URI'] ?? '', PHP_URL_PATH), '/');
    $basePath = trim(app_install_path(), '/');
    if ($basePath !== '' && str_starts_with($requestPath, $basePath . '/')) {
        $requestPath = substr($requestPath, strlen($basePath) + 1);
    } elseif ($requestPath === $basePath) {
        $requestPath = '';
    }
    $segments = $requestPath === '' ? [] : explode('/', $requestPath);
    $firstSegment = $segments[0] ?? '';
    $lastSegment = $segments ? end($segments) : '';

    return $firstSegment === 'admin'
        || in_array($firstSegment, ['login', 'register', 'submit'], true)
        || in_array($lastSegment, ['login.php', 'register.php', 'submit_slang.php'], true);
}

function seo_json(mixed $data): string
{
    return (string) json_encode($data, JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES | JSON_HEX_TAG | JSON_HEX_AMP | JSON_HEX_APOS | JSON_HEX_QUOT);
}

// Redirect helper used by auth checks and post-submit flows.
function redirect(string $url): void
{
    header('Location: ' . app_url($url));
    exit;
}

// Convert free text into URL-friendly slug: lowercase words joined by dashes.
function slugify(string $string): string
{
    $slug = strtolower(trim($string));
    $slug = preg_replace('/[^a-z0-9]+/i', '-', $slug) ?? '';
    $slug = trim($slug, '-');
    return $slug !== '' ? $slug : 'n-a';
}

// Check whether session already has logged-in user data.
function is_logged_in(): bool
{
    return isset($_SESSION['user']);
}

// Admin check uses role stored in session at login time.
function is_admin(): bool
{
    return is_logged_in() && ($_SESSION['user']['role'] ?? '') === 'admin';
}

// Read current user status from session so access decisions stay centralized.
function current_user_status(): string
{
    return (string) ($_SESSION['user']['status'] ?? 'guest');
}

function can_login_with_status(string $status): bool
{
    return in_array($status, ['active', 'muted'], true);
}

function login_status_message(string $status): string
{
    return match ($status) {
        'inactive' => 'Akun Anda sedang tidak aktif.',
        'banned', 'blocked' => 'Akun Anda diblokir.',
        default => 'Akun Anda tidak dapat digunakan untuk login saat ini.',
    };
}

// Helper to quickly read current logged-in user id or null for guests.
function current_user_id(): ?int
{
    return is_logged_in() ? (int) ($_SESSION['user']['id'] ?? 0) : null;
}

// Read primary-admin flag from the authenticated session when available.
function is_primary_admin(): bool
{
    return is_admin() && !empty($_SESSION['user']['is_primary_admin']);
}

// Keep user session payload consistent across local login and Google login.
function store_user_session(array $user): void
{
    $_SESSION['user'] = [
        'id' => (int) ($user['id'] ?? 0),
        'name' => (string) ($user['name'] ?? ''),
        'email' => (string) ($user['email'] ?? ''),
        'username' => (string) ($user['username'] ?? ''),
        'phone' => (string) ($user['phone'] ?? ''),
        'contact_info' => (string) ($user['contact_info'] ?? ''),
        'bio' => (string) ($user['bio'] ?? ''),
        'profile_picture' => (string) ($user['profile_picture'] ?? ($user['avatar_url'] ?? '')),
        'role' => (string) ($user['role'] ?? 'user'),
        'status' => (string) ($user['status'] ?? 'active'),
        'is_primary_admin' => !empty($user['is_primary_admin']),
    ];
}

function fetch_current_user(PDO $pdo): ?array
{
    $userId = current_user_id();
    if ($userId === null || $userId <= 0) {
        return null;
    }

    $selectFields = 'id, name, email, role, status';
    foreach (['username', 'phone', 'contact_info', 'bio', 'profile_picture', 'avatar_url', 'last_login_at'] as $optionalField) {
        if (column_exists($pdo, 'users', $optionalField)) {
            $selectFields .= ', ' . $optionalField;
        }
    }
    if (column_exists($pdo, 'users', 'is_primary_admin')) {
        $selectFields .= ', is_primary_admin';
    }

    $stmt = $pdo->prepare("SELECT {$selectFields} FROM users WHERE id = ? LIMIT 1");
    $stmt->execute([$userId]);
    $user = $stmt->fetch();

    return $user ?: null;
}

function sync_current_user_session(PDO $pdo): ?array
{
    if (!is_logged_in()) {
        return null;
    }

    $user = fetch_current_user($pdo);
    if (!$user) {
        unset($_SESSION['user']);
        return null;
    }

    store_user_session($user);
    return $user;
}

// Format timestamp strings so dates are human-friendly in the UI.
function format_date(?string $date): string
{
    if (!$date) {
        return '-';
    }

    $timestamp = strtotime($date);
    if ($timestamp === false) {
        return $date;
    }

    return date('d M Y H:i', $timestamp);
}

// Map enum values to reusable badge color classes.
function badge_class(string $type, ?string $value): string
{
    $value = (string) $value;

    if ($type === 'sensitivity') {
        return match ($value) {
            'aman' => 'badge-soft-success',
            'kasar', 'sensitif' => 'badge-soft-warning',
            'vulgar', 'ofensif' => 'badge-soft-danger',
            default => 'badge-soft-secondary',
        };
    }

    if ($type === 'confidence') {
        return match ($value) {
            'verified' => 'badge-soft-success',
            'community_accepted' => 'badge-soft-primary',
            'emerging' => 'badge-soft-warning',
            'disputed' => 'badge-soft-danger',
            default => 'badge-soft-secondary',
        };
    }

    if ($type === 'formality') {
        return match ($value) {
            'semi_formal' => 'badge-soft-success',
            'netral' => 'badge-soft-primary',
            'informal' => 'badge-soft-info',
            'sangat_informal' => 'badge-soft-secondary',
            default => 'badge-soft-secondary',
        };
    }

    if ($type === 'status') {
        return match ($value) {
            'active' => 'badge-soft-success',
            'inactive' => 'badge-soft-secondary',
            'muted' => 'badge-soft-warning',
            'banned', 'blocked' => 'badge-soft-danger',
            'pending' => 'badge-soft-warning',
            'published' => 'badge-soft-success',
            'rejected' => 'badge-soft-danger',
            'archived' => 'badge-soft-secondary',
            default => 'badge-soft-secondary',
        };
    }

    return 'badge-soft-secondary';
}

// Map enum values to readable labels shown to end users.
function badge_label(string $type, ?string $value): string
{
    $value = (string) $value;

    if ($type === 'sensitivity') {
        return match ($value) {
            'aman' => 'Aman',
            'kasar' => 'Kasar',
            'vulgar' => 'Vulgar',
            'ofensif' => 'Ofensif',
            'sensitif' => 'Sensitif',
            default => ucfirst(str_replace('_', ' ', $value)),
        };
    }

    if ($type === 'confidence') {
        return match ($value) {
            'verified' => 'Verified',
            'community_accepted' => 'Community Accepted',
            'emerging' => 'Emerging',
            'disputed' => 'Disputed',
            default => ucfirst(str_replace('_', ' ', $value)),
        };
    }

    if ($type === 'formality') {
        return match ($value) {
            'sangat_informal' => 'Sangat informal',
            'informal' => 'Informal',
            'netral' => 'Netral',
            'semi_formal' => 'Semi-formal',
            default => ucfirst(str_replace('_', ' ', $value)),
        };
    }

    if ($type === 'status') {
        return match ($value) {
            'active' => 'Active',
            'inactive' => 'Inactive',
            'muted' => 'Muted',
            'banned', 'blocked' => 'Banned',
            'pending' => 'Pending',
            'published' => 'Published',
            'rejected' => 'Rejected',
            'archived' => 'Archived',
            default => ucfirst(str_replace('_', ' ', $value)),
        };
    }

    return ucfirst(str_replace('_', ' ', $value));
}

// Create one CSRF token per session and reuse it across forms.
function csrf_token(): string
{
    if (empty($_SESSION['csrf_token'])) {
        $_SESSION['csrf_token'] = bin2hex(random_bytes(32));
    }

    return (string) $_SESSION['csrf_token'];
}

// Verify submitted token against session token using constant-time comparison.
function verify_csrf_token(?string $token): bool
{
    if (!isset($_SESSION['csrf_token']) || $token === null) {
        return false;
    }

    return hash_equals((string) $_SESSION['csrf_token'], $token);
}

// Check schema availability safely so new production features stay backward compatible.
function column_exists(PDO $pdo, string $tableName, string $columnName): bool
{
    static $cache = [];
    $key = $tableName . '.' . $columnName;
    if (array_key_exists($key, $cache)) {
        return $cache[$key];
    }

    try {
        $stmt = $pdo->prepare("
            SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS
            WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = ? AND COLUMN_NAME = ?
        ");
        $stmt->execute([$tableName, $columnName]);
        $cache[$key] = (bool) $stmt->fetchColumn();
    } catch (Throwable $exception) {
        $cache[$key] = false;
    }

    return $cache[$key];
}

function table_exists(PDO $pdo, string $tableName): bool
{
    static $cache = [];
    if (array_key_exists($tableName, $cache)) {
        return $cache[$tableName];
    }

    try {
        $stmt = $pdo->prepare("
            SELECT COUNT(*) FROM INFORMATION_SCHEMA.TABLES
            WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = ?
        ");
        $stmt->execute([$tableName]);
        $cache[$tableName] = (bool) $stmt->fetchColumn();
    } catch (Throwable $exception) {
        $cache[$tableName] = false;
    }

    return $cache[$tableName];
}

// Read Google OAuth settings from config/app.php without exposing secrets to templates.
function google_oauth_config(): array
{
    global $appConfig;

    return [
        'client_id' => (string) ($appConfig['google_client_id'] ?? ''),
        'client_secret' => (string) ($appConfig['google_client_secret'] ?? ''),
        'redirect_path' => (string) ($appConfig['google_redirect_path'] ?? 'auth/google/callback'),
    ];
}

function is_google_oauth_configured(): bool
{
    $config = google_oauth_config();
    return $config['client_id'] !== '' && $config['client_secret'] !== '';
}

// Allow muted users to login, but block them from contribution actions.
function can_user_contribute(): bool
{
    if (!is_logged_in()) {
        return false;
    }

    return in_array(current_user_status(), ['active'], true);
}

function contribution_block_message(): string
{
    return match (current_user_status()) {
        'muted' => 'Akun Anda sedang dibatasi sementara dan tidak dapat berkontribusi.',
        'inactive' => 'Akun Anda sedang tidak aktif.',
        'banned', 'blocked' => 'Akun Anda diblokir.',
        default => 'Anda harus login untuk melanjutkan.',
    };
}

function user_display_name(array $user): string
{
    $name = trim((string) ($user['name'] ?? ''));
    if ($name !== '') {
        return $name;
    }

    $username = trim((string) ($user['username'] ?? ''));
    if ($username !== '') {
        return $username;
    }

    return trim((string) ($user['email'] ?? 'Pengguna'));
}

function profile_picture_url(?string $path): string
{
    $path = trim((string) $path);
    if ($path === '') {
        return '';
    }

    if (preg_match('/^(?:https?:)?\/\//i', $path)) {
        return $path;
    }

    return app_url(ltrim($path, '/'));
}

function profile_url(): string
{
    return app_url('profile');
}

function profile_edit_url(): string
{
    return app_url('profile/edit');
}

// Build clean public route for a slang detail page.
function slang_url(string $slug): string
{
    return app_url('slang/' . rawurlencode($slug));
}

function category_url(string $slug): string
{
    return app_url('category/' . rawurlencode($slug));
}

function search_page_url(array $params = []): string
{
    $base = app_url('search');
    if (!$params) {
        return $base;
    }

    return $base . '?' . http_build_query($params);
}

function normalize_import_header(string $value): string
{
    $value = preg_replace('/^\xEF\xBB\xBF/', '', $value) ?? $value;
    return strtolower(trim($value));
}

function import_allowed_formality_levels(): array
{
    return ['sangat_informal', 'informal', 'netral', 'semi_formal'];
}

function import_allowed_sensitivity_levels(): array
{
    return ['aman', 'kasar', 'vulgar', 'ofensif', 'sensitif'];
}

function import_allowed_confidence_levels(): array
{
    return ['verified', 'community_accepted', 'emerging', 'disputed'];
}

function import_allowed_statuses(): array
{
    return ['pending', 'published', 'rejected', 'archived'];
}

function import_effective_slug(array $row): string
{
    $rawSlug = trim((string) ($row['slug'] ?? ''));
    if ($rawSlug !== '') {
        return slugify($rawSlug);
    }

    $term = trim((string) ($row['term'] ?? ''));
    if ($term === '') {
        return '';
    }

    return slugify($term);
}

function parse_sources_field(string $value): array
{
    $items = [];
    foreach (array_filter(array_map('trim', explode(';', $value))) as $part) {
        $segments = array_map('trim', explode('|', $part, 2));
        $label = $segments[0] ?? '';
        $url = $segments[1] ?? '';
        if ($url === '' || !filter_var($url, FILTER_VALIDATE_URL)) {
            continue;
        }

        $items[] = [
            'label' => $label !== '' ? $label : source_label_from_url($url),
            'url' => $url,
            'type' => source_type_from_url($url),
        ];
    }

    return $items;
}

function import_sources_has_warning(string $value): bool
{
    $value = trim($value);
    if ($value === '') {
        return false;
    }

    foreach (array_filter(array_map('trim', explode(';', $value))) as $part) {
        $segments = array_map('trim', explode('|', $part, 2));
        $url = $segments[1] ?? '';
        if ($url === '' || !filter_var($url, FILTER_VALIDATE_URL)) {
            return true;
        }
    }

    return false;
}

function validate_import_row(array $row, array $existingSlugMap, array $fileSlugCounts, array $existingCategoryLookup, string $duplicateMode): array
{
    $messages = [];
    $hasError = false;
    $hasWarning = false;

    $term = trim((string) ($row['term'] ?? ''));
    $shortDefinition = trim((string) ($row['short_definition'] ?? ''));
    $category = trim((string) ($row['category'] ?? ''));
    $standardEquivalent = trim((string) ($row['standard_equivalent'] ?? ''));
    $exampleSlang = trim((string) ($row['example_slang'] ?? ''));
    $tags = trim((string) ($row['tags'] ?? ''));
    $sources = trim((string) ($row['sources'] ?? ''));
    $rawSlug = trim((string) ($row['slug'] ?? ''));
    $effectiveSlug = import_effective_slug($row);

    if ($term === '') {
        $messages[] = 'Term wajib diisi.';
        $hasError = true;
    }

    if ($shortDefinition === '') {
        $messages[] = 'Short definition wajib diisi.';
        $hasError = true;
    }

    if ($category === '') {
        $messages[] = 'Kategori wajib diisi.';
        $hasError = true;
    }

    if ($rawSlug === '' && $term !== '') {
        $messages[] = 'Slug kosong, akan dibuat otomatis.';
        $hasWarning = true;
    }

    if ($effectiveSlug !== '' && ($fileSlugCounts[$effectiveSlug] ?? 0) > 1) {
        $messages[] = 'Slug duplikat dengan row lain di file import ini.';
        $hasError = true;
    }

    if ($effectiveSlug !== '' && isset($existingSlugMap[$effectiveSlug])) {
        if ($duplicateMode === 'update') {
            $messages[] = 'Slug sudah ada di database, data existing akan diperbarui.';
            $hasWarning = true;
        } else {
            $messages[] = 'Slug sudah ada di database, row ini akan dilewati saat import final.';
            $hasWarning = true;
        }
    }

    if (!in_array((string) ($row['formality_level'] ?? ''), import_allowed_formality_levels(), true)) {
        $messages[] = 'Formality level tidak valid.';
        $hasError = true;
    }

    if (!in_array((string) ($row['sensitivity_level'] ?? ''), import_allowed_sensitivity_levels(), true)) {
        $messages[] = 'Sensitivity level tidak valid.';
        $hasError = true;
    }

    if (!in_array((string) ($row['confidence_level'] ?? ''), import_allowed_confidence_levels(), true)) {
        $messages[] = 'Confidence level tidak valid.';
        $hasError = true;
    }

    if (!in_array((string) ($row['status'] ?? ''), import_allowed_statuses(), true)) {
        $messages[] = 'Status tidak valid.';
        $hasError = true;
    }

    if ($standardEquivalent === '') {
        $messages[] = 'Padanan bahasa baku belum diisi.';
        $hasWarning = true;
    }

    if ($exampleSlang === '') {
        $messages[] = 'Contoh slang belum diisi.';
        $hasWarning = true;
    }

    if ($sources === '') {
        $messages[] = 'Sumber belum diisi.';
        $hasWarning = true;
    } elseif (import_sources_has_warning($sources)) {
        $messages[] = 'Ada format sumber yang tidak lengkap atau URL tidak valid.';
        $hasWarning = true;
    }

    if ($tags === '') {
        $messages[] = 'Tags kosong.';
        $hasWarning = true;
    }

    if ($category !== '') {
        $categoryKey = slugify($category);
        $categoryNameKey = strtolower($category);
        if (!isset($existingCategoryLookup[$categoryKey]) && !isset($existingCategoryLookup[$categoryNameKey])) {
            $messages[] = 'Kategori belum ada. Akan dibuat saat import final.';
            $hasWarning = true;
        }
    }

    $status = $hasError ? 'error' : ($hasWarning ? 'warning' : 'valid');

    return [
        'status' => $status,
        'messages' => $messages,
        'effective_slug' => $effectiveSlug,
    ];
}

// Map source URLs to friendly labels for display on detail pages.
function source_label_from_url(string $url): string
{
    $host = strtolower((string) parse_url($url, PHP_URL_HOST));
    $host = preg_replace('/^www\./', '', $host ?? '') ?? '';

    return match (true) {
        str_contains($host, 'detik.com') => 'Detik',
        str_contains($host, 'kumparan.com') => 'Kumparan',
        str_contains($host, 'kompas.com'), str_contains($host, 'kompas.tv') => 'Kompas',
        str_contains($host, 'cnnindonesia.com') => 'CNN Indonesia',
        str_contains($host, 'cnbcindonesia.com') => 'CNBC Indonesia',
        str_contains($host, 'tirto.id') => 'Tirto',
        str_contains($host, 'mediaindonesia.com') => 'Media Indonesia',
        str_contains($host, 'dictionary.cambridge.org') => 'Cambridge Dictionary',
        str_contains($host, 'merriam-webster.com') => 'Merriam-Webster',
        str_contains($host, 'oup.com'), str_contains($host, 'oxford') => 'Oxford',
        str_contains($host, 'knowyourmeme.com') => 'Know Your Meme',
        str_contains($host, 'kbbi.kemdikbud.go.id'), str_contains($host, 'kbbi.web.id'), str_contains($host, 'kbbi.co.id'), str_contains($host, 'kamuskita.id') => 'KBBI',
        str_contains($host, 'wiktionary.org') => 'Wiktionary',
        str_contains($host, 'ejournal'), str_contains($host, 'journal') => 'Jurnal Akademik',
        $host === '' => 'Sumber',
        default => ucwords(str_replace(['-', '.'], [' ', ' '], preg_replace('/\.[a-z]{2,}$/', '', $host) ?? $host)),
    };
}

function source_type_from_url(string $url): string
{
    $host = strtolower((string) parse_url($url, PHP_URL_HOST));

    return match (true) {
        str_contains($host, 'dictionary.cambridge.org'),
        str_contains($host, 'merriam-webster.com'),
        str_contains($host, 'kbbi'),
        str_contains($host, 'kamuskita.id'),
        str_contains($host, 'wiktionary.org'),
        str_contains($host, 'oxford'),
        str_contains($host, 'oup.com') => 'dictionary',
        str_contains($host, 'knowyourmeme.com') => 'meme_archive',
        str_contains($host, 'ejournal'),
        str_contains($host, 'journal'),
        str_contains($host, 'ac.id') => 'academic',
        str_contains($host, 'wikipedia.org') => 'community',
        default => 'media',
    };
}
