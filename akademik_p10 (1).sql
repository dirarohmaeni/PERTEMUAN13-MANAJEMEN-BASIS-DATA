-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 10, 2026 at 06:25 PM
-- Server version: 10.11.16-MariaDB
-- PHP Version: 8.3.36

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `akademik_p10`
--

-- --------------------------------------------------------

--
-- Table structure for table `krs`
--

CREATE TABLE `krs` (
  `nim` varchar(20) NOT NULL,
  `kode_mk` varchar(10) NOT NULL,
  `periode` varchar(20) NOT NULL,
  `nilai` enum('A','B','C','D','E') DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `krs`
--

INSERT INTO `krs` (`nim`, `kode_mk`, `periode`, `nilai`) VALUES
('26001', 'BD01', '2026-Ganjil', NULL),
('26002', 'PW01', '2026-Ganjil', NULL),
('P1201', 'P12BD', '2026-Ganjil', 'A'),
('P1201', 'P12PW', '2026-Ganjil', NULL),
('P1202', 'P12BD', '2026-Ganjil', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `mahasiswa`
--

CREATE TABLE `mahasiswa` (
  `nim` varchar(20) NOT NULL,
  `nama_mahasiswa` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `mahasiswa`
--

INSERT INTO `mahasiswa` (`nim`, `nama_mahasiswa`) VALUES
('26001', 'Andi'),
('26002', 'Siti'),
('P1201', 'Andi Putra'),
('P1202', 'Siti Aminah'),
('P1203', 'Budi Santoso');

-- --------------------------------------------------------

--
-- Table structure for table `mata_kuliah`
--

CREATE TABLE `mata_kuliah` (
  `kode_mk` varchar(10) NOT NULL,
  `nama_mk` varchar(100) NOT NULL,
  `sks` tinyint(3) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `mata_kuliah`
--

INSERT INTO `mata_kuliah` (`kode_mk`, `nama_mk`, `sks`) VALUES
('BD01', 'Basis Data', 3),
('P12BD', 'Basis Data', 3),
('P12PW', 'Pemrograman Web', 3),
('PW01', 'Pemrograman Web', 3);

-- --------------------------------------------------------

--
-- Stand-in structure for view `v_detail_krs`
-- (See below for the actual view)
--
CREATE TABLE `v_detail_krs` (
`nim` varchar(20)
,`nama_mahasiswa` varchar(100)
,`kode_mk` varchar(10)
,`nama_mk` varchar(100)
,`sks` tinyint(3) unsigned
,`periode` varchar(20)
,`nilai` enum('A','B','C','D','E')
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `v_rekap_krs`
-- (See below for the actual view)
--
CREATE TABLE `v_rekap_krs` (
`nim` varchar(20)
,`nama_mahasiswa` varchar(100)
,`jumlah_mk` bigint(21)
,`total_sks` decimal(25,0)
);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `krs`
--
ALTER TABLE `krs`
  ADD PRIMARY KEY (`nim`,`kode_mk`,`periode`),
  ADD KEY `fk_krs_mk` (`kode_mk`);

--
-- Indexes for table `mahasiswa`
--
ALTER TABLE `mahasiswa`
  ADD PRIMARY KEY (`nim`);

--
-- Indexes for table `mata_kuliah`
--
ALTER TABLE `mata_kuliah`
  ADD PRIMARY KEY (`kode_mk`);

-- --------------------------------------------------------

--
-- Structure for view `v_detail_krs`
--
DROP TABLE IF EXISTS `v_detail_krs`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_detail_krs`  AS SELECT `k`.`nim` AS `nim`, `m`.`nama_mahasiswa` AS `nama_mahasiswa`, `k`.`kode_mk` AS `kode_mk`, `mk`.`nama_mk` AS `nama_mk`, `mk`.`sks` AS `sks`, `k`.`periode` AS `periode`, `k`.`nilai` AS `nilai` FROM ((`krs` `k` join `mahasiswa` `m` on(`m`.`nim` = `k`.`nim`)) join `mata_kuliah` `mk` on(`mk`.`kode_mk` = `k`.`kode_mk`)) ;

-- --------------------------------------------------------

--
-- Structure for view `v_rekap_krs`
--
DROP TABLE IF EXISTS `v_rekap_krs`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_rekap_krs`  AS SELECT `m`.`nim` AS `nim`, `m`.`nama_mahasiswa` AS `nama_mahasiswa`, count(`k`.`kode_mk`) AS `jumlah_mk`, coalesce(sum(`mk`.`sks`),0) AS `total_sks` FROM ((`mahasiswa` `m` left join `krs` `k` on(`k`.`nim` = `m`.`nim`)) left join `mata_kuliah` `mk` on(`mk`.`kode_mk` = `k`.`kode_mk`)) GROUP BY `m`.`nim`, `m`.`nama_mahasiswa` ;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `krs`
--
ALTER TABLE `krs`
  ADD CONSTRAINT `fk_krs_mahasiswa` FOREIGN KEY (`nim`) REFERENCES `mahasiswa` (`nim`),
  ADD CONSTRAINT `fk_krs_mk` FOREIGN KEY (`kode_mk`) REFERENCES `mata_kuliah` (`kode_mk`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
