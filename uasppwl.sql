-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 20 Des 2026 pada 08.52
-- Versi server: 10.4.32-MariaDB
-- Versi PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `uasppwl`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `brands`
--

CREATE TABLE `brands` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `brands`
--

INSERT INTO `brands` (`id`, `name`, `slug`, `created_at`, `updated_at`) VALUES
(1, 'Toyota', 'toyota', '2026-12-19 23:06:23', '2026-12-19 23:06:23'),
(2, 'Honda', 'honda', '2026-12-19 23:06:23', '2026-12-19 23:06:23'),
(3, 'Suzuki', 'suzuki', '2026-12-19 23:06:23', '2026-12-19 23:06:23'),
(4, 'Daihatsu', 'daihatsu', '2026-12-19 23:06:23', '2026-12-19 23:06:23'),
(5, 'Mitsubishi', 'mitsubishi', '2026-12-19 23:06:23', '2026-12-19 23:06:23'),
(6, 'Hyundai', 'hyundai', '2026-12-19 23:06:23', '2026-12-19 23:06:23');

-- --------------------------------------------------------

--
-- Struktur dari tabel `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `cache`
--

INSERT INTO `cache` (`key`, `value`, `expiration`) VALUES
('mobilku-cache-1b6453892473a467d07372d45eb05abc2031647a', 'i:1;', 1797750112),
('mobilku-cache-1b6453892473a467d07372d45eb05abc2031647a:timer', 'i:1797750112;', 1797750112),
('mobilku-cache-5c785c036466adea360111aa28563bfd556b5fba', 'i:1;', 1797750587),
('mobilku-cache-5c785c036466adea360111aa28563bfd556b5fba:timer', 'i:1797750587;', 1797750587);

-- --------------------------------------------------------

--
-- Struktur dari tabel `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `cars`
--

