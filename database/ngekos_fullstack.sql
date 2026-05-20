CREATE TABLE `boarding_houses` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `thumbnail` varchar(255) NOT NULL,
  `city_id` bigint(20) UNSIGNED NOT NULL,
  `category_id` bigint(20) UNSIGNED NOT NULL,
  `description` text NOT NULL,
  `price` int(11) NOT NULL,
  `address` text NOT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `boarding_houses`
--

INSERT INTO `boarding_houses` (`id`, `name`, `slug`, `thumbnail`, `city_id`, `category_id`, `description`, `price`, `address`, `deleted_at`, `created_at`, `updated_at`) VALUES
(1, 'The Pinnacle Jakarta Hotel', 'the-pinnacle-jakarta-hotel', 'boarding-houses/01KS2KNH6Z5R53FAE1QP7AJ757.avif', 1, 1, 'The Pinnacle Jakarta Hotel adalah pilihan akomodasi premium di jantung kota Jakarta. Dirancang dengan konsep modern-luxury, hotel ini menawarkan suasana yang elegan namun tetap hangat dan nyaman. Setiap sudut properti kami diperhatikan dengan detail tinggi, mulai dari lobi bergaya kontemporer hingga fasilitas penunjang yang lengkap. Cocok untuk tamu bisnis maupun wisatawan yang ingin menikmati Jakarta dengan gaya hidup premium. Kami berkomitmen memberikan pelayanan terbaik selama 24 jam penuh.', 1500000, 'Jl. Sudirman No. 88, Karet Tengsin, Tanah Abang, Jakarta Pusat, DKI Jakarta 10250', NULL, '2026-05-19 23:00:00', '2026-05-20 04:52:20'),
(2, 'Villa Hijau Sentul Bogor', 'villa-hijau-sentul-bogor', 'boarding-houses/01KS2KWDG21NZP8J1RRPVGDCN9.jpeg', 2, 3, 'Villa Hijau Sentul Bogor menghadirkan pengalaman menginap yang menyatu dengan alam pegunungan Bogor yang sejuk dan asri. Dikelilingi oleh pepohonan rindang dan udara segar khas kaki gunung, villa ini menjadi tempat peristirahatan ideal bagi keluarga maupun rombongan yang ingin melepas penat dari hiruk-pikuk kota. Dengan desain arsitektur tropis modern, setiap ruangan dirancang untuk memaksimalkan sirkulasi udara alami dan pemandangan hijau yang menenangkan. Tersedia berbagai fasilitas hiburan eksklusif untuk memastikan setiap momen bersama orang-orang terkasih menjadi tak terlupakan.', 2200000, 'Jl. Sentul Raya No. 12, Citaringgul, Babakan Madang, Kabupaten Bogor, Jawa Barat 16810', NULL, '2026-05-19 23:00:00', '2026-05-20 04:56:05'),
(3, 'Kos Premium Dago Bandung', 'kos-premium-dago-bandung', 'boarding-houses/01KS2M32PGCG7RNQZ6CSC8YH1K.jfif', 3, 2, 'Kos Premium Dago Bandung hadir sebagai pilihan hunian bulanan terbaik di kawasan Dago yang strategis. Berlokasi dekat dengan Universitas Padjadjaran, pusat perbelanjaan, kafe, dan akses transportasi utama, kos ini sangat cocok untuk mahasiswa maupun pekerja muda yang mengutamakan kenyamanan dan keamanan. Bangunan modern tiga lantai dengan sistem keamanan CCTV 24 jam, akses kartu, dan pengelolaan profesional. Setiap kamar dilengkapi dengan furnitur lengkap, kasur berkualitas, lemari, dan akses WiFi fiber optik berkecepatan tinggi. Nikmati suasana Bandung yang sejuk dari hunian yang bersih dan terawat.', 1200000, 'Jl. Ir. H. Juanda No. 45, Dago, Coblong, Kota Bandung, Jawa Barat 40135', NULL, '2026-05-19 23:00:00', '2026-05-20 04:59:43');

-- --------------------------------------------------------

--
-- Struktur dari tabel `bonuses`
--

