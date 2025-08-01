-- phpMyAdmin SQL Dump
-- version 5.2.1deb3
-- https://www.phpmyadmin.net/
--
-- ホスト: localhost:3306
-- 生成日時: 2025 年 7 月 31 日 09:36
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
-- テーブルのインデックス `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- ダンプしたテーブルの AUTO_INCREMENT
--

--
-- テーブルの AUTO_INCREMENT `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
