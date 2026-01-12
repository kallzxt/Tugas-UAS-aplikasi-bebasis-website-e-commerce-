-- Database Backup for Dian's Fruits
-- Generated on: 2026-01-11
-- Description: Standalone SQL file for XAMPP import. Includes schema and dummy data.

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";

--
-- Database: `dian_fruits_db`
--
CREATE DATABASE IF NOT EXISTS `dian_fruits_db` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `dian_fruits_db`;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
CREATE TABLE `users` (
  `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('supplier','pelanggan') NOT NULL,
  `google_id` varchar(255) DEFAULT NULL,
  `avatar` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `password`, `role`, `created_at`) VALUES
(1, 'Budi Supplier', 'supplier@dianfruits.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'supplier', '2025-01-01 10:00:00'),
(2, 'Ani Pelanggan', 'ani@dianfruits.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'pelanggan', '2025-01-01 10:00:00'),
(3, 'Citra Pelanggan', 'citra@dianfruits.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'pelanggan', '2025-01-02 11:00:00'),
(4, 'Doni Pelanggan', 'doni@dianfruits.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'pelanggan', '2025-01-03 12:00:00'),
(5, 'Eka Pelanggan', 'eka@dianfruits.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'pelanggan', '2025-01-04 13:00:00'),
(6, 'Fajar Pelanggan', 'fajar@dianfruits.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'pelanggan', '2025-01-05 14:00:00'),
(7, 'Gita Pelanggan', 'gita@dianfruits.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'pelanggan', '2025-01-06 15:00:00'),
(8, 'Hadi Pelanggan', 'hadi@dianfruits.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'pelanggan', '2025-01-07 16:00:00'),
(9, 'Indah Pelanggan', 'indah@dianfruits.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'pelanggan', '2025-01-08 17:00:00'),
(10, 'Joko Pelanggan', 'joko@dianfruits.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'pelanggan', '2025-01-09 18:00:00');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

DROP TABLE IF EXISTS `products`;
CREATE TABLE `products` (
  `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT,
  `supplier_id` int(11) UNSIGNED NOT NULL,
  `name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `price` decimal(10,2) NOT NULL,
  `stock` int(11) NOT NULL,
  `image` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `supplier_id` (`supplier_id`),
  CONSTRAINT `products_ibfk_1` FOREIGN KEY (`supplier_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `supplier_id`, `name`, `description`, `price`, `stock`, `image`, `created_at`) VALUES
