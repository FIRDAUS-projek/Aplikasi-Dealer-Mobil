-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 04 Feb 2026 pada 13.02
-- Versi server: 10.4.32-MariaDB
-- Versi PHP: 8.1.25

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `dealer_mobil`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `mobil`
--

CREATE TABLE `mobil` (
  `id` int(20) NOT NULL,
  `merek` varchar(40) NOT NULL,
  `model` varchar(40) NOT NULL,
  `tahun` int(10) NOT NULL,
  `harga` int(15) NOT NULL,
  `warna` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `mobil`
--

INSERT INTO `mobil` (`id`, `merek`, `model`, `tahun`, `harga`, `warna`) VALUES
(1, 'Toyota', 'Avanza', 2023, 20000000, 'Putih'),
(2, 'Honda', 'JAZZ', 2016, 30000000, 'kuning'),
(3, 'Daihatshu', 'alya', 2017, 50000000, 'merah'),
(4, 'Suzuki', 'Rivo', 2015, 30000000, 'merah'),
(5, 'Daihatshu', 'Xenia', 2003, 20000000, 'putih'),
(6, 'Daihatshu', 'Terios', 2006, 5000000, 'putih'),
(7, 'Mitsubisi', 'EXPANDER', 2019, 25000000, 'silver'),
(8, 'Suzuki', 'Ertiga Haybrit', 2020, 400000000, 'silver');

-- --------------------------------------------------------

--
-- Struktur dari tabel `pembeli`
--

CREATE TABLE `pembeli` (
  `IdPlg` int(15) NOT NULL,
  `nama` varchar(20) NOT NULL,
  `alamat` varchar(25) NOT NULL,
  `nohp` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `pembeli`
--

INSERT INTO `pembeli` (`IdPlg`, `nama`, `alamat`, `nohp`) VALUES
(1, 'ayu', 'Jl. Veteran No. 15, Malan', '378'),
(2, 'dio', 'Jl.Gajah Mada ', '234'),
(3, 'agung', 'Jl.Ahmad Yani', '9876'),
(4, 'lina', 'Jl.Pasar Loak', '15376'),
(5, 'bening', 'Jl maha Jaya. surabaya', '834'),
(6, 'FIRDAUS', 'Jl.Myjen Sungkono', '999876'),
(7, 'Ghozin', 'Jl.Kartini 02. SURABAYA', '0856778132');

-- --------------------------------------------------------

--
-- Struktur dari tabel `staf`
--

CREATE TABLE `staf` (
  `IdStaf` int(15) NOT NULL,
  `NamaStaf` varchar(20) NOT NULL,
  `jabatan` varchar(40) NOT NULL,
  `nohp` int(20) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `staf`
--

INSERT INTO `staf` (`IdStaf`, `NamaStaf`, `jabatan`, `nohp`, `username`, `password`) VALUES
(2, 'admin', 'admin', 9765, 'admin', 'admin'),
(3, 'ayu', 'sales', 2344, '', '');

-- --------------------------------------------------------

--
-- Struktur dari tabel `transaksi`
--

CREATE TABLE `transaksi` (
  `IdTransaksi` int(20) NOT NULL,
  `merk` varchar(25) NOT NULL,
  `jenis` varchar(20) NOT NULL,
  `tahun` varchar(40) NOT NULL,
  `harga` int(35) NOT NULL,
  `tanggal_pembelian` date NOT NULL,
  `nama_pembelian` varchar(20) NOT NULL,
  `alamat_pembeli` varchar(40) NOT NULL,
  `warna` varchar(25) NOT NULL,
  `IdMobil` int(10) NOT NULL,
  `IdPlg` int(10) NOT NULL,
  `nohp` int(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `transaksi`
--

INSERT INTO `transaksi` (`IdTransaksi`, `merk`, `jenis`, `tahun`, `harga`, `tanggal_pembelian`, `nama_pembelian`, `alamat_pembeli`, `warna`, `IdMobil`, `IdPlg`, `nohp`) VALUES
(1, 'Honda', 'Jazz', '2016', 30000000, '2026-01-14', 'agung', 'Jl.Ahmad Yani', 'kuning', 1, 1, 9876),
(2, 'Daihatshu', 'alya', '2017', 50000000, '2026-01-20', 'agung', 'Jl.Ahmad Yani', 'merah', 0, 0, 9876),
(4, 'Daihatshu', 'alya', '2017', 50000000, '2026-01-15', 'agung', 'Jl.Ahmad Yani', 'merah', 3, 3, 9876),
(5, 'Suzuki', 'Rivo', '2015', 30000000, '2025-02-25', 'lina', 'Jl.Pasar Loak', 'merah', 4, 4, 15376),
(6, 'Suzuki', 'Rivo', '2015', 30000000, '2026-01-31', 'dio', 'Jl.Gajah Mada ', 'merah', 4, 2, 234),
(7, 'Daihatshu', 'Xenia', '2003', 20000000, '2026-01-14', 'lina', 'Jl.Pasar Loak', 'putih', 5, 4, 15376),
(8, 'Suzuki', 'Rivo', '2015', 30000000, '2026-01-31', 'dio', 'Jl.Gajah Mada ', 'merah', 3, 4, 234),
(12, 'Daihatshu', 'alya', '2017', 50000000, '2026-01-27', 'lina', 'Jl.Pasar Loak', 'merah', 3, 4, 15376),
(13, 'Daihatshu', 'alya', '2017', 50000000, '2026-01-24', 'lina', 'Jl.Pasar Loak', 'merah', 3, 4, 15376),
(14, 'Daihatshu', 'alya', '2017', 50000000, '2026-01-30', 'bening', 'Jl maha Jaya. surabaya', 'merah', 3, 5, 834),
(15, 'Suzuki', 'Rivo', '2015', 30000000, '2026-12-30', 'lina', 'Jl.Pasar Loak', 'merah', 4, 4, 15376),
(16, 'Honda', 'JAZZ', '2016', 30000000, '2026-01-14', 'bening', 'Jl maha Jaya. surabaya', 'kuning', 2, 5, 834),
(17, 'Mitsubisi', 'Expander', '2019', 25000000, '2026-01-21', 'Firdaus', 'Jl.Myjen Sungkono. Sidoarjo', 'silver', 7, 6, 999876),
(18, 'Suzuki', 'Ertiga Hatbrit', '2020', 400000000, '2026-01-21', 'Ghozin', 'Jl.Kartini 02. Surabaya', 'silver', 8, 7, 856778132);

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `mobil`
--
ALTER TABLE `mobil`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `pembeli`
--
ALTER TABLE `pembeli`
  ADD PRIMARY KEY (`IdPlg`);

--
-- Indeks untuk tabel `staf`
--
ALTER TABLE `staf`
  ADD PRIMARY KEY (`IdStaf`);

--
-- Indeks untuk tabel `transaksi`
--
ALTER TABLE `transaksi`
  ADD PRIMARY KEY (`IdTransaksi`),
  ADD KEY `IdMobil` (`IdMobil`),
  ADD KEY `IdPlg` (`IdPlg`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `mobil`
--
ALTER TABLE `mobil`
  MODIFY `id` int(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT untuk tabel `pembeli`
--
ALTER TABLE `pembeli`
  MODIFY `IdPlg` int(15) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT untuk tabel `staf`
--
ALTER TABLE `staf`
  MODIFY `IdStaf` int(15) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT untuk tabel `transaksi`
--
ALTER TABLE `transaksi`
  MODIFY `IdTransaksi` int(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
