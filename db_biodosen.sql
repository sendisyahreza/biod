-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jan 02, 2026 at 11:56 PM
-- Server version: 10.4.28-MariaDB
-- PHP Version: 8.2.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_biodosen`
--

-- --------------------------------------------------------

--
-- Table structure for table `buku`
--

CREATE TABLE `buku` (
  `id` int(11) NOT NULL,
  `id_profil` int(11) DEFAULT NULL,
  `judul` varchar(255) DEFAULT NULL,
  `penerbit` varchar(100) DEFAULT NULL,
  `tahun` year(4) DEFAULT NULL,
  `isbn` varchar(50) DEFAULT NULL,
  `link` varchar(255) DEFAULT NULL,
  `deskripsi` text DEFAULT NULL,
  `cover` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `buku`
--

INSERT INTO `buku` (`id`, `id_profil`, `judul`, `penerbit`, `tahun`, `isbn`, `link`, `deskripsi`, `cover`, `created_at`) VALUES
(1, NULL, 'perjalanan ini', 'berbarber', '2001', '123321123321', 'file_1767377302160.pdf', 'mimpi adalah kunci', 'cover_1767385327520.png', '2026-01-02 18:08:22'),
(2, NULL, 'ss', 'koko', '2025', '111111111', 'file_1767377361536.pdf', 'kossoskoskoks', 'cover_1767377361536.jpg', '2026-01-02 18:09:21');

-- --------------------------------------------------------

--
-- Table structure for table `copyright`
--

CREATE TABLE `copyright` (
  `id` int(11) NOT NULL,
  `id_profil` int(11) DEFAULT NULL,
  `judul` varchar(255) DEFAULT NULL,
  `nomor_pendaftaran` varchar(100) DEFAULT NULL,
  `tahun` year(4) DEFAULT NULL,
  `link` varchar(255) DEFAULT NULL,
  `deskripsi` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `copyright`
--

INSERT INTO `copyright` (`id`, `id_profil`, `judul`, `nomor_pendaftaran`, `tahun`, `link`, `deskripsi`, `created_at`) VALUES
(1, NULL, 'haki', '2233444444', '2006', '/uploads/copyrights/copyright_1767392208998_sg7iof.jpg', 'haki room desain', '2026-01-02 22:16:49');

-- --------------------------------------------------------

--
-- Table structure for table `experience`
--

CREATE TABLE `experience` (
  `id` int(11) NOT NULL,
  `id_profil` int(11) DEFAULT NULL,
  `kategori` enum('Speaker','Reviewer','Professional') DEFAULT NULL,
  `judul` varchar(255) DEFAULT NULL,
  `instansi` varchar(100) DEFAULT NULL,
  `tahun` year(4) DEFAULT NULL,
  `deskripsi` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `experience`
--

INSERT INTO `experience` (`id`, `id_profil`, `kategori`, `judul`, `instansi`, `tahun`, `deskripsi`, `created_at`) VALUES
(1, NULL, 'Professional', 'memancing', 'ui', '2026', 'mancing keributan bersama teman', '2026-01-02 19:34:53'),
(2, NULL, 'Speaker', 'kayang sambil mancing', 'unieropa', '2026', 'suiii', '2026-01-02 20:28:58');

-- --------------------------------------------------------

--
-- Table structure for table `home_content`
--

CREATE TABLE `home_content` (
  `id` int(11) NOT NULL,
  `judul` varchar(100) DEFAULT NULL,
  `isi` text DEFAULT NULL,
  `foto` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `penelitian`
--

CREATE TABLE `penelitian` (
  `id` int(11) NOT NULL,
  `id_profil` int(11) DEFAULT NULL,
  `judul` varchar(255) DEFAULT NULL,
  `tahun` year(4) DEFAULT NULL,
  `bidang` varchar(100) DEFAULT NULL,
  `deskripsi` text DEFAULT NULL,
  `file_laporan` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `penelitian`
--

INSERT INTO `penelitian` (`id`, `id_profil`, `judul`, `tahun`, `bidang`, `deskripsi`, `file_laporan`, `created_at`) VALUES
(1, NULL, 's', '2026', 's', 'as', 'https://www.google.com/webhp?hl=id&sa=X&ved=0ahUKEwj13_Div-2RAxU2XmwGHQdcJUoQPAgJ', '2026-01-02 20:50:42');

-- --------------------------------------------------------

--
-- Table structure for table `pengabdian`
--

CREATE TABLE `pengabdian` (
  `id` int(11) NOT NULL,
  `id_profil` int(11) DEFAULT NULL,
  `judul` varchar(255) DEFAULT NULL,
  `lokasi` varchar(100) DEFAULT NULL,
  `tahun` year(4) DEFAULT NULL,
  `deskripsi` text DEFAULT NULL,
  `foto_kegiatan` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pengabdian`
--

