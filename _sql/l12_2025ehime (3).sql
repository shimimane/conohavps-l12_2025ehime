-- phpMyAdmin SQL Dump
-- version 5.2.1deb3
-- https://www.phpmyadmin.net/
--
-- ホスト: localhost:3306
-- 生成日時: 2025 年 8 月 01 日 21:18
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
-- データベース: `l12_2025ehime`
--

-- --------------------------------------------------------

--
-- テーブルの構造 `blogs`
--

DROP TABLE IF EXISTS `blogs`;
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

DROP TABLE IF EXISTS `cache`;
CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- テーブルのデータのダンプ `cache`
--

INSERT INTO `cache` (`key`, `value`, `expiration`) VALUES
('l12-2025ehime-cache-shimimane@gmail.com|192.168.0.8', 'i:1;', 1754003004),
('l12-2025ehime-cache-shimimane@gmail.com|192.168.0.8:timer', 'i:1754003004;', 1754003004);

-- --------------------------------------------------------

--
-- テーブルの構造 `cache_locks`
--

DROP TABLE IF EXISTS `cache_locks`;
CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- テーブルの構造 `companies`
--

DROP TABLE IF EXISTS `companies`;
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
(1, '自宅', '石風呂町', '0899100288', NULL, '2025-07-31 23:15:18', '2025-07-31 23:15:18'),
(2, 'Free-Hit Online', NULL, NULL, NULL, '2025-07-31 23:15:27', '2025-07-31 23:15:27');

-- --------------------------------------------------------

--
-- テーブルの構造 `construction_types`
--

DROP TABLE IF EXISTS `construction_types`;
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

DROP TABLE IF EXISTS `contractors`;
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

DROP TABLE IF EXISTS `departments`;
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
(1, 1, 'Webシステム開発', '2025-07-31 23:15:35', '2025-07-31 23:15:35'),
(2, 2, 'オフィスシステム開発', '2025-07-31 23:15:43', '2025-07-31 23:15:43');

-- --------------------------------------------------------

--
-- テーブルの構造 `employees`
--

DROP TABLE IF EXISTS `employees`;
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

DROP TABLE IF EXISTS `events`;
CREATE TABLE `events` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL COMMENT 'イベント名',
  `event_datetime` datetime DEFAULT NULL COMMENT '開催日時',
  `organizer` varchar(256) DEFAULT NULL COMMENT '主催者',
  `location` varchar(256) DEFAULT NULL COMMENT '開催場所',
  `event_start` datetime DEFAULT NULL COMMENT '開始日時',
  `event_end` datetime DEFAULT NULL COMMENT '終了日時',
  `detail` text DEFAULT NULL COMMENT '詳細',
  `memo` text DEFAULT NULL COMMENT 'メモ',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- テーブルのデータのダンプ `events`
--

INSERT INTO `events` (`id`, `name`, `event_datetime`, `organizer`, `location`, `event_start`, `event_end`, `detail`, `memo`, `created_at`, `updated_at`) VALUES
(1, '四国88箇所巡り', '2025-08-01 08:22:00', '伊予清水屋スタジオ', '四国', '2025-08-01 08:22:00', '2025-08-31 08:22:00', '四国88箇所巡り　まずは高野山', '四国88箇所巡り', '2025-07-31 23:22:22', '2025-08-01 18:56:55'),
(2, '四国カルスト', '2025-08-02 08:43:00', '伊予清水屋スタジオ', '四国カルスト', '2025-08-01 08:54:00', '2025-08-02 08:55:00', '四国カルスト', '四国カルスト', '2025-07-31 23:55:08', '2025-07-31 23:55:08');

-- --------------------------------------------------------

--
-- テーブルの構造 `failed_jobs`
--

DROP TABLE IF EXISTS `failed_jobs`;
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

DROP TABLE IF EXISTS `jobs`;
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

DROP TABLE IF EXISTS `job_batches`;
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

