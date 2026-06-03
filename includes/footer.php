<?php
declare(strict_types=1);
?>
<!-- Shared footer and Bootstrap JavaScript bundle. -->
<footer class="border-top py-4 mt-5 bg-white">
    <div class="container small">
        <div class="d-flex flex-column flex-lg-row justify-content-between align-items-start gap-3">
            <div class="text-muted">
                <div class="mb-2 d-flex align-items-center gap-2">
                    <img src="<?= e(asset_url('img/logo-mark.svg')); ?>" alt="Slangnesia mark" class="footer-brand-mark">
                    <span class="footer-brand-text">Slangnesia</span>
                </div>
                <div>Kamus hidup bahasa gaul Indonesia.</div>
            </div>
            <div class="text-muted">
                <div>&copy; 2026 Slangnesia. Dibuat untuk mendokumentasikan bahasa gaul secara bertanggung jawab.</div>
                <div class="mt-2">
                    <div class="fw-semibold text-dark">Contact Person</div>
                    <div>"Diesel" Shaldy Raditya Bimasenda</div>
                    <div><a class="text-decoration-none footer-link" href="https://wa.me/6285286313541" target="_blank" rel="noopener noreferrer">+6285286313541 WA</a></div>
                    <div><a class="text-decoration-none footer-link" href="https://instagram.com/_shldy" target="_blank" rel="noopener noreferrer">@_shldy IG</a></div>
                </div>
            </div>
            <div class="d-flex gap-3">
                <a class="text-decoration-none footer-link" href="<?= e(app_url()); ?>">Home</a>
                <a class="text-decoration-none footer-link" href="<?= e(app_url('search')); ?>">Search</a>
                <a class="text-decoration-none footer-link" href="<?= e(app_url('trending')); ?>">Trending</a>
                <a class="text-decoration-none footer-link" href="<?= e(app_url('submit')); ?>">Submit Slang</a>
                <a class="text-decoration-none footer-link" href="<?= e(app_url('category')); ?>">Categories</a>
            </div>
        </div>
    </div>
</footer>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script src="<?= e(asset_url('js/main.js')); ?>"></script>
</body>
</html>

