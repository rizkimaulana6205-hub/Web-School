<?php
$page_title = "Berita & Pengumuman";
require_once 'includes/header.php';

// Ambil data berita yang aktif
$berita = $db->query("SELECT * FROM berita WHERE aktif = 1 ORDER BY created_at DESC");
?>

<!-- Page Header -->
<section class="page-header">
    <div class="container">
        <h1 class="page-header-title animate-on-scroll">📰 Berita & Pengumuman</h1>
        <p class="page-header-breadcrumb animate-on-scroll animate-delay-1">
            <a href="index.php">Beranda</a> / Berita
        </p>
    </div>
</section>

<!-- ===== BERITA ===== -->
<section class="section">
    <div class="container">
        <div class="section-header">
            <div class="section-badge animate-on-scroll">📰 Kabar Terkini</div>
            <h2 class="section-title animate-on-scroll animate-delay-1">Berita & <span>Informasi</span></h2>
            <p class="section-desc animate-on-scroll animate-delay-2">Ikuti terus perkembangan, kegiatan, dan pengumuman terbaru dari sekolah kami.</p>
        </div>

        <div class="berita-grid">
            <?php
            if ($berita && $berita->num_rows > 0):
                $beritaItems = $berita->fetch_all(MYSQLI_ASSOC);
                $beritaEmojis = ['📢', '🗞️', '📰', '🔔', '📣', '✨'];
                foreach ($beritaItems as $idx => $item):
            ?>
            <article class="berita-card animate-scale animate-delay-<?= ($idx % 6) + 1 ?>">
                <div class="berita-img-wrapper">
                    <?php if (!empty($item['foto']) && file_exists('img/' . $item['foto'])): ?>
                        <img src="img/<?= htmlspecialchars($item['foto']) ?>"
                             alt="<?= htmlspecialchars($item['judul']) ?>"
                             class="berita-img">
                    <?php else: ?>
                        <div class="berita-placeholder">
                            <span><?= $beritaEmojis[$idx % count($beritaEmojis)] ?></span>
                        </div>
                    <?php endif; ?>
                    <div class="berita-date">
                        <span class="date-day"><?= date('d', strtotime($item['created_at'])) ?></span>
                        <span class="date-month"><?= date('M', strtotime($item['created_at'])) ?></span>
                    </div>
                </div>

                <div class="berita-content">
                    <h3 class="berita-title">
                        <a href="detail_berita.php?id=<?= $item['id'] ?>"><?= htmlspecialchars($item['judul']) ?></a>
                    </h3>
                    <p class="berita-excerpt">
                        <?= htmlspecialchars(mb_strimwidth(strip_tags($item['konten']), 0, 120, '...')) ?>
                    </p>
                    <a href="detail_berita.php?id=<?= $item['id'] ?>" class="berita-read-more">
                        Baca Selengkapnya <i class="fas fa-arrow-right"></i>
                    </a>
                </div>
            </article>
            <?php 
                endforeach;
            else: 
            ?>
            <div class="berita-empty animate-on-scroll">
                <div class="empty-icon">📭</div>
                <h3>Belum Ada Berita</h3>
                <p>Saat ini belum ada berita atau pengumuman yang dipublikasikan.</p>
            </div>
            <?php endif; ?>
        </div>
    </div>
</section>

<?php require_once 'includes/footer.php'; ?>
