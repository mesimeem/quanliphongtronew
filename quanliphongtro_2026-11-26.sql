-- MySQL dump 10.13  Distrib 8.0.30, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: quanliphongtro_preview_20261126
-- ------------------------------------------------------
-- Server version	8.0.30

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `announcements`
--

DROP TABLE IF EXISTS `announcements`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `announcements` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `house_id` bigint unsigned DEFAULT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `content` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` enum('notice','warning','event') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'notice' COMMENT 'notice: Thông báo | warning: Cảnh báo | event: Sự kiện (VD: vệ sinh chung)',
  `is_pinned` tinyint(1) NOT NULL DEFAULT '0' COMMENT 'Ghim lên đầu danh sách',
  `published_at` timestamp NULL DEFAULT NULL COMMENT 'NULL = Lưu nháp, có giá trị = Đã đăng',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `announcements_house_published_index` (`house_id`,`published_at`),
  CONSTRAINT `announcements_house_id_foreign` FOREIGN KEY (`house_id`) REFERENCES `houses` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `announcements`
--

LOCK TABLES `announcements` WRITE;
/*!40000 ALTER TABLE `announcements` DISABLE KEYS */;
INSERT INTO `announcements` VALUES (1,NULL,'Chào mừng đến với hệ thống Quản lý Phòng Trọ!','Đây là thông báo chào mừng đến với hệ thống quản lý phòng trọ trực tuyến. Từ nay, bạn có thể xem hóa đơn, thanh toán và báo sự cố trực tiếp qua ứng dụng này.','notice',1,'2026-10-27 05:30:50','2026-10-27 05:30:50','2026-10-27 05:30:50'),(2,1,'⚠️ Cúp nước ngày 15/04 từ 8h - 12h','Công ty cấp nước thông báo sẽ cúp nước để sửa chữa đường ống chính vào thứ Ba ngày 15/04 từ 8h sáng đến 12h trưa. Bà con vui lòng trữ nước trước.','warning',1,'2026-11-23 05:30:50','2026-11-23 05:30:50','2026-11-23 05:30:50'),(3,1,'Nhắc nhở: Đóng cổng sau 22h','Để đảm bảo an ninh, toàn bộ cư dân vui lòng đóng cổng sau 22h hàng đêm. Nếu về muộn, vui lòng liên hệ số điện thoại bảo vệ.','notice',0,'2026-11-11 05:30:50','2026-11-11 05:30:50','2026-11-11 05:30:50'),(4,2,'Lịch vệ sinh chung tháng 11','Vệ sinh hành lang, khu vực chung sẽ được thực hiện vào thứ Bảy cuối tháng này. Đề nghị toàn bộ cư dân phối hợp dọn dẹp đồ vật trước cửa phòng.','event',0,'2026-11-19 05:30:50','2026-11-19 05:30:50','2026-11-19 05:30:50'),(5,NULL,'Thông báo nâng giá điện từ tháng tới','Do EVN điều chỉnh giá điện bậc thang, giá điện sẽ được cập nhật từ đầu tháng sau. Vui lòng xem chi tiết trong phiếu hóa đơn tháng tới.','notice',0,'2026-11-25 05:30:50','2026-11-25 05:30:50','2026-11-25 05:30:50');
/*!40000 ALTER TABLE `announcements` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `booking_request_audits`
--

DROP TABLE IF EXISTS `booking_request_audits`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `booking_request_audits` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `booking_request_id` bigint unsigned NOT NULL,
  `event` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `actor_user_id` bigint unsigned DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `metadata` json DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `booking_request_audits_actor_user_id_foreign` (`actor_user_id`),
  KEY `booking_request_audits_booking_request_id_event_index` (`booking_request_id`,`event`),
  KEY `booking_request_audits_booking_request_id_created_at_index` (`booking_request_id`,`created_at`),
  CONSTRAINT `booking_request_audits_actor_user_id_foreign` FOREIGN KEY (`actor_user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `booking_request_audits_booking_request_id_foreign` FOREIGN KEY (`booking_request_id`) REFERENCES `booking_requests` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `booking_request_audits`
--