(1, 1, 'Apel Fuji Premium', 'Apel Fuji segar manis dan renyah, kualitas import.', 35000.00, 100, 'apel_fuji.jpg', '2025-01-01 10:00:00'),
(2, 1, 'Jeruk Mandarin', 'Jeruk Mandarin tanpa biji, manis dan segar.', 45000.00, 80, 'jeruk_mandarin.jpg', '2025-01-01 10:05:00'),
(3, 1, 'Pisang Cavendish', 'Pisang Cavendish matang sempurna, kaya potasium.', 25000.00, 150, 'pisang_cavendish.jpg', '2025-01-01 10:10:00'),
(4, 1, 'Anggur Merah', 'Anggur merah manis tanpa biji.', 60000.00, 50, 'anggur_merah.jpg', '2025-01-01 10:15:00'),
(5, 1, 'Mangga Harum Manis', 'Mangga harum manis asli Probolinggo.', 30000.00, 60, 'mangga.jpg', '2025-01-02 09:00:00'),
(6, 1, 'Semangka Merah', 'Semangka merah tanpa biji, segar untuk cuaca panas.', 15000.00, 40, 'semangka.jpg', '2025-01-02 09:10:00'),
(7, 1, 'Melon Honey Globe', 'Melon manis dengan tekstur lembut.', 55000.00, 30, 'melon.jpg', '2025-01-02 09:20:00'),
(8, 1, 'Alpukat Mentega', 'Alpukat mentega legit, cocok untuk jus atau dimakan langsung.', 40000.00, 70, 'alpukat.jpg', '2025-01-03 08:00:00'),
(9, 1, 'Buah Naga Merah', 'Buah naga merah organik, kaya antioksidan.', 20000.00, 90, 'buah_naga.jpg', '2025-01-03 08:15:00'),
(10, 1, 'Salak Pondoh', 'Salak pondoh manis dan garing.', 18000.00, 120, 'salak.jpg', '2025-01-03 08:30:00');

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
CREATE TABLE `orders` (
  `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT,
  `pelanggan_id` int(11) UNSIGNED NOT NULL,
  `supplier_id` int(11) UNSIGNED NOT NULL,
  `order_code` varchar(50) NOT NULL,
  `total_amount` decimal(10,2) NOT NULL,
  `status` enum('pending','processed','shipped','completed','cancelled') DEFAULT 'pending',
  `payment_status` enum('unpaid','paid') DEFAULT 'unpaid',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `pelanggan_id` (`pelanggan_id`),
  KEY `supplier_id` (`supplier_id`),
  CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`pelanggan_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `orders_ibfk_2` FOREIGN KEY (`supplier_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `pelanggan_id`, `supplier_id`, `order_code`, `total_amount`, `status`, `payment_status`, `created_at`) VALUES
(1, 2, 1, 'ORD-1767264000-001', 70000.00, 'completed', 'paid', '2025-01-05 10:00:00'),
(2, 2, 1, 'ORD-1767350400-002', 45000.00, 'shipped', 'paid', '2025-01-06 11:30:00'),
(3, 3, 1, 'ORD-1767436800-003', 120000.00, 'processed', 'paid', '2025-01-07 14:15:00'),
(4, 4, 1, 'ORD-1767523200-004', 35000.00, 'pending', 'unpaid', '2025-01-08 09:00:00'),
(5, 2, 1, 'ORD-1767609600-005', 90000.00, 'pending', 'unpaid', '2025-01-09 16:45:00'),
(6, 3, 1, 'ORD-1767696000-006', 25000.00, 'cancelled', 'unpaid', '2025-01-10 10:20:00'),
(7, 5, 1, 'ORD-1767782400-007', 55000.00, 'completed', 'paid', '2025-01-10 13:00:00'),
(8, 4, 1, 'ORD-1767868800-008', 40000.00, 'shipped', 'paid', '2025-01-11 08:30:00'),
(9, 2, 1, 'ORD-1767955200-009', 15000.00, 'pending', 'unpaid', '2025-01-11 09:00:00'),
(10, 3, 1, 'ORD-1768041600-010', 60000.00, 'processed', 'paid', '2025-01-11 10:00:00');

-- --------------------------------------------------------

--
-- Table structure for table `order_items`
--

DROP TABLE IF EXISTS `order_items`;
CREATE TABLE `order_items` (
  `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT,
  `order_id` int(11) UNSIGNED NOT NULL,
  `product_id` int(11) UNSIGNED NOT NULL,
  `quantity` int(11) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `order_id` (`order_id`),
  KEY `product_id` (`product_id`),
  CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  CONSTRAINT `order_items_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `order_items`
--

INSERT INTO `order_items` (`id`, `order_id`, `product_id`, `quantity`, `price`) VALUES
(1, 1, 1, 2, 35000.00), -- 70k
(2, 2, 2, 1, 45000.00), -- 45k
(3, 3, 4, 2, 60000.00), -- 120k
(4, 4, 1, 1, 35000.00), -- 35k
(5, 5, 2, 2, 45000.00), -- 90k
(6, 6, 3, 1, 25000.00), -- 25k
(7, 7, 7, 1, 55000.00), -- 55k
(8, 8, 8, 1, 40000.00), -- 40k
(9, 9, 6, 1, 15000.00), -- 15k
(10, 10, 4, 1, 60000.00); -- 60k

-- --------------------------------------------------------

--
-- Table structure for table `payments`
--

DROP TABLE IF EXISTS `payments`;
CREATE TABLE `payments` (
  `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT,
  `order_id` int(11) UNSIGNED NOT NULL,
  `payment_method` varchar(50) NOT NULL,
  `account_number` text NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `proof_file` varchar(255) DEFAULT NULL,
  `status` enum('pending','verified','rejected') DEFAULT 'pending',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `order_id` (`order_id`),
  CONSTRAINT `payments_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `payments`
--

INSERT INTO `payments` (`id`, `order_id`, `payment_method`, `account_number`, `amount`, `proof_file`, `status`, `created_at`) VALUES
(1, 1, 'Transfer Bank BCA', 'ENCRYPTED_DATA_1', 70000.00, 'proof_1.jpg', 'verified', '2025-01-05 10:05:00'),
(2, 2, 'DANA', 'ENCRYPTED_DATA_2', 45000.00, 'proof_2.jpg', 'verified', '2025-01-06 11:35:00'),
(3, 3, 'GoPay', 'ENCRYPTED_DATA_3', 120000.00, 'proof_3.jpg', 'verified', '2025-01-07 14:20:00'),
(4, 7, 'Transfer Bank Mandiri', 'ENCRYPTED_DATA_4', 55000.00, 'proof_4.jpg', 'verified', '2025-01-10 13:05:00'),
(5, 8, 'OVO', 'ENCRYPTED_DATA_5', 40000.00, 'proof_5.jpg', 'verified', '2025-01-11 08:35:00'),
(6, 10, 'Transfer Bank BCA', 'ENCRYPTED_DATA_6', 60000.00, 'proof_6.jpg', 'verified', '2025-01-11 10:05:00'),
(7, 1, 'Transfer Bank BCA', 'ENCRYPTED_DATA_1', 70000.00, 'proof_1_dup.jpg', 'rejected', '2025-01-05 10:00:00'),
(8, 2, 'DANA', 'ENCRYPTED_DATA_2', 45000.00, 'proof_2_dup.jpg', 'rejected', '2025-01-06 11:30:00'),
(9, 3, 'GoPay', 'ENCRYPTED_DATA_3', 120000.00, 'proof_3_dup.jpg', 'rejected', '2025-01-07 14:15:00'),
(10, 7, 'Transfer Bank Mandiri', 'ENCRYPTED_DATA_4', 55000.00, 'proof_4_dup.jpg', 'pending', '2025-01-10 13:00:00');

-- --------------------------------------------------------

--
-- Table structure for table `stock_logs`
--

DROP TABLE IF EXISTS `stock_logs`;
CREATE TABLE `stock_logs` (
  `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT,
  `product_id` int(11) UNSIGNED NOT NULL,
  `order_id` int(11) UNSIGNED DEFAULT NULL,
  `old_stock` int(11) NOT NULL,
  `new_stock` int(11) NOT NULL,
  `change_amount` int(11) NOT NULL,
  `change_type` enum('order','restock','cancel_order','adjustment') NOT NULL,
  `note` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `product_id` (`product_id`),
  KEY `order_id` (`order_id`),
  CONSTRAINT `stock_logs_ibfk_1` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  CONSTRAINT `stock_logs_ibfk_2` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `stock_logs`
--

INSERT INTO `stock_logs` (`id`, `product_id`, `order_id`, `old_stock`, `new_stock`, `change_amount`, `change_type`, `note`, `created_at`) VALUES
(1, 1, 1, 102, 100, 2, 'order', 'Pesanan baru', '2025-01-05 10:00:00'),
(2, 2, 2, 81, 80, 1, 'order', 'Pesanan baru', '2025-01-06 11:30:00'),
(3, 4, 3, 52, 50, 2, 'order', 'Pesanan baru', '2025-01-07 14:15:00'),
(4, 1, 4, 101, 100, 1, 'order', 'Pesanan baru', '2025-01-08 09:00:00'),
(5, 2, 5, 82, 80, 2, 'order', 'Pesanan baru', '2025-01-09 16:45:00'),
(6, 3, 6, 151, 150, 1, 'order', 'Pesanan baru', '2025-01-10 10:20:00'),
(7, 3, 6, 150, 151, 1, 'cancel_order', 'Pesanan dibatalkan', '2025-01-10 10:30:00'),
(8, 7, 7, 31, 30, 1, 'order', 'Pesanan baru', '2025-01-10 13:00:00'),
(9, 8, 8, 71, 70, 1, 'order', 'Pesanan baru', '2025-01-11 08:30:00'),
(10, 6, 9, 41, 40, 1, 'order', 'Pesanan baru', '2025-01-11 09:00:00');

COMMIT;