CREATE TABLE `bonuses` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `boarding_house_id` bigint(20) UNSIGNED NOT NULL,
  `image` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` varchar(255) NOT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `bonuses`
--

INSERT INTO `bonuses` (`id`, `boarding_house_id`, `image`, `name`, `description`, `deleted_at`, `created_at`, `updated_at`) VALUES
(1, 1, 'bonuses/01KS2KNH76DE4Y85TCV6S3T4RY.jfif', 'Gym & Fitness Center', 'Fasilitas gym modern seluas 300 m2 dengan peralatan cardio dan strength training lengkap dari merek internasional. Tersedia personal trainer bersertifikat dan kelas fitness setiap hari mulai pukul 05.00 hingga 23.00.', NULL, '2026-05-19 23:00:00', '2026-05-20 04:52:19'),
(2, 1, 'bonuses/01KS2KNH7CP0Q7A2KTYCPDPSWR.webp', 'Kolam Renang Outdoor', 'Kolam renang outdoor berukuran olimpiade 25x10 meter dengan pemandangan skyline Jakarta yang memukau. Dilengkapi area berjemur, pool bar, dan petugas lifeguard profesional yang bertugas setiap hari.', NULL, '2026-05-19 23:00:00', '2026-05-20 04:52:19'),
(3, 1, 'bonuses/placeholder.jpg', 'Kolam Renang Indoor', 'Kolam renang indoor heated bersuhu terkontrol, ideal untuk berenang kapan saja tanpa terpengaruh cuaca. Tersedia jalur renang terpisah untuk dewasa dan anak-anak, serta fasilitas bilas dan loker eksklusif.', '2026-05-20 04:52:19', '2026-05-19 23:00:00', '2026-05-20 04:52:19'),
(4, 2, 'bonuses/01KS2KWDG806MP5FDF3R4CWR4D.jpg', 'Kolam Renang Tepi Hutan', 'Kolam renang infinity pool dengan latar belakang hutan pinus yang hijau dan menyegarkan. Desain kolam yang menyatu dengan alam memberikan sensasi berenang yang unik dan tak tertandingi, dilengkapi dengan kursi santai dan payung tepi kolam.', NULL, '2026-05-19 23:00:00', '2026-05-20 04:56:05'),
(5, 2, 'bonuses/01KS2KWDGC1ZNS1XVAWGB18N8F.webp', 'Karaoke Room VIP', 'Ruang karaoke VIP berkapasitas 15 orang dengan sistem audio premium Bose dan layar LED 75 inci. Tersedia lebih dari 50.000 koleksi lagu Indonesia dan internasional terbaru, dilengkapi sofa mewah, pencahayaan LED dinamis, dan layanan snack & minuman.', NULL, '2026-05-19 23:00:00', '2026-05-20 04:56:05'),
(6, 2, 'bonuses/placeholder.jpg', 'Karaoke Room Keluarga', 'Ruang karaoke keluarga yang luas berkapasitas 25 orang, sempurna untuk acara gathering dan perayaan bersama. Dilengkapi sistem sound Yamaha professional, microphone wireless tanpa batas, dan dekorasi ruangan yang hangat dan menyenangkan.', '2026-05-20 04:56:05', '2026-05-19 23:00:00', '2026-05-20 04:56:05'),
(7, 3, 'bonuses/01KS2M32PPX0FRKQHAHFMZTCSN.webp', 'Kolam Renang ', 'Kolam renang eksklusif di dengan pemandangan panoramik kota Bandung dan Gunung Tangkuban Perahu. Tersedia area duduk santai, tanaman hias tropis, dan fasilitas bilas bersih. Akses kolam renang tersedia setiap hari pukul 06.00 hingga 22', NULL, '2026-05-19 23:00:00', '2026-05-20 04:59:43');

-- --------------------------------------------------------

--
-- Struktur dari tabel `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `cache`
--

INSERT INTO `cache` (`key`, `value`, `expiration`) VALUES
('ngekos-cache-356a192b7913b04c54574d18c28d46e6395428ab', 'i:1;', 1779300163),
('ngekos-cache-356a192b7913b04c54574d18c28d46e6395428ab:timer', 'i:1779300163;', 1779300163);

