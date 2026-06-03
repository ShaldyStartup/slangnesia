<?php
declare(strict_types=1);

require_once __DIR__ . '/../config/session.php';
require_once __DIR__ . '/../config/helper.php';

// Keep /admin landing simple by redirecting to dashboard.
redirect('/admin/dashboard.php');