DROP TABLE IF EXISTS `migrations`;
CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- テーブルのデータのダンプ `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(20, '0001_01_01_000000_create_users_table', 1),
(21, '0001_01_01_000001_create_cache_table', 1),
(22, '0001_01_01_000002_create_jobs_table', 1),
(23, '2025_02_24_000000_create_ramens_table', 1),
(24, '2025_02_24_131814_create_onsens_table', 1),
(25, '2025_03_03_140542_create_events_table', 1),
(26, '2025_03_03_193551_create_blogs_table', 1),
(27, '2025_03_05_124713_create_roadstations_table', 1),
(28, '2025_04_12_102912_create_companies_table', 1),
(29, '2025_04_11_102912_create_companies_table', 2),
(30, '2025_04_12_103449_create_departments_table', 3),
(31, '2025_04_12_104005_create_positions_table', 3),
(32, '2025_04_12_104006_create_employees_table', 3),
(33, '2025_04_13_072633_create_construction_types_table', 3),
(34, '2025_04_13_074422_create_contractors_table', 3),
(35, '2025_07_01_111417_create_photos_table', 3),
(36, '2025_07_02_073407_add_gps_columns_to_photos_table', 3),
(37, '2025_07_05_231513_add_urladdress_to_onsens_table', 3),
(38, '2025_07_31_create_tourist_spots_table', 3),
(39, '2025_07_31_teams_table', 3);

-- --------------------------------------------------------

--
-- テーブルの構造 `onsens`
--

DROP TABLE IF EXISTS `onsens`;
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

--
-- テーブルのデータのダンプ `onsens`
--

INSERT INTO `onsens` (`id`, `name`, `type`, `fee`, `facility`, `spring_quality`, `address`, `urladdress`, `created_at`, `updated_at`) VALUES
(1, '道後温泉本館', '移動', 700, '天然温泉', '単純', '松山市道後湯之町5-6', 'https://dogo.jp/', NULL, NULL),
(2, '伊予の湯治場 喜助の湯', '移動', 800, '天然温泉', '塩化', '松山市宮田町4', 'https://www.kisuke-yu.com/', NULL, NULL),
(3, '道後温泉別館 飛鳥乃湯泉', '移動', 610, '天然温泉', '塩化', '松山市道後湯之町19-22', 'https://dogo.jp/onsen/asuka', NULL, NULL),
(4, '潮の香りの天然温泉 シーパの湯', '移動', 600, '天然温泉', '塩化', '松山市北条1180', 'https://seapa.jp/', NULL, NULL),
(5, '南道後温泉 ていれぎの湯', '移動', 660, '天然温泉', '塩化', '松山市中野町甲853', 'https://teiregi.com/', NULL, NULL),
(6, '東道後のそらともり', '移動', 1500, '天然温泉', '単純', '松山市南久米町3-1', 'https://soratomori.com/', NULL, NULL),
(7, 'たかのこの湯', '移動', 800, '天然温泉', '単純', '松山市鷹子町737-2', 'https://takanoko.net/', NULL, NULL),
(8, '媛彦温泉', '移動', 700, '天然温泉', '単純', '松山市畑寺3-4-5', 'https://himehiko-onsen.com/', NULL, NULL),
(9, '古川温泉 湯楽', '移動', 500, '天然温泉', '塩化', '松山市古川西2-8-9', 'https://furukawa-yuraku.com/', NULL, NULL),
(10, '道後さや温泉 ゆらら', '移動', 700, '天然温泉', '塩化', '松山市高岡町125-1', 'https://yurara.com/', NULL, NULL),
(11, '久万の台温泉', '移動', 550, '天然温泉', '塩化', '松山市久万ノ台1218', 'https://kumanodai-onsen.jp/', NULL, NULL),
(12, '星乃岡温泉', '移動', 700, '天然温泉', '単純', '松山市星岡1-3-3', 'https://hoshinooka.com/', NULL, NULL),
(13, '東道後温泉 久米之癒', '移動', 600, '天然温泉', '単純', '松山市南久米町325-1', 'https://kumenoyu.jp/', NULL, NULL),
(14, '天山トロン温泉', '移動', 550, '天然温泉', NULL, '松山市福音寺町750', 'https://tenzan-toron.com/', NULL, NULL),
(15, '谷町リゾート ゆとりあ温泉', '移動', 500, '天然温泉', NULL, '松山市谷町172-3', 'https://yutoria.jp/', NULL, NULL),
(16, '星乃岡温泉 千湯館', '移動', 850, '天然温泉', '単純', '松山市星岡1-2-16', 'https://sentoukan.com/', NULL, NULL),
(17, '道後さや温泉ゆらら 家族の湯', '移動', 3900, '天然温泉', '塩化', '松山市高岡町130', 'https://yurara.com/family/', NULL, NULL),
(18, '星乃岡温泉 スパ星乃岡', '移動', 3200, '天然温泉', '単純', '松山市星岡1-3-3', 'https://spa-hoshinooka.com/', NULL, NULL),
(19, 'SAUNA ALKU', '移動', 2000, '天然温泉', NULL, '松山市一番町1-11-6', 'https://sauna-alku.com/', NULL, NULL),
(20, 'ていれぎテントサウナ 湯婀〜YUA〜', '移動', 1500, '天然温泉', NULL, '松山市中野町853', 'https://teiregi-yua.com/', NULL, NULL),
(21, '道後温泉 椿の湯', '移動', 450, '天然温泉', '単純', '松山市道後湯之町19-22', 'https://dogo.jp/onsen/tsubaki', NULL, NULL),
(22, '天然温泉 松山ニューグランドホテル ゆるりん', '移動', 1000, '天然温泉', '単純', '松山市二番町3-4-10', 'https://matsuyama-newgrand.co.jp/', NULL, NULL),
(23, '道後温泉 ふなや', '移動', 1800, '天然温泉', '単純', '松山市道後湯之町1-33', 'https://www.dogo-funaya.co.jp/', NULL, NULL),
(24, '奥道後 壱湯の守', '移動', 1100, '天然温泉', '硫黄', '松山市末町267', 'https://okudogo.co.jp/', NULL, NULL),
(25, '道後温泉 花ゆづき', '移動', 1500, '天然温泉', '単純', '松山市道後湯月町4-16', 'https://www.hanayuzuki.jp/', NULL, NULL),
(26, 'Spa Resort 道後 ホテル葛城', '移動', 1000, '天然温泉', '単純', '松山市道後湯月町4-16', 'https://www.katsuragicity.co.jp/', NULL, NULL),
(27, 'オールドイングランド 道後山の手ホテル', '移動', 1650, '天然温泉', '単純', '松山市道後鷺谷町1-13', 'https://www.dogo-yamanote.com/', NULL, NULL),
(28, '権現温泉', '移動', 600, '天然温泉', '単純', '松山市権現町670', 'https://gongen-onsen.jp/', NULL, NULL),
(29, '道後温泉 ホテル古湧園 遥', '移動', 1800, '天然温泉', NULL, '松山市道後鷺谷町1-1', 'https://www.koyuen.jp/', NULL, NULL),
(30, '道後グランドホテル', '移動', 990, '天然温泉', '単純', '松山市道後湯之町16-21', 'https://www.dogo-grandhotel.jp/', NULL, NULL),
(31, '道後舘', '移動', 1100, '天然温泉', '単純', '松山市道後多幸町7-26', 'https://www.dogokan.co.jp/', NULL, NULL),
(32, '竹山荘', '移動', 400, '天然温泉', NULL, '松山市川の郷町84', 'https://takeyamasou.com/', NULL, NULL),
(33, '大江戸温泉物語 道後', '移動', 1200, '天然温泉', NULL, '松山市道後姫塚112番地1', 'https://www.ooedoonsen.jp/dogo/', NULL, NULL),
(34, 'レフ松山市駅', '移動', 1000, '天然温泉', NULL, '松山市湊町5-2-2', 'https://www.lef-matsuyama.jp/', NULL, NULL),
(35, '道後プリンスホテル', '移動', 1650, '天然温泉', '単純', '松山市道後姫塚100', 'https://www.dogo-prince.co.jp/', NULL, NULL),
(36, 'カンデオホテルズ 松山大街道', '移動', 1400, '天然温泉', NULL, '松山市大街道2-5-12', 'https://www.candeohotels.com/matsuyama/', NULL, NULL),
(37, 'リブマックスリゾート奥道後', '移動', 900, '天然温泉', '硫黄', '松山市末町300-1', 'https://www.livemax-resort.com/okudogo/', NULL, NULL),
(38, '道後友輪荘', '移動', 450, '天然温泉', '単純', '松山市道後町2-12-11', 'https://www.dogo-yuwasou.jp/', NULL, NULL),
(39, '寿温泉', '移動', 460, '天然温泉', '単純', '松山市緑町2-6-20', 'https://kotobuki-onsen.jp/', NULL, NULL),
(40, '水晶湯', '移動', 450, '天然温泉', NULL, '松山市柳井町1-8-13', 'https://suishouyu.com/', NULL, NULL),
(41, '清水湯', '移動', 450, '天然温泉', NULL, '松山市清水町2-14-5', 'https://shimizu-yu.jp/', NULL, NULL),
(42, '新開温泉', '移動', 450, '天然温泉', NULL, '松山市雄郡1-6-16', 'https://shinkai-onsen.com/', NULL, NULL),
(43, '白泉湯', '移動', 450, '天然温泉', NULL, '松山市南斎院町1154-1', 'https://hakusenyu.jp/', NULL, NULL),
(44, '小富士温泉', '移動', 450, '天然温泉', NULL, '松山市高浜2-1458-6', 'https://kofuji-onsen.com/', NULL, NULL),
(45, '空の散歩道', '移動', 0, '天然温泉', NULL, '松山市道後湯之町4-30', 'https://dogo.jp/sora-sanpomichi', NULL, NULL),
(46, '放生園 足湯', '移動', 0, '天然温泉', NULL, '松山市道後湯之町', 'https://dogo.jp/hojoen', NULL, NULL),
(47, '道後さや温泉ゆらら おもてなしの湯', '移動', 0, '天然温泉', NULL, '松山市高岡町130', 'https://yurara.com/omotenashi/', NULL, NULL),
(48, '足湯カフェ ふとほと', '移動', 600, '天然温泉', NULL, '松山市道後湯之町20-8', 'https://futohoto.com/', NULL, NULL),
(49, 'ふなや 足湯', '移動', 0, '天然温泉', NULL, '松山市道後湯之町1-33', 'https://www.dogo-funaya.co.jp/ashiyu/', NULL, NULL),
(50, '道後グランドホテルの手湯', '移動', 0, '天然温泉', NULL, '松山市道後湯之町16-21', 'https://www.dogo-grandhotel.jp/teyu/', NULL, NULL),
(51, '道後プリンスホテル 足湯', '移動', 0, '天然温泉', NULL, '松山市道後姫塚100', 'https://www.dogo-prince.co.jp/ashiyu/', NULL, NULL),
(52, '道後舘 足湯', '移動', 0, '天然温泉', NULL, '松山市道後多幸町7-26', 'https://www.dogokan.co.jp/ashiyu/', NULL, NULL),
(53, '足湯カフェ 坊っちゃん', '移動', 200, '天然温泉', NULL, '松山市道後湯之町20-14', 'https://botchan-cafe.com/', NULL, NULL),
(54, '第4分湯場 手湯', '移動', 0, '天然温泉', NULL, '松山市道後湯之町7-28', 'https://dogo.jp/bunyuba4', NULL, NULL),
(55, '道後温泉 茶玻瑠', '移動', NULL, '天然温泉', '単純', '松山市道後湯月町4-4', 'https://www.chaharu.com/', NULL, NULL),
(56, 'オーベルジュ道後', '移動', NULL, '天然温泉', '単純', '松山市道後湯之町1-26', 'https://auberge-dogo.jp/', NULL, NULL),
(57, 'ホテル椿舘本館', '移動', NULL, '天然温泉', '単純', '松山市道後鷺谷町5-32', 'https://www.tsubakikan.co.jp/', NULL, NULL),
(58, '道後温泉 大和屋本店', '移動', NULL, '天然温泉', '単純', '松山市道後湯之町20-8', 'https://www.yamatoyahonten.com/', NULL, NULL),
(59, 'ホテル ルナパーク', '移動', NULL, '天然温泉', '単純', '松山市道後鷺谷町5-19', 'https://www.lunapark.jp/', NULL, NULL),
(60, 'エグレット 道後', '移動', NULL, '天然温泉', NULL, '松山市道後多幸町1-1', 'https://www.egret-dogo.com/', NULL, NULL),
(61, 'たかのこのホテル', '移動', 4500, '天然温泉', NULL, '松山市鷹子町737-2', 'https://takanoko-hotel.com/', NULL, NULL),
(62, 'アパホテル 〈松山城西〉', '移動', 4500, '天然温泉', NULL, '松山市本町2-5-5', 'https://www.apahotel.com/hotel/shikoku/matsuyama-josai/', NULL, NULL);

-- --------------------------------------------------------

--
-- テーブルの構造 `password_reset_tokens`
--

DROP TABLE IF EXISTS `password_reset_tokens`;
CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- テーブルの構造 `photos`
--

DROP TABLE IF EXISTS `photos`;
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
(1, '1番', '1番', '1754011269_688c1685e343f.jpg', '01ryozenji1.jpg', 'photos/1754011269_688c1685e343f.jpg', 'https://192.168.0.50/l12_2025ehime/public/storage/photos/1754011269_688c1685e343f.jpg', 'image/jpeg', 232699, 900, 900, NULL, NULL, NULL, NULL, NULL, 1, '2025-08-01 01:21:09', '2025-08-01 01:21:09');

-- --------------------------------------------------------

--
-- テーブルの構造 `positions`
--

DROP TABLE IF EXISTS `positions`;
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
(1, 'ご隠居', '2025-07-31 23:14:42', '2025-07-31 23:14:42'),
(2, '代表取締役社長', '2025-07-31 23:14:58', '2025-07-31 23:14:58'),
(3, '社員', '2025-07-31 23:15:07', '2025-07-31 23:15:07');

-- --------------------------------------------------------

--
-- テーブルの構造 `ramens`
--

DROP TABLE IF EXISTS `ramens`;
CREATE TABLE `ramens` (
  `position` int(11) NOT NULL,
  `url` varchar(255) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- テーブルのデータのダンプ `ramens`
--

INSERT INTO `ramens` (`position`, `url`, `name`, `description`, `image`, `created_at`, `updated_at`) VALUES
(1, 'https://retty.me/area/PRE38/ARE145/SUB14501/100001310578/', '錦iwamotoMATSUYAMA Ramen-Bar', '愛媛産の食材をたっぷり使用したラーメンが味わえるお店', 'https://ximg.retty.me/resize/s880x880/-/retty/img_repo/2l/01/33969326.jpg', NULL, NULL),
(2, 'https://retty.me/area/PRE38/ARE145/SUB14501/100000053508/', '久留米とんこつラーメン 松山分校', '愛媛県八幡浜市にある久留米ラーメンのお店「久留米とんこつラーメン松山分校」。愛媛で本場久留米ラーメンが食べられると人気で、看板メニューは「分校ラーメン」です。濃厚な呼び戻しスープでありながらさっぱりとした味わいで、麺は久留米の名店「大砲ラーメン」から自家製の麺を仕入れていて美味しさはお墨付きです。', 'https://ximg.retty.me/resize/s880x880/-/retty/img_repo/2l/01/36179981.jpg', NULL, NULL),
(3, 'https://retty.me/area/PRE38/ARE145/SUB14501/100000455010/', '麺家 なかむら', 'どの駅からも10分以内と駅近くのラーメン店。地元松山の塩をつかった塩ラーメンが人気です。コクがありながら後味がすっきりな芳醇スープで細麺とも良く合います。飲み会の〆にはぴったりで、もっと量を食べたい時は大盛りもあります。大将のお人柄もよく店内は好みが垣間見れるものが飾られており親しみが持てます。 ', 'https://ximg.retty.me/resize/s880x880/-/retty/img_repo/2l/01/34642187.jpg', NULL, NULL),
(4, 'https://retty.me/area/PRE38/ARE145/SUB14501/100000634652/', '長浜一番', '本場の長浜ラーメンが美味しいラーメン屋さん', 'https://ximg.retty.me/resize/s880x880/-/retty/img_repo/2l/01/35689490.jpg', NULL, NULL),
(5, 'https://retty.me/area/PRE38/ARE145/SUB14501/100000696046/', '豚珍行', '地元で愛される中華そば屋さん。1974年創業の老舗で、3種類の粉をブレンドした自家製麺を使用し、スープは豚の背骨、鶏ガラ、様々な野菜などが凝縮された醤油味。とてもマイルドで、やさしい素朴な味です。そんな中華そばとぜひ一緒に頼みたいのが、餃子。野菜と肉がぎっしり入っている人気メニューです。 おでんもあるので、ちょっと飲みなおしたいときにも。 有名人も松山を訪れた際にはよく立ち寄るとのこと。松山でお酒を飲んだ後の〆に、ぜひ訪れてみては。 朝は4時まで、またこの界隈では珍しく、ランチタイムも開いているのも嬉しい。無料で中盛、大盛にできます。', 'https://ximg.retty.me/resize/s880x880/-/retty/img_repo/2l/01/35472668.jpg', NULL, NULL),
(6, 'https://retty.me/area/PRE38/ARE145/SUB14501/100000857543/', '麺工房 茜屋 松山本店', 'イタリアンのような創作ラーメンを出す不思議なお店', 'https://ximg.retty.me/resize/s880x880/-/retty/img_repo/l/01/29985997.jpg', NULL, NULL),
(7, 'https://retty.me/area/PRE38/ARE145/SUB14501/100000634145/', '瓢太', '瓢系と言われる松山ラーメンの元祖「瓢太」。その特徴はなんといっても独特な甘みのあるスープです。看板メニューの「中華そば（650円）」は鶏ガラや豚皮などからとったシンプルな出汁に甘めの醤油が合わさったラーメン。独特な甘さが個性的ながら、クセになる味。創業から35年以上過ぎますが今なお遠方から通い続けるお客さんが後を絶たないのも納得の味。夜になるとおでんや一品料理をいただける居酒屋になるのも魅力。自慢のラーメンはもちろん、夜限定のちゃんぽんやお刺身まで提供されます。他にはないやみつきになる味、是非ご賞味ください。', 'https://ximg.retty.me/resize/s880x880/-/retty/img_repo/2l/01/34642179.jpg', NULL, NULL),
(8, 'https://retty.me/area/PRE38/ARE145/SUB14501/100000857545/', 'のっぴんらー麺', '看板ののっぴんラーメンは胡麻ペースト使用の濃厚スープ。太麺が絡んで最高', 'https://ximg.retty.me/resize/s880x880/-/retty/img_repo/2l/01/28528642.jpg', NULL, NULL),
(9, 'https://retty.me/area/PRE38/ARE145/SUB14501/100000059491/', 'ラーメン一興 久万ノ台店', '深夜までオープンしている、おいしいとんこつラーメン店', 'https://ximg.retty.me/resize/s880x880/-/retty/img_repo/2l/01/30241483.jpg', NULL, NULL),
(10, 'https://retty.me/area/PRE38/ARE145/SUB14501/100000696829/', 'ちかっぱ豚骨ラーメン', 'あっさり豚骨、松山の繁華街二番町のラーメン屋さん', 'https://ximg.retty.me/resize/s880x880/-/retty/img_repo/2l/01/20291091.jpg', NULL, NULL),
(11, 'https://retty.me/area/PRE38/ARE145/SUB14501/100001189706/', '雁飯店 久万ノ台店', 'ランチのセットはワンコインからあってお得。夜もボリュームたっぷりで満腹', 'https://ximg.retty.me/resize/s880x880/-/retty/img_repo/2l/01/33038274.jpg', NULL, NULL),
(12, 'https://retty.me/area/PRE38/ARE145/SUB14501/100000920646/', '丸源ラーメン 松山インター店', '肉そばがおススメ、肉の旨みと醤油のバランスがクセになるラーメン屋さん', 'https://ximg.retty.me/resize/s880x880/-/retty/img_repo/2l/01/18017547.jpg', NULL, NULL),
(14, 'https://retty.me/area/PRE38/ARE145/SUB14501/100001307143/', '拉麺 閏', '松山、松山市駅前からすぐのラーメン屋さん', 'https://ximg.retty.me/resize/s880x880/-/retty/img_repo/l/01/25221896.jpg', NULL, NULL),
(15, 'https://retty.me/area/PRE38/ARE145/SUB14501/100000850792/', '和菜 いたや', '丁寧に作られた和の創作料理。愛媛名物ひゅうが飯もいただける割烹料理店', 'https://ximg.retty.me/resize/s880x880/-/retty/img_repo/l/01/23686188.jpg', NULL, NULL),
(16, 'https://retty.me/area/PRE38/ARE145/SUB14501/100000723858/', '麺鮮醤油房 周平', '松山市内で、美味しいつけ麺が食べられるお店。自慢の「つけ麺（780円）」のつけダレは、魚介系でスパイスが効いていて、バランスが良く美味しい。麺は中太ちぢれ麺でコシが強いのが特徴。麺の量は並（200ｇ）でもかなりのボリュームだが特盛（500ｇ）まで同じ料金なのが嬉しい。利き酒師とソムリエの資格を持つ店主が作る個性的なつけ麺となっている。「油そば（680円）」も美味しいと評判なので、是非一度食べてみて欲しい！深夜26時まで営業しいているので、会社帰りに遅くなっても立ち寄れる。ひとりで気軽に訪れて、美味しいつけ麺を食べて元気になれる。', 'https://ximg.retty.me/resize/s880x880/-/retty/img_repo/2l/01/33317216.jpg', NULL, NULL),
(17, 'https://retty.me/area/PRE38/ARE145/SUB14501/100000820175/', '麺屋 勝十銭', '白麺か黄麺か選べる、尾道ラーメンのお店', 'https://ximg.retty.me/resize/s880x880/-/retty/img_repo/2l/01/35398879.jpg', NULL, NULL),
(18, 'https://retty.me/area/PRE38/ARE145/SUB14501/100001408721/', '中国料理 万寿', '', 'https://ximg.retty.me/resize/s880x880/-/retty/img_repo/2l/01/33613196.jpg', NULL, NULL),
(19, 'https://retty.me/area/PRE38/ARE145/SUB14501/100000858798/', 'ラーメン風早いちや', '地元の人気店。メニュー充実、居酒屋としても使えるラーメン店', 'https://ximg.retty.me/resize/s880x880/-/retty/img_repo/l/01/18878818.jpg', NULL, NULL),
(20, 'https://retty.me/area/PRE38/ARE145/SUB14501/100000759551/', '北山軒', '松山市にある、あっさり豚骨に煮干し風味のラーメンとおでんが美味しいお店', 'https://ximg.retty.me/resize/s880x880/-/retty/img_repo/l/01/27616272.jpg', NULL, NULL),
(21, 'https://retty.me/area/PRE38/ARE145/SUB14501/100001275895/', 'ラーメン食堂 縁', '大きな器にボミューム満点のラーメンが人気のセットメニューも美味しいお店', 'https://ximg.retty.me/resize/s880x880/-/retty/img_repo/2l/01/33796067.jpg', NULL, NULL),
(22, 'https://retty.me/area/PRE38/ARE145/SUB14501/100000706829/', '北京飯店', 'カリカリに揚がった唐揚げがイチオシの、中華料理屋さん', 'https://ximg.retty.me/resize/s880x880/-/retty/img_repo/l/01/33550589.jpg', NULL, NULL),
(23, 'https://retty.me/area/PRE38/ARE145/SUB14501/100000634623/', '炎やらーめん', '真っ赤なビジュアルの赤ラーメンが看板メニュー、松山のラーメン店', 'https://ximg.retty.me/resize/s880x880/-/retty/img_repo/2l/01/35638341.jpg', NULL, NULL),
(24, 'https://retty.me/area/PRE38/ARE145/SUB14501/100000050282/', '魚介系らーめん あづま家', '魚介系の濃厚なしょう油スープに定評のあるラーメン店で、『こってり醤油ラーメン』という名の通り、しょう油ラーメンでありながらかなり濃厚なこってりラーメンを味わえます。麺は細めの玉子麺を使用しており、21時まではなんど麺の増量が無料。お値段も手頃なので、お昼時でも晩ごはん時でもがっつりいきたい時に嬉しいサービスです。いりこや鰹など、出汁の風味を強く感じられるお店なので、魚介系の味が好きな人には堪らない味です。あっさりラーメンもあるので、こってりが苦手な人も安心して訪れることが出来ます。また、つけ麺も提供しているので気分によってはそちらもぜひ味わってみてはいかがでしょうか。', 'https://ximg.retty.me/resize/s880x880/-/retty/img_repo/l/01/30308326.jpg', NULL, NULL),
(25, 'https://retty.me/area/PRE38/ARE145/SUB14501/100001201574/', '日の出食堂', 'レトロな雰囲気の店内で、野菜たっぷりの絶品ちゃんぽんが人気の食堂', 'https://ximg.retty.me/resize/s880x880/-/retty/img_repo/2l/01/34642163.jpg', NULL, NULL),
(26, 'https://retty.me/area/PRE38/ARE145/SUB14501/100000769142/', 'らーめん おが多 キスケBOX店', '鶏出汁の優しいスープに醤油味とたっぷりのネギが嬉しいラーメン屋さん', 'https://ximg.retty.me/resize/s880x880/-/retty/img_repo/2l/01/35595211.jpg', NULL, NULL),
(27, 'https://retty.me/area/PRE38/ARE145/SUB14501/100001267972/', 'つけめん 蔵木', 'お昼にはお得なランチセットも。牛もつつけ麺が人気のお店', 'https://ximg.retty.me/resize/s880x880/-/retty/img_repo/2l/01/36017946.jpg', NULL, NULL),
(28, 'https://retty.me/area/PRE38/ARE145/SUB14501/100000833146/', '松山ラーメン 燕', '濃厚な豚骨ラーメンが美味しい元祖松山ラーメンのお店', 'https://ximg.retty.me/resize/s880x880/-/retty/img_repo/l/01/6539679.jpg', NULL, NULL),
(29, 'https://retty.me/area/PRE38/ARE145/SUB14501/100000634681/', 'ラーメンショップ銀天街店', '豚骨醤油スープが美味しいねぎラーメンがおすすめのラーメン店', 'https://ximg.retty.me/resize/s880x880/-/retty/img_repo/2l/01/29531232.jpg', NULL, NULL),
(30, 'https://retty.me/area/PRE38/ARE145/SUB14501/100001101687/', '九州熊本豚骨 味千拉麺 松山 朝生田店', 'こってり美味しい熊本ラーメンが食べられるラーメン店', 'https://ximg.retty.me/resize/s880x880/-/retty/img_repo/2l/01/29285469.jpg', NULL, NULL);

-- --------------------------------------------------------

--
-- テーブルの構造 `roadstations`
--

DROP TABLE IF EXISTS `roadstations`;
CREATE TABLE `roadstations` (
  `id` int(11) NOT NULL,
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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- テーブルのデータのダンプ `roadstations`
--

INSERT INTO `roadstations` (`id`, `prefectures`, `Stationname`, `Registrationtimes`, `Registrationdate`, `Location`, `Hpaddress`, `memo`, `address`, `tel`, `businesshours`, `holiday`, `parking`, `access`, `facilities`, `service`, `event`, `product`, `food`, `souvenir`, `onsen`, `campsite`, `experience`, `other`, `image1`, `image2`, `image3`, `image4`, `image5`, `created_at`, `updated_at`) VALUES
(1, '県名', '駅 名', '登録回', '登録年月', '所在地', 'ホームページアドレス', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(2, '北海道', '三笠', '第1回', 'H5.4', '三笠市', 'http://www.hokkaido-michinoeki.jp/michinoeki/172/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(3, '北海道', 'スタープラザ　芦別', '第1回', 'H5.4', '芦別市', 'http://www.hokkaido-michinoeki.jp/michinoeki/202/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(4, '北海道', '南ふらの', '第1回', 'H5.4', '空知郡南富良野町', 'http://www.hokkaido-michinoeki.jp/michinoeki/222/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(5, '北海道', 'しらぬか恋問', '第1回', 'H5.4', '白糠郡白糠町', 'http://www.hokkaido-michinoeki.jp/michinoeki/263/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(6, '北海道', 'びふか', '第1回', 'H5.4', '中川郡美深町', 'http://www.hokkaido-michinoeki.jp/michinoeki/292/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(7, '北海道', '江差', '第1回', 'H5.4', '檜山郡江差町', 'http://www.hokkaido-michinoeki.jp/michinoeki/321/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(8, '北海道', '望羊中山', '第1回', 'H5.4', '虻田郡喜茂別町', 'http://www.hokkaido-michinoeki.jp/michinoeki/364/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(9, '北海道', 'えんべつ富士見', '第1回', 'H5.4', '天塩郡遠別町', 'http://www.hokkaido-michinoeki.jp/michinoeki/389/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(10, '北海道', '忠類', '第1回', 'H5.4', '中川郡幕別町', 'http://www.hokkaido-michinoeki.jp/michinoeki/407/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(11, '北海道', '摩周温泉', '第1回', 'H5.4', '川上郡弟子屈町', 'http://www.hokkaido-michinoeki.jp/michinoeki/440/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(12, '北海道', 'おといねっぷ', '第1回', 'H5.4', '中川郡音威子府村', 'http://www.hokkaido-michinoeki.jp/michinoeki/458/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(13, '北海道', 'かみゆうべつ温泉チューリップの湯', '第1回', 'H5.4', '紋別郡湧別町', 'http://www.hokkaido-michinoeki.jp/michinoeki/472/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(14, '北海道', 'いわない', '第1回', 'H5.4', '岩内郡岩内町', 'http://www.hokkaido-michinoeki.jp/michinoeki/499/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(15, '北海道', 'まるせっぷ', '第5回', 'H6.4', '紋別郡遠軽町', 'http://www.hokkaido-michinoeki.jp/michinoeki/515/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(16, '北海道', '厚岸グルメパーク', '第5回', 'H6.4', '厚岸郡厚岸町', 'http://www.hokkaido-michinoeki.jp/michinoeki/531/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(17, '北海道', 'サンフラワー北竜', '第7回', 'H7.1', '雨竜郡北竜町', 'http://www.hokkaido-michinoeki.jp/michinoeki/546/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(18, '北海道', 'みついし', '第8回', 'H7.4', '日高郡新ひだか町', 'http://www.hokkaido-michinoeki.jp/michinoeki/564/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(19, '北海道', 'あっさぶ', '第8回', 'H7.4', '檜山郡厚沢部町', 'http://www.hokkaido-michinoeki.jp/michinoeki/576/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(20, '北海道', 'よってけ！島牧', '第8回', 'H7.4', '島牧郡島牧村', 'http://www.hokkaido-michinoeki.jp/michinoeki/588/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(21, '北海道', 'てっくいランド大成', '第8回', 'H7.4', '久遠郡せたな町', 'http://www.hokkaido-michinoeki.jp/michinoeki/611/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(22, '北海道', 'オホーツク紋別', '第8回', 'H7.4', '紋別市', 'http://www.hokkaido-michinoeki.jp/michinoeki/626/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(23, '北海道', 'YOU･遊･もり', '第9回', 'H7.8', '茅部郡森町', 'http://www.hokkaido-michinoeki.jp/michinoeki/641/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(24, '北海道', 'おんねゆ温泉', '第9回', 'H7.8', '北見市', 'http://www.hokkaido-michinoeki.jp/michinoeki/685/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(25, '北海道', 'ルート２２９元和台', '第9回', 'H7.8', '爾志郡乙部町', 'http://www.hokkaido-michinoeki.jp/michinoeki/704/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(26, '北海道', 'ハウスヤルビ奈井江', '第10回', 'H8.4', '空知郡奈井江町', 'http://www.hokkaido-michinoeki.jp/michinoeki/722/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(27, '北海道', 'おびら鰊番屋', '第10回', 'H8.4', '留萌郡小平町', 'http://www.hokkaido-michinoeki.jp/michinoeki/744/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(28, '北海道', 'マリーンアイランド岡島', '第10回', 'H8.4', '枝幸郡枝幸町', 'http://www.hokkaido-michinoeki.jp/michinoeki/768/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(29, '北海道', 'おこっぺ', '第10回', 'H8.4', '紋別郡興部町', 'http://www.hokkaido-michinoeki.jp/michinoeki/795/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(30, '北海道', '阿寒丹頂の里', '第10回', 'H8.4', '釧路市', 'http://www.hokkaido-michinoeki.jp/michinoeki/810/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(31, '北海道', 'おとふけ', '第10回', 'H8.4', '河東郡音更町', 'http://www.hokkaido-michinoeki.jp/michinoeki/825/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(32, '北海道', 'ピンネシリ', '第10回', 'H8.4', '枝幸郡中頓別町', 'http://www.hokkaido-michinoeki.jp/michinoeki/842/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(33, '北海道', '上ノ国もんじゅ', '第11回', 'H8.8', '檜山郡上ノ国町', 'http://www.hokkaido-michinoeki.jp/michinoeki/870/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(34, '北海道', 'オスコイ！かもえない', '第11回', 'H8.8', '古宇郡神恵内村', 'http://www.hokkaido-michinoeki.jp/michinoeki/881/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(35, '北海道', 'なかさつない', '第11回', 'H8.8', '河西郡中札内村', 'http://www.hokkaido-michinoeki.jp/michinoeki/892/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(36, '北海道', 'マオイの丘公園', '第11回', 'H8.8', '夕張郡長沼町', 'http://www.hokkaido-michinoeki.jp/michinoeki/906/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(37, '北海道', '樹海ロード日高', '第11回', 'H8.8', '沙流郡日高町', 'http://www.hokkaido-michinoeki.jp/michinoeki/921/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(38, '北海道', 'そうべつ情報館ｉ（アイ）', '第11回', 'H8.8', '有珠郡壮瞥町', 'http://www.hokkaido-michinoeki.jp/michinoeki/937/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(39, '北海道', 'ニセコビュープラザ', '第12回', 'H9.4', '虻田郡ニセコ町', 'http://www.hokkaido-michinoeki.jp/michinoeki/949/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(40, '北海道', 'しりうち', '第12回', 'H9.4', '上磯郡知内町', 'http://www.hokkaido-michinoeki.jp/michinoeki/961/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(41, '北海道', '横綱の里ふくしま', '第12回', 'H9.4', '松前郡福島町', 'http://www.hokkaido-michinoeki.jp/michinoeki/973/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(42, '北海道', 'サラブレッドロード新冠', '第12回', 'H9.4', '新冠郡新冠町', 'http://www.hokkaido-michinoeki.jp/michinoeki/988/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(43, '北海道', 'ピア２１しほろ', '第12回', 'H9.4', '河東郡士幌町', 'http://www.hokkaido-michinoeki.jp/michinoeki/1001/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(44, '北海道', '香りの里たきのうえ', '第12回', 'H9.4', '紋別郡滝上町', 'http://www.hokkaido-michinoeki.jp/michinoeki/1016/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(45, '北海道', '田園の里うりゅう', '第12回', 'H9.4', '雨竜郡雨竜町', 'http://www.hokkaido-michinoeki.jp/michinoeki/1026/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(46, '北海道', 'みたら室蘭', '第14回', 'H10.4', '室蘭市', 'http://www.hokkaido-michinoeki.jp/michinoeki/1039/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(47, '北海道', 'とうま', '第14回', 'H10.4', '上川郡当麻町', 'http://www.hokkaido-michinoeki.jp/michinoeki/1677/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(48, '北海道', 'スペース・アップルよいち', '第14回', 'H10.4', '余市郡余市町', 'http://www.hokkaido-michinoeki.jp/michinoeki/1699/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(49, '北海道', 'ほっと♡はぼろ', '第14回', 'H10.4', '苫前郡羽幌町', 'http://www.hokkaido-michinoeki.jp/michinoeki/1747/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(50, '北海道', 'サロマ湖', '第14回', 'H10.4', '常呂郡佐呂間町', 'http://www.hokkaido-michinoeki.jp/michinoeki/1787/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(51, '北海道', '愛ランド湧別', '第14回', 'H10.4', '紋別郡湧別町', 'http://www.hokkaido-michinoeki.jp/michinoeki/1951/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(52, '北海道', 'おうむ', '第14回', 'H10.4', '紋別郡雄武町', 'http://www.hokkaido-michinoeki.jp/michinoeki/1975/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(53, '北海道', 'さるふつ公園', '第14回', 'H10.4', '宗谷郡猿払村', 'http://www.hokkaido-michinoeki.jp/michinoeki/2010/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(54, '北海道', '森と湖の里ほろかない', '第14回', 'H10.4', '雨竜郡幌加内町', 'http://www.hokkaido-michinoeki.jp/michinoeki/2038/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(55, '北海道', 'うたしないチロルの湯', '第14回', 'H10.4', '歌志内市', 'http://www.hokkaido-michinoeki.jp/michinoeki/2066/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(56, '北海道', 'くろまつない', '第15回', 'H11.8', '寿都郡黒松内町', 'http://www.hokkaido-michinoeki.jp/michinoeki/2088/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(57, '北海道', 'たきかわ', '第15回', 'H11.8', '滝川市', 'http://www.hokkaido-michinoeki.jp/michinoeki/2107/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(58, '北海道', 'スワン４４ねむろ', '第15回', 'H11.8', '根室市', 'http://www.hokkaido-michinoeki.jp/michinoeki/2143/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(59, '北海道', 'つるぬま', '第15回', 'H11.8', '樺戸郡浦臼町', 'http://www.hokkaido-michinoeki.jp/michinoeki/2164/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(60, '北海道', 'なとわ・えさん', '第15回', 'H11.8', '函館市', 'http://www.hokkaido-michinoeki.jp/michinoeki/2179/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(61, '北海道', 'つど～る・プラザ・さわら', '第15回', 'H11.8', '茅部郡森町', 'http://www.hokkaido-michinoeki.jp/michinoeki/2200/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(62, '北海道', '知床・らうす', '第15回', 'H11.8', '目梨郡羅臼町', 'http://www.hokkaido-michinoeki.jp/michinoeki/2217/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(63, '北海道', 'さらべつ', '第15回', 'H11.8', '河西郡更別村', 'http://www.hokkaido-michinoeki.jp/michinoeki/2232/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(64, '北海道', 'だて歴史の杜', '第16回', 'H12.8', '伊達市', 'http://www.hokkaido-michinoeki.jp/michinoeki/2253/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(65, '北海道', 'あさひかわ', '第16回', 'H12.8', '旭川市', 'http://www.hokkaido-michinoeki.jp/michinoeki/2272/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(66, '北海道', '自然体感しむかっぷ', '第16回', 'H12.8', '勇払郡占冠村', 'http://www.hokkaido-michinoeki.jp/michinoeki/2298/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(67, '北海道', 'にしおこっぺ花夢', '第16回', 'H12.8', '紋別郡西興部村', 'http://www.hokkaido-michinoeki.jp/michinoeki/2325/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(68, '北海道', 'オーロラタウン９３りくべつ', '第16回', 'H12.8', '足寄郡陸別町', 'http://www.hokkaido-michinoeki.jp/michinoeki/2355/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(69, '北海道', 'はなやか（葉菜野花）小清水', '第16回', 'H12.8', '斜里郡小清水町', 'http://www.hokkaido-michinoeki.jp/michinoeki/2375/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(70, '北海道', 'ライスランドふかがわ', '第18回', 'H14.8', '深川市', 'http://www.hokkaido-michinoeki.jp/michinoeki/2390/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(71, '北海道', 'なかがわ', '第18回', 'H14.8', '中川郡中川町', 'http://www.hokkaido-michinoeki.jp/michinoeki/2424/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(72, '北海道', '２３０ルスツ', '第18回', 'H14.8', '虻田郡留寿都村', 'http://www.hokkaido-michinoeki.jp/michinoeki/2442/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(73, '北海道', 'てしお', '第18回', 'H14.8', '天塩郡天塩町', 'http://www.hokkaido-michinoeki.jp/michinoeki/2467/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(74, '北海道', 'コスモール大樹', '第18回', 'H14.8', '広尾郡大樹町', 'http://www.hokkaido-michinoeki.jp/michinoeki/2483/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(75, '北海道', 'ぐるっとパノラマ美幌峠', '第18回', 'H14.8', '網走郡美幌町', 'http://www.hokkaido-michinoeki.jp/michinoeki/2502/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(76, '北海道', 'らんこし・ふるさとの丘', '第19回', 'H15.8', '磯谷郡蘭越町', 'http://www.hokkaido-michinoeki.jp/michinoeki/2519/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(77, '北海道', 'とようら', '第19回', 'H15.8', '虻田郡豊浦町', 'http://www.hokkaido-michinoeki.jp/michinoeki/2533/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(78, '北海道', 'メルヘンの丘めまんべつ', '第19回', 'H15.8', '網走郡大空町', 'http://www.hokkaido-michinoeki.jp/michinoeki/2548/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(79, '北海道', 'むかわ四季の館', '第19回', 'H15.8', '勇払郡むかわ町', 'http://www.hokkaido-michinoeki.jp/michinoeki/2569/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(80, '北海道', 'あいおい', '第19回', 'H15.8', '網走郡津別町', 'http://www.hokkaido-michinoeki.jp/michinoeki/2585/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(81, '北海道', 'しかおい', '第19回', 'H15.8', '河東郡鹿追町', 'http://www.hokkaido-michinoeki.jp/michinoeki/2605/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(82, '北海道', 'しらたき', '第19回', 'H15.8', '紋別郡遠軽町', 'http://www.hokkaido-michinoeki.jp/michinoeki/2623/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(83, '北海道', 'あしょろ銀河ホール２１', '第20回', 'H16.8', '足寄郡足寄町', 'http://www.hokkaido-michinoeki.jp/michinoeki/2639/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(84, '北海道', 'サーモンパーク千歳', '第20回', 'H16.8', '千歳市', 'http://www.hokkaido-michinoeki.jp/michinoeki/2654/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(85, '北海道', 'ひがしかわ「道草館」', '第20回', 'H16.8', '上川郡東川町', 'http://www.hokkaido-michinoeki.jp/michinoeki/2668/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(86, '北海道', '花ロードえにわ', '第21回', 'H17.8', '恵庭市', 'http://www.hokkaido-michinoeki.jp/michinoeki/2684/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(87, '北海道', 'シェルプラザ・港', '第21回', 'H17.8', '磯谷郡蘭越町', 'http://www.hokkaido-michinoeki.jp/michinoeki/2702/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(88, '北海道', '真狩フラワーセンター', '第21回', 'H17.8', '虻田郡真狩村', 'http://www.hokkaido-michinoeki.jp/michinoeki/2715/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(89, '北海道', '鐘のなるまち・ちっぷべつ', '第21回', 'H17.8', '雨竜郡秩父別町', 'http://www.hokkaido-michinoeki.jp/michinoeki/2732/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(90, '北海道', 'あぷた', '第21回', 'H17.8', '虻田郡洞爺湖町', 'http://www.hokkaido-michinoeki.jp/michinoeki/2751/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(91, '北海道', 'うりまく', '第21回', 'H17.8', '河東郡鹿追町', 'http://www.hokkaido-michinoeki.jp/michinoeki/2766/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(92, '北海道', '絵本の里けんぶち', '第22回', 'H18.8', '上川郡剣淵町', 'http://www.hokkaido-michinoeki.jp/michinoeki/2782/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(93, '北海道', '風Ｗとままえ', '第22回', 'H18.8', '苫前郡苫前町', 'http://www.hokkaido-michinoeki.jp/michinoeki/2805/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(94, '北海道', 'しほろ温泉', '第22回', 'H18.8', '河東郡士幌町', 'http://www.hokkaido-michinoeki.jp/michinoeki/2824/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(95, '北海道', '名水の郷きょうごく', '第23回', 'H19.3', '虻田郡京極町', 'http://www.hokkaido-michinoeki.jp/michinoeki/2841/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(96, '北海道', 'びえい「丘のくら」', '第23回', 'H19.3', '上川郡美瑛町', 'http://www.hokkaido-michinoeki.jp/michinoeki/2854/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(97, '北海道', '☆ロマン街道しょさんべつ', '第23回', 'H19.3', '苫前郡初山別村', 'http://www.hokkaido-michinoeki.jp/michinoeki/2870/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(98, '北海道', 'うとろ・シリエトク', '第23回', 'H19.3', '斜里郡斜里町', 'http://www.hokkaido-michinoeki.jp/michinoeki/2884/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(99, '北海道', 'しゃり', '第23回', 'H19.3', '斜里郡斜里町', 'http://www.hokkaido-michinoeki.jp/michinoeki/2905/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(100, '北海道', 'パパスランドさっつる', '第24回', 'H19.8', '斜里郡清里町', 'http://www.hokkaido-michinoeki.jp/michinoeki/2920/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(101, '北海道', 'もち米の里☆なよろ', '第26回', 'H20.4', '名寄市', 'http://www.hokkaido-michinoeki.jp/michinoeki/2939/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(102, '北海道', 'みなとま～れ寿都', '第26回', 'H20.4', '寿都郡寿都町', 'http://www.hokkaido-michinoeki.jp/michinoeki/2959/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(103, '北海道', 'とうや湖', '第26回', 'H20.4', '虻田郡洞爺湖町', 'http://www.hokkaido-michinoeki.jp/michinoeki/2974/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(104, '北海道', '流氷街道網走', '第29回', 'H20.12', '網走市', 'http://www.hokkaido-michinoeki.jp/michinoeki/2986/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(105, '北海道', '北前船 松前', '第30回', 'H21.3', '松前郡松前町', 'http://www.hokkaido-michinoeki.jp/michinoeki/3007/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(106, '北海道', 'ステラ★ほんべつ', '第30回', 'H21.3', '中川郡本別町', 'http://www.hokkaido-michinoeki.jp/michinoeki/3021/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(107, '北海道', 'ウトナイ湖', '第32回', 'H21.7', '苫小牧市', 'http://www.hokkaido-michinoeki.jp/michinoeki/3038/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(108, '北海道', 'うらほろ', '第32回', 'H21.7', '十勝郡浦幌町', 'http://www.hokkaido-michinoeki.jp/michinoeki/3057/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(109, '北海道', 'しんしのつ', '第34回', 'H22.8', '石狩郡新篠津村', 'http://www.hokkaido-michinoeki.jp/michinoeki/3070/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(110, '北海道', '夕張メロード', '第35回', 'H23.3', '夕張市', 'http://www.hokkaido-michinoeki.jp/michinoeki/3083/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(111, '北海道', 'おだいとう', '第35回', 'H23.3', '野付郡別海町', 'http://www.hokkaido-michinoeki.jp/michinoeki/3099/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(112, '北海道', '縄文ロマン　南かやべ', '第36回', 'H23.8', '函館市', 'http://www.hokkaido-michinoeki.jp/michinoeki/3114/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(113, '北海道', 'わっかない', '第37回', 'H24.3', '稚内市', 'http://www.hokkaido-michinoeki.jp/michinoeki/3126/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(114, '北海道', 'あかいがわ', '第43回', 'H27.4', '余市郡赤井川村', 'http://www.hokkaido-michinoeki.jp/michinoeki/3143/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(115, '北海道', 'みそぎの郷　きこない', '第44回', 'Ｈ27.11', '上磯郡木古内町', 'http://www.hokkaido-michinoeki.jp/michinoeki/3158/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(116, '北海道', 'しかべ間歇泉公園', '第44回', 'Ｈ27.11', '茅部郡鹿部町', 'http://www.hokkaido-michinoeki.jp/michinoeki/3174/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(117, '北海道', 'ノンキーランド　ひがしもこと', '第47回', 'H29.4', '網走郡大空町', 'http://www.hokkaido-michinoeki.jp/michinoeki/13538/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(118, '北海道', '北欧の風　道の駅とうべつ', '第47回', 'H29.4', '石狩郡当別町', 'http://www.hokkaido-michinoeki.jp/michinoeki/13542/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(119, '北海道', '石狩「あいろーど厚田」', '第48回', 'H29.9', '石狩市', 'http://www.hokkaido-michinoeki.jp/michinoeki/14938/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(120, '北海道', 'なないろ・ななえ', '第48回', 'H29.9', '亀田郡七飯町', 'http://www.hokkaido-michinoeki.jp/michinoeki/14941/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(121, '北海道', 'びえい「白金ビルケ」', '第49回', 'H30.4', '上川郡美瑛町', 'http://www.hokkaido-michinoeki.jp/michinoeki/16028/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(122, '北海道', '北オホーツクはまとんべつ', '第50回', 'H31.3', '枝幸郡浜頓別町', 'http://www.hokkaido-michinoeki.jp/michinoeki/19522/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(123, '北海道', 'あびら D51ステーション', '第50回', 'H31.3', '勇払郡安平町', 'http://www.hokkaido-michinoeki.jp/michinoeki/19505/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(124, '北海道', '遠軽 森のオホーツク', '第51回', 'R1.6', '紋別郡遠軽町', 'http://www.hokkaido-michinoeki.jp/michinoeki/22139/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(125, '北海道', 'るもい', '第52回', 'R2.3', '留萌市', 'http://www.hokkaido-michinoeki.jp/michinoeki/23225/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(126, '北海道', 'かみしほろ', '第52回', 'R2.3', '河東郡上士幌町', 'http://www.hokkaido-michinoeki.jp/michinoeki/23227/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(127, '北海道', 'ガーデンスパ十勝川温泉', '第53回', 'R2.7', '河東郡音更町', 'http://www.hokkaido-michinoeki.jp/michinoeki/26870/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(128, '北海道', '羊のまち 侍・しべつ', '第54回', 'R3.3', '士別市', 'https://hokkaido-michinoeki.jp/michinoeki/33477/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(129, '北海道', '２７５つきがた', '第61回', 'R6.8', '樺戸郡月形町', 'https://hokkaido-michinoeki.jp/michinoeki/53300/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(130, '北海道', 'ふるびらたらこミュージアム', '第62回', 'R7.1', '古平郡古平町', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(131, '青森県', 'しちのへ', '第1回', 'H5.4', '上北郡七戸町', 'https://www.michi-no-eki.jp/stations/views/18900', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(132, '青森県', 'はしかみ', '第1回', 'H5.4', '三戸郡階上町', 'https://www.michi-no-eki.jp/stations/views/18901', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(133, '青森県', '虹の湖', '第1回', 'H5.4', '黒石市', 'https://www.michi-no-eki.jp/stations/views/18902', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(134, '青森県', 'わきのさわ', '第5回', 'H6.4', 'むつ市', 'https://www.michi-no-eki.jp/stations/views/18903', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(135, '青森県', 'かわうち湖', '第5回', 'H6.4', 'むつ市', 'https://www.michi-no-eki.jp/stations/views/18904', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(136, '青森県', 'しんごう', '第5回', 'H6.4', '三戸郡新郷村', 'https://www.michi-no-eki.jp/stations/views/18905', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(137, '青森県', 'ひろさき', '第8回', 'H7.4', '弘前市', 'https://www.michi-no-eki.jp/stations/views/18906', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(138, '青森県', '奥入瀬', '第8回', 'H7.4', '十和田市', 'https://www.michi-no-eki.jp/stations/views/18907', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(139, '青森県', 'さんのへ', '第10回', 'H8.4', '三戸郡三戸町', 'https://www.michi-no-eki.jp/stations/views/18908', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(140, '青森県', 'なみおか', '第10回', 'H8.4', '青森市', 'https://www.michi-no-eki.jp/stations/views/18909', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(141, '青森県', '十三湖高原', '第12回', 'H9.4', '五所川原市', 'https://www.michi-no-eki.jp/stations/views/18910', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(142, '青森県', 'いまべつ', '第12回', 'H9.4', '東津軽郡今別町', 'https://www.michi-no-eki.jp/stations/views/18911', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(143, '青森県', 'なんごう', '第12回', 'H9.4', '八戸市', 'https://www.michi-no-eki.jp/stations/views/18912', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(144, '青森県', 'もりた', '第14回', 'H10.4', 'つがる市', 'https://www.michi-no-eki.jp/stations/views/18913', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(145, '青森県', '浅虫温泉', '第15回', 'H11.8', '青森市', 'https://www.michi-no-eki.jp/stations/views/18914', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(146, '青森県', 'いかりがせき', '第15回', 'H11.8', '平川市', 'https://www.michi-no-eki.jp/stations/views/18915', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(147, '青森県', 'いなかだて', '第15回', 'H11.8', '南津軽郡田舎館村', 'https://www.michi-no-eki.jp/stations/views/18916', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(148, '青森県', 'よこはま', '第15回', 'H11.8', '上北郡横浜町', 'https://www.michi-no-eki.jp/stations/views/18917', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(149, '青森県', 'みんまや', '第15回', 'H11.8', '東津軽郡外ヶ浜町', 'https://www.michi-no-eki.jp/stations/views/18918', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(150, '青森県', 'こどまり', '第16回', 'H12.8', '北津軽郡中泊町', 'https://www.michi-no-eki.jp/stations/views/18919', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(151, '青森県', 'みさわ', '第16回', 'H12.8', '三沢市', 'https://www.michi-no-eki.jp/stations/views/18920', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(152, '青森県', 'とわだ', '第17回', 'H13.8', '十和田市', 'https://www.michi-no-eki.jp/stations/views/18921', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(153, '青森県', 'つるた', '第17回', 'H13.8', '北津軽郡鶴田町', 'https://www.michi-no-eki.jp/stations/views/18922', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(154, '青森県', 'ふかうら', '第18回', 'H14.8', '西津軽郡深浦町', 'https://www.michi-no-eki.jp/stations/views/18923', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(155, '青森県', 'おがわら湖', '第19回', 'H15.8', '上北郡東北町', 'https://www.michi-no-eki.jp/stations/views/18924', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(156, '青森県', 'たいらだて', '第21回', 'H17.8', '東津軽郡外ヶ浜町', 'https://www.michi-no-eki.jp/stations/views/18925', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(157, '青森県', 'ろくのへ', '第24回', 'H19.8', '上北郡六戸町', 'https://www.michi-no-eki.jp/stations/views/18926', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(158, '青森県', '津軽白神', '第48回', 'H29.9', '中津軽郡西目屋村', 'https://www.michi-no-eki.jp/stations/views/19899', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(159, '岩手県', '石鳥谷', '第1回', 'H5.4', '花巻市', 'https://www.michi-no-eki.jp/stations/views/18927', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(160, '岩手県', '高田松原', '第1回', 'H5.4', '陸前高田市', 'https://www.michi-no-eki.jp/stations/views/18928', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(161, '岩手県', '区界高原', '第1回', 'H5.4', '宮古市', 'https://www.michi-no-eki.jp/stations/views/18929', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(162, '岩手県', 'おおの', '第5回', 'H6.4', '九戸郡洋野町', 'https://www.michi-no-eki.jp/stations/views/18930', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(163, '岩手県', '種山ヶ原', '第5回', 'H6.4', '気仙郡住田町', 'https://www.michi-no-eki.jp/stations/views/18931', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(164, '岩手県', 'いわいずみ', '第5回', 'H6.4', '下閉伊郡岩泉町', 'https://www.michi-no-eki.jp/stations/views/18932', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(165, '岩手県', 'のだ', '第5回', 'H6.4', '九戸郡野田村', 'https://www.michi-no-eki.jp/stations/views/18933', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(166, '岩手県', 'たろう', '第8回', 'H7.4', '宮古市', 'https://www.michi-no-eki.jp/stations/views/18934', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(167, '岩手県', 'たのはた', '第10回', 'H8.4', '下閉伊郡田野畑村', 'https://www.michi-no-eki.jp/stations/views/18935', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(168, '岩手県', 'みずさわ', '第10回', 'H8.4', '奥州市', 'https://www.michi-no-eki.jp/stations/views/18936', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(169, '岩手県', 'にしね', '第10回', 'H8.4', '八幡平市', 'https://www.michi-no-eki.jp/stations/views/18937', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(170, '岩手県', '白樺の里やまがた', '第14回', 'H10.4', '久慈市', 'https://www.michi-no-eki.jp/stations/views/18938', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(171, '岩手県', 'みやもり', '第14回', 'H10.4', '遠野市', 'https://www.michi-no-eki.jp/stations/views/18939', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(172, '岩手県', '紫波', '第14回', 'H10.4', '紫波郡紫波町', 'https://www.michi-no-eki.jp/stations/views/18940', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(173, '岩手県', 'はやちね', '第14回', 'H10.4', '花巻市', 'https://www.michi-no-eki.jp/stations/views/18941', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(174, '岩手県', 'やまだ', '第15回', 'H11.8', '下閉伊郡山田町', 'https://www.michi-no-eki.jp/stations/views/18942', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(175, '岩手県', '遠野風の丘', '第15回', 'H11.8', '遠野市', 'https://www.michi-no-eki.jp/stations/views/18943', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(176, '岩手県', 'さんりく', '第16回', 'H12.8', '大船渡市', 'https://www.michi-no-eki.jp/stations/views/18944', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(177, '岩手県', '錦秋湖', '第16回', 'H12.8', '和賀郡西和賀町', 'https://www.michi-no-eki.jp/stations/views/18945', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(178, '岩手県', 'くずまき高原', '第16回', 'H12.8', '岩手郡葛巻町', 'https://www.michi-no-eki.jp/stations/views/18946', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(179, '岩手県', '石神の丘', '第17回', 'H13.8', '岩手郡岩手町', 'https://www.michi-no-eki.jp/stations/views/18947', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(180, '岩手県', '雫石あねっこ', '第17回', 'H13.8', '岩手郡雫石町', 'https://www.michi-no-eki.jp/stations/views/18948', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(181, '岩手県', 'とうわ', '第17回', 'H13.8', '花巻市', 'https://www.michi-no-eki.jp/stations/views/18949', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(182, '岩手県', '厳美渓', '第17回', 'H13.8', '一関市', 'https://www.michi-no-eki.jp/stations/views/18950', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(183, '岩手県', 'おりつめ', '第17回', 'H13.8', '九戸郡九戸村', 'https://www.michi-no-eki.jp/stations/views/18951', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(184, '岩手県', 'かわさき', '第18回', 'H14.8', '一関市', 'https://www.michi-no-eki.jp/stations/views/18952', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(185, '岩手県', 'やまびこ館', '第20回', 'H16.8', '宮古市', 'https://www.michi-no-eki.jp/stations/views/18953', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(186, '岩手県', 'みやこ', '第21回', 'H17.8', '宮古市', 'https://www.michi-no-eki.jp/stations/views/18954', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(187, '岩手県', '三田貝分校', '第24回', 'H19.8', '下閉伊郡岩泉町', 'https://www.michi-no-eki.jp/stations/views/18955', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(188, '岩手県', 'くじ', '第25回', 'H20.4', '久慈市', 'https://www.michi-no-eki.jp/stations/views/18956', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(189, '岩手県', '釜石仙人峠', '第43回', 'H27.4', '釜石市', 'https://www.michi-no-eki.jp/stations/views/19822', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(190, '岩手県', '平泉', '第46回', 'Ｈ28.10', '西磐井郡平泉町', 'https://www.michi-no-eki.jp/stations/views/19876', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(191, '岩手県', 'むろね', '第48回', 'Ｈ29.9', '一関市', 'https://www.michi-no-eki.jp/stations/views/19900', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(192, '岩手県', 'はなまき西南', '第52回', 'R2.3', '花巻市', 'https://www.michi-no-eki.jp/stations/views/19944', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(193, '岩手県', '青の国ふだい', '第54回', 'R3.3', '下閉伊郡普代村', 'https://www.michi-no-eki.jp/stations/views/19963', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(194, '岩手県', 'いわて北三陸', '第57回', 'R4.8', '久慈市', 'https://www.michi-no-eki.jp/stations/views/21974', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(195, '岩手県', 'だいとう', '第62回', 'R7.1', '一関市', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(196, '岩手県', 'もりおか渋民', '第62回', 'R7.1', '盛岡市', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(197, '岩手県', 'ふなこし', '第62回', 'R7.1', '下閉伊郡山田町', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(198, '宮城県', '七ヶ宿', '第1回', 'H5.4', '刈田郡七ヶ宿町', 'https://www.michi-no-eki.jp/stations/views/18957', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(199, '宮城県', '津山', '第5回', 'H6.4', '登米市', 'https://www.michi-no-eki.jp/stations/views/18958', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(200, '宮城県', '三本木', '第8回', 'H7.4', '大崎市', 'https://www.michi-no-eki.jp/stations/views/18959', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(201, '宮城県', '路田里はなやま', '第8回', 'H7.4', '栗原市', 'https://www.michi-no-eki.jp/stations/views/18960', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(202, '宮城県', '大谷海岸', '第10回', 'H8.4', '気仙沼市', 'https://www.michi-no-eki.jp/stations/views/18961', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(203, '宮城県', 'おおさと', '第10回', 'H8.4', '黒川郡大郷町', 'https://www.michi-no-eki.jp/stations/views/18962', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `roadstations` (`id`, `prefectures`, `Stationname`, `Registrationtimes`, `Registrationdate`, `Location`, `Hpaddress`, `memo`, `address`, `tel`, `businesshours`, `holiday`, `parking`, `access`, `facilities`, `service`, `event`, `product`, `food`, `souvenir`, `onsen`, `campsite`, `experience`, `other`, `image1`, `image2`, `image3`, `image4`, `image5`, `created_at`, `updated_at`) VALUES
(204, '宮城県', '米山', '第14回', 'H10.4', '登米市', 'https://www.michi-no-eki.jp/stations/views/18963', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(205, '宮城県', 'あ・ら・伊達な道の駅', '第16回', 'H12.8', '大崎市', 'https://www.michi-no-eki.jp/stations/views/18964', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(206, '宮城県', '林林館', '第19回', 'H15.8', '登米市', 'https://www.michi-no-eki.jp/stations/views/18965', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(207, '宮城県', '上品の郷', '第20回', 'H16.8', '石巻市', 'https://www.michi-no-eki.jp/stations/views/18966', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(208, '宮城県', 'みなみかた', '第20回', 'H16.8', '登米市', 'https://www.michi-no-eki.jp/stations/views/18967', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(209, '宮城県', '村田', '第33回', 'H22.3', '柴田郡村田町', 'https://www.michi-no-eki.jp/stations/views/18968', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(210, '宮城県', '三滝堂', '第44回', 'Ｈ27.11', '登米市', 'https://www.michi-no-eki.jp/stations/views/19842', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(211, '宮城県', 'おおさき', '第50回', 'H31.3', '大崎市', 'https://www.michi-no-eki.jp/stations/views/19935', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(212, '宮城県', 'かくだ', '第50回', 'H31.3', '角田市', 'https://www.michi-no-eki.jp/stations/views/19929', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(213, '宮城県', 'おながわ', '第54回', 'R3.3', '牡鹿郡女川町', 'https://www.michi-no-eki.jp/stations/views/19965', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(214, '宮城県', 'さんさん南三陸', '第54回', 'R3.3', '本吉郡南三陸町', 'https://www.michi-no-eki.jp/stations/views/19966', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(215, '宮城県', '硯上の里おがつ', '第54回', 'R3.3', '石巻市', 'https://www.michi-no-eki.jp/stations/views/19964', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(216, '宮城県', '東松島', '第61回', 'R6.8', '東松島市', 'https://www.michi-no-eki.jp/stations/views/22523', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(217, '秋田県', 'たかのす', '第1回', 'H5.4', '北秋田市', 'https://www.michi-no-eki.jp/stations/views/18969', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(218, '秋田県', 'ふたつい', '第5回', 'H6.4', '能代市', 'https://www.michi-no-eki.jp/stations/views/18970', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(219, '秋田県', 'にしめ', '第8回', 'H7.4', '由利本荘市', 'https://www.michi-no-eki.jp/stations/views/18971', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(220, '秋田県', 'やたて峠', '第8回', 'H7.4', '大館市', 'https://www.michi-no-eki.jp/stations/views/18972', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(221, '秋田県', 'はちもり', '第8回', 'H7.4', '山本郡八峰町', 'https://www.michi-no-eki.jp/stations/views/18973', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(222, '秋田県', 'かづの', '第8回', 'H7.4', '鹿角市', 'https://www.michi-no-eki.jp/stations/views/18974', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(223, '秋田県', 'かみおか', '第10回', 'H8.4', '大仙市', 'https://www.michi-no-eki.jp/stations/views/18975', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(224, '秋田県', 'ことおか', '第10回', 'H8.4', '山本郡三種町', 'https://www.michi-no-eki.jp/stations/views/18976', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(225, '秋田県', '東由利', '第10回', 'H8.4', '由利本荘市', 'https://www.michi-no-eki.jp/stations/views/18977', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(226, '秋田県', 'かみこあに', '第10回', 'H8.4', '北秋田郡上小阿仁村', 'https://www.michi-no-eki.jp/stations/views/18978', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(227, '秋田県', '象潟', '第12回', 'H9.4', 'にかほ市', 'https://www.michi-no-eki.jp/stations/views/18979', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(228, '秋田県', 'なかせん', '第12回', 'H9.4', '大仙市', 'https://www.michi-no-eki.jp/stations/views/18980', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(229, '秋田県', 'おがち', '第14回', 'H10.4', '湯沢市', 'https://www.michi-no-eki.jp/stations/views/18981', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(230, '秋田県', 'てんのう', '第14回', 'H10.4', '潟上市', 'https://www.michi-no-eki.jp/stations/views/18982', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(231, '秋田県', '岩城', '第15回', 'H11.8', '由利本荘市', 'https://www.michi-no-eki.jp/stations/views/18983', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(232, '秋田県', 'しょうわ', '第15回', 'H11.8', '潟上市', 'https://www.michi-no-eki.jp/stations/views/18984', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(233, '秋田県', 'みねはま', '第15回', 'H11.8', '山本郡八峰町', 'https://www.michi-no-eki.jp/stations/views/18985', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(234, '秋田県', 'さんない', '第15回', 'H11.8', '横手市', 'https://www.michi-no-eki.jp/stations/views/18986', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(235, '秋田県', 'おおうち', '第16回', 'H12.8', '由利本荘市', 'https://www.michi-no-eki.jp/stations/views/18987', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(236, '秋田県', 'あに', '第16回', 'H12.8', '北秋田市', 'https://www.michi-no-eki.jp/stations/views/18988', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(237, '秋田県', 'ひない', '第17回', 'H13.8', '大館市', 'https://www.michi-no-eki.jp/stations/views/18989', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(238, '秋田県', '五城目', '第18回', 'H14.8', '南秋田郡五城目町', 'https://www.michi-no-eki.jp/stations/views/18990', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(239, '秋田県', '清水の里・鳥海郷', '第20回', 'H16.8', '由利本荘市', 'https://www.michi-no-eki.jp/stations/views/18991', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(240, '秋田県', '美郷', '第20回', 'H16.8', '仙北郡美郷町', 'https://www.michi-no-eki.jp/stations/views/18992', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(241, '秋田県', '協和', '第20回', 'H16.8', '大仙市', 'https://www.michi-no-eki.jp/stations/views/18993', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(242, '秋田県', '十文字', '第24回', 'H19.8', '横手市', 'https://www.michi-no-eki.jp/stations/views/18994', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(243, '秋田県', 'おおがた', '第27回', 'H20.5', '南秋田郡大潟村', 'https://www.michi-no-eki.jp/stations/views/18995', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(244, '秋田県', 'あきた港', '第33回', 'H22.3', '秋田市', 'https://www.michi-no-eki.jp/stations/views/18996', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(245, '秋田県', 'こさか七滝', '第33回', 'H22.3', '鹿角郡小坂町', 'https://www.michi-no-eki.jp/stations/views/18997', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(246, '秋田県', '大館能代空港', '第34回', 'H22.8', '北秋田市', 'https://www.michi-no-eki.jp/stations/views/18998', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(247, '秋田県', 'うご', '第45回', 'Ｈ28.4', '雄勝郡羽後町', 'https://www.michi-no-eki.jp/stations/views/19860', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(248, '秋田県', 'おおゆ', '第48回', 'Ｈ29.9', '鹿角市', 'https://www.michi-no-eki.jp/stations/views/19901', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(249, '秋田県', 'おが', '第49回', 'H30.4', '男鹿市', 'https://www.michi-no-eki.jp/stations/views/19915', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(250, '秋田県', '十和田湖', '第60回', 'R6.2', '鹿角郡小坂町', 'https://www.michi-no-eki.jp/stations/views/22370', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(251, '山形県', '月山', '第1回', 'H5.4', '鶴岡市', 'https://www.michi-no-eki.jp/stations/views/18999', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(252, '山形県', '河北', '第1回', 'H5.4', '西村山郡河北町', 'https://www.michi-no-eki.jp/stations/views/19000', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(253, '山形県', '寒河江', '第1回', 'H5.4', '寒河江市', 'https://www.michi-no-eki.jp/stations/views/19001', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(254, '山形県', 'あつみ', '第1回', 'H5.4', '鶴岡市', 'https://www.michi-no-eki.jp/stations/views/19002', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(255, '山形県', 'にしかわ', '第8回', 'H7.4', '西村山郡西川町', 'https://www.michi-no-eki.jp/stations/views/19003', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(256, '山形県', 'いいで', '第10回', 'H8.4', '西置賜郡飯豊町', 'https://www.michi-no-eki.jp/stations/views/19004', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(257, '山形県', 'むらやま', '第12回', 'H9.4', '村山市', 'https://www.michi-no-eki.jp/stations/views/19005', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(258, '山形県', 'とざわ', '第12回', 'H9.4', '最上郡戸沢村', 'https://www.michi-no-eki.jp/stations/views/19006', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(259, '山形県', '鳥海', '第12回', 'H9.4', '飽海郡遊佐町', 'https://www.michi-no-eki.jp/stations/views/19007', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(260, '山形県', '田沢', '第12回', 'H9.4', '米沢市', 'https://www.michi-no-eki.jp/stations/views/19008', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(261, '山形県', '白い森おぐに', '第14回', 'H10.4', '西置賜郡小国町', 'https://www.michi-no-eki.jp/stations/views/19009', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(262, '山形県', 'おおえ', '第14回', 'H10.4', '西村山郡大江町', 'https://www.michi-no-eki.jp/stations/views/19010', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(263, '山形県', '庄内みかわ', '第15回', 'H11.8', '東田川郡三川町', 'https://www.michi-no-eki.jp/stations/views/19011', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(264, '山形県', 'たかはた', '第16回', 'H12.8', '東置賜郡高畠町', 'https://www.michi-no-eki.jp/stations/views/19012', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(265, '山形県', '天童温泉', '第20回', 'H16.8', '天童市', 'https://www.michi-no-eki.jp/stations/views/19013', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(266, '山形県', '尾花沢', '第23回', 'H19.3', '尾花沢市', 'https://www.michi-no-eki.jp/stations/views/19014', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(267, '山形県', '白鷹ヤナ公園', '第23回', 'H19.3', '西置賜郡白鷹町', 'https://www.michi-no-eki.jp/stations/views/19015', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(268, '山形県', 'あさひまち', '第43回', 'H27.4', '西村山郡朝日町', 'https://www.michi-no-eki.jp/stations/views/19823', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(269, '山形県', 'しょうない', '第45回', 'Ｈ28.4', '東田川郡庄内町', 'https://www.michi-no-eki.jp/stations/views/19861', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(270, '山形県', '川のみなと長井', '第46回', 'Ｈ28.10', '長井市', 'https://www.michi-no-eki.jp/stations/views/19878', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(271, '山形県', '米沢', '第48回', 'Ｈ29.9', '米沢市', 'https://www.michi-no-eki.jp/stations/views/19902', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(272, '山形県', 'やまがた蔵王', '第59回', 'R5.8', '山形市', 'https://www.michi-no-eki.jp/stations/views/22266', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(273, '山形県', 'もがみ', '第59回', 'R5.8', '最上町', 'https://www.michi-no-eki.jp/stations/views/22267', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(274, '山形県', '新庄エコロジーガーデン原蚕の杜', '第62回', 'R7.1', '新庄市', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(275, '福島県', 'つちゆ', '第1回', 'H5.4', '福島市', 'https://www.michi-no-eki.jp/stations/views/19016', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(276, '福島県', '川俣', '第5回', 'H6.4', '伊達郡川俣町', 'https://www.michi-no-eki.jp/stations/views/19017', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(277, '福島県', 'たじま', '第8回', 'H7.4', '南会津郡南会津町', 'https://www.michi-no-eki.jp/stations/views/19018', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(278, '福島県', '安達', '第10回', 'H8.4', '二本松市', 'https://www.michi-no-eki.jp/stations/views/19019', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(279, '福島県', '喜多の郷', '第12回', 'H9.4', '喜多方市', 'https://www.michi-no-eki.jp/stations/views/19020', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(280, '福島県', '裏磐梯', '第12回', 'H9.4', '耶麻郡北塩原村', 'https://www.michi-no-eki.jp/stations/views/19021', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(281, '福島県', 'ならは', '第16回', 'H12.8', '双葉郡楢葉町', 'https://www.michi-no-eki.jp/stations/views/19022', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(282, '福島県', 'そうま', '第18回', 'H14.8', '相馬市', 'https://www.michi-no-eki.jp/stations/views/19023', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(283, '福島県', 'はなわ', '第18回', 'H14.8', '東白川郡塙町', 'https://www.michi-no-eki.jp/stations/views/19024', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(284, '福島県', '会津柳津', '第18回', 'H14.8', '河沼郡柳津町', 'https://www.michi-no-eki.jp/stations/views/19025', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(285, '福島県', 'ふくしま東和', '第20回', 'H16.8', '二本松市', 'https://www.michi-no-eki.jp/stations/views/19026', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(286, '福島県', 'にしあいづ', '第20回', 'H16.8', '耶麻郡西会津町', 'https://www.michi-no-eki.jp/stations/views/19027', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(287, '福島県', '尾瀬街道みしま宿', '第22回', 'H18.8', '大沼郡三島町', 'https://www.michi-no-eki.jp/stations/views/19028', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(288, '福島県', 'たまかわ', '第22回', 'H18.8', '石川郡玉川村', 'https://www.michi-no-eki.jp/stations/views/19029', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(289, '福島県', '羽鳥湖高原', '第23回', 'H19.3', '岩瀬郡天栄村', 'https://www.michi-no-eki.jp/stations/views/19030', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(290, '福島県', '南相馬', '第24回', 'H19.8', '南相馬市', 'https://www.michi-no-eki.jp/stations/views/19031', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(291, '福島県', 'しもごう', '第30回', 'H21.3', '南会津郡下郷町', 'https://www.michi-no-eki.jp/stations/views/19032', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(292, '福島県', 'ひらた', '第31回', 'H21.6', '石川郡平田村', 'https://www.michi-no-eki.jp/stations/views/19033', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(293, '福島県', 'よつくら港', '第32回', 'H21.7', 'いわき市', 'https://www.michi-no-eki.jp/stations/views/19034', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(294, '福島県', 'ばんだい', '第32回', 'H21.7', '耶麻郡磐梯町', 'https://www.michi-no-eki.jp/stations/views/19035', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(295, '福島県', 'ふるどの', '第33回', 'H22.3', '石川郡古殿町', 'https://www.michi-no-eki.jp/stations/views/19036', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(296, '福島県', '番屋', '第34回', 'H22.8', '南会津郡南会津町', 'https://www.michi-no-eki.jp/stations/views/19037', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(297, '福島県', '季の里天栄', '第35回', 'H23.3', '岩瀬郡天栄村', 'https://www.michi-no-eki.jp/stations/views/19038', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(298, '福島県', 'きらら２８９', '第37回', 'H24.3', '南会津郡南会津町', 'https://www.michi-no-eki.jp/stations/views/19039', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(299, '福島県', '奥会津かねやま', '第39回', 'H25.3', '大沼郡金山町', 'https://www.michi-no-eki.jp/stations/views/19040', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(300, '福島県', 'さくらの郷', '第39回', 'H25.3', '二本松市', 'https://www.michi-no-eki.jp/stations/views/19041', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(301, '福島県', 'あいづ　湯川・会津坂下', '第41回', 'H26.4', '河沼郡湯川村', 'https://www.michi-no-eki.jp/stations/views/19042', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(302, '福島県', 'からむし織の里しょうわ', '第41回', 'H26.4', '大沼郡昭和村', 'https://www.michi-no-eki.jp/stations/views/19043', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(303, '福島県', '猪苗代', '第45回', 'Ｈ28.4', '耶麻郡猪苗代町', 'https://www.michi-no-eki.jp/stations/views/19862', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(304, '福島県', '国見　あつかしの郷', '第46回', 'Ｈ28.10', '伊達郡国見町', 'https://www.michi-no-eki.jp/stations/views/19877', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(305, '福島県', 'いいたて村の道の駅までい館', '第47回', 'H29.4', '相馬郡飯舘村', 'https://www.michi-no-eki.jp/stations/views/19890', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(306, '福島県', '尾瀬檜枝岐', '第47回', 'H29.4', '南会津郡檜枝岐村', 'https://www.michi-no-eki.jp/stations/views/19891', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(307, '福島県', '伊達の郷りょうぜん', '第48回', 'H29.9', '伊達市', 'https://www.michi-no-eki.jp/stations/views/19903', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(308, '福島県', 'なみえ', '第52回', 'R2.3', '双葉郡浪江町', 'https://www.michi-no-eki.jp/stations/views/19945', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(309, '福島県', 'ふくしま', '第55回', 'R3.6', '福島市', 'https://www.michi-no-eki.jp/stations/views/19971', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(310, '福島県', 'いわき・ら・ら・ミュウ', '第62回', 'R7.1', 'いわき市', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(311, '茨城県', 'かつら', '第1回', 'H5.4', '東茨城郡城里町', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000023.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(312, '茨城県', 'みわ', '第7回', 'H7.1', '常陸大宮市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000054.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(313, '茨城県', 'さとみ', '第8回', 'H7.4', '常陸太田市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000055.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(314, '茨城県', 'さかい', '第10回', 'H8.4', '猿島郡境町', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000056.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(315, '茨城県', '奥久慈だいご', '第14回', 'H10.4', '久慈郡大子町', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000100.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(316, '茨城県', 'しもつま', '第15回', 'H11.8', '下妻市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000068.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(317, '茨城県', 'たまつくり', '第16回', 'H12.8', '行方市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000059.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(318, '茨城県', 'いたこ', '第17回', 'H13.8', '潮来市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000060.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(319, '茨城県', 'ごか', '第20回', 'H16.8', '猿島郡五霞町', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000063.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(320, '茨城県', 'まくらがの里　こが', '第39回', 'H25.3', '古河市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000064.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(321, '茨城県', '日立おさかなセンター', '第41回', 'H26.4', '日立市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000065.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(322, '茨城県', '常陸大宮', '第44回', 'Ｈ27.11', '常陸大宮市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000066.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(323, '茨城県', 'ひたちおおた', '第44回', 'Ｈ27.11', '常陸太田市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000101.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(324, '茨城県', 'グランテラス筑西', '第51回', 'R1.6', '筑西市', 'http://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000337.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(325, '茨城県', 'かさま', '第55回', 'R3.6', '笠間市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000034.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(326, '茨城県', '常総', '第57回', 'R4.8', '常総市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000356.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(327, '栃木県', 'もてぎ', '第10回', 'H8.4', '芳賀郡茂木町', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000071.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(328, '栃木県', 'にのみや', '第12回', 'H9.4', '真岡市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000072.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(329, '栃木県', '湯の香しおばら', '第12回', 'H9.4', '那須塩原市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000057.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(330, '栃木県', '那須高原友愛の森', '第12回', 'H9.4', '那須郡那須町', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000058.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(331, '栃木県', '明治の森・黒磯', '第12回', 'H9.4', '那須塩原市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000102.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(332, '栃木県', 'ばとう', '第14回', 'H10.4', '那須郡那珂川町', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000103.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(333, '栃木県', '東山道伊王野', '第15回', 'H11.8', '那須郡那須町', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000104.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(334, '栃木県', 'きつれがわ', '第16回', 'H12.8', 'さくら市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000105.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(335, '栃木県', 'どまんなか　たぬま', '第17回', 'H13.8', '佐野市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000050.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(336, '栃木県', 'はが', '第17回', 'H13.8', '芳賀郡芳賀町', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000044.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(337, '栃木県', '那須与一の郷', '第19回', 'H15.8', '大田原市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000042.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(338, '栃木県', '那須野が原博物館', '第20回', 'H16.8', '那須塩原市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000046.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(339, '栃木県', 'みかも', '第20回', 'H16.8', '栃木市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000048.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(340, '栃木県', '思川', '第21回', 'H17.8', '小山市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000047.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(341, '栃木県', '湯西川', '第22回', 'H18.8', '日光市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000076.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(342, '栃木県', 'みぶ', '第32回', 'H21.7', '下都賀郡壬生町', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000108.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(343, '栃木県', 'にしかた', '第32回', 'H21.7', '栃木市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000109.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(344, '栃木県', 'しもつけ', '第34回', 'H22.8', '下野市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000110.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(345, '栃木県', 'やいた', '第34回', 'H22.8', '矢板市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000111.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(346, '栃木県', '湧水の郷しおや', '第37回', 'H24.3', '塩谷郡塩谷町', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000112.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(347, '栃木県', 'うつのみや　ろまんちっく村', '第37回', 'H24.3', '宇都宮市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000113.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(348, '栃木県', 'サシバの里いちかい', '第41回', 'H26.4', '芳賀郡市貝町', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000114.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(349, '栃木県', '日光', '第43回', 'H27.4', '日光市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000115.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(350, '栃木県', 'ましこ', '第45回', 'Ｈ28.4', '芳賀郡益子町', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000129.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(351, '栃木県', 'たかねざわ　元気あっぷむら', '第51回', 'R1.6', '塩谷郡高根沢町', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000033.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(352, '群馬県', '上野', '第6回', 'H6.8', '多野郡上野村', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000168.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(353, '群馬県', 'ぐりーんふらわー牧場・大胡', '第8回', 'H7.4', '前橋市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000169.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(354, '群馬県', '六合', '第10回', 'H8.4', '吾妻郡中之条町', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000170.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(355, '群馬県', 'おのこ', '第10回', 'H8.4', '渋川市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000171.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(356, '群馬県', '上州おにし', '第10回', 'H8.4', '藤岡市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000172.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(357, '群馬県', '川場田園プラザ', '第10回', 'H8.4', '利根郡川場村', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000173.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(358, '群馬県', 'みなかみ水紀行館', '第11回', 'H8.8', '利根郡みなかみ町', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000174.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(359, '群馬県', '白沢', '第12回', 'H9.4', '沼田市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000175.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(360, '群馬県', '草津運動茶屋公園', '第14回', 'H10.4', '吾妻郡草津町', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000176.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(361, '群馬県', 'くろほね・やまびこ', '第14回', 'H10.4', '桐生市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000177.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(362, '群馬県', 'ららん藤岡', '第15回', 'H11.8', '藤岡市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000178.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(363, '群馬県', 'こもち', '第16回', 'H12.8', '渋川市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000179.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(364, '群馬県', '月夜野矢瀬親水公園', '第16回', 'H12.8', '利根郡みなかみ町', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000180.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(365, '群馬県', 'みょうぎ', '第16回', 'H12.8', '富岡市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000181.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(366, '群馬県', '万葉の里', '第16回', 'H12.8', '多野郡神流町', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000182.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(367, '群馬県', 'しもにた', '第19回', 'H15.8', '甘楽郡下仁田町', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000183.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(368, '群馬県', '富弘美術館', '第21回', 'H17.8', 'みどり市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000184.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(369, '群馬県', 'たくみの里', '第21回', 'H17.8', '利根郡みなかみ町', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000185.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(370, '群馬県', '霊山たけやま', '第28回', 'H20.8', '吾妻郡中之条町', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000186.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(371, '群馬県', 'よしおか温泉', '第33回', 'H22.3', '北群馬郡吉岡町', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000187.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(372, '群馬県', '赤城の恵', '第34回', 'H22.8', '前橋市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000188.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(373, '群馬県', '甘楽', '第35回', 'H23.3', '甘楽郡甘楽町', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000189.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(374, '群馬県', 'あぐりーむ昭和', '第35回', 'H23.3', '利根郡昭和村', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000190.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(375, '群馬県', 'オアシスなんもく', '第35回', 'H23.3', '甘楽郡南牧村', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000191.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(376, '群馬県', 'ふじみ', '第35回', 'H23.3', '前橋市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000192.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(377, '群馬県', 'おおた', '第36回', 'H23.8', '太田市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000193.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(378, '群馬県', '八ッ場ふるさと館', '第39回', 'H25.3', '吾妻郡長野原町', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000194.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(379, '群馬県', '中山盆地', '第40回', 'H25.10', '吾妻郡高山村', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000195.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(380, '群馬県', 'くらぶち小栗の里', '第41回', 'H26.4', '高崎市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000196.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(381, '群馬県', 'あがつま峡', '第42回', 'H26.10', '吾妻郡東吾妻町', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000197.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(382, '群馬県', '玉村宿', '第43回', 'H27.4', '佐波郡玉村町', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000198.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(383, '群馬県', '尾瀬かたしな', '第48回', 'H29.9', '利根郡片品村', 'http://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000199.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(384, '群馬県', 'まえばし赤城', '第57回', 'R4.8', '前橋市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000355.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(385, '埼玉県', 'あらかわ', '第1回', 'H5.4', '秩父市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000200.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(386, '埼玉県', 'おがわまち', '第1回', 'H5.4', '比企郡小川町', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000201.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(387, '埼玉県', '川口・あんぎょう', '第4回', 'H6.3', '川口市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000202.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(388, '埼玉県', '大滝温泉', '第9回', 'H7.8', '秩父市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000203.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(389, '埼玉県', 'おかべ', '第10回', 'H8.4', '深谷市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000204.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(390, '埼玉県', '龍勢会館', '第14回', 'H10.4', '秩父市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000205.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(391, '埼玉県', '童謡のふる里おおとね', '第14回', 'H10.4', '加須市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000206.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(392, '埼玉県', 'はなぞの', '第14回', 'H10.4', '深谷市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000207.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(393, '埼玉県', '両神温泉薬師の湯', '第15回', 'H11.8', '秩父郡小鹿野町', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000208.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(394, '埼玉県', 'かわもと', '第16回', 'H12.8', '深谷市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000209.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(395, '埼玉県', 'めぬま', '第16回', 'H12.8', '熊谷市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000210.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(396, '埼玉県', 'ちちぶ', '第17回', 'H13.8', '秩父市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000211.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(397, '埼玉県', 'アグリパークゆめすぎと', '第18回', 'H14.8', '北葛飾郡杉戸町', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000212.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(398, '埼玉県', '果樹公園あしがくぼ', '第19回', 'H15.8', '秩父郡横瀬町', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000213.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(399, '埼玉県', 'いちごの里　よしみ', '第20回', 'H16.8', '比企郡吉見町', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000214.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(400, '埼玉県', 'かぞわたらせ', '第20回', 'H16.8', '加須市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000215.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(401, '埼玉県', '庄和', '第20回', 'H16.8', '春日部市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000216.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(402, '埼玉県', 'はにゅう', '第24回', 'H19.8', '羽生市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000217.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `roadstations` (`id`, `prefectures`, `Stationname`, `Registrationtimes`, `Registrationdate`, `Location`, `Hpaddress`, `memo`, `address`, `tel`, `businesshours`, `holiday`, `parking`, `access`, `facilities`, `service`, `event`, `product`, `food`, `souvenir`, `onsen`, `campsite`, `experience`, `other`, `image1`, `image2`, `image3`, `image4`, `image5`, `created_at`, `updated_at`) VALUES
(403, '埼玉県', 'みなの', '第38回', 'H24.9', '秩父郡皆野町', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000218.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(404, '埼玉県', '和紙の里ひがしちちぶ', '第46回', 'Ｈ28.10', '秩父郡東秩父村', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000219.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(405, '埼玉県', 'べに花の郷おけがわ', '第61回', 'R6.8', '桶川市', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(406, '千葉県', 'とみうら', '第1回', 'H5.4', '南房総市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000220.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(407, '千葉県', '三芳村', '第2回', 'H5.8', '南房総市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000221.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(408, '千葉県', 'やちよ', '第10回', 'H8.4', '八千代市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000222.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(409, '千葉県', 'きょなん', '第11回', 'H8.8', '安房郡鋸南町', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000223.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(410, '千葉県', '鴨川オーシャンパーク', '第12回', 'H9.4', '鴨川市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000224.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(411, '千葉県', 'ローズマリー公園', '第14回', 'H10.4', '南房総市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000225.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(412, '千葉県', 'ふれあいパーク・きみつ', '第15回', 'H11.8', '君津市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000226.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(413, '千葉県', 'しょうなん', '第16回', 'H12.8', '柏市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000227.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(414, '千葉県', 'たけゆらの里おおたき', '第16回', 'H12.8', '夷隅郡大多喜町', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000228.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(415, '千葉県', '多古', '第17回', 'H13.8', '香取郡多古町', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000229.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(416, '千葉県', 'あずの里いちはら', '第18回', 'H14.8', '市原市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000230.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(417, '千葉県', 'くりもと', '第18回', 'H14.8', '香取市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000231.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(418, '千葉県', 'ちくら・潮風王国', '第18回', 'H14.8', '南房総市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000232.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(419, '千葉県', '富楽里とみやま', '第18回', 'H14.8', '南房総市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000233.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(420, '千葉県', 'おおつの里', '第19回', 'H15.8', '南房総市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000234.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(421, '千葉県', 'オライはすぬま', '第20回', 'H16.8', '山武市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000235.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(422, '千葉県', 'ながら', '第20回', 'H16.8', '長生郡長柄町', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000236.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(423, '千葉県', 'むつざわスマートウェルネスタウン・道の駅・つどいの郷', '第20回', 'H16.8', '長生郡睦沢町', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000342.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(424, '千葉県', '白浜野島崎', '第21回', 'H17.8', '南房総市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000238.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(425, '千葉県', '南房パラダイス', '第22回', 'H18.8', '館山市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000239.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(426, '千葉県', '水の郷さわら', '第33回', 'H22.3', '香取市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000240.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(427, '千葉県', '風和里しばやま', '第36回', 'H23.8', '山武郡芝山町', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000241.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(428, '千葉県', '和田浦　WA・O！', '第38回', 'H24.9', '南房総市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000242.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(429, '千葉県', '発酵の里こうざき', '第42回', 'H26.10', '香取郡神崎町', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000243.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(430, '千葉県', '季楽里あさひ', '第43回', 'H27.4', '旭市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000244.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(431, '千葉県', '保田小学校', '第43回', 'H27.4', '安房郡鋸南町', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000245.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(432, '千葉県', 'みのりの郷東金', '第44回', 'Ｈ27.11', '東金市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000246.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(433, '千葉県', '木更津 うまくたの里', '第47回', 'H29.4', '木更津市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000247.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(434, '千葉県', 'いちかわ', '第48回', 'H29.9', '市川市', 'http://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000248.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(435, '千葉県', 'グリーンファーム館山', '第59回', 'R5.8', '館山市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000361.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(436, '東京都', '八王子滝山', '第21回', 'H17.8', '八王子市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000249.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(437, '神奈川県', '箱根峠', '第8回', 'H7.4', '足柄下郡箱根町', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000140.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(438, '神奈川県', '山北', '第12回', 'H9.4', '足柄上郡山北町', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000144.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(439, '神奈川県', '清川', '第44回', 'Ｈ27.11', '愛甲郡清川村', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000146.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(440, '神奈川県', '足柄・金太郎のふるさと', '第52回', 'R2.3', '南足柄市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000237.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(441, '神奈川県', '湘南ちがさき', '第62回', 'R7.1', '茅ヶ崎市', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(442, '新潟県', '豊栄', '第1回', 'H5.4', '新潟市', 'https://www.hokuriku-michinoeki.jp/contents/station/?sta=000001', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(443, '新潟県', '加治川', '第1回', 'H5.4', '新発田市', 'https://www.hokuriku-michinoeki.jp/contents/station/?sta=000002', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(444, '新潟県', '神林', '第1回', 'H5.4', '村上市', 'https://www.hokuriku-michinoeki.jp/contents/station/?sta=000003', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(445, '新潟県', '朝日', '第1回', 'H5.4', '村上市', 'https://www.hokuriku-michinoeki.jp/contents/station/?sta=000004', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(446, '新潟県', '新潟ふるさと村', '第1回', 'H5.4', '新潟市', 'https://www.hokuriku-michinoeki.jp/contents/station/?sta=000005', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(447, '新潟県', '能生', '第1回', 'H5.4', '糸魚川市', 'https://www.hokuriku-michinoeki.jp/contents/station/?sta=000006', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(448, '新潟県', 'みかわ', '第1回', 'H5.4', '東蒲原郡阿賀町', 'https://www.hokuriku-michinoeki.jp/contents/station/?sta=000007', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(449, '新潟県', '関川', '第1回', 'H5.4', '岩船郡関川村', 'https://www.hokuriku-michinoeki.jp/contents/station/?sta=000008', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(450, '新潟県', 'ちぢみの里おぢや', '第5回', 'H6.4', '小千谷市', 'https://www.hokuriku-michinoeki.jp/contents/station/?sta=000009', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(451, '新潟県', '阿賀の里', '第5回', 'H6.4', '東蒲原郡阿賀町', 'https://www.hokuriku-michinoeki.jp/contents/station/?sta=000010', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(452, '新潟県', '笹川流れ', '第5回', 'H6.4', '村上市', 'https://www.hokuriku-michinoeki.jp/contents/station/?sta=000011', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(453, '新潟県', '越後出雲崎　天領の里', '第5回', 'H6.4', '三島郡出雲崎町', 'https://www.hokuriku-michinoeki.jp/contents/station/?sta=000012', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(454, '新潟県', '胎内', '第5回', 'H6.4', '胎内市', 'https://www.hokuriku-michinoeki.jp/contents/station/?sta=000013', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(455, '新潟県', 'ゆのたに', '第6回', 'H6.8', '魚沼市', 'https://www.hokuriku-michinoeki.jp/contents/station/?sta=000014', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(456, '新潟県', '良寛の里　わしま', '第9回', 'H7.8', '長岡市', 'https://www.hokuriku-michinoeki.jp/contents/station/?sta=000015', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(457, '新潟県', 'まつだいふるさと会館', '第9回', 'H7.8', '十日町市', 'https://www.hokuriku-michinoeki.jp/contents/station/?sta=000016', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(458, '新潟県', '越後市振の関', '第12回', 'H9.4', '糸魚川市', 'https://www.hokuriku-michinoeki.jp/contents/station/?sta=000017', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(459, '新潟県', 'クロス１０十日町', '第12回', 'H9.4', '十日町市', 'https://www.hokuriku-michinoeki.jp/contents/station/?sta=000018', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(460, '新潟県', '漢学の里しただ', '第12回', 'H9.4', '三条市', 'https://www.hokuriku-michinoeki.jp/contents/station/?sta=000019', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(461, '新潟県', '風の丘米山', '第13回', 'H9.10', '柏崎市', 'https://www.hokuriku-michinoeki.jp/contents/station/?sta=000020', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(462, '新潟県', 'いりひろせ', '第13回', 'H9.10', '魚沼市', 'https://www.hokuriku-michinoeki.jp/contents/station/?sta=000021', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(463, '新潟県', '西山ふるさと公苑', '第14回', 'H10.4', '柏崎市', 'https://www.hokuriku-michinoeki.jp/contents/station/?sta=000022', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(464, '新潟県', 'あらい', '第15回', 'H11.8', '妙高市', 'https://www.hokuriku-michinoeki.jp/contents/station/?sta=000023', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(465, '新潟県', 'Ｒ２９０とちお', '第15回', 'H11.8', '長岡市', 'https://www.hokuriku-michinoeki.jp/contents/station/?sta=000024', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(466, '新潟県', 'あいぽーと佐渡', '第15回', 'H11.8', '佐渡市', 'https://www.hokuriku-michinoeki.jp/contents/station/?sta=000025', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(467, '新潟県', '親不知ピアパーク', '第16回', 'H12.8', '糸魚川市', 'https://www.hokuriku-michinoeki.jp/contents/station/?sta=000026', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(468, '新潟県', '瀬替えの郷せんだ', '第16回', 'H12.8', '十日町市', 'https://www.hokuriku-michinoeki.jp/contents/station/?sta=000027', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(469, '新潟県', '雪のふるさと　やすづか', '第17回', 'H13.8', '上越市', 'https://www.hokuriku-michinoeki.jp/contents/station/?sta=000028', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(470, '新潟県', 'じょんのびの里高柳', '第17回', 'H13.8', '柏崎市', 'https://www.hokuriku-michinoeki.jp/contents/station/?sta=000029', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(471, '新潟県', '花夢里にいつ', '第18回', 'H14.8', '新潟市', 'https://www.hokuriku-michinoeki.jp/contents/station/?sta=000030', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(472, '新潟県', '国上', '第18回', 'H14.8', '燕市', 'https://www.hokuriku-michinoeki.jp/contents/station/?sta=000031', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(473, '新潟県', '越後川口', '第19回', 'H15.8', '長岡市', 'https://www.hokuriku-michinoeki.jp/contents/station/?sta=000032', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(474, '新潟県', 'よしかわ杜氏の郷', '第19回', 'H15.8', '上越市', 'https://www.hokuriku-michinoeki.jp/contents/station/?sta=000033', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(475, '新潟県', 'うみてらす名立', '第28回', 'H20.8', '上越市', 'https://www.hokuriku-michinoeki.jp/contents/station/?sta=000034', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(476, '新潟県', '南魚沼', '第37回', 'H24.3', '南魚沼市', 'https://www.hokuriku-michinoeki.jp/contents/station/?sta=000035', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(477, '新潟県', 'パティオにいがた', '第39回', 'H25.3', '見附市', 'https://www.hokuriku-michinoeki.jp/contents/station/?sta=000036', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(478, '新潟県', 'みつまた', '第40回', 'H25.10', '南魚沼郡湯沢町', 'https://www.hokuriku-michinoeki.jp/contents/station/?sta=000037', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(479, '新潟県', '燕三条地場産センター', '第44回', 'Ｈ27.11', '三条市', 'https://www.hokuriku-michinoeki.jp/contents/station/?sta=000038', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(480, '新潟県', '庭園の郷 保内', '第46回', 'Ｈ28.10', '三条市', 'https://www.hokuriku-michinoeki.jp/contents/station/?sta=000077', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(481, '新潟県', 'たがみ', '第52回', 'R2.3', '南蒲原郡田上町', 'https://www.hokuriku-michinoeki.jp/contents/station/?sta=000081', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(482, '新潟県', 'ながおか花火館', '第52回', 'R2.3', '長岡市', 'https://www.hokuriku-michinoeki.jp/contents/station/?sta=000082', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(483, '新潟県', 'あがの', '第56回', 'R4.2', '阿賀野市', 'https://www.hokuriku-michinoeki.jp/contents/station/?sta=000084', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(484, '富山県', '細入', '第1回', 'H5.4', '富山市', 'https://www.hokuriku-michinoeki.jp/contents/station/?sta=000039', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(485, '富山県', '砺波', '第1回', 'H5.4', '砺波市', 'https://www.hokuriku-michinoeki.jp/contents/station/?sta=000040', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(486, '富山県', '上平', '第1回', 'H5.4', '南砺市', 'https://www.hokuriku-michinoeki.jp/contents/station/?sta=000041', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(487, '富山県', '利賀', '第1回', 'H5.4', '南砺市', 'https://www.hokuriku-michinoeki.jp/contents/station/?sta=000042', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(488, '富山県', '井波', '第1回', 'H5.4', '南砺市', 'https://www.hokuriku-michinoeki.jp/contents/station/?sta=000043', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(489, '富山県', '福光', '第8回', 'H7.4', '南砺市', 'https://www.hokuriku-michinoeki.jp/contents/station/?sta=000044', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(490, '富山県', 'たいら', '第11回', 'H8.8', '南砺市', 'https://www.hokuriku-michinoeki.jp/contents/station/?sta=000045', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(491, '富山県', '庄川', '第12回', 'H9.4', '砺波市', 'https://www.hokuriku-michinoeki.jp/contents/station/?sta=000046', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(492, '富山県', 'うなづき', '第12回', 'H9.4', '黒部市', 'https://www.hokuriku-michinoeki.jp/contents/station/?sta=000047', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(493, '富山県', 'カモンパーク新湊', '第14回', 'H10.4', '射水市', 'https://www.hokuriku-michinoeki.jp/contents/station/?sta=000048', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(494, '富山県', 'ウェーブパークなめりかわ', '第14回', 'H10.4', '滑川市', 'https://www.hokuriku-michinoeki.jp/contents/station/?sta=000049', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(495, '富山県', '氷見', '第15回', 'H11.8', '氷見市', 'https://www.hokuriku-michinoeki.jp/contents/station/?sta=000050', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(496, '富山県', '万葉の里　高岡', '第21回', 'H17.8', '高岡市', 'https://www.hokuriku-michinoeki.jp/contents/station/?sta=000051', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(497, '富山県', 'メルヘンおやべ', '第32回', 'H21.7', '小矢部市', 'https://www.hokuriku-michinoeki.jp/contents/station/?sta=000052', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(498, '富山県', '雨晴', '第48回', 'H29.9', '高岡市', 'https://www.hokuriku-michinoeki.jp/contents/station/?sta=000079', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(499, '富山県', 'KOKOくろべ', '第55回', 'R3.6', '黒部市', 'https://www.hokuriku-michinoeki.jp/contents/station/?sta=000083', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(500, '石川県', '千枚田ポケットパーク', '第1回', 'H5.4', '輪島市', 'https://www.hokuriku-michinoeki.jp/contents/station/?sta=000053', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(501, '石川県', '高松', '第1回', 'H5.4', 'かほく市', 'https://www.hokuriku-michinoeki.jp/contents/station/?sta=000054', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(502, '石川県', 'いおり', '第12回', 'H9.4', '七尾市', 'https://www.hokuriku-michinoeki.jp/contents/station/?sta=000055', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(503, '石川県', '桜峠', '第12回', 'H9.4', '鳳珠郡能登町', 'https://www.hokuriku-michinoeki.jp/contents/station/?sta=000056', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(504, '石川県', 'しらやまさん', '第14回', 'H10.4', '能美市', 'https://www.hokuriku-michinoeki.jp/contents/station/?sta=000057', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(505, '石川県', 'なかじまロマン峠', '第15回', 'H11.8', '七尾市', 'https://www.hokuriku-michinoeki.jp/contents/station/?sta=000058', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(506, '石川県', '赤神', '第18回', 'H14.8', '輪島市', 'https://www.hokuriku-michinoeki.jp/contents/station/?sta=000059', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(507, '石川県', 'とぎ海街道', '第18回', 'H14.8', '羽咋郡志賀町', 'https://www.hokuriku-michinoeki.jp/contents/station/?sta=000060', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(508, '石川県', '輪島', '第18回', 'H14.8', '輪島市', 'https://www.hokuriku-michinoeki.jp/contents/station/?sta=000061', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(509, '石川県', 'ころ柿の里しか', '第19回', 'H15.8', '羽咋郡志賀町', 'https://www.hokuriku-michinoeki.jp/contents/station/?sta=000062', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(510, '石川県', '瀬女', '第19回', 'H15.8', '白山市', 'https://www.hokuriku-michinoeki.jp/contents/station/?sta=000063', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(511, '石川県', '一向一揆の里', '第19回', 'H15.8', '白山市', 'https://www.hokuriku-michinoeki.jp/contents/station/?sta=000064', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(512, '石川県', 'のと里山空港', '第19回', 'H15.8', '輪島市', 'https://www.hokuriku-michinoeki.jp/contents/station/?sta=000065', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(513, '石川県', '倶利伽羅　源平の郷', '第20回', 'H16.8', '河北郡津幡町', 'https://www.hokuriku-michinoeki.jp/contents/station/?sta=000066', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(514, '石川県', '山中温泉　ゆけむり健康村', '第20回', 'H16.8', '加賀市', 'https://www.hokuriku-michinoeki.jp/contents/station/?sta=000067', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(515, '石川県', 'のとじま', '第20回', 'H16.8', '七尾市', 'https://www.hokuriku-michinoeki.jp/contents/station/?sta=000068', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(516, '石川県', 'すず塩田村', '第21回', 'H17.8', '珠洲市', 'https://www.hokuriku-michinoeki.jp/contents/station/?sta=000069', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(517, '石川県', '内灘サンセットパーク', '第23回', 'H19.3', '河北郡内灘町', 'https://www.hokuriku-michinoeki.jp/contents/station/?sta=000070', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(518, '石川県', '能登食祭市場', '第30回', 'H21.3', '七尾市', 'https://www.hokuriku-michinoeki.jp/contents/station/?sta=000071', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(519, '石川県', 'こまつ木場潟', '第33回', 'H22.3', '小松市', 'https://www.hokuriku-michinoeki.jp/contents/station/?sta=000072', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(520, '石川県', '狼煙', '第33回', 'H22.3', '珠洲市', 'https://www.hokuriku-michinoeki.jp/contents/station/?sta=000073', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(521, '石川県', 'すずなり', '第33回', 'H22.3', '珠洲市', 'https://www.hokuriku-michinoeki.jp/contents/station/?sta=000074', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(522, '石川県', '織姫の里なかのと', '第40回', 'H25.10', '鹿島郡中能登町', 'https://www.hokuriku-michinoeki.jp/contents/station/?sta=000075', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(523, '石川県', 'あなみず', '第44回', 'Ｈ27.11', '鳳珠郡穴水町', 'https://www.hokuriku-michinoeki.jp/contents/station/?sta=000076', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(524, '石川県', 'のと千里浜', '第46回', 'Ｈ28.10', '羽咋市', 'https://www.hokuriku-michinoeki.jp/contents/station/?sta=000078', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(525, '石川県', 'めぐみ白山', '第48回', 'Ｈ29.9', '白山市', 'https://www.hokuriku-michinoeki.jp/contents/station/?sta=000080', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(526, '福井県', '河野', '第5回', 'H6.4', '南条郡南越前町', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/fukui/kouno.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(527, '福井県', '九頭竜', '第5回', 'H6.4', '大野市', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/fukui/kuzuryu.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(528, '福井県', 'パークイン丹生ヶ丘', '第10回', 'H8.4', '丹生郡越前町', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/fukui/parkinnyugaoka.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(529, '福井県', '名田庄', '第14回', 'H10.4', '大飯郡おおい町', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/fukui/natasyou.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(530, '福井県', 'みくに', '第14回', 'H10.4', '坂井市', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/fukui/mikuni.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(531, '福井県', '若狭熊川宿', '第14回', 'H10.4', '三方上中郡若狭町', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/fukui/wakasakumakawasyuku.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(532, '福井県', 'さかい', '第16回', 'H12.8', '坂井市', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/fukui/sakai.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(533, '福井県', 'シーサイド高浜', '第17回', 'H13.8', '大飯郡高浜町', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/fukui/seasidetakahama.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(534, '福井県', '若狭おばま', '第35回', 'H23.3', '小浜市', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/fukui/wakasaobama.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(535, '福井県', 'うみんぴあ大飯', '第38回', 'H24.9', '大飯郡おおい町', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/fukui/uminpiaooi.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(536, '福井県', '西山公園', '第39回', 'H25.3', '鯖江市', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/fukui/nisiyamakouen.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(537, '福井県', '越前', '第40回', 'H25.10', '丹生郡越前町', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/fukui/echizen.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(538, '福井県', '三方五湖', '第41回', 'H26.4', '三方上中郡若狭町', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/fukui/mikatagoko.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(539, '福井県', '一乗谷あさくら水の駅', '第42回', 'H26.10', '福井市', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/fukui/ichijoudaniasakura.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(540, '福井県', '禅の里', '第44回', 'Ｈ27.11', '吉田郡永平寺町', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/fukui/zennosato.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(541, '福井県', '恐竜渓谷かつやま', '第52回', 'R2.3', '勝山市', 'https://www.kkr.mlit.go.jp/road/michi_no_eki/contents/fukui/kyouryukeikokukatsuyama.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(542, '福井県', '越前おおの荒島の郷', '第54回', 'R3.3', '大野市', 'https://www.kkr.mlit.go.jp/road/michi_no_eki/contents/fukui/echizenonoarashimanosato.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(543, '福井県', '南えちぜん山海里', '第54回', 'R3.3', '南条郡南越前町', 'https://www.kkr.mlit.go.jp/road/michi_no_eki/contents/fukui/minamiechizensankairi.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(544, '福井県', '越前たけふ', '第57回', 'R4.8', '越前市', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(545, '福井県', '蓮如の里あわら', '第58回', 'R5.2', 'あわら市', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(546, '福井県', '若狭美浜はまびより', '第58回', 'R5.2', '三方郡美浜町', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(547, '山梨県', 'とみざわ', '第1回', 'H5.4', '南巨摩郡南部町', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000250.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(548, '山梨県', '甲斐大和', '第7回', 'H7.1', '甲州市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000251.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(549, '山梨県', 'なるさわ', '第7回', 'H7.1', '南都留郡鳴沢村', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000252.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(550, '山梨県', 'みとみ', '第12回', 'H9.4', '山梨市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000253.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(551, '山梨県', 'しもべ', '第12回', 'H9.4', '南巨摩郡身延町', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000254.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(552, '山梨県', 'とよとみ', '第14回', 'H10.4', '中央市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000255.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(553, '山梨県', 'にらさき', '第14回', 'H10.4', '韮崎市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000256.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(554, '山梨県', 'どうし', '第14回', 'H10.4', '南都留郡道志村', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000257.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(555, '山梨県', 'かつやま', '第14回', 'H10.4', '南都留郡富士河口湖町', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000258.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(556, '山梨県', '花かげの郷まきおか', '第15回', 'H11.8', '山梨市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000259.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(557, '山梨県', 'はくしゅう', '第16回', 'H12.8', '北杜市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000260.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(558, '山梨県', '富士吉田', '第18回', 'H14.8', '富士吉田市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000261.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(559, '山梨県', '南きよさと', '第18回', 'H14.8', '北杜市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000262.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(560, '山梨県', 'しらね', '第18回', 'H14.8', '南アルプス市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000263.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(561, '山梨県', 'こぶちさわ', '第20回', 'H16.8', '北杜市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000264.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(562, '山梨県', 'みのぶ', '第21回', 'H17.8', '南巨摩郡身延町', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000265.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(563, '山梨県', 'たばやま', '第28回', 'H20.8', '北都留郡丹波山村', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000266.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(564, '山梨県', '富士川', '第41回', 'H26.4', '南巨摩郡富士川町', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000267.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(565, '山梨県', 'こすげ', '第41回', 'H26.4', '北都留郡小菅村', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000268.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(566, '山梨県', 'つる', '第45回', 'Ｈ28.4', '都留市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000269.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(567, '山梨県', 'なんぶ', '第48回', 'Ｈ29.9', '南巨摩郡南部町', 'http://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000270.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(568, '山梨県', 'にしじま和紙の里かみすきパーク', '第61回', 'R6.8', '南巨摩郡身延町', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(569, '長野県', '信州新町', '第1回', 'H5.4', '長野市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000271.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(570, '長野県', '長野市大岡特産センター', '第1回', 'H5.4', '長野市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000272.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(571, '長野県', '信越さかえ', '第1回', 'H5.4', '下水内郡栄村', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000273.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(572, '長野県', '小坂田公園', '第8回', 'H7.4', '塩尻市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000274.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(573, '長野県', '池田', '第8回', 'H7.4', '北安曇郡池田町', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000275.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(574, '長野県', '中条', '第8回', 'H7.4', '長野市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000276.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(575, '長野県', 'みまき', '第8回', 'H7.4', '東御市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000277.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(576, '長野県', '白馬', '第10回', 'H8.4', '北安曇郡白馬村', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000278.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(577, '長野県', 'ふるさと豊田', '第13回', 'H9.10', '中野市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000279.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(578, '長野県', 'マルメロの駅ながと', '第13回', 'H9.10', '小県郡長和町', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000280.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(579, '長野県', 'ほっとぱ～く・浅科', '第14回', 'H10.4', '佐久市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000281.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(580, '長野県', 'アルプス安曇野　ほりがねの里', '第14回', 'H10.4', '安曇野市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000282.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(581, '長野県', '安曇野松川', '第14回', 'H10.4', '北安曇郡松川村', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000283.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(582, '長野県', '風穴の里', '第14回', 'H10.4', '松本市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000284.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(583, '長野県', '北信州やまのうち', '第14回', 'H10.4', '下高井郡山ノ内町', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000285.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(584, '長野県', '上田　道と川の駅', '第14回', 'H10.4', '上田市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000286.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(585, '長野県', '信州蔦木宿', '第14回', 'H10.4', '諏訪郡富士見町', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000287.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(586, '長野県', 'しなの', '第15回', 'H11.8', '上水内郡信濃町', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000288.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(587, '長野県', '小谷', '第15回', 'H11.8', '北安曇郡小谷村', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000289.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(588, '長野県', 'さかきた', '第16回', 'H12.8', '東筑摩郡筑北村', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000290.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(589, '長野県', 'ぽかぽかランド美麻', '第16回', 'H12.8', '大町市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000291.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(590, '長野県', 'オアシスおぶせ', '第18回', 'H14.8', '上高井郡小布施町', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000292.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(591, '長野県', '雷電くるみの里', '第19回', 'H15.8', '東御市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000293.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(592, '長野県', '花の駅　千曲川', '第21回', 'H17.8', '飯山市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000294.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(593, '長野県', 'あおき', '第21回', 'H17.8', '小県郡青木村', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000295.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(594, '長野県', 'おがわ', '第24回', 'H19.8', '上水内郡小川村', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000296.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(595, '長野県', '美ヶ原高原', '第24回', 'H19.8', '上田市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000297.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `roadstations` (`id`, `prefectures`, `Stationname`, `Registrationtimes`, `Registrationdate`, `Location`, `Hpaddress`, `memo`, `address`, `tel`, `businesshours`, `holiday`, `parking`, `access`, `facilities`, `service`, `event`, `product`, `food`, `souvenir`, `onsen`, `campsite`, `experience`, `other`, `image1`, `image2`, `image3`, `image4`, `image5`, `created_at`, `updated_at`) VALUES
(596, '長野県', '今井　恵みの里', '第32回', 'H21.7', '松本市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000298.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(597, '長野県', 'FARMUS 木島平', '第43回', 'H27.4', '下高井郡木島平村', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000299.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(598, '長野県', 'ヘルシーテラス佐久南', '第46回', 'Ｈ28.10', '佐久市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000300.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(599, '長野県', '女神の里たてしな', '第48回', 'Ｈ29.9', '北佐久郡立科町', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000301.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(600, '長野県', 'いくさかの郷', '第49回', 'H30.4', '東筑摩郡生坂村', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000336.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(601, '長野県', '野沢温泉', '第51回', 'R1.6', '下高井郡野沢温泉村', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000340.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(602, '長野県', 'ビーナスライン蓼科湖', '第52回', 'R2.3', '茅野市', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000352.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(603, '長野県', '和田宿ステーション', '第58回', 'R5.2', '小県郡長和町', 'https://www.ktr.mlit.go.jp/road/chiiki/road_chiiki00000358.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(604, '長野県', '日義木曽駒高原', '第1回', 'H5.4', '木曽郡木曽町', 'https://www.cbr.mlit.go.jp/michinoeki/nagano/nagano01.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(605, '長野県', '大桑', '第1回', 'H5.4', '木曽郡大桑村', 'https://www.cbr.mlit.go.jp/michinoeki/nagano/nagano02.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(606, '長野県', '奈良井木曽の大橋', '第1回', 'H5.4', '塩尻市', 'https://www.cbr.mlit.go.jp/michinoeki/nagano/nagano03.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(607, '長野県', '信州平谷', '第6回', 'H6.8', '下伊那郡平谷村', 'https://www.cbr.mlit.go.jp/michinoeki/nagano/nagano04.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(608, '長野県', '信濃路下條', '第9回', 'H7.8', '下伊那郡下條村', 'https://www.cbr.mlit.go.jp/michinoeki/nagano/nagano05.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(609, '長野県', '南アルプスむら長谷', '第12回', 'H9.4', '伊那市', 'https://www.cbr.mlit.go.jp/michinoeki/nagano/nagano06.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(610, '長野県', '木曽ならかわ', '第15回', 'H11.8', '塩尻市', 'https://www.cbr.mlit.go.jp/michinoeki/nagano/nagano07.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(611, '長野県', '三岳', '第15回', 'H11.8', '木曽郡木曽町', 'https://www.cbr.mlit.go.jp/michinoeki/nagano/nagano08.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(612, '長野県', '信州新野千石平', '第16回', 'H12.8', '下伊那郡阿南町', 'https://www.cbr.mlit.go.jp/michinoeki/nagano/nagano09.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(613, '長野県', '花の里いいじま', '第18回', 'H14.8', '上伊那郡飯島町', 'https://www.cbr.mlit.go.jp/michinoeki/nagano/nagano10.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(614, '長野県', '遠山郷', '第21回', 'H17.8', '飯田市', 'https://www.cbr.mlit.go.jp/michinoeki/nagano/nagano11.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(615, '長野県', '木曽福島', '第34回', 'H22.8', '木曽郡木曽町', 'https://www.cbr.mlit.go.jp/michinoeki/nagano/nagano12.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(616, '長野県', '木曽川源流の里　きそむら', '第34回', 'H22.8', '木曽郡木祖村', 'https://www.cbr.mlit.go.jp/michinoeki/nagano/nagano13.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(617, '長野県', '田切の里', '第45回', 'Ｈ28.4', '上伊那郡飯島町', 'https://www.cbr.mlit.go.jp/michinoeki/nagano/nagano14.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(618, '長野県', '南信州とよおかマルシェ', '第48回', 'Ｈ29.9', '下伊那郡豊丘村', 'https://www.cbr.mlit.go.jp/michinoeki/nagano/nagano15.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(619, '長野県', '大芝高原', '第49回', 'H30.4', '上伊那郡南箕輪村', 'https://www.cbr.mlit.go.jp/michinoeki/nagano/nagano16.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(620, '長野県', '南信州　うるぎ', '第49回', 'H30.4', '下伊那郡売木村', 'https://www.cbr.mlit.go.jp/michinoeki/nagano/nagano17.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(621, '長野県', '歌舞伎の里大鹿', '第49回', 'H30.4', '下伊那郡大鹿村', 'https://www.cbr.mlit.go.jp/michinoeki/nagano/nagano18.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(622, '長野県', '八千穂高原', '第60回', 'R6.2', '南佐久郡佐久穂町', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(623, '岐阜県', '美並', '第1回', 'H5.4', '郡上市', 'https://www.cbr.mlit.go.jp/michinoeki/gifu/gifu01.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(624, '岐阜県', 'パスカル清見', '第1回', 'H5.4', '高山市', 'https://www.cbr.mlit.go.jp/michinoeki/gifu/gifu02.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(625, '岐阜県', '明宝', '第1回', 'H5.4', '郡上市', 'https://www.cbr.mlit.go.jp/michinoeki/gifu/gifu03.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(626, '岐阜県', '花街道付知', '第1回', 'H5.4', '中津川市', 'https://www.cbr.mlit.go.jp/michinoeki/gifu/gifu04.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(627, '岐阜県', '美濃白川', '第1回', 'H5.4', '加茂郡白川町', 'https://www.cbr.mlit.go.jp/michinoeki/gifu/gifu05.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(628, '岐阜県', 'ラステンほらど', '第4回', 'H6.3', '関市', 'https://www.cbr.mlit.go.jp/michinoeki/gifu/gifu06.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(629, '岐阜県', '白山文化の里長滝', '第4回', 'H6.3', '郡上市', 'https://www.cbr.mlit.go.jp/michinoeki/gifu/gifu07.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(630, '岐阜県', '奥飛騨温泉郷上宝', '第5回', 'H6.4', '高山市', 'https://www.cbr.mlit.go.jp/michinoeki/gifu/gifu08.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(631, '岐阜県', '賤母', '第6回', 'H6.8', '中津川市', 'https://www.cbr.mlit.go.jp/michinoeki/gifu/gifu09.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(632, '岐阜県', 'ロック・ガーデン　ひちそう', '第8回', 'H7.4', '加茂郡七宗町', 'https://www.cbr.mlit.go.jp/michinoeki/gifu/gifu10.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(633, '岐阜県', '星のふる里　ふじはし', '第8回', 'H7.4', '揖斐郡揖斐川町', 'https://www.cbr.mlit.go.jp/michinoeki/gifu/gifu11.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(634, '岐阜県', '白川郷', '第8回', 'H7.4', '大野郡白川村', 'https://www.cbr.mlit.go.jp/michinoeki/gifu/gifu12.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(635, '岐阜県', '平成', '第10回', 'H8.4', '関市', 'https://www.cbr.mlit.go.jp/michinoeki/gifu/gifu13.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(636, '岐阜県', 'アルプ飛騨古川', '第10回', 'H8.4', '飛騨市', 'https://www.cbr.mlit.go.jp/michinoeki/gifu/gifu14.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(637, '岐阜県', '飛騨金山ぬく森の里温泉', '第12回', 'H9.4', '下呂市', 'https://www.cbr.mlit.go.jp/michinoeki/gifu/gifu15.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(638, '岐阜県', '上矢作ラ・フォーレ福寿の里', '第12回', 'H9.4', '恵那市', 'https://www.cbr.mlit.go.jp/michinoeki/gifu/gifu16.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(639, '岐阜県', 'モンデウス飛騨位山', '第12回', 'H9.4', '高山市', 'https://www.cbr.mlit.go.jp/michinoeki/gifu/gifu17.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(640, '岐阜県', '南飛騨小坂', '第13回', 'H9.10', '下呂市', 'https://www.cbr.mlit.go.jp/michinoeki/gifu/gifu18.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(641, '岐阜県', '夢さんさん谷汲', '第14回', 'H10.4', '揖斐郡揖斐川町', 'https://www.cbr.mlit.go.jp/michinoeki/gifu/gifu19.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(642, '岐阜県', '土岐美濃焼街道', '第14回', 'H10.4', '土岐市', 'https://www.cbr.mlit.go.jp/michinoeki/gifu/gifu20.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(643, '岐阜県', '富有柿の里いとぬき', '第15回', 'H11.8', '本巣市', 'https://www.cbr.mlit.go.jp/michinoeki/gifu/gifu21.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(644, '岐阜県', 'ななもり清見', '第15回', 'H11.8', '高山市', 'https://www.cbr.mlit.go.jp/michinoeki/gifu/gifu22.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(645, '岐阜県', 'きりら坂下', '第15回', 'H11.8', '中津川市', 'https://www.cbr.mlit.go.jp/michinoeki/gifu/gifu23.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(646, '岐阜県', 'クレール平田', '第15回', 'H11.8', '海津市', 'https://www.cbr.mlit.go.jp/michinoeki/gifu/gifu24.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(647, '岐阜県', '馬瀬　美輝の里', '第15回', 'H11.8', '下呂市', 'https://www.cbr.mlit.go.jp/michinoeki/gifu/gifu25.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(648, '岐阜県', '飛騨街道　なぎさ', '第16回', 'H12.8', '高山市', 'https://www.cbr.mlit.go.jp/michinoeki/gifu/gifu26.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(649, '岐阜県', 'ひだ朝日村', '第16回', 'H12.8', '高山市', 'https://www.cbr.mlit.go.jp/michinoeki/gifu/gifu27.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(650, '岐阜県', 'そばの郷　らっせぃみさと', '第16回', 'H12.8', '恵那市', 'https://www.cbr.mlit.go.jp/michinoeki/gifu/gifu28.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(651, '岐阜県', '織部の里・もとす', '第16回', 'H12.8', '本巣市', 'https://www.cbr.mlit.go.jp/michinoeki/gifu/gifu29.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(652, '岐阜県', '飛騨たかね工房', '第17回', 'H13.8', '高山市', 'https://www.cbr.mlit.go.jp/michinoeki/gifu/gifu30.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(653, '岐阜県', '大日岳', '第17回', 'H13.8', '郡上市', 'https://www.cbr.mlit.go.jp/michinoeki/gifu/gifu31.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(654, '岐阜県', '桜の郷　荘川', '第17回', 'H13.8', '高山市', 'https://www.cbr.mlit.go.jp/michinoeki/gifu/gifu32.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(655, '岐阜県', 'むげ川', '第17回', 'H13.8', '関市', 'https://www.cbr.mlit.go.jp/michinoeki/gifu/gifu33.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(656, '岐阜県', '古今伝授の里やまと', '第17回', 'H13.8', '郡上市', 'https://www.cbr.mlit.go.jp/michinoeki/gifu/gifu34.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(657, '岐阜県', 'みのかも', '第18回', 'H14.8', '美濃加茂市', 'https://www.cbr.mlit.go.jp/michinoeki/gifu/gifu35.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(658, '岐阜県', '茶の里東白川', '第18回', 'H14.8', '加茂郡東白川村', 'https://www.cbr.mlit.go.jp/michinoeki/gifu/gifu36.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(659, '岐阜県', '和良', '第18回', 'H14.8', '郡上市', 'https://www.cbr.mlit.go.jp/michinoeki/gifu/gifu37.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(660, '岐阜県', 'うすずみ桜の里・ねお', '第18回', 'H14.8', '本巣市', 'https://www.cbr.mlit.go.jp/michinoeki/gifu/gifu38.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(661, '岐阜県', '志野・織部', '第19回', 'H15.8', '土岐市', 'https://www.cbr.mlit.go.jp/michinoeki/gifu/gifu39.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(662, '岐阜県', '加子母', '第19回', 'H15.8', '中津川市', 'https://www.cbr.mlit.go.jp/michinoeki/gifu/gifu40.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(663, '岐阜県', '夜叉ヶ池の里さかうち', '第19回', 'H15.8', '揖斐郡揖斐川町', 'https://www.cbr.mlit.go.jp/michinoeki/gifu/gifu41.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(664, '岐阜県', 'おばあちゃん市・山岡', '第19回', 'H15.8', '恵那市', 'https://www.cbr.mlit.go.jp/michinoeki/gifu/gifu42.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(665, '岐阜県', '飛騨古川いぶし', '第19回', 'H15.8', '飛騨市', 'https://www.cbr.mlit.go.jp/michinoeki/gifu/gifu43.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(666, '岐阜県', '月見の里　南濃', '第20回', 'H16.8', '海津市', 'https://www.cbr.mlit.go.jp/michinoeki/gifu/gifu44.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(667, '岐阜県', '柳津', '第20回', 'H16.8', '岐阜市', 'https://www.cbr.mlit.go.jp/michinoeki/gifu/gifu45.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(668, '岐阜県', '五木のやかた・かわうえ', '第21回', 'H17.8', '中津川市', 'https://www.cbr.mlit.go.jp/michinoeki/gifu/gifu46.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(669, '岐阜県', '宙ドーム・神岡', '第21回', 'H17.8', '飛騨市', 'https://www.cbr.mlit.go.jp/michinoeki/gifu/gifu47.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(670, '岐阜県', '白尾ふれあいパーク', '第21回', 'H17.8', '郡上市', 'https://www.cbr.mlit.go.jp/michinoeki/gifu/gifu48.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(671, '岐阜県', '美濃にわか茶屋', '第24回', 'H19.8', '美濃市', 'https://www.cbr.mlit.go.jp/michinoeki/gifu/gifu49.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(672, '岐阜県', '飛騨白山', '第26回', 'H20.4', '大野郡白川村', 'https://www.cbr.mlit.go.jp/michinoeki/gifu/gifu50.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(673, '岐阜県', '半布里の郷　とみか', '第32回', 'H21.7', '加茂郡富加町', 'https://www.cbr.mlit.go.jp/michinoeki/gifu/gifu51.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(674, '岐阜県', '可児ッテ「ＣＡＮＩＴＴＥ」', '第34回', 'H22.8', '可児市', 'https://www.cbr.mlit.go.jp/michinoeki/gifu/gifu52.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(675, '岐阜県', '池田温泉', '第35回', 'H23.3', '揖斐郡池田町', 'https://www.cbr.mlit.go.jp/michinoeki/gifu/gifu53.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(676, '岐阜県', '清流白川　クオーレの里', '第38回', 'H24.9', '加茂郡白川町', 'https://www.cbr.mlit.go.jp/michinoeki/gifu/gifu54.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(677, '岐阜県', '清流の里しろとり', '第45回', 'Ｈ28.4', '郡上市', 'https://www.cbr.mlit.go.jp/michinoeki/gifu/gifu55.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(678, '岐阜県', 'パレットピアおおの', '第47回', 'H29.4', '揖斐郡大野町', 'https://www.cbr.mlit.go.jp/michinoeki/gifu/gifu56.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(679, '静岡県', '富士', '第1回', 'H5.4', '富士市', 'https://www.cbr.mlit.go.jp/michinoeki/shizuoka/shizuoka01.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(680, '静岡県', 'くんま水車の里', '第8回', 'H7.4', '浜松市', 'https://www.cbr.mlit.go.jp/michinoeki/shizuoka/shizuoka02.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(681, '静岡県', '花の三聖苑伊豆松崎', '第9回', 'H7.8', '賀茂郡松崎町', 'https://www.cbr.mlit.go.jp/michinoeki/shizuoka/shizuoka03.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(682, '静岡県', '宇津ノ谷峠', '第14回', 'H10.4', '静岡市・藤枝市', '静岡側 ： https://www.cbr.mlit.go.jp/michinoeki/shizuoka/shizuoka04_1.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(683, '藤枝側 ： https://www.cbr.mlit.go.jp/michinoeki/shizuoka/shizuoka04_2.html', '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(684, '静岡県', 'いっぷく処横川', '第14回', 'H10.4', '浜松市', 'https://www.cbr.mlit.go.jp/michinoeki/shizuoka/shizuoka05.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(685, '静岡県', 'フォーレなかかわね茶茗舘', '第14回', 'H10.4', '榛原郡川根本町', 'https://www.cbr.mlit.go.jp/michinoeki/shizuoka/shizuoka06.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(686, '静岡県', '天城越え', '第14回', 'H10.4', '伊豆市', 'https://www.cbr.mlit.go.jp/michinoeki/shizuoka/shizuoka07.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(687, '静岡県', '奥大井音戯の郷', '第14回', 'H10.4', '榛原郡川根本町', 'https://www.cbr.mlit.go.jp/michinoeki/shizuoka/shizuoka08.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(688, '静岡県', '朝霧高原', '第15回', 'H11.8', '富士宮市', 'https://www.cbr.mlit.go.jp/michinoeki/shizuoka/shizuoka09.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(689, '静岡県', '川根温泉', '第15回', 'H11.8', '島田市', 'https://www.cbr.mlit.go.jp/michinoeki/shizuoka/shizuoka10.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(690, '静岡県', '富士川楽座', '第15回', 'H11.8', '富士市', 'https://www.cbr.mlit.go.jp/michinoeki/shizuoka/shizuoka11.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(691, '静岡県', '玉露の里', '第15回', 'H11.8', '藤枝市', 'https://www.cbr.mlit.go.jp/michinoeki/shizuoka/shizuoka12.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(692, '静岡県', '天竜相津　花桃の里', '第16回', 'H12.8', '浜松市', 'https://www.cbr.mlit.go.jp/michinoeki/shizuoka/shizuoka13.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(693, '静岡県', '伊東マリンタウン', '第18回', 'H14.8', '伊東市', 'https://www.cbr.mlit.go.jp/michinoeki/shizuoka/shizuoka14.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(694, '静岡県', '開国下田みなと', '第19回', 'H15.8', '下田市', 'https://www.cbr.mlit.go.jp/michinoeki/shizuoka/shizuoka15.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(695, '静岡県', '掛川', '第20回', 'H16.8', '掛川市', 'https://www.cbr.mlit.go.jp/michinoeki/shizuoka/shizuoka16.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(696, '静岡県', 'ふじおやま', '第20回', 'H16.8', '駿東郡小山町', 'https://www.cbr.mlit.go.jp/michinoeki/shizuoka/shizuoka17.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(697, '静岡県', '潮見坂', '第21回', 'H17.8', '湖西市', 'https://www.cbr.mlit.go.jp/michinoeki/shizuoka/shizuoka18.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(698, '静岡県', '伊豆のへそ', '第21回', 'H17.8', '伊豆の国市', 'https://www.cbr.mlit.go.jp/michinoeki/shizuoka/shizuoka19.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(699, '静岡県', '下賀茂温泉　湯の花', '第32回', 'H21.7', '賀茂郡南伊豆町', 'https://www.cbr.mlit.go.jp/michinoeki/shizuoka/shizuoka20.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(700, '静岡県', 'すばしり', '第34回', 'H22.8', '駿東郡小山町', 'https://www.cbr.mlit.go.jp/michinoeki/shizuoka/shizuoka21.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(701, '静岡県', '風のマルシェ　御前崎', '第40回', 'H25.10', '御前崎市', 'https://www.cbr.mlit.go.jp/michinoeki/shizuoka/shizuoka22.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(702, '静岡県', 'くるら戸田', '第42回', 'H26.10', '沼津市', 'https://www.cbr.mlit.go.jp/michinoeki/shizuoka/shizuoka23.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(703, '静岡県', '伊豆ゲートウェイ函南', '第46回', 'Ｈ28.10', '田方郡函南町', 'https://www.cbr.mlit.go.jp/michinoeki/shizuoka/shizuoka24.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(704, '静岡県', '伊豆月ケ瀬', '第51回', 'R1.6', '伊豆市', 'https://www.cbr.mlit.go.jp/michinoeki/shizuoka/shizuoka25.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(705, '静岡県', 'そらっと牧之原', '第62回', 'R7.1', '牧之原', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(706, '愛知県', '豊根グリーンポート宮嶋', '第1回', 'H5.4', '北設楽郡豊根村', 'https://www.cbr.mlit.go.jp/michinoeki/aichi/aichi01.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(707, '愛知県', '鳳来三河三石', '第1回', 'H5.4', '新城市', 'https://www.cbr.mlit.go.jp/michinoeki/aichi/aichi02.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(708, '愛知県', '田原めっくんはうす', '第1回', 'H5.4', '田原市', 'https://www.cbr.mlit.go.jp/michinoeki/aichi/aichi03.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(709, '愛知県', '伊良湖クリスタルポルト', '第6回', 'H6.8', '田原市', 'https://www.cbr.mlit.go.jp/michinoeki/aichi/aichi04.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(710, '愛知県', 'つぐ高原グリーンパーク', '第6回', 'H6.8', '北設楽郡設楽町', 'https://www.cbr.mlit.go.jp/michinoeki/aichi/aichi05.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(711, '愛知県', 'どんぐりの里　いなぶ', '第14回', 'H10.4', '豊田市', 'https://www.cbr.mlit.go.jp/michinoeki/aichi/aichi06.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(712, '愛知県', 'アグリステーションなぐら', '第15回', 'H11.8', '北設楽郡設楽町', 'https://www.cbr.mlit.go.jp/michinoeki/aichi/aichi07.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(713, '愛知県', 'デンパーク安城', '第16回', 'H12.8', '安城市', 'https://www.cbr.mlit.go.jp/michinoeki/aichi/aichi08.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(714, '愛知県', 'つくで手作り村', '第17回', 'H13.8', '新城市', 'https://www.cbr.mlit.go.jp/michinoeki/aichi/aichi09.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(715, '愛知県', '立田ふれあいの里', '第21回', 'H17.8', '愛西市', 'https://www.cbr.mlit.go.jp/michinoeki/aichi/aichi10.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(716, '愛知県', 'あかばねロコステーション', '第30回', 'H21.3', '田原市', 'https://www.cbr.mlit.go.jp/michinoeki/aichi/aichi11.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(717, '愛知県', '筆柿の里・幸田', '第30回', 'H21.3', '額田郡幸田町', 'https://www.cbr.mlit.go.jp/michinoeki/aichi/aichi12.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(718, '愛知県', 'にしお岡ノ山', '第32回', 'H21.7', '西尾市', 'https://www.cbr.mlit.go.jp/michinoeki/aichi/aichi13.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(719, '愛知県', '瀬戸しなの', '第34回', 'H22.8', '瀬戸市', 'https://www.cbr.mlit.go.jp/michinoeki/aichi/aichi14.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(720, '愛知県', '藤川宿', '第38回', 'H24.9', '岡崎市', 'https://www.cbr.mlit.go.jp/michinoeki/aichi/aichi15.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(721, '愛知県', 'もっくる新城', '第42回', 'H26.10', '新城市', 'https://www.cbr.mlit.go.jp/michinoeki/aichi/aichi16.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(722, '愛知県', 'とよはし', '第50回', 'H31.3', '豊橋市', 'https://www.cbr.mlit.go.jp/michinoeki/aichi/aichi17.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(723, '愛知県', 'したら', '第53回', 'R2.7', '北設楽郡設楽町', 'https://www.cbr.mlit.go.jp/michinoeki/aichi/aichi18.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(724, '愛知県', 'マチテラス日進', '第61回', 'R6.8', '日進市', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(725, '三重県', '飯高駅', '第1回', 'H5.4', '松阪市', 'https://www.cbr.mlit.go.jp/michinoeki/mie/mie01.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(726, '三重県', '菰野', '第1回', 'H5.4', '三重郡菰野町', 'https://www.cbr.mlit.go.jp/michinoeki/mie/mie02.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(727, '三重県', '紀宝町ウミガメ公園', '第1回', 'H5.4', '南牟婁郡紀宝町', 'https://www.cbr.mlit.go.jp/michinoeki/mie/mie03.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(728, '三重県', 'パーク七里御浜', '第5回', 'H6.4', '南牟婁郡御浜町', 'https://www.cbr.mlit.go.jp/michinoeki/mie/mie04.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(729, '三重県', '海山', '第11回', 'H8.8', '北牟婁郡紀北町', 'https://www.cbr.mlit.go.jp/michinoeki/mie/mie05.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(730, '三重県', '奥伊勢木つつ木館', '第12回', 'H9.4', '度会郡大紀町', 'https://www.cbr.mlit.go.jp/michinoeki/mie/mie06.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(731, '三重県', '熊野きのくに', '第13回', 'H9.10', '熊野市', 'https://www.cbr.mlit.go.jp/michinoeki/mie/mie07.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(732, '三重県', '茶倉駅', '第14回', 'H10.4', '松阪市', 'https://www.cbr.mlit.go.jp/michinoeki/mie/mie08.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(733, '三重県', '奥伊勢おおだい', '第15回', 'H11.8', '多気郡大台町', 'https://www.cbr.mlit.go.jp/michinoeki/mie/mie09.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(734, '三重県', '美杉', '第15回', 'H11.8', '津市', 'https://www.cbr.mlit.go.jp/michinoeki/mie/mie10.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(735, '三重県', '関宿', '第16回', 'H12.8', '亀山市', 'https://www.cbr.mlit.go.jp/michinoeki/mie/mie11.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(736, '三重県', '伊勢志摩', '第16回', 'H12.8', '志摩市', 'https://www.cbr.mlit.go.jp/michinoeki/mie/mie12.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(737, '三重県', '紀伊長島マンボウ', '第17回', 'H13.8', '北牟婁郡紀北町', 'https://www.cbr.mlit.go.jp/michinoeki/mie/mie13.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(738, '三重県', 'あやま', '第18回', 'H14.8', '伊賀市', 'https://www.cbr.mlit.go.jp/michinoeki/mie/mie14.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(739, '三重県', 'いが', '第21回', 'H17.8', '伊賀市', 'https://www.cbr.mlit.go.jp/michinoeki/mie/mie15.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(740, '三重県', '津かわげ', '第44回', 'Ｈ27.11', '津市', 'https://www.cbr.mlit.go.jp/michinoeki/mie/mie16.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(741, '三重県', '熊野・花の窟', '第45回', 'Ｈ28.4', '熊野市', 'https://www.cbr.mlit.go.jp/michinoeki/mie/mie17.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(742, '三重県', '熊野・板屋九郎兵衛の里', '第48回', 'Ｈ29.9', '熊野市', 'https://www.cbr.mlit.go.jp/michinoeki/mie/mie18.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(743, '滋賀県', 'あいの土山', '第1回', 'H5.4', '甲賀市', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/shiga/ainotsuchiyama.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(744, '滋賀県', 'くつき新本陣', '第1回', 'H5.4', '高島市', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/shiga/kutsukishinhonjin.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(745, '滋賀県', 'しんあさひ風車村', '第1回', 'H5.4', '高島市', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/shiga/shinasahi.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(746, '滋賀県', '東近江市あいとうマーガレットステーション', '第10回', 'H8.4', '東近江市', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/shiga/margueritestation.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(747, '滋賀県', 'びわ湖大橋米プラザ', '第11回', 'H8.8', '大津市', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/shiga/biwakoohishikomeplaza.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(748, '滋賀県', '近江母の郷', '第11回', 'H8.8', '米原市', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/shiga/omihahanosato.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(749, '滋賀県', 'こんぜの里りっとう', '第11回', 'H8.8', '栗東市', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/shiga/konzenosatorittou.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(750, '滋賀県', '湖北みずどりステーション', '第18回', 'H14.8', '長浜市', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/shiga/kohokumizudoristation.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(751, '滋賀県', '草津', '第18回', 'H14.8', '草津市', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/shiga/kusatsu.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(752, '滋賀県', '竜王かがみの里', '第19回', 'H15.8', '蒲生郡竜王町', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/shiga/ryuoukagaminosato.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(753, '滋賀県', 'アグリの郷栗東', '第19回', 'H15.8', '栗東市', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/shiga/agurinosatorittou.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(754, '滋賀県', 'マキノ追坂峠', '第20回', 'H16.8', '高島市', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/shiga/makinoossakatouge.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(755, '滋賀県', '藤樹の里あどがわ', '第21回', 'H17.8', '高島市', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/shiga/adogawa.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(756, '滋賀県', '伊吹の里', '第21回', 'H17.8', '米原市', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/shiga/ibukinosato.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(757, '滋賀県', '塩津海道あぢかまの里', '第32回', 'H21.7', '長浜市', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/shiga/adikama.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(758, '滋賀県', 'せせらぎの里こうら', '第37回', 'H24.3', '犬上郡甲良町', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/shiga/seseraginosato.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(759, '滋賀県', '妹子の郷', '第41回', 'H26.4', '大津市', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/shiga/imokonosato.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(760, '滋賀県', '奥永源寺 渓流の里', '第42回', 'H26.10', '東近江市', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/shiga/okueigenji.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(761, '滋賀県', 'アグリパーク竜王', '第43回', 'H27.4', '蒲生郡竜王町', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/shiga/aguriparkryuou.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(762, '滋賀県', '浅井三姉妹の郷', '第44回', 'Ｈ27.11', '長浜市', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/shiga/azaisansimai.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(763, '京都府', '舟屋の里伊根', '第1回', 'H5.4', '与謝郡伊根町', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/kyoto/funayanosatoine.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(764, '京都府', 'シルクのまち　かや', '第6回', 'H6.8', '与謝郡与謝野町', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/kyoto/silknomachikaya.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(765, '京都府', 'てんきてんき丹後', '第10回', 'H8.4', '京丹後市', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/kyoto/tenkitenkitango.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(766, '京都府', '和', '第13回', 'H9.10', '船井郡京丹波町', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/kyoto/nagomi.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(767, '京都府', 'ガレリアかめおか', '第14回', 'H10.4', '亀岡市', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/kyoto/gareriakameoka.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(768, '京都府', '丹波マーケス', '第14回', 'H10.4', '船井郡京丹波町', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/kyoto/tanbamakesu.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(769, '京都府', '瑞穂の里・さらびき', '第14回', 'H10.4', '船井郡京丹波町', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/kyoto/mizuhonosatosarabiki.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(770, '京都府', '農匠の郷やくの', '第18回', 'H14.8', '福知山市', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/kyoto/yakuno.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(771, '京都府', '舞鶴港とれとれセンター', '第18回', 'H14.8', '舞鶴市', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/kyoto/toretorecenter.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(772, '京都府', '京都新光悦村', '第18回', 'H14.8', '南丹市', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/kyoto/shinkoetsu.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(773, '京都府', '丹後王国「食のみやこ」', '第19回', 'H15.8', '京丹後市', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/kyoto/tangooukoku.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(774, '京都府', '美山ふれあい広場', '第21回', 'H17.8', '南丹市', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/kyoto/miyamafureaihiroba.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(775, '京都府', 'ウッディー京北', '第33回', 'H22.3', '京都市', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/kyoto/woodykeihoku.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(776, '京都府', 'くみはまSANKAIKAN', '第35回', 'H23.3', '京丹後市', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/kyoto/kumihamasankaikan.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(777, '京都府', 'スプリングスひよし', '第36回', 'H23.8', '南丹市', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/kyoto/springshiyoshi.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(778, '京都府', '京丹波　味夢の里', '第41回', 'H26.4', '船井郡京丹波町', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/kyoto/kyotambaajimnosato.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(779, '京都府', '海の京都　宮津', '第44回', 'Ｈ27.11', '宮津市', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/kyoto/uminokyoutomiyazu.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(780, '京都府', 'お茶の京都　みなみやましろ村', '第46回', 'Ｈ28.10', '相楽郡南山城村', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/kyoto/ocyanokyotominamiyamashiromura.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(781, '大阪府', 'ちはやあかさか', '第1回', 'H5.4', '南河内郡千早赤阪村', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/osaka/chihayaakasaka.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(782, '大阪府', '近つ飛鳥の里太子', '第11回', 'H8.8', '南河内郡太子町', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/osaka/chikatuasukanosatotaishi.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(783, '大阪府', '能勢（くりの郷）', '第16回', 'H12.8', '豊能郡能勢町', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/osaka/nose.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(784, '大阪府', 'かなん', '第19回', 'H15.8', '南河内郡河南町', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/osaka/kanan.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(785, '大阪府', 'しらとりの郷・羽曳野', '第22回', 'H18.8', '羽曳野市', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/osaka/shiratori_habikino.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(786, '大阪府', 'いずみ山愛の里', '第27回', 'H20.5', '和泉市', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/osaka/izumiyamaai.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(787, '大阪府', 'とっとパーク小島', '第30回', 'H21.3', '泉南郡岬町', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/osaka/tottopark.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(788, '大阪府', '愛彩ランド', '第35回', 'H23.3', '岸和田市', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/osaka/aisai_land.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `roadstations` (`id`, `prefectures`, `Stationname`, `Registrationtimes`, `Registrationdate`, `Location`, `Hpaddress`, `memo`, `address`, `tel`, `businesshours`, `holiday`, `parking`, `access`, `facilities`, `service`, `event`, `product`, `food`, `souvenir`, `onsen`, `campsite`, `experience`, `other`, `image1`, `image2`, `image3`, `image4`, `image5`, `created_at`, `updated_at`) VALUES
(789, '大阪府', 'みさき', '第46回', 'Ｈ28.10', '泉南郡岬町', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/osaka/misaki.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(790, '大阪府', '奥河内くろまろの郷', '第47回', 'H29.4', '河内長野市', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/osaka/kuromaronosato.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(791, '兵庫県', 'はが', '第1回', 'H5.4', '宍粟市', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/hyogo/haga.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(792, '兵庫県', 'あさご', '第1回', 'H5.4', '朝来市', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/hyogo/asago.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(793, '兵庫県', 'ちくさ', '第1回', 'H5.4', '宍粟市', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/hyogo/chikusa.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(794, '兵庫県', '神鍋高原', '第1回', 'H5.4', '豊岡市', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/hyogo/kannabe.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(795, '兵庫県', '村岡ファームガーデン', '第1回', 'H5.4', '美方郡香美町', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/hyogo/muraokafarmgarden.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(796, '兵庫県', 'やぶ', '第4回', 'H6.3', '養父市', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/hyogo/yabu.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(797, '兵庫県', '但馬楽座', '第10回', 'H8.4', '養父市', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/hyogo/tanbarakuza.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(798, '兵庫県', 'みなみ波賀', '第10回', 'H8.4', '宍粟市', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/hyogo/minamihaga.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(799, '兵庫県', 'しんぐう', '第11回', 'H8.8', 'たつの市', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/hyogo/shinguu.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(800, '兵庫県', '杉原紙の里・多可', '第11回', 'H8.8', '多可郡多可町', 'https://www.kkr.mlit.go.jp/road/michi_no_eki/contents/hyogo/rutoyonniinanakami.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(801, '兵庫県', 'あおがき', '第12回', 'H9.4', '丹波市', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/hyogo/aogaki.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(802, '兵庫県', 'ハチ北', '第13回', 'H9.10', '美方郡香美町', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/hyogo/hachikita.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(803, '兵庫県', 'あわじ', '第13回', 'H9.10', '淡路市', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/hyogo/awaji.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(804, '兵庫県', 'みき', '第14回', 'H10.4', '三木市', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/hyogo/miki.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(805, '兵庫県', 'うずしお', '第14回', 'H10.4', '南あわじ市', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/hyogo/uzushio.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(806, '兵庫県', '播磨いちのみや', '第15回', 'H11.8', '宍粟市', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/hyogo/harimaichinomiya.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(807, '兵庫県', 'フレッシュあさご', '第15回', 'H11.8', '朝来市', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/hyogo/freshasago.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(808, '兵庫県', '宿場町ひらふく', '第15回', 'H11.8', '佐用郡佐用町', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/hyogo/syukubamatihirafuku.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(809, '兵庫県', 'あゆの里　矢田川', '第15回', 'H11.8', '美方郡香美町', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/hyogo/ayunosatoyatagawa.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(810, '兵庫県', 'とうじょう', '第15回', 'H11.8', '加東市', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/hyogo/toujyou.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(811, '兵庫県', 'いながわ', '第16回', 'H12.8', '川辺郡猪名川町', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/hyogo/inagawa.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(812, '兵庫県', '東浦ターミナルパーク', '第17回', 'H13.8', '淡路市', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/hyogo/higashiuratatarminalpark.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(813, '兵庫県', '北はりまエコミュージアム', '第17回', 'H13.8', '西脇市', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/hyogo/kitaharimaecomum.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(814, '兵庫県', 'あいおい白龍城', '第17回', 'H13.8', '相生市', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/hyogo/aioipeperonjyou.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(815, '兵庫県', '淡河', '第18回', 'H14.8', '神戸市', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/hyogo/ogo.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(816, '兵庫県', '丹波おばあちゃんの里', '第21回', 'H17.8', '丹波市', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/hyogo/tanbaobaachan.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(817, '兵庫県', '但馬のまほろば', '第21回', 'H17.8', '朝来市', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/hyogo/tajimanomahoroba.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(818, '兵庫県', 'ようか但馬蔵', '第22回', 'H18.8', '養父市', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/hyogo/youkatajimanokura.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(819, '兵庫県', 'みつ', '第32回', 'H21.7', 'たつの市', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/hyogo/mitsu.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(820, '兵庫県', 'あまるべ', '第37回', 'H24.3', '美方郡香美町', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/hyogo/amarube.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(821, '兵庫県', '福良', '第39回', 'H25.3', '南あわじ市', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/hyogo/fukura.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(822, '兵庫県', '山田錦発祥のまち・多可', '第44回', 'Ｈ27.11', '多可郡多可町', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/hyogo/Yamada-nishik-taka.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(823, '兵庫県', '神戸フルーツ・フラワーパーク大沢', '第45回', 'Ｈ28.4', '神戸市', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/hyogo/koubefruitflowerparkoosawa.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(824, '兵庫県', '山陰海岸ジオパーク浜坂の郷', '第46回', 'Ｈ28.10', '美方郡新温泉町', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/hyogo/saninkaiganjioparkhamasakanosato.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(825, '兵庫県', '銀の馬車道・神河', '第47回', 'H29.4', '神崎郡神河町', 'https://www.kkr.mlit.go.jp/road/michi_no_eki/contents/hyogo/ginnobasyamichi.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(826, '兵庫県', 'よかわ', '第61回', 'R6.8', '三木市', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(827, '奈良県', '吉野路　大塔', '第1回', 'H5.4', '五條市', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/nara/yoshinojiootou.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(828, '奈良県', '吉野路　上北山', '第1回', 'H5.4', '吉野郡上北山村', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/nara/yoshinojikamikitayama.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(829, '奈良県', '杉の湯　川上', '第1回', 'H5.4', '吉野郡川上村', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/nara/suginoyukawakami.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(830, '奈良県', '吉野路　黒滝', '第1回', 'H5.4', '吉野郡黒滝村', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/nara/yoshinojikurotaki.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(831, '奈良県', 'ふたかみパーク當麻', '第7回', 'H7.1', '葛城市', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/nara/futakamiparktaima.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(832, '奈良県', '宇陀路大宇陀', '第12回', 'H9.4', '宇陀市', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/nara/udajioouda.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(833, '奈良県', '十津川郷', '第12回', 'H9.4', '吉野郡十津川村', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/nara/totukawagou.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(834, '奈良県', '宇陀路室生', '第13回', 'H9.10', '宇陀市', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/nara/udajimurou.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(835, '奈良県', '針Ｔ・Ｒ・Ｓ', '第14回', 'H10.4', '奈良市', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/nara/hariteatimeresortstation.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(836, '奈良県', '大和路へぐり', '第15回', 'H11.8', '生駒郡平群町', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/nara/yamatojiheguri.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(837, '奈良県', '吉野路　大淀ｉセンター', '第16回', 'H12.8', '吉野郡大淀町', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/nara/yoshinojioyadoicenter.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(838, '奈良県', '伊勢本街道　御杖', '第20回', 'H16.8', '宇陀郡御杖村', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/nara/isehonkaidomitsue.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(839, '奈良県', 'かつらぎ', '第45回', 'Ｈ28.4', '葛城市', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/nara/katsuragi.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(840, '奈良県', 'レスティ唐古・鍵', '第48回', 'Ｈ29.9', '磯城郡田原本町', 'https://www.kkr.mlit.go.jp/road/michi_no_eki/contents/nara/karakokagi.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(841, '奈良県', '飛鳥', '第49回', 'H30.4', '高市郡明日香村', 'https://www.kkr.mlit.go.jp/road/michi_no_eki/contents/nara/asuka.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(842, '奈良県', 'なら歴史芸術文化村', '第55回', 'R3.6', '天理市', 'https://www.kkr.mlit.go.jp/road/michi_no_eki/contents/nara/NaraPrefectureHistoricalandArtisticCultureComplex.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(843, '奈良県', 'クロスウェイなかまち', '第59回', 'R5.8', '奈良県', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(844, '和歌山県', 'しみず', '第1回', 'H5.4', '有田郡有田川町', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/wakayama/shimizu.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(845, '和歌山県', 'San　Pin  中津', '第1回', 'H5.4', '日高郡日高川町', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/wakayama/sanpinnakatsu.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(846, '和歌山県', 'ふるさとセンター大塔', '第4回', 'H6.3', '田辺市', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/wakayama/furusatocenterootou.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(847, '和歌山県', '龍神', '第7回', 'H7.1', '田辺市', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/wakayama/ryuujin.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(848, '和歌山県', 'イノブータンランド・すさみ', '第8回', 'H7.4', '西牟婁郡すさみ町', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/wakayama/inobuutanlandsusami.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(849, '和歌山県', '志原海岸', '第9回', 'H7.8', '西牟婁郡白浜町', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/wakayama/shiharakaigan.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(850, '和歌山県', '熊野古道中辺路', '第10回', 'H8.4', '田辺市', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/wakayama/kumanokodonakahechi.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(851, '和歌山県', 'しらまの里', '第11回', 'H8.8', '有田郡有田川町', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/wakayama/shiramanosato.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(852, '和歌山県', 'みなべうめ振興館', '第12回', 'H9.4', '日高郡みなべ町', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/wakayama/minabeumesihnkoukan.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(853, '和歌山県', '紀州備長炭記念公園', '第12回', 'H9.4', '田辺市', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/wakayama/kisyubinchoutankinenkouen.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(854, '和歌山県', '瀞峡街道熊野川', '第14回', 'H10.4', '新宮市', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/wakayama/dorokyokaidoukumanogawa.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(855, '和歌山県', '紀の川万葉の里', '第15回', 'H11.8', '伊都郡かつらぎ町', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/wakayama/kinokawamanyounosato.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(856, '和歌山県', '奥熊野古道ほんぐう', '第15回', 'H11.8', '田辺市', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/wakayama/okukumanokodouhonguu.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(857, '和歌山県', 'おくとろ', '第15回', 'H11.8', '東牟婁郡北山村', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/wakayama/okutoro.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(858, '和歌山県', '水の郷日高川　龍游', '第15回', 'H11.8', '田辺市', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/wakayama/mizunosatohidakagawaryuyu.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(859, '和歌山県', '明恵ふるさと館', '第17回', 'H13.8', '有田郡有田川町', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/wakayama/myouehurusatokan.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(860, '和歌山県', '根来さくらの里', '第18回', 'H14.8', '岩出市', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/wakayama/negorosakuranosato.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(861, '和歌山県', 'あらぎの里', '第28回', 'H20.8', '有田郡有田川町', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/wakayama/araginosato.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(862, '和歌山県', '一枚岩', '第30回', 'H21.3', '東牟婁郡古座川町', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/wakayama/ichimaiiwa.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(863, '和歌山県', '白崎海洋公園', '第32回', 'H21.7', '日高郡由良町', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/wakayama/shirasaki.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(864, '和歌山県', '椿はなの湯', '第33回', 'H22.3', '西牟婁郡白浜町', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/wakayama/tsubaki.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(865, '和歌山県', 'なち', '第34回', 'H22.8', '東牟婁郡那智勝浦町', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/wakayama/nachi.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(866, '和歌山県', '瀧之拝太郎', '第34回', 'H22.8', '東牟婁郡古座川町', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/wakayama/takinohaitaro.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(867, '和歌山県', '田辺市龍神ごまさんスカイタワー', '第37回', 'H24.3', '田辺市', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/wakayama/gomasanskytower.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(868, '和歌山県', 'くしもと橋杭岩', '第39回', 'H25.3', '東牟婁郡串本町', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/wakayama/hasiguiiwa.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(869, '和歌山県', '柿の郷くどやま', '第40回', 'H25.10', '伊都郡九度山町', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/wakayama/kakinosatokudoyama.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(870, '和歌山県', '虫喰岩', '第41回', 'H26.4', '東牟婁郡古座川町', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/wakayama/musikuiiwa.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(871, '和歌山県', 'くちくまの', '第43回', 'H27.4', '西牟婁郡上富田町', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/wakayama/kuchikumano.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(872, '和歌山県', 'すさみ', '第43回', 'H27.4', '西牟婁郡すさみ町', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/wakayama/susami.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(873, '和歌山県', 'かつらぎ西', '第43回', 'H27.4', '伊都郡かつらぎ町', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/wakayama/katsuraginishi.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(874, '和歌山県', 'たいじ', '第43回', 'H27.4', '東牟婁郡太地町', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/wakayama/taiji.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(875, '和歌山県', '青洲の里', '第44回', 'Ｈ27.11', '紀の川市', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/wakayama/seishunosato.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(876, '和歌山県', 'くしがきの里', '第46回', 'Ｈ28.10', '伊都郡かつらぎ町', 'http://www.kkr.mlit.go.jp/road/michi_no_eki/contents/wakayama/kushigakinosato.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(877, '和歌山県', 'ねごろ歴史の丘', '第47回', 'H29.4', '岩出市', 'https://www.kkr.mlit.go.jp/road/michi_no_eki/contents/wakayama/negororekishinooka.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(878, '和歌山県', '四季の郷公園', '第52回', 'R2.3', '和歌山市', 'https://www-1.kkr.mlit.go.jp/road/michi_no_eki/contents/wakayama/Shikinosatokouen.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(879, '和歌山県', '海南サクアス', '第58回', 'R5.2', '海南市', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(880, '鳥取県', '大栄', '第1回', 'H5.4', '東伯郡北栄町', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E5%A4%A7%E6%A0%84', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(881, '鳥取県', '三朝・楽市楽座', '第1回', 'H5.4', '東伯郡三朝町', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E4%B8%89%E6%9C%9D%E3%83%BB%E6%A5%BD%E5%B8%82%E6%A5%BD%E5%BA%A7', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(882, '鳥取県', '北条公園', '第3回', 'H5.11', '東伯郡北栄町', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E5%8C%97%E6%9D%A1%E5%85%AC%E5%9C%92', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(883, '鳥取県', 'ポート赤碕', '第3回', 'H5.11', '東伯郡琴浦町', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E3%83%9D%E3%83%BC%E3%83%88%E8%B5%A4%E7%A2%95', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(884, '鳥取県', 'はっとう', '第9回', 'H7.8', '八頭郡八頭町', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E3%81%AF%E3%81%A3%E3%81%A8%E3%81%86', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(885, '鳥取県', '犬挟', '第13回', 'H9.10', '倉吉市', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E7%8A%AC%E6%8C%9F', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(886, '鳥取県', 'はわい', '第19回', 'H15.8', '東伯郡湯梨浜町', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E3%81%AF%E3%82%8F%E3%81%84', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(887, '鳥取県', '神話の里　白うさぎ', '第21回', 'H17.8', '鳥取市', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E7%A5%9E%E8%A9%B1%E3%81%AE%E9%87%8C_%E7%99%BD%E3%81%86%E3%81%95%E3%81%8E', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(888, '鳥取県', '清流茶屋　かわはら', '第21回', 'H17.8', '鳥取市', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E6%B8%85%E6%B5%81%E8%8C%B6%E5%B1%8B_%E3%81%8B%E3%82%8F%E3%81%AF%E3%82%89', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(889, '鳥取県', '若桜', '第27回', 'H20.5', '八頭郡若桜町', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E8%8B%A5%E6%A1%9C', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(890, '鳥取県', '大山恵みの里', '第30回', 'H21.3', '西伯郡大山町', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E5%A4%A7%E5%B1%B1%E6%81%B5%E3%81%BF%E3%81%AE%E9%87%8C', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(891, '鳥取県', '燕趙園', '第35回', 'H23.3', '東伯郡湯梨浜町', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E7%87%95%E8%B6%99%E5%9C%92', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(892, '鳥取県', 'きなんせ岩美', '第43回', 'H27.4', '岩美郡岩美町', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E3%81%8D%E3%81%AA%E3%82%93%E3%81%9B%E5%B2%A9%E7%BE%8E', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(893, '鳥取県', '奥大山', '第43回', 'H27.4', '日野郡江府町', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E5%A5%A5%E5%A4%A7%E5%B1%B1', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(894, '鳥取県', 'にちなん日野川の郷', '第44回', 'Ｈ27.11', '日野郡日南町', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E3%81%AB%E3%81%A1%E3%81%AA%E3%82%93%E6%97%A5%E9%87%8E%E5%B7%9D%E3%81%AE%E9%83%B7', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(895, '鳥取県', '琴の浦', '第46回', 'Ｈ28.10', '東伯郡琴浦町', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E7%90%B4%E3%81%AE%E6%B5%A6', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(896, '鳥取県', '西いなば 気楽里', '第50回', 'H31.3', '鳥取市', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E8%A5%BF%E3%81%84%E3%81%AA%E3%81%B0%E6%B0%97%E6%A5%BD%E9%87%8C', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(897, '島根県', '掛合の里', '第1回', 'H5.4', '雲南市', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E6%8E%9B%E5%90%88%E3%81%AE%E9%87%8C', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(898, '島根県', '頓原', '第1回', 'H5.4', '飯石郡飯南町', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E9%A0%93%E5%8E%9F', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(899, '島根県', 'ゆうひパーク浜田', '第3回', 'H5.11', '浜田市', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E3%82%86%E3%81%86%E3%81%B2%E3%83%91%E3%83%BC%E3%82%AF%E6%B5%9C%E7%94%B0', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(900, '島根県', 'ゆうひパーク三隅', '第3回', 'H5.11', '浜田市', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E3%82%86%E3%81%86%E3%81%B2%E3%83%91%E3%83%BC%E3%82%AF%E4%B8%89%E9%9A%85', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(901, '島根県', '瑞穂', '第3回', 'H5.11', '邑智郡邑南町', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E7%91%9E%E7%A9%82', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(902, '島根県', 'グリーンロード大和', '第3回', 'H5.11', '邑智郡美郷町', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E3%82%B0%E3%83%AA%E3%83%BC%E3%83%B3%E3%83%AD%E3%83%BC%E3%83%89%E5%A4%A7%E5%92%8C', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(903, '島根県', '大社ご縁広場', '第3回', 'H5.11', '出雲市', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E5%A4%A7%E7%A4%BE%E3%81%94%E7%B8%81%E5%BA%83%E5%A0%B4', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(904, '島根県', 'サンエイト美都', '第6回', 'H6.8', '益田市', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E3%82%B5%E3%83%B3%E3%82%A8%E3%82%A4%E3%83%88%E7%BE%8E%E9%83%BD', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(905, '島根県', '奥出雲おろちループ', '第6回', 'H6.8', '仁多郡奥出雲町', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E5%A5%A5%E5%87%BA%E9%9B%B2%E3%81%8A%E3%82%8D%E3%81%A1%E3%83%AB%E3%83%BC%E3%83%97', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(906, '島根県', '広瀬・富田城', '第9回', 'H7.8', '安来市', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E5%BA%83%E7%80%AC%E3%83%BB%E5%AF%8C%E7%94%B0%E5%9F%8E', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(907, '島根県', '赤来高原', '第11回', 'H8.8', '飯石郡飯南町', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E8%B5%A4%E6%9D%A5%E9%AB%98%E5%8E%9F', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(908, '島根県', 'かきのきむら', '第11回', 'H8.8', '鹿足郡吉賀町', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E3%81%8B%E3%81%8D%E3%81%AE%E3%81%8D%E3%82%80%E3%82%89', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(909, '島根県', 'キララ多伎', '第13回', 'H9.10', '出雲市', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E3%82%AD%E3%83%A9%E3%83%A9%E5%A4%9A%E4%BC%8E', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(910, '島根県', '湯の川', '第14回', 'H10.4', '出雲市', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E6%B9%AF%E3%81%AE%E5%B7%9D', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(911, '島根県', 'シルクウェイにちはら', '第14回', 'H10.4', '鹿足郡津和野町', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E3%82%B7%E3%83%AB%E3%82%AF%E3%82%A6%E3%82%A7%E3%82%A4%E3%81%AB%E3%81%A1%E3%81%AF%E3%82%89', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(912, '島根県', '秋鹿なぎさ公園', '第14回', 'H10.4', '松江市', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E7%A7%8B%E9%B9%BF%E3%81%AA%E3%81%8E%E3%81%95%E5%85%AC%E5%9C%92', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(913, '島根県', '津和野温泉なごみの里', '第16回', 'H12.8', '鹿足郡津和野町', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E6%B4%A5%E5%92%8C%E9%87%8E%E6%B8%A9%E6%B3%89%E3%81%AA%E3%81%94%E3%81%BF%E3%81%AE%E9%87%8C', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(914, '島根県', 'さくらの里きすき', '第17回', 'H13.8', '雲南市', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E3%81%95%E3%81%8F%E3%82%89%E3%81%AE%E9%87%8C%E3%81%8D%E3%81%99%E3%81%8D', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(915, '島根県', '本庄', '第21回', 'H17.8', '松江市', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E6%9C%AC%E5%BA%84', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(916, '島根県', '匹見峡', '第21回', 'H17.8', '益田市', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E5%8C%B9%E8%A6%8B%E5%B3%A1', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(917, '島根県', '酒蔵奥出雲交流館', '第22回', 'H18.8', '仁多郡奥出雲町', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E9%85%92%E8%94%B5%E5%A5%A5%E5%87%BA%E9%9B%B2%E4%BA%A4%E6%B5%81%E9%A4%A8', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(918, '島根県', 'インフォメーションセンターかわもと', '第24回', 'H19.8', '邑智郡川本町', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E3%82%A4%E3%83%B3%E3%83%95%E3%82%A9%E3%83%A1%E3%83%BC%E3%82%B7%E3%83%A7%E3%83%B3%E3%82%BB%E3%83%B3%E3%82%BF%E3%83%BC%E3%81%8B%E3%82%8F%E3%82%82%E3%81%A8', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(919, '島根県', 'むいかいち温泉', '第33回', 'H22.3', '鹿足郡吉賀町', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E3%82%80%E3%81%84%E3%81%8B%E3%81%84%E3%81%A1%E6%B8%A9%E6%B3%89', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(920, '島根県', 'ロード銀山', '第33回', 'H22.3', '大田市', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E3%83%AD%E3%83%BC%E3%83%89%E9%8A%80%E5%B1%B1', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(921, '島根県', 'サンピコごうつ', '第33回', 'H22.3', '江津市', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E3%82%B5%E3%83%B3%E3%83%94%E3%82%B3%E3%81%94%E3%81%86%E3%81%A4', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(922, '島根県', 'おろちの里', '第35回', 'H23.3', '雲南市', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E3%81%8A%E3%82%8D%E3%81%A1%E3%81%AE%E9%87%8C', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(923, '島根県', 'あらエッサ', '第35回', 'H23.3', '安来市', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E3%81%82%E3%82%89%E3%82%A8%E3%83%83%E3%82%B5', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(924, '島根県', 'たたらば壱番地', '第38回', 'H24.9', '雲南市', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E3%81%9F%E3%81%9F%E3%82%89%E3%81%B0%E5%A3%B1%E7%95%AA%E5%9C%B0', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(925, '島根県', 'ごいせ仁摩', '第53回', 'R2.7', '大田市', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E3%81%94%E3%81%84%E3%81%9B%E4%BB%81%E6%91%A9', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(926, '岡山県', 'かもがわ円城', '第3回', 'H5.11', '加賀郡吉備中央町', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E3%81%8B%E3%82%82%E3%81%8C%E3%82%8F%E5%86%86%E5%9F%8E', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(927, '岡山県', 'がいせん桜　新庄宿', '第3回', 'H5.11', '真庭郡新庄村', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E3%81%8C%E3%81%84%E3%81%9B%E3%82%93%E6%A1%9C_%E6%96%B0%E5%BA%84%E5%AE%BF', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(928, '岡山県', 'あわくらんど', '第6回', 'H6.8', '英田郡西粟倉村', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E3%81%82%E3%82%8F%E3%81%8F%E3%82%89%E3%82%93%E3%81%A9', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(929, '岡山県', 'くめなん', '第9回', 'H7.8', '久米郡久米南町', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E3%81%8F%E3%82%81%E3%81%AA%E3%82%93', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(930, '岡山県', 'みやま公園', '第10回', 'H8.4', '玉野市', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E3%81%BF%E3%82%84%E3%81%BE%E5%85%AC%E5%9C%92', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(931, '岡山県', '一本松展望園', '第10回', 'H8.4', '瀬戸内市', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E4%B8%80%E6%9C%AC%E6%9D%BE%E5%B1%95%E6%9C%9B%E5%9C%92', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(932, '岡山県', '黒井山グリーンパーク', '第10回', 'H8.4', '瀬戸内市', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E9%BB%92%E4%BA%95%E5%B1%B1%E3%82%B0%E3%83%AA%E3%83%BC%E3%83%B3%E3%83%91%E3%83%BC%E3%82%AF', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(933, '岡山県', '鯉が窪', '第11回', 'H8.8', '新見市', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E9%AF%89%E3%81%8C%E7%AA%AA', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(934, '岡山県', '蒜山高原', '第11回', 'H8.8', '真庭市', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E8%92%9C%E5%B1%B1%E9%AB%98%E5%8E%9F', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(935, '岡山県', '風の家', '第13回', 'H9.10', '真庭市', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E9%A2%A8%E3%81%AE%E5%AE%B6', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(936, '岡山県', '彩菜茶屋', '第13回', 'H9.10', '美作市', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E5%BD%A9%E8%8F%9C%E8%8C%B6%E5%B1%8B', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(937, '岡山県', '奥津温泉', '第15回', 'H11.8', '苫田郡鏡野町', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E5%A5%A5%E6%B4%A5%E6%B8%A9%E6%B3%89', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(938, '岡山県', '久米の里', '第16回', 'H12.8', '津山市', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E4%B9%85%E7%B1%B3%E3%81%AE%E9%87%8C', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(939, '岡山県', '醍醐の里', '第18回', 'H14.8', '真庭市', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E9%86%8D%E9%86%90%E3%81%AE%E9%87%8C', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(940, '岡山県', 'かよう', '第19回', 'H15.8', '加賀郡吉備中央町', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E3%81%8B%E3%82%88%E3%81%86', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(941, '岡山県', '笠岡ベイファーム', '第35回', 'H23.3', '笠岡市', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E7%AC%A0%E5%B2%A1%E3%83%99%E3%82%A4%E3%83%95%E3%82%A1%E3%83%BC%E3%83%A0', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(942, '岡山県', '山陽道やかげ宿', '第53回', 'R2.7', '小田郡矢掛町', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E5%B1%B1%E9%99%BD%E9%81%93%E3%82%84%E3%81%8B%E3%81%92%E5%AE%BF', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(943, '広島県', 'リストアステーション', '第3回', 'H5.11', '庄原市', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E3%83%AA%E3%82%B9%E3%83%88%E3%82%A2%E3%82%B9%E3%83%86%E3%83%BC%E3%82%B7%E3%83%A7%E3%83%B3', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(944, '広島県', '遊ＹＯＵさろん東城', '第6回', 'H6.8', '庄原市', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E9%81%8A%EF%BC%B9%EF%BC%AF%EF%BC%B5%E3%81%95%E3%82%8D%E3%82%93%E6%9D%B1%E5%9F%8E', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(945, '広島県', 'さんわ182ステーション', '第6回', 'H6.8', '神石郡神石高原町', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E3%81%95%E3%82%93%E3%82%8F182%E3%82%B9%E3%83%86%E3%83%BC%E3%82%B7%E3%83%A7%E3%83%B3', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(946, '広島県', '豊平どんぐり村', '第6回', 'H6.8', '山県郡北広島町', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E8%B1%8A%E5%B9%B3%E3%81%A9%E3%82%93%E3%81%90%E3%82%8A%E6%9D%91', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(947, '広島県', '来夢とごうち', '第9回', 'H7.8', '山県郡安芸太田町', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E6%9D%A5%E5%A4%A2%E3%81%A8%E3%81%94%E3%81%86%E3%81%A1', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(948, '広島県', 'よがんす白竜', '第9回', 'H7.8', '三原市', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E3%82%88%E3%81%8C%E3%82%93%E3%81%99%E7%99%BD%E7%AB%9C', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(949, '広島県', 'アリストぬまくま', '第9回', 'H7.8', '福山市', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E3%82%A2%E3%83%AA%E3%82%B9%E3%83%88%E3%81%AC%E3%81%BE%E3%81%8F%E3%81%BE', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(950, '広島県', 'スパ羅漢', '第10回', 'H8.4', '廿日市市', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E3%82%B9%E3%83%91%E7%BE%85%E6%BC%A2', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(951, '広島県', 'ゆめランド布野', '第11回', 'H8.8', '三次市', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E3%82%86%E3%82%81%E3%83%A9%E3%83%B3%E3%83%89%E5%B8%83%E9%87%8E', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(952, '広島県', 'ふぉレスト君田', '第13回', 'H9.10', '三次市', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E3%81%B5%E3%81%89%E3%83%AC%E3%82%B9%E3%83%88%E5%90%9B%E7%94%B0', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(953, '広島県', 'クロスロードみつぎ', '第17回', 'H13.8', '尾道市', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E3%82%AF%E3%83%AD%E3%82%B9%E3%83%AD%E3%83%BC%E3%83%89%E3%81%BF%E3%81%A4%E3%81%8E', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(954, '広島県', '舞ロードＩＣ千代田', '第19回', 'H15.8', '山県郡北広島町', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E8%88%9E%E3%83%AD%E3%83%BC%E3%83%89%EF%BC%A9%EF%BC%A3%E5%8D%83%E4%BB%A3%E7%94%B0', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(955, '広島県', '北の関宿安芸高田', '第19回', 'H15.8', '安芸高田市', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E5%8C%97%E3%81%AE%E9%96%A2%E5%AE%BF%E5%AE%89%E8%8A%B8%E9%AB%98%E7%94%B0', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(956, '広島県', '湖畔の里福富', '第27回', 'H20.5', '東広島市', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E6%B9%96%E7%95%94%E3%81%AE%E9%87%8C%E7%A6%8F%E5%AF%8C', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(957, '広島県', 'たけはら', '第34回', 'H22.8', '竹原市', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E3%81%9F%E3%81%91%E3%81%AF%E3%82%89', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(958, '広島県', 'みはら神明の里', '第36回', 'H23.8', '三原市', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E3%81%BF%E3%81%AF%E3%82%89%E7%A5%9E%E6%98%8E%E3%81%AE%E9%87%8C', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `roadstations` (`id`, `prefectures`, `Stationname`, `Registrationtimes`, `Registrationdate`, `Location`, `Hpaddress`, `memo`, `address`, `tel`, `businesshours`, `holiday`, `parking`, `access`, `facilities`, `service`, `event`, `product`, `food`, `souvenir`, `onsen`, `campsite`, `experience`, `other`, `image1`, `image2`, `image3`, `image4`, `image5`, `created_at`, `updated_at`) VALUES
(959, '広島県', 'たかの', '第38回', 'H24.9', '庄原市', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E3%81%9F%E3%81%8B%E3%81%AE', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(960, '広島県', '世羅', '第42回', 'H26.10', '世羅郡世羅町', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E4%B8%96%E7%BE%85', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(961, '広島県', 'びんご府中', '第45回', 'Ｈ28.4', '府中市', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E3%81%B3%E3%82%93%E3%81%94%E5%BA%9C%E4%B8%AD', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(962, '広島県', '三矢の里あきたかた', '第52回', 'R2.3', '安芸高田市', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E4%B8%89%E7%9F%A2%E3%81%AE%E9%87%8C%E3%81%82%E3%81%8D%E3%81%9F%E3%81%8B%E3%81%9F', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(963, '広島県', '西条のん太の酒蔵', '第56回', 'R4.2', '東広島市', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E8%A5%BF%E6%9D%A1%E3%81%AE%E3%82%93%E5%A4%AA%E3%81%AE%E9%85%92%E8%94%B5', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(964, '山口県', '阿武町', '第1回', 'H5.4', '阿武郡阿武町', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E9%98%BF%E6%AD%A6%E7%94%BA', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(965, '山口県', '萩往還', '第1回', 'H5.4', '萩市', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E8%90%A9%E5%BE%80%E9%82%84', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(966, '山口県', 'あさひ', '第6回', 'H6.8', '萩市', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E3%81%82%E3%81%95%E3%81%B2', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(967, '山口県', 'あいお', '第6回', 'H6.8', '山口市', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E3%81%82%E3%81%84%E3%81%8A', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(968, '山口県', 'ゆとりパークたまがわ', '第10回', 'H8.4', '萩市', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E3%82%86%E3%81%A8%E3%82%8A%E3%83%91%E3%83%BC%E3%82%AF%E3%81%9F%E3%81%BE%E3%81%8C%E3%82%8F', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(969, '山口県', 'サザンセトとうわ', '第11回', 'H8.8', '大島郡周防大島町', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E3%82%B5%E3%82%B6%E3%83%B3%E3%82%BB%E3%83%88%E3%81%A8%E3%81%86%E3%82%8F', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(970, '山口県', 'きくがわ', '第11回', 'H8.8', '下関市', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E3%81%8D%E3%81%8F%E3%81%8C%E3%82%8F', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(971, '山口県', 'ハピネスふくえ', '第11回', 'H8.8', '萩市', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E3%83%8F%E3%83%94%E3%83%8D%E3%82%B9%E3%81%B5%E3%81%8F%E3%81%88', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(972, '山口県', '長門峡', '第13回', 'H9.10', '山口市', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E9%95%B7%E9%96%80%E5%B3%A1', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(973, '山口県', 'ピュアラインにしき', '第13回', 'H9.10', '岩国市', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E3%83%94%E3%83%A5%E3%82%A2%E3%83%A9%E3%82%A4%E3%83%B3%E3%81%AB%E3%81%97%E3%81%8D', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(974, '山口県', 'おふく', '第13回', 'H9.10', '美祢市', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E3%81%8A%E3%81%B5%E3%81%8F', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(975, '山口県', 'みとう', '第13回', 'H9.10', '美祢市', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E3%81%BF%E3%81%A8%E3%81%86', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(976, '山口県', '仁保の郷', '第15回', 'H11.8', '山口市', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E4%BB%81%E4%BF%9D%E3%81%AE%E9%83%B7', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(977, '山口県', '萩しーまーと', '第16回', 'H12.8', '萩市', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E8%90%A9%E3%81%97%E3%83%BC%E3%81%BE%E3%83%BC%E3%81%A8', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(978, '山口県', '願成就温泉', '第19回', 'H15.8', '山口市', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E9%A1%98%E6%88%90%E5%B0%B1%E6%B8%A9%E6%B3%89', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(979, '山口県', 'うり坊の郷ｋａｔａｍａｔａ', '第19回', 'H15.8', '萩市', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E3%81%86%E3%82%8A%E5%9D%8A%E3%81%AE%E9%83%B7%EF%BD%8B%EF%BD%81%EF%BD%94%EF%BD%81%EF%BD%8D%EF%BD%81%EF%BD%94%EF%BD%81', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(980, '山口県', '蛍街道西ノ市', '第20回', 'H16.8', '下関市', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E8%9B%8D%E8%A1%97%E9%81%93%E8%A5%BF%E3%83%8E%E5%B8%82', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(981, '山口県', 'きらら　あじす', '第20回', 'H16.8', '山口市', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E3%81%8D%E3%82%89%E3%82%89_%E3%81%82%E3%81%98%E3%81%99', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(982, '山口県', '萩・さんさん三見', '第33回', 'H22.3', '萩市', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E8%90%A9%E3%83%BB%E3%81%95%E3%82%93%E3%81%95%E3%82%93%E4%B8%89%E8%A6%8B', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(983, '山口県', '北浦街道　豊北', '第36回', 'H23.8', '下関市', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E5%8C%97%E6%B5%A6%E8%A1%97%E9%81%93_%E8%B1%8A%E5%8C%97', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(984, '山口県', 'ソレーネ周南', '第40回', 'H25.10', '周南市', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E3%82%BD%E3%83%AC%E3%83%BC%E3%83%8D%E5%91%A8%E5%8D%97', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(985, '山口県', '上関海峡', '第41回', 'H26.4', '熊毛郡上関町', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E4%B8%8A%E9%96%A2%E6%B5%B7%E5%B3%A1', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(986, '山口県', '潮彩市場防府', '第43回', 'H27.4', '防府市', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E6%BD%AE%E5%BD%A9%E5%B8%82%E5%A0%B4%E9%98%B2%E5%BA%9C', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(987, '山口県', 'センザキッチン', '第48回', 'H29.9', '長門市', 'https://www.cgr.mlit.go.jp/douro/Michi-no-Eki/single.html?name=%E3%82%BB%E3%83%B3%E3%82%B6%E3%82%AD%E3%83%83%E3%83%81%E3%83%B3', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(988, '徳島県', '貞光ゆうゆう館', '第5回', 'H6.4', '美馬郡つるぎ町', 'https://www.skr.mlit.go.jp/road/rstation/eki/to01_sadamitsu.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(989, '徳島県', '鷲の里', '第8回', 'H7.4', '那賀郡那賀町', 'https://www.skr.mlit.go.jp/road/rstation/eki/to02_washinosato.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(990, '徳島県', '宍喰温泉', '第10回', 'H8.4', '海部郡海陽町', 'https://www.skr.mlit.go.jp/road/rstation/eki/to03_shishikui.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(991, '徳島県', 'どなり', '第10回', 'H8.4', '阿波市', 'https://www.skr.mlit.go.jp/road/rstation/eki/to04_donari.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(992, '徳島県', 'にしいや', '第13回', 'H9.10', '三好市', 'https://www.skr.mlit.go.jp/road/rstation/eki/to05_nishiiya.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(993, '徳島県', 'わじき', '第14回', 'H10.4', '那賀郡那賀町', 'https://www.skr.mlit.go.jp/road/rstation/eki/to06_wajiki.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(994, '徳島県', '公方の郷なかがわ', '第15回', 'H11.8', '阿南市', 'https://www.skr.mlit.go.jp/road/rstation/eki/to07_nakagawa.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(995, '徳島県', 'もみじ川温泉', '第16回', 'H12.8', '那賀郡那賀町', 'https://www.skr.mlit.go.jp/road/rstation/eki/to08_momijigawa.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(996, '徳島県', '温泉の里神山', '第17回', 'H13.8', '名西郡神山町', 'https://www.skr.mlit.go.jp/road/rstation/eki/to09_kamiyama.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(997, '徳島県', '藍ランドうだつ', '第18回', 'H14.8', '美馬市', 'https://www.skr.mlit.go.jp/road/rstation/eki/to10_udatsu.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(998, '徳島県', '三野', '第18回', 'H14.8', '三好市', 'https://www.skr.mlit.go.jp/road/rstation/eki/to11_mino.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(999, '徳島県', '日和佐', '第20回', 'H16.8', '海部郡美波町', 'https://www.skr.mlit.go.jp/road/rstation/eki/to12_hiwasa.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1000, '徳島県', '第九の里', '第21回', 'H17.8', '鳴門市', 'https://www.skr.mlit.go.jp/road/rstation/eki/to13_daiku.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1001, '徳島県', '大歩危', '第28回', 'H20.8', '三好市', 'https://www.skr.mlit.go.jp/road/rstation/eki/to14_ooboke.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1002, '徳島県', 'ひなの里かつうら', '第35回', 'H23.3', '勝浦郡勝浦町', 'https://www.skr.mlit.go.jp/road/rstation/eki/to15_katsuura.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1003, '徳島県', 'みまの里', '第49回', 'H30.4', '美馬市', 'https://www.skr.mlit.go.jp/road/rstation/eki/to16_mima.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1004, '徳島県', 'いたの', '第53回', 'R2.7', '板野郡板野町', 'https://www.skr.mlit.go.jp/road/rstation/eki/to17_itano.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1005, '徳島県', 'くるくる なると', '第55回', 'R3.6', '鳴門市', 'https://www.skr.mlit.go.jp/road/rstation/eki/to18_naruto.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1006, '香川県', '瀬戸大橋記念公園', '第4回', 'H6.3', '坂出市', 'https://www.skr.mlit.go.jp/road/rstation/eki/ka01_setooohashi.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1007, '香川県', '津田の松原', '第4回', 'H6.3', 'さぬき市', 'https://www.skr.mlit.go.jp/road/rstation/eki/ka02_tsuda.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1008, '香川県', 'ことひき', '第6回', 'H6.8', '観音寺市', 'https://www.skr.mlit.go.jp/road/rstation/eki/ka03_kotohiki.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1009, '香川県', 'ふれあいパークみの', '第9回', 'H7.8', '三豊市', 'https://www.skr.mlit.go.jp/road/rstation/eki/ka04_mino.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1010, '香川県', '小豆島オリーブ公園', '第11回', 'H8.8', '小豆郡小豆島町', 'https://www.skr.mlit.go.jp/road/rstation/eki/ka05_olive.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1011, '香川県', '小豆島ふるさと村', '第11回', 'H8.8', '小豆郡小豆島町', 'https://www.skr.mlit.go.jp/road/rstation/eki/ka06_furusato.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1012, '香川県', '空の夢もみの木パーク', '第12回', 'H9.4', '仲多度郡まんのう町', 'https://www.skr.mlit.go.jp/road/rstation/eki/ka07_mominoki.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1013, '香川県', 'みろく', '第12回', 'H9.4', 'さぬき市', 'https://www.skr.mlit.go.jp/road/rstation/eki/ka08_miroku.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1014, '香川県', 'しおのえ', '第12回', 'H9.4', '高松市', 'https://www.skr.mlit.go.jp/road/rstation/eki/ka09_shionoe.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1015, '香川県', '滝宮', '第13回', 'H9.10', '綾歌郡綾川町', 'https://www.skr.mlit.go.jp/road/rstation/eki/ka10_takinomiya.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1016, '香川県', 'ことなみ', '第14回', 'H10.4', '仲多度郡まんのう町', 'https://www.skr.mlit.go.jp/road/rstation/eki/ka11_kotonami.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1017, '香川県', '恋人の聖地　うたづ臨海公園', '第14回', 'H10.4', '綾歌郡宇多津町', 'https://www.skr.mlit.go.jp/road/rstation/eki/ka12_utadu.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1018, '香川県', 'とよはま', '第15回', 'H11.8', '観音寺市', 'https://www.skr.mlit.go.jp/road/rstation/eki/ka13_toyohama.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1019, '香川県', 'たからだの里さいた', '第15回', 'H11.8', '三豊市', 'https://www.skr.mlit.go.jp/road/rstation/eki/ka14_saita.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1020, '香川県', '大坂城残石記念公園', '第15回', 'H11.8', '小豆郡土庄町', 'https://www.skr.mlit.go.jp/road/rstation/eki/ka15_oosaka.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1021, '香川県', 'ながお', '第17回', 'H13.8', 'さぬき市', 'https://www.skr.mlit.go.jp/road/rstation/eki/ka16_nagao.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1022, '香川県', '香南楽湯', '第17回', 'H13.8', '高松市', 'https://www.skr.mlit.go.jp/road/rstation/eki/ka17_kounan.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1023, '香川県', '源平の里むれ', '第23回', 'H19.3', '高松市', 'https://www.skr.mlit.go.jp/road/rstation/eki/ka18_mure.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1024, '愛媛県', '佐田岬半島ミュージアム', '第1回', 'H5.4', '西宇和郡伊方町', 'https://www.skr.mlit.go.jp/road/rstation/eki/eh01_sadamisaki.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1025, '愛媛県', 'マイントピア別子', '第1回', 'H5.4', '新居浜市', 'https://www.skr.mlit.go.jp/road/rstation/eki/eh02_besshi.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1026, '愛媛県', '日吉夢産地', '第5回', 'H6.4', '北宇和郡鬼北町', 'https://www.skr.mlit.go.jp/road/rstation/eki/eh03_hiyoshi.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1027, '愛媛県', 'ひろた', '第5回', 'H6.4', '伊予郡砥部町', 'https://www.skr.mlit.go.jp/road/rstation/eki/eh04_hirota.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1028, '愛媛県', 'ふたみ', '第6回', 'H6.8', '伊予市', 'https://www.skr.mlit.go.jp/road/rstation/eki/eh05_futami.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1029, '愛媛県', '内子フレッシュパークからり', '第11回', 'H8.8', '喜多郡内子町', 'https://www.skr.mlit.go.jp/road/rstation/eki/eh06_uchiko.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1030, '愛媛県', '伊方きらら館', '第12回', 'H9.4', '西宇和郡伊方町', 'https://www.skr.mlit.go.jp/road/rstation/eki/eh07_ikata.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1031, '愛媛県', 'きなはい屋しろかわ', '第12回', 'H9.4', '西予市', 'https://www.skr.mlit.go.jp/road/rstation/eki/eh08_shirokawa.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1032, '愛媛県', 'みしょうＭＩＣ', '第13回', 'H9.10', '南宇和郡愛南町', 'https://www.skr.mlit.go.jp/road/rstation/eki/eh09_misyou.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1033, '愛媛県', '今治湯ノ浦温泉', '第14回', 'H10.4', '今治市', 'https://www.skr.mlit.go.jp/road/rstation/eki/eh10_imabari.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1034, '愛媛県', '虹の森公園まつの', '第14回', 'H10.4', '北宇和郡松野町', 'https://www.skr.mlit.go.jp/road/rstation/eki/eh11_matsuno.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1035, '愛媛県', '広見森の三角ぼうし', '第14回', 'H10.4', '北宇和郡鬼北町', 'https://www.skr.mlit.go.jp/road/rstation/eki/eh12_hiromi.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1036, '愛媛県', '伯方Ｓ・Ｃパーク', '第15回', 'H11.8', '今治市', 'https://www.skr.mlit.go.jp/road/rstation/eki/eh13_hakata.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1037, '愛媛県', '今治市多々羅しまなみ公園', '第15回', 'H11.8', '今治市', 'https://www.skr.mlit.go.jp/road/rstation/eki/eh14_tatara.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1038, '愛媛県', 'しまなみの駅御島', '第15回', 'H11.8', '今治市', 'https://www.skr.mlit.go.jp/road/rstation/eki/eh15_mishima.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1039, '愛媛県', '小松オアシス', '第16回', 'H12.8', '西条市', 'https://www.skr.mlit.go.jp/road/rstation/eki/eh16_komatsu.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1040, '愛媛県', 'みかわ', '第16回', 'H12.8', '上浮穴郡久万高原町', 'https://www.skr.mlit.go.jp/road/rstation/eki/eh17_mikawa.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1041, '愛媛県', '清流の里ひじかわ', '第17回', 'H13.8', '大洲市', 'https://www.skr.mlit.go.jp/road/rstation/eki/eh18_hijikawa.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1042, '愛媛県', 'よしうみいきいき館', '第18回', 'H14.8', '今治市', 'https://www.skr.mlit.go.jp/road/rstation/eki/eh19_yoshiumi.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1043, '愛媛県', '風早の郷風和里', '第18回', 'H14.8', '松山市', 'https://www.skr.mlit.go.jp/road/rstation/eki/eh20_fuwari.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1044, '愛媛県', 'みま', '第19回', 'H15.8', '宇和島市', 'https://www.skr.mlit.go.jp/road/rstation/eki/eh21_mima.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1045, '愛媛県', '小田の郷せせらぎ', '第21回', 'H17.8', '喜多郡内子町', 'https://www.skr.mlit.go.jp/road/rstation/eki/eh22_oda.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1046, '愛媛県', 'うわじま　きさいや広場', '第30回', 'H21.3', '宇和島市', 'https://www.skr.mlit.go.jp/road/rstation/eki/eh23_uwajima.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1047, '愛媛県', '霧の森', '第34回', 'H22.8', '四国中央市', 'https://www.skr.mlit.go.jp/road/rstation/eki/eh24_kirinomori.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1048, '愛媛県', '八幡浜みなっと', '第39回', 'H25.3', '八幡浜市', 'https://www.skr.mlit.go.jp/road/rstation/eki/eh25_yawatahama.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1049, '愛媛県', '津島やすらぎの里', '第41回', 'H26.4', '宇和島市', 'https://www.skr.mlit.go.jp/road/rstation/eki/eh26_tsushima.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1050, '愛媛県', 'どんぶり館', '第41回', 'H26.4', '西予市', 'https://www.skr.mlit.go.jp/road/rstation/eki/eh27_donburikan.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1051, '愛媛県', '天空の郷さんさん', '第41回', 'H26.4', '上浮穴郡久万高原町', 'https://www.skr.mlit.go.jp/road/rstation/eki/eh28_sansan.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1052, '愛媛県', 'なかやま', '第49回', 'H30.4', '伊予市', 'https://www.skr.mlit.go.jp/road/rstation/eki/eh29_nakayama.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1053, '高知県', '大杉', '第1回', 'H5.4', '長岡郡大豊町', 'https://www.skr.mlit.go.jp/road/rstation/eki/ko01_oosugi.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1054, '高知県', 'すくも', '第1回', 'H5.4', '宿毛市', 'https://www.skr.mlit.go.jp/road/rstation/eki/ko02_sukumo.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1055, '高知県', '大月', '第1回', 'H5.4', '幡多郡大月町', 'https://www.skr.mlit.go.jp/road/rstation/eki/ko03_ootsuki.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1056, '高知県', '四万十大正', '第1回', 'H5.4', '高岡郡四万十町', 'https://www.skr.mlit.go.jp/road/rstation/eki/ko04_taisyou.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1057, '高知県', 'ゆすはら', '第1回', 'H5.4', '高岡郡梼原町', 'https://www.skr.mlit.go.jp/road/rstation/eki/ko05_yusuhara.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1058, '高知県', '南国風良里', '第1回', 'H5.4', '南国市', 'https://www.skr.mlit.go.jp/road/rstation/eki/ko06_nankoku.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1059, '高知県', '美良布', '第1回', 'H5.4', '香美市', 'https://www.skr.mlit.go.jp/road/rstation/eki/ko07_birafu.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1060, '高知県', '布施ヶ坂', '第8回', 'H7.4', '高岡郡津野町', 'https://www.skr.mlit.go.jp/road/rstation/eki/ko08_fusegasaka.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1061, '高知県', 'キラメッセ室戸', '第10回', 'H8.4', '室戸市', 'https://www.skr.mlit.go.jp/road/rstation/eki/ko09_muroto.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1062, '高知県', '土佐和紙工芸村', '第10回', 'H8.4', '吾川郡いの町', 'https://www.skr.mlit.go.jp/road/rstation/eki/ko10_tosawashi.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1063, '高知県', '土佐さめうら', '第13回', 'H9.10', '土佐郡土佐町', 'https://www.skr.mlit.go.jp/road/rstation/eki/ko11_sameura.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1064, '高知県', '大山', '第13回', 'H9.10', '安芸市', 'https://www.skr.mlit.go.jp/road/rstation/eki/ko12_ooyama.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1065, '高知県', 'かわうその里すさき', '第14回', 'H10.4', '須崎市', 'https://www.skr.mlit.go.jp/road/rstation/eki/ko13_susaki.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1066, '高知県', 'あぐり窪川', '第14回', 'H10.4', '高岡郡四万十町', 'https://www.skr.mlit.go.jp/road/rstation/eki/ko14_kubokawa.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1067, '高知県', '木の香', '第15回', 'H11.8', '吾川郡いの町', 'https://www.skr.mlit.go.jp/road/rstation/eki/ko15_konoka.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1068, '高知県', 'めじかの里土佐清水', '第15回', 'H11.8', '土佐清水市', 'https://www.skr.mlit.go.jp/road/rstation/eki/ko16_tosashimizu.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1069, '高知県', 'やす', '第17回', 'H13.8', '香南市', 'https://www.skr.mlit.go.jp/road/rstation/eki/ko17_yasu.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1070, '高知県', '６３３美の里', '第18回', 'H14.8', '吾川郡いの町', 'https://www.skr.mlit.go.jp/road/rstation/eki/ko18_musasabi.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1071, '高知県', '田野駅屋', '第20回', 'H16.8', '安芸郡田野町', 'https://www.skr.mlit.go.jp/road/rstation/eki/ko19_tano.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1072, '高知県', 'ビオスおおがた', '第21回', 'H17.8', '幡多郡黒潮町', 'https://www.skr.mlit.go.jp/road/rstation/eki/ko20_oogata.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1073, '高知県', '四万十とおわ', '第23回', 'H19.3', '高岡郡四万十町', 'https://www.skr.mlit.go.jp/road/rstation/eki/ko21_toowa.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1074, '高知県', 'なぶら土佐佐賀', '第40回', 'H25.10', '幡多郡黒潮町', 'https://www.skr.mlit.go.jp/road/rstation/eki/ko22_saga.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1075, '高知県', 'よって西土佐', '第44回', 'Ｈ27.11', '四万十市', 'https://www.skr.mlit.go.jp/road/rstation/eki/ko23_nishitosa.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1076, '高知県', 'なかとさ', '第47回', 'H29.4', '高岡郡中土佐町', 'https://www.skr.mlit.go.jp/road/rstation/eki/ko24_nakatosa.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1077, '高知県', 'まきのさんの道の駅・佐川', '第58回', 'R5.2', '高岡郡佐川町', 'https://www.skr.mlit.go.jp/road/rstation/eki/ko25_sakawa.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1078, '高知県', '東洋町', '第61回', 'R6.8', '安芸郡東洋町', 'https://www.skr.mlit.go.jp/road/rstation/eki/ko26_toyotown.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1079, '福岡県', '原鶴', '第10回', 'H8.4', '朝倉市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/harazuru/harazuru.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1080, '福岡県', '豊前おこしかけ', '第14回', 'H10.4', '豊前市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/buzen/buzen.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1081, '福岡県', '小石原', '第14回', 'H10.4', '朝倉郡東峰村', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/koishiwara/koishiwara.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1082, '福岡県', 'しんよしとみ', '第15回', 'H11.8', '築上郡上毛町', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/shinyoshitomi/shinyoshitomi.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1083, '福岡県', 'うきは', '第15回', 'H11.8', 'うきは市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/ukiha/ukiha.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1084, '福岡県', 'おおむた', '第16回', 'H12.8', '大牟田市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/omuta/omuta.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1085, '福岡県', 'たちばな', '第20回', 'H16.8', '八女市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/tachibana/tachibana.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1086, '福岡県', 'うすい', '第21回', 'H17.8', '嘉麻市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/usui/usui.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1087, '福岡県', '歓遊舎ひこさん', '第21回', 'H17.8', '田川郡添田町', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/hikosan/hikosan.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1088, '福岡県', 'むなかた', '第25回', 'H20.4', '宗像市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/munakata/munakata.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1089, '福岡県', 'くるめ', '第27回', 'H20.5', '久留米市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/kurume/kurume.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1090, '福岡県', '香春', '第32回', 'H21.7', '田川郡香春町', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/kawara/kawara.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1091, '福岡県', 'おおき', '第33回', 'H22.3', '三潴郡大木町', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/ooki/ooki.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1092, '福岡県', 'おおとう桜街道', '第34回', 'H22.8', '田川郡大任町', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/ootousakurakaidou/ootousakurakaidou.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1093, '福岡県', 'みやま', '第35回', 'H23.3', 'みやま市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/miyama/miyama.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1094, '福岡県', 'いとだ', '第35回', 'H23.3', '田川郡糸田町', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/itoda/itoda.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1095, '福岡県', '筑前みなみの里', '第51回', 'R1.6', '朝倉郡筑前町', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/chikuzen/chikuzen.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1096, '佐賀県', '鹿島', '第5回', 'H6.4', '鹿島市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/kashima/kashima.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1097, '佐賀県', '厳木', '第6回', 'H6.8', '唐津市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/kyuragi/kyuragi.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1098, '佐賀県', '伊万里', '第8回', 'H7.4', '伊万里市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/imari/imari.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1099, '佐賀県', '桃山天下市', '第12回', 'H9.4', '唐津市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/momoyama/momoyama.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1100, '佐賀県', '山内', '第14回', 'H10.4', '武雄市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/yamauchi/yamauchi.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1101, '佐賀県', '大和', '第18回', 'H14.8', '佐賀市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/yamato/yamato.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1102, '佐賀県', '吉野ヶ里', '第23回', 'H19.3', '神埼郡吉野ヶ里町', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/yoshino/yoshino.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1103, '佐賀県', '太良', '第23回', 'H19.3', '藤津郡太良町', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/tara/tara.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1104, '佐賀県', 'しろいし', '第46回', 'Ｈ28.10', '杵島郡白石町', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/shiroishi/shiroishi.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1105, '佐賀県', 'うれしの まるく', '第56回', 'R4.2', '嬉野市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/ureshino/ureshino.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1106, '佐賀県', 'かみみね', '第61回', 'R6.8', '三養基郡上峰町', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1107, '長崎県', '生月大橋', '第1回', 'H5.4', '平戸市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/ikitsuki/ikitsuki.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1108, '長崎県', 'ひまわり', '第14回', 'H10.4', '南島原市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/himawari/himawari.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1109, '長崎県', '昆虫の里たびら', '第16回', 'H12.8', '平戸市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/tabira/tabira.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1110, '長崎県', '彼杵の荘', '第17回', 'H13.8', '東彼杵郡東彼杵町', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/sonogi/sonogi.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1111, '長崎県', 'さいかい', '第19回', 'H15.8', '西海市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/saikai/saikai.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1112, '長崎県', '夕陽が丘そとめ', '第21回', 'H17.8', '長崎市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/sotome/sotome.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1113, '長崎県', '松浦海のふるさと館', '第21回', 'H17.8', '松浦市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/matuura/matuura.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1114, '長崎県', '遣唐使ふるさと館', '第22回', 'H18.8', '五島市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/kentoushi/kentoushi.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1115, '長崎県', '鷹ら島', '第30回', 'H21.3', '松浦市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/takarajima/takarajima.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1116, '長崎県', 'させぼっくす　９９', '第44回', 'Ｈ27.11', '佐世保市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/sasebox99/sasebox99-11.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1117, '長崎県', '長崎街道鈴田峠', '第44回', 'Ｈ27.11', '大村市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/suzutatouge/suzutatouge.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1118, '長崎県', '２５１いいもりじゃがーロード', '第62回', 'R7.1', '諫早市', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1119, '熊本県', '小国', '第1回', 'H5.4', '阿蘇郡小国町', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/oguni/oguni.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1120, '熊本県', '波野', '第1回', 'H5.4', '阿蘇市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/namino/namino.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1121, '熊本県', '旭志', '第1回', 'H5.4', '菊池市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/kyokushi/kyokushi.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1122, '熊本県', '大津', '第3回', 'H5.11', '菊池郡大津町', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/ozu/ozu.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1123, '熊本県', '坂本', '第5回', 'H6.4', '八代市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/sakamoto/sakamoto.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1124, '熊本県', '不知火', '第5回', 'H6.4', '宇城市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/shiranui/shiranui.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1125, '熊本県', '有明', '第8回', 'H7.4', '天草市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/ariake/ariake.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1126, '熊本県', '鹿北', '第10回', 'H8.4', '山鹿市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/kahoku/kahoku.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1127, '熊本県', '七城メロンドーム', '第15回', 'H11.8', '菊池市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/shichijyo/shichijyo.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1128, '熊本県', '泗水', '第15回', 'H11.8', '菊池市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/shisui/shisui.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1129, '熊本県', 'きくすい', '第15回', 'H11.8', '玉名郡和水町', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/kikusui/kikusui.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1130, '熊本県', '清和文楽邑', '第16回', 'H12.8', '上益城郡山都町', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/seiwa/seiwa.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1131, '熊本県', '通潤橋', '第16回', 'H12.8', '上益城郡山都町', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/tujyunkyo/tujyunkyo.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1132, '熊本県', '竜北', '第18回', 'H14.8', '八代郡氷川町', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/ryuhoku/ryuhoku.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1133, '熊本県', '錦', '第18回', 'H14.8', '球磨郡錦町', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/nishiki/nishiki.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1134, '熊本県', 'たのうら', '第19回', 'H15.8', '葦北郡芦北町', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/tanoura/tanoura.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1135, '熊本県', '子守唄の里　五木', '第19回', 'H15.8', '球磨郡五木村', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/itsuki/itsuki.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1136, '熊本県', '宇土マリーナ', '第21回', 'H17.8', '宇土市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/uto/uto.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1137, '熊本県', '阿蘇', '第27回', 'H20.5', '阿蘇市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/aso/aso.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1138, '熊本県', 'みなまた', '第30回', 'H21.3', '水俣市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/minamata/minamata.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1139, '熊本県', 'うき', '第33回', 'H22.3', '宇城市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/uki/uki.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1140, '熊本県', 'そよ風パーク', '第37回', 'H24.3', '上益城郡山都町', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/soyokaze/soyokaze.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1141, '熊本県', '大野温泉', '第37回', 'H24.3', '葦北郡芦北町', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/oonoonsen/oonoonsen.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1142, '熊本県', '美里「佐俣の湯」', '第40回', 'H25.10', '下益城郡美里町', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/misatosamatanoyu/misatosamatanoyu.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `roadstations` (`id`, `prefectures`, `Stationname`, `Registrationtimes`, `Registrationdate`, `Location`, `Hpaddress`, `memo`, `address`, `tel`, `businesshours`, `holiday`, `parking`, `access`, `facilities`, `service`, `event`, `product`, `food`, `souvenir`, `onsen`, `campsite`, `experience`, `other`, `image1`, `image2`, `image3`, `image4`, `image5`, `created_at`, `updated_at`) VALUES
(1143, '熊本県', '上天草さんぱーる', '第43回', 'H27.4', '上天草市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/kamiamakusa/kamiamakusa.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1144, '熊本県', 'うしぶか海彩館', '第43回', 'H27.4', '天草市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/ushibuka/ushibuka.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1145, '熊本県', 'あそ望の郷くぎの', '第43回', 'H27.4', '阿蘇郡南阿蘇村', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/asobounosato/asobounosato.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1146, '熊本県', '水辺プラザかもと', '第44回', 'Ｈ27.11', '山鹿市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/mizubeplazakamoto/kamoto.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1147, '熊本県', 'すいかの里植木', '第45回', 'Ｈ28.4', '熊本市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/suikanosatoueki/suika.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1148, '熊本県', '芦北でこぽん', '第45回', 'Ｈ28.4', '葦北郡芦北町', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/asikitadekopon/asikitadekopon.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1149, '熊本県', '﨑津', '第49回', 'H30.4', '天草市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/sakitsu/sakitsu.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1150, '熊本県', '天草市イルカセンター', '第50回', 'H31.3', '天草市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/amakusairuka/amakusairuka.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1151, '熊本県', '人吉', '第50回', 'H31.3', '人吉市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/hitoyoshi/hitoyoshi.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1152, '熊本県', '宮地岳かかしの里', '第52回', 'R2.3', '天草市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/miyajidake/miyajidake.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1153, '熊本県', '東陽', '第53回', 'R2.7', '八代市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/touyou/touyou.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1154, '熊本県', '秘境の郷いずみ', '第60回', 'R6.2', '八代市', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1155, '大分県', '原尻の滝', '第6回', 'H6.8', '豊後大野市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/harajiri/harajiri.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1156, '大分県', '宇目', '第9回', 'H7.8', '佐伯市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/ume/ume.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1157, '大分県', '竹田', '第10回', 'H8.4', '竹田市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/takeda/takeda.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1158, '大分県', '佐賀関', '第12回', 'H9.4', '大分市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/saganoseki/saganoseki.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1159, '大分県', 'やまくに', '第12回', 'H9.4', '中津市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/yamakuni/yamakuni.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1160, '大分県', '耶馬トピア', '第12回', 'H9.4', '中津市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/yaba/yaba.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1161, '大分県', 'あさじ', '第15回', 'H11.8', '豊後大野市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/asaji/asaji.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1162, '大分県', 'いんない', '第15回', 'H11.8', '宇佐市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/innai/innai.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1163, '大分県', 'せせらぎ郷かみつえ', '第15回', 'H11.8', '日田市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/kamitsue/kamitsue.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1164, '大分県', 'やよい', '第16回', 'H12.8', '佐伯市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/yayoi/yayoi.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1165, '大分県', '鯛生金山', '第16回', 'H12.8', '日田市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/taio/taio.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1166, '大分県', 'きよかわ', '第16回', 'H12.8', '豊後大野市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/kiyokawa/kiyokawa.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1167, '大分県', 'ゆふいん', '第19回', 'H15.8', '由布市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/yuhuin/yuhuin.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1168, '大分県', 'みえ', '第20回', 'H16.8', '豊後大野市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/mie/mie.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1169, '大分県', 'くにさき', '第20回', 'H16.8', '国東市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/kunisaki/kunisaki.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1170, '大分県', '水辺の郷おおやま', '第20回', 'H16.8', '日田市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/oyama/oyama.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1171, '大分県', 'かまえ', '第21回', 'H17.8', '佐伯市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/kamae/kamae.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1172, '大分県', 'ながゆ温泉', '第22回', 'H18.8', '竹田市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/nagayu/nagayu.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1173, '大分県', 'おおの', '第22回', 'H18.8', '豊後大野市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/oono/oono.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1174, '大分県', 'くにみ', '第22回', 'H18.8', '国東市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/kunimi/kunimi.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1175, '大分県', '童話の里　くす', '第30回', 'H21.3', '玖珠郡玖珠町', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/kusu/kusu.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1176, '大分県', 'すごう', '第33回', 'H22.3', '竹田市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/sugou/sugou.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1177, '大分県', 'なかつ', '第41回', 'H26.4', '中津市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/nakatu/nakatu.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1178, '大分県', '慈恩の滝　くす', '第45回', 'Ｈ28.4', '玖珠郡玖珠町', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/jionnotakikusu/jionnotakikusu.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1179, '大分県', 'のつはる', '第50回', 'H31.3', '大分市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/notsuharu/notsuharu.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1180, '大分県', 'たのうらら', '第59回', 'R5.8', '大分市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/tanoura/tanoura.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1181, '宮崎県', '高岡', '第1回', 'H5.4', '宮崎市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/takaoka/takaoka.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1182, '宮崎県', '北川はゆま', '第5回', 'H6.4', '延岡市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/kitagawa/kitagawa.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1183, '宮崎県', '青雲橋', '第5回', 'H6.4', '西臼杵郡日之影町', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/seiunbashi/seiunbashi.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1184, '宮崎県', '山之口', '第5回', 'H6.4', '都城市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/yamanokuchi/yamanokuchi.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1185, '宮崎県', '北浦', '第10回', 'H8.4', '延岡市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/kitaura/kitaura.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1186, '宮崎県', '田野', '第14回', 'H10.4', '宮崎市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/tano/tano.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1187, '宮崎県', '酒谷', '第15回', 'H11.8', '日南市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/sakatani/sakatani.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1188, '宮崎県', 'とうごう', '第15回', 'H11.8', '日向市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/togo/togo.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1189, '宮崎県', '都城NiQLL', '第17回', 'H13.8', '都城市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/miyakonojyo/miyakonojyo.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1190, '宮崎県', 'ゆ～ぱるのじり', '第17回', 'H13.8', '小林市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/yuparu/yuparu.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1191, '宮崎県', 'なんごう', '第17回', 'H13.8', '日南市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/nango/nango.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1192, '宮崎県', '日向', '第18回', 'H14.8', '日向市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/hyuga/hyuga.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1193, '宮崎県', '高千穂', '第18回', 'H14.8', '西臼杵郡高千穂町', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/takachiho/takachiho.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1194, '宮崎県', 'フェニックス', '第20回', 'H16.8', '宮崎市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/phoenix/phoenix.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1195, '宮崎県', 'つの', '第38回', 'H24.9', '児湯郡都農町', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/tuno/tuno.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1196, '宮崎県', 'えびの', '第38回', 'H24.9', 'えびの市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/ebino/ebino.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1197, '宮崎県', '北方よっちみろ屋', '第42回', 'H26.10', '延岡市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/kitakatayochimiroya/kitakatayocchimiroya.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1198, '宮崎県', 'くしま', '第53回', 'R2.7', '串間市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/kushima/kushima.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1199, '宮崎県', 'きたごう', '第58回', 'R5.2', '日南市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/kitagou/kitagou.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1200, '鹿児島県', '喜入', '第5回', 'H6.4', '鹿児島市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/kiire/kiire.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1201, '鹿児島県', '霧島', '第5回', 'H6.4', '霧島市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/kirishima/kirishima.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1202, '鹿児島県', '樋脇', '第6回', 'H6.8', '薩摩川内市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/hiwaki/hiwaki.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1203, '鹿児島県', '松山', '第8回', 'H7.4', '志布志市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/matsuyama/matsuyama.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1204, '鹿児島県', '阿久根', '第9回', 'H7.8', '阿久根市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/akune/akune.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1205, '鹿児島県', '長島', '第10回', 'H8.4', '出水郡長島町', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/nagashima/nagashima.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1206, '鹿児島県', 'くにの松原おおさき', '第14回', 'H10.4', '曽於郡大崎町', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/osaki/osaki.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1207, '鹿児島県', '根占', '第14回', 'H10.4', '肝属郡南大隅町', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/nejime/nejime.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1208, '鹿児島県', '川辺やすらぎの郷', '第15回', 'H11.8', '南九州市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/kawanabe/kawanabe.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1209, '鹿児島県', '奄美大島住用', '第16回', 'H12.8', '奄美市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/amami/amami.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1210, '鹿児島県', '桜島', '第16回', 'H12.8', '鹿児島市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/sakurajima/sakurajima.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1211, '鹿児島県', 'きんぽう木花館', '第17回', 'H13.8', '南さつま市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/kinpo/kinpo.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1212, '鹿児島県', 'おおすみ弥五郎伝説の里', '第18回', 'H14.8', '曽於市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/osumi/osumi.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1213, '鹿児島県', 'たからべ', '第20回', 'H16.8', '曽於市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/takarabe/takarabe.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1214, '鹿児島県', 'いぶすき', '第20回', 'H16.8', '指宿市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/ibusuki/ibusuki.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1215, '鹿児島県', 'たるみず', '第20回', 'H16.8', '垂水市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/tarumizu/tarumizu.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1216, '鹿児島県', 'すえよし', '第21回', 'H17.8', '曽於市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/sueyosi/sueyosi.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1217, '鹿児島県', '黒之瀬戸だんだん市場', '第33回', 'H22.3', '出水郡長島町', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/kuronoseto/kuronoseto.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1218, '鹿児島県', '山川港活お海道', '第36回', 'H23.8', '指宿市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/iokaidou/iokaidou.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1219, '鹿児島県', '錦江にしきの里', '第40回', 'H25.10', '肝属郡錦江町', 'http://www.qsr.mlit.go.jp/n-michi//michi_no_eki/kobetu/kinnkounisikinosato/kinnpounisikinosato.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1220, '鹿児島県', '野方あらさの', '第42回', 'H26.10', '曽於郡大崎町', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/nokataarasano/nokataarasano.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1221, '鹿児島県', 'たるみずはまびら', '第49回', 'H30.4', '垂水市', 'http://www.qsr.mlit.go.jp/n-michi/michi_no_eki/kobetu/tarumizuhamabira/tarumizuhamabira.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1222, '鹿児島県', 'とくのしま', '第60回', 'R6.2', '大島郡徳之島町', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1223, '沖縄県', '許田', '第5回', 'H6.4', '名護市', 'http://www.dc.ogb.go.jp/road/Michi-no-Eki/kyoda.htm', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1224, '沖縄県', 'おおぎみ', '第15回', 'H11.8', '国頭郡大宜味村', 'http://www.dc.ogb.go.jp/road/Michi-no-Eki/oogimi.htm', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1225, '沖縄県', 'ゆいゆい国頭', '第15回', 'H11.8', '国頭郡国頭村', 'http://www.dc.ogb.go.jp/road/Michi-no-Eki/kunigami.htm', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1226, '沖縄県', 'かでな', '第19回', 'H15.8', '中頭郡嘉手納町', 'http://www.dc.ogb.go.jp/road/Michi-no-Eki/kadena.htm', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1227, '沖縄県', '喜名番所', '第22回', 'H18.8', '中頭郡読谷村', 'http://www.dc.ogb.go.jp/road/Michi-no-Eki/kinabansyo.html', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1228, '沖縄県', '豊崎', '第29回', 'H20.12', '豊見城市', 'http://www.dc.ogb.go.jp/road/Michi-no-Eki/toyosaki.htm', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1229, '沖縄県', 'いとまん', '第31回', 'H21.6', '糸満市', 'http://www.dc.ogb.go.jp/road/Michi-no-Eki/itoman.htm', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1230, '沖縄県', 'ぎのざ', '第42回', 'H26.10', '国頭郡宜野座村', 'http://www.dc.ogb.go.jp/road/Michi-no-Eki/ginoza.htm', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1231, '沖縄県', 'サンライズひがし', '第52回', 'R2.3', '国頭郡東村', 'http://www.dc.ogb.go.jp/road/Michi-no-Eki/higashi.htm', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1232, '沖縄県', 'やんばるパイナップルの丘安波', '第55回', 'R3.6', '国頭郡国頭村', 'http://www.dc.ogb.go.jp/road/Michi-no-Eki/aha.htm', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- テーブルの構造 `sessions`
--

DROP TABLE IF EXISTS `sessions`;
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
('jQzsrFhgJajPzwqiZC6jdwjSQjoinEzr6Fko48SR', 1, '192.168.0.8', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'YTo1OntzOjY6Il90b2tlbiI7czo0MDoicjhGdzk2d0I2anNRRDNHNTdRcFZJSjRDYnBWWTBlZE9pSW04VG5aNSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6NDg6Imh0dHBzOi8vMTkyLjE2OC4wLjUwL2wxMl8yMDI1ZWhpbWUvcHVibGljL29uc2VucyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fXM6MzoidXJsIjthOjA6e31zOjUwOiJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI7aToxO30=', 1754075513);

-- --------------------------------------------------------

--
-- テーブルの構造 `teams`
--

DROP TABLE IF EXISTS `teams`;
CREATE TABLE `teams` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL COMMENT 'チーム名',
  `event_id` bigint(20) UNSIGNED NOT NULL COMMENT 'events.id とリンク（参加イベント）',
  `user_id` bigint(20) UNSIGNED NOT NULL COMMENT 'users.id とリンク（代表ユーザー）',
  `address` varchar(255) DEFAULT NULL COMMENT '住所',
  `tel` varchar(50) DEFAULT NULL COMMENT '電話番号',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- テーブルのデータのダンプ `teams`
--

INSERT INTO `teams` (`id`, `name`, `event_id`, `user_id`, `address`, `tel`, `created_at`, `updated_at`) VALUES
(1, '伊予清水屋スタジオ', 1, 1, '松山市石風呂町', '000-000-0000', '2025-08-01 01:24:39', '2025-08-01 10:09:19'),
(2, 'Freee-Hit Online', 2, 2, '松山市', '000-000-0000', '2025-08-01 01:33:06', '2025-08-01 10:09:30');

-- --------------------------------------------------------

--
-- テーブルの構造 `tourist_spots`
--

DROP TABLE IF EXISTS `tourist_spots`;
CREATE TABLE `tourist_spots` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL COMMENT '観光地名',
  `description` text DEFAULT NULL COMMENT '説明',
  `address` varchar(255) DEFAULT NULL COMMENT '住所',
  `tel` varchar(50) DEFAULT NULL COMMENT '電話番号',
  `website` varchar(255) DEFAULT NULL COMMENT 'ウェブサイトURL',
  `access` varchar(255) DEFAULT NULL COMMENT 'アクセス方法',
  `opening_hours` varchar(255) DEFAULT NULL COMMENT '営業時間',
  `holiday` varchar(255) DEFAULT NULL COMMENT '定休日',
  `image_url` varchar(255) DEFAULT NULL COMMENT '画像URL',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- テーブルの構造 `users`
--

DROP TABLE IF EXISTS `users`;
CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `role` int(11) NOT NULL DEFAULT 0,
  `teams_id` bigint(20) UNSIGNED NOT NULL DEFAULT 0 COMMENT '所属チームID（teams.id とリンク、デフォルト0）',
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- テーブルのデータのダンプ `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `role`, `teams_id`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'iyo.shimizuya', 'iyo.shimizuya@gmail.com', NULL, '$2y$12$oPuVcN/5WDO8Dyr73i6rZeM.uYcpIc/26uPrlwBWquEKXDwwuvC4q', 9, 0, NULL, '2025-07-31 23:04:17', '2025-07-31 23:04:17'),
(2, 'yasutaka@sh', 'yasutaka@sh', NULL, '$2y$12$rND.wvlOWEcsa/io2.JcY.RYTTkQ.P7c6TufeawJFmCwZdH4g0L9K', 2, 0, NULL, '2025-07-31 23:05:33', '2025-07-31 23:05:33'),
(3, 'shimimane@sh', 'shimimane@sh', NULL, '$2y$12$JhLRU2QrGzWZ2Lwl3motfeAEdGCHvhOSgq5iSfLe22m.ffX2NHlem', 2, 0, NULL, '2025-07-31 23:05:49', '2025-07-31 23:05:49'),
(4, 'guest@sh', 'guest@sh', NULL, '$2y$12$FjfpaJHMY7.qbezm.HCxveVLAajR5UosAIm68l2HHoxmqmhBWuy9.', 0, 0, NULL, '2025-07-31 23:06:03', '2025-07-31 23:06:03'),
(5, 'member@sh', 'member@sh', NULL, '$2y$12$G4U4O3lC3kaypNCYViwhquRcm1PS182Wz/XxCSPeZ0DISYLnjtJlC', 1, 0, NULL, '2025-07-31 23:06:21', '2025-07-31 23:06:21');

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
-- テーブルのインデックス `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- テーブルのインデックス `teams`
--
ALTER TABLE `teams`
  ADD PRIMARY KEY (`id`),
  ADD KEY `teams_event_id_index` (`event_id`),
  ADD KEY `teams_user_id_index` (`user_id`);

--
-- テーブルのインデックス `tourist_spots`
--
ALTER TABLE `tourist_spots`
  ADD PRIMARY KEY (`id`);

--
-- テーブルのインデックス `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`),
  ADD KEY `users_teams_id_index` (`teams_id`);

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
  MODIFY `department_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '部署ID', AUTO_INCREMENT=3;

--
-- テーブルの AUTO_INCREMENT `employees`
--
ALTER TABLE `employees`
  MODIFY `employee_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '社員ID';

--
-- テーブルの AUTO_INCREMENT `events`
--
ALTER TABLE `events`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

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
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=40;

--
-- テーブルの AUTO_INCREMENT `onsens`
--
ALTER TABLE `onsens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=63;

--
-- テーブルの AUTO_INCREMENT `photos`
--
ALTER TABLE `photos`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- テーブルの AUTO_INCREMENT `positions`
--
ALTER TABLE `positions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- テーブルの AUTO_INCREMENT `teams`
--
ALTER TABLE `teams`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- テーブルの AUTO_INCREMENT `tourist_spots`
--
ALTER TABLE `tourist_spots`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- テーブルの AUTO_INCREMENT `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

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