-- --------------------------------------------------------

--
-- Struktur dari tabel `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `categories`
--

CREATE TABLE `categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `image` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `categories`
--

INSERT INTO `categories` (`id`, `image`, `name`, `slug`, `deleted_at`, `created_at`, `updated_at`) VALUES
(1, 'cities/01KS2J9FJG1FREDSR3QJ27BYVA.jpg', 'Hotel', 'hotel', NULL, '2026-05-20 04:28:16', '2026-05-20 04:28:16'),
(2, 'cities/01KS2JA0WZZAN2FFGYH6WW20GC.jpg', 'Kosan', 'kosan', NULL, '2026-05-20 04:28:34', '2026-05-20 04:28:34'),
(3, 'cities/01KS2JBBZFXEJ91V3SB3VY7W8G.jpg', 'Villa', 'villa', NULL, '2026-05-20 04:29:18', '2026-05-20 04:29:18');

-- --------------------------------------------------------

--
-- Struktur dari tabel `cities`
--

CREATE TABLE `cities` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `image` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `cities`
--

INSERT INTO `cities` (`id`, `image`, `name`, `slug`, `deleted_at`, `created_at`, `updated_at`) VALUES
(1, 'cities/01KS2HR3WB1CQW569APQRJ92AN.jpg', 'Jakarta', 'jakarta', NULL, '2026-05-20 04:18:47', '2026-05-20 04:18:47'),
(2, 'cities/01KS2HTGYJ5Y33SX2HYSHQ8QA5.png', 'Bogor', 'bogor', NULL, '2026-05-20 04:20:06', '2026-05-20 04:20:06'),
(3, 'cities/01KS2HWGYPS2PG36NXE2VE3TMC.png', 'Bandung', 'bandung', NULL, '2026-05-20 04:21:11', '2026-05-20 04:21:11');

-- --------------------------------------------------------

--
-- Struktur dari tabel `failed_jobs`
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
-- Struktur dari tabel `jobs`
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
(4, '2025_11_19_160003_create_categories_table', 1),
(5, '2025_11_19_160427_create_cities_table', 1),
(6, '2025_11_19_160441_create_boarding_houses_table', 1),
(7, '2025_11_19_160448_create_rooms_table', 1),
(8, '2025_11_19_160450_create_room_images_table', 1),
(9, '2025_11_19_160458_create_bonuses_table', 1),
(10, '2025_11_19_160459_create_transactions_table', 1),
(11, '2025_11_19_160510_create_testimonials_table', 1);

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
-- Struktur dari tabel `rooms`
--

