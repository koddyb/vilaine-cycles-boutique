/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.20-11.8.10-MariaDB, for Linux (x86_64)
--
-- Host: db    Database: boutique
-- ------------------------------------------------------
-- Server version	11.4.14-MariaDB-ubu2404

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*M!100616 SET @OLD_NOTE_VERBOSITY=@@NOTE_VERBOSITY, NOTE_VERBOSITY=0 */;

--
-- Table structure for table `wp_actionscheduler_actions`
--

DROP TABLE IF EXISTS `wp_actionscheduler_actions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_actionscheduler_actions` (
  `action_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `hook` varchar(191) NOT NULL,
  `status` varchar(20) NOT NULL,
  `scheduled_date_gmt` datetime DEFAULT '0000-00-00 00:00:00',
  `scheduled_date_local` datetime DEFAULT '0000-00-00 00:00:00',
  `priority` tinyint(3) unsigned NOT NULL DEFAULT 10,
  `args` varchar(191) DEFAULT NULL,
  `schedule` longtext DEFAULT NULL,
  `group_id` bigint(20) unsigned NOT NULL DEFAULT 0,
  `attempts` int(11) NOT NULL DEFAULT 0,
  `last_attempt_gmt` datetime DEFAULT '0000-00-00 00:00:00',
  `last_attempt_local` datetime DEFAULT '0000-00-00 00:00:00',
  `claim_id` bigint(20) unsigned NOT NULL DEFAULT 0,
  `extended_args` varchar(8000) DEFAULT NULL,
  PRIMARY KEY (`action_id`),
  KEY `hook_status_scheduled_date_gmt` (`hook`(163),`status`,`scheduled_date_gmt`),
  KEY `status_scheduled_date_gmt` (`status`,`scheduled_date_gmt`),
  KEY `scheduled_date_gmt` (`scheduled_date_gmt`),
  KEY `args` (`args`),
  KEY `group_id` (`group_id`),
  KEY `last_attempt_gmt` (`last_attempt_gmt`),
  KEY `claim_id_status_priority_scheduled_date_gmt` (`claim_id`,`status`,`priority`,`scheduled_date_gmt`),
  KEY `status_last_attempt_gmt` (`status`,`last_attempt_gmt`),
  KEY `status_claim_id` (`status`,`claim_id`)
) ENGINE=InnoDB AUTO_INCREMENT=36 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_actionscheduler_actions`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_actionscheduler_actions` WRITE;
/*!40000 ALTER TABLE `wp_actionscheduler_actions` DISABLE KEYS */;
INSERT INTO `wp_actionscheduler_actions` VALUES
(5,'action_scheduler_run_recurring_actions_schedule_hook','pending','2026-12-07 03:00:00','2026-12-07 03:00:00',20,'[]','O:32:\"ActionScheduler_IntervalSchedule\":5:{s:22:\"\0*\0scheduled_timestamp\";i:1796612400;s:18:\"\0*\0first_timestamp\";i:1796612400;s:13:\"\0*\0recurrence\";i:86400;s:49:\"\0ActionScheduler_IntervalSchedule\0start_timestamp\";i:1796612400;s:53:\"\0ActionScheduler_IntervalSchedule\0interval_in_seconds\";i:86400;}',1,0,'0000-00-00 00:00:00','0000-00-00 00:00:00',0,NULL),
(6,'woocommerce_run_update_callback','pending','2026-12-06 21:22:45','2026-12-06 21:22:45',10,'{\"update_callback\":[\"Automattic\\\\WooCommerce\\\\Internal\\\\VariationGallery\\\\Migration\",\"run\"]}','O:30:\"ActionScheduler_SimpleSchedule\":2:{s:22:\"\0*\0scheduled_timestamp\";i:1796592165;s:41:\"\0ActionScheduler_SimpleSchedule\0timestamp\";i:1796592165;}',2,0,'0000-00-00 00:00:00','0000-00-00 00:00:00',0,NULL),
(7,'action_scheduler/migration_hook','pending','2026-12-06 21:23:46','2026-12-06 21:23:46',10,'[]','O:30:\"ActionScheduler_SimpleSchedule\":2:{s:22:\"\0*\0scheduled_timestamp\";i:1796592226;s:41:\"\0ActionScheduler_SimpleSchedule\0timestamp\";i:1796592226;}',3,0,'0000-00-00 00:00:00','0000-00-00 00:00:00',0,NULL),
(8,'wc-admin_process_pending_orders_batch','pending','2026-12-06 21:22:56','2026-12-06 21:22:56',10,'[]','O:32:\"ActionScheduler_IntervalSchedule\":5:{s:22:\"\0*\0scheduled_timestamp\";i:1796592176;s:18:\"\0*\0first_timestamp\";i:1796592176;s:13:\"\0*\0recurrence\";i:43200;s:49:\"\0ActionScheduler_IntervalSchedule\0start_timestamp\";i:1796592176;s:53:\"\0ActionScheduler_IntervalSchedule\0interval_in_seconds\";i:43200;}',4,0,'0000-00-00 00:00:00','0000-00-00 00:00:00',0,NULL),
(9,'woocommerce_run_product_attribute_lookup_update_callback','pending','2026-12-06 22:34:35','2026-12-06 23:34:35',10,'[29,1]','O:30:\"ActionScheduler_SimpleSchedule\":2:{s:22:\"\0*\0scheduled_timestamp\";i:1796596475;s:41:\"\0ActionScheduler_SimpleSchedule\0timestamp\";i:1796596475;}',2,0,'0000-00-00 00:00:00','0000-00-00 00:00:00',0,NULL),
(10,'wc_product_end_scheduled_sale','pending','2026-12-31 22:59:59','2026-12-31 23:59:59',10,'{\"product_id\":30}','O:30:\"ActionScheduler_SimpleSchedule\":2:{s:22:\"\0*\0scheduled_timestamp\";i:1798757999;s:41:\"\0ActionScheduler_SimpleSchedule\0timestamp\";i:1798757999;}',5,0,'0000-00-00 00:00:00','0000-00-00 00:00:00',0,NULL),
(11,'woocommerce_run_product_attribute_lookup_update_callback','pending','2026-12-06 22:34:38','2026-12-06 23:34:38',10,'[30,1]','O:30:\"ActionScheduler_SimpleSchedule\":2:{s:22:\"\0*\0scheduled_timestamp\";i:1796596478;s:41:\"\0ActionScheduler_SimpleSchedule\0timestamp\";i:1796596478;}',2,0,'0000-00-00 00:00:00','0000-00-00 00:00:00',0,NULL),
(12,'woocommerce_run_product_attribute_lookup_update_callback','pending','2026-12-06 22:34:42','2026-12-06 23:34:42',10,'[31,1]','O:30:\"ActionScheduler_SimpleSchedule\":2:{s:22:\"\0*\0scheduled_timestamp\";i:1796596482;s:41:\"\0ActionScheduler_SimpleSchedule\0timestamp\";i:1796596482;}',2,0,'0000-00-00 00:00:00','0000-00-00 00:00:00',0,NULL),
(13,'woocommerce_run_product_attribute_lookup_update_callback','pending','2026-12-06 22:34:48','2026-12-06 23:34:48',10,'[32,1]','O:30:\"ActionScheduler_SimpleSchedule\":2:{s:22:\"\0*\0scheduled_timestamp\";i:1796596488;s:41:\"\0ActionScheduler_SimpleSchedule\0timestamp\";i:1796596488;}',2,0,'0000-00-00 00:00:00','0000-00-00 00:00:00',0,NULL),
(14,'woocommerce_run_product_attribute_lookup_update_callback','pending','2026-12-06 22:34:48','2026-12-06 23:34:48',10,'[31,2]','O:30:\"ActionScheduler_SimpleSchedule\":2:{s:22:\"\0*\0scheduled_timestamp\";i:1796596488;s:41:\"\0ActionScheduler_SimpleSchedule\0timestamp\";i:1796596488;}',2,0,'0000-00-00 00:00:00','0000-00-00 00:00:00',0,NULL),
(15,'woocommerce_run_product_attribute_lookup_update_callback','pending','2026-12-06 22:34:52','2026-12-06 23:34:52',10,'[33,1]','O:30:\"ActionScheduler_SimpleSchedule\":2:{s:22:\"\0*\0scheduled_timestamp\";i:1796596492;s:41:\"\0ActionScheduler_SimpleSchedule\0timestamp\";i:1796596492;}',2,0,'0000-00-00 00:00:00','0000-00-00 00:00:00',0,NULL),
(16,'woocommerce_run_product_attribute_lookup_update_callback','pending','2026-12-06 22:34:56','2026-12-06 23:34:56',10,'[34,1]','O:30:\"ActionScheduler_SimpleSchedule\":2:{s:22:\"\0*\0scheduled_timestamp\";i:1796596496;s:41:\"\0ActionScheduler_SimpleSchedule\0timestamp\";i:1796596496;}',2,0,'0000-00-00 00:00:00','0000-00-00 00:00:00',0,NULL),
(17,'woocommerce_run_product_attribute_lookup_update_callback','pending','2026-12-06 22:35:01','2026-12-06 23:35:01',10,'[35,1]','O:30:\"ActionScheduler_SimpleSchedule\":2:{s:22:\"\0*\0scheduled_timestamp\";i:1796596501;s:41:\"\0ActionScheduler_SimpleSchedule\0timestamp\";i:1796596501;}',2,0,'0000-00-00 00:00:00','0000-00-00 00:00:00',0,NULL),
(18,'woocommerce_run_product_attribute_lookup_update_callback','pending','2026-12-06 22:35:04','2026-12-06 23:35:04',10,'[36,1]','O:30:\"ActionScheduler_SimpleSchedule\":2:{s:22:\"\0*\0scheduled_timestamp\";i:1796596504;s:41:\"\0ActionScheduler_SimpleSchedule\0timestamp\";i:1796596504;}',2,0,'0000-00-00 00:00:00','0000-00-00 00:00:00',0,NULL),
(19,'woocommerce_run_product_attribute_lookup_update_callback','pending','2026-12-06 22:35:08','2026-12-06 23:35:08',10,'[37,1]','O:30:\"ActionScheduler_SimpleSchedule\":2:{s:22:\"\0*\0scheduled_timestamp\";i:1796596508;s:41:\"\0ActionScheduler_SimpleSchedule\0timestamp\";i:1796596508;}',2,0,'0000-00-00 00:00:00','0000-00-00 00:00:00',0,NULL),
(20,'woocommerce_run_product_attribute_lookup_update_callback','pending','2026-12-06 22:35:11','2026-12-06 23:35:11',10,'[38,1]','O:30:\"ActionScheduler_SimpleSchedule\":2:{s:22:\"\0*\0scheduled_timestamp\";i:1796596511;s:41:\"\0ActionScheduler_SimpleSchedule\0timestamp\";i:1796596511;}',2,0,'0000-00-00 00:00:00','0000-00-00 00:00:00',0,NULL),
(21,'woocommerce_run_product_attribute_lookup_update_callback','pending','2026-12-06 22:35:15','2026-12-06 23:35:15',10,'[39,1]','O:30:\"ActionScheduler_SimpleSchedule\":2:{s:22:\"\0*\0scheduled_timestamp\";i:1796596515;s:41:\"\0ActionScheduler_SimpleSchedule\0timestamp\";i:1796596515;}',2,0,'0000-00-00 00:00:00','0000-00-00 00:00:00',0,NULL),
(22,'woocommerce_run_product_attribute_lookup_update_callback','pending','2026-12-06 22:35:19','2026-12-06 23:35:19',10,'[40,1]','O:30:\"ActionScheduler_SimpleSchedule\":2:{s:22:\"\0*\0scheduled_timestamp\";i:1796596519;s:41:\"\0ActionScheduler_SimpleSchedule\0timestamp\";i:1796596519;}',2,0,'0000-00-00 00:00:00','0000-00-00 00:00:00',0,NULL),
(23,'woocommerce_run_product_attribute_lookup_update_callback','pending','2026-12-06 22:35:22','2026-12-06 23:35:22',10,'[41,1]','O:30:\"ActionScheduler_SimpleSchedule\":2:{s:22:\"\0*\0scheduled_timestamp\";i:1796596522;s:41:\"\0ActionScheduler_SimpleSchedule\0timestamp\";i:1796596522;}',2,0,'0000-00-00 00:00:00','0000-00-00 00:00:00',0,NULL),
(24,'woocommerce_run_product_attribute_lookup_update_callback','pending','2026-12-06 22:35:26','2026-12-06 23:35:26',10,'[42,1]','O:30:\"ActionScheduler_SimpleSchedule\":2:{s:22:\"\0*\0scheduled_timestamp\";i:1796596526;s:41:\"\0ActionScheduler_SimpleSchedule\0timestamp\";i:1796596526;}',2,0,'0000-00-00 00:00:00','0000-00-00 00:00:00',0,NULL),
(25,'woocommerce_run_product_attribute_lookup_update_callback','pending','2026-12-06 22:35:29','2026-12-06 23:35:29',10,'[43,1]','O:30:\"ActionScheduler_SimpleSchedule\":2:{s:22:\"\0*\0scheduled_timestamp\";i:1796596529;s:41:\"\0ActionScheduler_SimpleSchedule\0timestamp\";i:1796596529;}',2,0,'0000-00-00 00:00:00','0000-00-00 00:00:00',0,NULL),
(26,'woocommerce_run_product_attribute_lookup_update_callback','pending','2026-12-06 22:35:34','2026-12-06 23:35:34',10,'[44,1]','O:30:\"ActionScheduler_SimpleSchedule\":2:{s:22:\"\0*\0scheduled_timestamp\";i:1796596534;s:41:\"\0ActionScheduler_SimpleSchedule\0timestamp\";i:1796596534;}',2,0,'0000-00-00 00:00:00','0000-00-00 00:00:00',0,NULL),
(27,'woocommerce_run_product_attribute_lookup_update_callback','pending','2026-12-06 22:35:38','2026-12-06 23:35:38',10,'[45,1]','O:30:\"ActionScheduler_SimpleSchedule\":2:{s:22:\"\0*\0scheduled_timestamp\";i:1796596538;s:41:\"\0ActionScheduler_SimpleSchedule\0timestamp\";i:1796596538;}',2,0,'0000-00-00 00:00:00','0000-00-00 00:00:00',0,NULL),
(28,'wc_stripe_express_checkout_password_cleanup_batch','pending','2026-12-06 22:48:27','2026-12-06 23:48:27',10,'[]','O:30:\"ActionScheduler_SimpleSchedule\":2:{s:22:\"\0*\0scheduled_timestamp\";i:1796597307;s:41:\"\0ActionScheduler_SimpleSchedule\0timestamp\";i:1796597307;}',6,0,'0000-00-00 00:00:00','0000-00-00 00:00:00',0,NULL),
(29,'wc_stripe_remote_config_sync','pending','2026-12-06 22:46:27','2026-12-06 22:46:27',10,'[]','O:28:\"ActionScheduler_NullSchedule\":0:{}',7,0,'0000-00-00 00:00:00','0000-00-00 00:00:00',0,NULL),
(30,'wc_stripe_database_cache_cleanup_async','pending','2026-12-07 01:00:00','2026-12-07 02:00:00',10,'[]','O:32:\"ActionScheduler_IntervalSchedule\":5:{s:22:\"\0*\0scheduled_timestamp\";i:1796605200;s:18:\"\0*\0first_timestamp\";i:1796605200;s:13:\"\0*\0recurrence\";i:86400;s:49:\"\0ActionScheduler_IntervalSchedule\0start_timestamp\";i:1796605200;s:53:\"\0ActionScheduler_IntervalSchedule\0interval_in_seconds\";i:86400;}',7,0,'0000-00-00 00:00:00','0000-00-00 00:00:00',0,NULL),
(31,'wc_stripe_option_lock_cleanup','pending','2026-12-07 01:30:00','2026-12-07 02:30:00',10,'[]','O:32:\"ActionScheduler_IntervalSchedule\":5:{s:22:\"\0*\0scheduled_timestamp\";i:1796607000;s:18:\"\0*\0first_timestamp\";i:1796607000;s:13:\"\0*\0recurrence\";i:86400;s:49:\"\0ActionScheduler_IntervalSchedule\0start_timestamp\";i:1796607000;s:53:\"\0ActionScheduler_IntervalSchedule\0interval_in_seconds\";i:86400;}',7,0,'0000-00-00 00:00:00','0000-00-00 00:00:00',0,NULL),
(32,'wc_stripe_remote_config_sync','pending','2026-12-06 23:12:06','2026-12-06 23:12:06',10,'[]','O:28:\"ActionScheduler_NullSchedule\":0:{}',7,0,'0000-00-00 00:00:00','0000-00-00 00:00:00',0,NULL),
(33,'wc_stripe_database_cache_prefetch_async','pending','2026-12-07 08:26:39','2026-12-07 08:26:39',10,'[\"payment_method_configuration\"]','O:28:\"ActionScheduler_NullSchedule\":0:{}',7,0,'0000-00-00 00:00:00','0000-00-00 00:00:00',0,NULL),
(34,'woocommerce_delete_legacy_report_transients','pending','2026-12-07 08:54:58','2026-12-07 09:54:58',10,'[73,false]','O:30:\"ActionScheduler_SimpleSchedule\":2:{s:22:\"\0*\0scheduled_timestamp\";i:1796633698;s:41:\"\0ActionScheduler_SimpleSchedule\0timestamp\";i:1796633698;}',8,0,'0000-00-00 00:00:00','0000-00-00 00:00:00',0,NULL),
(35,'wc_schedule_pending_batch_processes','pending','2026-12-07 08:53:59','2026-12-07 09:53:59',10,'[]','O:30:\"ActionScheduler_SimpleSchedule\":2:{s:22:\"\0*\0scheduled_timestamp\";i:1796633639;s:41:\"\0ActionScheduler_SimpleSchedule\0timestamp\";i:1796633639;}',9,0,'0000-00-00 00:00:00','0000-00-00 00:00:00',0,NULL);
/*!40000 ALTER TABLE `wp_actionscheduler_actions` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `wp_actionscheduler_claims`
--

DROP TABLE IF EXISTS `wp_actionscheduler_claims`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_actionscheduler_claims` (
  `claim_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `date_created_gmt` datetime DEFAULT '0000-00-00 00:00:00',
  PRIMARY KEY (`claim_id`),
  KEY `date_created_gmt` (`date_created_gmt`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_actionscheduler_claims`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_actionscheduler_claims` WRITE;
/*!40000 ALTER TABLE `wp_actionscheduler_claims` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_actionscheduler_claims` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `wp_actionscheduler_groups`
--

DROP TABLE IF EXISTS `wp_actionscheduler_groups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_actionscheduler_groups` (
  `group_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `slug` varchar(255) NOT NULL,
  PRIMARY KEY (`group_id`),
  KEY `slug` (`slug`(191))
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_actionscheduler_groups`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_actionscheduler_groups` WRITE;
/*!40000 ALTER TABLE `wp_actionscheduler_groups` DISABLE KEYS */;
INSERT INTO `wp_actionscheduler_groups` VALUES
(1,'ActionScheduler'),
(2,'woocommerce-db-updates'),
(3,'action-scheduler-migration'),
(4,'wc-admin-data'),
(5,'woocommerce-sales'),
(6,'woocommerce_stripe'),
(7,'woocommerce-gateway-stripe'),
(8,'woocommerce'),
(9,'wc_batch_processes');
/*!40000 ALTER TABLE `wp_actionscheduler_groups` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `wp_actionscheduler_logs`
--

DROP TABLE IF EXISTS `wp_actionscheduler_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_actionscheduler_logs` (
  `log_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `action_id` bigint(20) unsigned NOT NULL,
  `message` text NOT NULL,
  `log_date_gmt` datetime DEFAULT '0000-00-00 00:00:00',
  `log_date_local` datetime DEFAULT '0000-00-00 00:00:00',
  PRIMARY KEY (`log_id`),
  KEY `action_id` (`action_id`),
  KEY `log_date_gmt` (`log_date_gmt`)
) ENGINE=InnoDB AUTO_INCREMENT=32 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_actionscheduler_logs`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_actionscheduler_logs` WRITE;
/*!40000 ALTER TABLE `wp_actionscheduler_logs` DISABLE KEYS */;
INSERT INTO `wp_actionscheduler_logs` VALUES
(1,5,'action created','2026-12-06 21:22:33','2026-12-06 21:22:33'),
(2,6,'action created','2026-12-06 21:22:45','2026-12-06 21:22:45'),
(3,7,'action created','2026-12-06 21:22:46','2026-12-06 21:22:46'),
(4,8,'action créée','2026-12-06 21:22:56','2026-12-06 21:22:56'),
(5,9,'action créée','2026-12-06 22:34:34','2026-12-06 23:34:34'),
(6,10,'action créée','2026-12-06 22:34:37','2026-12-06 23:34:37'),
(7,11,'action créée','2026-12-06 22:34:37','2026-12-06 23:34:37'),
(8,12,'action créée','2026-12-06 22:34:41','2026-12-06 23:34:41'),
(9,13,'action créée','2026-12-06 22:34:47','2026-12-06 23:34:47'),
(10,14,'action créée','2026-12-06 22:34:47','2026-12-06 23:34:47'),
(11,15,'action créée','2026-12-06 22:34:51','2026-12-06 23:34:51'),
(12,16,'action créée','2026-12-06 22:34:55','2026-12-06 23:34:55'),
(13,17,'action créée','2026-12-06 22:35:00','2026-12-06 23:35:00'),
(14,18,'action créée','2026-12-06 22:35:03','2026-12-06 23:35:03'),
(15,19,'action créée','2026-12-06 22:35:07','2026-12-06 23:35:07'),
(16,20,'action créée','2026-12-06 22:35:10','2026-12-06 23:35:10'),
(17,21,'action créée','2026-12-06 22:35:14','2026-12-06 23:35:14'),
(18,22,'action créée','2026-12-06 22:35:18','2026-12-06 23:35:18'),
(19,23,'action créée','2026-12-06 22:35:21','2026-12-06 23:35:21'),
(20,24,'action créée','2026-12-06 22:35:25','2026-12-06 23:35:25'),
(21,25,'action créée','2026-12-06 22:35:28','2026-12-06 23:35:28'),
(22,26,'action créée','2026-12-06 22:35:33','2026-12-06 23:35:33'),
(23,27,'action créée','2026-12-06 22:35:37','2026-12-06 23:35:37'),
(24,28,'action créée','2026-12-06 22:46:27','2026-12-06 23:46:27'),
(25,29,'action créée','2026-12-06 22:46:27','2026-12-06 23:46:27'),
(26,30,'action créée','2026-12-06 22:46:27','2026-12-06 23:46:27'),
(27,31,'action créée','2026-12-06 22:46:27','2026-12-06 23:46:27'),
(28,32,'action créée','2026-12-06 23:12:06','2026-12-07 00:12:06'),
(29,33,'action créée','2026-12-07 08:26:39','2026-12-07 09:26:39'),
(30,34,'action créée','2026-12-07 08:53:58','2026-12-07 09:53:58'),
(31,35,'action créée','2026-12-07 08:53:59','2026-12-07 09:53:59');
/*!40000 ALTER TABLE `wp_actionscheduler_logs` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `wp_commentmeta`
--

DROP TABLE IF EXISTS `wp_commentmeta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_commentmeta` (
  `meta_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `comment_id` bigint(20) unsigned NOT NULL DEFAULT 0,
  `meta_key` varchar(255) DEFAULT NULL,
  `meta_value` longtext DEFAULT NULL,
  PRIMARY KEY (`meta_id`),
  KEY `comment_id` (`comment_id`),
  KEY `meta_key` (`meta_key`(191))
) ENGINE=InnoDB AUTO_INCREMENT=41 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_commentmeta`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_commentmeta` WRITE;
/*!40000 ALTER TABLE `wp_commentmeta` DISABLE KEYS */;
INSERT INTO `wp_commentmeta` VALUES
(1,2,'note_group','product_stock'),
(2,3,'note_group','product_stock'),
(3,4,'note_group','order_update'),
(4,5,'note_group','email_notification'),
(5,6,'note_group','email_notification'),
(6,7,'note_group','product_stock'),
(7,8,'note_group','product_stock'),
(8,9,'note_group','order_update'),
(9,10,'note_group','email_notification'),
(10,11,'note_group','email_notification'),
(11,12,'note_group','product_stock'),
(12,13,'note_group','product_stock'),
(13,14,'note_group','order_update'),
(14,15,'note_group','email_notification'),
(15,16,'note_group','email_notification'),
(16,17,'note_group','product_stock'),
(17,18,'note_group','product_stock'),
(18,19,'note_group','order_update'),
(19,20,'note_group','email_notification'),
(20,21,'note_group','email_notification'),
(21,22,'note_group','product_stock'),
(22,23,'note_group','product_stock'),
(23,24,'note_group','order_update'),
(24,25,'note_group','email_notification'),
(25,26,'note_group','email_notification'),
(26,27,'note_group','product_stock'),
(27,28,'note_group','product_stock'),
(28,29,'note_group','order_update'),
(29,30,'note_group','email_notification'),
(30,31,'note_group','email_notification'),
(31,32,'note_group','product_stock'),
(32,33,'note_group','product_stock'),
(33,34,'note_group','order_update'),
(34,35,'note_group','email_notification'),
(35,36,'note_group','email_notification'),
(36,37,'note_group','product_stock'),
(37,38,'note_group','product_stock'),
(38,39,'note_group','order_update'),
(39,40,'note_group','email_notification'),
(40,41,'note_group','email_notification');
/*!40000 ALTER TABLE `wp_commentmeta` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `wp_comments`
--

DROP TABLE IF EXISTS `wp_comments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_comments` (
  `comment_ID` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `comment_post_ID` bigint(20) unsigned NOT NULL DEFAULT 0,
  `comment_author` tinytext NOT NULL,
  `comment_author_email` varchar(100) NOT NULL DEFAULT '',
  `comment_author_url` varchar(200) NOT NULL DEFAULT '',
  `comment_author_IP` varchar(100) NOT NULL DEFAULT '',
  `comment_date` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `comment_date_gmt` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `comment_content` text NOT NULL,
  `comment_karma` int(11) NOT NULL DEFAULT 0,
  `comment_approved` varchar(20) NOT NULL DEFAULT '1',
  `comment_agent` varchar(255) NOT NULL DEFAULT '',
  `comment_type` varchar(20) NOT NULL DEFAULT 'comment',
  `comment_parent` bigint(20) unsigned NOT NULL DEFAULT 0,
  `user_id` bigint(20) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`comment_ID`),
  KEY `comment_post_ID` (`comment_post_ID`),
  KEY `comment_approved_date_gmt` (`comment_approved`,`comment_date_gmt`),
  KEY `comment_date_gmt` (`comment_date_gmt`),
  KEY `comment_parent` (`comment_parent`),
  KEY `comment_author_email` (`comment_author_email`(10)),
  KEY `woo_idx_comment_type` (`comment_type`),
  KEY `woo_idx_comment_date_type` (`comment_date_gmt`,`comment_type`,`comment_approved`,`comment_post_ID`),
  KEY `woo_idx_comment_approved_type` (`comment_approved`,`comment_type`,`comment_post_ID`)
) ENGINE=InnoDB AUTO_INCREMENT=42 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_comments`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_comments` WRITE;
/*!40000 ALTER TABLE `wp_comments` DISABLE KEYS */;
INSERT INTO `wp_comments` VALUES
(1,1,'A WordPress Commenter','wapuu@wordpress.example','https://wordpress.org/','','2026-12-06 21:22:16','2026-12-06 21:22:16','Hi, this is a comment.\nTo get started with moderating, editing, and deleting comments, please visit the Comments screen in the dashboard.\nCommenter avatars come from <a href=\"https://gravatar.com/\">Gravatar</a>.',0,'post-trashed','','comment',0,0),
(2,73,'WooCommerce','','','','2026-12-07 09:53:58','2026-12-07 08:53:58','Maintien du stock de 60 minutes appliqué à : <br>- Pompe haute pression avec manomètre (AC-POMP-001) × 1',0,'1','WooCommerce','order_note',0,0),
(3,73,'WooCommerce','','','','2026-12-07 09:53:59','2026-12-07 08:53:59','Réduction des niveaux de stock : Pompe haute pression avec manomètre (12&rarr;11)',0,'1','WooCommerce','order_note',0,0),
(4,73,'WooCommerce','','','','2026-12-07 09:53:59','2026-12-07 08:53:59','En attente de paiement BACS. État de la commande modifié de Attente paiement à En attente.',0,'1','WooCommerce','order_note',0,0),
(5,73,'WooCommerce','','','','2026-12-07 09:53:59','2026-12-07 08:53:59','E-mail « Nouvelle commande » envoyé.',0,'1','WooCommerce','order_note',0,0),
(6,73,'WooCommerce','','','','2026-12-07 09:53:59','2026-12-07 08:53:59','E-mail « Commande en attente » envoyé.',0,'1','WooCommerce','order_note',0,0),
(7,74,'WooCommerce','','','','2026-12-07 09:55:34','2026-12-07 08:55:34','Maintien du stock de 60 minutes appliqué à : <br>- Pompe haute pression avec manomètre (AC-POMP-001) × 1',0,'1','WooCommerce','order_note',0,0),
(8,74,'WooCommerce','','','','2026-12-07 09:55:34','2026-12-07 08:55:34','Réduction des niveaux de stock : Pompe haute pression avec manomètre (11&rarr;10)',0,'1','WooCommerce','order_note',0,0),
(9,74,'WooCommerce','','','','2026-12-07 09:55:34','2026-12-07 08:55:34','En attente de paiement BACS. État de la commande modifié de Attente paiement à En attente.',0,'1','WooCommerce','order_note',0,0),
(10,74,'WooCommerce','','','','2026-12-07 09:55:34','2026-12-07 08:55:34','E-mail « Nouvelle commande » envoyé.',0,'1','WooCommerce','order_note',0,0),
(11,74,'WooCommerce','','','','2026-12-07 09:55:34','2026-12-07 08:55:34','E-mail « Commande en attente » envoyé.',0,'1','WooCommerce','order_note',0,0),
(12,75,'WooCommerce','','','','2026-12-07 09:55:46','2026-12-07 08:55:46','Maintien du stock de 60 minutes appliqué à : <br>- Pompe haute pression avec manomètre (AC-POMP-001) × 1',0,'1','WooCommerce','order_note',0,0),
(13,75,'WooCommerce','','','','2026-12-07 09:55:46','2026-12-07 08:55:46','Réduction des niveaux de stock : Pompe haute pression avec manomètre (10&rarr;9)',0,'1','WooCommerce','order_note',0,0),
(14,75,'WooCommerce','','','','2026-12-07 09:55:46','2026-12-07 08:55:46','En attente de paiement BACS. État de la commande modifié de Attente paiement à En attente.',0,'1','WooCommerce','order_note',0,0),
(15,75,'WooCommerce','','','','2026-12-07 09:55:46','2026-12-07 08:55:46','E-mail « Nouvelle commande » envoyé.',0,'1','WooCommerce','order_note',0,0),
(16,75,'WooCommerce','','','','2026-12-07 09:55:47','2026-12-07 08:55:47','E-mail « Commande en attente » envoyé.',0,'1','WooCommerce','order_note',0,0),
(17,76,'WooCommerce','','','','2026-12-07 15:09:57','2026-12-07 14:09:57','Maintien du stock de 60 minutes appliqué à : <br>- Pompe haute pression avec manomètre (AC-POMP-001) × 1',0,'1','WooCommerce','order_note',0,0),
(18,76,'WooCommerce','','','','2026-12-07 15:09:57','2026-12-07 14:09:57','Réduction des niveaux de stock : Pompe haute pression avec manomètre (9&rarr;8)',0,'1','WooCommerce','order_note',0,0),
(19,76,'WooCommerce','','','','2026-12-07 15:09:58','2026-12-07 14:09:58','En attente de paiement BACS. État de la commande modifié de Attente paiement à En attente.',0,'1','WooCommerce','order_note',0,0),
(20,76,'WooCommerce','','','','2026-12-07 15:09:58','2026-12-07 14:09:58','E-mail « Nouvelle commande » envoyé.',0,'1','WooCommerce','order_note',0,0),
(21,76,'WooCommerce','','','','2026-12-07 15:09:58','2026-12-07 14:09:58','E-mail « Commande en attente » envoyé.',0,'1','WooCommerce','order_note',0,0),
(22,86,'WooCommerce','','','','2026-12-07 15:52:29','2026-12-07 14:52:29','Maintien du stock de 60 minutes appliqué à : <br>- Pompe haute pression avec manomètre (AC-POMP-001) × 1',0,'1','WooCommerce','order_note',0,0),
(23,86,'WooCommerce','','','','2026-12-07 15:52:30','2026-12-07 14:52:30','Réduction des niveaux de stock : Pompe haute pression avec manomètre (8&rarr;7)',0,'1','WooCommerce','order_note',0,0),
(24,86,'WooCommerce','','','','2026-12-07 15:52:30','2026-12-07 14:52:30','En attente de paiement BACS. État de la commande modifié de Attente paiement à En attente.',0,'1','WooCommerce','order_note',0,0),
(25,86,'WooCommerce','','','','2026-12-07 15:52:31','2026-12-07 14:52:31','E-mail « Nouvelle commande » envoyé.',0,'1','WooCommerce','order_note',0,0),
(26,86,'WooCommerce','','','','2026-12-07 15:52:31','2026-12-07 14:52:31','E-mail « Commande en attente » envoyé.',0,'1','WooCommerce','order_note',0,0),
(27,87,'WooCommerce','','','','2026-12-07 17:04:14','2026-12-07 16:04:14','Maintien du stock de 60 minutes appliqué à : <br>- Kit d\'éclairage USB avant et arrière (AC-ECL-001) × 1<br>- VTC Prévalaye - S, Noir (VC-VTC-001-S-NOIR)<span class=\"description\"></span> × 1',0,'1','WooCommerce','order_note',0,0),
(28,87,'WooCommerce','','','','2026-12-07 17:04:15','2026-12-07 16:04:15','Réduction des niveaux de stock : Kit d\'éclairage USB avant et arrière (25&rarr;24), VTC Prévalaye - S, Noir (3&rarr;2)',0,'1','WooCommerce','order_note',0,0),
(29,87,'WooCommerce','','','','2026-12-07 17:04:15','2026-12-07 16:04:15','En attente de paiement BACS. État de la commande modifié de Attente paiement à En attente.',0,'1','WooCommerce','order_note',0,0),
(30,87,'WooCommerce','','','','2026-12-07 17:04:15','2026-12-07 16:04:15','E-mail « Nouvelle commande » envoyé.',0,'1','WooCommerce','order_note',0,0),
(31,87,'WooCommerce','','','','2026-12-07 17:04:15','2026-12-07 16:04:15','E-mail « Commande en attente » envoyé.',0,'1','WooCommerce','order_note',0,0),
(32,92,'WooCommerce','','','','2026-12-08 12:44:52','2026-12-08 11:44:52','Maintien du stock de 60 minutes appliqué à : <br>- Vélo de ville Quai Saint-Cyr (VC-VILLE-001) × 1',0,'1','WooCommerce','order_note',0,0),
(33,92,'WooCommerce','','','','2026-12-08 12:44:52','2026-12-08 11:44:52','Réduction des niveaux de stock : Vélo de ville Quai Saint-Cyr (6&rarr;5)',0,'1','WooCommerce','order_note',0,0),
(34,92,'WooCommerce','','','','2026-12-08 12:44:52','2026-12-08 11:44:52','En attente de paiement BACS. État de la commande modifié de Attente paiement à En attente.',0,'1','WooCommerce','order_note',0,0),
(35,92,'WooCommerce','','','','2026-12-08 12:44:53','2026-12-08 11:44:53','E-mail « Nouvelle commande » envoyé.',0,'1','WooCommerce','order_note',0,0),
(36,92,'WooCommerce','','','','2026-12-08 12:44:53','2026-12-08 11:44:53','E-mail « Commande en attente » envoyé.',0,'1','WooCommerce','order_note',0,0),
(37,93,'WooCommerce','','','','2026-12-08 12:45:30','2026-12-08 11:45:30','Maintien du stock de 60 minutes appliqué à : <br>- Pompe haute pression avec manomètre (AC-POMP-001) × 1',0,'1','WooCommerce','order_note',0,0),
(38,93,'WooCommerce','','','','2026-12-08 12:45:31','2026-12-08 11:45:31','Réduction des niveaux de stock : Pompe haute pression avec manomètre (7&rarr;6)',0,'1','WooCommerce','order_note',0,0),
(39,93,'WooCommerce','','','','2026-12-08 12:45:31','2026-12-08 11:45:31','En attente de paiement BACS. État de la commande modifié de Attente paiement à En attente.',0,'1','WooCommerce','order_note',0,0),
(40,93,'WooCommerce','','','','2026-12-08 12:45:31','2026-12-08 11:45:31','E-mail « Nouvelle commande » envoyé.',0,'1','WooCommerce','order_note',0,0),
(41,93,'WooCommerce','','','','2026-12-08 12:45:31','2026-12-08 11:45:31','E-mail « Commande en attente » envoyé.',0,'1','WooCommerce','order_note',0,0);
/*!40000 ALTER TABLE `wp_comments` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `wp_links`
--

DROP TABLE IF EXISTS `wp_links`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_links` (
  `link_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `link_url` varchar(255) NOT NULL DEFAULT '',
  `link_name` varchar(255) NOT NULL DEFAULT '',
  `link_image` varchar(255) NOT NULL DEFAULT '',
  `link_target` varchar(25) NOT NULL DEFAULT '',
  `link_description` varchar(255) NOT NULL DEFAULT '',
  `link_visible` varchar(20) NOT NULL DEFAULT 'Y',
  `link_owner` bigint(20) unsigned NOT NULL DEFAULT 1,
  `link_rating` int(11) NOT NULL DEFAULT 0,
  `link_updated` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `link_rel` varchar(255) NOT NULL DEFAULT '',
  `link_notes` mediumtext NOT NULL,
  `link_rss` varchar(255) NOT NULL DEFAULT '',
  PRIMARY KEY (`link_id`),
  KEY `link_visible` (`link_visible`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_links`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_links` WRITE;
/*!40000 ALTER TABLE `wp_links` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_links` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `wp_options`
--

DROP TABLE IF EXISTS `wp_options`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_options` (
  `option_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `option_name` varchar(191) NOT NULL DEFAULT '',
  `option_value` longtext NOT NULL,
  `autoload` varchar(20) NOT NULL DEFAULT 'yes',
  PRIMARY KEY (`option_id`),
  UNIQUE KEY `option_name` (`option_name`),
  KEY `autoload` (`autoload`)
) ENGINE=InnoDB AUTO_INCREMENT=1163 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_options`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_options` WRITE;
/*!40000 ALTER TABLE `wp_options` DISABLE KEYS */;
INSERT INTO `wp_options` VALUES
(1,'cron','a:16:{i:1796592138;a:1:{s:32:\"recovery_mode_clean_expired_keys\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:5:\"daily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:86400;}}}i:1796592139;a:2:{s:34:\"wp_privacy_delete_old_export_files\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:6:\"hourly\";s:4:\"args\";a:0:{}s:8:\"interval\";i:3600;}}s:41:\"wp_privacy_personal_data_cleanup_requests\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:5:\"daily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:86400;}}}i:1796592140;a:1:{s:30:\"wp_delete_temp_updater_backups\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:6:\"weekly\";s:4:\"args\";a:0:{}s:8:\"interval\";i:604800;}}}i:1796592145;a:3:{s:19:\"wp_scheduled_delete\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:5:\"daily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:86400;}}s:25:\"delete_expired_transients\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:5:\"daily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:86400;}}s:21:\"wp_update_user_counts\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:10:\"twicedaily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:43200;}}}i:1796592153;a:1:{s:26:\"action_scheduler_run_queue\";a:1:{s:32:\"0d04ed39571b55704c122d726248bbac\";a:3:{s:8:\"schedule\";s:12:\"every_minute\";s:4:\"args\";a:1:{i:0;s:7:\"WP Cron\";}s:8:\"interval\";i:60;}}}i:1796592165;a:3:{s:20:\"jetpack_clean_nonces\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:6:\"hourly\";s:4:\"args\";a:0:{}s:8:\"interval\";i:3600;}}s:20:\"jetpack_v2_heartbeat\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:5:\"daily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:86400;}}s:33:\"wc_admin_process_orders_milestone\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:6:\"hourly\";s:4:\"args\";a:0:{}s:8:\"interval\";i:3600;}}}i:1796592181;a:1:{s:29:\"wc_admin_unsnooze_admin_notes\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:6:\"hourly\";s:4:\"args\";a:0:{}s:8:\"interval\";i:3600;}}}i:1796592205;a:1:{s:28:\"wp_update_comment_type_batch\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:2:{s:8:\"schedule\";b:0;s:4:\"args\";a:0:{}}}}i:1796594025;a:1:{s:45:\"woocommerce_marketplace_cron_fetch_promotions\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:10:\"twicedaily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:43200;}}}i:1796594167;a:1:{s:30:\"wp_scheduled_auto_draft_delete\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:5:\"daily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:86400;}}}i:1796595735;a:1:{s:16:\"wp_version_check\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:10:\"twicedaily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:43200;}}}i:1796597535;a:1:{s:17:\"wp_update_plugins\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:10:\"twicedaily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:43200;}}}i:1796599335;a:1:{s:16:\"wp_update_themes\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:10:\"twicedaily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:43200;}}}i:1796652562;a:1:{s:30:\"wp_1_wc_regenerate_images_cron\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:39:\"wp_1_wc_regenerate_images_cron_interval\";s:4:\"args\";a:0:{}s:8:\"interval\";i:300;}}}i:1796678538;a:1:{s:30:\"wp_site_health_scheduled_check\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:6:\"weekly\";s:4:\"args\";a:0:{}s:8:\"interval\";i:604800;}}}s:7:\"version\";i:2;}','on'),
(2,'siteurl','http://localhost:8080','on'),
(3,'home','http://localhost:8080','on'),
(4,'blogname','Vilaine Cycles','on'),
(5,'blogdescription','Vélos, réparation et conseils à Rennes','on'),
(6,'users_can_register','0','on'),
(7,'admin_email','gerant@vilaine-cycles.test','on'),
(8,'start_of_week','1','on'),
(9,'use_balanceTags','0','on'),
(10,'use_smilies','1','on'),
(11,'require_name_email','1','on'),
(12,'comments_notify','1','on'),
(13,'posts_per_rss','10','on'),
(14,'rss_use_excerpt','0','on'),
(15,'mailserver_url','mail.example.com','on'),
(16,'mailserver_login','login@example.com','on'),
(17,'mailserver_pass','','on'),
(18,'mailserver_port','110','on'),
(19,'default_category','1','on'),
(20,'default_comment_status','open','on'),
(21,'default_ping_status','open','on'),
(22,'default_pingback_flag','1','on'),
(23,'posts_per_page','10','on'),
(24,'date_format','j F Y','on'),
(25,'time_format','g:i a','on'),
(26,'links_updated_date_format','F j, Y g:i a','on'),
(27,'comment_moderation','0','on'),
(28,'moderation_notify','1','on'),
(29,'permalink_structure','/%postname%/','on'),
(30,'rewrite_rules','a:187:{s:24:\"^wc-auth/v([1]{1})/(.*)?\";s:63:\"index.php?wc-auth-version=$matches[1]&wc-auth-route=$matches[2]\";s:21:\"^wc/file/transient/?$\";s:33:\"index.php?wc-transient-file-name=\";s:24:\"^wc/file/transient/(.+)$\";s:44:\"index.php?wc-transient-file-name=$matches[1]\";s:22:\"^wc-api/v([1-3]{1})/?$\";s:51:\"index.php?wc-api-version=$matches[1]&wc-api-route=/\";s:24:\"^wc-api/v([1-3]{1})(.*)?\";s:61:\"index.php?wc-api-version=$matches[1]&wc-api-route=$matches[2]\";s:11:\"boutique/?$\";s:27:\"index.php?post_type=product\";s:41:\"boutique/feed/(feed|rdf|rss|rss2|atom)/?$\";s:44:\"index.php?post_type=product&feed=$matches[1]\";s:36:\"boutique/(feed|rdf|rss|rss2|atom)/?$\";s:44:\"index.php?post_type=product&feed=$matches[1]\";s:28:\"boutique/page/([0-9]{1,})/?$\";s:45:\"index.php?post_type=product&paged=$matches[1]\";s:11:\"^wp-json/?$\";s:22:\"index.php?rest_route=/\";s:14:\"^wp-json/(.*)?\";s:33:\"index.php?rest_route=/$matches[1]\";s:21:\"^index.php/wp-json/?$\";s:22:\"index.php?rest_route=/\";s:24:\"^index.php/wp-json/(.*)?\";s:33:\"index.php?rest_route=/$matches[1]\";s:17:\"^wp-sitemap\\.xml$\";s:23:\"index.php?sitemap=index\";s:17:\"^wp-sitemap\\.xsl$\";s:36:\"index.php?sitemap-stylesheet=sitemap\";s:23:\"^wp-sitemap-index\\.xsl$\";s:34:\"index.php?sitemap-stylesheet=index\";s:48:\"^wp-sitemap-([a-z]+?)-([a-z\\d_-]+?)-(\\d+?)\\.xml$\";s:75:\"index.php?sitemap=$matches[1]&sitemap-subtype=$matches[2]&paged=$matches[3]\";s:34:\"^wp-sitemap-([a-z]+?)-(\\d+?)\\.xml$\";s:47:\"index.php?sitemap=$matches[1]&paged=$matches[2]\";s:15:\"^checkout-link$\";s:28:\"index.php?checkout-link=true\";s:47:\"category/(.+?)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:52:\"index.php?category_name=$matches[1]&feed=$matches[2]\";s:42:\"category/(.+?)/(feed|rdf|rss|rss2|atom)/?$\";s:52:\"index.php?category_name=$matches[1]&feed=$matches[2]\";s:23:\"category/(.+?)/embed/?$\";s:46:\"index.php?category_name=$matches[1]&embed=true\";s:35:\"category/(.+?)/page/?([0-9]{1,})/?$\";s:53:\"index.php?category_name=$matches[1]&paged=$matches[2]\";s:43:\"category/(.+?)/wc/file/transient(/(.*))?/?$\";s:65:\"index.php?category_name=$matches[1]&wc/file/transient=$matches[3]\";s:32:\"category/(.+?)/wc-api(/(.*))?/?$\";s:54:\"index.php?category_name=$matches[1]&wc-api=$matches[3]\";s:17:\"category/(.+?)/?$\";s:35:\"index.php?category_name=$matches[1]\";s:44:\"tag/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:42:\"index.php?tag=$matches[1]&feed=$matches[2]\";s:39:\"tag/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:42:\"index.php?tag=$matches[1]&feed=$matches[2]\";s:20:\"tag/([^/]+)/embed/?$\";s:36:\"index.php?tag=$matches[1]&embed=true\";s:32:\"tag/([^/]+)/page/?([0-9]{1,})/?$\";s:43:\"index.php?tag=$matches[1]&paged=$matches[2]\";s:40:\"tag/([^/]+)/wc/file/transient(/(.*))?/?$\";s:55:\"index.php?tag=$matches[1]&wc/file/transient=$matches[3]\";s:29:\"tag/([^/]+)/wc-api(/(.*))?/?$\";s:44:\"index.php?tag=$matches[1]&wc-api=$matches[3]\";s:14:\"tag/([^/]+)/?$\";s:25:\"index.php?tag=$matches[1]\";s:45:\"type/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:50:\"index.php?post_format=$matches[1]&feed=$matches[2]\";s:40:\"type/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:50:\"index.php?post_format=$matches[1]&feed=$matches[2]\";s:21:\"type/([^/]+)/embed/?$\";s:44:\"index.php?post_format=$matches[1]&embed=true\";s:33:\"type/([^/]+)/page/?([0-9]{1,})/?$\";s:51:\"index.php?post_format=$matches[1]&paged=$matches[2]\";s:15:\"type/([^/]+)/?$\";s:33:\"index.php?post_format=$matches[1]\";s:45:\"marque/(.+?)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:52:\"index.php?product_brand=$matches[1]&feed=$matches[2]\";s:40:\"marque/(.+?)/(feed|rdf|rss|rss2|atom)/?$\";s:52:\"index.php?product_brand=$matches[1]&feed=$matches[2]\";s:21:\"marque/(.+?)/embed/?$\";s:46:\"index.php?product_brand=$matches[1]&embed=true\";s:33:\"marque/(.+?)/page/?([0-9]{1,})/?$\";s:53:\"index.php?product_brand=$matches[1]&paged=$matches[2]\";s:15:\"marque/(.+?)/?$\";s:35:\"index.php?product_brand=$matches[1]\";s:55:\"product-category/(.+?)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:50:\"index.php?product_cat=$matches[1]&feed=$matches[2]\";s:50:\"product-category/(.+?)/(feed|rdf|rss|rss2|atom)/?$\";s:50:\"index.php?product_cat=$matches[1]&feed=$matches[2]\";s:31:\"product-category/(.+?)/embed/?$\";s:44:\"index.php?product_cat=$matches[1]&embed=true\";s:43:\"product-category/(.+?)/page/?([0-9]{1,})/?$\";s:51:\"index.php?product_cat=$matches[1]&paged=$matches[2]\";s:25:\"product-category/(.+?)/?$\";s:33:\"index.php?product_cat=$matches[1]\";s:52:\"product-tag/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:50:\"index.php?product_tag=$matches[1]&feed=$matches[2]\";s:47:\"product-tag/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:50:\"index.php?product_tag=$matches[1]&feed=$matches[2]\";s:28:\"product-tag/([^/]+)/embed/?$\";s:44:\"index.php?product_tag=$matches[1]&embed=true\";s:40:\"product-tag/([^/]+)/page/?([0-9]{1,})/?$\";s:51:\"index.php?product_tag=$matches[1]&paged=$matches[2]\";s:22:\"product-tag/([^/]+)/?$\";s:33:\"index.php?product_tag=$matches[1]\";s:35:\"product/[^/]+/attachment/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:45:\"product/[^/]+/attachment/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:65:\"product/[^/]+/attachment/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:60:\"product/[^/]+/attachment/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:60:\"product/[^/]+/attachment/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:41:\"product/[^/]+/attachment/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:24:\"product/([^/]+)/embed/?$\";s:40:\"index.php?product=$matches[1]&embed=true\";s:28:\"product/([^/]+)/trackback/?$\";s:34:\"index.php?product=$matches[1]&tb=1\";s:48:\"product/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:46:\"index.php?product=$matches[1]&feed=$matches[2]\";s:43:\"product/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:46:\"index.php?product=$matches[1]&feed=$matches[2]\";s:36:\"product/([^/]+)/page/?([0-9]{1,})/?$\";s:47:\"index.php?product=$matches[1]&paged=$matches[2]\";s:43:\"product/([^/]+)/comment-page-([0-9]{1,})/?$\";s:47:\"index.php?product=$matches[1]&cpage=$matches[2]\";s:44:\"product/([^/]+)/wc/file/transient(/(.*))?/?$\";s:59:\"index.php?product=$matches[1]&wc/file/transient=$matches[3]\";s:33:\"product/([^/]+)/wc-api(/(.*))?/?$\";s:48:\"index.php?product=$matches[1]&wc-api=$matches[3]\";s:50:\"product/[^/]+/([^/]+)/wc/file/transient(/(.*))?/?$\";s:62:\"index.php?attachment=$matches[1]&wc/file/transient=$matches[3]\";s:61:\"product/[^/]+/attachment/([^/]+)/wc/file/transient(/(.*))?/?$\";s:62:\"index.php?attachment=$matches[1]&wc/file/transient=$matches[3]\";s:39:\"product/[^/]+/([^/]+)/wc-api(/(.*))?/?$\";s:51:\"index.php?attachment=$matches[1]&wc-api=$matches[3]\";s:50:\"product/[^/]+/attachment/([^/]+)/wc-api(/(.*))?/?$\";s:51:\"index.php?attachment=$matches[1]&wc-api=$matches[3]\";s:32:\"product/([^/]+)(?:/([0-9]+))?/?$\";s:46:\"index.php?product=$matches[1]&page=$matches[2]\";s:24:\"product/[^/]+/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:34:\"product/[^/]+/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:54:\"product/[^/]+/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:49:\"product/[^/]+/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:49:\"product/[^/]+/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:30:\"product/[^/]+/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:12:\"robots\\.txt$\";s:18:\"index.php?robots=1\";s:13:\"favicon\\.ico$\";s:19:\"index.php?favicon=1\";s:12:\"sitemap\\.xml\";s:23:\"index.php?sitemap=index\";s:48:\".*wp-(atom|rdf|rss|rss2|feed|commentsrss2)\\.php$\";s:18:\"index.php?feed=old\";s:20:\".*wp-app\\.php(/.*)?$\";s:19:\"index.php?error=403\";s:18:\".*wp-register.php$\";s:23:\"index.php?register=true\";s:32:\"feed/(feed|rdf|rss|rss2|atom)/?$\";s:27:\"index.php?&feed=$matches[1]\";s:27:\"(feed|rdf|rss|rss2|atom)/?$\";s:27:\"index.php?&feed=$matches[1]\";s:8:\"embed/?$\";s:21:\"index.php?&embed=true\";s:20:\"page/?([0-9]{1,})/?$\";s:28:\"index.php?&paged=$matches[1]\";s:28:\"wc/file/transient(/(.*))?/?$\";s:40:\"index.php?&wc/file/transient=$matches[2]\";s:17:\"wc-api(/(.*))?/?$\";s:29:\"index.php?&wc-api=$matches[2]\";s:41:\"comments/feed/(feed|rdf|rss|rss2|atom)/?$\";s:42:\"index.php?&feed=$matches[1]&withcomments=1\";s:36:\"comments/(feed|rdf|rss|rss2|atom)/?$\";s:42:\"index.php?&feed=$matches[1]&withcomments=1\";s:17:\"comments/embed/?$\";s:21:\"index.php?&embed=true\";s:37:\"comments/wc/file/transient(/(.*))?/?$\";s:40:\"index.php?&wc/file/transient=$matches[2]\";s:26:\"comments/wc-api(/(.*))?/?$\";s:29:\"index.php?&wc-api=$matches[2]\";s:44:\"search/(.+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:40:\"index.php?s=$matches[1]&feed=$matches[2]\";s:39:\"search/(.+)/(feed|rdf|rss|rss2|atom)/?$\";s:40:\"index.php?s=$matches[1]&feed=$matches[2]\";s:20:\"search/(.+)/embed/?$\";s:34:\"index.php?s=$matches[1]&embed=true\";s:32:\"search/(.+)/page/?([0-9]{1,})/?$\";s:41:\"index.php?s=$matches[1]&paged=$matches[2]\";s:40:\"search/(.+)/wc/file/transient(/(.*))?/?$\";s:53:\"index.php?s=$matches[1]&wc/file/transient=$matches[3]\";s:29:\"search/(.+)/wc-api(/(.*))?/?$\";s:42:\"index.php?s=$matches[1]&wc-api=$matches[3]\";s:14:\"search/(.+)/?$\";s:23:\"index.php?s=$matches[1]\";s:47:\"author/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:50:\"index.php?author_name=$matches[1]&feed=$matches[2]\";s:42:\"author/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:50:\"index.php?author_name=$matches[1]&feed=$matches[2]\";s:23:\"author/([^/]+)/embed/?$\";s:44:\"index.php?author_name=$matches[1]&embed=true\";s:35:\"author/([^/]+)/page/?([0-9]{1,})/?$\";s:51:\"index.php?author_name=$matches[1]&paged=$matches[2]\";s:43:\"author/([^/]+)/wc/file/transient(/(.*))?/?$\";s:63:\"index.php?author_name=$matches[1]&wc/file/transient=$matches[3]\";s:32:\"author/([^/]+)/wc-api(/(.*))?/?$\";s:52:\"index.php?author_name=$matches[1]&wc-api=$matches[3]\";s:17:\"author/([^/]+)/?$\";s:33:\"index.php?author_name=$matches[1]\";s:69:\"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/feed/(feed|rdf|rss|rss2|atom)/?$\";s:80:\"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&feed=$matches[4]\";s:64:\"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/(feed|rdf|rss|rss2|atom)/?$\";s:80:\"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&feed=$matches[4]\";s:45:\"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/embed/?$\";s:74:\"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&embed=true\";s:57:\"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/page/?([0-9]{1,})/?$\";s:81:\"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&paged=$matches[4]\";s:65:\"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/wc/file/transient(/(.*))?/?$\";s:93:\"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&wc/file/transient=$matches[5]\";s:54:\"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/wc-api(/(.*))?/?$\";s:82:\"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&wc-api=$matches[5]\";s:39:\"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/?$\";s:63:\"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]\";s:56:\"([0-9]{4})/([0-9]{1,2})/feed/(feed|rdf|rss|rss2|atom)/?$\";s:64:\"index.php?year=$matches[1]&monthnum=$matches[2]&feed=$matches[3]\";s:51:\"([0-9]{4})/([0-9]{1,2})/(feed|rdf|rss|rss2|atom)/?$\";s:64:\"index.php?year=$matches[1]&monthnum=$matches[2]&feed=$matches[3]\";s:32:\"([0-9]{4})/([0-9]{1,2})/embed/?$\";s:58:\"index.php?year=$matches[1]&monthnum=$matches[2]&embed=true\";s:44:\"([0-9]{4})/([0-9]{1,2})/page/?([0-9]{1,})/?$\";s:65:\"index.php?year=$matches[1]&monthnum=$matches[2]&paged=$matches[3]\";s:52:\"([0-9]{4})/([0-9]{1,2})/wc/file/transient(/(.*))?/?$\";s:77:\"index.php?year=$matches[1]&monthnum=$matches[2]&wc/file/transient=$matches[4]\";s:41:\"([0-9]{4})/([0-9]{1,2})/wc-api(/(.*))?/?$\";s:66:\"index.php?year=$matches[1]&monthnum=$matches[2]&wc-api=$matches[4]\";s:26:\"([0-9]{4})/([0-9]{1,2})/?$\";s:47:\"index.php?year=$matches[1]&monthnum=$matches[2]\";s:43:\"([0-9]{4})/feed/(feed|rdf|rss|rss2|atom)/?$\";s:43:\"index.php?year=$matches[1]&feed=$matches[2]\";s:38:\"([0-9]{4})/(feed|rdf|rss|rss2|atom)/?$\";s:43:\"index.php?year=$matches[1]&feed=$matches[2]\";s:19:\"([0-9]{4})/embed/?$\";s:37:\"index.php?year=$matches[1]&embed=true\";s:31:\"([0-9]{4})/page/?([0-9]{1,})/?$\";s:44:\"index.php?year=$matches[1]&paged=$matches[2]\";s:39:\"([0-9]{4})/wc/file/transient(/(.*))?/?$\";s:56:\"index.php?year=$matches[1]&wc/file/transient=$matches[3]\";s:28:\"([0-9]{4})/wc-api(/(.*))?/?$\";s:45:\"index.php?year=$matches[1]&wc-api=$matches[3]\";s:13:\"([0-9]{4})/?$\";s:26:\"index.php?year=$matches[1]\";s:27:\".?.+?/attachment/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:37:\".?.+?/attachment/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:57:\".?.+?/attachment/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:52:\".?.+?/attachment/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:52:\".?.+?/attachment/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:33:\".?.+?/attachment/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:16:\"(.?.+?)/embed/?$\";s:41:\"index.php?pagename=$matches[1]&embed=true\";s:20:\"(.?.+?)/trackback/?$\";s:35:\"index.php?pagename=$matches[1]&tb=1\";s:40:\"(.?.+?)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:47:\"index.php?pagename=$matches[1]&feed=$matches[2]\";s:35:\"(.?.+?)/(feed|rdf|rss|rss2|atom)/?$\";s:47:\"index.php?pagename=$matches[1]&feed=$matches[2]\";s:28:\"(.?.+?)/page/?([0-9]{1,})/?$\";s:48:\"index.php?pagename=$matches[1]&paged=$matches[2]\";s:35:\"(.?.+?)/comment-page-([0-9]{1,})/?$\";s:48:\"index.php?pagename=$matches[1]&cpage=$matches[2]\";s:36:\"(.?.+?)/wc/file/transient(/(.*))?/?$\";s:60:\"index.php?pagename=$matches[1]&wc/file/transient=$matches[3]\";s:25:\"(.?.+?)/wc-api(/(.*))?/?$\";s:49:\"index.php?pagename=$matches[1]&wc-api=$matches[3]\";s:28:\"(.?.+?)/order-pay(/(.*))?/?$\";s:52:\"index.php?pagename=$matches[1]&order-pay=$matches[3]\";s:33:\"(.?.+?)/order-received(/(.*))?/?$\";s:57:\"index.php?pagename=$matches[1]&order-received=$matches[3]\";s:25:\"(.?.+?)/orders(/(.*))?/?$\";s:49:\"index.php?pagename=$matches[1]&orders=$matches[3]\";s:29:\"(.?.+?)/view-order(/(.*))?/?$\";s:53:\"index.php?pagename=$matches[1]&view-order=$matches[3]\";s:28:\"(.?.+?)/downloads(/(.*))?/?$\";s:52:\"index.php?pagename=$matches[1]&downloads=$matches[3]\";s:31:\"(.?.+?)/edit-account(/(.*))?/?$\";s:55:\"index.php?pagename=$matches[1]&edit-account=$matches[3]\";s:31:\"(.?.+?)/edit-address(/(.*))?/?$\";s:55:\"index.php?pagename=$matches[1]&edit-address=$matches[3]\";s:34:\"(.?.+?)/payment-methods(/(.*))?/?$\";s:58:\"index.php?pagename=$matches[1]&payment-methods=$matches[3]\";s:32:\"(.?.+?)/lost-password(/(.*))?/?$\";s:56:\"index.php?pagename=$matches[1]&lost-password=$matches[3]\";s:34:\"(.?.+?)/customer-logout(/(.*))?/?$\";s:58:\"index.php?pagename=$matches[1]&customer-logout=$matches[3]\";s:37:\"(.?.+?)/add-payment-method(/(.*))?/?$\";s:61:\"index.php?pagename=$matches[1]&add-payment-method=$matches[3]\";s:40:\"(.?.+?)/delete-payment-method(/(.*))?/?$\";s:64:\"index.php?pagename=$matches[1]&delete-payment-method=$matches[3]\";s:45:\"(.?.+?)/set-default-payment-method(/(.*))?/?$\";s:69:\"index.php?pagename=$matches[1]&set-default-payment-method=$matches[3]\";s:42:\".?.+?/([^/]+)/wc/file/transient(/(.*))?/?$\";s:62:\"index.php?attachment=$matches[1]&wc/file/transient=$matches[3]\";s:53:\".?.+?/attachment/([^/]+)/wc/file/transient(/(.*))?/?$\";s:62:\"index.php?attachment=$matches[1]&wc/file/transient=$matches[3]\";s:31:\".?.+?/([^/]+)/wc-api(/(.*))?/?$\";s:51:\"index.php?attachment=$matches[1]&wc-api=$matches[3]\";s:42:\".?.+?/attachment/([^/]+)/wc-api(/(.*))?/?$\";s:51:\"index.php?attachment=$matches[1]&wc-api=$matches[3]\";s:24:\"(.?.+?)(?:/([0-9]+))?/?$\";s:47:\"index.php?pagename=$matches[1]&page=$matches[2]\";s:27:\"[^/]+/attachment/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:37:\"[^/]+/attachment/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:57:\"[^/]+/attachment/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:52:\"[^/]+/attachment/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:52:\"[^/]+/attachment/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:33:\"[^/]+/attachment/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:16:\"([^/]+)/embed/?$\";s:37:\"index.php?name=$matches[1]&embed=true\";s:20:\"([^/]+)/trackback/?$\";s:31:\"index.php?name=$matches[1]&tb=1\";s:40:\"([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:43:\"index.php?name=$matches[1]&feed=$matches[2]\";s:35:\"([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:43:\"index.php?name=$matches[1]&feed=$matches[2]\";s:28:\"([^/]+)/page/?([0-9]{1,})/?$\";s:44:\"index.php?name=$matches[1]&paged=$matches[2]\";s:35:\"([^/]+)/comment-page-([0-9]{1,})/?$\";s:44:\"index.php?name=$matches[1]&cpage=$matches[2]\";s:36:\"([^/]+)/wc/file/transient(/(.*))?/?$\";s:56:\"index.php?name=$matches[1]&wc/file/transient=$matches[3]\";s:25:\"([^/]+)/wc-api(/(.*))?/?$\";s:45:\"index.php?name=$matches[1]&wc-api=$matches[3]\";s:42:\"[^/]+/([^/]+)/wc/file/transient(/(.*))?/?$\";s:62:\"index.php?attachment=$matches[1]&wc/file/transient=$matches[3]\";s:53:\"[^/]+/attachment/([^/]+)/wc/file/transient(/(.*))?/?$\";s:62:\"index.php?attachment=$matches[1]&wc/file/transient=$matches[3]\";s:31:\"[^/]+/([^/]+)/wc-api(/(.*))?/?$\";s:51:\"index.php?attachment=$matches[1]&wc-api=$matches[3]\";s:42:\"[^/]+/attachment/([^/]+)/wc-api(/(.*))?/?$\";s:51:\"index.php?attachment=$matches[1]&wc-api=$matches[3]\";s:24:\"([^/]+)(?:/([0-9]+))?/?$\";s:43:\"index.php?name=$matches[1]&page=$matches[2]\";s:16:\"[^/]+/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:26:\"[^/]+/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:46:\"[^/]+/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:41:\"[^/]+/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:41:\"[^/]+/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:22:\"[^/]+/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";}','on'),
(31,'hack_file','0','on'),
(32,'blog_charset','UTF-8','on'),
(33,'moderation_keys','','off'),
(34,'active_plugins','a:3:{i:0;s:41:\"create-block-theme/create-block-theme.php\";i:1;s:57:\"woocommerce-gateway-stripe/woocommerce-gateway-stripe.php\";i:2;s:27:\"woocommerce/woocommerce.php\";}','on'),
(35,'category_base','','on'),
(36,'ping_sites','https://rpc.pingomatic.com/','on'),
(37,'comment_max_links','2','on'),
(38,'gmt_offset','0','on'),
(39,'default_email_category','1','on'),
(40,'recently_edited','','off'),
(41,'template','twentytwentyfive','on'),
(42,'stylesheet','vilaine-cycles','on'),
(43,'comment_registration','0','on'),
(44,'html_type','text/html','on'),
(45,'use_trackback','0','on'),
(46,'default_role','subscriber','on'),
(47,'db_version','61833','on'),
(48,'uploads_use_yearmonth_folders','1','on'),
(49,'upload_path','','on'),
(50,'blog_public','1','on'),
(51,'default_link_category','2','on'),
(52,'show_on_front','posts','on'),
(53,'tag_base','','on'),
(54,'show_avatars','1','on'),
(55,'avatar_rating','G','on'),
(56,'upload_url_path','','on'),
(57,'thumbnail_size_w','150','on'),
(58,'thumbnail_size_h','150','on'),
(59,'thumbnail_crop','1','on'),
(60,'medium_size_w','300','on'),
(61,'medium_size_h','300','on'),
(62,'avatar_default','mystery','on'),
(63,'large_size_w','1024','on'),
(64,'large_size_h','1024','on'),
(65,'image_default_link_type','none','on'),
(66,'image_default_size','','on'),
(67,'image_default_align','','on'),
(68,'close_comments_for_old_posts','0','on'),
(69,'close_comments_days_old','14','on'),
(70,'thread_comments','1','on'),
(71,'thread_comments_depth','5','on'),
(72,'page_comments','0','on'),
(73,'comments_per_page','50','on'),
(74,'default_comments_page','newest','on'),
(75,'comment_order','asc','on'),
(76,'sticky_posts','a:0:{}','on'),
(77,'widget_categories','a:0:{}','on'),
(78,'widget_text','a:0:{}','on'),
(79,'widget_rss','a:0:{}','on'),
(80,'uninstall_plugins','a:0:{}','off'),
(81,'timezone_string','Europe/Paris','on'),
(82,'page_for_posts','0','on'),
(83,'page_on_front','0','on'),
(84,'default_post_format','0','on'),
(85,'link_manager_enabled','0','on'),
(86,'finished_splitting_shared_terms','1','on'),
(87,'site_icon','91','on'),
(88,'medium_large_size_w','768','on'),
(89,'medium_large_size_h','0','on'),
(90,'wp_page_for_privacy_policy','3','on'),
(91,'show_comments_cookies_opt_in','1','on'),
(92,'admin_email_lifespan','1812144135','on'),
(93,'disallowed_keys','','off'),
(94,'comment_previously_approved','1','on'),
(95,'auto_plugin_theme_update_emails','a:0:{}','off'),
(96,'auto_update_core_dev','enabled','on'),
(97,'auto_update_core_minor','enabled','on'),
(98,'auto_update_core_major','enabled','on'),
(99,'wp_force_deactivated_plugins','a:0:{}','on'),
(100,'wp_attachment_pages_enabled','0','on'),
(101,'wp_notes_notify','1','on'),
(102,'initial_db_version','61833','on'),
(103,'wp_user_roles','a:7:{s:13:\"administrator\";a:2:{s:4:\"name\";s:13:\"Administrator\";s:12:\"capabilities\";a:115:{s:13:\"switch_themes\";b:1;s:11:\"edit_themes\";b:1;s:16:\"activate_plugins\";b:1;s:12:\"edit_plugins\";b:1;s:10:\"edit_users\";b:1;s:10:\"edit_files\";b:1;s:14:\"manage_options\";b:1;s:17:\"moderate_comments\";b:1;s:17:\"manage_categories\";b:1;s:12:\"manage_links\";b:1;s:12:\"upload_files\";b:1;s:6:\"import\";b:1;s:15:\"unfiltered_html\";b:1;s:10:\"edit_posts\";b:1;s:17:\"edit_others_posts\";b:1;s:20:\"edit_published_posts\";b:1;s:13:\"publish_posts\";b:1;s:10:\"edit_pages\";b:1;s:4:\"read\";b:1;s:8:\"level_10\";b:1;s:7:\"level_9\";b:1;s:7:\"level_8\";b:1;s:7:\"level_7\";b:1;s:7:\"level_6\";b:1;s:7:\"level_5\";b:1;s:7:\"level_4\";b:1;s:7:\"level_3\";b:1;s:7:\"level_2\";b:1;s:7:\"level_1\";b:1;s:7:\"level_0\";b:1;s:17:\"edit_others_pages\";b:1;s:20:\"edit_published_pages\";b:1;s:13:\"publish_pages\";b:1;s:12:\"delete_pages\";b:1;s:19:\"delete_others_pages\";b:1;s:22:\"delete_published_pages\";b:1;s:12:\"delete_posts\";b:1;s:19:\"delete_others_posts\";b:1;s:22:\"delete_published_posts\";b:1;s:20:\"delete_private_posts\";b:1;s:18:\"edit_private_posts\";b:1;s:18:\"read_private_posts\";b:1;s:20:\"delete_private_pages\";b:1;s:18:\"edit_private_pages\";b:1;s:18:\"read_private_pages\";b:1;s:12:\"delete_users\";b:1;s:12:\"create_users\";b:1;s:17:\"unfiltered_upload\";b:1;s:14:\"edit_dashboard\";b:1;s:14:\"update_plugins\";b:1;s:14:\"delete_plugins\";b:1;s:15:\"install_plugins\";b:1;s:13:\"update_themes\";b:1;s:14:\"install_themes\";b:1;s:11:\"update_core\";b:1;s:10:\"list_users\";b:1;s:12:\"remove_users\";b:1;s:13:\"promote_users\";b:1;s:18:\"edit_theme_options\";b:1;s:13:\"delete_themes\";b:1;s:6:\"export\";b:1;s:18:\"manage_woocommerce\";b:1;s:16:\"create_customers\";b:1;s:24:\"view_woocommerce_reports\";b:1;s:12:\"edit_product\";b:1;s:12:\"read_product\";b:1;s:14:\"delete_product\";b:1;s:13:\"edit_products\";b:1;s:20:\"edit_others_products\";b:1;s:16:\"publish_products\";b:1;s:21:\"read_private_products\";b:1;s:15:\"delete_products\";b:1;s:23:\"delete_private_products\";b:1;s:25:\"delete_published_products\";b:1;s:22:\"delete_others_products\";b:1;s:21:\"edit_private_products\";b:1;s:23:\"edit_published_products\";b:1;s:20:\"manage_product_terms\";b:1;s:18:\"edit_product_terms\";b:1;s:20:\"delete_product_terms\";b:1;s:20:\"assign_product_terms\";b:1;s:15:\"edit_shop_order\";b:1;s:15:\"read_shop_order\";b:1;s:17:\"delete_shop_order\";b:1;s:16:\"edit_shop_orders\";b:1;s:23:\"edit_others_shop_orders\";b:1;s:19:\"publish_shop_orders\";b:1;s:24:\"read_private_shop_orders\";b:1;s:18:\"delete_shop_orders\";b:1;s:26:\"delete_private_shop_orders\";b:1;s:28:\"delete_published_shop_orders\";b:1;s:25:\"delete_others_shop_orders\";b:1;s:24:\"edit_private_shop_orders\";b:1;s:26:\"edit_published_shop_orders\";b:1;s:23:\"manage_shop_order_terms\";b:1;s:21:\"edit_shop_order_terms\";b:1;s:23:\"delete_shop_order_terms\";b:1;s:23:\"assign_shop_order_terms\";b:1;s:16:\"edit_shop_coupon\";b:1;s:16:\"read_shop_coupon\";b:1;s:18:\"delete_shop_coupon\";b:1;s:17:\"edit_shop_coupons\";b:1;s:24:\"edit_others_shop_coupons\";b:1;s:20:\"publish_shop_coupons\";b:1;s:25:\"read_private_shop_coupons\";b:1;s:19:\"delete_shop_coupons\";b:1;s:27:\"delete_private_shop_coupons\";b:1;s:29:\"delete_published_shop_coupons\";b:1;s:26:\"delete_others_shop_coupons\";b:1;s:25:\"edit_private_shop_coupons\";b:1;s:27:\"edit_published_shop_coupons\";b:1;s:24:\"manage_shop_coupon_terms\";b:1;s:22:\"edit_shop_coupon_terms\";b:1;s:24:\"delete_shop_coupon_terms\";b:1;s:24:\"assign_shop_coupon_terms\";b:1;}}s:6:\"editor\";a:2:{s:4:\"name\";s:6:\"Editor\";s:12:\"capabilities\";a:34:{s:17:\"moderate_comments\";b:1;s:17:\"manage_categories\";b:1;s:12:\"manage_links\";b:1;s:12:\"upload_files\";b:1;s:15:\"unfiltered_html\";b:1;s:10:\"edit_posts\";b:1;s:17:\"edit_others_posts\";b:1;s:20:\"edit_published_posts\";b:1;s:13:\"publish_posts\";b:1;s:10:\"edit_pages\";b:1;s:4:\"read\";b:1;s:7:\"level_7\";b:1;s:7:\"level_6\";b:1;s:7:\"level_5\";b:1;s:7:\"level_4\";b:1;s:7:\"level_3\";b:1;s:7:\"level_2\";b:1;s:7:\"level_1\";b:1;s:7:\"level_0\";b:1;s:17:\"edit_others_pages\";b:1;s:20:\"edit_published_pages\";b:1;s:13:\"publish_pages\";b:1;s:12:\"delete_pages\";b:1;s:19:\"delete_others_pages\";b:1;s:22:\"delete_published_pages\";b:1;s:12:\"delete_posts\";b:1;s:19:\"delete_others_posts\";b:1;s:22:\"delete_published_posts\";b:1;s:20:\"delete_private_posts\";b:1;s:18:\"edit_private_posts\";b:1;s:18:\"read_private_posts\";b:1;s:20:\"delete_private_pages\";b:1;s:18:\"edit_private_pages\";b:1;s:18:\"read_private_pages\";b:1;}}s:6:\"author\";a:2:{s:4:\"name\";s:6:\"Author\";s:12:\"capabilities\";a:10:{s:12:\"upload_files\";b:1;s:10:\"edit_posts\";b:1;s:20:\"edit_published_posts\";b:1;s:13:\"publish_posts\";b:1;s:4:\"read\";b:1;s:7:\"level_2\";b:1;s:7:\"level_1\";b:1;s:7:\"level_0\";b:1;s:12:\"delete_posts\";b:1;s:22:\"delete_published_posts\";b:1;}}s:11:\"contributor\";a:2:{s:4:\"name\";s:11:\"Contributor\";s:12:\"capabilities\";a:5:{s:10:\"edit_posts\";b:1;s:4:\"read\";b:1;s:7:\"level_1\";b:1;s:7:\"level_0\";b:1;s:12:\"delete_posts\";b:1;}}s:10:\"subscriber\";a:2:{s:4:\"name\";s:10:\"Subscriber\";s:12:\"capabilities\";a:2:{s:4:\"read\";b:1;s:7:\"level_0\";b:1;}}s:8:\"customer\";a:2:{s:4:\"name\";s:8:\"Customer\";s:12:\"capabilities\";a:1:{s:4:\"read\";b:1;}}s:12:\"shop_manager\";a:2:{s:4:\"name\";s:12:\"Shop manager\";s:12:\"capabilities\";a:93:{s:7:\"level_9\";b:1;s:7:\"level_8\";b:1;s:7:\"level_7\";b:1;s:7:\"level_6\";b:1;s:7:\"level_5\";b:1;s:7:\"level_4\";b:1;s:7:\"level_3\";b:1;s:7:\"level_2\";b:1;s:7:\"level_1\";b:1;s:7:\"level_0\";b:1;s:4:\"read\";b:1;s:18:\"read_private_pages\";b:1;s:18:\"read_private_posts\";b:1;s:10:\"edit_posts\";b:1;s:10:\"edit_pages\";b:1;s:20:\"edit_published_posts\";b:1;s:20:\"edit_published_pages\";b:1;s:18:\"edit_private_pages\";b:1;s:18:\"edit_private_posts\";b:1;s:17:\"edit_others_posts\";b:1;s:17:\"edit_others_pages\";b:1;s:13:\"publish_posts\";b:1;s:13:\"publish_pages\";b:1;s:12:\"delete_posts\";b:1;s:12:\"delete_pages\";b:1;s:20:\"delete_private_pages\";b:1;s:20:\"delete_private_posts\";b:1;s:22:\"delete_published_pages\";b:1;s:22:\"delete_published_posts\";b:1;s:19:\"delete_others_posts\";b:1;s:19:\"delete_others_pages\";b:1;s:17:\"manage_categories\";b:1;s:12:\"manage_links\";b:1;s:17:\"moderate_comments\";b:1;s:12:\"upload_files\";b:1;s:6:\"export\";b:1;s:6:\"import\";b:1;s:10:\"list_users\";b:1;s:18:\"edit_theme_options\";b:1;s:18:\"manage_woocommerce\";b:1;s:16:\"create_customers\";b:1;s:24:\"view_woocommerce_reports\";b:1;s:12:\"edit_product\";b:1;s:12:\"read_product\";b:1;s:14:\"delete_product\";b:1;s:13:\"edit_products\";b:1;s:20:\"edit_others_products\";b:1;s:16:\"publish_products\";b:1;s:21:\"read_private_products\";b:1;s:15:\"delete_products\";b:1;s:23:\"delete_private_products\";b:1;s:25:\"delete_published_products\";b:1;s:22:\"delete_others_products\";b:1;s:21:\"edit_private_products\";b:1;s:23:\"edit_published_products\";b:1;s:20:\"manage_product_terms\";b:1;s:18:\"edit_product_terms\";b:1;s:20:\"delete_product_terms\";b:1;s:20:\"assign_product_terms\";b:1;s:15:\"edit_shop_order\";b:1;s:15:\"read_shop_order\";b:1;s:17:\"delete_shop_order\";b:1;s:16:\"edit_shop_orders\";b:1;s:23:\"edit_others_shop_orders\";b:1;s:19:\"publish_shop_orders\";b:1;s:24:\"read_private_shop_orders\";b:1;s:18:\"delete_shop_orders\";b:1;s:26:\"delete_private_shop_orders\";b:1;s:28:\"delete_published_shop_orders\";b:1;s:25:\"delete_others_shop_orders\";b:1;s:24:\"edit_private_shop_orders\";b:1;s:26:\"edit_published_shop_orders\";b:1;s:23:\"manage_shop_order_terms\";b:1;s:21:\"edit_shop_order_terms\";b:1;s:23:\"delete_shop_order_terms\";b:1;s:23:\"assign_shop_order_terms\";b:1;s:16:\"edit_shop_coupon\";b:1;s:16:\"read_shop_coupon\";b:1;s:18:\"delete_shop_coupon\";b:1;s:17:\"edit_shop_coupons\";b:1;s:24:\"edit_others_shop_coupons\";b:1;s:20:\"publish_shop_coupons\";b:1;s:25:\"read_private_shop_coupons\";b:1;s:19:\"delete_shop_coupons\";b:1;s:27:\"delete_private_shop_coupons\";b:1;s:29:\"delete_published_shop_coupons\";b:1;s:26:\"delete_others_shop_coupons\";b:1;s:25:\"edit_private_shop_coupons\";b:1;s:27:\"edit_published_shop_coupons\";b:1;s:24:\"manage_shop_coupon_terms\";b:1;s:22:\"edit_shop_coupon_terms\";b:1;s:24:\"delete_shop_coupon_terms\";b:1;s:24:\"assign_shop_coupon_terms\";b:1;}}}','on'),
(104,'fresh_site','0','off'),
(105,'user_count','1','off'),
(106,'widget_block','a:6:{i:2;a:1:{s:7:\"content\";s:19:\"<!-- wp:search /-->\";}i:3;a:1:{s:7:\"content\";s:154:\"<!-- wp:group --><div class=\"wp-block-group\"><!-- wp:heading --><h2>Recent Posts</h2><!-- /wp:heading --><!-- wp:latest-posts /--></div><!-- /wp:group -->\";}i:4;a:1:{s:7:\"content\";s:227:\"<!-- wp:group --><div class=\"wp-block-group\"><!-- wp:heading --><h2>Recent Comments</h2><!-- /wp:heading --><!-- wp:latest-comments {\"displayAvatar\":false,\"displayDate\":false,\"displayExcerpt\":false} /--></div><!-- /wp:group -->\";}i:5;a:1:{s:7:\"content\";s:146:\"<!-- wp:group --><div class=\"wp-block-group\"><!-- wp:heading --><h2>Archives</h2><!-- /wp:heading --><!-- wp:archives /--></div><!-- /wp:group -->\";}i:6;a:1:{s:7:\"content\";s:150:\"<!-- wp:group --><div class=\"wp-block-group\"><!-- wp:heading --><h2>Categories</h2><!-- /wp:heading --><!-- wp:categories /--></div><!-- /wp:group -->\";}s:12:\"_multiwidget\";i:1;}','auto'),
(107,'sidebars_widgets','a:2:{s:19:\"wp_inactive_widgets\";a:5:{i:0;s:7:\"block-2\";i:1;s:7:\"block-3\";i:2;s:7:\"block-4\";i:3;s:7:\"block-5\";i:4;s:7:\"block-6\";}s:13:\"array_version\";i:3;}','auto'),
(108,'widget_pages','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(109,'widget_calendar','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(110,'widget_archives','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(111,'widget_media_audio','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(112,'widget_media_image','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(113,'widget_media_gallery','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(114,'widget_media_video','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(115,'widget_meta','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(116,'widget_search','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(117,'widget_recent-posts','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(118,'widget_recent-comments','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(119,'widget_tag_cloud','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(120,'widget_nav_menu','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(121,'widget_custom_html','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(126,'WPLANG','fr_FR','auto'),
(134,'action_scheduler_hybrid_store_demarkation','4','auto'),
(135,'schema-ActionScheduler_StoreSchema','8.0.1796592153','auto'),
(136,'schema-ActionScheduler_LoggerSchema','3.0.1796592153','auto'),
(145,'woocommerce_newly_installed','no','auto'),
(146,'woocommerce_order_stats_has_fulfillment_column','no','off'),
(147,'woocommerce_schema_version','920','auto'),
(148,'woocommerce_store_address','12 quai de la Vilaine','on'),
(149,'woocommerce_store_address_2','','on'),
(150,'woocommerce_store_city','Rennes','on'),
(151,'woocommerce_default_country','FR:35','on'),
(152,'woocommerce_store_postcode','35000','on'),
(153,'woocommerce_allowed_countries','specific','on'),
(154,'woocommerce_all_except_countries','','on'),
(155,'woocommerce_specific_allowed_countries','a:1:{i:0;s:2:\"FR\";}','on'),
(156,'woocommerce_ship_to_countries','','on'),
(157,'woocommerce_specific_ship_to_countries','','on'),
(158,'woocommerce_default_customer_address','base','on'),
(159,'woocommerce_address_autocomplete_enabled','no','on'),
(160,'woocommerce_calc_taxes','yes','on'),
(161,'woocommerce_enable_coupons','yes','on'),
(162,'woocommerce_calc_discounts_sequentially','no','off'),
(163,'woocommerce_currency','EUR','on'),
(164,'woocommerce_currency_pos','right_space','on'),
(165,'woocommerce_price_thousand_sep',' ','on'),
(166,'woocommerce_price_decimal_sep',',','on'),
(167,'woocommerce_price_num_decimals','2','on'),
(168,'woocommerce_shop_page_id','5','on'),
(169,'woocommerce_cart_redirect_after_add','no','on'),
(170,'woocommerce_enable_ajax_add_to_cart','yes','on'),
(171,'woocommerce_placeholder_image','4','on'),
(172,'woocommerce_weight_unit','kg','on'),
(173,'woocommerce_dimension_unit','cm','on'),
(174,'woocommerce_enable_reviews','yes','on'),
(175,'woocommerce_review_rating_verification_label','yes','off'),
(176,'woocommerce_review_rating_verification_required','no','off'),
(177,'woocommerce_enable_review_rating','yes','on'),
(178,'woocommerce_review_rating_required','yes','off'),
(179,'woocommerce_manage_stock','yes','on'),
(180,'woocommerce_hold_stock_minutes','60','off'),
(181,'woocommerce_notify_low_stock','yes','off'),
(182,'woocommerce_notify_no_stock','yes','off'),
(183,'woocommerce_notify_backorder','yes','off'),
(184,'woocommerce_stock_email_recipient','gerant@vilaine-cycles.test','off'),
(185,'woocommerce_notify_low_stock_amount','2','off'),
(186,'woocommerce_notify_no_stock_amount','0','on'),
(187,'woocommerce_hide_out_of_stock_items','no','on'),
(188,'woocommerce_stock_format','','on'),
(189,'woocommerce_file_download_method','force','off'),
(190,'woocommerce_downloads_redirect_fallback_allowed','no','off'),
(191,'woocommerce_downloads_require_login','no','off'),
(192,'woocommerce_downloads_grant_access_after_payment','yes','off'),
(193,'woocommerce_downloads_deliver_inline','','off'),
(194,'woocommerce_downloads_add_hash_to_filename','yes','on'),
(195,'woocommerce_downloads_count_partial','yes','on'),
(197,'woocommerce_attribute_lookup_direct_updates','no','on'),
(198,'woocommerce_attribute_lookup_optimized_updates','no','on'),
(199,'woocommerce_product_match_featured_image_by_sku','no','on'),
(200,'woocommerce_prices_include_tax','yes','on'),
(201,'woocommerce_tax_based_on','shipping','on'),
(202,'woocommerce_shipping_tax_class','inherit','on'),
(203,'woocommerce_tax_round_at_subtotal','no','on'),
(204,'woocommerce_tax_classes','','on'),
(205,'woocommerce_tax_display_shop','incl','on'),
(206,'woocommerce_tax_display_cart','incl','on'),
(207,'woocommerce_price_display_suffix','','on'),
(208,'woocommerce_tax_total_display','itemized','off'),
(209,'woocommerce_enable_shipping_calc','yes','off'),
(210,'woocommerce_shipping_cost_requires_address','no','on'),
(211,'woocommerce_shipping_hide_rates_when_free','no','off'),
(212,'woocommerce_ship_to_destination','billing','off'),
(213,'woocommerce_shipping_debug_mode','no','on'),
(214,'woocommerce_enable_guest_checkout','yes','off'),
(215,'woocommerce_enable_checkout_login_reminder','no','off'),
(216,'woocommerce_enable_delayed_account_creation','no','off'),
(217,'woocommerce_enable_signup_and_login_from_checkout','no','off'),
(218,'woocommerce_enable_myaccount_registration','no','off'),
(219,'woocommerce_registration_generate_password','yes','off'),
(220,'woocommerce_registration_generate_username','yes','off'),
(221,'woocommerce_erasure_request_removes_order_data','no','off'),
(222,'woocommerce_erasure_request_removes_download_data','no','off'),
(223,'woocommerce_allow_bulk_remove_personal_data','no','off'),
(224,'woocommerce_registration_privacy_policy_text','Your personal data will be used to support your experience throughout this website, to manage access to your account, and for other purposes described in our [privacy_policy].','on'),
(225,'woocommerce_checkout_privacy_policy_text','Your personal data will be used to process your order, support your experience throughout this website, and for other purposes described in our [privacy_policy].','on'),
(226,'woocommerce_delete_inactive_accounts','a:2:{s:6:\"number\";i:36;s:4:\"unit\";s:6:\"months\";}','off'),
(227,'woocommerce_trash_pending_orders','','off'),
(228,'woocommerce_trash_failed_orders','','off'),
(229,'woocommerce_trash_cancelled_orders','','off'),
(230,'woocommerce_anonymize_refunded_orders','a:2:{s:6:\"number\";s:0:\"\";s:4:\"unit\";s:6:\"months\";}','off'),
(231,'woocommerce_anonymize_completed_orders','a:2:{s:6:\"number\";s:0:\"\";s:4:\"unit\";s:6:\"months\";}','off'),
(232,'woocommerce_email_from_address','gerant@vilaine-cycles.test','off'),
(233,'woocommerce_email_reply_to_enabled','no','off'),
(234,'woocommerce_email_reply_to_name','','off'),
(235,'woocommerce_email_reply_to_address','','off'),
(236,'woocommerce_email_header_image','http://localhost:8080/wp-content/uploads/2026/12/vilaine-cycles-logo.png','off'),
(237,'woocommerce_email_header_image_width','120','on'),
(238,'woocommerce_email_header_alignment','left','on'),
(239,'woocommerce_email_font_family','Helvetica','on'),
(240,'woocommerce_email_footer_text','{site_title}<br />{store_address}','off'),
(241,'woocommerce_email_base_color','#f2994a','off'),
(242,'woocommerce_email_background_color','#faf8f4','off'),
(243,'woocommerce_email_body_background_color','#faf8f4','off'),
(244,'woocommerce_email_text_color','#1e3a4c','off'),
(245,'woocommerce_email_footer_text_color','#1e3a4c','off'),
(246,'woocommerce_email_auto_sync_with_theme','yes','off'),
(247,'woocommerce_pos_store_address','','on'),
(248,'woocommerce_pos_store_phone','','on'),
(249,'woocommerce_pos_store_email','gerant@vilaine-cycles.test','on'),
(250,'woocommerce_pos_refund_returns_policy','','on'),
(251,'woocommerce_cart_page_id','6','off'),
(252,'woocommerce_checkout_page_id','7','off'),
(253,'woocommerce_myaccount_page_id','8','off'),
(254,'woocommerce_terms_page_id','48','off'),
(255,'woocommerce_refund_returns_page_id','9','off'),
(256,'woocommerce_force_ssl_checkout','no','on'),
(257,'woocommerce_unforce_ssl_checkout','no','on'),
(258,'woocommerce_checkout_pay_endpoint','order-pay','on'),
(259,'woocommerce_checkout_order_received_endpoint','order-received','on'),
(260,'woocommerce_myaccount_add_payment_method_endpoint','add-payment-method','on'),
(261,'woocommerce_myaccount_delete_payment_method_endpoint','delete-payment-method','on'),
(262,'woocommerce_myaccount_set_default_payment_method_endpoint','set-default-payment-method','on'),
(263,'woocommerce_myaccount_orders_endpoint','orders','on'),
(264,'woocommerce_myaccount_view_order_endpoint','view-order','on'),
(265,'woocommerce_myaccount_downloads_endpoint','downloads','on'),
(266,'woocommerce_myaccount_edit_account_endpoint','edit-account','on'),
(267,'woocommerce_myaccount_edit_address_endpoint','edit-address','on'),
(268,'woocommerce_myaccount_payment_methods_endpoint','payment-methods','on'),
(269,'woocommerce_myaccount_lost_password_endpoint','lost-password','on'),
(270,'woocommerce_logout_endpoint','customer-logout','on'),
(271,'woocommerce_allow_tracking','no','on'),
(272,'woocommerce_show_marketplace_suggestions','yes','off'),
(273,'woocommerce_custom_orders_table_enabled','yes','on'),
(274,'woocommerce_analytics_enabled','yes','on'),
(275,'woocommerce_feature_rate_limit_checkout_enabled','no','on'),
(276,'woocommerce_feature_order_withdrawal_enabled','no','on'),
(277,'woocommerce_queue_flush_rewrite_rules','no','auto'),
(278,'woocommerce_feature_order_attribution_enabled','yes','on'),
(279,'woocommerce_hpos_datastore_caching_enabled','no','on'),
(280,'woocommerce_feature_remote_logging_enabled','yes','on'),
(281,'woocommerce_feature_deferred_transactional_emails_enabled','no','on'),
(282,'woocommerce_feature_customer_review_request_enabled','no','on'),
(283,'woocommerce_feature_email_improvements_enabled','yes','on'),
(286,'woocommerce_email_improvements_disabled_count','1','auto'),
(287,'woocommerce_email_improvements_first_disabled_at','2026-12-06 21:22:37','auto'),
(288,'woocommerce_email_improvements_last_disabled_at','2026-12-06 21:22:37','auto'),
(289,'woocommerce_feature_blueprint_enabled','yes','on'),
(290,'woocommerce_feature_cost_of_goods_sold_enabled','no','on'),
(291,'woocommerce_feature_product_gallery_videos_enabled','no','on'),
(292,'woocommerce_hpos_fts_index_enabled','no','on'),
(293,'woocommerce_feature_block_email_editor_enabled','no','on'),
(294,'woocommerce_feature_wc_visual_attribute_enabled','no','on'),
(295,'woocommerce_feature_destroy-empty-sessions_enabled','no','on'),
(296,'woocommerce_feature_rest_api_caching_enabled','no','on'),
(297,'woocommerce_cart_save_for_later_enabled','no','on'),
(298,'woocommerce_product_wishlist_enabled','no','on'),
(299,'woocommerce_feature_product_instance_caching_enabled','yes','on'),
(300,'woocommerce_feature_customer_stock_notifications_enabled','no','on'),
(301,'woocommerce_feature_block_editor_unified_assets_enabled','no','on'),
(302,'woocommerce_feature_extensible_abilities_enabled','no','on'),
(303,'woocommerce_single_image_width','600','on'),
(304,'woocommerce_thumbnail_image_width','300','on'),
(305,'woocommerce_checkout_highlight_required_fields','yes','on'),
(306,'woocommerce_demo_store','no','off'),
(307,'wc_downloads_approved_directories_mode','enabled','auto'),
(308,'woocommerce_permalinks','a:5:{s:12:\"product_base\";s:7:\"product\";s:13:\"category_base\";s:16:\"product-category\";s:8:\"tag_base\";s:11:\"product-tag\";s:14:\"attribute_base\";s:0:\"\";s:22:\"use_verbose_page_rules\";b:0;}','auto'),
(311,'default_product_cat','15','auto'),
(314,'woocommerce_paypal_settings','a:25:{s:7:\"enabled\";s:2:\"no\";s:5:\"title\";s:6:\"PayPal\";s:11:\"description\";s:85:\"Pay via PayPal; you can pay with your credit card if you don\'t have a PayPal account.\";s:5:\"email\";s:26:\"gerant@vilaine-cycles.test\";s:8:\"advanced\";s:0:\"\";s:8:\"testmode\";s:2:\"no\";s:13:\"paymentaction\";s:4:\"sale\";s:14:\"paypal_buttons\";s:3:\"yes\";s:14:\"invoice_prefix\";s:3:\"WC-\";s:13:\"send_shipping\";s:3:\"yes\";s:16:\"address_override\";s:2:\"no\";s:5:\"debug\";s:2:\"no\";s:9:\"image_url\";s:0:\"\";s:16:\"ipn_notification\";s:3:\"yes\";s:14:\"receiver_email\";s:26:\"gerant@vilaine-cycles.test\";s:14:\"identity_token\";s:0:\"\";s:11:\"api_details\";s:0:\"\";s:12:\"api_username\";s:0:\"\";s:12:\"api_password\";s:0:\"\";s:13:\"api_signature\";s:0:\"\";s:20:\"sandbox_api_username\";s:0:\"\";s:20:\"sandbox_api_password\";s:0:\"\";s:21:\"sandbox_api_signature\";s:0:\"\";s:28:\"transact_onboarding_complete\";s:2:\"no\";s:12:\"_should_load\";s:2:\"no\";}','on'),
(315,'woocommerce_version','11.3.1','auto'),
(316,'woocommerce_db_version','11.3.1','auto'),
(317,'woocommerce_store_id','383d4cfd-71e8-494e-9dba-39333893e17e','auto'),
(318,'woocommerce_admin_install_timestamp','1796592159','auto'),
(319,'woocommerce_inbox_variant_assignment','8','auto'),
(320,'woocommerce_remote_variant_assignment','19','auto'),
(321,'woocommerce_attribute_lookup_enabled','no','auto'),
(330,'action_scheduler_lock_async-request-runner','6b17f6c4cd2518.18166730|1796732672','no'),
(331,'woocommerce_admin_notices','a:0:{}','auto'),
(332,'woocommerce_maxmind_geolocation_settings','a:1:{s:15:\"database_prefix\";s:32:\"3e6ZHyTfgt13ZTy82y4iZob34cZn9Ovi\";}','on'),
(334,'widget_woocommerce_widget_cart','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(335,'widget_woocommerce_layered_nav_filters','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(336,'widget_woocommerce_layered_nav','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(337,'widget_woocommerce_price_filter','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(338,'widget_woocommerce_product_categories','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(339,'widget_woocommerce_product_search','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(340,'widget_woocommerce_product_tag_cloud','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(341,'widget_woocommerce_products','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(342,'widget_woocommerce_recently_viewed_products','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(343,'widget_woocommerce_top_rated_products','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(344,'widget_woocommerce_recent_reviews','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(345,'widget_woocommerce_rating_filter','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(346,'widget_wc_brands_brand_description','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(347,'widget_woocommerce_brand_nav','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(348,'widget_wc_brands_brand_thumbnails','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(352,'woocommerce_checkout_phone_field','optional','auto'),
(353,'woocommerce_checkout_company_field','hidden','auto'),
(354,'woocommerce_checkout_address_2_field','optional','auto'),
(357,'woocommerce_admin_pes_incentive_woopayments_store_had_woopayments','no','auto'),
(358,'woocommerce_admin_pes_incentive_woopayments_store_had_woopayments_version','2','auto'),
(361,'woocommerce_gateway_order','a:31:{s:19:\"_wc_pes_woopayments\";i:0;s:25:\"_wc_pes_paypal_full_stack\";i:1;s:14:\"_wc_pes_stripe\";i:2;s:6:\"stripe\";i:3;s:22:\"stripe_us_bank_account\";i:4;s:13:\"stripe_alipay\";i:5;s:17:\"stripe_amazon_pay\";i:6;s:11:\"stripe_blik\";i:7;s:14:\"stripe_giropay\";i:8;s:13:\"stripe_klarna\";i:9;s:13:\"stripe_affirm\";i:10;s:24:\"stripe_afterpay_clearpay\";i:11;s:10:\"stripe_eps\";i:12;s:17:\"stripe_bancontact\";i:13;s:13:\"stripe_boleto\";i:14;s:12:\"stripe_ideal\";i:15;s:11:\"stripe_oxxo\";i:16;s:17:\"stripe_sepa_debit\";i:17;s:10:\"stripe_p24\";i:18;s:13:\"stripe_sofort\";i:19;s:17:\"stripe_multibanco\";i:20;s:11:\"stripe_link\";i:21;s:17:\"stripe_wechat_pay\";i:22;s:14:\"stripe_cashapp\";i:23;s:17:\"stripe_acss_debit\";i:24;s:17:\"stripe_bacs_debit\";i:25;s:20:\"stripe_au_becs_debit\";i:26;s:33:\"_wc_offline_payment_methods_group\";i:27;s:4:\"bacs\";i:28;s:6:\"cheque\";i:29;s:3:\"cod\";i:30;}','auto'),
(365,'woocommerce_hooked_blocks_version','11.3.1','auto'),
(366,'woocommerce_custom_orders_table_created','yes','auto'),
(367,'woocommerce_coming_soon','no','auto'),
(368,'woocommerce_store_pages_only','yes','auto'),
(369,'woocommerce_email_improvements_enabled_count','1','auto'),
(370,'woocommerce_email_improvements_first_enabled_at','2026-12-06 21:22:56','auto'),
(371,'woocommerce_email_improvements_last_enabled_at','2026-12-06 21:22:56','auto'),
(372,'woocommerce_email_improvements_default_enabled','yes','auto'),
(373,'woocommerce_customer_stock_notifications_allow_signups','yes','auto'),
(374,'woocommerce_analytics_scheduled_import','yes','auto'),
(375,'woocommerce_admin_scheduler_last_processed_order_modified_date','2026-12-06 21:21:56','auto'),
(376,'woocommerce_admin_scheduler_last_processed_order_id','0','auto'),
(377,'woocommerce_use_legacy_get_variations_price_hash','no','on'),
(378,'woocommerce_initial_installed_version','11.3.1','off'),
(379,'wc_blocks_db_schema_version','260','auto'),
(380,'wc_remote_inbox_notifications_stored_state','O:8:\"stdClass\":2:{s:22:\"there_were_no_products\";b:1;s:22:\"there_are_now_products\";b:0;}','off'),
(381,'woocommerce_onboarding_profile','a:1:{s:7:\"skipped\";b:1;}','auto'),
(382,'woocommerce_email_from_name','Vilaine Cycles','auto'),
(386,'current_theme_supports_woocommerce','yes','auto'),
(390,'theme_mods_twentytwentyfive','a:4:{s:18:\"custom_css_post_id\";i:-1;s:16:\"sidebars_widgets\";a:2:{s:4:\"time\";i:1796659372;s:4:\"data\";a:3:{s:19:\"wp_inactive_widgets\";a:0:{}s:9:\"sidebar-1\";a:3:{i:0;s:7:\"block-2\";i:1;s:7:\"block-3\";i:2;s:7:\"block-4\";}s:9:\"sidebar-2\";a:2:{i:0;s:7:\"block-5\";i:1;s:7:\"block-6\";}}}s:19:\"wp_classic_sidebars\";a:0:{}s:18:\"nav_menu_locations\";a:0:{}}','off'),
(406,'can_compress_scripts','0','on'),
(432,'woocommerce_admin-extensions-without-subscription-last-plugins','a:0:{}','on'),
(433,'woocommerce_share_key','qP1hz01FdCnfiOzGOlvJhyOaK20bB4dk','auto'),
(434,'woocommerce_payments_provider_state_snapshots','a:1:{s:26:\"woocommerce-gateway-stripe\";a:5:{s:17:\"account_connected\";b:1;s:17:\"account_test_mode\";b:1;s:16:\"extension_active\";b:1;s:11:\"needs_setup\";b:0;s:9:\"test_mode\";b:1;}}','off'),
(453,'woocommerce_task_list_tracked_completed_tasks','a:6:{i:0;s:8:\"products\";i:1;s:8:\"payments\";i:2;s:3:\"tax\";i:3;s:8:\"shipping\";i:4;s:17:\"launch-your-store\";i:5;s:15:\"review-shipping\";}','auto'),
(611,'woocommerce_task_list_tracked_completed_actions','a:1:{i:0;s:3:\"tax\";}','auto'),
(612,'woocommerce_free_shipping_1_settings','a:4:{s:5:\"title\";s:39:\"Colissimo offert (48-72 h, dès 50 €)\";s:8:\"requires\";s:10:\"min_amount\";s:10:\"min_amount\";s:2:\"50\";s:16:\"ignore_discounts\";s:2:\"no\";}','auto'),
(613,'woocommerce_flat_rate_2_settings','a:3:{s:5:\"title\";s:32:\"Point relais (3-5 jours ouvrés)\";s:10:\"tax_status\";s:7:\"taxable\";s:4:\"cost\";s:8:\"4.083333\";}','auto'),
(614,'woocommerce_flat_rate_3_settings','a:3:{s:5:\"title\";s:19:\"Colissimo (48-72 h)\";s:10:\"tax_status\";s:7:\"taxable\";s:4:\"cost\";s:4:\"5.75\";}','auto'),
(615,'woocommerce_bacs_settings','a:5:{s:7:\"enabled\";s:3:\"yes\";s:5:\"title\";s:17:\"Virement bancaire\";s:11:\"description\";s:167:\"Effectuez le paiement par virement sur notre compte bancaire. Indiquez le numéro de commande en référence. Votre commande sera expédiée dès réception des fonds.\";s:12:\"instructions\";s:157:\"Merci de votre commande. Effectuez le virement en indiquant le numéro de commande en référence : votre commande sera expédiée dès réception des fonds.\";s:15:\"account_details\";s:0:\"\";}','auto'),
(616,'woocommerce_bacs_accounts','a:1:{i:0;a:6:{s:12:\"account_name\";s:38:\"Vilaine Cycles SAS (société fictive)\";s:14:\"account_number\";s:11:\"00000000000\";s:9:\"bank_name\";s:32:\"Banque Fictive de Démonstration\";s:9:\"sort_code\";s:5:\"00000\";s:4:\"iban\";s:42:\"FR00 0000 0000 0000 0000 0000 000 (FICTIF)\";s:3:\"bic\";s:11:\"FICTFRPPXXX\";}}','auto'),
(638,'jetpack_connection_active_plugins','a:1:{s:11:\"woocommerce\";a:1:{s:4:\"name\";s:11:\"WooCommerce\";}}','auto'),
(656,'recently_activated','a:1:{s:57:\"woocommerce-gateway-stripe/woocommerce-gateway-stripe.php\";i:1796597469;}','off'),
(657,'woocommerce_pickup_location_settings','a:4:{s:7:\"enabled\";s:2:\"no\";s:5:\"title\";s:0:\"\";s:4:\"cost\";s:0:\"\";s:10:\"tax_status\";s:7:\"taxable\";}','auto'),
(829,'woocommerce_admin_created_default_shipping_zones','yes','auto'),
(830,'woocommerce_admin_reviewed_default_shipping_zones','yes','auto'),
(932,'wc_pending_batch_processes','a:1:{i:0;s:66:\"Automattic\\WooCommerce\\Internal\\Logging\\OrderLogsDeletionProcessor\";}','off'),
(985,'current_theme','Vilaine Cycles','auto'),
(986,'theme_mods_vilaine-cycles-classique','a:4:{i:0;b:0;s:18:\"nav_menu_locations\";a:0:{}s:18:\"custom_css_post_id\";i:-1;s:16:\"sidebars_widgets\";a:2:{s:4:\"time\";i:1796732620;s:4:\"data\";a:1:{s:19:\"wp_inactive_widgets\";a:5:{i:0;s:7:\"block-2\";i:1;s:7:\"block-3\";i:2;s:7:\"block-4\";i:3;s:7:\"block-5\";i:4;s:7:\"block-6\";}}}}','off'),
(987,'theme_switched','','auto'),
(990,'woocommerce_maybe_regenerate_images_hash','991b1ca641921cf0f5baf7a2fe85861b','auto'),
(991,'wp_1_wc_regenerate_images_batch_2cabf60000b00b6bd59d80accbec3c55','a:17:{i:0;a:1:{s:13:\"attachment_id\";s:2:\"68\";}i:1;a:1:{s:13:\"attachment_id\";s:2:\"67\";}i:2;a:1:{s:13:\"attachment_id\";s:2:\"66\";}i:3;a:1:{s:13:\"attachment_id\";s:2:\"65\";}i:4;a:1:{s:13:\"attachment_id\";s:2:\"64\";}i:5;a:1:{s:13:\"attachment_id\";s:2:\"63\";}i:6;a:1:{s:13:\"attachment_id\";s:2:\"62\";}i:7;a:1:{s:13:\"attachment_id\";s:2:\"61\";}i:8;a:1:{s:13:\"attachment_id\";s:2:\"60\";}i:9;a:1:{s:13:\"attachment_id\";s:2:\"59\";}i:10;a:1:{s:13:\"attachment_id\";s:2:\"58\";}i:11;a:1:{s:13:\"attachment_id\";s:2:\"57\";}i:12;a:1:{s:13:\"attachment_id\";s:2:\"56\";}i:13;a:1:{s:13:\"attachment_id\";s:2:\"55\";}i:14;a:1:{s:13:\"attachment_id\";s:2:\"54\";}i:15;a:1:{s:13:\"attachment_id\";s:2:\"53\";}i:16;a:1:{s:13:\"attachment_id\";s:1:\"4\";}}','off'),
(1016,'category_children','a:0:{}','auto'),
(1017,'product_cat_children','a:0:{}','auto'),
(1107,'theme_mods_vilaine-cycles','a:5:{s:11:\"custom_logo\";i:90;s:19:\"wp_classic_sidebars\";a:0:{}s:18:\"nav_menu_locations\";a:0:{}s:18:\"custom_css_post_id\";i:-1;s:16:\"sidebars_widgets\";a:2:{s:4:\"time\";i:1796730339;s:4:\"data\";a:1:{s:19:\"wp_inactive_widgets\";a:5:{i:0;s:7:\"block-2\";i:1;s:7:\"block-3\";i:2;s:7:\"block-4\";i:3;s:7:\"block-5\";i:4;s:7:\"block-6\";}}}}','on'),
(1108,'site_logo','90','auto'),
(1144,'wc_stripe_wh_monitor_began_at','1796732659','auto'),
(1145,'wc_stripe_wh_last_success_at','0','auto'),
(1146,'wc_stripe_wh_last_failure_at','0','auto'),
(1147,'wc_stripe_wh_last_error','validation_succeeded','auto'),
(1148,'_site_transient_timeout_theme_roots','1796734459','off'),
(1149,'_site_transient_theme_roots','a:5:{s:16:\"twentytwentyfive\";s:7:\"/themes\";s:16:\"twentytwentyfour\";s:7:\"/themes\";s:17:\"twentytwentythree\";s:7:\"/themes\";s:24:\"vilaine-cycles-classique\";s:7:\"/themes\";s:14:\"vilaine-cycles\";s:7:\"/themes\";}','off'),
(1150,'_transient_woocommerce_webhook_ids_status_active','a:0:{}','on'),
(1151,'_transient_wc_attribute_taxonomies','a:0:{}','on'),
(1152,'_transient_wp_core_block_css_files','a:2:{s:7:\"version\";s:5:\"7.1.5\";s:5:\"files\";a:624:{i:0;s:31:\"accordion-heading/style-rtl.css\";i:1;s:35:\"accordion-heading/style-rtl.min.css\";i:2;s:27:\"accordion-heading/style.css\";i:3;s:31:\"accordion-heading/style.min.css\";i:4;s:28:\"accordion-item/style-rtl.css\";i:5;s:32:\"accordion-item/style-rtl.min.css\";i:6;s:24:\"accordion-item/style.css\";i:7;s:28:\"accordion-item/style.min.css\";i:8;s:29:\"accordion-panel/style-rtl.css\";i:9;s:33:\"accordion-panel/style-rtl.min.css\";i:10;s:25:\"accordion-panel/style.css\";i:11;s:29:\"accordion-panel/style.min.css\";i:12;s:23:\"accordion/style-rtl.css\";i:13;s:27:\"accordion/style-rtl.min.css\";i:14;s:19:\"accordion/style.css\";i:15;s:23:\"accordion/style.min.css\";i:16;s:22:\"archives/style-rtl.css\";i:17;s:26:\"archives/style-rtl.min.css\";i:18;s:18:\"archives/style.css\";i:19;s:22:\"archives/style.min.css\";i:20;s:20:\"audio/editor-rtl.css\";i:21;s:24:\"audio/editor-rtl.min.css\";i:22;s:16:\"audio/editor.css\";i:23;s:20:\"audio/editor.min.css\";i:24;s:19:\"audio/style-rtl.css\";i:25;s:23:\"audio/style-rtl.min.css\";i:26;s:15:\"audio/style.css\";i:27;s:19:\"audio/style.min.css\";i:28;s:19:\"audio/theme-rtl.css\";i:29;s:23:\"audio/theme-rtl.min.css\";i:30;s:15:\"audio/theme.css\";i:31;s:19:\"audio/theme.min.css\";i:32;s:21:\"avatar/editor-rtl.css\";i:33;s:25:\"avatar/editor-rtl.min.css\";i:34;s:17:\"avatar/editor.css\";i:35;s:21:\"avatar/editor.min.css\";i:36;s:20:\"avatar/style-rtl.css\";i:37;s:24:\"avatar/style-rtl.min.css\";i:38;s:16:\"avatar/style.css\";i:39;s:20:\"avatar/style.min.css\";i:40;s:25:\"breadcrumbs/style-rtl.css\";i:41;s:29:\"breadcrumbs/style-rtl.min.css\";i:42;s:21:\"breadcrumbs/style.css\";i:43;s:25:\"breadcrumbs/style.min.css\";i:44;s:21:\"button/editor-rtl.css\";i:45;s:25:\"button/editor-rtl.min.css\";i:46;s:17:\"button/editor.css\";i:47;s:21:\"button/editor.min.css\";i:48;s:20:\"button/style-rtl.css\";i:49;s:24:\"button/style-rtl.min.css\";i:50;s:16:\"button/style.css\";i:51;s:20:\"button/style.min.css\";i:52;s:22:\"buttons/editor-rtl.css\";i:53;s:26:\"buttons/editor-rtl.min.css\";i:54;s:18:\"buttons/editor.css\";i:55;s:22:\"buttons/editor.min.css\";i:56;s:21:\"buttons/style-rtl.css\";i:57;s:25:\"buttons/style-rtl.min.css\";i:58;s:17:\"buttons/style.css\";i:59;s:21:\"buttons/style.min.css\";i:60;s:22:\"calendar/style-rtl.css\";i:61;s:26:\"calendar/style-rtl.min.css\";i:62;s:18:\"calendar/style.css\";i:63;s:22:\"calendar/style.min.css\";i:64;s:25:\"categories/editor-rtl.css\";i:65;s:29:\"categories/editor-rtl.min.css\";i:66;s:21:\"categories/editor.css\";i:67;s:25:\"categories/editor.min.css\";i:68;s:24:\"categories/style-rtl.css\";i:69;s:28:\"categories/style-rtl.min.css\";i:70;s:20:\"categories/style.css\";i:71;s:24:\"categories/style.min.css\";i:72;s:19:\"code/editor-rtl.css\";i:73;s:23:\"code/editor-rtl.min.css\";i:74;s:15:\"code/editor.css\";i:75;s:19:\"code/editor.min.css\";i:76;s:18:\"code/style-rtl.css\";i:77;s:22:\"code/style-rtl.min.css\";i:78;s:14:\"code/style.css\";i:79;s:18:\"code/style.min.css\";i:80;s:18:\"code/theme-rtl.css\";i:81;s:22:\"code/theme-rtl.min.css\";i:82;s:14:\"code/theme.css\";i:83;s:18:\"code/theme.min.css\";i:84;s:22:\"columns/editor-rtl.css\";i:85;s:26:\"columns/editor-rtl.min.css\";i:86;s:18:\"columns/editor.css\";i:87;s:22:\"columns/editor.min.css\";i:88;s:21:\"columns/style-rtl.css\";i:89;s:25:\"columns/style-rtl.min.css\";i:90;s:17:\"columns/style.css\";i:91;s:21:\"columns/style.min.css\";i:92;s:33:\"comment-author-name/style-rtl.css\";i:93;s:37:\"comment-author-name/style-rtl.min.css\";i:94;s:29:\"comment-author-name/style.css\";i:95;s:33:\"comment-author-name/style.min.css\";i:96;s:29:\"comment-content/style-rtl.css\";i:97;s:33:\"comment-content/style-rtl.min.css\";i:98;s:25:\"comment-content/style.css\";i:99;s:29:\"comment-content/style.min.css\";i:100;s:26:\"comment-date/style-rtl.css\";i:101;s:30:\"comment-date/style-rtl.min.css\";i:102;s:22:\"comment-date/style.css\";i:103;s:26:\"comment-date/style.min.css\";i:104;s:31:\"comment-edit-link/style-rtl.css\";i:105;s:35:\"comment-edit-link/style-rtl.min.css\";i:106;s:27:\"comment-edit-link/style.css\";i:107;s:31:\"comment-edit-link/style.min.css\";i:108;s:32:\"comment-reply-link/style-rtl.css\";i:109;s:36:\"comment-reply-link/style-rtl.min.css\";i:110;s:28:\"comment-reply-link/style.css\";i:111;s:32:\"comment-reply-link/style.min.css\";i:112;s:30:\"comment-template/style-rtl.css\";i:113;s:34:\"comment-template/style-rtl.min.css\";i:114;s:26:\"comment-template/style.css\";i:115;s:30:\"comment-template/style.min.css\";i:116;s:42:\"comments-pagination-numbers/editor-rtl.css\";i:117;s:46:\"comments-pagination-numbers/editor-rtl.min.css\";i:118;s:38:\"comments-pagination-numbers/editor.css\";i:119;s:42:\"comments-pagination-numbers/editor.min.css\";i:120;s:34:\"comments-pagination/editor-rtl.css\";i:121;s:38:\"comments-pagination/editor-rtl.min.css\";i:122;s:30:\"comments-pagination/editor.css\";i:123;s:34:\"comments-pagination/editor.min.css\";i:124;s:33:\"comments-pagination/style-rtl.css\";i:125;s:37:\"comments-pagination/style-rtl.min.css\";i:126;s:29:\"comments-pagination/style.css\";i:127;s:33:\"comments-pagination/style.min.css\";i:128;s:29:\"comments-title/editor-rtl.css\";i:129;s:33:\"comments-title/editor-rtl.min.css\";i:130;s:25:\"comments-title/editor.css\";i:131;s:29:\"comments-title/editor.min.css\";i:132;s:23:\"comments/editor-rtl.css\";i:133;s:27:\"comments/editor-rtl.min.css\";i:134;s:19:\"comments/editor.css\";i:135;s:23:\"comments/editor.min.css\";i:136;s:22:\"comments/style-rtl.css\";i:137;s:26:\"comments/style-rtl.min.css\";i:138;s:18:\"comments/style.css\";i:139;s:22:\"comments/style.min.css\";i:140;s:20:\"cover/editor-rtl.css\";i:141;s:24:\"cover/editor-rtl.min.css\";i:142;s:16:\"cover/editor.css\";i:143;s:20:\"cover/editor.min.css\";i:144;s:19:\"cover/style-rtl.css\";i:145;s:23:\"cover/style-rtl.min.css\";i:146;s:15:\"cover/style.css\";i:147;s:19:\"cover/style.min.css\";i:148;s:22:\"details/editor-rtl.css\";i:149;s:26:\"details/editor-rtl.min.css\";i:150;s:18:\"details/editor.css\";i:151;s:22:\"details/editor.min.css\";i:152;s:21:\"details/style-rtl.css\";i:153;s:25:\"details/style-rtl.min.css\";i:154;s:17:\"details/style.css\";i:155;s:21:\"details/style.min.css\";i:156;s:20:\"embed/editor-rtl.css\";i:157;s:24:\"embed/editor-rtl.min.css\";i:158;s:16:\"embed/editor.css\";i:159;s:20:\"embed/editor.min.css\";i:160;s:19:\"embed/style-rtl.css\";i:161;s:23:\"embed/style-rtl.min.css\";i:162;s:15:\"embed/style.css\";i:163;s:19:\"embed/style.min.css\";i:164;s:19:\"embed/theme-rtl.css\";i:165;s:23:\"embed/theme-rtl.min.css\";i:166;s:15:\"embed/theme.css\";i:167;s:19:\"embed/theme.min.css\";i:168;s:19:\"file/editor-rtl.css\";i:169;s:23:\"file/editor-rtl.min.css\";i:170;s:15:\"file/editor.css\";i:171;s:19:\"file/editor.min.css\";i:172;s:18:\"file/style-rtl.css\";i:173;s:22:\"file/style-rtl.min.css\";i:174;s:14:\"file/style.css\";i:175;s:18:\"file/style.min.css\";i:176;s:23:\"footnotes/style-rtl.css\";i:177;s:27:\"footnotes/style-rtl.min.css\";i:178;s:19:\"footnotes/style.css\";i:179;s:23:\"footnotes/style.min.css\";i:180;s:23:\"freeform/editor-rtl.css\";i:181;s:27:\"freeform/editor-rtl.min.css\";i:182;s:19:\"freeform/editor.css\";i:183;s:23:\"freeform/editor.min.css\";i:184;s:22:\"gallery/editor-rtl.css\";i:185;s:26:\"gallery/editor-rtl.min.css\";i:186;s:18:\"gallery/editor.css\";i:187;s:22:\"gallery/editor.min.css\";i:188;s:21:\"gallery/style-rtl.css\";i:189;s:25:\"gallery/style-rtl.min.css\";i:190;s:17:\"gallery/style.css\";i:191;s:21:\"gallery/style.min.css\";i:192;s:21:\"gallery/theme-rtl.css\";i:193;s:25:\"gallery/theme-rtl.min.css\";i:194;s:17:\"gallery/theme.css\";i:195;s:21:\"gallery/theme.min.css\";i:196;s:20:\"group/editor-rtl.css\";i:197;s:24:\"group/editor-rtl.min.css\";i:198;s:16:\"group/editor.css\";i:199;s:20:\"group/editor.min.css\";i:200;s:19:\"group/style-rtl.css\";i:201;s:23:\"group/style-rtl.min.css\";i:202;s:15:\"group/style.css\";i:203;s:19:\"group/style.min.css\";i:204;s:19:\"group/theme-rtl.css\";i:205;s:23:\"group/theme-rtl.min.css\";i:206;s:15:\"group/theme.css\";i:207;s:19:\"group/theme.min.css\";i:208;s:21:\"heading/style-rtl.css\";i:209;s:25:\"heading/style-rtl.min.css\";i:210;s:17:\"heading/style.css\";i:211;s:21:\"heading/style.min.css\";i:212;s:19:\"html/editor-rtl.css\";i:213;s:23:\"html/editor-rtl.min.css\";i:214;s:15:\"html/editor.css\";i:215;s:19:\"html/editor.min.css\";i:216;s:19:\"icon/editor-rtl.css\";i:217;s:23:\"icon/editor-rtl.min.css\";i:218;s:15:\"icon/editor.css\";i:219;s:19:\"icon/editor.min.css\";i:220;s:18:\"icon/style-rtl.css\";i:221;s:22:\"icon/style-rtl.min.css\";i:222;s:14:\"icon/style.css\";i:223;s:18:\"icon/style.min.css\";i:224;s:20:\"image/editor-rtl.css\";i:225;s:24:\"image/editor-rtl.min.css\";i:226;s:16:\"image/editor.css\";i:227;s:20:\"image/editor.min.css\";i:228;s:19:\"image/style-rtl.css\";i:229;s:23:\"image/style-rtl.min.css\";i:230;s:15:\"image/style.css\";i:231;s:19:\"image/style.min.css\";i:232;s:19:\"image/theme-rtl.css\";i:233;s:23:\"image/theme-rtl.min.css\";i:234;s:15:\"image/theme.css\";i:235;s:19:\"image/theme.min.css\";i:236;s:29:\"latest-comments/style-rtl.css\";i:237;s:33:\"latest-comments/style-rtl.min.css\";i:238;s:25:\"latest-comments/style.css\";i:239;s:29:\"latest-comments/style.min.css\";i:240;s:27:\"latest-posts/editor-rtl.css\";i:241;s:31:\"latest-posts/editor-rtl.min.css\";i:242;s:23:\"latest-posts/editor.css\";i:243;s:27:\"latest-posts/editor.min.css\";i:244;s:26:\"latest-posts/style-rtl.css\";i:245;s:30:\"latest-posts/style-rtl.min.css\";i:246;s:22:\"latest-posts/style.css\";i:247;s:26:\"latest-posts/style.min.css\";i:248;s:18:\"list/style-rtl.css\";i:249;s:22:\"list/style-rtl.min.css\";i:250;s:14:\"list/style.css\";i:251;s:18:\"list/style.min.css\";i:252;s:22:\"loginout/style-rtl.css\";i:253;s:26:\"loginout/style-rtl.min.css\";i:254;s:18:\"loginout/style.css\";i:255;s:22:\"loginout/style.min.css\";i:256;s:19:\"math/editor-rtl.css\";i:257;s:23:\"math/editor-rtl.min.css\";i:258;s:15:\"math/editor.css\";i:259;s:19:\"math/editor.min.css\";i:260;s:18:\"math/style-rtl.css\";i:261;s:22:\"math/style-rtl.min.css\";i:262;s:14:\"math/style.css\";i:263;s:18:\"math/style.min.css\";i:264;s:25:\"media-text/editor-rtl.css\";i:265;s:29:\"media-text/editor-rtl.min.css\";i:266;s:21:\"media-text/editor.css\";i:267;s:25:\"media-text/editor.min.css\";i:268;s:24:\"media-text/style-rtl.css\";i:269;s:28:\"media-text/style-rtl.min.css\";i:270;s:20:\"media-text/style.css\";i:271;s:24:\"media-text/style.min.css\";i:272;s:19:\"more/editor-rtl.css\";i:273;s:23:\"more/editor-rtl.min.css\";i:274;s:15:\"more/editor.css\";i:275;s:19:\"more/editor.min.css\";i:276;s:30:\"navigation-link/editor-rtl.css\";i:277;s:34:\"navigation-link/editor-rtl.min.css\";i:278;s:26:\"navigation-link/editor.css\";i:279;s:30:\"navigation-link/editor.min.css\";i:280;s:29:\"navigation-link/style-rtl.css\";i:281;s:33:\"navigation-link/style-rtl.min.css\";i:282;s:25:\"navigation-link/style.css\";i:283;s:29:\"navigation-link/style.min.css\";i:284;s:38:\"navigation-overlay-close/style-rtl.css\";i:285;s:42:\"navigation-overlay-close/style-rtl.min.css\";i:286;s:34:\"navigation-overlay-close/style.css\";i:287;s:38:\"navigation-overlay-close/style.min.css\";i:288;s:33:\"navigation-submenu/editor-rtl.css\";i:289;s:37:\"navigation-submenu/editor-rtl.min.css\";i:290;s:29:\"navigation-submenu/editor.css\";i:291;s:33:\"navigation-submenu/editor.min.css\";i:292;s:25:\"navigation/editor-rtl.css\";i:293;s:29:\"navigation/editor-rtl.min.css\";i:294;s:21:\"navigation/editor.css\";i:295;s:25:\"navigation/editor.min.css\";i:296;s:24:\"navigation/style-rtl.css\";i:297;s:28:\"navigation/style-rtl.min.css\";i:298;s:20:\"navigation/style.css\";i:299;s:24:\"navigation/style.min.css\";i:300;s:23:\"nextpage/editor-rtl.css\";i:301;s:27:\"nextpage/editor-rtl.min.css\";i:302;s:19:\"nextpage/editor.css\";i:303;s:23:\"nextpage/editor.min.css\";i:304;s:24:\"page-list/editor-rtl.css\";i:305;s:28:\"page-list/editor-rtl.min.css\";i:306;s:20:\"page-list/editor.css\";i:307;s:24:\"page-list/editor.min.css\";i:308;s:23:\"page-list/style-rtl.css\";i:309;s:27:\"page-list/style-rtl.min.css\";i:310;s:19:\"page-list/style.css\";i:311;s:23:\"page-list/style.min.css\";i:312;s:24:\"paragraph/editor-rtl.css\";i:313;s:28:\"paragraph/editor-rtl.min.css\";i:314;s:20:\"paragraph/editor.css\";i:315;s:24:\"paragraph/editor.min.css\";i:316;s:23:\"paragraph/style-rtl.css\";i:317;s:27:\"paragraph/style-rtl.min.css\";i:318;s:19:\"paragraph/style.css\";i:319;s:23:\"paragraph/style.min.css\";i:320;s:28:\"playlist-track/style-rtl.css\";i:321;s:32:\"playlist-track/style-rtl.min.css\";i:322;s:24:\"playlist-track/style.css\";i:323;s:28:\"playlist-track/style.min.css\";i:324;s:23:\"playlist/editor-rtl.css\";i:325;s:27:\"playlist/editor-rtl.min.css\";i:326;s:19:\"playlist/editor.css\";i:327;s:23:\"playlist/editor.min.css\";i:328;s:22:\"playlist/style-rtl.css\";i:329;s:26:\"playlist/style-rtl.min.css\";i:330;s:18:\"playlist/style.css\";i:331;s:22:\"playlist/style.min.css\";i:332;s:35:\"post-author-biography/style-rtl.css\";i:333;s:39:\"post-author-biography/style-rtl.min.css\";i:334;s:31:\"post-author-biography/style.css\";i:335;s:35:\"post-author-biography/style.min.css\";i:336;s:30:\"post-author-name/style-rtl.css\";i:337;s:34:\"post-author-name/style-rtl.min.css\";i:338;s:26:\"post-author-name/style.css\";i:339;s:30:\"post-author-name/style.min.css\";i:340;s:26:\"post-author/editor-rtl.css\";i:341;s:30:\"post-author/editor-rtl.min.css\";i:342;s:22:\"post-author/editor.css\";i:343;s:26:\"post-author/editor.min.css\";i:344;s:25:\"post-author/style-rtl.css\";i:345;s:29:\"post-author/style-rtl.min.css\";i:346;s:21:\"post-author/style.css\";i:347;s:25:\"post-author/style.min.css\";i:348;s:33:\"post-comments-count/style-rtl.css\";i:349;s:37:\"post-comments-count/style-rtl.min.css\";i:350;s:29:\"post-comments-count/style.css\";i:351;s:33:\"post-comments-count/style.min.css\";i:352;s:33:\"post-comments-form/editor-rtl.css\";i:353;s:37:\"post-comments-form/editor-rtl.min.css\";i:354;s:29:\"post-comments-form/editor.css\";i:355;s:33:\"post-comments-form/editor.min.css\";i:356;s:32:\"post-comments-form/style-rtl.css\";i:357;s:36:\"post-comments-form/style-rtl.min.css\";i:358;s:28:\"post-comments-form/style.css\";i:359;s:32:\"post-comments-form/style.min.css\";i:360;s:32:\"post-comments-link/style-rtl.css\";i:361;s:36:\"post-comments-link/style-rtl.min.css\";i:362;s:28:\"post-comments-link/style.css\";i:363;s:32:\"post-comments-link/style.min.css\";i:364;s:26:\"post-content/style-rtl.css\";i:365;s:30:\"post-content/style-rtl.min.css\";i:366;s:22:\"post-content/style.css\";i:367;s:26:\"post-content/style.min.css\";i:368;s:23:\"post-date/style-rtl.css\";i:369;s:27:\"post-date/style-rtl.min.css\";i:370;s:19:\"post-date/style.css\";i:371;s:23:\"post-date/style.min.css\";i:372;s:27:\"post-excerpt/editor-rtl.css\";i:373;s:31:\"post-excerpt/editor-rtl.min.css\";i:374;s:23:\"post-excerpt/editor.css\";i:375;s:27:\"post-excerpt/editor.min.css\";i:376;s:26:\"post-excerpt/style-rtl.css\";i:377;s:30:\"post-excerpt/style-rtl.min.css\";i:378;s:22:\"post-excerpt/style.css\";i:379;s:26:\"post-excerpt/style.min.css\";i:380;s:34:\"post-featured-image/editor-rtl.css\";i:381;s:38:\"post-featured-image/editor-rtl.min.css\";i:382;s:30:\"post-featured-image/editor.css\";i:383;s:34:\"post-featured-image/editor.min.css\";i:384;s:33:\"post-featured-image/style-rtl.css\";i:385;s:37:\"post-featured-image/style-rtl.min.css\";i:386;s:29:\"post-featured-image/style.css\";i:387;s:33:\"post-featured-image/style.min.css\";i:388;s:34:\"post-navigation-link/style-rtl.css\";i:389;s:38:\"post-navigation-link/style-rtl.min.css\";i:390;s:30:\"post-navigation-link/style.css\";i:391;s:34:\"post-navigation-link/style.min.css\";i:392;s:27:\"post-template/style-rtl.css\";i:393;s:31:\"post-template/style-rtl.min.css\";i:394;s:23:\"post-template/style.css\";i:395;s:27:\"post-template/style.min.css\";i:396;s:24:\"post-terms/style-rtl.css\";i:397;s:28:\"post-terms/style-rtl.min.css\";i:398;s:20:\"post-terms/style.css\";i:399;s:24:\"post-terms/style.min.css\";i:400;s:31:\"post-time-to-read/style-rtl.css\";i:401;s:35:\"post-time-to-read/style-rtl.min.css\";i:402;s:27:\"post-time-to-read/style.css\";i:403;s:31:\"post-time-to-read/style.min.css\";i:404;s:24:\"post-title/style-rtl.css\";i:405;s:28:\"post-title/style-rtl.min.css\";i:406;s:20:\"post-title/style.css\";i:407;s:24:\"post-title/style.min.css\";i:408;s:26:\"preformatted/style-rtl.css\";i:409;s:30:\"preformatted/style-rtl.min.css\";i:410;s:22:\"preformatted/style.css\";i:411;s:26:\"preformatted/style.min.css\";i:412;s:24:\"pullquote/editor-rtl.css\";i:413;s:28:\"pullquote/editor-rtl.min.css\";i:414;s:20:\"pullquote/editor.css\";i:415;s:24:\"pullquote/editor.min.css\";i:416;s:23:\"pullquote/style-rtl.css\";i:417;s:27:\"pullquote/style-rtl.min.css\";i:418;s:19:\"pullquote/style.css\";i:419;s:23:\"pullquote/style.min.css\";i:420;s:23:\"pullquote/theme-rtl.css\";i:421;s:27:\"pullquote/theme-rtl.min.css\";i:422;s:19:\"pullquote/theme.css\";i:423;s:23:\"pullquote/theme.min.css\";i:424;s:39:\"query-pagination-numbers/editor-rtl.css\";i:425;s:43:\"query-pagination-numbers/editor-rtl.min.css\";i:426;s:35:\"query-pagination-numbers/editor.css\";i:427;s:39:\"query-pagination-numbers/editor.min.css\";i:428;s:31:\"query-pagination/editor-rtl.css\";i:429;s:35:\"query-pagination/editor-rtl.min.css\";i:430;s:27:\"query-pagination/editor.css\";i:431;s:31:\"query-pagination/editor.min.css\";i:432;s:30:\"query-pagination/style-rtl.css\";i:433;s:34:\"query-pagination/style-rtl.min.css\";i:434;s:26:\"query-pagination/style.css\";i:435;s:30:\"query-pagination/style.min.css\";i:436;s:25:\"query-title/style-rtl.css\";i:437;s:29:\"query-title/style-rtl.min.css\";i:438;s:21:\"query-title/style.css\";i:439;s:25:\"query-title/style.min.css\";i:440;s:25:\"query-total/style-rtl.css\";i:441;s:29:\"query-total/style-rtl.min.css\";i:442;s:21:\"query-total/style.css\";i:443;s:25:\"query-total/style.min.css\";i:444;s:20:\"query/editor-rtl.css\";i:445;s:24:\"query/editor-rtl.min.css\";i:446;s:16:\"query/editor.css\";i:447;s:20:\"query/editor.min.css\";i:448;s:19:\"quote/style-rtl.css\";i:449;s:23:\"quote/style-rtl.min.css\";i:450;s:15:\"quote/style.css\";i:451;s:19:\"quote/style.min.css\";i:452;s:19:\"quote/theme-rtl.css\";i:453;s:23:\"quote/theme-rtl.min.css\";i:454;s:15:\"quote/theme.css\";i:455;s:19:\"quote/theme.min.css\";i:456;s:23:\"read-more/style-rtl.css\";i:457;s:27:\"read-more/style-rtl.min.css\";i:458;s:19:\"read-more/style.css\";i:459;s:23:\"read-more/style.min.css\";i:460;s:18:\"rss/editor-rtl.css\";i:461;s:22:\"rss/editor-rtl.min.css\";i:462;s:14:\"rss/editor.css\";i:463;s:18:\"rss/editor.min.css\";i:464;s:17:\"rss/style-rtl.css\";i:465;s:21:\"rss/style-rtl.min.css\";i:466;s:13:\"rss/style.css\";i:467;s:17:\"rss/style.min.css\";i:468;s:21:\"search/editor-rtl.css\";i:469;s:25:\"search/editor-rtl.min.css\";i:470;s:17:\"search/editor.css\";i:471;s:21:\"search/editor.min.css\";i:472;s:20:\"search/style-rtl.css\";i:473;s:24:\"search/style-rtl.min.css\";i:474;s:16:\"search/style.css\";i:475;s:20:\"search/style.min.css\";i:476;s:20:\"search/theme-rtl.css\";i:477;s:24:\"search/theme-rtl.min.css\";i:478;s:16:\"search/theme.css\";i:479;s:20:\"search/theme.min.css\";i:480;s:24:\"separator/editor-rtl.css\";i:481;s:28:\"separator/editor-rtl.min.css\";i:482;s:20:\"separator/editor.css\";i:483;s:24:\"separator/editor.min.css\";i:484;s:23:\"separator/style-rtl.css\";i:485;s:27:\"separator/style-rtl.min.css\";i:486;s:19:\"separator/style.css\";i:487;s:23:\"separator/style.min.css\";i:488;s:23:\"separator/theme-rtl.css\";i:489;s:27:\"separator/theme-rtl.min.css\";i:490;s:19:\"separator/theme.css\";i:491;s:23:\"separator/theme.min.css\";i:492;s:24:\"shortcode/editor-rtl.css\";i:493;s:28:\"shortcode/editor-rtl.min.css\";i:494;s:20:\"shortcode/editor.css\";i:495;s:24:\"shortcode/editor.min.css\";i:496;s:24:\"site-logo/editor-rtl.css\";i:497;s:28:\"site-logo/editor-rtl.min.css\";i:498;s:20:\"site-logo/editor.css\";i:499;s:24:\"site-logo/editor.min.css\";i:500;s:23:\"site-logo/style-rtl.css\";i:501;s:27:\"site-logo/style-rtl.min.css\";i:502;s:19:\"site-logo/style.css\";i:503;s:23:\"site-logo/style.min.css\";i:504;s:27:\"site-tagline/editor-rtl.css\";i:505;s:31:\"site-tagline/editor-rtl.min.css\";i:506;s:23:\"site-tagline/editor.css\";i:507;s:27:\"site-tagline/editor.min.css\";i:508;s:26:\"site-tagline/style-rtl.css\";i:509;s:30:\"site-tagline/style-rtl.min.css\";i:510;s:22:\"site-tagline/style.css\";i:511;s:26:\"site-tagline/style.min.css\";i:512;s:25:\"site-title/editor-rtl.css\";i:513;s:29:\"site-title/editor-rtl.min.css\";i:514;s:21:\"site-title/editor.css\";i:515;s:25:\"site-title/editor.min.css\";i:516;s:24:\"site-title/style-rtl.css\";i:517;s:28:\"site-title/style-rtl.min.css\";i:518;s:20:\"site-title/style.css\";i:519;s:24:\"site-title/style.min.css\";i:520;s:26:\"social-link/editor-rtl.css\";i:521;s:30:\"social-link/editor-rtl.min.css\";i:522;s:22:\"social-link/editor.css\";i:523;s:26:\"social-link/editor.min.css\";i:524;s:27:\"social-links/editor-rtl.css\";i:525;s:31:\"social-links/editor-rtl.min.css\";i:526;s:23:\"social-links/editor.css\";i:527;s:27:\"social-links/editor.min.css\";i:528;s:26:\"social-links/style-rtl.css\";i:529;s:30:\"social-links/style-rtl.min.css\";i:530;s:22:\"social-links/style.css\";i:531;s:26:\"social-links/style.min.css\";i:532;s:21:\"spacer/editor-rtl.css\";i:533;s:25:\"spacer/editor-rtl.min.css\";i:534;s:17:\"spacer/editor.css\";i:535;s:21:\"spacer/editor.min.css\";i:536;s:20:\"spacer/style-rtl.css\";i:537;s:24:\"spacer/style-rtl.min.css\";i:538;s:16:\"spacer/style.css\";i:539;s:20:\"spacer/style.min.css\";i:540;s:23:\"tab-list/editor-rtl.css\";i:541;s:27:\"tab-list/editor-rtl.min.css\";i:542;s:19:\"tab-list/editor.css\";i:543;s:23:\"tab-list/editor.min.css\";i:544;s:22:\"tab-list/style-rtl.css\";i:545;s:26:\"tab-list/style-rtl.min.css\";i:546;s:18:\"tab-list/style.css\";i:547;s:22:\"tab-list/style.min.css\";i:548;s:23:\"tab-panel/style-rtl.css\";i:549;s:27:\"tab-panel/style-rtl.min.css\";i:550;s:19:\"tab-panel/style.css\";i:551;s:23:\"tab-panel/style.min.css\";i:552;s:20:\"table/editor-rtl.css\";i:553;s:24:\"table/editor-rtl.min.css\";i:554;s:16:\"table/editor.css\";i:555;s:20:\"table/editor.min.css\";i:556;s:19:\"table/style-rtl.css\";i:557;s:23:\"table/style-rtl.min.css\";i:558;s:15:\"table/style.css\";i:559;s:19:\"table/style.min.css\";i:560;s:19:\"table/theme-rtl.css\";i:561;s:23:\"table/theme-rtl.min.css\";i:562;s:15:\"table/theme.css\";i:563;s:19:\"table/theme.min.css\";i:564;s:18:\"tabs/style-rtl.css\";i:565;s:22:\"tabs/style-rtl.min.css\";i:566;s:14:\"tabs/style.css\";i:567;s:18:\"tabs/style.min.css\";i:568;s:23:\"tag-cloud/style-rtl.css\";i:569;s:27:\"tag-cloud/style-rtl.min.css\";i:570;s:19:\"tag-cloud/style.css\";i:571;s:23:\"tag-cloud/style.min.css\";i:572;s:28:\"template-part/editor-rtl.css\";i:573;s:32:\"template-part/editor-rtl.min.css\";i:574;s:24:\"template-part/editor.css\";i:575;s:28:\"template-part/editor.min.css\";i:576;s:27:\"template-part/theme-rtl.css\";i:577;s:31:\"template-part/theme-rtl.min.css\";i:578;s:23:\"template-part/theme.css\";i:579;s:27:\"template-part/theme.min.css\";i:580;s:24:\"term-count/style-rtl.css\";i:581;s:28:\"term-count/style-rtl.min.css\";i:582;s:20:\"term-count/style.css\";i:583;s:24:\"term-count/style.min.css\";i:584;s:30:\"term-description/style-rtl.css\";i:585;s:34:\"term-description/style-rtl.min.css\";i:586;s:26:\"term-description/style.css\";i:587;s:30:\"term-description/style.min.css\";i:588;s:23:\"term-name/style-rtl.css\";i:589;s:27:\"term-name/style-rtl.min.css\";i:590;s:19:\"term-name/style.css\";i:591;s:23:\"term-name/style.min.css\";i:592;s:28:\"term-template/editor-rtl.css\";i:593;s:32:\"term-template/editor-rtl.min.css\";i:594;s:24:\"term-template/editor.css\";i:595;s:28:\"term-template/editor.min.css\";i:596;s:27:\"term-template/style-rtl.css\";i:597;s:31:\"term-template/style-rtl.min.css\";i:598;s:23:\"term-template/style.css\";i:599;s:27:\"term-template/style.min.css\";i:600;s:27:\"text-columns/editor-rtl.css\";i:601;s:31:\"text-columns/editor-rtl.min.css\";i:602;s:23:\"text-columns/editor.css\";i:603;s:27:\"text-columns/editor.min.css\";i:604;s:26:\"text-columns/style-rtl.css\";i:605;s:30:\"text-columns/style-rtl.min.css\";i:606;s:22:\"text-columns/style.css\";i:607;s:26:\"text-columns/style.min.css\";i:608;s:19:\"verse/style-rtl.css\";i:609;s:23:\"verse/style-rtl.min.css\";i:610;s:15:\"verse/style.css\";i:611;s:19:\"verse/style.min.css\";i:612;s:20:\"video/editor-rtl.css\";i:613;s:24:\"video/editor-rtl.min.css\";i:614;s:16:\"video/editor.css\";i:615;s:20:\"video/editor.min.css\";i:616;s:19:\"video/style-rtl.css\";i:617;s:23:\"video/style-rtl.min.css\";i:618;s:15:\"video/style.css\";i:619;s:19:\"video/style.min.css\";i:620;s:19:\"video/theme-rtl.css\";i:621;s:23:\"video/theme-rtl.min.css\";i:622;s:15:\"video/theme.css\";i:623;s:19:\"video/theme.min.css\";}}','on'),
(1153,'_site_transient_timeout_wp_theme_files_patterns-b2b2ffe2811ad4465b63104e7afb9bf6','1796734459','off'),
(1154,'_site_transient_wp_theme_files_patterns-b2b2ffe2811ad4465b63104e7afb9bf6','a:2:{s:7:\"version\";s:5:\"1.0.0\";s:8:\"patterns\";a:2:{s:8:\"hero.php\";a:5:{s:5:\"title\";s:19:\"Bannière d\'accueil\";s:4:\"slug\";s:19:\"vilaine-cycles/hero\";s:11:\"description\";s:68:\"Slate banner with the main heading and a call to action to the shop.\";s:10:\"categories\";a:2:{i:0;s:14:\"vilaine-cycles\";i:1;s:6:\"banner\";}s:8:\"keywords\";a:3:{i:0;s:4:\"hero\";i:1;s:9:\"bannière\";i:2;s:7:\"accueil\";}}s:15:\"reassurance.php\";a:5:{s:5:\"title\";s:43:\"Réassurance (livraison, retours, paiement)\";s:4:\"slug\";s:26:\"vilaine-cycles/reassurance\";s:11:\"description\";s:85:\"Three customer promises: free delivery from 50 euros, 14-day returns, secure payment.\";s:10:\"categories\";a:1:{i:0;s:14:\"vilaine-cycles\";}s:8:\"keywords\";a:4:{i:0;s:12:\"réassurance\";i:1;s:9:\"livraison\";i:2;s:7:\"retours\";i:3;s:8:\"paiement\";}}}}','off'),
(1155,'_site_transient_timeout_wp_theme_files_patterns-b24c4b64a1fe6f9f73313f730ddfc1cf','1796734459','off'),
(1156,'_site_transient_wp_theme_files_patterns-b24c4b64a1fe6f9f73313f730ddfc1cf','a:2:{s:7:\"version\";s:3:\"1.5\";s:8:\"patterns\";a:98:{s:21:\"banner-about-book.php\";a:4:{s:5:\"title\";s:28:\"Banner with book description\";s:4:\"slug\";s:34:\"twentytwentyfive/banner-about-book\";s:11:\"description\";s:66:\"Banner with book description and accompanying image for promotion.\";s:10:\"categories\";a:1:{i:0;s:6:\"banner\";}}s:28:\"banner-cover-big-heading.php\";a:4:{s:5:\"title\";s:22:\"Cover with big heading\";s:4:\"slug\";s:41:\"twentytwentyfive/banner-cover-big-heading\";s:11:\"description\";s:82:\"A full-width cover section with a large background image and an oversized heading.\";s:10:\"categories\";a:3:{i:0;s:6:\"banner\";i:1;s:5:\"about\";i:2;s:8:\"featured\";}}s:22:\"banner-intro-image.php\";a:4:{s:5:\"title\";s:49:\"Short heading and paragraph and image on the left\";s:4:\"slug\";s:35:\"twentytwentyfive/banner-intro-image\";s:11:\"description\";s:68:\"A Intro pattern with Short heading, paragraph and image on the left.\";s:10:\"categories\";a:2:{i:0;s:6:\"banner\";i:1;s:8:\"featured\";}}s:16:\"banner-intro.php\";a:4:{s:5:\"title\";s:35:\"Intro with left-aligned description\";s:4:\"slug\";s:29:\"twentytwentyfive/banner-intro\";s:11:\"description\";s:66:\"A large left-aligned heading with a brand name emphasized in bold.\";s:10:\"categories\";a:1:{i:0;s:6:\"banner\";}}s:17:\"banner-poster.php\";a:4:{s:5:\"title\";s:19:\"Poster-like section\";s:4:\"slug\";s:30:\"twentytwentyfive/banner-poster\";s:11:\"description\";s:78:\"A section that can be used as a banner or a landing page to announce an event.\";s:10:\"categories\";a:2:{i:0;s:6:\"banner\";i:1;s:5:\"media\";}}s:43:\"banner-with-description-and-images-grid.php\";a:4:{s:5:\"title\";s:39:\"Banner with description and images grid\";s:4:\"slug\";s:47:\"twentytwentyfive/banner-description-images-grid\";s:11:\"description\";s:75:\"A banner with a short paragraph, and two images displayed in a grid layout.\";s:10:\"categories\";a:2:{i:0;s:6:\"banner\";i:1;s:8:\"featured\";}}s:18:\"binding-format.php\";a:4:{s:5:\"title\";s:16:\"Post format name\";s:4:\"slug\";s:31:\"twentytwentyfive/binding-format\";s:11:\"description\";s:75:\"Prints the name of the post format with the help of the Block Bindings API.\";s:10:\"categories\";a:1:{i:0;s:28:\"twentytwentyfive_post-format\";}}s:12:\"comments.php\";a:5:{s:5:\"title\";s:8:\"Comments\";s:4:\"slug\";s:25:\"twentytwentyfive/comments\";s:11:\"description\";s:63:\"Comments area with comments list, pagination, and comment form.\";s:10:\"categories\";a:1:{i:0;s:4:\"text\";}s:10:\"blockTypes\";a:1:{i:0;s:13:\"core/comments\";}}s:32:\"contact-centered-social-link.php\";a:5:{s:5:\"title\";s:30:\"Centered link and social links\";s:4:\"slug\";s:45:\"twentytwentyfive/contact-centered-social-link\";s:11:\"description\";s:73:\"Centered contact section with a prominent message and social media links.\";s:10:\"categories\";a:1:{i:0;s:7:\"contact\";}s:8:\"keywords\";a:3:{i:0;s:7:\"contact\";i:1;s:3:\"faq\";i:2;s:9:\"questions\";}}s:26:\"contact-info-locations.php\";a:6:{s:5:\"title\";s:27:\"Contact, info and locations\";s:4:\"slug\";s:39:\"twentytwentyfive/contact-info-locations\";s:11:\"description\";s:78:\"Contact section with social media links, email, and multiple location details.\";s:13:\"viewportWidth\";i:1400;s:10:\"categories\";a:1:{i:0;s:7:\"contact\";}s:8:\"keywords\";a:2:{i:0;s:7:\"contact\";i:1;s:8:\"location\";}}s:29:\"contact-location-and-link.php\";a:4:{s:5:\"title\";s:25:\"Contact location and link\";s:4:\"slug\";s:42:\"twentytwentyfive/contact-location-and-link\";s:11:\"description\";s:89:\"Contact section with a location address, a directions link, and an image of the location.\";s:10:\"categories\";a:2:{i:0;s:7:\"contact\";i:1;s:8:\"featured\";}}s:18:\"cta-book-links.php\";a:4:{s:5:\"title\";s:30:\"Call to action with book links\";s:4:\"slug\";s:31:\"twentytwentyfive/cta-book-links\";s:11:\"description\";s:74:\"A call to action section with links to get the book in different websites.\";s:10:\"categories\";a:1:{i:0;s:14:\"call-to-action\";}}s:22:\"cta-book-locations.php\";a:4:{s:5:\"title\";s:29:\"Call to action with locations\";s:4:\"slug\";s:35:\"twentytwentyfive/cta-book-locations\";s:11:\"description\";s:82:\"A call to action section with links to get the book in the most popular locations.\";s:10:\"categories\";a:1:{i:0;s:14:\"call-to-action\";}}s:24:\"cta-centered-heading.php\";a:4:{s:5:\"title\";s:16:\"Centered heading\";s:4:\"slug\";s:37:\"twentytwentyfive/cta-centered-heading\";s:11:\"description\";s:53:\"A hero with a centered heading, paragraph and button.\";s:10:\"categories\";a:1:{i:0;s:14:\"call-to-action\";}}s:19:\"cta-events-list.php\";a:4:{s:5:\"title\";s:11:\"Events list\";s:4:\"slug\";s:32:\"twentytwentyfive/cta-events-list\";s:11:\"description\";s:37:\"A list of events with call to action.\";s:10:\"categories\";a:1:{i:0;s:14:\"call-to-action\";}}s:26:\"cta-grid-products-link.php\";a:5:{s:5:\"title\";s:54:\"Call to action with grid layout with products and link\";s:4:\"slug\";s:39:\"twentytwentyfive/cta-grid-products-link\";s:11:\"description\";s:42:\"A call to action featuring product images.\";s:13:\"viewportWidth\";i:1400;s:10:\"categories\";a:2:{i:0;s:14:\"call-to-action\";i:1;s:8:\"featured\";}}s:22:\"cta-heading-search.php\";a:4:{s:5:\"title\";s:23:\"Heading and search form\";s:4:\"slug\";s:35:\"twentytwentyfive/cta-heading-search\";s:11:\"description\";s:54:\"Large heading with a search form for quick navigation.\";s:10:\"categories\";a:1:{i:0;s:14:\"call-to-action\";}}s:18:\"cta-newsletter.php\";a:5:{s:5:\"title\";s:18:\"Newsletter sign-up\";s:4:\"slug\";s:31:\"twentytwentyfive/cta-newsletter\";s:11:\"description\";s:0:\"\";s:10:\"categories\";a:1:{i:0;s:14:\"call-to-action\";}s:8:\"keywords\";a:2:{i:0;s:14:\"call-to-action\";i:1;s:10:\"newsletter\";}}s:15:\"event-3-col.php\";a:5:{s:5:\"title\";s:46:\"Events, 3 columns with event images and titles\";s:4:\"slug\";s:28:\"twentytwentyfive/event-3-col\";s:11:\"description\";s:95:\"A header with title and text and three columns that show 3 events with their images and titles.\";s:10:\"categories\";a:1:{i:0;s:6:\"banner\";}s:8:\"keywords\";a:3:{i:0;s:6:\"events\";i:1;s:7:\"columns\";i:2;s:6:\"images\";}}s:14:\"event-rsvp.php\";a:7:{s:5:\"title\";s:10:\"Event RSVP\";s:4:\"slug\";s:27:\"twentytwentyfive/event-rsvp\";s:11:\"description\";s:64:\"RSVP for an upcoming event with a cover image and event details.\";s:13:\"viewportWidth\";i:1400;s:10:\"categories\";a:1:{i:0;s:14:\"call-to-action\";}s:8:\"keywords\";a:3:{i:0;s:14:\"call-to-action\";i:1;s:4:\"rsvp\";i:2;s:5:\"event\";}s:10:\"blockTypes\";a:1:{i:0;s:17:\"core/post-content\";}}s:18:\"event-schedule.php\";a:5:{s:5:\"title\";s:14:\"Event schedule\";s:4:\"slug\";s:31:\"twentytwentyfive/event-schedule\";s:11:\"description\";s:54:\"A section with specified dates and times for an event.\";s:10:\"categories\";a:1:{i:0;s:5:\"about\";}s:8:\"keywords\";a:4:{i:0;s:6:\"events\";i:1;s:6:\"agenda\";i:2;s:8:\"schedule\";i:3;s:8:\"lectures\";}}s:19:\"footer-centered.php\";a:5:{s:5:\"title\";s:15:\"Centered footer\";s:4:\"slug\";s:32:\"twentytwentyfive/footer-centered\";s:11:\"description\";s:44:\"Footer with centered site title and tagline.\";s:10:\"categories\";a:1:{i:0;s:6:\"footer\";}s:10:\"blockTypes\";a:1:{i:0;s:25:\"core/template-part/footer\";}}s:18:\"footer-columns.php\";a:5:{s:5:\"title\";s:19:\"Footer with columns\";s:4:\"slug\";s:31:\"twentytwentyfive/footer-columns\";s:11:\"description\";s:45:\"Footer columns with title, tagline and links.\";s:10:\"categories\";a:1:{i:0;s:6:\"footer\";}s:10:\"blockTypes\";a:1:{i:0;s:25:\"core/template-part/footer\";}}s:21:\"footer-newsletter.php\";a:5:{s:5:\"title\";s:29:\"Footer with newsletter signup\";s:4:\"slug\";s:34:\"twentytwentyfive/footer-newsletter\";s:11:\"description\";s:51:\"Footer with large site title and newsletter signup.\";s:10:\"categories\";a:1:{i:0;s:6:\"footer\";}s:10:\"blockTypes\";a:1:{i:0;s:25:\"core/template-part/footer\";}}s:17:\"footer-social.php\";a:5:{s:5:\"title\";s:33:\"Centered footer with social links\";s:4:\"slug\";s:30:\"twentytwentyfive/footer-social\";s:11:\"description\";s:49:\"Footer with centered site title and social links.\";s:10:\"categories\";a:1:{i:0;s:6:\"footer\";}s:10:\"blockTypes\";a:1:{i:0;s:25:\"core/template-part/footer\";}}s:10:\"footer.php\";a:5:{s:5:\"title\";s:6:\"Footer\";s:4:\"slug\";s:23:\"twentytwentyfive/footer\";s:11:\"description\";s:51:\"Footer columns with logo, title, tagline and links.\";s:10:\"categories\";a:1:{i:0;s:6:\"footer\";}s:10:\"blockTypes\";a:1:{i:0;s:25:\"core/template-part/footer\";}}s:16:\"format-audio.php\";a:4:{s:5:\"title\";s:12:\"Audio format\";s:4:\"slug\";s:29:\"twentytwentyfive/format-audio\";s:11:\"description\";s:73:\"An audio post format with an image, title, audio player, and description.\";s:10:\"categories\";a:1:{i:0;s:28:\"twentytwentyfive_post-format\";}}s:15:\"format-link.php\";a:4:{s:5:\"title\";s:11:\"Link format\";s:4:\"slug\";s:28:\"twentytwentyfive/format-link\";s:11:\"description\";s:77:\"A link post format with a description and an emphasized link for key content.\";s:10:\"categories\";a:1:{i:0;s:28:\"twentytwentyfive_post-format\";}}s:15:\"grid-videos.php\";a:4:{s:5:\"title\";s:16:\"Grid with videos\";s:4:\"slug\";s:28:\"twentytwentyfive/grid-videos\";s:11:\"description\";s:19:\"A grid with videos.\";s:10:\"categories\";a:1:{i:0;s:5:\"about\";}}s:24:\"grid-with-categories.php\";a:5:{s:5:\"title\";s:20:\"Grid with categories\";s:4:\"slug\";s:37:\"twentytwentyfive/grid-with-categories\";s:11:\"description\";s:41:\"A grid section with different categories.\";s:13:\"viewportWidth\";i:1400;s:10:\"categories\";a:1:{i:0;s:6:\"banner\";}}s:19:\"header-centered.php\";a:5:{s:5:\"title\";s:20:\"Centered site header\";s:4:\"slug\";s:32:\"twentytwentyfive/header-centered\";s:11:\"description\";s:52:\"Site header with centered site title and navigation.\";s:10:\"categories\";a:1:{i:0;s:6:\"header\";}s:10:\"blockTypes\";a:1:{i:0;s:25:\"core/template-part/header\";}}s:18:\"header-columns.php\";a:5:{s:5:\"title\";s:19:\"Header with columns\";s:4:\"slug\";s:31:\"twentytwentyfive/header-columns\";s:11:\"description\";s:54:\"Site header with site title and navigation in columns.\";s:10:\"categories\";a:1:{i:0;s:6:\"header\";}s:10:\"blockTypes\";a:1:{i:0;s:25:\"core/template-part/header\";}}s:22:\"header-large-title.php\";a:5:{s:5:\"title\";s:23:\"Header with large title\";s:4:\"slug\";s:35:\"twentytwentyfive/header-large-title\";s:11:\"description\";s:63:\"Site header with large site title and right-aligned navigation.\";s:10:\"categories\";a:1:{i:0;s:6:\"header\";}s:10:\"blockTypes\";a:1:{i:0;s:25:\"core/template-part/header\";}}s:10:\"header.php\";a:5:{s:5:\"title\";s:6:\"Header\";s:4:\"slug\";s:23:\"twentytwentyfive/header\";s:11:\"description\";s:43:\"Site header with site title and navigation.\";s:10:\"categories\";a:1:{i:0;s:6:\"header\";}s:10:\"blockTypes\";a:1:{i:0;s:25:\"core/template-part/header\";}}s:36:\"heading-and-paragraph-with-image.php\";a:4:{s:5:\"title\";s:45:\"Heading and paragraph with image on the right\";s:4:\"slug\";s:49:\"twentytwentyfive/heading-and-paragraph-with-image\";s:11:\"description\";s:89:\"A two-column section with a heading and paragraph on the left, and an image on the right.\";s:10:\"categories\";a:1:{i:0;s:5:\"about\";}}s:13:\"hero-book.php\";a:5:{s:5:\"title\";s:9:\"Hero book\";s:4:\"slug\";s:26:\"twentytwentyfive/hero-book\";s:11:\"description\";s:66:\"A hero section for the book with a description and pre-order link.\";s:10:\"categories\";a:1:{i:0;s:6:\"banner\";}s:8:\"keywords\";a:3:{i:0;s:7:\"podcast\";i:1;s:4:\"hero\";i:2;s:7:\"stories\";}}s:25:\"hero-full-width-image.php\";a:4:{s:5:\"title\";s:22:\"Hero, full width image\";s:4:\"slug\";s:38:\"twentytwentyfive/hero-full-width-image\";s:11:\"description\";s:68:\"A hero with a full width image, heading, short paragraph and button.\";s:10:\"categories\";a:1:{i:0;s:6:\"banner\";}}s:41:\"hero-overlapped-book-cover-with-links.php\";a:4:{s:5:\"title\";s:38:\"Hero, overlapped book cover with links\";s:4:\"slug\";s:54:\"twentytwentyfive/hero-overlapped-book-cover-with-links\";s:11:\"description\";s:47:\"A hero with an overlapped book cover and links.\";s:10:\"categories\";a:1:{i:0;s:6:\"banner\";}}s:16:\"hero-podcast.php\";a:5:{s:5:\"title\";s:12:\"Hero podcast\";s:4:\"slug\";s:29:\"twentytwentyfive/hero-podcast\";s:11:\"description\";s:0:\"\";s:10:\"categories\";a:1:{i:0;s:6:\"banner\";}s:8:\"keywords\";a:3:{i:0;s:7:\"podcast\";i:1;s:4:\"hero\";i:2;s:7:\"stories\";}}s:14:\"hidden-404.php\";a:4:{s:5:\"title\";s:3:\"404\";s:4:\"slug\";s:27:\"twentytwentyfive/hidden-404\";s:11:\"description\";s:0:\"\";s:8:\"inserter\";b:0;}s:23:\"hidden-blog-heading.php\";a:4:{s:5:\"title\";s:19:\"Hidden blog heading\";s:4:\"slug\";s:36:\"twentytwentyfive/hidden-blog-heading\";s:11:\"description\";s:52:\"Hidden heading for the home page and index template.\";s:8:\"inserter\";b:0;}s:17:\"hidden-search.php\";a:4:{s:5:\"title\";s:6:\"Search\";s:4:\"slug\";s:30:\"twentytwentyfive/hidden-search\";s:11:\"description\";s:0:\"\";s:8:\"inserter\";b:0;}s:18:\"hidden-sidebar.php\";a:4:{s:5:\"title\";s:7:\"Sidebar\";s:4:\"slug\";s:31:\"twentytwentyfive/hidden-sidebar\";s:11:\"description\";s:0:\"\";s:8:\"inserter\";b:0;}s:21:\"hidden-written-by.php\";a:4:{s:5:\"title\";s:10:\"Written by\";s:4:\"slug\";s:34:\"twentytwentyfive/hidden-written-by\";s:11:\"description\";s:0:\"\";s:8:\"inserter\";b:0;}s:9:\"logos.php\";a:4:{s:5:\"title\";s:5:\"Logos\";s:4:\"slug\";s:22:\"twentytwentyfive/logos\";s:11:\"description\";s:77:\"Showcasing the podcast\'s clients with a heading and a series of client logos.\";s:10:\"categories\";a:1:{i:0;s:6:\"banner\";}}s:24:\"media-instagram-grid.php\";a:5:{s:5:\"title\";s:14:\"Instagram grid\";s:4:\"slug\";s:37:\"twentytwentyfive/media-instagram-grid\";s:11:\"description\";s:62:\"A grid section with photos and a link to an Instagram profile.\";s:13:\"viewportWidth\";i:1440;s:10:\"categories\";a:3:{i:0;s:5:\"media\";i:1;s:7:\"gallery\";i:2;s:8:\"featured\";}}s:14:\"more-posts.php\";a:5:{s:5:\"title\";s:10:\"More posts\";s:4:\"slug\";s:27:\"twentytwentyfive/more-posts\";s:11:\"description\";s:45:\"Displays a list of posts with title and date.\";s:10:\"categories\";a:1:{i:0;s:5:\"query\";}s:10:\"blockTypes\";a:1:{i:0;s:10:\"core/query\";}}s:21:\"overlapped-images.php\";a:4:{s:5:\"title\";s:41:\"Overlapping images and paragraph on right\";s:4:\"slug\";s:34:\"twentytwentyfive/overlapped-images\";s:11:\"description\";s:53:\"A section with overlapping images, and a description.\";s:10:\"categories\";a:2:{i:0;s:5:\"about\";i:1;s:8:\"featured\";}}s:22:\"page-business-home.php\";a:8:{s:5:\"title\";s:17:\"Business homepage\";s:4:\"slug\";s:35:\"twentytwentyfive/page-business-home\";s:11:\"description\";s:28:\"A business homepage pattern.\";s:13:\"viewportWidth\";i:1400;s:10:\"categories\";a:2:{i:0;s:21:\"twentytwentyfive_page\";i:1;s:8:\"featured\";}s:8:\"keywords\";a:1:{i:0;s:7:\"starter\";}s:10:\"blockTypes\";a:1:{i:0;s:17:\"core/post-content\";}s:9:\"postTypes\";a:2:{i:0;s:4:\"page\";i:1;s:11:\"wp_template\";}}s:20:\"page-coming-soon.php\";a:8:{s:5:\"title\";s:11:\"Coming soon\";s:4:\"slug\";s:33:\"twentytwentyfive/page-coming-soon\";s:11:\"description\";s:96:\"A full-width cover banner that can be applied to a page or it can work as a single landing page.\";s:13:\"viewportWidth\";i:1400;s:10:\"categories\";a:2:{i:0;s:21:\"twentytwentyfive_page\";i:1;s:8:\"featured\";}s:8:\"keywords\";a:1:{i:0;s:7:\"starter\";}s:10:\"blockTypes\";a:1:{i:0;s:17:\"core/post-content\";}s:9:\"postTypes\";a:2:{i:0;s:4:\"page\";i:1;s:11:\"wp_template\";}}s:15:\"page-cv-bio.php\";a:7:{s:5:\"title\";s:6:\"CV/bio\";s:4:\"slug\";s:28:\"twentytwentyfive/page-cv-bio\";s:11:\"description\";s:36:\"A pattern for a CV/Bio landing page.\";s:13:\"viewportWidth\";i:1400;s:10:\"categories\";a:3:{i:0;s:21:\"twentytwentyfive_page\";i:1;s:5:\"about\";i:2;s:8:\"featured\";}s:8:\"keywords\";a:1:{i:0;s:7:\"starter\";}s:10:\"blockTypes\";a:1:{i:0;s:17:\"core/post-content\";}}s:21:\"page-landing-book.php\";a:8:{s:5:\"title\";s:21:\"Landing page for book\";s:4:\"slug\";s:34:\"twentytwentyfive/page-landing-book\";s:11:\"description\";s:104:\"A landing page for the book with a hero section, pre-order links, locations, FAQs and newsletter signup.\";s:13:\"viewportWidth\";i:1400;s:10:\"categories\";a:2:{i:0;s:21:\"twentytwentyfive_page\";i:1;s:8:\"featured\";}s:8:\"keywords\";a:1:{i:0;s:7:\"starter\";}s:10:\"blockTypes\";a:1:{i:0;s:17:\"core/post-content\";}s:9:\"postTypes\";a:2:{i:0;s:4:\"page\";i:1;s:11:\"wp_template\";}}s:22:\"page-landing-event.php\";a:8:{s:5:\"title\";s:22:\"Landing page for event\";s:4:\"slug\";s:35:\"twentytwentyfive/page-landing-event\";s:11:\"description\";s:87:\"A landing page for the event with a hero section, description, FAQs and call to action.\";s:13:\"viewportWidth\";i:1400;s:10:\"categories\";a:2:{i:0;s:21:\"twentytwentyfive_page\";i:1;s:8:\"featured\";}s:8:\"keywords\";a:1:{i:0;s:7:\"starter\";}s:10:\"blockTypes\";a:1:{i:0;s:17:\"core/post-content\";}s:9:\"postTypes\";a:2:{i:0;s:4:\"page\";i:1;s:11:\"wp_template\";}}s:24:\"page-landing-podcast.php\";a:8:{s:5:\"title\";s:24:\"Landing page for podcast\";s:4:\"slug\";s:37:\"twentytwentyfive/page-landing-podcast\";s:11:\"description\";s:111:\"A landing page for the podcast with a hero section, description, logos, grid with videos and newsletter signup.\";s:13:\"viewportWidth\";i:1400;s:10:\"categories\";a:2:{i:0;s:21:\"twentytwentyfive_page\";i:1;s:8:\"featured\";}s:8:\"keywords\";a:1:{i:0;s:7:\"starter\";}s:10:\"blockTypes\";a:1:{i:0;s:17:\"core/post-content\";}s:9:\"postTypes\";a:2:{i:0;s:4:\"page\";i:1;s:11:\"wp_template\";}}s:50:\"page-link-in-bio-heading-paragraph-links-image.php\";a:7:{s:5:\"title\";s:59:\"Link in bio heading, paragraph, links and full-height image\";s:4:\"slug\";s:63:\"twentytwentyfive/page-link-in-bio-heading-paragraph-links-image\";s:11:\"description\";s:84:\"A link in bio landing page with a heading, paragraph, links and a full height image.\";s:13:\"viewportWidth\";i:1400;s:10:\"categories\";a:3:{i:0;s:21:\"twentytwentyfive_page\";i:1;s:6:\"banner\";i:2;s:8:\"featured\";}s:8:\"keywords\";a:1:{i:0;s:7:\"starter\";}s:10:\"blockTypes\";a:1:{i:0;s:17:\"core/post-content\";}}s:33:\"page-link-in-bio-wide-margins.php\";a:7:{s:5:\"title\";s:48:\"Link in bio with profile, links and wide margins\";s:4:\"slug\";s:46:\"twentytwentyfive/page-link-in-bio-wide-margins\";s:11:\"description\";s:86:\"A link in bio landing page with social links, a profile photo and a brief description.\";s:13:\"viewportWidth\";i:1400;s:10:\"categories\";a:3:{i:0;s:21:\"twentytwentyfive_page\";i:1;s:6:\"banner\";i:2;s:8:\"featured\";}s:8:\"keywords\";a:1:{i:0;s:7:\"starter\";}s:10:\"blockTypes\";a:1:{i:0;s:17:\"core/post-content\";}}s:39:\"page-link-in-bio-with-tight-margins.php\";a:8:{s:5:\"title\";s:30:\"Link in bio with tight margins\";s:4:\"slug\";s:52:\"twentytwentyfive/page-link-in-bio-with-tight-margins\";s:11:\"description\";s:90:\"A full-width, full-height link in bio section with an image, a paragraph and social links.\";s:13:\"viewportWidth\";i:1400;s:10:\"categories\";a:2:{i:0;s:21:\"twentytwentyfive_page\";i:1;s:6:\"banner\";}s:8:\"keywords\";a:1:{i:0;s:7:\"starter\";}s:10:\"blockTypes\";a:1:{i:0;s:17:\"core/post-content\";}s:9:\"postTypes\";a:2:{i:0;s:4:\"page\";i:1;s:11:\"wp_template\";}}s:23:\"page-portfolio-home.php\";a:8:{s:5:\"title\";s:18:\"Portfolio homepage\";s:4:\"slug\";s:36:\"twentytwentyfive/page-portfolio-home\";s:11:\"description\";s:29:\"A portfolio homepage pattern.\";s:13:\"viewportWidth\";i:1400;s:10:\"categories\";a:2:{i:0;s:21:\"twentytwentyfive_page\";i:1;s:5:\"posts\";}s:8:\"keywords\";a:1:{i:0;s:7:\"starter\";}s:10:\"blockTypes\";a:1:{i:0;s:17:\"core/post-content\";}s:9:\"postTypes\";a:2:{i:0;s:4:\"page\";i:1;s:11:\"wp_template\";}}s:18:\"page-shop-home.php\";a:8:{s:5:\"title\";s:13:\"Shop homepage\";s:4:\"slug\";s:31:\"twentytwentyfive/page-shop-home\";s:11:\"description\";s:24:\"A shop homepage pattern.\";s:13:\"viewportWidth\";i:1400;s:10:\"categories\";a:1:{i:0;s:21:\"twentytwentyfive_page\";}s:8:\"keywords\";a:1:{i:0;s:7:\"starter\";}s:10:\"blockTypes\";a:1:{i:0;s:17:\"core/post-content\";}s:9:\"postTypes\";a:2:{i:0;s:4:\"page\";i:1;s:11:\"wp_template\";}}s:19:\"post-navigation.php\";a:5:{s:5:\"title\";s:15:\"Post navigation\";s:4:\"slug\";s:32:\"twentytwentyfive/post-navigation\";s:11:\"description\";s:29:\"Next and previous post links.\";s:10:\"categories\";a:1:{i:0;s:4:\"text\";}s:10:\"blockTypes\";a:1:{i:0;s:25:\"core/post-navigation-link\";}}s:17:\"pricing-2-col.php\";a:5:{s:5:\"title\";s:18:\"Pricing, 2 columns\";s:4:\"slug\";s:30:\"twentytwentyfive/pricing-2-col\";s:11:\"description\";s:88:\"Pricing section with two columns, pricing plan, description, and call-to-action buttons.\";s:13:\"viewportWidth\";i:1400;s:10:\"categories\";a:1:{i:0;s:14:\"call-to-action\";}}s:17:\"pricing-3-col.php\";a:4:{s:5:\"title\";s:18:\"Pricing, 3 columns\";s:4:\"slug\";s:30:\"twentytwentyfive/pricing-3-col\";s:11:\"description\";s:100:\"A three-column boxed pricing table designed to showcase services, descriptions, and pricing options.\";s:10:\"categories\";a:3:{i:0;s:14:\"call-to-action\";i:1;s:6:\"banner\";i:2;s:8:\"services\";}}s:18:\"services-3-col.php\";a:4:{s:5:\"title\";s:19:\"Services, 3 columns\";s:4:\"slug\";s:31:\"twentytwentyfive/services-3-col\";s:11:\"description\";s:56:\"Three columns with images and text to showcase services.\";s:10:\"categories\";a:3:{i:0;s:14:\"call-to-action\";i:1;s:6:\"banner\";i:2;s:8:\"services\";}}s:36:\"services-subscriber-only-section.php\";a:4:{s:5:\"title\";s:33:\"Services, subscriber only section\";s:4:\"slug\";s:49:\"twentytwentyfive/services-subscriber-only-section\";s:11:\"description\";s:72:\"A subscriber-only section highlighting exclusive services and offerings.\";s:10:\"categories\";a:2:{i:0;s:14:\"call-to-action\";i:1;s:8:\"services\";}}s:24:\"services-team-photos.php\";a:4:{s:5:\"title\";s:21:\"Services, team photos\";s:4:\"slug\";s:37:\"twentytwentyfive/services-team-photos\";s:11:\"description\";s:59:\"Display team photos in a services section with grid layout.\";s:10:\"categories\";a:3:{i:0;s:6:\"banner\";i:1;s:14:\"call-to-action\";i:2;s:8:\"featured\";}}s:37:\"template-404-vertical-header-blog.php\";a:5:{s:5:\"title\";s:17:\"Right-aligned 404\";s:4:\"slug\";s:50:\"twentytwentyfive/template-404-vertical-header-blog\";s:11:\"description\";s:0:\"\";s:13:\"viewportWidth\";i:1400;s:13:\"templateTypes\";a:1:{i:0;s:3:\"404\";}}s:30:\"template-archive-news-blog.php\";a:6:{s:5:\"title\";s:17:\"News blog archive\";s:4:\"slug\";s:43:\"twentytwentyfive/template-archive-news-blog\";s:11:\"description\";s:0:\"\";s:13:\"viewportWidth\";i:1400;s:8:\"inserter\";b:0;s:13:\"templateTypes\";a:1:{i:0;s:7:\"archive\";}}s:31:\"template-archive-photo-blog.php\";a:6:{s:5:\"title\";s:18:\"Photo blog archive\";s:4:\"slug\";s:44:\"twentytwentyfive/template-archive-photo-blog\";s:11:\"description\";s:0:\"\";s:13:\"viewportWidth\";i:1400;s:8:\"inserter\";b:0;s:13:\"templateTypes\";a:1:{i:0;s:7:\"archive\";}}s:30:\"template-archive-text-blog.php\";a:6:{s:5:\"title\";s:17:\"Text blog archive\";s:4:\"slug\";s:43:\"twentytwentyfive/template-archive-text-blog\";s:11:\"description\";s:0:\"\";s:13:\"viewportWidth\";i:1400;s:8:\"inserter\";b:0;s:13:\"templateTypes\";a:1:{i:0;s:7:\"archive\";}}s:41:\"template-archive-vertical-header-blog.php\";a:6:{s:5:\"title\";s:21:\"Right-aligned archive\";s:4:\"slug\";s:54:\"twentytwentyfive/template-archive-vertical-header-blog\";s:11:\"description\";s:0:\"\";s:13:\"viewportWidth\";i:1400;s:8:\"inserter\";b:0;s:13:\"templateTypes\";a:1:{i:0;s:7:\"archive\";}}s:27:\"template-home-news-blog.php\";a:6:{s:5:\"title\";s:14:\"News blog home\";s:4:\"slug\";s:40:\"twentytwentyfive/template-home-news-blog\";s:11:\"description\";s:0:\"\";s:13:\"viewportWidth\";i:1400;s:8:\"inserter\";b:0;s:13:\"templateTypes\";a:3:{i:0;s:10:\"front-page\";i:1;s:5:\"index\";i:2;s:4:\"home\";}}s:28:\"template-home-photo-blog.php\";a:6:{s:5:\"title\";s:15:\"Photo blog home\";s:4:\"slug\";s:41:\"twentytwentyfive/template-home-photo-blog\";s:11:\"description\";s:0:\"\";s:13:\"viewportWidth\";i:1400;s:8:\"inserter\";b:0;s:13:\"templateTypes\";a:3:{i:0;s:10:\"front-page\";i:1;s:5:\"index\";i:2;s:4:\"home\";}}s:38:\"template-home-posts-grid-news-blog.php\";a:5:{s:5:\"title\";s:34:\"News blog with featured posts grid\";s:4:\"slug\";s:51:\"twentytwentyfive/template-home-posts-grid-news-blog\";s:11:\"description\";s:0:\"\";s:8:\"inserter\";b:0;s:13:\"templateTypes\";a:3:{i:0;s:10:\"front-page\";i:1;s:5:\"index\";i:2;s:4:\"home\";}}s:27:\"template-home-text-blog.php\";a:6:{s:5:\"title\";s:14:\"Text blog home\";s:4:\"slug\";s:40:\"twentytwentyfive/template-home-text-blog\";s:11:\"description\";s:0:\"\";s:13:\"viewportWidth\";i:1400;s:8:\"inserter\";b:0;s:13:\"templateTypes\";a:2:{i:0;s:10:\"front-page\";i:1;s:4:\"home\";}}s:38:\"template-home-vertical-header-blog.php\";a:6:{s:5:\"title\";s:18:\"Right-aligned home\";s:4:\"slug\";s:51:\"twentytwentyfive/template-home-vertical-header-blog\";s:11:\"description\";s:0:\"\";s:13:\"viewportWidth\";i:1400;s:8:\"inserter\";b:0;s:13:\"templateTypes\";a:3:{i:0;s:10:\"front-page\";i:1;s:5:\"index\";i:2;s:4:\"home\";}}s:40:\"template-home-with-sidebar-news-blog.php\";a:6:{s:5:\"title\";s:22:\"News blog with sidebar\";s:4:\"slug\";s:53:\"twentytwentyfive/template-home-with-sidebar-news-blog\";s:11:\"description\";s:0:\"\";s:13:\"viewportWidth\";i:1400;s:8:\"inserter\";b:0;s:13:\"templateTypes\";a:3:{i:0;s:10:\"front-page\";i:1;s:5:\"index\";i:2;s:4:\"home\";}}s:28:\"template-page-photo-blog.php\";a:5:{s:5:\"title\";s:15:\"Photo blog page\";s:4:\"slug\";s:41:\"twentytwentyfive/template-page-photo-blog\";s:11:\"description\";s:0:\"\";s:13:\"viewportWidth\";i:1400;s:13:\"templateTypes\";a:1:{i:0;s:4:\"page\";}}s:38:\"template-page-vertical-header-blog.php\";a:5:{s:5:\"title\";s:18:\"Right-aligned page\";s:4:\"slug\";s:51:\"twentytwentyfive/template-page-vertical-header-blog\";s:11:\"description\";s:0:\"\";s:13:\"viewportWidth\";i:1400;s:13:\"templateTypes\";a:1:{i:0;s:4:\"page\";}}s:33:\"template-query-loop-news-blog.php\";a:4:{s:5:\"title\";s:20:\"News blog query loop\";s:4:\"slug\";s:46:\"twentytwentyfive/template-query-loop-news-blog\";s:11:\"description\";s:0:\"\";s:8:\"inserter\";b:0;}s:34:\"template-query-loop-photo-blog.php\";a:6:{s:5:\"title\";s:16:\"Photo blog posts\";s:4:\"slug\";s:47:\"twentytwentyfive/template-query-loop-photo-blog\";s:11:\"description\";s:54:\"A list of posts, 3 columns, with only featured images.\";s:13:\"viewportWidth\";i:1400;s:10:\"categories\";a:1:{i:0;s:5:\"query\";}s:10:\"blockTypes\";a:1:{i:0;s:10:\"core/query\";}}s:33:\"template-query-loop-text-blog.php\";a:4:{s:5:\"title\";s:20:\"Text blog query loop\";s:4:\"slug\";s:46:\"twentytwentyfive/template-query-loop-text-blog\";s:11:\"description\";s:0:\"\";s:8:\"inserter\";b:0;}s:44:\"template-query-loop-vertical-header-blog.php\";a:4:{s:5:\"title\";s:24:\"Right-aligned query loop\";s:4:\"slug\";s:57:\"twentytwentyfive/template-query-loop-vertical-header-blog\";s:11:\"description\";s:0:\"\";s:8:\"inserter\";b:0;}s:23:\"template-query-loop.php\";a:5:{s:5:\"title\";s:23:\"List of posts, 1 column\";s:4:\"slug\";s:36:\"twentytwentyfive/template-query-loop\";s:11:\"description\";s:61:\"A list of posts, 1 column, with featured image and post date.\";s:10:\"categories\";a:1:{i:0;s:5:\"query\";}s:10:\"blockTypes\";a:1:{i:0;s:10:\"core/query\";}}s:29:\"template-search-news-blog.php\";a:6:{s:5:\"title\";s:24:\"News blog search results\";s:4:\"slug\";s:42:\"twentytwentyfive/template-search-news-blog\";s:11:\"description\";s:0:\"\";s:13:\"viewportWidth\";i:1400;s:8:\"inserter\";b:0;s:13:\"templateTypes\";a:1:{i:0;s:6:\"search\";}}s:30:\"template-search-photo-blog.php\";a:6:{s:5:\"title\";s:25:\"Photo blog search results\";s:4:\"slug\";s:43:\"twentytwentyfive/template-search-photo-blog\";s:11:\"description\";s:0:\"\";s:13:\"viewportWidth\";i:1400;s:8:\"inserter\";b:0;s:13:\"templateTypes\";a:1:{i:0;s:6:\"search\";}}s:29:\"template-search-text-blog.php\";a:6:{s:5:\"title\";s:24:\"Text blog search results\";s:4:\"slug\";s:42:\"twentytwentyfive/template-search-text-blog\";s:11:\"description\";s:0:\"\";s:13:\"viewportWidth\";i:1400;s:8:\"inserter\";b:0;s:13:\"templateTypes\";a:1:{i:0;s:6:\"search\";}}s:40:\"template-search-vertical-header-blog.php\";a:6:{s:5:\"title\";s:26:\"Right-aligned blog, search\";s:4:\"slug\";s:53:\"twentytwentyfive/template-search-vertical-header-blog\";s:11:\"description\";s:0:\"\";s:13:\"viewportWidth\";i:1400;s:8:\"inserter\";b:0;s:13:\"templateTypes\";a:1:{i:0;s:6:\"search\";}}s:40:\"template-single-left-aligned-content.php\";a:6:{s:5:\"title\";s:30:\"Post with left-aligned content\";s:4:\"slug\";s:47:\"twentytwentyfive/post-with-left-aligned-content\";s:11:\"description\";s:0:\"\";s:13:\"viewportWidth\";i:1400;s:8:\"inserter\";b:0;s:13:\"templateTypes\";a:2:{i:0;s:5:\"posts\";i:1;s:6:\"single\";}}s:29:\"template-single-news-blog.php\";a:6:{s:5:\"title\";s:34:\"News blog single post with sidebar\";s:4:\"slug\";s:42:\"twentytwentyfive/template-single-news-blog\";s:11:\"description\";s:0:\"\";s:13:\"viewportWidth\";i:1400;s:8:\"inserter\";b:0;s:13:\"templateTypes\";a:2:{i:0;s:5:\"posts\";i:1;s:6:\"single\";}}s:26:\"template-single-offset.php\";a:6:{s:5:\"title\";s:34:\"Offset post without featured image\";s:4:\"slug\";s:39:\"twentytwentyfive/template-single-offset\";s:11:\"description\";s:0:\"\";s:13:\"viewportWidth\";i:1400;s:8:\"inserter\";b:0;s:13:\"templateTypes\";a:2:{i:0;s:5:\"posts\";i:1;s:6:\"single\";}}s:30:\"template-single-photo-blog.php\";a:6:{s:5:\"title\";s:22:\"Photo blog single post\";s:4:\"slug\";s:43:\"twentytwentyfive/template-single-photo-blog\";s:11:\"description\";s:0:\"\";s:13:\"viewportWidth\";i:1400;s:8:\"inserter\";b:0;s:13:\"templateTypes\";a:2:{i:0;s:5:\"posts\";i:1;s:6:\"single\";}}s:29:\"template-single-text-blog.php\";a:6:{s:5:\"title\";s:21:\"Text blog single post\";s:4:\"slug\";s:42:\"twentytwentyfive/template-single-text-blog\";s:11:\"description\";s:0:\"\";s:13:\"viewportWidth\";i:1400;s:8:\"inserter\";b:0;s:13:\"templateTypes\";a:2:{i:0;s:5:\"posts\";i:1;s:6:\"single\";}}s:40:\"template-single-vertical-header-blog.php\";a:6:{s:5:\"title\";s:25:\"Right-aligned single post\";s:4:\"slug\";s:53:\"twentytwentyfive/template-single-vertical-header-blog\";s:11:\"description\";s:0:\"\";s:13:\"viewportWidth\";i:1400;s:8:\"inserter\";b:0;s:13:\"templateTypes\";a:2:{i:0;s:5:\"posts\";i:1;s:6:\"single\";}}s:22:\"testimonials-2-col.php\";a:5:{s:5:\"title\";s:21:\"2 columns with avatar\";s:4:\"slug\";s:35:\"twentytwentyfive/testimonials-2-col\";s:11:\"description\";s:42:\"Two columns with testimonials and avatars.\";s:10:\"categories\";a:1:{i:0;s:12:\"testimonials\";}s:8:\"keywords\";a:1:{i:0;s:11:\"testimonial\";}}s:22:\"testimonials-6-col.php\";a:5:{s:5:\"title\";s:35:\"3 column layout with 6 testimonials\";s:4:\"slug\";s:35:\"twentytwentyfive/testimonials-6-col\";s:11:\"description\";s:86:\"A section with three columns and two rows, each containing a testimonial and citation.\";s:10:\"categories\";a:1:{i:0;s:12:\"testimonials\";}s:8:\"keywords\";a:1:{i:0;s:11:\"testimonial\";}}s:22:\"testimonials-large.php\";a:5:{s:5:\"title\";s:32:\"Review with large image on right\";s:4:\"slug\";s:35:\"twentytwentyfive/testimonials-large\";s:11:\"description\";s:46:\"A testimonial with a large image on the right.\";s:10:\"categories\";a:1:{i:0;s:12:\"testimonials\";}s:8:\"keywords\";a:1:{i:0;s:11:\"testimonial\";}}s:13:\"text-faqs.php\";a:6:{s:5:\"title\";s:4:\"FAQs\";s:4:\"slug\";s:26:\"twentytwentyfive/text-faqs\";s:11:\"description\";s:68:\"A FAQs section with a FAQ heading and list of questions and answers.\";s:13:\"viewportWidth\";i:1400;s:10:\"categories\";a:2:{i:0;s:4:\"text\";i:1;s:5:\"about\";}s:8:\"keywords\";a:5:{i:0;s:3:\"faq\";i:1;s:5:\"about\";i:2;s:10:\"frequently\";i:3;s:5:\"asked\";i:4;s:9:\"questions\";}}s:19:\"vertical-header.php\";a:6:{s:5:\"title\";s:20:\"Vertical site header\";s:4:\"slug\";s:32:\"twentytwentyfive/vertical-header\";s:11:\"description\";s:52:\"Vertical site header with site title and navigation.\";s:13:\"viewportWidth\";i:300;s:10:\"categories\";a:1:{i:0;s:6:\"header\";}s:10:\"blockTypes\";a:1:{i:0;s:34:\"core/template-part/vertical-header\";}}}}','off'),
(1157,'_transient_timeout_as-post-store-dependencies-met','1796819059','off'),
(1158,'_transient_as-post-store-dependencies-met','yes','off'),
(1159,'_site_transient_timeout_woocommerce_blocks_patterns','1799324659','off'),
(1160,'_site_transient_woocommerce_blocks_patterns','a:2:{s:7:\"version\";s:6:\"11.3.1\";s:8:\"patterns\";a:21:{i:0;a:10:{s:5:\"title\";s:23:\"Coming Soon Entire Site\";s:4:\"slug\";s:35:\"woocommerce/coming-soon-entire-site\";s:11:\"description\";s:0:\"\";s:13:\"viewportWidth\";s:0:\"\";s:10:\"categories\";s:11:\"WooCommerce\";s:8:\"keywords\";s:0:\"\";s:10:\"blockTypes\";s:0:\"\";s:8:\"inserter\";s:5:\"false\";s:13:\"templateTypes\";s:0:\"\";s:6:\"source\";s:27:\"coming-soon-entire-site.php\";}i:1;a:10:{s:5:\"title\";s:22:\"Coming Soon Store Only\";s:4:\"slug\";s:34:\"woocommerce/coming-soon-store-only\";s:11:\"description\";s:0:\"\";s:13:\"viewportWidth\";s:0:\"\";s:10:\"categories\";s:11:\"WooCommerce\";s:8:\"keywords\";s:0:\"\";s:10:\"blockTypes\";s:0:\"\";s:8:\"inserter\";s:5:\"false\";s:13:\"templateTypes\";s:0:\"\";s:6:\"source\";s:26:\"coming-soon-store-only.php\";}i:2;a:10:{s:5:\"title\";s:11:\"Coming Soon\";s:4:\"slug\";s:23:\"woocommerce/coming-soon\";s:11:\"description\";s:0:\"\";s:13:\"viewportWidth\";s:0:\"\";s:10:\"categories\";s:11:\"WooCommerce\";s:8:\"keywords\";s:0:\"\";s:10:\"blockTypes\";s:0:\"\";s:8:\"inserter\";s:5:\"false\";s:13:\"templateTypes\";s:0:\"\";s:6:\"source\";s:15:\"coming-soon.php\";}i:3;a:10:{s:5:\"title\";s:12:\"Large Footer\";s:4:\"slug\";s:31:\"woocommerce-blocks/footer-large\";s:11:\"description\";s:0:\"\";s:13:\"viewportWidth\";s:0:\"\";s:10:\"categories\";s:11:\"WooCommerce\";s:8:\"keywords\";s:0:\"\";s:10:\"blockTypes\";s:25:\"core/template-part/footer\";s:8:\"inserter\";s:0:\"\";s:13:\"templateTypes\";s:0:\"\";s:6:\"source\";s:16:\"footer-large.php\";}i:4;a:10:{s:5:\"title\";s:23:\"Footer with Simple Menu\";s:4:\"slug\";s:37:\"woocommerce-blocks/footer-simple-menu\";s:11:\"description\";s:0:\"\";s:13:\"viewportWidth\";s:0:\"\";s:10:\"categories\";s:11:\"WooCommerce\";s:8:\"keywords\";s:0:\"\";s:10:\"blockTypes\";s:25:\"core/template-part/footer\";s:8:\"inserter\";s:0:\"\";s:13:\"templateTypes\";s:0:\"\";s:6:\"source\";s:22:\"footer-simple-menu.php\";}i:5;a:10:{s:5:\"title\";s:19:\"Footer with 3 Menus\";s:4:\"slug\";s:38:\"woocommerce-blocks/footer-with-3-menus\";s:11:\"description\";s:0:\"\";s:13:\"viewportWidth\";s:0:\"\";s:10:\"categories\";s:11:\"WooCommerce\";s:8:\"keywords\";s:0:\"\";s:10:\"blockTypes\";s:25:\"core/template-part/footer\";s:8:\"inserter\";s:0:\"\";s:13:\"templateTypes\";s:0:\"\";s:6:\"source\";s:23:\"footer-with-3-menus.php\";}i:6;a:10:{s:5:\"title\";s:20:\"Centered Header Menu\";s:4:\"slug\";s:39:\"woocommerce-blocks/header-centered-menu\";s:11:\"description\";s:0:\"\";s:13:\"viewportWidth\";s:0:\"\";s:10:\"categories\";s:11:\"WooCommerce\";s:8:\"keywords\";s:0:\"\";s:10:\"blockTypes\";s:25:\"core/template-part/header\";s:8:\"inserter\";s:0:\"\";s:13:\"templateTypes\";s:0:\"\";s:6:\"source\";s:27:\"header-centered-pattern.php\";}i:7;a:10:{s:5:\"title\";s:23:\"Distraction Free Header\";s:4:\"slug\";s:42:\"woocommerce-blocks/header-distraction-free\";s:11:\"description\";s:0:\"\";s:13:\"viewportWidth\";s:0:\"\";s:10:\"categories\";s:11:\"WooCommerce\";s:8:\"keywords\";s:0:\"\";s:10:\"blockTypes\";s:25:\"core/template-part/header\";s:8:\"inserter\";s:0:\"\";s:13:\"templateTypes\";s:0:\"\";s:6:\"source\";s:27:\"header-distraction-free.php\";}i:8;a:10:{s:5:\"title\";s:16:\"Essential Header\";s:4:\"slug\";s:35:\"woocommerce-blocks/header-essential\";s:11:\"description\";s:0:\"\";s:13:\"viewportWidth\";s:0:\"\";s:10:\"categories\";s:11:\"WooCommerce\";s:8:\"keywords\";s:0:\"\";s:10:\"blockTypes\";s:25:\"core/template-part/header\";s:8:\"inserter\";s:0:\"\";s:13:\"templateTypes\";s:0:\"\";s:6:\"source\";s:20:\"header-essential.php\";}i:9;a:10:{s:5:\"title\";s:12:\"Large Header\";s:4:\"slug\";s:31:\"woocommerce-blocks/header-large\";s:11:\"description\";s:0:\"\";s:13:\"viewportWidth\";s:0:\"\";s:10:\"categories\";s:11:\"WooCommerce\";s:8:\"keywords\";s:0:\"\";s:10:\"blockTypes\";s:25:\"core/template-part/header\";s:8:\"inserter\";s:0:\"\";s:13:\"templateTypes\";s:0:\"\";s:6:\"source\";s:16:\"header-large.php\";}i:10;a:10:{s:5:\"title\";s:14:\"Minimal Header\";s:4:\"slug\";s:33:\"woocommerce-blocks/header-minimal\";s:11:\"description\";s:0:\"\";s:13:\"viewportWidth\";s:0:\"\";s:10:\"categories\";s:11:\"WooCommerce\";s:8:\"keywords\";s:0:\"\";s:10:\"blockTypes\";s:25:\"core/template-part/header\";s:8:\"inserter\";s:0:\"\";s:13:\"templateTypes\";s:0:\"\";s:6:\"source\";s:18:\"header-minimal.php\";}i:11;a:10:{s:5:\"title\";s:33:\"No Products Found - Clear Filters\";s:4:\"slug\";s:43:\"woocommerce/no-products-found-clear-filters\";s:11:\"description\";s:0:\"\";s:13:\"viewportWidth\";s:0:\"\";s:10:\"categories\";s:11:\"WooCommerce\";s:8:\"keywords\";s:0:\"\";s:10:\"blockTypes\";s:0:\"\";s:8:\"inserter\";s:2:\"no\";s:13:\"templateTypes\";s:0:\"\";s:6:\"source\";s:29:\"no-products-found-filters.php\";}i:12;a:10:{s:5:\"title\";s:17:\"No Products Found\";s:4:\"slug\";s:29:\"woocommerce/no-products-found\";s:11:\"description\";s:0:\"\";s:13:\"viewportWidth\";s:0:\"\";s:10:\"categories\";s:11:\"WooCommerce\";s:8:\"keywords\";s:0:\"\";s:10:\"blockTypes\";s:0:\"\";s:8:\"inserter\";s:2:\"no\";s:13:\"templateTypes\";s:0:\"\";s:6:\"source\";s:21:\"no-products-found.php\";}i:13;a:10:{s:5:\"title\";s:19:\"Default Coming Soon\";s:4:\"slug\";s:36:\"woocommerce/page-coming-soon-default\";s:11:\"description\";s:0:\"\";s:13:\"viewportWidth\";s:0:\"\";s:10:\"categories\";s:11:\"WooCommerce\";s:8:\"keywords\";s:0:\"\";s:10:\"blockTypes\";s:0:\"\";s:8:\"inserter\";s:5:\"false\";s:13:\"templateTypes\";s:11:\"coming-soon\";s:6:\"source\";s:28:\"page-coming-soon-default.php\";}i:14;a:10:{s:5:\"title\";s:25:\"Coming Soon Image Gallery\";s:4:\"slug\";s:42:\"woocommerce/page-coming-soon-image-gallery\";s:11:\"description\";s:0:\"\";s:13:\"viewportWidth\";s:0:\"\";s:10:\"categories\";s:11:\"WooCommerce\";s:8:\"keywords\";s:0:\"\";s:10:\"blockTypes\";s:0:\"\";s:8:\"inserter\";s:5:\"false\";s:13:\"templateTypes\";s:11:\"coming-soon\";s:6:\"source\";s:34:\"page-coming-soon-image-gallery.php\";}i:15;a:10:{s:5:\"title\";s:30:\"Coming Soon Minimal Left Image\";s:4:\"slug\";s:47:\"woocommerce/page-coming-soon-minimal-left-image\";s:11:\"description\";s:0:\"\";s:13:\"viewportWidth\";s:0:\"\";s:10:\"categories\";s:11:\"WooCommerce\";s:8:\"keywords\";s:0:\"\";s:10:\"blockTypes\";s:0:\"\";s:8:\"inserter\";s:5:\"false\";s:13:\"templateTypes\";s:11:\"coming-soon\";s:6:\"source\";s:39:\"page-coming-soon-minimal-left-image.php\";}i:16;a:10:{s:5:\"title\";s:24:\"Coming Soon Modern Black\";s:4:\"slug\";s:41:\"woocommerce/page-coming-soon-modern-black\";s:11:\"description\";s:0:\"\";s:13:\"viewportWidth\";s:0:\"\";s:10:\"categories\";s:11:\"WooCommerce\";s:8:\"keywords\";s:0:\"\";s:10:\"blockTypes\";s:0:\"\";s:8:\"inserter\";s:5:\"false\";s:13:\"templateTypes\";s:11:\"coming-soon\";s:6:\"source\";s:33:\"page-coming-soon-modern-black.php\";}i:17;a:10:{s:5:\"title\";s:29:\"Coming Soon Split Right Image\";s:4:\"slug\";s:46:\"woocommerce/page-coming-soon-split-right-image\";s:11:\"description\";s:0:\"\";s:13:\"viewportWidth\";s:0:\"\";s:10:\"categories\";s:11:\"WooCommerce\";s:8:\"keywords\";s:0:\"\";s:10:\"blockTypes\";s:0:\"\";s:8:\"inserter\";s:5:\"false\";s:13:\"templateTypes\";s:11:\"coming-soon\";s:6:\"source\";s:38:\"page-coming-soon-split-right-image.php\";}i:18;a:10:{s:5:\"title\";s:34:\"Coming Soon with Header and Footer\";s:4:\"slug\";s:47:\"woocommerce/page-coming-soon-with-header-footer\";s:11:\"description\";s:0:\"\";s:13:\"viewportWidth\";s:0:\"\";s:10:\"categories\";s:11:\"WooCommerce\";s:8:\"keywords\";s:0:\"\";s:10:\"blockTypes\";s:0:\"\";s:8:\"inserter\";s:5:\"false\";s:13:\"templateTypes\";s:11:\"coming-soon\";s:6:\"source\";s:39:\"page-coming-soon-with-header-footer.php\";}i:19;a:10:{s:5:\"title\";s:14:\"Product Search\";s:4:\"slug\";s:31:\"woocommerce/product-search-form\";s:11:\"description\";s:0:\"\";s:13:\"viewportWidth\";s:0:\"\";s:10:\"categories\";s:11:\"WooCommerce\";s:8:\"keywords\";s:0:\"\";s:10:\"blockTypes\";s:0:\"\";s:8:\"inserter\";s:2:\"no\";s:13:\"templateTypes\";s:0:\"\";s:6:\"source\";s:23:\"product-search-form.php\";}i:20;a:10:{s:5:\"title\";s:16:\"Related Products\";s:4:\"slug\";s:35:\"woocommerce-blocks/related-products\";s:11:\"description\";s:0:\"\";s:13:\"viewportWidth\";s:0:\"\";s:10:\"categories\";s:11:\"WooCommerce\";s:8:\"keywords\";s:0:\"\";s:10:\"blockTypes\";s:0:\"\";s:8:\"inserter\";s:5:\"false\";s:13:\"templateTypes\";s:0:\"\";s:6:\"source\";s:20:\"related-products.php\";}}}','off'),
(1161,'_transient_jetpack_autoloader_plugin_paths','a:1:{i:0;s:29:\"{{WP_PLUGIN_DIR}}/woocommerce\";}','on'),
(1162,'_transient_doing_cron','1796732659.9508810043334960937500','on');
/*!40000 ALTER TABLE `wp_options` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `wp_postmeta`
--

DROP TABLE IF EXISTS `wp_postmeta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_postmeta` (
  `meta_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `post_id` bigint(20) unsigned NOT NULL DEFAULT 0,
  `meta_key` varchar(255) DEFAULT NULL,
  `meta_value` longtext DEFAULT NULL,
  PRIMARY KEY (`meta_id`),
  KEY `post_id` (`post_id`),
  KEY `meta_key` (`meta_key`(191))
) ENGINE=InnoDB AUTO_INCREMENT=610 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_postmeta`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_postmeta` WRITE;
/*!40000 ALTER TABLE `wp_postmeta` DISABLE KEYS */;
INSERT INTO `wp_postmeta` VALUES
(1,2,'_wp_page_template','default'),
(2,3,'_wp_page_template','default'),
(3,4,'_wp_attached_file','woocommerce-placeholder.webp'),
(4,4,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1200;s:6:\"height\";i:1200;s:4:\"file\";s:28:\"woocommerce-placeholder.webp\";s:8:\"filesize\";i:9892;s:5:\"sizes\";a:4:{s:6:\"medium\";a:5:{s:4:\"file\";s:36:\"woocommerce-placeholder-300x300.webp\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:1362;}s:5:\"large\";a:5:{s:4:\"file\";s:38:\"woocommerce-placeholder-1024x1024.webp\";s:5:\"width\";i:1024;s:6:\"height\";i:1024;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:6032;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:36:\"woocommerce-placeholder-150x150.webp\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:662;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:36:\"woocommerce-placeholder-768x768.webp\";s:5:\"width\";i:768;s:6:\"height\";i:768;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:4240;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(69,29,'_sku','VC-VILLE-001'),
(70,29,'_regular_price','649.00'),
(71,29,'total_sales','1'),
(72,29,'_tax_status','taxable'),
(73,29,'_tax_class',''),
(74,29,'_manage_stock','yes'),
(75,29,'_backorders','no'),
(76,29,'_sold_individually','no'),
(77,29,'_virtual','no'),
(78,29,'_downloadable','no'),
(79,29,'_product_image_gallery','54'),
(80,29,'_download_limit','-1'),
(81,29,'_download_expiry','-1'),
(83,29,'_stock','5'),
(84,29,'_stock_status','instock'),
(85,29,'_wc_average_rating','0'),
(86,29,'_wc_review_count','0'),
(87,29,'_product_version','11.3.1'),
(88,29,'_price','649.00'),
(89,30,'_sku','VC-VAE-001'),
(90,30,'_regular_price','2199.00'),
(91,30,'_sale_price','1899.00'),
(92,30,'_sale_price_dates_from','1796079600'),
(93,30,'_sale_price_dates_to','1798757999'),
(94,30,'total_sales','0'),
(95,30,'_tax_status','taxable'),
(96,30,'_tax_class',''),
(97,30,'_manage_stock','yes'),
(98,30,'_backorders','no'),
(99,30,'_sold_individually','no'),
(100,30,'_virtual','no'),
(101,30,'_downloadable','no'),
(102,30,'_download_limit','-1'),
(103,30,'_download_expiry','-1'),
(105,30,'_stock','4'),
(106,30,'_stock_status','instock'),
(107,30,'_wc_average_rating','0'),
(108,30,'_wc_review_count','0'),
(109,30,'_product_version','11.3.1'),
(110,30,'_price','1899.00'),
(111,31,'_sku','VC-VTC-001'),
(112,31,'total_sales','1'),
(113,31,'_tax_status','taxable'),
(114,31,'_tax_class',''),
(115,31,'_manage_stock','no'),
(116,31,'_backorders','no'),
(117,31,'_sold_individually','no'),
(118,31,'_default_attributes','a:2:{s:6:\"taille\";s:1:\"M\";s:7:\"couleur\";s:4:\"Noir\";}'),
(119,31,'_virtual','no'),
(120,31,'_downloadable','no'),
(121,31,'_product_image_gallery','57'),
(122,31,'_download_limit','-1'),
(123,31,'_download_expiry','-1'),
(125,31,'_stock',NULL),
(126,31,'_stock_status','instock'),
(127,31,'_wc_average_rating','0'),
(128,31,'_wc_review_count','0'),
(129,31,'_product_attributes','a:2:{s:6:\"taille\";a:6:{s:4:\"name\";s:6:\"Taille\";s:5:\"value\";s:9:\"S | M | L\";s:8:\"position\";i:0;s:10:\"is_visible\";i:1;s:12:\"is_variation\";i:1;s:11:\"is_taxonomy\";i:0;}s:7:\"couleur\";a:6:{s:4:\"name\";s:7:\"Couleur\";s:5:\"value\";s:16:\"Noir | Bleu nuit\";s:8:\"position\";i:1;s:10:\"is_visible\";i:1;s:12:\"is_variation\";i:1;s:11:\"is_taxonomy\";i:0;}}'),
(130,31,'_product_version','11.3.1'),
(131,32,'_variation_description',''),
(132,32,'_sku','VC-VTC-001-S-NOIR'),
(133,32,'_regular_price','799.00'),
(134,32,'total_sales','0'),
(135,32,'_tax_status','taxable'),
(136,32,'_tax_class','parent'),
(137,32,'_manage_stock','yes'),
(138,32,'_backorders','no'),
(139,32,'_sold_individually','no'),
(140,32,'_virtual','no'),
(141,32,'_downloadable','no'),
(142,32,'_download_limit','-1'),
(143,32,'_download_expiry','-1'),
(144,32,'_stock','2'),
(145,32,'_stock_status','instock'),
(146,32,'_wc_average_rating','0'),
(147,32,'_wc_review_count','0'),
(148,32,'attribute_taille','S'),
(149,32,'attribute_couleur','Noir'),
(150,32,'_price','799.00'),
(151,32,'_product_version','11.3.1'),
(153,33,'_variation_description',''),
(154,33,'_sku','VC-VTC-001-M-NOIR'),
(155,33,'_regular_price','799.00'),
(156,33,'total_sales','0'),
(157,33,'_tax_status','taxable'),
(158,33,'_tax_class','parent'),
(159,33,'_manage_stock','yes'),
(160,33,'_backorders','no'),
(161,33,'_sold_individually','no'),
(162,33,'_virtual','no'),
(163,33,'_downloadable','no'),
(164,33,'_download_limit','-1'),
(165,33,'_download_expiry','-1'),
(166,33,'_stock','5'),
(167,33,'_stock_status','instock'),
(168,33,'_wc_average_rating','0'),
(169,33,'_wc_review_count','0'),
(170,33,'attribute_taille','M'),
(171,33,'attribute_couleur','Noir'),
(172,33,'_price','799.00'),
(173,33,'_product_version','11.3.1'),
(175,34,'_variation_description',''),
(176,34,'_sku','VC-VTC-001-M-BLEU'),
(177,34,'_regular_price','819.00'),
(178,34,'total_sales','0'),
(179,34,'_tax_status','taxable'),
(180,34,'_tax_class','parent'),
(181,34,'_manage_stock','yes'),
(182,34,'_backorders','no'),
(183,34,'_sold_individually','no'),
(184,34,'_virtual','no'),
(185,34,'_downloadable','no'),
(186,34,'_download_limit','-1'),
(187,34,'_download_expiry','-1'),
(188,34,'_stock','2'),
(189,34,'_stock_status','instock'),
(190,34,'_wc_average_rating','0'),
(191,34,'_wc_review_count','0'),
(192,34,'attribute_taille','M'),
(193,34,'attribute_couleur','Bleu nuit'),
(194,34,'_price','819.00'),
(195,34,'_product_version','11.3.1'),
(198,35,'_variation_description',''),
(199,35,'_sku','VC-VTC-001-L-BLEU'),
(200,35,'_regular_price','829.00'),
(201,35,'total_sales','0'),
(202,35,'_tax_status','taxable'),
(203,35,'_tax_class','parent'),
(204,35,'_manage_stock','yes'),
(205,35,'_backorders','no'),
(206,35,'_sold_individually','no'),
(207,35,'_virtual','no'),
(208,35,'_downloadable','no'),
(209,35,'_download_limit','-1'),
(210,35,'_download_expiry','-1'),
(211,35,'_stock','4'),
(212,35,'_stock_status','instock'),
(213,35,'_wc_average_rating','0'),
(214,35,'_wc_review_count','0'),
(215,35,'attribute_taille','L'),
(216,35,'attribute_couleur','Bleu nuit'),
(217,35,'_price','829.00'),
(218,35,'_product_version','11.3.1'),
(222,36,'_sku','VC-ROUTE-001'),
(223,36,'_regular_price','1290.00'),
(224,36,'total_sales','0'),
(225,36,'_tax_status','taxable'),
(226,36,'_tax_class',''),
(227,36,'_manage_stock','yes'),
(228,36,'_backorders','no'),
(229,36,'_sold_individually','no'),
(230,36,'_virtual','no'),
(231,36,'_downloadable','no'),
(232,36,'_product_image_gallery','59'),
(233,36,'_download_limit','-1'),
(234,36,'_download_expiry','-1'),
(236,36,'_stock','3'),
(237,36,'_stock_status','instock'),
(238,36,'_wc_average_rating','0'),
(239,36,'_wc_review_count','0'),
(240,36,'_product_version','11.3.1'),
(241,36,'_price','1290.00'),
(242,37,'_sku','VC-ENF-001'),
(243,37,'_regular_price','279.00'),
(244,37,'total_sales','0'),
(245,37,'_tax_status','taxable'),
(246,37,'_tax_class',''),
(247,37,'_manage_stock','yes'),
(248,37,'_backorders','no'),
(249,37,'_sold_individually','no'),
(250,37,'_virtual','no'),
(251,37,'_downloadable','no'),
(252,37,'_download_limit','-1'),
(253,37,'_download_expiry','-1'),
(255,37,'_stock','0'),
(256,37,'_stock_status','outofstock'),
(257,37,'_wc_average_rating','0'),
(258,37,'_wc_review_count','0'),
(259,37,'_product_version','11.3.1'),
(260,37,'_price','279.00'),
(261,38,'_sku','AC-CASQ-001'),
(262,38,'_regular_price','69.90'),
(263,38,'total_sales','0'),
(264,38,'_tax_status','taxable'),
(265,38,'_tax_class',''),
(266,38,'_manage_stock','yes'),
(267,38,'_backorders','no'),
(268,38,'_sold_individually','no'),
(269,38,'_virtual','no'),
(270,38,'_downloadable','no'),
(271,38,'_download_limit','-1'),
(272,38,'_download_expiry','-1'),
(274,38,'_stock','15'),
(275,38,'_stock_status','instock'),
(276,38,'_wc_average_rating','0'),
(277,38,'_wc_review_count','0'),
(278,38,'_product_version','11.3.1'),
(279,38,'_price','69.90'),
(280,39,'_sku','AC-ANTI-001'),
(281,39,'_regular_price','49.90'),
(282,39,'total_sales','0'),
(283,39,'_tax_status','taxable'),
(284,39,'_tax_class',''),
(285,39,'_manage_stock','yes'),
(286,39,'_backorders','no'),
(287,39,'_sold_individually','no'),
(288,39,'_virtual','no'),
(289,39,'_downloadable','no'),
(290,39,'_download_limit','-1'),
(291,39,'_download_expiry','-1'),
(293,39,'_stock','20'),
(294,39,'_stock_status','instock'),
(295,39,'_wc_average_rating','0'),
(296,39,'_wc_review_count','0'),
(297,39,'_product_version','11.3.1'),
(298,39,'_price','49.90'),
(299,40,'_sku','AC-ECL-001'),
(300,40,'_regular_price','34.90'),
(301,40,'total_sales','1'),
(302,40,'_tax_status','taxable'),
(303,40,'_tax_class',''),
(304,40,'_manage_stock','yes'),
(305,40,'_backorders','no'),
(306,40,'_sold_individually','no'),
(307,40,'_virtual','no'),
(308,40,'_downloadable','no'),
(309,40,'_download_limit','-1'),
(310,40,'_download_expiry','-1'),
(312,40,'_stock','24'),
(313,40,'_stock_status','instock'),
(314,40,'_wc_average_rating','0'),
(315,40,'_wc_review_count','0'),
(316,40,'_product_version','11.3.1'),
(317,40,'_price','34.90'),
(318,41,'_sku','AC-SAC-001'),
(319,41,'_regular_price','59.00'),
(320,41,'total_sales','0'),
(321,41,'_tax_status','taxable'),
(322,41,'_tax_class',''),
(323,41,'_manage_stock','yes'),
(324,41,'_backorders','no'),
(325,41,'_sold_individually','no'),
(326,41,'_virtual','no'),
(327,41,'_downloadable','no'),
(328,41,'_download_limit','-1'),
(329,41,'_download_expiry','-1'),
(331,41,'_stock','10'),
(332,41,'_stock_status','instock'),
(333,41,'_wc_average_rating','0'),
(334,41,'_wc_review_count','0'),
(335,41,'_product_version','11.3.1'),
(336,41,'_price','59.00'),
(337,42,'_sku','AC-POMP-001'),
(338,42,'_regular_price','29.90'),
(339,42,'total_sales','6'),
(340,42,'_tax_status','taxable'),
(341,42,'_tax_class',''),
(342,42,'_manage_stock','yes'),
(343,42,'_backorders','no'),
(344,42,'_sold_individually','no'),
(345,42,'_virtual','no'),
(346,42,'_downloadable','no'),
(347,42,'_download_limit','-1'),
(348,42,'_download_expiry','-1'),
(350,42,'_stock','6'),
(351,42,'_stock_status','instock'),
(352,42,'_wc_average_rating','0'),
(353,42,'_wc_review_count','0'),
(354,42,'_product_version','11.3.1'),
(355,42,'_price','29.90'),
(356,43,'_sku','AT-REV-ESS'),
(357,43,'_regular_price','49.00'),
(358,43,'total_sales','0'),
(359,43,'_tax_status','taxable'),
(360,43,'_tax_class',''),
(361,43,'_manage_stock','yes'),
(362,43,'_backorders','no'),
(363,43,'_sold_individually','no'),
(364,43,'_virtual','yes'),
(365,43,'_downloadable','no'),
(366,43,'_download_limit','-1'),
(367,43,'_download_expiry','-1'),
(369,43,'_stock','20'),
(370,43,'_stock_status','instock'),
(371,43,'_wc_average_rating','0'),
(372,43,'_wc_review_count','0'),
(373,43,'_product_version','11.3.1'),
(374,43,'_price','49.00'),
(375,44,'_sku','AT-REV-COMP'),
(376,44,'_regular_price','99.00'),
(377,44,'total_sales','0'),
(378,44,'_tax_status','taxable'),
(379,44,'_tax_class',''),
(380,44,'_manage_stock','yes'),
(381,44,'_backorders','no'),
(382,44,'_sold_individually','no'),
(383,44,'_virtual','yes'),
(384,44,'_downloadable','no'),
(385,44,'_download_limit','-1'),
(386,44,'_download_expiry','-1'),
(388,44,'_stock','10'),
(389,44,'_stock_status','instock'),
(390,44,'_wc_average_rating','0'),
(391,44,'_wc_review_count','0'),
(392,44,'_product_version','11.3.1'),
(393,44,'_price','99.00'),
(394,45,'_sku','AT-CREV'),
(395,45,'_regular_price','15.00'),
(396,45,'total_sales','0'),
(397,45,'_tax_status','taxable'),
(398,45,'_tax_class',''),
(399,45,'_manage_stock','yes'),
(400,45,'_backorders','no'),
(401,45,'_sold_individually','no'),
(402,45,'_virtual','yes'),
(403,45,'_downloadable','no'),
(404,45,'_download_limit','-1'),
(405,45,'_download_expiry','-1'),
(407,45,'_stock','30'),
(408,45,'_stock_status','instock'),
(409,45,'_wc_average_rating','0'),
(410,45,'_wc_review_count','0'),
(411,45,'_product_version','11.3.1'),
(412,45,'_price','15.00'),
(437,46,'discount_type','percent'),
(438,46,'coupon_amount','10'),
(439,46,'individual_use','no'),
(440,46,'usage_limit','0'),
(441,46,'usage_limit_per_user','0'),
(442,46,'limit_usage_to_x_items',NULL),
(443,46,'usage_count','1'),
(444,46,'date_expires',NULL),
(445,46,'free_shipping','no'),
(446,46,'exclude_sale_items','no'),
(447,46,'minimum_amount','80'),
(448,53,'_wp_attached_file','2026/12/velo-ville-1-1.jpg'),
(449,53,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1200;s:6:\"height\";i:1200;s:4:\"file\";s:26:\"2026/12/velo-ville-1-1.jpg\";s:8:\"filesize\";i:299661;s:5:\"sizes\";a:7:{s:6:\"medium\";a:5:{s:4:\"file\";s:26:\"velo-ville-1-1-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:29603;}s:5:\"large\";a:5:{s:4:\"file\";s:28:\"velo-ville-1-1-1024x1024.jpg\";s:5:\"width\";i:1024;s:6:\"height\";i:1024;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:318938;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:26:\"velo-ville-1-1-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:7825;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:26:\"velo-ville-1-1-768x768.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:768;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:186894;}s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:26:\"velo-ville-1-1-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:29603;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:26:\"velo-ville-1-1-600x600.jpg\";s:5:\"width\";i:600;s:6:\"height\";i:600;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:124243;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:26:\"velo-ville-1-1-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:3964;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(450,53,'_wp_attachment_image_alt','Vélo de ville noir avec panier en osier, garé contre un mur de briques rouges'),
(451,53,'_vilaine_image_key','velo-ville-1'),
(452,53,'_vilaine_image_sha','6a0492a8b54f644a1f1fe542f994805b9738c19da05e70f05695546a084e9013'),
(453,54,'_wp_attached_file','2026/12/velo-ville-2-1.jpg'),
(454,54,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1200;s:6:\"height\";i:1200;s:4:\"file\";s:26:\"2026/12/velo-ville-2-1.jpg\";s:8:\"filesize\";i:276902;s:5:\"sizes\";a:7:{s:6:\"medium\";a:5:{s:4:\"file\";s:26:\"velo-ville-2-1-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:28239;}s:5:\"large\";a:5:{s:4:\"file\";s:28:\"velo-ville-2-1-1024x1024.jpg\";s:5:\"width\";i:1024;s:6:\"height\";i:1024;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:298716;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:26:\"velo-ville-2-1-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:7293;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:26:\"velo-ville-2-1-768x768.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:768;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:177626;}s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:26:\"velo-ville-2-1-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:28239;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:26:\"velo-ville-2-1-600x600.jpg\";s:5:\"width\";i:600;s:6:\"height\";i:600;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:118492;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:26:\"velo-ville-2-1-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:3770;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(455,54,'_wp_attachment_image_alt','Vélo de ville noir vu de l\'avant, panier en osier et pneus crème'),
(456,54,'_vilaine_image_key','velo-ville-2'),
(457,54,'_vilaine_image_sha','c48878ccc24ccd238982e692066461f23f12c0a6016d09ebae88199eab8fa7f6'),
(458,55,'_wp_attached_file','2026/12/vae-1-1.jpg'),
(459,55,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1200;s:6:\"height\";i:1200;s:4:\"file\";s:19:\"2026/12/vae-1-1.jpg\";s:8:\"filesize\";i:198326;s:5:\"sizes\";a:7:{s:6:\"medium\";a:5:{s:4:\"file\";s:19:\"vae-1-1-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:24683;}s:5:\"large\";a:5:{s:4:\"file\";s:21:\"vae-1-1-1024x1024.jpg\";s:5:\"width\";i:1024;s:6:\"height\";i:1024;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:159760;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:19:\"vae-1-1-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:8429;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:19:\"vae-1-1-768x768.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:768;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:100881;}s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:19:\"vae-1-1-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:24683;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:19:\"vae-1-1-600x600.jpg\";s:5:\"width\";i:600;s:6:\"height\";i:600;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:71104;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:19:\"vae-1-1-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:4699;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(460,55,'_wp_attachment_image_alt','Moteur pédalier et batterie d\'un vélo à assistance électrique sur un chemin'),
(461,55,'_vilaine_image_key','vae-1'),
(462,55,'_vilaine_image_sha','a782f3f69fe19911fade6d2ad09e2b8371cf42588ee9ecd80970154154cd6631'),
(463,56,'_wp_attached_file','2026/12/vtc-1-1.jpg'),
(464,56,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1200;s:6:\"height\";i:1200;s:4:\"file\";s:19:\"2026/12/vtc-1-1.jpg\";s:8:\"filesize\";i:336444;s:5:\"sizes\";a:7:{s:6:\"medium\";a:5:{s:4:\"file\";s:19:\"vtc-1-1-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:40742;}s:5:\"large\";a:5:{s:4:\"file\";s:21:\"vtc-1-1-1024x1024.jpg\";s:5:\"width\";i:1024;s:6:\"height\";i:1024;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:370883;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:19:\"vtc-1-1-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:10709;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:19:\"vtc-1-1-768x768.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:768;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:230084;}s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:19:\"vtc-1-1-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:40742;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:19:\"vtc-1-1-600x600.jpg\";s:5:\"width\";i:600;s:6:\"height\";i:600;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:156745;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:19:\"vtc-1-1-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:5324;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(465,56,'_wp_attachment_image_alt','VTC bleu nuit garé près d\'un arceau, antivol orange sur le pédalier'),
(466,56,'_vilaine_image_key','vtc-1'),
(467,56,'_vilaine_image_sha','0bc380bc45440e720b6411efc61fa56879ba54416436545b2339eca6f75409e5'),
(468,57,'_wp_attached_file','2026/12/vtc-2-1.jpg'),
(469,57,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1200;s:6:\"height\";i:1200;s:4:\"file\";s:19:\"2026/12/vtc-2-1.jpg\";s:8:\"filesize\";i:235633;s:5:\"sizes\";a:7:{s:6:\"medium\";a:5:{s:4:\"file\";s:19:\"vtc-2-1-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:25330;}s:5:\"large\";a:5:{s:4:\"file\";s:21:\"vtc-2-1-1024x1024.jpg\";s:5:\"width\";i:1024;s:6:\"height\";i:1024;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:260236;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:19:\"vtc-2-1-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:6685;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:19:\"vtc-2-1-768x768.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:768;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:155472;}s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:19:\"vtc-2-1-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:25330;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:19:\"vtc-2-1-600x600.jpg\";s:5:\"width\";i:600;s:6:\"height\";i:600;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:104063;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:19:\"vtc-2-1-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:3492;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(470,57,'_wp_attachment_image_alt','Cycliste sur un chemin forestier en gravier'),
(471,57,'_vilaine_image_key','vtc-2'),
(472,57,'_vilaine_image_sha','9369116994c2e99a9244a6f932c9bec9049fc7638a760feb1906dccd0dd5472c'),
(473,58,'_wp_attached_file','2026/12/route-1-1.jpg'),
(474,58,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1200;s:6:\"height\";i:1200;s:4:\"file\";s:21:\"2026/12/route-1-1.jpg\";s:8:\"filesize\";i:103922;s:5:\"sizes\";a:7:{s:6:\"medium\";a:5:{s:4:\"file\";s:21:\"route-1-1-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:10687;}s:5:\"large\";a:5:{s:4:\"file\";s:23:\"route-1-1-1024x1024.jpg\";s:5:\"width\";i:1024;s:6:\"height\";i:1024;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:80314;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:21:\"route-1-1-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:3493;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:21:\"route-1-1-768x768.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:768;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:50148;}s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:21:\"route-1-1-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:10687;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:21:\"route-1-1-600x600.jpg\";s:5:\"width\";i:600;s:6:\"height\";i:600;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:35210;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:21:\"route-1-1-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:2092;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(475,58,'_wp_attachment_image_alt','Vélo de route noir aux jantes hautes sur fond sombre'),
(476,58,'_vilaine_image_key','route-1'),
(477,58,'_vilaine_image_sha','ec1ca30c064e8aa1efce02e87c6b254a83b759cb2821396147789556ebc993ce'),
(478,59,'_wp_attached_file','2026/12/route-2-1.jpg'),
(479,59,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1200;s:6:\"height\";i:1200;s:4:\"file\";s:21:\"2026/12/route-2-1.jpg\";s:8:\"filesize\";i:229865;s:5:\"sizes\";a:7:{s:6:\"medium\";a:5:{s:4:\"file\";s:21:\"route-2-1-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:28104;}s:5:\"large\";a:5:{s:4:\"file\";s:23:\"route-2-1-1024x1024.jpg\";s:5:\"width\";i:1024;s:6:\"height\";i:1024;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:256541;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:21:\"route-2-1-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:7793;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:21:\"route-2-1-768x768.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:768;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:155935;}s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:21:\"route-2-1-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:28104;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:21:\"route-2-1-600x600.jpg\";s:5:\"width\";i:600;s:6:\"height\";i:600;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:106057;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:21:\"route-2-1-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:4009;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(480,59,'_wp_attachment_image_alt','Cycliste en vélo de route dans un virage au pied d\'une falaise'),
(481,59,'_vilaine_image_key','route-2'),
(482,59,'_vilaine_image_sha','08beb6f7bde17bd3b598efbab99307b51c9dc8627a8f36ffb5d0f02c620dc4d9'),
(483,60,'_wp_attached_file','2026/12/velo-enfant-1-1.jpg'),
(484,60,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1200;s:6:\"height\";i:1200;s:4:\"file\";s:27:\"2026/12/velo-enfant-1-1.jpg\";s:8:\"filesize\";i:161706;s:5:\"sizes\";a:7:{s:6:\"medium\";a:5:{s:4:\"file\";s:27:\"velo-enfant-1-1-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:17599;}s:5:\"large\";a:5:{s:4:\"file\";s:29:\"velo-enfant-1-1-1024x1024.jpg\";s:5:\"width\";i:1024;s:6:\"height\";i:1024;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:123837;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:27:\"velo-enfant-1-1-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:5546;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:27:\"velo-enfant-1-1-768x768.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:768;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:79738;}s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:27:\"velo-enfant-1-1-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:17599;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:27:\"velo-enfant-1-1-600x600.jpg\";s:5:\"width\";i:600;s:6:\"height\";i:600;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:56202;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:27:\"velo-enfant-1-1-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:3039;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(485,60,'_wp_attachment_image_alt','Vélo d\'enfant rose avec panier en osier et roues stabilisatrices'),
(486,60,'_vilaine_image_key','velo-enfant-1'),
(487,60,'_vilaine_image_sha','cc19ea5f2e5551cd193d0140bbe0a0e4906d894a2ddb199937aa5599176afa56'),
(488,61,'_wp_attached_file','2026/12/casque-1-1.jpg'),
(489,61,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1200;s:6:\"height\";i:1200;s:4:\"file\";s:22:\"2026/12/casque-1-1.jpg\";s:8:\"filesize\";i:125696;s:5:\"sizes\";a:7:{s:6:\"medium\";a:5:{s:4:\"file\";s:22:\"casque-1-1-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:18342;}s:5:\"large\";a:5:{s:4:\"file\";s:24:\"casque-1-1-1024x1024.jpg\";s:5:\"width\";i:1024;s:6:\"height\";i:1024;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:99578;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:22:\"casque-1-1-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:7175;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:22:\"casque-1-1-768x768.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:768;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:65640;}s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:22:\"casque-1-1-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:18342;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:22:\"casque-1-1-600x600.jpg\";s:5:\"width\";i:600;s:6:\"height\";i:600;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:47599;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:22:\"casque-1-1-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:4266;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(490,61,'_wp_attachment_image_alt','Casque de vélo rouge accroché au cadre d\'un vélo'),
(491,61,'_vilaine_image_key','casque-1'),
(492,61,'_vilaine_image_sha','f1bb3f4690711eea081ee677a364f74590dc5abb68137d66930dd7751eb0e31a'),
(493,62,'_wp_attached_file','2026/12/antivol-1-1.jpg'),
(494,62,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1200;s:6:\"height\";i:1200;s:4:\"file\";s:23:\"2026/12/antivol-1-1.jpg\";s:8:\"filesize\";i:194915;s:5:\"sizes\";a:7:{s:6:\"medium\";a:5:{s:4:\"file\";s:23:\"antivol-1-1-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:22071;}s:5:\"large\";a:5:{s:4:\"file\";s:25:\"antivol-1-1-1024x1024.jpg\";s:5:\"width\";i:1024;s:6:\"height\";i:1024;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:139508;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:23:\"antivol-1-1-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:8096;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:23:\"antivol-1-1-768x768.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:768;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:85749;}s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:23:\"antivol-1-1-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:22071;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:23:\"antivol-1-1-600x600.jpg\";s:5:\"width\";i:600;s:6:\"height\";i:600;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:60034;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:23:\"antivol-1-1-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:4527;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(495,62,'_wp_attachment_image_alt','Antivol en U à code fermé sur un arceau rouge, sol enneigé'),
(496,62,'_vilaine_image_key','antivol-1'),
(497,62,'_vilaine_image_sha','0142af231042eecbff4755ad4e5cf4520f92456dcd36dfa136d9cb1dcc269c71'),
(498,63,'_wp_attached_file','2026/12/eclairage-1-1.jpg'),
(499,63,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1200;s:6:\"height\";i:1200;s:4:\"file\";s:25:\"2026/12/eclairage-1-1.jpg\";s:8:\"filesize\";i:90736;s:5:\"sizes\";a:7:{s:6:\"medium\";a:5:{s:4:\"file\";s:25:\"eclairage-1-1-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:12536;}s:5:\"large\";a:5:{s:4:\"file\";s:27:\"eclairage-1-1-1024x1024.jpg\";s:5:\"width\";i:1024;s:6:\"height\";i:1024;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:72871;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:25:\"eclairage-1-1-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:5053;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:25:\"eclairage-1-1-768x768.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:768;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:47080;}s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:25:\"eclairage-1-1-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:12536;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:25:\"eclairage-1-1-600x600.jpg\";s:5:\"width\";i:600;s:6:\"height\";i:600;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:33498;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:25:\"eclairage-1-1-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:3232;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(500,63,'_wp_attachment_image_alt','Lampe avant de vélo fixée au centre du cintre'),
(501,63,'_vilaine_image_key','eclairage-1'),
(502,63,'_vilaine_image_sha','aec31668b106ebfc30e7b1296973f27a5b084828dd74f624ecc5d6f8de265080'),
(503,64,'_wp_attached_file','2026/12/sacoche-1-1.jpg'),
(504,64,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1200;s:6:\"height\";i:1200;s:4:\"file\";s:23:\"2026/12/sacoche-1-1.jpg\";s:8:\"filesize\";i:197617;s:5:\"sizes\";a:7:{s:6:\"medium\";a:5:{s:4:\"file\";s:23:\"sacoche-1-1-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:20824;}s:5:\"large\";a:5:{s:4:\"file\";s:25:\"sacoche-1-1-1024x1024.jpg\";s:5:\"width\";i:1024;s:6:\"height\";i:1024;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:193133;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:23:\"sacoche-1-1-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:7595;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:23:\"sacoche-1-1-768x768.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:768;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:115261;}s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:23:\"sacoche-1-1-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:20824;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:23:\"sacoche-1-1-600x600.jpg\";s:5:\"width\";i:600;s:6:\"height\";i:600;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:75586;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:23:\"sacoche-1-1-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:4528;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(505,64,'_wp_attachment_image_alt','Sacoche double marron fixée sur le porte-bagages arrière d\'un vélo'),
(506,64,'_vilaine_image_key','sacoche-1'),
(507,64,'_vilaine_image_sha','04d25fc65dd133bc751ef1ca9cd72a16751e9b9572e028aefd939b7ca0ecf39e'),
(508,65,'_wp_attached_file','2026/12/pompe-1-1.jpg'),
(509,65,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1200;s:6:\"height\";i:1200;s:4:\"file\";s:21:\"2026/12/pompe-1-1.jpg\";s:8:\"filesize\";i:199384;s:5:\"sizes\";a:7:{s:6:\"medium\";a:5:{s:4:\"file\";s:21:\"pompe-1-1-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:19060;}s:5:\"large\";a:5:{s:4:\"file\";s:23:\"pompe-1-1-1024x1024.jpg\";s:5:\"width\";i:1024;s:6:\"height\";i:1024;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:152024;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:21:\"pompe-1-1-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:6939;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:21:\"pompe-1-1-768x768.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:768;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:87220;}s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:21:\"pompe-1-1-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:19060;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:21:\"pompe-1-1-600x600.jpg\";s:5:\"width\";i:600;s:6:\"height\";i:600;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:57536;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:21:\"pompe-1-1-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:4113;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(510,65,'_wp_attachment_image_alt','Pompe haute pression avec manomètre tenue en main'),
(511,65,'_vilaine_image_key','pompe-1'),
(512,65,'_vilaine_image_sha','2db28ccf50bc2e050e9d921806c12a115c769c471a68e52570d7cbca1999f48b'),
(513,66,'_wp_attached_file','2026/12/atelier-revision-essentielle-1-1.jpg'),
(514,66,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1200;s:6:\"height\";i:1200;s:4:\"file\";s:44:\"2026/12/atelier-revision-essentielle-1-1.jpg\";s:8:\"filesize\";i:196689;s:5:\"sizes\";a:7:{s:6:\"medium\";a:5:{s:4:\"file\";s:44:\"atelier-revision-essentielle-1-1-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:26815;}s:5:\"large\";a:5:{s:4:\"file\";s:46:\"atelier-revision-essentielle-1-1-1024x1024.jpg\";s:5:\"width\";i:1024;s:6:\"height\";i:1024;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:181294;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:44:\"atelier-revision-essentielle-1-1-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:8621;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:44:\"atelier-revision-essentielle-1-1-768x768.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:768;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:118299;}s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:44:\"atelier-revision-essentielle-1-1-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:26815;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:44:\"atelier-revision-essentielle-1-1-600x600.jpg\";s:5:\"width\";i:600;s:6:\"height\";i:600;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:83254;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:44:\"atelier-revision-essentielle-1-1-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:4858;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(515,66,'_wp_attachment_image_alt','Mécanicien qui règle un vélo devant un panneau d\'outils'),
(516,66,'_vilaine_image_key','atelier-revision-essentielle-1'),
(517,66,'_vilaine_image_sha','4a37ce1ac1c298ceaacbc716241652b8b5cbc7f1404c558e31285ee936c5e34a'),
(518,67,'_wp_attached_file','2026/12/atelier-revision-complete-1-1.jpg'),
(519,67,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1200;s:6:\"height\";i:1200;s:4:\"file\";s:41:\"2026/12/atelier-revision-complete-1-1.jpg\";s:8:\"filesize\";i:194493;s:5:\"sizes\";a:7:{s:6:\"medium\";a:5:{s:4:\"file\";s:41:\"atelier-revision-complete-1-1-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:27793;}s:5:\"large\";a:5:{s:4:\"file\";s:43:\"atelier-revision-complete-1-1-1024x1024.jpg\";s:5:\"width\";i:1024;s:6:\"height\";i:1024;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:212386;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:41:\"atelier-revision-complete-1-1-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:8352;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:41:\"atelier-revision-complete-1-1-768x768.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:768;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:136223;}s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:41:\"atelier-revision-complete-1-1-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:27793;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:41:\"atelier-revision-complete-1-1-600x600.jpg\";s:5:\"width\";i:600;s:6:\"height\";i:600;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:95586;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:41:\"atelier-revision-complete-1-1-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:4561;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(520,67,'_wp_attachment_image_alt','Établi d\'atelier vélo avec outils rangés au mur'),
(521,67,'_vilaine_image_key','atelier-revision-complete-1'),
(522,67,'_vilaine_image_sha','b053021b4043e8b58c981796b33f14dbfbacebd2bddde69fdf99e257b45270bb'),
(523,68,'_wp_attached_file','2026/12/atelier-crevaison-1-1.jpg'),
(524,68,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1200;s:6:\"height\";i:1200;s:4:\"file\";s:33:\"2026/12/atelier-crevaison-1-1.jpg\";s:8:\"filesize\";i:107955;s:5:\"sizes\";a:7:{s:6:\"medium\";a:5:{s:4:\"file\";s:33:\"atelier-crevaison-1-1-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:12685;}s:5:\"large\";a:5:{s:4:\"file\";s:35:\"atelier-crevaison-1-1-1024x1024.jpg\";s:5:\"width\";i:1024;s:6:\"height\";i:1024;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:84282;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:33:\"atelier-crevaison-1-1-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:4624;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:33:\"atelier-crevaison-1-1-768x768.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:768;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:53528;}s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:33:\"atelier-crevaison-1-1-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:12685;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:33:\"atelier-crevaison-1-1-600x600.jpg\";s:5:\"width\";i:600;s:6:\"height\";i:600;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:37500;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:33:\"atelier-crevaison-1-1-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:2701;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(525,68,'_wp_attachment_image_alt','Mécanicien qui démonte un pneu de vélo'),
(526,68,'_vilaine_image_key','atelier-crevaison-1'),
(527,68,'_vilaine_image_sha','ed850c792c698b32902eb1fd6d2777144934898aaf9bb242a0b0b72ef7a2a5db'),
(528,29,'_thumbnail_id','53'),
(529,30,'_thumbnail_id','55'),
(530,31,'_thumbnail_id','56'),
(543,36,'_thumbnail_id','58'),
(544,37,'_thumbnail_id','60'),
(545,38,'_thumbnail_id','61'),
(546,39,'_thumbnail_id','62'),
(547,40,'_thumbnail_id','63'),
(548,41,'_thumbnail_id','64'),
(549,42,'_thumbnail_id','65'),
(550,43,'_thumbnail_id','66'),
(551,44,'_thumbnail_id','67'),
(552,45,'_thumbnail_id','68'),
(589,2,'_wp_trash_meta_status','publish'),
(590,2,'_wp_trash_meta_time','1796653951'),
(591,2,'_wp_desired_post_slug','sample-page'),
(592,1,'_wp_trash_meta_status','publish'),
(593,1,'_wp_trash_meta_time','1796653958'),
(594,1,'_wp_desired_post_slug','hello-world'),
(595,1,'_wp_trash_meta_comments_status','a:1:{i:1;s:1:\"1\";}'),
(596,46,'_used_by','camille.testeur@exemple.test'),
(597,31,'_price','799.00'),
(598,31,'_price','819.00'),
(599,31,'_price','829.00'),
(600,90,'_wp_attached_file','2026/12/vilaine-cycles-logo.png'),
(601,90,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:900;s:6:\"height\";i:192;s:4:\"file\";s:31:\"2026/12/vilaine-cycles-logo.png\";s:8:\"filesize\";i:19117;s:5:\"sizes\";a:6:{s:6:\"medium\";a:5:{s:4:\"file\";s:30:\"vilaine-cycles-logo-300x64.png\";s:5:\"width\";i:300;s:6:\"height\";i:64;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:5480;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:31:\"vilaine-cycles-logo-150x150.png\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:3226;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:31:\"vilaine-cycles-logo-768x164.png\";s:5:\"width\";i:768;s:6:\"height\";i:164;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:22794;}s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:31:\"vilaine-cycles-logo-300x192.png\";s:5:\"width\";i:300;s:6:\"height\";i:192;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:4218;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:31:\"vilaine-cycles-logo-600x128.png\";s:5:\"width\";i:600;s:6:\"height\";i:128;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:13218;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:31:\"vilaine-cycles-logo-100x100.png\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:2073;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(602,90,'_wp_attachment_image_alt','Vilaine Cycles, magasin de vélos à Rennes'),
(603,90,'_vilaine_theme_asset','logo'),
(604,90,'_vilaine_theme_asset_sha','216779f67b7859c16129e2ea787321d43c169a4f0743b0637bad7b75459d5d6c'),
(605,91,'_wp_attached_file','2026/12/vilaine-cycles-icone.png'),
(606,91,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:512;s:6:\"height\";i:512;s:4:\"file\";s:32:\"2026/12/vilaine-cycles-icone.png\";s:8:\"filesize\";i:23113;s:5:\"sizes\";a:4:{s:6:\"medium\";a:5:{s:4:\"file\";s:32:\"vilaine-cycles-icone-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:18601;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:32:\"vilaine-cycles-icone-150x150.png\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:7974;}s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:32:\"vilaine-cycles-icone-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:18601;s:9:\"uncropped\";b:0;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:32:\"vilaine-cycles-icone-100x100.png\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:5042;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(607,91,'_wp_attachment_image_alt','Vilaine Cycles'),
(608,91,'_vilaine_theme_asset','icone'),
(609,91,'_vilaine_theme_asset_sha','b152cd4a9e1fd02d9ec39b2908df73ae5ba2b4b8f9b29d4e72c73c0061d80d89');
/*!40000 ALTER TABLE `wp_postmeta` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `wp_posts`
--

DROP TABLE IF EXISTS `wp_posts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_posts` (
  `ID` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `post_author` bigint(20) unsigned NOT NULL DEFAULT 0,
  `post_date` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `post_date_gmt` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `post_content` longtext NOT NULL,
  `post_title` text NOT NULL,
  `post_excerpt` text NOT NULL,
  `post_status` varchar(20) NOT NULL DEFAULT 'publish',
  `comment_status` varchar(20) NOT NULL DEFAULT 'open',
  `ping_status` varchar(20) NOT NULL DEFAULT 'open',
  `post_password` varchar(255) NOT NULL DEFAULT '',
  `post_name` varchar(200) NOT NULL DEFAULT '',
  `to_ping` text NOT NULL,
  `pinged` text NOT NULL,
  `post_modified` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `post_modified_gmt` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `post_content_filtered` longtext NOT NULL,
  `post_parent` bigint(20) unsigned NOT NULL DEFAULT 0,
  `guid` varchar(255) NOT NULL DEFAULT '',
  `menu_order` int(11) NOT NULL DEFAULT 0,
  `post_type` varchar(20) NOT NULL DEFAULT 'post',
  `post_mime_type` varchar(100) NOT NULL DEFAULT '',
  `comment_count` bigint(20) NOT NULL DEFAULT 0,
  PRIMARY KEY (`ID`),
  KEY `post_name` (`post_name`(191)),
  KEY `type_status_date` (`post_type`,`post_status`,`post_date`,`ID`),
  KEY `post_parent` (`post_parent`),
  KEY `post_author` (`post_author`),
  KEY `type_status_author` (`post_type`,`post_status`,`post_author`)
) ENGINE=InnoDB AUTO_INCREMENT=94 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_posts`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_posts` WRITE;
/*!40000 ALTER TABLE `wp_posts` DISABLE KEYS */;
INSERT INTO `wp_posts` VALUES
(1,1,'2026-12-06 21:22:16','2026-12-06 21:22:16','<!-- wp:paragraph -->\n<p>Welcome to WordPress. This is your first post. Edit or delete it, then start writing!</p>\n<!-- /wp:paragraph -->','Hello world!','','trash','open','open','','hello-world__trashed','','','2026-12-07 15:32:38','2026-12-07 14:32:38','',0,'http://localhost:8080/?p=1',0,'post','',1),
(2,1,'2026-12-06 21:22:16','2026-12-06 21:22:16','<!-- wp:paragraph -->\n<p>This is an example page. It\'s different from a blog post because it will stay in one place and will show up in your site navigation (in most themes). Most people start with an About page that introduces them to potential site visitors. It might say something like this:</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:quote -->\n<blockquote class=\"wp-block-quote\">\n<!-- wp:paragraph -->\n<p>Hi there! I\'m a bike messenger by day, aspiring actor by night, and this is my website. I live in Los Angeles, have a great dog named Jack, and I like pi&#241;a coladas. (And gettin\' caught in the rain.)</p>\n<!-- /wp:paragraph -->\n</blockquote>\n<!-- /wp:quote -->\n\n<!-- wp:paragraph -->\n<p>...or something like this:</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:quote -->\n<blockquote class=\"wp-block-quote\">\n<!-- wp:paragraph -->\n<p>The XYZ Doohickey Company was founded in 1971, and has been providing quality doohickeys to the public ever since. Located in Gotham City, XYZ employs over 2,000 people and does all kinds of awesome things for the Gotham community.</p>\n<!-- /wp:paragraph -->\n</blockquote>\n<!-- /wp:quote -->\n\n<!-- wp:paragraph -->\n<p>As a new WordPress user, you should go to <a href=\"http://localhost:8080/wp-admin/\">your dashboard</a> to delete this page and create new pages for your content. Have fun!</p>\n<!-- /wp:paragraph -->','Sample Page','','trash','closed','open','','sample-page__trashed','','','2026-12-07 15:32:31','2026-12-07 14:32:31','',0,'http://localhost:8080/?page_id=2',0,'page','',0),
(3,1,'2026-12-06 21:22:16','2026-12-06 21:22:16','<!-- wp:paragraph -->\n<p><strong>Site de démonstration.</strong> Vilaine Cycles est une boutique fictive réalisée dans le cadre d’un projet pédagogique. N’y saisissez aucune donnée réelle : utilisez des informations fictives.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Responsable du traitement</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>Vilaine Cycles SAS (société fictive), 12 quai de la Vilaine, 35000 Rennes, SIRET 000 000 000 00000 (FICTIF). Pour toute question sur vos données, vous pouvez écrire à notre référent données personnelles : donnees@vilaine-cycles.test.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Données que nous collectons</h2>\n<!-- /wp:heading -->\n\n<!-- wp:list -->\n<ul class=\"wp-block-list\"><!-- wp:list-item -->\n<li>Lors d’une commande : nom, prénom, adresses de facturation et de livraison, e-mail, téléphone, contenu de la commande.</li>\n<!-- /wp:list-item -->\n\n<!-- wp:list-item -->\n<li>Lors de la création d’un compte : identifiant, e-mail et mot de passe (stocké chiffré).</li>\n<!-- /wp:list-item -->\n\n<!-- wp:list-item -->\n<li>Lors d’un paiement par carte : les données de carte sont saisies et traitées directement par notre prestataire Stripe ; nous n’y avons jamais accès.</li>\n<!-- /wp:list-item --></ul>\n<!-- /wp:list -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Finalités et bases légales</h2>\n<!-- /wp:heading -->\n\n<!-- wp:list -->\n<ul class=\"wp-block-list\"><!-- wp:list-item -->\n<li>Traiter, livrer et facturer votre commande, gérer le service après-vente : exécution du contrat.</li>\n<!-- /wp:list-item -->\n\n<!-- wp:list-item -->\n<li>Gérer votre compte client : exécution du contrat.</li>\n<!-- /wp:list-item -->\n\n<!-- wp:list-item -->\n<li>Conserver les pièces comptables : obligation légale.</li>\n<!-- /wp:list-item -->\n\n<!-- wp:list-item -->\n<li>Prévenir la fraude au paiement : intérêt légitime.</li>\n<!-- /wp:list-item --></ul>\n<!-- /wp:list -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Destinataires</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>Vos données sont destinées à Vilaine Cycles et, pour ce qui les concerne, à nos prestataires : l’hébergeur du site (Hébergeur Fictif SAS (société fictive), 1 rue de l’Exemple, 35000 Rennes, France), le prestataire de paiement (Stripe) et le transporteur chargé de votre livraison. Elles ne sont jamais vendues.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:paragraph -->\n<p>Stripe peut traiter certaines données hors de l’Union européenne, notamment aux États-Unis. Ces transferts sont encadrés par le cadre de protection des données UE–États-Unis (Data Privacy Framework) et par les clauses contractuelles types de la Commission européenne.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Durées de conservation</h2>\n<!-- /wp:heading -->\n\n<!-- wp:list -->\n<ul class=\"wp-block-list\"><!-- wp:list-item -->\n<li>Données de commande et factures : 10 ans (obligation comptable).</li>\n<!-- /wp:list-item -->\n\n<!-- wp:list-item -->\n<li>Compte client : jusqu’à sa suppression, ou 3 ans (36 mois) après votre dernière activité.</li>\n<!-- /wp:list-item --></ul>\n<!-- /wp:list -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Cookies</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>Le site utilise uniquement les cookies nécessaires à son fonctionnement (panier, session, connexion à votre compte) et, lors d’un paiement par carte, les cookies de sécurité de Stripe destinés à prévenir la fraude. Ces cookies ne nécessitent pas votre consentement. Aucun cookie publicitaire ni de mesure d’audience n’est déposé.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Vos droits</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>Vous disposez d’un droit d’accès, de rectification, d’effacement, de limitation, d’opposition et de portabilité de vos données. Pour les exercer, écrivez à donnees@vilaine-cycles.test ou au 12 quai de la Vilaine, 35000 Rennes. Si vous estimez, après nous avoir contactés, que vos droits ne sont pas respectés, vous pouvez adresser une réclamation à la CNIL (www.cnil.fr).</p>\n<!-- /wp:paragraph -->\n','Politique de confidentialité','','publish','closed','open','','politique-de-confidentialite','','','2026-12-07 09:51:30','2026-12-07 08:51:30','',0,'http://localhost:8080/?page_id=3',0,'page','',0),
(4,1,'2026-12-06 21:22:38','2026-12-06 21:22:38','','woocommerce-placeholder','','inherit','open','closed','','woocommerce-placeholder','','','2026-12-06 21:22:38','2026-12-06 21:22:38','',0,'http://localhost:8080/wp-content/uploads/2026/12/woocommerce-placeholder.webp',0,'attachment','image/webp',0),
(5,1,'2026-12-06 21:22:39','2026-12-06 21:22:39','','Boutique','','publish','closed','closed','','boutique','','','2026-12-07 15:32:21','2026-12-07 14:32:21','',0,'http://localhost:8080/?page_id=5',0,'page','',0),
(6,1,'2026-12-06 21:22:39','2026-12-06 21:22:39','<!-- wp:woocommerce/cart -->\n<div class=\"wp-block-woocommerce-cart alignwide is-loading\"><!-- wp:woocommerce/filled-cart-block -->\n<div class=\"wp-block-woocommerce-filled-cart-block\"><!-- wp:woocommerce/cart-items-block -->\n<div class=\"wp-block-woocommerce-cart-items-block\"><!-- wp:woocommerce/cart-line-items-block -->\n<div class=\"wp-block-woocommerce-cart-line-items-block\"></div>\n<!-- /wp:woocommerce/cart-line-items-block -->\n\n<!-- wp:woocommerce/product-collection {\"queryId\":0,\"query\":{\"perPage\":3,\"pages\":1,\"offset\":0,\"postType\":\"product\",\"order\":\"asc\",\"orderBy\":\"title\",\"search\":\"\",\"exclude\":[],\"inherit\":false,\"taxQuery\":{},\"isProductCollectionBlock\":true,\"featured\":false,\"woocommerceOnSale\":false,\"woocommerceStockStatus\":[\"instock\",\"outofstock\",\"onbackorder\"],\"woocommerceAttributes\":[],\"woocommerceHandPickedProducts\":[],\"filterable\":false,\"relatedBy\":{\"categories\":true,\"tags\":true}},\"tagName\":\"div\",\"displayLayout\":{\"type\":\"flex\",\"columns\":3,\"shrinkColumns\":true},\"dimensions\":{\"widthType\":\"fill\"},\"collection\":\"woocommerce/product-collection/cross-sells\",\"hideControls\":[\"filterable\"],\"queryContextIncludes\":[\"collection\"]} -->\n<div class=\"wp-block-woocommerce-product-collection\"><!-- wp:pattern {\"slug\":\"woocommerce/cart-cross-sells-message\"} /-->\n\n<!-- wp:woocommerce/product-template -->\n<!-- wp:woocommerce/product-image {\"showSaleBadge\":false,\"imageSizing\":\"thumbnail\"} -->\n<!-- wp:woocommerce/product-sale-badge {\"align\":\"right\"} /-->\n<!-- /wp:woocommerce/product-image -->\n\n<!-- wp:post-title {\"textAlign\":\"center\",\"isLink\":true,\"style\":{\"spacing\":{\"margin\":{\"bottom\":\"0.75rem\",\"top\":\"0\"}},\"typography\":{\"lineHeight\":\"1.4\"}},\"fontSize\":\"medium\",\"__woocommerceNamespace\":\"woocommerce/product-collection/product-title\"} /-->\n\n<!-- wp:woocommerce/product-price {\"textAlign\":\"center\",\"fontSize\":\"small\"} /-->\n\n<!-- wp:woocommerce/product-button {\"textAlign\":\"center\",\"fontSize\":\"small\"} /-->\n<!-- /wp:woocommerce/product-template --></div>\n<!-- /wp:woocommerce/product-collection --></div>\n\n<!-- /wp:woocommerce/cart-items-block -->\n\n<!-- wp:woocommerce/cart-totals-block -->\n<div class=\"wp-block-woocommerce-cart-totals-block\"><!-- wp:woocommerce/cart-order-summary-block -->\n<div class=\"wp-block-woocommerce-cart-order-summary-block\"><!-- wp:woocommerce/cart-order-summary-heading-block -->\n<div class=\"wp-block-woocommerce-cart-order-summary-heading-block\"></div>\n<!-- /wp:woocommerce/cart-order-summary-heading-block -->\n\n<!-- wp:woocommerce/cart-order-summary-coupon-form-block -->\n<div class=\"wp-block-woocommerce-cart-order-summary-coupon-form-block\"></div>\n<!-- /wp:woocommerce/cart-order-summary-coupon-form-block -->\n\n<!-- wp:woocommerce/cart-order-summary-subtotal-block -->\n<div class=\"wp-block-woocommerce-cart-order-summary-subtotal-block\"></div>\n<!-- /wp:woocommerce/cart-order-summary-subtotal-block -->\n\n<!-- wp:woocommerce/cart-order-summary-fee-block -->\n<div class=\"wp-block-woocommerce-cart-order-summary-fee-block\"></div>\n<!-- /wp:woocommerce/cart-order-summary-fee-block -->\n\n<!-- wp:woocommerce/cart-order-summary-discount-block -->\n<div class=\"wp-block-woocommerce-cart-order-summary-discount-block\"></div>\n<!-- /wp:woocommerce/cart-order-summary-discount-block -->\n\n<!-- wp:woocommerce/cart-order-summary-shipping-block -->\n<div class=\"wp-block-woocommerce-cart-order-summary-shipping-block\"></div>\n<!-- /wp:woocommerce/cart-order-summary-shipping-block -->\n\n<!-- wp:woocommerce/cart-order-summary-taxes-block -->\n<div class=\"wp-block-woocommerce-cart-order-summary-taxes-block\"></div>\n<!-- /wp:woocommerce/cart-order-summary-taxes-block --></div>\n<!-- /wp:woocommerce/cart-order-summary-block -->\n\n<!-- wp:woocommerce/cart-express-payment-block -->\n<div class=\"wp-block-woocommerce-cart-express-payment-block\"></div>\n<!-- /wp:woocommerce/cart-express-payment-block -->\n\n<!-- wp:woocommerce/proceed-to-checkout-block -->\n<div class=\"wp-block-woocommerce-proceed-to-checkout-block\"></div>\n<!-- /wp:woocommerce/proceed-to-checkout-block -->\n\n<!-- wp:woocommerce/cart-accepted-payment-methods-block -->\n<div class=\"wp-block-woocommerce-cart-accepted-payment-methods-block\"></div>\n<!-- /wp:woocommerce/cart-accepted-payment-methods-block --></div>\n<!-- /wp:woocommerce/cart-totals-block --></div>\n<!-- /wp:woocommerce/filled-cart-block -->\n\n<!-- wp:woocommerce/empty-cart-block -->\n<div class=\"wp-block-woocommerce-empty-cart-block\"><!-- wp:pattern {\"slug\":\"woocommerce/cart-empty-message\"} /-->\n\n<!-- wp:spacer {\"height\":\"40px\"} -->\n<div style=\"height:40px\" aria-hidden=\"true\" class=\"wp-block-spacer\"></div>\n<!-- /wp:spacer -->\n\n<!-- wp:pattern {\"slug\":\"woocommerce/cart-new-in-store-message\"} /-->\n\n<!-- wp:woocommerce/product-new {\"columns\":4,\"rows\":1} /--></div>\n<!-- /wp:woocommerce/empty-cart-block --></div>\n<!-- /wp:woocommerce/cart -->','Panier','','publish','closed','closed','','panier','','','2026-12-07 15:32:21','2026-12-07 14:32:21','',0,'http://localhost:8080/?page_id=6',0,'page','',0),
(7,1,'2026-12-06 21:22:39','2026-12-06 21:22:39','<!-- wp:woocommerce/checkout -->\n<div class=\"wp-block-woocommerce-checkout alignwide wc-block-checkout is-loading\"><!-- wp:woocommerce/checkout-fields-block -->\n<div class=\"wp-block-woocommerce-checkout-fields-block\"><!-- wp:woocommerce/checkout-express-payment-block -->\n<div class=\"wp-block-woocommerce-checkout-express-payment-block\"></div>\n<!-- /wp:woocommerce/checkout-express-payment-block -->\n\n<!-- wp:woocommerce/checkout-contact-information-block -->\n<div class=\"wp-block-woocommerce-checkout-contact-information-block\"></div>\n<!-- /wp:woocommerce/checkout-contact-information-block -->\n\n<!-- wp:woocommerce/checkout-shipping-method-block -->\n<div class=\"wp-block-woocommerce-checkout-shipping-method-block\"></div>\n<!-- /wp:woocommerce/checkout-shipping-method-block -->\n\n<!-- wp:woocommerce/checkout-pickup-options-block -->\n<div class=\"wp-block-woocommerce-checkout-pickup-options-block\"></div>\n<!-- /wp:woocommerce/checkout-pickup-options-block -->\n\n<!-- wp:woocommerce/checkout-shipping-address-block -->\n<div class=\"wp-block-woocommerce-checkout-shipping-address-block\"></div>\n<!-- /wp:woocommerce/checkout-shipping-address-block -->\n\n<!-- wp:woocommerce/checkout-billing-address-block -->\n<div class=\"wp-block-woocommerce-checkout-billing-address-block\"></div>\n<!-- /wp:woocommerce/checkout-billing-address-block -->\n\n<!-- wp:woocommerce/checkout-shipping-methods-block -->\n<div class=\"wp-block-woocommerce-checkout-shipping-methods-block\"></div>\n<!-- /wp:woocommerce/checkout-shipping-methods-block -->\n\n<!-- wp:woocommerce/checkout-payment-block -->\n<div class=\"wp-block-woocommerce-checkout-payment-block\"></div>\n<!-- /wp:woocommerce/checkout-payment-block -->\n\n<!-- wp:woocommerce/checkout-additional-information-block -->\n<div class=\"wp-block-woocommerce-checkout-additional-information-block\"></div>\n<!-- /wp:woocommerce/checkout-additional-information-block -->\n\n<!-- wp:woocommerce/checkout-order-note-block -->\n<div class=\"wp-block-woocommerce-checkout-order-note-block\"></div>\n<!-- /wp:woocommerce/checkout-order-note-block -->\n\n<!-- wp:woocommerce/checkout-terms-block {\"checkbox\":true,\"text\":\"J’ai lu et j’accepte les \\u003ca href=\\u0022/conditions-generales-de-vente/\\u0022\\u003econditions générales de vente\\u003c/a\\u003e. Vos données sont traitées selon notre \\u003ca href=\\u0022/politique-de-confidentialite/\\u0022\\u003epolitique de confidentialité\\u003c/a\\u003e.\"} -->\n<div class=\"wp-block-woocommerce-checkout-terms-block\"></div>\n<!-- /wp:woocommerce/checkout-terms-block -->\n\n<!-- wp:woocommerce/checkout-actions-block -->\n<div class=\"wp-block-woocommerce-checkout-actions-block\"></div>\n<!-- /wp:woocommerce/checkout-actions-block --></div>\n<!-- /wp:woocommerce/checkout-fields-block -->\n\n<!-- wp:woocommerce/checkout-totals-block -->\n<div class=\"wp-block-woocommerce-checkout-totals-block\"><!-- wp:woocommerce/checkout-order-summary-block -->\n<div class=\"wp-block-woocommerce-checkout-order-summary-block\"><!-- wp:woocommerce/checkout-order-summary-cart-items-block -->\n<div class=\"wp-block-woocommerce-checkout-order-summary-cart-items-block\"></div>\n<!-- /wp:woocommerce/checkout-order-summary-cart-items-block -->\n\n<!-- wp:woocommerce/checkout-order-summary-coupon-form-block -->\n<div class=\"wp-block-woocommerce-checkout-order-summary-coupon-form-block\"></div>\n<!-- /wp:woocommerce/checkout-order-summary-coupon-form-block -->\n\n<!-- wp:woocommerce/checkout-order-summary-subtotal-block -->\n<div class=\"wp-block-woocommerce-checkout-order-summary-subtotal-block\"></div>\n<!-- /wp:woocommerce/checkout-order-summary-subtotal-block -->\n\n<!-- wp:woocommerce/checkout-order-summary-fee-block -->\n<div class=\"wp-block-woocommerce-checkout-order-summary-fee-block\"></div>\n<!-- /wp:woocommerce/checkout-order-summary-fee-block -->\n\n<!-- wp:woocommerce/checkout-order-summary-discount-block -->\n<div class=\"wp-block-woocommerce-checkout-order-summary-discount-block\"></div>\n<!-- /wp:woocommerce/checkout-order-summary-discount-block -->\n\n<!-- wp:woocommerce/checkout-order-summary-shipping-block -->\n<div class=\"wp-block-woocommerce-checkout-order-summary-shipping-block\"></div>\n<!-- /wp:woocommerce/checkout-order-summary-shipping-block -->\n\n<!-- wp:woocommerce/checkout-order-summary-taxes-block -->\n<div class=\"wp-block-woocommerce-checkout-order-summary-taxes-block\"></div>\n<!-- /wp:woocommerce/checkout-order-summary-taxes-block --></div>\n<!-- /wp:woocommerce/checkout-order-summary-block --></div>\n<!-- /wp:woocommerce/checkout-totals-block --></div>\n<!-- /wp:woocommerce/checkout -->','Commande','','publish','closed','closed','','commande','','','2026-12-07 15:32:21','2026-12-07 14:32:21','',0,'http://localhost:8080/?page_id=7',0,'page','',0),
(8,1,'2026-12-06 21:22:39','2026-12-06 21:22:39','<!-- wp:shortcode -->[woocommerce_my_account]<!-- /wp:shortcode -->','Mon compte','','publish','closed','closed','','mon-compte','','','2026-12-07 15:32:21','2026-12-07 14:32:21','',0,'http://localhost:8080/?page_id=8',0,'page','',0),
(9,1,'2026-12-06 21:22:39','0000-00-00 00:00:00','<!-- wp:paragraph -->\n<p><b>This is a sample page.</b></p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Overview</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>Our refund and returns policy lasts 30 days. If 30 days have passed since your purchase, we can’t offer you a full refund or exchange.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:paragraph -->\n<p>To be eligible for a return, your item must be unused and in the same condition that you received it. It must also be in the original packaging.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:paragraph -->\n<p>Several types of goods are exempt from being returned. Perishable goods such as food, flowers, newspapers or magazines cannot be returned. We also do not accept products that are intimate or sanitary goods, hazardous materials, or flammable liquids or gases.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:paragraph -->\n<p>Additional non-returnable items:</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:list -->\n<ul>\n<li>Gift cards</li>\n<li>Downloadable software products</li>\n<li>Some health and personal care items</li>\n</ul>\n<!-- /wp:list -->\n\n<!-- wp:paragraph -->\n<p>To complete your return, we require a receipt or proof of purchase.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:paragraph -->\n<p>Please do not send your purchase back to the manufacturer.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:paragraph -->\n<p>There are certain situations where only partial refunds are granted:</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:list -->\n<ul>\n<li>Book with obvious signs of use</li>\n<li>CD, DVD, VHS tape, software, video game, cassette tape, or vinyl record that has been opened.</li>\n<li>Any item not in its original condition, is damaged or missing parts for reasons not due to our error.</li>\n<li>Any item that is returned more than 30 days after delivery</li>\n</ul>\n<!-- /wp:list -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Refunds</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>Once your return is received and inspected, we will send you an email to notify you that we have received your returned item. We will also notify you of the approval or rejection of your refund.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:paragraph -->\n<p>If you are approved, then your refund will be processed, and a credit will automatically be applied to your credit card or original method of payment, within a certain amount of days.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading {\"level\":3} -->\n<h3 class=\"wp-block-heading\">Late or missing refunds</h3>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>If you haven’t received a refund yet, first check your bank account again.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:paragraph -->\n<p>Then contact your credit card company, it may take some time before your refund is officially posted.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:paragraph -->\n<p>Next contact your bank. There is often some processing time before a refund is posted.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:paragraph -->\n<p>If you’ve done all of this and you still have not received your refund yet, please contact us at {email address}.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading {\"level\":3} -->\n<h3 class=\"wp-block-heading\">Sale items</h3>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>Only regular priced items may be refunded. Sale items cannot be refunded.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Exchanges</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>We only replace items if they are defective or damaged. If you need to exchange it for the same item, send us an email at {email address} and send your item to: {physical address}.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Gifts</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>If the item was marked as a gift when purchased and shipped directly to you, you’ll receive a gift credit for the value of your return. Once the returned item is received, a gift certificate will be mailed to you.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:paragraph -->\n<p>If the item wasn’t marked as a gift when purchased, or the gift giver had the order shipped to themselves to give to you later, we will send a refund to the gift giver and they will find out about your return.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Shipping returns</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>To return your product, you should mail your product to: {physical address}.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:paragraph -->\n<p>You will be responsible for paying for your own shipping costs for returning your item. Shipping costs are non-refundable. If you receive a refund, the cost of return shipping will be deducted from your refund.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:paragraph -->\n<p>Depending on where you live, the time it may take for your exchanged product to reach you may vary.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:paragraph -->\n<p>If you are returning more expensive items, you may consider using a trackable shipping service or purchasing shipping insurance. We don’t guarantee that we will receive your returned item.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Need help?</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>Contact us at {email} for questions related to refunds and returns.</p>\n<!-- /wp:paragraph -->','Refund and Returns Policy','','draft','closed','closed','','refund_returns','','','2026-12-06 21:22:39','0000-00-00 00:00:00','',0,'http://localhost:8080/?page_id=9',0,'page','',0),
(10,0,'2026-12-06 22:25:29','2026-12-06 21:25:29','<!-- wp:woocommerce/cart -->\n<div class=\"wp-block-woocommerce-cart alignwide is-loading\"><!-- wp:woocommerce/filled-cart-block -->\n<div class=\"wp-block-woocommerce-filled-cart-block\"><!-- wp:woocommerce/cart-items-block -->\n<div class=\"wp-block-woocommerce-cart-items-block\"><!-- wp:woocommerce/cart-line-items-block -->\n<div class=\"wp-block-woocommerce-cart-line-items-block\"></div>\n<!-- /wp:woocommerce/cart-line-items-block -->\n\n<!-- wp:woocommerce/product-collection {\"queryId\":0,\"query\":{\"perPage\":3,\"pages\":1,\"offset\":0,\"postType\":\"product\",\"order\":\"asc\",\"orderBy\":\"title\",\"search\":\"\",\"exclude\":[],\"inherit\":false,\"taxQuery\":{},\"isProductCollectionBlock\":true,\"featured\":false,\"woocommerceOnSale\":false,\"woocommerceStockStatus\":[\"instock\",\"outofstock\",\"onbackorder\"],\"woocommerceAttributes\":[],\"woocommerceHandPickedProducts\":[],\"filterable\":false,\"relatedBy\":{\"categories\":true,\"tags\":true}},\"tagName\":\"div\",\"displayLayout\":{\"type\":\"flex\",\"columns\":3,\"shrinkColumns\":true},\"dimensions\":{\"widthType\":\"fill\"},\"collection\":\"woocommerce/product-collection/cross-sells\",\"hideControls\":[\"filterable\"],\"queryContextIncludes\":[\"collection\"]} -->\n<div class=\"wp-block-woocommerce-product-collection\"><!-- wp:pattern {\"slug\":\"woocommerce/cart-cross-sells-message\"} /-->\n\n<!-- wp:woocommerce/product-template -->\n<!-- wp:woocommerce/product-image {\"showSaleBadge\":false,\"imageSizing\":\"thumbnail\"} -->\n<!-- wp:woocommerce/product-sale-badge {\"align\":\"right\"} /-->\n<!-- /wp:woocommerce/product-image -->\n\n<!-- wp:post-title {\"textAlign\":\"center\",\"isLink\":true,\"style\":{\"spacing\":{\"margin\":{\"bottom\":\"0.75rem\",\"top\":\"0\"}},\"typography\":{\"lineHeight\":\"1.4\"}},\"fontSize\":\"medium\",\"__woocommerceNamespace\":\"woocommerce/product-collection/product-title\"} /-->\n\n<!-- wp:woocommerce/product-price {\"textAlign\":\"center\",\"fontSize\":\"small\"} /-->\n\n<!-- wp:woocommerce/product-button {\"textAlign\":\"center\",\"fontSize\":\"small\"} /-->\n<!-- /wp:woocommerce/product-template --></div>\n<!-- /wp:woocommerce/product-collection --></div>\n\n<!-- /wp:woocommerce/cart-items-block -->\n\n<!-- wp:woocommerce/cart-totals-block -->\n<div class=\"wp-block-woocommerce-cart-totals-block\"><!-- wp:woocommerce/cart-order-summary-block -->\n<div class=\"wp-block-woocommerce-cart-order-summary-block\"><!-- wp:woocommerce/cart-order-summary-heading-block -->\n<div class=\"wp-block-woocommerce-cart-order-summary-heading-block\"></div>\n<!-- /wp:woocommerce/cart-order-summary-heading-block -->\n\n<!-- wp:woocommerce/cart-order-summary-coupon-form-block -->\n<div class=\"wp-block-woocommerce-cart-order-summary-coupon-form-block\"></div>\n<!-- /wp:woocommerce/cart-order-summary-coupon-form-block -->\n\n<!-- wp:woocommerce/cart-order-summary-subtotal-block -->\n<div class=\"wp-block-woocommerce-cart-order-summary-subtotal-block\"></div>\n<!-- /wp:woocommerce/cart-order-summary-subtotal-block -->\n\n<!-- wp:woocommerce/cart-order-summary-fee-block -->\n<div class=\"wp-block-woocommerce-cart-order-summary-fee-block\"></div>\n<!-- /wp:woocommerce/cart-order-summary-fee-block -->\n\n<!-- wp:woocommerce/cart-order-summary-discount-block -->\n<div class=\"wp-block-woocommerce-cart-order-summary-discount-block\"></div>\n<!-- /wp:woocommerce/cart-order-summary-discount-block -->\n\n<!-- wp:woocommerce/cart-order-summary-shipping-block -->\n<div class=\"wp-block-woocommerce-cart-order-summary-shipping-block\"></div>\n<!-- /wp:woocommerce/cart-order-summary-shipping-block -->\n\n<!-- wp:woocommerce/cart-order-summary-taxes-block -->\n<div class=\"wp-block-woocommerce-cart-order-summary-taxes-block\"></div>\n<!-- /wp:woocommerce/cart-order-summary-taxes-block --></div>\n<!-- /wp:woocommerce/cart-order-summary-block -->\n\n<!-- wp:woocommerce/cart-express-payment-block -->\n<div class=\"wp-block-woocommerce-cart-express-payment-block\"></div>\n<!-- /wp:woocommerce/cart-express-payment-block -->\n\n<!-- wp:woocommerce/proceed-to-checkout-block -->\n<div class=\"wp-block-woocommerce-proceed-to-checkout-block\"></div>\n<!-- /wp:woocommerce/proceed-to-checkout-block -->\n\n<!-- wp:woocommerce/cart-accepted-payment-methods-block -->\n<div class=\"wp-block-woocommerce-cart-accepted-payment-methods-block\"></div>\n<!-- /wp:woocommerce/cart-accepted-payment-methods-block --></div>\n<!-- /wp:woocommerce/cart-totals-block --></div>\n<!-- /wp:woocommerce/filled-cart-block -->\n\n<!-- wp:woocommerce/empty-cart-block -->\n<div class=\"wp-block-woocommerce-empty-cart-block\"><!-- wp:pattern {\"slug\":\"woocommerce/cart-empty-message\"} /-->\n\n<!-- wp:spacer {\"height\":\"40px\"} -->\n<div style=\"height:40px\" aria-hidden=\"true\" class=\"wp-block-spacer\"></div>\n<!-- /wp:spacer -->\n\n<!-- wp:pattern {\"slug\":\"woocommerce/cart-new-in-store-message\"} /-->\n\n<!-- wp:woocommerce/product-new {\"columns\":4,\"rows\":1} /--></div>\n<!-- /wp:woocommerce/empty-cart-block --></div>\n<!-- /wp:woocommerce/cart -->','Cart','','inherit','closed','closed','','6-revision-v1','','','2026-12-06 22:25:29','2026-12-06 21:25:29','',6,'http://localhost:8080/?p=10',0,'revision','',0),
(11,0,'2026-12-06 22:26:52','2026-12-06 21:26:52','<!-- wp:page-list /-->','Navigation','','publish','closed','closed','','navigation','','','2026-12-06 22:26:52','2026-12-06 21:26:52','',0,'http://localhost:8080/navigation/',0,'wp_navigation','',0),
(12,1,'2026-12-06 22:56:07','0000-00-00 00:00:00','','Brouillon auto','','auto-draft','open','open','','','','','2026-12-06 22:56:07','0000-00-00 00:00:00','',0,'http://localhost:8080/?p=12',0,'post','',0),
(29,1,'2026-12-06 23:34:33','2026-12-06 22:34:33','<p>Pensé pour circuler sereinement des quais de la Vilaine jusqu\'au campus, le Quai Saint-Cyr vous accompagne chaque jour sans vous fatiguer.</p>\n<ul><li>Cadre col de cygne en acier, facile à enjamber</li><li>Moyeu à 7 vitesses intégrées, peu d\'entretien</li><li>Garde-boue, porte-bagages, béquille et panier en osier fournis</li><li>Éclairage à dynamo dans le moyeu avant</li></ul>','Vélo de ville Quai Saint-Cyr','<p>Le vélo de ville confortable pour vos trajets quotidiens dans Rennes : cadre col de cygne, 7 vitesses et panier en osier inclus.</p>','publish','open','closed','','velo-de-ville-quai-saint-cyr','','','2026-12-08 12:44:52','2026-12-08 11:44:52','',0,'http://localhost:8080/product/velo-de-ville-quai-saint-cyr/',0,'product','',0),
(30,1,'2026-12-06 23:34:37','2026-12-06 22:34:37','<p>Le Thabor E-500 vous fait oublier les montées et le vent de face. Son moteur pédalier dose l\'assistance selon votre effort.</p>\n<ul><li>Moteur central 250 W, 5 niveaux d\'assistance</li><li>Batterie 500 Wh amovible, jusqu\'à 90 km d\'autonomie selon le parcours</li><li>Freins à disque hydrauliques</li><li>Porte-bagages et éclairage intégrés</li></ul>','Vélo électrique Thabor E-500','<p>Assistance électrique douce et autonomie confortable pour avaler les côtes rennaises.</p>','publish','open','closed','','velo-electrique-thabor-e-500','','','2026-12-07 00:24:10','2026-12-06 23:24:10','',0,'http://localhost:8080/product/velo-electrique-thabor-e-500/',0,'product','',0),
(31,1,'2026-12-06 23:34:40','2026-12-06 22:34:40','<p>Robuste et léger, le VTC Prévalaye vous emmène du centre-ville aux berges et aux chemins stabilisés du week-end.</p>\n<ul><li>Cadre aluminium, fourche rigide et guidon droit</li><li>Transmission 1 × 10 vitesses et freins à disque hydrauliques</li><li>Pneus mixtes 650 × 47 mm à flancs crème</li><li>Tailles : S (1,55 à 1,68 m), M (1,68 à 1,80 m), L (1,80 à 1,92 m)</li></ul>','VTC Prévalaye','<p>Le VTC polyvalent pour passer de la ville aux chemins de la Prévalaye. Choisissez votre taille et votre couleur.</p>','publish','open','closed','','vtc-prevalaye','','','2026-12-07 17:04:16','2026-12-07 16:04:16','',0,'http://localhost:8080/product/vtc-prevalaye/',0,'product','',0),
(32,1,'2026-12-06 23:34:47','2026-12-06 22:34:47','','VTC Prévalaye - S, Noir','Taille: S, Couleur: Noir','publish','closed','closed','','vtc-prevalaye-s-noir','','','2026-12-07 17:04:14','2026-12-07 16:04:14','',31,'http://localhost:8080/?post_type=product_variation&p=32',0,'product_variation','',0),
(33,1,'2026-12-06 23:34:51','2026-12-06 22:34:51','','VTC Prévalaye - M, Noir','Taille: M, Couleur: Noir','publish','closed','closed','','vtc-prevalaye-m-noir','','','2026-12-07 00:24:35','2026-12-06 23:24:35','',31,'http://localhost:8080/?post_type=product_variation&p=33',0,'product_variation','',0),
(34,1,'2026-12-06 23:34:55','2026-12-06 22:34:55','','VTC Prévalaye - M, Bleu nuit','Taille: M, Couleur: Bleu nuit','publish','closed','closed','','vtc-prevalaye-m-bleu-nuit','','','2026-12-07 00:24:40','2026-12-06 23:24:40','',31,'http://localhost:8080/?post_type=product_variation&p=34',0,'product_variation','',0),
(35,1,'2026-12-06 23:35:00','2026-12-06 22:35:00','','VTC Prévalaye - L, Bleu nuit','Taille: L, Couleur: Bleu nuit','publish','closed','closed','','vtc-prevalaye-l-bleu-nuit','','','2026-12-07 00:24:46','2026-12-06 23:24:46','',31,'http://localhost:8080/?post_type=product_variation&p=35',0,'product_variation','',0),
(36,1,'2026-12-06 23:35:03','2026-12-06 22:35:03','<p>Le Vilaine Sprint conjugue rendement et confort pour les sorties longues comme pour l\'entraînement.</p>\n<ul><li>Cadre aluminium et fourche carbone, 9,2 kg en taille M</li><li>Transmission 2 × 11 vitesses</li><li>Jantes hautes en aluminium et freins sur jante double pivot</li><li>Pneus 700 × 25 mm</li></ul>','Vélo de route Vilaine Sprint','<p>Un vélo de route léger et réactif pour vos sorties sportives sur les routes d\'Ille-et-Vilaine.</p>','publish','open','closed','','velo-de-route-vilaine-sprint','','','2026-12-07 00:24:53','2026-12-06 23:24:53','',0,'http://localhost:8080/product/velo-de-route-vilaine-sprint/',0,'product','',0),
(37,1,'2026-12-06 23:35:07','2026-12-06 22:35:07','<p>Léger et maniable, le Petit Mail accompagne vos enfants de leurs premiers tours de quartier jusqu\'aux balades en famille.</p>\n<ul><li>Roues 16 pouces à pneus crème, cadre acier abaissé</li><li>Une vitesse, leviers de frein adaptés aux petites mains</li><li>Roues stabilisatrices amovibles</li><li>Panier en osier, porte-bagages et garde-boue fournis</li></ul>','Vélo enfant 16 pouces Petit Mail','<p>Le vélo des 4 à 6 ans pour apprendre à rouler en confiance, avec roues stabilisatrices amovibles.</p>','publish','open','closed','','velo-enfant-20-pouces-petit-mail','','','2026-12-07 00:24:59','2026-12-06 23:24:59','',0,'http://localhost:8080/product/velo-enfant-20-pouces-petit-mail/',0,'product','',0),
(38,1,'2026-12-06 23:35:10','2026-12-06 22:35:10','<p>Le casque Cesson vous protège au quotidien sans sacrifier le style.</p>\n<ul><li>Conforme à la norme EN 1078</li><li>Coque moulée et aérations protégées par un filet anti-insectes</li><li>Taille unique, ajustable par molette</li><li>Sangles réglables et mousses amovibles lavables</li></ul>','Casque urbain Cesson','<p>Un casque urbain léger et bien ventilé, rouge brillant pour être vu, pour tous vos trajets en ville.</p>','publish','open','closed','','casque-urbain-cesson','','','2026-12-07 00:25:05','2026-12-06 23:25:05','',0,'http://localhost:8080/product/casque-urbain-cesson/',0,'product','',0),
(39,1,'2026-12-06 23:35:14','2026-12-06 22:35:14','<p>Attachez le cadre et une roue à un point fixe : c\'est le meilleur réflexe contre le vol.</p>\n<ul><li>Anse en acier trempé de 14 mm</li><li>Serrure à code à 4 chiffres, combinaison personnalisable</li><li>Support de fixation sur le cadre inclus</li></ul>','Antivol en U à code','<p>Un antivol en U en acier trempé, à combinaison : plus besoin de clé pour attacher votre vélo en ville.</p>','publish','open','closed','','antivol-en-u-renforce','','','2026-12-07 00:25:10','2026-12-06 23:25:10','',0,'http://localhost:8080/product/antivol-en-u-renforce/',0,'product','',0),
(40,1,'2026-12-06 23:35:17','2026-12-06 22:35:17','<p>Indispensable pour vos trajets d\'hiver, ce kit se fixe sans outil sur le cintre et la tige de selle.</p>\n<ul><li>Lampe avant 400 lumens, lampe arrière 30 lumens</li><li>Batteries rechargeables par USB-C, jusqu\'à 6 heures d\'autonomie</li><li>Modes fixe et clignotant</li></ul>','Kit d\'éclairage USB avant et arrière','<p>Une lampe avant et un feu arrière rechargeables pour voir et être vu, de jour comme de nuit.</p>','publish','open','closed','','kit-declairage-usb-avant-et-arriere','','','2026-12-07 17:04:14','2026-12-07 16:04:14','',0,'http://localhost:8080/product/kit-declairage-usb-avant-et-arriere/',0,'product','',0),
(41,1,'2026-12-06 23:35:21','2026-12-06 22:35:21','<p>Ses deux poches latérales se posent à cheval sur le porte-bagages et équilibrent la charge.</p>\n<ul><li>Volume total de 24 litres, rabats à boucles</li><li>Toile enduite déperlante, housse de pluie fournie pour les averses bretonnes</li><li>Poches extérieures pour vos petits objets</li><li>Bandes réfléchissantes sur les côtés</li></ul>','Sacoche de porte-bagages double','<p>Une sacoche double de 24 litres en toile enduite pour transporter vos courses ou vos affaires à vélo.</p>','publish','open','closed','','sacoche-de-porte-bagages-double','','','2026-12-07 00:25:23','2026-12-06 23:25:23','',0,'http://localhost:8080/product/sacoche-de-porte-bagages-double/',0,'product','',0),
(42,1,'2026-12-06 23:35:25','2026-12-06 22:35:25','<p>Gonflez à la bonne pression : vous gagnerez en confort, en rendement et en sécurité. Idéale pour les fourches et amortisseurs à air.</p>\n<ul><li>Manomètre à aiguille jusqu\'à 20 bars</li><li>Flexible tressé et embout Schrader, adaptateur Presta fourni</li><li>Corps en aluminium, 210 g</li></ul>','Pompe haute pression avec manomètre','<p>Une pompe à main haute pression avec manomètre, pour régler précisément vos suspensions et vos pneus.</p>','publish','open','closed','','pompe-haute-pression-avec-manometre','','','2026-12-08 12:45:31','2026-12-08 11:45:31','',0,'http://localhost:8080/product/pompe-haute-pression-avec-manometre/',0,'product','',0),
(43,1,'2026-12-06 23:35:28','2026-12-06 22:35:28','<p>Idéal une fois par an ou avant la reprise, ce forfait remet votre vélo en état de rouler en toute sécurité.</p>\n<ul><li>Réglage des freins et du dérailleur</li><li>Contrôle des serrages et de la direction</li><li>Graissage de la chaîne et gonflage</li><li>Diagnostic écrit de l\'état des pièces d\'usure</li></ul>\n<p>Pièces non comprises.</p>','Forfait révision essentielle','<p>Le contrôle de base de votre vélo : freins, vitesses, pression et serrages.</p>','publish','open','closed','','forfait-revision-essentielle','','','2026-12-07 00:25:34','2026-12-06 23:25:34','',0,'http://localhost:8080/product/forfait-revision-essentielle/',0,'product','',0),
(44,1,'2026-12-06 23:35:33','2026-12-06 22:35:33','<p>Pour un vélo très utilisé ou qui a passé l\'hiver dehors, la révision complète lui redonne une seconde jeunesse.</p>\n<ul><li>Tout le contenu de la révision essentielle</li><li>Nettoyage et dégraissage de la transmission</li><li>Dévoilage des roues et réglage des moyeux</li><li>Contrôle et graissage du jeu de direction et du boîtier de pédalier</li></ul>\n<p>Pièces non comprises.</p>','Forfait révision complète','<p>Une révision en profondeur : démontage, nettoyage et réglages complets de votre vélo.</p>','publish','open','closed','','forfait-revision-complete','','','2026-12-07 00:25:40','2026-12-06 23:25:40','',0,'http://localhost:8080/product/forfait-revision-complete/',0,'product','',0),
(45,1,'2026-12-06 23:35:37','2026-12-06 22:35:37','<p>Le forfait couvre le remplacement de la chambre à air d\'une roue.</p>\n<ul><li>Démontage et remontage de la roue</li><li>Chambre à air neuve fournie</li><li>Contrôle du pneu et de la jante</li></ul>','Forfait réparation de crevaison','<p>La réparation d\'une crevaison sur une roue, avant ou arrière, chambre à air comprise.</p>','publish','open','closed','','forfait-reparation-de-crevaison','','','2026-12-07 00:25:45','2026-12-06 23:25:45','',0,'http://localhost:8080/product/forfait-reparation-de-crevaison/',0,'product','',0),
(46,1,'2026-12-06 23:51:52','2026-12-06 22:51:52','','bienvenue10','Bienvenue : -10 % dès 80 € d’achat','publish','closed','closed','','bienvenue10','','','2026-12-06 23:51:52','2026-12-06 22:51:52','',0,'http://localhost:8080/?post_type=shop_coupon&p=46',0,'shop_coupon','',0),
(47,0,'2026-12-06 23:51:58','2026-12-06 22:51:58','<!-- wp:paragraph -->\n<p><strong>Site de démonstration.</strong> Vilaine Cycles est une boutique fictive réalisée dans le cadre d’un projet pédagogique. La société, ses coordonnées et ses identifiants ci-dessous sont inventés : aucune commande n’est réellement expédiée ni débitée.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Éditeur du site</h2>\n<!-- /wp:heading -->\n\n<!-- wp:list -->\n<ul class=\"wp-block-list\"><!-- wp:list-item -->\n<li>Raison sociale : Vilaine Cycles SAS (société fictive)</li>\n<!-- /wp:list-item -->\n\n<!-- wp:list-item -->\n<li>Capital social : 10 000 € (fictif)</li>\n<!-- /wp:list-item -->\n\n<!-- wp:list-item -->\n<li>Siège social : 12 quai de la Vilaine, 35000 Rennes, France</li>\n<!-- /wp:list-item -->\n\n<!-- wp:list-item -->\n<li>SIRET : 000 000 000 00000 (FICTIF, non immatriculé)</li>\n<!-- /wp:list-item -->\n\n<!-- wp:list-item -->\n<li>RCS : Rennes 000 000 000 (FICTIF)</li>\n<!-- /wp:list-item -->\n\n<!-- wp:list-item -->\n<li>N° de TVA intracommunautaire : FR00 000000000 (FICTIF)</li>\n<!-- /wp:list-item -->\n\n<!-- wp:list-item -->\n<li>Téléphone : 02 00 00 00 00 (fictif)</li>\n<!-- /wp:list-item -->\n\n<!-- wp:list-item -->\n<li>E-mail : contact@vilaine-cycles.test</li>\n<!-- /wp:list-item -->\n\n<!-- wp:list-item -->\n<li>Directrice de la publication : Camille Le Goff, présidente (personne fictive)</li>\n<!-- /wp:list-item --></ul>\n<!-- /wp:list -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Hébergement</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>Hébergeur : Hébergeur Fictif SAS (société fictive), 1 rue de l’Exemple, 35000 Rennes, France, téléphone 02 00 00 00 01 (fictif). Pour la démonstration, le site fonctionne en réalité dans un environnement local (conteneurs Docker).</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Propriété intellectuelle</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>Les textes, la charte graphique et la structure du site sont la propriété de Vilaine Cycles. Les photographies proviennent des banques d’images libres Unsplash et Pexels ; leurs sources sont citées dans la documentation du projet. Toute reproduction sans autorisation est interdite.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Données personnelles et cookies</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>Le traitement de vos données personnelles et l’usage des cookies sont décrits dans notre <a href=\"/politique-de-confidentialite/\">politique de confidentialité</a>. Les conditions de vente figurent dans nos <a href=\"/conditions-generales-de-vente/\">conditions générales de vente</a>.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Nous contacter</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>Pour toute question sur le site, vous pouvez nous écrire à contact@vilaine-cycles.test ou par courrier au 12 quai de la Vilaine, 35000 Rennes.</p>\n<!-- /wp:paragraph -->\n','Mentions légales','','publish','closed','closed','','mentions-legales','','','2026-12-07 09:50:41','2026-12-07 08:50:41','',0,'http://localhost:8080/mentions-legales/',0,'page','',0),
(48,0,'2026-12-06 23:52:10','2026-12-06 22:52:10','<!-- wp:paragraph -->\n<p><strong>Site de démonstration.</strong> Vilaine Cycles est une boutique fictive réalisée dans le cadre d’un projet pédagogique : les présentes conditions sont un exemple et aucune vente n’est réellement conclue.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">1. Objet</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>Les présentes conditions générales de vente (CGV) régissent les ventes conclues sur ce site entre Vilaine Cycles SAS (société fictive), 12 quai de la Vilaine, 35000 Rennes, SIRET 000 000 000 00000 (FICTIF), e-mail contact@vilaine-cycles.test, et toute personne physique agissant en qualité de consommateur (« vous »). En validant votre commande, vous acceptez sans réserve les présentes CGV.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">2. Produits et prix</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>Les produits sont décrits avec la plus grande exactitude possible ; les photographies sont non contractuelles. Les prix sont indiqués en euros toutes taxes comprises (TVA française de 20 % incluse), hors frais de livraison. Les frais de livraison sont indiqués avant la validation de la commande. Vilaine Cycles se réserve le droit de modifier ses prix à tout moment ; le prix applicable est celui affiché au moment de votre commande.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">3. Commande</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>Vous sélectionnez vos produits, vérifiez le contenu de votre panier, choisissez le mode de livraison et le moyen de paiement, puis acceptez les présentes CGV en cochant la case prévue à cet effet avant de valider la commande. Un e-mail de confirmation récapitulant votre commande vous est ensuite adressé. BIENVENUE10 : −10 % dès 80 € d’achat TTC. Les codes ne peuvent pas être échangés contre des espèces.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">4. Paiement</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>Vous pouvez payer :</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:list -->\n<ul class=\"wp-block-list\"><!-- wp:list-item -->\n<li>par carte bancaire, via notre prestataire de paiement sécurisé Stripe : votre commande est prise en compte dès l’autorisation du paiement ;</li>\n<!-- /wp:list-item -->\n\n<!-- wp:list-item -->\n<li>par virement bancaire, en indiquant le numéro de commande en référence : votre commande est préparée et expédiée dès réception des fonds.</li>\n<!-- /wp:list-item --></ul>\n<!-- /wp:list -->\n\n<!-- wp:paragraph -->\n<p>Vilaine Cycles n’a jamais accès à vos données de carte bancaire.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">5. Livraison</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>Nous livrons en France métropolitaine (Corse comprise). Les frais de livraison, TTC, sont les suivants :</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:list -->\n<ul class=\"wp-block-list\"><!-- wp:list-item -->\n<li>Colissimo (48-72 h), à domicile : 6,90 € ;</li>\n<!-- /wp:list-item -->\n\n<!-- wp:list-item -->\n<li>Point relais (3-5 jours ouvrés) : 4,90 € ;</li>\n<!-- /wp:list-item -->\n\n<!-- wp:list-item -->\n<li>Colissimo offert (dès 50 €) : la livraison Colissimo (48-72 h) est gratuite dès 50 € d’achat TTC ; les modes payants restent proposés.</li>\n<!-- /wp:list-item --></ul>\n<!-- /wp:list -->\n\n<!-- wp:paragraph -->\n<p>Les délais indiqués dans le nom de chaque mode de livraison sont indicatifs. En tout état de cause, votre commande vous est livrée au plus tard 30 jours après sa conclusion (article L216-1 du Code de la consommation). À réception, nous vous invitons à vérifier l’état du colis et à signaler toute anomalie au transporteur et à contact@vilaine-cycles.test.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">6. Droit de rétractation</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>Conformément aux articles L221-18 et suivants du Code de la consommation, vous disposez d’un délai de 14 jours à compter de la réception de votre commande pour vous rétracter, sans avoir à motiver votre décision. Il vous suffit de nous en informer par une déclaration dénuée d’ambiguïté, par e-mail à contact@vilaine-cycles.test ou par courrier, en utilisant si vous le souhaitez le formulaire de rétractation figurant en annexe, puis de nous retourner les produits dans les 14 jours suivant cette information, dans leur état d’origine.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:paragraph -->\n<p>Les frais de retour sont à votre charge. À titre indicatif, un retour coûte environ 6,90 € pour un accessoire et environ 49 € pour un vélo par transporteur.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:paragraph -->\n<p>Nous vous remboursons la totalité des sommes versées, frais de livraison initiaux compris (sur la base du tarif le moins cher proposé), dans les 14 jours suivant votre demande ; ce remboursement peut être différé jusqu’à la réception des produits ou de la preuve de leur expédition, à la première de ces dates.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">7. Garanties légales</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>Tous nos produits bénéficient de la garantie légale de conformité (articles L217-3 et suivants du Code de la consommation), qui vous permet d’agir pendant 2 ans à compter de la délivrance du bien, et de la garantie des vices cachés (articles 1641 et suivants du Code civil), que vous pouvez mettre en œuvre dans les 2 ans à compter de la découverte du vice (article 1648 du Code civil). Pour les mettre en œuvre, contactez-nous à contact@vilaine-cycles.test.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:group {\"style\":{\"border\":{\"width\":\"1px\",\"style\":\"solid\"},\"spacing\":{\"padding\":{\"top\":\"1.5rem\",\"right\":\"1.5rem\",\"bottom\":\"1.5rem\",\"left\":\"1.5rem\"}}},\"layout\":{\"type\":\"constrained\"}} -->\n<div class=\"wp-block-group\" style=\"border-style:solid;border-width:1px;padding-top:1.5rem;padding-right:1.5rem;padding-bottom:1.5rem;padding-left:1.5rem\"><!-- wp:heading {\"level\":3} -->\n<h3 class=\"wp-block-heading\">Garantie légale de conformité (article D211-2 du Code de la consommation)</h3>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>Le consommateur dispose d’un délai de deux ans à compter de la délivrance du bien pour obtenir la mise en œuvre de la garantie légale de conformité en cas d’apparition d’un défaut de conformité. Durant ce délai, le consommateur n’est tenu d’établir que l’existence du défaut de conformité et non la date d’apparition de celui-ci.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:paragraph -->\n<p>Lorsque le contrat de vente du bien prévoit la fourniture d’un contenu numérique ou d’un service numérique de manière continue pendant une durée supérieure à deux ans, la garantie légale est applicable à ce contenu numérique ou ce service numérique tout au long de la période de fourniture prévue. Durant ce délai, le consommateur n’est tenu d’établir que l’existence du défaut de conformité affectant le contenu numérique ou le service numérique et non la date d’apparition de celui-ci.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:paragraph -->\n<p>La garantie légale de conformité emporte obligation pour le professionnel, le cas échéant, de fournir toutes les mises à jour nécessaires au maintien de la conformité du bien.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:paragraph -->\n<p>La garantie légale de conformité donne au consommateur droit à la réparation ou au remplacement du bien dans un délai de trente jours suivant sa demande, sans frais et sans inconvénient majeur pour lui.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:paragraph -->\n<p>Si le bien est réparé dans le cadre de la garantie légale de conformité, le consommateur bénéficie d’une extension de six mois de la garantie initiale.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:paragraph -->\n<p>Si le consommateur demande la réparation du bien, mais que le vendeur impose le remplacement, la garantie légale de conformité est renouvelée pour une période de deux ans à compter de la date de remplacement du bien.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:paragraph -->\n<p>Le consommateur peut obtenir une réduction du prix d’achat en conservant le bien ou mettre fin au contrat en se faisant rembourser intégralement contre restitution du bien, si :</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:list {\"ordered\":true} -->\n<ol class=\"wp-block-list\"><!-- wp:list-item -->\n<li>le professionnel refuse de réparer ou de remplacer le bien ;</li>\n<!-- /wp:list-item -->\n\n<!-- wp:list-item -->\n<li>la réparation ou le remplacement du bien intervient après un délai de trente jours ;</li>\n<!-- /wp:list-item -->\n\n<!-- wp:list-item -->\n<li>la réparation ou le remplacement du bien occasionne un inconvénient majeur pour le consommateur, notamment lorsque le consommateur supporte définitivement les frais de reprise ou d’enlèvement du bien non conforme, ou s’il supporte les frais d’installation du bien réparé ou de remplacement ;</li>\n<!-- /wp:list-item -->\n\n<!-- wp:list-item -->\n<li>la non-conformité du bien persiste en dépit de la tentative de mise en conformité du vendeur restée infructueuse.</li>\n<!-- /wp:list-item --></ol>\n<!-- /wp:list -->\n\n<!-- wp:paragraph -->\n<p>Le consommateur a également droit à une réduction du prix du bien ou à la résolution du contrat lorsque le défaut de conformité est si grave qu’il justifie que la réduction du prix ou la résolution du contrat soit immédiate. Le consommateur n’est alors pas tenu de demander la réparation ou le remplacement du bien au préalable.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:paragraph -->\n<p>Le consommateur n’a pas droit à la résolution de la vente si le défaut de conformité est mineur.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:paragraph -->\n<p>Toute période d’immobilisation du bien en vue de sa réparation ou de son remplacement suspend la garantie qui restait à courir jusqu’à la délivrance du bien remis en état.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:paragraph -->\n<p>Les droits mentionnés ci-dessus résultent de l’application des articles L. 217-1 à L. 217-32 du Code de la consommation.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:paragraph -->\n<p>Le vendeur qui fait obstacle de mauvaise foi à la mise en œuvre de la garantie légale de conformité encourt une amende civile d’un montant maximal de 300 000 euros, qui peut être porté jusqu’à 10 % du chiffre d’affaires moyen annuel (article L. 241-5 du Code de la consommation).</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:paragraph -->\n<p>Le consommateur bénéficie également de la garantie légale des vices cachés en application des articles 1641 à 1649 du Code civil, pour une durée de deux ans à compter de la découverte du défaut. Cette garantie donne droit à une réduction de prix si le bien est conservé ou à un remboursement intégral contre restitution du bien.</p>\n<!-- /wp:paragraph --></div>\n<!-- /wp:group -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">8. Données personnelles</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>Les données recueillies lors de votre commande sont traitées conformément à notre <a href=\"/politique-de-confidentialite/\">politique de confidentialité</a>.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">9. Réclamations et médiation</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>Pour toute réclamation, écrivez-nous à contact@vilaine-cycles.test. En cas de litige non résolu, vous pouvez recourir gratuitement au médiateur de la consommation dont nous relevons : Médiateur fictif de la consommation, mediation@mediateur-fictif.test.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">10. Droit applicable</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>Les présentes CGV sont soumises au droit français. À défaut de résolution amiable, le litige sera porté devant les juridictions compétentes dans les conditions prévues par la loi.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Annexe : formulaire de rétractation</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>Formulaire type figurant en annexe de l’article R221-1 du Code de la consommation. Veuillez compléter et renvoyer le présent formulaire uniquement si vous souhaitez vous rétracter du contrat.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:paragraph -->\n<p>À l’attention de Vilaine Cycles SAS (société fictive), 12 quai de la Vilaine, 35000 Rennes, contact@vilaine-cycles.test :</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:paragraph -->\n<p>Je/Nous (*) vous notifie/notifions (*) par la présente ma/notre (*) rétractation du contrat portant sur la vente du bien (*)/pour la prestation de services (*) ci-dessous :</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:list -->\n<ul class=\"wp-block-list\"><!-- wp:list-item -->\n<li>Commandé le (*)/reçu le (*) :</li>\n<!-- /wp:list-item -->\n\n<!-- wp:list-item -->\n<li>Nom du (des) consommateur(s) :</li>\n<!-- /wp:list-item -->\n\n<!-- wp:list-item -->\n<li>Adresse du (des) consommateur(s) :</li>\n<!-- /wp:list-item -->\n\n<!-- wp:list-item -->\n<li>Signature du (des) consommateur(s) (uniquement en cas de notification du présent formulaire sur papier) :</li>\n<!-- /wp:list-item -->\n\n<!-- wp:list-item -->\n<li>Date :</li>\n<!-- /wp:list-item --></ul>\n<!-- /wp:list -->\n\n<!-- wp:paragraph -->\n<p>(*) Rayez la mention inutile.</p>\n<!-- /wp:paragraph -->\n','Conditions générales de vente','','publish','closed','closed','','conditions-generales-de-vente','','','2026-12-07 09:51:03','2026-12-07 08:51:03','',0,'http://localhost:8080/conditions-generales-de-vente/',0,'page','',0),
(49,0,'2026-12-06 23:52:27','2026-12-06 22:52:27','<!-- wp:paragraph -->\n<p><strong>Site de démonstration.</strong> Vilaine Cycles est une boutique fictive réalisée dans le cadre d’un projet pédagogique. N’y saisissez aucune donnée réelle : utilisez des informations fictives.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Responsable du traitement</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>Vilaine Cycles SAS (société fictive), 12 quai de la Vilaine, 35000 Rennes, SIRET 000 000 000 00000 (FICTIF). Pour toute question sur vos données, vous pouvez écrire à notre référent données personnelles : donnees@vilaine-cycles.test.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Données que nous collectons</h2>\n<!-- /wp:heading -->\n\n<!-- wp:list -->\n<ul class=\"wp-block-list\"><!-- wp:list-item -->\n<li>Lors d’une commande : nom, prénom, adresses de facturation et de livraison, e-mail, téléphone, contenu de la commande.</li>\n<!-- /wp:list-item -->\n\n<!-- wp:list-item -->\n<li>Lors de la création d’un compte : identifiant, e-mail et mot de passe (stocké chiffré).</li>\n<!-- /wp:list-item -->\n\n<!-- wp:list-item -->\n<li>Lors d’un paiement par carte : les données de carte sont saisies et traitées directement par notre prestataire Stripe ; nous n’y avons jamais accès.</li>\n<!-- /wp:list-item --></ul>\n<!-- /wp:list -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Finalités et bases légales</h2>\n<!-- /wp:heading -->\n\n<!-- wp:list -->\n<ul class=\"wp-block-list\"><!-- wp:list-item -->\n<li>Traiter, livrer et facturer votre commande, gérer le service après-vente : exécution du contrat.</li>\n<!-- /wp:list-item -->\n\n<!-- wp:list-item -->\n<li>Gérer votre compte client : exécution du contrat.</li>\n<!-- /wp:list-item -->\n\n<!-- wp:list-item -->\n<li>Conserver les pièces comptables : obligation légale.</li>\n<!-- /wp:list-item -->\n\n<!-- wp:list-item -->\n<li>Prévenir la fraude au paiement : intérêt légitime.</li>\n<!-- /wp:list-item --></ul>\n<!-- /wp:list -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Destinataires</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>Vos données sont destinées à Vilaine Cycles et, pour ce qui les concerne, à nos prestataires : le prestataire de paiement (Stripe) et le transporteur chargé de votre livraison. Elles ne sont jamais vendues.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Durées de conservation</h2>\n<!-- /wp:heading -->\n\n<!-- wp:list -->\n<ul class=\"wp-block-list\"><!-- wp:list-item -->\n<li>Données de commande et factures : 10 ans (obligation comptable).</li>\n<!-- /wp:list-item -->\n\n<!-- wp:list-item -->\n<li>Compte client : jusqu’à sa suppression, ou 3 ans après votre dernière activité.</li>\n<!-- /wp:list-item --></ul>\n<!-- /wp:list -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Cookies</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>Le site utilise uniquement les cookies nécessaires à son fonctionnement (panier, session, connexion à votre compte) et, lors d’un paiement par carte, les cookies de sécurité de Stripe destinés à prévenir la fraude. Ces cookies ne nécessitent pas votre consentement. Aucun cookie publicitaire ni de mesure d’audience n’est déposé.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Vos droits</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>Vous disposez d’un droit d’accès, de rectification, d’effacement, de limitation, d’opposition et de portabilité de vos données. Pour les exercer, écrivez à donnees@vilaine-cycles.test ou au 12 quai de la Vilaine, 35000 Rennes. Si vous estimez, après nous avoir contactés, que vos droits ne sont pas respectés, vous pouvez adresser une réclamation à la CNIL (www.cnil.fr).</p>\n<!-- /wp:paragraph -->\n','Politique de confidentialité','','inherit','closed','closed','','3-revision-v1','','','2026-12-06 23:52:27','2026-12-06 22:52:27','',3,'http://localhost:8080/?p=49',0,'revision','',0),
(50,0,'2026-12-06 23:52:33','2026-12-06 22:52:33','<!-- wp:woocommerce/checkout -->\n<div class=\"wp-block-woocommerce-checkout alignwide wc-block-checkout is-loading\"><!-- wp:woocommerce/checkout-fields-block -->\n<div class=\"wp-block-woocommerce-checkout-fields-block\"><!-- wp:woocommerce/checkout-express-payment-block -->\n<div class=\"wp-block-woocommerce-checkout-express-payment-block\"></div>\n<!-- /wp:woocommerce/checkout-express-payment-block -->\n\n<!-- wp:woocommerce/checkout-contact-information-block -->\n<div class=\"wp-block-woocommerce-checkout-contact-information-block\"></div>\n<!-- /wp:woocommerce/checkout-contact-information-block -->\n\n<!-- wp:woocommerce/checkout-shipping-method-block -->\n<div class=\"wp-block-woocommerce-checkout-shipping-method-block\"></div>\n<!-- /wp:woocommerce/checkout-shipping-method-block -->\n\n<!-- wp:woocommerce/checkout-pickup-options-block -->\n<div class=\"wp-block-woocommerce-checkout-pickup-options-block\"></div>\n<!-- /wp:woocommerce/checkout-pickup-options-block -->\n\n<!-- wp:woocommerce/checkout-shipping-address-block -->\n<div class=\"wp-block-woocommerce-checkout-shipping-address-block\"></div>\n<!-- /wp:woocommerce/checkout-shipping-address-block -->\n\n<!-- wp:woocommerce/checkout-billing-address-block -->\n<div class=\"wp-block-woocommerce-checkout-billing-address-block\"></div>\n<!-- /wp:woocommerce/checkout-billing-address-block -->\n\n<!-- wp:woocommerce/checkout-shipping-methods-block -->\n<div class=\"wp-block-woocommerce-checkout-shipping-methods-block\"></div>\n<!-- /wp:woocommerce/checkout-shipping-methods-block -->\n\n<!-- wp:woocommerce/checkout-payment-block -->\n<div class=\"wp-block-woocommerce-checkout-payment-block\"></div>\n<!-- /wp:woocommerce/checkout-payment-block -->\n\n<!-- wp:woocommerce/checkout-additional-information-block -->\n<div class=\"wp-block-woocommerce-checkout-additional-information-block\"></div>\n<!-- /wp:woocommerce/checkout-additional-information-block -->\n\n<!-- wp:woocommerce/checkout-order-note-block -->\n<div class=\"wp-block-woocommerce-checkout-order-note-block\"></div>\n<!-- /wp:woocommerce/checkout-order-note-block -->\n\n<!-- wp:woocommerce/checkout-terms-block {\"checkbox\":true} -->\n<div class=\"wp-block-woocommerce-checkout-terms-block\"></div>\n<!-- /wp:woocommerce/checkout-terms-block -->\n\n<!-- wp:woocommerce/checkout-actions-block -->\n<div class=\"wp-block-woocommerce-checkout-actions-block\"></div>\n<!-- /wp:woocommerce/checkout-actions-block --></div>\n<!-- /wp:woocommerce/checkout-fields-block -->\n\n<!-- wp:woocommerce/checkout-totals-block -->\n<div class=\"wp-block-woocommerce-checkout-totals-block\"><!-- wp:woocommerce/checkout-order-summary-block -->\n<div class=\"wp-block-woocommerce-checkout-order-summary-block\"><!-- wp:woocommerce/checkout-order-summary-cart-items-block -->\n<div class=\"wp-block-woocommerce-checkout-order-summary-cart-items-block\"></div>\n<!-- /wp:woocommerce/checkout-order-summary-cart-items-block -->\n\n<!-- wp:woocommerce/checkout-order-summary-coupon-form-block -->\n<div class=\"wp-block-woocommerce-checkout-order-summary-coupon-form-block\"></div>\n<!-- /wp:woocommerce/checkout-order-summary-coupon-form-block -->\n\n<!-- wp:woocommerce/checkout-order-summary-subtotal-block -->\n<div class=\"wp-block-woocommerce-checkout-order-summary-subtotal-block\"></div>\n<!-- /wp:woocommerce/checkout-order-summary-subtotal-block -->\n\n<!-- wp:woocommerce/checkout-order-summary-fee-block -->\n<div class=\"wp-block-woocommerce-checkout-order-summary-fee-block\"></div>\n<!-- /wp:woocommerce/checkout-order-summary-fee-block -->\n\n<!-- wp:woocommerce/checkout-order-summary-discount-block -->\n<div class=\"wp-block-woocommerce-checkout-order-summary-discount-block\"></div>\n<!-- /wp:woocommerce/checkout-order-summary-discount-block -->\n\n<!-- wp:woocommerce/checkout-order-summary-shipping-block -->\n<div class=\"wp-block-woocommerce-checkout-order-summary-shipping-block\"></div>\n<!-- /wp:woocommerce/checkout-order-summary-shipping-block -->\n\n<!-- wp:woocommerce/checkout-order-summary-taxes-block -->\n<div class=\"wp-block-woocommerce-checkout-order-summary-taxes-block\"></div>\n<!-- /wp:woocommerce/checkout-order-summary-taxes-block --></div>\n<!-- /wp:woocommerce/checkout-order-summary-block --></div>\n<!-- /wp:woocommerce/checkout-totals-block --></div>\n<!-- /wp:woocommerce/checkout -->','Checkout','','inherit','closed','closed','','7-revision-v1','','','2026-12-06 23:52:33','2026-12-06 22:52:33','',7,'http://localhost:8080/?p=50',0,'revision','',0),
(51,0,'2026-12-06 23:58:57','2026-12-06 22:58:57','<!-- wp:paragraph -->\n<p><strong>Site de démonstration.</strong> Vilaine Cycles est une boutique fictive réalisée dans le cadre d’un projet pédagogique. La société, ses coordonnées et ses identifiants ci-dessous sont inventés : aucune commande n’est réellement expédiée ni débitée.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Éditeur du site</h2>\n<!-- /wp:heading -->\n\n<!-- wp:list -->\n<ul class=\"wp-block-list\"><!-- wp:list-item -->\n<li>Raison sociale : Vilaine Cycles SAS (société fictive)</li>\n<!-- /wp:list-item -->\n\n<!-- wp:list-item -->\n<li>Capital social : 10 000 € (fictif)</li>\n<!-- /wp:list-item -->\n\n<!-- wp:list-item -->\n<li>Siège social : 12 quai de la Vilaine, 35000 Rennes, France</li>\n<!-- /wp:list-item -->\n\n<!-- wp:list-item -->\n<li>SIRET : 000 000 000 00000 (FICTIF, non immatriculé)</li>\n<!-- /wp:list-item -->\n\n<!-- wp:list-item -->\n<li>RCS : Rennes 000 000 000 (FICTIF)</li>\n<!-- /wp:list-item -->\n\n<!-- wp:list-item -->\n<li>N° de TVA intracommunautaire : FR00 000000000 (FICTIF)</li>\n<!-- /wp:list-item -->\n\n<!-- wp:list-item -->\n<li>Téléphone : 02 00 00 00 00 (fictif)</li>\n<!-- /wp:list-item -->\n\n<!-- wp:list-item -->\n<li>E-mail : contact@vilaine-cycles.test</li>\n<!-- /wp:list-item -->\n\n<!-- wp:list-item -->\n<li>Directrice de la publication : Camille Le Goff, présidente (personne fictive)</li>\n<!-- /wp:list-item --></ul>\n<!-- /wp:list -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Hébergement</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>Le site est hébergé dans un environnement de démonstration local (conteneurs Docker), sans hébergeur public. En cas de mise en ligne, le nom, l’adresse et le téléphone de l’hébergeur seraient indiqués ici.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Propriété intellectuelle</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>Les textes, la charte graphique et la structure du site sont la propriété de Vilaine Cycles. Les photographies proviennent des banques d’images libres Unsplash et Pexels ; leurs sources sont citées dans la documentation du projet. Toute reproduction sans autorisation est interdite.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Données personnelles et cookies</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>Le traitement de vos données personnelles et l’usage des cookies sont décrits dans notre <a href=\"/politique-de-confidentialite/\">politique de confidentialité</a>. Les conditions de vente figurent dans nos <a href=\"/conditions-generales-de-vente/\">conditions générales de vente</a>.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Nous contacter</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>Pour toute question sur le site, vous pouvez nous écrire à contact@vilaine-cycles.test ou par courrier au 12 quai de la Vilaine, 35000 Rennes.</p>\n<!-- /wp:paragraph -->\n','Mentions légales','','inherit','closed','closed','','47-revision-v1','','','2026-12-06 23:58:57','2026-12-06 22:58:57','',47,'http://localhost:8080/?p=51',0,'revision','',0),
(52,0,'2026-12-06 23:59:10','2026-12-06 22:59:10','<!-- wp:paragraph -->\n<p><strong>Site de démonstration.</strong> Vilaine Cycles est une boutique fictive réalisée dans le cadre d’un projet pédagogique : les présentes conditions sont un exemple et aucune vente n’est réellement conclue.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">1. Objet</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>Les présentes conditions générales de vente (CGV) régissent les ventes conclues sur ce site entre Vilaine Cycles SAS (société fictive), 12 quai de la Vilaine, 35000 Rennes, SIRET 000 000 000 00000 (FICTIF), e-mail contact@vilaine-cycles.test, et toute personne physique agissant en qualité de consommateur (« vous »). En validant votre commande, vous acceptez sans réserve les présentes CGV.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">2. Produits et prix</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>Les produits sont décrits avec la plus grande exactitude possible ; les photographies sont non contractuelles. Les prix sont indiqués en euros toutes taxes comprises (TVA française de 20 % incluse), hors frais de livraison. Les frais de livraison sont indiqués avant la validation de la commande. Vilaine Cycles se réserve le droit de modifier ses prix à tout moment ; le prix applicable est celui affiché au moment de votre commande.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">3. Commande</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>Vous sélectionnez vos produits, vérifiez le contenu de votre panier, choisissez le mode de livraison et le moyen de paiement, puis acceptez les présentes CGV en cochant la case prévue à cet effet avant de valider la commande. Un e-mail de confirmation récapitulant votre commande vous est ensuite adressé. Les codes de réduction s’appliquent selon les conditions affichées avec chaque code (montant minimum d’achat notamment) et ne sont pas cumulables avec un remboursement en espèces.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">4. Paiement</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>Vous pouvez payer :</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:list -->\n<ul class=\"wp-block-list\"><!-- wp:list-item -->\n<li>par carte bancaire, via notre prestataire de paiement sécurisé Stripe : votre commande est prise en compte dès l’autorisation du paiement ;</li>\n<!-- /wp:list-item -->\n\n<!-- wp:list-item -->\n<li>par virement bancaire, en indiquant le numéro de commande en référence : votre commande est préparée et expédiée dès réception des fonds.</li>\n<!-- /wp:list-item --></ul>\n<!-- /wp:list -->\n\n<!-- wp:paragraph -->\n<p>Vilaine Cycles n’a jamais accès à vos données de carte bancaire.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">5. Livraison</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>Nous livrons en France métropolitaine (Corse comprise). Les frais de livraison, TTC, sont les suivants :</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:list -->\n<ul class=\"wp-block-list\"><!-- wp:list-item -->\n<li>Colissimo à domicile : 6,90 € ;</li>\n<!-- /wp:list-item -->\n\n<!-- wp:list-item -->\n<li>Point relais : 4,90 € ;</li>\n<!-- /wp:list-item -->\n\n<!-- wp:list-item -->\n<li>Livraison gratuite dès 50 € d’achat TTC.</li>\n<!-- /wp:list-item --></ul>\n<!-- /wp:list -->\n\n<!-- wp:paragraph -->\n<p>Le délai de livraison indicatif vous est communiqué lors de la commande. À réception, nous vous invitons à vérifier l’état du colis et à signaler toute anomalie au transporteur et à contact@vilaine-cycles.test.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">6. Droit de rétractation</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>Conformément aux articles L221-18 et suivants du Code de la consommation, vous disposez d’un délai de 14 jours à compter de la réception de votre commande pour vous rétracter, sans avoir à motiver votre décision. Il vous suffit de nous en informer par e-mail à contact@vilaine-cycles.test ou par courrier, puis de nous retourner les produits dans les 14 jours suivant cette information, à vos frais, dans leur état d’origine. Nous vous remboursons la totalité des sommes versées, frais de livraison initiaux compris (sur la base du tarif le moins cher proposé), dans les 14 jours suivant votre demande, sous réserve de la réception des produits.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">7. Garanties légales</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>Tous nos produits bénéficient de la garantie légale de conformité (articles L217-3 et suivants du Code de la consommation), qui vous permet d’agir pendant 2 ans à compter de la délivrance du bien, et de la garantie des vices cachés (articles 1641 et suivants du Code civil). Pour la mettre en œuvre, contactez-nous à contact@vilaine-cycles.test.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">8. Données personnelles</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>Les données recueillies lors de votre commande sont traitées conformément à notre <a href=\"/politique-de-confidentialite/\">politique de confidentialité</a>.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">9. Réclamations et médiation</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>Pour toute réclamation, écrivez-nous à contact@vilaine-cycles.test. En cas de litige non résolu, vous pouvez recourir gratuitement au médiateur de la consommation dont nous relevons : Médiateur fictif de la consommation, mediation@mediateur-fictif.test. Vous pouvez également utiliser la plateforme européenne de règlement en ligne des litiges.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">10. Droit applicable</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>Les présentes CGV sont soumises au droit français. À défaut de résolution amiable, le litige sera porté devant les juridictions compétentes dans les conditions prévues par la loi.</p>\n<!-- /wp:paragraph -->\n','Conditions générales de vente','','inherit','closed','closed','','48-revision-v1','','','2026-12-06 23:59:10','2026-12-06 22:59:10','',48,'http://localhost:8080/?p=52',0,'revision','',0),
(53,0,'2026-12-07 00:02:30','2026-12-06 23:02:30','','Vélo de ville noir avec panier en osier, garé contre un mur de briques rouges','','inherit','open','closed','','velo-de-ville-noir-avec-panier-en-osier-gare-contre-un-mur-de-briques-rouges-2','','','2026-12-07 00:02:30','2026-12-06 23:02:30','',0,'http://localhost:8080/wp-content/uploads/2026/12/velo-ville-1-1.jpg',0,'attachment','image/jpeg',0),
(54,0,'2026-12-07 00:02:33','2026-12-06 23:02:33','','Vélo de ville noir vu de l\'avant, panier en osier et pneus crème','','inherit','open','closed','','velo-de-ville-noir-vu-de-lavant-panier-en-osier-et-pneus-creme-2','','','2026-12-07 00:02:33','2026-12-06 23:02:33','',0,'http://localhost:8080/wp-content/uploads/2026/12/velo-ville-2-1.jpg',0,'attachment','image/jpeg',0),
(55,0,'2026-12-07 00:02:37','2026-12-06 23:02:37','','Moteur pédalier et batterie d\'un vélo à assistance électrique sur un chemin','','inherit','open','closed','','moteur-pedalier-et-batterie-dun-velo-a-assistance-electrique-sur-un-chemin','','','2026-12-07 00:02:37','2026-12-06 23:02:37','',0,'http://localhost:8080/wp-content/uploads/2026/12/vae-1-1.jpg',0,'attachment','image/jpeg',0),
(56,0,'2026-12-07 00:02:40','2026-12-06 23:02:40','','VTC bleu nuit garé près d\'un arceau, antivol orange sur le pédalier','','inherit','open','closed','','vtc-bleu-nuit-gare-pres-dun-arceau-antivol-orange-sur-le-pedalier-2','','','2026-12-07 00:02:40','2026-12-06 23:02:40','',0,'http://localhost:8080/wp-content/uploads/2026/12/vtc-1-1.jpg',0,'attachment','image/jpeg',0),
(57,0,'2026-12-07 00:02:43','2026-12-06 23:02:43','','Cycliste sur un chemin forestier en gravier','','inherit','open','closed','','cycliste-sur-un-chemin-forestier-en-gravier-2','','','2026-12-07 00:02:43','2026-12-06 23:02:43','',0,'http://localhost:8080/wp-content/uploads/2026/12/vtc-2-1.jpg',0,'attachment','image/jpeg',0),
(58,0,'2026-12-07 00:02:46','2026-12-06 23:02:46','','Vélo de route noir aux jantes hautes sur fond sombre','','inherit','open','closed','','velo-de-route-noir-aux-jantes-hautes-sur-fond-sombre-2','','','2026-12-07 00:02:46','2026-12-06 23:02:46','',0,'http://localhost:8080/wp-content/uploads/2026/12/route-1-1.jpg',0,'attachment','image/jpeg',0),
(59,0,'2026-12-07 00:02:49','2026-12-06 23:02:49','','Cycliste en vélo de route dans un virage au pied d\'une falaise','','inherit','open','closed','','cycliste-en-velo-de-route-dans-un-virage-au-pied-dune-falaise-2','','','2026-12-07 00:02:49','2026-12-06 23:02:49','',0,'http://localhost:8080/wp-content/uploads/2026/12/route-2-1.jpg',0,'attachment','image/jpeg',0),
(60,0,'2026-12-07 00:02:52','2026-12-06 23:02:52','','Vélo d\'enfant rose avec panier en osier et roues stabilisatrices','','inherit','open','closed','','velo-denfant-rose-avec-panier-en-osier-et-roues-stabilisatrices','','','2026-12-07 00:02:52','2026-12-06 23:02:52','',0,'http://localhost:8080/wp-content/uploads/2026/12/velo-enfant-1-1.jpg',0,'attachment','image/jpeg',0),
(61,0,'2026-12-07 00:02:57','2026-12-06 23:02:57','','Casque de vélo rouge accroché au cadre d\'un vélo','','inherit','open','closed','','casque-de-velo-rouge-accroche-au-cadre-dun-velo','','','2026-12-07 00:02:57','2026-12-06 23:02:57','',0,'http://localhost:8080/wp-content/uploads/2026/12/casque-1-1.jpg',0,'attachment','image/jpeg',0),
(62,0,'2026-12-07 00:03:00','2026-12-06 23:03:00','','Antivol en U à code fermé sur un arceau rouge, sol enneigé','','inherit','open','closed','','antivol-en-u-a-code-ferme-sur-un-arceau-rouge-sol-enneige','','','2026-12-07 00:03:00','2026-12-06 23:03:00','',0,'http://localhost:8080/wp-content/uploads/2026/12/antivol-1-1.jpg',0,'attachment','image/jpeg',0),
(63,0,'2026-12-07 00:03:03','2026-12-06 23:03:03','','Lampe avant de vélo fixée au centre du cintre','','inherit','open','closed','','lampe-avant-de-velo-fixee-au-centre-du-cintre-2','','','2026-12-07 00:03:03','2026-12-06 23:03:03','',0,'http://localhost:8080/wp-content/uploads/2026/12/eclairage-1-1.jpg',0,'attachment','image/jpeg',0),
(64,0,'2026-12-07 00:03:06','2026-12-06 23:03:06','','Sacoche double marron fixée sur le porte-bagages arrière d\'un vélo','','inherit','open','closed','','sacoche-double-marron-fixee-sur-le-porte-bagages-arriere-dun-velo','','','2026-12-07 00:03:06','2026-12-06 23:03:06','',0,'http://localhost:8080/wp-content/uploads/2026/12/sacoche-1-1.jpg',0,'attachment','image/jpeg',0),
(65,0,'2026-12-07 00:03:09','2026-12-06 23:03:09','','Pompe haute pression avec manomètre tenue en main','','inherit','open','closed','','pompe-haute-pression-avec-manometre-tenue-en-main-2','','','2026-12-07 00:03:09','2026-12-06 23:03:09','',0,'http://localhost:8080/wp-content/uploads/2026/12/pompe-1-1.jpg',0,'attachment','image/jpeg',0),
(66,0,'2026-12-07 00:03:12','2026-12-06 23:03:12','','Mécanicien qui règle un vélo devant un panneau d\'outils','','inherit','open','closed','','mecanicien-qui-regle-un-velo-devant-un-panneau-doutils-2','','','2026-12-07 00:03:12','2026-12-06 23:03:12','',0,'http://localhost:8080/wp-content/uploads/2026/12/atelier-revision-essentielle-1-1.jpg',0,'attachment','image/jpeg',0),
(67,0,'2026-12-07 00:03:15','2026-12-06 23:03:15','','Établi d\'atelier vélo avec outils rangés au mur','','inherit','open','closed','','etabli-datelier-velo-avec-outils-ranges-au-mur-2','','','2026-12-07 00:03:15','2026-12-06 23:03:15','',0,'http://localhost:8080/wp-content/uploads/2026/12/atelier-revision-complete-1-1.jpg',0,'attachment','image/jpeg',0),
(68,0,'2026-12-07 00:03:18','2026-12-06 23:03:18','','Mécanicien qui démonte un pneu de vélo','','inherit','open','closed','','mecanicien-qui-demonte-un-pneu-de-velo-2','','','2026-12-07 00:03:18','2026-12-06 23:03:18','',0,'http://localhost:8080/wp-content/uploads/2026/12/atelier-crevaison-1-1.jpg',0,'attachment','image/jpeg',0),
(69,0,'2026-12-07 09:30:03','2026-12-07 08:30:03','<!-- wp:paragraph -->\n<p><strong>Site de démonstration.</strong> Vilaine Cycles est une boutique fictive réalisée dans le cadre d’un projet pédagogique. La société, ses coordonnées et ses identifiants ci-dessous sont inventés : aucune commande n’est réellement expédiée ni débitée.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Éditeur du site</h2>\n<!-- /wp:heading -->\n\n<!-- wp:list -->\n<ul class=\"wp-block-list\"><!-- wp:list-item -->\n<li>Raison sociale : Vilaine Cycles SAS (société fictive)</li>\n<!-- /wp:list-item -->\n\n<!-- wp:list-item -->\n<li>Capital social : 10 000 € (fictif)</li>\n<!-- /wp:list-item -->\n\n<!-- wp:list-item -->\n<li>Siège social : 12 quai de la Vilaine, 35000 Rennes, France</li>\n<!-- /wp:list-item -->\n\n<!-- wp:list-item -->\n<li>SIRET : 000 000 000 00000 (FICTIF, non immatriculé)</li>\n<!-- /wp:list-item -->\n\n<!-- wp:list-item -->\n<li>RCS : Rennes 000 000 000 (FICTIF)</li>\n<!-- /wp:list-item -->\n\n<!-- wp:list-item -->\n<li>N° de TVA intracommunautaire : FR00 000000000 (FICTIF)</li>\n<!-- /wp:list-item -->\n\n<!-- wp:list-item -->\n<li>Téléphone : 02 00 00 00 00 (fictif)</li>\n<!-- /wp:list-item -->\n\n<!-- wp:list-item -->\n<li>E-mail : contact@vilaine-cycles.test</li>\n<!-- /wp:list-item -->\n\n<!-- wp:list-item -->\n<li>Directrice de la publication : Camille Le Goff, présidente (personne fictive)</li>\n<!-- /wp:list-item --></ul>\n<!-- /wp:list -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Hébergement</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>Hébergeur : Hébergeur Fictif SAS (société fictive), 1 rue de l’Exemple, 35000 Rennes, France, téléphone 02 00 00 00 01 (fictif). Pour la démonstration, le site fonctionne en réalité dans un environnement local (conteneurs Docker).</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Propriété intellectuelle</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>Les textes, la charte graphique et la structure du site sont la propriété de Vilaine Cycles. Les photographies proviennent des banques d’images libres Unsplash et Pexels ; leurs sources sont citées dans la documentation du projet. Toute reproduction sans autorisation est interdite.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Données personnelles et cookies</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>Le traitement de vos données personnelles et l’usage des cookies sont décrits dans notre <a href=\"/politique-de-confidentialite/\">politique de confidentialité</a>. Les conditions de vente figurent dans nos <a href=\"/conditions-generales-de-vente/\">conditions générales de vente</a>.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Nous contacter</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>Pour toute question sur le site, vous pouvez nous écrire à contact@vilaine-cycles.test ou par courrier au 12 quai de la Vilaine, 35000 Rennes.</p>\n<!-- /wp:paragraph -->\n','Mentions légales','','inherit','closed','closed','','47-revision-v1','','','2026-12-07 09:30:03','2026-12-07 08:30:03','',47,'http://localhost:8080/?p=69',0,'revision','',0),
(70,0,'2026-12-07 09:30:24','2026-12-07 08:30:24','<!-- wp:paragraph -->\n<p><strong>Site de démonstration.</strong> Vilaine Cycles est une boutique fictive réalisée dans le cadre d’un projet pédagogique : les présentes conditions sont un exemple et aucune vente n’est réellement conclue.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">1. Objet</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>Les présentes conditions générales de vente (CGV) régissent les ventes conclues sur ce site entre Vilaine Cycles SAS (société fictive), 12 quai de la Vilaine, 35000 Rennes, SIRET 000 000 000 00000 (FICTIF), e-mail contact@vilaine-cycles.test, et toute personne physique agissant en qualité de consommateur (« vous »). En validant votre commande, vous acceptez sans réserve les présentes CGV.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">2. Produits et prix</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>Les produits sont décrits avec la plus grande exactitude possible ; les photographies sont non contractuelles. Les prix sont indiqués en euros toutes taxes comprises (TVA française de 20 % incluse), hors frais de livraison. Les frais de livraison sont indiqués avant la validation de la commande. Vilaine Cycles se réserve le droit de modifier ses prix à tout moment ; le prix applicable est celui affiché au moment de votre commande.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">3. Commande</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>Vous sélectionnez vos produits, vérifiez le contenu de votre panier, choisissez le mode de livraison et le moyen de paiement, puis acceptez les présentes CGV en cochant la case prévue à cet effet avant de valider la commande. Un e-mail de confirmation récapitulant votre commande vous est ensuite adressé. BIENVENUE10 : −10 % dès 80 € d’achat TTC. Les codes ne peuvent pas être échangés contre des espèces.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">4. Paiement</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>Vous pouvez payer :</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:list -->\n<ul class=\"wp-block-list\"><!-- wp:list-item -->\n<li>par carte bancaire, via notre prestataire de paiement sécurisé Stripe : votre commande est prise en compte dès l’autorisation du paiement ;</li>\n<!-- /wp:list-item -->\n\n<!-- wp:list-item -->\n<li>par virement bancaire, en indiquant le numéro de commande en référence : votre commande est préparée et expédiée dès réception des fonds.</li>\n<!-- /wp:list-item --></ul>\n<!-- /wp:list -->\n\n<!-- wp:paragraph -->\n<p>Vilaine Cycles n’a jamais accès à vos données de carte bancaire.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">5. Livraison</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>Nous livrons en France métropolitaine (Corse comprise). Les frais de livraison, TTC, sont les suivants :</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:list -->\n<ul class=\"wp-block-list\"><!-- wp:list-item -->\n<li>Colissimo (48-72 h), à domicile : 6,90 € ;</li>\n<!-- /wp:list-item -->\n\n<!-- wp:list-item -->\n<li>Point relais (3-5 jours ouvrés) : 4,90 € ;</li>\n<!-- /wp:list-item -->\n\n<!-- wp:list-item -->\n<li>Colissimo offert (dès 50 €) : la livraison Colissimo (48-72 h) est gratuite dès 50 € d’achat TTC ; les modes payants restent proposés.</li>\n<!-- /wp:list-item --></ul>\n<!-- /wp:list -->\n\n<!-- wp:paragraph -->\n<p>Les délais indiqués dans le nom de chaque mode de livraison sont indicatifs. En tout état de cause, votre commande vous est livrée au plus tard 30 jours après sa conclusion (article L216-1 du Code de la consommation). À réception, nous vous invitons à vérifier l’état du colis et à signaler toute anomalie au transporteur et à contact@vilaine-cycles.test.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">6. Droit de rétractation</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>Conformément aux articles L221-18 et suivants du Code de la consommation, vous disposez d’un délai de 14 jours à compter de la réception de votre commande pour vous rétracter, sans avoir à motiver votre décision. Il vous suffit de nous en informer par une déclaration dénuée d’ambiguïté, par e-mail à contact@vilaine-cycles.test ou par courrier, en utilisant si vous le souhaitez le formulaire de rétractation figurant en annexe, puis de nous retourner les produits dans les 14 jours suivant cette information, dans leur état d’origine.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:paragraph -->\n<p>Les frais de retour sont à votre charge. À titre indicatif, un retour coûte environ 6,90 € pour un accessoire et environ 49 € pour un vélo par transporteur.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:paragraph -->\n<p>Nous vous remboursons la totalité des sommes versées, frais de livraison initiaux compris (sur la base du tarif le moins cher proposé), dans les 14 jours suivant votre demande ; ce remboursement peut être différé jusqu’à la réception des produits ou de la preuve de leur expédition, à la première de ces dates.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">7. Garanties légales</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>Tous nos produits bénéficient de la garantie légale de conformité (articles L217-3 et suivants du Code de la consommation), qui vous permet d’agir pendant 2 ans à compter de la délivrance du bien, et de la garantie des vices cachés (articles 1641 et suivants du Code civil), que vous pouvez mettre en œuvre dans les 2 ans à compter de la découverte du vice (article 1648 du Code civil). Pour les mettre en œuvre, contactez-nous à contact@vilaine-cycles.test.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:group {\"style\":{\"border\":{\"width\":\"1px\",\"style\":\"solid\"},\"spacing\":{\"padding\":{\"top\":\"1.5rem\",\"right\":\"1.5rem\",\"bottom\":\"1.5rem\",\"left\":\"1.5rem\"}}},\"layout\":{\"type\":\"constrained\"}} -->\n<div class=\"wp-block-group\" style=\"border-style:solid;border-width:1px;padding-top:1.5rem;padding-right:1.5rem;padding-bottom:1.5rem;padding-left:1.5rem\"><!-- wp:heading {\"level\":3} -->\n<h3 class=\"wp-block-heading\">Garantie légale de conformité (article D211-2 du Code de la consommation)</h3>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>Le consommateur dispose d’un délai de deux ans à compter de la délivrance du bien pour obtenir la mise en œuvre de la garantie légale de conformité en cas d’apparition d’un défaut de conformité. Durant ce délai, le consommateur n’est tenu d’établir que l’existence du défaut de conformité et non la date d’apparition de celui-ci.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:paragraph -->\n<p>Lorsque le contrat de vente du bien prévoit la fourniture d’un contenu numérique ou d’un service numérique de manière continue pendant une durée supérieure à deux ans, la garantie légale est applicable à ce contenu numérique ou ce service numérique tout au long de la période de fourniture prévue. Durant ce délai, le consommateur n’est tenu d’établir que l’existence du défaut de conformité affectant le contenu numérique ou le service numérique et non la date d’apparition de celui-ci.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:paragraph -->\n<p>La garantie légale de conformité emporte obligation pour le professionnel, le cas échéant, de fournir toutes les mises à jour nécessaires au maintien de la conformité du bien.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:paragraph -->\n<p>La garantie légale de conformité donne au consommateur droit à la réparation ou au remplacement du bien dans un délai de trente jours suivant sa demande, sans frais et sans inconvénient majeur pour lui.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:paragraph -->\n<p>Si le bien est réparé dans le cadre de la garantie légale de conformité, le consommateur bénéficie d’une extension de six mois de la garantie initiale.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:paragraph -->\n<p>Si le consommateur demande la réparation du bien, mais que le vendeur impose le remplacement, la garantie légale de conformité est renouvelée pour une période de deux ans à compter de la date de remplacement du bien.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:paragraph -->\n<p>Le consommateur peut obtenir une réduction du prix d’achat en conservant le bien ou mettre fin au contrat en se faisant rembourser intégralement contre restitution du bien, si :</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:list {\"ordered\":true} -->\n<ol class=\"wp-block-list\"><!-- wp:list-item -->\n<li>le professionnel refuse de réparer ou de remplacer le bien ;</li>\n<!-- /wp:list-item -->\n\n<!-- wp:list-item -->\n<li>la réparation ou le remplacement du bien intervient après un délai de trente jours ;</li>\n<!-- /wp:list-item -->\n\n<!-- wp:list-item -->\n<li>la réparation ou le remplacement du bien occasionne un inconvénient majeur pour le consommateur, notamment lorsque le consommateur supporte définitivement les frais de reprise ou d’enlèvement du bien non conforme, ou s’il supporte les frais d’installation du bien réparé ou de remplacement ;</li>\n<!-- /wp:list-item -->\n\n<!-- wp:list-item -->\n<li>la non-conformité du bien persiste en dépit de la tentative de mise en conformité du vendeur restée infructueuse.</li>\n<!-- /wp:list-item --></ol>\n<!-- /wp:list -->\n\n<!-- wp:paragraph -->\n<p>Le consommateur a également droit à une réduction du prix du bien ou à la résolution du contrat lorsque le défaut de conformité est si grave qu’il justifie que la réduction du prix ou la résolution du contrat soit immédiate. Le consommateur n’est alors pas tenu de demander la réparation ou le remplacement du bien au préalable.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:paragraph -->\n<p>Le consommateur n’a pas droit à la résolution de la vente si le défaut de conformité est mineur.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:paragraph -->\n<p>Toute période d’immobilisation du bien en vue de sa réparation ou de son remplacement suspend la garantie qui restait à courir jusqu’à la délivrance du bien remis en état.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:paragraph -->\n<p>Les droits mentionnés ci-dessus résultent de l’application des articles L. 217-1 à L. 217-32 du Code de la consommation.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:paragraph -->\n<p>Le vendeur qui fait obstacle de mauvaise foi à la mise en œuvre de la garantie légale de conformité encourt une amende civile d’un montant maximal de 300 000 euros, qui peut être porté jusqu’à 10 % du chiffre d’affaires moyen annuel (article L. 241-5 du Code de la consommation).</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:paragraph -->\n<p>Le consommateur bénéficie également de la garantie légale des vices cachés en application des articles 1641 à 1649 du Code civil, pour une durée de deux ans à compter de la découverte du défaut. Cette garantie donne droit à une réduction de prix si le bien est conservé ou à un remboursement intégral contre restitution du bien.</p>\n<!-- /wp:paragraph --></div>\n<!-- /wp:group -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">8. Données personnelles</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>Les données recueillies lors de votre commande sont traitées conformément à notre <a href=\"/politique-de-confidentialite/\">politique de confidentialité</a>.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">9. Réclamations et médiation</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>Pour toute réclamation, écrivez-nous à contact@vilaine-cycles.test. En cas de litige non résolu, vous pouvez recourir gratuitement au médiateur de la consommation dont nous relevons : Médiateur fictif de la consommation, mediation@mediateur-fictif.test.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">10. Droit applicable</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>Les présentes CGV sont soumises au droit français. À défaut de résolution amiable, le litige sera porté devant les juridictions compétentes dans les conditions prévues par la loi.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Annexe : formulaire de rétractation</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>Formulaire type figurant en annexe de l’article R221-1 du Code de la consommation. Veuillez compléter et renvoyer le présent formulaire uniquement si vous souhaitez vous rétracter du contrat.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:paragraph -->\n<p>À l’attention de Vilaine Cycles SAS (société fictive), 12 quai de la Vilaine, 35000 Rennes, contact@vilaine-cycles.test :</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:paragraph -->\n<p>Je/Nous (*) vous notifie/notifions (*) par la présente ma/notre (*) rétractation du contrat portant sur la vente du bien (*)/pour la prestation de services (*) ci-dessous :</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:list -->\n<ul class=\"wp-block-list\"><!-- wp:list-item -->\n<li>Commandé le (*)/reçu le (*) :</li>\n<!-- /wp:list-item -->\n\n<!-- wp:list-item -->\n<li>Nom du (des) consommateur(s) :</li>\n<!-- /wp:list-item -->\n\n<!-- wp:list-item -->\n<li>Adresse du (des) consommateur(s) :</li>\n<!-- /wp:list-item -->\n\n<!-- wp:list-item -->\n<li>Signature du (des) consommateur(s) (uniquement en cas de notification du présent formulaire sur papier) :</li>\n<!-- /wp:list-item -->\n\n<!-- wp:list-item -->\n<li>Date :</li>\n<!-- /wp:list-item --></ul>\n<!-- /wp:list -->\n\n<!-- wp:paragraph -->\n<p>(*) Rayez la mention inutile.</p>\n<!-- /wp:paragraph -->\n','Conditions générales de vente','','inherit','closed','closed','','48-revision-v1','','','2026-12-07 09:30:24','2026-12-07 08:30:24','',48,'http://localhost:8080/?p=70',0,'revision','',0),
(71,0,'2026-12-07 09:30:49','2026-12-07 08:30:49','<!-- wp:paragraph -->\n<p><strong>Site de démonstration.</strong> Vilaine Cycles est une boutique fictive réalisée dans le cadre d’un projet pédagogique. N’y saisissez aucune donnée réelle : utilisez des informations fictives.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Responsable du traitement</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>Vilaine Cycles SAS (société fictive), 12 quai de la Vilaine, 35000 Rennes, SIRET 000 000 000 00000 (FICTIF). Pour toute question sur vos données, vous pouvez écrire à notre référent données personnelles : donnees@vilaine-cycles.test.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Données que nous collectons</h2>\n<!-- /wp:heading -->\n\n<!-- wp:list -->\n<ul class=\"wp-block-list\"><!-- wp:list-item -->\n<li>Lors d’une commande : nom, prénom, adresses de facturation et de livraison, e-mail, téléphone, contenu de la commande.</li>\n<!-- /wp:list-item -->\n\n<!-- wp:list-item -->\n<li>Lors de la création d’un compte : identifiant, e-mail et mot de passe (stocké chiffré).</li>\n<!-- /wp:list-item -->\n\n<!-- wp:list-item -->\n<li>Lors d’un paiement par carte : les données de carte sont saisies et traitées directement par notre prestataire Stripe ; nous n’y avons jamais accès.</li>\n<!-- /wp:list-item --></ul>\n<!-- /wp:list -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Finalités et bases légales</h2>\n<!-- /wp:heading -->\n\n<!-- wp:list -->\n<ul class=\"wp-block-list\"><!-- wp:list-item -->\n<li>Traiter, livrer et facturer votre commande, gérer le service après-vente : exécution du contrat.</li>\n<!-- /wp:list-item -->\n\n<!-- wp:list-item -->\n<li>Gérer votre compte client : exécution du contrat.</li>\n<!-- /wp:list-item -->\n\n<!-- wp:list-item -->\n<li>Conserver les pièces comptables : obligation légale.</li>\n<!-- /wp:list-item -->\n\n<!-- wp:list-item -->\n<li>Prévenir la fraude au paiement : intérêt légitime.</li>\n<!-- /wp:list-item --></ul>\n<!-- /wp:list -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Destinataires</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>Vos données sont destinées à Vilaine Cycles et, pour ce qui les concerne, à nos prestataires : l’hébergeur du site (Hébergeur Fictif SAS (société fictive), 1 rue de l’Exemple, 35000 Rennes, France), le prestataire de paiement (Stripe) et le transporteur chargé de votre livraison. Elles ne sont jamais vendues.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:paragraph -->\n<p>Stripe peut traiter certaines données hors de l’Union européenne, notamment aux États-Unis. Ces transferts sont encadrés par le cadre de protection des données UE–États-Unis (Data Privacy Framework) et par les clauses contractuelles types de la Commission européenne.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Durées de conservation</h2>\n<!-- /wp:heading -->\n\n<!-- wp:list -->\n<ul class=\"wp-block-list\"><!-- wp:list-item -->\n<li>Données de commande et factures : 10 ans (obligation comptable).</li>\n<!-- /wp:list-item -->\n\n<!-- wp:list-item -->\n<li>Compte client : jusqu’à sa suppression, ou 3 ans (36 mois) après votre dernière activité.</li>\n<!-- /wp:list-item --></ul>\n<!-- /wp:list -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Cookies</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>Le site utilise uniquement les cookies nécessaires à son fonctionnement (panier, session, connexion à votre compte) et, lors d’un paiement par carte, les cookies de sécurité de Stripe destinés à prévenir la fraude. Ces cookies ne nécessitent pas votre consentement. Aucun cookie publicitaire ni de mesure d’audience n’est déposé.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Vos droits</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>Vous disposez d’un droit d’accès, de rectification, d’effacement, de limitation, d’opposition et de portabilité de vos données. Pour les exercer, écrivez à donnees@vilaine-cycles.test ou au 12 quai de la Vilaine, 35000 Rennes. Si vous estimez, après nous avoir contactés, que vos droits ne sont pas respectés, vous pouvez adresser une réclamation à la CNIL (www.cnil.fr).</p>\n<!-- /wp:paragraph -->\n','Politique de confidentialité','','inherit','closed','closed','','3-revision-v1','','','2026-12-07 09:30:49','2026-12-07 08:30:49','',3,'http://localhost:8080/?p=71',0,'revision','',0),
(72,0,'2026-12-07 09:31:05','2026-12-07 08:31:05','<!-- wp:woocommerce/checkout -->\n<div class=\"wp-block-woocommerce-checkout alignwide wc-block-checkout is-loading\"><!-- wp:woocommerce/checkout-fields-block -->\n<div class=\"wp-block-woocommerce-checkout-fields-block\"><!-- wp:woocommerce/checkout-express-payment-block -->\n<div class=\"wp-block-woocommerce-checkout-express-payment-block\"></div>\n<!-- /wp:woocommerce/checkout-express-payment-block -->\n\n<!-- wp:woocommerce/checkout-contact-information-block -->\n<div class=\"wp-block-woocommerce-checkout-contact-information-block\"></div>\n<!-- /wp:woocommerce/checkout-contact-information-block -->\n\n<!-- wp:woocommerce/checkout-shipping-method-block -->\n<div class=\"wp-block-woocommerce-checkout-shipping-method-block\"></div>\n<!-- /wp:woocommerce/checkout-shipping-method-block -->\n\n<!-- wp:woocommerce/checkout-pickup-options-block -->\n<div class=\"wp-block-woocommerce-checkout-pickup-options-block\"></div>\n<!-- /wp:woocommerce/checkout-pickup-options-block -->\n\n<!-- wp:woocommerce/checkout-shipping-address-block -->\n<div class=\"wp-block-woocommerce-checkout-shipping-address-block\"></div>\n<!-- /wp:woocommerce/checkout-shipping-address-block -->\n\n<!-- wp:woocommerce/checkout-billing-address-block -->\n<div class=\"wp-block-woocommerce-checkout-billing-address-block\"></div>\n<!-- /wp:woocommerce/checkout-billing-address-block -->\n\n<!-- wp:woocommerce/checkout-shipping-methods-block -->\n<div class=\"wp-block-woocommerce-checkout-shipping-methods-block\"></div>\n<!-- /wp:woocommerce/checkout-shipping-methods-block -->\n\n<!-- wp:woocommerce/checkout-payment-block -->\n<div class=\"wp-block-woocommerce-checkout-payment-block\"></div>\n<!-- /wp:woocommerce/checkout-payment-block -->\n\n<!-- wp:woocommerce/checkout-additional-information-block -->\n<div class=\"wp-block-woocommerce-checkout-additional-information-block\"></div>\n<!-- /wp:woocommerce/checkout-additional-information-block -->\n\n<!-- wp:woocommerce/checkout-order-note-block -->\n<div class=\"wp-block-woocommerce-checkout-order-note-block\"></div>\n<!-- /wp:woocommerce/checkout-order-note-block -->\n\n<!-- wp:woocommerce/checkout-terms-block {\"checkbox\":true,\"text\":\"J’ai lu et j’accepte les \\u003ca href=\\u0022/conditions-generales-de-vente/\\u0022\\u003econditions générales de vente\\u003c/a\\u003e. Vos données sont traitées selon notre \\u003ca href=\\u0022/politique-de-confidentialite/\\u0022\\u003epolitique de confidentialité\\u003c/a\\u003e.\"} -->\n<div class=\"wp-block-woocommerce-checkout-terms-block\"></div>\n<!-- /wp:woocommerce/checkout-terms-block -->\n\n<!-- wp:woocommerce/checkout-actions-block -->\n<div class=\"wp-block-woocommerce-checkout-actions-block\"></div>\n<!-- /wp:woocommerce/checkout-actions-block --></div>\n<!-- /wp:woocommerce/checkout-fields-block -->\n\n<!-- wp:woocommerce/checkout-totals-block -->\n<div class=\"wp-block-woocommerce-checkout-totals-block\"><!-- wp:woocommerce/checkout-order-summary-block -->\n<div class=\"wp-block-woocommerce-checkout-order-summary-block\"><!-- wp:woocommerce/checkout-order-summary-cart-items-block -->\n<div class=\"wp-block-woocommerce-checkout-order-summary-cart-items-block\"></div>\n<!-- /wp:woocommerce/checkout-order-summary-cart-items-block -->\n\n<!-- wp:woocommerce/checkout-order-summary-coupon-form-block -->\n<div class=\"wp-block-woocommerce-checkout-order-summary-coupon-form-block\"></div>\n<!-- /wp:woocommerce/checkout-order-summary-coupon-form-block -->\n\n<!-- wp:woocommerce/checkout-order-summary-subtotal-block -->\n<div class=\"wp-block-woocommerce-checkout-order-summary-subtotal-block\"></div>\n<!-- /wp:woocommerce/checkout-order-summary-subtotal-block -->\n\n<!-- wp:woocommerce/checkout-order-summary-fee-block -->\n<div class=\"wp-block-woocommerce-checkout-order-summary-fee-block\"></div>\n<!-- /wp:woocommerce/checkout-order-summary-fee-block -->\n\n<!-- wp:woocommerce/checkout-order-summary-discount-block -->\n<div class=\"wp-block-woocommerce-checkout-order-summary-discount-block\"></div>\n<!-- /wp:woocommerce/checkout-order-summary-discount-block -->\n\n<!-- wp:woocommerce/checkout-order-summary-shipping-block -->\n<div class=\"wp-block-woocommerce-checkout-order-summary-shipping-block\"></div>\n<!-- /wp:woocommerce/checkout-order-summary-shipping-block -->\n\n<!-- wp:woocommerce/checkout-order-summary-taxes-block -->\n<div class=\"wp-block-woocommerce-checkout-order-summary-taxes-block\"></div>\n<!-- /wp:woocommerce/checkout-order-summary-taxes-block --></div>\n<!-- /wp:woocommerce/checkout-order-summary-block --></div>\n<!-- /wp:woocommerce/checkout-totals-block --></div>\n<!-- /wp:woocommerce/checkout -->','Checkout','','inherit','closed','closed','','7-revision-v1','','','2026-12-07 09:31:05','2026-12-07 08:31:05','',7,'http://localhost:8080/?p=72',0,'revision','',0),
(73,0,'2026-12-07 09:53:58','2026-12-07 08:53:58','','','','draft','closed','closed','','','','','2026-12-07 09:53:58','2026-12-07 08:53:58','',0,'http://localhost:8080/?post_type=shop_order_placehold&p=73',0,'shop_order_placehold','',5),
(74,0,'2026-12-07 09:55:34','2026-12-07 08:55:34','','','','draft','closed','closed','','','','','2026-12-07 09:55:34','2026-12-07 08:55:34','',0,'http://localhost:8080/?post_type=shop_order_placehold&p=74',0,'shop_order_placehold','',5),
(75,0,'2026-12-07 09:55:46','2026-12-07 08:55:46','','','','draft','closed','closed','','','','','2026-12-07 09:55:46','2026-12-07 08:55:46','',0,'http://localhost:8080/?post_type=shop_order_placehold&p=75',0,'shop_order_placehold','',5),
(76,0,'2026-12-07 15:09:57','2026-12-07 14:09:57','','','','draft','closed','closed','','','','','2026-12-07 15:09:57','2026-12-07 14:09:57','',0,'http://localhost:8080/?post_type=shop_order_placehold&p=76',0,'shop_order_placehold','',5),
(77,0,'2026-12-07 15:32:21','2026-12-07 14:32:21','','Boutique','','inherit','closed','closed','','5-revision-v1','','','2026-12-07 15:32:21','2026-12-07 14:32:21','',5,'http://localhost:8080/?p=77',0,'revision','',0),
(78,0,'2026-12-07 15:32:21','2026-12-07 14:32:21','<!-- wp:woocommerce/cart -->\n<div class=\"wp-block-woocommerce-cart alignwide is-loading\"><!-- wp:woocommerce/filled-cart-block -->\n<div class=\"wp-block-woocommerce-filled-cart-block\"><!-- wp:woocommerce/cart-items-block -->\n<div class=\"wp-block-woocommerce-cart-items-block\"><!-- wp:woocommerce/cart-line-items-block -->\n<div class=\"wp-block-woocommerce-cart-line-items-block\"></div>\n<!-- /wp:woocommerce/cart-line-items-block -->\n\n<!-- wp:woocommerce/product-collection {\"queryId\":0,\"query\":{\"perPage\":3,\"pages\":1,\"offset\":0,\"postType\":\"product\",\"order\":\"asc\",\"orderBy\":\"title\",\"search\":\"\",\"exclude\":[],\"inherit\":false,\"taxQuery\":{},\"isProductCollectionBlock\":true,\"featured\":false,\"woocommerceOnSale\":false,\"woocommerceStockStatus\":[\"instock\",\"outofstock\",\"onbackorder\"],\"woocommerceAttributes\":[],\"woocommerceHandPickedProducts\":[],\"filterable\":false,\"relatedBy\":{\"categories\":true,\"tags\":true}},\"tagName\":\"div\",\"displayLayout\":{\"type\":\"flex\",\"columns\":3,\"shrinkColumns\":true},\"dimensions\":{\"widthType\":\"fill\"},\"collection\":\"woocommerce/product-collection/cross-sells\",\"hideControls\":[\"filterable\"],\"queryContextIncludes\":[\"collection\"]} -->\n<div class=\"wp-block-woocommerce-product-collection\"><!-- wp:pattern {\"slug\":\"woocommerce/cart-cross-sells-message\"} /-->\n\n<!-- wp:woocommerce/product-template -->\n<!-- wp:woocommerce/product-image {\"showSaleBadge\":false,\"imageSizing\":\"thumbnail\"} -->\n<!-- wp:woocommerce/product-sale-badge {\"align\":\"right\"} /-->\n<!-- /wp:woocommerce/product-image -->\n\n<!-- wp:post-title {\"textAlign\":\"center\",\"isLink\":true,\"style\":{\"spacing\":{\"margin\":{\"bottom\":\"0.75rem\",\"top\":\"0\"}},\"typography\":{\"lineHeight\":\"1.4\"}},\"fontSize\":\"medium\",\"__woocommerceNamespace\":\"woocommerce/product-collection/product-title\"} /-->\n\n<!-- wp:woocommerce/product-price {\"textAlign\":\"center\",\"fontSize\":\"small\"} /-->\n\n<!-- wp:woocommerce/product-button {\"textAlign\":\"center\",\"fontSize\":\"small\"} /-->\n<!-- /wp:woocommerce/product-template --></div>\n<!-- /wp:woocommerce/product-collection --></div>\n\n<!-- /wp:woocommerce/cart-items-block -->\n\n<!-- wp:woocommerce/cart-totals-block -->\n<div class=\"wp-block-woocommerce-cart-totals-block\"><!-- wp:woocommerce/cart-order-summary-block -->\n<div class=\"wp-block-woocommerce-cart-order-summary-block\"><!-- wp:woocommerce/cart-order-summary-heading-block -->\n<div class=\"wp-block-woocommerce-cart-order-summary-heading-block\"></div>\n<!-- /wp:woocommerce/cart-order-summary-heading-block -->\n\n<!-- wp:woocommerce/cart-order-summary-coupon-form-block -->\n<div class=\"wp-block-woocommerce-cart-order-summary-coupon-form-block\"></div>\n<!-- /wp:woocommerce/cart-order-summary-coupon-form-block -->\n\n<!-- wp:woocommerce/cart-order-summary-subtotal-block -->\n<div class=\"wp-block-woocommerce-cart-order-summary-subtotal-block\"></div>\n<!-- /wp:woocommerce/cart-order-summary-subtotal-block -->\n\n<!-- wp:woocommerce/cart-order-summary-fee-block -->\n<div class=\"wp-block-woocommerce-cart-order-summary-fee-block\"></div>\n<!-- /wp:woocommerce/cart-order-summary-fee-block -->\n\n<!-- wp:woocommerce/cart-order-summary-discount-block -->\n<div class=\"wp-block-woocommerce-cart-order-summary-discount-block\"></div>\n<!-- /wp:woocommerce/cart-order-summary-discount-block -->\n\n<!-- wp:woocommerce/cart-order-summary-shipping-block -->\n<div class=\"wp-block-woocommerce-cart-order-summary-shipping-block\"></div>\n<!-- /wp:woocommerce/cart-order-summary-shipping-block -->\n\n<!-- wp:woocommerce/cart-order-summary-taxes-block -->\n<div class=\"wp-block-woocommerce-cart-order-summary-taxes-block\"></div>\n<!-- /wp:woocommerce/cart-order-summary-taxes-block --></div>\n<!-- /wp:woocommerce/cart-order-summary-block -->\n\n<!-- wp:woocommerce/cart-express-payment-block -->\n<div class=\"wp-block-woocommerce-cart-express-payment-block\"></div>\n<!-- /wp:woocommerce/cart-express-payment-block -->\n\n<!-- wp:woocommerce/proceed-to-checkout-block -->\n<div class=\"wp-block-woocommerce-proceed-to-checkout-block\"></div>\n<!-- /wp:woocommerce/proceed-to-checkout-block -->\n\n<!-- wp:woocommerce/cart-accepted-payment-methods-block -->\n<div class=\"wp-block-woocommerce-cart-accepted-payment-methods-block\"></div>\n<!-- /wp:woocommerce/cart-accepted-payment-methods-block --></div>\n<!-- /wp:woocommerce/cart-totals-block --></div>\n<!-- /wp:woocommerce/filled-cart-block -->\n\n<!-- wp:woocommerce/empty-cart-block -->\n<div class=\"wp-block-woocommerce-empty-cart-block\"><!-- wp:pattern {\"slug\":\"woocommerce/cart-empty-message\"} /-->\n\n<!-- wp:spacer {\"height\":\"40px\"} -->\n<div style=\"height:40px\" aria-hidden=\"true\" class=\"wp-block-spacer\"></div>\n<!-- /wp:spacer -->\n\n<!-- wp:pattern {\"slug\":\"woocommerce/cart-new-in-store-message\"} /-->\n\n<!-- wp:woocommerce/product-new {\"columns\":4,\"rows\":1} /--></div>\n<!-- /wp:woocommerce/empty-cart-block --></div>\n<!-- /wp:woocommerce/cart -->','Panier','','inherit','closed','closed','','6-revision-v1','','','2026-12-07 15:32:21','2026-12-07 14:32:21','',6,'http://localhost:8080/?p=78',0,'revision','',0),
(79,0,'2026-12-07 15:32:21','2026-12-07 14:32:21','<!-- wp:woocommerce/checkout -->\n<div class=\"wp-block-woocommerce-checkout alignwide wc-block-checkout is-loading\"><!-- wp:woocommerce/checkout-fields-block -->\n<div class=\"wp-block-woocommerce-checkout-fields-block\"><!-- wp:woocommerce/checkout-express-payment-block -->\n<div class=\"wp-block-woocommerce-checkout-express-payment-block\"></div>\n<!-- /wp:woocommerce/checkout-express-payment-block -->\n\n<!-- wp:woocommerce/checkout-contact-information-block -->\n<div class=\"wp-block-woocommerce-checkout-contact-information-block\"></div>\n<!-- /wp:woocommerce/checkout-contact-information-block -->\n\n<!-- wp:woocommerce/checkout-shipping-method-block -->\n<div class=\"wp-block-woocommerce-checkout-shipping-method-block\"></div>\n<!-- /wp:woocommerce/checkout-shipping-method-block -->\n\n<!-- wp:woocommerce/checkout-pickup-options-block -->\n<div class=\"wp-block-woocommerce-checkout-pickup-options-block\"></div>\n<!-- /wp:woocommerce/checkout-pickup-options-block -->\n\n<!-- wp:woocommerce/checkout-shipping-address-block -->\n<div class=\"wp-block-woocommerce-checkout-shipping-address-block\"></div>\n<!-- /wp:woocommerce/checkout-shipping-address-block -->\n\n<!-- wp:woocommerce/checkout-billing-address-block -->\n<div class=\"wp-block-woocommerce-checkout-billing-address-block\"></div>\n<!-- /wp:woocommerce/checkout-billing-address-block -->\n\n<!-- wp:woocommerce/checkout-shipping-methods-block -->\n<div class=\"wp-block-woocommerce-checkout-shipping-methods-block\"></div>\n<!-- /wp:woocommerce/checkout-shipping-methods-block -->\n\n<!-- wp:woocommerce/checkout-payment-block -->\n<div class=\"wp-block-woocommerce-checkout-payment-block\"></div>\n<!-- /wp:woocommerce/checkout-payment-block -->\n\n<!-- wp:woocommerce/checkout-additional-information-block -->\n<div class=\"wp-block-woocommerce-checkout-additional-information-block\"></div>\n<!-- /wp:woocommerce/checkout-additional-information-block -->\n\n<!-- wp:woocommerce/checkout-order-note-block -->\n<div class=\"wp-block-woocommerce-checkout-order-note-block\"></div>\n<!-- /wp:woocommerce/checkout-order-note-block -->\n\n<!-- wp:woocommerce/checkout-terms-block {\"checkbox\":true,\"text\":\"J’ai lu et j’accepte les \\u003ca href=\\u0022/conditions-generales-de-vente/\\u0022\\u003econditions générales de vente\\u003c/a\\u003e. Vos données sont traitées selon notre \\u003ca href=\\u0022/politique-de-confidentialite/\\u0022\\u003epolitique de confidentialité\\u003c/a\\u003e.\"} -->\n<div class=\"wp-block-woocommerce-checkout-terms-block\"></div>\n<!-- /wp:woocommerce/checkout-terms-block -->\n\n<!-- wp:woocommerce/checkout-actions-block -->\n<div class=\"wp-block-woocommerce-checkout-actions-block\"></div>\n<!-- /wp:woocommerce/checkout-actions-block --></div>\n<!-- /wp:woocommerce/checkout-fields-block -->\n\n<!-- wp:woocommerce/checkout-totals-block -->\n<div class=\"wp-block-woocommerce-checkout-totals-block\"><!-- wp:woocommerce/checkout-order-summary-block -->\n<div class=\"wp-block-woocommerce-checkout-order-summary-block\"><!-- wp:woocommerce/checkout-order-summary-cart-items-block -->\n<div class=\"wp-block-woocommerce-checkout-order-summary-cart-items-block\"></div>\n<!-- /wp:woocommerce/checkout-order-summary-cart-items-block -->\n\n<!-- wp:woocommerce/checkout-order-summary-coupon-form-block -->\n<div class=\"wp-block-woocommerce-checkout-order-summary-coupon-form-block\"></div>\n<!-- /wp:woocommerce/checkout-order-summary-coupon-form-block -->\n\n<!-- wp:woocommerce/checkout-order-summary-subtotal-block -->\n<div class=\"wp-block-woocommerce-checkout-order-summary-subtotal-block\"></div>\n<!-- /wp:woocommerce/checkout-order-summary-subtotal-block -->\n\n<!-- wp:woocommerce/checkout-order-summary-fee-block -->\n<div class=\"wp-block-woocommerce-checkout-order-summary-fee-block\"></div>\n<!-- /wp:woocommerce/checkout-order-summary-fee-block -->\n\n<!-- wp:woocommerce/checkout-order-summary-discount-block -->\n<div class=\"wp-block-woocommerce-checkout-order-summary-discount-block\"></div>\n<!-- /wp:woocommerce/checkout-order-summary-discount-block -->\n\n<!-- wp:woocommerce/checkout-order-summary-shipping-block -->\n<div class=\"wp-block-woocommerce-checkout-order-summary-shipping-block\"></div>\n<!-- /wp:woocommerce/checkout-order-summary-shipping-block -->\n\n<!-- wp:woocommerce/checkout-order-summary-taxes-block -->\n<div class=\"wp-block-woocommerce-checkout-order-summary-taxes-block\"></div>\n<!-- /wp:woocommerce/checkout-order-summary-taxes-block --></div>\n<!-- /wp:woocommerce/checkout-order-summary-block --></div>\n<!-- /wp:woocommerce/checkout-totals-block --></div>\n<!-- /wp:woocommerce/checkout -->','Commande','','inherit','closed','closed','','7-revision-v1','','','2026-12-07 15:32:21','2026-12-07 14:32:21','',7,'http://localhost:8080/?p=79',0,'revision','',0),
(80,0,'2026-12-07 15:32:21','2026-12-07 14:32:21','<!-- wp:shortcode -->[woocommerce_my_account]<!-- /wp:shortcode -->','Mon compte','','inherit','closed','closed','','8-revision-v1','','','2026-12-07 15:32:21','2026-12-07 14:32:21','',8,'http://localhost:8080/?p=80',0,'revision','',0),
(81,0,'2026-12-07 15:32:31','2026-12-07 14:32:31','<!-- wp:paragraph -->\n<p>This is an example page. It\'s different from a blog post because it will stay in one place and will show up in your site navigation (in most themes). Most people start with an About page that introduces them to potential site visitors. It might say something like this:</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:quote -->\n<blockquote class=\"wp-block-quote\">\n<!-- wp:paragraph -->\n<p>Hi there! I\'m a bike messenger by day, aspiring actor by night, and this is my website. I live in Los Angeles, have a great dog named Jack, and I like pi&#241;a coladas. (And gettin\' caught in the rain.)</p>\n<!-- /wp:paragraph -->\n</blockquote>\n<!-- /wp:quote -->\n\n<!-- wp:paragraph -->\n<p>...or something like this:</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:quote -->\n<blockquote class=\"wp-block-quote\">\n<!-- wp:paragraph -->\n<p>The XYZ Doohickey Company was founded in 1971, and has been providing quality doohickeys to the public ever since. Located in Gotham City, XYZ employs over 2,000 people and does all kinds of awesome things for the Gotham community.</p>\n<!-- /wp:paragraph -->\n</blockquote>\n<!-- /wp:quote -->\n\n<!-- wp:paragraph -->\n<p>As a new WordPress user, you should go to <a href=\"http://localhost:8080/wp-admin/\">your dashboard</a> to delete this page and create new pages for your content. Have fun!</p>\n<!-- /wp:paragraph -->','Sample Page','','inherit','closed','closed','','2-revision-v1','','','2026-12-07 15:32:31','2026-12-07 14:32:31','',2,'http://localhost:8080/?p=81',0,'revision','',0),
(82,0,'2026-12-07 15:32:38','2026-12-07 14:32:38','<!-- wp:paragraph -->\n<p>Welcome to WordPress. This is your first post. Edit or delete it, then start writing!</p>\n<!-- /wp:paragraph -->','Hello world!','','inherit','closed','closed','','1-revision-v1','','','2026-12-07 15:32:38','2026-12-07 14:32:38','',1,'http://localhost:8080/?p=82',0,'revision','',0),
(83,0,'2026-12-07 15:32:48','2026-12-07 14:32:48','<!-- wp:paragraph -->\n<p>Au 12 quai de la Vilaine, notre atelier entretient et répare la plupart des vélos : vélos de ville, vélos à assistance électrique, vélos de route et VTT. Que votre vélo ait besoin d’un simple réglage ou d’une remise en état complète, nos mécaniciens prennent le temps de vous expliquer ce qu’ils font.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Des forfaits clairs</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>Nos interventions courantes sont proposées sous forme de forfaits : révision essentielle, révision complète et réparation de crevaison. Le contenu et le tarif de chaque forfait sont présentés sur cette page et dans la rubrique Atelier de la boutique. Les pièces d’usure à remplacer ne sont pas comprises dans les forfaits de révision.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Comment se passe un dépôt</h2>\n<!-- /wp:heading -->\n\n<!-- wp:list {\"ordered\":true} -->\n<ol class=\"wp-block-list\"><!-- wp:list-item -->\n<li><strong>Choisissez votre forfait</strong> en ligne, dans la rubrique Atelier de la boutique, ou directement au magasin.</li>\n<!-- /wp:list-item -->\n\n<!-- wp:list-item -->\n<li><strong>Déposez votre vélo</strong> au magasin aux horaires d’ouverture, avec votre numéro de commande si vous avez acheté votre forfait en ligne.</li>\n<!-- /wp:list-item -->\n\n<!-- wp:list-item -->\n<li><strong>Faisons le point ensemble</strong> : le mécanicien examine votre vélo avec vous et note vos remarques. Si une pièce doit être remplacée, nous vous le signalons avant d’intervenir.</li>\n<!-- /wp:list-item -->\n\n<!-- wp:list-item -->\n<li><strong>Nous intervenons</strong> sur votre vélo et vous prévenons dès qu’il est prêt.</li>\n<!-- /wp:list-item -->\n\n<!-- wp:list-item -->\n<li><strong>Récupérez votre vélo</strong> au magasin : nous vous expliquons ce qui a été fait et ce qu’il faudra surveiller.</li>\n<!-- /wp:list-item --></ol>\n<!-- /wp:list -->\n\n<!-- wp:paragraph -->\n<p>Une question avant de venir ? Retrouvez notre adresse, nos horaires et nos coordonnées sur la page <a href=\"/le-magasin/\">Le magasin</a>.</p>\n<!-- /wp:paragraph -->\n','L’atelier','','publish','closed','closed','','atelier','','','2026-12-07 17:11:42','2026-12-07 16:11:42','',0,'http://localhost:8080/atelier/',0,'page','',0),
(84,0,'2026-12-07 15:32:54','2026-12-07 14:32:54','<!-- wp:paragraph -->\n<p>Vilaine Cycles vous accueille au bord de la Vilaine, à Rennes : vente de vélos et d’accessoires, atelier d’entretien et de réparation, et conseils pour trouver le vélo qui vous ressemble.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:paragraph -->\n<p><em>Site de démonstration : Vilaine Cycles est une boutique fictive. L’adresse, les horaires et les coordonnées ci-dessous sont donnés à titre d’exemple.</em></p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Adresse</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>Vilaine Cycles<br>12 quai de la Vilaine<br>35000 Rennes</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Horaires d’ouverture</h2>\n<!-- /wp:heading -->\n\n<!-- wp:list -->\n<ul class=\"wp-block-list\"><!-- wp:list-item -->\n<li>Du mardi au vendredi : 9 h 30 – 12 h 30 et 14 h – 19 h</li>\n<!-- /wp:list-item -->\n\n<!-- wp:list-item -->\n<li>Samedi : 9 h 30 – 18 h 30, sans interruption</li>\n<!-- /wp:list-item -->\n\n<!-- wp:list-item -->\n<li>Dimanche et lundi : fermé</li>\n<!-- /wp:list-item --></ul>\n<!-- /wp:list -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Nous contacter</h2>\n<!-- /wp:heading -->\n\n<!-- wp:list -->\n<ul class=\"wp-block-list\"><!-- wp:list-item -->\n<li>Téléphone : 02 00 00 00 00 (numéro fictif)</li>\n<!-- /wp:list-item -->\n\n<!-- wp:list-item -->\n<li>E-mail : <a href=\"mailto:contact@vilaine-cycles.test\">contact@vilaine-cycles.test</a></li>\n<!-- /wp:list-item --></ul>\n<!-- /wp:list -->\n\n<!-- wp:paragraph -->\n<p>Vous souhaitez faire entretenir votre vélo ? Découvrez le déroulé d’un dépôt sur la page <a href=\"/atelier/\">L’atelier</a>.</p>\n<!-- /wp:paragraph -->\n','Le magasin','','publish','closed','closed','','le-magasin','','','2026-12-07 17:12:00','2026-12-07 16:12:00','',0,'http://localhost:8080/le-magasin/',0,'page','',0),
(85,0,'2026-12-07 15:33:01','2026-12-07 14:33:01','<!-- wp:paragraph -->\n<p>Cette page résume nos conditions de livraison et de retour. Le détail figure dans nos <a href=\"/conditions-generales-de-vente/\">conditions générales de vente</a> (articles 5 et 6), qui font foi.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Où livrons-nous ?</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>Nous livrons en France métropolitaine (Corse comprise).</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Modes et frais de livraison</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>Les frais de livraison sont indiqués toutes taxes comprises et affichés avant la validation de votre commande :</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:list -->\n<ul class=\"wp-block-list\"><!-- wp:list-item -->\n<li>Colissimo (48-72 h), à domicile : 6,90 € ;</li>\n<!-- /wp:list-item -->\n\n<!-- wp:list-item -->\n<li>Point relais (3-5 jours ouvrés) : 4,90 € ;</li>\n<!-- /wp:list-item -->\n\n<!-- wp:list-item -->\n<li>Colissimo offert (dès 50 €) : la livraison Colissimo (48-72 h) est gratuite dès 50 € d’achat TTC ; les modes payants restent proposés.</li>\n<!-- /wp:list-item --></ul>\n<!-- /wp:list -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Délais</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>Les délais indiqués dans le nom de chaque mode de livraison sont indicatifs. En tout état de cause, votre commande vous est livrée au plus tard 30 jours après sa conclusion (article L216-1 du Code de la consommation). Si vous payez par virement bancaire, votre commande est préparée et expédiée dès réception des fonds.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:paragraph -->\n<p>À réception, nous vous invitons à vérifier l’état du colis et à signaler toute anomalie au transporteur et à contact@vilaine-cycles.test.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Retours et droit de rétractation</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>Vous disposez d’un délai de 14 jours à compter de la réception de votre commande pour vous rétracter, sans avoir à motiver votre décision (articles L221-18 et suivants du Code de la consommation).</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:list {\"ordered\":true} -->\n<ol class=\"wp-block-list\"><!-- wp:list-item -->\n<li>Informez-nous de votre décision par une déclaration dénuée d’ambiguïté, par e-mail à contact@vilaine-cycles.test ou par courrier. Vous pouvez utiliser le formulaire de rétractation figurant en annexe des <a href=\"/conditions-generales-de-vente/\">conditions générales de vente</a>.</li>\n<!-- /wp:list-item -->\n\n<!-- wp:list-item -->\n<li>Retournez-nous les produits dans les 14 jours suivant cette information, dans leur état d’origine.</li>\n<!-- /wp:list-item --></ol>\n<!-- /wp:list -->\n\n<!-- wp:paragraph -->\n<p>Les frais de retour sont à votre charge. À titre indicatif, un retour coûte environ 6,90 € pour un accessoire et environ 49 € pour un vélo par transporteur.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Remboursement</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>Nous vous remboursons la totalité des sommes versées, frais de livraison initiaux compris (sur la base du tarif le moins cher proposé), dans les 14 jours suivant votre demande ; ce remboursement peut être différé jusqu’à la réception des produits ou de la preuve de leur expédition, à la première de ces dates.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Produit défectueux</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>Tous nos produits bénéficient de la garantie légale de conformité et de la garantie des vices cachés, décrites à l’article 7 des <a href=\"/conditions-generales-de-vente/\">conditions générales de vente</a>. Pour les mettre en œuvre, contactez-nous à contact@vilaine-cycles.test.</p>\n<!-- /wp:paragraph -->\n','Livraison et retours','','publish','closed','closed','','livraison-et-retours','','','2026-12-07 15:33:01','2026-12-07 14:33:01','',0,'http://localhost:8080/livraison-et-retours/',0,'page','',0),
(86,0,'2026-12-07 15:52:29','2026-12-07 14:52:29','','','','draft','closed','closed','','','','','2026-12-07 15:52:29','2026-12-07 14:52:29','',0,'http://localhost:8080/?post_type=shop_order_placehold&p=86',0,'shop_order_placehold','',5),
(87,0,'2026-12-07 17:04:13','2026-12-07 16:04:13','','','','draft','closed','closed','','','','','2026-12-07 17:04:13','2026-12-07 16:04:13','',0,'http://localhost:8080/?post_type=shop_order_placehold&p=87',0,'shop_order_placehold','',5),
(88,0,'2026-12-07 17:11:42','2026-12-07 16:11:42','<!-- wp:paragraph -->\n<p>Au 12 quai de la Vilaine, notre atelier entretient et répare la plupart des vélos : vélos de ville, vélos à assistance électrique, vélos de route et VTT. Que votre vélo ait besoin d’un simple réglage ou d’une remise en état complète, nos mécaniciens prennent le temps de vous expliquer ce qu’ils font.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Des forfaits clairs</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>Nos interventions courantes sont proposées sous forme de forfaits : révision essentielle, révision complète et réparation de crevaison. Le contenu et le tarif de chaque forfait sont présentés sur cette page et dans la rubrique Atelier de la boutique. Les pièces d’usure à remplacer ne sont pas comprises dans les forfaits de révision.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Comment se passe un dépôt</h2>\n<!-- /wp:heading -->\n\n<!-- wp:list {\"ordered\":true} -->\n<ol class=\"wp-block-list\"><!-- wp:list-item -->\n<li><strong>Choisissez votre forfait</strong> en ligne, dans la rubrique Atelier de la boutique, ou directement au magasin.</li>\n<!-- /wp:list-item -->\n\n<!-- wp:list-item -->\n<li><strong>Déposez votre vélo</strong> au magasin aux horaires d’ouverture, avec votre numéro de commande si vous avez acheté votre forfait en ligne.</li>\n<!-- /wp:list-item -->\n\n<!-- wp:list-item -->\n<li><strong>Faisons le point ensemble</strong> : le mécanicien examine votre vélo avec vous et note vos remarques. Si une pièce doit être remplacée, nous vous le signalons avant d’intervenir.</li>\n<!-- /wp:list-item -->\n\n<!-- wp:list-item -->\n<li><strong>Nous intervenons</strong> sur votre vélo et vous prévenons dès qu’il est prêt.</li>\n<!-- /wp:list-item -->\n\n<!-- wp:list-item -->\n<li><strong>Récupérez votre vélo</strong> au magasin : nous vous expliquons ce qui a été fait et ce qu’il faudra surveiller.</li>\n<!-- /wp:list-item --></ol>\n<!-- /wp:list -->\n\n<!-- wp:paragraph -->\n<p>Une question avant de venir ? Retrouvez notre adresse, nos horaires et nos coordonnées sur la page <a href=\"/le-magasin/\">Le magasin</a>.</p>\n<!-- /wp:paragraph -->\n','L’atelier','','inherit','closed','closed','','83-revision-v1','','','2026-12-07 17:11:42','2026-12-07 16:11:42','',83,'http://localhost:8080/?p=88',0,'revision','',0),
(89,0,'2026-12-07 17:12:00','2026-12-07 16:12:00','<!-- wp:paragraph -->\n<p>Vilaine Cycles vous accueille au bord de la Vilaine, à Rennes : vente de vélos et d’accessoires, atelier d’entretien et de réparation, et conseils pour trouver le vélo qui vous ressemble.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:paragraph -->\n<p><em>Site de démonstration : Vilaine Cycles est une boutique fictive. L’adresse, les horaires et les coordonnées ci-dessous sont donnés à titre d’exemple.</em></p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Adresse</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>Vilaine Cycles<br>12 quai de la Vilaine<br>35000 Rennes</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Horaires d’ouverture</h2>\n<!-- /wp:heading -->\n\n<!-- wp:list -->\n<ul class=\"wp-block-list\"><!-- wp:list-item -->\n<li>Du mardi au vendredi : 9 h 30 – 12 h 30 et 14 h – 19 h</li>\n<!-- /wp:list-item -->\n\n<!-- wp:list-item -->\n<li>Samedi : 9 h 30 – 18 h 30, sans interruption</li>\n<!-- /wp:list-item -->\n\n<!-- wp:list-item -->\n<li>Dimanche et lundi : fermé</li>\n<!-- /wp:list-item --></ul>\n<!-- /wp:list -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Nous contacter</h2>\n<!-- /wp:heading -->\n\n<!-- wp:list -->\n<ul class=\"wp-block-list\"><!-- wp:list-item -->\n<li>Téléphone : 02 00 00 00 00 (numéro fictif)</li>\n<!-- /wp:list-item -->\n\n<!-- wp:list-item -->\n<li>E-mail : <a href=\"mailto:contact@vilaine-cycles.test\">contact@vilaine-cycles.test</a></li>\n<!-- /wp:list-item --></ul>\n<!-- /wp:list -->\n\n<!-- wp:paragraph -->\n<p>Vous souhaitez faire entretenir votre vélo ? Découvrez le déroulé d’un dépôt sur la page <a href=\"/atelier/\">L’atelier</a>.</p>\n<!-- /wp:paragraph -->\n','Le magasin','','inherit','closed','closed','','84-revision-v1','','','2026-12-07 17:12:00','2026-12-07 16:12:00','',84,'http://localhost:8080/?p=89',0,'revision','',0),
(90,0,'2026-12-08 12:37:00','2026-12-08 11:37:00','','Vilaine Cycles, magasin de vélos à Rennes','','inherit','open','closed','','vilaine-cycles-magasin-de-velos-a-rennes','','','2026-12-08 12:37:00','2026-12-08 11:37:00','',0,'http://localhost:8080/wp-content/uploads/2026/12/vilaine-cycles-logo.png',0,'attachment','image/png',0),
(91,0,'2026-12-08 12:37:04','2026-12-08 11:37:04','','Vilaine Cycles','','inherit','open','closed','','vilaine-cycles','','','2026-12-08 12:37:04','2026-12-08 11:37:04','',0,'http://localhost:8080/wp-content/uploads/2026/12/vilaine-cycles-icone.png',0,'attachment','image/png',0),
(92,0,'2026-12-08 12:44:52','2026-12-08 11:44:52','','','','draft','closed','closed','','','','','2026-12-08 12:44:52','2026-12-08 11:44:52','',0,'http://localhost:8080/?post_type=shop_order_placehold&p=92',0,'shop_order_placehold','',5),
(93,0,'2026-12-08 12:45:30','2026-12-08 11:45:30','','','','draft','closed','closed','','','','','2026-12-08 12:45:30','2026-12-08 11:45:30','',0,'http://localhost:8080/?post_type=shop_order_placehold&p=93',0,'shop_order_placehold','',5);
/*!40000 ALTER TABLE `wp_posts` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `wp_term_relationships`
--

DROP TABLE IF EXISTS `wp_term_relationships`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_term_relationships` (
  `object_id` bigint(20) unsigned NOT NULL DEFAULT 0,
  `term_taxonomy_id` bigint(20) unsigned NOT NULL DEFAULT 0,
  `term_order` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`object_id`,`term_taxonomy_id`),
  KEY `term_taxonomy_id` (`term_taxonomy_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_term_relationships`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_term_relationships` WRITE;
/*!40000 ALTER TABLE `wp_term_relationships` DISABLE KEYS */;
INSERT INTO `wp_term_relationships` VALUES
(1,1,0),
(29,2,0),
(29,8,0),
(29,16,0),
(30,2,0),
(30,8,0),
(30,16,0),
(31,4,0),
(31,8,0),
(31,16,0),
(36,2,0),
(36,16,0),
(37,2,0),
(37,9,0),
(37,16,0),
(38,2,0),
(38,17,0),
(39,2,0),
(39,17,0),
(40,2,0),
(40,17,0),
(41,2,0),
(41,17,0),
(42,2,0),
(42,17,0),
(43,2,0),
(43,18,0),
(44,2,0),
(44,18,0),
(45,2,0),
(45,18,0);
/*!40000 ALTER TABLE `wp_term_relationships` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `wp_term_taxonomy`
--

DROP TABLE IF EXISTS `wp_term_taxonomy`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_term_taxonomy` (
  `term_taxonomy_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `term_id` bigint(20) unsigned NOT NULL DEFAULT 0,
  `taxonomy` varchar(32) NOT NULL DEFAULT '',
  `description` longtext NOT NULL,
  `parent` bigint(20) unsigned NOT NULL DEFAULT 0,
  `count` bigint(20) NOT NULL DEFAULT 0,
  PRIMARY KEY (`term_taxonomy_id`),
  UNIQUE KEY `term_id_taxonomy` (`term_id`,`taxonomy`),
  KEY `taxonomy` (`taxonomy`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_term_taxonomy`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_term_taxonomy` WRITE;
/*!40000 ALTER TABLE `wp_term_taxonomy` DISABLE KEYS */;
INSERT INTO `wp_term_taxonomy` VALUES
(1,1,'category','',0,0),
(2,2,'product_type','',0,12),
(3,3,'product_type','',0,0),
(4,4,'product_type','',0,1),
(5,5,'product_type','',0,0),
(6,6,'product_visibility','',0,0),
(7,7,'product_visibility','',0,0),
(8,8,'product_visibility','',0,3),
(9,9,'product_visibility','',0,1),
(10,10,'product_visibility','',0,0),
(11,11,'product_visibility','',0,0),
(12,12,'product_visibility','',0,0),
(13,13,'product_visibility','',0,0),
(14,14,'product_visibility','',0,0),
(15,15,'product_cat','',0,0),
(16,16,'product_cat','Vélos de ville, électriques, VTC, route et enfant.',0,5),
(17,17,'product_cat','Casques, antivols, éclairages, bagagerie et outillage pour rouler en sécurité au quotidien.',0,5),
(18,18,'product_cat','Forfaits d\'entretien et de réparation réalisés dans notre atelier, quai de la Vilaine à Rennes.',0,3);
/*!40000 ALTER TABLE `wp_term_taxonomy` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `wp_termmeta`
--

DROP TABLE IF EXISTS `wp_termmeta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_termmeta` (
  `meta_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `term_id` bigint(20) unsigned NOT NULL DEFAULT 0,
  `meta_key` varchar(255) DEFAULT NULL,
  `meta_value` longtext DEFAULT NULL,
  PRIMARY KEY (`meta_id`),
  KEY `term_id` (`term_id`),
  KEY `meta_key` (`meta_key`(191))
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_termmeta`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_termmeta` WRITE;
/*!40000 ALTER TABLE `wp_termmeta` DISABLE KEYS */;
INSERT INTO `wp_termmeta` VALUES
(1,16,'display_type',''),
(2,17,'display_type',''),
(3,18,'display_type',''),
(4,16,'product_count_product_cat','5'),
(5,17,'product_count_product_cat','5'),
(6,18,'product_count_product_cat','3');
/*!40000 ALTER TABLE `wp_termmeta` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `wp_terms`
--

DROP TABLE IF EXISTS `wp_terms`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_terms` (
  `term_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(200) NOT NULL DEFAULT '',
  `slug` varchar(200) NOT NULL DEFAULT '',
  `term_group` bigint(10) NOT NULL DEFAULT 0,
  PRIMARY KEY (`term_id`),
  KEY `slug` (`slug`(191)),
  KEY `name` (`name`(191))
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_terms`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_terms` WRITE;
/*!40000 ALTER TABLE `wp_terms` DISABLE KEYS */;
INSERT INTO `wp_terms` VALUES
(1,'Non classé','uncategorized',0),
(2,'simple','simple',0),
(3,'grouped','grouped',0),
(4,'variable','variable',0),
(5,'external','external',0),
(6,'exclude-from-search','exclude-from-search',0),
(7,'exclude-from-catalog','exclude-from-catalog',0),
(8,'featured','featured',0),
(9,'outofstock','outofstock',0),
(10,'rated-1','rated-1',0),
(11,'rated-2','rated-2',0),
(12,'rated-3','rated-3',0),
(13,'rated-4','rated-4',0),
(14,'rated-5','rated-5',0),
(15,'Non classé','uncategorized',0),
(16,'Vélos','velos',0),
(17,'Accessoires','accessoires',0),
(18,'Atelier','atelier',0);
/*!40000 ALTER TABLE `wp_terms` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `wp_usermeta`
--

DROP TABLE IF EXISTS `wp_usermeta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_usermeta` (
  `umeta_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned NOT NULL DEFAULT 0,
  `meta_key` varchar(255) DEFAULT NULL,
  `meta_value` longtext DEFAULT NULL,
  PRIMARY KEY (`umeta_id`),
  KEY `user_id` (`user_id`),
  KEY `meta_key` (`meta_key`(191))
) ENGINE=InnoDB AUTO_INCREMENT=32 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_usermeta`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_usermeta` WRITE;
/*!40000 ALTER TABLE `wp_usermeta` DISABLE KEYS */;
INSERT INTO `wp_usermeta` VALUES
(1,1,'nickname','gerant-vilaine'),
(2,1,'first_name',''),
(3,1,'last_name',''),
(4,1,'description',''),
(5,1,'rich_editing','true'),
(6,1,'syntax_highlighting','true'),
(7,1,'infinite_scrolling','true'),
(8,1,'comment_shortcuts','false'),
(9,1,'admin_color','modern'),
(10,1,'use_ssl','0'),
(11,1,'show_admin_bar_front','true'),
(12,1,'locale',''),
(13,1,'wp_capabilities','a:1:{s:13:\"administrator\";b:1;}'),
(14,1,'wp_user_level','10'),
(15,1,'dismissed_wp_pointers',''),
(16,1,'show_welcome_panel','1'),
(19,1,'_woocommerce_tracks_anon_id','woo:d1xRa3ByoeNoK5vGpLcKtKI2'),
(22,1,'_woocommerce_persistent_cart_1','a:1:{s:4:\"cart\";a:1:{s:32:\"34173cb38f07f89ddbebc2ac9128303f\";a:6:{s:3:\"key\";s:32:\"34173cb38f07f89ddbebc2ac9128303f\";s:10:\"product_id\";i:30;s:12:\"variation_id\";i:0;s:9:\"variation\";a:0:{}s:8:\"quantity\";i:1;s:9:\"data_hash\";s:32:\"b5c1d5ca8bae6d4896cf1807cdf763f0\";}}}'),
(26,1,'wc_last_active','1796727614'),
(28,1,'wp_user-settings','libraryContent=browse&mfold=o'),
(29,1,'wp_user-settings-time','1796594162'),
(30,1,'wp_dashboard_quick_press_last_post_id','12'),
(31,1,'community-events-location','a:1:{s:2:\"ip\";s:10:\"172.22.0.0\";}');
/*!40000 ALTER TABLE `wp_usermeta` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `wp_users`
--

DROP TABLE IF EXISTS `wp_users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_users` (
  `ID` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_login` varchar(60) NOT NULL DEFAULT '',
  `user_pass` varchar(255) NOT NULL DEFAULT '',
  `user_nicename` varchar(50) NOT NULL DEFAULT '',
  `user_email` varchar(100) NOT NULL DEFAULT '',
  `user_url` varchar(100) NOT NULL DEFAULT '',
  `user_registered` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `user_activation_key` varchar(255) NOT NULL DEFAULT '',
  `user_status` int(11) NOT NULL DEFAULT 0,
  `display_name` varchar(250) NOT NULL DEFAULT '',
  PRIMARY KEY (`ID`),
  KEY `user_login_key` (`user_login`),
  KEY `user_nicename` (`user_nicename`),
  KEY `user_email` (`user_email`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_users`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_users` WRITE;
/*!40000 ALTER TABLE `wp_users` DISABLE KEYS */;
INSERT INTO `wp_users` VALUES
(1,'gerant-vilaine','$wp$2y$10$z1Fw4XENasd/ogInBiq9FufacrZ7jUnQ97ZSRwrbOV28E5OSF3LXi','gerant-vilaine','gerant@vilaine-cycles.test','http://localhost:8080','2026-12-06 21:22:15','',0,'gerant-vilaine');
/*!40000 ALTER TABLE `wp_users` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `wp_wc_admin_note_actions`
--

DROP TABLE IF EXISTS `wp_wc_admin_note_actions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wc_admin_note_actions` (
  `action_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `note_id` bigint(20) unsigned NOT NULL,
  `name` varchar(255) NOT NULL,
  `label` varchar(255) NOT NULL,
  `query` longtext NOT NULL,
  `status` varchar(255) NOT NULL,
  `actioned_text` varchar(255) NOT NULL,
  `nonce_action` varchar(255) DEFAULT NULL,
  `nonce_name` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`action_id`),
  KEY `note_id` (`note_id`)
) ENGINE=InnoDB AUTO_INCREMENT=171 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_wc_admin_note_actions`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_wc_admin_note_actions` WRITE;
/*!40000 ALTER TABLE `wp_wc_admin_note_actions` DISABLE KEYS */;
INSERT INTO `wp_wc_admin_note_actions` VALUES
(1,1,'notify-refund-returns-page','Modifier la page','http://localhost:8080/wp-admin/post.php?post=9&action=edit','actioned','',NULL,NULL),
(2,2,'review-feature-settings','Premiers pas','http://localhost:8080/wp-admin/admin.php?page=wc-settings&tab=advanced&section=features','actioned','',NULL,NULL),
(3,2,'learn-more','En savoir plus','https://woocommerce.com/document/customer-order-withdrawal/','unactioned','',NULL,NULL),
(86,3,'updated-eway-payment-gateway-rin-action-button-2022-12-20','See all updates','http://localhost:8080/wp-admin/update-core.php','unactioned','',NULL,NULL),
(87,3,'updated-eway-payment-gateway-rin-dismiss-button-2022-12-20','Dismiss','#','actioned','',NULL,NULL),
(88,4,'needs-update-eway-payment-gateway-rin-action-button-2022-12-20','See available updates','http://localhost:8080/wp-admin/update-core.php','unactioned','',NULL,NULL),
(89,4,'needs-update-eway-payment-gateway-rin-dismiss-button-2022-12-20','Dismiss','#','actioned','',NULL,NULL),
(90,5,'learn-more','Learn more','https://woocommerce.com/posts/ecommerce-shipping-solutions-guide/?utm_source=inbox_note&utm_medium=product&utm_campaign=learn-more','actioned','',NULL,NULL),
(91,6,'optimizing-the-checkout-flow','Learn more','https://woocommerce.com/posts/optimizing-woocommerce-checkout?utm_source=inbox_note&utm_medium=product&utm_campaign=optimizing-the-checkout-flow','actioned','',NULL,NULL),
(92,7,'qualitative-feedback-from-new-users','Share feedback','https://automattic.survey.fm/woopayments-new-user-feedback','actioned','',NULL,NULL),
(93,8,'share-feedback','Share feedback','http://automattic.survey.fm/paypal-feedback','unactioned','',NULL,NULL),
(94,9,'get-started','Get started','https://woocommerce.com/products/google-listings-and-ads?utm_source=inbox_note&utm_medium=product&utm_campaign=get-started','actioned','',NULL,NULL),
(95,10,'update-wc-subscriptions-3-0-15','View latest version','http://localhost:8080/wp-admin/&page=wc-addons&section=helper','actioned','',NULL,NULL),
(96,11,'update-wc-core-5-4-0','How to update WooCommerce','https://docs.woocommerce.com/document/how-to-update-woocommerce/','actioned','',NULL,NULL),
(97,14,'ppxo-pps-install-paypal-payments-1','View upgrade guide','https://docs.woocommerce.com/document/woocommerce-paypal-payments/paypal-payments-upgrade-guide/','actioned','',NULL,NULL),
(98,15,'ppxo-pps-install-paypal-payments-2','View upgrade guide','https://docs.woocommerce.com/document/woocommerce-paypal-payments/paypal-payments-upgrade-guide/','actioned','',NULL,NULL),
(99,16,'learn-more','Learn more','https://woocommerce.com/posts/critical-vulnerability-detected-july-2021/?utm_source=inbox_note&utm_medium=product&utm_campaign=learn-more','unactioned','',NULL,NULL),
(100,16,'dismiss','Dismiss','','actioned','',NULL,NULL),
(101,17,'learn-more','Learn more','https://woocommerce.com/posts/critical-vulnerability-detected-july-2021/?utm_source=inbox_note&utm_medium=product&utm_campaign=learn-more','unactioned','',NULL,NULL),
(102,17,'dismiss','Dismiss','','actioned','',NULL,NULL),
(103,18,'learn-more','Learn more','https://woocommerce.com/posts/critical-vulnerability-detected-july-2021/?utm_source=inbox_note&utm_medium=product&utm_campaign=learn-more','unactioned','',NULL,NULL),
(104,18,'dismiss','Dismiss','','actioned','',NULL,NULL),
(105,19,'learn-more','Learn more','https://woocommerce.com/posts/critical-vulnerability-detected-july-2021/?utm_source=inbox_note&utm_medium=product&utm_campaign=learn-more','unactioned','',NULL,NULL),
(106,19,'dismiss','Dismiss','','actioned','',NULL,NULL),
(107,20,'share-feedback','Share feedback','https://automattic.survey.fm/store-management','unactioned','',NULL,NULL),
(108,21,'learn-more','Learn more','https://developer.woocommerce.com/2022/03/10/woocommerce-3-5-10-6-3-1-security-releases/','unactioned','',NULL,NULL),
(109,21,'woocommerce-core-paypal-march-2022-dismiss','Dismiss','','actioned','',NULL,NULL),
(110,22,'learn-more','Learn more','https://developer.woocommerce.com/2022/03/10/woocommerce-3-5-10-6-3-1-security-releases/','unactioned','',NULL,NULL),
(111,22,'dismiss','Dismiss','','actioned','',NULL,NULL),
(112,23,'pinterest_03_2022_update','Update Instructions','https://woocommerce.com/document/pinterest-for-woocommerce/?utm_source=inbox_note&utm_medium=product&utm_campaign=pinterest_03_2022_update#section-3','actioned','',NULL,NULL),
(113,24,'store_setup_survey_survey_q2_2022_share_your_thoughts','Faites-nous part de vos commentaires','https://automattic.survey.fm/store-setup-survey-2022','actioned','',NULL,NULL),
(114,25,'share-navigation-survey-feedback','Share feedback','https://automattic.survey.fm/new-ecommerce-plan-navigation','actioned','',NULL,NULL),
(115,26,'woocommerce-wcpay-march-2023-update-needed-button','See Blog Post','https://developer.woocommerce.com/2023/03/23/critical-vulnerability-detected-in-woocommerce-payments-what-you-need-to-know','unactioned','',NULL,NULL),
(116,26,'woocommerce-wcpay-march-2023-update-needed-dismiss-button','Dismiss','#','actioned','',NULL,NULL),
(117,27,'tap_to_pay_iphone_q2_2023_no_wcpay','Simplify my payments','https://woocommerce.com/products/woocommerce-payments/?utm_source=inbox_note&utm_medium=product&utm_campaign=tap_to_pay_iphone_q2_2023_no_wcpay','actioned','',NULL,NULL),
(118,28,'extension-settings','See available updates','http://localhost:8080/wp-admin/update-core.php','unactioned','',NULL,NULL),
(119,28,'dismiss','Dismiss','#','actioned','',NULL,NULL),
(120,29,'woopay-beta-existingmerchants-update-WCPay-27APR23','Update WooCommerce Payments','http://localhost:8080/wp-admin/plugins.php?plugin_status=all','actioned','',NULL,NULL),
(121,30,'woopay-beta-existingmerchants-noaction-documentation-27APR23','Documentation','https://woocommerce.com/document/woopay-merchant-documentation/?utm_source=inbox_note&utm_medium=product&utm_campaign=woopay-beta-existingmerchants-noaction-documentation-27APR23','actioned','',NULL,NULL),
(122,31,'woopay-beta-merchantrecruitment-update-WCPay-04MAY23','Update WooCommerce Payments','http://localhost:8080/wp-admin/plugins.php?plugin_status=all','unactioned','',NULL,NULL),
(123,31,'woopay-beta-merchantrecruitment-update-activate-04MAY23','Activate WooPay','http://localhost:8080/wp-admin/admin.php?page=wc-settings&tab=checkout&section=woocommerce_payments&method=platform_checkout','actioned','',NULL,NULL),
(124,32,'woopay-beta-merchantrecruitment-short-update-WCPay-04MAY23','Update WooCommerce Payments','http://localhost:8080/wp-admin/plugins.php?plugin_status=all','unactioned','',NULL,NULL),
(125,32,'woopay-beta-merchantrecruitment-short-update-activate-04MAY23','Activate WooPay','http://localhost:8080/wp-admin/admin.php?page=wc-settings&tab=checkout&section=woocommerce_payments&method=platform_checkout','actioned','',NULL,NULL),
(126,33,'woopay-beta-merchantrecruitment-activate-04MAY23','Activate WooPay','http://localhost:8080/wp-admin/admin.php?page=wc-settings&tab=checkout&section=woocommerce_payments&method=platform_checkout','actioned','',NULL,NULL),
(127,33,'woopay-beta-merchantrecruitment-activate-learnmore-04MAY23','Learn More','https://woocommerce.com/woopay-businesses/?utm_source=inbox_note&utm_medium=product&utm_campaign=woopay-beta-merchantrecruitment-activate-learnmore-04MAY23','unactioned','',NULL,NULL),
(128,34,'woopay-beta-merchantrecruitment-short-activate-04MAY23','Activate WooPay','http://localhost:8080/wp-admin/admin.php?page=wc-settings&tab=checkout&section=woocommerce_payments&method=platform_checkout','actioned','',NULL,NULL),
(129,34,'woopay-beta-merchantrecruitment-short-activate-learnmore-04MAY23','Learn More','https://woocommerce.com/woopay-businesses/?utm_source=inbox_note&utm_medium=product&utm_campaign=woopay-beta-merchantrecruitment-short-activate-learnmore-04MAY23','actioned','',NULL,NULL),
(130,35,'woopay-beta-merchantrecruitment-short-activate-button-09MAY23','Activate WooPay','http://localhost:8080/wp-admin/admin.php?page=wc-settings&tab=checkout&section=woocommerce_payments&method=platform_checkout','unactioned','',NULL,NULL),
(131,35,'woopay-beta-merchantrecruitment-short-activate-learnmore-button2-09MAY23','Learn More','https://woocommerce.com/woopay-businesses/?utm_source=inbox_note&utm_medium=product&utm_campaign=woopay-beta-merchantrecruitment-short-activate-learnmore-button2-09MAY23','unactioned','',NULL,NULL),
(132,36,'woopay-beta-merchantrecruitment-short-update-WCPay-09MAY23','Update WooCommerce Payments','http://localhost:8080/wp-admin/plugins.php?plugin_status=all','unactioned','',NULL,NULL),
(133,36,'woopay-beta-merchantrecruitment-short-update-activate-09MAY23','Activate WooPay','http://localhost:8080/wp-admin/admin.php?page=wc-settings&tab=checkout&section=woocommerce_payments&method=platform_checkout','unactioned','',NULL,NULL),
(134,37,'woocommerce-WCReturnsWarranty-June-2023-updated-needed','See available updates','http://localhost:8080/wp-admin/plugins.php?plugin_status=all','unactioned','',NULL,NULL),
(135,37,'woocommerce-WCReturnsWarranty-June-2023-updated-needed','Dismiss','#','actioned','',NULL,NULL),
(136,38,'woocommerce-WCSubscriptions-June-2023-updated-needed-Plugin-Settings','See available updates','http://localhost:8080/wp-admin/plugins.php?plugin_status=all','unactioned','',NULL,NULL),
(137,38,'woocommerce-WCSubscriptions-June-2023-updated-needed-dismiss','Dismiss','#','actioned','',NULL,NULL),
(138,39,'woocommerce-WCOPC-June-2023-updated-needed','See available updates','http://localhost:8080/wp-admin/plugins.php?plugin_status=all','actioned','',NULL,NULL),
(139,39,'woocommerce-WCOPC-June-2023-updated-needed','Dismiss','http://localhost:8080/wp-admin/#','actioned','',NULL,NULL),
(140,40,'woocommerce-WCGC-July-2023-update-needed','See available updates','http://localhost:8080/wp-admin/plugins.php?plugin_status=all','unactioned','',NULL,NULL),
(141,40,'woocommerce-WCGC-July-2023-update-needed','Dismiss','#','actioned','',NULL,NULL),
(142,41,'learn-more','Learn more','https://woocommerce.com/document/fedex/?utm_medium=product&utm_source=inbox_note&utm_campaign=learn-more#july-2023-api-outage','unactioned','',NULL,NULL),
(143,42,'plugin-list','See available updates','http://localhost:8080/wp-admin/plugins.php?plugin_status=all','unactioned','',NULL,NULL),
(144,42,'dismiss','Dismiss','http://localhost:8080/wp-admin/admin.php?page=wc-admin','actioned','',NULL,NULL),
(145,43,'woocommerce-WCStripe-Aug-2023-update-needed','See available updates','http://localhost:8080/wp-admin/update-core.php?','unactioned','',NULL,NULL),
(146,43,'dismiss','Dismiss','#','actioned','',NULL,NULL),
(147,44,'dismiss','Dismiss','#','actioned','',NULL,NULL),
(148,45,'dismiss','Dismiss','#','actioned','',NULL,NULL),
(149,46,'avalara_q3-2023_noAvaTax','Automate my sales tax','https://woocommerce.com/products/woocommerce-avatax/?utm_source=inbox_note&utm_medium=product&utm_campaign=avalara_q3-2023_noAvaTax','unactioned','',NULL,NULL),
(150,47,'woocommerce-usermeta-Sept2023-productvendors','See available updates','http://localhost:8080/wp-admin/plugins.php','unactioned','',NULL,NULL),
(151,47,'dismiss','Dismiss','http://localhost:8080/wp-admin/#','actioned','',NULL,NULL),
(152,48,'woocommerce-STRIPE-Oct-2023-update-needed','See available updates','http://localhost:8080/wp-admin/update-core.php','unactioned','',NULL,NULL),
(153,48,'dismiss','Dismiss','#','actioned','',NULL,NULL),
(154,49,'amazon-mcf-review-button-2023-12-07','Leave a review','https://woocommerce.com/products/woocommerce-amazon-fulfillment/?review&utm_source=inbox_note&utm_medium=product&utm_campaign=amazon-mcf-review-button-2023-12-07','actioned','',NULL,NULL),
(155,49,'amazon-mcf-support-button-2023-12-07','Request support','https://woocommerce.com/my-account/contact-support/?utm_source=inbox_note&utm_medium=product&utm_campaign=amazon-mcf-support-button-2023-12-07','actioned','',NULL,NULL),
(156,50,'view_docs','Learn about Deposit schedules','https://woocommerce.com/document/woopayments/deposits/deposit-schedule/?utm_source=inbox_note&utm_medium=product&utm_campaign=view_docs#available-funds','unactioned','',NULL,NULL),
(157,51,'sirt-woo-2024-11-xss-admin','See available updates','http://localhost:8080/wp-admin/update-core.php?','unactioned','',NULL,NULL),
(158,51,'sirt-woo-2024-11-xss-admin','Dismiss','#','actioned','',NULL,NULL),
(159,52,'paypal-braintree-sdk-depreciation-2025-02-20-button','Upgrade now','http://localhost:8080/wp-admin/wp-admin/plugins.php','actioned','',NULL,NULL),
(160,53,'uk-vat-notice-button-2025-04-30','Learn more about this extension','https://wordpress.org/plugins/eu-vat-for-woocommerce/','actioned','',NULL,NULL),
(161,54,'paypal-braintree-sdk-depreciation-2025-05-30-button','Update now','http://localhost:8080/wp-admin/wp-admin/plugins.php','unactioned','',NULL,NULL),
(162,55,'woo-dotcom-course-2026-06-09','Visit the course','https://wordpress.com/support/courses/build-your-store-with-woocommerce/','actioned','',NULL,NULL),
(163,56,'google-for-woocommerce-mapi-update-button','Update now','http://localhost:8080/wp-admin/plugins.php','unactioned','',NULL,NULL),
(164,56,'google-for-woocommerce-mapi-update-dismiss','Dismiss','#','actioned','',NULL,NULL),
(165,57,'wcpay_security_update_guidance','View update guidance','https://developer.woocommerce.com/?p=8771721','actioned','',NULL,NULL),
(166,58,'my-subscriptions','Update or renew','http://localhost:8080/wp-admin/admin.php?page=wc-addons&section=helper','unactioned','',NULL,NULL),
(167,59,'my-subscriptions','Update or renew','http://localhost:8080/wp-admin/admin.php?page=wc-addons&section=helper','unactioned','',NULL,NULL),
(168,60,'learn-more','En savoir plus','https://woocommerce.com/document/stripe/setup-and-configuration/express-checkouts/#apple-pay-requirements','actioned','',NULL,NULL),
(169,61,'wc-stripe-oc-promotion-note','Activer maintenant','?page=wc-settings&tab=checkout&section=stripe&panel=settings&highlight=enable-optimized-checkout','unactioned','',NULL,NULL),
(170,62,'wc-stripe-bnpl-promotion-note','En savoir plus','https://woocommerce.com/document/stripe/setup-and-configuration/additional-payment-methods/','unactioned','',NULL,NULL);
/*!40000 ALTER TABLE `wp_wc_admin_note_actions` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `wp_wc_admin_notes`
--

DROP TABLE IF EXISTS `wp_wc_admin_notes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wc_admin_notes` (
  `note_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `type` varchar(20) NOT NULL,
  `locale` varchar(20) NOT NULL,
  `title` longtext NOT NULL,
  `content` longtext NOT NULL,
  `content_data` longtext DEFAULT NULL,
  `status` varchar(200) NOT NULL,
  `source` varchar(200) NOT NULL,
  `date_created` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `date_reminder` datetime DEFAULT NULL,
  `is_snoozable` tinyint(1) NOT NULL DEFAULT 0,
  `layout` varchar(20) NOT NULL DEFAULT '',
  `image` varchar(200) DEFAULT NULL,
  `is_deleted` tinyint(1) NOT NULL DEFAULT 0,
  `is_read` tinyint(1) NOT NULL DEFAULT 0,
  `icon` varchar(200) NOT NULL DEFAULT 'info',
  PRIMARY KEY (`note_id`)
) ENGINE=InnoDB AUTO_INCREMENT=63 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_wc_admin_notes`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_wc_admin_notes` WRITE;
/*!40000 ALTER TABLE `wp_wc_admin_notes` DISABLE KEYS */;
INSERT INTO `wp_wc_admin_notes` VALUES
(1,'wc-refund-returns-page','info','en_US','Configurez une page de Politique en matière de remboursements et de retours pour améliorer la crédibilité de votre boutique.','Nous avons créé pour vous un brouillon de page de Politique en matière de remboursements et de retours. Prenez le temps de la consulter et de la mettre à jour en y incluant les informations relatives à votre boutique.','{}','unactioned','woocommerce-core','2026-12-06 21:22:56',NULL,0,'plain','',0,1,'info'),
(2,'wc-admin-order-withdrawal-feature','info','en_US','Activer la rétractation des commandes pour répondre aux exigences réglementaires de l’UE','Les boutiques vendant dans des pays de l’UE peuvent être tenues de proposer à leur clientèle un moyen de se rétracter des commandes éligibles. Découvrez comment activer la fonctionnalité de rétractation des commandes dans les réglages avancés.','{}','unactioned','woocommerce-admin','2026-12-06 21:25:29',NULL,0,'plain','',0,1,'info'),
(3,'updated-eway-payment-gateway-rin-2022-12-20','update','en_US','WooCommerce Eway Gateway has been automatically updated','Your store is now running the latest secure version of WooCommerce Eway Gateway. We worked with the WordPress Plugins team to deploy a software update to stores running WooCommerce Eway Gateway (versions 3.1.0 to 3.5.0) in response to a security vulnerability that was discovered.','{}','pending','woocommerce.com','2026-12-06 22:46:05',NULL,0,'plain','',0,0,'info'),
(4,'needs-update-eway-payment-gateway-rin-2022-12-20','update','en_US','Security vulnerability patched in WooCommerce Eway Gateway','In response to a potential vulnerability identified in WooCommerce Eway Gateway versions 3.1.0 to 3.5.0, we’ve worked to deploy security fixes and have released an updated version.\r\nNo external exploits have been detected, but we recommend you update to your latest supported version 3.1.26, 3.2.3, 3.3.1, 3.4.6, or 3.5.1','{}','pending','woocommerce.com','2026-12-06 22:46:06',NULL,0,'plain','',0,0,'info'),
(5,'your-first-product','info','en_US','Your first product','That’s huge! You’re well on your way to building a successful online store — now it’s time to think about how you’ll fulfill your orders.<br /><br />Read our shipping guide to learn best practices and options for putting together your shipping strategy. And for WooCommerce stores in the United States, you can print discounted shipping labels via USPS with <a href=\"https://href.li/?https://woocommerce.com/shipping\" target=\"_blank\">WooCommerce Shipping</a>.','{}','pending','woocommerce.com','2026-12-06 22:46:06',NULL,0,'plain','',0,0,'info'),
(6,'wc-admin-optimizing-the-checkout-flow','info','en_US','Optimizing the checkout flow','It’s crucial to get your store’s checkout as smooth as possible to avoid losing sales. Let’s take a look at how you can optimize the checkout experience for your shoppers.','{}','pending','woocommerce.com','2026-12-06 22:46:06',NULL,0,'plain','',0,0,'info'),
(7,'wc-payments-qualitative-feedback','info','en_US','WooPayments setup - let us know what you think','Congrats on enabling WooPayments for your store. Please share your feedback in this 2 minute survey to help us improve the setup process.','{}','pending','woocommerce.com','2026-12-06 22:46:06',NULL,0,'plain','',0,0,'info'),
(8,'share-your-feedback-on-paypal','info','en_US','Share your feedback on PayPal','Share your feedback in this 2 minute survey about how we can make the process of accepting payments more useful for your store.','{}','pending','woocommerce.com','2026-12-06 22:46:06',NULL,0,'plain','',0,0,'info'),
(9,'google_listings_and_ads_install','marketing','en_US','Drive traffic and sales with Google','Reach online shoppers to drive traffic and sales for your store by showcasing products across Google, for free or with ads.','{}','pending','woocommerce.com','2026-12-06 22:46:06',NULL,0,'plain','',0,0,'info'),
(10,'wc-subscriptions-security-update-3-0-15','info','en_US','WooCommerce Subscriptions security update!','We recently released an important security update to WooCommerce Subscriptions. To ensure your site’s data is protected, please upgrade <strong>WooCommerce Subscriptions to version 3.0.15</strong> or later.<br /><br />Click the button below to view and update to the latest Subscriptions version, or log in to <a href=\"https://woocommerce.com/my-dashboard\">WooCommerce.com Dashboard</a> and navigate to your <strong>Downloads</strong> page.<br /><br />We recommend always using the latest version of WooCommerce Subscriptions, and other software running on your site, to ensure maximum security.<br /><br />If you have any questions we are here to help — just <a href=\"https://woocommerce.com/my-account/create-a-ticket/\">open a ticket</a>.','{}','pending','woocommerce.com','2026-12-06 22:46:06',NULL,0,'plain','',0,0,'info'),
(11,'woocommerce-core-update-5-4-0','info','en_US','Update to WooCommerce 5.4.1 now','WooCommerce 5.4.1 addresses a checkout issue discovered in WooCommerce 5.4. We recommend upgrading to WooCommerce 5.4.1 as soon as possible.','{}','pending','woocommerce.com','2026-12-06 22:46:06',NULL,0,'plain','',0,0,'info'),
(12,'wcpay-promo-2020-11','marketing','en_US','wcpay-promo-2020-11','wcpay-promo-2020-11','{}','pending','woocommerce.com','2026-12-06 22:46:06',NULL,0,'plain','',0,0,'info'),
(13,'wcpay-promo-2020-12','marketing','en_US','wcpay-promo-2020-12','wcpay-promo-2020-12','{}','pending','woocommerce.com','2026-12-06 22:46:06',NULL,0,'plain','',0,0,'info'),
(14,'ppxo-pps-upgrade-paypal-payments-1','info','en_US','Get the latest PayPal extension for WooCommerce','Heads up! There’s a new PayPal on the block!<br /><br />Now is a great time to upgrade to our latest <a href=\"https://woocommerce.com/products/woocommerce-paypal-payments/\" target=\"_blank\">PayPal extension</a> to continue to receive support and updates with PayPal.<br /><br />Get access to a full suite of PayPal payment methods, extensive currency and country coverage, and pay later options with the all-new PayPal extension for WooCommerce.','{}','pending','woocommerce.com','2026-12-06 22:46:06',NULL,0,'plain','',0,0,'info'),
(15,'ppxo-pps-upgrade-paypal-payments-2','info','en_US','Upgrade your PayPal experience!','Get access to a full suite of PayPal payment methods, extensive currency and country coverage, offer subscription and recurring payments, and the new PayPal pay later options.<br /><br />Start using our <a href=\"https://woocommerce.com/products/woocommerce-paypal-payments/\" target=\"_blank\">latest PayPal today</a> to continue to receive support and updates.','{}','pending','woocommerce.com','2026-12-06 22:46:06',NULL,0,'plain','',0,0,'info'),
(16,'woocommerce-core-sqli-july-2021-need-to-update','update','en_US','Action required: Critical vulnerabilities in WooCommerce','In response to a critical vulnerability identified on July 13, 2021, we are working with the WordPress Plugins Team to deploy software updates to stores running WooCommerce (versions 3.3 to 5.5) and the WooCommerce Blocks feature plugin (versions 2.5 to 5.5).<br /><br />Our investigation into this vulnerability is ongoing, but <strong>we wanted to let you know now about the importance of updating immediately</strong>.<br /><br />For more information on which actions you should take, as well as answers to FAQs, please urgently review our blog post detailing this issue.','{}','pending','woocommerce.com','2026-12-06 22:46:06',NULL,0,'plain','',0,0,'info'),
(17,'woocommerce-blocks-sqli-july-2021-need-to-update','update','en_US','Action required: Critical vulnerabilities in WooCommerce Blocks','In response to a critical vulnerability identified on July 13, 2021, we are working with the WordPress Plugins Team to deploy software updates to stores running WooCommerce (versions 3.3 to 5.5) and the WooCommerce Blocks feature plugin (versions 2.5 to 5.5).<br /><br />Our investigation into this vulnerability is ongoing, but <strong>we wanted to let you know now about the importance of updating immediately</strong>.<br /><br />For more information on which actions you should take, as well as answers to FAQs, please urgently review our blog post detailing this issue.','{}','pending','woocommerce.com','2026-12-06 22:46:06',NULL,0,'plain','',0,0,'info'),
(18,'woocommerce-core-sqli-july-2021-store-patched','update','en_US','Solved: Critical vulnerabilities patched in WooCommerce','In response to a critical vulnerability identified on July 13, 2021, we worked with the WordPress Plugins Team to deploy software updates to stores running WooCommerce (versions 3.3 to 5.5) and the WooCommerce Blocks feature plugin (versions 2.5 to 5.5).<br /><br /><strong>Your store has been updated to the latest secure version(s)</strong>. For more information and answers to FAQs, please review our blog post detailing this issue.','{}','pending','woocommerce.com','2026-12-06 22:46:06',NULL,0,'plain','',0,0,'info'),
(19,'woocommerce-blocks-sqli-july-2021-store-patched','update','en_US','Solved: Critical vulnerabilities patched in WooCommerce Blocks','In response to a critical vulnerability identified on July 13, 2021, we worked with the WordPress Plugins Team to deploy software updates to stores running WooCommerce (versions 3.3 to 5.5) and the WooCommerce Blocks feature plugin (versions 2.5 to 5.5).<br /><br /><strong>Your store has been updated to the latest secure version(s)</strong>. For more information and answers to FAQs, please review our blog post detailing this issue.','{}','pending','woocommerce.com','2026-12-06 22:46:06',NULL,0,'plain','',0,0,'info'),
(20,'habit-moment-survey','marketing','en_US','We’re all ears! Share your experience so far with WooCommerce','We’d love your input to shape the future of WooCommerce together. Feel free to share any feedback, ideas or suggestions that you have.','{}','pending','woocommerce.com','2026-12-06 22:46:06',NULL,0,'plain','',0,0,'info'),
(21,'woocommerce-core-paypal-march-2022-updated','update','en_US','Security auto-update of WooCommerce','<strong>Your store has been updated to the latest secure version of WooCommerce</strong>. We worked with WordPress to deploy PayPal Standard security updates for stores running WooCommerce (version 3.5 to 6.3). It’s recommended to disable PayPal Standard, and use <a href=\"https://woocommerce.com/products/woocommerce-paypal-payments/\" target=\"_blank\">PayPal Payments</a> to accept PayPal.','{}','pending','woocommerce.com','2026-12-06 22:46:06',NULL,0,'plain','',0,0,'info'),
(22,'woocommerce-core-paypal-march-2022-updated-nopp','update','en_US','Security auto-update of WooCommerce','<strong>Your store has been updated to the latest secure version of WooCommerce</strong>. We worked with WordPress to deploy security updates related to PayPal Standard payment gateway for stores running WooCommerce (version 3.5 to 6.3).','{}','pending','woocommerce.com','2026-12-06 22:46:06',NULL,0,'plain','',0,0,'info'),
(23,'pinterest_03_2022_update','marketing','en_US','Your Pinterest for WooCommerce plugin is out of date!','Update to the latest version of Pinterest for WooCommerce to continue using this plugin and keep your store connected with Pinterest. To update, visit <strong>Plugins &gt; Installed Plugins</strong>, and click on “update now” under Pinterest for WooCommerce.','{}','pending','woocommerce.com','2026-12-06 22:46:06',NULL,0,'plain','',0,0,'info'),
(24,'store_setup_survey_survey_q2_2022','survey','en_US','Comment se passe la configuration de votre boutique ?','Notre objectif est de nous assurer que vous avez tous les bons outils pour commencer à configurer votre boutique de la manière la plus fluide possible.\r\nNous aimerions savoir si nous y sommes parvenus et comment nous pouvons nous améliorer. Pour recueillir vos idées, nous avons réalisé un sondage de 2 minutes.','{}','pending','woocommerce.com','2026-12-06 22:46:06',NULL,0,'plain','',0,0,'info'),
(25,'ecomm-wc-navigation-survey-2023','info','en_US','Navigating WooCommerce on WordPress.com','We are improving the WooCommerce navigation on WordPress.com and would love your help to make it better! Please share your experience with us in this 2-minute survey.','{}','pending','woocommerce.com','2026-12-06 22:46:06',NULL,0,'plain','',0,0,'info'),
(26,'woocommerce-wcpay-march-2023-update-needed','update','en_US','Action required: Security update for WooCommerce Payments','<strong>Your store requires a security update for WooCommerce Payments</strong>. Please update to the latest version of WooCommerce Payments immediately to address a potential vulnerability discovered on March 22. For more information on how to update, visit this WooCommerce Developer Blog Post.','{}','pending','woocommerce.com','2026-12-06 22:46:06',NULL,0,'plain','',0,0,'info'),
(27,'tap_to_pay_iphone_q2_2023_no_wcpay','marketing','en_US','Accept in-person contactless payments on your iPhone','Tap to Pay on iPhone and WooCommerce Payments is quick, secure, and simple to set up — no extra terminals or card readers are needed. Accept contactless debit and credit cards, Apple Pay, and other NFC digital wallets in person.','{}','pending','woocommerce.com','2026-12-06 22:46:06',NULL,0,'plain','',0,0,'info'),
(28,'woocommerce-WCPreOrders-april-2023-update-needed','update','en_US','Action required: Security update of WooCommerce Pre-Orders extension','<strong>Your store requires a security update for the WooCommerce Pre-Orders extension</strong>. Please update the WooCommerce Pre-Orders extension immediately to address a potential vulnerability discovered on April 11.','{}','pending','woocommerce.com','2026-12-06 22:46:06',NULL,0,'plain','',0,0,'info'),
(29,'woopay-beta-existingmerchants-update-27APR23','info','en_US','WooPay is back!','Thanks for previously trying WooPay, the express checkout feature built into WooCommerce Payments. We’re excited to announce that WooPay availability has resumed.\r\n<br /><br />\r\n\r\nUpdate to the latest WooCommerce Payments version to continue boosting conversions by offering your customers a simple, secure way to pay with a single click.','{}','pending','woocommerce.com','2026-12-06 22:46:06',NULL,0,'plain','',0,0,'info'),
(30,'woopay-beta-existingmerchants-noaction-27APR23','info','en_US','WooPay is back!','Thanks for previously trying WooPay, the express checkout feature built into WooCommerce Payments. We’re excited to announce that WooPay availability has resumed. No action is required on your part.\r\n<br /><br />\r\nYou can now continue boosting conversions by offering your customers a simple, secure way to pay with a single click.','{}','pending','woocommerce.com','2026-12-06 22:46:06',NULL,0,'plain','',0,0,'info'),
(31,'woopay-beta-merchantrecruitment-update-04MAY23','info','en_US','Increase conversions with WooPay — our fastest checkout yet','WooPay, a new express checkout feature built into WooCommerce Payments, is now available — and you’re invited to try it. \r\n<br /><br />\r\nBoost conversions by offering your customers a simple, secure way to pay with a single click.\r\n<br /><br />\r\nUpdate WooCommerce Payments to get started.','{}','pending','woocommerce.com','2026-12-06 22:46:06',NULL,0,'plain','',0,0,'info'),
(32,'woopay-beta-merchantrecruitment-short-update-04MAY23','info','en_US','Increase conversions with WooPay — our fastest checkout yet','Be one of the first to try WooPay, our new express checkout feature. <br>Boost conversions by letting customers pay with a single click. <br><br>Update to the latest version of WooCommerce Payments to get started.','{}','pending','woocommerce.com','2026-12-06 22:46:06',NULL,0,'plain','',0,0,'info'),
(33,'woopay-beta-merchantrecruitment-04MAY23','info','en_US','Increase conversions with WooPay — our fastest checkout yet','WooPay, a new express checkout feature built into WooCommerce Payments, is now available —and we’re inviting you to be one of the first to try it. \r\n<br><br>\r\nBoost conversions by offering your customers a simple, secure way to pay with a single click.\r\n<br><br>\r\nGet started in seconds.','{}','pending','woocommerce.com','2026-12-06 22:46:06',NULL,0,'plain','',0,0,'info'),
(34,'woopay-beta-merchantrecruitment-short-04MAY23','info','en_US','Increase conversions with WooPay — our fastest checkout yet','Be one of the first to try WooPay, a new express checkout feature for WooCommerce Payments. \r\n<br><br>\r\nBoost conversions by letting customers pay with a single click.','{}','pending','woocommerce.com','2026-12-06 22:46:06',NULL,0,'plain','',0,0,'info'),
(35,'woopay-beta-merchantrecruitment-short-09MAY23','info','en_US','Increase conversions with WooPay — our fastest checkout yet','Be one of the first to try WooPay, a new express checkout feature for WooCommerce Payments. \r\n<br><br>\r\nBoost conversions by letting customers pay with a single click.','{}','pending','woocommerce.com','2026-12-06 22:46:06',NULL,0,'plain','',0,0,'info'),
(36,'woopay-beta-merchantrecruitment-short-update-09MAY23','info','en_US','Increase conversions with WooPay — our fastest checkout yet','Be one of the first to try WooPay, our new express checkout feature. <br>Boost conversions by letting customers pay with a single click. <br><br>Update to the latest version of WooCommerce Payments to get started.','{}','pending','woocommerce.com','2026-12-06 22:46:06',NULL,0,'plain','',0,0,'info'),
(37,'woocommerce-WCReturnsWarranty-June-2023-updated-needed','update','en_US','Action required: Security update of WooCommerce Returns and Warranty Requests extension','<strong>Your store requires a security update for the Returns and Warranty Requests extension</strong>.  Please update to the latest version of the WooCommerce Returns and Warranty Requests extension immediately to address a potential vulnerability discovered on May 31.','{}','pending','woocommerce.com','2026-12-06 22:46:06',NULL,0,'plain','',0,0,'info'),
(38,'woocommerce-WCSubscriptions-June-2023-updated-needed','marketing','en_US','Action required: Security update of WooCommerce Subscriptions','<strong>Your store requires a security update for the WooCommerce Subscriptions plugin</strong>. Please update the WooCommerce Subscriptions plugin immediately to address a potential vulnerability.','{}','pending','woocommerce.com','2026-12-06 22:46:06',NULL,0,'plain','',0,0,'info'),
(39,'woocommerce-WCOPC-June-2023-updated-needed','update','en_US','Action required: Security update of WooCommerce One Page Checkout','<strong>Your shop requires a security update to address a vulnerability in the WooCommerce One Page Checkout extension</strong>. The fix for this vulnerability was released for this extension on June 13th. Please update immediately.','{}','pending','woocommerce.com','2026-12-06 22:46:06',NULL,0,'plain','',0,0,'info'),
(40,'woocommerce-WCGC-July-2023-update-needed','update','en_US','Action required: Security update of WooCommerce GoCardless Extension','<strong>Your shop requires a security update to address a vulnerability in the WooCommerce GoCardless extension</strong>. The fix for this vulnerability was released on July 4th. Please update immediately.','{}','pending','woocommerce.com','2026-12-06 22:46:06',NULL,0,'plain','',0,0,'info'),
(41,'woocommerce-shipping-fedex-api-outage-2023-07-16','warning','en_US','Scheduled FedEx API outage — July 2023','On July 16 there will be a full outage of the FedEx API from 04:00 to 08:00 AM UTC. Due to planned maintenance by FedEx, you\'ll be unable to provide FedEx shipping rates during this time. Follow the link below for more information and recommendations on how to minimize impact.','{}','pending','woocommerce.com','2026-12-06 22:46:06',NULL,0,'plain','',0,0,'info'),
(42,'wcship-2023-07-hazmat-update-needed','update','en_US','Action required: USPS HAZMAT compliance update for WooCommerce Shipping & Tax extension','<strong>Your store requires an update for the WooCommerce Shipping extension</strong>. Please update to the latest version of the WooCommerce Shipping &amp; Tax extension immediately to ensure compliance with new USPS HAZMAT rules currently in effect.','{}','pending','woocommerce.com','2026-12-06 22:46:06',NULL,0,'plain','',0,0,'info'),
(43,'woocommerce-WCStripe-Aug-2023-update-needed','update','en_US','Action required: Security update for WooCommerce Stripe plugin','<strong>Your shop requires an important security update for the  WooCommerce Stripe plugin</strong>. The fix for this vulnerability was released on July 31. Please update immediately.','{}','pending','woocommerce.com','2026-12-06 22:46:06',NULL,0,'plain','',0,0,'info'),
(44,'woocommerce-WCStripe-Aug-2023-security-updated','update','en_US','Security update of WooCommerce Stripe plugin','<strong>Your store has been updated to the latest secure version of the WooCommerce Stripe plugin</strong>. This update was released on July 31.','{}','pending','woocommerce.com','2026-12-06 22:46:06',NULL,0,'plain','',0,0,'info'),
(45,'woocommerce-WooPayments-Aug-2023-security-updated','update','en_US','Security update of WooPayments (WooCommerce Payments) plugin','<strong>Your store has been updated to the more secure version of WooPayments (WooCommerce Payments)</strong>. This update was released on July 31.','{}','pending','woocommerce.com','2026-12-06 22:46:06',NULL,0,'plain','',0,0,'info'),
(46,'avalara_q3-2023_noAvaTax','marketing','en_US','Automatically calculate VAT in real time','Take the effort out of determining tax rates and sell confidently across borders with automated tax management from Avalara AvaTax— including built-in VAT calculation when you sell into or across the EU and UK. Save time and stay compliant when you let Avalara do the heavy lifting.','{}','pending','woocommerce.com','2026-12-06 22:46:06',NULL,0,'plain','',0,0,'info'),
(47,'woocommerce-usermeta-Sept2023-productvendors','update','en_US','Your store requires a security update','<strong>Your shop needs an update to address a vulnerability in WooCommerce.</strong> The fix was released on Sept 15. Please update WooCommerce to the latest version immediately. <a href=\"https://developer.woocommerce.com/2023/09/16/woocommerce-vulnerability-reintroduced-from-7-0-1/\" />Read our developer update</a> for more information.','{}','pending','woocommerce.com','2026-12-06 22:46:06',NULL,0,'plain','',0,0,'info'),
(48,'woocommerce-STRIPE-Oct-2023-update-needed','update','en_US','Action required: Security update for WooCommerce Stripe Gateway','<strong>Your shop requires a security update to address a vulnerability in the WooCommerce Stripe Gateway</strong>. The fix for this vulnerability was released on October 17. Please update immediately.','{}','pending','woocommerce.com','2026-12-06 22:46:06',NULL,0,'plain','',0,0,'info'),
(49,'amazon-mcf-reviews-2023-12-07','marketing','en_US','Enjoying Amazon MCF for WooCommerce?','We\'re Never Settle, the developers behind Amazon MCF for WooCommerce, and would be deeply honored to have your review. Reviews help immensely as other users can learn how MCF can solve their needs too! Not happy or need help? Please reach out for support and we’d love to make things right!','{}','pending','woocommerce.com','2026-12-06 22:46:06',NULL,0,'plain','',0,0,'info'),
(50,'remove_estimated_deposits_2024','marketing','en_US','Estimated deposits are going away','To provide more accurate deposit information and support the expansion of instant deposits, estimated deposit details will no longer be available in WooPayments. We recommend upgrading to the latest version of WooPayments for more detailed balance status information.','{}','pending','woocommerce.com','2026-12-06 22:46:06',NULL,0,'plain','',0,0,'info'),
(51,'sirt-woo-2024-11-xss-admin','update','en_US','An important update is required for WooCommerce','This update addresses a security vulnerability that could allow unauthorized access to administrative privileges on your site. <a href=\"https://developer.woocommerce.com/2024/12/03/woocommerce-9-4-3-and-woocommerce-9-3-4-available-now/\">Learn more</a>.\r\n<br><br>\r\n<strong>Please ensure your site is updated to the latest version to stay secure.</strong>','{}','pending','woocommerce.com','2026-12-06 22:46:06',NULL,0,'plain','',0,0,'info'),
(52,'paypal-braintree-sdk-depreciation-2025-02-20','update','en_US','Update required for your PayPal Braintree extension','To continue securely accepting payments, you must update your PayPal Braintree extension to version 3.2.4 or newer before June 30, 2025. Your current extension version will not support payment processing after this date due to an SSL certificate update.','{}','pending','woocommerce.com','2026-12-06 22:46:06',NULL,0,'plain','',0,0,'info'),
(53,'uk-vat-notice-2025-04-30','warning','en_US','UK VAT numbers are no longer supported','Due to recent HM Revenue &amp; Customs (HMRC) VAT API changes, your EU VAT Number for WooCommerce extension can no longer validate UK VAT numbers. HMRC now requires merchants to register an API key, which this extension does not currently support. We recommend EU/UK VAT Validation Manager for WooCommerce as a replacement','{}','pending','woocommerce.com','2026-12-06 22:46:06',NULL,0,'plain','',0,0,'info'),
(54,'paypal-braintree-sdk-depreciation-2025-05-30','update','en_US','Action required: Update the PayPal Braintree extension','Your PayPal Braintree extension is using an outdated SDK and will stop processing payments after June 30, 2025, due to a root SSL certificate expiration. To avoid service disruption, update to version 3.2.4 or newer immediately.','{}','pending','woocommerce.com','2026-12-06 22:46:06',NULL,0,'plain','',0,0,'info'),
(55,'woo-dotcom-course-2026-06-09','marketing','en_US','Learn how to build your store with WooCommerce','In this free course, we\'ll help you set up and run your online store with clear, practical guidance.','{}','pending','woocommerce.com','2026-12-06 22:46:06',NULL,0,'plain','',0,0,'info'),
(56,'google-for-woocommerce-mapi-update','update','en_US','Action Required by October 12, 2026: Your products will stop showing on Google','You need to update Google for WooCommerce to the latest version (3.9.4) to continue syncing your products to Google Merchant Center without issues. The Google for WooCommerce version you have installed uses the legacy Content API which has been deprecated and replaced by the advanced <a href=\"https://support.google.com/merchants/answer/16494522?hl=en\">Google Merchant API</a>.','{}','pending','woocommerce.com','2026-12-06 22:46:06',NULL,0,'plain','',0,0,'info'),
(57,'wcpay_security_update_2026_11','update','en_US','Security update for WooPayments','Please update to the latest version of WooPayments now to address a security issue. If the update does not appear or fails, follow the update guidance or contact WooCommerce Support with your installed version.','{}','pending','woocommerce.com','2026-12-06 22:46:06',NULL,0,'plain','',0,0,'info'),
(58,'update-request-a-quote','update','en_US','Security update for Request a Quote','Version 2.9.3 of Request a Quote includes an important security fix. Update the plugin as soon as possible. If the update isn’t available on your store, your WooCommerce.com subscription has expired or your store isn’t connected. You can fix both from My Subscriptions.','{}','pending','woocommerce.com','2026-12-06 22:46:06',NULL,0,'plain','',0,0,'info'),
(59,'update-b2b','update','en_US','Security update for B2B for WooCommerce','Version 4.2.0 of B2B for WooCommerce includes an important security fix. Update the plugin as soon as possible. If the update isn’t available on your store, your WooCommerce.com subscription has expired or your store isn’t connected. You can fix both from My Subscriptions.','{}','pending','woocommerce.com','2026-12-06 22:46:06',NULL,0,'plain','',0,0,'info'),
(60,'stripe-apple-pay-domain-registration-needed','info','en_US','Enregistrement de domaine Apple Pay requis','L’extension WooCommerce Stripe Gateway a tenté d’enregistrer le domaine de votre boutique, mais n’y est pas parvenue. Ce problème doit être résolu avant qu’Apple Pay puisse être proposé à vos clients.','{}','unactioned','woocommerce-gateway-stripe','2026-12-06 23:12:08',NULL,0,'plain','',0,1,'info'),
(61,'wc-stripe-oc-promotion-note','marketing','en_US','Augmentez vos conversions avec la suite de paiement optimisée de Stripe','Optimisez votre paiement pour plus de ventes en affichant automatiquement les modes de paiement les plus pertinents pour chaque client.','{}','unactioned','woocommerce-gateway-stripe','2026-12-06 23:12:42',NULL,0,'plain','',0,1,'info'),
(62,'wc-stripe-bnpl-promotion-note','marketing','en_US','Offrez plus de moyens de paiement avec Achetez maintenant, payez plus tard','Les options de paiement flexibles peuvent augmenter les revenus jusqu’à 14 %.* Les paiements Affirm et Klarna sont automatiquement activés avec Stripe pour les commerçants éligibles.<br /><br />*Source : Stripe 2024','{}','unactioned','woocommerce-gateway-stripe','2026-12-06 23:19:54',NULL,0,'plain','',0,1,'info');
/*!40000 ALTER TABLE `wp_wc_admin_notes` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `wp_wc_category_lookup`
--

DROP TABLE IF EXISTS `wp_wc_category_lookup`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wc_category_lookup` (
  `category_tree_id` bigint(20) unsigned NOT NULL,
  `category_id` bigint(20) unsigned NOT NULL,
  PRIMARY KEY (`category_tree_id`,`category_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_wc_category_lookup`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_wc_category_lookup` WRITE;
/*!40000 ALTER TABLE `wp_wc_category_lookup` DISABLE KEYS */;
INSERT INTO `wp_wc_category_lookup` VALUES
(16,16),
(17,17),
(18,18);
/*!40000 ALTER TABLE `wp_wc_category_lookup` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `wp_wc_customer_lookup`
--

DROP TABLE IF EXISTS `wp_wc_customer_lookup`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wc_customer_lookup` (
  `customer_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned DEFAULT NULL,
  `username` varchar(60) NOT NULL DEFAULT '',
  `first_name` varchar(255) NOT NULL,
  `last_name` varchar(255) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `date_last_active` timestamp NULL DEFAULT NULL,
  `date_registered` timestamp NULL DEFAULT NULL,
  `country` char(2) NOT NULL DEFAULT '',
  `postcode` varchar(20) NOT NULL DEFAULT '',
  `city` varchar(100) NOT NULL DEFAULT '',
  `state` varchar(100) NOT NULL DEFAULT '',
  `billing_phone` varchar(100) NOT NULL DEFAULT '',
  `shipping_phone` varchar(100) NOT NULL DEFAULT '',
  PRIMARY KEY (`customer_id`),
  UNIQUE KEY `user_id` (`user_id`),
  KEY `email` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_wc_customer_lookup`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_wc_customer_lookup` WRITE;
/*!40000 ALTER TABLE `wp_wc_customer_lookup` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wc_customer_lookup` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `wp_wc_download_log`
--

DROP TABLE IF EXISTS `wp_wc_download_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wc_download_log` (
  `download_log_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `timestamp` datetime NOT NULL,
  `permission_id` bigint(20) unsigned NOT NULL,
  `user_id` bigint(20) unsigned DEFAULT NULL,
  `user_ip_address` varchar(100) DEFAULT '',
  PRIMARY KEY (`download_log_id`),
  KEY `permission_id` (`permission_id`),
  KEY `timestamp` (`timestamp`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_wc_download_log`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_wc_download_log` WRITE;
/*!40000 ALTER TABLE `wp_wc_download_log` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wc_download_log` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `wp_wc_order_addresses`
--

DROP TABLE IF EXISTS `wp_wc_order_addresses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wc_order_addresses` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `order_id` bigint(20) unsigned NOT NULL,
  `address_type` varchar(20) DEFAULT NULL,
  `first_name` text DEFAULT NULL,
  `last_name` text DEFAULT NULL,
  `company` text DEFAULT NULL,
  `address_1` text DEFAULT NULL,
  `address_2` text DEFAULT NULL,
  `city` text DEFAULT NULL,
  `state` text DEFAULT NULL,
  `postcode` text DEFAULT NULL,
  `country` text DEFAULT NULL,
  `email` varchar(320) DEFAULT NULL,
  `phone` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `address_type_order_id` (`address_type`,`order_id`),
  KEY `order_id` (`order_id`),
  KEY `email` (`email`(191)),
  KEY `phone` (`phone`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_wc_order_addresses`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_wc_order_addresses` WRITE;
/*!40000 ALTER TABLE `wp_wc_order_addresses` DISABLE KEYS */;
INSERT INTO `wp_wc_order_addresses` VALUES
(1,73,'billing','Camille','Martin',NULL,'12 rue de la Monnaie',NULL,'Rennes','35','35000','FR','camille.martin@exemple.test','0200000000'),
(2,73,'shipping','Camille','Martin',NULL,'12 rue de la Monnaie',NULL,'Rennes','35','35000','FR',NULL,NULL),
(3,74,'billing','Camille','Martin',NULL,'12 rue de la Monnaie',NULL,'Rennes','35','35000','FR','camille.martin@exemple.test','0200000000'),
(4,74,'shipping','Camille','Martin',NULL,'12 rue de la Monnaie',NULL,'Rennes','35','35000','FR',NULL,NULL),
(5,75,'billing','Camille','Martin',NULL,'12 rue de la Monnaie',NULL,'Rennes','35','35000','FR','camille.martin@exemple.test','0200000000'),
(6,75,'shipping','Camille','Martin',NULL,'12 rue de la Monnaie',NULL,'Rennes','35','35000','FR',NULL,NULL),
(7,76,'billing','Camille','Martin',NULL,'12 rue de la Monnaie',NULL,'Rennes','35','35000','FR','camille.martin@exemple.test','0200000000'),
(8,76,'shipping','Camille','Martin',NULL,'12 rue de la Monnaie',NULL,'Rennes','35','35000','FR',NULL,NULL),
(9,86,'billing','Camille','Martin',NULL,'12 rue de la Monnaie',NULL,'Rennes','35','35000','FR','camille.martin@exemple.test','0200000000'),
(10,86,'shipping','Camille','Martin',NULL,'12 rue de la Monnaie',NULL,'Rennes','35','35000','FR',NULL,NULL),
(11,87,'billing','Camille','Testeur',NULL,'12 rue Fictive',NULL,'Rennes',NULL,'35000','FR','camille.testeur@exemple.test','0600000000'),
(12,87,'shipping','Camille','Testeur',NULL,'12 rue Fictive',NULL,'Rennes',NULL,'35000','FR',NULL,'0600000000'),
(13,92,'billing','Camille','Testeur',NULL,'1 rue Fictive',NULL,'Rennes',NULL,'35000','FR','camille.test-t007@example.test','0600000000'),
(14,92,'shipping','Camille','Testeur',NULL,'1 rue Fictive',NULL,'Rennes',NULL,'35000','FR',NULL,'0600000000'),
(15,93,'billing','Camille','Martin',NULL,'12 rue de la Monnaie',NULL,'Rennes','35','35000','FR','camille.martin@exemple.test','0200000000'),
(16,93,'shipping','Camille','Martin',NULL,'12 rue de la Monnaie',NULL,'Rennes','35','35000','FR',NULL,NULL);
/*!40000 ALTER TABLE `wp_wc_order_addresses` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `wp_wc_order_coupon_lookup`
--

DROP TABLE IF EXISTS `wp_wc_order_coupon_lookup`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wc_order_coupon_lookup` (
  `order_id` bigint(20) unsigned NOT NULL,
  `coupon_id` bigint(20) NOT NULL,
  `date_created` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `discount_amount` double NOT NULL DEFAULT 0,
  PRIMARY KEY (`order_id`,`coupon_id`),
  KEY `coupon_id` (`coupon_id`),
  KEY `date_created` (`date_created`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_wc_order_coupon_lookup`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_wc_order_coupon_lookup` WRITE;
/*!40000 ALTER TABLE `wp_wc_order_coupon_lookup` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wc_order_coupon_lookup` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `wp_wc_order_operational_data`
--

DROP TABLE IF EXISTS `wp_wc_order_operational_data`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wc_order_operational_data` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `order_id` bigint(20) unsigned DEFAULT NULL,
  `created_via` varchar(100) DEFAULT NULL,
  `woocommerce_version` varchar(20) DEFAULT NULL,
  `prices_include_tax` tinyint(1) DEFAULT NULL,
  `coupon_usages_are_counted` tinyint(1) DEFAULT NULL,
  `download_permission_granted` tinyint(1) DEFAULT NULL,
  `cart_hash` varchar(100) DEFAULT NULL,
  `new_order_email_sent` tinyint(1) DEFAULT NULL,
  `order_key` varchar(100) DEFAULT NULL,
  `order_stock_reduced` tinyint(1) DEFAULT NULL,
  `date_paid_gmt` datetime DEFAULT NULL,
  `date_completed_gmt` datetime DEFAULT NULL,
  `shipping_tax_amount` decimal(26,8) DEFAULT NULL,
  `shipping_total_amount` decimal(26,8) DEFAULT NULL,
  `discount_tax_amount` decimal(26,8) DEFAULT NULL,
  `discount_total_amount` decimal(26,8) DEFAULT NULL,
  `recorded_sales` tinyint(1) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `order_id` (`order_id`),
  KEY `order_key` (`order_key`)
) ENGINE=InnoDB AUTO_INCREMENT=49 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_wc_order_operational_data`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_wc_order_operational_data` WRITE;
/*!40000 ALTER TABLE `wp_wc_order_operational_data` DISABLE KEYS */;
INSERT INTO `wp_wc_order_operational_data` VALUES
(1,73,'store-api','11.3.1',1,1,0,'7d8a8d07c93a9ede1c996686b179e06c',1,'wc_order_TYitEIF9rGJYe',1,NULL,NULL,0.82000000,4.08000000,0.00000000,0.00000000,1),
(7,74,'store-api','11.3.1',1,1,0,'7d8a8d07c93a9ede1c996686b179e06c',1,'wc_order_PFrRext2O3J2Y',1,NULL,NULL,0.82000000,4.08000000,0.00000000,0.00000000,1),
(13,75,'store-api','11.3.1',1,1,0,'7d8a8d07c93a9ede1c996686b179e06c',1,'wc_order_MJ5WZRCGUPv99',1,NULL,NULL,0.82000000,4.08000000,0.00000000,0.00000000,1),
(19,76,'store-api','11.3.1',1,1,0,'7d8a8d07c93a9ede1c996686b179e06c',1,'wc_order_VAXCR2GYFD1X5',1,NULL,NULL,0.82000000,4.08000000,0.00000000,0.00000000,1),
(25,86,'store-api','11.3.1',1,1,0,'7d8a8d07c93a9ede1c996686b179e06c',1,'wc_order_m5mSHEkYxEO0t',1,NULL,NULL,0.82000000,4.08000000,0.00000000,0.00000000,1),
(31,87,'store-api','11.3.1',1,1,0,'78a1ba3312200239dabf4c9babb1a0a7',1,'wc_order_MMBm0s8zx4J4F',1,NULL,NULL,0.00000000,0.00000000,13.90000000,69.48000000,1),
(37,92,'store-api','11.3.1',1,1,0,'baddc9cb710d66f2de9e1cfee5594219',1,'wc_order_k6biiM6LcKYPH',1,NULL,NULL,0.00000000,0.00000000,0.00000000,0.00000000,1),
(43,93,'store-api','11.3.1',1,1,0,'7d8a8d07c93a9ede1c996686b179e06c',1,'wc_order_kWAsS4wEVdWE0',1,NULL,NULL,0.82000000,4.08000000,0.00000000,0.00000000,1);
/*!40000 ALTER TABLE `wp_wc_order_operational_data` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `wp_wc_order_product_lookup`
--

DROP TABLE IF EXISTS `wp_wc_order_product_lookup`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wc_order_product_lookup` (
  `order_item_id` bigint(20) unsigned NOT NULL,
  `order_id` bigint(20) unsigned NOT NULL,
  `product_id` bigint(20) unsigned NOT NULL,
  `variation_id` bigint(20) unsigned NOT NULL,
  `customer_id` bigint(20) unsigned DEFAULT NULL,
  `date_created` datetime NOT NULL DEFAULT current_timestamp(),
  `product_qty` int(11) NOT NULL,
  `product_net_revenue` double NOT NULL DEFAULT 0,
  `product_gross_revenue` double NOT NULL DEFAULT 0,
  `coupon_amount` double NOT NULL DEFAULT 0,
  `tax_amount` double NOT NULL DEFAULT 0,
  `shipping_amount` double NOT NULL DEFAULT 0,
  `shipping_tax_amount` double NOT NULL DEFAULT 0,
  PRIMARY KEY (`order_item_id`,`order_id`),
  KEY `order_id` (`order_id`),
  KEY `product_id` (`product_id`),
  KEY `customer_id` (`customer_id`),
  KEY `date_created` (`date_created`),
  KEY `customer_product_date` (`customer_id`,`product_id`,`date_created`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_wc_order_product_lookup`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_wc_order_product_lookup` WRITE;
/*!40000 ALTER TABLE `wp_wc_order_product_lookup` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wc_order_product_lookup` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `wp_wc_order_stats`
--

DROP TABLE IF EXISTS `wp_wc_order_stats`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wc_order_stats` (
  `order_id` bigint(20) unsigned NOT NULL,
  `parent_id` bigint(20) unsigned NOT NULL DEFAULT 0,
  `date_created` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `date_created_gmt` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `date_paid` datetime DEFAULT '0000-00-00 00:00:00',
  `date_completed` datetime DEFAULT '0000-00-00 00:00:00',
  `num_items_sold` int(11) NOT NULL DEFAULT 0,
  `total_sales` double NOT NULL DEFAULT 0,
  `tax_total` double NOT NULL DEFAULT 0,
  `shipping_total` double NOT NULL DEFAULT 0,
  `net_total` double NOT NULL DEFAULT 0,
  `returning_customer` tinyint(1) DEFAULT NULL,
  `status` varchar(20) NOT NULL,
  `customer_id` bigint(20) unsigned NOT NULL,
  `payment_method` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`order_id`),
  KEY `date_created` (`date_created`),
  KEY `customer_id` (`customer_id`),
  KEY `status` (`status`),
  KEY `idx_date_paid_status_parent` (`date_paid`,`status`,`parent_id`),
  KEY `idx_payment_method_date_paid_status` (`payment_method`,`date_paid`,`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_wc_order_stats`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_wc_order_stats` WRITE;
/*!40000 ALTER TABLE `wp_wc_order_stats` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wc_order_stats` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `wp_wc_order_tax_lookup`
--

DROP TABLE IF EXISTS `wp_wc_order_tax_lookup`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wc_order_tax_lookup` (
  `order_id` bigint(20) unsigned NOT NULL,
  `tax_rate_id` bigint(20) unsigned NOT NULL,
  `order_item_id` bigint(20) unsigned NOT NULL DEFAULT 0,
  `date_created` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `shipping_tax` double NOT NULL DEFAULT 0,
  `order_tax` double NOT NULL DEFAULT 0,
  `total_tax` double NOT NULL DEFAULT 0,
  `taxable_amount` double NOT NULL DEFAULT 0,
  `order_taxable_amount` double DEFAULT NULL,
  `shipping_taxable_amount` double DEFAULT NULL,
  PRIMARY KEY (`order_id`,`tax_rate_id`,`order_item_id`),
  KEY `tax_rate_id` (`tax_rate_id`),
  KEY `date_created` (`date_created`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_wc_order_tax_lookup`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_wc_order_tax_lookup` WRITE;
/*!40000 ALTER TABLE `wp_wc_order_tax_lookup` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wc_order_tax_lookup` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `wp_wc_orders`
--

DROP TABLE IF EXISTS `wp_wc_orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wc_orders` (
  `id` bigint(20) unsigned NOT NULL,
  `status` varchar(20) DEFAULT NULL,
  `currency` varchar(10) DEFAULT NULL,
  `type` varchar(20) DEFAULT NULL,
  `tax_amount` decimal(26,8) DEFAULT NULL,
  `total_amount` decimal(26,8) DEFAULT NULL,
  `customer_id` bigint(20) unsigned DEFAULT NULL,
  `billing_email` varchar(320) DEFAULT NULL,
  `date_created_gmt` datetime DEFAULT NULL,
  `date_updated_gmt` datetime DEFAULT NULL,
  `parent_order_id` bigint(20) unsigned DEFAULT NULL,
  `payment_method` varchar(100) DEFAULT NULL,
  `payment_method_title` text DEFAULT NULL,
  `transaction_id` varchar(100) DEFAULT NULL,
  `ip_address` varchar(100) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `customer_note` text DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `status` (`status`),
  KEY `date_created` (`date_created_gmt`),
  KEY `customer_id_billing_email` (`customer_id`,`billing_email`(171)),
  KEY `customer_id_status` (`customer_id`,`status`),
  KEY `billing_email` (`billing_email`(191)),
  KEY `transaction_id` (`transaction_id`(20)),
  KEY `type_status_date` (`type`,`status`,`date_created_gmt`),
  KEY `parent_order_id` (`parent_order_id`),
  KEY `date_updated` (`date_updated_gmt`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_wc_orders`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_wc_orders` WRITE;
/*!40000 ALTER TABLE `wp_wc_orders` DISABLE KEYS */;
INSERT INTO `wp_wc_orders` VALUES
(73,'wc-on-hold','EUR','shop_order',4.98000000,34.80000000,0,'camille.martin@exemple.test','2026-12-07 08:53:58','2026-12-07 08:53:59',0,'bacs','Virement bancaire','','172.22.0.1','PostmanRuntime/7.39.1','Commande de test Postman (données fictives).'),
(74,'wc-on-hold','EUR','shop_order',4.98000000,34.80000000,0,'camille.martin@exemple.test','2026-12-07 08:55:34','2026-12-07 08:55:34',0,'bacs','Virement bancaire','','172.22.0.1','PostmanRuntime/7.39.1','Commande de test Postman (données fictives).'),
(75,'wc-on-hold','EUR','shop_order',4.98000000,34.80000000,0,'camille.martin@exemple.test','2026-12-07 08:55:46','2026-12-07 08:55:47',0,'bacs','Virement bancaire','','172.22.0.1','PostmanRuntime/7.39.1','Commande de test Postman (données fictives).'),
(76,'wc-on-hold','EUR','shop_order',4.98000000,34.80000000,0,'camille.martin@exemple.test','2026-12-07 14:09:57','2026-12-07 14:09:58',0,'bacs','Virement bancaire','','172.22.0.1','PostmanRuntime/7.39.1','Commande de test Postman (données fictives).'),
(86,'wc-on-hold','EUR','shop_order',4.98000000,34.80000000,0,'camille.martin@exemple.test','2026-12-07 14:52:29','2026-12-07 14:52:31',0,'bacs','Virement bancaire','','172.22.0.1','PostmanRuntime/7.39.1','Commande de test Postman (données fictives).'),
(87,'wc-on-hold','EUR','shop_order',125.08000000,750.51000000,0,'camille.testeur@exemple.test','2026-12-07 16:04:13','2026-12-07 16:04:15',0,'bacs','Virement bancaire','','172.22.0.1','Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/158.0.0.0 Safari/537.36',''),
(92,'wc-on-hold','EUR','shop_order',108.17000000,649.00000000,0,'camille.test-t007@example.test','2026-12-08 11:44:52','2026-12-08 11:44:53',0,'bacs','Virement bancaire','','172.22.0.1','Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/159.0.8154.6 Safari/537.36',''),
(93,'wc-on-hold','EUR','shop_order',4.98000000,34.80000000,0,'camille.martin@exemple.test','2026-12-08 11:45:30','2026-12-08 11:45:31',0,'bacs','Virement bancaire','','172.22.0.1','PostmanRuntime/7.39.1','Commande de test Postman (données fictives).');
/*!40000 ALTER TABLE `wp_wc_orders` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `wp_wc_orders_meta`
--

DROP TABLE IF EXISTS `wp_wc_orders_meta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wc_orders_meta` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `order_id` bigint(20) unsigned DEFAULT NULL,
  `meta_key` varchar(255) DEFAULT NULL,
  `meta_value` text DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `meta_key_value` (`meta_key`(50),`meta_value`(20)),
  KEY `order_id_meta_key_meta_value` (`order_id`,`meta_key`(100),`meta_value`(82))
) ENGINE=InnoDB AUTO_INCREMENT=89 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_wc_orders_meta`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_wc_orders_meta` WRITE;
/*!40000 ALTER TABLE `wp_wc_orders_meta` DISABLE KEYS */;
INSERT INTO `wp_wc_orders_meta` VALUES
(1,73,'_shipping_hash','8e56ff680ddd7e232a31b1e6766c191f'),
(2,73,'_coupons_hash','d751713988987e9331980363e24189ce'),
(3,73,'_fees_hash','d751713988987e9331980363e24189ce'),
(4,73,'_taxes_hash','fe3bd06b03eaadcc04b41fb9809de73c'),
(5,73,'is_vat_exempt','no'),
(6,73,'_billing_address_index','Camille Martin  12 rue de la Monnaie  Rennes 35 35000 FR camille.martin@exemple.test 0200000000'),
(7,73,'_shipping_address_index','Camille Martin  12 rue de la Monnaie  Rennes 35 35000 FR '),
(9,73,'_debug_log_source_pending_deletion','place-order-debug-bffa091a'),
(10,74,'_shipping_hash','8e56ff680ddd7e232a31b1e6766c191f'),
(11,74,'_coupons_hash','d751713988987e9331980363e24189ce'),
(12,74,'_fees_hash','d751713988987e9331980363e24189ce'),
(13,74,'_taxes_hash','fe3bd06b03eaadcc04b41fb9809de73c'),
(14,74,'is_vat_exempt','no'),
(15,74,'_billing_address_index','Camille Martin  12 rue de la Monnaie  Rennes 35 35000 FR camille.martin@exemple.test 0200000000'),
(16,74,'_shipping_address_index','Camille Martin  12 rue de la Monnaie  Rennes 35 35000 FR '),
(18,74,'_debug_log_source_pending_deletion','place-order-debug-d51bd607'),
(19,75,'_shipping_hash','8e56ff680ddd7e232a31b1e6766c191f'),
(20,75,'_coupons_hash','d751713988987e9331980363e24189ce'),
(21,75,'_fees_hash','d751713988987e9331980363e24189ce'),
(22,75,'_taxes_hash','fe3bd06b03eaadcc04b41fb9809de73c'),
(23,75,'is_vat_exempt','no'),
(24,75,'_billing_address_index','Camille Martin  12 rue de la Monnaie  Rennes 35 35000 FR camille.martin@exemple.test 0200000000'),
(25,75,'_shipping_address_index','Camille Martin  12 rue de la Monnaie  Rennes 35 35000 FR '),
(27,75,'_debug_log_source_pending_deletion','place-order-debug-03ccdfa8'),
(28,76,'_shipping_hash','8e56ff680ddd7e232a31b1e6766c191f'),
(29,76,'_coupons_hash','d751713988987e9331980363e24189ce'),
(30,76,'_fees_hash','d751713988987e9331980363e24189ce'),
(31,76,'_taxes_hash','fe3bd06b03eaadcc04b41fb9809de73c'),
(32,76,'is_vat_exempt','no'),
(33,76,'_billing_address_index','Camille Martin  12 rue de la Monnaie  Rennes 35 35000 FR camille.martin@exemple.test 0200000000'),
(34,76,'_shipping_address_index','Camille Martin  12 rue de la Monnaie  Rennes 35 35000 FR '),
(36,76,'_debug_log_source_pending_deletion','place-order-debug-6b29bf3f'),
(37,86,'_shipping_hash','8e56ff680ddd7e232a31b1e6766c191f'),
(38,86,'_coupons_hash','d751713988987e9331980363e24189ce'),
(39,86,'_fees_hash','d751713988987e9331980363e24189ce'),
(40,86,'_taxes_hash','fe3bd06b03eaadcc04b41fb9809de73c'),
(41,86,'is_vat_exempt','no'),
(42,86,'_billing_address_index','Camille Martin  12 rue de la Monnaie  Rennes 35 35000 FR camille.martin@exemple.test 0200000000'),
(43,86,'_shipping_address_index','Camille Martin  12 rue de la Monnaie  Rennes 35 35000 FR '),
(45,86,'_debug_log_source_pending_deletion','place-order-debug-23492a11'),
(46,87,'_shipping_hash','6e61f6fc554af760644c9797093f6b41'),
(47,87,'_coupons_hash','a5d1c42ccd51a3fb55c042fb104f4109'),
(48,87,'_fees_hash','d751713988987e9331980363e24189ce'),
(49,87,'_taxes_hash','aac3f593932ebc8512efce090c35c2a2'),
(50,87,'is_vat_exempt','no'),
(51,87,'_billing_address_index','Camille Testeur  12 rue Fictive  Rennes  35000 FR camille.testeur@exemple.test 0600000000'),
(52,87,'_shipping_address_index','Camille Testeur  12 rue Fictive  Rennes  35000 FR 0600000000'),
(54,87,'_wc_order_attribution_source_type','typein'),
(55,87,'_wc_order_attribution_utm_source','(direct)'),
(56,87,'_wc_order_attribution_session_entry','http://localhost:8080/'),
(57,87,'_wc_order_attribution_session_start_time','2026-12-07 16:03:20'),
(58,87,'_wc_order_attribution_session_pages','12'),
(59,87,'_wc_order_attribution_session_count','1'),
(60,87,'_wc_order_attribution_user_agent','Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/158.0.0.0 Safari/537.36'),
(61,87,'_wc_order_attribution_device_type','Desktop'),
(62,87,'_debug_log_source_pending_deletion','place-order-debug-5806da50'),
(63,92,'_shipping_hash','db2da6093532ac883279e740bdf18596'),
(64,92,'_coupons_hash','d751713988987e9331980363e24189ce'),
(65,92,'_fees_hash','d751713988987e9331980363e24189ce'),
(66,92,'_taxes_hash','c43ebb858081b07b24701fe388133876'),
(67,92,'is_vat_exempt','no'),
(68,92,'_billing_address_index','Camille Testeur  1 rue Fictive  Rennes  35000 FR camille.test-t007@example.test 0600000000'),
(69,92,'_shipping_address_index','Camille Testeur  1 rue Fictive  Rennes  35000 FR 0600000000'),
(71,92,'_wc_order_attribution_source_type','typein'),
(72,92,'_wc_order_attribution_utm_source','(direct)'),
(73,92,'_wc_order_attribution_session_entry','http://localhost:8080/'),
(74,92,'_wc_order_attribution_session_start_time','2026-12-08 11:44:30'),
(75,92,'_wc_order_attribution_session_pages','11'),
(76,92,'_wc_order_attribution_session_count','1'),
(77,92,'_wc_order_attribution_user_agent','Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/159.0.8154.6 Safari/537.36'),
(78,92,'_wc_order_attribution_device_type','Desktop'),
(79,92,'_debug_log_source_pending_deletion','place-order-debug-ff76b4b5'),
(80,93,'_shipping_hash','8e56ff680ddd7e232a31b1e6766c191f'),
(81,93,'_coupons_hash','d751713988987e9331980363e24189ce'),
(82,93,'_fees_hash','d751713988987e9331980363e24189ce'),
(83,93,'_taxes_hash','fe3bd06b03eaadcc04b41fb9809de73c'),
(84,93,'is_vat_exempt','no'),
(85,93,'_billing_address_index','Camille Martin  12 rue de la Monnaie  Rennes 35 35000 FR camille.martin@exemple.test 0200000000'),
(86,93,'_shipping_address_index','Camille Martin  12 rue de la Monnaie  Rennes 35 35000 FR '),
(88,93,'_debug_log_source_pending_deletion','place-order-debug-9e836815');
/*!40000 ALTER TABLE `wp_wc_orders_meta` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `wp_wc_product_attributes_lookup`
--

DROP TABLE IF EXISTS `wp_wc_product_attributes_lookup`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wc_product_attributes_lookup` (
  `product_id` bigint(20) NOT NULL,
  `product_or_parent_id` bigint(20) NOT NULL,
  `taxonomy` varchar(32) NOT NULL,
  `term_id` bigint(20) NOT NULL,
  `is_variation_attribute` tinyint(1) NOT NULL,
  `in_stock` tinyint(1) NOT NULL,
  PRIMARY KEY (`product_or_parent_id`,`term_id`,`product_id`,`taxonomy`),
  KEY `is_variation_attribute_term_id` (`is_variation_attribute`,`term_id`),
  KEY `taxonomy_term_id_in_stock_product_or_parent_id` (`taxonomy`,`term_id`,`in_stock`,`product_or_parent_id`),
  KEY `product_id` (`product_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_wc_product_attributes_lookup`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_wc_product_attributes_lookup` WRITE;
/*!40000 ALTER TABLE `wp_wc_product_attributes_lookup` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wc_product_attributes_lookup` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `wp_wc_product_download_directories`
--

DROP TABLE IF EXISTS `wp_wc_product_download_directories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wc_product_download_directories` (
  `url_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `url` varchar(256) NOT NULL,
  `enabled` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`url_id`),
  KEY `url` (`url`(191))
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_wc_product_download_directories`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_wc_product_download_directories` WRITE;
/*!40000 ALTER TABLE `wp_wc_product_download_directories` DISABLE KEYS */;
INSERT INTO `wp_wc_product_download_directories` VALUES
(1,'file:///var/www/html/wp-content/uploads/woocommerce_uploads/',1),
(2,'http://localhost:8080/wp-content/uploads/woocommerce_uploads/',1);
/*!40000 ALTER TABLE `wp_wc_product_download_directories` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `wp_wc_product_meta_lookup`
--

DROP TABLE IF EXISTS `wp_wc_product_meta_lookup`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wc_product_meta_lookup` (
  `product_id` bigint(20) NOT NULL,
  `sku` varchar(100) DEFAULT '',
  `global_unique_id` varchar(100) DEFAULT '',
  `virtual` tinyint(1) DEFAULT 0,
  `downloadable` tinyint(1) DEFAULT 0,
  `min_price` decimal(19,4) DEFAULT NULL,
  `max_price` decimal(19,4) DEFAULT NULL,
  `onsale` tinyint(1) DEFAULT 0,
  `stock_quantity` double DEFAULT NULL,
  `stock_status` varchar(100) DEFAULT 'instock',
  `rating_count` bigint(20) DEFAULT 0,
  `average_rating` decimal(3,2) DEFAULT 0.00,
  `total_sales` bigint(20) DEFAULT 0,
  `tax_status` varchar(100) DEFAULT 'taxable',
  `tax_class` varchar(100) DEFAULT '',
  PRIMARY KEY (`product_id`),
  KEY `virtual` (`virtual`),
  KEY `downloadable` (`downloadable`),
  KEY `stock_status` (`stock_status`),
  KEY `stock_quantity` (`stock_quantity`),
  KEY `onsale` (`onsale`),
  KEY `min_max_price` (`min_price`,`max_price`),
  KEY `sku` (`sku`(50)),
  KEY `global_unique_id` (`global_unique_id`(50))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_wc_product_meta_lookup`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_wc_product_meta_lookup` WRITE;
/*!40000 ALTER TABLE `wp_wc_product_meta_lookup` DISABLE KEYS */;
INSERT INTO `wp_wc_product_meta_lookup` VALUES
(29,'VC-VILLE-001','',0,0,649.0000,649.0000,0,5,'instock',0,0.00,1,'taxable',''),
(30,'VC-VAE-001','',0,0,1899.0000,1899.0000,1,4,'instock',0,0.00,0,'taxable',''),
(31,'VC-VTC-001','',0,0,799.0000,829.0000,0,NULL,'instock',0,0.00,1,'taxable',''),
(32,'VC-VTC-001-S-NOIR','',0,0,799.0000,799.0000,0,2,'instock',0,0.00,0,'taxable','parent'),
(33,'VC-VTC-001-M-NOIR','',0,0,799.0000,799.0000,0,5,'instock',0,0.00,0,'taxable','parent'),
(34,'VC-VTC-001-M-BLEU','',0,0,819.0000,819.0000,0,2,'instock',0,0.00,0,'taxable','parent'),
(35,'VC-VTC-001-L-BLEU','',0,0,829.0000,829.0000,0,4,'instock',0,0.00,0,'taxable','parent'),
(36,'VC-ROUTE-001','',0,0,1290.0000,1290.0000,0,3,'instock',0,0.00,0,'taxable',''),
(37,'VC-ENF-001','',0,0,279.0000,279.0000,0,0,'outofstock',0,0.00,0,'taxable',''),
(38,'AC-CASQ-001','',0,0,69.9000,69.9000,0,15,'instock',0,0.00,0,'taxable',''),
(39,'AC-ANTI-001','',0,0,49.9000,49.9000,0,20,'instock',0,0.00,0,'taxable',''),
(40,'AC-ECL-001','',0,0,34.9000,34.9000,0,24,'instock',0,0.00,1,'taxable',''),
(41,'AC-SAC-001','',0,0,59.0000,59.0000,0,10,'instock',0,0.00,0,'taxable',''),
(42,'AC-POMP-001','',0,0,29.9000,29.9000,0,6,'instock',0,0.00,6,'taxable',''),
(43,'AT-REV-ESS','',1,0,49.0000,49.0000,0,20,'instock',0,0.00,0,'taxable',''),
(44,'AT-REV-COMP','',1,0,99.0000,99.0000,0,10,'instock',0,0.00,0,'taxable',''),
(45,'AT-CREV','',1,0,15.0000,15.0000,0,30,'instock',0,0.00,0,'taxable','');
/*!40000 ALTER TABLE `wp_wc_product_meta_lookup` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `wp_wc_rate_limits`
--

DROP TABLE IF EXISTS `wp_wc_rate_limits`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wc_rate_limits` (
  `rate_limit_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `rate_limit_key` varchar(200) NOT NULL,
  `rate_limit_expiry` bigint(20) unsigned NOT NULL,
  `rate_limit_remaining` smallint(10) NOT NULL DEFAULT 0,
  PRIMARY KEY (`rate_limit_id`),
  UNIQUE KEY `rate_limit_key` (`rate_limit_key`(191))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_wc_rate_limits`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_wc_rate_limits` WRITE;
/*!40000 ALTER TABLE `wp_wc_rate_limits` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wc_rate_limits` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `wp_wc_reserved_stock`
--

DROP TABLE IF EXISTS `wp_wc_reserved_stock`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wc_reserved_stock` (
  `order_id` bigint(20) NOT NULL,
  `product_id` bigint(20) NOT NULL,
  `stock_quantity` double NOT NULL DEFAULT 0,
  `timestamp` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `expires` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  PRIMARY KEY (`order_id`,`product_id`),
  KEY `product_id_expires` (`product_id`,`expires`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_wc_reserved_stock`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_wc_reserved_stock` WRITE;
/*!40000 ALTER TABLE `wp_wc_reserved_stock` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wc_reserved_stock` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `wp_wc_stock_notificationmeta`
--

DROP TABLE IF EXISTS `wp_wc_stock_notificationmeta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wc_stock_notificationmeta` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `notification_id` bigint(20) unsigned NOT NULL,
  `meta_key` varchar(255) DEFAULT NULL,
  `meta_value` longtext DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `notification_id` (`notification_id`),
  KEY `meta_key` (`meta_key`(191))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_wc_stock_notificationmeta`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_wc_stock_notificationmeta` WRITE;
/*!40000 ALTER TABLE `wp_wc_stock_notificationmeta` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wc_stock_notificationmeta` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `wp_wc_stock_notifications`
--

DROP TABLE IF EXISTS `wp_wc_stock_notifications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wc_stock_notifications` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `product_id` bigint(20) unsigned NOT NULL,
  `user_id` bigint(20) unsigned NOT NULL,
  `user_email` varchar(100) NOT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'pending',
  `date_created_gmt` datetime DEFAULT NULL,
  `date_modified_gmt` datetime DEFAULT NULL,
  `date_confirmed_gmt` datetime DEFAULT NULL,
  `date_last_attempt_gmt` datetime DEFAULT NULL,
  `date_notified_gmt` datetime DEFAULT NULL,
  `date_cancelled_gmt` datetime DEFAULT NULL,
  `cancellation_source` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `product_status_attempt` (`product_id`,`status`,`date_last_attempt_gmt`,`id`),
  KEY `user_lookup` (`user_id`,`product_id`,`status`),
  KEY `email_lookup` (`user_email`,`product_id`,`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_wc_stock_notifications`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_wc_stock_notifications` WRITE;
/*!40000 ALTER TABLE `wp_wc_stock_notifications` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wc_stock_notifications` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `wp_wc_tax_rate_classes`
--

DROP TABLE IF EXISTS `wp_wc_tax_rate_classes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wc_tax_rate_classes` (
  `tax_rate_class_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(200) NOT NULL DEFAULT '',
  `slug` varchar(200) NOT NULL DEFAULT '',
  PRIMARY KEY (`tax_rate_class_id`),
  UNIQUE KEY `slug` (`slug`(191))
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_wc_tax_rate_classes`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_wc_tax_rate_classes` WRITE;
/*!40000 ALTER TABLE `wp_wc_tax_rate_classes` DISABLE KEYS */;
INSERT INTO `wp_wc_tax_rate_classes` VALUES
(1,'Reduced rate','reduced-rate'),
(2,'Zero rate','zero-rate');
/*!40000 ALTER TABLE `wp_wc_tax_rate_classes` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `wp_wc_webhooks`
--

DROP TABLE IF EXISTS `wp_wc_webhooks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wc_webhooks` (
  `webhook_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `status` varchar(200) NOT NULL,
  `name` text NOT NULL,
  `user_id` bigint(20) unsigned NOT NULL,
  `delivery_url` text NOT NULL,
  `secret` text NOT NULL,
  `topic` varchar(200) NOT NULL,
  `date_created` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `date_created_gmt` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `date_modified` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `date_modified_gmt` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `api_version` smallint(4) NOT NULL,
  `failure_count` smallint(10) NOT NULL DEFAULT 0,
  `pending_delivery` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`webhook_id`),
  KEY `user_id` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_wc_webhooks`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_wc_webhooks` WRITE;
/*!40000 ALTER TABLE `wp_wc_webhooks` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wc_webhooks` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `wp_woocommerce_api_keys`
--

DROP TABLE IF EXISTS `wp_woocommerce_api_keys`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_woocommerce_api_keys` (
  `key_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned NOT NULL,
  `description` varchar(200) DEFAULT NULL,
  `permissions` varchar(10) NOT NULL,
  `consumer_key` char(64) NOT NULL,
  `consumer_secret` char(43) NOT NULL,
  `nonces` longtext DEFAULT NULL,
  `truncated_key` char(7) NOT NULL,
  `last_access` datetime DEFAULT NULL,
  PRIMARY KEY (`key_id`),
  KEY `consumer_key` (`consumer_key`),
  KEY `consumer_secret` (`consumer_secret`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_woocommerce_api_keys`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_woocommerce_api_keys` WRITE;
/*!40000 ALTER TABLE `wp_woocommerce_api_keys` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_woocommerce_api_keys` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `wp_woocommerce_attribute_taxonomies`
--

DROP TABLE IF EXISTS `wp_woocommerce_attribute_taxonomies`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_woocommerce_attribute_taxonomies` (
  `attribute_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `attribute_name` varchar(200) NOT NULL,
  `attribute_label` varchar(200) DEFAULT NULL,
  `attribute_type` varchar(20) NOT NULL,
  `attribute_orderby` varchar(20) NOT NULL,
  `attribute_public` int(1) NOT NULL DEFAULT 1,
  PRIMARY KEY (`attribute_id`),
  KEY `attribute_name` (`attribute_name`(20))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_woocommerce_attribute_taxonomies`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_woocommerce_attribute_taxonomies` WRITE;
/*!40000 ALTER TABLE `wp_woocommerce_attribute_taxonomies` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_woocommerce_attribute_taxonomies` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `wp_woocommerce_downloadable_product_permissions`
--

DROP TABLE IF EXISTS `wp_woocommerce_downloadable_product_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_woocommerce_downloadable_product_permissions` (
  `permission_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `download_id` varchar(36) NOT NULL,
  `product_id` bigint(20) unsigned NOT NULL,
  `order_id` bigint(20) unsigned NOT NULL DEFAULT 0,
  `order_key` varchar(200) NOT NULL,
  `user_email` varchar(200) NOT NULL,
  `user_id` bigint(20) unsigned DEFAULT NULL,
  `downloads_remaining` varchar(9) DEFAULT NULL,
  `access_granted` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `access_expires` datetime DEFAULT NULL,
  `download_count` bigint(20) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`permission_id`),
  KEY `download_order_key_product` (`product_id`,`order_id`,`order_key`(16),`download_id`),
  KEY `download_order_product` (`download_id`,`order_id`,`product_id`),
  KEY `order_id` (`order_id`),
  KEY `user_order_remaining_expires` (`user_id`,`order_id`,`downloads_remaining`,`access_expires`),
  KEY `idx_user_email` (`user_email`(100))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_woocommerce_downloadable_product_permissions`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_woocommerce_downloadable_product_permissions` WRITE;
/*!40000 ALTER TABLE `wp_woocommerce_downloadable_product_permissions` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_woocommerce_downloadable_product_permissions` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `wp_woocommerce_log`
--

DROP TABLE IF EXISTS `wp_woocommerce_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_woocommerce_log` (
  `log_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `timestamp` datetime NOT NULL,
  `level` smallint(4) NOT NULL,
  `source` varchar(200) NOT NULL,
  `message` longtext NOT NULL,
  `context` longtext DEFAULT NULL,
  PRIMARY KEY (`log_id`),
  KEY `level` (`level`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_woocommerce_log`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_woocommerce_log` WRITE;
/*!40000 ALTER TABLE `wp_woocommerce_log` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_woocommerce_log` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `wp_woocommerce_order_itemmeta`
--

DROP TABLE IF EXISTS `wp_woocommerce_order_itemmeta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_woocommerce_order_itemmeta` (
  `meta_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `order_item_id` bigint(20) unsigned NOT NULL,
  `meta_key` varchar(255) DEFAULT NULL,
  `meta_value` longtext DEFAULT NULL,
  PRIMARY KEY (`meta_id`),
  KEY `order_item_id` (`order_item_id`),
  KEY `meta_key` (`meta_key`(32))
) ENGINE=InnoDB AUTO_INCREMENT=192 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_woocommerce_order_itemmeta`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_woocommerce_order_itemmeta` WRITE;
/*!40000 ALTER TABLE `wp_woocommerce_order_itemmeta` DISABLE KEYS */;
INSERT INTO `wp_woocommerce_order_itemmeta` VALUES
(1,1,'rate_id','1'),
(2,1,'label','TVA'),
(3,1,'compound',''),
(4,1,'tax_amount','4.98'),
(5,1,'shipping_tax_amount','0.82'),
(6,1,'rate_percent','20'),
(7,2,'_product_id','42'),
(8,2,'_variation_id','0'),
(9,2,'_qty','1'),
(10,2,'_tax_class',''),
(11,2,'_line_subtotal','24.916667'),
(12,2,'_line_subtotal_tax','4.98'),
(13,2,'_line_total','24.916667'),
(14,2,'_line_tax','4.98'),
(15,2,'_line_tax_data','a:2:{s:5:\"total\";a:1:{i:1;s:8:\"4.983333\";}s:8:\"subtotal\";a:1:{i:1;s:8:\"4.983333\";}}'),
(16,3,'method_id','flat_rate'),
(17,3,'instance_id','2'),
(18,3,'cost','4.083333'),
(19,3,'total_tax','0.82'),
(20,3,'taxes','a:1:{s:5:\"total\";a:1:{i:1;s:8:\"0.816667\";}}'),
(21,3,'Articles','Pompe haute pression avec manomètre &times; 1'),
(22,2,'_reduced_stock','1'),
(23,4,'rate_id','1'),
(24,4,'label','TVA'),
(25,4,'compound',''),
(26,4,'tax_amount','4.98'),
(27,4,'shipping_tax_amount','0.82'),
(28,4,'rate_percent','20'),
(29,5,'_product_id','42'),
(30,5,'_variation_id','0'),
(31,5,'_qty','1'),
(32,5,'_tax_class',''),
(33,5,'_line_subtotal','24.916667'),
(34,5,'_line_subtotal_tax','4.98'),
(35,5,'_line_total','24.916667'),
(36,5,'_line_tax','4.98'),
(37,5,'_line_tax_data','a:2:{s:5:\"total\";a:1:{i:1;s:8:\"4.983333\";}s:8:\"subtotal\";a:1:{i:1;s:8:\"4.983333\";}}'),
(38,6,'method_id','flat_rate'),
(39,6,'instance_id','2'),
(40,6,'cost','4.083333'),
(41,6,'total_tax','0.82'),
(42,6,'taxes','a:1:{s:5:\"total\";a:1:{i:1;s:8:\"0.816667\";}}'),
(43,6,'Articles','Pompe haute pression avec manomètre &times; 1'),
(44,5,'_reduced_stock','1'),
(45,7,'rate_id','1'),
(46,7,'label','TVA'),
(47,7,'compound',''),
(48,7,'tax_amount','4.98'),
(49,7,'shipping_tax_amount','0.82'),
(50,7,'rate_percent','20'),
(51,8,'_product_id','42'),
(52,8,'_variation_id','0'),
(53,8,'_qty','1'),
(54,8,'_tax_class',''),
(55,8,'_line_subtotal','24.916667'),
(56,8,'_line_subtotal_tax','4.98'),
(57,8,'_line_total','24.916667'),
(58,8,'_line_tax','4.98'),
(59,8,'_line_tax_data','a:2:{s:5:\"total\";a:1:{i:1;s:8:\"4.983333\";}s:8:\"subtotal\";a:1:{i:1;s:8:\"4.983333\";}}'),
(60,9,'method_id','flat_rate'),
(61,9,'instance_id','2'),
(62,9,'cost','4.083333'),
(63,9,'total_tax','0.82'),
(64,9,'taxes','a:1:{s:5:\"total\";a:1:{i:1;s:8:\"0.816667\";}}'),
(65,9,'Articles','Pompe haute pression avec manomètre &times; 1'),
(66,8,'_reduced_stock','1'),
(67,10,'rate_id','1'),
(68,10,'label','TVA'),
(69,10,'compound',''),
(70,10,'tax_amount','4.98'),
(71,10,'shipping_tax_amount','0.82'),
(72,10,'rate_percent','20'),
(73,11,'_product_id','42'),
(74,11,'_variation_id','0'),
(75,11,'_qty','1'),
(76,11,'_tax_class',''),
(77,11,'_line_subtotal','24.916667'),
(78,11,'_line_subtotal_tax','4.98'),
(79,11,'_line_total','24.916667'),
(80,11,'_line_tax','4.98'),
(81,11,'_line_tax_data','a:2:{s:5:\"total\";a:1:{i:1;s:8:\"4.983333\";}s:8:\"subtotal\";a:1:{i:1;s:8:\"4.983333\";}}'),
(82,12,'method_id','flat_rate'),
(83,12,'instance_id','2'),
(84,12,'cost','4.083333'),
(85,12,'total_tax','0.82'),
(86,12,'taxes','a:1:{s:5:\"total\";a:1:{i:1;s:8:\"0.816667\";}}'),
(87,12,'Articles','Pompe haute pression avec manomètre &times; 1'),
(88,11,'_reduced_stock','1'),
(89,13,'rate_id','1'),
(90,13,'label','TVA'),
(91,13,'compound',''),
(92,13,'tax_amount','4.98'),
(93,13,'shipping_tax_amount','0.82'),
(94,13,'rate_percent','20'),
(95,14,'_product_id','42'),
(96,14,'_variation_id','0'),
(97,14,'_qty','1'),
(98,14,'_tax_class',''),
(99,14,'_line_subtotal','24.916667'),
(100,14,'_line_subtotal_tax','4.98'),
(101,14,'_line_total','24.916667'),
(102,14,'_line_tax','4.98'),
(103,14,'_line_tax_data','a:2:{s:5:\"total\";a:1:{i:1;s:8:\"4.983333\";}s:8:\"subtotal\";a:1:{i:1;s:8:\"4.983333\";}}'),
(104,15,'method_id','flat_rate'),
(105,15,'instance_id','2'),
(106,15,'cost','4.083333'),
(107,15,'total_tax','0.82'),
(108,15,'taxes','a:1:{s:5:\"total\";a:1:{i:1;s:8:\"0.816667\";}}'),
(109,15,'Articles','Pompe haute pression avec manomètre &times; 1'),
(110,14,'_reduced_stock','1'),
(111,16,'rate_id','1'),
(112,16,'label','TVA'),
(113,16,'compound',''),
(114,16,'tax_amount','125.08'),
(115,16,'shipping_tax_amount','0'),
(116,16,'rate_percent','20'),
(117,17,'_product_id','40'),
(118,17,'_variation_id','0'),
(119,17,'_qty','1'),
(120,17,'_tax_class',''),
(121,17,'_line_subtotal','29.083333'),
(122,17,'_line_subtotal_tax','5.82'),
(123,17,'_line_total','26.175'),
(124,17,'_line_tax','5.23'),
(125,17,'_line_tax_data','a:2:{s:5:\"total\";a:1:{i:1;s:5:\"5.235\";}s:8:\"subtotal\";a:1:{i:1;s:8:\"5.816667\";}}'),
(126,18,'_product_id','31'),
(127,18,'_variation_id','32'),
(128,18,'_qty','1'),
(129,18,'_tax_class',''),
(130,18,'_line_subtotal','665.833333'),
(131,18,'_line_subtotal_tax','133.17'),
(132,18,'_line_total','599.25'),
(133,18,'_line_tax','119.85'),
(134,18,'_line_tax_data','a:2:{s:5:\"total\";a:1:{i:1;s:6:\"119.85\";}s:8:\"subtotal\";a:1:{i:1;s:10:\"133.166667\";}}'),
(135,18,'taille','S'),
(136,18,'couleur','Noir'),
(137,19,'method_id','free_shipping'),
(138,19,'instance_id','1'),
(139,19,'cost','0'),
(140,19,'total_tax','0'),
(141,19,'taxes','a:1:{s:5:\"total\";a:1:{i:1;s:1:\"0\";}}'),
(142,19,'Articles','Kit d\'éclairage USB avant et arrière &times; 1, VTC Prévalaye - S, Noir &times; 1'),
(143,20,'discount_amount','69.49'),
(144,20,'discount_amount_tax','13.9'),
(145,20,'coupon_info','[46,\"bienvenue10\",\"percent\",10]'),
(146,17,'_reduced_stock','1'),
(147,18,'_reduced_stock','1'),
(148,21,'rate_id','1'),
(149,21,'label','TVA'),
(150,21,'compound',''),
(151,21,'tax_amount','108.17'),
(152,21,'shipping_tax_amount','0'),
(153,21,'rate_percent','20'),
(154,22,'_product_id','29'),
(155,22,'_variation_id','0'),
(156,22,'_qty','1'),
(157,22,'_tax_class',''),
(158,22,'_line_subtotal','540.833333'),
(159,22,'_line_subtotal_tax','108.17'),
(160,22,'_line_total','540.833333'),
(161,22,'_line_tax','108.17'),
(162,22,'_line_tax_data','a:2:{s:5:\"total\";a:1:{i:1;s:10:\"108.166667\";}s:8:\"subtotal\";a:1:{i:1;s:10:\"108.166667\";}}'),
(163,23,'method_id','free_shipping'),
(164,23,'instance_id','1'),
(165,23,'cost','0'),
(166,23,'total_tax','0'),
(167,23,'taxes','a:1:{s:5:\"total\";a:1:{i:1;s:1:\"0\";}}'),
(168,23,'Articles','Vélo de ville Quai Saint-Cyr &times; 1'),
(169,22,'_reduced_stock','1'),
(170,24,'rate_id','1'),
(171,24,'label','TVA'),
(172,24,'compound',''),
(173,24,'tax_amount','4.98'),
(174,24,'shipping_tax_amount','0.82'),
(175,24,'rate_percent','20'),
(176,25,'_product_id','42'),
(177,25,'_variation_id','0'),
(178,25,'_qty','1'),
(179,25,'_tax_class',''),
(180,25,'_line_subtotal','24.916667'),
(181,25,'_line_subtotal_tax','4.98'),
(182,25,'_line_total','24.916667'),
(183,25,'_line_tax','4.98'),
(184,25,'_line_tax_data','a:2:{s:5:\"total\";a:1:{i:1;s:8:\"4.983333\";}s:8:\"subtotal\";a:1:{i:1;s:8:\"4.983333\";}}'),
(185,26,'method_id','flat_rate'),
(186,26,'instance_id','2'),
(187,26,'cost','4.083333'),
(188,26,'total_tax','0.82'),
(189,26,'taxes','a:1:{s:5:\"total\";a:1:{i:1;s:8:\"0.816667\";}}'),
(190,26,'Articles','Pompe haute pression avec manomètre &times; 1'),
(191,25,'_reduced_stock','1');
/*!40000 ALTER TABLE `wp_woocommerce_order_itemmeta` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `wp_woocommerce_order_items`
--

DROP TABLE IF EXISTS `wp_woocommerce_order_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_woocommerce_order_items` (
  `order_item_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `order_item_name` text NOT NULL,
  `order_item_type` varchar(200) NOT NULL DEFAULT '',
  `order_id` bigint(20) unsigned NOT NULL,
  PRIMARY KEY (`order_item_id`),
  KEY `order_id` (`order_id`)
) ENGINE=InnoDB AUTO_INCREMENT=27 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_woocommerce_order_items`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_woocommerce_order_items` WRITE;
/*!40000 ALTER TABLE `wp_woocommerce_order_items` DISABLE KEYS */;
INSERT INTO `wp_woocommerce_order_items` VALUES
(1,'FR-TVA-1','tax',73),
(2,'Pompe haute pression avec manomètre','line_item',73),
(3,'Point relais (3-5 jours ouvrés)','shipping',73),
(4,'FR-TVA-1','tax',74),
(5,'Pompe haute pression avec manomètre','line_item',74),
(6,'Point relais (3-5 jours ouvrés)','shipping',74),
(7,'FR-TVA-1','tax',75),
(8,'Pompe haute pression avec manomètre','line_item',75),
(9,'Point relais (3-5 jours ouvrés)','shipping',75),
(10,'FR-TVA-1','tax',76),
(11,'Pompe haute pression avec manomètre','line_item',76),
(12,'Point relais (3-5 jours ouvrés)','shipping',76),
(13,'FR-TVA-1','tax',86),
(14,'Pompe haute pression avec manomètre','line_item',86),
(15,'Point relais (3-5 jours ouvrés)','shipping',86),
(16,'FR-TVA-1','tax',87),
(17,'Kit d\'éclairage USB avant et arrière','line_item',87),
(18,'VTC Prévalaye - S, Noir','line_item',87),
(19,'Colissimo offert (48-72 h, dès 50 €)','shipping',87),
(20,'bienvenue10','coupon',87),
(21,'FR-TVA-1','tax',92),
(22,'Vélo de ville Quai Saint-Cyr','line_item',92),
(23,'Colissimo offert (48-72 h, dès 50 €)','shipping',92),
(24,'FR-TVA-1','tax',93),
(25,'Pompe haute pression avec manomètre','line_item',93),
(26,'Point relais (3-5 jours ouvrés)','shipping',93);
/*!40000 ALTER TABLE `wp_woocommerce_order_items` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `wp_woocommerce_payment_tokenmeta`
--

DROP TABLE IF EXISTS `wp_woocommerce_payment_tokenmeta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_woocommerce_payment_tokenmeta` (
  `meta_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `payment_token_id` bigint(20) unsigned NOT NULL,
  `meta_key` varchar(255) DEFAULT NULL,
  `meta_value` longtext DEFAULT NULL,
  PRIMARY KEY (`meta_id`),
  KEY `payment_token_id` (`payment_token_id`),
  KEY `meta_key` (`meta_key`(32))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_woocommerce_payment_tokenmeta`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_woocommerce_payment_tokenmeta` WRITE;
/*!40000 ALTER TABLE `wp_woocommerce_payment_tokenmeta` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_woocommerce_payment_tokenmeta` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `wp_woocommerce_payment_tokens`
--

DROP TABLE IF EXISTS `wp_woocommerce_payment_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_woocommerce_payment_tokens` (
  `token_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `gateway_id` varchar(200) NOT NULL,
  `token` text NOT NULL,
  `user_id` bigint(20) unsigned NOT NULL DEFAULT 0,
  `type` varchar(200) NOT NULL,
  `is_default` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`token_id`),
  KEY `user_id` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_woocommerce_payment_tokens`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_woocommerce_payment_tokens` WRITE;
/*!40000 ALTER TABLE `wp_woocommerce_payment_tokens` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_woocommerce_payment_tokens` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `wp_woocommerce_sessions`
--

DROP TABLE IF EXISTS `wp_woocommerce_sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_woocommerce_sessions` (
  `session_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `session_key` char(32) NOT NULL,
  `session_value` longtext NOT NULL,
  `session_expiry` bigint(20) unsigned NOT NULL,
  PRIMARY KEY (`session_id`),
  UNIQUE KEY `session_key` (`session_key`),
  KEY `session_expiry` (`session_expiry`)
) ENGINE=InnoDB AUTO_INCREMENT=256 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_woocommerce_sessions`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_woocommerce_sessions` WRITE;
/*!40000 ALTER TABLE `wp_woocommerce_sessions` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_woocommerce_sessions` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `wp_woocommerce_shipping_zone_locations`
--

DROP TABLE IF EXISTS `wp_woocommerce_shipping_zone_locations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_woocommerce_shipping_zone_locations` (
  `location_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `zone_id` bigint(20) unsigned NOT NULL,
  `location_code` varchar(200) NOT NULL,
  `location_type` varchar(40) NOT NULL,
  PRIMARY KEY (`location_id`),
  KEY `zone_id` (`zone_id`),
  KEY `location_type_code` (`location_type`(10),`location_code`(20))
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_woocommerce_shipping_zone_locations`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_woocommerce_shipping_zone_locations` WRITE;
/*!40000 ALTER TABLE `wp_woocommerce_shipping_zone_locations` DISABLE KEYS */;
INSERT INTO `wp_woocommerce_shipping_zone_locations` VALUES
(18,1,'FR','country');
/*!40000 ALTER TABLE `wp_woocommerce_shipping_zone_locations` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `wp_woocommerce_shipping_zone_methods`
--

DROP TABLE IF EXISTS `wp_woocommerce_shipping_zone_methods`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_woocommerce_shipping_zone_methods` (
  `zone_id` bigint(20) unsigned NOT NULL,
  `instance_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `method_id` varchar(200) NOT NULL,
  `method_order` bigint(20) unsigned NOT NULL,
  `is_enabled` tinyint(1) NOT NULL DEFAULT 1,
  PRIMARY KEY (`instance_id`),
  KEY `zone_id` (`zone_id`),
  KEY `method_id` (`method_id`(20))
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_woocommerce_shipping_zone_methods`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_woocommerce_shipping_zone_methods` WRITE;
/*!40000 ALTER TABLE `wp_woocommerce_shipping_zone_methods` DISABLE KEYS */;
INSERT INTO `wp_woocommerce_shipping_zone_methods` VALUES
(1,1,'free_shipping',0,1),
(1,2,'flat_rate',1,1),
(1,3,'flat_rate',2,1);
/*!40000 ALTER TABLE `wp_woocommerce_shipping_zone_methods` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `wp_woocommerce_shipping_zones`
--

DROP TABLE IF EXISTS `wp_woocommerce_shipping_zones`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_woocommerce_shipping_zones` (
  `zone_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `zone_name` varchar(200) NOT NULL,
  `zone_order` bigint(20) unsigned NOT NULL,
  PRIMARY KEY (`zone_id`),
  KEY `zone_order_id` (`zone_order`,`zone_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_woocommerce_shipping_zones`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_woocommerce_shipping_zones` WRITE;
/*!40000 ALTER TABLE `wp_woocommerce_shipping_zones` DISABLE KEYS */;
INSERT INTO `wp_woocommerce_shipping_zones` VALUES
(1,'France',0);
/*!40000 ALTER TABLE `wp_woocommerce_shipping_zones` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `wp_woocommerce_tax_rate_locations`
--

DROP TABLE IF EXISTS `wp_woocommerce_tax_rate_locations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_woocommerce_tax_rate_locations` (
  `location_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `location_code` varchar(200) NOT NULL,
  `tax_rate_id` bigint(20) unsigned NOT NULL,
  `location_type` varchar(40) NOT NULL,
  PRIMARY KEY (`location_id`),
  KEY `tax_rate_id` (`tax_rate_id`),
  KEY `location_type_code` (`location_type`(10),`location_code`(20))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_woocommerce_tax_rate_locations`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_woocommerce_tax_rate_locations` WRITE;
/*!40000 ALTER TABLE `wp_woocommerce_tax_rate_locations` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_woocommerce_tax_rate_locations` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `wp_woocommerce_tax_rates`
--

DROP TABLE IF EXISTS `wp_woocommerce_tax_rates`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_woocommerce_tax_rates` (
  `tax_rate_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `tax_rate_country` varchar(2) NOT NULL DEFAULT '',
  `tax_rate_state` varchar(200) NOT NULL DEFAULT '',
  `tax_rate` varchar(8) NOT NULL DEFAULT '',
  `tax_rate_name` varchar(200) NOT NULL DEFAULT '',
  `tax_rate_priority` bigint(20) unsigned NOT NULL,
  `tax_rate_compound` int(1) NOT NULL DEFAULT 0,
  `tax_rate_shipping` int(1) NOT NULL DEFAULT 1,
  `tax_rate_order` bigint(20) unsigned NOT NULL,
  `tax_rate_class` varchar(200) NOT NULL DEFAULT '',
  PRIMARY KEY (`tax_rate_id`),
  KEY `tax_rate_country` (`tax_rate_country`),
  KEY `tax_rate_state` (`tax_rate_state`(2)),
  KEY `tax_rate_class` (`tax_rate_class`(10)),
  KEY `tax_rate_priority` (`tax_rate_priority`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_woocommerce_tax_rates`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_woocommerce_tax_rates` WRITE;
/*!40000 ALTER TABLE `wp_woocommerce_tax_rates` DISABLE KEYS */;
INSERT INTO `wp_woocommerce_tax_rates` VALUES
(1,'FR','','20.0000','TVA',1,0,1,0,'');
/*!40000 ALTER TABLE `wp_woocommerce_tax_rates` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*M!100616 SET NOTE_VERBOSITY=@OLD_NOTE_VERBOSITY */;

-- Dump completed on 2026-12-08 12:24:30
