-- Database Toko Mas Istana
-- Import melalui phpMyAdmin (tab Import)

CREATE DATABASE IF NOT EXISTS `toko_mas_istana`
  CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE `toko_mas_istana`;

CREATE TABLE IF NOT EXISTS `produk` (
  `id_produk` INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  `nama_produk` VARCHAR(150) NOT NULL,
  `kategori` ENUM('Cincin','Gelang','Kalung','Anting') NOT NULL,
  `harga` DECIMAL(15,2) NOT NULL DEFAULT 0,
  `gambar` VARCHAR(255) NOT NULL,
  `deskripsi` TEXT,
  `stok` INT UNSIGNED NOT NULL DEFAULT 0,
  `status` ENUM('aktif','nonaktif') NOT NULL DEFAULT 'aktif',
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `pelanggan` (
  `id_pelanggan` INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  `nama_pelanggan` VARCHAR(150) NOT NULL,
  `no_hp` VARCHAR(25) NOT NULL,
  `email` VARCHAR(150) NULL,
  `alamat` TEXT NOT NULL,
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `pesanan` (
  `id_pesanan` BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  `kode_pesanan` VARCHAR(40) NOT NULL UNIQUE,
  `id_pelanggan` INT UNSIGNED NOT NULL,
  `tanggal_pesanan` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  `total_harga` DECIMAL(15,2) NOT NULL DEFAULT 0,
  `status_pesanan` ENUM('menunggu','diproses','selesai','dibatalkan') NOT NULL DEFAULT 'menunggu',
  `catatan` TEXT NULL,
  CONSTRAINT `fk_pesanan_pelanggan` FOREIGN KEY (`id_pelanggan`)
    REFERENCES `pelanggan`(`id_pelanggan`) ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `detail_pesanan` (
  `id_detail` BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  `id_pesanan` BIGINT UNSIGNED NOT NULL,
  `id_produk` INT UNSIGNED NOT NULL,
  `jumlah` INT UNSIGNED NOT NULL DEFAULT 1,
  `harga_satuan` DECIMAL(15,2) NOT NULL,
  `subtotal` DECIMAL(15,2) NOT NULL,
  CONSTRAINT `fk_detail_pesanan` FOREIGN KEY (`id_pesanan`)
    REFERENCES `pesanan`(`id_pesanan`) ON UPDATE CASCADE ON DELETE CASCADE,
  CONSTRAINT `fk_detail_produk` FOREIGN KEY (`id_produk`)
    REFERENCES `produk`(`id_produk`) ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `pembayaran` (
  `id_pembayaran` BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  `id_pesanan` BIGINT UNSIGNED NOT NULL,
  `metode_pembayaran` VARCHAR(60) NOT NULL,
  `jumlah_bayar` DECIMAL(15,2) NOT NULL,
  `tanggal_pembayaran` TIMESTAMP NULL DEFAULT NULL,
  `status_pembayaran` ENUM('belum_bayar','menunggu_verifikasi','lunas','gagal','dikembalikan') NOT NULL DEFAULT 'belum_bayar',
  `bukti_pembayaran` VARCHAR(255) NULL,
  CONSTRAINT `fk_pembayaran_pesanan` FOREIGN KEY (`id_pesanan`)
    REFERENCES `pesanan`(`id_pesanan`) ON UPDATE CASCADE ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `produk` (`id_produk`,`nama_produk`,`kategori`,`harga`,`gambar`,`deskripsi`,`stok`) VALUES
(1,'Cincin Premium','Cincin',1500000,'assets/cincin1.jpg','Cincin premium dengan tampilan elegan untuk melengkapi penampilan.',10),
(2,'Cincin Silver','Cincin',1750000,'assets/cincin2.jpg','Cincin dengan desain anggun dan modern.',10),
(3,'Cincin Minimalis','Cincin',1905000,'assets/cincin3.jpg','Cincin minimalis yang cocok digunakan dalam berbagai kesempatan.',10),
(4,'Cincin Permata','Cincin',1600000,'assets/cincin4.jpg','Cincin dengan detail permata yang menarik.',10),
(5,'Gelang Cute','Gelang',2550000,'assets/gelang1.jpg','Gelang dengan desain manis untuk mempercantik pergelangan tangan.',10),
(6,'Gelang Elegant','Gelang',3165000,'assets/gelang2.jpg','Gelang berdesain elegan dan sederhana.',10),
(7,'Gelang Mewah','Gelang',3475000,'assets/gelang3.jpg','Gelang dengan tampilan mewah dan menawan.',10),
(8,'Kalung Minimalis','Kalung',5485000,'assets/kalung1.jpg','Kalung sederhana yang mudah dipadukan dengan berbagai gaya.',10),
(9,'Kalung Aesthetic','Kalung',4995000,'assets/kalung2.jpg','Kalung dengan tampilan cantik dan modern.',10),
(10,'Kalung Kupu-Kupu','Kalung',5120000,'assets/kalung3.jpg','Kalung dengan detail bentuk kupu-kupu.',10),
(11,'Kalung Cute','Kalung',7145000,'assets/kalung4.jpg','Kalung dengan detail ornamen yang manis.',10),
(12,'Anting Emas','Anting',2560000,'assets/anting11.jpg','Anting dengan tampilan elegan untuk berbagai acara.',10),
(13,'Anting Silver','Anting',3930000,'assets/anting22.jpg','Anting dengan desain modern dan menarik.',10),
(14,'Anting Permata','Anting',6150000,'assets/anting3.jpg','Anting dengan detail permata yang menawan.',10)
ON DUPLICATE KEY UPDATE
  `nama_produk`=VALUES(`nama_produk`),
  `kategori`=VALUES(`kategori`),
  `harga`=VALUES(`harga`),
  `gambar`=VALUES(`gambar`),
  `deskripsi`=VALUES(`deskripsi`);
