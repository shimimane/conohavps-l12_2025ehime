-- phpMyAdmin SQL Dump
-- version 5.2.1deb3
-- https://www.phpmyadmin.net/
--
-- ホスト: localhost:3306
-- 生成日時: 2025 年 7 月 29 日 09:44
-- サーバのバージョン： 10.11.13-MariaDB-0ubuntu0.24.04.1
-- PHP のバージョン: 8.4.10

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- データベース: `l12_cyclor`
--

-- --------------------------------------------------------

--
-- テーブルの構造 `blogs`
--

CREATE TABLE `blogs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `title` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `image` varchar(255) DEFAULT NULL,
  `url` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- テーブルの構造 `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- テーブルの構造 `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- テーブルの構造 `companies`
--

CREATE TABLE `companies` (
  `company_id` bigint(20) UNSIGNED NOT NULL COMMENT '会社ID',
  `company_name` varchar(255) NOT NULL COMMENT '会社名',
  `address` varchar(255) DEFAULT NULL COMMENT '所在地',
  `phone_number` varchar(20) DEFAULT NULL COMMENT '電話番号',
  `fax_number` varchar(20) DEFAULT NULL COMMENT 'FAX番号',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- テーブルのデータのダンプ `companies`
--

INSERT INTO `companies` (`company_id`, `company_name`, `address`, `phone_number`, `fax_number`, `created_at`, `updated_at`) VALUES
(1, '自宅', '石風呂町', '089-000-0000', '089-000-0000', '2025-07-29 01:22:47', '2025-07-29 01:22:47'),
(2, 'Free-Hit Online', '松山市', '080-0000-0000', '080-0000-0000', '2025-07-29 01:23:20', '2025-07-29 01:23:20');

-- --------------------------------------------------------

--
-- テーブルの構造 `construction_types`
--

CREATE TABLE `construction_types` (
  `construction_type_id` bigint(20) UNSIGNED NOT NULL COMMENT '工事種別ID',
  `construction_type_name` varchar(255) NOT NULL COMMENT '工事種別名',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- テーブルの構造 `contractors`
--

CREATE TABLE `contractors` (
  `contractor_id` bigint(20) UNSIGNED NOT NULL,
  `contractor_name` varchar(255) NOT NULL COMMENT '工事業者名',
  `address` varchar(255) DEFAULT NULL COMMENT '所在地',
  `phone_number` varchar(20) DEFAULT NULL COMMENT '電話番号',
  `fax_number` varchar(20) DEFAULT NULL COMMENT 'FAX番号',
  `contact_person` varchar(255) DEFAULT NULL COMMENT '担当者名',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- テーブルの構造 `departments`
--

CREATE TABLE `departments` (
  `department_id` bigint(20) UNSIGNED NOT NULL COMMENT '部署ID',
  `company_id` bigint(20) UNSIGNED NOT NULL COMMENT '会社ID',
  `department_name` varchar(255) NOT NULL COMMENT '部署名',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- テーブルのデータのダンプ `departments`
--

INSERT INTO `departments` (`department_id`, `company_id`, `department_name`, `created_at`, `updated_at`) VALUES
(1, 1, 'Webシステム開発', '2025-07-29 01:24:23', '2025-07-29 01:24:23'),
(2, 2, 'Webシステム開発', '2025-07-29 01:24:27', '2025-07-29 01:24:27'),
(3, 2, 'オフィスシステム開発', '2025-07-29 01:24:35', '2025-07-29 01:24:35');

-- --------------------------------------------------------

--
-- テーブルの構造 `employees`
--

CREATE TABLE `employees` (
  `employee_id` bigint(20) UNSIGNED NOT NULL COMMENT '社員ID',
  `company_id` bigint(20) UNSIGNED NOT NULL COMMENT '会社ID',
  `department_id` bigint(20) UNSIGNED DEFAULT NULL COMMENT '部署ID',
  `position_id` bigint(20) UNSIGNED DEFAULT NULL COMMENT '役職ID',
  `employee_code` varchar(50) NOT NULL COMMENT '社員コード',
  `employee_name` varchar(255) NOT NULL COMMENT '社員名',
  `email` varchar(255) DEFAULT NULL COMMENT 'メールアドレス',
  `phone_number` varchar(20) DEFAULT NULL COMMENT '電話番号',
  `hire_date` date DEFAULT NULL COMMENT '入社日',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- テーブルの構造 `events`
--

CREATE TABLE `events` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `start` datetime NOT NULL,
  `end` datetime DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- テーブルの構造 `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- テーブルの構造 `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- テーブルの構造 `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- テーブルの構造 `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- テーブルのデータのダンプ `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2025_02_24_000000_create_ramens_table', 1),
