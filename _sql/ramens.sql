-- phpMyAdmin SQL Dump
-- version 5.2.1deb3
-- https://www.phpmyadmin.net/
--
-- ホスト: localhost:3306
-- 生成日時: 2025 年 8 月 01 日 18:59
-- サーバのバージョン： 8.0.42-0ubuntu0.24.04.1
-- PHP のバージョン: 8.4.8

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- データベース: `l12_conohavps`
--

-- --------------------------------------------------------

--
-- テーブルの構造 `ramens`
--

DROP TABLE IF EXISTS `ramens`;
CREATE TABLE `ramens` (
  `position` int NOT NULL,
  `url` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `name` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `description` text COLLATE utf8mb4_general_ci,
  `image` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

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

--
-- ダンプしたテーブルのインデックス
--

--
-- テーブルのインデックス `ramens`
--
ALTER TABLE `ramens`
  ADD PRIMARY KEY (`position`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