CREATE TABLE `rooms` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `boarding_house_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `room_type` varchar(255) NOT NULL,
  `square_feet` int(11) NOT NULL,
  `capacity` int(11) NOT NULL,
  `price_per_month` int(11) NOT NULL,
  `is_available` tinyint(1) NOT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `rooms`
--

INSERT INTO `rooms` (`id`, `boarding_house_id`, `name`, `room_type`, `square_feet`, `capacity`, `price_per_month`, `is_available`, `deleted_at`, `created_at`, `updated_at`) VALUES
(1, 1, 'Deluxe King Room', 'Deluxe', 32, 2, 1500000, 1, NULL, '2026-05-19 23:00:00', '2026-05-20 05:02:08'),
(2, 2, 'Master Bedroom Suite', 'Suite', 45, 3, 2200000, 1, NULL, '2026-05-19 23:00:00', '2026-05-20 05:02:44'),
(3, 3, 'Kamar Standard Plus', 'Standard', 18, 1, 1200000, 1, NULL, '2026-05-19 23:00:00', '2026-05-20 05:03:03');

-- --------------------------------------------------------

--
-- Struktur dari tabel `room_images`
--

CREATE TABLE `room_images` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `room_id` bigint(20) UNSIGNED NOT NULL,
  `image` varchar(255) NOT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `room_images`
--

INSERT INTO `room_images` (`id`, `room_id`, `image`, `deleted_at`, `created_at`, `updated_at`) VALUES
(1, 1, 'rooms/01KS2KNH7J70GNBEWD441E451M.webp', NULL, '2026-05-20 04:52:19', '2026-05-20 04:52:19'),
(2, 2, 'rooms/01KS2KWDGKFQBVRP8EAYNKYMX4.jpg', NULL, '2026-05-20 04:56:05', '2026-05-20 04:56:05'),
(3, 3, 'rooms/01KS2M32PV86P66Z2D3HMM1DMJ.jpg', NULL, '2026-05-20 04:59:43', '2026-05-20 04:59:43'),
(4, 1, 'rooms/01KS2M7G923QKX7S602Q4EPVA6.jpg', NULL, '2026-05-20 05:02:08', '2026-05-20 05:02:08'),
(5, 2, 'rooms/01KS2M8KA02D5ZN51TCCYER19T.webp', NULL, '2026-05-20 05:02:44', '2026-05-20 05:02:44'),
(6, 3, 'rooms/01KS2M95MH7BXAZHGZ2WKXNQKY.jpg', NULL, '2026-05-20 05:03:03', '2026-05-20 05:03:03');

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
('KWe5yNr02ExpSMwNRpG70DGr2HKhyMoXqFQvDCvs', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'YTo3OntzOjY6Il90b2tlbiI7czo0MDoiT2JPVW5DUHhTMVVUODY5cTRxUGVQbktjdUg2ZFpESjdIZTB6RVRtYyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9rb3MvdGhlLXBpbm5hY2xlLWpha2FydGEtaG90ZWwiO3M6NToicm91dGUiO3M6ODoia29zLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX1zOjM6InVybCI7YTowOnt9czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6MTtzOjE3OiJwYXNzd29yZF9oYXNoX3dlYiI7czo2MDoiJDJ5JDEyJFNkZFhCTWR2YjNjYklTcGg2S2JZZ3VLdHg1WmU2ZlVCeFNPMkVLMDJSTjlmamF1dnhyS1V1IjtzOjg6ImZpbGFtZW50IjthOjA6e319', 1779300258);

-- --------------------------------------------------------

--
-- Struktur dari tabel `testimonials`
--

CREATE TABLE `testimonials` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `boarding_house_id` bigint(20) UNSIGNED NOT NULL,
  `photo` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `content` text NOT NULL,
  `rating` int(11) NOT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `testimonials`
--

INSERT INTO `testimonials` (`id`, `boarding_house_id`, `photo`, `name`, `content`, `rating`, `deleted_at`, `created_at`, `updated_at`) VALUES
(1, 1, 'testimonials/01KS38NMAN7S5RTMDZP29DZQPR.jpg', 'Raka Wibisono', 'Saya sudah cukup sering menginap di berbagai hotel Jakarta untuk keperluan bisnis, dan The Pinnacle benar-benar beda kelas. Kamarnya bersih, kasurnya nyaman, dan pelayanan front desk-nya ramah serta responsif. Gym-nya juga lengkap banget, bisa tetap olahraga meski lagi dinas luar kota. Pasti balik lagi.', 5, NULL, '2026-05-20 00:00:00', '2026-05-20 10:59:23'),
(2, 1, 'testimonials/01KS38P4C76ESSSPWHJMMTW41Z.jpg', 'Nadya Kusumawati', 'Kolam renang indoor-nya jadi favorit saya. Airnya bersih, suhu terjaga, dan tidak terlalu ramai jadi terasa privat. Lokasi hotelnya juga sangat strategis, dekat dengan stasiun dan pusat bisnis. Satu hal yang mungkin bisa ditingkatkan adalah waktu tunggu room service yang agak lama di jam makan malam, tapi overall pengalaman menginapnya sangat memuaskan.', 4, NULL, '2026-05-20 00:00:00', '2026-05-20 10:59:39'),
(3, 1, 'testimonials/01KS38PR5VCGVEWX9T2J3GHXPJ.webp', 'Bintang Pratama', 'Datang bersama istri untuk anniversary dan kami tidak kecewa sama sekali. Suasana hotelnya elegan tapi tidak terasa kaku. Kolam renang outdoor-nya dengan view gedung Jakarta di malam hari itu luar biasa indah. Harga yang dibayar benar-benar sebanding dengan fasilitas dan kenyamanan yang didapat. Highly recommended.', 5, NULL, '2026-05-20 00:00:00', '2026-05-20 10:59:59'),
(4, 2, 'testimonials/01KS38QCE5KTBJA17DD9YPYTS8.jpg', 'Sinta Rahayu', 'Villa-nya luar biasa! Udara Bogornya langsung berasa dari momen pertama masuk area villa. Kami sewa untuk acara gathering kantor 20 orang dan semuanya senang. Ruang karaoke VIP-nya jadi highlight malam pertama, sound system-nya kenceng dan lagunya lengkap. Kolam renangnya juga bersih dan segar banget di pagi hari. Recommended banget untuk acara keluarga atau kantor.', 5, NULL, '2026-05-20 00:00:00', '2026-05-20 11:00:20'),
(5, 2, 'testimonials/01KS38R393YW7XD4K3NEXB2B9M.jpg', 'Dimas Arfandi', 'Pemandangan dari villa ini tidak ada duanya. Hijau semua ke mana-mana, benar-benar menyegarkan mata setelah berbulan-bulan menatap layar di Jakarta. Karaoke keluarganya muat banyak orang dan seru banget. Saya hanya berharap ada pilihan sarapan yang lebih variatif, tapi untuk fasilitas rekreasi dan kenyamanan kamarnya sudah 10/10.', 4, NULL, '2026-05-20 00:00:00', '2026-05-20 11:00:44'),
(6, 2, 'testimonials/01KS38RTWWHP2TQRHNQQM4A6PK.webp', 'Fitri Anggraini', 'Sudah dua kali sewa Villa Hijau dan tidak pernah mengecewakan. Tempatnya terawat dengan sangat baik, pengelolanya juga responsif dan ramah ketika kami ada pertanyaan. Infinity pool dengan latar hutan pinus-nya itu estetik banget, foto-foto di sana hasilnya selalu bagus. Cocok banget buat staycation quality time bersama keluarga.', 5, NULL, '2026-05-20 00:00:00', '2026-05-20 11:01:08'),
(7, 3, 'testimonials/01KS38SFTACC3XYXD428K0Q6YE.jpg', 'Gilang Saputra', 'Sudah 6 bulan tinggal di sini dan tidak ada niatan pindah. Kamarnya bersih, WiFi-nya kenceng banget cocok buat kerja remote, dan pengelolaannya profesional. Yang paling saya suka adalah kolam renang rooftop-nya, jadi tempat favorit untuk relaksasi sore hari sambil menikmati view kota Bandung. Harganya juga sangat worth it untuk fasilitas sebagus ini.', 5, NULL, '2026-05-20 00:00:00', '2026-05-20 11:01:29'),
(8, 3, 'testimonials/01KS38SZCHMBTJMZ3307SD4V5E.webp', 'Ayu Lestari', 'Sebagai mahasiswa yang baru pertama kali kos di Bandung, saya sangat bersyukur menemukan tempat ini. Lokasinya dekat kampus dan banyak tempat makan, keamanannya juga terjamin dengan CCTV dan akses kartu. Kolam renang rooftop-nya bonus banget, tidak menyangka kos dengan harga segini bisa punya fasilitas seperti ini. Lingkungan penghuninya juga tenang dan kondusif untuk belajar.', 4, NULL, '2026-05-20 00:00:00', '2026-05-20 11:01:45');

-- --------------------------------------------------------

--
-- Struktur dari tabel `transactions`
--

CREATE TABLE `transactions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `code` varchar(255) NOT NULL,
  `boarding_house_id` bigint(20) UNSIGNED NOT NULL,
  `room_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `phone_number` varchar(255) NOT NULL,
  `payment_method` enum('down_payment','full_payment') DEFAULT NULL,
  `payment_status` varchar(255) DEFAULT NULL,
  `start_date` date NOT NULL,
  `duration` int(11) NOT NULL,
  `total_amount` int(11) DEFAULT NULL,
  `transaction_date` date NOT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'admin', 'admin@ngekos.com', NULL, '$2y$12$SddXBMdvb3cbISph6KbYguKtx5Ze6fUBxSO2EK02RN9fjauvxrKUu', 'YpKp7oTYXVFj3IivQUUFJttPoefZef2Ig6fEviOJihgYj9HlSbLi8IlQmWf6', '2026-05-20 04:17:24', '2026-05-20 04:17:24');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `boarding_houses`
--
ALTER TABLE `boarding_houses`
  ADD PRIMARY KEY (`id`),
  ADD KEY `boarding_houses_city_id_foreign` (`city_id`),
  ADD KEY `boarding_houses_category_id_foreign` (`category_id`);

--
-- Indeks untuk tabel `bonuses`
--
ALTER TABLE `bonuses`
  ADD PRIMARY KEY (`id`),
  ADD KEY `bonuses_boarding_house_id_foreign` (`boarding_house_id`);

--
-- Indeks untuk tabel `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`);

--
-- Indeks untuk tabel `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`);

--
-- Indeks untuk tabel `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `cities`
--
ALTER TABLE `cities`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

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
-- Indeks untuk tabel `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indeks untuk tabel `rooms`
--
ALTER TABLE `rooms`
  ADD PRIMARY KEY (`id`),
  ADD KEY `rooms_boarding_house_id_foreign` (`boarding_house_id`);

--
-- Indeks untuk tabel `room_images`
--
ALTER TABLE `room_images`
  ADD PRIMARY KEY (`id`),
  ADD KEY `room_images_room_id_foreign` (`room_id`);

--
-- Indeks untuk tabel `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indeks untuk tabel `testimonials`
--
ALTER TABLE `testimonials`
  ADD PRIMARY KEY (`id`),
  ADD KEY `testimonials_boarding_house_id_foreign` (`boarding_house_id`);