INSERT INTO `pengabdian` (`id`, `id_profil`, `judul`, `lokasi`, `tahun`, `deskripsi`, `foto_kegiatan`, `created_at`) VALUES
(1, NULL, 'kkn desa penariiiii', 'alun alun pwt', '2022', 'nyabuti suket', 'https://www.google.com/search?q=enzo+maresca&sca_esv=cea07bd29ebaa7bd&hl=id&source=hp&ei=3y5Yac3pIbGe4-EP9-3O4AQ&iflsig=AOw8s4IAAAAAaVg876NKH6e_Br3cTmwoSDW3l4niQwKb&gs_ssp=eJzj4tTP1TdIMco2MTRg9OJJzavKV8hNLEotTk4EAFqYB7Q&oq=&gs_lp=Egdnd3Mtd2l6IgAqAggBMgoQA', '2026-01-02 21:19:33');

-- --------------------------------------------------------

--
-- Table structure for table `profil_dosen`
--

CREATE TABLE `profil_dosen` (
  `id_profil` int(11) NOT NULL,
  `id_user` int(11) DEFAULT NULL,
  `nama` varchar(100) DEFAULT NULL,
  `nidn` varchar(20) DEFAULT NULL,
  `jabatan` varchar(50) DEFAULT NULL,
  `fakultas` varchar(100) DEFAULT NULL,
  `prodi` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `telepon` varchar(20) DEFAULT NULL,
  `alamat` varchar(255) DEFAULT NULL,
  `pendidikan_terakhir` varchar(100) DEFAULT NULL,
  `universitas` varchar(100) DEFAULT NULL,
  `tahun_lulus` year(4) DEFAULT NULL,
  `deskripsi` text DEFAULT NULL,
  `foto` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `profil_dosen`
--

INSERT INTO `profil_dosen` (`id_profil`, `id_user`, `nama`, `nidn`, `jabatan`, `fakultas`, `prodi`, `email`, `telepon`, `alamat`, `pendidikan_terakhir`, `universitas`, `tahun_lulus`, `deskripsi`, `foto`, `created_at`, `updated_at`) VALUES
(5, NULL, 'ndaru', '123321', 'sdasd', 'dedasd', 'informatika', 'nd999@gmail.com', '0123123123', 'jalanstafssw', 'sd sederajat', 'ss', '2021', 'fasffs', NULL, '2025-12-26 09:10:34', '2025-12-26 09:10:34'),
(6, NULL, 'sdaaaaa', '22224421', 'asdasdasdsa', 'ffffffffffffffffff', 'informatika', 'ssss@gmail.com', '0123123123', 'jalanstafsswa', 'sd sederajat', 'ssff', '2021', 'fasffs', NULL, '2025-12-26 09:11:20', '2025-12-26 09:11:20');

-- --------------------------------------------------------

--
-- Table structure for table `publikasi`
--

CREATE TABLE `publikasi` (
  `id` int(11) NOT NULL,
  `id_profil` int(11) DEFAULT NULL,
  `judul` varchar(255) DEFAULT NULL,
  `tahun` year(4) DEFAULT NULL,
  `jenis` enum('Journal','Conference') DEFAULT NULL,
  `link` varchar(255) DEFAULT NULL,
  `deskripsi` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `publikasi`
--

INSERT INTO `publikasi` (`id`, `id_profil`, `judul`, `tahun`, `jenis`, `link`, `deskripsi`, `created_at`) VALUES
(4, NULL, 'Keberadaan dan Karakteristik Habitat Lutung Jawa (Trachypithecus auratus) serta Surili (Presbytis comata) di Hutan Sekunder Gunung Tilu Kuningan Jawa Barat: The Existence and Characteristics of The Habitat of the Javan Langur (Trachypithecus auratus) and ', '2025', 'Journal', 'https://www.researchgate.net/publication/396493990_Keberadaan_dan_Karakteristik_Habitat_Lutung_Jawa_Trachypithecus_auratus_serta_Surili_Presbytis_comata_di_Hutan_Sekunder_Gunung_Tilu_Kuningan_Jawa_Barat_The_Existence_and_Characteristics_of_The_Habitat/lin', 'This study aims to determine the existence and characteristics of the habitat of two protected primates, namely Trachipithecus auratus and Presbytis comata, in the secondary forest of Mount Tilu, Kuningan Regency, West Java. Both species are found in both conservation and non-conservation areas in Indonesia. The methods used include line transects to estimate vegetation and sample plots for vegetation structure analysis. The results of the study recorded 227 individuals of T. auratus divided into 21 groups with an average of 10.8 individuals per group and a density of 1.79 individuals/ha. Meanwhile, there were 77 individuals of P. comata in 14 groups with an average of 7.1 individuals per group and a density of 0.63 individuals/ha. The dominant habitat consists of tundun plants (Harpalia cupanoides Roxb) at the pole level and kijungil (Celtis tetrandra Roxb) at the tree level. T. auratus tends to be abundant at an altitude of 600 m above sea level, while P. comata at an altitude of 900 m above sea level. Both were found more on steep slopes with a distance from the forest edge of 500–600 meters for T. auratus and 50–75 meters and 125–150 meters for P. comata. This finding is important to support conservation efforts outside protected areas', '2025-12-26 09:00:02'),
(6, NULL, 'CARA', '2026', 'Conference', 'https://www.bing.com/search?q=shopify&form=ANNTH1&refig=6957bcfa6a864c44a7747229df66f941&pc=U531&pq=s&pqlth=1&assgl=7&sgcn=shopify&qs=MB&sgtpv=FT&smvpcn=0&swbcn=10&sctcn=0&sc=10-1&sp=3&ghc=1&cvid=6957bcfa6a864c44a7747229df66f941&clckatsg=1&hsmssg=0', 'a', '2026-01-02 17:51:17');

-- --------------------------------------------------------

--
-- Table structure for table `user_login`
--

CREATE TABLE `user_login` (
  `id_user` int(11) NOT NULL,
  `namalengkap` varchar(255) DEFAULT NULL,
  `username` varchar(50) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user_login`
--

INSERT INTO `user_login` (`id_user`, `namalengkap`, `username`, `password`, `created_at`, `updated_at`) VALUES
(1, 'nadia hutabarat', 'nadia', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '2025-11-06 09:25:49', '2025-11-06 09:25:49');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `buku`
--
ALTER TABLE `buku`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_buku_profil` (`id_profil`);

--
-- Indexes for table `copyright`
--
ALTER TABLE `copyright`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_copy_profil` (`id_profil`);

--
-- Indexes for table `experience`
--
ALTER TABLE `experience`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_exp_profil` (`id_profil`);

--
-- Indexes for table `home_content`
--
ALTER TABLE `home_content`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `penelitian`
--
ALTER TABLE `penelitian`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_penel_profil` (`id_profil`);

--
-- Indexes for table `pengabdian`
--
ALTER TABLE `pengabdian`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_peng_profil` (`id_profil`);

--
-- Indexes for table `profil_dosen`
--
ALTER TABLE `profil_dosen`
  ADD PRIMARY KEY (`id_profil`),
  ADD KEY `fk_profil_user` (`id_user`);

--
-- Indexes for table `publikasi`
--
ALTER TABLE `publikasi`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_pub_profil` (`id_profil`);

--
-- Indexes for table `user_login`
--
ALTER TABLE `user_login`
  ADD PRIMARY KEY (`id_user`),
  ADD UNIQUE KEY `username` (`username`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `buku`
--
ALTER TABLE `buku`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `copyright`
--
ALTER TABLE `copyright`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `experience`
--
ALTER TABLE `experience`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `home_content`
--
ALTER TABLE `home_content`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `penelitian`
--
ALTER TABLE `penelitian`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `pengabdian`
--
ALTER TABLE `pengabdian`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `profil_dosen`
--
ALTER TABLE `profil_dosen`
  MODIFY `id_profil` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `publikasi`
--
ALTER TABLE `publikasi`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `user_login`
--
ALTER TABLE `user_login`
  MODIFY `id_user` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `buku`
--
ALTER TABLE `buku`
  ADD CONSTRAINT `fk_buku_profil` FOREIGN KEY (`id_profil`) REFERENCES `profil_dosen` (`id_profil`) ON DELETE CASCADE;

--
-- Constraints for table `copyright`
--
ALTER TABLE `copyright`
  ADD CONSTRAINT `fk_copy_profil` FOREIGN KEY (`id_profil`) REFERENCES `profil_dosen` (`id_profil`) ON DELETE CASCADE;

--
-- Constraints for table `experience`
--
ALTER TABLE `experience`
  ADD CONSTRAINT `fk_exp_profil` FOREIGN KEY (`id_profil`) REFERENCES `profil_dosen` (`id_profil`) ON DELETE CASCADE;

--
-- Constraints for table `penelitian`
--
ALTER TABLE `penelitian`
  ADD CONSTRAINT `fk_penel_profil` FOREIGN KEY (`id_profil`) REFERENCES `profil_dosen` (`id_profil`) ON DELETE CASCADE;

--
-- Constraints for table `pengabdian`
--
ALTER TABLE `pengabdian`
  ADD CONSTRAINT `fk_peng_profil` FOREIGN KEY (`id_profil`) REFERENCES `profil_dosen` (`id_profil`) ON DELETE CASCADE;

--
-- Constraints for table `profil_dosen`
--
ALTER TABLE `profil_dosen`
  ADD CONSTRAINT `fk_profil_user` FOREIGN KEY (`id_user`) REFERENCES `user_login` (`id_user`) ON DELETE CASCADE;

--
-- Constraints for table `publikasi`
--
ALTER TABLE `publikasi`
  ADD CONSTRAINT `fk_pub_profil` FOREIGN KEY (`id_profil`) REFERENCES `profil_dosen` (`id_profil`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
