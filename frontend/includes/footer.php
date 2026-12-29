<footer>
    <div class="footer-content">
        <div class="footer-section">
            <span class="logo-season">
                <?php if (christmas_season()): ?>
                    <img src="/frontend/assets/gitsystem-logo-gpit.png" alt="" class="logo-img footer-logo" width="69" height="36">
                    <?php require __DIR__ . '/xmas-ribbon.php'; ?>
                    <img src="/frontend/assets/gitsystem-logo-system.png" alt="GPITSYSTEM" class="logo-img footer-logo" width="85" height="36">
                <?php else: ?>
                    <img src="/frontend/assets/gitsystem-wordmark.png" alt="GPITSYSTEM" class="logo-img footer-logo" width="105" height="36">
                <?php endif; ?>
            </span>
            <p><span data-setting="site_name">GPITSYSTEM</span> — Greenpasture Integrated Technology. Your trusted partner for IT solutions, training, and consultation.</p>
        </div>
        <div class="footer-section">
            <h3>Quick Links</h3>
            <ul>
                <li><a href="/">Home</a></li>
                <li><a href="/about">About</a></li>
                <li><a href="/services">Services</a></li>
                <li><a href="/products">Products</a></li>
                <li><a href="/software">Software</a></li>
                <li><a href="/projects">Projects</a></li>
                <li><a href="/academy">Academy</a></li>
                <li><a href="/contact">Contact</a></li>
            </ul>
        </div>
        <div class="footer-section">
            <h3>Services</h3>
            <ul>
                <li><a href="/services">Software Solutions</a></li>
                <li><a href="/services">Hardware Repair</a></li>
                <li><a href="/services">Networking</a></li>
                <li><a href="/academy">Tech Training</a></li>
            </ul>
        </div>
        <div class="footer-section">
            <h3>Contact Info</h3>
            <ul>
                <li><span data-setting="site_address">Lagos, Nigeria</span></li>
                <li><a data-setting="site_phone_link" href="tel:">+234 XXX XXX XXXX</a></li>
                <li><a data-setting="site_email_link" href="mailto:">info@gitsystemng.com</a></li>
                <li>Mon-Sat: 8AM - 6PM</li>
            </ul>
        </div>
    </div>
    <div class="footer-bottom">
        <p>&copy; <span id="currentYear"></span> <span data-setting="site_name">GPITSYSTEM</span> — Greenpasture Integrated Technology. All rights reserved.</p>
    </div>
</footer>
