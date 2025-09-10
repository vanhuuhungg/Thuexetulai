-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jun 12, 2024 at 02:07 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.1.25

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `datavietcar`
--

-- --------------------------------------------------------

--
-- Table structure for table `danhgia`
--

CREATE TABLE `danhgia` (
  `iddanhgia` int(10) UNSIGNED NOT NULL,
  `iduser` int(10) UNSIGNED DEFAULT NULL,
  `idxe` int(10) UNSIGNED DEFAULT NULL,
  `mota` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT '2024-06-11 02:12:44',
  `updated_at` timestamp NOT NULL DEFAULT '2024-06-11 02:12:44' ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `dongxe`
--

CREATE TABLE `dongxe` (
  `iddongxe` int(10) UNSIGNED NOT NULL,
  `tendongxe` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT '2024-06-11 02:12:44',
  `updated_at` timestamp NOT NULL DEFAULT '2024-06-11 02:12:44' ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `dongxe`
--

INSERT INTO `dongxe` (`iddongxe`, `tendongxe`, `created_at`, `updated_at`) VALUES
(1, 'BBB', '2024-06-11 03:17:22', '2024-06-11 03:17:22');

-- --------------------------------------------------------

--
-- Table structure for table `giaodich`
--

CREATE TABLE `giaodich` (
  `idgiaodich` int(10) UNSIGNED NOT NULL,
  `iduser` int(10) UNSIGNED NOT NULL,
  `idxe` int(10) UNSIGNED NOT NULL,
  `phidv` varchar(255) DEFAULT NULL,
  `tongtien` varchar(255) NOT NULL,
  `tinhtranggiaodich` tinyint(1) DEFAULT 0,
  `ngaynhanxe` date NOT NULL,
  `ngaytraxe` date NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT '2024-06-11 02:12:44' ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `giaodich`
--

INSERT INTO `giaodich` (`idgiaodich`, `iduser`, `idxe`, `phidv`, `tongtien`, `tinhtranggiaodich`, `ngaynhanxe`, `ngaytraxe`, `created_at`, `updated_at`) VALUES
(1, 4, 1, '2000', '3000000', 1, '2024-06-11', '2024-06-14', '2024-06-11 10:20:56', '2024-06-11 03:20:56');

-- --------------------------------------------------------

--
-- Table structure for table `hangxe`
--

CREATE TABLE `hangxe` (
  `idhangxe` int(10) UNSIGNED NOT NULL,
  `tenhangxe` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT '2024-06-11 02:12:44',
  `updated_at` timestamp NOT NULL DEFAULT '2024-06-11 02:12:44' ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `hangxe`
--

INSERT INTO `hangxe` (`idhangxe`, `tenhangxe`, `created_at`, `updated_at`) VALUES
(1, 'Honda', '2024-06-11 03:17:11', '2024-06-11 03:17:11');

-- --------------------------------------------------------

--
-- Table structure for table `hinhxe`
--

CREATE TABLE `hinhxe` (
  `idhinhxe` int(10) UNSIGNED NOT NULL,
  `hinhxe` longtext DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT '2024-06-11 02:12:44',
  `updated_at` timestamp NOT NULL DEFAULT '2024-06-11 02:12:44' ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `hinhxe`
--

INSERT INTO `hinhxe` (`idhinhxe`, `hinhxe`, `created_at`, `updated_at`) VALUES
(1, '[\"https:\\/\\/res.cloudinary.com\\/dr3b2kgb1\\/image\\/upload\\/v1718101114\\/Cars\\/dpch4ynmibkkcuyutkn3.jpg\"]', '2024-06-11 03:18:33', '2024-06-11 03:18:33');

-- --------------------------------------------------------

--
-- Table structure for table `hoadon`
--

CREATE TABLE `hoadon` (
  `idhoadon` int(10) UNSIGNED NOT NULL,
  `idgiaodich` int(10) UNSIGNED NOT NULL,
  `iduser` int(10) UNSIGNED NOT NULL,
  `idxe` int(10) UNSIGNED NOT NULL,
  `ngaythanhtoan` date DEFAULT NULL,
  `phidv` varchar(255) DEFAULT NULL,
  `tongtien` varchar(255) NOT NULL,
  `tinhtranghoadon` tinyint(1) DEFAULT 0,
  `ngaynhanxe` date NOT NULL,
  `ngaytraxe` date NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT '2024-06-11 02:12:44' ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `hoadon`
--

INSERT INTO `hoadon` (`idhoadon`, `idgiaodich`, `iduser`, `idxe`, `ngaythanhtoan`, `phidv`, `tongtien`, `tinhtranghoadon`, `ngaynhanxe`, `ngaytraxe`, `created_at`, `updated_at`) VALUES
(1, 1, 4, 1, '2024-06-11', '2000', '3000000', 1, '2024-06-11', '2024-06-14', '2024-06-11 10:21:22', '2024-06-11 03:21:22');

-- --------------------------------------------------------

--
-- Table structure for table `media`
--

CREATE TABLE `media` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `medially_type` varchar(255) NOT NULL,
  `medially_id` bigint(20) UNSIGNED NOT NULL,
  `file_url` text NOT NULL,
  `file_name` varchar(255) NOT NULL,
  `file_type` varchar(255) DEFAULT NULL,
  `size` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '2019_12_14_000001_create_personal_access_tokens_table', 1),
(2, '2020_06_14_000001_create_media_table', 1),
(3, '2024_02_07_070750_create_role_table', 1),
(4, '2024_02_07_070811_create_users_table', 1),
(5, '2024_02_07_071612_create_hangxe_table', 1),
(6, '2024_02_07_071619_create_dongxe_table', 1),
(7, '2024_02_07_071644_create_hinhxe_table', 1),
(8, '2024_02_07_071659_create_xe_table', 1),
(9, '2024_02_07_071816_create_danhgia_table', 1),
(10, '2024_02_07_071820_create_giaodich_table', 1),
(11, '2024_02_07_071829_create_hoadon_table', 1);

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `role`
--

CREATE TABLE `role` (
  `idrole` int(10) UNSIGNED NOT NULL,
  `namerole` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT '2024-06-11 02:12:44',
  `updated_at` timestamp NOT NULL DEFAULT '2024-06-11 02:12:44' ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `role`
--

INSERT INTO `role` (`idrole`, `namerole`, `created_at`, `updated_at`) VALUES
(1, 'admin', '2024-06-11 02:12:44', '2024-06-11 02:12:44'),
(2, 'user', '2024-06-11 02:12:44', '2024-06-11 02:12:44');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `iduser` int(10) UNSIGNED NOT NULL,
  `hoten` varchar(255) NOT NULL,
  `email` varchar(100) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(100) NOT NULL,
  `sdt` varchar(10) NOT NULL,
  `diachi` longtext DEFAULT NULL,
  `cccd` varchar(12) NOT NULL,
  `ngaysinh` date NOT NULL,
  `google_id` varchar(255) DEFAULT NULL,
  `idrole` int(10) UNSIGNED NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT '2024-06-11 02:12:44',
  `updated_at` timestamp NOT NULL DEFAULT '2024-06-11 02:12:44' ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`iduser`, `hoten`, `email`, `email_verified_at`, `password`, `sdt`, `diachi`, `cccd`, `ngaysinh`, `google_id`, `idrole`, `created_at`, `updated_at`) VALUES
(1, 'nguyentuanthanh', 'admin@gmail.com', NULL, '$2y$12$Ec8.1OTUC5aYk.urqKSyIu/isCtBfzJek.q1auHqr2OJS8OaUE1B6', '0852217488', 'ha noi', '085221456612', '2001-12-06', NULL, 1, '2024-06-11 02:14:54', '2024-06-11 09:27:40'),
(4, 'kh1', 'kh@gmail.com', NULL, '$2y$12$o.WsucdeFFgEKUQ8HcJFcOMwMChChGAF.oXHY4R3VnialTM.pw1M2', '0852214566', 'hannn', '012345687952', '2000-12-06', NULL, 2, '2024-06-11 03:19:21', '2024-06-11 03:19:21');

-- --------------------------------------------------------

--
-- Table structure for table `xe`
--

CREATE TABLE `xe` (
  `idxe` int(10) UNSIGNED NOT NULL,
  `tenxe` varchar(255) NOT NULL,
  `mieuta` text DEFAULT NULL,
  `gia` varchar(255) NOT NULL,
  `bienso` varchar(20) DEFAULT NULL,
  `truyendong` varchar(50) DEFAULT NULL,
  `nhienlieu` varchar(50) DEFAULT NULL,
  `nhienlieutieuhao_km` decimal(5,2) DEFAULT NULL,
  `tinhtrang` tinyint(1) DEFAULT 0,
  `iddongxe` int(10) UNSIGNED NOT NULL,
  `idhangxe` int(10) UNSIGNED NOT NULL,
  `idhinhxe` int(10) UNSIGNED NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT '2024-06-11 02:12:44',
  `updated_at` timestamp NOT NULL DEFAULT '2024-06-11 02:12:44' ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `xe`
--

INSERT INTO `xe` (`idxe`, `tenxe`, `mieuta`, `gia`, `bienso`, `truyendong`, `nhienlieu`, `nhienlieutieuhao_km`, `tinhtrang`, `iddongxe`, `idhangxe`, `idhinhxe`, `created_at`, `updated_at`) VALUES
(1, 'Xe 1', 'rgrw', '1000000', '20H12345', NULL, NULL, 10.00, 0, 1, 1, 1, '2024-06-11 03:18:33', '2024-06-11 03:18:33');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `danhgia`
--
ALTER TABLE `danhgia`
  ADD PRIMARY KEY (`iddanhgia`),
  ADD KEY `danhgia_iduser_foreign` (`iduser`),
  ADD KEY `danhgia_idxe_foreign` (`idxe`);

--
-- Indexes for table `dongxe`
--
ALTER TABLE `dongxe`
  ADD PRIMARY KEY (`iddongxe`);

--
-- Indexes for table `giaodich`
--
ALTER TABLE `giaodich`
  ADD PRIMARY KEY (`idgiaodich`),
  ADD KEY `giaodich_iduser_foreign` (`iduser`),
  ADD KEY `giaodich_idxe_foreign` (`idxe`);

--
-- Indexes for table `hangxe`
--
ALTER TABLE `hangxe`
  ADD PRIMARY KEY (`idhangxe`);

--
-- Indexes for table `hinhxe`
--
ALTER TABLE `hinhxe`
  ADD PRIMARY KEY (`idhinhxe`);

--
-- Indexes for table `hoadon`
--
ALTER TABLE `hoadon`
  ADD PRIMARY KEY (`idhoadon`),
  ADD KEY `hoadon_idgiaodich_foreign` (`idgiaodich`),
  ADD KEY `hoadon_iduser_foreign` (`iduser`),
  ADD KEY `hoadon_idxe_foreign` (`idxe`);

--
-- Indexes for table `media`
--
ALTER TABLE `media`
  ADD PRIMARY KEY (`id`),
  ADD KEY `media_medially_type_medially_id_index` (`medially_type`,`medially_id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`);

--
-- Indexes for table `role`
--
ALTER TABLE `role`
  ADD PRIMARY KEY (`idrole`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`iduser`),
  ADD UNIQUE KEY `users_email_unique` (`email`),
  ADD KEY `users_idrole_foreign` (`idrole`);

--
-- Indexes for table `xe`
--
ALTER TABLE `xe`
  ADD PRIMARY KEY (`idxe`),
  ADD KEY `xe_iddongxe_foreign` (`iddongxe`),
  ADD KEY `xe_idhangxe_foreign` (`idhangxe`),
  ADD KEY `xe_idhinhxe_foreign` (`idhinhxe`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `danhgia`
--
ALTER TABLE `danhgia`
  MODIFY `iddanhgia` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `dongxe`
--
ALTER TABLE `dongxe`
  MODIFY `iddongxe` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `giaodich`
--
ALTER TABLE `giaodich`
  MODIFY `idgiaodich` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `hangxe`
--
ALTER TABLE `hangxe`
  MODIFY `idhangxe` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `hinhxe`
--
ALTER TABLE `hinhxe`
  MODIFY `idhinhxe` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `hoadon`
--
ALTER TABLE `hoadon`
  MODIFY `idhoadon` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `media`
--
ALTER TABLE `media`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `role`
--
ALTER TABLE `role`
  MODIFY `idrole` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `iduser` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `xe`
--
ALTER TABLE `xe`
  MODIFY `idxe` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `danhgia`
--
ALTER TABLE `danhgia`
  ADD CONSTRAINT `danhgia_iduser_foreign` FOREIGN KEY (`iduser`) REFERENCES `users` (`iduser`),
  ADD CONSTRAINT `danhgia_idxe_foreign` FOREIGN KEY (`idxe`) REFERENCES `xe` (`idxe`);

--
-- Constraints for table `giaodich`
--
ALTER TABLE `giaodich`
  ADD CONSTRAINT `giaodich_iduser_foreign` FOREIGN KEY (`iduser`) REFERENCES `users` (`iduser`),
  ADD CONSTRAINT `giaodich_idxe_foreign` FOREIGN KEY (`idxe`) REFERENCES `xe` (`idxe`);

--
-- Constraints for table `hoadon`
--
ALTER TABLE `hoadon`
  ADD CONSTRAINT `hoadon_idgiaodich_foreign` FOREIGN KEY (`idgiaodich`) REFERENCES `giaodich` (`idgiaodich`),
  ADD CONSTRAINT `hoadon_iduser_foreign` FOREIGN KEY (`iduser`) REFERENCES `users` (`iduser`),
  ADD CONSTRAINT `hoadon_idxe_foreign` FOREIGN KEY (`idxe`) REFERENCES `xe` (`idxe`);

--
-- Constraints for table `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `users_idrole_foreign` FOREIGN KEY (`idrole`) REFERENCES `role` (`idrole`);

--
-- Constraints for table `xe`
--
ALTER TABLE `xe`
  ADD CONSTRAINT `xe_iddongxe_foreign` FOREIGN KEY (`iddongxe`) REFERENCES `dongxe` (`iddongxe`),
  ADD CONSTRAINT `xe_idhangxe_foreign` FOREIGN KEY (`idhangxe`) REFERENCES `hangxe` (`idhangxe`),
  ADD CONSTRAINT `xe_idhinhxe_foreign` FOREIGN KEY (`idhinhxe`) REFERENCES `hinhxe` (`idhinhxe`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
