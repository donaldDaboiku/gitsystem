<?php
require_once __DIR__ . '/bootstrap.php';
$pageTitle = 'About';
$pageDescription = 'GreenPasture Integrated Tech System supplies hardware, builds software, installs networks, and trains teams.';
$navCurrent = 'about';
$seoKey = 'about';
$testimonials = content_or_default($pdo, 'testimonial');
require __DIR__ . '/includes/page-start.php';
?>
    <section class="services">
        <div class="container">
            <div class="section-header">
                <span class="section-tag">About</span>
                <h2>GreenPasture Integrated Tech System</h2>
                <p>GPITSystem is the technology company behind gitsystemng.com.</p>
            </div>
            <div class="why-grid">
                <article class="why-card">
                    <h3>What we do</h3>
                    <p>Hardware, software, network installation, and technology training for businesses.</p>
                </article>
                <article class="why-card">
                    <h3>How to reach us</h3>
                    <p>Phone, email, and address are the details saved in the site settings and shown on the contact page.</p>
                </article>
                <article class="why-card">
                    <h3>Software on this site</h3>
                    <p>Products marked Live can be opened from the software page. Others stay listed until they are ready.</p>
                </article>
                <article class="why-card">
                    <h3>TailorMate</h3>
                    <p><a href="https://gitsystemng.com/tailormate">Open TailorMate</a></p>
                </article>
            </div>
            <?php if ($testimonials): ?>
            <div class="why-grid" style="margin-top:2rem;">
                <?php foreach ($testimonials as $item): ?>
                <article class="why-card">
                    <h3><?= frontend_h($item['title']) ?></h3>
                    <p><?= frontend_h($item['body']) ?></p>
                </article>
                <?php endforeach; ?>
            </div>
            <?php endif; ?>
        </div>
    </section>
<?php require __DIR__ . '/includes/page-end.php'; ?>