CREATE TABLE `cars` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `brand_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `year` smallint(5) UNSIGNED NOT NULL,
  `price` bigint(20) UNSIGNED NOT NULL,
  `mileage` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `transmission` varchar(20) NOT NULL,
  `fuel` varchar(20) NOT NULL,
  `color` varchar(30) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `photo` varchar(255) DEFAULT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'tersedia',
  `listed_at` date DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `cars`
--

INSERT INTO `cars` (`id`, `brand_id`, `name`, `slug`, `year`, `price`, `mileage`, `transmission`, `fuel`, `color`, `description`, `photo`, `status`, `listed_at`, `created_at`, `updated_at`) VALUES
(1, 1, 'Avanza 1.3 G', 'toyota-avanza-1-3-g-2021', 2021, 195000000, 35000, 'Manual', 'Bensin', 'Silver', 'Toyota Avanza 1.3 G tahun 2021, warna Silver, transmisi Manual.\nKondisi terawat, servis rutin di bengkel resmi, pajak hidup, surat-surat lengkap.\nHarga masih bisa dinegosiasikan. Silakan pesan untuk jadwal survei.', 'cars/toyota-avanza.jpg', 'tersedia', '2026-11-10', '2026-12-19 23:06:23', '2026-12-19 23:06:23'),
(2, 1, 'Fortuner 2.4 VRZ', 'toyota-fortuner-2-4-vrz-2019', 2019, 425000000, 68000, 'Otomatis', 'Diesel', 'Hitam', 'Toyota Fortuner 2.4 VRZ tahun 2019, warna Hitam, transmisi Otomatis.\nKondisi terawat, servis rutin di bengkel resmi, pajak hidup, surat-surat lengkap.\nHarga masih bisa dinegosiasikan. Silakan pesan untuk jadwal survei.', 'cars/toyota-fortuner.jpg', 'tersedia', '2026-11-13', '2026-12-19 23:06:23', '2026-12-19 23:06:23'),
(3, 2, 'Brio Satya E', 'honda-brio-satya-e-2022', 2022, 148000000, 18000, 'Manual', 'Bensin', 'Merah', 'Honda Brio Satya E tahun 2022, warna Merah, transmisi Manual.\nKondisi terawat, servis rutin di bengkel resmi, pajak hidup, surat-surat lengkap.\nHarga masih bisa dinegosiasikan. Silakan pesan untuk jadwal survei.', 'cars/honda-brio.jpg', 'tersedia', '2026-11-16', '2026-12-19 23:06:23', '2026-12-19 23:06:23'),
(4, 2, 'HR-V 1.5 SE', 'honda-hr-v-1-5-se-2020', 2020, 289000000, 41000, 'Otomatis', 'Bensin', 'Biru', 'Honda HR-V 1.5 SE tahun 2020, warna Biru, transmisi Otomatis.\nKondisi terawat, servis rutin di bengkel resmi, pajak hidup, surat-surat lengkap.\nHarga masih bisa dinegosiasikan. Silakan pesan untuk jadwal survei.', 'cars/honda-hrv.jpg', 'dipesan', '2026-11-19', '2026-12-19 23:06:23', '2026-12-19 23:06:23'),
(5, 3, 'Ertiga GX', 'suzuki-ertiga-gx-2021', 2021, 199000000, 30000, 'Otomatis', 'Bensin', 'Abu-abu', 'Suzuki Ertiga GX tahun 2021, warna Abu-abu, transmisi Otomatis.\nKondisi terawat, servis rutin di bengkel resmi, pajak hidup, surat-surat lengkap.\nHarga masih bisa dinegosiasikan. Silakan pesan untuk jadwal survei.', 'cars/suzuki-ertiga.jpg', 'tersedia', '2026-11-22', '2026-12-19 23:06:23', '2026-12-19 23:06:23'),
(6, 3, 'Jimny 1.5', 'suzuki-jimny-1-5-2023', 2023, 455000000, 9000, 'Manual', 'Bensin', 'Hijau', 'Suzuki Jimny 1.5 tahun 2023, warna Hijau, transmisi Manual.\nKondisi terawat, servis rutin di bengkel resmi, pajak hidup, surat-surat lengkap.\nHarga masih bisa dinegosiasikan. Silakan pesan untuk jadwal survei.', 'cars/suzuki-jimny.jpg', 'tersedia', '2026-11-25', '2026-12-19 23:06:23', '2026-12-19 23:06:23'),
(7, 4, 'Xenia 1.3 R', 'daihatsu-xenia-1-3-r-2020', 2020, 165000000, 52000, 'Manual', 'Bensin', 'Putih', 'Daihatsu Xenia 1.3 R tahun 2020, warna Putih, transmisi Manual.\nKondisi terawat, servis rutin di bengkel resmi, pajak hidup, surat-surat lengkap.\nHarga masih bisa dinegosiasikan. Silakan pesan untuk jadwal survei.', 'cars/daihatsu-xenia.jpg', 'terjual', '2026-11-28', '2026-12-19 23:06:23', '2026-12-19 23:06:23'),
(8, 4, 'Terios X', 'daihatsu-terios-x-2018', 2018, 158000000, 87000, 'Manual', 'Bensin', 'Cokelat', 'Daihatsu Terios X tahun 2018, warna Cokelat, transmisi Manual.\nKondisi terawat, servis rutin di bengkel resmi, pajak hidup, surat-surat lengkap.\nHarga masih bisa dinegosiasikan. Silakan pesan untuk jadwal survei.', 'cars/daihatsu-terios.jpg', 'tersedia', '2026-12-01', '2026-12-19 23:06:23', '2026-12-19 23:06:23'),
(9, 5, 'Xpander Ultimate', 'mitsubishi-xpander-ultimate-2022', 2022, 268000000, 22000, 'Otomatis', 'Bensin', 'Abu-abu', 'Mitsubishi Xpander Ultimate tahun 2022, warna Abu-abu, transmisi Otomatis.\nKondisi terawat, servis rutin di bengkel resmi, pajak hidup, surat-surat lengkap.\nHarga masih bisa dinegosiasikan. Silakan pesan untuk jadwal survei.', 'cars/mitsubishi-xpander.jpg', 'tersedia', '2026-12-04', '2026-12-19 23:06:23', '2026-12-19 23:06:23'),
(10, 5, 'Pajero Sport Dakar', 'mitsubishi-pajero-sport-dakar-2019', 2019, 435000000, 74000, 'Otomatis', 'Diesel', 'Putih', 'Mitsubishi Pajero Sport Dakar tahun 2019, warna Putih, transmisi Otomatis.\nKondisi terawat, servis rutin di bengkel resmi, pajak hidup, surat-surat lengkap.\nHarga masih bisa dinegosiasikan. Silakan pesan untuk jadwal survei.', 'cars/mitsubishi-pajero.jpg', 'tersedia', '2026-12-07', '2026-12-19 23:06:23', '2026-12-19 23:06:23'),
(11, 6, 'Creta Prime', 'hyundai-creta-prime-2023', 2023, 345000000, 12000, 'Otomatis', 'Bensin', 'Oranye', 'Hyundai Creta Prime tahun 2023, warna Oranye, transmisi Otomatis.\nKondisi terawat, servis rutin di bengkel resmi, pajak hidup, surat-surat lengkap.\nHarga masih bisa dinegosiasikan. Silakan pesan untuk jadwal survei.', 'cars/hyundai-creta.jpg', 'tersedia', '2026-12-10', '2026-12-19 23:06:23', '2026-12-19 23:06:23'),
(12, 6, 'Ioniq 5 Signature', 'hyundai-ioniq-5-signature-2024', 2024, 735000000, 6000, 'Otomatis', 'Listrik', 'Biru muda', 'Hyundai Ioniq 5 Signature tahun 2024, warna Biru muda, transmisi Otomatis.\nKondisi terawat, servis rutin di bengkel resmi, pajak hidup, surat-surat lengkap.\nHarga masih bisa dinegosiasikan. Silakan pesan untuk jadwal survei.', 'cars/hyundai-ioniq5.jpg', 'tersedia', '2026-12-13', '2026-12-19 23:06:23', '2026-12-19 23:06:23');

-- --------------------------------------------------------

--
-- Struktur dari tabel `car_photos`
--

CREATE TABLE `car_photos` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `car_id` bigint(20) UNSIGNED NOT NULL,
  `path` varchar(255) NOT NULL,
  `caption` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `car_photos`
--

INSERT INTO `car_photos` (`id`, `car_id`, `path`, `caption`, `created_at`, `updated_at`) VALUES
(1, 1, 'galeri/toyota-avanza-2.jpg', 'Tampak samping', '2026-12-19 23:06:23', '2026-12-19 23:06:23'),
(2, 1, 'galeri/toyota-avanza-3.jpg', 'Interior', '2026-12-19 23:06:23', '2026-12-19 23:06:23'),
(3, 2, 'galeri/toyota-fortuner-2.jpg', 'Tampak samping', '2026-12-19 23:06:23', '2026-12-19 23:06:23'),
(4, 2, 'galeri/toyota-fortuner-3.jpg', 'Interior', '2026-12-19 23:06:23', '2026-12-19 23:06:23'),
(5, 3, 'galeri/honda-brio-2.jpg', 'Tampak samping', '2026-12-19 23:06:23', '2026-12-19 23:06:23'),
(6, 3, 'galeri/honda-brio-3.jpg', 'Interior', '2026-12-19 23:06:23', '2026-12-19 23:06:23'),
(7, 4, 'galeri/honda-hrv-2.jpg', 'Tampak samping', '2026-12-19 23:06:23', '2026-12-19 23:06:23'),
(8, 4, 'galeri/honda-hrv-3.jpg', 'Interior', '2026-12-19 23:06:23', '2026-12-19 23:06:23'),
(9, 5, 'galeri/suzuki-ertiga-2.jpg', 'Tampak samping', '2026-12-19 23:06:23', '2026-12-19 23:06:23'),
(10, 5, 'galeri/suzuki-ertiga-3.jpg', 'Interior', '2026-12-19 23:06:23', '2026-12-19 23:06:23'),
(11, 6, 'galeri/suzuki-jimny-2.jpg', 'Tampak samping', '2026-12-19 23:06:23', '2026-12-19 23:06:23'),
(12, 6, 'galeri/suzuki-jimny-3.jpg', 'Interior', '2026-12-19 23:06:23', '2026-12-19 23:06:23'),
(13, 7, 'galeri/daihatsu-xenia-2.jpg', 'Tampak samping', '2026-12-19 23:06:23', '2026-12-19 23:06:23'),
(14, 7, 'galeri/daihatsu-xenia-3.jpg', 'Interior', '2026-12-19 23:06:23', '2026-12-19 23:06:23'),
(15, 8, 'galeri/daihatsu-terios-2.jpg', 'Tampak samping', '2026-12-19 23:06:23', '2026-12-19 23:06:23'),
(16, 8, 'galeri/daihatsu-terios-3.jpg', 'Interior', '2026-12-19 23:06:23', '2026-12-19 23:06:23'),
(17, 9, 'galeri/mitsubishi-xpander-2.jpg', 'Tampak samping', '2026-12-19 23:06:23', '2026-12-19 23:06:23'),
(18, 9, 'galeri/mitsubishi-xpander-3.jpg', 'Interior', '2026-12-19 23:06:23', '2026-12-19 23:06:23'),
(19, 10, 'galeri/mitsubishi-pajero-2.jpg', 'Tampak samping', '2026-12-19 23:06:23', '2026-12-19 23:06:23'),
(20, 10, 'galeri/mitsubishi-pajero-3.jpg', 'Interior', '2026-12-19 23:06:23', '2026-12-19 23:06:23'),
(21, 11, 'galeri/hyundai-creta-2.jpg', 'Tampak samping', '2026-12-19 23:06:23', '2026-12-19 23:06:23'),
(22, 11, 'galeri/hyundai-creta-3.jpg', 'Interior', '2026-12-19 23:06:23', '2026-12-19 23:06:23'),
(23, 12, 'galeri/hyundai-ioniq5-2.jpg', 'Tampak samping', '2026-12-19 23:06:23', '2026-12-19 23:06:23'),
(24, 12, 'galeri/hyundai-ioniq5-3.jpg', 'Interior', '2026-12-19 23:06:23', '2026-12-19 23:06:23');

-- --------------------------------------------------------

--
-- Struktur dari tabel `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` varchar(255) NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` smallint(5) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `jobs`
--

