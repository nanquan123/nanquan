-- MySQL dump 10.13  Distrib 8.0.34, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: tlias
-- ------------------------------------------------------
-- Server version	8.0.34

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
-- Table structure for table `attendance`
--

DROP TABLE IF EXISTS `attendance`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `attendance` (
  `id` int NOT NULL AUTO_INCREMENT,
  `course_id` int NOT NULL COMMENT '课程ID',
  `student_id` int NOT NULL COMMENT '学员ID',
  `sign_type` tinyint DEFAULT '1' COMMENT '签到方式: 1班主任代签, 2扫码签到, 3签到码签到',
  `status` tinyint NOT NULL DEFAULT '0' COMMENT '考勤状态: 0未签到, 1正常, 2迟到, 3早退, 4缺勤, 5请假(已审批)',
  `sign_time` datetime DEFAULT NULL COMMENT '签到时间',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP,
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_course_student` (`course_id`,`student_id`),
  KEY `idx_student_id` (`student_id`),
  KEY `idx_status` (`status`)
) ENGINE=InnoDB AUTO_INCREMENT=80 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='考勤记录表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `attendance`
--

LOCK TABLES `attendance` WRITE;
/*!40000 ALTER TABLE `attendance` DISABLE KEYS */;
INSERT INTO `attendance` VALUES (7,14,41,1,4,'2026-05-12 21:52:06','2026-05-12 21:20:50','2026-05-12 21:55:35'),(8,15,2,1,4,'2026-05-12 21:55:06','2026-05-12 21:21:27','2026-05-12 21:56:10'),(9,15,3,1,4,'2026-05-12 21:55:06','2026-05-12 21:21:27','2026-05-12 21:56:10'),(10,15,4,1,4,'2026-05-12 21:55:06','2026-05-12 21:21:27','2026-05-12 21:56:10'),(11,15,5,1,1,'2026-05-12 21:56:04','2026-05-12 21:21:27','2026-05-12 21:56:04'),(12,15,11,1,1,'2026-05-12 21:56:04','2026-05-12 21:21:27','2026-05-12 21:56:04'),(13,15,14,1,2,'2026-05-12 21:55:54','2026-05-12 21:21:27','2026-05-12 21:55:54'),(14,16,12,1,1,'2026-05-12 22:27:50','2026-05-12 22:26:46','2026-05-12 22:27:50'),(15,16,18,1,1,'2026-05-12 22:27:50','2026-05-12 22:26:46','2026-05-12 22:27:50'),(25,17,1,1,4,NULL,'2026-05-12 22:43:40','2026-05-21 00:19:36'),(26,17,6,3,1,'2026-05-12 22:44:05','2026-05-12 22:43:40','2026-05-12 22:44:05'),(27,17,7,1,4,NULL,'2026-05-12 22:43:40','2026-05-21 00:19:36'),(28,17,8,2,1,'2026-05-12 22:47:19','2026-05-12 22:43:40','2026-05-12 22:47:19'),(29,17,13,1,4,NULL,'2026-05-12 22:43:40','2026-05-21 00:19:36'),(41,18,1,1,0,NULL,'2026-05-14 23:23:17','2026-05-14 23:23:17'),(42,18,6,1,0,NULL,'2026-05-14 23:23:17','2026-05-14 23:23:17'),(43,18,7,1,0,NULL,'2026-05-14 23:23:17','2026-05-14 23:23:17'),(44,18,8,1,0,NULL,'2026-05-14 23:23:17','2026-05-14 23:23:17'),(45,18,13,1,0,NULL,'2026-05-14 23:23:17','2026-05-14 23:23:17'),(46,19,1,1,0,NULL,'2026-05-14 23:32:15','2026-05-14 23:32:15'),(47,19,6,1,0,NULL,'2026-05-14 23:32:15','2026-05-14 23:32:15'),(48,19,7,1,0,NULL,'2026-05-14 23:32:15','2026-05-14 23:32:15'),(49,19,8,1,0,NULL,'2026-05-14 23:32:15','2026-05-14 23:32:15'),(50,19,13,1,0,NULL,'2026-05-14 23:32:15','2026-05-14 23:32:15'),(51,20,37,1,0,NULL,'2026-05-14 23:37:30','2026-05-14 23:37:30'),(52,20,38,1,0,NULL,'2026-05-14 23:37:30','2026-05-14 23:37:30'),(53,20,39,1,0,NULL,'2026-05-14 23:37:30','2026-05-14 23:37:30'),(54,20,40,1,0,NULL,'2026-05-14 23:37:30','2026-05-14 23:37:30'),(55,20,42,1,0,NULL,'2026-05-14 23:37:30','2026-05-14 23:37:30'),(56,20,43,1,0,NULL,'2026-05-14 23:37:30','2026-05-14 23:37:30'),(57,20,44,1,0,NULL,'2026-05-14 23:37:30','2026-05-14 23:37:30'),(58,20,45,1,0,NULL,'2026-05-14 23:37:30','2026-05-14 23:37:30'),(59,20,46,1,0,NULL,'2026-05-14 23:37:30','2026-05-14 23:37:30'),(60,20,47,1,0,NULL,'2026-05-14 23:37:30','2026-05-14 23:37:30'),(61,20,48,1,0,NULL,'2026-05-14 23:37:30','2026-05-14 23:37:30'),(62,20,49,1,0,NULL,'2026-05-14 23:37:30','2026-05-14 23:37:30'),(63,20,50,1,0,NULL,'2026-05-14 23:37:30','2026-05-14 23:37:30'),(64,20,51,1,0,NULL,'2026-05-14 23:37:30','2026-05-14 23:37:30'),(65,20,52,1,0,NULL,'2026-05-14 23:37:30','2026-05-14 23:37:30'),(66,20,53,1,0,NULL,'2026-05-14 23:37:30','2026-05-14 23:37:30'),(67,20,54,1,0,NULL,'2026-05-14 23:37:30','2026-05-14 23:37:30'),(68,21,1,1,4,NULL,'2026-05-14 23:39:45','2026-05-14 23:41:51'),(69,21,6,3,1,'2026-05-14 23:41:41','2026-05-14 23:39:45','2026-05-14 23:41:41'),(70,21,7,1,4,NULL,'2026-05-14 23:39:45','2026-05-14 23:41:51'),(71,21,8,2,1,'2026-05-14 23:41:10','2026-05-14 23:39:45','2026-05-14 23:41:10'),(72,21,13,1,5,NULL,'2026-05-14 23:39:45','2026-05-14 23:40:34'),(73,22,1,1,4,NULL,'2026-05-20 15:52:52','2026-05-20 17:11:58'),(74,22,6,1,4,NULL,'2026-05-20 15:52:52','2026-05-20 17:11:58'),(75,22,7,1,4,NULL,'2026-05-20 15:52:52','2026-05-20 17:11:58'),(76,22,8,1,4,NULL,'2026-05-20 15:52:52','2026-05-20 17:11:58'),(77,22,13,1,4,NULL,'2026-05-20 15:52:52','2026-05-20 17:11:58'),(78,23,41,1,1,'2026-05-21 00:27:14','2026-05-21 00:25:14','2026-05-21 00:27:14'),(79,23,44,1,1,'2026-05-21 00:26:07','2026-05-21 00:25:14','2026-05-21 00:26:07');
/*!40000 ALTER TABLE `attendance` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `clazz`
--

DROP TABLE IF EXISTS `clazz`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `clazz` (
  `id` int unsigned NOT NULL AUTO_INCREMENT COMMENT 'ID,主键',
  `name` varchar(30) NOT NULL COMMENT '班级名称',
  `room` varchar(20) DEFAULT NULL COMMENT '班级教室',
  `begin_date` date NOT NULL COMMENT '开课时间',
  `end_date` date NOT NULL COMMENT '结课时间',
  `master_id` int unsigned DEFAULT NULL COMMENT '班主任ID, 关联员工表ID',
  `subject` tinyint unsigned NOT NULL COMMENT '学科, 1:java, 2:前端, 3:大数据, 4:Python, 5:Go, 6: 嵌入式',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '修改时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='班级表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `clazz`
--

LOCK TABLES `clazz` WRITE;
/*!40000 ALTER TABLE `clazz` DISABLE KEYS */;
INSERT INTO `clazz` VALUES (1,'JavaEE就业163期','212','2023-04-30','2023-06-29',10,1,'2023-06-01 17:08:23','2023-06-01 17:39:58'),(4,'前端就业90期','210','2023-07-10','2024-01-20',30,2,'2023-06-01 17:45:12','2026-05-15 00:11:18'),(5,'JavaEE就业165期','108','2023-06-15','2023-12-25',6,1,'2023-06-01 17:45:40','2023-06-01 17:45:40'),(6,'JavaEE就业166期','105','2023-07-20','2024-02-20',20,1,'2023-06-01 17:46:10','2023-06-01 17:46:10'),(7,'大数据就业58期','209','2023-08-01','2024-02-15',7,3,'2023-06-01 17:51:21','2023-06-01 17:51:21'),(8,'JavaEE就业167期','325','2023-11-20','2024-05-10',36,1,'2023-11-15 11:35:46','2026-03-17 17:19:44'),(9,'JavaEE就业168期','215','2024-08-20','2025-01-01',47,1,'2024-08-17 22:54:09','2024-08-19 14:36:28'),(11,'JavaEE就业169期','213','2024-08-01','2025-01-10',27,1,'2024-08-20 09:51:45','2024-08-20 09:52:23'),(12,'JavaEE就业422','214','2024-08-21','2025-01-10',47,1,'2024-08-21 15:07:20','2024-08-21 15:07:20'),(13,'江苏花果山','211','2024-08-08','2050-08-08',47,1,'2024-08-23 09:50:31','2024-08-25 19:53:34');
/*!40000 ALTER TABLE `clazz` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `course`
--

DROP TABLE IF EXISTS `course`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `course` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL COMMENT '课程名称',
  `clazz_id` int NOT NULL COMMENT '授课班级ID',
  `teacher_id` int NOT NULL COMMENT '授课教师ID(emp表)',
  `course_date` date NOT NULL COMMENT '上课日期',
  `start_time` time NOT NULL COMMENT '上课时间',
  `end_time` time NOT NULL COMMENT '下课时间',
  `room` varchar(50) DEFAULT NULL COMMENT '教室',
  `status` tinyint DEFAULT '0' COMMENT '课程状态: 0未开始, 1进行中, 2已结束, 3已取消',
  `sign_type` tinyint DEFAULT NULL COMMENT '当前签到方式: 1班主任代签, 2扫码签到, 3签到码签到',
  `sign_code` varchar(6) DEFAULT NULL COMMENT '当前签到码（签到码模式）',
  `sign_start_time` datetime DEFAULT NULL COMMENT '签到开始时间',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP,
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_clazz_id` (`clazz_id`),
  KEY `idx_course_date` (`course_date`),
  KEY `idx_teacher_id` (`teacher_id`)
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='课程表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `course`
--

LOCK TABLES `course` WRITE;
/*!40000 ALTER TABLE `course` DISABLE KEYS */;
INSERT INTO `course` VALUES (14,'py',13,56,'2026-05-12','20:20:25','23:20:25','4101',0,NULL,NULL,NULL,'2026-05-12 21:20:50','2026-05-21 01:26:12'),(15,'java',1,36,'2026-05-12','19:20:52','20:20:52','1101',0,NULL,NULL,NULL,'2026-05-12 21:21:27','2026-05-21 01:14:20'),(16,'C#',8,5,'2026-05-12','21:26:01','23:26:01','2101',0,NULL,NULL,NULL,'2026-05-12 22:26:46','2026-05-21 01:14:20'),(17,'计算机组成原理',11,6,'2026-05-12','22:50:30','23:30:30','5101',0,NULL,NULL,NULL,'2026-05-12 22:31:03','2026-05-21 01:14:20'),(21,'数据库',11,56,'2026-05-14','16:45:25','22:59:25','4101',0,NULL,NULL,NULL,'2026-05-14 23:39:45','2026-05-21 01:14:20'),(22,'GO语言',11,36,'2026-05-20','16:56:16','23:59:16','4401',0,NULL,NULL,NULL,'2026-05-20 15:52:52','2026-05-21 01:14:20'),(23,'C++',13,56,'2026-05-21','00:26:34','00:27:34','1101',0,NULL,NULL,NULL,'2026-05-21 00:25:14','2026-05-21 01:15:08');
/*!40000 ALTER TABLE `course` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dept`
--

DROP TABLE IF EXISTS `dept`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dept` (
  `id` int unsigned NOT NULL AUTO_INCREMENT COMMENT 'ID, 主键',
  `name` varchar(10) NOT NULL COMMENT '部门名称',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '修改时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=44 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='部门表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dept`
--

LOCK TABLES `dept` WRITE;
/*!40000 ALTER TABLE `dept` DISABLE KEYS */;
INSERT INTO `dept` VALUES (1,'学工部','2023-09-25 09:47:40','2024-08-24 16:54:35'),(2,'教研部','2023-09-25 09:47:40','2024-08-09 15:17:04'),(3,'咨询部','2023-09-25 09:47:40','2024-07-30 21:26:24'),(16,'人事部','2024-08-20 09:50:42','2024-08-20 09:50:42'),(32,'财务部','2024-08-25 16:38:38','2024-08-25 16:38:38'),(42,'研发部','2026-05-12 12:48:50','2026-05-12 12:48:50'),(43,'法务部','2026-05-14 23:43:23','2026-05-14 23:43:23');
/*!40000 ALTER TABLE `dept` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dict_data`
--

DROP TABLE IF EXISTS `dict_data`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dict_data` (
  `id` int NOT NULL AUTO_INCREMENT,
  `dict_code` varchar(50) NOT NULL,
  `label` varchar(50) DEFAULT NULL,
  `value` varchar(50) DEFAULT NULL,
  `score` int DEFAULT '0' COMMENT '分值',
  `sort` int DEFAULT '0',
  `status` tinyint DEFAULT '1',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dict_data`
--

LOCK TABLES `dict_data` WRITE;
/*!40000 ALTER TABLE `dict_data` DISABLE KEYS */;
INSERT INTO `dict_data` VALUES (1,'post_type','班主任','1',0,0,1,'2026-05-12 14:38:29','2026-05-12 14:38:29'),(2,'post_type','讲师','2',0,0,1,'2026-05-12 14:38:29','2026-05-12 14:38:29'),(3,'post_type','学工主管','3',0,0,1,'2026-05-12 14:38:29','2026-05-12 14:38:29'),(4,'post_type','教研主管','4',0,0,1,'2026-05-12 14:38:29','2026-05-12 14:38:29'),(5,'post_type','咨询师','5',0,0,1,'2026-05-12 14:38:29','2026-05-12 14:38:29'),(6,'post_type','其他','6',0,0,1,'2026-05-12 14:38:29','2026-05-12 14:38:29'),(7,'violation_reason','迟到/早退 1 次','1',1,1,1,'2026-05-12 14:38:29','2026-05-12 14:38:29'),(8,'violation_reason','旷课 1 次','3',3,2,1,'2026-05-12 14:38:29','2026-05-12 14:38:29'),(9,'violation_reason','课堂纪律差','1',1,3,1,'2026-05-12 14:38:29','2026-05-12 14:38:29'),(10,'violation_reason','考试作弊','5',5,4,1,'2026-05-12 14:38:29','2026-05-12 14:38:29');
/*!40000 ALTER TABLE `dict_data` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dict_type`
--

DROP TABLE IF EXISTS `dict_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dict_type` (
  `id` int NOT NULL AUTO_INCREMENT,
  `dict_code` varchar(50) NOT NULL,
  `dict_name` varchar(50) DEFAULT NULL,
  `status` tinyint DEFAULT '1',
  PRIMARY KEY (`id`),
  UNIQUE KEY `dict_code` (`dict_code`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dict_type`
--

LOCK TABLES `dict_type` WRITE;
/*!40000 ALTER TABLE `dict_type` DISABLE KEYS */;
INSERT INTO `dict_type` VALUES (1,'post_type','岗位类型',1);
/*!40000 ALTER TABLE `dict_type` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `emp`
--

DROP TABLE IF EXISTS `emp`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `emp` (
  `id` int unsigned NOT NULL AUTO_INCREMENT COMMENT 'ID,主键',
  `username` varchar(20) NOT NULL COMMENT '用户名',
  `password` varchar(100) DEFAULT '123456' COMMENT '密码，兼容旧明文并逐步迁移为BCrypt',
  `name` varchar(10) NOT NULL COMMENT '姓名',
  `gender` tinyint unsigned NOT NULL COMMENT '性别, 1:男, 2:女',
  `phone` char(11) NOT NULL COMMENT '手机号',
  `job` tinyint unsigned DEFAULT NULL COMMENT '职位, 1 班主任, 2 讲师 , 3 学工主管, 4 教研主管, 5 咨询师',
  `salary` int unsigned DEFAULT NULL COMMENT '薪资',
  `image` varchar(300) DEFAULT NULL COMMENT '头像',
  `entry_date` date DEFAULT NULL COMMENT '入职日期',
  `dept_id` int unsigned DEFAULT NULL COMMENT '部门ID',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '修改时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`),
  UNIQUE KEY `phone` (`phone`)
) ENGINE=InnoDB AUTO_INCREMENT=57 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='员工表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `emp`
--

LOCK TABLES `emp` WRITE;
/*!40000 ALTER TABLE `emp` DISABLE KEYS */;
INSERT INTO `emp` VALUES (1,'shinaian','123456','施耐庵',1,'13309090001',4,NULL,'https://xuanjing183.oss-cn-beijing.aliyuncs.com/2026/04/d30106dd-e815-4a32-9057-8e95ddf6c6e9.jpg','2000-01-01',2,'2023-10-20 16:35:33','2026-04-16 10:29:53'),(2,'songjiang','$2a$10$kblcWFBTnuNAGo6fGUZ1nOimBgAcJQ93N2//3hhi4paBV6Xv87woy','宋江',1,'13309090002',2,8600,'https://web-framework.oss-cn-hangzhou.aliyuncs.com/2023/1.jpg','2015-01-01',2,'2023-10-20 16:35:33','2026-05-20 15:51:55'),(5,'gongsunsheng','123456','公孙胜',1,'13309090005',2,9500,'https://web-framework.oss-cn-hangzhou.aliyuncs.com/2023/1.jpg','2012-12-05',2,'2023-10-20 16:35:33','2023-10-20 16:35:43'),(6,'husanniang','$2a$10$SxRbCNH75Hfyp60QPVZh6OM1SYyooogjUSMG5ECBKuXRerBG/0YfS','扈三娘',2,'13309090006',3,6500,'https://xuanjing183.oss-cn-beijing.aliyuncs.com/2026/04/6a8d2b8a-4c18-4b93-98ee-d5840c5996e9.jpg','2013-09-05',1,'2023-10-20 16:35:33','2026-05-20 18:20:20'),(7,'chaijin','123456','柴进',1,'13309090007',1,4700,'https://web-framework.oss-cn-hangzhou.aliyuncs.com/2023/1.jpg','2005-08-01',1,'2023-10-20 16:35:33','2023-10-20 16:35:47'),(8,'likui','123456','李逵',1,'13309090008',1,4800,'https://web-framework.oss-cn-hangzhou.aliyuncs.com/2023/1.jpg','2014-11-09',1,'2023-10-20 16:35:33','2023-10-20 16:35:49'),(9,'wusong','123456','武松',1,'13309090009',1,4900,'https://web-framework.oss-cn-hangzhou.aliyuncs.com/2023/1.jpg','2011-03-11',1,'2023-10-20 16:35:33','2023-10-20 16:35:51'),(10,'linchong','123456','林冲',1,'13309090010',1,5000,'https://web-framework.oss-cn-hangzhou.aliyuncs.com/2023/1.jpg','2013-09-05',1,'2023-10-20 16:35:33','2023-10-20 16:35:53'),(11,'huyanzhuo','123456','呼延灼',1,'13309090011',2,9700,'https://web-framework.oss-cn-hangzhou.aliyuncs.com/2023/1.jpg','2007-02-01',2,'2023-10-20 16:35:33','2023-10-20 16:35:55'),(12,'xiaoliguang','123456','小李广',1,'13309090012',2,10000,'https://web-framework.oss-cn-hangzhou.aliyuncs.com/2023/1.jpg','2008-08-18',2,'2023-10-20 16:35:33','2023-10-20 16:35:57'),(13,'yangzhi','123456','杨志',1,'13309090013',1,5300,'https://web-framework.oss-cn-hangzhou.aliyuncs.com/2023/1.jpg','2012-11-01',1,'2023-10-20 16:35:33','2023-10-20 16:35:59'),(14,'shijin','123456','史进',1,'13309090014',2,10600,'https://web-framework.oss-cn-hangzhou.aliyuncs.com/2023/1.jpg','2002-08-01',2,'2023-10-20 16:35:33','2023-10-20 16:36:01'),(15,'sunerniang','123456','孙二娘',2,'13309090015',2,10900,'https://xuanjing183.oss-cn-beijing.aliyuncs.com/2026/04/97d243c5-5843-43ca-a526-f9caf0979379.jpg','2011-05-01',2,'2023-10-20 16:35:33','2026-04-16 10:53:49'),(16,'luzhishen','123456','鲁智深',1,'13309090016',2,9600,'https://web-framework.oss-cn-hangzhou.aliyuncs.com/2023/1.jpg','2010-01-01',2,'2023-10-20 16:35:33','2023-10-20 16:36:05'),(17,'liying','12345678','李应',1,'13309090017',1,5800,'https://web-framework.oss-cn-hangzhou.aliyuncs.com/2023/1.jpg','2015-03-21',1,'2023-10-20 16:35:33','2023-10-20 16:36:07'),(18,'shiqian','123456','时迁',1,'13309090018',2,10200,'https://web-framework.oss-cn-hangzhou.aliyuncs.com/2023/1.jpg','2015-01-01',2,'2023-10-20 16:35:33','2023-10-20 16:36:09'),(19,'gudasao','123456','顾大嫂',2,'13309090019',2,10500,'https://xuanjing183.oss-cn-beijing.aliyuncs.com/2026/04/17d196cf-20e4-4a9e-80c2-55313bbc1bd3.jpg','2008-01-01',2,'2023-10-20 16:35:33','2026-04-16 10:53:41'),(20,'ruanxiaoer','123456','阮小二',1,'13309090020',2,10800,'https://web-framework.oss-cn-hangzhou.aliyuncs.com/2023/1.jpg','2018-01-01',2,'2023-10-20 16:35:33','2023-10-20 16:36:13'),(21,'ruanxiaowu','123456','阮小五',1,'13309090021',5,5200,'https://web-framework.oss-cn-hangzhou.aliyuncs.com/2023/1.jpg','2015-01-01',3,'2023-10-20 16:35:33','2023-10-20 16:36:15'),(22,'ruanxiaoqi','123456','阮小七',1,'13309090022',5,5500,'https://web-framework.oss-cn-hangzhou.aliyuncs.com/2023/1.jpg','2016-01-01',3,'2023-10-20 16:35:33','2023-10-20 16:36:17'),(23,'jiagoushi','123456','架构师',1,'13309090023',5,5800,'https://xuanjing183.oss-cn-beijing.aliyuncs.com/2026/04/e7e8f81c-5692-40fc-a597-f3896d414823.jpg','2012-01-01',3,'2023-10-20 16:35:33','2026-04-27 22:59:09'),(24,'tongwei','123456','童威',1,'13309090024',5,5000,'https://xuanjing183.oss-cn-beijing.aliyuncs.com/2026/04/c932c5e7-4cfc-4247-b3e5-92dc99fdcce3.jpg','2006-01-01',3,'2023-10-20 16:35:33','2026-04-16 10:31:00'),(25,'tongmeng','123456','童猛',1,'13309090025',5,4800,'https://xuanjing183.oss-cn-beijing.aliyuncs.com/2026/04/14a97974-9530-4a71-aeda-45b83b45fb75.jpg','2002-01-01',3,'2023-10-20 16:35:33','2026-04-16 10:30:27'),(26,'yanshun','123456','燕顺',1,'13309090026',5,5400,'https://xuanjing183.oss-cn-beijing.aliyuncs.com/2026/04/660fecb6-2924-4e11-b0c6-1979965ec94c.jpg','2011-01-01',3,'2023-10-20 16:35:33','2026-04-16 10:30:11'),(27,'lijun','123456','李俊',1,'13309090027',2,6600,'https://xuanjing183.oss-cn-beijing.aliyuncs.com/2026/04/c83c9174-a47a-4782-a95f-9bf39852f5ad.jpg','2004-01-01',2,'2023-10-20 16:35:33','2026-04-16 10:29:35'),(28,'lizhong','123456','李忠',1,'13309090028',5,5000,'https://xuanjing183.oss-cn-beijing.aliyuncs.com/2026/04/599aeef3-462b-4721-bbce-a05429c687b3.jpg','2007-01-01',3,'2023-10-20 16:35:33','2026-04-16 10:29:19'),(30,'liyun','123456','李云',1,'13309090030',1,2800,'https://xuanjing183.oss-cn-beijing.aliyuncs.com/2026/03/681ec98b-d12f-4ba8-8608-1e09bc464971.jpg','2020-03-01',32,'2023-10-20 16:35:33','2026-03-24 11:30:19'),(36,'lindaiyu','$2a$10$tMtkLHX0fv1.KfsOcnTdR.X6cOtjFXxaqipKHOFPGD/dOE7skFsk6','林黛玉',2,'13309090000',1,99999,'https://xuanjing183.oss-cn-beijing.aliyuncs.com/2026/03/b444616f-f8a7-4a7f-9f7e-b2c46eea0a2b.jpg','2014-03-15',43,'2026-03-17 17:31:56','2026-05-20 18:41:32'),(47,'gaoyuanyuan6','$2a$10$s4gzQd5bYMFUKZqNnQidTugaX6a3Df5jICSWupjTttpko1u4qETz.','高圆圆6',2,'13309090089',1,10000,'https://xuanjing183.oss-cn-beijing.aliyuncs.com/2026/04/fd71de8d-48c9-4045-9a9e-20c7729ac3fe.jpg','2024-08-19',16,'2024-08-17 16:46:13','2026-05-20 18:13:21'),(55,'xiangmujingli','123456','项目经理',1,'13526950199',1,8000,'https://xuanjing183.oss-cn-beijing.aliyuncs.com/2026/04/895642fe-4af8-48c5-a8df-449e906643ae.jpg','2026-04-06',32,'2026-04-27 23:02:07','2026-04-27 23:45:42'),(56,'zhouao','$2a$10$ctHMzkDIc/W.5Z4Xsg6kye4IHNNXMu4eQ9.ul8E40XdwWG/GPZXxy','周奥',1,'13526950112',2,99999,'https://xuanjing183.oss-cn-beijing.aliyuncs.com/2026/05/39952da7-ca61-4fe3-a9cf-888b7026c494.jpg','2026-04-27',42,'2026-05-12 13:18:41','2026-05-21 01:11:18');
/*!40000 ALTER TABLE `emp` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `emp_expr`
--

DROP TABLE IF EXISTS `emp_expr`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `emp_expr` (
  `id` int unsigned NOT NULL AUTO_INCREMENT COMMENT 'ID, 主键',
  `emp_id` int unsigned DEFAULT NULL COMMENT '员工ID',
  `begin` date DEFAULT NULL COMMENT '开始时间',
  `end` date DEFAULT NULL COMMENT '结束时间',
  `company` varchar(50) DEFAULT NULL COMMENT '公司名称',
  `job` varchar(50) DEFAULT NULL COMMENT '职位',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=99 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='工作经历';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `emp_expr`
--

LOCK TABLES `emp_expr` WRITE;
/*!40000 ALTER TABLE `emp_expr` DISABLE KEYS */;
INSERT INTO `emp_expr` VALUES (52,30,'2024-08-02','2024-08-17','111','222'),(56,24,'2026-04-03','2026-05-06','黑狗科技','架构师'),(59,23,'2026-04-03','2026-05-06','阿里巴巴','架构师'),(65,55,'2026-04-01','2026-05-14','阿里巴巴','项目经理'),(88,56,'2026-05-29','2026-06-30','黑狗科技','职员'),(94,47,'2024-07-01','2024-07-31','黑马','程序员鼓励师'),(95,47,'2024-08-05','2024-08-10','字节跳动','架构师'),(96,47,'2024-08-01','2024-08-03','百度','java开发'),(97,36,'2026-03-27','2026-04-27','百度','系统架构师'),(98,36,'2026-03-28','2026-04-26','拼多多','销售');
/*!40000 ALTER TABLE `emp_expr` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `emp_log`
--

DROP TABLE IF EXISTS `emp_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `emp_log` (
  `id` int unsigned NOT NULL AUTO_INCREMENT COMMENT 'ID, 主键',
  `operate_time` datetime DEFAULT NULL COMMENT '操作时间',
  `info` varchar(2000) DEFAULT NULL COMMENT '日志信息',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='员工日志表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `emp_log`
--

LOCK TABLES `emp_log` WRITE;
/*!40000 ALTER TABLE `emp_log` DISABLE KEYS */;
INSERT INTO `emp_log` VALUES (1,'2024-08-17 16:46:13','新增员工: Emp(id=47, username=gaoyuanyuan, password=, name=高圆圆, gender=2, phone=15509091111, job=5, salary=8000, image=, entryDate=2024-08-19, deptId=8, createTime=2024-08-17T16:46:12.753600800, updateTime=2024-08-17T16:46:12.753600800, deptName=null, exprList=[EmpExpr(id=null, empId=47, begin=2024-08-01, end=2024-08-03, company=啊啊啊啊, job=java), EmpExpr(id=null, empId=47, begin=2024-08-09, end=2024-08-17, company=点点滴滴, job=java)])'),(3,'2024-08-17 16:53:48','新增员工: Emp(id=49, username=mayun, password=, name=马云, gender=1, phone=18888888888, job=2, salary=100, image=, entryDate=2024-08-01, deptId=8, createTime=2024-08-17T16:53:47.853667300, updateTime=2024-08-17T16:53:47.853667300, deptName=null, exprList=[EmpExpr(id=null, empId=null, begin=2024-08-01, end=2024-08-03, company=收拾收拾, job=是是是), EmpExpr(id=null, empId=null, begin=2024-08-09, end=2024-08-17, company=防守打法, job=对对对)])'),(4,'2026-04-27 23:02:07','新增员工信息Emp(id=55, username=xiangmujingli, password=null, name=项目经理, gender=1, phone=13526950152, job=6, salary=8000, image=https://xuanjing183.oss-cn-beijing.aliyuncs.com/2026/04/895642fe-4af8-48c5-a8df-449e906643ae.jpg, entryDate=2026-04-06, deptId=2, createTime=2026-04-27T23:02:06.844554300, updateTime=2026-04-27T23:02:06.844554300, deptName=null, exprList=[EmpExpr(id=null, empId=55, begin=2026-04-01, end=2026-05-14, company=阿里巴巴, job=项目经理)])'),(5,'2026-05-12 13:18:41','新增员工信息Emp(id=56, username=zhouao, password=null, name=周奥, gender=1, phone=13526950112, job=2, salary=19000, image=https://xuanjing183.oss-cn-beijing.aliyuncs.com/2026/05/39952da7-ca61-4fe3-a9cf-888b7026c494.jpg, entryDate=2026-04-27, deptId=42, createTime=2026-05-12T13:18:40.689059600, updateTime=2026-05-12T13:18:40.689059600, deptName=null, exprList=[EmpExpr(id=null, empId=56, begin=2026-05-29, end=2026-06-30, company=黑狗科技, job=职员)])');
/*!40000 ALTER TABLE `emp_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `emp_login_log`
--

DROP TABLE IF EXISTS `emp_login_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `emp_login_log` (
  `id` int unsigned NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `username` varchar(20) DEFAULT NULL COMMENT '用户名',
  `password` varchar(32) DEFAULT NULL COMMENT '密码',
  `login_time` datetime DEFAULT NULL COMMENT '登录时间',
  `is_success` tinyint unsigned DEFAULT NULL COMMENT '是否成功, 1:成功, 0:失败',
  `jwt` varchar(1000) DEFAULT NULL COMMENT 'JWT令牌',
  `cost_time` bigint unsigned DEFAULT NULL COMMENT '耗时, 单位:ms',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='登录日志表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `emp_login_log`
--

LOCK TABLES `emp_login_log` WRITE;
/*!40000 ALTER TABLE `emp_login_log` DISABLE KEYS */;
INSERT INTO `emp_login_log` VALUES (1,'songjiang','123456','2024-08-26 08:37:38',1,'eyJhbGciOiJIUzI1NiJ9.eyJpZCI6MiwidXNlcm5hbWUiOiJzb25namlhbmciLCJleHAiOjE3MjQ2NzU4NTl9.957hnUiENe0Tih-s_JRsx-G3HPZ2O7fxtOfxOIm01RE',745),(2,'songjiang','123','2024-08-26 08:48:17',0,NULL,4753),(3,'songjiang','1235','2024-08-26 08:49:37',0,NULL,6606),(4,'songjiang','123456','2024-08-26 08:50:29',1,'eyJhbGciOiJIUzI1NiJ9.eyJpZCI6MiwidXNlcm5hbWUiOiJzb25namlhbmciLCJleHAiOjE3MjQ2NzY2Mjh9.DQSsAw8OcwWwjoYYpGZohxUNgqtd9pMn9wu-8leFQ6I',43),(5,'likui','123456','2024-08-26 16:40:11',1,'eyJhbGciOiJIUzI1NiJ9.eyJpZCI6OCwidXNlcm5hbWUiOiJsaWt1aSIsImV4cCI6MTcyNDcwNDgxMX0.NOjsCFeiEisXuwGecCyyc95WCWPP6zwKH3dgU3mloh4',15),(6,'songjiang','123456','2024-08-27 08:18:51',1,'eyJhbGciOiJIUzI1NiJ9.eyJpZCI6MiwidXNlcm5hbWUiOiJzb25namlhbmciLCJleHAiOjE3MjQ3NjExMzJ9.ty0HmpMB_Dh5Bh48WJ5HsD8ghrSG9Z_chidGwh0F1gk',991);
/*!40000 ALTER TABLE `emp_login_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `emp_role`
--

DROP TABLE IF EXISTS `emp_role`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `emp_role` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `emp_id` int unsigned NOT NULL COMMENT '鍛樺伐ID',
  `role_id` int unsigned NOT NULL COMMENT '瑙掕壊ID',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_emp_role` (`emp_id`,`role_id`),
  KEY `fk_emp_role_role` (`role_id`),
  CONSTRAINT `fk_emp_role_emp` FOREIGN KEY (`emp_id`) REFERENCES `emp` (`id`),
  CONSTRAINT `fk_emp_role_role` FOREIGN KEY (`role_id`) REFERENCES `role` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=37 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='鍛樺伐瑙掕壊鍏宠仈琛';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `emp_role`
--

LOCK TABLES `emp_role` WRITE;
/*!40000 ALTER TABLE `emp_role` DISABLE KEYS */;
INSERT INTO `emp_role` VALUES (1,1,4,'2026-05-20 16:07:20'),(2,2,6,'2026-05-20 16:07:20'),(3,5,2,'2026-05-20 16:07:20'),(4,6,3,'2026-05-20 16:07:20'),(5,7,1,'2026-05-20 16:07:20'),(6,8,1,'2026-05-20 16:07:20'),(7,9,1,'2026-05-20 16:07:20'),(8,10,1,'2026-05-20 16:07:20'),(9,11,2,'2026-05-20 16:07:20'),(10,12,2,'2026-05-20 16:07:20'),(11,13,1,'2026-05-20 16:07:20'),(12,14,2,'2026-05-20 16:07:20'),(13,15,2,'2026-05-20 16:07:20'),(14,16,2,'2026-05-20 16:07:20'),(15,17,1,'2026-05-20 16:07:20'),(16,18,2,'2026-05-20 16:07:20'),(17,19,2,'2026-05-20 16:07:20'),(18,20,2,'2026-05-20 16:07:20'),(19,21,5,'2026-05-20 16:07:20'),(20,22,5,'2026-05-20 16:07:20'),(21,23,5,'2026-05-20 16:07:20'),(22,24,5,'2026-05-20 16:07:20'),(23,25,5,'2026-05-20 16:07:20'),(24,26,5,'2026-05-20 16:07:20'),(25,27,2,'2026-05-20 16:07:20'),(26,28,5,'2026-05-20 16:07:20'),(27,30,1,'2026-05-20 16:07:20'),(28,55,1,'2026-05-20 16:07:20'),(29,56,2,'2026-05-20 16:07:20'),(32,2,2,'2026-05-20 17:49:40'),(35,47,1,'2026-05-20 18:13:21'),(36,36,1,'2026-05-20 18:41:32');
/*!40000 ALTER TABLE `emp_role` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `emp_salary_log`
--

DROP TABLE IF EXISTS `emp_salary_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `emp_salary_log` (
  `id` int unsigned NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `emp_id` int unsigned NOT NULL COMMENT '员工ID',
  `old_salary` int unsigned DEFAULT NULL COMMENT '变更前薪资',
  `new_salary` int unsigned NOT NULL COMMENT '变更后薪资',
  `change_time` datetime NOT NULL COMMENT '变更时间',
  `operator_id` int unsigned DEFAULT NULL COMMENT '操作人ID',
  `operator_name` varchar(20) DEFAULT NULL COMMENT '操作人姓名',
  PRIMARY KEY (`id`),
  KEY `emp_id` (`emp_id`),
  CONSTRAINT `emp_salary_log_ibfk_1` FOREIGN KEY (`emp_id`) REFERENCES `emp` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='员工薪资变更日志表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `emp_salary_log`
--

LOCK TABLES `emp_salary_log` WRITE;
/*!40000 ALTER TABLE `emp_salary_log` DISABLE KEYS */;
INSERT INTO `emp_salary_log` VALUES (1,36,18000,17900,'2026-05-12 12:47:45',2,'宋江'),(2,36,17900,28000,'2026-05-12 12:48:15',2,'宋江'),(3,56,NULL,19000,'2026-05-12 13:18:41',2,'宋江'),(4,56,19000,26000,'2026-05-12 13:19:46',2,'宋江'),(5,56,26000,66666,'2026-05-12 13:37:10',2,'宋江'),(6,56,66666,888888,'2026-05-12 13:45:46',2,'宋江'),(7,56,888888,99999,'2026-05-12 14:04:13',2,'宋江'),(8,36,28000,99999,'2026-05-14 23:43:47',27,'李俊');
/*!40000 ALTER TABLE `emp_salary_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `leave_approval`
--

DROP TABLE IF EXISTS `leave_approval`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `leave_approval` (
  `id` int NOT NULL AUTO_INCREMENT,
  `leave_id` int NOT NULL COMMENT '请假申请ID',
  `approver_id` int NOT NULL COMMENT '审批人ID(emp表)',
  `approver_name` varchar(50) NOT NULL COMMENT '审批人姓名',
  `action` tinyint NOT NULL COMMENT '审批动作: 1通过, 2驳回',
  `comment` varchar(500) DEFAULT NULL COMMENT '审批意见',
  `step` tinyint NOT NULL COMMENT '审批步骤: 1班主任审批, 2主管审批',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_leave_id` (`leave_id`)
) ENGINE=InnoDB AUTO_INCREMENT=29 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='审批记录表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `leave_approval`
--

LOCK TABLES `leave_approval` WRITE;
/*!40000 ALTER TABLE `leave_approval` DISABLE KEYS */;
INSERT INTO `leave_approval` VALUES (2,1,2,'宋江',2,'',1,'2026-05-12 18:06:32'),(3,2,47,'高圆圆6',1,'同意',1,'2026-05-12 18:11:18'),(5,3,47,'高圆圆6',2,'',1,'2026-05-12 18:13:10'),(8,4,47,'高圆圆6',2,'',1,'2026-05-12 18:26:07'),(9,5,47,'高圆圆6',1,'',1,'2026-05-12 18:26:26'),(10,6,47,'高圆圆6',2,'',1,'2026-05-12 18:26:51'),(11,7,47,'高圆圆6',1,'',1,'2026-05-12 18:27:07'),(13,8,47,'高圆圆6',2,'',1,'2026-05-12 18:27:37'),(14,9,47,'高圆圆6',2,'',1,'2026-05-12 18:35:16'),(15,10,47,'高圆圆6',2,'',1,'2026-05-12 18:37:49'),(16,11,47,'高圆圆6',1,'',1,'2026-05-12 18:38:18'),(18,12,47,'高圆圆6',2,'',1,'2026-05-12 21:27:24'),(19,13,47,'高圆圆6',1,'',1,'2026-05-12 21:27:35'),(20,14,47,'高圆圆6',2,'',1,'2026-05-12 22:28:35'),(21,16,27,'李俊',1,'',1,'2026-05-14 23:40:34'),(22,17,47,'高圆圆6',1,'',1,'2026-05-20 15:57:55'),(23,15,47,'高圆圆6',2,'',1,'2026-05-20 15:58:08'),(24,18,47,'高圆圆6',1,'',1,'2026-05-20 18:18:21'),(25,18,6,'扈三娘',2,'天数过多，请出示必要请假证据',2,'2026-05-20 18:21:49'),(26,20,47,'高圆圆6',2,'',1,'2026-05-21 00:43:16'),(27,19,47,'高圆圆6',2,'',1,'2026-05-21 00:43:18'),(28,21,47,'高圆圆6',2,'',1,'2026-05-21 01:13:35');
/*!40000 ALTER TABLE `leave_approval` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `leave_request`
--

DROP TABLE IF EXISTS `leave_request`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `leave_request` (
  `id` int NOT NULL AUTO_INCREMENT,
  `student_id` int NOT NULL COMMENT '学员ID',
  `reason` varchar(500) NOT NULL COMMENT '请假原因',
  `start_date` date NOT NULL COMMENT '请假开始日期',
  `end_date` date NOT NULL COMMENT '请假结束日期',
  `days` int NOT NULL COMMENT '请假天数',
  `status` tinyint DEFAULT '0' COMMENT '审批状态: 0待班主任审批, 1待主管审批, 2已通过, 3已驳回, 4已撤回',
  `current_approver_id` int DEFAULT NULL COMMENT '当前待审批人ID(emp表)',
  `reject_reason` varchar(500) DEFAULT NULL COMMENT '驳回原因',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP,
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_student_id` (`student_id`),
  KEY `idx_status` (`status`),
  KEY `idx_approver` (`current_approver_id`)
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='请假申请表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `leave_request`
--

LOCK TABLES `leave_request` WRITE;
/*!40000 ALTER TABLE `leave_request` DISABLE KEYS */;
INSERT INTO `leave_request` VALUES (1,41,'事假','2026-05-01','2026-05-20',20,3,NULL,'','2026-05-12 18:06:08','2026-05-12 18:06:32'),(2,41,'','2026-05-05','2026-05-06',2,2,NULL,NULL,'2026-05-12 18:10:01','2026-05-12 18:11:18'),(3,44,'','2026-05-01','2026-05-30',30,3,NULL,'','2026-05-12 18:12:56','2026-05-12 18:13:10'),(4,41,'','2026-05-01','2026-05-30',30,3,NULL,'','2026-05-12 18:25:52','2026-05-12 18:26:07'),(5,44,'','2026-05-01','2026-05-02',2,2,NULL,NULL,'2026-05-12 18:26:23','2026-05-12 18:26:26'),(6,13,'','2026-05-01','2026-05-15',15,3,NULL,'','2026-05-12 18:26:45','2026-05-12 18:26:51'),(7,41,'','2026-05-01','2026-05-02',2,2,NULL,NULL,'2026-05-12 18:27:05','2026-05-12 18:27:07'),(8,12,'','2026-05-01','2026-05-08',8,3,NULL,'','2026-05-12 18:27:21','2026-05-12 18:27:37'),(9,41,'','2026-05-01','2026-05-02',2,3,NULL,'','2026-05-12 18:28:44','2026-05-12 18:35:16'),(10,44,'生病','2026-05-12','2026-05-14',3,3,47,'','2026-05-12 18:37:47','2026-05-12 18:37:49'),(11,44,'','2026-05-13','2026-05-14',2,2,NULL,NULL,'2026-05-12 18:38:14','2026-05-12 18:38:18'),(12,41,'','2026-05-11','2026-05-15',5,3,47,'','2026-05-12 21:26:52','2026-05-12 21:27:24'),(13,41,'','2026-05-12','2026-05-13',2,2,NULL,NULL,'2026-05-12 21:27:33','2026-05-12 21:27:35'),(14,45,'','2026-05-12','2026-05-13',2,3,47,'','2026-05-12 22:28:30','2026-05-12 22:28:35'),(15,44,'','2026-05-14','2026-05-15',2,3,47,'','2026-05-14 23:37:46','2026-05-20 15:58:08'),(16,13,'','2026-05-14','2026-05-15',2,2,NULL,NULL,'2026-05-14 23:40:15','2026-05-14 23:40:34'),(17,41,'不舒服','2026-05-20','2026-05-21',2,2,NULL,NULL,'2026-05-20 15:57:04','2026-05-20 15:57:55'),(18,44,'事假','2026-05-20','2026-05-28',9,3,6,'天数过多，请出示必要请假证据','2026-05-20 18:18:15','2026-05-20 18:21:49'),(19,44,'事假','2026-05-20','2026-05-30',11,3,47,'','2026-05-20 18:46:25','2026-05-21 00:43:18'),(20,54,'生病','2026-05-21','2026-05-28',8,3,47,'','2026-05-21 00:36:13','2026-05-21 00:43:16'),(21,54,'头晕眼花','2026-05-21','2026-05-30',10,3,47,'','2026-05-21 01:12:40','2026-05-21 01:13:35');
/*!40000 ALTER TABLE `leave_request` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `operate_log`
--

DROP TABLE IF EXISTS `operate_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `operate_log` (
  `id` int unsigned NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `operate_emp_id` int unsigned DEFAULT NULL COMMENT '操作人ID',
  `operate_time` datetime DEFAULT NULL COMMENT '操作时间',
  `class_name` varchar(100) DEFAULT NULL COMMENT '操作的类名',
  `method_name` varchar(100) DEFAULT NULL COMMENT '操作的方法名',
  `method_params` varchar(1000) DEFAULT NULL COMMENT '方法参数',
  `return_value` varchar(2000) DEFAULT NULL COMMENT '返回值, 存储json格式',
  `cost_time` int DEFAULT NULL COMMENT '方法执行耗时, 单位:ms',
  `operation` varchar(10) DEFAULT NULL COMMENT '操作类型：新增、删除、修改',
  `category` varchar(10) DEFAULT NULL COMMENT '操作对象类别：班级、学生、员工、部门',
  `object_name` varchar(100) DEFAULT NULL COMMENT '对象名称',
  `data_snapshot` json DEFAULT NULL COMMENT '数据快照，用于撤回操作',
  `change_content` varchar(500) DEFAULT NULL COMMENT '修改内容：记录修改操作中被修改的属性名',
  `operate_emp_name` varchar(50) DEFAULT NULL COMMENT '操作人姓名',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=204 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='操作日志表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `operate_log`
--

LOCK TABLES `operate_log` WRITE;
/*!40000 ALTER TABLE `operate_log` DISABLE KEYS */;
INSERT INTO `operate_log` VALUES (37,2,'2026-05-12 13:37:10','com.itheima.controller.EmpController','update','[Emp(id=56, username=zhouao, password=123456, name=周奥, gender=1, phone=13526950112, job=2, salary=66666, image=https://xuanjing183.oss-cn-beijing.aliyuncs.com/2026/05/39952da7-ca61-4fe3-a9cf-888b7026c494.jpg, entryDate=2026-04-27, deptId=42, createTime=2026-05-12T13:18:41, updateTime=2026-05-12T13:37:09.936296800, deptName=null, exprList=[EmpExpr(id=85, empId=56, begin=2026-05-29, end=2026-06-30, company=黑狗科技, job=职员)])]','Result(code=1, msg=success, data=null)',38,'修改','员工','周奥',NULL,NULL,'宋江'),(38,2,'2026-05-12 13:37:46','com.itheima.controller.EmpController','delete','[[4]]','Result(code=1, msg=success, data=null)',9,'删除','员工','吴用',NULL,NULL,'宋江'),(39,2,'2026-05-12 13:45:46','com.itheima.controller.EmpController','update','[Emp(id=56, username=zhouao, password=123456, name=周奥, gender=1, phone=13526950112, job=2, salary=888888, image=https://xuanjing183.oss-cn-beijing.aliyuncs.com/2026/05/39952da7-ca61-4fe3-a9cf-888b7026c494.jpg, entryDate=2026-04-27, deptId=42, createTime=2026-05-12T13:18:41, updateTime=2026-05-12T13:45:45.802552400, deptName=null, exprList=[EmpExpr(id=86, empId=56, begin=2026-05-29, end=2026-06-30, company=黑狗科技, job=职员)])]','Result(code=1, msg=success, data=null)',42,'修改','员工','周奥',NULL,'','宋江'),(40,2,'2026-05-12 14:04:13','com.itheima.controller.EmpController','update','[Emp(id=56, username=zhouao, password=123456, name=周奥, gender=1, phone=13526950112, job=2, salary=99999, image=https://xuanjing183.oss-cn-beijing.aliyuncs.com/2026/05/39952da7-ca61-4fe3-a9cf-888b7026c494.jpg, entryDate=2026-04-27, deptId=42, createTime=2026-05-12T13:18:41, updateTime=2026-05-12T14:04:12.774764500, deptName=null, exprList=[EmpExpr(id=87, empId=56, begin=2026-05-29, end=2026-06-30, company=黑狗科技, job=职员)])]','Result(code=1, msg=success, data=null)',38,'修改','员工','周奥',NULL,'','宋江'),(41,2,'2026-05-12 16:11:08','com.itheima.controller.ClazzController','update','[Clazz(id=4, name=前端就业90期, room=210, beginDate=2023-07-10, endDate=2024-01-20, masterId=3, subject=2, createTime=2023-06-01T17:45:12, updateTime=2026-05-12T16:11:08.207919800, masterName=null, status=null)]','Result(code=1, msg=success, data=null)',13,'修改','班级','前端就业90期',NULL,NULL,'宋江'),(42,2,'2026-05-12 17:45:24','com.itheima.controller.CourseController','save','[Course(id=null, name=py, clazzId=13, teacherId=56, courseDate=2026-05-01, startTime=17:45:08, endTime=19:45:08, room=4101, status=0, createTime=null, updateTime=null, clazzName=null, teacherName=null)]','Result(code=1, msg=success, data=null)',24,'新增',NULL,NULL,NULL,NULL,'宋江'),(43,2,'2026-05-12 17:46:12','com.itheima.controller.CourseController','update','[Course(id=1, name=py, clazzId=13, teacherId=56, courseDate=2026-05-11, startTime=17:45:08, endTime=19:45:08, room=4101, status=0, createTime=2026-05-12T17:45:24, updateTime=2026-05-12T17:45:24, clazzName=null, teacherName=null)]','Result(code=1, msg=success, data=null)',4,'修改',NULL,NULL,NULL,NULL,'宋江'),(44,2,'2026-05-12 18:05:41','com.itheima.controller.StudentController','update','[Student(id=41, name=阿朱, no=2024062805, gender=2, phone=15800455005, idCard=510120000300200005, isCollege=0, address=北京市昌平区建材城西路5号, degree=3, graduationDate=2020-07-01, clazzId=13, violationCount=2, violationScore=8, createTime=2024-08-21T15:13:01, updateTime=2026-05-12T18:05:41.066842900, clazzName=null)]','Result(code=1, msg=success, data=null)',17,'修改','学生','阿朱',NULL,NULL,'宋江'),(45,2,'2026-05-12 18:06:08','com.itheima.controller.LeaveRequestController','submit','[LeaveRequest(id=1, studentId=41, reason=事假, startDate=2026-05-01, endDate=2026-05-20, days=20, status=0, currentApproverId=47, rejectReason=null, createTime=null, updateTime=null, studentName=null, clazzName=null, currentApproverName=null)]','Result(code=1, msg=success, data=null)',20,NULL,NULL,NULL,NULL,NULL,'宋江'),(46,2,'2026-05-12 18:06:33','com.itheima.controller.LeaveRequestController','approve','[{leaveId=1, approverId=2, approverName=宋江, action=2, comment=}]','Result(code=1, msg=success, data=null)',9,NULL,NULL,NULL,NULL,NULL,'宋江'),(47,2,'2026-05-12 18:07:26','com.itheima.controller.CourseController','update','[Course(id=1, name=py, clazzId=13, teacherId=56, courseDate=2026-05-11, startTime=17:45:08, endTime=23:45:08, room=4101, status=0, createTime=2026-05-12T17:45:24, updateTime=2026-05-12T17:46:11, clazzName=null, teacherName=null)]','Result(code=1, msg=success, data=null)',9,'修改',NULL,NULL,NULL,NULL,'宋江'),(48,2,'2026-05-12 18:07:39','com.itheima.controller.CourseController','update','[Course(id=1, name=py, clazzId=13, teacherId=56, courseDate=2026-05-12, startTime=17:45:08, endTime=23:45:08, room=4101, status=0, createTime=2026-05-12T17:45:24, updateTime=2026-05-12T18:07:26, clazzName=null, teacherName=null)]','Result(code=1, msg=success, data=null)',5,'修改',NULL,NULL,NULL,NULL,'宋江'),(49,2,'2026-05-12 18:10:02','com.itheima.controller.LeaveRequestController','submit','[LeaveRequest(id=2, studentId=41, reason=, startDate=2026-05-05, endDate=2026-05-06, days=2, status=0, currentApproverId=47, rejectReason=null, createTime=null, updateTime=null, studentName=null, clazzName=null, currentApproverName=null)]','Result(code=1, msg=success, data=null)',10,NULL,NULL,NULL,NULL,NULL,'宋江'),(50,47,'2026-05-12 18:11:18','com.itheima.controller.LeaveRequestController','approve','[{leaveId=2, approverId=47, approverName=高圆圆6, action=1, comment=同意}]','Result(code=1, msg=success, data=null)',10,NULL,NULL,NULL,NULL,NULL,'高圆圆6'),(51,47,'2026-05-12 18:12:57','com.itheima.controller.LeaveRequestController','submit','[LeaveRequest(id=3, studentId=44, reason=, startDate=2026-05-01, endDate=2026-05-30, days=30, status=0, currentApproverId=47, rejectReason=null, createTime=null, updateTime=null, studentName=null, clazzName=null, currentApproverName=null)]','Result(code=1, msg=success, data=null)',6,NULL,NULL,NULL,NULL,NULL,'高圆圆6'),(52,47,'2026-05-12 18:13:10','com.itheima.controller.LeaveRequestController','approve','[{leaveId=3, approverId=47, approverName=高圆圆6, action=2, comment=}]','Result(code=1, msg=success, data=null)',5,NULL,NULL,NULL,NULL,NULL,'高圆圆6'),(53,47,'2026-05-12 18:24:46','com.itheima.controller.AttendanceController','startSign','[1, 2]','Result(code=1, msg=success, data=null)',0,NULL,NULL,NULL,NULL,NULL,'高圆圆6'),(54,47,'2026-05-12 18:24:55','com.itheima.controller.AttendanceController','startSign','[1, 3]','Result(code=1, msg=success, data=283584)',0,NULL,NULL,NULL,NULL,NULL,'高圆圆6'),(55,47,'2026-05-12 18:24:56','com.itheima.controller.AttendanceController','startSign','[1, 2]','Result(code=1, msg=success, data=null)',0,NULL,NULL,NULL,NULL,NULL,'高圆圆6'),(56,47,'2026-05-12 18:24:59','com.itheima.controller.AttendanceController','startSign','[1, 1]','Result(code=1, msg=success, data=null)',0,NULL,NULL,NULL,NULL,NULL,'高圆圆6'),(57,47,'2026-05-12 18:25:01','com.itheima.controller.AttendanceController','startSign','[1, 1]','Result(code=1, msg=success, data=null)',0,NULL,NULL,NULL,NULL,NULL,'高圆圆6'),(58,47,'2026-05-12 18:25:14','com.itheima.controller.CourseController','update','[Course(id=1, name=py, clazzId=13, teacherId=56, courseDate=2026-05-12, startTime=17:45:08, endTime=23:45:08, room=4101, status=0, createTime=2026-05-12T17:45:24, updateTime=2026-05-12T18:07:39, clazzName=null, teacherName=null)]','Result(code=1, msg=success, data=null)',3,'修改',NULL,NULL,NULL,NULL,'高圆圆6'),(59,47,'2026-05-12 18:25:52','com.itheima.controller.LeaveRequestController','submit','[LeaveRequest(id=4, studentId=41, reason=, startDate=2026-05-01, endDate=2026-05-30, days=30, status=0, currentApproverId=47, rejectReason=null, createTime=null, updateTime=null, studentName=null, clazzName=null, currentApproverName=null)]','Result(code=1, msg=success, data=null)',4,NULL,NULL,NULL,NULL,NULL,'高圆圆6'),(60,47,'2026-05-12 18:26:08','com.itheima.controller.LeaveRequestController','approve','[{leaveId=4, approverId=47, approverName=高圆圆6, action=2, comment=}]','Result(code=1, msg=success, data=null)',9,NULL,NULL,NULL,NULL,NULL,'高圆圆6'),(61,47,'2026-05-12 18:26:23','com.itheima.controller.LeaveRequestController','submit','[LeaveRequest(id=5, studentId=44, reason=, startDate=2026-05-01, endDate=2026-05-02, days=2, status=0, currentApproverId=47, rejectReason=null, createTime=null, updateTime=null, studentName=null, clazzName=null, currentApproverName=null)]','Result(code=1, msg=success, data=null)',8,NULL,NULL,NULL,NULL,NULL,'高圆圆6'),(62,47,'2026-05-12 18:26:26','com.itheima.controller.LeaveRequestController','approve','[{leaveId=5, approverId=47, approverName=高圆圆6, action=1, comment=}]','Result(code=1, msg=success, data=null)',8,NULL,NULL,NULL,NULL,NULL,'高圆圆6'),(63,47,'2026-05-12 18:26:46','com.itheima.controller.LeaveRequestController','submit','[LeaveRequest(id=6, studentId=13, reason=, startDate=2026-05-01, endDate=2026-05-15, days=15, status=0, currentApproverId=27, rejectReason=null, createTime=null, updateTime=null, studentName=null, clazzName=null, currentApproverName=null)]','Result(code=1, msg=success, data=null)',8,NULL,NULL,NULL,NULL,NULL,'高圆圆6'),(64,47,'2026-05-12 18:26:52','com.itheima.controller.LeaveRequestController','approve','[{leaveId=6, approverId=47, approverName=高圆圆6, action=2, comment=}]','Result(code=1, msg=success, data=null)',8,NULL,NULL,NULL,NULL,NULL,'高圆圆6'),(65,47,'2026-05-12 18:27:06','com.itheima.controller.LeaveRequestController','submit','[LeaveRequest(id=7, studentId=41, reason=, startDate=2026-05-01, endDate=2026-05-02, days=2, status=0, currentApproverId=47, rejectReason=null, createTime=null, updateTime=null, studentName=null, clazzName=null, currentApproverName=null)]','Result(code=1, msg=success, data=null)',5,NULL,NULL,NULL,NULL,NULL,'高圆圆6'),(66,47,'2026-05-12 18:27:08','com.itheima.controller.LeaveRequestController','approve','[{leaveId=7, approverId=47, approverName=高圆圆6, action=1, comment=}]','Result(code=1, msg=success, data=null)',4,NULL,NULL,NULL,NULL,NULL,'高圆圆6'),(67,47,'2026-05-12 18:27:22','com.itheima.controller.LeaveRequestController','submit','[LeaveRequest(id=8, studentId=12, reason=, startDate=2026-05-01, endDate=2026-05-08, days=8, status=0, currentApproverId=36, rejectReason=null, createTime=null, updateTime=null, studentName=null, clazzName=null, currentApproverName=null)]','Result(code=1, msg=success, data=null)',4,NULL,NULL,NULL,NULL,NULL,'高圆圆6'),(68,47,'2026-05-12 18:27:37','com.itheima.controller.LeaveRequestController','approve','[{leaveId=8, approverId=47, approverName=高圆圆6, action=2, comment=}]','Result(code=1, msg=success, data=null)',4,NULL,NULL,NULL,NULL,NULL,'高圆圆6'),(69,47,'2026-05-12 18:28:44','com.itheima.controller.LeaveRequestController','submit','[LeaveRequest(id=9, studentId=41, reason=, startDate=2026-05-01, endDate=2026-05-02, days=2, status=0, currentApproverId=47, rejectReason=null, createTime=null, updateTime=null, studentName=null, clazzName=null, currentApproverName=null)]','Result(code=1, msg=success, data=null)',4,NULL,NULL,NULL,NULL,NULL,'高圆圆6'),(70,47,'2026-05-12 18:35:16','com.itheima.controller.LeaveRequestController','approve','[{leaveId=9, approverId=47, approverName=高圆圆6, action=2, comment=}]','Result(code=1, msg=success, data=null)',4,NULL,NULL,NULL,NULL,NULL,'高圆圆6'),(71,47,'2026-05-12 18:36:53','com.itheima.controller.CourseController','save','[Course(id=13, name=java, clazzId=1, teacherId=36, courseDate=2026-05-12, startTime=18:36:37, endTime=20:36:37, room=, status=0, createTime=null, updateTime=null, clazzName=null, teacherName=null)]','Result(code=1, msg=success, data=null)',21,'新增',NULL,NULL,NULL,NULL,'高圆圆6'),(72,47,'2026-05-12 18:37:11','com.itheima.controller.AttendanceController','startSign','[1, 2]','Result(code=1, msg=success, data=null)',0,NULL,NULL,NULL,NULL,NULL,'高圆圆6'),(73,47,'2026-05-12 18:37:13','com.itheima.controller.AttendanceController','startSign','[1, 3]','Result(code=1, msg=success, data=335980)',0,NULL,NULL,NULL,NULL,NULL,'高圆圆6'),(74,47,'2026-05-12 18:37:17','com.itheima.controller.AttendanceController','endSign','[1]','Result(code=1, msg=success, data=null)',8,NULL,NULL,NULL,NULL,NULL,'高圆圆6'),(75,47,'2026-05-12 18:37:47','com.itheima.controller.LeaveRequestController','submit','[LeaveRequest(id=10, studentId=44, reason=生病, startDate=2026-05-12, endDate=2026-05-14, days=3, status=0, currentApproverId=47, rejectReason=null, createTime=null, updateTime=null, studentName=null, clazzName=null, currentApproverName=null)]','Result(code=1, msg=success, data=null)',12,NULL,NULL,NULL,NULL,NULL,'高圆圆6'),(76,47,'2026-05-12 18:37:50','com.itheima.controller.LeaveRequestController','approve','[{leaveId=10, approverId=47, approverName=高圆圆6, action=2, comment=}]','Result(code=1, msg=success, data=null)',13,NULL,NULL,NULL,NULL,NULL,'高圆圆6'),(77,47,'2026-05-12 18:38:15','com.itheima.controller.LeaveRequestController','submit','[LeaveRequest(id=11, studentId=44, reason=, startDate=2026-05-13, endDate=2026-05-14, days=2, status=0, currentApproverId=47, rejectReason=null, createTime=null, updateTime=null, studentName=null, clazzName=null, currentApproverName=null)]','Result(code=1, msg=success, data=null)',4,NULL,NULL,NULL,NULL,NULL,'高圆圆6'),(78,47,'2026-05-12 18:38:18','com.itheima.controller.LeaveRequestController','approve','[{leaveId=11, approverId=47, approverName=高圆圆6, action=1, comment=}]','Result(code=1, msg=success, data=null)',17,NULL,NULL,NULL,NULL,NULL,'高圆圆6'),(79,47,'2026-05-12 18:49:42','com.itheima.controller.StudentController','update','[Student(id=41, name=阿朱, no=2024062805, gender=2, phone=15800455005, idCard=510120000300200005, isCollege=0, address=北京市昌平区建材城西路5号, degree=3, graduationDate=2020-07-01, clazzId=13, violationCount=2, violationScore=8, createTime=2024-08-21T15:13:01, updateTime=2026-05-12T18:49:41.659893400, clazzName=null)]','Result(code=1, msg=success, data=null)',10,'修改','学生','阿朱',NULL,NULL,'高圆圆6'),(80,47,'2026-05-12 18:51:42','com.itheima.controller.CourseController','update','[Course(id=1, name=py, clazzId=13, teacherId=56, courseDate=2026-05-12, startTime=17:45:08, endTime=23:45:08, room=, status=0, signType=null, signCode=null, signStartTime=null, createTime=2026-05-12T17:45:24, updateTime=2026-05-12T18:25:13, clazzName=null, teacherName=null)]','Result(code=1, msg=success, data=null)',4,'修改',NULL,NULL,NULL,NULL,'高圆圆6'),(81,47,'2026-05-12 21:14:16','com.itheima.controller.AttendanceController','startSign','[1, 1]','Result(code=1, msg=success, data=null)',8,NULL,NULL,NULL,NULL,NULL,'高圆圆6'),(82,47,'2026-05-12 21:14:23','com.itheima.controller.AttendanceController','startSign','[13, 1]','Result(code=1, msg=success, data=null)',32,NULL,NULL,NULL,NULL,NULL,'高圆圆6'),(83,47,'2026-05-12 21:14:28','com.itheima.controller.AttendanceController','batchSign','[{courseId=13, studentIds=[14, 2, 4, 3, 11, 5]}]','Result(code=1, msg=success, data=null)',10,NULL,NULL,NULL,NULL,NULL,'高圆圆6'),(84,47,'2026-05-12 21:14:31','com.itheima.controller.AttendanceController','startSign','[13, 2]','Result(code=1, msg=success, data=null)',5,NULL,NULL,NULL,NULL,NULL,'高圆圆6'),(85,47,'2026-05-12 21:15:19','com.itheima.controller.AttendanceController','startSign','[13, 3]','Result(code=1, msg=success, data=040966)',5,NULL,NULL,NULL,NULL,NULL,'高圆圆6'),(86,47,'2026-05-12 21:15:23','com.itheima.controller.AttendanceController','endSign','[13]','Result(code=1, msg=success, data=null)',8,NULL,NULL,NULL,NULL,NULL,'高圆圆6'),(87,47,'2026-05-12 21:16:23','com.itheima.controller.AttendanceController','endSign','[13]','Result(code=1, msg=success, data=null)',7,NULL,NULL,NULL,NULL,NULL,'高圆圆6'),(88,47,'2026-05-12 21:16:42','com.itheima.controller.CourseController','update','[Course(id=13, name=java, clazzId=1, teacherId=36, courseDate=2026-05-13, startTime=18:36:37, endTime=20:36:37, room=, status=0, signType=null, signCode=null, signStartTime=null, createTime=2026-05-12T18:36:53, updateTime=2026-05-12T21:16:23, clazzName=null, teacherName=null)]','Result(code=1, msg=success, data=null)',8,'修改',NULL,NULL,NULL,NULL,'高圆圆6'),(89,47,'2026-05-12 21:20:22','com.itheima.controller.CourseController','delete','[13]','Result(code=1, msg=success, data=null)',4,'删除',NULL,NULL,NULL,NULL,'高圆圆6'),(90,47,'2026-05-12 21:20:24','com.itheima.controller.CourseController','delete','[1]','Result(code=1, msg=success, data=null)',2,'删除',NULL,NULL,NULL,NULL,'高圆圆6'),(91,47,'2026-05-12 21:20:50','com.itheima.controller.CourseController','save','[Course(id=14, name=py, clazzId=13, teacherId=56, courseDate=2026-05-12, startTime=20:20:25, endTime=23:20:25, room=4101, status=0, signType=null, signCode=null, signStartTime=null, createTime=null, updateTime=null, clazzName=null, teacherName=null)]','Result(code=1, msg=success, data=null)',10,'新增',NULL,NULL,NULL,NULL,'高圆圆6'),(92,47,'2026-05-12 21:21:27','com.itheima.controller.CourseController','save','[Course(id=15, name=java, clazzId=1, teacherId=36, courseDate=2026-05-12, startTime=19:20:52, endTime=22:20:52, room=1101, status=0, signType=null, signCode=null, signStartTime=null, createTime=null, updateTime=null, clazzName=null, teacherName=null)]','Result(code=1, msg=success, data=null)',6,'新增',NULL,NULL,NULL,NULL,'高圆圆6'),(93,47,'2026-05-12 21:21:59','com.itheima.controller.AttendanceController','endSign','[14]','Result(code=1, msg=success, data=null)',8,NULL,NULL,NULL,NULL,NULL,'高圆圆6'),(94,47,'2026-05-12 21:24:25','com.itheima.controller.CourseController','update','[Course(id=15, name=java, clazzId=1, teacherId=36, courseDate=2026-05-12, startTime=19:20:52, endTime=20:20:52, room=1101, status=0, signType=null, signCode=null, signStartTime=null, createTime=2026-05-12T21:21:27, updateTime=2026-05-12T21:21:27, clazzName=null, teacherName=null)]','Result(code=1, msg=success, data=null)',3,'修改',NULL,NULL,NULL,NULL,'高圆圆6'),(95,47,'2026-05-12 21:26:52','com.itheima.controller.LeaveRequestController','submit','[LeaveRequest(id=12, studentId=41, reason=, startDate=2026-05-11, endDate=2026-05-15, days=5, status=0, currentApproverId=47, rejectReason=null, createTime=null, updateTime=null, studentName=null, clazzName=null, currentApproverName=null)]','Result(code=1, msg=success, data=null)',12,NULL,NULL,NULL,NULL,NULL,'高圆圆6'),(96,47,'2026-05-12 21:27:24','com.itheima.controller.LeaveRequestController','approve','[{leaveId=12, approverId=47, approverName=高圆圆6, action=2, comment=}]','Result(code=1, msg=success, data=null)',9,NULL,NULL,NULL,NULL,NULL,'高圆圆6'),(97,47,'2026-05-12 21:27:34','com.itheima.controller.LeaveRequestController','submit','[LeaveRequest(id=13, studentId=41, reason=, startDate=2026-05-12, endDate=2026-05-13, days=2, status=0, currentApproverId=47, rejectReason=null, createTime=null, updateTime=null, studentName=null, clazzName=null, currentApproverName=null)]','Result(code=1, msg=success, data=null)',7,NULL,NULL,NULL,NULL,NULL,'高圆圆6'),(98,47,'2026-05-12 21:27:36','com.itheima.controller.LeaveRequestController','approve','[{leaveId=13, approverId=47, approverName=高圆圆6, action=1, comment=}]','Result(code=1, msg=success, data=null)',10,NULL,NULL,NULL,NULL,NULL,'高圆圆6'),(99,47,'2026-05-12 21:28:21','com.itheima.controller.AttendanceController','startSign','[14, 1]','Result(code=1, msg=success, data=null)',5,NULL,NULL,NULL,NULL,NULL,'高圆圆6'),(100,47,'2026-05-12 21:52:06','com.itheima.controller.AttendanceController','batchSign','[{courseId=14, studentIds=[41]}]','Result(code=1, msg=success, data=null)',8,NULL,NULL,NULL,NULL,NULL,'高圆圆6'),(101,47,'2026-05-12 21:54:40','com.itheima.controller.AttendanceController','startSign','[15, 1]','Result(code=1, msg=success, data=null)',7,NULL,NULL,NULL,NULL,NULL,'高圆圆6'),(102,47,'2026-05-12 21:54:43','com.itheima.controller.AttendanceController','sign','[{courseId=15, studentId=14, signType=1}]','Result(code=1, msg=success, data=null)',7,NULL,NULL,NULL,NULL,NULL,'高圆圆6'),(103,47,'2026-05-12 21:54:57','com.itheima.controller.AttendanceController','sign','[{courseId=15, studentId=5, signType=1, status=2}]','Result(code=1, msg=success, data=null)',4,NULL,NULL,NULL,NULL,NULL,'高圆圆6'),(104,47,'2026-05-12 21:54:58','com.itheima.controller.AttendanceController','sign','[{courseId=15, studentId=11, signType=1, status=2}]','Result(code=1, msg=success, data=null)',5,NULL,NULL,NULL,NULL,NULL,'高圆圆6'),(105,47,'2026-05-12 21:54:59','com.itheima.controller.AttendanceController','sign','[{courseId=15, studentId=3, signType=1, status=2}]','Result(code=1, msg=success, data=null)',6,NULL,NULL,NULL,NULL,NULL,'高圆圆6'),(106,47,'2026-05-12 21:54:59','com.itheima.controller.AttendanceController','sign','[{courseId=15, studentId=4, signType=1, status=2}]','Result(code=1, msg=success, data=null)',9,NULL,NULL,NULL,NULL,NULL,'高圆圆6'),(107,47,'2026-05-12 21:55:00','com.itheima.controller.AttendanceController','sign','[{courseId=15, studentId=2, signType=1}]','Result(code=1, msg=success, data=null)',5,NULL,NULL,NULL,NULL,NULL,'高圆圆6'),(108,47,'2026-05-12 21:55:06','com.itheima.controller.AttendanceController','batchSign','[{courseId=15, studentIds=[14, 2, 4, 3, 11, 5]}]','Result(code=1, msg=success, data=null)',11,NULL,NULL,NULL,NULL,NULL,'高圆圆6'),(109,47,'2026-05-12 21:55:55','com.itheima.controller.AttendanceController','sign','[{courseId=15, studentId=14, signType=1, status=2}]','Result(code=1, msg=success, data=null)',6,NULL,NULL,NULL,NULL,NULL,'高圆圆6'),(110,47,'2026-05-12 21:56:04','com.itheima.controller.AttendanceController','sign','[{courseId=15, studentId=11, signType=1}]','Result(code=1, msg=success, data=null)',6,NULL,NULL,NULL,NULL,NULL,'高圆圆6'),(111,47,'2026-05-12 21:56:05','com.itheima.controller.AttendanceController','sign','[{courseId=15, studentId=5, signType=1}]','Result(code=1, msg=success, data=null)',8,NULL,NULL,NULL,NULL,NULL,'高圆圆6'),(112,47,'2026-05-12 21:56:10','com.itheima.controller.AttendanceController','endSign','[15]','Result(code=1, msg=success, data=null)',12,NULL,NULL,NULL,NULL,NULL,'高圆圆6'),(113,47,'2026-05-12 22:26:46','com.itheima.controller.CourseController','save','[Course(id=16, name=C#, clazzId=8, teacherId=5, courseDate=2026-05-12, startTime=21:26:01, endTime=23:26:01, room=2101, status=0, signType=null, signCode=null, signStartTime=null, createTime=null, updateTime=null, clazzName=null, teacherName=null)]','Result(code=1, msg=success, data=null)',21,'新增',NULL,NULL,NULL,NULL,'高圆圆6'),(114,47,'2026-05-12 22:27:21','com.itheima.controller.AttendanceController','startSign','[16, 1]','Result(code=1, msg=success, data=null)',6,NULL,NULL,NULL,NULL,NULL,'高圆圆6'),(115,47,'2026-05-12 22:27:40','com.itheima.controller.AttendanceController','startSign','[16, 1]','Result(code=1, msg=success, data=null)',6,NULL,NULL,NULL,NULL,NULL,'高圆圆6'),(116,47,'2026-05-12 22:27:51','com.itheima.controller.AttendanceController','batchSign','[{courseId=16, studentIds=[12, 18]}]','Result(code=1, msg=success, data=null)',8,NULL,NULL,NULL,NULL,NULL,'高圆圆6'),(117,47,'2026-05-12 22:28:30','com.itheima.controller.LeaveRequestController','submit','[LeaveRequest(id=14, studentId=45, reason=, startDate=2026-05-12, endDate=2026-05-13, days=2, status=0, currentApproverId=47, rejectReason=null, createTime=null, updateTime=null, studentName=null, clazzName=null, currentApproverName=null)]','Result(code=1, msg=success, data=null)',11,NULL,NULL,NULL,NULL,NULL,'高圆圆6'),(118,47,'2026-05-12 22:28:35','com.itheima.controller.LeaveRequestController','approve','[{leaveId=14, approverId=47, approverName=高圆圆6, action=2, comment=}]','Result(code=1, msg=success, data=null)',12,NULL,NULL,NULL,NULL,NULL,'高圆圆6'),(119,2,'2026-05-12 22:31:04','com.itheima.controller.CourseController','save','[Course(id=17, name=计算机组成原理, clazzId=9, teacherId=6, courseDate=2026-05-12, startTime=22:40:30, endTime=23:30:30, room=5101, status=0, signType=null, signCode=null, signStartTime=null, createTime=null, updateTime=null, clazzName=null, teacherName=null)]','Result(code=1, msg=success, data=null)',7,'新增',NULL,NULL,NULL,NULL,'宋江'),(120,2,'2026-05-12 22:31:18','com.itheima.controller.CourseController','update','[Course(id=17, name=计算机组成原理, clazzId=12, teacherId=6, courseDate=2026-05-12, startTime=22:40:30, endTime=23:30:30, room=5101, status=0, signType=null, signCode=null, signStartTime=null, createTime=2026-05-12T22:31:03, updateTime=2026-05-12T22:31:03, clazzName=null, teacherName=null)]','Result(code=1, msg=success, data=null)',7,'修改',NULL,NULL,NULL,NULL,'宋江'),(121,2,'2026-05-12 22:31:24','com.itheima.controller.AttendanceController','startSign','[17, 1]','Result(code=1, msg=success, data=null)',6,NULL,NULL,NULL,NULL,NULL,'宋江'),(122,2,'2026-05-12 22:31:47','com.itheima.controller.CourseController','update','[Course(id=17, name=计算机组成原理, clazzId=11, teacherId=6, courseDate=2026-05-12, startTime=22:40:30, endTime=23:30:30, room=5101, status=0, signType=1, signCode=null, signStartTime=2026-05-12T22:31:23, createTime=2026-05-12T22:31:03, updateTime=2026-05-12T22:31:23, clazzName=null, teacherName=null)]','Result(code=1, msg=success, data=null)',4,'修改',NULL,NULL,NULL,NULL,'宋江'),(123,2,'2026-05-12 22:35:58','com.itheima.controller.CourseController','update','[Course(id=17, name=计算机组成原理, clazzId=11, teacherId=6, courseDate=2026-05-12, startTime=22:40:30, endTime=23:30:30, room=5101, status=0, signType=1, signCode=null, signStartTime=2026-05-12T22:31:23, createTime=2026-05-12T22:31:03, updateTime=2026-05-12T22:31:47, clazzName=null, teacherName=null)]','Result(code=1, msg=success, data=null)',16,'修改',NULL,NULL,NULL,NULL,'宋江'),(124,2,'2026-05-12 22:36:20','com.itheima.controller.CourseController','update','[Course(id=17, name=计算机组成原理, clazzId=13, teacherId=6, courseDate=2026-05-12, startTime=22:40:30, endTime=23:30:30, room=5101, status=0, signType=1, signCode=null, signStartTime=2026-05-12T22:31:23, createTime=2026-05-12T22:31:03, updateTime=2026-05-12T22:35:57, clazzName=null, teacherName=null)]','Result(code=1, msg=success, data=null)',13,'修改',NULL,NULL,NULL,NULL,'宋江'),(125,2,'2026-05-12 22:36:33','com.itheima.controller.CourseController','update','[Course(id=17, name=计算机组成原理, clazzId=11, teacherId=6, courseDate=2026-05-12, startTime=22:40:30, endTime=23:30:30, room=5101, status=0, signType=1, signCode=null, signStartTime=2026-05-12T22:31:23, createTime=2026-05-12T22:31:03, updateTime=2026-05-12T22:36:20, clazzName=null, teacherName=null)]','Result(code=1, msg=success, data=null)',12,'修改',NULL,NULL,NULL,NULL,'宋江'),(126,2,'2026-05-12 22:36:56','com.itheima.controller.AttendanceController','startSign','[17, 3]','Result(code=1, msg=success, data=812076)',6,NULL,NULL,NULL,NULL,NULL,'宋江'),(127,2,'2026-05-12 22:43:26','com.itheima.controller.CourseController','update','[Course(id=17, name=计算机组成原理, clazzId=11, teacherId=6, courseDate=2026-05-12, startTime=22:50:30, endTime=23:30:30, room=5101, status=0, signType=3, signCode=812076, signStartTime=2026-05-12T22:36:55, createTime=2026-05-12T22:31:03, updateTime=2026-05-12T22:36:55, clazzName=null, teacherName=null)]','Result(code=1, msg=success, data=null)',15,'修改',NULL,NULL,NULL,NULL,'宋江'),(128,2,'2026-05-12 22:43:37','com.itheima.controller.CourseController','update','[Course(id=17, name=计算机组成原理, clazzId=4, teacherId=6, courseDate=2026-05-12, startTime=22:50:30, endTime=23:30:30, room=5101, status=0, signType=3, signCode=812076, signStartTime=2026-05-12T22:36:55, createTime=2026-05-12T22:31:03, updateTime=2026-05-12T22:43:26, clazzName=null, teacherName=null)]','Result(code=1, msg=success, data=null)',14,'修改',NULL,NULL,NULL,NULL,'宋江'),(129,2,'2026-05-12 22:43:41','com.itheima.controller.CourseController','update','[Course(id=17, name=计算机组成原理, clazzId=11, teacherId=6, courseDate=2026-05-12, startTime=22:50:30, endTime=23:30:30, room=5101, status=0, signType=3, signCode=812076, signStartTime=2026-05-12T22:36:55, createTime=2026-05-12T22:31:03, updateTime=2026-05-12T22:43:37, clazzName=null, teacherName=null)]','Result(code=1, msg=success, data=null)',14,'修改',NULL,NULL,NULL,NULL,'宋江'),(130,2,'2026-05-12 22:43:47','com.itheima.controller.AttendanceController','startSign','[17, 1]','Result(code=1, msg=success, data=null)',6,NULL,NULL,NULL,NULL,NULL,'宋江'),(131,2,'2026-05-12 22:43:48','com.itheima.controller.AttendanceController','startSign','[17, 3]','Result(code=1, msg=success, data=970235)',5,NULL,NULL,NULL,NULL,NULL,'宋江'),(132,NULL,'2026-05-12 22:44:06','com.itheima.controller.AttendanceController','codeSign','[{code=970235, studentId=6}]','Result(code=1, msg=success, data=null)',6,NULL,NULL,NULL,NULL,NULL,NULL),(133,2,'2026-05-12 22:44:45','com.itheima.controller.AttendanceController','startSign','[17, 3]','Result(code=1, msg=success, data=266327)',7,NULL,NULL,NULL,NULL,NULL,'宋江'),(134,2,'2026-05-12 22:44:47','com.itheima.controller.AttendanceController','startSign','[17, 2]','Result(code=1, msg=success, data=null)',6,NULL,NULL,NULL,NULL,NULL,'宋江'),(135,2,'2026-05-12 22:45:27','com.itheima.controller.AttendanceController','startSign','[17, 2]','Result(code=1, msg=success, data=null)',7,NULL,NULL,NULL,NULL,NULL,'宋江'),(136,NULL,'2026-05-12 22:47:20','com.itheima.controller.AttendanceController','scanSign','[17, 8]','Result(code=1, msg=success, data=null)',8,NULL,NULL,NULL,NULL,NULL,NULL),(137,2,'2026-05-14 23:16:08','com.itheima.controller.CourseController','save','[Course(id=18, name=数据库, clazzId=11, teacherId=56, courseDate=2026-05-14, startTime=23:20:25, endTime=23:59:25, room=4101, status=0, signType=null, signCode=null, signStartTime=null, createTime=null, updateTime=null, clazzName=null, teacherName=null)]','Result(code=1, msg=success, data=null)',37,'新增',NULL,NULL,NULL,NULL,'宋江'),(138,2,'2026-05-14 23:16:17','com.itheima.controller.AttendanceController','startSign','[18, 1]','Result(code=1, msg=success, data=null)',7,NULL,NULL,NULL,NULL,NULL,'宋江'),(139,2,'2026-05-14 23:16:22','com.itheima.controller.AttendanceController','sign','[{courseId=18, studentId=8, signType=1}]','Result(code=1, msg=success, data=null)',7,NULL,NULL,NULL,NULL,NULL,'宋江'),(140,2,'2026-05-14 23:16:28','com.itheima.controller.AttendanceController','startSign','[18, 2]','Result(code=1, msg=success, data=null)',6,NULL,NULL,NULL,NULL,NULL,'宋江'),(141,2,'2026-05-14 23:22:56','com.itheima.controller.CourseController','update','[Course(id=18, name=数据库, clazzId=11, teacherId=56, courseDate=2026-05-14, startTime=23:30:25, endTime=23:59:25, room=4101, status=0, signType=2, signCode=null, signStartTime=2026-05-14T23:16:28, createTime=2026-05-14T23:16:08, updateTime=2026-05-14T23:16:28, clazzName=null, teacherName=null)]','Result(code=1, msg=success, data=null)',13,'修改',NULL,NULL,NULL,NULL,'宋江'),(142,2,'2026-05-14 23:23:12','com.itheima.controller.CourseController','update','[Course(id=18, name=数据库, clazzId=1, teacherId=56, courseDate=2026-05-14, startTime=23:30:25, endTime=23:59:25, room=4101, status=0, signType=2, signCode=null, signStartTime=2026-05-14T23:16:28, createTime=2026-05-14T23:16:08, updateTime=2026-05-14T23:22:56, clazzName=null, teacherName=null)]','Result(code=1, msg=success, data=null)',20,'修改',NULL,NULL,NULL,NULL,'宋江'),(143,2,'2026-05-14 23:23:17','com.itheima.controller.CourseController','update','[Course(id=18, name=数据库, clazzId=11, teacherId=56, courseDate=2026-05-14, startTime=23:30:25, endTime=23:59:25, room=4101, status=0, signType=2, signCode=null, signStartTime=2026-05-14T23:16:28, createTime=2026-05-14T23:16:08, updateTime=2026-05-14T23:23:12, clazzName=null, teacherName=null)]','Result(code=1, msg=success, data=null)',16,'修改',NULL,NULL,NULL,NULL,'宋江'),(144,2,'2026-05-14 23:31:18','com.itheima.controller.CourseController','delete','[18]','Result(code=1, msg=success, data=null)',8,'删除',NULL,NULL,NULL,NULL,'宋江'),(145,2,'2026-05-14 23:32:16','com.itheima.controller.CourseController','save','[Course(id=19, name=数据库, clazzId=11, teacherId=56, courseDate=2026-05-14, startTime=23:40:49, endTime=23:59:49, room=4101, status=0, signType=null, signCode=null, signStartTime=null, createTime=null, updateTime=null, clazzName=null, teacherName=null)]','Result(code=1, msg=success, data=null)',21,'新增',NULL,NULL,NULL,NULL,'宋江'),(146,2,'2026-05-14 23:33:25','com.itheima.controller.CourseController','delete','[19]','Result(code=1, msg=success, data=null)',5,'删除',NULL,NULL,NULL,NULL,'宋江'),(147,2,'2026-05-14 23:37:31','com.itheima.controller.CourseController','save','[Course(id=20, name=数据库, clazzId=12, teacherId=56, courseDate=2026-05-14, startTime=23:40:02, endTime=23:59:02, room=4101, status=0, signType=null, signCode=null, signStartTime=null, createTime=null, updateTime=null, clazzName=null, teacherName=null)]','Result(code=1, msg=success, data=null)',12,'新增',NULL,NULL,NULL,NULL,'宋江'),(148,2,'2026-05-14 23:37:47','com.itheima.controller.LeaveRequestController','submit','[LeaveRequest(id=15, studentId=44, reason=, startDate=2026-05-14, endDate=2026-05-15, days=2, status=0, currentApproverId=47, rejectReason=null, createTime=null, updateTime=null, studentName=null, clazzName=null, currentApproverName=null)]','Result(code=1, msg=success, data=null)',12,NULL,NULL,NULL,NULL,NULL,'宋江'),(149,2,'2026-05-14 23:39:06','com.itheima.controller.CourseController','delete','[20]','Result(code=1, msg=success, data=null)',4,'删除',NULL,NULL,NULL,NULL,'宋江'),(150,2,'2026-05-14 23:39:46','com.itheima.controller.CourseController','save','[Course(id=21, name=数据库, clazzId=11, teacherId=56, courseDate=2026-05-14, startTime=23:45:25, endTime=23:59:25, room=4101, status=0, signType=null, signCode=null, signStartTime=null, createTime=null, updateTime=null, clazzName=null, teacherName=null)]','Result(code=1, msg=success, data=null)',6,'新增',NULL,NULL,NULL,NULL,'宋江'),(151,2,'2026-05-14 23:40:16','com.itheima.controller.LeaveRequestController','submit','[LeaveRequest(id=16, studentId=13, reason=, startDate=2026-05-14, endDate=2026-05-15, days=2, status=0, currentApproverId=27, rejectReason=null, createTime=null, updateTime=null, studentName=null, clazzName=null, currentApproverName=null)]','Result(code=1, msg=success, data=null)',8,NULL,NULL,NULL,NULL,NULL,'宋江'),(152,27,'2026-05-14 23:40:34','com.itheima.controller.LeaveRequestController','approve','[{leaveId=16, approverId=27, approverName=李俊, action=1, comment=}]','Result(code=1, msg=success, data=null)',15,NULL,NULL,NULL,NULL,NULL,'李俊'),(153,27,'2026-05-14 23:40:48','com.itheima.controller.AttendanceController','startSign','[21, 2]','Result(code=1, msg=success, data=null)',7,NULL,NULL,NULL,NULL,NULL,'李俊'),(154,NULL,'2026-05-14 23:41:10','com.itheima.controller.AttendanceController','scanSign','[21, 8]','Result(code=1, msg=success, data=null)',8,NULL,NULL,NULL,NULL,NULL,NULL),(155,27,'2026-05-14 23:41:22','com.itheima.controller.AttendanceController','startSign','[21, 3]','Result(code=1, msg=success, data=306565)',8,NULL,NULL,NULL,NULL,NULL,'李俊'),(156,NULL,'2026-05-14 23:41:41','com.itheima.controller.AttendanceController','codeSign','[{code=306565, studentId=6}]','Result(code=1, msg=success, data=null)',8,NULL,NULL,NULL,NULL,NULL,NULL),(157,27,'2026-05-14 23:41:51','com.itheima.controller.AttendanceController','endSign','[21]','Result(code=1, msg=success, data=null)',7,NULL,NULL,NULL,NULL,NULL,'李俊'),(158,27,'2026-05-14 23:43:23','com.itheima.controller.DeptController','add','[com.itheima.pojo.Dept@712bb25c]','Result(code=1, msg=success, data=null)',4,'新增','部门','法务部',NULL,NULL,'李俊'),(159,27,'2026-05-14 23:43:47','com.itheima.controller.EmpController','update','[Emp(id=36, username=lindaiyu, password=123456, name=林黛玉, gender=2, phone=13309090000, job=6, salary=99999, image=https://xuanjing183.oss-cn-beijing.aliyuncs.com/2026/03/b444616f-f8a7-4a7f-9f7e-b2c46eea0a2b.jpg, entryDate=2014-03-15, deptId=43, createTime=2026-03-17T17:31:56, updateTime=2026-05-14T23:43:46.783480200, deptName=null, exprList=[EmpExpr(id=82, empId=36, begin=2026-03-28, end=2026-04-26, company=拼多多, job=销售), EmpExpr(id=83, empId=36, begin=2026-03-27, end=2026-04-27, company=百度, job=系统架构师)])]','Result(code=1, msg=success, data=null)',17,'修改','员工','林黛玉',NULL,NULL,'李俊'),(160,27,'2026-05-15 00:11:18','com.itheima.controller.ClazzController','update','[Clazz(id=4, name=前端就业90期, room=210, beginDate=2023-07-10, endDate=2024-01-20, masterId=30, subject=2, createTime=2023-06-01T17:45:12, updateTime=2026-05-15T00:11:17.743448100, masterName=null, status=null)]','Result(code=1, msg=success, data=null)',13,'修改','班级','前端就业90期',NULL,NULL,'李俊'),(161,2,'2026-05-20 15:52:52','com.itheima.controller.CourseController','save','[Course(id=22, name=GO语言, clazzId=11, teacherId=36, courseDate=2026-05-20, startTime=16:56:16, endTime=23:52:16, room=4401, status=0, signType=null, signCode=null, signStartTime=null, createTime=null, updateTime=null, clazzName=null, teacherName=null)]','Result(code=1, msg=success, data=null)',25,'新增',NULL,NULL,NULL,NULL,'宋江'),(162,2,'2026-05-20 15:57:05','com.itheima.controller.LeaveRequestController','submit','[LeaveRequest(id=17, studentId=41, reason=不舒服, startDate=2026-05-20, endDate=2026-05-21, days=2, status=0, currentApproverId=47, rejectReason=null, createTime=null, updateTime=null, studentName=null, clazzName=null, currentApproverName=null)]','Result(code=1, msg=success, data=null)',12,NULL,NULL,NULL,NULL,NULL,'宋江'),(163,47,'2026-05-20 15:57:56','com.itheima.controller.LeaveRequestController','approve','[{leaveId=17, approverId=47, approverName=高圆圆6, action=1, comment=}]','Result(code=1, msg=success, data=null)',14,NULL,NULL,NULL,NULL,NULL,'高圆圆6'),(164,47,'2026-05-20 15:58:08','com.itheima.controller.LeaveRequestController','approve','[{leaveId=15, approverId=47, approverName=高圆圆6, action=2, comment=}]','Result(code=1, msg=success, data=null)',8,NULL,NULL,NULL,NULL,NULL,'高圆圆6'),(165,2,'2026-05-20 17:12:26','com.itheima.controller.CourseController','update','[Course(id=22, name=GO语言, clazzId=11, teacherId=36, courseDate=2026-05-20, startTime=16:56:16, endTime=23:52:16, room=4401, status=0, signType=null, signCode=null, signStartTime=null, createTime=2026-05-20T15:52:52, updateTime=2026-05-20T15:52:52, clazzName=null, teacherName=null)]','Result(code=1, msg=success, data=null)',17,'修改',NULL,NULL,NULL,NULL,'宋江'),(166,2,'2026-05-20 17:12:33','com.itheima.controller.CourseController','update','[Course(id=22, name=GO语言, clazzId=11, teacherId=36, courseDate=2026-05-20, startTime=16:56:16, endTime=23:59:16, room=4401, status=0, signType=null, signCode=null, signStartTime=null, createTime=2026-05-20T15:52:52, updateTime=2026-05-20T17:12:25, clazzName=null, teacherName=null)]','Result(code=1, msg=success, data=null)',5,'修改',NULL,NULL,NULL,NULL,'宋江'),(167,2,'2026-05-20 17:55:08','com.itheima.controller.EmpController','update','[Emp(id=47, username=gaoyuanyuan6, password=***, name=高圆圆6, gender=2, phone=13309090089, job=1, salary=10000, image=https://xuanjing183.oss-cn-beijing.aliyuncs.com/2026/04/fd71de8d-48c9-4045-9a9e-20c7729ac3fe.jpg, entryDate=2024-08-19, deptId=16, createTime=2024-08-17T16:46:13, updateTime=2026-05-20T17:55:08.401504500, deptName=null, exprList=[EmpExpr(id=53, empId=47, begin=2024-08-01, end=2024-08-03, company=百度, job=java开发), EmpExpr(id=54, empId=47, begin=2024-08-05, end=2024-08-10, company=字节跳动, job=架构师), EmpExpr(id=55, empId=47, begin=2024-07-01, end=2024-07-31, company=黑马, job=程序员鼓励师)])]','Result(code=1, msg=success, data=null)',21,'修改','员工','高圆圆6',NULL,NULL,'宋江'),(168,2,'2026-05-20 18:13:21','com.itheima.controller.EmpController','update','[Emp(id=47, username=gaoyuanyuan6, password=***, name=高圆圆6, gender=2, phone=13309090089, job=1, salary=10000, image=https://xuanjing183.oss-cn-beijing.aliyuncs.com/2026/04/fd71de8d-48c9-4045-9a9e-20c7729ac3fe.jpg, entryDate=2024-08-19, deptId=16, createTime=2024-08-17T16:46:13, updateTime=2026-05-20T18:13:21.368650800, deptName=null, exprList=[EmpExpr(id=93, empId=47, begin=2024-07-01, end=2024-07-31, company=黑马, job=程序员鼓励师), EmpExpr(id=92, empId=47, begin=2024-08-05, end=2024-08-10, company=字节跳动, job=架构师), EmpExpr(id=91, empId=47, begin=2024-08-01, end=2024-08-03, company=百度, job=java开发)], roleIds=[1], roleCodes=null, roleNames=null)]','Result(code=1, msg=success, data=null)',45,'修改','员工','高圆圆6',NULL,NULL,'宋江'),(169,47,'2026-05-20 18:14:18','com.itheima.controller.AttendanceController','startSign','[22, 1]','Result(code=1, msg=success, data=null)',8,NULL,NULL,NULL,NULL,NULL,'高圆圆6'),(170,47,'2026-05-20 18:14:22','com.itheima.controller.AttendanceController','batchSign','[{courseId=22, studentIds=[8, 1, 7, 13, 6]}]','Result(code=1, msg=success, data=null)',13,NULL,NULL,NULL,NULL,NULL,'高圆圆6'),(171,47,'2026-05-20 18:14:43','com.itheima.controller.AttendanceController','batchSign','[{courseId=22, studentIds=[8, 1, 7, 13, 6]}]','Result(code=1, msg=success, data=null)',11,NULL,NULL,NULL,NULL,NULL,'高圆圆6'),(172,47,'2026-05-20 18:15:16','com.itheima.controller.StudentController','update','[Student(id=44, name=康敏, no=2024062808, gender=2, phone=15800770008, idCard=***, isCollege=0, address=北京市昌平区建材城西路8号, degree=4, graduationDate=2023-07-01, clazzId=13, violationCount=6, violationScore=30, createTime=2024-08-21T15:13:01, updateTime=2026-05-20T18:15:16.008934400, clazzName=null)]','Result(code=1, msg=success, data=null)',4,'修改','学生','康敏',NULL,NULL,'高圆圆6'),(173,47,'2026-05-20 18:18:15','com.itheima.controller.LeaveRequestController','submit','[LeaveRequest(id=18, studentId=44, reason=事假, startDate=2026-05-20, endDate=2026-05-28, days=9, status=0, currentApproverId=47, rejectReason=null, createTime=null, updateTime=null, studentName=null, clazzName=null, currentApproverName=null)]','Result(code=1, msg=success, data=null)',26,NULL,NULL,NULL,NULL,NULL,'高圆圆6'),(174,47,'2026-05-20 18:18:22','com.itheima.controller.LeaveRequestController','approve','[{leaveId=18, approverId=47, approverName=高圆圆6, action=1, comment=}]','Result(code=1, msg=success, data=null)',23,NULL,NULL,NULL,NULL,NULL,'高圆圆6'),(175,6,'2026-05-20 18:21:50','com.itheima.controller.LeaveRequestController','approve','[{leaveId=18, approverId=6, approverName=扈三娘, action=2, comment=天数过多，请出示必要请假证据}]','Result(code=1, msg=success, data=null)',8,NULL,NULL,NULL,NULL,NULL,'扈三娘'),(176,2,'2026-05-20 18:34:04','com.itheima.controller.CourseController','update','[Course(id=21, name=数据库, clazzId=11, teacherId=56, courseDate=2026-05-14, startTime=16:45:25, endTime=22:59:25, room=4101, status=0, signType=null, signCode=null, signStartTime=null, createTime=2026-05-14T23:39:45, updateTime=2026-05-14T23:41:51, clazzName=null, teacherName=null)]','Result(code=1, msg=success, data=null)',5,'修改',NULL,NULL,NULL,NULL,'宋江'),(177,2,'2026-05-20 18:41:32','com.itheima.controller.EmpController','update','[Emp(id=36, username=lindaiyu, password=***, name=林黛玉, gender=2, phone=13309090000, job=6, salary=99999, image=https://xuanjing183.oss-cn-beijing.aliyuncs.com/2026/03/b444616f-f8a7-4a7f-9f7e-b2c46eea0a2b.jpg, entryDate=2014-03-15, deptId=43, createTime=2026-03-17T17:31:56, updateTime=2026-05-20T18:41:32.156016200, deptName=null, exprList=[EmpExpr(id=90, empId=36, begin=2026-03-27, end=2026-04-27, company=百度, job=系统架构师), EmpExpr(id=89, empId=36, begin=2026-03-28, end=2026-04-26, company=拼多多, job=销售)], roleIds=[1], roleCodes=null, roleNames=null)]','Result(code=1, msg=success, data=null)',67,'修改','员工','林黛玉',NULL,NULL,'宋江'),(178,2,'2026-05-20 18:41:48','com.itheima.controller.AttendanceController','startSign','[22, 2]','Result(code=1, msg=success, data=null)',3,NULL,NULL,NULL,NULL,NULL,'宋江'),(179,2,'2026-05-20 18:46:26','com.itheima.controller.LeaveRequestController','submit','[LeaveRequest(id=19, studentId=44, reason=事假, startDate=2026-05-20, endDate=2026-05-30, days=11, status=0, currentApproverId=47, rejectReason=null, createTime=null, updateTime=null, studentName=null, clazzName=null, currentApproverName=null)]','Result(code=1, msg=success, data=null)',5,NULL,NULL,NULL,NULL,NULL,'宋江'),(180,2,'2026-05-21 00:23:18','com.itheima.controller.AttendanceController','batchSign','[{courseId=22, studentIds=[8, 1, 7, 13, 6]}]','Result(code=1, msg=success, data=null)',16,NULL,NULL,NULL,NULL,NULL,'宋江'),(181,2,'2026-05-21 00:23:40','com.itheima.controller.AttendanceController','endSign','[22]','Result(code=1, msg=success, data=null)',21,NULL,NULL,NULL,NULL,NULL,'宋江'),(182,2,'2026-05-21 00:23:49','com.itheima.controller.AttendanceController','endSign','[22]','Result(code=1, msg=success, data=null)',24,NULL,NULL,NULL,NULL,NULL,'宋江'),(183,2,'2026-05-21 00:25:14','com.itheima.controller.CourseController','save','[Course(id=23, name=C++, clazzId=13, teacherId=56, courseDate=2026-05-21, startTime=00:26:34, endTime=00:28:34, room=1101, status=0, signType=null, signCode=null, signStartTime=null, createTime=null, updateTime=null, clazzName=null, teacherName=null)]','Result(code=1, msg=success, data=null)',13,'新增','课程','23',NULL,'Course(id=23, name=C++, clazzId=13, teacherId=56, courseDate=2026-05-21, startTime=00:26:34, endTime=00:28:34, room=1101, status=0, signType=null, signCode=null, signStartTime=null, createTime=null, updateTime=null, clazzName=null, teacherName=null)','宋江'),(184,2,'2026-05-21 00:25:21','com.itheima.controller.CourseController','update','[Course(id=23, name=C++, clazzId=13, teacherId=56, courseDate=2026-05-21, startTime=00:26:34, endTime=00:27:34, room=1101, status=0, signType=null, signCode=null, signStartTime=null, createTime=2026-05-21T00:25:14, updateTime=2026-05-21T00:25:14, clazzName=null, teacherName=null)]','Result(code=1, msg=success, data=null)',7,'修改','课程','23',NULL,'下课时间：00:28:34 -> 00:27:34','宋江'),(185,2,'2026-05-21 00:25:54','com.itheima.controller.AttendanceController','startSign','[23, 2]','Result(code=1, msg=success, data=null)',6,NULL,NULL,NULL,NULL,NULL,'宋江'),(186,2,'2026-05-21 00:25:55','com.itheima.controller.AttendanceController','startSign','[23, 3]','Result(code=1, msg=success, data=950918)',6,NULL,NULL,NULL,NULL,NULL,'宋江'),(187,2,'2026-05-21 00:26:00','com.itheima.controller.AttendanceController','startSign','[23, 3]','Result(code=1, msg=success, data=452990)',7,NULL,NULL,NULL,NULL,NULL,'宋江'),(188,2,'2026-05-21 00:26:02','com.itheima.controller.AttendanceController','startSign','[23, 3]','Result(code=1, msg=success, data=841825)',4,NULL,NULL,NULL,NULL,NULL,'宋江'),(189,2,'2026-05-21 00:26:03','com.itheima.controller.AttendanceController','startSign','[23, 3]','Result(code=1, msg=success, data=629957)',5,NULL,NULL,NULL,NULL,NULL,'宋江'),(190,2,'2026-05-21 00:26:08','com.itheima.controller.AttendanceController','sign','[{courseId=23, studentId=44, signType=1}]','Result(code=1, msg=success, data=null)',7,NULL,NULL,NULL,NULL,NULL,'宋江'),(191,2,'2026-05-21 00:27:15','com.itheima.controller.AttendanceController','batchSign','[{courseId=23, studentIds=[41, 44]}]','Result(code=1, msg=success, data=null)',8,NULL,NULL,NULL,NULL,NULL,'宋江'),(192,2,'2026-05-21 00:27:22','com.itheima.controller.AttendanceController','batchSign','[{courseId=23, studentIds=[44]}]','Result(code=1, msg=success, data=null)',5,NULL,NULL,NULL,NULL,NULL,'宋江'),(193,2,'2026-05-21 00:27:36','com.itheima.controller.AttendanceController','endSign','[23]','Result(code=1, msg=success, data=null)',13,NULL,NULL,NULL,NULL,NULL,'宋江'),(194,2,'2026-05-21 00:28:35','com.itheima.controller.AttendanceController','endSign','[22]','Result(code=1, msg=success, data=null)',16,NULL,NULL,NULL,NULL,NULL,'宋江'),(195,2,'2026-05-21 00:28:45','com.itheima.controller.AttendanceController','endSign','[23]','Result(code=1, msg=success, data=null)',7,NULL,NULL,NULL,NULL,NULL,'宋江'),(196,2,'2026-05-21 00:35:53','com.itheima.controller.StudentController','update','[Student(id=54, name=郑成功, no=2024062818, gender=1, phone=15801820018, idCard=***, isCollege=0, address=北京市昌平区回龙观街道88号, degree=4, graduationDate=2021-07-01, clazzId=13, violationCount=0, violationScore=0, createTime=2024-08-21T15:13:01, updateTime=2026-05-21T00:35:53.480276400, clazzName=null)]','Result(code=1, msg=success, data=null)',7,'修改','学生','郑成功',NULL,'班级ID：12 -> 13','宋江'),(197,2,'2026-05-21 00:36:14','com.itheima.controller.LeaveRequestController','submit','[LeaveRequest(id=20, studentId=54, reason=生病, startDate=2026-05-21, endDate=2026-05-28, days=8, status=0, currentApproverId=47, rejectReason=null, createTime=null, updateTime=null, studentName=null, clazzName=null, currentApproverName=null)]','Result(code=1, msg=success, data=null)',10,NULL,NULL,NULL,NULL,NULL,'宋江'),(198,47,'2026-05-21 00:43:17','com.itheima.controller.LeaveRequestController','approve','[{leaveId=20, approverId=47, approverName=高圆圆6, action=2, comment=}]','Result(code=1, msg=success, data=null)',12,NULL,NULL,NULL,NULL,NULL,'高圆圆6'),(199,47,'2026-05-21 00:43:18','com.itheima.controller.LeaveRequestController','approve','[{leaveId=19, approverId=47, approverName=高圆圆6, action=2, comment=}]','Result(code=1, msg=success, data=null)',9,NULL,NULL,NULL,NULL,NULL,'高圆圆6'),(200,56,'2026-05-21 01:12:40','com.itheima.controller.LeaveRequestController','submit','[LeaveRequest(id=21, studentId=54, reason=头晕眼花, startDate=2026-05-21, endDate=2026-05-30, days=10, status=0, currentApproverId=47, rejectReason=null, createTime=null, updateTime=null, studentName=null, clazzName=null, currentApproverName=null)]','Result(code=1, msg=success, data=null)',17,NULL,NULL,NULL,NULL,NULL,'周奥'),(201,47,'2026-05-21 01:13:35','com.itheima.controller.LeaveRequestController','approve','[{leaveId=21, approverId=47, approverName=高圆圆6, action=2, comment=}]','Result(code=1, msg=success, data=null)',12,NULL,NULL,NULL,NULL,NULL,'高圆圆6'),(202,2,'2026-05-21 01:24:05','com.itheima.controller.AttendanceController','endSign',NULL,NULL,54,NULL,NULL,NULL,NULL,'结束签到：py','宋江'),(203,2,'2026-05-21 01:26:12','com.itheima.controller.AttendanceController','endSign',NULL,NULL,49,'结束签到','考勤',NULL,NULL,'结束签到：py','宋江');
/*!40000 ALTER TABLE `operate_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `permission`
--

DROP TABLE IF EXISTS `permission`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `permission` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `permission_code` varchar(100) NOT NULL COMMENT '鏉冮檺缂栫爜',
  `permission_name` varchar(100) NOT NULL COMMENT '鏉冮檺鍚嶇О',
  `module` varchar(50) DEFAULT NULL COMMENT '鎵?睘妯″潡',
  `description` varchar(200) DEFAULT NULL COMMENT '鏉冮檺璇存槑',
  `status` tinyint DEFAULT '1' COMMENT '鐘舵?: 1鍚?敤, 0绂佺敤',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP,
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_permission_code` (`permission_code`)
) ENGINE=InnoDB AUTO_INCREMENT=54 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='鏉冮檺琛';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `permission`
--

LOCK TABLES `permission` WRITE;
/*!40000 ALTER TABLE `permission` DISABLE KEYS */;
INSERT INTO `permission` VALUES (1,'dept:manage','Department Management','dept','Create, update and delete departments',0,'2026-05-20 16:07:20','2026-05-20 17:49:40'),(2,'emp:manage','Employee Management','emp','Create, update and delete employees',0,'2026-05-20 16:07:20','2026-05-20 17:49:40'),(3,'clazz:manage','Class Management','clazz','Create and update classes',0,'2026-05-20 16:07:20','2026-05-20 17:49:40'),(4,'clazz:delete','Class Delete','clazz','Delete classes',1,'2026-05-20 16:07:20','2026-05-20 17:49:40'),(5,'student:manage','Student Management','student','Create and update students',0,'2026-05-20 16:07:20','2026-05-20 17:49:40'),(6,'student:delete','Student Delete','student','Delete students',1,'2026-05-20 16:07:20','2026-05-20 17:49:40'),(7,'student:violation','Student Violation','student','Handle student violations',0,'2026-05-20 16:07:20','2026-05-20 17:49:40'),(8,'course:manage','Course Management','course','Create and update courses',0,'2026-05-20 16:07:20','2026-05-20 17:49:40'),(9,'course:delete','Course Delete','course','Delete courses',1,'2026-05-20 16:07:20','2026-05-20 17:49:40'),(10,'attendance:manage','Attendance Management','attendance','Start, end and batch process attendance',0,'2026-05-20 16:07:20','2026-05-20 17:49:40'),(11,'leave:approve','Leave Approval','leave','Approve leave requests',0,'2026-05-20 16:07:20','2026-05-20 17:49:40'),(12,'rbac:manage','RBAC Management','rbac','Manage roles, permissions and employee role assignments',0,'2026-05-20 16:07:20','2026-05-20 17:49:40'),(13,'dept:view','Department View','dept','View departments',1,'2026-05-20 17:49:40','2026-05-20 17:49:40'),(14,'dept:create','Department Create','dept','Create departments',1,'2026-05-20 17:49:40','2026-05-20 17:49:40'),(15,'dept:update','Department Update','dept','Update departments',1,'2026-05-20 17:49:40','2026-05-20 17:49:40'),(16,'dept:delete','Department Delete','dept','Delete departments',1,'2026-05-20 17:49:40','2026-05-20 17:49:40'),(17,'emp:view','Employee View','emp','View employees',1,'2026-05-20 17:49:40','2026-05-20 17:49:40'),(18,'emp:create','Employee Create','emp','Create employees',1,'2026-05-20 17:49:40','2026-05-20 17:49:40'),(19,'emp:update','Employee Update','emp','Update employees',1,'2026-05-20 17:49:40','2026-05-20 17:49:40'),(20,'emp:delete','Employee Delete','emp','Delete employees',1,'2026-05-20 17:49:40','2026-05-20 17:49:40'),(21,'emp:salary:view','Employee Salary View','emp','View employee salary change logs',1,'2026-05-20 17:49:40','2026-05-20 17:49:40'),(22,'rbac:view','RBAC View','rbac','View roles and permissions',1,'2026-05-20 17:49:40','2026-05-20 17:49:40'),(23,'rbac:assign_role','Employee Role Assign','rbac','Assign roles to employees',1,'2026-05-20 17:49:40','2026-05-20 17:49:40'),(24,'rbac:assign_permission','Role Permission Assign','rbac','Assign permissions to roles',1,'2026-05-20 17:49:40','2026-05-20 17:49:40'),(25,'dict:view','Dictionary View','dict','View dictionary data',1,'2026-05-20 17:49:40','2026-05-20 17:49:40'),(26,'dict:manage','Dictionary Manage','dict','Create, update and delete dictionary data',1,'2026-05-20 17:49:40','2026-05-20 17:49:40'),(27,'clazz:view','Class View','clazz','View classes',1,'2026-05-20 17:49:40','2026-05-20 17:49:40'),(28,'clazz:create','Class Create','clazz','Create classes',1,'2026-05-20 17:49:40','2026-05-20 17:49:40'),(29,'clazz:update','Class Update','clazz','Update classes',1,'2026-05-20 17:49:40','2026-05-20 17:49:40'),(30,'student:view','Student View','student','View students',1,'2026-05-20 17:49:40','2026-05-20 17:49:40'),(31,'student:create','Student Create','student','Create students',1,'2026-05-20 17:49:40','2026-05-20 17:49:40'),(32,'student:update','Student Update','student','Update students',1,'2026-05-20 17:49:40','2026-05-20 17:49:40'),(33,'student:violation:view','Student Violation View','student','View student violation logs',1,'2026-05-20 17:49:40','2026-05-20 17:49:40'),(34,'student:violation:handle','Student Violation Handle','student','Handle student violations',1,'2026-05-20 17:49:40','2026-05-20 17:49:40'),(35,'course:view','Course View','course','View courses',1,'2026-05-20 17:49:40','2026-05-20 17:49:40'),(36,'course:create','Course Create','course','Create courses',1,'2026-05-20 17:49:40','2026-05-20 17:49:40'),(37,'course:update','Course Update','course','Update courses',1,'2026-05-20 17:49:40','2026-05-20 17:49:40'),(38,'attendance:view','Attendance View','attendance','View attendance records',1,'2026-05-20 17:49:40','2026-05-20 17:49:40'),(39,'attendance:start','Attendance Start','attendance','Start attendance sign-in',1,'2026-05-20 17:49:40','2026-05-20 17:49:40'),(40,'attendance:sign','Attendance Sign','attendance','Manual sign-in',1,'2026-05-20 17:49:40','2026-05-20 17:49:40'),(41,'attendance:end','Attendance End','attendance','End attendance sign-in',1,'2026-05-20 17:49:40','2026-05-20 17:49:40'),(42,'attendance:batch_sign','Attendance Batch Sign','attendance','Batch sign-in',1,'2026-05-20 17:49:40','2026-05-20 17:49:40'),(43,'leave:view','Leave View','leave','View leave requests',1,'2026-05-20 17:49:40','2026-05-20 17:49:40'),(44,'leave:submit','Leave Submit','leave','Submit leave requests',1,'2026-05-20 17:49:40','2026-05-20 17:49:40'),(45,'leave:approve_head','Leave Head Teacher Approval','leave','Head teacher approval',1,'2026-05-20 17:49:40','2026-05-20 17:49:40'),(46,'leave:approve_manager','Leave Manager Approval','leave','Manager approval',1,'2026-05-20 17:49:40','2026-05-20 17:49:40'),(47,'task:view','Task View','task','View todo tasks',1,'2026-05-20 17:49:40','2026-05-20 17:49:40'),(48,'task:handle','Task Handle','task','Handle todo tasks',1,'2026-05-20 17:49:40','2026-05-20 17:49:40'),(49,'log:view','Log View','log','View operation logs',1,'2026-05-20 17:49:40','2026-05-20 17:49:40'),(50,'report:emp','Employee Report','report','View employee reports',1,'2026-05-20 17:49:40','2026-05-20 17:49:40'),(51,'report:student','Student Report','report','View student reports',1,'2026-05-20 17:49:40','2026-05-20 17:49:40'),(52,'report:attendance','Attendance Report','report','View attendance reports',1,'2026-05-20 17:49:40','2026-05-20 17:49:40'),(53,'upload:image','Image Upload','upload','Upload images or files',1,'2026-05-20 17:49:40','2026-05-20 17:49:40');
/*!40000 ALTER TABLE `permission` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `role`
--

DROP TABLE IF EXISTS `role`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `role` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `role_code` varchar(50) NOT NULL COMMENT '瑙掕壊缂栫爜',
  `role_name` varchar(50) NOT NULL COMMENT '瑙掕壊鍚嶇О',
  `description` varchar(200) DEFAULT NULL COMMENT '瑙掕壊璇存槑',
  `status` tinyint DEFAULT '1' COMMENT '鐘舵?: 1鍚?敤, 0绂佺敤',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP,
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_role_code` (`role_code`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='瑙掕壊琛';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `role`
--

LOCK TABLES `role` WRITE;
/*!40000 ALTER TABLE `role` DISABLE KEYS */;
INSERT INTO `role` VALUES (1,'HEAD_TEACHER','Head Teacher','Class, student, attendance and leave first approval permissions',1,'2026-05-20 16:07:20','2026-05-20 17:49:40'),(2,'TEACHER','Teacher','Course and attendance permissions',1,'2026-05-20 16:07:20','2026-05-20 17:49:40'),(3,'STUDENT_MANAGER','Student Manager','Student, violation, attendance supervision and final leave approval permissions',1,'2026-05-20 16:07:20','2026-05-20 17:49:40'),(4,'TEACHING_MANAGER','Teaching Manager','Class, course and teaching report permissions',1,'2026-05-20 16:07:20','2026-05-20 17:49:40'),(5,'CONSULTANT','Consultant','Student basic query permissions',1,'2026-05-20 16:07:20','2026-05-20 17:49:40'),(6,'SUPER_ADMIN','Super Admin','All system permissions',1,'2026-05-20 17:27:18','2026-05-20 17:49:40');
/*!40000 ALTER TABLE `role` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `role_permission`
--

DROP TABLE IF EXISTS `role_permission`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `role_permission` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `role_id` int unsigned NOT NULL COMMENT '瑙掕壊ID',
  `permission_id` int unsigned NOT NULL COMMENT '鏉冮檺ID',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_role_permission` (`role_id`,`permission_id`),
  KEY `fk_role_permission_permission` (`permission_id`),
  CONSTRAINT `fk_role_permission_permission` FOREIGN KEY (`permission_id`) REFERENCES `permission` (`id`),
  CONSTRAINT `fk_role_permission_role` FOREIGN KEY (`role_id`) REFERENCES `role` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=213 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='瑙掕壊鏉冮檺鍏宠仈琛';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `role_permission`
--

LOCK TABLES `role_permission` WRITE;
/*!40000 ALTER TABLE `role_permission` DISABLE KEYS */;
INSERT INTO `role_permission` VALUES (47,5,30,'2026-05-20 17:49:40'),(65,3,52,'2026-05-20 17:49:40'),(66,3,51,'2026-05-20 17:49:40'),(67,3,48,'2026-05-20 17:49:40'),(68,3,47,'2026-05-20 17:49:40'),(69,3,46,'2026-05-20 17:49:40'),(70,3,44,'2026-05-20 17:49:40'),(71,3,43,'2026-05-20 17:49:40'),(72,3,38,'2026-05-20 17:49:40'),(73,3,34,'2026-05-20 17:49:40'),(74,3,33,'2026-05-20 17:49:40'),(75,3,32,'2026-05-20 17:49:40'),(76,3,31,'2026-05-20 17:49:40'),(77,3,30,'2026-05-20 17:49:40'),(78,3,27,'2026-05-20 17:49:40'),(79,3,6,'2026-05-20 17:49:40'),(80,6,53,'2026-05-20 17:49:40'),(81,6,52,'2026-05-20 17:49:40'),(82,6,51,'2026-05-20 17:49:40'),(83,6,50,'2026-05-20 17:49:40'),(84,6,49,'2026-05-20 17:49:40'),(85,6,48,'2026-05-20 17:49:40'),(86,6,47,'2026-05-20 17:49:40'),(87,6,46,'2026-05-20 17:49:40'),(88,6,45,'2026-05-20 17:49:40'),(89,6,44,'2026-05-20 17:49:40'),(90,6,43,'2026-05-20 17:49:40'),(91,6,42,'2026-05-20 17:49:40'),(92,6,41,'2026-05-20 17:49:40'),(93,6,40,'2026-05-20 17:49:40'),(94,6,39,'2026-05-20 17:49:40'),(95,6,38,'2026-05-20 17:49:40'),(96,6,37,'2026-05-20 17:49:40'),(97,6,36,'2026-05-20 17:49:40'),(98,6,35,'2026-05-20 17:49:40'),(99,6,34,'2026-05-20 17:49:40'),(100,6,33,'2026-05-20 17:49:40'),(101,6,32,'2026-05-20 17:49:40'),(102,6,31,'2026-05-20 17:49:40'),(103,6,30,'2026-05-20 17:49:40'),(104,6,29,'2026-05-20 17:49:40'),(105,6,28,'2026-05-20 17:49:40'),(106,6,27,'2026-05-20 17:49:40'),(107,6,26,'2026-05-20 17:49:40'),(108,6,25,'2026-05-20 17:49:40'),(109,6,24,'2026-05-20 17:49:40'),(110,6,23,'2026-05-20 17:49:40'),(111,6,22,'2026-05-20 17:49:40'),(112,6,21,'2026-05-20 17:49:40'),(113,6,20,'2026-05-20 17:49:40'),(114,6,19,'2026-05-20 17:49:40'),(115,6,18,'2026-05-20 17:49:40'),(116,6,17,'2026-05-20 17:49:40'),(117,6,16,'2026-05-20 17:49:40'),(118,6,15,'2026-05-20 17:49:40'),(119,6,14,'2026-05-20 17:49:40'),(120,6,13,'2026-05-20 17:49:40'),(121,6,9,'2026-05-20 17:49:40'),(122,6,6,'2026-05-20 17:49:40'),(123,6,4,'2026-05-20 17:49:40'),(130,4,52,'2026-05-20 17:49:40'),(131,4,50,'2026-05-20 17:49:40'),(132,4,37,'2026-05-20 17:49:40'),(133,4,36,'2026-05-20 17:49:40'),(134,4,35,'2026-05-20 17:49:40'),(135,4,29,'2026-05-20 17:49:40'),(136,4,28,'2026-05-20 17:49:40'),(137,4,27,'2026-05-20 17:49:40'),(138,4,17,'2026-05-20 17:49:40'),(139,4,9,'2026-05-20 17:49:40'),(140,4,4,'2026-05-20 17:49:40'),(187,1,38,'2026-05-21 01:06:35'),(188,1,27,'2026-05-21 01:06:35'),(189,1,35,'2026-05-21 01:06:35'),(190,1,43,'2026-05-21 01:06:35'),(191,1,44,'2026-05-21 01:06:35'),(192,1,45,'2026-05-21 01:06:35'),(193,1,52,'2026-05-21 01:06:35'),(194,1,30,'2026-05-21 01:06:35'),(195,1,32,'2026-05-21 01:06:35'),(196,1,33,'2026-05-21 01:06:35'),(197,1,34,'2026-05-21 01:06:35'),(198,1,47,'2026-05-21 01:06:35'),(199,1,48,'2026-05-21 01:06:35'),(200,1,51,'2026-05-21 01:06:35'),(201,2,38,'2026-05-21 01:11:03'),(202,2,39,'2026-05-21 01:11:03'),(203,2,40,'2026-05-21 01:11:03'),(204,2,41,'2026-05-21 01:11:03'),(205,2,35,'2026-05-21 01:11:03'),(206,2,30,'2026-05-21 01:11:03'),(207,2,42,'2026-05-21 01:11:03'),(208,2,33,'2026-05-21 01:11:03'),(209,2,34,'2026-05-21 01:11:03'),(210,2,27,'2026-05-21 01:11:03'),(211,2,43,'2026-05-21 01:11:03'),(212,2,44,'2026-05-21 01:11:03');
/*!40000 ALTER TABLE `role_permission` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `student`
--

DROP TABLE IF EXISTS `student`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `student` (
  `id` int unsigned NOT NULL AUTO_INCREMENT COMMENT 'ID,主键',
  `name` varchar(10) NOT NULL COMMENT '姓名',
  `no` char(10) NOT NULL COMMENT '学号',
  `gender` tinyint unsigned NOT NULL COMMENT '性别, 1: 男, 2: 女',
  `phone` varchar(11) NOT NULL COMMENT '手机号',
  `id_card` char(18) NOT NULL COMMENT '身份证号',
  `is_college` tinyint unsigned NOT NULL COMMENT '是否来自于院校, 1:是, 0:否',
  `address` varchar(100) DEFAULT NULL COMMENT '联系地址',
  `degree` tinyint unsigned DEFAULT NULL COMMENT '最高学历, 1:初中, 2:高中, 3:大专, 4:本科, 5:硕士, 6:博士',
  `graduation_date` date DEFAULT NULL COMMENT '毕业时间',
  `clazz_id` int unsigned NOT NULL COMMENT '班级ID, 关联班级表ID',
  `violation_count` tinyint unsigned NOT NULL DEFAULT '0' COMMENT '违纪次数',
  `violation_score` tinyint unsigned NOT NULL DEFAULT '0' COMMENT '违纪扣分',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '修改时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `no` (`no`),
  UNIQUE KEY `phone` (`phone`),
  UNIQUE KEY `id_card` (`id_card`)
) ENGINE=InnoDB AUTO_INCREMENT=57 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='学员表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `student`
--

LOCK TABLES `student` WRITE;
/*!40000 ALTER TABLE `student` DISABLE KEYS */;
INSERT INTO `student` VALUES (1,'段誉','2022000001',1,'18800000001','110120000300200001',1,'北京市昌平区建材城西路1号',1,'2021-07-01',11,5,11,'2023-11-14 21:22:19','2026-05-21 00:28:35'),(2,'萧峰','2022000002',1,'18800210003','110120000300200002',1,'北京市昌平区建材城西路2号',2,'2022-07-01',1,0,0,'2023-11-14 21:22:19','2023-11-14 21:22:19'),(3,'虚竹','2022000003',1,'18800013001','110120000300200003',1,'北京市昌平区建材城西路3号',2,'2023-07-01',1,0,0,'2023-11-14 21:22:19','2023-11-14 21:22:19'),(4,'萧远山','2022000004',1,'18800003211','110120000300200004',1,'北京市昌平区建材城西路4号',3,'2024-07-01',1,0,0,'2023-11-14 21:22:19','2023-11-14 21:22:19'),(5,'阿朱','2022000005',2,'18800160002','110120000300200005',1,'北京市昌平区建材城西路5号',4,'2020-07-01',1,0,0,'2023-11-14 21:22:19','2023-11-14 21:22:19'),(6,'阿紫','2022000006',2,'18800000034','110120000300200006',1,'北京市昌平区建材城西路6号',4,'2021-07-01',11,0,0,'2023-11-14 21:22:19','2024-08-20 09:52:46'),(7,'游坦之','2022000007',1,'18800000067','110120000300200007',1,'北京市昌平区建材城西路7号',4,'2022-07-01',11,3,3,'2023-11-14 21:22:19','2026-05-21 00:28:35'),(8,'康敏','2022000008',2,'18800000077','110120000300200008',1,'北京市昌平区建材城西路8号',5,'2023-07-01',11,0,0,'2023-11-14 21:22:19','2024-08-20 09:52:54'),(11,'钟万仇','2022000011',1,'18800000391','110120000300200011',1,'北京市昌平区建材城西路11号',4,'2021-07-01',1,0,0,'2023-11-14 21:22:19','2023-11-15 16:21:24'),(12,'崔百泉','2022000012',1,'18800000781','110120000300200018',1,'北京市昌平区建材城西路12号',4,'2022-07-05',8,6,17,'2023-11-14 21:22:19','2023-12-13 14:33:58'),(13,'耶律洪基','2022000013',1,'18800008901','110120000300200013',1,'北京市昌平区建材城西路13号',4,'2023-07-01',11,0,0,'2023-11-14 21:22:19','2024-08-20 09:52:09'),(14,'天山童姥','2022000014',2,'18800009201','110120000300200014',1,'北京市昌平区建材城西路14号',4,'2024-07-01',1,0,0,'2023-11-14 21:22:19','2023-11-15 16:21:17'),(15,'刘竹庄','2022000015',1,'18800009401','110120000300200015',1,'北京市昌平区建材城西路15号',3,'2020-07-01',4,0,0,'2023-11-14 21:22:19','2023-11-14 21:22:19'),(16,'李春来','2022000016',1,'18800008501','110120000300200016',1,'北京市昌平区建材城西路16号',4,'2021-07-01',4,0,0,'2023-11-14 21:22:19','2023-11-14 21:22:19'),(17,'王语嫣','2022000017',2,'18800007601','110120000300200017',1,'北京市昌平区建材城西路17号',2,'2022-07-01',4,0,0,'2023-11-14 21:22:19','2023-11-14 21:22:19'),(18,'郑成功','2023001101',1,'13309092345','110110110110110110',0,'北京市昌平区回龙观街道88号',5,'2021-07-01',8,2,7,'2023-11-15 16:26:18','2023-11-15 16:40:10'),(37,'段誉','2024062801',1,'15800000001','510120000300200001',1,'北京市昌平区建材城西路1号',4,'2021-07-01',12,0,0,'2024-08-21 15:13:01','2024-08-21 15:13:01'),(38,'萧峰','2024062802',1,'15800210002','510120000300200002',0,'北京市昌平区建材城西路2号',4,'2022-07-01',12,0,0,'2024-08-21 15:13:01','2024-08-21 15:13:01'),(39,'虚竹','2024062803',1,'15800210003','510120000300200003',0,'北京市昌平区建材城西路3号',4,'2023-07-01',12,0,0,'2024-08-21 15:13:01','2024-08-21 15:13:01'),(40,'萧远山','2024062804',1,'15800350004','510120000300200004',0,'北京市昌平区建材城西路4号',4,'2024-07-01',12,3,9,'2024-08-21 15:13:01','2026-05-21 00:20:15'),(41,'阿朱','2024062805',2,'15800455005','510120000300200005',0,'北京市昌平区建材城西路5号',3,'2020-07-01',13,3,9,'2024-08-21 15:13:01','2026-05-14 23:43:01'),(42,'阿紫','2024062806',2,'15800560006','510120000300200006',0,'北京市昌平区建材城西路6号',4,'2021-07-01',12,1,3,'2024-08-21 15:13:01','2026-05-20 18:54:25'),(43,'游坦之','2024062807',1,'15800665007','510120000300200007',0,'北京市昌平区建材城西路7号',4,'2022-07-01',12,0,0,'2024-08-21 15:13:01','2024-08-21 15:13:01'),(44,'康敏','2024062808',2,'15800770008','510120000300200008',0,'北京市昌平区建材城西路8号',4,'2023-07-01',13,10,38,'2024-08-21 15:13:01','2026-05-21 00:30:53'),(45,'徐长老','2024062809',1,'15800875009','510120000300200009',0,'北京市昌平区建材城西路9号',4,'2024-07-01',12,0,0,'2024-08-21 15:13:01','2024-08-21 15:13:01'),(46,'云中鹤','2024062810',1,'15800980010','510120000300200010',1,'北京市昌平区建材城西路10号',5,'2020-07-01',12,0,0,'2024-08-21 15:13:01','2024-08-21 15:13:01'),(47,'钟万仇','2024062811',1,'15801085011','510120000300200011',0,'北京市昌平区建材城西路11号',6,'2021-07-01',12,0,0,'2024-08-21 15:13:01','2024-08-21 15:13:01'),(48,'崔百泉','2024062812',1,'15801190012','510120000300200012',0,'北京市昌平区建材城西路12号',3,'2022-07-05',12,0,0,'2024-08-21 15:13:01','2024-08-21 15:13:01'),(49,'耶律洪基','2024062813',1,'15801295013','510120000300200013',0,'北京市昌平区建材城西路13号',4,'2023-07-01',12,0,0,'2024-08-21 15:13:01','2024-08-21 15:13:01'),(50,'天山童姥','2024062814',2,'15801400014','510120000300200014',0,'北京市昌平区建材城西路14号',4,'2024-07-01',12,0,0,'2024-08-21 15:13:01','2024-08-21 15:13:01'),(51,'刘竹庄','2024062815',1,'15801505015','510120000300200015',0,'北京市昌平区建材城西路15号',4,'2020-07-01',12,0,0,'2024-08-21 15:13:01','2024-08-21 15:13:01'),(52,'李春来','2024062816',1,'15801610016','510120000300200016',0,'北京市昌平区建材城西路16号',3,'2021-07-01',12,0,0,'2024-08-21 15:13:01','2024-08-21 15:13:01'),(53,'王语嫣','2024062817',2,'15801715017','510120000300200017',1,'北京市昌平区建材城西路17号',4,'2022-07-01',12,0,0,'2024-08-21 15:13:01','2024-08-21 15:13:01'),(54,'郑成功','2024062818',1,'15801820018','510120000300200018',0,'北京市昌平区回龙观街道88号',4,'2021-07-01',13,1,1,'2024-08-21 15:13:01','2026-05-21 01:13:19');
/*!40000 ALTER TABLE `student` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `student_violation_log`
--

DROP TABLE IF EXISTS `student_violation_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `student_violation_log` (
  `id` int NOT NULL AUTO_INCREMENT,
  `student_id` int NOT NULL COMMENT '学生ID',
  `student_name` varchar(50) NOT NULL COMMENT '学生姓名',
  `reason` varchar(200) NOT NULL COMMENT '违纪原因',
  `score` int NOT NULL COMMENT '扣分值',
  `operator` varchar(50) DEFAULT NULL COMMENT '操作人',
  `course_id` int DEFAULT NULL COMMENT '违纪课程ID',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_student_id` (`student_id`),
  KEY `idx_violation_course_id` (`course_id`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `student_violation_log`
--

LOCK TABLES `student_violation_log` WRITE;
/*!40000 ALTER TABLE `student_violation_log` DISABLE KEYS */;
INSERT INTO `student_violation_log` VALUES (1,41,'阿朱','考试作弊',5,NULL,NULL,'2026-05-12 14:42:44'),(2,41,'阿朱','旷课 1 次',3,'宋江',NULL,'2026-05-12 15:54:11'),(3,41,'阿朱','课堂纪律差',1,'李俊',NULL,'2026-05-14 23:43:01'),(4,44,'康敏','旷课 1 次',3,'宋江',NULL,'2026-05-20 18:22:32'),(5,44,'康敏','课堂纪律差',1,'宋江',NULL,'2026-05-20 18:22:37'),(6,42,'阿紫','旷课 1 次',3,'高圆圆6',NULL,'2026-05-20 18:54:25'),(7,40,'萧远山','考试作弊',5,'高圆圆6',NULL,'2026-05-20 18:54:41'),(8,40,'萧远山','旷课 1 次',3,'高圆圆6',NULL,'2026-05-20 18:55:01'),(9,40,'萧远山','课堂纪律差',1,'宋江',NULL,'2026-05-21 00:20:15'),(10,44,'康敏','迟到/早退 1 次',1,'宋江',14,'2026-05-21 00:20:59'),(11,1,'段誉','absent reached 3 times',1,'system',NULL,'2026-05-21 00:23:40'),(12,7,'游坦之','absent reached 3 times',1,'system',NULL,'2026-05-21 00:23:40'),(13,1,'段誉','absent reached 3 times',1,'system',NULL,'2026-05-21 00:23:48'),(14,7,'游坦之','absent reached 3 times',1,'system',NULL,'2026-05-21 00:23:48'),(15,1,'段誉','absent reached 3 times',1,'system',NULL,'2026-05-21 00:28:35'),(16,7,'游坦之','absent reached 3 times',1,'system',NULL,'2026-05-21 00:28:35'),(17,44,'康敏','旷课 1 次',3,'宋江',14,'2026-05-21 00:30:53'),(18,54,'郑成功','迟到/早退 1 次',1,'周奥',23,'2026-05-21 01:13:19');
/*!40000 ALTER TABLE `student_violation_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_config`
--

DROP TABLE IF EXISTS `sys_config`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_config` (
  `id` int NOT NULL AUTO_INCREMENT,
  `config_key` varchar(100) NOT NULL COMMENT '配置键',
  `config_value` varchar(200) NOT NULL COMMENT '配置值',
  `description` varchar(300) DEFAULT NULL COMMENT '配置说明',
  `status` tinyint DEFAULT '1' COMMENT '状态: 1启用, 0禁用',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP,
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_sys_config_key` (`config_key`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='系统参数配置表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_config`
--

LOCK TABLES `sys_config` WRITE;
/*!40000 ALTER TABLE `sys_config` DISABLE KEYS */;
INSERT INTO `sys_config` VALUES (1,'attendance.sign_code_expire_minutes','10','签到码有效期，单位分钟',1,'2026-05-19 22:09:06','2026-05-20 15:46:49'),(2,'leave.short_leave_max_days','3','小于等于该天数时只需班主任审批',1,'2026-05-19 22:09:06','2026-05-20 15:46:49'),(3,'attendance.absent_threshold','3','缺勤累计多少次触发扣分',1,'2026-05-19 22:09:06','2026-05-20 15:46:49'),(4,'attendance.absent_score','1','缺勤触发后每次扣分',1,'2026-05-19 22:09:06','2026-05-20 15:46:49'),(5,'attendance.late_threshold','3','迟到累计多少次触发扣分',1,'2026-05-19 22:09:06','2026-05-20 15:46:49'),(6,'attendance.late_score','1','迟到触发后每次扣分',1,'2026-05-19 22:09:06','2026-05-20 15:46:49'),(7,'attendance.early_leave_threshold','3','早退累计多少次触发扣分',1,'2026-05-19 22:09:06','2026-05-20 15:46:49'),(8,'attendance.early_leave_score','1','早退触发后每次扣分',1,'2026-05-19 22:09:06','2026-05-20 15:46:49'),(9,'upload.max_file_size_mb','10','上传文件最大大小，单位MB',1,'2026-05-19 22:09:06','2026-05-20 15:46:49');
/*!40000 ALTER TABLE `sys_config` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `todo_task`
--

DROP TABLE IF EXISTS `todo_task`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `todo_task` (
  `id` int NOT NULL AUTO_INCREMENT,
  `biz_type` varchar(50) NOT NULL COMMENT '业务类型: LEAVE_APPROVAL(请假审批)',
  `biz_id` int NOT NULL COMMENT '业务ID(如leave_request.id)',
  `title` varchar(200) NOT NULL COMMENT '任务标题',
  `assignee_id` int NOT NULL COMMENT '负责人ID(emp表)',
  `status` tinyint DEFAULT '0' COMMENT '状态: 0待处理, 1已完成',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP,
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_assignee` (`assignee_id`),
  KEY `idx_status` (`status`)
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='待办任务表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `todo_task`
--

LOCK TABLES `todo_task` WRITE;
/*!40000 ALTER TABLE `todo_task` DISABLE KEYS */;
INSERT INTO `todo_task` VALUES (1,'LEAVE_APPROVAL',1,'学员阿朱申请请假20天',47,1,'2026-05-12 18:06:08','2026-05-12 18:06:32'),(2,'LEAVE_APPROVAL',2,'学员阿朱申请请假2天',47,1,'2026-05-12 18:10:01','2026-05-12 18:11:18'),(3,'LEAVE_APPROVAL',3,'学员康敏申请请假30天',47,1,'2026-05-12 18:12:56','2026-05-12 18:13:10'),(4,'LEAVE_APPROVAL',4,'学员阿朱申请请假30天',47,1,'2026-05-12 18:25:52','2026-05-12 18:26:07'),(5,'LEAVE_APPROVAL',5,'学员康敏申请请假2天',47,1,'2026-05-12 18:26:23','2026-05-12 18:26:26'),(6,'LEAVE_APPROVAL',6,'学员耶律洪基申请请假15天',27,1,'2026-05-12 18:26:45','2026-05-12 18:26:51'),(7,'LEAVE_APPROVAL',7,'学员阿朱申请请假2天',47,1,'2026-05-12 18:27:05','2026-05-12 18:27:07'),(8,'LEAVE_APPROVAL',8,'学员崔百泉申请请假8天',36,1,'2026-05-12 18:27:21','2026-05-12 18:27:37'),(9,'LEAVE_APPROVAL',9,'学员阿朱申请请假2天',47,1,'2026-05-12 18:28:44','2026-05-12 18:35:16'),(10,'LEAVE_APPROVAL',10,'学员康敏申请请假3天',47,1,'2026-05-12 18:37:47','2026-05-12 18:37:49'),(11,'LEAVE_APPROVAL',11,'学员康敏申请请假2天',47,1,'2026-05-12 18:38:14','2026-05-12 18:38:18'),(12,'LEAVE_APPROVAL',12,'学员阿朱申请请假5天',47,1,'2026-05-12 21:26:52','2026-05-12 21:27:24'),(13,'LEAVE_APPROVAL',13,'学员阿朱申请请假2天',47,1,'2026-05-12 21:27:33','2026-05-12 21:27:35'),(14,'LEAVE_APPROVAL',14,'学员徐长老申请请假2天',47,1,'2026-05-12 22:28:30','2026-05-12 22:28:35'),(15,'LEAVE_APPROVAL',15,'学员康敏申请请假2天',47,1,'2026-05-14 23:37:46','2026-05-20 15:58:08'),(16,'LEAVE_APPROVAL',16,'学员耶律洪基申请请假2天',27,1,'2026-05-14 23:40:15','2026-05-14 23:40:34'),(17,'LEAVE_APPROVAL',17,'Leave approval: 阿朱, 2 days',47,1,'2026-05-20 15:57:04','2026-05-20 15:57:55'),(18,'LEAVE_APPROVAL',18,'请假审批：康敏，共9天',47,1,'2026-05-20 18:18:15','2026-05-20 18:18:21'),(19,'LEAVE_APPROVAL',18,'主管复审：请假9天',6,1,'2026-05-20 18:18:21','2026-05-20 18:21:49'),(20,'LEAVE_APPROVAL',19,'请假审批：康敏，共11天',47,1,'2026-05-20 18:46:25','2026-05-21 00:43:18'),(21,'LEAVE_APPROVAL',20,'请假审批：郑成功，共8天',47,1,'2026-05-21 00:36:13','2026-05-21 00:43:16'),(22,'LEAVE_APPROVAL',21,'请假审批：郑成功，共10天',47,1,'2026-05-21 01:12:40','2026-05-21 01:13:35');
/*!40000 ALTER TABLE `todo_task` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-06-02 21:04:01