(5, '2025_02_24_131814_create_onsens_table', 1),
(6, '2025_03_03_140542_create_events_table', 1),
(7, '2025_03_03_193551_create_blogs_table', 1),
(8, '2025_03_05_124713_create_roadstations_table', 1),
(9, '2025_04_12_102912_create_companies_table', 1),
(10, '2025_04_12_103449_create_departments_table', 1),
(11, '2025_04_12_104005_create_positions_table', 1),
(12, '2025_04_12_104006_create_employees_table', 1),
(13, '2025_04_13_072633_create_construction_types_table', 1),
(14, '2025_04_13_074422_create_contractors_table', 1),
(15, '2025_07_01_111417_create_photos_table', 1),
(16, '2025_07_02_073407_add_gps_columns_to_photos_table', 1),
(17, '2025_07_05_231513_add_urladdress_to_onsens_table', 1);

-- --------------------------------------------------------

--
-- テーブルの構造 `onsens`
--

CREATE TABLE `onsens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `type` varchar(255) DEFAULT NULL,
  `fee` int(11) DEFAULT NULL,
  `facility` varchar(255) DEFAULT NULL,
  `spring_quality` varchar(255) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `urladdress` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- テーブルの構造 `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- テーブルの構造 `photos`
--

CREATE TABLE `photos` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  `filename` varchar(255) NOT NULL,
  `original_name` varchar(255) NOT NULL,
  `file_path` varchar(255) NOT NULL,
  `file_url` varchar(255) NOT NULL,
  `mime_type` varchar(255) NOT NULL,
  `file_size` int(11) NOT NULL,
  `width` int(11) DEFAULT NULL,
  `height` int(11) DEFAULT NULL,
  `latitude` decimal(10,8) DEFAULT NULL,
  `longitude` decimal(11,8) DEFAULT NULL,
  `gps_altitude` varchar(255) DEFAULT NULL,
  `gps_timestamp` varchar(255) DEFAULT NULL,
  `location_name` varchar(255) DEFAULT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- テーブルのデータのダンプ `photos`
--