INSERT INTO `jobs` (`id`, `queue`, `payload`, `attempts`, `reserved_at`, `available_at`, `created_at`) VALUES
(1, 'default', '{\"uuid\":\"49934caf-657c-488f-8eba-6a26515c249c\",\"displayName\":\"App\\\\Jobs\\\\KirimEmailSelamatDatang\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":3,\"maxExceptions\":null,\"failOnTimeout\":false,\"countCrashesAsExceptions\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"deleteWhenMissingModels\":false,\"data\":{\"commandName\":\"App\\\\Jobs\\\\KirimEmailSelamatDatang\",\"command\":\"O:32:\\\"App\\\\Jobs\\\\KirimEmailSelamatDatang\\\":1:{s:4:\\\"user\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";i:3;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}}\",\"batchId\":null},\"createdAt\":1797747209,\"delay\":null}', 0, NULL, 1797747209, 1797747209),
(2, 'default', '{\"uuid\":\"c16b4a1f-9725-49a7-88ab-29ace285cf77\",\"displayName\":\"App\\\\Notifications\\\\UserBaruNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"countCrashesAsExceptions\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"deleteWhenMissingModels\":false,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:1;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:38:\\\"App\\\\Notifications\\\\UserBaruNotification\\\":2:{s:8:\\\"userBaru\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";i:3;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"id\\\";s:36:\\\"3f01f2d4-0d21-42aa-aa31-7d45a2103996\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:4:\\\"mail\\\";}}\",\"batchId\":null},\"createdAt\":1797747209,\"delay\":null}', 0, NULL, 1797747209, 1797747209),
(3, 'default', '{\"uuid\":\"541ede95-0bf4-49bb-858d-a821aa01fd98\",\"displayName\":\"App\\\\Notifications\\\\UserBaruNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"countCrashesAsExceptions\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"deleteWhenMissingModels\":false,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:1;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:38:\\\"App\\\\Notifications\\\\UserBaruNotification\\\":2:{s:8:\\\"userBaru\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";i:3;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"id\\\";s:36:\\\"3f01f2d4-0d21-42aa-aa31-7d45a2103996\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:8:\\\"database\\\";}}\",\"batchId\":null},\"createdAt\":1797747209,\"delay\":null}', 0, NULL, 1797747209, 1797747209),
(4, 'default', '{\"uuid\":\"dcf4bf37-4535-49ca-bd2d-90c93eea48b4\",\"displayName\":\"App\\\\Jobs\\\\KirimEmailSelamatDatang\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":3,\"maxExceptions\":null,\"failOnTimeout\":false,\"countCrashesAsExceptions\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"deleteWhenMissingModels\":false,\"data\":{\"commandName\":\"App\\\\Jobs\\\\KirimEmailSelamatDatang\",\"command\":\"O:32:\\\"App\\\\Jobs\\\\KirimEmailSelamatDatang\\\":1:{s:4:\\\"user\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";i:4;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}}\",\"batchId\":null},\"createdAt\":1797747243,\"delay\":null}', 0, NULL, 1797747243, 1797747243),
(5, 'default', '{\"uuid\":\"0bf66789-38e2-4a8e-b069-acbd98a6247d\",\"displayName\":\"App\\\\Notifications\\\\UserBaruNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"countCrashesAsExceptions\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"deleteWhenMissingModels\":false,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:1;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:38:\\\"App\\\\Notifications\\\\UserBaruNotification\\\":2:{s:8:\\\"userBaru\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";i:4;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"id\\\";s:36:\\\"b0e5c5d4-bcac-4146-a96d-ccc99faac1e4\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:4:\\\"mail\\\";}}\",\"batchId\":null},\"createdAt\":1797747243,\"delay\":null}', 0, NULL, 1797747243, 1797747243),
(6, 'default', '{\"uuid\":\"b6b912cb-afac-4d59-a6bd-6e2b29497359\",\"displayName\":\"App\\\\Notifications\\\\UserBaruNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"countCrashesAsExceptions\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"deleteWhenMissingModels\":false,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:1;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:38:\\\"App\\\\Notifications\\\\UserBaruNotification\\\":2:{s:8:\\\"userBaru\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";i:4;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"id\\\";s:36:\\\"b0e5c5d4-bcac-4146-a96d-ccc99faac1e4\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:8:\\\"database\\\";}}\",\"batchId\":null},\"createdAt\":1797747243,\"delay\":null}', 0, NULL, 1797747243, 1797747243),
(7, 'default', '{\"uuid\":\"99f9b6ac-2938-4196-bec4-9b9e9af89a72\",\"displayName\":\"App\\\\Jobs\\\\KirimEmailPesanan\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":3,\"maxExceptions\":null,\"failOnTimeout\":false,\"countCrashesAsExceptions\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"deleteWhenMissingModels\":false,\"data\":{\"commandName\":\"App\\\\Jobs\\\\KirimEmailPesanan\",\"command\":\"O:26:\\\"App\\\\Jobs\\\\KirimEmailPesanan\\\":1:{s:5:\\\"order\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:16:\\\"App\\\\Models\\\\Order\\\";s:2:\\\"id\\\";i:1;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}}\",\"batchId\":null},\"createdAt\":1797749909,\"delay\":null}', 0, NULL, 1797749909, 1797749909),
(8, 'default', '{\"uuid\":\"a93d7c62-50b6-471c-a078-b3dd1b0116ff\",\"displayName\":\"App\\\\Notifications\\\\PesananBaruNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"countCrashesAsExceptions\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"deleteWhenMissingModels\":false,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:1;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:41:\\\"App\\\\Notifications\\\\PesananBaruNotification\\\":2:{s:5:\\\"order\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:16:\\\"App\\\\Models\\\\Order\\\";s:2:\\\"id\\\";i:1;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"id\\\";s:36:\\\"e372e98f-2de3-4e1f-97b0-f622279fd37f\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:4:\\\"mail\\\";}}\",\"batchId\":null},\"createdAt\":1797749909,\"delay\":null}', 0, NULL, 1797749909, 1797749909),
(9, 'default', '{\"uuid\":\"ce1c13f5-bf16-4e8f-929d-cc27813a2c00\",\"displayName\":\"App\\\\Notifications\\\\PesananBaruNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"countCrashesAsExceptions\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"deleteWhenMissingModels\":false,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:1;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:41:\\\"App\\\\Notifications\\\\PesananBaruNotification\\\":2:{s:5:\\\"order\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:16:\\\"App\\\\Models\\\\Order\\\";s:2:\\\"id\\\";i:1;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"id\\\";s:36:\\\"e372e98f-2de3-4e1f-97b0-f622279fd37f\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:8:\\\"database\\\";}}\",\"batchId\":null},\"createdAt\":1797749909,\"delay\":null}', 0, NULL, 1797749909, 1797749909),
(10, 'default', '{\"uuid\":\"3b2812a6-091a-4dba-92ad-72cc08067923\",\"displayName\":\"App\\\\Notifications\\\\PesananBaruNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"countCrashesAsExceptions\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"deleteWhenMissingModels\":false,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:4;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:41:\\\"App\\\\Notifications\\\\PesananBaruNotification\\\":2:{s:5:\\\"order\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:16:\\\"App\\\\Models\\\\Order\\\";s:2:\\\"id\\\";i:1;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"id\\\";s:36:\\\"e2993773-7c96-4428-806f-38c63c46b1eb\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:4:\\\"mail\\\";}}\",\"batchId\":null},\"createdAt\":1797749909,\"delay\":null}', 0, NULL, 1797749909, 1797749909),
(11, 'default', '{\"uuid\":\"c7fb42f4-146d-42fb-aca9-1c14b27bfbe4\",\"displayName\":\"App\\\\Notifications\\\\PesananBaruNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"countCrashesAsExceptions\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"deleteWhenMissingModels\":false,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:4;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:41:\\\"App\\\\Notifications\\\\PesananBaruNotification\\\":2:{s:5:\\\"order\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:16:\\\"App\\\\Models\\\\Order\\\";s:2:\\\"id\\\";i:1;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"id\\\";s:36:\\\"e2993773-7c96-4428-806f-38c63c46b1eb\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:8:\\\"database\\\";}}\",\"batchId\":null},\"createdAt\":1797749909,\"delay\":null}', 0, NULL, 1797749909, 1797749909);

