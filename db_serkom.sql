-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Apr 25, 2026 at 07:33 AM
-- Server version: 8.0.30
-- PHP Version: 8.3.22

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_serkom`
--

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` bigint NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` bigint NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` smallint UNSIGNED NOT NULL,
  `reserved_at` int UNSIGNED DEFAULT NULL,
  `available_at` int UNSIGNED NOT NULL,
  `created_at` int UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` mediumtext COLLATE utf8mb4_unicode_ci,
  `cancelled_at` int DEFAULT NULL,
  `created_at` int NOT NULL,
  `finished_at` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int UNSIGNED NOT NULL,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2026_04_25_030523_create_products_table', 1);

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` bigint UNSIGNED NOT NULL,
  `nama_produk` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `deskripsi` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `harga` decimal(15,2) NOT NULL,
  `stok_barang` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `nama_produk`, `deskripsi`, `harga`, `stok_barang`, `created_at`, `updated_at`) VALUES
(1, 'Poco X8 Pro', 'Chipset: MediaTek Dimensity 8500-Ultra (4 nm).\r\nLayar: 6.59\" AMOLED, 1.5K, refresh rate 120Hz, dan tingkat kecerahan tinggi.\r\nMemori: RAM 12 GB + Storage 512 GB (varian tinggi).\r\nKamera: Sistem kamera belakang mumpuni dan kamera depan 20 MP.\r\nBaterai & Pengisian Daya: 6500 mAh, 100W HyperCharge.\r\nSistem Operasi: Xiaomi HyperOS 3 (berbasis Android 16).\r\nFitur Lain: Metal Frame, Dynamic RGB Light, sertifikasi IP66/IP69K.', '5999999.00', 2, '2026-04-25 03:40:45', '2026-04-25 03:42:23'),
(2, 'Infinix Hot 10 Pro', 'Layar: IPS LCD 6.78 inci HD+ (atau FHD+ pada beberapa varian).\r\nPerforma: MediaTek Helio G70 atau G80, didukung GPU Mali-G52.\r\nMemori: Pilihan RAM 4GB/6GB/8GB dengan Penyimpanan 128GB.\r\nBaterai: 5200 mAh atau 5000 mAh dengan teknologi Power Marathon.\r\nKamera: Sistem kamera belakang ganda/triple (64MP atau 48MP) dan kamera selfie 16MP.', '3500000.00', 5, '2026-04-25 03:41:44', '2026-04-25 03:41:44'),
(4, 'Redmi Note 10', 'Layar: 6.43 inci Super AMOLED, kecerahan 1100 nits, Gorilla Glass 3.\r\nChipset: Qualcomm Snapdragon 678 (11nm).\r\nMemori: RAM 4GB/6GB, Penyimpanan 64GB/128GB (UFS 2.2).\r\nKamera Belakang: 48MP (Utama) + 8MP (Ultra-wide) + 2MP (Makro) + 2MP (Depth).\r\nKamera Depan: 13MP.\r\nBaterai: 5000 mAh, pengisian daya cepat 33W.\r\nFitur Lain: IP53 (tahan percikan), Dual Speaker, IR Blaster, Jack Audio 3.5mm.', '2500000.00', 5, '2026-04-25 03:58:01', '2026-04-25 03:58:01'),
(5, 'Redmi Note 11', 'Layar: Layar 6,43 inci FHD+ AMOLED, 90Hz, 1000 nit (kecerahan maksimal).\r\nPerforma: Snapdragon 680 (6nm), RAM 4GB/6GB, dan penyimpanan 128GB (UFS 2.2).\r\nKamera: Kamera utama 50 MP, ultra-lebar 8 MP, makro 2 MP, depth 2 MP, dan kamera depan 13 MP.\r\nBaterai: Kapasitas 5000 mAh dengan 33W Pro Fast Charging (0-50% dalam 30 menit).\r\nFitur Lain: NFC, sensor sidik jari samping (side-fingerprint), dual speakers, IR Blaster, dan IP53 tahan cipratan air.', '2800000.00', 8, '2026-04-25 03:58:51', '2026-04-25 03:58:51'),
(6, 'Redmi Note 12', 'Layar: 6.67\" AMOLED, Full HD+, 120Hz refresh rate, 1200 nits peak brightness.\r\nPerforma: Qualcomm Snapdragon 685 (6nm) dengan RAM hingga 8GB.\r\nKamera: Utama 50MP, Ultrawide 8MP, Makro 2MP; Kamera Depan 13MP.\r\nBaterai & Pengisian Daya: 5000 mAh, 33W Fast Charging.\r\nDesain: Ringan, bodi tipis, IP53 tahan debu dan percikan air.', '3000000.00', 3, '2026-04-25 03:59:30', '2026-04-25 03:59:30'),
(7, 'Redmi Note 13', 'Layar: 6.67\" AMOLED, resolusi FHD+ (2400 x 1080), refresh rate 120Hz, kecerahan hingga 1800 nits.\r\nChipset: Qualcomm Snapdragon 685 (6 nm).\r\nRAM/Penyimpanan: RAM 8GB, opsi penyimpanan internal 128GB atau 256GB (UFS 2.2), mendukung MicroSD.\r\nKamera Belakang: Utama 108MP (f/1.75), Ultra-wide 8MP (f/2.2), Makro 2MP (f/2.4).\r\nKamera Depan: 16MP.\r\nBaterai: 5000 mAh, pengisian daya 33W Fast Charging.\r\nFitur Lain: NFC, IP54 tahan percikan air/debu, Dual SIM, 4G LTE, Sensor sidik jari di layar, Jack audio 3.5mm.', '3200000.00', 6, '2026-04-25 04:01:05', '2026-04-25 04:01:05'),
(8, 'Redmi Note 14', 'Layar: 6,67 inci AMOLED, resolusi FHD+ (\r\n\r\n), refresh rate 120Hz, touch sampling rate 2160Hz, Corning Gorilla Glass 5.\r\nChipset: MediaTek Helio G99-Ultra (6nm).\r\nRAM & Penyimpanan: 8GB RAM (LPDDR4X) + 256GB Penyimpanan (UFS 2.2), mendukung RAM virtual.\r\nKamera Belakang: Utama 108MP + Kamera makro/kedalaman (spesifikasi ultrawide tidak ada di beberapa ulasan).\r\nKamera Depan: 16MP.\r\nBaterai: 5500 mAh.\r\nPengisian Daya: 33W Turbo Charging (USB Type-C).\r\nSistem Operasi: HyperOS 1.0 (Android 14).\r\nFitur Lain: NFC, IR Blaster, IP54 (rating tahan percikan air), dual speaker, sensor sidik jari di dalam layar (under display)', '3400000.00', 5, '2026-04-25 04:01:46', '2026-04-25 04:01:46'),
(9, 'Redmi Note 15', 'Chipset: Qualcomm Snapdragon 6 Gen 3 (4nm).\r\nLayar: 6,77 inci AMOLED, resolusi Full HD+, refresh rate 120Hz, puncak kecerahan 3.200 nits.\r\nRAM & Memori: 6GB/8GB/12GB RAM (LPDDR4X) & 128GB/256GB/512GB Storage (UFS 2.2).\r\nKamera Belakang: Utama 108 MP, Ultra-wide 8 MP, dan sensor 2 MP.\r\nKamera Depan: 20 MP.\r\nBaterai: 5.520 mAh, pengisian daya cepat 45W.\r\nSistem Operasi: Android 15, HyperOS 2.\r\nFitur Lain: NFC, 3D curve, dual speaker stereo, slot microSD hybrid.', '3700000.00', 3, '2026-04-25 04:02:32', '2026-04-25 04:02:32'),
(10, 'Poco X7 Pro', 'Chipset: MediaTek Dimensity 8400 Ultra (4nm).\r\nCPU: Octa-core (1x3.25 GHz Cortex-A725 & 3x3.0 GHz Cortex-A725).\r\nGPU: Mali-G720.\r\nRAM: 12GB LPDDR5X.\r\nStorage: 512GB UFS 4.0.\r\nPendingin: LiquidCool Technology 4.0 (Vapor Chamber 5000mm²).', '3150000.00', 2, '2026-04-25 04:03:42', '2026-04-25 04:03:42'),
(11, 'Poco X6 Pro', 'Chipset: MediaTek Dimensity 8300-Ultra (4nm).\r\nCPU: Octa-core hingga 3.35GHz.\r\nGPU: Mali-G615.\r\nRAM & Storage: 8GB+256GB atau 12GB+512GB (LPDDR5X + UFS 4.0).\r\nSistem Operasi: Xiaomi HyperOS.', '3000000.00', 2, '2026-04-25 04:04:23', '2026-04-25 04:04:23'),
(12, 'Poco X5 Pro', 'Chipset: Qualcomm Snapdragon 778G (6 nm), Octa-core hingga 2.4 GHz.\r\nLayar: 6.67\" FHD+ Flow AMOLED DotDisplay, refresh rate 120Hz, touch sampling rate 240Hz, kecerahan hingga 900 nit, Dolby Vision, Corning Gorilla Glass 5.\r\nMemori: RAM LPDDR4X (6GB/8GB) + RAM Dinamis hingga 13GB, Penyimpanan UFS 2.2 (128GB/256GB).\r\nKamera Belakang: 108 MP (utama, sensor 1/1.52\") + 8 MP (ultra-wide 120°) + 2 MP (makro).\r\nKamera Depan: 16 MP.\r\nBaterai & Pengisian Daya: 5000 mAh, 67W Turbo Charging (charger 67W tersedia dalam box).\r\nFitur: Dual SIM 5G, NFC, speaker ganda (stereo), headphone jack 3.5mm, AI Face Unlock, fingerprint sensor di samping.\r\nSistem Operasi: MIUI 14 untuk POCO (berbasis Android 12).\r\nDimensi: 162.91 mm x 76.03 mm x 7.9 mm, berat 181 gram.', '2900000.00', 3, '2026-04-25 04:05:05', '2026-04-25 04:05:05'),
(13, 'Poco X4 Pro', 'Layar: 6.67\" FHD+ AMOLED, 120Hz Refresh Rate, 360Hz Touch Sampling Rate, Corning Gorilla Glass 5.\r\nChipset: Qualcomm Snapdragon 695 5G (6nm).\r\nRAM & Memori: 6GB/128GB atau 8GB/256GB (UFS 2.2), RAM Virtual 3GB.\r\nKamera Belakang: 108 MP (utama, f/1.9) + 8 MP (ultrawide, f/2.2) + 2 MP (makro, f/2.4).\r\nKamera Depan: 16 MP (f/2.4).\r\nBaterai & Pengisian Daya: 5.000 mAh, 67W Turbo Charging.\r\nSistem Operasi: Android 11 (bawaan) dengan MIUI 13 for POCO.', '2800000.00', 5, '2026-04-25 04:05:59', '2026-04-25 04:05:59'),
(14, 'Poco X3 Pro', 'Chipset: Qualcomm Snapdragon 860, Octa-core (hingga 2.96GHz).\r\nLayar: 6.67\" FHD+ DotDisplay, 120Hz Refresh Rate, 240Hz Touch Sampling Rate, Corning Gorilla Glass 6.\r\nMemori & Penyimpanan: RAM 6GB/8GB (LPDDR4X) + ROM 128GB/256GB (UFS 3.1), mendukung penyimpanan eksternal hingga 1TB.\r\nKamera Belakang: Quad Camera: 48MP Utama (f/1.79) + 8MP Ultra-wide (119°) + 2MP Makro + 2MP Depth.\r\nKamera Depan: 20MP (f/2.2).\r\nBaterai & Pengisian Daya: 5160mAh, 33W Fast Charging, USB-C.\r\nFitur Lainnya: NFC, Dual Speaker, Side-mounted Fingerprint, IR Blaster, IP53 (tahan percikan air), 3.5mm Headphone Jack', '2500000.00', 4, '2026-04-25 04:06:38', '2026-04-25 04:06:38'),
(15, 'Iphone 17 Pro Max', 'Layar: 6,9 inci (diagonal) Super Retina XDR OLED, resolusi \r\n\r\n piksel (~460 ppi), ProMotion 120Hz.\r\nChipset: Apple A19 Pro (3nm) dengan 6-inti CPU dan 6-inti GPU.\r\nRAM: 12 GB LPDDR5X.\r\nPenyimpanan: 256 GB, 512 GB, 1 TB, hingga 2 TB.\r\nKamera Belakang: Sistem 48 MP (Utama, Ultrawide, Telefoto) dengan peningkatan detail dan low-light.\r\nKamera Depan: 18 MP (peningkatan dari 12 MP pada generasi sebelumnya).\r\nBaterai: Kapasitas 5.088 mAh (lebih besar dari iPhone 16 Pro Max).', '20000000.00', 1, '2026-04-25 04:07:28', '2026-04-25 04:07:28'),
(16, 'Iphone 16 Pro Max', 'Layar: 6,9 inci Super Retina XDR OLED, 2868 x 1320 piksel (460 ppi), ProMotion 120Hz, Always-On Display.\r\nChipset: Apple A18 Pro (3nm), CPU 6-core, GPU 6-core, Neural Engine 16-core.\r\nKamera Belakang:\r\nUtama: 48MP, f/1.78.\r\nUltra Wide: 48MP, f/2.2.\r\nTelefoto: 12MP 5x Optical Zoom, f/2.8.\r\nKamera Depan: 12MP TrueDepth, f/1.9.\r\nVideo: Hingga 4K 120 FPS, ProRes, Dolby Vision.\r\nBaterai: 4.685 mAh.', '15000000.00', 3, '2026-04-25 04:08:08', '2026-04-25 04:08:08');

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('41tOFMrP3RaYTmHVDVkXPZSNcr1p2Gm8E61GNVRb', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', 'eyJfdG9rZW4iOiJXQ09WQVNTNjlhNzRRRGNuTUVYWUFPbURRWlZGbHUxQW9KNmZsRXd2IiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDAwXC9wcm9kdWN0c1wvZXhwb3J0LXBkZiIsInJvdXRlIjoicHJvZHVjdHMuZXhwb3J0X3BkZiJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX19', 1777099471);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_expiration_index` (`expiration`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_locks_expiration_index` (`expiration`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indexes for table `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