LOCK TABLES `booking_request_audits` WRITE;
/*!40000 ALTER TABLE `booking_request_audits` DISABLE KEYS */;
/*!40000 ALTER TABLE `booking_request_audits` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `booking_requests`
--

DROP TABLE IF EXISTS `booking_requests`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `booking_requests` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `room_id` bigint unsigned NOT NULL,
  `tenant_id` bigint unsigned DEFAULT NULL,
  `contract_id` bigint unsigned DEFAULT NULL,
  `cccd` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'Số CCCD/CMND',
  `phone` varchar(15) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'Số điện thoại liên hệ',
  `birthday` date DEFAULT NULL,
  `gender` enum('male','female','other') COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` text COLLATE utf8mb4_unicode_ci COMMENT 'Địa chỉ thường trú',
  `hometown` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Quê quán',
  `desired_move_in_date` date NOT NULL,
  `desired_occupants` tinyint unsigned NOT NULL,
  `desired_lease_months` smallint unsigned NOT NULL,
  `customer_note` text COLLATE utf8mb4_unicode_ci,
  `admin_note` text COLLATE utf8mb4_unicode_ci,
  `rejected_reason` text COLLATE utf8mb4_unicode_ci,
  `deposit_amount` decimal(12,0) DEFAULT NULL COMMENT 'Số tiền cọc do admin xác định khi duyệt',
  `status` enum('pending','approved','rejected','cancelled','expired') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `approved_at` timestamp NULL DEFAULT NULL,
  `rejected_at` timestamp NULL DEFAULT NULL,
  `cancelled_at` timestamp NULL DEFAULT NULL,
  `expired_at` timestamp NULL DEFAULT NULL,
  `deposit_paid_at` timestamp NULL DEFAULT NULL,
  `last_status_changed_by` bigint unsigned DEFAULT NULL,
  `last_status_changed_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `booking_requests_tenant_id_foreign` (`tenant_id`),
  KEY `booking_requests_contract_id_foreign` (`contract_id`),
  KEY `booking_requests_last_status_changed_by_foreign` (`last_status_changed_by`),
  KEY `booking_requests_status_created_at_index` (`status`,`created_at`),
  KEY `booking_requests_user_id_status_index` (`user_id`,`status`),
  KEY `booking_requests_room_id_status_index` (`room_id`,`status`),
  CONSTRAINT `booking_requests_contract_id_foreign` FOREIGN KEY (`contract_id`) REFERENCES `contracts` (`id`) ON DELETE SET NULL,
  CONSTRAINT `booking_requests_last_status_changed_by_foreign` FOREIGN KEY (`last_status_changed_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `booking_requests_room_id_foreign` FOREIGN KEY (`room_id`) REFERENCES `rooms` (`id`) ON DELETE CASCADE,
  CONSTRAINT `booking_requests_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE SET NULL,
  CONSTRAINT `booking_requests_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `booking_requests`
--

LOCK TABLES `booking_requests` WRITE;
/*!40000 ALTER TABLE `booking_requests` DISABLE KEYS */;
/*!40000 ALTER TABLE `booking_requests` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `contract_settlements`
--

DROP TABLE IF EXISTS `contract_settlements`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `contract_settlements` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `contract_id` bigint unsigned NOT NULL,
  `invoice_id` bigint unsigned DEFAULT NULL,
  `checkout_date` date NOT NULL,
  `breakdown` json NOT NULL,
  `deposit_held` decimal(12,0) NOT NULL,
  `deposit_applied` decimal(12,0) NOT NULL,
  `refund_due` decimal(12,0) NOT NULL,
  `cash_due` decimal(12,0) NOT NULL,
  `refund_reference` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `refund_evidence_path` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `refunded_at` timestamp NULL DEFAULT NULL,
  `refunded_by` bigint unsigned DEFAULT NULL,
  `handover_notes` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_by` bigint unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `contract_settlements_contract_id_unique` (`contract_id`),
  KEY `contract_settlements_invoice_id_foreign` (`invoice_id`),
  KEY `contract_settlements_refunded_by_foreign` (`refunded_by`),
  KEY `contract_settlements_created_by_foreign` (`created_by`),
  CONSTRAINT `contract_settlements_contract_id_foreign` FOREIGN KEY (`contract_id`) REFERENCES `contracts` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `contract_settlements_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `contract_settlements_invoice_id_foreign` FOREIGN KEY (`invoice_id`) REFERENCES `invoices` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `contract_settlements_refunded_by_foreign` FOREIGN KEY (`refunded_by`) REFERENCES `users` (`id`) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contract_settlements`
--

LOCK TABLES `contract_settlements` WRITE;
/*!40000 ALTER TABLE `contract_settlements` DISABLE KEYS */;
/*!40000 ALTER TABLE `contract_settlements` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `contracts`
--

DROP TABLE IF EXISTS `contracts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `contracts` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `room_id` bigint unsigned NOT NULL,
  `tenant_id` bigint unsigned NOT NULL,
  `start_date` date NOT NULL COMMENT 'Ngày bắt đầu hợp đồng',
  `end_date` date NOT NULL COMMENT 'Ngày kết thúc hợp đồng',
  `deposit` decimal(12,0) NOT NULL DEFAULT '0' COMMENT 'Tiền cọc (VNĐ)',
  `monthly_price` decimal(12,0) NOT NULL COMMENT 'Tiền phòng theo hợp đồng (VNĐ/tháng)',
  `occupants` tinyint unsigned NOT NULL DEFAULT '1',
  `pdf_path` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Đường dẫn file PDF hợp đồng',
  `status` enum('draft','active','expired','terminated','cancelled') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active' COMMENT 'draft: Hợp đồng nháp chờ đặt cọc | active: Đang hiệu lực | expired: Hết hạn | terminated: Đã thanh lý | cancelled: Đã huỷ',
  `terminated_at` date DEFAULT NULL COMMENT 'Ngày thanh lý sớm',
  `deposit_refund` decimal(12,0) NOT NULL DEFAULT '0' COMMENT 'Tiền cọc hoàn lại khi thanh lý',
  `notes` text COLLATE utf8mb4_unicode_ci COMMENT 'Ghi chú điều khoản thêm',
  `signature_path` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Đường dẫn ảnh chữ ký điện tử của khách thuê',
  `signed_at` timestamp NULL DEFAULT NULL COMMENT 'Thời điểm khách ký xác nhận hợp đồng',
  `signed_ip` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'IP của khách khi ký',
  `signed_user_agent` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'User agent của khách khi ký',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `transferred_to_contract_id` bigint unsigned DEFAULT NULL,
  `deposit_transferred` decimal(12,0) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `contracts_tenant_status_index` (`tenant_id`,`status`),
  KEY `contracts_room_status_index` (`room_id`,`status`),
  KEY `contracts_transferred_to_contract_id_foreign` (`transferred_to_contract_id`),
  CONSTRAINT `contracts_room_id_foreign` FOREIGN KEY (`room_id`) REFERENCES `rooms` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `contracts_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `contracts_transferred_to_contract_id_foreign` FOREIGN KEY (`transferred_to_contract_id`) REFERENCES `contracts` (`id`) ON DELETE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contracts`
--

LOCK TABLES `contracts` WRITE;
/*!40000 ALTER TABLE `contracts` DISABLE KEYS */;
INSERT INTO `contracts` VALUES (1,1,1,'2026-07-01','2027-07-01',2500000,2500000,1,NULL,'active',NULL,0,NULL,NULL,NULL,NULL,NULL,'2026-06-30 17:00:00','2026-06-30 17:00:00',NULL,0),(2,2,2,'2026-03-01','2027-03-01',2500000,2500000,3,NULL,'active',NULL,0,NULL,NULL,NULL,NULL,NULL,'2026-02-28 17:00:00','2026-02-28 17:00:00',NULL,0),(3,4,3,'2026-09-01','2027-09-01',3500000,3500000,3,NULL,'active',NULL,0,NULL,NULL,NULL,NULL,NULL,'2026-08-31 17:00:00','2026-08-31 17:00:00',NULL,0),(4,5,4,'2026-09-01','2027-09-01',2500000,2500000,3,NULL,'active',NULL,0,NULL,NULL,NULL,NULL,NULL,'2026-08-31 17:00:00','2026-08-31 17:00:00',NULL,0),(5,7,5,'2026-03-01','2027-03-01',3500000,3500000,2,NULL,'active',NULL,0,NULL,NULL,NULL,NULL,NULL,'2026-02-28 17:00:00','2026-02-28 17:00:00',NULL,0),(6,8,6,'2026-03-01','2027-03-01',2500000,2500000,1,NULL,'active',NULL,0,NULL,NULL,NULL,NULL,NULL,'2026-02-28 17:00:00','2026-02-28 17:00:00',NULL,0),(7,17,7,'2026-09-01','2027-09-01',2800000,2800000,1,NULL,'active',NULL,0,NULL,NULL,NULL,NULL,NULL,'2026-08-31 17:00:00','2026-08-31 17:00:00',NULL,0),(8,19,8,'2026-08-01','2027-08-01',3000000,3000000,1,NULL,'active',NULL,0,NULL,NULL,NULL,NULL,NULL,'2026-07-31 17:00:00','2026-07-31 17:00:00',NULL,0),(9,9,9,'2026-09-01','2027-09-01',4000000,4000000,1,NULL,'active',NULL,0,NULL,NULL,NULL,NULL,NULL,'2026-08-31 17:00:00','2026-08-31 17:00:00',NULL,0),(10,10,10,'2026-03-01','2027-03-01',4000000,4000000,3,NULL,'active',NULL,0,NULL,NULL,NULL,NULL,NULL,'2026-02-28 17:00:00','2026-02-28 17:00:00',NULL,0),(11,12,11,'2026-05-01','2027-05-01',4500000,4500000,2,NULL,'active',NULL,0,NULL,NULL,NULL,NULL,NULL,'2026-04-30 17:00:00','2026-04-30 17:00:00',NULL,0),(12,13,12,'2026-07-01','2027-07-01',4500000,4500000,3,NULL,'active',NULL,0,NULL,NULL,NULL,NULL,NULL,'2026-06-30 17:00:00','2026-06-30 17:00:00',NULL,0),(13,22,13,'2026-03-01','2027-03-01',4200000,4200000,1,NULL,'active',NULL,0,NULL,NULL,NULL,NULL,NULL,'2026-02-28 17:00:00','2026-02-28 17:00:00',NULL,0),(14,25,14,'2026-08-01','2027-08-01',4800000,4800000,3,NULL,'active',NULL,0,NULL,NULL,NULL,NULL,NULL,'2026-07-31 17:00:00','2026-07-31 17:00:00',NULL,0);
/*!40000 ALTER TABLE `contracts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `expenses`
--

DROP TABLE IF EXISTS `expenses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `expenses` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `submission_key` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `house_id` bigint unsigned DEFAULT NULL,
  `category` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `amount` decimal(12,0) NOT NULL,
  `spent_on` date NOT NULL,
  `reference` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `evidence_path` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_by` bigint unsigned NOT NULL,
  `voided_at` timestamp NULL DEFAULT NULL,
  `voided_by` bigint unsigned DEFAULT NULL,
  `void_reason` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `expenses_submission_key_unique` (`submission_key`),
  KEY `expenses_house_id_foreign` (`house_id`),
  KEY `expenses_created_by_foreign` (`created_by`),
  KEY `expenses_voided_by_foreign` (`voided_by`),
  KEY `expenses_spent_on_index` (`spent_on`),
  CONSTRAINT `expenses_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `expenses_house_id_foreign` FOREIGN KEY (`house_id`) REFERENCES `houses` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `expenses_voided_by_foreign` FOREIGN KEY (`voided_by`) REFERENCES `users` (`id`) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `expenses`
--

LOCK TABLES `expenses` WRITE;
/*!40000 ALTER TABLE `expenses` DISABLE KEYS */;
/*!40000 ALTER TABLE `expenses` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `failed_jobs`
--

DROP TABLE IF EXISTS `failed_jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `failed_jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `failed_jobs`
--

LOCK TABLES `failed_jobs` WRITE;
/*!40000 ALTER TABLE `failed_jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `failed_jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `houses`
--

DROP TABLE IF EXISTS `houses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `houses` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `address` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `phone` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Số điện thoại liên hệ chi nhánh',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `houses`
--

LOCK TABLES `houses` WRITE;
/*!40000 ALTER TABLE `houses` DISABLE KEYS */;
INSERT INTO `houses` VALUES (1,'Dãy trọ Bình Minh','12 đường Lê Mao, TP. Vinh, Nghệ An','Phòng trọ sạch sẽ, an ninh, gần Đại học Vinh và trung tâm thành phố.','0901234567',1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(2,'Chung cư mini Ánh Dương','88 đường Nguyễn Thị Minh Khai, TP. Vinh, Nghệ An','Phòng full nội thất, thang máy, máy giặt chung.','0912345678',1,'2026-11-26 05:30:48','2026-11-26 05:30:48');
/*!40000 ALTER TABLE `houses` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `invoices`
--

DROP TABLE IF EXISTS `invoices`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `invoices` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `contract_id` bigint unsigned NOT NULL,
  `type` enum('monthly','deposit','settlement','adjustment') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'monthly',
  `month` tinyint unsigned DEFAULT NULL COMMENT 'Tháng hóa đơn (1-12)',
  `year` smallint unsigned DEFAULT NULL COMMENT 'Năm hóa đơn',
  `room_fee` decimal(12,0) NOT NULL COMMENT 'Tiền phòng tháng này',
  `electricity_fee` decimal(12,0) NOT NULL DEFAULT '0' COMMENT 'Tiền điện',
  `electricity_old` decimal(10,2) NOT NULL DEFAULT '0.00',
  `electricity_new` decimal(10,2) NOT NULL DEFAULT '0.00',
  `electricity_usage` decimal(10,2) NOT NULL DEFAULT '0.00',
  `water_fee` decimal(12,0) NOT NULL DEFAULT '0' COMMENT 'Tiền nước',
  `water_old` decimal(10,2) NOT NULL DEFAULT '0.00',
  `water_new` decimal(10,2) NOT NULL DEFAULT '0.00',
  `water_usage` decimal(10,2) NOT NULL DEFAULT '0.00',
  `service_fee` decimal(12,0) NOT NULL DEFAULT '0' COMMENT 'Các phí dịch vụ cố định khác',
  `total` decimal(12,0) NOT NULL COMMENT 'Tổng cộng phải đóng',
  `paid_amount` decimal(12,0) NOT NULL DEFAULT '0' COMMENT 'Đã thanh toán',
  `debt` decimal(12,0) NOT NULL DEFAULT '0' COMMENT 'Còn nợ = total - paid_amount',
  `due_date` date NOT NULL COMMENT 'Hạn chót đóng tiền',
  `status` enum('unpaid','partial','paid','overdue') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'unpaid' COMMENT 'unpaid: Chưa thanh toán | partial: Đã cọc 1 phần | paid: Hoàn tất | overdue: Quá hạn',
  `notes` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `refunded_amount` decimal(12,0) NOT NULL DEFAULT '0',
  `voided_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `invoices_contract_type_month_year_unique` (`contract_id`,`type`,`month`,`year`),
  KEY `invoices_period_status_index` (`year`,`month`,`status`),
  KEY `invoices_status_due_date_index` (`status`,`due_date`),
  CONSTRAINT `invoices_contract_id_foreign` FOREIGN KEY (`contract_id`) REFERENCES `contracts` (`id`) ON DELETE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=43 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `invoices`
--

LOCK TABLES `invoices` WRITE;
/*!40000 ALTER TABLE `invoices` DISABLE KEYS */;
INSERT INTO `invoices` VALUES (1,1,'monthly',8,2026,2500000,353500,0.00,0.00,0.00,75000,0.00,0.00,0.00,120000,3048500,3048500,0,'2026-08-10','paid',NULL,'2026-08-05 05:30:50','2026-08-05 05:30:50',0,NULL),(2,1,'monthly',9,2026,2500000,140000,0.00,0.00,0.00,60000,0.00,0.00,0.00,120000,2820000,2820000,0,'2026-09-10','paid',NULL,'2026-09-05 05:30:50','2026-09-05 05:30:50',0,NULL),(3,1,'monthly',10,2026,2500000,259000,0.00,0.00,0.00,120000,0.00,0.00,0.00,120000,2999000,0,2999000,'2026-10-10','unpaid',NULL,'2026-10-05 05:30:50','2026-10-05 05:30:50',0,NULL),(4,2,'monthly',8,2026,2500000,203000,0.00,0.00,0.00,105000,0.00,0.00,0.00,120000,2928000,2928000,0,'2026-08-10','paid',NULL,'2026-08-05 05:30:50','2026-08-05 05:30:50',0,NULL),(5,2,'monthly',9,2026,2500000,259000,0.00,0.00,0.00,45000,0.00,0.00,0.00,120000,2924000,2924000,0,'2026-09-10','paid',NULL,'2026-09-05 05:30:50','2026-09-05 05:30:50',0,NULL),(6,2,'monthly',10,2026,2500000,367500,0.00,0.00,0.00,45000,0.00,0.00,0.00,120000,3032500,0,3032500,'2026-10-10','unpaid',NULL,'2026-10-05 05:30:50','2026-10-05 05:30:50',0,NULL),(7,3,'monthly',8,2026,3500000,346500,0.00,0.00,0.00,60000,0.00,0.00,0.00,120000,4026500,4026500,0,'2026-08-10','paid',NULL,'2026-08-05 05:30:50','2026-08-05 05:30:50',0,NULL),(8,3,'monthly',9,2026,3500000,248500,0.00,0.00,0.00,105000,0.00,0.00,0.00,120000,3973500,3973500,0,'2026-09-10','paid',NULL,'2026-09-05 05:30:50','2026-09-05 05:30:50',0,NULL),(9,3,'monthly',10,2026,3500000,402500,0.00,0.00,0.00,45000,0.00,0.00,0.00,120000,4067500,0,4067500,'2026-10-10','unpaid',NULL,'2026-10-05 05:30:50','2026-10-05 05:30:50',0,NULL),(10,4,'monthly',8,2026,2500000,283500,0.00,0.00,0.00,120000,0.00,0.00,0.00,120000,3023500,3023500,0,'2026-08-10','paid',NULL,'2026-08-05 05:30:50','2026-08-05 05:30:50',0,NULL),(11,4,'monthly',9,2026,2500000,413000,0.00,0.00,0.00,105000,0.00,0.00,0.00,120000,3138000,3138000,0,'2026-09-10','paid',NULL,'2026-09-05 05:30:50','2026-09-05 05:30:50',0,NULL),(12,4,'monthly',10,2026,2500000,399000,0.00,0.00,0.00,45000,0.00,0.00,0.00,120000,3064000,0,3064000,'2026-10-10','unpaid',NULL,'2026-10-05 05:30:50','2026-10-05 05:30:50',0,NULL),(13,5,'monthly',8,2026,3500000,378000,0.00,0.00,0.00,120000,0.00,0.00,0.00,120000,4118000,4118000,0,'2026-08-10','paid',NULL,'2026-08-05 05:30:50','2026-08-05 05:30:50',0,NULL),(14,5,'monthly',9,2026,3500000,266000,0.00,0.00,0.00,120000,0.00,0.00,0.00,120000,4006000,4006000,0,'2026-09-10','paid',NULL,'2026-09-05 05:30:50','2026-09-05 05:30:50',0,NULL),(15,5,'monthly',10,2026,3500000,360500,0.00,0.00,0.00,120000,0.00,0.00,0.00,120000,4100500,0,4100500,'2026-10-10','unpaid',NULL,'2026-10-05 05:30:50','2026-10-05 05:30:50',0,NULL),(16,6,'monthly',8,2026,2500000,147000,0.00,0.00,0.00,120000,0.00,0.00,0.00,120000,2887000,2887000,0,'2026-08-10','paid',NULL,'2026-08-05 05:30:50','2026-08-05 05:30:50',0,NULL),(17,6,'monthly',9,2026,2500000,276500,0.00,0.00,0.00,90000,0.00,0.00,0.00,120000,2986500,2986500,0,'2026-09-10','paid',NULL,'2026-09-05 05:30:50','2026-09-05 05:30:50',0,NULL),(18,6,'monthly',10,2026,2500000,378000,0.00,0.00,0.00,45000,0.00,0.00,0.00,120000,3043000,0,3043000,'2026-10-10','unpaid',NULL,'2026-10-05 05:30:50','2026-10-05 05:30:50',0,NULL),(19,7,'monthly',8,2026,2800000,294000,0.00,0.00,0.00,75000,0.00,0.00,0.00,120000,3289000,3289000,0,'2026-08-10','paid',NULL,'2026-08-05 05:30:50','2026-08-05 05:30:50',0,NULL),(20,7,'monthly',9,2026,2800000,248500,0.00,0.00,0.00,75000,0.00,0.00,0.00,120000,3243500,3243500,0,'2026-09-10','paid',NULL,'2026-09-05 05:30:50','2026-09-05 05:30:50',0,NULL),(21,7,'monthly',10,2026,2800000,283500,0.00,0.00,0.00,45000,0.00,0.00,0.00,120000,3248500,0,3248500,'2026-10-10','unpaid',NULL,'2026-10-05 05:30:50','2026-10-05 05:30:50',0,NULL),(22,8,'monthly',8,2026,3000000,248500,0.00,0.00,0.00,90000,0.00,0.00,0.00,120000,3458500,3458500,0,'2026-08-10','paid',NULL,'2026-08-05 05:30:50','2026-08-05 05:30:50',0,NULL),(23,8,'monthly',9,2026,3000000,378000,0.00,0.00,0.00,90000,0.00,0.00,0.00,120000,3588000,3588000,0,'2026-09-10','paid',NULL,'2026-09-05 05:30:50','2026-09-05 05:30:50',0,NULL),(24,8,'monthly',10,2026,3000000,238000,0.00,0.00,0.00,120000,0.00,0.00,0.00,120000,3478000,0,3478000,'2026-10-10','unpaid',NULL,'2026-10-05 05:30:50','2026-10-05 05:30:50',0,NULL),(25,9,'monthly',8,2026,4000000,196000,0.00,0.00,0.00,105000,0.00,0.00,0.00,120000,4421000,4421000,0,'2026-08-10','paid',NULL,'2026-08-05 05:30:50','2026-08-05 05:30:50',0,NULL),(26,9,'monthly',9,2026,4000000,241500,0.00,0.00,0.00,60000,0.00,0.00,0.00,120000,4421500,4421500,0,'2026-09-10','paid',NULL,'2026-09-05 05:30:50','2026-09-05 05:30:50',0,NULL),(27,9,'monthly',10,2026,4000000,234500,0.00,0.00,0.00,105000,0.00,0.00,0.00,120000,4459500,0,4459500,'2026-10-10','unpaid',NULL,'2026-10-05 05:30:50','2026-10-05 05:30:50',0,NULL),(28,10,'monthly',8,2026,4000000,371000,0.00,0.00,0.00,120000,0.00,0.00,0.00,120000,4611000,4611000,0,'2026-08-10','paid',NULL,'2026-08-05 05:30:50','2026-08-05 05:30:50',0,NULL),(29,10,'monthly',9,2026,4000000,416500,0.00,0.00,0.00,45000,0.00,0.00,0.00,120000,4581500,4581500,0,'2026-09-10','paid',NULL,'2026-09-05 05:30:50','2026-09-05 05:30:50',0,NULL),(30,10,'monthly',10,2026,4000000,241500,0.00,0.00,0.00,45000,0.00,0.00,0.00,120000,4406500,0,4406500,'2026-10-10','unpaid',NULL,'2026-10-05 05:30:50','2026-10-05 05:30:50',0,NULL),(31,11,'monthly',8,2026,4500000,255500,0.00,0.00,0.00,90000,0.00,0.00,0.00,120000,4965500,4965500,0,'2026-08-10','paid',NULL,'2026-08-05 05:30:50','2026-08-05 05:30:50',0,NULL),(32,11,'monthly',9,2026,4500000,161000,0.00,0.00,0.00,105000,0.00,0.00,0.00,120000,4886000,4886000,0,'2026-09-10','paid',NULL,'2026-09-05 05:30:50','2026-09-05 05:30:50',0,NULL),(33,11,'monthly',10,2026,4500000,283500,0.00,0.00,0.00,90000,0.00,0.00,0.00,120000,4993500,0,4993500,'2026-10-10','unpaid',NULL,'2026-10-05 05:30:50','2026-10-05 05:30:50',0,NULL),(34,12,'monthly',8,2026,4500000,420000,0.00,0.00,0.00,90000,0.00,0.00,0.00,120000,5130000,5130000,0,'2026-08-10','paid',NULL,'2026-08-05 05:30:50','2026-08-05 05:30:50',0,NULL),(35,12,'monthly',9,2026,4500000,178500,0.00,0.00,0.00,90000,0.00,0.00,0.00,120000,4888500,4888500,0,'2026-09-10','paid',NULL,'2026-09-05 05:30:50','2026-09-05 05:30:50',0,NULL),(36,12,'monthly',10,2026,4500000,262500,0.00,0.00,0.00,120000,0.00,0.00,0.00,120000,5002500,0,5002500,'2026-10-10','unpaid',NULL,'2026-10-05 05:30:50','2026-10-05 05:30:50',0,NULL),(37,13,'monthly',8,2026,4200000,318500,0.00,0.00,0.00,60000,0.00,0.00,0.00,120000,4698500,4698500,0,'2026-08-10','paid',NULL,'2026-08-05 05:30:50','2026-08-05 05:30:50',0,NULL),(38,13,'monthly',9,2026,4200000,392000,0.00,0.00,0.00,45000,0.00,0.00,0.00,120000,4757000,4757000,0,'2026-09-10','paid',NULL,'2026-09-05 05:30:50','2026-09-05 05:30:50',0,NULL),(39,13,'monthly',10,2026,4200000,273000,0.00,0.00,0.00,105000,0.00,0.00,0.00,120000,4698000,0,4698000,'2026-10-10','unpaid',NULL,'2026-10-05 05:30:50','2026-10-05 05:30:50',0,NULL),(40,14,'monthly',8,2026,4800000,238000,0.00,0.00,0.00,75000,0.00,0.00,0.00,120000,5233000,5233000,0,'2026-08-10','paid',NULL,'2026-08-05 05:30:50','2026-08-05 05:30:50',0,NULL),(41,14,'monthly',9,2026,4800000,332500,0.00,0.00,0.00,60000,0.00,0.00,0.00,120000,5312500,5312500,0,'2026-09-10','paid',NULL,'2026-09-05 05:30:50','2026-09-05 05:30:50',0,NULL),(42,14,'monthly',10,2026,4800000,395500,0.00,0.00,0.00,45000,0.00,0.00,0.00,120000,5360500,0,5360500,'2026-10-10','unpaid',NULL,'2026-10-05 05:30:50','2026-10-05 05:30:50',0,NULL);
/*!40000 ALTER TABLE `invoices` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `maintenance_tickets`
--

DROP TABLE IF EXISTS `maintenance_tickets`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `maintenance_tickets` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `contract_id` bigint unsigned NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'Tiêu đề sự cố, VD: Bóng đèn phòng vệ sinh bị cháy',
  `description` text COLLATE utf8mb4_unicode_ci COMMENT 'Mô tả chi tiết',
  `image_path` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Ảnh chụp sự cố',
  `priority` enum('low','medium','high') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'medium' COMMENT 'Mức độ ưu tiên',
  `status` enum('pending','in_progress','done','cancelled') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending' COMMENT 'pending: Chờ xử lý | in_progress: Đang sửa | done: Xong | cancelled: Huỷ',
  `admin_response` text COLLATE utf8mb4_unicode_ci COMMENT 'Phản hồi từ Admin/Ban quản lý',
  `resolved_at` timestamp NULL DEFAULT NULL COMMENT 'Thời điểm hoàn thành sửa chữa',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `maintenance_tickets_contract_id_foreign` (`contract_id`),
  KEY `maintenance_status_created_index` (`status`,`created_at`),
  CONSTRAINT `maintenance_tickets_contract_id_foreign` FOREIGN KEY (`contract_id`) REFERENCES `contracts` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `maintenance_tickets`
--

LOCK TABLES `maintenance_tickets` WRITE;
/*!40000 ALTER TABLE `maintenance_tickets` DISABLE KEYS */;
INSERT INTO `maintenance_tickets` VALUES (1,1,'Đường nước tắc, nước không thoát','Nước trong phòng tắm thoát rất chậm, đứng tắm nước dâng cao.',NULL,'medium','pending',NULL,NULL,'2026-10-10 15:26:38','2026-11-26 05:30:51'),(2,1,'Cửa sổ bị hỏng chốt, không đóng được','Cửa sổ phòng bị bật chốt, không khóa được, mưa vào phòng khi trời xấu.',NULL,'medium','pending',NULL,NULL,'2026-10-23 23:48:32','2026-11-26 05:30:51'),(3,1,'Cửa phòng khó đóng, không vào khóa được','Cửa phòng bị lệch bản lề, phải dùng lực mạnh mới đóng được, ổ khóa không vào.',NULL,'high','pending',NULL,NULL,'2026-08-31 10:22:20','2026-11-26 05:30:51'),(4,2,'Điều hòa không mát, không hoạt động','Điều hòa bật lên nhưng không ra gió lạnh, không hoạt động từ 2 ngày nay.',NULL,'high','pending',NULL,NULL,'2026-10-14 19:37:40','2026-11-26 05:30:51'),(5,2,'Cửa phòng khó đóng, không vào khóa được','Cửa phòng bị lệch bản lề, phải dùng lực mạnh mới đóng được, ổ khóa không vào.',NULL,'high','cancelled',NULL,NULL,'2026-09-10 11:09:58','2026-11-26 05:30:51'),(6,2,'Cửa phòng khó đóng, không vào khóa được','Cửa phòng bị lệch bản lề, phải dùng lực mạnh mới đóng được, ổ khóa không vào.',NULL,'high','done','Đã xử lý xong. Nếu còn vấn đề, vui lòng báo lại nhé!','2026-11-14 10:43:37','2026-10-05 12:09:29','2026-11-26 05:30:51'),(7,6,'Ổ điện bị chập, không dùng được','Ổ điện đầu giường bị chập khi cắm sạc điện thoại, nghe thấy tiếng nổ nhỏ.',NULL,'high','pending',NULL,NULL,'2026-09-29 13:45:37','2026-11-26 05:30:51'),(8,7,'Quạt trần kêu to và rung lắc','Quạt trần kêu tiếng động to bất thường và có hiện tượng rung lắc khi bật tốc độ cao.',NULL,'medium','done','Đã xử lý xong. Nếu còn vấn đề, vui lòng báo lại nhé!','2026-10-31 23:46:01','2026-09-15 10:23:17','2026-11-26 05:30:51'),(9,7,'Bóng đèn phòng vệ sinh bị cháy','Bóng đèn trong phòng vệ sinh không sáng từ hôm qua, ảnh hưởng đến sinh hoạt ban đêm.',NULL,'medium','cancelled',NULL,NULL,'2026-10-25 15:56:46','2026-11-26 05:30:51'),(10,7,'Quạt trần kêu to và rung lắc','Quạt trần kêu tiếng động to bất thường và có hiện tượng rung lắc khi bật tốc độ cao.',NULL,'medium','pending',NULL,NULL,'2026-10-31 23:27:43','2026-11-26 05:30:51'),(11,8,'Vòi nước bị nhỏ giọt, rò rỉ','Vòi nước lạnh trong phòng tắm bị rò rỉ, nước nhỏ giọt liên tục dù đã vặn chặt.',NULL,'high','pending',NULL,NULL,'2026-11-04 02:29:40','2026-11-26 05:30:51'),(12,8,'Tường bị ẩm mốc','Góc tường gần cửa sổ xuất hiện vết ẩm mốc đen, có mùi khó chịu.',NULL,'low','pending',NULL,NULL,'2026-09-04 04:23:12','2026-11-26 05:30:51'),(13,9,'Cửa sổ bị hỏng chốt, không đóng được','Cửa sổ phòng bị bật chốt, không khóa được, mưa vào phòng khi trời xấu.',NULL,'medium','pending',NULL,NULL,'2026-10-02 02:06:44','2026-11-26 05:30:51'),(14,9,'Đường nước tắc, nước không thoát','Nước trong phòng tắm thoát rất chậm, đứng tắm nước dâng cao.',NULL,'medium','in_progress','Đã ghi nhận, thợ sẽ đến kiểm tra và xử lý trong ngày hôm nay hoặc ngày mai. Cảm ơn bạn đã thông báo!',NULL,'2026-09-07 14:27:51','2026-11-26 05:30:51'),(15,10,'Vòi nước bị nhỏ giọt, rò rỉ','Vòi nước lạnh trong phòng tắm bị rò rỉ, nước nhỏ giọt liên tục dù đã vặn chặt.',NULL,'high','pending',NULL,NULL,'2026-08-26 12:34:39','2026-11-26 05:30:51'),(16,10,'Đường nước tắc, nước không thoát','Nước trong phòng tắm thoát rất chậm, đứng tắm nước dâng cao.',NULL,'medium','pending',NULL,NULL,'2026-11-02 01:07:45','2026-11-26 05:30:51'),(17,10,'Cửa phòng khó đóng, không vào khóa được','Cửa phòng bị lệch bản lề, phải dùng lực mạnh mới đóng được, ổ khóa không vào.',NULL,'high','pending',NULL,NULL,'2026-10-06 21:54:37','2026-11-26 05:30:51'),(18,11,'Cửa sổ bị hỏng chốt, không đóng được','Cửa sổ phòng bị bật chốt, không khóa được, mưa vào phòng khi trời xấu.',NULL,'medium','pending',NULL,NULL,'2026-11-10 14:03:00','2026-11-26 05:30:51'),(19,13,'Ổ điện bị chập, không dùng được','Ổ điện đầu giường bị chập khi cắm sạc điện thoại, nghe thấy tiếng nổ nhỏ.',NULL,'high','pending',NULL,NULL,'2026-10-12 07:12:01','2026-11-26 05:30:51'),(20,13,'Đường nước tắc, nước không thoát','Nước trong phòng tắm thoát rất chậm, đứng tắm nước dâng cao.',NULL,'medium','cancelled',NULL,NULL,'2026-10-08 08:25:05','2026-11-26 05:30:51'),(21,13,'Vòi nước bị nhỏ giọt, rò rỉ','Vòi nước lạnh trong phòng tắm bị rò rỉ, nước nhỏ giọt liên tục dù đã vặn chặt.',NULL,'high','pending',NULL,NULL,'2026-09-22 10:49:54','2026-11-26 05:30:51'),(22,14,'Ổ điện bị chập, không dùng được','Ổ điện đầu giường bị chập khi cắm sạc điện thoại, nghe thấy tiếng nổ nhỏ.',NULL,'high','pending',NULL,NULL,'2026-11-21 11:38:30','2026-11-26 05:30:51'),(23,14,'Tường bị ẩm mốc','Góc tường gần cửa sổ xuất hiện vết ẩm mốc đen, có mùi khó chịu.',NULL,'low','cancelled',NULL,NULL,'2026-11-19 21:23:28','2026-11-26 05:30:51'),(24,14,'Bóng đèn phòng vệ sinh bị cháy','Bóng đèn trong phòng vệ sinh không sáng từ hôm qua, ảnh hưởng đến sinh hoạt ban đêm.',NULL,'medium','done','Đã xử lý xong. Nếu còn vấn đề, vui lòng báo lại nhé!','2026-11-07 22:43:57','2026-11-04 18:43:09','2026-11-26 05:30:51');
/*!40000 ALTER TABLE `maintenance_tickets` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `meter_readings`
--

DROP TABLE IF EXISTS `meter_readings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `meter_readings` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `room_id` bigint unsigned NOT NULL,
  `service_id` bigint unsigned NOT NULL,
  `month` tinyint unsigned NOT NULL COMMENT 'Tháng (1-12)',
  `year` smallint unsigned NOT NULL COMMENT 'Năm',
  `old_value` decimal(10,2) NOT NULL DEFAULT '0.00' COMMENT 'Chỉ số đầu kỳ',
  `new_value` decimal(10,2) NOT NULL DEFAULT '0.00' COMMENT 'Chỉ số cuối kỳ',
  `consumption` decimal(10,2) GENERATED ALWAYS AS ((`new_value` - `old_value`)) STORED COMMENT 'Tiêu thụ = Chỉ số mới - Chỉ số cũ (tính tự động)',
  `unit_price` decimal(12,0) NOT NULL DEFAULT '0' COMMENT 'Đơn giá tại thời điểm ghi',
  `total_amount` decimal(12,0) NOT NULL DEFAULT '0' COMMENT 'Thành tiền = tiêu thụ × đơn giá',
  `recorded_by` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Người ghi chỉ số',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `meter_readings_room_id_service_id_month_year_unique` (`room_id`,`service_id`,`month`,`year`),
  KEY `meter_readings_service_id_foreign` (`service_id`),
  CONSTRAINT `meter_readings_room_id_foreign` FOREIGN KEY (`room_id`) REFERENCES `rooms` (`id`) ON DELETE CASCADE,
  CONSTRAINT `meter_readings_service_id_foreign` FOREIGN KEY (`service_id`) REFERENCES `services` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=85 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `meter_readings`
--

LOCK TABLES `meter_readings` WRITE;
/*!40000 ALTER TABLE `meter_readings` DISABLE KEYS */;
INSERT INTO `meter_readings` (`id`, `room_id`, `service_id`, `month`, `year`, `old_value`, `new_value`, `unit_price`, `total_amount`, `recorded_by`, `created_at`, `updated_at`) VALUES (1,1,1,8,2026,296.00,397.00,3500,353500,NULL,'2026-08-05 05:30:50','2026-08-01 05:30:50'),(2,1,2,8,2026,9.00,14.00,15000,75000,NULL,'2026-08-04 05:30:50','2026-08-02 05:30:50'),(3,1,1,9,2026,375.00,415.00,3500,140000,NULL,'2026-09-05 05:30:50','2026-09-01 05:30:50'),(4,1,2,9,2026,14.00,18.00,15000,60000,NULL,'2026-09-01 05:30:50','2026-09-02 05:30:50'),(5,1,1,10,2026,508.00,582.00,3500,259000,NULL,'2026-10-04 05:30:50','2026-10-04 05:30:50'),(6,1,2,10,2026,19.00,27.00,15000,120000,NULL,'2026-10-03 05:30:50','2026-10-02 05:30:50'),(7,2,1,8,2026,175.00,233.00,3500,203000,NULL,'2026-08-04 05:30:50','2026-08-03 05:30:50'),(8,2,2,8,2026,6.00,13.00,15000,105000,NULL,'2026-08-02 05:30:50','2026-08-04 05:30:50'),(9,2,1,9,2026,239.00,313.00,3500,259000,NULL,'2026-09-04 05:30:50','2026-09-04 05:30:50'),(10,2,2,9,2026,8.00,11.00,15000,45000,NULL,'2026-09-02 05:30:50','2026-09-01 05:30:50'),(11,2,1,10,2026,383.00,488.00,3500,367500,NULL,'2026-10-03 05:30:50','2026-10-04 05:30:50'),(12,2,2,10,2026,12.00,15.00,15000,45000,NULL,'2026-10-05 05:30:50','2026-10-01 05:30:50'),(13,4,1,8,2026,177.00,276.00,3500,346500,NULL,'2026-08-01 05:30:50','2026-08-05 05:30:50'),(14,4,2,8,2026,9.00,13.00,15000,60000,NULL,'2026-08-02 05:30:50','2026-08-01 05:30:50'),(15,4,1,9,2026,248.00,319.00,3500,248500,NULL,'2026-09-03 05:30:50','2026-09-03 05:30:50'),(16,4,2,9,2026,14.00,21.00,15000,105000,NULL,'2026-09-04 05:30:50','2026-09-04 05:30:50'),(17,4,1,10,2026,401.00,516.00,3500,402500,NULL,'2026-10-05 05:30:50','2026-10-03 05:30:50'),(18,4,2,10,2026,19.00,22.00,15000,45000,NULL,'2026-10-02 05:30:50','2026-10-03 05:30:50'),(19,5,1,8,2026,249.00,330.00,3500,283500,NULL,'2026-08-01 05:30:50','2026-08-01 05:30:50'),(20,5,2,8,2026,15.00,23.00,15000,120000,NULL,'2026-08-03 05:30:50','2026-08-02 05:30:50'),(21,5,1,9,2026,361.00,479.00,3500,413000,NULL,'2026-09-04 05:30:50','2026-09-03 05:30:50'),(22,5,2,9,2026,20.00,27.00,15000,105000,NULL,'2026-09-02 05:30:50','2026-09-01 05:30:50'),(23,5,1,10,2026,463.00,577.00,3500,399000,NULL,'2026-10-02 05:30:50','2026-10-01 05:30:50'),(24,5,2,10,2026,21.00,24.00,15000,45000,NULL,'2026-10-01 05:30:50','2026-10-05 05:30:50'),(25,7,1,8,2026,234.00,342.00,3500,378000,NULL,'2026-08-03 05:30:50','2026-08-03 05:30:50'),(26,7,2,8,2026,6.00,14.00,15000,120000,NULL,'2026-08-05 05:30:50','2026-08-05 05:30:50'),(27,7,1,9,2026,332.00,408.00,3500,266000,NULL,'2026-09-03 05:30:50','2026-09-01 05:30:50'),(28,7,2,9,2026,11.00,19.00,15000,120000,NULL,'2026-09-05 05:30:50','2026-09-01 05:30:50'),(29,7,1,10,2026,412.00,515.00,3500,360500,NULL,'2026-10-03 05:30:50','2026-10-01 05:30:50'),(30,7,2,10,2026,12.00,20.00,15000,120000,NULL,'2026-10-04 05:30:50','2026-10-04 05:30:50'),(31,8,1,8,2026,236.00,278.00,3500,147000,NULL,'2026-08-02 05:30:50','2026-08-02 05:30:50'),(32,8,2,8,2026,9.00,17.00,15000,120000,NULL,'2026-08-01 05:30:50','2026-08-01 05:30:50'),(33,8,1,9,2026,353.00,432.00,3500,276500,NULL,'2026-09-01 05:30:50','2026-09-05 05:30:50'),(34,8,2,9,2026,14.00,20.00,15000,90000,NULL,'2026-09-04 05:30:50','2026-09-02 05:30:50'),(35,8,1,10,2026,338.00,446.00,3500,378000,NULL,'2026-10-04 05:30:50','2026-10-01 05:30:50'),(36,8,2,10,2026,15.00,18.00,15000,45000,NULL,'2026-10-04 05:30:50','2026-10-05 05:30:50'),(37,17,1,8,2026,279.00,363.00,3500,294000,NULL,'2026-08-03 05:30:50','2026-08-04 05:30:50'),(38,17,2,8,2026,6.00,11.00,15000,75000,NULL,'2026-08-04 05:30:50','2026-08-03 05:30:50'),(39,17,1,9,2026,386.00,457.00,3500,248500,NULL,'2026-09-01 05:30:50','2026-09-04 05:30:50'),(40,17,2,9,2026,11.00,16.00,15000,75000,NULL,'2026-09-05 05:30:50','2026-09-02 05:30:50'),(41,17,1,10,2026,443.00,524.00,3500,283500,NULL,'2026-10-02 05:30:50','2026-10-03 05:30:50'),(42,17,2,10,2026,10.00,13.00,15000,45000,NULL,'2026-10-03 05:30:50','2026-10-05 05:30:50'),(43,19,1,8,2026,243.00,314.00,3500,248500,NULL,'2026-08-05 05:30:50','2026-08-01 05:30:50'),(44,19,2,8,2026,10.00,16.00,15000,90000,NULL,'2026-08-03 05:30:50','2026-08-05 05:30:50'),(45,19,1,9,2026,305.00,413.00,3500,378000,NULL,'2026-09-02 05:30:50','2026-09-05 05:30:50'),(46,19,2,9,2026,15.00,21.00,15000,90000,NULL,'2026-09-02 05:30:50','2026-09-03 05:30:50'),(47,19,1,10,2026,427.00,495.00,3500,238000,NULL,'2026-10-02 05:30:50','2026-10-02 05:30:50'),(48,19,2,10,2026,16.00,24.00,15000,120000,NULL,'2026-10-04 05:30:50','2026-10-03 05:30:50'),(49,9,1,8,2026,274.00,330.00,3500,196000,NULL,'2026-08-02 05:30:50','2026-08-01 05:30:50'),(50,9,2,8,2026,9.00,16.00,15000,105000,NULL,'2026-08-05 05:30:50','2026-08-03 05:30:50'),(51,9,1,9,2026,341.00,410.00,3500,241500,NULL,'2026-09-04 05:30:50','2026-09-01 05:30:50'),(52,9,2,9,2026,14.00,18.00,15000,60000,NULL,'2026-09-04 05:30:50','2026-09-02 05:30:50'),(53,9,1,10,2026,396.00,463.00,3500,234500,NULL,'2026-10-03 05:30:50','2026-10-03 05:30:50'),(54,9,2,10,2026,13.00,20.00,15000,105000,NULL,'2026-10-02 05:30:50','2026-10-03 05:30:50'),(55,10,1,8,2026,280.00,386.00,3500,371000,NULL,'2026-08-04 05:30:50','2026-08-01 05:30:50'),(56,10,2,8,2026,13.00,21.00,15000,120000,NULL,'2026-08-01 05:30:50','2026-08-03 05:30:50'),(57,10,1,9,2026,366.00,485.00,3500,416500,NULL,'2026-09-02 05:30:50','2026-09-01 05:30:50'),(58,10,2,9,2026,18.00,21.00,15000,45000,NULL,'2026-09-01 05:30:50','2026-09-04 05:30:50'),(59,10,1,10,2026,462.00,531.00,3500,241500,NULL,'2026-10-02 05:30:50','2026-10-03 05:30:50'),(60,10,2,10,2026,21.00,24.00,15000,45000,NULL,'2026-10-05 05:30:50','2026-10-02 05:30:50'),(61,12,1,8,2026,296.00,369.00,3500,255500,NULL,'2026-08-04 05:30:50','2026-08-05 05:30:50'),(62,12,2,8,2026,14.00,20.00,15000,90000,NULL,'2026-08-05 05:30:50','2026-08-03 05:30:50'),(63,12,1,9,2026,346.00,392.00,3500,161000,NULL,'2026-09-03 05:30:50','2026-09-03 05:30:50'),(64,12,2,9,2026,19.00,26.00,15000,105000,NULL,'2026-09-04 05:30:50','2026-09-04 05:30:50'),(65,12,1,10,2026,528.00,609.00,3500,283500,NULL,'2026-10-04 05:30:50','2026-10-05 05:30:50'),(66,12,2,10,2026,24.00,30.00,15000,90000,NULL,'2026-10-02 05:30:50','2026-10-04 05:30:50'),(67,13,1,8,2026,196.00,316.00,3500,420000,NULL,'2026-08-02 05:30:50','2026-08-01 05:30:50'),(68,13,2,8,2026,14.00,20.00,15000,90000,NULL,'2026-08-05 05:30:50','2026-08-04 05:30:50'),(69,13,1,9,2026,260.00,311.00,3500,178500,NULL,'2026-09-05 05:30:50','2026-09-05 05:30:50'),(70,13,2,9,2026,19.00,25.00,15000,90000,NULL,'2026-09-03 05:30:50','2026-09-04 05:30:50'),(71,13,1,10,2026,358.00,433.00,3500,262500,NULL,'2026-10-02 05:30:50','2026-10-04 05:30:50'),(72,13,2,10,2026,24.00,32.00,15000,120000,NULL,'2026-10-02 05:30:50','2026-10-01 05:30:50'),(73,22,1,8,2026,163.00,254.00,3500,318500,NULL,'2026-08-02 05:30:50','2026-08-04 05:30:50'),(74,22,2,8,2026,11.00,15.00,15000,60000,NULL,'2026-08-05 05:30:50','2026-08-04 05:30:50'),(75,22,1,9,2026,256.00,368.00,3500,392000,NULL,'2026-09-05 05:30:50','2026-09-01 05:30:50'),(76,22,2,9,2026,13.00,16.00,15000,45000,NULL,'2026-09-04 05:30:50','2026-09-05 05:30:50'),(77,22,1,10,2026,341.00,419.00,3500,273000,NULL,'2026-10-02 05:30:50','2026-10-04 05:30:50'),(78,22,2,10,2026,17.00,24.00,15000,105000,NULL,'2026-10-02 05:30:50','2026-10-02 05:30:50'),(79,25,1,8,2026,135.00,203.00,3500,238000,NULL,'2026-08-02 05:30:50','2026-08-03 05:30:50'),(80,25,2,8,2026,11.00,16.00,15000,75000,NULL,'2026-08-02 05:30:50','2026-08-04 05:30:50'),(81,25,1,9,2026,218.00,313.00,3500,332500,NULL,'2026-09-03 05:30:50','2026-09-01 05:30:50'),(82,25,2,9,2026,16.00,20.00,15000,60000,NULL,'2026-09-05 05:30:50','2026-09-04 05:30:50'),(83,25,1,10,2026,273.00,386.00,3500,395500,NULL,'2026-10-01 05:30:50','2026-10-03 05:30:50'),(84,25,2,10,2026,19.00,22.00,15000,45000,NULL,'2026-10-03 05:30:50','2026-10-05 05:30:50');
/*!40000 ALTER TABLE `meter_readings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `migrations`
--

DROP TABLE IF EXISTS `migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `migrations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=37 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `migrations`
--

LOCK TABLES `migrations` WRITE;
/*!40000 ALTER TABLE `migrations` DISABLE KEYS */;
INSERT INTO `migrations` VALUES (1,'2014_10_12_000000_create_users_table',1),(2,'2014_10_12_100000_create_password_reset_tokens_table',1),(3,'2019_08_19_000000_create_failed_jobs_table',1),(4,'2019_12_14_000001_create_personal_access_tokens_table',1),(5,'2024_01_01_000001_create_houses_table',1),(6,'2024_01_01_000002_create_room_types_table',1),(7,'2024_01_01_000003_create_rooms_table',1),(8,'2024_01_01_000004_create_tenants_table',1),(9,'2024_01_01_000005_create_services_table',1),(10,'2024_01_01_000006_create_room_services_table',1),(11,'2024_01_01_000007_create_contracts_table',1),(12,'2024_01_01_000008_create_meter_readings_table',1),(13,'2024_01_01_000009_create_invoices_table',1),(14,'2024_01_01_000010_create_payments_table',1),(15,'2024_01_01_000011_create_maintenance_tickets_table',1),(16,'2024_01_01_000012_create_announcements_table',1),(17,'2026_04_12_140325_create_permission_tables',1),(18,'2026_04_13_021155_create_settings_table',1),(19,'2026_04_13_021951_create_notifications_table',1),(20,'2026_05_24_000000_add_meter_indices_to_invoices_table',1),(21,'2026_05_24_091308_add_meter_indices_to_invoices_table',1),(22,'2026_05_24_094040_add_images_to_rooms_table',1),(23,'2026_06_01_000001_add_phone_to_users_table',1),(24,'2026_06_01_000002_add_reserved_status_to_rooms_table',1),(25,'2026_06_01_000003_extend_contracts_for_booking_workflow',1),(26,'2026_06_01_000004_extend_invoices_for_deposit_type',1),(27,'2026_06_01_000005_create_booking_requests_table',1),(28,'2026_06_01_000006_create_booking_request_audits_table',1),(29,'2026_10_26_000001_normalize_numeric_columns_and_add_query_indexes',1),(30,'2026_10_26_000002_update_demo_location_to_nghe_an',1),(31,'2026_10_26_000003_align_single_owner_branch_copy',1),(32,'2026_10_27_000001_rebrand_to_tro_nha_minh',1),(33,'2026_11_06_000001_add_verified_payment_orders',1),(34,'2026_11_06_000002_protect_rental_history',1),(35,'2026_11_06_000003_add_rental_operations',1),(36,'2026_11_06_000004_track_transferred_deposits',1);
/*!40000 ALTER TABLE `migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `model_has_permissions`
--

DROP TABLE IF EXISTS `model_has_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `model_has_permissions` (
  `permission_id` bigint unsigned NOT NULL,
  `model_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_id` bigint unsigned NOT NULL,
  PRIMARY KEY (`permission_id`,`model_id`,`model_type`),
  KEY `model_has_permissions_model_id_model_type_index` (`model_id`,`model_type`),
  CONSTRAINT `model_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `model_has_permissions`
--

LOCK TABLES `model_has_permissions` WRITE;
/*!40000 ALTER TABLE `model_has_permissions` DISABLE KEYS */;
/*!40000 ALTER TABLE `model_has_permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `model_has_roles`
--

DROP TABLE IF EXISTS `model_has_roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `model_has_roles` (
  `role_id` bigint unsigned NOT NULL,
  `model_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_id` bigint unsigned NOT NULL,
  PRIMARY KEY (`role_id`,`model_id`,`model_type`),
  KEY `model_has_roles_model_id_model_type_index` (`model_id`,`model_type`),
  CONSTRAINT `model_has_roles_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `model_has_roles`
--

LOCK TABLES `model_has_roles` WRITE;
/*!40000 ALTER TABLE `model_has_roles` DISABLE KEYS */;
INSERT INTO `model_has_roles` VALUES (1,'App\\Models\\User',1),(2,'App\\Models\\User',2),(3,'App\\Models\\User',3),(2,'App\\Models\\User',4),(2,'App\\Models\\User',5),(2,'App\\Models\\User',6),(2,'App\\Models\\User',7),(2,'App\\Models\\User',8),(2,'App\\Models\\User',9),(2,'App\\Models\\User',10),(2,'App\\Models\\User',11),(2,'App\\Models\\User',12),(2,'App\\Models\\User',13),(2,'App\\Models\\User',14),(2,'App\\Models\\User',15),(2,'App\\Models\\User',16);
/*!40000 ALTER TABLE `model_has_roles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `notifications`
--

DROP TABLE IF EXISTS `notifications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `notifications` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `notifiable_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `notifiable_id` bigint unsigned NOT NULL,
  `data` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `read_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `notifications_notifiable_type_notifiable_id_index` (`notifiable_type`,`notifiable_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notifications`
--

LOCK TABLES `notifications` WRITE;
/*!40000 ALTER TABLE `notifications` DISABLE KEYS */;
/*!40000 ALTER TABLE `notifications` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `password_reset_tokens`
--

DROP TABLE IF EXISTS `password_reset_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `password_reset_tokens`
--

LOCK TABLES `password_reset_tokens` WRITE;
/*!40000 ALTER TABLE `password_reset_tokens` DISABLE KEYS */;
/*!40000 ALTER TABLE `password_reset_tokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payment_orders`
--

DROP TABLE IF EXISTS `payment_orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payment_orders` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `invoice_id` bigint unsigned NOT NULL,
  `order_code` bigint unsigned NOT NULL,
  `amount` decimal(12,0) NOT NULL,
  `paid_amount` decimal(12,0) NOT NULL DEFAULT '0',
  `status` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `checkout_url` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `payment_orders_order_code_unique` (`order_code`),
  KEY `payment_orders_invoice_id_foreign` (`invoice_id`),
  CONSTRAINT `payment_orders_invoice_id_foreign` FOREIGN KEY (`invoice_id`) REFERENCES `invoices` (`id`) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payment_orders`
--

LOCK TABLES `payment_orders` WRITE;
/*!40000 ALTER TABLE `payment_orders` DISABLE KEYS */;
/*!40000 ALTER TABLE `payment_orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payment_resolutions`
--

DROP TABLE IF EXISTS `payment_resolutions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payment_resolutions` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `payment_id` bigint unsigned NOT NULL,
  `outcome` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `refund_amount` decimal(12,0) NOT NULL DEFAULT '0',
  `reference` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `evidence_path` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `reason` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `resolved_by` bigint unsigned NOT NULL,
  `resolved_at` timestamp NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `payment_resolutions_payment_id_unique` (`payment_id`),
  KEY `payment_resolutions_resolved_by_foreign` (`resolved_by`),
  KEY `payment_resolutions_resolved_at_index` (`resolved_at`),
  CONSTRAINT `payment_resolutions_payment_id_foreign` FOREIGN KEY (`payment_id`) REFERENCES `payments` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `payment_resolutions_resolved_by_foreign` FOREIGN KEY (`resolved_by`) REFERENCES `users` (`id`) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payment_resolutions`
--

LOCK TABLES `payment_resolutions` WRITE;
/*!40000 ALTER TABLE `payment_resolutions` DISABLE KEYS */;
/*!40000 ALTER TABLE `payment_resolutions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payments`
--

DROP TABLE IF EXISTS `payments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payments` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `invoice_id` bigint unsigned NOT NULL,
  `amount` decimal(12,0) NOT NULL COMMENT 'Số tiền đóng (VNĐ)',
  `method` enum('cash','transfer','other') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'cash' COMMENT 'cash: Tiền mặt | transfer: Chuyển khoản | other: Khác',
  `reference_code` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Mã giao dịch ngân hàng',
  `paid_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'Thời điểm thanh toán',
  `received_by` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Người thu tiền',
  `note` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `payment_order_id` bigint unsigned DEFAULT NULL,
  `gateway_reference` varchar(160) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `requires_review` tinyint(1) NOT NULL DEFAULT '0',
  `kind` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'receipt',
  PRIMARY KEY (`id`),
  UNIQUE KEY `payments_gateway_reference_unique` (`gateway_reference`),
  KEY `payments_payment_order_id_foreign` (`payment_order_id`),
  KEY `payments_invoice_id_foreign` (`invoice_id`),
  KEY `payments_kind_index` (`kind`),
  CONSTRAINT `payments_invoice_id_foreign` FOREIGN KEY (`invoice_id`) REFERENCES `invoices` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `payments_payment_order_id_foreign` FOREIGN KEY (`payment_order_id`) REFERENCES `payment_orders` (`id`) ON DELETE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=29 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payments`
--

LOCK TABLES `payments` WRITE;
/*!40000 ALTER TABLE `payments` DISABLE KEYS */;
INSERT INTO `payments` VALUES (1,1,3048500,'transfer',NULL,'2026-08-08 05:30:50','Admin',NULL,'2026-08-06 05:30:50','2026-08-05 05:30:50',NULL,NULL,0,'receipt'),(2,2,2820000,'transfer',NULL,'2026-09-09 05:30:50','Admin',NULL,'2026-09-09 05:30:50','2026-09-06 05:30:50',NULL,NULL,0,'receipt'),(3,4,2928000,'transfer','TXN579479','2026-08-05 05:30:50','Admin',NULL,'2026-08-07 05:30:50','2026-08-06 05:30:50',NULL,NULL,0,'receipt'),(4,5,2924000,'cash',NULL,'2026-09-08 05:30:50','Admin',NULL,'2026-09-07 05:30:50','2026-09-08 05:30:50',NULL,NULL,0,'receipt'),(5,7,4026500,'cash',NULL,'2026-08-07 05:30:50','Admin',NULL,'2026-08-06 05:30:50','2026-08-05 05:30:50',NULL,NULL,0,'receipt'),(6,8,3973500,'transfer','TXN892786','2026-09-06 05:30:50','Admin',NULL,'2026-09-05 05:30:50','2026-09-07 05:30:50',NULL,NULL,0,'receipt'),(7,10,3023500,'cash','TXN233641','2026-08-07 05:30:50','Admin',NULL,'2026-08-05 05:30:50','2026-08-07 05:30:50',NULL,NULL,0,'receipt'),(8,11,3138000,'transfer',NULL,'2026-09-08 05:30:50','Admin',NULL,'2026-09-06 05:30:50','2026-09-05 05:30:50',NULL,NULL,0,'receipt'),(9,13,4118000,'transfer','TXN939332','2026-08-05 05:30:50','Admin',NULL,'2026-08-06 05:30:50','2026-08-09 05:30:50',NULL,NULL,0,'receipt'),(10,14,4006000,'cash',NULL,'2026-09-07 05:30:50','Admin',NULL,'2026-09-08 05:30:50','2026-09-05 05:30:50',NULL,NULL,0,'receipt'),(11,16,2887000,'transfer','TXN592503','2026-08-06 05:30:50','Admin',NULL,'2026-08-08 05:30:50','2026-08-05 05:30:50',NULL,NULL,0,'receipt'),(12,17,2986500,'cash',NULL,'2026-09-06 05:30:50','Admin',NULL,'2026-09-07 05:30:50','2026-09-09 05:30:50',NULL,NULL,0,'receipt'),(13,19,3289000,'cash',NULL,'2026-08-05 05:30:50','Admin',NULL,'2026-08-05 05:30:50','2026-08-06 05:30:50',NULL,NULL,0,'receipt'),(14,20,3243500,'cash',NULL,'2026-09-08 05:30:50','Admin',NULL,'2026-09-05 05:30:50','2026-09-09 05:30:50',NULL,NULL,0,'receipt'),(15,22,3458500,'cash',NULL,'2026-08-09 05:30:50','Admin',NULL,'2026-08-07 05:30:50','2026-08-06 05:30:50',NULL,NULL,0,'receipt'),(16,23,3588000,'transfer',NULL,'2026-09-06 05:30:50','Admin',NULL,'2026-09-08 05:30:50','2026-09-08 05:30:50',NULL,NULL,0,'receipt'),(17,25,4421000,'cash',NULL,'2026-08-06 05:30:50','Admin',NULL,'2026-08-08 05:30:50','2026-08-05 05:30:50',NULL,NULL,0,'receipt'),(18,26,4421500,'transfer',NULL,'2026-09-05 05:30:50','Admin',NULL,'2026-09-05 05:30:50','2026-09-05 05:30:50',NULL,NULL,0,'receipt'),(19,28,4611000,'cash','TXN353083','2026-08-05 05:30:50','Admin',NULL,'2026-08-06 05:30:50','2026-08-05 05:30:50',NULL,NULL,0,'receipt'),(20,29,4581500,'transfer',NULL,'2026-09-09 05:30:50','Admin',NULL,'2026-09-05 05:30:50','2026-09-09 05:30:50',NULL,NULL,0,'receipt'),(21,31,4965500,'transfer',NULL,'2026-08-05 05:30:50','Admin',NULL,'2026-08-07 05:30:50','2026-08-08 05:30:50',NULL,NULL,0,'receipt'),(22,32,4886000,'cash','TXN693989','2026-09-05 05:30:50','Admin',NULL,'2026-09-08 05:30:50','2026-09-05 05:30:50',NULL,NULL,0,'receipt'),(23,34,5130000,'cash',NULL,'2026-08-08 05:30:50','Admin',NULL,'2026-08-09 05:30:50','2026-08-09 05:30:50',NULL,NULL,0,'receipt'),(24,35,4888500,'cash',NULL,'2026-09-09 05:30:50','Admin',NULL,'2026-09-05 05:30:50','2026-09-07 05:30:50',NULL,NULL,0,'receipt'),(25,37,4698500,'cash','TXN275173','2026-08-08 05:30:50','Admin',NULL,'2026-08-05 05:30:50','2026-08-05 05:30:50',NULL,NULL,0,'receipt'),(26,38,4757000,'cash','TXN878775','2026-09-06 05:30:50','Admin',NULL,'2026-09-06 05:30:50','2026-09-07 05:30:50',NULL,NULL,0,'receipt'),(27,40,5233000,'cash','TXN226042','2026-08-06 05:30:50','Admin',NULL,'2026-08-06 05:30:50','2026-08-09 05:30:50',NULL,NULL,0,'receipt'),(28,41,5312500,'transfer',NULL,'2026-09-06 05:30:50','Admin',NULL,'2026-09-05 05:30:50','2026-09-09 05:30:50',NULL,NULL,0,'receipt');
/*!40000 ALTER TABLE `payments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `permissions`
--

DROP TABLE IF EXISTS `permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `permissions` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `guard_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `permissions_name_guard_name_unique` (`name`,`guard_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `permissions`
--

LOCK TABLES `permissions` WRITE;
/*!40000 ALTER TABLE `permissions` DISABLE KEYS */;
/*!40000 ALTER TABLE `permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `personal_access_tokens`
--

DROP TABLE IF EXISTS `personal_access_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `personal_access_tokens` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `tokenable_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint unsigned NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text COLLATE utf8mb4_unicode_ci,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `personal_access_tokens`
--

LOCK TABLES `personal_access_tokens` WRITE;
/*!40000 ALTER TABLE `personal_access_tokens` DISABLE KEYS */;
/*!40000 ALTER TABLE `personal_access_tokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reminder_deliveries`
--

DROP TABLE IF EXISTS `reminder_deliveries`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `reminder_deliveries` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `delivery_key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint unsigned NOT NULL,
  `kind` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `subject_type` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `subject_id` bigint unsigned NOT NULL,
  `sent_at` timestamp NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `reminder_deliveries_delivery_key_unique` (`delivery_key`),
  KEY `reminder_deliveries_user_id_foreign` (`user_id`),
  KEY `reminder_deliveries_sent_at_index` (`sent_at`),
  CONSTRAINT `reminder_deliveries_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reminder_deliveries`
--

LOCK TABLES `reminder_deliveries` WRITE;
/*!40000 ALTER TABLE `reminder_deliveries` DISABLE KEYS */;
/*!40000 ALTER TABLE `reminder_deliveries` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `role_has_permissions`
--

DROP TABLE IF EXISTS `role_has_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `role_has_permissions` (
  `permission_id` bigint unsigned NOT NULL,
  `role_id` bigint unsigned NOT NULL,
  PRIMARY KEY (`permission_id`,`role_id`),
  KEY `role_has_permissions_role_id_foreign` (`role_id`),
  CONSTRAINT `role_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE,
  CONSTRAINT `role_has_permissions_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `role_has_permissions`
--

LOCK TABLES `role_has_permissions` WRITE;
/*!40000 ALTER TABLE `role_has_permissions` DISABLE KEYS */;
/*!40000 ALTER TABLE `role_has_permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `roles`
--

DROP TABLE IF EXISTS `roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `roles` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `guard_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `roles_name_guard_name_unique` (`name`,`guard_name`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `roles`
--

LOCK TABLES `roles` WRITE;
/*!40000 ALTER TABLE `roles` DISABLE KEYS */;
INSERT INTO `roles` VALUES (1,'admin','web','2026-11-26 05:30:47','2026-11-26 05:30:47'),(2,'tenant','web','2026-11-26 05:30:47','2026-11-26 05:30:47'),(3,'customer','web','2026-11-26 05:30:47','2026-11-26 05:30:47');
/*!40000 ALTER TABLE `roles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `room_services`
--

DROP TABLE IF EXISTS `room_services`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `room_services` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `room_id` bigint unsigned NOT NULL,
  `service_id` bigint unsigned NOT NULL,
  `custom_price` decimal(12,0) DEFAULT NULL COMMENT 'Giá ghi đè riêng cho phòng, NULL = dùng giá mặc định service',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `room_services_room_id_service_id_unique` (`room_id`,`service_id`),
  KEY `room_services_service_id_foreign` (`service_id`),
  CONSTRAINT `room_services_room_id_foreign` FOREIGN KEY (`room_id`) REFERENCES `rooms` (`id`) ON DELETE CASCADE,
  CONSTRAINT `room_services_service_id_foreign` FOREIGN KEY (`service_id`) REFERENCES `services` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=105 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `room_services`
--

LOCK TABLES `room_services` WRITE;
/*!40000 ALTER TABLE `room_services` DISABLE KEYS */;
INSERT INTO `room_services` VALUES (1,1,3,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(2,1,4,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(3,1,1,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(4,1,2,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(5,2,3,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(6,2,4,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(7,2,1,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(8,2,2,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(9,3,3,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(10,3,4,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(11,3,1,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(12,3,2,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(13,5,3,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(14,5,4,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(15,5,1,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(16,5,2,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(17,6,3,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(18,6,4,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(19,6,1,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(20,6,2,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(21,8,3,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(22,8,4,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(23,8,1,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(24,8,2,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(25,4,3,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(26,4,4,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(27,4,1,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(28,4,2,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(29,7,3,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(30,7,4,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(31,7,1,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(32,7,2,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(33,9,3,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(34,9,4,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(35,9,1,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(36,9,2,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(37,10,3,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(38,10,4,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(39,10,1,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(40,10,2,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(41,11,3,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(42,11,4,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(43,11,1,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(44,11,2,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(45,12,3,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(46,12,4,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(47,12,1,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(48,12,2,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(49,13,3,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(50,13,4,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(51,13,1,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(52,13,2,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(53,14,3,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(54,14,4,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(55,14,1,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(56,14,2,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(57,15,1,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(58,15,2,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(59,15,3,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(60,15,4,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(61,16,1,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(62,16,2,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(63,16,3,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(64,16,4,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(65,17,1,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(66,17,2,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(67,17,3,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(68,17,4,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(69,18,1,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(70,18,2,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(71,18,3,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(72,18,4,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(73,19,1,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(74,19,2,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(75,19,3,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(76,19,4,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(77,20,1,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(78,20,2,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(79,20,3,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(80,20,4,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(81,21,1,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(82,21,2,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(83,21,3,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(84,21,4,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(85,22,1,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(86,22,2,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(87,22,3,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(88,22,4,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(89,23,1,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(90,23,2,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(91,23,3,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(92,23,4,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(93,24,1,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(94,24,2,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(95,24,3,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(96,24,4,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(97,25,1,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(98,25,2,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(99,25,3,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(100,25,4,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(101,26,1,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(102,26,2,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(103,26,3,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(104,26,4,NULL,1,'2026-11-26 05:30:48','2026-11-26 05:30:48');
/*!40000 ALTER TABLE `room_services` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `room_types`
--

DROP TABLE IF EXISTS `room_types`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `room_types` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'VD: Phòng đơn, Phòng đôi, Studio',
  `default_price` decimal(12,0) NOT NULL DEFAULT '0' COMMENT 'Giá thuê mặc định (VNĐ/tháng)',
  `description` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `room_types`
--

LOCK TABLES `room_types` WRITE;
/*!40000 ALTER TABLE `room_types` DISABLE KEYS */;
INSERT INTO `room_types` VALUES (1,'Phòng đơn',2500000,'Phòng cho 1-2 người, khoảng 20m²','2026-11-26 05:30:48','2026-11-26 05:30:48'),(2,'Phòng đôi',3500000,'Phòng cho 3-4 người, khoảng 30m²','2026-11-26 05:30:48','2026-11-26 05:30:48');
/*!40000 ALTER TABLE `room_types` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rooms`
--

DROP TABLE IF EXISTS `rooms`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rooms` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `house_id` bigint unsigned NOT NULL,
  `room_type_id` bigint unsigned DEFAULT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'Tên/Số phòng, VD: P101, P201',
  `floor` smallint unsigned NOT NULL DEFAULT '1',
  `price` decimal(12,0) NOT NULL COMMENT 'Giá thuê thực tế (VNĐ/tháng)',
  `area` decimal(8,2) DEFAULT NULL COMMENT 'Diện tích (m²)',
  `max_occupants` tinyint unsigned NOT NULL DEFAULT '4',
  `status` enum('available','reserved','rented','maintenance') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'available',
  `description` text COLLATE utf8mb4_unicode_ci,
  `image_path` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `images` json DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `rooms_room_type_id_foreign` (`room_type_id`),
  KEY `rooms_house_status_index` (`house_id`,`status`),
  CONSTRAINT `rooms_house_id_foreign` FOREIGN KEY (`house_id`) REFERENCES `houses` (`id`) ON DELETE CASCADE,
  CONSTRAINT `rooms_room_type_id_foreign` FOREIGN KEY (`room_type_id`) REFERENCES `room_types` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=27 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rooms`
--

LOCK TABLES `rooms` WRITE;
/*!40000 ALTER TABLE `rooms` DISABLE KEYS */;
INSERT INTO `rooms` VALUES (1,1,1,'P101',1,2500000,20.00,2,'rented',NULL,NULL,'[\"https://pt123.cdn.static123.com/images/thumbs/450x300/fit/2024/02/28/cn_1709111977.jpg\", \"https://pt123.cdn.static123.com/images/thumbs/450x300/fit/2025/03/03/z6368800725545-754ab41777ec750f290a6703e1466fa8_1740970489.jpg\", \"https://pt123.cdn.static123.com/images/thumbs/450x300/fit/2024/03/26/z5269430751734-dcbdff397abf1fb6a6fe553c824ddc8a_1711423897.jpg\"]','2026-11-26 05:30:48','2026-11-26 05:30:48'),(2,1,1,'P102',1,2500000,20.00,2,'rented',NULL,NULL,'[\"https://pt123.cdn.static123.com/images/thumbs/450x300/fit/2024/03/25/z5269434488355-cbb49298dd907bb91d9b963b3b2cef9d_1711339055.jpg\", \"https://pt123.cdn.static123.com/images/thumbs/450x300/fit/2020/03/25/received-512538409430383_1585146194.jpg\", \"https://pt123.cdn.static123.com/images/thumbs/450x300/fit/2025/06/04/z6671573033028-0e2e7d082e9b1ba0c7c10dc18d51fed6_1749032875.jpg\"]','2026-11-26 05:30:48','2026-11-26 05:30:48'),(3,1,1,'P103',1,2500000,20.00,2,'available',NULL,NULL,'[\"https://pt123.cdn.static123.com/images/thumbs/450x300/fit/2020/06/08/20190707-180739_1591600775.jpg\", \"https://pt123.cdn.static123.com/images/thumbs/450x300/fit/2024/03/26/z5269430751734-dcbdff397abf1fb6a6fe553c824ddc8a_1711423897.jpg\", \"https://pt123.cdn.static123.com/images/thumbs/450x300/fit/2025/03/03/z6368800725545-754ab41777ec750f290a6703e1466fa8_1740970489.jpg\"]','2026-11-26 05:30:48','2026-11-26 05:30:48'),(4,1,2,'P104',1,3500000,30.00,4,'rented',NULL,NULL,'[\"https://pt123.cdn.static123.com/images/thumbs/450x300/fit/2026/03/30/phong-tro-thanh-pho-vinh-nghe-an_1774844076.jpg\", \"https://pt123.cdn.static123.com/images/thumbs/450x300/fit/2020/06/08/20190707-180739_1591600775.jpg\", \"https://pt123.cdn.static123.com/images/thumbs/450x300/fit/2025/03/03/z6368800725545-754ab41777ec750f290a6703e1466fa8_1740970489.jpg\"]','2026-11-26 05:30:48','2026-11-26 05:30:48'),(5,1,1,'P201',2,2500000,20.00,2,'rented',NULL,NULL,'[\"https://pt123.cdn.static123.com/images/thumbs/450x300/fit/2020/06/08/20190707-180739_1591600775.jpg\", \"https://pt123.cdn.static123.com/images/thumbs/450x300/fit/2024/03/25/z5269434488355-cbb49298dd907bb91d9b963b3b2cef9d_1711339055.jpg\", \"https://pt123.cdn.static123.com/images/thumbs/450x300/fit/2025/03/03/z6368800725545-754ab41777ec750f290a6703e1466fa8_1740970489.jpg\"]','2026-11-26 05:30:48','2026-11-26 05:30:48'),(6,1,1,'P202',2,2500000,20.00,2,'maintenance',NULL,NULL,'[\"https://pt123.cdn.static123.com/images/thumbs/450x300/fit/2020/06/08/20190707-180739_1591600775.jpg\", \"https://pt123.cdn.static123.com/images/thumbs/450x300/fit/2025/08/02/1_1754121247.jpg\", \"https://pt123.cdn.static123.com/images/thumbs/450x300/fit/2020/06/08/20190707-180739_1591600775.jpg\"]','2026-11-26 05:30:48','2026-11-26 05:30:48'),(7,1,2,'P203',2,3500000,30.00,4,'rented',NULL,NULL,'[\"https://pt123.cdn.static123.com/images/thumbs/450x300/fit/2020/06/08/20190707-180739_1591600775.jpg\", \"https://pt123.cdn.static123.com/images/thumbs/450x300/fit/2024/03/26/z5269430751734-dcbdff397abf1fb6a6fe553c824ddc8a_1711423897.jpg\", \"https://pt123.cdn.static123.com/images/thumbs/450x300/fit/2020/06/08/20190707-180739_1591600775.jpg\"]','2026-11-26 05:30:48','2026-11-26 05:30:48'),(8,1,1,'P204',2,2500000,20.00,2,'rented',NULL,NULL,'[\"https://pt123.cdn.static123.com/images/thumbs/450x300/fit/2020/06/08/20190707-180739_1591600775.jpg\", \"https://pt123.cdn.static123.com/images/thumbs/450x300/fit/2020/06/08/20190707-180739_1591600775.jpg\", \"https://pt123.cdn.static123.com/images/thumbs/450x300/fit/2020/06/08/20190707-180739_1591600775.jpg\"]','2026-11-26 05:30:48','2026-11-26 05:30:48'),(9,2,2,'A01',1,4000000,35.00,4,'rented',NULL,NULL,'[\"https://pt123.cdn.static123.com/images/thumbs/450x300/fit/2025/03/03/z6368800725545-754ab41777ec750f290a6703e1466fa8_1740970489.jpg\", \"https://pt123.cdn.static123.com/images/thumbs/450x300/fit/2025/07/12/1000076287_1752333326.jpg\", \"https://pt123.cdn.static123.com/images/thumbs/450x300/fit/2020/03/25/received-512538409430383_1585146194.jpg\"]','2026-11-26 05:30:48','2026-11-26 05:30:48'),(10,2,2,'A02',1,4000000,35.00,4,'rented',NULL,NULL,'[\"https://pt123.cdn.static123.com/images/thumbs/450x300/fit/2026/03/30/phong-tro-thanh-pho-vinh-nghe-an_1774844076.jpg\", \"https://pt123.cdn.static123.com/images/thumbs/450x300/fit/2024/02/28/cn_1709111977.jpg\", \"https://pt123.cdn.static123.com/images/thumbs/450x300/fit/2025/08/02/1_1754121247.jpg\"]','2026-11-26 05:30:48','2026-11-26 05:30:48'),(11,2,2,'A03',1,4000000,35.00,4,'available',NULL,NULL,'[\"https://pt123.cdn.static123.com/images/thumbs/450x300/fit/2025/08/02/1_1754121247.jpg\", \"https://pt123.cdn.static123.com/images/thumbs/450x300/fit/2026/03/30/phong-tro-thanh-pho-vinh-nghe-an_1774844076.jpg\", \"https://pt123.cdn.static123.com/images/thumbs/450x300/fit/2026/03/30/phong-tro-thanh-pho-vinh-nghe-an_1774844076.jpg\"]','2026-11-26 05:30:48','2026-11-26 05:30:48'),(12,2,2,'B01',2,4500000,40.00,4,'rented',NULL,NULL,'[\"https://pt123.cdn.static123.com/images/thumbs/450x300/fit/2026/03/30/phong-tro-thanh-pho-vinh-nghe-an_1774844076.jpg\", \"https://pt123.cdn.static123.com/images/thumbs/450x300/fit/2025/03/03/z6368800725545-754ab41777ec750f290a6703e1466fa8_1740970489.jpg\", \"https://pt123.cdn.static123.com/images/thumbs/450x300/fit/2024/02/28/cn_1709111977.jpg\"]','2026-11-26 05:30:48','2026-11-26 05:30:48'),(13,2,2,'B02',2,4500000,40.00,4,'rented',NULL,NULL,'[\"https://pt123.cdn.static123.com/images/thumbs/450x300/fit/2020/06/08/20190707-180739_1591600775.jpg\", \"https://pt123.cdn.static123.com/images/thumbs/450x300/fit/2025/06/04/z6671573033028-0e2e7d082e9b1ba0c7c10dc18d51fed6_1749032875.jpg\", \"https://pt123.cdn.static123.com/images/thumbs/450x300/fit/2026/03/30/phong-tro-thanh-pho-vinh-nghe-an_1774844076.jpg\"]','2026-11-26 05:30:48','2026-11-26 05:30:48'),(14,2,2,'B03',2,4500000,40.00,4,'available',NULL,NULL,'[\"https://pt123.cdn.static123.com/images/thumbs/450x300/fit/2025/06/04/z6671573033028-0e2e7d082e9b1ba0c7c10dc18d51fed6_1749032875.jpg\", \"https://pt123.cdn.static123.com/images/thumbs/450x300/fit/2025/07/12/1000076287_1752333326.jpg\", \"https://pt123.cdn.static123.com/images/thumbs/450x300/fit/2024/03/25/z5269434488355-cbb49298dd907bb91d9b963b3b2cef9d_1711339055.jpg\"]','2026-11-26 05:30:48','2026-11-26 05:30:48'),(15,1,1,'P301',3,2500000,20.00,2,'available','Phòng tầng 3 thoáng, có cửa sổ lớn và khu để xe chung.',NULL,'[\"https://pt123.cdn.static123.com/images/thumbs/450x300/fit/2026/03/30/phong-tro-thanh-pho-vinh-nghe-an_1774844076.jpg\", \"https://pt123.cdn.static123.com/images/thumbs/450x300/fit/2025/08/02/1_1754121247.jpg\"]','2026-11-26 05:30:48','2026-11-26 05:30:48'),(16,1,1,'P302',3,2500000,20.00,2,'available','Phòng sạch sẽ, phù hợp một đến hai người ở.',NULL,'[\"https://pt123.cdn.static123.com/images/thumbs/450x300/fit/2025/08/02/1_1754121247.jpg\", \"https://pt123.cdn.static123.com/images/thumbs/450x300/fit/2025/07/12/1000076287_1752333326.jpg\"]','2026-11-26 05:30:48','2026-11-26 05:30:48'),(17,1,1,'P303',3,2800000,24.00,2,'rented','Phòng có ban công, gần khu sinh hoạt chung.',NULL,'[\"https://pt123.cdn.static123.com/images/thumbs/450x300/fit/2025/07/12/1000076287_1752333326.jpg\", \"https://pt123.cdn.static123.com/images/thumbs/450x300/fit/2025/06/04/z6671573033028-0e2e7d082e9b1ba0c7c10dc18d51fed6_1749032875.jpg\"]','2026-11-26 05:30:48','2026-11-26 05:30:48'),(18,1,2,'P304',3,3000000,25.00,2,'available','Phòng rộng, nhiều ánh sáng tự nhiên, có chỗ nấu ăn nhỏ.',NULL,'[\"https://pt123.cdn.static123.com/images/thumbs/450x300/fit/2025/06/04/z6671573033028-0e2e7d082e9b1ba0c7c10dc18d51fed6_1749032875.jpg\", \"https://pt123.cdn.static123.com/images/thumbs/450x300/fit/2025/03/03/z6368800725545-754ab41777ec750f290a6703e1466fa8_1740970489.jpg\"]','2026-11-26 05:30:48','2026-11-26 05:30:48'),(19,1,2,'P305',3,3000000,25.00,2,'rented','Phòng đôi rộng rãi, an ninh và yên tĩnh.',NULL,'[\"https://pt123.cdn.static123.com/images/thumbs/450x300/fit/2025/03/03/z6368800725545-754ab41777ec750f290a6703e1466fa8_1740970489.jpg\", \"https://pt123.cdn.static123.com/images/thumbs/450x300/fit/2026/03/30/phong-tro-thanh-pho-vinh-nghe-an_1774844076.jpg\"]','2026-11-26 05:30:48','2026-11-26 05:30:48'),(20,1,2,'P306',3,3200000,28.00,3,'available','Phòng cuối dãy, thoáng hai mặt và có khu phơi đồ.',NULL,'[\"https://pt123.cdn.static123.com/images/thumbs/450x300/fit/2026/03/30/phong-tro-thanh-pho-vinh-nghe-an_1774844076.jpg\", \"https://pt123.cdn.static123.com/images/thumbs/450x300/fit/2025/08/02/1_1754121247.jpg\"]','2026-11-26 05:30:48','2026-11-26 05:30:48'),(21,2,2,'C01',3,4200000,34.00,4,'available','Căn hộ mini có nội thất cơ bản, thang máy và máy giặt chung.',NULL,'[\"https://pt123.cdn.static123.com/images/thumbs/450x300/fit/2025/08/02/1_1754121247.jpg\", \"https://pt123.cdn.static123.com/images/thumbs/450x300/fit/2025/07/12/1000076287_1752333326.jpg\"]','2026-11-26 05:30:48','2026-11-26 05:30:48'),(22,2,2,'C02',3,4200000,34.00,4,'rented','Căn hộ mini sáng thoáng, phù hợp gia đình nhỏ.',NULL,'[\"https://pt123.cdn.static123.com/images/thumbs/450x300/fit/2025/07/12/1000076287_1752333326.jpg\", \"https://pt123.cdn.static123.com/images/thumbs/450x300/fit/2025/06/04/z6671573033028-0e2e7d082e9b1ba0c7c10dc18d51fed6_1749032875.jpg\"]','2026-11-26 05:30:48','2026-11-26 05:30:48'),(23,2,2,'C03',3,4500000,38.00,4,'available','Phòng có khu bếp riêng và không gian sinh hoạt rộng.',NULL,'[\"https://pt123.cdn.static123.com/images/thumbs/450x300/fit/2025/06/04/z6671573033028-0e2e7d082e9b1ba0c7c10dc18d51fed6_1749032875.jpg\", \"https://pt123.cdn.static123.com/images/thumbs/450x300/fit/2025/03/03/z6368800725545-754ab41777ec750f290a6703e1466fa8_1740970489.jpg\"]','2026-11-26 05:30:48','2026-11-26 05:30:48'),(24,2,2,'C04',4,4500000,38.00,4,'available','Phòng tầng cao, yên tĩnh, có ban công nhìn ra thành phố.',NULL,'[\"https://pt123.cdn.static123.com/images/thumbs/450x300/fit/2025/03/03/z6368800725545-754ab41777ec750f290a6703e1466fa8_1740970489.jpg\", \"https://pt123.cdn.static123.com/images/thumbs/450x300/fit/2026/03/30/phong-tro-thanh-pho-vinh-nghe-an_1774844076.jpg\"]','2026-11-26 05:30:48','2026-11-26 05:30:48'),(25,2,2,'C05',4,4800000,42.00,4,'rented','Căn hộ mini đầy đủ nội thất cơ bản.',NULL,'[\"https://pt123.cdn.static123.com/images/thumbs/450x300/fit/2026/03/30/phong-tro-thanh-pho-vinh-nghe-an_1774844076.jpg\", \"https://pt123.cdn.static123.com/images/thumbs/450x300/fit/2025/08/02/1_1754121247.jpg\"]','2026-11-26 05:30:48','2026-11-26 05:30:48'),(26,2,2,'C06',4,5000000,45.00,4,'available','Căn góc rộng, có hai cửa sổ và không gian làm việc riêng.',NULL,'[\"https://pt123.cdn.static123.com/images/thumbs/450x300/fit/2025/08/02/1_1754121247.jpg\", \"https://pt123.cdn.static123.com/images/thumbs/450x300/fit/2025/07/12/1000076287_1752333326.jpg\"]','2026-11-26 05:30:48','2026-11-26 05:30:48');
/*!40000 ALTER TABLE `rooms` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `services`
--

DROP TABLE IF EXISTS `services`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `services` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'VD: Tiền điện, Tiền nước, Rác, Wifi, Xe máy',
  `price` decimal(12,0) NOT NULL COMMENT 'Đơn giá',
  `unit` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'tháng' COMMENT 'VD: kWh, m³, tháng, xe',
  `type` enum('electricity','water','fixed','other') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'fixed' COMMENT 'electricity: Điện | water: Nước | fixed: Phí cố định | other: Khác',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `description` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `services`
--

LOCK TABLES `services` WRITE;
/*!40000 ALTER TABLE `services` DISABLE KEYS */;
INSERT INTO `services` VALUES (1,'Tiền điện',3500,'kWh','electricity',1,NULL,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(2,'Tiền nước',15000,'m³','water',1,NULL,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(3,'Phí rác',20000,'tháng','fixed',1,NULL,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(4,'Phí Wifi',100000,'tháng','fixed',1,NULL,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(5,'Giữ xe máy',100000,'xe','other',1,NULL,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(6,'Giữ xe đạp',30000,'xe','other',1,NULL,'2026-11-26 05:30:48','2026-11-26 05:30:48');
/*!40000 ALTER TABLE `services` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `settings`
--

DROP TABLE IF EXISTS `settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `settings` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` text COLLATE utf8mb4_unicode_ci,
  `group` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'general' COMMENT 'general|finance|notification',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `settings_key_unique` (`key`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `settings`
--

LOCK TABLES `settings` WRITE;
/*!40000 ALTER TABLE `settings` DISABLE KEYS */;
INSERT INTO `settings` VALUES (1,'site_name','Trọ Nhà Mình','general','2026-11-26 05:30:45','2026-11-26 05:30:46'),(2,'site_tagline','Phòng trọ tại Vinh, Nghệ An','general','2026-11-26 05:30:45','2026-11-26 05:30:46'),(3,'contact_email',NULL,'general','2026-11-26 05:30:45','2026-11-26 05:30:46'),(4,'contact_phone','0901 234 567','general','2026-11-26 05:30:45','2026-11-26 05:30:45'),(5,'contact_address','Số 12, đường Nguyễn Sỹ Sách, TP. Vinh, Nghệ An','general','2026-11-26 05:30:45','2026-11-26 05:30:45'),(6,'currency','VND','finance','2026-11-26 05:30:45','2026-11-26 05:30:45'),(7,'vat_rate','0','finance','2026-11-26 05:30:45','2026-11-26 05:30:45'),(8,'late_fee_rate','2','finance','2026-11-26 05:30:45','2026-11-26 05:30:45'),(9,'invoice_due_days','10','finance','2026-11-26 05:30:45','2026-11-26 05:30:45'),(10,'notify_new_invoice','1','notification','2026-11-26 05:30:45','2026-11-26 05:30:45'),(11,'notify_overdue','1','notification','2026-11-26 05:30:45','2026-11-26 05:30:45'),(12,'notify_maintenance','1','notification','2026-11-26 05:30:45','2026-11-26 05:30:45');
/*!40000 ALTER TABLE `settings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tenants`
--

DROP TABLE IF EXISTS `tenants`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tenants` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `cccd` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Số CCCD/CMND',
  `phone` varchar(15) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` text COLLATE utf8mb4_unicode_ci COMMENT 'Địa chỉ thường trú',
  `hometown` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Quê quán',
  `birthday` date DEFAULT NULL,
  `gender` enum('male','female','other') COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `avatar_path` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Ảnh đại diện',
  `cccd_front_path` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Ảnh CCCD mặt trước',
  `cccd_back_path` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Ảnh CCCD mặt sau',
  `emergency_contact_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Người liên hệ khẩn cấp',
  `emergency_contact_phone` varchar(15) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `tenants_cccd_unique` (`cccd`),
  KEY `tenants_user_id_foreign` (`user_id`),
  CONSTRAINT `tenants_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tenants`
--

LOCK TABLES `tenants` WRITE;
/*!40000 ALTER TABLE `tenants` DISABLE KEYS */;
INSERT INTO `tenants` VALUES (1,2,'0834605704','0970725710','442 Đường số 12, TP.HCM','Nghệ An','2005-12-03','male',NULL,NULL,NULL,NULL,NULL,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(2,4,'0823353442','0955903840','363 Đường số 49, TP.HCM','Thanh Hóa','1998-11-04','female',NULL,NULL,NULL,NULL,NULL,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(3,5,'0135588865','0912404019','156 Đường số 42, TP.HCM','Hà Tĩnh','1999-01-29','male',NULL,NULL,NULL,NULL,NULL,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(4,6,'0935031052','0944971343','354 Đường số 34, TP.HCM','Quảng Bình','2003-05-20','female',NULL,NULL,NULL,NULL,NULL,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(5,7,'0818330911','0983957978','408 Đường số 40, TP.HCM','Bình Định','2007-06-26','male',NULL,NULL,NULL,NULL,NULL,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(6,8,'0355352571','0925964344','398 Đường số 22, TP.HCM','Quảng Ngãi','1997-11-08','female',NULL,NULL,NULL,NULL,NULL,'2026-11-26 05:30:49','2026-11-26 05:30:49'),(7,9,'0249494656','0976224716','667 Đường số 17, TP.HCM','Đà Nẵng','1999-03-14','male',NULL,NULL,NULL,NULL,NULL,'2026-11-26 05:30:49','2026-11-26 05:30:49'),(8,10,'0407958400','0935781243','262 Đường số 15, TP.HCM','Huế','2004-01-31','female',NULL,NULL,NULL,NULL,NULL,'2026-11-26 05:30:49','2026-11-26 05:30:49'),(9,11,'0883443104','0970387267','661 Đường số 48, TP.HCM','Ninh Bình','2003-12-30','male',NULL,NULL,NULL,NULL,NULL,'2026-11-26 05:30:49','2026-11-26 05:30:49'),(10,12,'0947883442','0976362720','93 Đường số 16, TP.HCM','Nam Định','2007-03-09','female',NULL,NULL,NULL,NULL,NULL,'2026-11-26 05:30:50','2026-11-26 05:30:50'),(11,13,'0973410286','0914682607','137 Đường số 25, TP.HCM','Nghệ An','1996-07-19','male',NULL,NULL,NULL,NULL,NULL,'2026-11-26 05:30:50','2026-11-26 05:30:50'),(12,14,'0274446800','0979376003','845 Đường số 47, TP.HCM','Thanh Hóa','1999-09-25','female',NULL,NULL,NULL,NULL,NULL,'2026-11-26 05:30:50','2026-11-26 05:30:50'),(13,15,'0794709079','0938655894','548 Đường số 41, TP.HCM','Hà Tĩnh','1996-05-18','male',NULL,NULL,NULL,NULL,NULL,'2026-11-26 05:30:50','2026-11-26 05:30:50'),(14,16,'0136036939','0994196468','176 Đường số 25, TP.HCM','Quảng Bình','2004-10-12','female',NULL,NULL,NULL,NULL,NULL,'2026-11-26 05:30:50','2026-11-26 05:30:50');
/*!40000 ALTER TABLE `tenants` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(15) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'Quản Trị Viên','admin@demo.com',NULL,NULL,'$2y$12$BTBD9QXyG1gm9ygTCvHuaeOL/QsIs6/2UiW9lqyZflTuoINVcAXeS',NULL,'2026-11-26 05:30:47','2026-11-26 05:30:47'),(2,'Nguyễn Văn An','tenant@demo.com',NULL,NULL,'$2y$12$Eul7uE89XFdtQm6pOc0WCud4pzmrD8vbLFJ83otTKTRuTam3OBidW',NULL,'2026-11-26 05:30:47','2026-11-26 05:30:47'),(3,'Khách Đăng Ký','customer@demo.com',NULL,NULL,'$2y$12$ljGlIwBR9KyXe0cYEQEFleV31c.tI0j6IrM.erGuohPPAebF6eq3W','Sm94R8K8JCNrWch429QszaQpiQhbGc91t8e8a8mUsFPBz4mQNbhLOrKwAqeK','2026-11-26 05:30:47','2026-11-26 05:30:47'),(4,'Trần Thị Bình','tenant2@demo.com',NULL,NULL,'$2y$12$wqwxXiLu4jReTP7UJ8tpoeI0zQdg64TSqMKhQi7HU7Q40nj3Mhz1C',NULL,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(5,'Lê Văn Cường','tenant3@demo.com',NULL,NULL,'$2y$12$Ww3HVmZIzOSeXsEMeHW5s.txPIlJ2JSNMTA6ufWDgK/dFMMoQBvdK',NULL,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(6,'Phạm Thị Dung','tenant4@demo.com',NULL,NULL,'$2y$12$Qq.bzNwk/BbzpuXKJPP9h.7mwg6ZmahtbWz/Kc3g9pZyer6T3G8uC',NULL,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(7,'Hoàng Văn Em','tenant5@demo.com',NULL,NULL,'$2y$12$XytMpjkmj/g8hqTA8bYs5u7JH2wsFsnX8hABbPZciSpYuoPao4Jbq',NULL,'2026-11-26 05:30:48','2026-11-26 05:30:48'),(8,'Đỗ Thị Phương','tenant6@demo.com',NULL,NULL,'$2y$12$kxP8fjccdYq86APBNtVLUO6z.skX0J2pmIyH7yy.RT/DGWpMLYKJC',NULL,'2026-11-26 05:30:49','2026-11-26 05:30:49'),(9,'Vũ Văn Giang','tenant7@demo.com',NULL,NULL,'$2y$12$v5EFzOTvRYNKTZ4lM5lAyO06lF97/EmVqlR4CReRriWdlGu7m2WKC',NULL,'2026-11-26 05:30:49','2026-11-26 05:30:49'),(10,'Bùi Thị Hoa','tenant8@demo.com',NULL,NULL,'$2y$12$J9xB42SZjruB4ggmZmzLduQ8GApRtKgyTwU0l5VFagk7sU7ve3d6.',NULL,'2026-11-26 05:30:49','2026-11-26 05:30:49'),(11,'Đặng Văn Hùng','tenant9@demo.com',NULL,NULL,'$2y$12$C/uyNUQU2sCjQLHYuZy8IuxBci.t0mTv6W9zf0GU/xxUyMUAd7Bzm',NULL,'2026-11-26 05:30:49','2026-11-26 05:30:49'),(12,'Ngô Thị Kim','tenant10@demo.com',NULL,NULL,'$2y$12$3yI1fFXUTyoN9xNVlOvsfOPfqRX5z4B9ky64Mmxr.LezDTbpDe2vi',NULL,'2026-11-26 05:30:50','2026-11-26 05:30:50'),(13,'Nguyễn Văn An','tenant11@demo.com',NULL,NULL,'$2y$12$L.wt.lHPp.fg3NKh4dh6FuThtuXpAzbLV96F0fEw4gBN3uOybezDq',NULL,'2026-11-26 05:30:50','2026-11-26 05:30:50'),(14,'Trần Thị Bình','tenant12@demo.com',NULL,NULL,'$2y$12$zhXNwUb1XDcg2h7YPH9iWuuamzNQL1DutIos0BP2/H6/jVPcd6fzq',NULL,'2026-11-26 05:30:50','2026-11-26 05:30:50'),(15,'Lê Văn Cường','tenant13@demo.com',NULL,NULL,'$2y$12$OHrpmZoCl/XpNztwFBb3o.xjTxVKrKppnt5ygSspQNsDKc88w8oBO',NULL,'2026-11-26 05:30:50','2026-11-26 05:30:50'),(16,'Phạm Thị Dung','tenant14@demo.com',NULL,NULL,'$2y$12$euxd/Rr0OuUKJGgrIntKDOoslQ1Xo26wTJpwPehuOXEwf2xSSa1K6',NULL,'2026-11-26 05:30:50','2026-11-26 05:30:50');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'quanliphongtro_preview_20261126'
--

--
-- Dumping routines for database 'quanliphongtro_preview_20261126'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-11-26 20:31:33