INSERT INTO `photos` (`id`, `title`, `description`, `filename`, `original_name`, `file_path`, `file_url`, `mime_type`, `file_size`, `width`, `height`, `latitude`, `longitude`, `gps_altitude`, `gps_timestamp`, `location_name`, `user_id`, `created_at`, `updated_at`) VALUES
(2, NULL, NULL, '1753752610_68882422455c9.JPG', 'P7230209.JPG', 'photos/1753752610_68882422455c9.JPG', 'http://localhost/storage/photos/1753752610_68882422455c9.JPG', 'image/jpeg', 7789525, 4608, 3456, NULL, NULL, NULL, NULL, NULL, 2, '2025-07-29 01:30:10', '2025-07-29 01:30:10'),
(3, NULL, NULL, '1753752622_6888242ed0a25.JPG', '7P200182.JPG', 'photos/1753752622_6888242ed0a25.JPG', 'http://localhost/storage/photos/1753752622_6888242ed0a25.JPG', 'image/jpeg', 6222004, 4608, 3456, NULL, NULL, NULL, NULL, NULL, 2, '2025-07-29 01:30:22', '2025-07-29 01:30:22'),
(4, NULL, NULL, '1753752637_6888243d504d8.JPG', '7P201337.JPG', 'photos/1753752637_6888243d504d8.JPG', 'http://localhost/storage/photos/1753752637_6888243d504d8.JPG', 'image/jpeg', 8076877, 4608, 3456, NULL, NULL, NULL, NULL, NULL, 2, '2025-07-29 01:30:37', '2025-07-29 01:30:37'),
(5, NULL, NULL, '1753752653_6888244d87e53.JPG', '20200505_09141206.JPG', 'photos/1753752653_6888244d87e53.JPG', 'http://localhost/storage/photos/1753752653_6888244d87e53.JPG', 'image/jpeg', 3094234, 4608, 3456, NULL, NULL, NULL, NULL, NULL, 2, '2025-07-29 01:30:53', '2025-07-29 01:30:53'),
(6, NULL, NULL, '1753752659_6888245356f75.JPG', '20200505_09271815.JPG', 'photos/1753752659_6888245356f75.JPG', 'http://localhost/storage/photos/1753752659_6888245356f75.JPG', 'image/jpeg', 3521682, 4608, 3456, NULL, NULL, NULL, NULL, NULL, 2, '2025-07-29 01:30:59', '2025-07-29 01:30:59'),
(7, NULL, NULL, '1753752677_68882465147d0.JPG', '20210327_103223198.JPG', 'photos/1753752677_68882465147d0.JPG', 'http://localhost/storage/photos/1753752677_68882465147d0.JPG', 'image/jpeg', 7387870, 4608, 3456, NULL, NULL, NULL, NULL, NULL, 2, '2025-07-29 01:31:17', '2025-07-29 01:31:17'),
(8, NULL, NULL, '1753752687_6888246f3e0bc.JPG', '20210327_104608214.JPG', 'photos/1753752687_6888246f3e0bc.JPG', 'http://localhost/storage/photos/1753752687_6888246f3e0bc.JPG', 'image/jpeg', 7891483, 4608, 3456, NULL, NULL, NULL, NULL, NULL, 2, '2025-07-29 01:31:27', '2025-07-29 01:31:27'),
(9, NULL, NULL, '1753752699_6888247b23e8b.JPG', '20210327_122337228.JPG', 'photos/1753752699_6888247b23e8b.JPG', 'http://localhost/storage/photos/1753752699_6888247b23e8b.JPG', 'image/jpeg', 8153834, 4608, 3456, NULL, NULL, NULL, NULL, NULL, 2, '2025-07-29 01:31:39', '2025-07-29 01:31:39'),
(10, NULL, NULL, '1753752709_6888248568706.JPG', '20210327_122344229.JPG', 'photos/1753752709_6888248568706.JPG', 'http://localhost/storage/photos/1753752709_6888248568706.JPG', 'image/jpeg', 8088574, 4608, 3456, NULL, NULL, NULL, NULL, NULL, 2, '2025-07-29 01:31:49', '2025-07-29 01:31:49'),
(11, 'みかんの花', NULL, '1753752732_6888249c4c8c6.JPG', '20210503_094324281.JPG', 'photos/1753752732_6888249c4c8c6.JPG', 'http://localhost/storage/photos/1753752732_6888249c4c8c6.JPG', 'image/jpeg', 6068730, 4608, 3456, NULL, NULL, NULL, NULL, NULL, 2, '2025-07-29 01:32:12', '2025-07-29 01:32:12'),
(12, NULL, NULL, '1753752749_688824ad98088.JPG', '20210503_141951306.JPG', 'photos/1753752749_688824ad98088.JPG', 'http://localhost/storage/photos/1753752749_688824ad98088.JPG', 'image/jpeg', 7993238, 4608, 3456, NULL, NULL, NULL, NULL, NULL, 2, '2025-07-29 01:32:29', '2025-07-29 01:32:29'),
(13, NULL, NULL, '1753752770_688824c26013a.JPG', '20210508_151916459.JPG', 'photos/1753752770_688824c26013a.JPG', 'http://localhost/storage/photos/1753752770_688824c26013a.JPG', 'image/jpeg', 7383232, 4608, 3456, NULL, NULL, NULL, NULL, NULL, 2, '2025-07-29 01:32:50', '2025-07-29 01:32:50'),
(14, NULL, NULL, '1753752784_688824d0f00c1.JPG', '20210508_152943476.JPG', 'photos/1753752784_688824d0f00c1.JPG', 'http://localhost/storage/photos/1753752784_688824d0f00c1.JPG', 'image/jpeg', 7576833, 4608, 3456, NULL, NULL, NULL, NULL, NULL, 2, '2025-07-29 01:33:05', '2025-07-29 01:33:05'),
(15, NULL, NULL, '1753752795_688824dba4910.JPG', '20210528_04484002.JPG', 'photos/1753752795_688824dba4910.JPG', 'http://localhost/storage/photos/1753752795_688824dba4910.JPG', 'image/jpeg', 5485264, 4608, 3456, NULL, NULL, NULL, NULL, NULL, 2, '2025-07-29 01:33:15', '2025-07-29 01:33:15'),
(16, NULL, NULL, '1753752807_688824e7a39d3.JPG', '20210711_12150017.JPG', 'photos/1753752807_688824e7a39d3.JPG', 'http://localhost/storage/photos/1753752807_688824e7a39d3.JPG', 'image/jpeg', 7777274, 4608, 3456, NULL, NULL, NULL, NULL, NULL, 2, '2025-07-29 01:33:27', '2025-07-29 01:33:27'),
(17, NULL, NULL, '1753752816_688824f040ab7.JPG', '20210711_15240964.JPG', 'photos/1753752816_688824f040ab7.JPG', 'http://localhost/storage/photos/1753752816_688824f040ab7.JPG', 'image/jpeg', 7534601, 4608, 3456, NULL, NULL, NULL, NULL, NULL, 2, '2025-07-29 01:33:36', '2025-07-29 01:33:36'),
(18, NULL, NULL, '1753752831_688824ffa6a4f.JPG', '20210925_09101003.JPG', 'photos/1753752831_688824ffa6a4f.JPG', 'http://localhost/storage/photos/1753752831_688824ffa6a4f.JPG', 'image/jpeg', 8214201, 4608, 3456, NULL, NULL, NULL, NULL, NULL, 2, '2025-07-29 01:33:51', '2025-07-29 01:33:51'),
(19, NULL, NULL, '1753752840_688825089c92e.JPG', '20210828_10473859.JPG', 'photos/1753752840_688825089c92e.JPG', 'http://localhost/storage/photos/1753752840_688825089c92e.JPG', 'image/jpeg', 7753298, 4608, 3456, NULL, NULL, NULL, NULL, NULL, 2, '2025-07-29 01:34:00', '2025-07-29 01:34:00'),
(20, NULL, NULL, '1753752865_68882521af5a8.JPG', '20210925_09232820.JPG', 'photos/1753752865_68882521af5a8.JPG', 'http://localhost/storage/photos/1753752865_68882521af5a8.JPG', 'image/jpeg', 7744370, 4608, 3456, NULL, NULL, NULL, NULL, NULL, 2, '2025-07-29 01:34:25', '2025-07-29 01:34:25'),
(21, NULL, NULL, '1753752874_6888252ada1d6.JPG', '20210925_09544265.JPG', 'photos/1753752874_6888252ada1d6.JPG', 'http://localhost/storage/photos/1753752874_6888252ada1d6.JPG', 'image/jpeg', 7719106, 4608, 3456, NULL, NULL, NULL, NULL, NULL, 2, '2025-07-29 01:34:34', '2025-07-29 01:34:34'),
(22, NULL, NULL, '1753752883_68882533dac08.JPG', '20211002_09441806.JPG', 'photos/1753752883_68882533dac08.JPG', 'http://localhost/storage/photos/1753752883_68882533dac08.JPG', 'image/jpeg', 7337127, 4608, 3456, NULL, NULL, NULL, NULL, NULL, 2, '2025-07-29 01:34:43', '2025-07-29 01:34:43'),
(23, NULL, NULL, '1753752897_688825418de26.JPG', '20220401_12444518.JPG', 'photos/1753752897_688825418de26.JPG', 'http://localhost/storage/photos/1753752897_688825418de26.JPG', 'image/jpeg', 7999144, 4608, 3456, NULL, NULL, NULL, NULL, NULL, 2, '2025-07-29 01:34:57', '2025-07-29 01:34:57'),
(24, NULL, NULL, '1753752909_6888254dc88b0.JPG', 'EM050188.JPG', 'photos/1753752909_6888254dc88b0.JPG', 'http://localhost/storage/photos/1753752909_6888254dc88b0.JPG', 'image/jpeg', 7440103, 4608, 3456, NULL, NULL, NULL, NULL, NULL, 2, '2025-07-29 01:35:09', '2025-07-29 01:35:09'),
(25, NULL, NULL, '1753752930_6888256241f8e.JPG', 'EM050215.JPG', 'photos/1753752930_6888256241f8e.JPG', 'http://localhost/storage/photos/1753752930_6888256241f8e.JPG', 'image/jpeg', 6760915, 4608, 3456, NULL, NULL, NULL, NULL, NULL, 2, '2025-07-29 01:35:30', '2025-07-29 01:35:30'),
(26, NULL, NULL, '1753752951_68882577c5a0e.jpg', 'IMG_20210928_074921_228.jpg', 'photos/1753752951_68882577c5a0e.jpg', 'http://localhost/storage/photos/1753752951_68882577c5a0e.jpg', 'image/jpeg', 114463, 780, 780, NULL, NULL, NULL, NULL, NULL, 2, '2025-07-29 01:35:51', '2025-07-29 01:35:51'),
(27, NULL, NULL, '1753752963_688825837c870.JPG', 'OI000071.JPG', 'photos/1753752963_688825837c870.JPG', 'http://localhost/storage/photos/1753752963_688825837c870.JPG', 'image/jpeg', 1044752, 1920, 1440, NULL, NULL, NULL, NULL, NULL, 2, '2025-07-29 01:36:03', '2025-07-29 01:36:03'),
(28, NULL, NULL, '1753752971_6888258bc14c9.JPG', 'OI000075.JPG', 'photos/1753752971_6888258bc14c9.JPG', 'http://localhost/storage/photos/1753752971_6888258bc14c9.JPG', 'image/jpeg', 1401570, 1920, 1440, NULL, NULL, NULL, NULL, NULL, 2, '2025-07-29 01:36:11', '2025-07-29 01:36:11'),
(29, NULL, NULL, '1753752986_6888259a5ac7d.jpg', 'IMG20201117115745.jpg', 'photos/1753752986_6888259a5ac7d.jpg', 'http://localhost/storage/photos/1753752986_6888259a5ac7d.jpg', 'image/jpeg', 4536477, 3120, 4160, 33.58186758, 132.52107569, '0m', '02:57:44 UTC', NULL, 2, '2025-07-29 01:36:26', '2025-07-29 01:36:26'),
(30, NULL, NULL, '1753752995_688825a376f22.jpg', 'IMG20210627185053.jpg', 'photos/1753752995_688825a376f22.jpg', 'http://localhost/storage/photos/1753752995_688825a376f22.jpg', 'image/jpeg', 3544210, 4160, 3120, 33.90711928, 132.74950947, '36.6m', '09:50:53 UTC', NULL, 2, '2025-07-29 01:36:35', '2025-07-29 01:36:35'),
(31, NULL, NULL, '1753753014_688825b69756f.JPG', 'IMG_7376.JPG', 'photos/1753753014_688825b69756f.JPG', 'http://localhost/storage/photos/1753753014_688825b69756f.JPG', 'image/jpeg', 2071889, 3648, 2736, NULL, NULL, NULL, NULL, NULL, 2, '2025-07-29 01:36:54', '2025-07-29 01:36:54'),
(32, NULL, NULL, '1753753026_688825c2751a1.JPG', 'P1040151.JPG', 'photos/1753753026_688825c2751a1.JPG', 'http://localhost/storage/photos/1753753026_688825c2751a1.JPG', 'image/jpeg', 2992494, 4608, 3456, NULL, NULL, NULL, NULL, NULL, 2, '2025-07-29 01:37:06', '2025-07-29 01:37:06'),
(33, NULL, NULL, '1753753039_688825cfd07b7.jpg', 'IMG_20220810_112928224.jpg', 'photos/1753753039_688825cfd07b7.jpg', 'http://localhost/storage/photos/1753753039_688825cfd07b7.jpg', 'image/jpeg', 7091182, 4000, 3000, 33.71986111, 133.41775278, NULL, NULL, NULL, 2, '2025-07-29 01:37:19', '2025-07-29 01:37:19'),
(34, NULL, NULL, '1753753051_688825db0e507.JPG', 'P1040159.JPG', 'photos/1753753051_688825db0e507.JPG', 'http://localhost/storage/photos/1753753051_688825db0e507.JPG', 'image/jpeg', 3103425, 4608, 3456, NULL, NULL, NULL, NULL, NULL, 2, '2025-07-29 01:37:31', '2025-07-29 01:37:31'),
(35, NULL, NULL, '1753753060_688825e43bc5c.JPG', 'P1040160.JPG', 'photos/1753753060_688825e43bc5c.JPG', 'http://localhost/storage/photos/1753753060_688825e43bc5c.JPG', 'image/jpeg', 3021834, 4608, 3456, NULL, NULL, NULL, NULL, NULL, 2, '2025-07-29 01:37:40', '2025-07-29 01:37:40'),
(36, NULL, NULL, '1753753074_688825f2c237f.JPG', 'P4030032.JPG', 'photos/1753753074_688825f2c237f.JPG', 'http://localhost/storage/photos/1753753074_688825f2c237f.JPG', 'image/jpeg', 6802670, 4608, 3456, NULL, NULL, NULL, NULL, NULL, 2, '2025-07-29 01:37:54', '2025-07-29 01:37:54'),
(37, NULL, NULL, '1753753094_6888260645e16.JPG', 'P7170161.JPG', 'photos/1753753094_6888260645e16.JPG', 'http://localhost/storage/photos/1753753094_6888260645e16.JPG', 'image/jpeg', 7412442, 4608, 3456, NULL, NULL, NULL, NULL, NULL, 2, '2025-07-29 01:38:14', '2025-07-29 01:38:14'),
(38, NULL, NULL, '1753753104_6888261015fa7.JPG', 'P7230163.JPG', 'photos/1753753104_6888261015fa7.JPG', 'http://localhost/storage/photos/1753753104_6888261015fa7.JPG', 'image/jpeg', 7713726, 4608, 3456, NULL, NULL, NULL, NULL, NULL, 2, '2025-07-29 01:38:24', '2025-07-29 01:38:24'),
(39, NULL, NULL, '1753753111_68882617204b1.JPG', 'P7230172.JPG', 'photos/1753753111_68882617204b1.JPG', 'http://localhost/storage/photos/1753753111_68882617204b1.JPG', 'image/jpeg', 7449085, 4608, 3456, NULL, NULL, NULL, NULL, NULL, 2, '2025-07-29 01:38:31', '2025-07-29 01:38:31'),
(40, NULL, NULL, '1753753121_6888262179e46.JPG', 'P7230209.JPG', 'photos/1753753121_6888262179e46.JPG', 'http://localhost/storage/photos/1753753121_6888262179e46.JPG', 'image/jpeg', 7789525, 4608, 3456, NULL, NULL, NULL, NULL, NULL, 2, '2025-07-29 01:38:41', '2025-07-29 01:38:41'),
(41, NULL, NULL, '1753753128_68882628beed1.jpg', 'P1010042001.jpg', 'photos/1753753128_68882628beed1.jpg', 'http://localhost/storage/photos/1753753128_68882628beed1.jpg', 'image/jpeg', 540091, 2264, 1942, NULL, NULL, NULL, NULL, NULL, 2, '2025-07-29 01:38:48', '2025-07-29 01:38:48'),
(42, 'guest@sh', 'guest@sh', '1753755976_68883148d877b.jpg', '7P200185_01.jpg', 'photos/1753755976_68883148d877b.jpg', 'http://localhost/storage/photos/1753755976_68883148d877b.jpg', 'image/jpeg', 2162271, 4608, 3456, NULL, NULL, NULL, NULL, NULL, 3, '2025-07-29 02:26:16', '2025-07-29 02:26:16'),
(43, 'guest@sh', 'guest@sh', '1753755992_6888315897c0e.JPG', '20210327_103223198.JPG', 'photos/1753755992_6888315897c0e.JPG', 'http://localhost/storage/photos/1753755992_6888315897c0e.JPG', 'image/jpeg', 7387870, 4608, 3456, NULL, NULL, NULL, NULL, NULL, 3, '2025-07-29 02:26:32', '2025-07-29 02:26:32');

