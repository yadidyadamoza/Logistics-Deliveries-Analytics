-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: logistics_deliveries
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
-- Temporary view structure for view `vw_clean_deliveries`
--

DROP TABLE IF EXISTS `vw_clean_deliveries`;
/*!50001 DROP VIEW IF EXISTS `vw_clean_deliveries`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_clean_deliveries` AS SELECT 
 1 AS `delivery_id`,
 1 AS `courier_name`,
 1 AS `vehicle_type`,
 1 AS `courier_status`,
 1 AS `city`,
 1 AS `pickup_dt`,
 1 AS `dropoff_dt`,
 1 AS `delivery_duration_min`,
 1 AS `delivery_fee`,
 1 AS `status`*/;
SET character_set_client = @saved_cs_client;

--
-- Final view structure for view `vw_clean_deliveries`
--

/*!50001 DROP VIEW IF EXISTS `vw_clean_deliveries`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_clean_deliveries` AS with `deduplicated` as (select `d`.`delivery_id` AS `delivery_id`,`d`.`courier_name` AS `courier_name`,`d`.`city` AS `city`,`d`.`pickup_time` AS `pickup_time`,`d`.`dropoff_time` AS `dropoff_time`,`d`.`delivery_fee` AS `delivery_fee`,`d`.`status` AS `status`,row_number() OVER (PARTITION BY `d`.`delivery_id` ORDER BY `d`.`pickup_time` )  AS `rn` from `logistics_deliveries` `d` where ((`d`.`delivery_fee` >= 0) and (`d`.`city` is not null) and (`d`.`city` <> '') and (`d`.`dropoff_time` >= `d`.`pickup_time`))) select `d`.`delivery_id` AS `delivery_id`,`d`.`courier_name` AS `courier_name`,coalesce(`c`.`vehicle_type`,'Unmapped') AS `vehicle_type`,coalesce(`c`.`active_status`,'Unknown') AS `courier_status`,`d`.`city` AS `city`,str_to_date(`d`.`pickup_time`,'%d/%m/%Y %H:%i') AS `pickup_dt`,str_to_date(`d`.`dropoff_time`,'%d/%m/%Y %H:%i') AS `dropoff_dt`,timestampdiff(MINUTE,str_to_date(`d`.`pickup_time`,'%d/%m/%Y %H:%i'),str_to_date(`d`.`dropoff_time`,'%d/%m/%Y %H:%i')) AS `delivery_duration_min`,round(`d`.`delivery_fee`,2) AS `delivery_fee`,`d`.`status` AS `status` from (`deduplicated` `d` left join `logistics_couriers`.`logistics_couriers` `c` on((`c`.`full_name` = `d`.`courier_name`))) where (`d`.`rn` = 1) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-20 14:20:39
