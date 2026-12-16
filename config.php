<?php
/**
 * Konfigurasi Database - Toko Mas Istana
 * Disesuaikan dengan database `toko_mas_istana` (db_toko_mas_istana.sql)
 */

date_default_timezone_set('Asia/Jakarta');

define('DB_HOST', 'localhost');
define('DB_USER', 'root');
define('DB_PASS', '');
define('DB_NAME', 'toko_mas_istana');
define('DB_CHARSET', 'utf8mb4');

// Nomor WhatsApp Admin Toko Mas Istana
define('WA_ADMIN', '6282177590125');

// Koneksi MySQLi
$conn = mysqli_connect(DB_HOST, DB_USER, DB_PASS, DB_NAME);
if (!$conn) {
    die('Koneksi database gagal: ' . mysqli_connect_error());
}
mysqli_set_charset($conn, DB_CHARSET);

// Koneksi PDO (opsional, untuk prepared statement)
try {
    $dsn = 'mysql:host=' . DB_HOST . ';dbname=' . DB_NAME . ';charset=' . DB_CHARSET;
    $pdo = new PDO($dsn, DB_USER, DB_PASS, [
        PDO::ATTR_ERRMODE            => PDO::ERRMODE_EXCEPTION,
        PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
        PDO::ATTR_EMULATE_PREPARES   => false,
    ]);
} catch (PDOException $e) {
    die('Koneksi PDO gagal: ' . $e->getMessage());
}

/**
 * Format angka ke Rupiah (contoh: Rp 1.500.000)
 */
function formatRupiah($angka) {
    return 'Rp ' . number_format((float)$angka, 0, ',', '.');
}

/**
 * Generate kode pesanan unik (contoh: TMI-20261217-4821)
 */
function generateKodePesanan() {
    return 'TMI-' . date('Ymd') . '-' . rand(1000, 9999);
}
?>