-- --------------------------------------------------------

--
-- テーブルの構造 `positions`
--

CREATE TABLE `positions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- テーブルのデータのダンプ `positions`
--

INSERT INTO `positions` (`id`, `name`, `created_at`, `updated_at`) VALUES
(1, 'ご隠居', '2025-07-29 01:25:20', '2025-07-29 01:25:20'),
(2, '代表取締役社長', '2025-07-29 01:25:32', '2025-07-29 01:25:32');

-- --------------------------------------------------------

--
-- テーブルの構造 `ramens`
--

CREATE TABLE `ramens` (
  `position` int(11) NOT NULL,
  `url` varchar(255) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- テーブルの構造 `roadstations`
--

CREATE TABLE `roadstations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `prefectures` varchar(70) DEFAULT NULL COMMENT '県名',
  `Stationname` varchar(26) DEFAULT NULL COMMENT '駅 名',
  `Registrationtimes` varchar(4) DEFAULT NULL COMMENT '登録回',
  `Registrationdate` varchar(6) DEFAULT NULL COMMENT '登録年月',
  `Location` varchar(20) DEFAULT NULL COMMENT '所在地',
  `Hpaddress` varchar(216) DEFAULT NULL COMMENT 'ホームページアドレス',
  `memo` text DEFAULT NULL COMMENT 'メモ',
  `address` varchar(100) DEFAULT NULL COMMENT '住所',
  `tel` varchar(20) DEFAULT NULL COMMENT '電話番号',
  `businesshours` varchar(20) DEFAULT NULL COMMENT '営業時間',
  `holiday` varchar(20) DEFAULT NULL COMMENT '定休日',
  `parking` varchar(20) DEFAULT NULL COMMENT '駐車場',
  `access` varchar(100) DEFAULT NULL COMMENT 'アクセス',
  `facilities` varchar(100) DEFAULT NULL COMMENT '施設',
  `service` varchar(100) DEFAULT NULL COMMENT 'サービス',
  `event` varchar(100) DEFAULT NULL COMMENT 'イベント',
  `product` varchar(100) DEFAULT NULL COMMENT '商品',
  `food` varchar(100) DEFAULT NULL COMMENT '食事',
  `souvenir` varchar(100) DEFAULT NULL COMMENT 'お土産',
  `onsen` varchar(100) DEFAULT NULL COMMENT '温泉',
  `campsite` varchar(100) DEFAULT NULL COMMENT 'キャンプ場',
  `experience` varchar(100) DEFAULT NULL COMMENT '体験',
  `other` varchar(100) DEFAULT NULL COMMENT 'その他',
  `image1` varchar(100) DEFAULT NULL COMMENT '画像1',
  `image2` varchar(100) DEFAULT NULL COMMENT '画像2',
  `image3` varchar(100) DEFAULT NULL COMMENT '画像3',
  `image4` varchar(100) DEFAULT NULL COMMENT '画像4',
  `image5` varchar(100) DEFAULT NULL COMMENT '画像5',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- テーブルの構造 `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- テーブルのデータのダンプ `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('NyprQeNY5XwcST6929lQyvXNT2T7vb38welQFZJL', 3, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiR2dJbG9yQ09Oc1lQeFEwN213R2JobTV6UVlOb3lQb1FpUmF6TDJGTyI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjc6Imh0dHA6Ly9sb2NhbGhvc3QvZnJvbnQtcGFnZSI7fXM6NTA6ImxvZ2luX3dlYl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjtpOjM7fQ==', 1753759811);

-- --------------------------------------------------------

--
-- テーブルの構造 `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `role` int(11) NOT NULL DEFAULT 0,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- テーブルのデータのダンプ `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `role`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'shimimane@sh', 'shimimane@sh', NULL, '$2y$12$S0xgXWGqG1sJKtZbdfEEnO4xu3bvmuOKtnStC4CZlLVz3XzoZ0ZdO', 9, NULL, '2025-07-28 08:47:41', '2025-07-28 08:47:41'),
(2, 'yasutaka@sh', 'yasutaka@sh', NULL, '$2y$12$moFaNp/Tpw5NI6jr/klq3.h8JRpju/VfgNCeS767HpGYq/3P9yXDu', 2, NULL, '2025-07-28 08:57:37', '2025-07-28 08:57:37'),
(3, 'guest@sh', 'guest@sh', NULL, '$2y$12$sqIyKTsRDTqjFUMTiAcwF.L58raa/JkBcNnbhLfFU/PHzNb/GUf26', 0, NULL, '2025-07-28 23:47:31', '2025-07-28 23:47:31'),
(4, 'member@sh', 'member@sh', NULL, '$2y$12$GuM0GePMl7fxRNhyqxZ2tu49/SfNJ.STkg9.qYk4r8bg5Kw0qyDAu', 1, NULL, '2025-07-28 23:48:01', '2025-07-28 23:48:01');

