-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Dec 20, 2026 at 12:26 PM
-- Server version: 8.4.3
-- PHP Version: 8.3.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_stres_karyawan`
--

-- --------------------------------------------------------

--
-- Table structure for table `aturan_fuzzy`
--

CREATE TABLE `aturan_fuzzy` (
  `id` int NOT NULL,
  `kode_aturan` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phq_himpunan_id` int NOT NULL,
  `tidur_himpunan_id` int NOT NULL,
  `pss10_himpunan_id` int NOT NULL,
  `kerja_himpunan_id` int NOT NULL,
  `kategori_output` enum('Normal','Ringan','Sedang','Berat') COLLATE utf8mb4_unicode_ci NOT NULL,
  `nilai_singleton` decimal(5,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `aturan_fuzzy`
--

INSERT INTO `aturan_fuzzy` (`id`, `kode_aturan`, `phq_himpunan_id`, `tidur_himpunan_id`, `pss10_himpunan_id`, `kerja_himpunan_id`, `kategori_output`, `nilai_singleton`) VALUES
(1, 'R1', 1, 5, 6, 9, 'Normal', 15.00),
(2, 'R2', 1, 5, 6, 10, 'Normal', 15.00),
(3, 'R3', 1, 5, 7, 9, 'Normal', 15.00),
(4, 'R4', 1, 5, 7, 10, 'Ringan', 40.00),
(5, 'R5', 1, 5, 8, 9, 'Ringan', 40.00),
(6, 'R6', 1, 5, 8, 10, 'Sedang', 65.00),
(7, 'R7', 1, 4, 6, 9, 'Normal', 15.00),
(8, 'R8', 1, 4, 6, 10, 'Ringan', 40.00),
(9, 'R9', 1, 4, 7, 9, 'Ringan', 40.00),
(10, 'R10', 1, 4, 7, 10, 'Sedang', 65.00),
(11, 'R11', 1, 4, 8, 9, 'Sedang', 65.00),
(12, 'R12', 1, 4, 8, 10, 'Sedang', 65.00),
(13, 'R13', 2, 5, 6, 9, 'Normal', 15.00),
(14, 'R14', 2, 5, 6, 10, 'Ringan', 40.00),
(15, 'R15', 2, 5, 7, 9, 'Ringan', 40.00),
(16, 'R16', 2, 5, 7, 10, 'Ringan', 40.00),
(17, 'R17', 2, 5, 8, 9, 'Sedang', 65.00),
(18, 'R18', 2, 5, 8, 10, 'Berat', 90.00),
(19, 'R19', 2, 4, 6, 9, 'Ringan', 40.00),
(20, 'R20', 2, 4, 6, 10, 'Sedang', 65.00),
(21, 'R21', 2, 4, 7, 9, 'Sedang', 65.00),
(22, 'R22', 2, 4, 7, 10, 'Sedang', 65.00),
(23, 'R23', 2, 4, 8, 9, 'Sedang', 65.00),
(24, 'R24', 2, 4, 8, 10, 'Berat', 90.00),
(25, 'R25', 3, 5, 6, 9, 'Ringan', 40.00),
(26, 'R26', 3, 5, 6, 10, 'Sedang', 65.00),
(27, 'R27', 3, 5, 7, 9, 'Sedang', 65.00),
(28, 'R28', 3, 5, 7, 10, 'Sedang', 65.00),
(29, 'R29', 3, 5, 8, 9, 'Berat', 90.00),
(30, 'R30', 3, 5, 8, 10, 'Berat', 90.00),
(31, 'R31', 3, 4, 6, 9, 'Sedang', 65.00),
(32, 'R32', 3, 4, 6, 10, 'Sedang', 65.00),
(33, 'R33', 3, 4, 7, 9, 'Berat', 90.00),
(34, 'R34', 3, 4, 7, 10, 'Berat', 90.00),
(35, 'R35', 3, 4, 8, 9, 'Berat', 90.00),
(36, 'R36', 3, 4, 8, 10, 'Berat', 90.00);

-- --------------------------------------------------------

--
-- Table structure for table `detail_jawaban_skrining`
--

CREATE TABLE `detail_jawaban_skrining` (
  `id` int NOT NULL,
  `skrining_id` int NOT NULL,
  `jenis_input` enum('PHQ','PSS10','CF') COLLATE utf8mb4_unicode_ci NOT NULL,
  `kuesioner_id` int DEFAULT NULL,
  `gejala_cf_id` int DEFAULT NULL,
  `nilai_asli` decimal(5,2) NOT NULL,
  `nilai_olah` decimal(5,2) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `detail_jawaban_skrining`
--

INSERT INTO `detail_jawaban_skrining` (`id`, `skrining_id`, `jenis_input`, `kuesioner_id`, `gejala_cf_id`, `nilai_asli`, `nilai_olah`, `created_at`) VALUES
(1, 1, 'PHQ', 1, NULL, 2.00, 2.00, '2026-12-13 04:08:25'),
(2, 1, 'PHQ', 2, NULL, 2.00, 2.00, '2026-12-13 04:08:25'),
(3, 1, 'PHQ', 3, NULL, 2.00, 2.00, '2026-12-13 04:08:25'),
(4, 1, 'PHQ', 4, NULL, 2.00, 2.00, '2026-12-13 04:08:25'),
(5, 1, 'PHQ', 5, NULL, 2.00, 2.00, '2026-12-13 04:08:25'),
(6, 1, 'PHQ', 6, NULL, 2.00, 2.00, '2026-12-13 04:08:25'),
(7, 1, 'PHQ', 7, NULL, 2.00, 2.00, '2026-12-13 04:08:25'),
(8, 1, 'PHQ', 8, NULL, 1.00, 1.00, '2026-12-13 04:08:25'),
(9, 1, 'PHQ', 9, NULL, 1.00, 1.00, '2026-12-13 04:08:25'),
(10, 1, 'PHQ', 10, NULL, 1.00, 1.00, '2026-12-13 04:08:25'),
(11, 1, 'PSS10', 11, NULL, 3.00, 3.00, '2026-12-13 04:08:25'),
(12, 1, 'PSS10', 12, NULL, 3.00, 3.00, '2026-12-13 04:08:25'),
(13, 1, 'PSS10', 13, NULL, 3.00, 3.00, '2026-12-13 04:08:25'),
(14, 1, 'PSS10', 14, NULL, 1.00, 3.00, '2026-12-13 04:08:25'),
(15, 1, 'PSS10', 15, NULL, 2.00, 2.00, '2026-12-13 04:08:25'),
(16, 1, 'PSS10', 16, NULL, 2.00, 2.00, '2026-12-13 04:08:25'),
(17, 1, 'PSS10', 17, NULL, 1.00, 3.00, '2026-12-13 04:08:25'),
(18, 1, 'PSS10', 18, NULL, 2.00, 2.00, '2026-12-13 04:08:25'),
(19, 1, 'PSS10', 19, NULL, 3.00, 3.00, '2026-12-13 04:08:25'),
(20, 1, 'PSS10', 20, NULL, 2.00, 2.00, '2026-12-13 04:08:25'),
(21, 1, 'CF', NULL, 1, 0.80, 0.80, '2026-12-13 04:08:25'),
(22, 1, 'CF', NULL, 2, 0.60, 0.60, '2026-12-13 04:08:25'),
(23, 1, 'CF', NULL, 3, 0.20, 0.16, '2026-12-13 04:08:25'),
(24, 1, 'CF', NULL, 4, 0.40, 0.32, '2026-12-13 04:08:25'),
(25, 1, 'CF', NULL, 5, 0.40, 0.32, '2026-12-13 04:08:25'),
(26, 1, 'CF', NULL, 6, 0.00, 0.00, '2026-12-13 04:08:25');

-- --------------------------------------------------------

--
-- Table structure for table `gejala_cf`
--

CREATE TABLE `gejala_cf` (
  `id` int NOT NULL,
  `kode_gejala` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `kategori_pemicu` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nama_gejala` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `cf_pakar` decimal(4,2) NOT NULL
) ;

--
-- Dumping data for table `gejala_cf`
--

INSERT INTO `gejala_cf` (`id`, `kode_gejala`, `kategori_pemicu`, `nama_gejala`, `cf_pakar`) VALUES
(1, 'G1', 'Beban Tugas & Deadline', 'Tugas yang diberikan perusahaan berlebihan', 1.00),
(2, 'G2', 'Beban Tugas & Deadline', 'Dikejar waktu dalam menyelesaikan pekerjaan', 1.00),
(3, 'G3', 'Komunikasi & Arahan Atasan', 'Atasan tidak memberitahu tugas yang harus dilakukan', 0.80),
(4, 'G4', 'Komunikasi & Arahan Atasan', 'Umpan balik terhadap hasil kerja tidak sesuai dengan harapan', 0.80),
(5, 'G5', 'Lingkungan & Jadwal Kerja', 'Tugas yang dilakukan tidak terjadwal dengan baik', 0.80),
(6, 'G6', 'Lingkungan & Jadwal Kerja', 'Lingkungan kerja yang banyak gangguan', 0.80);

-- --------------------------------------------------------

--
-- Table structure for table `himpunan_fuzzy`
--

CREATE TABLE `himpunan_fuzzy` (
  `id` int NOT NULL,
  `variabel_id` int NOT NULL,
  `nama_himpunan` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `bentuk_kurva` enum('bahu_kiri','segitiga','trapesium','bahu_kanan') COLLATE utf8mb4_unicode_ci NOT NULL,
  `titik_a` decimal(6,2) NOT NULL,
  `titik_b` decimal(6,2) NOT NULL,
  `titik_c` decimal(6,2) NOT NULL,
  `titik_d` decimal(6,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `himpunan_fuzzy`
--

INSERT INTO `himpunan_fuzzy` (`id`, `variabel_id`, `nama_himpunan`, `bentuk_kurva`, `titik_a`, `titik_b`, `titik_c`, `titik_d`) VALUES
(1, 1, 'Rendah', 'bahu_kiri', 0.00, 0.00, 10.00, 15.00),
(2, 1, 'Sedang', 'segitiga', 10.00, 15.00, 25.00, NULL),
(3, 1, 'Tinggi', 'bahu_kanan', 15.00, 25.00, 30.00, 30.00),
(4, 2, 'Kurang', 'bahu_kiri', 0.00, 0.00, 5.00, 7.00),
(5, 2, 'Cukup', 'bahu_kanan', 5.00, 7.00, 12.00, 12.00),
(6, 3, 'Rendah', 'bahu_kiri', 0.00, 0.00, 11.00, 16.00),
(7, 3, 'Sedang', 'trapesium', 11.00, 16.00, 24.00, 30.00),
(8, 3, 'Tinggi', 'bahu_kanan', 24.00, 30.00, 40.00, 40.00),
(9, 4, 'Normal', 'bahu_kiri', 0.00, 0.00, 7.00, 9.00),
(10, 4, 'Berat', 'bahu_kanan', 7.00, 9.00, 16.00, 16.00);

-- --------------------------------------------------------

--
-- Table structure for table `kuesioner_sugeno`
--

CREATE TABLE `kuesioner_sugeno` (
  `id` int NOT NULL,
  `variabel_id` int NOT NULL,
  `nomor_urut` int NOT NULL,
  `pertanyaan` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `skor_min` int NOT NULL DEFAULT '0',
  `skor_max` int NOT NULL,
  `is_reverse` tinyint(1) NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `kuesioner_sugeno`
--

INSERT INTO `kuesioner_sugeno` (`id`, `variabel_id`, `nomor_urut`, `pertanyaan`, `skor_min`, `skor_max`, `is_reverse`) VALUES
(1, 1, 1, 'Kurang berminat atau bergairah dalam melakukan pekerjaan sehari-hari', 0, 3, 0),
(2, 1, 2, 'Merasa murung, sedih, atau putus asa selama bekerja', 0, 3, 0),
(3, 1, 3, 'Sulit tidur, tidur tidak nyenyak, atau tidur terlalu banyak', 0, 3, 0),
(4, 1, 4, 'Merasa lelah atau kurang bertenaga saat beraktivitas', 0, 3, 0),
(5, 1, 5, 'Kurang nafsu makan atau justru makan berlebihan', 0, 3, 0),
(6, 1, 6, 'Merasa kurang percaya diri atau menganggap diri gagal dalam pekerjaan', 0, 3, 0),
(7, 1, 7, 'Sulit berkonsentrasi saat mengerjakan tugas atau membaca dokumen', 0, 3, 0),
(8, 1, 8, 'Bergerak atau berbicara jauh lebih lambat, atau justru sangat gelisah', 0, 3, 0),
(9, 1, 9, 'Merasa tertekan secara emosional akibat beban kerja yang menumpuk', 0, 3, 0),
(10, 1, 10, 'Merasa kesulitan mengendalikan emosi atau mudah tersinggung di tempat kerja', 0, 3, 0),
(11, 3, 1, 'Seberapa sering Anda merasa kesal karena sesuatu yang terjadi secara tidak terduga?', 0, 4, 0),
(12, 3, 2, 'Seberapa sering Anda merasa tidak mampu mengendalikan hal-hal penting dalam hidup Anda?', 0, 4, 0),
(13, 3, 3, 'Seberapa sering Anda merasa gelisah dan stres?', 0, 4, 0),
(14, 3, 4, 'Seberapa sering Anda merasa yakin terhadap kemampuan Anda dalam menangani masalah pribadi?', 0, 4, 1),
(15, 3, 5, 'Seberapa sering Anda merasa bahwa segala sesuatunya berjalan sesuai dengan keinginan Anda?', 0, 4, 1),
(16, 3, 6, 'Seberapa sering Anda merasa tidak dapat mengatasi semua hal yang harus Anda lakukan?', 0, 4, 0),
(17, 3, 7, 'Seberapa sering Anda mampu mengendalikan hal-hal yang mengganggu dalam hidup Anda?', 0, 4, 1),
(18, 3, 8, 'Seberapa sering Anda merasa bahwa Anda mampu mengendalikan situasi?', 0, 4, 1),
(19, 3, 9, 'Seberapa sering Anda merasa marah karena hal-hal yang terjadi di luar kendali Anda?', 0, 4, 0),
(20, 3, 10, 'Seberapa sering Anda merasa kesulitan menumpuk begitu tinggi sehingga tidak dapat Anda atasi?', 0, 4, 0);

-- --------------------------------------------------------

--
-- Table structure for table `riwayat_skrining`
--

CREATE TABLE `riwayat_skrining` (
  `id` int NOT NULL,
  `user_id` int NOT NULL,
  `skor_phq` decimal(5,2) NOT NULL,
  `durasi_tidur` decimal(4,2) NOT NULL,
  `skor_pss10` decimal(5,2) NOT NULL,
  `jam_kerja` decimal(4,2) NOT NULL,
  `skor_sugeno` decimal(5,2) NOT NULL,
  `kategori_stres` enum('Normal','Ringan','Sedang','Berat') COLLATE utf8mb4_unicode_ci NOT NULL,
  `cf_total` decimal(5,2) NOT NULL,
  `pemicu_dominan` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cf_pemicu_dominan` decimal(5,2) NOT NULL,
  `detail_cf_kategori` json NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `riwayat_skrining`
--

INSERT INTO `riwayat_skrining` (`id`, `user_id`, `skor_phq`, `durasi_tidur`, `skor_pss10`, `jam_kerja`, `skor_sugeno`, `kategori_stres`, `cf_total`, `pemicu_dominan`, `cf_pemicu_dominan`, `detail_cf_kategori`, `created_at`) VALUES
(1, 2, 17.00, 5.50, 26.00, 10.00, 75.11, 'Berat', 96.46, 'Beban Tugas & Deadline', 92.00, '{\"Beban Tugas & Deadline\": 92.0, \"Lingkungan & Jadwal Kerja\": 32.0, \"Komunikasi & Arahan Atasan\": 42.88}', '2026-12-13 04:08:25');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int NOT NULL,
  `nama` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password_hash` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `jabatan` varchar(80) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `divisi` varchar(80) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `role` enum('karyawan','admin') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'karyawan',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `nama`, `email`, `password_hash`, `jabatan`, `divisi`, `role`, `created_at`) VALUES
(1, 'Admin HRD', 'admin@perusahaan.co.id', '$2b$12$examplehashadmin000000000000000000000000000000000000', 'HR Manager', 'Human Resources', 'admin', '2026-12-13 04:08:25'),
(2, 'Budi Santoso', 'budi.santoso@perusahaan.co.id', '$2b$12$examplehashbudi000000000000000000000000000000000000', 'Staff Operasional', 'Operasional', 'karyawan', '2026-12-13 04:08:25');

-- --------------------------------------------------------

--
-- Table structure for table `variabel_fuzzy`
--

CREATE TABLE `variabel_fuzzy` (
  `id` int NOT NULL,
  `kode_variabel` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nama_variabel` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `satuan` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `semesta_min` decimal(6,2) NOT NULL,
  `semesta_max` decimal(6,2) NOT NULL,
  `sumber_rujukan` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `variabel_fuzzy`
--

INSERT INTO `variabel_fuzzy` (`id`, `kode_variabel`, `nama_variabel`, `satuan`, `semesta_min`, `semesta_max`, `sumber_rujukan`) VALUES
(1, 'PHQ', 'Skor PHQ (Gejala Depresi)', 'poin', 0.00, 30.00, 'Daffa & Sriani (2023) - JTSI SINTA 3'),
(2, 'TIDUR', 'Durasi Tidur Harian', 'jam/hari', 0.00, 12.00, 'GERMAS Kemenkes RI'),
(3, 'PSS10', 'Skor PSS-10 (Perceived Stress Scale)', 'poin', 0.00, 40.00, 'Hakim dkk. (2024) & Putri dkk. (2025) - SINTA 1'),
(4, 'JAM_KERJA', 'Beban Jam Kerja Harian', 'jam/hari', 0.00, 16.00, 'UU No. 13/2003 Pasal 77 & PP No. 35/2021');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `aturan_fuzzy`
--
ALTER TABLE `aturan_fuzzy`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `kode_aturan` (`kode_aturan`),
  ADD KEY `fk_aturan_phq` (`phq_himpunan_id`),
  ADD KEY `fk_aturan_tidur` (`tidur_himpunan_id`),
  ADD KEY `fk_aturan_pss10` (`pss10_himpunan_id`),
  ADD KEY `fk_aturan_kerja` (`kerja_himpunan_id`);

--
-- Indexes for table `detail_jawaban_skrining`
--
ALTER TABLE `detail_jawaban_skrining`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_detail_skrining` (`skrining_id`),
  ADD KEY `fk_detail_kuesioner` (`kuesioner_id`),
  ADD KEY `fk_detail_gejala_cf` (`gejala_cf_id`);

--
-- Indexes for table `gejala_cf`
--
ALTER TABLE `gejala_cf`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `kode_gejala` (`kode_gejala`);

--
-- Indexes for table `himpunan_fuzzy`
--
ALTER TABLE `himpunan_fuzzy`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_variabel_himpunan` (`variabel_id`,`nama_himpunan`);

--
-- Indexes for table `kuesioner_sugeno`
--
ALTER TABLE `kuesioner_sugeno`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_variabel_nomor` (`variabel_id`,`nomor_urut`);

--
-- Indexes for table `riwayat_skrining`
--
ALTER TABLE `riwayat_skrining`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_skrining_user` (`user_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `variabel_fuzzy`
--
ALTER TABLE `variabel_fuzzy`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `kode_variabel` (`kode_variabel`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `aturan_fuzzy`
--
ALTER TABLE `aturan_fuzzy`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=37;

--
-- AUTO_INCREMENT for table `detail_jawaban_skrining`
--
ALTER TABLE `detail_jawaban_skrining`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT for table `gejala_cf`
--
ALTER TABLE `gejala_cf`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `himpunan_fuzzy`
--
ALTER TABLE `himpunan_fuzzy`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `kuesioner_sugeno`
--
ALTER TABLE `kuesioner_sugeno`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `riwayat_skrining`
--
ALTER TABLE `riwayat_skrining`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `variabel_fuzzy`
--
ALTER TABLE `variabel_fuzzy`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `aturan_fuzzy`
--
ALTER TABLE `aturan_fuzzy`
  ADD CONSTRAINT `fk_aturan_kerja` FOREIGN KEY (`kerja_himpunan_id`) REFERENCES `himpunan_fuzzy` (`id`),
  ADD CONSTRAINT `fk_aturan_phq` FOREIGN KEY (`phq_himpunan_id`) REFERENCES `himpunan_fuzzy` (`id`),
  ADD CONSTRAINT `fk_aturan_pss10` FOREIGN KEY (`pss10_himpunan_id`) REFERENCES `himpunan_fuzzy` (`id`),
  ADD CONSTRAINT `fk_aturan_tidur` FOREIGN KEY (`tidur_himpunan_id`) REFERENCES `himpunan_fuzzy` (`id`);

--
-- Constraints for table `detail_jawaban_skrining`
--
ALTER TABLE `detail_jawaban_skrining`
  ADD CONSTRAINT `fk_detail_gejala_cf` FOREIGN KEY (`gejala_cf_id`) REFERENCES `gejala_cf` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_detail_kuesioner` FOREIGN KEY (`kuesioner_id`) REFERENCES `kuesioner_sugeno` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_detail_skrining` FOREIGN KEY (`skrining_id`) REFERENCES `riwayat_skrining` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `himpunan_fuzzy`
--
ALTER TABLE `himpunan_fuzzy`
  ADD CONSTRAINT `fk_himpunan_variabel` FOREIGN KEY (`variabel_id`) REFERENCES `variabel_fuzzy` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `kuesioner_sugeno`
--
ALTER TABLE `kuesioner_sugeno`
  ADD CONSTRAINT `fk_kuesioner_variabel` FOREIGN KEY (`variabel_id`) REFERENCES `variabel_fuzzy` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `riwayat_skrining`
--
ALTER TABLE `riwayat_skrining`
  ADD CONSTRAINT `fk_skrining_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
