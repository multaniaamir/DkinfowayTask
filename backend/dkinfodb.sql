-- MySQL dump 10.13  Distrib 8.0.42, for Win64 (x86_64)
--
-- Host: localhost    Database: dkinfoway_task
-- ------------------------------------------------------
-- Server version	8.0.42

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `cache`
--

DROP TABLE IF EXISTS `cache`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cache`
--

LOCK TABLES `cache` WRITE;
/*!40000 ALTER TABLE `cache` DISABLE KEYS */;
INSERT INTO `cache` VALUES ('laravel-cache-a75f3f172bfb296f2e10cbfc6dfc1883','i:1;',1770291702),('laravel-cache-a75f3f172bfb296f2e10cbfc6dfc1883:timer','i:1770291702;',1770291702),('laravel-cache-f1f70ec40aaa556905d4a030501c0ba4','i:2;',1770291813),('laravel-cache-f1f70ec40aaa556905d4a030501c0ba4:timer','i:1770291813;',1770291813);
/*!40000 ALTER TABLE `cache` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cache_locks`
--

DROP TABLE IF EXISTS `cache_locks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_locks_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cache_locks`
--

LOCK TABLES `cache_locks` WRITE;
/*!40000 ALTER TABLE `cache_locks` DISABLE KEYS */;
/*!40000 ALTER TABLE `cache_locks` ENABLE KEYS */;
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
-- Table structure for table `job_batches`
--

DROP TABLE IF EXISTS `job_batches`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `job_batches` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` mediumtext COLLATE utf8mb4_unicode_ci,
  `cancelled_at` int DEFAULT NULL,
  `created_at` int NOT NULL,
  `finished_at` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `job_batches`
--

LOCK TABLES `job_batches` WRITE;
/*!40000 ALTER TABLE `job_batches` DISABLE KEYS */;
/*!40000 ALTER TABLE `job_batches` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jobs`
--

