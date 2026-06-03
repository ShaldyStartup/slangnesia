<?php
declare(strict_types=1);

$requestPath = trim((string) parse_url($_SERVER['REQUEST_URI'] ?? '', PHP_URL_PATH), '/');
$pathSegments = $requestPath === '' ? [] : explode('/', $requestPath);
$lastSegment = $pathSegments ? end($pathSegments) : '';
$firstSegment = $pathSegments[0] ?? '';

$isHome = $requestPath === '' || $lastSegment === 'index.php';
$isSearch = in_array($firstSegment, ['search', 'category', 'trending', 'slang'], true)
    || in_array($lastSegment, ['search.php', 'category.php', 'trending.php', 'slang_detail.php'], true);
$isSubmit = $firstSegment === 'submit' || $lastSegment === 'submit_slang.php';
$isLogin = $firstSegment === 'login' || $lastSegment === 'login.php';
$isRegister = $firstSegment === 'register' || $lastSegment === 'register.php';
$isDashboard = $firstSegment === 'admin' || str_contains((string) $lastSegment, 'dashboard.php');
$isProfile = $firstSegment === 'profile' || in_array($lastSegment, ['profile.php', 'profile_edit.php'], true);
?>
<!-- Main navigation: public links on the left, auth/admin links on the right. -->
<nav class="navbar navbar-expand-lg border-bottom sticky-top">
    <div class="container">
        <a class="navbar-brand slangnesia-brand" href="<?= e(app_url()); ?>">
            <img src="<?= e(asset_url('img/logo-mark.svg')); ?>" alt="Slangnesia mark" class="brand-mark">
            <span class="brand-text">Slangnesia</span>
        </a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#mainNavbar">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="mainNavbar">
            <ul class="navbar-nav ms-auto mb-2 mb-lg-0 gap-lg-2 align-items-lg-center">
                <li class="nav-item"><a class="nav-link<?= $isHome ? ' active' : ''; ?>" href="<?= e(app_url()); ?>">Home</a></li>
                <li class="nav-item"><a class="nav-link<?= $isSearch ? ' active' : ''; ?>" href="<?= e(app_url('search')); ?>">Search</a></li>
                <?php if (is_logged_in()): ?>
                    <!-- Logged-in users can go directly to submit page. -->
                    <li class="nav-item"><a class="nav-link<?= $isSubmit ? ' active' : ''; ?>" href="<?= e(app_url('submit')); ?>">Tambah Slang</a></li>
                <?php else: ?>
                    <!-- Guests are redirected to login before submitting. -->
                    <li class="nav-item"><a class="nav-link<?= ($isSubmit || $isLogin) ? ' active' : ''; ?>" href="<?= e(app_url('login')); ?>">Tambah Slang</a></li>
                <?php endif; ?>
            </ul>
            <ul class="navbar-nav ms-lg-2 align-items-lg-center">
                <?php if (is_admin()): ?>
                    <!-- Admin shortcut appears only for admin role. -->
                    <li class="nav-item"><a class="nav-link<?= $isDashboard ? ' active' : ''; ?>" href="<?= e(app_url('admin/')); ?>">Dashboard</a></li>
                <?php endif; ?>
                <?php if (is_logged_in()): ?>
                    <li class="nav-item"><a class="nav-link<?= $isProfile ? ' active' : ''; ?>" href="<?= e(profile_url()); ?>">Profil Saya</a></li>
                    <li class="nav-item"><a class="nav-link" href="<?= e(app_url('logout')); ?>">Logout</a></li>
                <?php else: ?>
                    <li class="nav-item"><a class="nav-link<?= $isLogin ? ' active' : ''; ?>" href="<?= e(app_url('login')); ?>">Login</a></li>
                    <li class="nav-item"><a class="nav-link<?= $isRegister ? ' active' : ''; ?>" href="<?= e(app_url('register')); ?>">Register</a></li>
                <?php endif; ?>
            </ul>
        </div>
    </div>
</nav>

