<?php
require_once dirname(__DIR__, 2) . '/config.php';
require_once dirname(__DIR__, 2) . '/content_store.php';
requireLogin();
if (isset($pdo) && $pdo instanceof PDO) {
    brand_rename_legacy($pdo);
}

if (!defined('CSP_NONCE')) {
    define('CSP_NONCE', base64_encode(random_bytes(16)));
}
send_security_headers(false, CSP_NONCE);

$currentPage = basename($_SERVER['PHP_SELF'], '.php');
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="robots" content="noindex, nofollow">
    <title><?= htmlspecialchars($pageTitle ?? 'Admin') ?> - GPITSYSTEM</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=Manrope:wght@600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="assets/admin.css">
</head>
<body>
    <div class="admin-layout">
        <aside class="sidebar">
            <div class="sidebar-brand">GPITSYSTEM</div>
            <nav>
                <a href="index.php" class="<?= $currentPage === 'index' ? 'active' : '' ?>">Dashboard</a>
                <a href="products.php" class="<?= $currentPage === 'products' ? 'active' : '' ?>">Products</a>
                <a href="inquiries.php" class="<?= $currentPage === 'inquiries' ? 'active' : '' ?>">Inquiries</a>
                <a href="settings.php" class="<?= $currentPage === 'settings' ? 'active' : '' ?>">Settings</a>
                <a href="content.php?kind=service" class="<?= $currentPage === 'content' ? 'active' : '' ?>">Content</a>
                <a href="seo.php" class="<?= $currentPage === 'seo' ? 'active' : '' ?>">SEO</a>
                <a href="logout.php">Logout</a>
            </nav>
        </aside>
        <main class="main-content">
            <header class="topbar">
                <h1><?= htmlspecialchars($pageTitle ?? 'Admin') ?></h1>
                <span class="user-badge"><?= htmlspecialchars($_SESSION['admin_username'] ?? '') ?></span>
            </header>
            <div class="content-area">