--
-- ダンプしたテーブルのインデックス
--

--
-- テーブルのインデックス `blogs`
--
ALTER TABLE `blogs`
  ADD PRIMARY KEY (`id`);

--
-- テーブルのインデックス `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`);

--
-- テーブルのインデックス `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`);

--
-- テーブルのインデックス `companies`
--
ALTER TABLE `companies`
  ADD PRIMARY KEY (`company_id`);

--
-- テーブルのインデックス `construction_types`
--
ALTER TABLE `construction_types`
  ADD PRIMARY KEY (`construction_type_id`),
  ADD UNIQUE KEY `construction_types_construction_type_name_unique` (`construction_type_name`);

--
-- テーブルのインデックス `contractors`
--
ALTER TABLE `contractors`
  ADD PRIMARY KEY (`contractor_id`);

--
-- テーブルのインデックス `departments`
--
ALTER TABLE `departments`
  ADD PRIMARY KEY (`department_id`),
  ADD KEY `departments_company_id_foreign` (`company_id`);

--
-- テーブルのインデックス `employees`
--
ALTER TABLE `employees`
  ADD PRIMARY KEY (`employee_id`),
  ADD UNIQUE KEY `employees_employee_code_unique` (`employee_code`),
  ADD UNIQUE KEY `employees_email_unique` (`email`),
  ADD KEY `employees_company_id_foreign` (`company_id`),
  ADD KEY `employees_department_id_foreign` (`department_id`),
  ADD KEY `employees_position_id_foreign` (`position_id`);

