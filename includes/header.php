<?php
declare(strict_types=1);

$resolvedPageTitle = isset($pageTitle) ? (string) $pageTitle : 'Slangnesia';
$resolvedPageDescription = isset($pageDescription) ? (string) $pageDescription : 'Slangnesia adalah kamus slang Indonesia untuk mencari arti kata gaul, konteks, dan padanan bahasa baku.';
$resolvedCanonicalUrl = isset($canonicalUrl) ? (string) $canonicalUrl : absolute_url();
$resolvedOgTitle = isset($ogTitle) ? (string) $ogTitle : $resolvedPageTitle;
$resolvedOgDescription = isset($ogDescription) ? (string) $ogDescription : $resolvedPageDescription;
$resolvedOgUrl = isset($ogUrl) ? (string) $ogUrl : $resolvedCanonicalUrl;
$resolvedOgType = isset($ogType) ? (string) $ogType : 'website';
$resolvedOgImage = isset($ogImage) ? (string) $ogImage : default_og_image_url();
$resolvedRobots = isset($robotsMeta) ? (string) $robotsMeta : (should_noindex_page() ? 'noindex,follow' : 'index,follow');
$resolvedTwitterCard = isset($twitterCard) ? (string) $twitterCard : ($resolvedOgImage !== '' ? 'summary_large_image' : 'summary');
$resolvedJsonLd = isset($jsonLd) ? $jsonLd : null;
?>
<!-- Shared HTML head used by all pages. Keep global CSS and meta tags here. -->
<!doctype html>
<html lang="id">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title><?= e($resolvedPageTitle); ?></title>
    <meta name="description" content="<?= e($resolvedPageDescription); ?>">
    <link rel="canonical" href="<?= e($resolvedCanonicalUrl); ?>">
    <meta property="og:title" content="<?= e($resolvedOgTitle); ?>">
    <meta property="og:description" content="<?= e($resolvedOgDescription); ?>">
    <meta property="og:type" content="<?= e($resolvedOgType); ?>">
    <meta property="og:url" content="<?= e($resolvedOgUrl); ?>">
    <meta property="og:site_name" content="Slangnesia">
    <meta property="og:locale" content="id_ID">
    <?php if ($resolvedOgImage !== ''): ?>
        <meta property="og:image" content="<?= e($resolvedOgImage); ?>">
    <?php endif; ?>
    <meta name="twitter:card" content="<?= e($resolvedTwitterCard); ?>">
    <meta name="twitter:title" content="<?= e($resolvedOgTitle); ?>">
    <meta name="twitter:description" content="<?= e($resolvedOgDescription); ?>">
    <?php if ($resolvedOgImage !== ''): ?>
        <meta name="twitter:image" content="<?= e($resolvedOgImage); ?>">
    <?php endif; ?>
    <meta name="robots" content="<?= e($resolvedRobots); ?>">
    <link rel="icon" type="image/x-icon" href="<?= e(asset_url('img/logo-mark.ico')); ?>">
    <link rel="icon" type="image/png" href="<?= e(asset_url('img/logo-mark.png')); ?>">
    <link rel="apple-touch-icon" href="<?= e(asset_url('img/logo-mark.png')); ?>">
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">
    <link href="<?= e(asset_url('css/style.css')); ?>" rel="stylesheet">
    <?php if ($resolvedJsonLd !== null): ?>
        <script type="application/ld+json"><?= seo_json($resolvedJsonLd); ?></script>
    <?php endif; ?>
</head>
<body>