--
-- Indeks untuk tabel `transactions`
--
ALTER TABLE `transactions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `transactions_boarding_house_id_foreign` (`boarding_house_id`),
  ADD KEY `transactions_room_id_foreign` (`room_id`);

--
-- Indeks untuk tabel `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `boarding_houses`
--
ALTER TABLE `boarding_houses`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT untuk tabel `bonuses`
--
ALTER TABLE `bonuses`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT untuk tabel `categories`
--
ALTER TABLE `categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT untuk tabel `cities`
--
ALTER TABLE `cities`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT untuk tabel `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT untuk tabel `rooms`
--
ALTER TABLE `rooms`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT untuk tabel `room_images`
--
ALTER TABLE `room_images`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT untuk tabel `testimonials`
--
ALTER TABLE `testimonials`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT untuk tabel `transactions`
--
ALTER TABLE `transactions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=42;

--
-- AUTO_INCREMENT untuk tabel `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `boarding_houses`
--
ALTER TABLE `boarding_houses`
  ADD CONSTRAINT `boarding_houses_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `boarding_houses_city_id_foreign` FOREIGN KEY (`city_id`) REFERENCES `cities` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `bonuses`
--
ALTER TABLE `bonuses`
  ADD CONSTRAINT `bonuses_boarding_house_id_foreign` FOREIGN KEY (`boarding_house_id`) REFERENCES `boarding_houses` (`id`);

--
-- Ketidakleluasaan untuk tabel `rooms`
--
ALTER TABLE `rooms`
  ADD CONSTRAINT `rooms_boarding_house_id_foreign` FOREIGN KEY (`boarding_house_id`) REFERENCES `boarding_houses` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `room_images`
--
ALTER TABLE `room_images`
  ADD CONSTRAINT `room_images_room_id_foreign` FOREIGN KEY (`room_id`) REFERENCES `rooms` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `testimonials`
--
ALTER TABLE `testimonials`
  ADD CONSTRAINT `testimonials_boarding_house_id_foreign` FOREIGN KEY (`boarding_house_id`) REFERENCES `boarding_houses` (`id`);

--
-- Ketidakleluasaan untuk tabel `transactions`
--
ALTER TABLE `transactions`
  ADD CONSTRAINT `transactions_boarding_house_id_foreign` FOREIGN KEY (`boarding_house_id`) REFERENCES `boarding_houses` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `transactions_room_id_foreign` FOREIGN KEY (`room_id`) REFERENCES `rooms` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
