-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Anamakine: 127.0.0.1:3306
-- Üretim Zamanı: 27 Kas 2025, 14:23:14
-- Sunucu sürümü: 8.3.0
-- PHP Sürümü: 8.2.18

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Veritabanı: `pia_yazilim`
--

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `basvurular`
--

DROP TABLE IF EXISTS `basvurular`;
CREATE TABLE IF NOT EXISTS `basvurular` (
  `basvuru_id` int NOT NULL AUTO_INCREMENT,
  `tc_kimlik` varchar(11) COLLATE utf8mb4_turkish_ci NOT NULL,
  `ad_soyad` varchar(200) COLLATE utf8mb4_turkish_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_turkish_ci NOT NULL,
  `egitim_durumu` varchar(50) COLLATE utf8mb4_turkish_ci NOT NULL,
  `motivasyon_metni` text COLLATE utf8mb4_turkish_ci NOT NULL,
  `ozgecmis_path` varchar(500) COLLATE utf8mb4_turkish_ci DEFAULT NULL,
  `ogrenci_belgesi_path` varchar(500) COLLATE utf8mb4_turkish_ci DEFAULT NULL,
  `ip_adresi` varchar(45) COLLATE utf8mb4_turkish_ci DEFAULT NULL,
  `durum` varchar(20) COLLATE utf8mb4_turkish_ci DEFAULT 'beklemede',
  `ai_puani` int DEFAULT '0',
  `ai_ozeti` varchar(250) COLLATE utf8mb4_turkish_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`basvuru_id`),
  UNIQUE KEY `tc_kimlik` (`tc_kimlik`)
) ENGINE=InnoDB AUTO_INCREMENT=97 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;

--
-- Tablo döküm verisi `basvurular`
--

