-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Jan 13, 2026 at 06:26 PM
-- Server version: 8.0.30
-- PHP Version: 8.1.10

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_ecommerce`
--

-- --------------------------------------------------------

--
-- Table structure for table `cart`
--

CREATE TABLE `cart` (
  `id` int NOT NULL,
  `user_id` int NOT NULL,
  `product_id` int NOT NULL,
  `quantity` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `cart`
--

INSERT INTO `cart` (`id`, `user_id`, `product_id`, `quantity`) VALUES
(3, 2, 18, 1);

-- --------------------------------------------------------

--
-- Table structure for table `product_items`
--

CREATE TABLE `product_items` (
  `id` int NOT NULL,
  `name` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `price` double NOT NULL,
  `promo` double NOT NULL,
  `description` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `images` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `stock` int NOT NULL,
  `vendors` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `category` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `product_items`
--

INSERT INTO `product_items` (`id`, `name`, `price`, `promo`, `description`, `images`, `stock`, `vendors`, `category`) VALUES
(1, 'Alat Pengusir Nyamuk Ultrasonic', 28500, 10500, 'Daya: 4 W \r\nVoltase: 250 V\r\nFrekuensi: 60 Hz', 'https://upload.jaknot.com/2023/11/images/products/975e54/original/anti-nyamuk-elektronik-ultrasonic-pest-repeller-chn-1.jpg', 10, 'Jakarta Notebook', 'Elektronik'),
(2, 'Alat Terapi Akupuntur Elektronik Pijat', 99000, 65000, 'Ukuran Layar : 43 Inch\r\nResolusi : 4K Ultra HD\r\nRefresh Rate : 60Hz Native\r\nBacklight : DLED direct Type\r\nPicture Processor : AI 4K Gen8', 'https://upload.jaknot.com/2022/09/images/products/29da62/original/health-herald-alat-terapi-akupuntur-elektronik-pijat-ems-4-pad-sy-d3.jpg', 20, 'Jakarta Notebook', 'Elektronik'),
(3, 'Hiken Digital Heat Gun Hot Blower', 91200, 76000, 'Nilai Tegangan: 220 V\r\nNilai Daya Keluaran: 450 W\r\nDiameter Bodi: 68 mm\r\nPanjang Total: 295 mm\r\nPanjang Kabel Daya: 135 cm', 'https://upload.jaknot.com/2025/07/images/products/9c795a/original/hiken-digital-heat-gun-hot-blower-with-lcd-control-220v-250w-hhlc25.png', 99, 'Jakarta Notebook', 'Elektronik'),
(4, 'IDEALIFE Electric Citrus Juicer IL-201CJ', 279000, 250000, 'Double Squeezing Cone\r\nStart/stop function by juicer cone\r\nClockwise and antiwiseclockwise Operation\r\nWith Jar Lock\r\nWattage : 40Watt', 'https://down-id.img.susercontent.com/file/id-11134207-7ra0u-mcuv0p1o9gyg23.webp', 200, 'Kucuu Official Store', 'Elektronik'),
(5, 'SEKAI Kipas Angin Meja', 399000, 365000, 'Ukuran Baling-baling: 15 cm 6 Inch\r\nKonsumsi Daya Speed: 20 watt\r\nTegangan Frekuensi: 220 V 50Hz\r\nVolume Angin: 198 (speed 1) dan 220 (speed 2) ', 'https://assets.bmdstatic.com/web/image?model=product.product&field=image_1024&id=302951&unique=6b75396', 90, 'Bhinneka', 'Elektronik'),
(6, 'Kipas Angin Tornado Besi 12 inch 3in1 2i', 90000, 78000, 'Baling\" Besi ukuran 18 in (45cm)\r\nBisa dipasang di dinding\r\nBisa di Meja\r\nBisa Berdiri (khusus 3in1) \r\nKetinggian bisa diatur (Khusus 3in1) (Tinggi ti', 'https://down-id.img.susercontent.com/file/id-11134207-8224x-mhblannkcc25ab.webp', 1000, 'Greywhite.Living', 'Elektronik'),
(7, 'Kaos Distro Ny Baju Oblong Pria', 27000, 25000, 'KAOS PRIA\r\nREAL PICT\r\nBAHAN KATUN/COTTON\r\nBAHAN HALUS DAN NYERAP KERINGAT\r\nJAHITAN RAPI', 'https://down-id.img.susercontent.com/file/id-11134207-7rbkc-masf4y7kjgqgbf@resize_w900_nl.webp', 300, 'Kaos Murah Official', 'Baju Pria'),
(8, 'Kaos Oblong Pria Garuda One', 30000, 26500, 'KAOS PRIA\r\nREAL PICT\r\nBAHAN KATUN COTTON\r\nBAHAN HALUS DAN NYERAP KERINGAT\r\nJAHITAN RAPI', 'https://down-id.img.susercontent.com/file/id-11134207-7r98x-ly4x1dj6qotc9b.webp', 70, 'Kaos Murah Official', 'Baju Pria'),
(9, 'AUZY DEEP Gaya Punk kaos pria wanita', 59000, 45000, 'Kaos berkualitas tinggi\r\n100% Cotton Combed 20s\r\nUnisex ( Untuk Cowok & Cewek)\r\nOversize Fit \r\nWarna tidak mudah pudar\r\nTidak mudah pudar atau kusut\r\n', 'https://down-id.img.susercontent.com/file/id-11134207-7ra0s-mb7k4nqo5elg0f.webp', 350, 'Auzy Official Store', 'Baju Pria'),
(10, 'Kaos Singlet Polosan Pria Baju Singlet', 21000, 15000, 'Kaos Singlet Tanktop Pria\r\nBahan Katun\r\nBahan Adem dan Nyaman\r\nDesign atau Motif dengan mengunakan Printing Dan di press', 'https://down-id.img.susercontent.com/file/id-11134207-7qula-lhg7eqg4ct84e2.webp', 999, 'Kaos Murah Official', 'Baju Pria'),
(11, 'AUZY Gaya jalanan trendi Cahaya dan baya', 50000, 35000, 'Kaos berkualitas tinggi\r\n100% Cotton Combed 20s\r\nUnisex ( Untuk Cowok & Cewek)\r\nOversize Fit \r\nWarna tidak mudah pudar\r\nTidak mudah pudar atau kusut\r\n', 'https://down-id.img.susercontent.com/file/id-11134207-8224q-mfuwdodxwjkc67.webp', 1000, 'Auzy Official Store', 'Baju Pria'),
(12, 'Kemeja Pria Lengan Pendek Premium', 80000, 72000, 'Ukuran Size\r\nM: 52 cm x 72 cm\r\nL: 53 cm x 73 cm\r\nXL: 55 cm x 75 cm', 'https://down-id.img.susercontent.com/file/id-11134207-7ra0g-mbp1ey9v1m6oec@resize_w450_nl.webp', 709, 'Mens_store', 'Baju Pria'),
(13, 'Bianka Top Muslim Vneck Blouse', 70000, 55000, 'Bahan    : Moscerpe', 'https://down-id.img.susercontent.com/file/id-11134207-8224y-mhsp3dprbwg1bf.webp', 108, 'hijabbandungoutfit', 'Baju Wanita'),
(14, 'Sweater blouse kerah V new arrival', 35700, 25500, 'Detail Product: rume blouse shirt\r\nType: blouse\r\nWarna: banyak pilihan warna\r\nMaterial: wafel spandex\r\nUkuran: allsiz', 'https://down-id.img.susercontent.com/file/id-11134207-7r98r-lxl5ccmi5eh653@resize_w450_nl.webp', 1000, 'adevaa.ID', 'Baju Wanita'),
(15, 'ORECCA - Ghea Top Tangan Pendek', 125000, 108000, 'regular:\r\nLD 92cm\r\nPanjang 59\r\n\r\nJumbo:\r\nLD 110cm\r\nPanjang 65cm\r\n\r\nbahan semi wool', 'https://down-id.img.susercontent.com/file/id-11134207-82250-mi5g8eg2c5c6bf.webp', 1231, 'Orecca Official Store', 'Baju Wanita'),
(16, 'RIOD AOER Kemeja lengan panjang bergaris', 73000, 67500, 'Dukungan Cod, Dukungan Kartu Kredit.\r\nPengiriman Jakarta, Anda Akan Menrima Pesanan dan Dalam 1-3 Hari\r\nMendukung Pertukaran Tujuh Hari\r\n\r\nika anda ti', 'https://down-id.img.susercontent.com/file/id-11134207-7ra0p-mdo1h1jkutzsa1.webp', 333, 'RIOD AOER Official Store', 'Baju Wanita'),
(17, 'Kemeja Kasual Desain Motif Bunga', 75000, 68400, 'Kain: poliester\r\nKeunggulan kain: Kekuatan tinggi dan kemampuan pemulihan elastis yangtinggi: kuat dan tahan cuaca', 'https://down-id.img.susercontent.com/file/id-11134207-7ra0m-mcd83u58qxxha4.webp', 561, 'Asaya Classic', 'Baju Wanita'),
(18, 'MALOVA Adelin Kemeja Batwing Wanita Leng', 110000, 87300, 'Material : Premium Linen\r\nBahan 100% katun yang halus dan bertekstur lembut\r\nSiluet boxy santai and relaxed\r\nMenampilkan kerah yang sedikit lebih besa', 'https://down-id.img.susercontent.com/file/id-11134207-7r98x-lw3zo6smjgr1f0.webp', 65, 'Malova Official Shop', 'Baju Wanita'),
(19, 'Sepatu Sneakers Pria Casual Anti Slip', 127000, 105000, 'Keunggulan Produk:\r\nAnti Slip dan Peredam Kejut\r\nSol karet anti-selip\r\nAnti Bau dan Sirkulasi Udara', 'https://down-id.img.susercontent.com/file/id-11134207-8224u-mhd3qm9ys26nf2.webp', 400, 'NBC Shoes Official Store', 'Sepatu Pria'),
(20, 'Sepatu Sneakers Pria Hitam', 35186, 28000, 'Fitur : Sol Berbahan Karet Jadi Terasa Empuk serta Nyaman Ketika Digunakan\r\nCocok Digunakan Untuk : Sekolah Kuliah Kerja dan Traveling.', 'https://down-id.img.susercontent.com/file/id-11134207-8224q-mio9htcfm9dzeb@resize_w450_nl.webp', 10000, 'SOLIDSHOES', 'Sepatu Pria'),
(21, 'Aeiso - Sepatu Sporty Casual Hitam Pria ', 350000, 288500, 'Size Char insol :\r\n38 - 24cm\r\n39 - 24,5cm\r\n40 - 25cm\r\n41 - 25,5cm\r\n42 - 26cm\r\n43 - 26,5cm\r\n44 - 27cm\r\n45 - 27,5cm\r\n46 - 28cm', 'https://down-id.img.susercontent.com/file/id-11134207-82251-mh1pmz8sucr11d.webp', 4000, 'Aeiso Official Store', 'Sepatu Pria'),
(22, 'Khamzo Sepatu Pria Sport Sneakers Sepatu', 108000, 99000, 'Sepatu Khamzo D06\r\nReady Size 39.40.41.42.43\r\nUpper Webbing Tebal dan Kuat \r\nInsole Karet Sponge Lentur & Nyaman ', 'https://down-id.img.susercontent.com/file/sg-11134201-23010-ki63j3o7igmvd8.webp', 650, 'Khamzo Official Shop', 'Sepatu Pria'),
(23, 'Sepatu Boots Casual Sepatu Sneakers', 154900, 120000, 'Material atas : Kulit Sintesis high quality\r\nMaterial bawah : Karet non-slip\r\nTinggi Sol : 4 hingga 5 cm', 'https://down-id.img.susercontent.com/file/sg-11134201-7rdvr-m1jjslgmyk669a.webp', 62, 'Sukiman Official', 'Sepatu Pria'),
(24, 'Sepatu Sneakers Running Pria', 169500, 138600, 'MEREK : NTS\r\nMaterial Kulit Sintetis Premium', 'https://down-id.img.susercontent.com/file/sg-11134201-822xj-mi8967p38nied4@resize_w450_nl.webp', 55, 'Pepas Goone', 'Sepatu Pria'),
(25, 'Sepatu Wanita Collin Tipe OL805-H', 85950, 63800, 'Nama Produk: Sepatu Collin Tipe OL805-H\r\nBahan: Rajut\r\nSol: Karet Non Slip\r\nWarna Tersedia: Abu Abu', 'https://down-id.img.susercontent.com/file/id-11134207-81ztf-mepvo6iz9zpi69@resize_w450_nl.webp', 311, 'Sepatu DNY Official Store', 'Sepatu Wanita'),
(26, 'COROLLA Bohemia Sepatu Wanita Hak Tinggi', 123000, 2300, 'Bahan atas: PU&Mesh fabric\r\nKemasan: Kotak sepatu cantik + tas serut non-woven (jika Anda membutuhkan tas hadiah, Anda dapat membelinya secara terpisa', 'https://down-id.img.susercontent.com/file/id-11134207-7ra0h-mdoi88rfaxjs37.webp', 1995, 'Corolla Official Store', 'Sepatu Wanita'),
(27, 'Sepatu DNY Sneakers Wanita Sepatu Peremp', 108000, 8000, 'Nama Produk : SP-375\r\n\r\nMaterial : PU Leather Berkualitas atau Sintesis Berkualitas\r\nMaterial Sol : Karet anti Slip\r\nKonsep  Produk : Stylish - Ringan', 'https://down-id.img.susercontent.com/file/id-11134207-8224v-mi106nshspa870.webp', 789, 'Sepatu DNY Official Store', 'Sepatu Wanita'),
(28, 'YOYOCOOL Twinkle Shoes Star / Sepatu Cas', 99800, 800, 'Nama Produk : Twinkle Shoes\r\nMaterial Sole: Karet Non Slip\r\n\r\nBerikut info untuk Chart size :\r\n\r\nSize 35 : 22 cm\r\nSize 36 : 22,5 cm\r\nSize 37 : 23 cm\r\n', 'https://down-id.img.susercontent.com/file/id-11134207-81ztc-mei5a8h6d5oi30.webp', 4563, 'Yoyo Cool Fashion', 'Sepatu Wanita'),
(29, 'Yuma Sepatu Sneakers Kekinian', 149000, 6000, 'Material : Hangat\r\nAman dan Nyaman', 'https://down-id.img.susercontent.com/file/sg-11134201-8260s-mjaynkm0kxs657.webp', 106, 'Dream Road Indonesia', 'Sepatu Wanita'),
(30, 'Flatshoes Wanita Korean Style Hitam', 105000, 5000, 'Material kulit sintetis glossy\r\nOutsole karet lentur anti licin \r\nWarna : Hitam', 'https://down-id.img.susercontent.com/file/id-11134207-8224w-mh8j58bwfls813.webp', 102, 'Double Star Shoes Shop', 'Sepatu Wanita');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int UNSIGNED NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `password`, `created_at`) VALUES
(1, 'Riper', 'riper@store.com', '25d55ad283aa400af464c76d713c07ad', '2026-01-11 19:57:04'),
(2, 'Hilmi Muhammad Faiz', 'hilmimuhammadfaiz@gmail.com', '25d55ad283aa400af464c76d713c07ad', '2026-01-13 17:31:18');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `cart`
--
ALTER TABLE `cart`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `product_items`
--
ALTER TABLE `product_items`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `cart`
--
ALTER TABLE `cart`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `product_items`
--
ALTER TABLE `product_items`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
