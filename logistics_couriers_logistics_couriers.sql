-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: logistics_couriers
-- ------------------------------------------------------
-- Server version	8.0.46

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
-- Table structure for table `logistics_couriers`
--

DROP TABLE IF EXISTS `logistics_couriers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `logistics_couriers` (
  `courier_id` text,
  `full_name` text,
  `zone` text,
  `vehicle_type` text,
  `active_status` text
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `logistics_couriers`
--

LOCK TABLES `logistics_couriers` WRITE;
/*!40000 ALTER TABLE `logistics_couriers` DISABLE KEYS */;
INSERT INTO `logistics_couriers` VALUES ('C01','Noam Levi','Center','Scooter','Active'),('C02','Maya Cohen','South','Car','Active'),('C03','Daniel Mizrahi','Center','Scooter','Active'),('C04','Talia Ben-David','Center','Car','Active'),('C05','Omri Shapira','South','Van','Inactive'),('C06','Yael Peretz','North','Scooter','Active'),('C07','Itay Avraham','South','Car','Active'),('C08','Shira Katz','Center','Scooter','Active'),('C09','Alon Biton','South','Van','Active'),('C10','Lior Azulay','North','Car','Inactive'),('C11','Eden Vaknin','Center','Scooter','Active'),('C12','Ronen Tal','South','Car','Active'),('C13','Michal Ohana','Center','Van','Active'),('C14','Ori Friedman','North','Scooter','Active'),('C15','Dana Gold','South','Scooter','Inactive');
/*!40000 ALTER TABLE `logistics_couriers` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-20 14:20:39