INSERT INTO `basvurular` (`basvuru_id`, `tc_kimlik`, `ad_soyad`, `email`, `egitim_durumu`, `motivasyon_metni`, `ozgecmis_path`, `ogrenci_belgesi_path`, `ip_adresi`, `durum`, `ai_puani`, `ai_ozeti`, `created_at`, `updated_at`) VALUES
(26, '20100000001', 'Kerem Yıldız', 'kerem01@mail.com', 'lisans', 'Yazılım alanında kendimi geliştirmek istiyorum.', 'cv/kerem01.pdf', 'ogr/kerem01.pdf', '192.168.10.1', 'beklemede', 0, NULL, '2025-01-11 08:42:00', '2025-11-27 14:18:40'),
(27, '20100000002', 'Simge Arslan', 'simge02@mail.com', 'lisans', 'Veri analizinde uzmanlaşmak istiyorum.', 'cv/simge02.pdf', 'ogr/simge02.pdf', '192.168.10.2', 'beklemede', 0, NULL, '2025-01-28 12:10:00', '2025-11-27 14:18:40'),
(28, '20100000003', 'Onur Güneş', 'onur03@mail.com', 'yuksek_lisans', 'Backend geliştirme üzerine yoğunlaşmak istiyorum.', 'cv/onur03.pdf', 'ogr/onur03.pdf', '192.168.10.3', 'beklemede', 0, NULL, '2025-02-07 06:55:00', '2025-11-27 14:18:40'),
(29, '20100000004', 'İrem Can', 'irem04@mail.com', 'lisans', 'Mobil uygulama geliştirme alanında ilerlemek istiyorum.', 'cv/irem04.pdf', 'ogr/irem04.pdf', '192.168.10.4', 'beklemede', 0, NULL, '2025-02-21 09:34:00', '2025-11-27 14:18:40'),
(30, '20100000005', 'Hakan Keskin', 'hakan05@mail.com', 'lisan_mezunu', 'Full-stack developer olmak istiyorum.', 'cv/hakan05.pdf', 'ogr/hakan05.pdf', '192.168.10.5', 'beklemede', 0, NULL, '2025-03-03 11:21:00', '2025-11-27 14:18:40'),
(31, '20100000006', 'Selin Polat', 'selin06@mail.com', 'lisans', 'Yapay zeka projelerinde yer almak istiyorum.', 'cv/selin06.pdf', 'ogr/selin06.pdf', '192.168.10.6', 'beklemede', 0, NULL, '2025-03-19 07:05:00', '2025-11-27 14:18:40'),
(32, '20100000007', 'Barış Tekin', 'baris07@mail.com', 'lisans', 'Siber güvenlik alanına yönelmek istiyorum.', 'cv/baris07.pdf', 'ogr/baris07.pdf', '192.168.10.7', 'beklemede', 0, NULL, '2025-04-01 14:33:00', '2025-11-27 14:18:40'),
(33, '20100000008', 'Gizem Aydın', 'gizem08@mail.com', 'yuksek_lisans', 'Veri bilimi alanında çalışmak istiyorum.', 'cv/gizem08.pdf', 'ogr/gizem08.pdf', '192.168.10.8', 'beklemede', 0, NULL, '2025-04-16 06:14:00', '2025-11-27 14:18:40'),
(34, '20100000009', 'Tolga Karaca', 'tolga09@mail.com', 'lisans', 'React teknolojisinde uzmanlaşmak istiyorum.', 'cv/tolga09.pdf', 'ogr/tolga09.pdf', '192.168.10.9', 'beklemede', 0, NULL, '2025-04-29 10:40:00', '2025-11-27 14:18:40'),
(35, '20100000010', 'Esra Altun', 'esra10@mail.com', 'lisans', 'Machine learning öğrenmek istiyorum.', 'cv/esra10.pdf', 'ogr/esra10.pdf', '192.168.10.10', 'beklemede', 0, NULL, '2025-05-12 13:25:00', '2025-11-27 14:18:40'),
(36, '20100000011', 'Mert Çelik', 'mert11@mail.com', 'lisans', 'Web geliştirme alanında ilerlemek istiyorum.', 'cv/mert11.pdf', 'ogr/mert11.pdf', '192.168.10.11', 'beklemede', 0, NULL, '2025-05-30 08:50:00', '2025-11-27 14:18:40'),
(37, '20100000012', 'Buse Acar', 'buse12@mail.com', 'lisans', 'Android geliştirme alanında tecrübe kazanmak istiyorum.', 'cv/buse12.pdf', 'ogr/buse12.pdf', '192.168.10.12', 'beklemede', 0, NULL, '2025-06-08 12:12:00', '2025-11-27 14:18:40'),
(38, '20100000013', 'Furkan Doğan', 'furkan13@mail.com', 'lizans', 'API geliştirme alanında ilerlemek istiyorum.', 'cv/furkan13.pdf', 'ogr/furkan13.pdf', '192.168.10.13', 'beklemede', 0, NULL, '2025-06-21 06:44:00', '2025-11-27 14:18:40'),
(39, '20100000014', 'Nisa Er', 'nisa14@mail.com', 'lisans', 'Veri tabanı uzmanı olmak istiyorum.', 'cv/nisa14.pdf', 'ogr/nisa14.pdf', '192.168.10.14', 'beklemede', 0, NULL, '2025-07-04 11:33:00', '2025-11-27 14:18:40'),
(40, '20100000015', 'Kaan Sezer', 'kaan15@mail.com', 'lisans', 'Python ile veri bilimi öğrenmek istiyorum.', 'cv/kaan15.pdf', 'ogr/kaan15.pdf', '192.168.10.15', 'beklemede', 0, NULL, '2025-07-17 09:11:00', '2025-11-27 14:18:40'),
(41, '20100000016', 'Melisa Turan', 'melisa16@mail.com', 'lisans', 'Arayüz tasarım yeteneklerimi geliştirmek istiyorum.', 'cv/melisa16.pdf', 'ogr/melisa16.pdf', '192.168.10.16', 'beklemede', 0, NULL, '2025-08-01 06:32:00', '2025-11-27 14:18:40'),
(42, '20100000017', 'Oğuzhan Kılıç', 'oguzhan17@mail.com', 'lisans', 'Laravel backend developer olmak istiyorum.', 'cv/oguzhan17.pdf', 'ogr/oguzhan17.pdf', '192.168.10.17', 'beklemede', 0, NULL, '2025-08-18 13:41:00', '2025-11-27 14:18:40'),
(43, '20100000018', 'Nilay Aksoy', 'nilay18@mail.com', 'lisans', 'Data analyst olmak istiyorum.', 'cv/nilay18.pdf', 'ogr/nilay18.pdf', '192.168.10.18', 'beklemede', 0, NULL, '2025-09-02 07:50:00', '2025-11-27 14:18:40'),
(44, '20100000019', 'Efe Akın', 'efe19@mail.com', 'lisans', 'Mobil oyun geliştirmek istiyorum.', 'cv/efe19.pdf', 'ogr/efe19.pdf', '192.168.10.19', 'beklemede', 0, NULL, '2025-09-19 08:28:00', '2025-11-27 14:18:40'),
(45, '20100000020', 'Sude Erol', 'sude20@mail.com', 'lisans', 'UI/UX alanında kendimi geliştirmek istiyorum.', 'cv/sude20.pdf', 'ogr/sude20.pdf', '192.168.10.20', 'beklemede', 0, NULL, '2025-09-30 11:17:00', '2025-11-27 14:18:40'),
(46, '20100000021', 'Mustafa Çetin', 'mustafa21@mail.com', 'lisans', 'Web projelerinde görev almak istiyorum.', 'cv/mustafa21.pdf', 'ogr/mustafa21.pdf', '192.168.10.21', 'beklemede', 0, NULL, '2025-10-12 10:00:00', '2025-11-27 14:18:40'),
(47, '20100000022', 'Gamze Yavuz', 'gamze22@mail.com', 'lisans', 'Back-end geliştirme öğrenmek istiyorum.', 'cv/gamze22.pdf', 'ogr/gamze22.pdf', '192.168.10.22', 'beklemede', 0, NULL, '2025-10-27 13:09:00', '2025-11-27 14:18:40'),
(48, '20100000023', 'Arda Ünal', 'arda23@mail.com', 'lisans', 'Javascript alanında gelişmek istiyorum.', 'cv/arda23.pdf', 'ogr/arda23.pdf', '192.168.10.23', 'beklemede', 0, NULL, '2025-11-04 06:48:00', '2025-11-27 14:18:40'),
(49, '20100000024', 'İlayda İnce', 'ilayda24@mail.com', 'lisans', 'Veri tabanı yönetimi öğrenmek istiyorum.', 'cv/ilayda24.pdf', 'ogr/ilayda24.pdf', '192.168.10.24', 'beklemede', 0, NULL, '2025-11-20 12:33:00', '2025-11-27 14:18:40'),
(50, '20100000025', 'Tuna Akbay', 'tuna25@mail.com', 'lisans', 'Siber güvenlik alanında sertifikalar almak istiyorum.', 'cv/tuna25.pdf', 'ogr/tuna25.pdf', '192.168.10.25', 'beklemede', 0, NULL, '2025-12-06 09:57:00', '2025-11-27 14:18:40'),
(51, '30100000001', 'Fırat Kalkan', 'firat01@mail.com', 'lisans', 'Yazılım alanında kendimi geliştirmek istiyorum.', 'cv/firat01.pdf', 'ogr/firat01.pdf', '192.168.21.1', 'beklemede', 0, NULL, '2022-01-14 11:22:00', '2025-11-27 14:22:34'),
(52, '30100000002', 'Ecem Yurt', 'ecem02@mail.com', 'yuksek_lisans', 'Veri bilimi öğrenmek istiyorum.', 'cv/ecem02.pdf', 'ogr/ecem02.pdf', '192.168.21.2', 'beklemede', 0, NULL, '2022-02-05 08:33:00', '2025-11-27 14:22:34'),
(53, '30100000003', 'Tolga Şen', 'tolga03@mail.com', 'lisans', 'Backend developer olmak istiyorum.', 'cv/tolga03.pdf', 'ogr/tolga03.pdf', '192.168.21.3', 'beklemede', 0, NULL, '2022-02-28 13:18:00', '2025-11-27 14:22:34'),
(54, '30100000004', 'Sinem Güler', 'sinem04@mail.com', 'lisan_mezunu', 'Proje geliştirme tecrübesi kazanmak istiyorum.', 'cv/sinem04.pdf', 'ogr/sinem04.pdf', '192.168.21.4', 'beklemede', 0, NULL, '2022-03-11 07:54:00', '2025-11-27 14:22:34'),
(55, '30100000005', 'Çağrı Usta', 'cagri05@mail.com', 'lisans', 'Modern web teknolojilerini öğrenmek istiyorum.', 'cv/cagri05.pdf', 'ogr/cagri05.pdf', '192.168.21.5', 'beklemede', 0, NULL, '2022-03-29 09:41:00', '2025-11-27 14:22:34'),
(56, '30100000006', 'Kübra Aksu', 'kubra06@mail.com', 'lisans', 'Yapay zeka alanında ilerlemek istiyorum.', 'cv/kubra06.pdf', 'ogr/kubra06.pdf', '192.168.21.6', 'beklemede', 0, NULL, '2022-04-18 11:22:00', '2025-11-27 14:22:34'),
(57, '30100000007', 'Murat Pek', 'murat07@mail.com', 'lisans', 'Full-stack developer olmak istiyorum.', 'cv/murat07.pdf', 'ogr/murat07.pdf', '192.168.21.7', 'beklemede', 0, NULL, '2022-05-02 10:09:00', '2025-11-27 14:22:34'),
(58, '30100000008', 'Naz Ersoy', 'naz08@mail.com', 'yuksek_lisans', 'Veri analizi alanında başarılı olmak istiyorum.', 'cv/naz08.pdf', 'ogr/naz08.pdf', '192.168.21.8', 'beklemede', 0, NULL, '2022-05-26 06:40:00', '2025-11-27 14:22:34'),
(59, '30100000009', 'Görkem Tan', 'gorkem09@mail.com', 'lisans', 'React ile ileri seviye front-end geliştirmek istiyorum.', 'cv/gorkem09.pdf', 'ogr/gorkem09.pdf', '192.168.21.9', 'beklemede', 0, NULL, '2022-06-10 12:33:00', '2025-11-27 14:22:34'),
(60, '30100000010', 'Sevgi Koç', 'sevgi10@mail.com', 'lisans', 'Mobil uygulama geliştiricisi olmak istiyorum.', 'cv/sevgi10.pdf', 'ogr/sevgi10.pdf', '192.168.21.10', 'beklemede', 0, NULL, '2022-06-29 14:20:00', '2025-11-27 14:22:34'),
(61, '30100000011', 'Umut Aydın', 'umut11@mail.com', 'lisans', 'Backend alanında uzmanlaşmak istiyorum.', 'cv/umut11.pdf', 'ogr/umut11.pdf', '192.168.21.11', 'beklemede', 0, NULL, '2022-07-14 07:44:00', '2025-11-27 14:22:34'),
(62, '30100000012', 'Selin Aslan', 'selin12@mail.com', 'lisans', 'UI/UX öğrenmek istiyorum.', 'cv/selin12.pdf', 'ogr/selin12.pdf', '192.168.21.12', 'beklemede', 0, NULL, '2022-07-29 10:11:00', '2025-11-27 14:22:34'),
(63, '30100000013', 'Ozan Kır', 'ozan13@mail.com', 'lisan_mezunu', 'API geliştirme üzerine ilerlemek istiyorum.', 'cv/ozan13.pdf', 'ogr/ozan13.pdf', '192.168.21.13', 'beklemede', 0, NULL, '2022-08-12 08:20:00', '2025-11-27 14:22:34'),
(64, '30100000014', 'İlknur Kara', 'ilknur14@mail.com', 'lisans', 'Sistem analisti olmak istiyorum.', 'cv/ilknur14.pdf', 'ogr/ilknur14.pdf', '192.168.21.14', 'beklemede', 0, NULL, '2022-08-31 13:49:00', '2025-11-27 14:22:34'),
(65, '30100000015', 'Emir Solmaz', 'emir15@mail.com', 'lisans', 'Veri bilimi çalışmak istiyorum.', 'cv/emir15.pdf', 'ogr/emir15.pdf', '192.168.21.15', 'beklemede', 0, NULL, '2022-09-18 12:06:00', '2025-11-27 14:22:34'),
(66, '30100000016', 'Deniz Kılıç', 'deniz16@mail.com', 'lisans', 'Backend geliştirme öğrenmek istiyorum.', 'cv/deniz16.pdf', 'ogr/deniz16.pdf', '192.168.21.16', 'beklemede', 0, NULL, '2023-01-05 09:51:00', '2025-11-27 14:22:34'),
(67, '30100000017', 'Aylin Yörükoğlu', 'aylin17@mail.com', 'yuksek_lisans', 'Data science alanında kariyer yapmak istiyorum.', 'cv/aylin17.pdf', 'ogr/aylin17.pdf', '192.168.22.1', 'beklemede', 0, NULL, '2023-01-21 08:10:00', '2025-11-27 14:22:34'),
(68, '30100000018', 'Burak Sözen', 'burak18@mail.com', 'lisans', 'ASP.NET ile backend öğrenmek istiyorum.', 'cv/burak18.pdf', 'ogr/burak18.pdf', '192.168.22.2', 'beklemede', 0, NULL, '2023-02-08 11:05:00', '2025-11-27 14:22:34'),
(69, '30100000019', 'Dilara Polat', 'dilara19@mail.com', 'lisans', 'UI tasarımı alanında ilerlemek istiyorum.', 'cv/dilara19.pdf', 'ogr/dilara19.pdf', '192.168.22.3', 'beklemede', 0, NULL, '2023-02-27 07:43:00', '2025-11-27 14:22:34'),
(70, '30100000020', 'Serhat Yurt', 'serhat20@mail.com', 'lisans', 'Proje geliştirme alanında tecrübe kazanmak istiyorum.', 'cv/serhat20.pdf', 'ogr/serhat20.pdf', '192.168.22.4', 'beklemede', 0, NULL, '2023-03-11 12:24:00', '2025-11-27 14:22:34'),
(71, '30100000021', 'Nehir Gül', 'nehir21@mail.com', 'lisan_mezunu', 'Veri tabanı yönetimi öğrenmek istiyorum.', 'cv/nehir21.pdf', 'ogr/nehir21.pdf', '192.168.22.5', 'beklemede', 0, NULL, '2023-03-30 06:38:00', '2025-11-27 14:22:34'),
(72, '30100000022', 'Rıza Konak', 'riza22@mail.com', 'lisans', 'Siber güvenlik alanında ilerlemek istiyorum.', 'cv/riza22.pdf', 'ogr/riza22.pdf', '192.168.22.6', 'beklemede', 0, NULL, '2023-04-14 10:19:00', '2025-11-27 14:22:34'),
(73, '30100000023', 'Şevval Duran', 'sevval23@mail.com', 'lisans', 'Yazılım alanında yer almak istiyorum.', 'cv/sevval23.pdf', 'ogr/sevval23.pdf', '192.168.22.7', 'beklemede', 0, NULL, '2023-04-28 09:44:00', '2025-11-27 14:22:34'),
(74, '30100000024', 'Atakan Şen', 'atakan24@mail.com', 'lisans', 'Full-stack developer olmak istiyorum.', 'cv/atakan24.pdf', 'ogr/atakan24.pdf', '192.168.22.8', 'beklemede', 0, NULL, '2023-05-11 05:57:00', '2025-11-27 14:22:34'),
(75, '30100000025', 'Seda Asker', 'seda25@mail.com', 'lisans', 'React ve Next.js öğrenmek istiyorum.', 'cv/seda25.pdf', 'ogr/seda25.pdf', '192.168.22.9', 'beklemede', 0, NULL, '2023-05-27 08:16:00', '2025-11-27 14:22:34'),
(76, '30100000026', 'Mete Oral', 'mete26@mail.com', 'lisans', 'Yapay zeka projelerinde yer almak istiyorum.', 'cv/mete26.pdf', 'ogr/mete26.pdf', '192.168.22.10', 'beklemede', 0, NULL, '2023-06-04 12:00:00', '2025-11-27 14:22:34'),
(77, '30100000027', 'Zeliha Sönmez', 'zeliha27@mail.com', 'yuksek_lisans', 'Makine öğrenmesi üzerine çalışmak istiyorum.', 'cv/zeliha27.pdf', 'ogr/zeliha27.pdf', '192.168.22.11', 'beklemede', 0, NULL, '2023-06-23 06:51:00', '2025-11-27 14:22:34'),
(78, '30100000028', 'Baran Gür', 'baran28@mail.com', 'lisans', 'Web geliştirme alanında ilerlemek istiyorum.', 'cv/baran28.pdf', 'ogr/baran28.pdf', '192.168.22.12', 'beklemede', 0, NULL, '2023-07-10 11:19:00', '2025-11-27 14:22:34'),
(79, '30100000029', 'Ayda Sarp', 'ayda29@mail.com', 'lisans', 'Arayüz tasarımı öğrenmek istiyorum.', 'cv/ayda29.pdf', 'ogr/ayda29.pdf', '192.168.22.13', 'beklemede', 0, NULL, '2023-07-27 09:12:00', '2025-11-27 14:22:34'),
(80, '30100000030', 'Berke Koral', 'berke30@mail.com', 'lisans', 'Backend alanında ilerlemek istiyorum.', 'cv/berke30.pdf', 'ogr/berke30.pdf', '192.168.22.14', 'beklemede', 0, NULL, '2023-08-18 13:33:00', '2025-11-27 14:22:34'),
(81, '30100000031', 'Yaren Kural', 'yaren31@mail.com', 'lisans', 'Veri analizi alanında çalışma istiyorum.', 'cv/yaren31.pdf', 'ogr/yaren31.pdf', '192.168.23.1', 'beklemede', 0, NULL, '2024-01-08 09:22:00', '2025-11-27 14:22:34'),
(82, '30100000032', 'Tunahan Yılmaz', 'tunahan32@mail.com', 'lisans', 'Backend geliştirme öğrenmek istiyorum.', 'cv/tunahan32.pdf', 'ogr/tunahan32.pdf', '192.168.23.2', 'beklemede', 0, NULL, '2024-01-26 11:49:00', '2025-11-27 14:22:34'),
(83, '30100000033', 'Hazal Kır', 'hazal33@mail.com', 'lisans', 'Front-end alanında ilerlemek istiyorum.', 'cv/hazal33.pdf', 'ogr/hazal33.pdf', '192.168.23.3', 'beklemede', 0, NULL, '2024-02-09 06:44:00', '2025-11-27 14:22:34'),
(84, '30100000034', 'Ufuk Er', 'ufuk34@mail.com', 'lisans', 'Mobil geliştirme öğrenmek istiyorum.', 'cv/ufuk34.pdf', 'ogr/ufuk34.pdf', '192.168.23.4', 'beklemede', 0, NULL, '2024-02-27 14:02:00', '2025-11-27 14:22:34'),
(85, '30100000035', 'Sibel Yalçın', 'sibel35@mail.com', 'lisan_mezunu', 'Veri tabanı yönetimi öğr.', 'cv/sibel35.pdf', 'ogr/sibel35.pdf', '192.168.23.5', 'beklemede', 0, NULL, '2024-03-11 07:25:00', '2025-11-27 14:22:34'),
(86, '30100000036', 'Kerem Ay', 'kerem36@mail.com', 'lisans', 'Yazılım alanında çalışmak istiyorum.', 'cv/kerem36.pdf', 'ogr/kerem36.pdf', '192.168.23.6', 'beklemede', 0, NULL, '2024-03-29 10:18:00', '2025-11-27 14:22:34'),
(87, '30100000037', 'Elçin Su', 'elcin37@mail.com', 'lisans', 'API tasarımı öğrenmek istiyorum.', 'cv/elcin37.pdf', 'ogr/elcin37.pdf', '192.168.23.7', 'beklemede', 0, NULL, '2024-04-18 08:00:00', '2025-11-27 14:22:34'),
(88, '30100000038', 'Miraç Uçar', 'mirac38@mail.com', 'lisans', 'Siber güvenlik alanında ilerlemek istiyorum.', 'cv/mirac38.pdf', 'ogr/mirac38.pdf', '192.168.23.8', 'beklemede', 0, NULL, '2024-05-02 06:42:00', '2025-11-27 14:22:34'),
(89, '30100000039', 'Lara Keser', 'lara39@mail.com', 'lisans', 'Yazılım geliştiricisi olmak istiyorum.', 'cv/lara39.pdf', 'ogr/lara39.pdf', '192.168.23.9', 'beklemede', 0, NULL, '2024-05-21 09:17:00', '2025-11-27 14:22:34'),
(90, '30100000040', 'Samet Doğu', 'samet40@mail.com', 'lisans', 'Backend alanında çalışmak istiyorum.', 'cv/samet40.pdf', 'ogr/samet40.pdf', '192.168.23.10', 'beklemede', 0, NULL, '2024-06-01 10:40:00', '2025-11-27 14:22:34'),
(91, '30100000041', 'Çağla Pek', 'cagla41@mail.com', 'lisans', 'Frontend öğrenmek istiyorum.', 'cv/cagla41.pdf', 'ogr/cagla41.pdf', '192.168.23.11', 'beklemede', 0, NULL, '2024-06-18 13:01:00', '2025-11-27 14:22:34'),
(92, '30100000042', 'Hüseyin Arı', 'huseyin42@mail.com', 'lisans', 'Sistem mühendisi olmak istiyorum.', 'cv/huseyin42.pdf', 'ogr/huseyin42.pdf', '192.168.23.12', 'beklemede', 0, NULL, '2024-07-10 07:52:00', '2025-11-27 14:22:34'),
(93, '30100000043', 'Eslem Kural', 'eslem43@mail.com', 'lisans', 'Makine öğrenmesi öğrenmek istiyorum.', 'cv/eslem43.pdf', 'ogr/eslem43.pdf', '192.168.23.13', 'beklemede', 0, NULL, '2024-07-27 06:33:00', '2025-11-27 14:22:34'),
(94, '30100000044', 'Mira Ağa', 'mira44@mail.com', 'lisans', 'Veri bilimi alanında çalışmak istiyorum.', 'cv/mira44.pdf', 'ogr/mira44.pdf', '192.168.23.14', 'beklemede', 0, NULL, '2024-08-11 12:44:00', '2025-11-27 14:22:34'),
(95, '30100000045', 'Yunus Soylu', 'yunus45@mail.com', 'lisans', 'Mobil geliştirme öğrenmek istiyorum.', 'cv/yunus45.pdf', 'ogr/yunus45.pdf', '192.168.23.15', 'beklemede', 0, NULL, '2024-08-29 09:20:00', '2025-11-27 14:22:34'),
(96, '30100000046', 'Betül Güneş', 'betul46@mail.com', 'yuksek_lisans', 'Veri bilimi projelerinde yer almak istiyorum.', 'cv/betul46.pdf', 'ogr/betul46.pdf', '192.168.23.16', 'beklemede', 0, NULL, '2024-09-14 07:51:00', '2025-11-27 14:22:34');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `eski_basvurular`
--

