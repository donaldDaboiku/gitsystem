<?php
$navCurrent = $navCurrent ?? '';
$navItems = [
    'home' => ['/', 'Home'],
    'about' => ['/about', 'About'],
    'services' => ['/services', 'Services'],
    'products' => ['/products', 'Products'],
    'software' => ['/software', 'Software'],
    'academy' => ['/academy', 'Academy'],
    'contact' => ['/contact', 'Contact'],
];
?>
<header id="header">
    <nav>
        <a href="/" class="logo" aria-label="GPITSYSTEM home">
            <?php if (christmas_season()): ?>
                <img src="/frontend/assets/gitsystem-logo-gpit.png" alt="" class="logo-img" width="85" height="44">
                <?php require __DIR__ . '/xmas-ribbon.php'; ?>
                <img src="/frontend/assets/gitsystem-logo-system.png" alt="GPITSYSTEM — GreenPasture Integrated Tech System" class="logo-img" width="104" height="44">
            <?php else: ?>
                <img src="/frontend/assets/gitsystem-logo.png" alt="GPITSYSTEM — GreenPasture Integrated Tech System" class="logo-img" width="129" height="44">
            <?php endif; ?>
        </a>
        <ul class="nav-links" id="navLinks">
            <?php foreach ($navItems as $key => [$href, $label]): ?>
                <li><a href="<?= frontend_h($href) ?>"<?= $navCurrent === $key ? ' class="active" aria-current="page"' : '' ?>><?= frontend_h($label) ?></a></li>
            <?php endforeach; ?>
        </ul>
        <div class="mobile-toggle" id="mobileToggle">
            <span></span>
            <span></span>
            <span></span>
        </div>
    </nav>
</header>