--
-- テーブルのインデックス `events`
--
ALTER TABLE `events`
  ADD PRIMARY KEY (`id`);

--
-- テーブルのインデックス `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- テーブルのインデックス `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- テーブルのインデックス `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- テーブルのインデックス `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- テーブルのインデックス `onsens`
--
ALTER TABLE `onsens`
  ADD PRIMARY KEY (`id`);

--
-- テーブルのインデックス `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- テーブルのインデックス `photos`
--
ALTER TABLE `photos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `photos_user_id_created_at_index` (`user_id`,`created_at`);

--
-- テーブルのインデックス `positions`
--
ALTER TABLE `positions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `positions_name_unique` (`name`);

--
-- テーブルのインデックス `ramens`
--
ALTER TABLE `ramens`
  ADD PRIMARY KEY (`position`);

--
-- テーブルのインデックス `roadstations`
--
ALTER TABLE `roadstations`
  ADD PRIMARY KEY (`id`);

--
-- テーブルのインデックス `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- テーブルのインデックス `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- ダンプしたテーブルの AUTO_INCREMENT
--

--
-- テーブルの AUTO_INCREMENT `blogs`
--
ALTER TABLE `blogs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- テーブルの AUTO_INCREMENT `companies`
--
ALTER TABLE `companies`
  MODIFY `company_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '会社ID', AUTO_INCREMENT=3;

--
-- テーブルの AUTO_INCREMENT `construction_types`
--
ALTER TABLE `construction_types`
  MODIFY `construction_type_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '工事種別ID';