DROP TABLE IF EXISTS `eski_basvurular`;
CREATE TABLE IF NOT EXISTS `eski_basvurular` (
  `eski_id` int NOT NULL AUTO_INCREMENT,
  `tc_kimlik` varchar(11) COLLATE utf8mb4_turkish_ci NOT NULL,
  `ad_soyad` varchar(200) COLLATE utf8mb4_turkish_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_turkish_ci NOT NULL,
  `egitim_durumu` varchar(50) COLLATE utf8mb4_turkish_ci NOT NULL,
  `motivasyon_metni` text COLLATE utf8mb4_turkish_ci NOT NULL,
  `ozgecmis_path` varchar(500) COLLATE utf8mb4_turkish_ci DEFAULT NULL,
  `ogrenci_belgesi_path` varchar(500) COLLATE utf8mb4_turkish_ci DEFAULT NULL,
  `ip_adresi` varchar(45) COLLATE utf8mb4_turkish_ci DEFAULT NULL,
  `durum` varchar(20) COLLATE utf8mb4_turkish_ci DEFAULT NULL,
  `basvuru_tarihi` timestamp NULL DEFAULT NULL,
  `arsiv_tarihi` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `ai_puani` int DEFAULT '0',
  `ai_ozeti` varchar(250) COLLATE utf8mb4_turkish_ci DEFAULT NULL,
  PRIMARY KEY (`eski_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `projeler`
--

DROP TABLE IF EXISTS `projeler`;
CREATE TABLE IF NOT EXISTS `projeler` (
  `id` int NOT NULL AUTO_INCREMENT,
  `basvuru_id` int NOT NULL,
  `proje_adi` varchar(255) COLLATE utf8mb4_turkish_ci NOT NULL,
  `aciklama` text COLLATE utf8mb4_turkish_ci,
  `link` varchar(500) COLLATE utf8mb4_turkish_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `basvuru_id` (`basvuru_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `questions`
--

DROP TABLE IF EXISTS `questions`;
CREATE TABLE IF NOT EXISTS `questions` (
  `id` int NOT NULL AUTO_INCREMENT,
  `question_text` text COLLATE utf8mb4_turkish_ci NOT NULL,
  `option_a` varchar(255) COLLATE utf8mb4_turkish_ci NOT NULL,
  `option_b` varchar(255) COLLATE utf8mb4_turkish_ci NOT NULL,
  `option_c` varchar(255) COLLATE utf8mb4_turkish_ci NOT NULL,
  `option_d` varchar(255) COLLATE utf8mb4_turkish_ci NOT NULL,
  `correct_answer` varchar(5) COLLATE utf8mb4_turkish_ci NOT NULL,
  `level` varchar(50) COLLATE utf8mb4_turkish_ci DEFAULT NULL,
  `topic` varchar(100) COLLATE utf8mb4_turkish_ci DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=262 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;

--
-- Tablo döküm verisi `questions`
--

INSERT INTO `questions` (`id`, `question_text`, `option_a`, `option_b`, `option_c`, `option_d`, `correct_answer`, `level`, `topic`) VALUES
(1, 'The developer pushed the latest changes to the ___.', 'repository', 'bandwidth', 'firewall', 'server', 'A', 'B1', 'Vocabulary (IT)'),
(2, 'When your program crashes, you should try to ___ it.', 'deploy', 'debug', 'encrypt', 'compile', 'B', 'B1', 'Vocabulary (IT)'),
(3, 'The app will be available after we ___ it to the app store.', 'commit', 'debug', 'deploy', 'merge', 'C', 'B1', 'Vocabulary (IT)'),
(4, 'A ___ controls access to a network and blocks unauthorized traffic.', 'algorithm', 'patch', 'bug', 'firewall', 'D', 'B1', 'Vocabulary (IT)'),
(5, 'The front-end team works on the ___ that users interact with.', 'interface', 'repository', 'latency', 'bandwidth', 'A', 'B1', 'Vocabulary (IT)'),
(6, 'A critical ___ was found in the login system, allowing unauthorized access.', 'feature', 'bug', 'framework', 'syntax', 'B', 'B1', 'Vocabulary (IT)'),
(7, 'To improve performance, we need to reduce network ___.', 'latency', 'syntax', 'debugging', 'backup', 'A', 'B1', 'Vocabulary (IT)'),
(8, 'Always make a ___ of your database before making major changes.', 'commit', 'backup', 'framework', 'branch', 'B', 'B1', 'Vocabulary (IT)'),
(9, 'The designer is working on the new user ___.', 'endpoint', 'interface', 'repository', 'algorithm', 'B', 'B1', 'Vocabulary (IT)'),
(10, 'We need to ___ the code to find the source of the error.', 'branch', 'encrypt', 'debug', 'compile', 'C', 'B1', 'Vocabulary (IT)'),
(11, 'A ___ is a reusable set of tools and guidelines for building software.', 'framework', 'firewall', 'interface', 'backup', 'A', 'B1', 'Vocabulary (IT)'),
(12, 'The ___ of this app is too complicated for new users.', 'backup', 'latency', 'interface', 'syntax', 'C', 'B1', 'Vocabulary (IT)'),
(13, 'You should always write clean and readable ___.', 'bandwidth', 'code', 'latency', 'patches', 'B', 'B1', 'Vocabulary (IT)'),
(14, 'We need more ___ to handle the traffic during peak hours.', 'latency', 'bandwidth', 'syntax', 'branches', 'B', 'B1', 'Vocabulary (IT)'),
(15, 'The security team will ___ the data to protect it from attackers.', 'compile', 'encrypt', 'merge', 'deploy', 'B', 'B1', 'Vocabulary (IT)'),
(16, 'After fixing the bug, don\'t forget to ___ your changes.', 'commit', 'backup', 'deploy', 'interface', 'A', 'B1', 'Vocabulary (IT)'),
(17, 'A ___ is a copy of code where you can experiment without affecting the main version.', 'firewall', 'repository', 'branch', 'patch', 'C', 'B1', 'Vocabulary (IT)'),
(18, 'They applied a security ___ to fix the vulnerability.', 'feature', 'patch', 'interface', 'framework', 'B', 'B1', 'Vocabulary (IT)'),
(19, 'Incorrect ___ can cause the code not to run at all.', 'latency', 'interface', 'syntax', 'bandwidth', 'C', 'B1', 'Vocabulary (IT)'),
(20, 'The ___ team is responsible for writing server-side logic.', 'front-end', 'back-end', 'design', 'testing', 'B', 'B1', 'Vocabulary (IT)'),
(21, 'Make sure to ___ the application before releasing it to users.', 'encrypt', 'backup', 'test', 'compile', 'C', 'B1', 'Vocabulary (IT)'),
(22, 'The server went down due to a serious ___.', 'feature', 'algorithm', 'bug', 'interface', 'C', 'B1', 'Vocabulary (IT)'),
(23, 'To run the program, you first need to __ it.', 'compile', 'design', 'merge', 'encrypt', 'A', 'B1', 'Vocabulary (IT)'),
(24, 'If you don\'t ___ your changes, they will be lost.', 'commit', 'encrypt', 'merge', 'compile', 'A', 'B1', 'Vocabulary (IT)'),
(25, 'The login page is part of the app\'s ___.', 'backup', 'front-end', 'bandwidth', 'framework', 'B', 'B1', 'Vocabulary (IT)'),
(26, 'We use a version control system to track changes in the ___.', 'repository', 'framework', 'interface', 'backup', 'A', 'B1', 'Vocabulary (IT)'),
(27, 'Too much traffic can reduce ___ and slow down the network.', 'backup', 'bandwidth', 'interfaces', 'syntax', 'B', 'B1', 'Vocabulary (IT)'),
(28, 'We need a better ___ to protect the system from attacks.', 'firewall', 'branch', 'repository', 'latency', 'A', 'B1', 'Vocabulary (IT)'),
(29, 'The mobile app has a very user-friendly ___.', 'debugger', 'firewall', 'interface', 'branch', 'C', 'B1', 'Vocabulary (IT)'),
(30, 'If you ___ the wrong file, the program might stop working.', 'deploy', 'delete', 'backup', 'merge', 'B', 'B1', 'Vocabulary (IT)'),
(31, 'Running tests regularly helps you find and fix ___.', 'firewalls', 'bugs', 'backups', 'interfaces', 'B', 'B1', 'Vocabulary (IT)'),
(32, 'The ___ of the system is written in Java.', 'interface', 'front-end', 'back-end', 'bandwidth', 'C', 'B1', 'Vocabulary (IT)'),
(33, 'Please share the project ___ with the new team member.', 'repository', 'latency', 'framework', 'firewall', 'A', 'B1', 'Vocabulary (IT)'),
(34, 'High ___ can cause video calls to lag.', 'backup', 'interface', 'latency', 'syntax', 'C', 'B1', 'Vocabulary (IT)'),
(35, 'We applied a security ___ to fix the vulnerability.', 'branch', 'patch', 'backup', 'interface', 'B', 'B1', 'Vocabulary (IT)'),
(36, 'Before writing code, you should design the system ___.', 'interface', 'syntax', 'architecture', 'branch', 'C', 'B1', 'Vocabulary (IT)'),
(37, 'The ___ is responsible for handling HTTP requests.', 'server', 'repository', 'firewall', 'backup', 'A', 'B1', 'Vocabulary (IT)'),
(38, 'They decided to ___ the old system and replace it with a new one.', 'deploy', 'retire', 'compile', 'encrypt', 'B', 'B1', 'Vocabulary (IT)'),
(39, 'If you don\'t have enough ___, downloading large files will take a long time.', 'bandwidth', 'firewalls', 'interfaces', 'syntax errors', 'A', 'B1', 'Vocabulary (IT)'),
(40, 'A good ___ helps developers build apps faster.', 'branch', 'framework', 'backup', 'firewall', 'B', 'B1', 'Vocabulary (IT)'),
(41, 'Before you ___ the app, make sure all tests are passing.', 'debug', 'deploy', 'compile', 'backup', 'B', 'B1', 'Vocabulary (IT)'),
(42, 'You should ___ your data regularly to avoid losing it.', 'compile', 'branch', 'backup', 'encrypt', 'C', 'B1', 'Vocabulary (IT)'),
(43, 'A strong ___ is essential to protect the company\'s internal network.', 'framework', 'interface', 'firewall', 'latency', 'C', 'B1', 'Vocabulary (IT)'),
(44, 'If there is a ___ in the payment system, customers might be charged twice.', 'backup', 'bug', 'branch', 'patch', 'B', 'B1', 'Vocabulary (IT)'),
(45, 'We store all our code in a remote ___.', 'repository', 'backup', 'interface', 'server', 'A', 'B1', 'Vocabulary (IT)'),
(46, 'To improve security, they decided to ___ all user passwords.', 'compile', 'encrypt', 'debug', 'deploy', 'B', 'B1', 'Vocabulary (IT)'),
(47, 'If the ___ is too complex, users will get confused.', 'backup', 'firewall', 'interface', 'branch', 'C', 'B1', 'Vocabulary (IT)'),
(48, 'The ___ team is building the APIs for the mobile app.', 'front-end', 'back-end', 'testing', 'design', 'B', 'B1', 'Vocabulary (IT)'),
(49, 'We need to reduce ___ so that web pages load faster.', 'latency', 'syntax', 'firewalls', 'backups', 'A', 'B1', 'Vocabulary (IT)'),
(50, 'She opened a new ___ to work on the experimental feature.', 'branch', 'framework', 'interface', 'backup', 'A', 'B1', 'Vocabulary (IT)'),
(51, 'He forgot to ___ his changes, so they were lost after the system crash.', 'encrypt', 'commit', 'compile', 'deploy', 'B', 'B1', 'Vocabulary (IT)'),
(52, 'The client asked us to ___ the website by Friday.', 'debug', 'deploy', 'encrypt', 'compile', 'B', 'B1', 'Vocabulary (IT)'),
(53, 'A ___ contains all versions of the project files.', 'framework', 'repository', 'backup', 'interface', 'B', 'B1', 'Vocabulary (IT)'),
(54, 'You will experience less lag if you have higher ___.', 'bandwidth', 'syntax', 'framework', 'patches', 'A', 'B1', 'Vocabulary (IT)'),
(55, 'The ___ protects the company network from suspicious connections.', 'interface', 'branch', 'firewall', 'backup', 'C', 'B1', 'Vocabulary (IT)'),
(56, 'Too many ___ can make the code hard to understand.', 'interfaces', 'syntax errors', 'backups', 'bandwidth issues', 'B', 'B1', 'Vocabulary (IT)'),
(57, 'The designer wants to simplify the user ___.', 'backup', 'interface', 'branch', 'latency', 'B', 'B1', 'Vocabulary (IT)'),
(58, 'The developer added a new feature to the mobile app.', 'compiled', 'debugged', 'implemented', 'encrypted', 'C', 'B1', 'Vocabulary (IT)'),
(59, 'The developer added a new feature to the mobile app.', 'compiled', 'debugged', 'implemented', 'encrypted', 'C', 'B1', 'Vocabulary (IT)'),
(60, 'The developer added a new feature to the mobile app.', 'compiled', 'debugged', 'implemented', 'encrypted', 'C', 'B1', 'Vocabulary (IT)'),
(61, 'The developer pushed the latest changes to the ___ so the team can review them.', 'repository', 'bandwidth', 'firewall', 'server', 'A', 'B1', 'Vocabulary (IT)'),
(62, 'When your program crashes, you should try to ___ the error to find the cause.', 'deploy', 'debug', 'encrypt', 'compile', 'B', 'B1', 'Vocabulary (IT)'),
(63, 'The app will be available after we ___ it to the production environment.', 'commit', 'debug', 'deploy', 'merge', 'C', 'B1', 'Vocabulary (IT)'),
(64, 'A ___ controls access to a network and blocks suspicious traffic.', 'algorithm', 'patch', 'bug', 'firewall', 'D', 'B1', 'Vocabulary (IT)'),
(65, 'The front-end team works on the ___ that users interact with in the browser.', 'interface', 'repository', 'latency', 'backend', 'A', 'B1', 'Vocabulary (IT)'),
(66, 'We need to update the software because the new ___ fixes security issues.', 'branch', 'patch', 'merge', 'commit', 'B', 'B1', 'Vocabulary (IT)'),
(67, 'The website is slow because of high ___ between the client and server.', 'encryption', 'framework', 'latency', 'compile', 'C', 'B1', 'Vocabulary (IT)'),
(68, 'Please create a new ___ before you start working so your changes are separate.', 'database', 'firewall', 'bandwidth', 'branch', 'D', 'B1', 'Vocabulary (IT)'),
(69, 'An ___ lets different programs communicate with each other.', 'API', 'bug', 'server', 'commit', 'A', 'B1', 'Vocabulary (IT)'),
(70, 'We store user information in a ___ so it can be queried later.', 'algorithm', 'database', 'framework', 'patch', 'B', 'B1', 'Vocabulary (IT)'),
(71, 'When you change code, don’t forget to write a clear ___ message.', 'deploy', 'latency', 'commit', 'firewall', 'C', 'B1', 'Vocabulary (IT)'),
(72, 'The new feature uses a JavaScript ___ that simplifies UI work.', 'bandwidth', 'repository', 'encryption', 'framework', 'D', 'B1', 'Vocabulary (IT)'),
(73, 'You should never share your ___ key publicly.', 'encryption', 'branch', 'debug', 'merge', 'A', 'B1', 'Vocabulary (IT)'),
(74, 'The team found a ___ in the login process that allows unauthorized access.', 'framework', 'bug', 'API', 'commit', 'B', 'B1', 'Vocabulary (IT)'),
(75, 'The internet connection failed because we reached our monthly ___.', 'repository', 'API', 'bandwidth', 'server', 'C', 'B1', 'Vocabulary (IT)'),
(76, 'A good ___ improves performance by using efficient steps to solve a problem.', 'patch', 'firewall', 'commit', 'algorithm', 'D', 'B1', 'Vocabulary (IT)'),
(77, 'After review, the maintainer will ___ your branch into the main code.', 'merge', 'encrypt', 'debug', 'compile', 'A', 'B1', 'Vocabulary (IT)'),
(78, 'To run the program you must first ___ the source code.', 'merge', 'compile', 'commit', 'patch', 'B', 'B1', 'Vocabulary (IT)'),
(79, 'The test environment mirrors production but uses a different ___.', 'algorithm', 'encryption', 'server', 'bug', 'C', 'B1', 'Vocabulary (IT)'),
(80, 'The repository shows the full ___ history of the project.', 'firewall', 'bandwidth', 'latency', 'commit', 'D', 'B1', 'Vocabulary (IT)'),
(81, 'I ___ to the office every day.', 'go', 'went', 'have gone', 'going', 'A', 'B1', 'Grammar'),
(82, 'She ___ a new feature right now; don’t disturb her.', 'works', 'is working', 'worked', 'has worked', 'B', 'B1', 'Grammar'),
(83, 'They ___ the bug yesterday.', 'will fix', 'fix', 'fixed', 'have fixed', 'C', 'B1', 'Grammar'),
(84, 'We ___ the code before we released the update last week.', 'test', 'have tested', 'will test', 'tested', 'D', 'B1', 'Grammar'),
(85, 'If it ___ tomorrow, we will postpone the deployment.', 'rains', 'rained', 'will rain', 'raining', 'A', 'B1', 'Grammar'),
(86, '___ you ever used a VPN?', 'Did', 'Have', 'Has', 'Do', 'B', 'B1', 'Grammar'),
(87, 'The software ___ by a small company in 2019. (passive)', 'will develop', 'developed', 'was developed', 'has developed', 'C', 'B1', 'Grammar'),
(88, 'She asked ___ the developer when he would finish.', 'what', 'which', 'who', 'when', 'D', 'B1', 'Grammar'),
(89, 'I’m looking forward ___ your presentation next week.', 'seeing', 'see', 'saw', 'to see', 'A', 'B1', 'Grammar'),
(90, 'There aren’t ___ errors in the report.', 'much', 'many', 'a lot', 'some', 'B', 'B1', 'Grammar'),
(91, 'He ___ his laptop since Monday. (still has it with him)', 'lost', 'has lost', 'has had', 'had', 'C', 'B1', 'Grammar'),
(92, 'She can’t come to the meeting because she ___ another call.', 'had', 'will have', 'has', 'has got', 'D', 'B1', 'Grammar'),
(93, 'I would rather you ___ the settings yourself.', 'changed', 'will change', 'have changed', 'change', 'A', 'B1', 'Grammar'),
(94, 'They suggested that he ___ the configuration file. (subjunctive)', 'edits', 'edit', 'edited', 'will edit', 'B', 'B1', 'Grammar'),
(95, 'By the time we arrived, the server ___ down for two hours.', 'will be', 'was', 'had been', 'has been', 'C', 'B1', 'Grammar'),
(96, 'Maria works as a QA tester. She writes test cases and runs them every day. If she finds a problem, she reports it to the developers. | Question: What is Maria’s job?', 'Project manager', 'Designer', 'Developer', 'QA tester', 'D', 'B1', 'Reading'),
(97, 'The company will close at 6 PM today because of maintenance. Customers can still use the web service, but support will be limited. | Question: What is true?', 'The company closes early due to maintenance.', 'Customers cannot use the service.', 'The web service will be offline.', 'Support will be fully available.', 'A', 'B1', 'Reading'),
(98, 'Our new laptop is faster and lighter than the old model. Battery life is better too. | Question: Compared to the old model, the new laptop is:', 'heavier', 'faster and lighter', 'the same', 'slower', 'B', 'B1', 'Reading'),
(99, 'A backup runs every night. If the backup fails, an email is sent to the admin. | Question: What happens when a backup fails?', 'The system shuts down.', 'The backup runs again automatically.', 'The admin receives an email.', 'Nothing happens.', 'C', 'B1', 'Reading'),
(100, 'Tom can\'t join the meeting because he is on holiday this week. | Question: Why isn\'t Tom in the meeting?', 'He is late.', 'He is sick.', 'He is in a training.', 'He is on holiday.', 'D', 'B1', 'Reading'),
(101, 'The app requires a password of at least eight characters, including a number. | Question: Which is required for the password?', 'At least eight characters and a number', 'Exactly eight letters', 'No numbers.', 'Only letters', 'A', 'B1', 'Reading'),
(102, 'We use cloud storage to save files securely and to share them with colleagues. | Question: Why do they use cloud storage?', 'To print files', 'To save and share files securely', 'To delete files', 'To change files.', 'B', 'B1', 'Reading'),
(103, 'Please update the manual; it contains outdated information about the setup process. | Question: What should be done?', 'Print the manual.', 'Delete the manual.', 'Update the manual.', 'Ignore the manual.', 'C', 'B1', 'Reading'),
(104, 'The presentation is short; it lasts only ten minutes. | Question: How long is the presentation?', 'One hour', 'Thirty minutes', 'Two hours.', 'Ten minutes', 'D', 'B1', 'Reading'),
(105, 'The server was down yesterday, but the engineers fixed it quickly. | Question: What happened yesterday?', 'Server was down and then fixed.', 'Server was replaced.', 'Server was fine.', 'Engineers caused a problem.', 'A', 'B1', 'Reading'),
(106, 'We recommend updating your password every three months to stay safe. | Question: How often do they recommend changing passwords?', 'Every month', 'Every three months', 'Never.', 'Every week', 'B', 'B1', 'Reading'),
(107, 'Lisa reads the release notes before each update to learn about changes. | Question: Why does Lisa read the release notes?', 'To restart the system.', 'To find bugs', 'To learn about changes', 'To write code', 'C', 'B1', 'Reading'),
(108, 'The shortcut saves time: press Ctrl + S to save your work. | Question: What does Ctrl + S do?', 'Close the program', 'Print the page.', 'Open a file', 'Save work', 'D', 'B1', 'Reading'),
(109, 'The new feature is optional; users can enable or disable it in settings. | Question: What can users do with the new feature?', 'Enable or disable it', 'Delete it.', 'Must use it', 'Cannot find it', 'A', 'B1', 'Reading'),
(110, 'Our team meets every Monday to discuss the week\'s tasks and priorities. | Question: When does the team meet?', 'Every day', 'Monday', 'Monthly', 'On demand.', 'B', 'B1', 'Reading'),
(111, 'The system uses ___ to handle more users by adding extra machines.', 'refactor', 'encryption', 'scaling', 'rollback', 'C', 'B1+', 'Vocabulary (IT)'),
(112, 'A ___ is a small, independent service that performs one task in a larger application.', 'patch', 'checksum', 'monolith', 'microservice', 'D', 'B1+', 'Vocabulary (IT)'),
(113, 'We put the application into a ___ so it runs the same on any server.', 'container', 'CDN', 'branch', 'commit', 'A', 'B1+', 'Vocabulary (IT)'),
(114, 'To test a quick problem in production we applied a temporary ___ while we write a full fix.', 'payload', 'hotfix', 'merge', 'algorithm', 'B', 'B1+', 'Vocabulary (IT)'),
(115, 'The login requires two-step ___: a password and a code from your phone.', 'branch', 'throughput', 'authentication', 'virtualization', 'C', 'B1+', 'Vocabulary (IT)'),
(116, 'The service offers software over the internet; this model is called ___.', 'API', 'JSON', 'firewall', 'SaaS', 'D', 'B1+', 'Vocabulary (IT)'),
(117, 'The request\'s data is contained in the HTTP ___.', 'payload', 'session', 'checksum', 'endpoint', 'A', 'B1+', 'Vocabulary (IT)'),
(118, 'A ___ distributes static files from servers closer to users.', 'repository', 'CDN', 'container', 'webhook', 'B', 'B1+', 'Vocabulary (IT)'),
(119, 'We must check the file\'s ___ to ensure it was not corrupted during transfer.', 'merge', 'latency', 'checksum', 'bandwidth', 'C', 'B1+', 'Vocabulary (IT)'),
(120, 'The developer used an automated pipeline called ___ to run tests and deploy code.', 'IDE', 'XML', 'SaaS', 'CI/CD', 'D', 'B1+', 'Vocabulary (IT)'),
(121, 'The API uses ___ format to send data, which stands for JavaScript Object Notation.', 'JSON', 'CSV', 'YAML', 'XML', 'A', 'B1+', 'Vocabulary (IT)'),
(122, 'They improved performance by moving static images to a separate ___.', 'server', 'CDN', 'session', 'branch', 'B', 'B1+', 'Vocabulary (IT)'),
(123, 'We use ___ to give users permission to access only certain pages.', 'rollback', 'encryption', 'authorization', 'debugging', 'C', 'B1+', 'Vocabulary (IT)'),
(124, 'The developer decided to ___ the code to make it easier to read without changing behaviour.', 'deploy', 'encrypt', 'compile', 'refactor', 'D', 'B1+', 'Vocabulary (IT)'),
(125, 'The app listens for events from other services using a ___.', 'webhook', 'patch', 'algorithm', 'interface', 'A', 'B1+', 'Vocabulary (IT)'),
(126, 'For security, tokens expire after a short ___ to limit risk.', 'repository', 'session', 'payload', 'API', 'B', 'B1+', 'Vocabulary (IT)'),
(127, 'To restore the previous working version, we performed a ___.', 'checksum', 'branch', 'rollback', 'compile', 'C', 'B1+', 'Vocabulary (IT)'),
(128, 'The network\'s maximum data rate is called ___.', 'commit', 'microservice', 'latency', 'throughput', 'D', 'B1+', 'Vocabulary (IT)'),
(129, '___ lets multiple virtual machines run on one physical server.', 'Virtualization', 'Debugging', 'Refactoring', 'Hotfix', 'A', 'B1+', 'Vocabulary (IT)'),
(130, 'The login system uses ___ like OAuth to let users sign in with external accounts.', 'frameworks', 'protocols', 'connectors', 'middleware', 'B', 'B1+', 'Vocabulary (IT)'),
(131, 'I ___ for three hours; the tests still haven’t finished.', 'run', 'ran', 'have been waiting', 'waited', 'C', 'B1+', 'Grammar'),
(132, 'If we had tested more, we ___ that bug earlier.', 'will find', 'find', 'would find', 'would have found', 'D', 'B1+', 'Grammar'),
(133, 'He said that he ___ the report by Friday. (report completed in past)', 'had finished', 'has finished', 'finished', 'will finish', 'A', 'B1+', 'Grammar'),
(134, 'The documentation ___ updated before the release. (passive, past)', 'is', 'was', 'will be', 'has been', 'B', 'B1+', 'Grammar'),
(135, 'You ___ to save your work frequently to avoid losing changes.', 'could', 'must', 'should', 'might', 'C', 'B1+', 'Grammar'),
(136, 'She prefers ___ code reviews in the morning.', 'do', 'did', 'to do', 'doing', 'D', 'B1+', 'Grammar'),
(137, 'By next month, they ___ the migration to the new server.', 'will have completed', 'have completed', 'completed', 'complete', 'A', 'B1+', 'Grammar'),
(138, 'I’m sorry I ___ your email yesterday — I didn\'t see it. (apology)', 'will not reply to', 'didn’t reply to', 'haven’t replied to', 'don\'t reply to', 'B', 'B1+', 'Grammar'),
(139, 'This is the developer ___ fixed the memory leak.', 'whose', 'that', 'who', 'what', 'C', 'B1+', 'Grammar'),
(140, 'They asked me ___ the database schema before deployment.', 'reviewing', 'reviewed', 'review', 'to review', 'D', 'B1+', 'Grammar'),
(141, 'If the server restarts, the service ___ automatically.', 'will restart', 'would restart', 'restarted', 'restarts', 'A', 'B1+', 'Grammar'),
(142, 'It’s time ___ the password; it hasn’t changed for a year.', 'change', 'to change', 'changing', 'changed', 'B', 'B1+', 'Grammar'),
(143, 'I wish the app ___ faster. (present unreal)', 'was', 'is', 'were', 'will be', 'C', 'B1+', 'Grammar'),
(144, 'The instructions are clear, ___ everyone can follow them.', 'but', 'because', 'although', 'so', 'D', 'B1+', 'Grammar'),
(145, 'He ___ the update if you tell him to. (ability/willingness)', 'can deploy', 'may deploy', 'must deploy', 'should deploy', 'A', 'B1+', 'Grammar'),
(146, 'Our backup plan keeps two copies of important files: one on the local server and one in the cloud. This way, if the local server fails, we can still restore from the cloud copy. | Question: Why do they keep two copies?', 'Because the cloud is faster.', 'To ensure they can restore files if the local server fails.', 'To save money.', 'To share files with clients.', 'B', 'B1+', 'Reading'),
(147, 'The team will run a load test tomorrow to see how many users the new API can serve. They expect to find bottlenecks and improve throughput. | Question: What is the purpose of the load test?', 'To delete unused code.', 'To reduce the number of users.', 'To find bottlenecks and improve performance.', 'To change the API format.', 'C', 'B1+', 'Reading'),
(148, 'After the outage, the manager posted a timeline showing when each service went down and when it came back. The timeline helped customers understand what happened. | Question: How did the timeline help?', 'It replaced the support team.', 'It deleted old logs.', 'It sold new services.', 'It explained the sequence of events to customers.', 'D', 'B1+', 'Reading'),
(149, 'Users reported that the page loads slowly from certain countries. We decided to use a CDN to serve content from closer locations. | Question: Why did they choose a CDN?', 'To serve content from servers closer to users.', 'To encrypt user data.', 'To reduce software size.', 'To increase security only.', 'A', 'B1+', 'Reading'),
(150, 'The documentation includes step-by-step screenshots and a troubleshooting section with common error messages and solutions. | Question: What does the troubleshooting section contain?', 'Marketing plans', 'Common errors and solutions', 'Server hardware', 'Employee salaries.', 'B', 'B1+', 'Reading'),
(151, 'The developer left notes in the code explaining why a temporary solution was used and when it should be removed. | Question: What did the notes explain?', 'The company policy.', 'The developer\'s salary', 'Why a temporary solution was used and when to remove it', 'How to install the OS', 'C', 'B1+', 'Reading'),
(152, 'Customer feedback showed they wanted a dark mode. The design team made mockups, and stakeholders approved them this week. | Question: What happened after mockups were made?', 'The app crashed.', 'Customers stopped using the product.', 'The team canceled the project.', 'Stakeholders approved the design.', 'D', 'B1+', 'Reading'),
(153, 'We received an email with a CSV file attached. The system imports the file and creates new user accounts automatically. | Question: What does the system do with the CSV file?', 'Imports it to create user accounts', 'Sends it back to the sender', 'Deletes it.', 'Prints it', 'A', 'B1+', 'Reading'),
(154, 'The support article explains that password resets can take up to 15 minutes and asks users to check their spam folder for reset emails. | Question: What should users do if they don\'t see the reset email?', 'Wait one day.', 'Check their spam folder', 'Reinstall the app', 'Change browser', 'B', 'B1+', 'Reading'),
(155, 'During the sprint review, the team demonstrated completed features and discussed unfinished tasks that will move to the next sprint. | Question: What was discussed at the sprint review?', 'Company profits.', 'Only completed features', 'Both completed features and unfinished tasks', 'The hiring plan', 'C', 'B1+', 'Reading'),
(156, 'An update automatically installs at midnight. If you prefer, you can postpone it for 24 hours in settings. | Question: What option do users have?', 'Install it immediately only', 'Delete the app.', 'Cancel the update permanently', 'Postpone the update for 24 hours', 'D', 'B1+', 'Reading'),
(157, 'The website warns users when their password is weak and suggests a stronger one with numbers and symbols. | Question: How does the website help users choose a better password?', 'It suggests a stronger password with numbers and symbols', 'It hides the password field', 'It disables passwords.', 'It forces the same password for everyone', 'A', 'B1+', 'Reading'),
(158, 'We will deprecate the old API next month. Developers should move to the new version, which is faster and supports more features. | Question: What should developers do?', 'Continue using the old API', 'Move to the new API version', 'Remove authentication', 'Ignore the change.', 'B', 'B1+', 'Reading'),
(159, 'If you enable notifications, the app will send you alerts about errors and important updates. | Question: What happens when notifications are enabled?', 'The app increases price.', 'The app deletes data', 'The app sends alerts about errors and updates', 'The app stops working', 'C', 'B1+', 'Reading'),
(160, 'The report compares two database options: one is cheaper but slower; the other costs more but improves query speed. | Question: What is the trade-off between the two databases?', 'Both are expensive', 'One is cloud-only and the other is not.', 'Both are identical', 'Cheaper vs. faster query performance', 'D', 'B1+', 'Reading'),
(161, 'A service mesh primarily helps with ___ between microservices, such as retries, routing, and observability.', 'orchestration', 'compilation', 'authentication', 'refactoring', 'A', 'B2', 'Vocabulary (IT)'),
(162, 'The engineers chose a ___ deployment to gradually roll the new version out to a subset of users.', 'snapshot', 'canary', 'brute-force', 'monolithic', 'B', 'B2', 'Vocabulary (IT)'),
(163, 'To guarantee transactional integrity, this database adheres to the ___ properties.', 'SOAP', 'CRUD', 'ACID', 'REST', 'C', 'B2', 'Vocabulary (IT)'),
(164, 'When two processes access the same resource simultaneously, you must handle ___.', 'serialization', 'hashing', 'caching', 'concurrency', 'D', 'B2', 'Vocabulary (IT)'),
(165, 'The architect recommended using ___ storage for immutable logs that require tamper resistance.', 'append-only', 'transactional', 'ephemeral', 'in-memory', 'A', 'B2', 'Vocabulary (IT)'),
(166, 'The API is idempotent, meaning repeated identical requests will ___.', 'change state every time', 'produce the same result as one request', 'always fail', 'bypass authentication', 'B', 'B2', 'Vocabulary (IT)'),
(167, 'They implemented rate limiting to prevent ___ that could overwhelm the backend.', 'telemetry', 'throughput', 'spikes', 'checksum', 'C', 'B2', 'Vocabulary (IT)'),
(168, 'The team added instrumentation and tracing to improve ___.', 'encryption', 'rollback', 'virtualization', 'observability', 'D', 'B2', 'Vocabulary (IT)'),
(169, 'A reverse proxy often sits in front of web servers and performs tasks like load balancing and ___.', 'TLS termination', 'schema migration', 'minification', 'OAuth', 'A', 'B2', 'Vocabulary (IT)'),
(170, 'The developer used a cryptographic ___ to ensure message uniqueness and prevent replay attacks.', 'salt', 'nonce', 'checksum', 'stub', 'B', 'B2', 'Vocabulary (IT)'),
(171, 'For secure password storage, you should apply hashing plus a unique ___.', 'nonce', 'payload', 'salt', 'merge', 'C', 'B2', 'Vocabulary (IT)'),
(172, 'They opted for eventual consistency to improve availability in a ___ system.', 'single-threaded', 'local', 'monolithic', 'distributed', 'D', 'B2', 'Vocabulary (IT)'),
(173, 'Semantic versioning uses MAJOR.MINOR.PATCH to indicate API ___.', 'stability and compatibility', 'encryption strength', 'deployment schedule', 'throughput', 'A', 'B2', 'Vocabulary (IT)'),
(174, 'A blue–green deployment reduces downtime by switching traffic between two ___.', 'databases', 'identical environments', 'commit histories', 'caches', 'B', 'B2', 'Vocabulary (IT)'),
(175, 'The team checks the container image registry to verify the image\'s ___.', 'middleware', 'latency', 'digest', 'payload', 'C', 'B2', 'Vocabulary (IT)'),
(176, 'Backpressure is a technique used to ___.', 'duplicate messages', 'encrypt data', 'increase user sessions', 'slow down producers when consumers are overloaded', 'D', 'B2', 'Vocabulary (IT)'),
(177, 'The function is asynchronous; it returns a ___ that resolves later.', 'promise', 'checksum', 'container', 'semaphore', 'A', 'B2', 'Vocabulary (IT)'),
(178, 'TLS certificates must be renewed before they ___.', 'merge', 'expire', 'scale', 'compile', 'B', 'B2', 'Vocabulary (IT)'),
(179, 'They used a schema migration tool to apply incremental changes ___ the database.', 'by', 'from', 'to', 'for', 'C', 'B2', 'Vocabulary (IT)'),
(180, 'A hedged request strategy reduces tail latency by ___.', 'batching writes', 'resizing disks', 'encrypting responses', 'sending parallel requests and using the fastest reply', 'D', 'B2', 'Vocabulary (IT)'),
(181, 'Had we known about the compatibility issue earlier, we ___ the old client before release.', 'would have fixed', 'will fix', 'had fixed', 'fix', 'A', 'B2', 'Grammar'),
(182, 'He insisted that the config file ___ immediately; otherwise the servers would fail. (subjunctive)', 'updates', 'be updated', 'updated', 'will update', 'B', 'B2', 'Grammar'),
(183, 'By the time you read this, we ___ the migration to the new cluster.', 'complete', 'had completed', 'will have completed', 'have completed', 'C', 'B2', 'Grammar'),
(184, 'I regret ___ the commit without running tests first.', 'to push', 'pushed', 'push', 'pushing', 'D', 'B2', 'Grammar'),
(185, 'If the client had not retried, the request ___ lost due to a transient error.', 'would have been', 'was', 'will be', 'would be', 'A', 'B2', 'Grammar'),
(186, 'Rarely ___ such a critical bug in production, and the team acted fast. (inversion)', 'we see', 'did we see', 'we had seen', 'see we', 'B', 'B2', 'Grammar'),
(187, 'They reported that the feature ___ by the end of the quarter. (reported speech)', 'were ready', 'will be ready', 'would be ready', 'is ready', 'C', 'B2', 'Grammar'),
(188, 'She would rather we ___ the API contract before changing it.', 'have discussed', 'will discuss', 'discuss', 'discussed', 'D', 'B2', 'Grammar'),
(189, 'The documentation, along with the tests, ___ updated before deployment.', 'needs', 'were needing', 'needing', 'need', 'A', 'B2', 'Grammar'),
(190, 'You should have told me you were leaving the server running; I ___ it down earlier. (regret about past action)', 'would shut', 'would have shut', 'will shut', 'had shut', 'B', 'B2', 'Grammar'),
(191, 'They turned the logs into a dashboard so that anomalies ___ detected quickly.', 'will be', 'are being', 'can be', 'could be', 'C', 'B2', 'Grammar'),
(192, 'The manager demanded ___ a post-mortem published within 24 hours. (infinitive/causative)', 'that', 'to', 'for', 'the team to have', 'D', 'B2', 'Grammar'),
(193, 'I wish the load balancer ___ more intelligent routing policies. (present unreal)', 'had', 'will have', 'would have', 'has', 'A', 'B2', 'Grammar'),
(194, 'If only he ___ the config warnings, we might have avoided the outage.', 'heeds', 'had heeded', 'would heed', 'heeded', 'B', 'B2', 'Grammar'),
(195, 'The function must be idempotent so that retrying it ___ unexpected side effects.', 'won\'t caused', 'wouldn\'t cause', 'doesn\'t cause', 'didn\'t cause', 'C', 'B2', 'Grammar'),
(196, 'During the incident, the team observed that response times increased gradually over several hours. Monitoring showed a slow memory leak in a background job. The team restarted the service and deployed a fix the following day. | Question: What was the main cause of the increased response times?', 'Incorrect permissions', 'A sudden spike in traffic', 'A network outage', 'A memory leak in a background job', 'D', 'B2', 'Reading'),
(197, 'The product team prioritized accessibility improvements after user testing revealed that keyboard navigation was unreliable. Designers proposed ARIA attributes and clearer focus styles to address the issue in the next sprint. | Question: What solution did the designers propose?', 'Adding ARIA attributes and clearer focus styles', 'Removing keyboard navigation', 'Slowing down the UI', 'Increasing image sizes', 'A', 'B2', 'Reading'),
(198, 'Our SLA guarantees 99.9% uptime. Last month the service fell below that threshold for eight hours. The engineering manager apologized and offered credits to affected customers. | Question: Why did the manager offer credits?', 'To advertise the product', 'Because uptime fell below the SLA', 'To punish engineers', 'To increase prices', 'B', 'B2', 'Reading'),
(199, 'The team debated whether to prioritize refactoring or shipping a new feature. They chose a compromise: ship a minimal version now and schedule refactoring after measuring performance. | Question: What strategy did the team choose?', 'Only refactor', 'Ship nothing', 'Ship minimal now and refactor later', 'Delay project indefinitely', 'C', 'B2', 'Reading'),
(200, 'A continuous integration pipeline runs unit tests, linting, and static analysis. If any step fails, the pipeline blocks the merge and notifies the author with logs. | Question: What happens when a CI step fails?', 'The code is merged anyway', 'The server is deleted', 'Tests are ignored', 'The merge is blocked and the author is notified', 'D', 'B2', 'Reading'),
(201, 'Customers in Region A reported intermittent timeouts; Region B had no issues. Investigation revealed an overloaded edge node in Region A that required scaling. | Question: What was the specific problem in Region A?', 'Overloaded edge node', 'Missing authentication', 'Client-side bug', 'Database corruption', 'A', 'B2', 'Reading'),
(202, 'We documented the rollback plan in case the migration introduced critical errors. The plan included how to restore the previous database snapshot and DNS switch instructions. | Question: Which of these is part of the rollback plan?', 'How to write tests', 'How to restore the previous database snapshot', 'How to build a new feature', 'How to hire engineers', 'B', 'B2', 'Reading'),
(203, 'The security audit highlighted outdated dependencies with known vulnerabilities. The engineers scheduled updates and added dependency scanning to the CI pipeline. | Question: What measure did they add to the CI pipeline?', 'More UI tests', 'Increased logging verbosity', 'Dependency scanning', 'Faster builds', 'C', 'B2', 'Reading'),
(204, 'When a request fails due to rate limiting, the API returns a Retry-After header indicating when the client can attempt again. | Question: What does the Retry-After header indicate?', 'The user\'s password', 'The server\'s IP', 'The request ID', 'When the client may retry', 'D', 'B2', 'Reading'),
(205, 'The new monitoring dashboard aggregates metrics, traces, and logs to give a single view of system health. Teams use it during incident response to find root causes faster. | Question: Why do teams use the monitoring dashboard in incidents?', 'To find root causes faster by aggregating data', 'To ignore issues', 'To delete logs', 'To replace the team', 'A', 'B2', 'Reading'),
(206, 'The support team noticed that many users misunderstand error messages. They rewrote messages to be action-oriented and included links to relevant help articles. | Question: How did they improve error messages?', 'Made them longer', 'Rewrote them to be action-oriented and added help links', 'Removed them entirely', 'Switched to binary codes', 'B', 'B2', 'Reading'),
(207, 'A developer pushed a migration without running it locally; it failed in production and blocked deployments. The post-mortem recommended running migrations in an isolated environment before pushing. | Question: What recommendation came from the post-mortem?', 'Disable CI', 'Stop using migrations', 'Run migrations in an isolated environment before pushing', 'Always push directly to production', 'C', 'B2', 'Reading'),
(208, 'The infrastructure team uses immutable infrastructure principles: rather than changing servers in place, they build new images and replace old ones to ensure consistency. | Question: What does immutable infrastructure imply?', 'Never updating software', 'Storing data only in RAM', 'Changing servers in place', 'Building new images and replacing old servers', 'D', 'B2', 'Reading'),
(209, 'Developers agreed to use feature flags to release unfinished features safely. Flags allow enabling features per-user or per-region and to disable them instantly if issues arise. | Question: What advantage do feature flags provide?', 'They allow enabling/disabling features per-user or per-region', 'They force all users to receive features simultaneously', 'They remove error logs', 'They make code slower', 'A', 'B2', 'Reading'),
(210, 'After adopting distributed tracing, the latency for a particular request was traced to an external API call. The team added caching and reduced external calls, which lowered end-to-end latency. | Question: What action helped lower end-to-end latency?', 'Removing the cache', 'Adding caching and reducing external calls', 'Increasing external calls', 'Disabling tracing', 'B', 'B2', 'Reading'),
(211, 'The report compares two database options: one is cheaper but slower; the other costs more but improves query speed. | Question: What is the trade-off between the two databases?', 'Both are expensive', 'One is cloud-only and the other is not.', 'Both are identical', 'Cheaper vs. faster query performance', 'D', 'B1+', 'Reading'),
(212, 'A service mesh primarily helps with ___ between microservices, such as retries, routing, and observability.', 'orchestration', 'compilation', 'authentication', 'refactoring', 'A', 'B2', 'Vocabulary (IT)'),
(213, 'The engineers chose a ___ deployment to gradually roll the new version out to a subset of users.', 'snapshot', 'canary', 'brute-force', 'monolithic', 'B', 'B2', 'Vocabulary (IT)'),
(214, 'To guarantee transactional integrity, this database adheres to the ___ properties.', 'SOAP', 'CRUD', 'ACID', 'REST', 'C', 'B2', 'Vocabulary (IT)'),
(215, 'When two processes access the same resource simultaneously, you must handle ___.', 'serialization', 'hashing', 'caching', 'concurrency', 'D', 'B2', 'Vocabulary (IT)'),
(216, 'The architect recommended using ___ storage for immutable logs that require tamper resistance.', 'append-only', 'transactional', 'ephemeral', 'in-memory', 'A', 'B2', 'Vocabulary (IT)'),
(217, 'The API is idempotent, meaning repeated identical requests will ___.', 'change state every time', 'produce the same result as one request', 'always fail', 'bypass authentication', 'B', 'B2', 'Vocabulary (IT)'),
(218, 'They implemented rate limiting to prevent ___ that could overwhelm the backend.', 'telemetry', 'throughput', 'spikes', 'checksum', 'C', 'B2', 'Vocabulary (IT)'),
(219, 'The team added instrumentation and tracing to improve ___.', 'encryption', 'rollback', 'virtualization', 'observability', 'D', 'B2', 'Vocabulary (IT)'),
(220, 'A reverse proxy often sits in front of web servers and performs tasks like load balancing and ___.', 'TLS termination', 'schema migration', 'minification', 'OAuth', 'A', 'B2', 'Vocabulary (IT)'),
(221, 'The developer used a cryptographic ___ to ensure message uniqueness and prevent replay attacks.', 'salt', 'nonce', 'checksum', 'stub', 'B', 'B2', 'Vocabulary (IT)'),
(222, 'For secure password storage, you should apply hashing plus a unique ___.', 'nonce', 'payload', 'salt', 'merge', 'C', 'B2', 'Vocabulary (IT)'),
(223, 'They opted for eventual consistency to improve availability in a ___ system.', 'single-threaded', 'local', 'monolithic', 'distributed', 'D', 'B2', 'Vocabulary (IT)'),
(224, 'Semantic versioning uses MAJOR.MINOR.PATCH to indicate API ___.', 'stability and compatibility', 'encryption strength', 'deployment schedule', 'throughput', 'A', 'B2', 'Vocabulary (IT)'),
(225, 'A blue–green deployment reduces downtime by switching traffic between two ___.', 'databases', 'identical environments', 'commit histories', 'caches', 'B', 'B2', 'Vocabulary (IT)'),
(226, 'The team checks the container image registry to verify the image\'s ___.', 'middleware', 'latency', 'digest', 'payload', 'C', 'B2', 'Vocabulary (IT)'),
(227, 'Backpressure is a technique used to ___.', 'duplicate messages', 'encrypt data', 'increase user sessions', 'slow down producers when consumers are overloaded', 'D', 'B2', 'Vocabulary (IT)'),
(228, 'The function is asynchronous; it returns a ___ that resolves later.', 'promise', 'checksum', 'container', 'semaphore', 'A', 'B2', 'Vocabulary (IT)'),
(229, 'TLS certificates must be renewed before they ___.', 'merge', 'expire', 'scale', 'compile', 'B', 'B2', 'Vocabulary (IT)'),
(230, 'They used a schema migration tool to apply incremental changes ___ the database.', 'by', 'from', 'to', 'for', 'C', 'B2', 'Vocabulary (IT)'),
(231, 'A hedged request strategy reduces tail latency by ___.', 'batching writes', 'resizing disks', 'encrypting responses', 'sending parallel requests and using the fastest reply', 'D', 'B2', 'Vocabulary (IT)'),
(232, 'Had we known about the compatibility issue earlier, we ___ the old client before release.', 'would have fixed', 'will fix', 'had fixed', 'fix', 'A', 'B2', 'Grammar'),
(233, 'He insisted that the config file ___ immediately; otherwise the servers would fail. (subjunctive)', 'updates', 'be updated', 'updated', 'will update', 'B', 'B2', 'Grammar'),
(234, 'By the time you read this, we ___ the migration to the new cluster.', 'complete', 'had completed', 'will have completed', 'have completed', 'C', 'B2', 'Grammar'),
(235, 'I regret ___ the commit without running tests first.', 'to push', 'pushed', 'push', 'pushing', 'D', 'B2', 'Grammar'),
(236, 'If the client had not retried, the request ___ lost due to a transient error.', 'would have been', 'was', 'will be', 'would be', 'A', 'B2', 'Grammar'),
(237, 'Rarely ___ such a critical bug in production, and the team acted fast. (inversion)', 'we see', 'did we see', 'we had seen', 'see we', 'B', 'B2', 'Grammar'),
(238, 'They reported that the feature ___ by the end of the quarter. (reported speech)', 'were ready', 'will be ready', 'would be ready', 'is ready', 'C', 'B2', 'Grammar'),
(239, 'She would rather we ___ the API contract before changing it.', 'have discussed', 'will discuss', 'discuss', 'discussed', 'D', 'B2', 'Grammar'),
(240, 'The documentation, along with the tests, ___ updated before deployment.', 'needs', 'were needing', 'needing', 'need', 'A', 'B2', 'Grammar'),
(241, 'You should have told me you were leaving the server running; I ___ it down earlier. (regret about past action)', 'would shut', 'would have shut', 'will shut', 'had shut', 'B', 'B2', 'Grammar'),
(242, 'They turned the logs into a dashboard so that anomalies ___ detected quickly.', 'will be', 'are being', 'can be', 'could be', 'C', 'B2', 'Grammar'),
(243, 'The manager demanded ___ a post-mortem published within 24 hours. (infinitive/causative)', 'that', 'to', 'for', 'the team to have', 'D', 'B2', 'Grammar'),
(244, 'I wish the load balancer ___ more intelligent routing policies. (present unreal)', 'had', 'will have', 'would have', 'has', 'A', 'B2', 'Grammar'),
(245, 'If only he ___ the config warnings, we might have avoided the outage.', 'heeds', 'had heeded', 'would heed', 'heeded', 'B', 'B2', 'Grammar'),
(246, 'The function must be idempotent so that retrying it ___ unexpected side effects.', 'won\'t caused', 'wouldn\'t cause', 'doesn\'t cause', 'didn\'t cause', 'C', 'B2', 'Grammar'),
(247, 'During the incident, the team observed that response times increased gradually over several hours. Monitoring showed a slow memory leak in a background job. The team restarted the service and deployed a fix the following day. | Question: What was the main cause of the increased response times?', 'Incorrect permissions', 'A sudden spike in traffic', 'A network outage', 'A memory leak in a background job', 'D', 'B2', 'Reading'),
(248, 'The product team prioritized accessibility improvements after user testing revealed that keyboard navigation was unreliable. Designers proposed ARIA attributes and clearer focus styles to address the issue in the next sprint. | Question: What solution did the designers propose?', 'Adding ARIA attributes and clearer focus styles', 'Removing keyboard navigation', 'Slowing down the UI', 'Increasing image sizes', 'A', 'B2', 'Reading'),
(249, 'Our SLA guarantees 99.9% uptime. Last month the service fell below that threshold for eight hours. The engineering manager apologized and offered credits to affected customers. | Question: Why did the manager offer credits?', 'To advertise the product', 'Because uptime fell below the SLA', 'To punish engineers', 'To increase prices', 'B', 'B2', 'Reading'),
(250, 'The team debated whether to prioritize refactoring or shipping a new feature. They chose a compromise: ship a minimal version now and schedule refactoring after measuring performance. | Question: What strategy did the team choose?', 'Only refactor', 'Ship nothing', 'Ship minimal now and refactor later', 'Delay project indefinitely', 'C', 'B2', 'Reading'),
(251, 'A continuous integration pipeline runs unit tests, linting, and static analysis. If any step fails, the pipeline blocks the merge and notifies the author with logs. | Question: What happens when a CI step fails?', 'The code is merged anyway', 'The server is deleted', 'Tests are ignored', 'The merge is blocked and the author is notified', 'D', 'B2', 'Reading'),
(252, 'Customers in Region A reported intermittent timeouts; Region B had no issues. Investigation revealed an overloaded edge node in Region A that required scaling. | Question: What was the specific problem in Region A?', 'Overloaded edge node', 'Missing authentication', 'Client-side bug', 'Database corruption', 'A', 'B2', 'Reading'),
(253, 'We documented the rollback plan in case the migration introduced critical errors. The plan included how to restore the previous database snapshot and DNS switch instructions. | Question: Which of these is part of the rollback plan?', 'How to write tests', 'How to restore the previous database snapshot', 'How to build a new feature', 'How to hire engineers', 'B', 'B2', 'Reading'),
(254, 'The security audit highlighted outdated dependencies with known vulnerabilities. The engineers scheduled updates and added dependency scanning to the CI pipeline. | Question: What measure did they add to the CI pipeline?', 'More UI tests', 'Increased logging verbosity', 'Dependency scanning', 'Faster builds', 'C', 'B2', 'Reading'),
(255, 'When a request fails due to rate limiting, the API returns a Retry-After header indicating when the client can attempt again. | Question: What does the Retry-After header indicate?', 'The user\'s password', 'The server\'s IP', 'The request ID', 'When the client may retry', 'D', 'B2', 'Reading'),
(256, 'The new monitoring dashboard aggregates metrics, traces, and logs to give a single view of system health. Teams use it during incident response to find root causes faster. | Question: Why do teams use the monitoring dashboard in incidents?', 'To find root causes faster by aggregating data', 'To ignore issues', 'To delete logs', 'To replace the team', 'A', 'B2', 'Reading'),
(257, 'The support team noticed that many users misunderstand error messages. They rewrote messages to be action-oriented and included links to relevant help articles. | Question: How did they improve error messages?', 'Made them longer', 'Rewrote them to be action-oriented and added help links', 'Removed them entirely', 'Switched to binary codes', 'B', 'B2', 'Reading'),
(258, 'A developer pushed a migration without running it locally; it failed in production and blocked deployments. The post-mortem recommended running migrations in an isolated environment before pushing. | Question: What recommendation came from the post-mortem?', 'Disable CI', 'Stop using migrations', 'Run migrations in an isolated environment before pushing', 'Always push directly to production', 'C', 'B2', 'Reading'),
(259, 'The infrastructure team uses immutable infrastructure principles: rather than changing servers in place, they build new images and replace old ones to ensure consistency. | Question: What does immutable infrastructure imply?', 'Never updating software', 'Storing data only in RAM', 'Changing servers in place', 'Building new images and replacing old servers', 'D', 'B2', 'Reading');
INSERT INTO `questions` (`id`, `question_text`, `option_a`, `option_b`, `option_c`, `option_d`, `correct_answer`, `level`, `topic`) VALUES
(260, 'Developers agreed to use feature flags to release unfinished features safely. Flags allow enabling features per-user or per-region and to disable them instantly if issues arise. | Question: What advantage do feature flags provide?', 'They allow enabling/disabling features per-user or per-region', 'They force all users to receive features simultaneously', 'They remove error logs', 'They make code slower', 'A', 'B2', 'Reading'),
(261, 'After adopting distributed tracing, the latency for a particular request was traced to an external API call. The team added caching and reduced external calls, which lowered end-to-end latency. | Question: What action helped lower end-to-end latency?', 'Removing the cache', 'Adding caching and reducing external calls', 'Increasing external calls', 'Disabling tracing', 'B', 'B2', 'Reading');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `user_sessions`
--

DROP TABLE IF EXISTS `user_sessions`;
CREATE TABLE IF NOT EXISTS `user_sessions` (
  `id` int NOT NULL AUTO_INCREMENT,
  `tc_kimlik` varchar(11) COLLATE utf8mb4_turkish_ci NOT NULL,
  `ad_soyad` varchar(150) COLLATE utf8mb4_turkish_ci DEFAULT NULL,
  `start_time` datetime NOT NULL,
  `finish_time` datetime DEFAULT NULL,
  `score` int DEFAULT '0',
  `status` varchar(20) COLLATE utf8mb4_turkish_ci DEFAULT 'IN_PROGRESS',
  `selected_questions_json` json DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_user_tc` (`tc_kimlik`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;

--
-- Dökümü yapılmış tablolar için kısıtlamalar
--

--
-- Tablo kısıtlamaları `projeler`
--
ALTER TABLE `projeler`
  ADD CONSTRAINT `projeler_ibfk_1` FOREIGN KEY (`basvuru_id`) REFERENCES `basvurular` (`basvuru_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Tablo kısıtlamaları `user_sessions`
--
ALTER TABLE `user_sessions`
  ADD CONSTRAINT `fk_user_tc` FOREIGN KEY (`tc_kimlik`) REFERENCES `basvurular` (`tc_kimlik`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
