-- =============================================
-- Database: db_sekolah
-- Website SD Nusantara Jaya
-- =============================================

CREATE DATABASE IF NOT EXISTS db_sekolah CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE db_sekolah;

-- Table: admin
CREATE TABLE IF NOT EXISTS admin (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    nama_lengkap VARCHAR(200),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Default admin: username=admin, password=admin123
INSERT INTO admin (username, password, nama_lengkap) VALUES
('admin', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'Administrator');

-- Table: pengaturan (site settings)
CREATE TABLE IF NOT EXISTS pengaturan (
    id INT AUTO_INCREMENT PRIMARY KEY,
    kunci VARCHAR(100) NOT NULL UNIQUE,
    nilai TEXT,
    keterangan VARCHAR(255),
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

INSERT INTO pengaturan (kunci, nilai, keterangan) VALUES
('nama_sekolah', 'SDN Nusantara Jaya', 'Nama Sekolah'),
('tagline', 'Mencerdaskan Generasi Bangsa yang Berkarakter', 'Tagline Sekolah'),
('npsn', '12345678', 'NPSN Sekolah'),
('akreditasi', 'A', 'Akreditasi Sekolah'),
('alamat', 'Jl. Pendidikan No. 1, Kec. Menteng, Jakarta Pusat', 'Alamat Sekolah'),
('telepon', '(021) 123-4567', 'Nomor Telepon'),
('email', 'info@sdnnusantarajaya.sch.id', 'Email Sekolah'),
('instagram', 'https://instagram.com/sdnnusantarajaya', 'Instagram'),
('facebook', 'https://facebook.com/sdnnusantarajaya', 'Facebook'),
('youtube', 'https://youtube.com/@sdnnusantarajaya', 'YouTube'),
('visi', 'Terwujudnya peserta didik yang beriman, berilmu, berbudaya, dan berprestasi di tingkat nasional maupun internasional', 'Visi Sekolah'),
('misi_1', 'Menumbuhkan penghayatan terhadap ajaran agama yang dianut sehingga menjadi sumber kearifan dalam bertindak', 'Misi 1'),
('misi_2', 'Mengembangkan potensi peserta didik secara optimal melalui kegiatan belajar yang menyenangkan dan bermakna', 'Misi 2'),
('misi_3', 'Membangun budaya sekolah yang bersih, indah, dan menyenangkan sebagai cermin karakter bangsa', 'Misi 3'),
('misi_4', 'Meningkatkan prestasi akademik dan non-akademik melalui pembinaan yang terprogram dan berkelanjutan', 'Misi 4'),
('tentang', 'SDN Nusantara Jaya adalah sekolah dasar unggulan yang telah berdiri sejak tahun 1975. Dengan pengalaman lebih dari 4 dekade, kami berkomitmen memberikan pendidikan terbaik bagi generasi penerus bangsa. Kami memiliki fasilitas lengkap, tenaga pengajar berpengalaman, dan lingkungan belajar yang menyenangkan.', 'Tentang Sekolah'),
('tahun_berdiri', '1975', 'Tahun Berdiri'),
('jumlah_siswa', '540', 'Jumlah Siswa'),
('jumlah_guru', '28', 'Jumlah Guru'),
('logo_sekolah', '', 'Logo Sekolah'),
('foto_hero', '', 'Foto Hero/Banner'),
('maps_embed', 'https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d3966.521!2d106.8230!3d-6.1870!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x0%3A0x0!2zNsKwMTEnMTMuMiJTIDEwNsKwNDknMjIuOCJF!5e0!3m2!1sid!2sid!4v1234567890', 'Google Maps Embed URL');

-- Table: kepala_sekolah
CREATE TABLE IF NOT EXISTS kepala_sekolah (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nama VARCHAR(200) NOT NULL,
    nip VARCHAR(50),
    pendidikan VARCHAR(200),
    periode VARCHAR(100),
    foto VARCHAR(255),
    sambutan TEXT,
    aktif TINYINT(1) DEFAULT 1,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

INSERT INTO kepala_sekolah (nama, nip, pendidikan, periode, sambutan, aktif) VALUES
('Dra. Siti Rahayu, M.Pd', '197201011998032001', 'S2 Manajemen Pendidikan - UNJ', '2020 - Sekarang', 'Assalamu\'alaikum Wr. Wb. Selamat datang di website resmi SDN Nusantara Jaya. Kami berkomitmen untuk memberikan pendidikan terbaik bagi putra-putri Bapak/Ibu. Mari bersama-sama kita wujudkan generasi penerus bangsa yang cerdas, berkarakter, dan berprestasi. Terima kasih atas kepercayaan Bapak/Ibu kepada kami.', 1);

-- Table: program
CREATE TABLE IF NOT EXISTS program (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nama_program VARCHAR(200) NOT NULL,
    deskripsi TEXT,
    ikon VARCHAR(100),
    warna VARCHAR(50) DEFAULT '#2E7D32',
    urutan INT DEFAULT 0,
    aktif TINYINT(1) DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO program (nama_program, deskripsi, ikon, warna, urutan) VALUES
('Belajar Sains & Teknologi', 'Mengenalkan sains dan teknologi sejak dini melalui percobaan menyenangkan dan interaktif di laboratorium sekolah.', '🔬', '#1565C0', 1),
('Seni & Kreativitas', 'Mengembangkan bakat seni siswa melalui kegiatan melukis, kerajinan tangan, musik, dan tari tradisional.', '🎨', '#E65100', 2),
('Olahraga & Kesehatan', 'Program olahraga terstruktur untuk membentuk fisik yang sehat, mental kuat, dan jiwa sportifitas yang tinggi.', '⚽', '#2E7D32', 3),
('Literasi & Bahasa', 'Menumbuhkan minat baca dan kemampuan berbahasa Indonesia, Inggris, serta Bahasa Daerah sejak usia dini.', '📚', '#6A1B9A', 4),
('Pendidikan Karakter', 'Membangun karakter siswa yang jujur, disiplin, bertanggung jawab, dan peduli lingkungan melalui pembiasaan harian.', '🌟', '#F57F17', 5),
('Pramuka & Kepemimpinan', 'Membentuk jiwa kepemimpinan, kemandirian, dan cinta tanah air melalui kegiatan kepramukaan yang terarah.', '🏕️', '#00695C', 6);

-- Table: galeri
CREATE TABLE IF NOT EXISTS galeri (
    id INT AUTO_INCREMENT PRIMARY KEY,
    judul VARCHAR(200) NOT NULL,
    deskripsi TEXT,
    foto VARCHAR(255) NOT NULL,
    kategori ENUM('kegiatan','prestasi','fasilitas','umum') DEFAULT 'kegiatan',
    tanggal DATE,
    aktif TINYINT(1) DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO galeri (judul, deskripsi, foto, kategori, tanggal) VALUES
('Upacara Bendera Merah Putih', 'Kegiatan upacara bendera rutin setiap hari Senin bersama seluruh warga sekolah', 'placeholder_1.jpg', 'kegiatan', '2024-01-15'),
('Pesta Sains Tahunan', 'Siswa-siswi menampilkan eksperimen sains kreatif di hadapan orang tua dan tamu undangan', 'placeholder_2.jpg', 'kegiatan', '2024-02-10'),
('Lomba Mewarnai Tingkat Kecamatan', 'Tim lomba mewarnai kami berhasil meraih juara 1 tingkat kecamatan', 'placeholder_3.jpg', 'prestasi', '2024-03-05'),
('Gelar Seni Budaya Nusantara', 'Pertunjukan tari dan musik tradisional dalam rangka memperingati Hari Pendidikan Nasional', 'placeholder_4.jpg', 'kegiatan', '2024-05-02'),
('Kunjungan Museum Nasional', 'Kegiatan study tour ke Museum Nasional Jakarta untuk belajar sejarah dan budaya bangsa', 'placeholder_5.jpg', 'kegiatan', '2024-06-20'),
('Juara Olimpiade Matematika', 'Prestasi membanggakan siswa kami dalam olimpiade matematika tingkat kota', 'placeholder_6.jpg', 'prestasi', '2024-07-15');

-- Table: berita
CREATE TABLE IF NOT EXISTS berita (
    id INT AUTO_INCREMENT PRIMARY KEY,
    judul VARCHAR(300) NOT NULL,
    konten TEXT,
    foto VARCHAR(255),
    slug VARCHAR(300),
    aktif TINYINT(1) DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Table: pesan_kontak
CREATE TABLE IF NOT EXISTS pesan_kontak (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nama VARCHAR(200) NOT NULL,
    email VARCHAR(200) NOT NULL,
    telepon VARCHAR(20),
    pesan TEXT NOT NULL,
    sudah_dibaca TINYINT(1) DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Selesai
SELECT 'Database berhasil dibuat!' AS status;