-- --------------------------------------------------------

--
-- Struktur dari tabel `job_batches`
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
-- Struktur dari tabel `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2026_11_22_175949_tambah_kolom_google_ke_users_table', 1),
(5, '2026_11_22_175950_create_notifications_table', 1),
(6, '2026_11_30_000001_ubah_kolom_avatar_jadi_text', 1),
(7, '2026_12_08_000001_ubah_role_user_jadi_buyer', 1),
(8, '2026_12_08_000002_create_brands_table', 1),
(9, '2026_12_08_000003_create_cars_table', 1),
(10, '2026_12_08_000004_create_car_photos_table', 1),
(11, '2026_12_08_000005_create_orders_table', 1);

-- --------------------------------------------------------

--
-- Struktur dari tabel `notifications`
--

CREATE TABLE `notifications` (
  `id` char(36) NOT NULL,
  `type` varchar(255) NOT NULL,
  `notifiable_type` varchar(255) NOT NULL,
  `notifiable_id` bigint(20) UNSIGNED NOT NULL,
  `data` text NOT NULL,
  `read_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `orders`
--

CREATE TABLE `orders` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `car_id` bigint(20) UNSIGNED NOT NULL,
  `phone` varchar(20) NOT NULL,
  `note` text DEFAULT NULL,
  `document` varchar(255) NOT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'Pending',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `orders`
