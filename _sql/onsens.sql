-- phpMyAdmin SQL Dump
-- version 5.2.1deb3
-- https://www.phpmyadmin.net/
--
-- ホスト: localhost:3306
-- 生成日時: 2025 年 8 月 01 日 18:43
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

--
-- ダンプしたテーブルのインデックス
--

--
-- テーブルのインデックス `onsens`
--
ALTER TABLE `onsens`
  ADD PRIMARY KEY (`id`);

--
-- ダンプしたテーブルの AUTO_INCREMENT
--

--
-- テーブルの AUTO_INCREMENT `onsens`
--
ALTER TABLE `onsens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=63;
COMMIT;
