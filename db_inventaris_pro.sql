-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jan 02, 2026 at 09:01 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_inventaris_pro`
--

-- --------------------------------------------------------

--
-- Table structure for table `tabel_barang`
--

CREATE TABLE `tabel_barang` (
  `kode_barang` varchar(10) NOT NULL,
  `nama_barang` varchar(100) NOT NULL,
  `id_kategori` int(11) DEFAULT NULL,
  `id_merk` int(11) DEFAULT NULL,
  `id_lokasi` int(11) DEFAULT NULL,
  `stok` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tabel_barang`
--

INSERT INTO `tabel_barang` (`kode_barang`, `nama_barang`, `id_kategori`, `id_merk`, `id_lokasi`, `stok`) VALUES
('BRG001', 'Laptop Samsung Galaxy Book', 1, 1, 4, 10),
('BRG002', 'Meja Kerja Minimalis', 2, 2, 3, 12),
('BRG003', 'AC Split 1/2 PK', 1, 3, 1, 8),
('BRG004', 'Spidol Whiteboard Hitam', 3, 4, 4, 50),
('BRG005', 'Kulkas 2 Pintu Inverter', 1, 6, 1, 3),
('BRG006', 'Kursi Kantor Ergonomis', 2, 2, 3, 20),
('BRG007', 'Smart TV LED 43 Inch', 1, 3, 2, 7),
('BRG008', 'Lemari Arsip Besi', 2, 2, 1, 4),
('BRG009', 'Pulpen Gel 0.5mm Biru', 3, 5, 4, 100),
('BRG010', 'Mesin Cuci Front Loading', 1, 1, 2, 3);

-- --------------------------------------------------------

--
-- Table structure for table `tabel_kategori`
--

CREATE TABLE `tabel_kategori` (
  `id_kategori` int(11) NOT NULL,
  `nama_kategori` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tabel_kategori`
--

INSERT INTO `tabel_kategori` (`id_kategori`, `nama_kategori`) VALUES
(1, 'Elektronik'),
(2, 'Furniture'),
(3, 'ATK'),
(4, 'Peralatan Rumah');

-- --------------------------------------------------------

--
-- Table structure for table `tabel_lokasi`
--

CREATE TABLE `tabel_lokasi` (
  `id_lokasi` int(11) NOT NULL,
  `nama_lokasi` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tabel_lokasi`
--

INSERT INTO `tabel_lokasi` (`id_lokasi`, `nama_lokasi`) VALUES
(1, 'Gudang Utama'),
(2, 'Gudang Belakang'),
(3, 'Lantai 1'),
(4, 'Ruang Admin');

-- --------------------------------------------------------

--
-- Table structure for table `tabel_merk`
--

CREATE TABLE `tabel_merk` (
  `id_merk` int(11) NOT NULL,
  `nama_merk` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tabel_merk`
--

INSERT INTO `tabel_merk` (`id_merk`, `nama_merk`) VALUES
(1, 'Samsung'),
(2, 'IKEA'),
(3, 'Polytron'),
(4, 'Snowman'),
(5, 'Kenko'),
(6, 'Sharp');

-- --------------------------------------------------------

--
-- Table structure for table `tabel_transaksi`
--

CREATE TABLE `tabel_transaksi` (
  `no_transaksi` varchar(20) NOT NULL,
  `tanggal` date NOT NULL,
  `kode_barang` varchar(10) DEFAULT NULL,
  `jumlah_masuk` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tabel_transaksi`
--

INSERT INTO `tabel_transaksi` (`no_transaksi`, `tanggal`, `kode_barang`, `jumlah_masuk`) VALUES
('TRX221225001', '2025-12-22', 'BRG001', 8),
('TRX221225002', '2025-12-22', 'BRG010', 1);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `tabel_barang`
--
ALTER TABLE `tabel_barang`
  ADD PRIMARY KEY (`kode_barang`),
  ADD KEY `id_kategori` (`id_kategori`),
  ADD KEY `id_merk` (`id_merk`),
  ADD KEY `id_lokasi` (`id_lokasi`);

--
-- Indexes for table `tabel_kategori`
--
ALTER TABLE `tabel_kategori`
  ADD PRIMARY KEY (`id_kategori`);

--
-- Indexes for table `tabel_lokasi`
--
ALTER TABLE `tabel_lokasi`
  ADD PRIMARY KEY (`id_lokasi`);

--
-- Indexes for table `tabel_merk`
--
ALTER TABLE `tabel_merk`
  ADD PRIMARY KEY (`id_merk`);

--
-- Indexes for table `tabel_transaksi`
--
ALTER TABLE `tabel_transaksi`
  ADD PRIMARY KEY (`no_transaksi`),
  ADD KEY `kode_barang` (`kode_barang`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `tabel_kategori`
--
ALTER TABLE `tabel_kategori`
  MODIFY `id_kategori` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `tabel_lokasi`
--
ALTER TABLE `tabel_lokasi`
  MODIFY `id_lokasi` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `tabel_merk`
--
ALTER TABLE `tabel_merk`
  MODIFY `id_merk` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `tabel_barang`
--
ALTER TABLE `tabel_barang`
  ADD CONSTRAINT `tabel_barang_ibfk_1` FOREIGN KEY (`id_kategori`) REFERENCES `tabel_kategori` (`id_kategori`),
  ADD CONSTRAINT `tabel_barang_ibfk_2` FOREIGN KEY (`id_merk`) REFERENCES `tabel_merk` (`id_merk`),
  ADD CONSTRAINT `tabel_barang_ibfk_3` FOREIGN KEY (`id_lokasi`) REFERENCES `tabel_lokasi` (`id_lokasi`);

--
-- Constraints for table `tabel_transaksi`
--
ALTER TABLE `tabel_transaksi`
  ADD CONSTRAINT `tabel_transaksi_ibfk_1` FOREIGN KEY (`kode_barang`) REFERENCES `tabel_barang` (`kode_barang`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
