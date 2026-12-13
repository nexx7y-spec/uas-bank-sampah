-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Dec 13, 2026 at 12:52 PM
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
-- Database: `uas_bank_sampah`
--

-- --------------------------------------------------------

--
-- Table structure for table `tbl_jenis_sampah`
--

CREATE TABLE `tbl_jenis_sampah` (
  `id_jenis` int NOT NULL,
  `nama_jenis` varchar(30) NOT NULL,
  `kategori` varchar(10) NOT NULL,
  `harga_per_kg` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `tbl_jenis_sampah`
--

INSERT INTO `tbl_jenis_sampah` (`id_jenis`, `nama_jenis`, `kategori`, `harga_per_kg`) VALUES
(1, 'Sisa Sayur', 'Organik', '500.00'),
(2, 'Daun Kering', 'Organik', '300.00'),
(3, 'Botol Plastik', 'Anorganik', '3000.00'),
(4, 'Kardus', 'Anorganik', '2000.00'),
(5, 'Kaleng', 'Anorganik', '5000.00');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_nasabah`
--

CREATE TABLE `tbl_nasabah` (
  `id_nasabah` int NOT NULL,
  `id_user` int DEFAULT NULL,
  `nama_nasabah` varchar(30) NOT NULL,
  `alamat` varchar(50) NOT NULL,
  `telepon` varchar(20) NOT NULL,
  `saldo` decimal(12,2) NOT NULL DEFAULT '0.00'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `tbl_nasabah`
--

INSERT INTO `tbl_nasabah` (`id_nasabah`, `id_user`, `nama_nasabah`, `alamat`, `telepon`, `saldo`) VALUES
(1, 2, 'Budi Santoso', 'Jl. Merdeka No. 1', '081234567890', '0.00'),
(2, NULL, 'Siti Aminah', 'Jl. Mawar No. 5', '082345678901', '0.00'),
(3, NULL, 'Andi Wijaya', 'Jl. Melati No. 9', '083456789012', '0.00');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_setoran`
--

CREATE TABLE `tbl_setoran` (
  `id_setoran` int NOT NULL,
  `id_nasabah` int NOT NULL,
  `id_jenis` int NOT NULL,
  `berat_kg` decimal(10,2) NOT NULL,
  `total_nilai` decimal(12,2) NOT NULL,
  `tanggal` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tbl_user`
--

CREATE TABLE `tbl_user` (
  `id_user` int NOT NULL,
  `username` varchar(30) NOT NULL,
  `password` varchar(30) NOT NULL,
  `role` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `tbl_user`
--

INSERT INTO `tbl_user` (`id_user`, `username`, `password`, `role`) VALUES
(1, 'admin', 'admin123', 'admin'),
(2, 'budi', 'budi123', 'user');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `tbl_jenis_sampah`
--
ALTER TABLE `tbl_jenis_sampah`
  ADD PRIMARY KEY (`id_jenis`);

--
-- Indexes for table `tbl_nasabah`
--
ALTER TABLE `tbl_nasabah`
  ADD PRIMARY KEY (`id_nasabah`),
  ADD KEY `id_user` (`id_user`);

--
-- Indexes for table `tbl_setoran`
--
ALTER TABLE `tbl_setoran`
  ADD PRIMARY KEY (`id_setoran`),
  ADD KEY `id_nasabah` (`id_nasabah`),
  ADD KEY `id_jenis` (`id_jenis`);

--
-- Indexes for table `tbl_user`
--
ALTER TABLE `tbl_user`
  ADD PRIMARY KEY (`id_user`),
  ADD UNIQUE KEY `username` (`username`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `tbl_jenis_sampah`
--
ALTER TABLE `tbl_jenis_sampah`
  MODIFY `id_jenis` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `tbl_nasabah`
--
ALTER TABLE `tbl_nasabah`
  MODIFY `id_nasabah` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `tbl_setoran`
--
ALTER TABLE `tbl_setoran`
  MODIFY `id_setoran` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tbl_user`
--
ALTER TABLE `tbl_user`
  MODIFY `id_user` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `tbl_nasabah`
--
ALTER TABLE `tbl_nasabah`
  ADD CONSTRAINT `tbl_nasabah_ibfk_1` FOREIGN KEY (`id_user`) REFERENCES `tbl_user` (`id_user`);

--
-- Constraints for table `tbl_setoran`
--
ALTER TABLE `tbl_setoran`
  ADD CONSTRAINT `tbl_setoran_ibfk_1` FOREIGN KEY (`id_nasabah`) REFERENCES `tbl_nasabah` (`id_nasabah`),
  ADD CONSTRAINT `tbl_setoran_ibfk_2` FOREIGN KEY (`id_jenis`) REFERENCES `tbl_jenis_sampah` (`id_jenis`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