DROP TABLE IF EXISTS `jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` tinyint unsigned NOT NULL,
  `reserved_at` int unsigned DEFAULT NULL,
  `available_at` int unsigned NOT NULL,
  `created_at` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `jobs_queue_index` (`queue`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jobs`
--

LOCK TABLES `jobs` WRITE;
/*!40000 ALTER TABLE `jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `jobs` ENABLE KEYS */;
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
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `migrations`
--

LOCK TABLES `migrations` WRITE;
/*!40000 ALTER TABLE `migrations` DISABLE KEYS */;
INSERT INTO `migrations` VALUES (1,'0001_01_01_000000_create_users_table',1),(2,'0001_01_01_000001_create_cache_table',1),(3,'0001_01_01_000002_create_jobs_table',1),(4,'2026_02_05_072636_create_personal_access_tokens_table',1),(5,'2026_02_05_073248_create_store_branches_table',1),(6,'2026_02_05_073328_create_stocks_table',1);
/*!40000 ALTER TABLE `migrations` ENABLE KEYS */;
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
-- Table structure for table `personal_access_tokens`
--

DROP TABLE IF EXISTS `personal_access_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `personal_access_tokens` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `tokenable_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint unsigned NOT NULL,
  `name` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text COLLATE utf8mb4_unicode_ci,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`),
  KEY `personal_access_tokens_expires_at_index` (`expires_at`)
) ENGINE=InnoDB AUTO_INCREMENT=30 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `personal_access_tokens`
--

LOCK TABLES `personal_access_tokens` WRITE;
/*!40000 ALTER TABLE `personal_access_tokens` DISABLE KEYS */;
INSERT INTO `personal_access_tokens` VALUES (1,'App\\Models\\User',1,'api-token','3b742971d8ea749271f18ce7d2e3c466335ada38fa4929a9d4b013a8c3682039','[\"*\"]','2026-02-05 06:00:59',NULL,'2026-02-05 04:07:39','2026-02-05 06:00:59'),(2,'App\\Models\\User',1,'api-token','f56be472040b551285932a08867c3d4e3a69e3abf170d3bbee75f9d2c1ff1f3e','[\"*\"]',NULL,NULL,'2026-02-05 04:08:23','2026-02-05 04:08:23'),(3,'App\\Models\\User',1,'api-token','1d8e11036d899b49a928493158bb5365058d0dbd9041dc579f924e95cd6b90e9','[\"*\"]',NULL,NULL,'2026-02-05 04:14:34','2026-02-05 04:14:34'),(4,'App\\Models\\User',1,'api-token','33e0939a5f1670c508966f3718b447a64c6e3ff461b2c143abcd4666102cc904','[\"*\"]',NULL,NULL,'2026-02-05 04:17:52','2026-02-05 04:17:52'),(5,'App\\Models\\User',1,'api-token','baf33953de8b49f78d602fd2fc14d28286c5e71ffd1a74110e5a446bc331775d','[\"*\"]',NULL,NULL,'2026-02-05 04:19:10','2026-02-05 04:19:10'),(6,'App\\Models\\User',1,'api-token','c9ef84c0b616d31c7ca0d0c7b2fca0fbfcec052b4ff474dfe79b5b1245cdc443','[\"*\"]',NULL,NULL,'2026-02-05 04:20:51','2026-02-05 04:20:51'),(7,'App\\Models\\User',1,'api-token','95af69e9fd9fdfebba12f80a1ddc505c77ff88ab17cdc572ded12262f44bc97d','[\"*\"]',NULL,NULL,'2026-02-05 04:23:35','2026-02-05 04:23:35'),(8,'App\\Models\\User',1,'api-token','4ff35ae67d3c82497fa1249acd141a6d3873ee960a0021a6c66bbb9dd7fd37d6','[\"*\"]','2026-02-05 04:30:32',NULL,'2026-02-05 04:27:28','2026-02-05 04:30:32'),(9,'App\\Models\\User',1,'api-token','cd15253933de763379d3976af6c267090c8febc2a72c983f6ab734e3cc00a5a9','[\"*\"]','2026-02-05 04:34:11',NULL,'2026-02-05 04:33:07','2026-02-05 04:34:11'),(10,'App\\Models\\User',1,'api-token','f73ccc35ffc47607ee4b084c573ee78a74769d92e5c7a0d60db1f6ad4a976b21','[\"*\"]','2026-02-05 04:36:04',NULL,'2026-02-05 04:36:02','2026-02-05 04:36:04'),(11,'App\\Models\\User',1,'api-token','29491873baee062c7deeac96b276a4dda96698fc83d073ca5ff4df4a04206456','[\"*\"]','2026-02-05 04:40:52',NULL,'2026-02-05 04:38:06','2026-02-05 04:40:52'),(12,'App\\Models\\User',1,'api-token','3e550b4992b6c34ccf5a5ed144b7e9dd4601a396465c34af345d9f3b54222ff6','[\"*\"]','2026-02-05 04:44:05',NULL,'2026-02-05 04:42:11','2026-02-05 04:44:05'),(13,'App\\Models\\User',1,'api-token','bba899974740782bcd582e70847cd2dff8ed4130dd010e767638b2ea98036d19','[\"*\"]','2026-02-05 04:47:29',NULL,'2026-02-05 04:46:00','2026-02-05 04:47:29'),(14,'App\\Models\\User',1,'api-token','8d7ac209a2fb9598f402de8c8466bade5a57ecb217b82be52f2c458001adb840','[\"*\"]','2026-02-05 04:55:38',NULL,'2026-02-05 04:52:52','2026-02-05 04:55:38'),(15,'App\\Models\\User',1,'api-token','8d710b1ef265a94902749fa91ecd3b1855dc7ce61b041d97486b93fb189c8e28','[\"*\"]','2026-02-05 04:56:32',NULL,'2026-02-05 04:56:29','2026-02-05 04:56:32'),(16,'App\\Models\\User',1,'api-token','0c28482b9d649c5b16695e8b01ea8a80378492839455dfc60118827e6b3263f6','[\"*\"]','2026-02-05 04:58:11',NULL,'2026-02-05 04:58:11','2026-02-05 04:58:11'),(17,'App\\Models\\User',1,'api-token','440be55d0d1599fe05c0aeb547a34c057d3ec001fa6d9ae0e7b99eaa5a6c6004','[\"*\"]','2026-02-05 05:02:58',NULL,'2026-02-05 05:02:58','2026-02-05 05:02:58'),(18,'App\\Models\\User',1,'api-token','7a9dfff32a18a1902584b4446b3972fcc9f8610a2696a2b149b40230e9eb296e','[\"*\"]','2026-02-05 05:06:28',NULL,'2026-02-05 05:06:28','2026-02-05 05:06:28'),(19,'App\\Models\\User',1,'api-token','0798af0d8b73ac31c217d5c67985c66186d8fa2f2696e53c1212dc2b8bac3860','[\"*\"]','2026-02-05 05:15:58',NULL,'2026-02-05 05:15:22','2026-02-05 05:15:58'),(20,'App\\Models\\User',1,'api-token','13acead866743d995864fb05450c70ea30c686550446a5c97e9fd1a43c7aa28e','[\"*\"]','2026-02-05 05:17:09',NULL,'2026-02-05 05:16:14','2026-02-05 05:17:09'),(21,'App\\Models\\User',1,'api-token','c056024466e96bd90b622c0d9257997a76cc08b7410b657f11d649b6d4fb2436','[\"*\"]','2026-02-05 05:25:51',NULL,'2026-02-05 05:17:27','2026-02-05 05:25:51'),(22,'App\\Models\\User',1,'api-token','cb83a806851f9eece9e4391696294a13c973f2e3c3e5b05cfd843ec4aa6edf01','[\"*\"]','2026-02-05 05:26:13',NULL,'2026-02-05 05:26:10','2026-02-05 05:26:13'),(23,'App\\Models\\User',1,'api-token','018c8874d333296e325a79c232718cfa19df7ffbaa24561505b7910f4e6462cd','[\"*\"]','2026-02-05 05:45:42',NULL,'2026-02-05 05:27:21','2026-02-05 05:45:42'),(24,'App\\Models\\User',1,'api-token','7a6fc786f1b1d7545dac77e3ace4e7c31ea2d09a6021000061d8da11f9f91a7a','[\"*\"]','2026-02-05 05:50:22',NULL,'2026-02-05 05:46:21','2026-02-05 05:50:22'),(25,'App\\Models\\User',1,'api-token','590439ffd4e6ad435c43be05ff5d531fd9858a6d5b1e75a5d33ebca2b5e466d7','[\"*\"]','2026-02-05 05:51:25',NULL,'2026-02-05 05:50:57','2026-02-05 05:51:25'),(26,'App\\Models\\User',1,'api-token','0a50868c92623f758b84380c9d0461c722c768b3959ba777edae86ae907c38dd','[\"*\"]','2026-02-05 05:54:26',NULL,'2026-02-05 05:54:04','2026-02-05 05:54:26'),(27,'App\\Models\\User',1,'api-token','e11fe2170aca4d82b4bb4e1f9498f0e1addad65b5b76d3a53c0dc6fc663b4eb3','[\"*\"]','2026-02-05 06:04:57',NULL,'2026-02-05 06:04:57','2026-02-05 06:04:57'),(28,'App\\Models\\User',1,'api-token','68252e81545c030da693996148be918a48bca7a137427033f40f9369cdbdac01','[\"*\"]','2026-02-05 06:12:39',NULL,'2026-02-05 06:05:54','2026-02-05 06:12:39'),(29,'App\\Models\\User',1,'api-token','47bb176ce1922548f4e6c72e08b73c1fb1b88aae98deb965119b1015e2ca42ce','[\"*\"]',NULL,NULL,'2026-02-05 06:10:42','2026-02-05 06:10:42');
/*!40000 ALTER TABLE `personal_access_tokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sessions`
--

DROP TABLE IF EXISTS `sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sessions` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `sessions_user_id_index` (`user_id`),
  KEY `sessions_last_activity_index` (`last_activity`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sessions`
--

LOCK TABLES `sessions` WRITE;
/*!40000 ALTER TABLE `sessions` DISABLE KEYS */;
INSERT INTO `sessions` VALUES ('2Mrlk1gHOSD7UJaQrAMJsPLtis6DgrT6ZqNGZsZV',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Herd/1.22.1 Chrome/120.0.6099.291 Electron/28.2.5 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiSERVZWJoM21YanFxSkxuTkszM2VWcWNTTTVzRVEwMFpTVU9sS2RvcCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mzk6Imh0dHA6Ly9ka2luZm93YXl0YXNrLnRlc3QvP2hlcmQ9cHJldmlldyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==',1770279889),('d0fFv4fD11HgQ19pIaQ5X9vrRGhauCOvRJeVXK9N',NULL,'127.0.0.1','PostmanRuntime/7.44.1','YTozOntzOjY6Il90b2tlbiI7czo0MDoibGJFSmFvSDlDakFFUktPRzlVb09PYXp6RXJ1cWg5SGw5bHBXOWZUaiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjU6Imh0dHA6Ly9ka2luZm93YXl0YXNrLnRlc3QiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1770291535),('J0P4P9BDL6mSIghx6SZda36doEP3BvLPYolqB2a5',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:143.0) Gecko/20100101 Firefox/143.0','YTozOntzOjY6Il90b2tlbiI7czo0MDoidGJ5ZVQwVVhzajJZdjlvcTc0bDVGRHBwSnNsc2paZVlhelJseDlMYSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjU6Imh0dHA6Ly9ka2luZm93YXl0YXNrLnRlc3QiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1770285029),('LmjgG8GTsOps1fdKZeQNfKvR7vLy4M1gOAcEb2fI',NULL,'127.0.0.1','PostmanRuntime/7.44.1','YTozOntzOjY6Il90b2tlbiI7czo0MDoiemJvVDJBakpqVUFNNGZEZnBjZ0Y4ZkdNS211Y0s5VlVuTEZTQ0FFTSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjU6Imh0dHA6Ly9ka2luZm93YXl0YXNrLnRlc3QiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1770284120),('q1vuzz7tSmxzyjQQOX6A64pO1cUcPjHU8R7HnkB8',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiTGpYTmVLZ2xPTFBQRlZ1UWFaWUdTOUlKZDJLU0Jqb1BYajVldm03MiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjU6Imh0dHA6Ly9ka2luZm93YXl0YXNrLnRlc3QiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1770291287),('yyBmm7Vo2V5mKD0gM37z6FqP2fhuREM7EJ2DTmUu',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Herd/1.22.1 Chrome/120.0.6099.291 Electron/28.2.5 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiWkhlZFpLSEpuekJFcllud1RXWkdFYUtTUjJ3Z0NaOTNpaTVMMlZjSiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mzk6Imh0dHA6Ly9ka2luZm93YXl0YXNrLnRlc3QvP2hlcmQ9cHJldmlldyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==',1770279831);
/*!40000 ALTER TABLE `sessions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `stocks`
--

DROP TABLE IF EXISTS `stocks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `stocks` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `stock_no` int NOT NULL,
  `item_code` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `item_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `quantity` int NOT NULL,
  `location` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `store_branch_id` bigint unsigned NOT NULL,
  `in_stock_date` date NOT NULL,
  `status` enum('Pending','In-Stock') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Pending',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `stocks_stock_no_unique` (`stock_no`),
  KEY `stocks_store_branch_id_foreign` (`store_branch_id`),
  CONSTRAINT `stocks_store_branch_id_foreign` FOREIGN KEY (`store_branch_id`) REFERENCES `store_branches` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `stocks`
--

LOCK TABLES `stocks` WRITE;
/*!40000 ALTER TABLE `stocks` DISABLE KEYS */;
INSERT INTO `stocks` VALUES (1,1,'ITEM001','Wireless Mouse',50,'Shelf A-12',1,'2025-02-10','Pending',NULL,NULL),(2,1002,'ITEM002','USB Cable',200,'Shelf B-05',2,'2025-02-15','Pending',NULL,NULL),(3,1003,'ITEM003','HDMI Adapter',30,'Shelf C-08',1,'2025-02-20','Pending',NULL,NULL);
/*!40000 ALTER TABLE `stocks` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `store_branches`
--

DROP TABLE IF EXISTS `store_branches`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `store_branches` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `store_branches`
--

LOCK TABLES `store_branches` WRITE;
/*!40000 ALTER TABLE `store_branches` DISABLE KEYS */;
INSERT INTO `store_branches` VALUES (1,'Vapi Branch','2026-02-05 02:07:28','2026-02-05 02:07:28'),(2,'Surat Branch','2026-02-05 02:07:28','2026-02-05 02:07:28'),(3,'Ahmedabad Branch','2026-02-05 02:07:28','2026-02-05 02:07:28'),(4,'Rajkot Branch','2026-02-05 02:07:28','2026-02-05 02:07:28');
/*!40000 ALTER TABLE `store_branches` ENABLE KEYS */;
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
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'Test User','test@example.com',NULL,'$2y$12$yU1YBS5RD3rb0sQc6Kfi8.TwFXuhA6SwPpho8LgNGkWBmurGNJ4e.',NULL,'2026-02-05 04:03:27','2026-02-05 04:03:27');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-02-05 17:16:12