--
-- テーブルの AUTO_INCREMENT `contractors`
--
ALTER TABLE `contractors`
  MODIFY `contractor_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- テーブルの AUTO_INCREMENT `departments`
--
ALTER TABLE `departments`
  MODIFY `department_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '部署ID', AUTO_INCREMENT=4;

--
-- テーブルの AUTO_INCREMENT `employees`
--
ALTER TABLE `employees`
  MODIFY `employee_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '社員ID';

--
-- テーブルの AUTO_INCREMENT `events`
--
ALTER TABLE `events`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- テーブルの AUTO_INCREMENT `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- テーブルの AUTO_INCREMENT `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- テーブルの AUTO_INCREMENT `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- テーブルの AUTO_INCREMENT `onsens`
--
ALTER TABLE `onsens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- テーブルの AUTO_INCREMENT `photos`
--
ALTER TABLE `photos`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=44;

--
-- テーブルの AUTO_INCREMENT `positions`
--
ALTER TABLE `positions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- テーブルの AUTO_INCREMENT `roadstations`
--
ALTER TABLE `roadstations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- テーブルの AUTO_INCREMENT `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- ダンプしたテーブルの制約
--

--
-- テーブルの制約 `departments`
--
ALTER TABLE `departments`
  ADD CONSTRAINT `departments_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`company_id`) ON UPDATE CASCADE;

--
-- テーブルの制約 `employees`
--
ALTER TABLE `employees`
  ADD CONSTRAINT `employees_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`company_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `employees_department_id_foreign` FOREIGN KEY (`department_id`) REFERENCES `departments` (`department_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `employees_position_id_foreign` FOREIGN KEY (`position_id`) REFERENCES `positions` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- テーブルの制約 `photos`
--
ALTER TABLE `photos`
  ADD CONSTRAINT `photos_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