--

INSERT INTO `orders` (`id`, `user_id`, `car_id`, `phone`, `note`, `document`, `status`, `created_at`, `updated_at`) VALUES
(1, 3, 1, '12345678123456', 'aa', 'ktp/9cXZkMVXfsQrkBvKCxsOHskKhPdOBbr3bFOY0l4r.jpg', 'Pending', '2026-12-19 23:58:29', '2026-12-19 23:58:29');

-- --------------------------------------------------------

--
-- Struktur dari tabel `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `sessions`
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
-- Dumping data untuk tabel `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('bpIsFHdpYcGvuj3cHCV8XPtKEj8Ozq9Vf9zoM4Bs', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', 'eyJfdG9rZW4iOiJDMERKamJBZ2o0czVDbk10b3VSQXdjdjRmNnZnMnJ0ZEJMWkxUU1V3Iiwic3VjY2VzcyI6IkFuZGEgYmVyaGFzaWwgbG9nb3V0LiIsIl9mbGFzaCI6eyJuZXciOltdLCJvbGQiOlsic3VjY2VzcyJdfX0=', 1797747214),
('nxQpHA3LUhG2rEdR2c5fDxFqAriF9n1bxhOgojz4', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', 'eyJfdG9rZW4iOiIyNFB2elh4SG8xYkJTRXJuN25nRFdRM203S3R6cDVFVERyc1Q2YVZMIiwiX2ZsYXNoIjp7Im5ldyI6W10sIm9sZCI6W119LCJfcHJldmlvdXMiOnsidXJsIjoiaHR0cDpcL1wvbG9jYWxob3N0OjgwMDBcL2FkbWluXC9icmFuZHMiLCJyb3V0ZSI6ImFkbWluLmJyYW5kcy5pbmRleCJ9LCJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI6NCwicGFzc3dvcmRfaGFzaF93ZWIiOiI2YTUwYzAxZmM1NTNlMTVjYjQyYTEzMGU4MGMxOTYxOTNhMTQ2NjRiMjBmMTk3ZDRjYmQ2YmUzMWFlMDc1NzFkIn0=', 1797750561),
('Q8nUv5Yg06AE4rRGANgv2CKpLhterT3sGMRQYlLA', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', 'eyJfdG9rZW4iOiJNUzFtUkZtdlN4NnVsY3VBRFF4aG5wYmEwd1d2UTFaWEIyT2VJZlc0IiwidXJsIjp7ImludGVuZGVkIjoiaHR0cDpcL1wvbG9jYWxob3N0OjgwMDBcLyJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX0sIl9wcmV2aW91cyI6eyJ1cmwiOiJodHRwOlwvXC9sb2NhbGhvc3Q6ODAwMCIsInJvdXRlIjoiaG9tZSJ9LCJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI6NCwicGFzc3dvcmRfaGFzaF93ZWIiOiI2YTUwYzAxZmM1NTNlMTVjYjQyYTEzMGU4MGMxOTYxOTNhMTQ2NjRiMjBmMTk3ZDRjYmQ2YmUzMWFlMDc1NzFkIn0=', 1797747243);

-- --------------------------------------------------------

--
-- Struktur dari tabel `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `google_id` varchar(255) DEFAULT NULL,
  `avatar` text DEFAULT NULL,
  `role` varchar(255) NOT NULL DEFAULT 'buyer',
  `phone` varchar(20) DEFAULT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `google_id`, `avatar`, `role`, `phone`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Admin Mobilku', 'admin@mobilku.test', NULL, NULL, 'admin', NULL, NULL, '$2y$12$BZeEmO26rEI9ilYHK.WLFeOJ2zjExc/ik0D.e/wQGXO0FBSBEPKCy', NULL, '2026-12-19 23:06:23', '2026-12-19 23:06:23'),
(2, 'Budi Pembeli', 'buyer@mobilku.test', NULL, NULL, 'buyer', '081234567890', NULL, '$2y$12$QsxgfjUZg7vwjGnLmStH2uqOzx8lWMKKjy.hj33GSFNrdzxw2m2T6', NULL, '2026-12-19 23:06:23', '2026-12-19 23:06:23'),
(3, 'Palwa', 'user@gmail.com', NULL, NULL, 'buyer', '12345678123456', NULL, '$2y$12$nXD5ZVV13Q0mePDZ9PAjdO65oKv7MwzzCOLjkmFJl6tx5uHCEiSfi', NULL, '2026-12-19 23:13:29', '2026-12-19 23:13:29'),
(4, 'Palwa Admin', 'admin@gmail.com', NULL, NULL, 'admin', '39484984379', NULL, '$2y$12$cNCPZlm.FBvF3quXeOAnGeU6wtR7GPHMLG2Xhe/ztfOshy.o19rtu', NULL, '2026-12-19 23:14:03', '2026-12-19 23:14:03');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `brands`
--
ALTER TABLE `brands`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `brands_name_unique` (`name`),
  ADD UNIQUE KEY `brands_slug_unique` (`slug`);

--
-- Indeks untuk tabel `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_expiration_index` (`expiration`);

--
-- Indeks untuk tabel `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_locks_expiration_index` (`expiration`);

--
-- Indeks untuk tabel `cars`
--
ALTER TABLE `cars`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `cars_slug_unique` (`slug`),
  ADD KEY `cars_brand_id_foreign` (`brand_id`);

--
-- Indeks untuk tabel `car_photos`
--
ALTER TABLE `car_photos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `car_photos_car_id_foreign` (`car_id`);

--
-- Indeks untuk tabel `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`),
  ADD KEY `failed_jobs_connection_queue_failed_at_index` (`connection`,`queue`,`failed_at`);

--
-- Indeks untuk tabel `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indeks untuk tabel `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `notifications_notifiable_type_notifiable_id_index` (`notifiable_type`,`notifiable_id`);

--
-- Indeks untuk tabel `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `orders_user_id_foreign` (`user_id`),
  ADD KEY `orders_car_id_foreign` (`car_id`);

--
-- Indeks untuk tabel `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indeks untuk tabel `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indeks untuk tabel `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`),
  ADD UNIQUE KEY `users_google_id_unique` (`google_id`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `brands`
--
ALTER TABLE `brands`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT untuk tabel `cars`
--
ALTER TABLE `cars`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT untuk tabel `car_photos`
--
ALTER TABLE `car_photos`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT untuk tabel `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT untuk tabel `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT untuk tabel `orders`
--
ALTER TABLE `orders`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `cars`
--
ALTER TABLE `cars`
  ADD CONSTRAINT `cars_brand_id_foreign` FOREIGN KEY (`brand_id`) REFERENCES `brands` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `car_photos`
--
ALTER TABLE `car_photos`
  ADD CONSTRAINT `car_photos_car_id_foreign` FOREIGN KEY (`car_id`) REFERENCES `cars` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_car_id_foreign` FOREIGN KEY (`car_id`) REFERENCES `cars` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `orders_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
