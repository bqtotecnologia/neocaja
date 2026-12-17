-- MySQL dump 10.13  Distrib 8.0.46, for Linux (x86_64)
--
-- Host: localhost    Database: neocaja
-- ------------------------------------------------------
-- Server version	8.0.46-0ubuntu0.24.04.6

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
-- Table structure for table `absolution_details`
--

DROP TABLE IF EXISTS `absolution_details`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `absolution_details` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `absolution` int unsigned NOT NULL,
  `concept` varchar(255) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id_UNIQUE` (`id`),
  KEY `absolution_details_absolutions_idx` (`absolution`),
  CONSTRAINT `absolution_details_absolutions` FOREIGN KEY (`absolution`) REFERENCES `absolutions` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=27 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `absolution_details`
--

LOCK TABLES `absolution_details` WRITE;
/*!40000 ALTER TABLE `absolution_details` DISABLE KEYS */;
INSERT INTO `absolution_details` VALUES (15,4,'FOC','2026-12-01 09:37:03'),(16,4,'6','2026-12-01 09:37:03'),(17,4,'7','2026-12-01 09:37:03'),(18,4,'8','2026-12-01 09:37:03'),(19,4,'9','2026-12-01 09:37:03'),(21,9,'FOC','2026-12-01 11:41:55'),(22,9,'1','2026-12-01 11:41:55'),(23,9,'2','2026-12-01 11:41:55'),(24,9,'10','2026-12-01 11:41:55'),(25,9,'11','2026-12-01 11:41:55'),(26,9,'12','2026-12-01 11:41:55');
/*!40000 ALTER TABLE `absolution_details` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `absolutions`
--

DROP TABLE IF EXISTS `absolutions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `absolutions` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `account` int unsigned NOT NULL,
  `period` int NOT NULL,
  `reason` varchar(255) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id_UNIQUE` (`id`),
  KEY `solvent_foc_account_idx` (`account`),
  CONSTRAINT `acquitted_foc_account` FOREIGN KEY (`account`) REFERENCES `accounts` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `absolutions`
--

LOCK TABLES `absolutions` WRITE;
/*!40000 ALTER TABLE `absolutions` DISABLE KEYS */;
INSERT INTO `absolutions` VALUES (4,21,49,'Porque sí','2026-11-27 15:41:26'),(9,28,45,'Ya lo había pagado','2026-12-01 11:40:03');
/*!40000 ALTER TABLE `absolutions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `account_history`
--

DROP TABLE IF EXISTS `account_history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `account_history` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `account` int unsigned NOT NULL,
  `company` int unsigned DEFAULT NULL,
  `scholarship` int unsigned DEFAULT NULL,
  `scholarship_coverage` decimal(10,2) DEFAULT NULL,
  `current` int NOT NULL DEFAULT '1',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `account_history_UNIQUE` (`id`),
  KEY `account_history_account_idx` (`account`),
  KEY `account_history_company_idx` (`company`),
  KEY `account_history_scholarship_idx` (`scholarship`),
  CONSTRAINT `account_history_account` FOREIGN KEY (`account`) REFERENCES `accounts` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `account_history_company` FOREIGN KEY (`company`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `account_history_scholarship` FOREIGN KEY (`scholarship`) REFERENCES `scholarships` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `account_history`
--

LOCK TABLES `account_history` WRITE;
/*!40000 ALTER TABLE `account_history` DISABLE KEYS */;
INSERT INTO `account_history` VALUES (1,1,NULL,NULL,NULL,1,'2026-10-26 08:04:18'),(2,2,NULL,NULL,NULL,1,'2026-10-27 15:39:38'),(3,3,NULL,NULL,NULL,1,'2026-10-27 15:43:11'),(4,4,NULL,NULL,NULL,1,'2026-10-28 15:00:35'),(5,5,NULL,NULL,NULL,1,'2026-10-28 15:28:16'),(6,6,NULL,NULL,NULL,1,'2026-10-28 15:31:26'),(7,7,NULL,NULL,NULL,1,'2026-11-04 09:45:28'),(8,8,NULL,NULL,NULL,1,'2026-11-04 09:55:20'),(9,9,NULL,NULL,NULL,1,'2026-11-04 11:36:57'),(10,10,NULL,NULL,NULL,1,'2026-11-04 14:19:50'),(11,13,NULL,NULL,NULL,1,'2026-11-09 10:59:10'),(12,21,NULL,NULL,NULL,1,'2026-11-16 15:37:35'),(13,22,NULL,NULL,NULL,1,'2026-11-23 09:06:58'),(14,23,NULL,NULL,NULL,1,'2026-11-23 09:12:58'),(15,24,NULL,NULL,NULL,1,'2026-11-23 09:19:22'),(16,25,NULL,NULL,NULL,1,'2026-11-26 08:38:22'),(17,26,NULL,NULL,NULL,1,'2026-11-26 11:39:55'),(18,27,NULL,NULL,NULL,1,'2026-11-26 14:19:45'),(19,28,NULL,NULL,NULL,1,'2026-12-01 10:36:50'),(20,29,NULL,NULL,NULL,1,'2026-12-08 08:18:08'),(21,30,NULL,NULL,NULL,1,'2026-12-08 09:01:12'),(22,31,NULL,NULL,NULL,1,'2026-12-08 09:18:04'),(23,32,NULL,NULL,NULL,1,'2026-12-08 09:42:43'),(24,33,NULL,NULL,NULL,1,'2026-12-08 14:33:49'),(25,34,NULL,NULL,NULL,1,'2026-12-09 08:35:56'),(26,35,NULL,NULL,NULL,1,'2026-12-09 09:15:48'),(27,36,NULL,NULL,NULL,1,'2026-12-09 10:51:57'),(28,37,NULL,NULL,NULL,1,'2026-12-11 08:41:50'),(29,38,NULL,NULL,NULL,1,'2026-12-15 07:26:14'),(30,39,NULL,NULL,NULL,1,'2026-12-16 14:24:41');
/*!40000 ALTER TABLE `account_history` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `MANUAL_account_history_AFTER_INSERT` AFTER INSERT ON `account_history` FOR EACH ROW BEGIN
    IF @app_audit IS NULL THEN
        INSERT INTO binnacle (action) VALUES (
            CONCAT(
                'Una persona ha agregado manualmente un historial de cliente ',
                ' con los siguientes datos: ',
                ' id:', COALESCE(NEW.id, 'NULL'), ',',
                ' account:', COALESCE(NEW.account, 'NULL'), ',',
                ' company:', COALESCE(NEW.company, 'NULL'), ',',
                ' scholarship:', COALESCE(NEW.scholarship, 'NULL'), ',',
                ' scholarship_coverage:', COALESCE(NEW.scholarship_coverage, 'NULL'), ',',
                ' current:', COALESCE(NEW.current, 'NULL'), ',',
                ' created_at:', COALESCE(NEW.created_at, 'NULL')
            )
        );
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `MANUAL_account_history_AFTER_UPDATE` AFTER UPDATE ON `account_history` FOR EACH ROW BEGIN
    IF @app_audit IS NULL THEN
        INSERT INTO binnacle (action) VALUES (
            CONCAT(
                'Una persona ha modificado manualmente un historial de cliente de id ',
                COALESCE(OLD.id, 'NULL'),
                ' con los siguientes datos: ',
                ' id:', COALESCE(OLD.id, 'NULL'), ' => ', COALESCE(NEW.id, 'NULL'), ',',
                ' account:', COALESCE(OLD.account, 'NULL'), ' => ', COALESCE(NEW.account, 'NULL'), ',',
                ' company:', COALESCE(OLD.company, 'NULL'), ' => ', COALESCE(NEW.company, 'NULL'), ',',
                ' scholarship:', COALESCE(OLD.scholarship, 'NULL'), ' => ', COALESCE(NEW.scholarship, 'NULL'), ',',
                ' scholarship_coverage:', COALESCE(OLD.scholarship_coverage, 'NULL'), ' => ', COALESCE(NEW.scholarship_coverage, 'NULL'), ',',
                ' current:', COALESCE(OLD.current, 'NULL'), ' => ', COALESCE(NEW.current, 'NULL'), ',',
                ' created_at:', COALESCE(OLD.created_at, 'NULL'), ' => ', COALESCE(NEW.created_at, 'NULL')
            )
        );
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `MANUAL_account_history_AFTER_DELETE` AFTER DELETE ON `account_history` FOR EACH ROW BEGIN
    IF @app_audit IS NULL THEN
        INSERT INTO binnacle (action) VALUES (
            CONCAT(
                'Una persona ha borrado manualmente un historial de cliente ',
                ' con los siguientes datos: ',
                ' id:', COALESCE(OLD.id, 'NULL'), ',',
                ' account:', COALESCE(OLD.account, 'NULL'), ',',
                ' company:', COALESCE(OLD.company, 'NULL'), ',',
                ' scholarship:', COALESCE(OLD.scholarship, 'NULL'), ',',
                ' scholarship_coverage:', COALESCE(OLD.scholarship_coverage, 'NULL'), ',',
                ' current:', COALESCE(OLD.current, 'NULL'), ',',
                ' created_at:', COALESCE(OLD.created_at, 'NULL')
            )
        );
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `accounts`
--

DROP TABLE IF EXISTS `accounts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `accounts` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `cedula` varchar(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `cedula_letter` char(1) COLLATE utf8mb4_general_ci NOT NULL,
  `names` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `surnames` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `address` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `phone` varchar(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `is_student` tinyint(1) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id_UNIQUE` (`id`),
  UNIQUE KEY `cedula_UNIQUE` (`cedula`,`cedula_letter`)
) ENGINE=InnoDB AUTO_INCREMENT=40 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `accounts`
--

LOCK TABLES `accounts` WRITE;
/*!40000 ALTER TABLE `accounts` DISABLE KEYS */;
INSERT INTO `accounts` VALUES (1,'29762740','V','Mayerlin Paola','Fernández Castillo','Cerritos blanco vereda 22 entre calles 3 y 4 casa 48 Municipio Iribarren parroquia Ana Soto estado Lara','4120517774',1,'2026-10-26 08:04:18'),(2,'32825093','V','Mishell Alexandra','Arroyo Rodríguez','Comunidad el trompillo parte baja calle mirador con calle negro primero casa S/N Municipio Iribarren Parroquia Unión estado Lara','4245183585',1,'2026-10-27 15:39:38'),(3,'32552376','V','Santiago Alejandro','Puerta Añez','Final de la calle 21 con Av Ribereña casa ) municipio Iribarren Parroquia Catedral estado Lara','4246209607',1,'2026-10-27 15:43:11'),(4,'32431963','V','Diego ','Sanoja Boves','Urb. las mercedes casa 16-11 Cabudare, Palavecino.','04129241753',1,'2026-10-28 15:00:35'),(5,'29944926','V','Josniell Alejandro','Ambrocio Sánchez','Terraza La ensenada Conjunto 1 casa 1A 71 Municipio Peña Parroquia San Andrés Estado Yaracuy','4145098641',1,'2026-10-28 15:28:16'),(6,'32714884','V','Paola Valentina','Escobar Soteldo','Calle 8 entre av 2 y 3 n de casa 2-81 Cocorote Yaracuy ','04226880109',1,'2026-10-28 15:31:26'),(7,'28019228','V','GABRIEL ALBERTO','SILVA MONTILLA','carrera 17 entre calles 45 y 46 #45-29','4163567008',1,'2026-11-04 09:45:28'),(8,'30880745','V','Brayan Daniel','Pérez Freitez','Comunidad La peña sector I casa 98 Municipio Iribarren Parroquia Unión Estado Lara','04145712651',1,'2026-11-04 09:55:20'),(9,'31271779','V','Víctor Jesús','Molina Cordero','Calle 53 entre carreras 16 y 17 casa 16-42 Municipio Iribarren Parroquia Concepción Estado Lara','4145099368',1,'2026-11-04 11:36:57'),(10,'32667657','V','Leonardo José','Romero Cañizales','Residencia las doñas. Piso 2 aprto. 2.8 Av Florencio Jiménez. Iribarren ','04127613883',1,'2026-11-04 14:19:50'),(11,'28720333','V','José David','Anzola Alvarez','Urb. la Puerta, calle 7 sur Cabudare','04149507880',1,'2026-11-05 11:20:08'),(13,'30353443','V','Zianya Verónica','Yánez Mambell','Ruiz Pineda 1 con vereda 7 callejón 1A parroquia Ana Soto municipio Iribarren estado Lara','04128497367',1,'2026-11-09 10:59:10'),(14,'28113673','V','JESUS ANTONIO','ANGULO  OLIVEROS','CUJI TAMACA SEGUNDA AVENIDA EL TRAPICHE, SECTOR LAS ACASIAS CON CALLE LOS ABUELOS','412-5671732',1,'2026-11-13 15:36:27'),(20,'31025775','V','Rafael Octavio','Jimenez Dudamel','Urb. La rosaleda calle C n# 44','04145069536',1,'2026-11-13 15:50:25'),(21,'32722365','V','Angelina Nicol','Ciliberti Meléndez','Sector cerro Lourdes cerca del politécnico casa Nº 7Parroquia Trinidad Samuel Municipio Torres Estado Lara','4145733189',1,'2026-11-16 15:37:35'),(22,'26577195','V','Jesus Pastor','Peraza Marchan','AV. Venezuela con calle 21, casa N° 64','04245421801',1,'2026-11-23 09:06:58'),(23,'31221679','V','Fabian Antonio','Da Cal Peña','Calle 15 entre carreras 4 y 5 Pueblo Nuevo Residencia Polo uno apto 44 piso 10','412-5500956',1,'2026-11-23 09:12:58'),(24,'28466582','V','Keybert Miguel','Rivero Duran','Urb Yucatan calle 15 casa 11','04125125618',1,'2026-11-23 09:19:22'),(25,'31766434','V','Annerys Gabriela','Naranjo Zozzaro','Calle 58 esquina carrera 3 brisas del aeropuerto casa 12-35 Municipio Iribarren Parroquia Concepción Estado Lara','4145474530',1,'2026-11-26 08:38:22'),(26,'32366399','V','Luis Eduardo','Palacios Soto','Santa Isabel La Lagunita Carrera 3A entre 5B casa # 13 Parroquia Ana Soto Municipio Iribarren Estado Lara ','4245967921',1,'2026-11-26 11:39:55'),(27,'29531196','V','Eloy Antonio','Rueda Angulo','Calle 41 entre Av. Venezuela y carrera 25 casa S/n','412-4672541',1,'2026-11-26 14:19:45'),(28,'31297396','V','Daniel José','Rodrìguez Sira','Quibor, Urb Playa Bonita casa B2-43 Municipio Jiménez Parroquia San Juan Bautista Rodríguez Estado Lara','412-6707809',1,'2026-12-01 10:36:50'),(29,'31536032','V','Anyelis Stephahia','Aldazoro Camacaro','Urb. policial calle 6 vía Andrés Bello. Av. principal vía Uribana. casa n 24 parroquia el cuji. Municipio Iribarren','04125027024',1,'2026-12-08 08:18:08'),(30,'26007248','V','Manuel Fernando','Carrasco Peña','Av Principal Los Crepúsculos Res. Altavista casa club torre 8 Apto  3-8. Parroquia Ana Soto Municipio Iribarren Estado Lara','4145558789',1,'2026-12-08 09:01:12'),(31,'31631285','V','Jesús Alejandro','Pire Durán','Carrera 30 entre calles 35 y 36 casa S/N Parroquia Catedral Municipio Iribarren Estado Lara','4245457735',1,'2026-12-08 09:18:04'),(32,'32646322','V','Diosnaitys Oviannis','Carrasco Crespo','Barrio Caribe II Calle 2 carrera 5A Casa 9 Parroquia Ana Soto Municipio Iribarren Estado Lara','04125640261',1,'2026-12-08 09:42:43'),(33,'32864555','V','José David','Hurtado Marcano','Ruezga sur, av. principal sector 6 bloque 2 apartamento 0202. Parroquia catedral. Iribarren.','04163525957',1,'2026-12-08 14:33:49'),(34,'33144066','V','Solimar Naomí','García Díaz','Calle 5 entre 7 y 9 San Francisco parroquia Ana Soto municipio Iribarren Barquisimeto Estado Lara','04245919245',1,'2026-12-09 08:35:56'),(35,'30797526','V','Nicolle Vanesa','Nayar García','Yaritagua carrera 7 entre calles 16 y 17 casa S/N Parroquia Santa Lucía Municipio Peña Estado Lara','4145791190',1,'2026-12-09 09:15:48'),(36,'32571022','V','Diego Alejandro','Sánchez Uzcátegui','Urb Piedras Blancas vereda 1 casa 1 parroquia Ana Soto del municipio Iribarren Barquisimeto Estado Lara','04245082785',1,'2026-12-09 10:51:57'),(37,'33496985','V','Oriana Paola','Pernalete Colmenarez','Av Pedro León Torres con calle 57 CMJ Apto 4-82 Parroquia Concepción Municipio Iribarren estado Lara','42455656450',1,'2026-12-11 08:41:50'),(38,'33034306','V','Daniel Alejandro','Sànchez Castillo','Urb Brisas de carorita II calle 2 casa 26 Parroquia El cuji Municipio Iribarren Estado Lara','4129334692',1,'2026-12-15 07:26:14'),(39,'30894943','V','Sebastián Josué','Rodríguez Valderrama','Carrera 9 entre calles 1 1A el Olivo Parroquia Ana Soto Municipio Iribarren Estado Lara ','4149516488',1,'2026-12-16 14:24:41');
/*!40000 ALTER TABLE `accounts` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `MANUAL_accounts_AFTER_INSERT` AFTER INSERT ON `accounts` FOR EACH ROW BEGIN
    IF @app_audit IS NULL THEN
        INSERT INTO binnacle (action) VALUES (
            CONCAT(
                'Una persona ha agregado manualmente un cliente ',
                ' con los siguientes datos: ',
                ' id:', COALESCE(NEW.id, 'NULL'), ',',
                ' cedula:', COALESCE(NEW.cedula, 'NULL'), ',',
                ' names:', COALESCE(NEW.names, 'NULL'), ',',
                ' surnames:', COALESCE(NEW.surnames, 'NULL'), ',',
                ' address:', COALESCE(NEW.address, 'NULL'), ',',
                ' phone:', COALESCE(NEW.phone, 'NULL'), ',',
                ' is_student:', COALESCE(NEW.is_student, 'NULL'), ',',
                ' created_at:', COALESCE(NEW.created_at, 'NULL')
            )
        );
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `MANUAL_accounts_AFTER_UPDATE` AFTER UPDATE ON `accounts` FOR EACH ROW BEGIN
    IF @app_audit IS NULL THEN
        INSERT INTO binnacle (action) VALUES (
            CONCAT(
                'Una persona ha modificado manualmente un cliente de id ',
                COALESCE(OLD.id, 'NULL'),
                ' con los siguientes datos: ',
                ' id:', COALESCE(OLD.id, 'NULL'), ' => ', COALESCE(NEW.id, 'NULL'), ',',
                ' cedula:', COALESCE(OLD.cedula, 'NULL'), ' => ', COALESCE(NEW.cedula, 'NULL'), ',',
                ' names:', COALESCE(OLD.names, 'NULL'), ' => ', COALESCE(NEW.names, 'NULL'), ',',
                ' surnames:', COALESCE(OLD.surnames, 'NULL'), ' => ', COALESCE(NEW.surnames, 'NULL'), ',',
                ' address:', COALESCE(OLD.address, 'NULL'), ' => ', COALESCE(NEW.address, 'NULL'), ',',
                ' phone:', COALESCE(OLD.phone, 'NULL'), ' => ', COALESCE(NEW.phone, 'NULL'), ',',
                ' is_student:', COALESCE(OLD.is_student, 'NULL'), ' => ', COALESCE(NEW.is_student, 'NULL'), ',',
                ' created_at:', COALESCE(OLD.created_at, 'NULL'), ' => ', COALESCE(NEW.created_at, 'NULL')
            )
        );
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `MANUAL_accounts_AFTER_DELETE` AFTER DELETE ON `accounts` FOR EACH ROW BEGIN
    IF @app_audit IS NULL THEN
        INSERT INTO binnacle (action) VALUES (
            CONCAT(
                'Una persona ha borrado manualmente un cliente ',
                ' con los siguientes datos: ',
                ' id:', COALESCE(OLD.id, 'NULL'), ',',
                ' cedula:', COALESCE(OLD.cedula, 'NULL'), ',',
                ' names:', COALESCE(OLD.names, 'NULL'), ',',
                ' surnames:', COALESCE(OLD.surnames, 'NULL'), ',',
                ' address:', COALESCE(OLD.address, 'NULL'), ',',
                ' phone:', COALESCE(OLD.phone, 'NULL'), ',',
                ' is_student:', COALESCE(OLD.is_student, 'NULL'), ',',
                ' created_at:', COALESCE(OLD.created_at, 'NULL')
            )
        );
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `admins`
--

DROP TABLE IF EXISTS `admins`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `admins` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `cedula` varchar(11) NOT NULL,
  `role` int unsigned NOT NULL,
  `active` tinyint NOT NULL DEFAULT '1',
  `allow_credit_note` tinyint(1) NOT NULL DEFAULT '0',
  `allow_annull_invoice` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id_UNIQUE` (`id`),
  UNIQUE KEY `cedula_UNIQUE` (`cedula`),
  KEY `admins_role_idx` (`role`),
  CONSTRAINT `admins_role` FOREIGN KEY (`role`) REFERENCES `roles` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `admins`
--

LOCK TABLES `admins` WRITE;
/*!40000 ALTER TABLE `admins` DISABLE KEYS */;
INSERT INTO `admins` VALUES (1,'Administrador Definitivo','-1',4,1,0,0,'2025-08-29 14:41:30'),(2,'Gabrielito','28019228',6,1,0,0,'2025-10-17 14:52:24'),(3,'José Navas','12020454',6,1,0,0,'2026-01-23 11:38:09'),(4,'Usuario SENIAT','0',5,1,0,0,'2026-02-05 14:13:10'),(5,'Henrry Alvarez','28679428',6,1,0,0,'2026-12-17 11:14:35');
/*!40000 ALTER TABLE `admins` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `MANUAL_admins_AFTER_INSERT` AFTER INSERT ON `admins` FOR EACH ROW BEGIN
    IF @app_audit IS NULL THEN
        INSERT INTO binnacle (action) VALUES (
            CONCAT(
                'Una persona ha agregado manualmente un administrador ',
                ' con los siguientes datos: ',
                ' id:', COALESCE(NEW.id, 'NULL'), ',',
                ' name:', COALESCE(NEW.name, 'NULL'), ',',
                ' cedula:', COALESCE(NEW.cedula, 'NULL'), ',',
                ' role:', COALESCE(NEW.role, 'NULL'), ',',
                ' active:', COALESCE(NEW.active, 'NULL'), ',',
                ' created_at:', COALESCE(NEW.created_at, 'NULL')
            )
        );
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `MANUAL_admins_AFTER_UPDATE` AFTER UPDATE ON `admins` FOR EACH ROW BEGIN
    IF @app_audit IS NULL THEN
        INSERT INTO binnacle (action) VALUES (
            CONCAT(
                'Una persona ha modificado manualmente un administrador de id ',
                COALESCE(OLD.id, 'NULL'),
                ' con los siguientes datos: ',
                ' id:', COALESCE(OLD.id, 'NULL'), ' => ', COALESCE(NEW.id, 'NULL'), ',',
                ' name:', COALESCE(OLD.name, 'NULL'), ' => ', COALESCE(NEW.name, 'NULL'), ',',
                ' cedula:', COALESCE(OLD.cedula, 'NULL'), ' => ', COALESCE(NEW.cedula, 'NULL'), ',',
                ' role:', COALESCE(OLD.role, 'NULL'), ' => ', COALESCE(NEW.role, 'NULL'), ',',
                ' active:', COALESCE(OLD.active, 'NULL'), ' => ', COALESCE(NEW.active, 'NULL'), ',',
                ' created_at:', COALESCE(OLD.created_at, 'NULL'), ' => ', COALESCE(NEW.created_at, 'NULL')
            )
        );
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `MANUAL_admins_AFTER_DELETE` AFTER DELETE ON `admins` FOR EACH ROW BEGIN
    IF @app_audit IS NULL THEN
        INSERT INTO binnacle (action) VALUES (
            CONCAT(
                'Una persona ha borrado manualmente un administrador ',
                ' con los siguientes datos: ',
                ' id:', COALESCE(OLD.id, 'NULL'), ',',
                ' name:', COALESCE(OLD.name, 'NULL'), ',',
                ' cedula:', COALESCE(OLD.cedula, 'NULL'), ',',
                ' role:', COALESCE(OLD.role, 'NULL'), ',',
                ' active:', COALESCE(OLD.active, 'NULL'), ',',
                ' created_at:', COALESCE(OLD.created_at, 'NULL')
            )
        );
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `api_config`
--

DROP TABLE IF EXISTS `api_config`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `api_config` (
  `vdc_ht` varchar(100) NOT NULL,
  `vdc_encryption_key` varchar(100) NOT NULL,
  `vdc_encryption_vector` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `api_config`
--

LOCK TABLES `api_config` WRITE;
/*!40000 ALTER TABLE `api_config` DISABLE KEYS */;
INSERT INTO `api_config` VALUES ('hQs9VY4lmNZsaWdWN0tjkw==','$aso@cob!1.10007','vcbu@syscob1.117');
/*!40000 ALTER TABLE `api_config` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `authentications`
--

DROP TABLE IF EXISTS `authentications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `authentications` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `cedula` varchar(25) NOT NULL,
  `last_attempt` datetime DEFAULT NULL,
  `login_attempts` int DEFAULT '0',
  `login_cooldown` datetime DEFAULT NULL,
  `last_connection` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `cedula_UNIQUE` (`cedula`),
  UNIQUE KEY `id_UNIQUE` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=56 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `authentications`
--

LOCK TABLES `authentications` WRITE;
/*!40000 ALTER TABLE `authentications` DISABLE KEYS */;
INSERT INTO `authentications` VALUES (1,'28019228','2026-12-17 11:14:14',0,'2026-02-13 10:18:08','2026-12-17 11:14:14','2026-03-19 07:49:59'),(2,'31181474','2026-09-08 11:34:33',0,NULL,'2026-09-08 11:34:33','2026-03-19 07:49:59'),(3,'29997652','2026-09-09 14:10:55',0,NULL,'2026-09-09 14:10:55','2026-03-19 07:49:59'),(4,'NuevaCajaSuper','2026-09-03 15:47:22',0,NULL,'2026-09-03 15:47:22','2026-03-19 07:49:59'),(5,'*53N14TU5R*','2026-03-17 10:47:14',0,NULL,'2026-03-17 10:47:14','2026-03-19 07:49:59'),(6,'26577195','2026-12-09 13:33:45',0,NULL,'2026-12-09 13:33:45','2026-09-17 15:44:15'),(7,'30676029','2026-09-18 14:55:14',0,NULL,'2026-09-18 14:55:14','2026-09-18 07:48:25'),(8,'31297396','2026-12-01 12:11:38',0,NULL,'2026-12-01 12:11:38','2026-09-18 07:51:55'),(9,'28720333','2026-11-12 15:28:59',0,NULL,'2026-11-12 15:28:59','2026-11-05 11:20:08'),(10,'33496979','2026-11-05 15:21:00',1,NULL,NULL,'2026-11-05 15:21:00'),(11,'31271779','2026-11-05 15:21:03',1,NULL,NULL,'2026-11-05 15:21:03'),(12,'32714884','2026-12-03 08:02:38',3,'2026-12-03 08:12:38',NULL,'2026-11-05 15:21:08'),(13,'32728000','2026-12-03 08:02:14',2,NULL,NULL,'2026-11-05 15:21:13'),(14,'32958287','2026-12-03 08:02:11',2,NULL,NULL,'2026-11-05 15:21:17'),(15,'31631379','2026-11-05 15:21:21',1,NULL,NULL,'2026-11-05 15:21:21'),(16,'32398257','2026-11-05 15:21:24',1,NULL,NULL,'2026-11-05 15:21:24'),(17,'31174308','2026-11-05 15:21:28',1,NULL,NULL,'2026-11-05 15:21:28'),(18,'29693419','2026-11-05 15:21:32',1,NULL,NULL,'2026-11-05 15:21:32'),(19,'32735691','2026-11-05 15:21:35',1,NULL,NULL,'2026-11-05 15:21:35'),(20,'32781791','2026-11-05 15:21:40',1,NULL,NULL,'2026-11-05 15:21:40'),(21,'32431963','2026-11-06 16:06:21',2,NULL,NULL,'2026-11-05 15:21:43'),(22,'20941654','2026-11-05 15:21:47',1,NULL,NULL,'2026-11-05 15:21:47'),(23,'29873787','2026-11-05 15:21:52',1,NULL,NULL,'2026-11-05 15:21:52'),(24,'32572295','2026-11-05 15:21:56',1,NULL,NULL,'2026-11-05 15:21:56'),(25,'30759253','2026-11-05 15:22:00',1,NULL,NULL,'2026-11-05 15:22:00'),(26,'30716892','2026-11-05 15:22:03',1,NULL,NULL,'2026-11-05 15:22:03'),(27,'27554751','2026-11-05 15:22:06',1,NULL,NULL,'2026-11-05 15:22:06'),(28,'26799051','2026-11-05 15:22:10',1,NULL,NULL,'2026-11-05 15:22:10'),(29,'30353443','2026-12-02 10:24:34',0,NULL,'2026-12-02 10:24:34','2026-11-05 15:22:15'),(30,'29762740','2026-12-03 08:02:21',3,'2026-12-03 08:12:21',NULL,'2026-11-06 16:06:03'),(31,'29944926','2026-11-06 16:06:17',1,NULL,NULL,'2026-11-06 16:06:17'),(32,'32552376','2026-12-03 08:02:34',2,NULL,NULL,'2026-11-06 16:06:25'),(33,'28113673','2026-11-13 15:46:56',0,NULL,'2026-11-13 15:37:49','2026-11-13 15:36:27'),(34,'31025775','2026-11-13 15:50:55',0,NULL,'2026-11-13 15:50:55','2026-11-13 15:50:25'),(35,'31221679','2026-11-23 09:17:43',0,NULL,'2026-11-23 09:17:43','2026-11-23 09:12:58'),(36,'28466582','2026-11-23 09:19:22',0,NULL,'2026-11-23 09:19:22','2026-11-23 09:19:22'),(37,'12020454','2026-11-26 09:49:24',0,NULL,'2026-11-26 09:49:24','2026-11-26 08:05:31'),(38,'31766434','2026-12-02 10:14:22',1,NULL,NULL,'2026-12-02 10:14:22'),(39,'32599591','2026-12-03 08:02:04',1,NULL,NULL,'2026-12-03 08:02:04'),(40,'32161933','2026-12-03 08:02:08',1,NULL,NULL,'2026-12-03 08:02:08'),(41,'27524344','2026-12-03 08:02:17',1,NULL,NULL,'2026-12-03 08:02:17'),(42,'32722365','2026-12-08 08:16:17',0,NULL,'2026-12-08 08:16:17','2026-12-03 08:02:29'),(43,'32667657','2026-12-04 13:22:20',0,NULL,'2026-12-04 13:22:20','2026-12-03 08:02:41'),(44,'26007248','2026-12-08 09:01:12',0,NULL,'2026-12-08 09:01:12','2026-12-08 08:16:35'),(45,'31536032','2026-12-11 14:48:41',0,NULL,'2026-12-11 14:48:41','2026-12-08 08:18:08'),(46,'31631285','2026-12-15 11:20:45',0,NULL,'2026-12-15 11:20:45','2026-12-08 09:18:04'),(47,'32646322','2026-12-15 08:41:20',0,NULL,'2026-12-15 08:41:20','2026-12-08 09:42:43'),(48,'32864555','2026-12-17 07:43:49',0,NULL,'2026-12-17 07:43:49','2026-12-08 14:33:48'),(49,'33144066','2026-12-09 08:35:56',0,NULL,'2026-12-09 08:35:56','2026-12-09 08:35:56'),(50,'30797526','2026-12-15 13:29:57',0,NULL,'2026-12-15 13:29:57','2026-12-09 09:15:48'),(51,'32571022','2026-12-09 10:51:57',0,NULL,'2026-12-09 10:51:57','2026-12-09 10:51:57'),(52,'28247922','2026-12-09 13:33:36',1,NULL,NULL,'2026-12-09 13:33:36'),(53,'33496985','2026-12-11 08:41:50',0,NULL,'2026-12-11 08:41:50','2026-12-11 08:41:50'),(54,'33034306','2026-12-15 07:26:14',0,NULL,'2026-12-15 07:26:14','2026-12-15 07:26:14'),(55,'30894943','2026-12-16 14:24:41',0,NULL,'2026-12-16 14:24:41','2026-12-16 14:24:41');
/*!40000 ALTER TABLE `authentications` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `MANUAL_authentications_AFTER_INSERT` AFTER INSERT ON `authentications` FOR EACH ROW BEGIN
    IF @app_audit IS NULL THEN
        INSERT INTO binnacle (action) VALUES (
            CONCAT(
                'Una persona ha agregado manualmente una información de autenticación',
                ' con los siguientes datos: ',
                ' id:', COALESCE(NEW.id, 'NULL'), ',',
                ' cedula:', COALESCE(NEW.cedula, 'NULL'), ',',
                ' last_attempt:', COALESCE(NEW.last_attempt, 'NULL'), ',',
                ' login_attempts:', COALESCE(NEW.login_attempts, 'NULL'), ',',
                ' login_cooldown:', COALESCE(NEW.login_cooldown, 'NULL'), ',',
                ' last_connection:', COALESCE(NEW.last_connection, 'NULL')
            )
        );
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `MANUAL_authentications_AFTER_UPDATE` AFTER UPDATE ON `authentications` FOR EACH ROW BEGIN
    IF @app_audit IS NULL THEN
        INSERT INTO binnacle (action) VALUES (
            CONCAT(
                'Una persona ha modificado manualmente una información de autenticación de id ', 
                COALESCE(OLD.id, 'NULL'),
                ' con los siguientes datos: ',
                ' id:', COALESCE(OLD.id, 'NULL'), ' => ', COALESCE(NEW.id, 'NULL'), ',',
                ' cedula:', COALESCE(OLD.cedula, 'NULL'), ' => ', COALESCE(NEW.cedula, 'NULL'), ',',
                ' last_attempt:', COALESCE(OLD.last_attempt, 'NULL'), ' => ', COALESCE(NEW.last_attempt, 'NULL'), ',',
                ' login_attempts:', COALESCE(OLD.login_attempts, 'NULL'), ' => ', COALESCE(NEW.login_attempts, 'NULL'), ',',
                ' login_cooldown:', COALESCE(OLD.login_cooldown, 'NULL'), ' => ', COALESCE(NEW.login_cooldown, 'NULL'), ',',
                ' last_connection:', COALESCE(OLD.last_connection, 'NULL'), ' => ', COALESCE(NEW.last_connection, 'NULL'), ',',
                ' created_at:', COALESCE(OLD.created_at, 'NULL'), ' => ', COALESCE(NEW.created_at, 'NULL')
            )
        );
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `MANUAL_authentications_AFTER_DELETE` AFTER DELETE ON `authentications` FOR EACH ROW BEGIN
    IF @app_audit IS NULL THEN
        INSERT INTO binnacle (action) VALUES (
            CONCAT(
                'Una persona ha borrado manualmente un ',
                ' con los siguientes datos: ',
                ' id:', COALESCE(OLD.id, 'NULL'), ',',
                ' cedula:', COALESCE(OLD.cedula, 'NULL'), ',',
                ' last_attempt:', COALESCE(OLD.last_attempt, 'NULL'), ',',
                ' login_attempts:', COALESCE(OLD.login_attempts, 'NULL'), ',',
                ' login_cooldown:', COALESCE(OLD.login_cooldown, 'NULL'), ',',
                ' last_connection:', COALESCE(OLD.last_connection, 'NULL'), ',',
                ' created_at:', COALESCE(OLD.created_at, 'NULL')
            )
        );
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `banks`
--

DROP TABLE IF EXISTS `banks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `banks` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(50) NOT NULL,
  `code` varchar(4) NOT NULL,
  `image` varchar(50) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id_UNIQUE` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=35 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `banks`
--

LOCK TABLES `banks` WRITE;
/*!40000 ALTER TABLE `banks` DISABLE KEYS */;
INSERT INTO `banks` VALUES (1,'100%BANCO','0156',NULL,'2026-12-14 08:11:08'),(2,'ABN AMRO BANK','0196',NULL,'2026-12-14 08:11:08'),(3,'BANCAMIGA BANCO MICROFINANCIERO, C.A.','0172',NULL,'2026-12-14 08:11:08'),(4,'BANCO ACTIVO BANCO COMERCIAL, C.A.','0171',NULL,'2026-12-14 08:11:08'),(5,'BANCO AGRICOLA','0166',NULL,'2026-12-14 08:11:08'),(6,'BANCO BICENTENARIO','0175',NULL,'2026-12-14 08:11:08'),(7,'BANCO CARONI C.A. BANCO UNIVERSAL','0128',NULL,'2026-12-14 08:11:08'),(8,'BANCO DE DESARROLLO DEL MICROEMPRESARIO','0164',NULL,'2026-12-14 08:11:08'),(9,'BANCO DE VENEZUELA S.A.I.C.A.','0102',NULL,'2026-12-14 08:11:08'),(10,'BANCO DEL CARIBE C.A.','0114',NULL,'2026-12-14 08:11:08'),(11,'BANCO DEL PUEBLO SOBERANO C.A.','0149',NULL,'2026-12-14 08:11:08'),(12,'BANCO DEL TESORO','0163',NULL,'2026-12-14 08:11:08'),(13,'BANCO ESPIRITO SANTO S.A.','0176',NULL,'2026-12-14 08:11:08'),(14,'BANCO EXTERIOR C.A.','0115',NULL,'2026-12-14 08:11:08'),(15,'BANCO INDUSTRIAL DE VENEZUELA.','0003',NULL,'2026-12-14 08:11:08'),(16,'BANCO INTERNACIONAL DE DESARROLLO C.A.','0173',NULL,'2026-12-14 08:11:08'),(17,'BANCO MERCANTIL C.A.','0105','mercantil.png','2026-12-14 08:11:08'),(18,'BANCO NACIONAL DE CREDITO','0191',NULL,'2026-12-14 08:11:08'),(19,'BANCO OCCIDENTAL DE DESCUENTO.','0116',NULL,'2026-12-14 08:11:08'),(20,'BANCO PLAZA','0138',NULL,'2026-12-14 08:11:08'),(21,'BANCO PROVINCIAL BBVA','0108',NULL,'2026-12-14 08:11:08'),(22,'BANCO VENEZOLANO DE CREDITO S.A.','0104','venezolano_de_credito.png','2026-12-14 08:11:08'),(23,'BANCRECER S.A. BANCO DE DESARROLLO','0168',NULL,'2026-12-14 08:11:08'),(24,'BANESCO BANCO UNIVERSAL','0134',NULL,'2026-12-14 08:11:08'),(25,'BANFANB','0177',NULL,'2026-12-14 08:11:08'),(26,'BANGENTE','0146',NULL,'2026-12-14 08:11:08'),(27,'BANPLUS BANCO COMERCIAL C.A','0174',NULL,'2026-12-14 08:11:08'),(28,'CITIBANK','0190',NULL,'2026-12-14 08:11:08'),(29,'CORP BANCA','0121',NULL,'2026-12-14 08:11:08'),(30,'DELSUR BANCO UNIVERSAL','0157',NULL,'2026-12-14 08:11:08'),(31,'FONDO COMUN','0151',NULL,'2026-12-14 08:11:08'),(32,'INSTITUTO MUNICIPAL DE CRÉDITO POPULAR','0601',NULL,'2026-12-14 08:11:08'),(33,'MIBANCO BANCO DE DESARROLLO C.A.','0169',NULL,'2026-12-14 08:11:08'),(34,'SOFITASA','0137',NULL,'2026-12-14 08:11:08');
/*!40000 ALTER TABLE `banks` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `binnacle`
--

DROP TABLE IF EXISTS `binnacle`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `binnacle` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `ip_address` varchar(30) DEFAULT NULL,
  `user` int DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `action` text NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id_UNIQUE` (`id`),
  KEY `binnacle_admin_idx` (`user`)
) ENGINE=InnoDB AUTO_INCREMENT=1069 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `binnacle`
--

LOCK TABLES `binnacle` WRITE;
/*!40000 ALTER TABLE `binnacle` DISABLE KEYS */;
INSERT INTO `binnacle` VALUES (1,'::1',2,'2026-10-26 08:04:37','Creó la factura Nº 1, Numero de control: 1. Al cliente Mayerlin Paola Fernández Castillo de cédula 29762740'),(2,'::1',2,'2026-10-27 10:48:12','Ha ingresado al sistema'),(3,'::1',2,'2026-10-27 11:09:24','Atualizó la tasa del Dólar con un valor de 887.3020 para la fecha 27/10/2026'),(4,'::1',2,'2026-10-27 14:39:28','Ha ingresado al sistema'),(5,'::1',2,'2026-10-27 15:27:11','Ha ingresado al sistema'),(6,'::1',2,'2026-10-27 15:48:06','Creó la factura Nº 2, Numero de control: 2. Al cliente Santiago Alejandro Puerta Añez de cédula 32552376'),(7,NULL,NULL,'2026-10-27 15:48:23','Una persona ha borrado manualmente una factura  con los siguientes datos:  id:2, invoice_number:2, control_number:2, account:3, observation:NULL, active:1, period:49, created_at:2026-10-27 15:48:06, rate_date:2026-10-27'),(8,'::1',2,'2026-10-27 15:48:29','Creó la factura Nº 2, Numero de control: 2. Al cliente Santiago Alejandro Puerta Añez de cédula 32552376'),(9,'::1',2,'2026-10-28 11:46:46','Ha ingresado al sistema'),(10,'::1',2,'2026-10-28 11:47:00','Atualizó la tasa del Dólar con un valor de 888.1183 para la fecha 28/10/2026'),(11,NULL,NULL,'2026-10-28 11:49:15','Una persona ha agregado manualmente una variable global  con los siguientes datos:  id:5, name:Numero de control'),(12,'::1',2,'2026-10-28 11:58:33','Cerró sesión'),(13,NULL,NULL,'2026-10-28 14:17:33','Una persona ha agregado manualmente un historial de variable global  con los siguientes datos:  id:19, global_var:5, value:3.00, current:1, created_at:2026-10-28 14:17:33'),(14,'::1',2,'2026-10-28 14:58:54','Ha ingresado al sistema'),(15,'::1',2,'2026-10-28 15:01:18','Creó la factura Nº 3, Numero de control: 3. Al cliente Diego  Sanoja Boves de cédula 32431963'),(16,NULL,NULL,'2026-10-28 15:06:28','Una persona ha agregado manualmente una variable global  con los siguientes datos:  id:6, name:Numero de factura'),(17,NULL,NULL,'2026-10-28 15:06:28','Una persona ha modificado manualmente una variable global de id 5 con los siguientes datos:  id:5 => 5, name:Numero de control => Numero de control'),(18,NULL,NULL,'2026-10-28 15:07:02','Una persona ha modificado manualmente un historial de variable global de id 19 con los siguientes datos:  id:19 => 19, global_var:5 => 5, value:3.00 => 4.00, current:1 => 1, created_at:2026-10-28 14:17:33 => 2026-10-28 14:17:33'),(19,NULL,NULL,'2026-10-28 15:07:02','Una persona ha agregado manualmente un historial de variable global  con los siguientes datos:  id:20, global_var:6, value:4.00, current:1, created_at:2026-10-28 15:07:02'),(20,NULL,NULL,'2026-10-28 15:12:07','Una persona ha modificado manualmente un historial de variable global de id 19 con los siguientes datos:  id:19 => 19, global_var:5 => 5, value:4.00 => 5.00, current:1 => 1, created_at:2026-10-28 14:17:33 => 2026-10-28 14:17:33'),(21,NULL,NULL,'2026-10-28 15:12:17','Una persona ha modificado manualmente un historial de variable global de id 19 con los siguientes datos:  id:19 => 19, global_var:5 => 5, value:5.00 => 4.00, current:1 => 1, created_at:2026-10-28 14:17:33 => 2026-10-28 14:17:33'),(22,'::1',2,'2026-10-28 15:29:09','Creó la factura Nº 4, Numero de control: 4. Al cliente Josniell Alejandro Ambrocio Sánchez de cédula 29944926'),(23,NULL,NULL,'2026-10-28 15:31:07','Una persona ha modificado manualmente un historial de variable global de id 19 con los siguientes datos:  id:19 => 19, global_var:5 => 5, value:4.00 => 5.00, current:1 => 1, created_at:2026-10-28 14:17:33 => 2026-10-28 14:17:33'),(24,NULL,NULL,'2026-10-28 15:31:13','Una persona ha modificado manualmente un historial de variable global de id 20 con los siguientes datos:  id:20 => 20, global_var:6 => 6, value:4.00 => 5.00, current:1 => 1, created_at:2026-10-28 15:07:02 => 2026-10-28 15:07:02'),(25,'::1',2,'2026-10-28 15:32:03','Creó la factura Nº 5, Numero de control: 5. Al cliente Paola Valentina Escobar Soteldo de cédula 32714884'),(26,'::1',2,'2026-11-02 14:27:10','Ha ingresado al sistema'),(27,'::1',2,'2026-11-02 14:27:38','Atualizó la tasa del Dólar con un valor de 889.5754 para la fecha 31/10/2026'),(28,'::1',2,'2026-11-03 08:43:54','Ha ingresado al sistema'),(29,'::1',2,'2026-11-03 08:44:06','Atualizó la tasa del Dólar con un valor de 891.1054 para la fecha 03/11/2026'),(30,'::1',2,'2026-11-03 11:02:21','Ha ingresado al sistema'),(31,'::1',2,'2026-11-03 11:04:00','Registró el rango de meses de 6-12 para el periodo 2-2026'),(32,'::1',2,'2026-11-03 11:50:39','Ha ingresado al sistema'),(33,'::1',2,'2026-11-03 11:54:36','Registró el rango de meses de 1-5 para el periodo 3-2026'),(34,'::1',2,'2026-11-03 11:55:05','Actualizó el rango de meses del periodo 2-2026. Al mes de inicio 11. Al mes de fin 3'),(35,'::1',2,'2026-11-03 11:55:16','Actualizó el rango de meses del periodo 2-2026. Al mes de inicio 6. Al mes de fin 12'),(36,'::1',2,'2026-11-04 09:44:51','Ha ingresado al sistema'),(37,'::1',2,'2026-11-04 09:45:02','Atualizó la tasa del Dólar con un valor de 893.2173 para la fecha 04/11/2026'),(38,'::1',2,'2026-11-04 11:35:56','Ha ingresado al sistema'),(39,'::1',2,'2026-11-04 14:06:26','Ha ingresado al sistema'),(40,'::1',2,'2026-11-04 14:53:05','Registró el rango de meses de 2-5 para el periodo 1-2026'),(41,'::1',2,'2026-11-04 15:38:31','Actualizó el rango de meses del periodo 1-2026. Al mes de fin 6'),(42,'::1',2,'2026-11-05 10:43:09','Ha ingresado al sistema'),(43,'::1',2,'2026-11-05 10:43:23','Atualizó la tasa del Dólar con un valor de 894.8876 para la fecha 05/11/2026'),(44,'::1',2,'2026-11-05 11:18:45','Ha ingresado al sistema'),(45,'::1',2,'2026-11-05 11:19:49','Ha ingresado al sistema'),(46,'::1',2,'2026-11-05 11:20:07','Cerró sesión'),(47,'::1',NULL,'2026-11-05 11:20:08','JOSE ANZOLA ha ingresado al sistema'),(48,'::1',2,'2026-11-05 11:21:56','Registró el rango de meses de 9-1 para el periodo 2-2025'),(49,'::1',2,'2026-11-05 11:22:11','Registró el rango de meses de 3-8 para el periodo 1-2025'),(50,'::1',2,'2026-11-05 11:22:25','Registró el rango de meses de 10-2 para el periodo 2-2024'),(51,'::1',2,'2026-11-05 11:22:37','Registró el rango de meses de 5-9 para el periodo 1-2024'),(52,'::1',2,'2026-11-05 11:22:49','Registró el rango de meses de 12-4 para el periodo 3-2023'),(53,'::1',2,'2026-11-05 11:23:18','Registró el rango de meses de 7-11 para el periodo 2-2023'),(54,'::1',2,'2026-11-05 11:23:31','Registró el rango de meses de 2-6 para el periodo 1-2023'),(55,'::1',2,'2026-11-05 11:23:48','Registró el rango de meses de 9-1 para el periodo 2-2022'),(56,'::1',2,'2026-11-05 11:24:03','Registró el rango de meses de 3-8 para el periodo 1-2022'),(57,'::1',2,'2026-11-05 11:24:32','Registró el rango de meses de 9-2 para el periodo 2-2021'),(58,'::1',2,'2026-11-05 11:24:44','Registró el rango de meses de 3-8 para el periodo 1-2021'),(59,'::1',2,'2026-11-05 11:25:02','Registró el rango de meses de 9-2 para el periodo 2-2020'),(60,'::1',2,'2026-11-05 11:25:17','Registró el rango de meses de 3-8 para el periodo 1-2020'),(61,'::1',2,'2026-11-05 11:56:54','Importó 1358 ingresos no identificados'),(62,'::1',2,'2026-11-05 14:15:22','Ha ingresado al sistema'),(63,'::1',2,'2026-11-05 14:15:46','Importó 1358 ingresos no identificados'),(64,'::1',2,'2026-11-05 14:16:21','Importó 1358 ingresos no identificados'),(65,'::1',2,'2026-11-05 15:13:13','Borró la generación de ingresos no identificados creada el 2026-11-05 14:16:21'),(66,'::1',2,'2026-11-05 15:13:25','Borró la generación de ingresos no identificados creada el 2025-10-13 11:05:50'),(67,'::1',2,'2026-11-05 15:13:31','Borró la generación de ingresos no identificados creada el 2026-11-05 11:56:54'),(68,'::1',2,'2026-11-05 15:18:56','Importó 1358 ingresos no identificados'),(69,'::1',2,'2026-11-05 15:20:41','Borró la generación de ingresos no identificados creada el 2026-11-05 14:15:46'),(70,'::1',NULL,'2026-11-05 15:21:00','Intento de inicio de sesión fallido para el usuario Daniela De los Angeles Sánchez Leal'),(71,'::1',NULL,'2026-11-05 15:21:03','Intento de inicio de sesión fallido para el usuario Víctor Jesús Molina Cordero'),(72,'::1',NULL,'2026-11-05 15:21:08','Intento de inicio de sesión fallido para el usuario Paola Valentina Escobar Soteldo'),(73,'::1',NULL,'2026-11-05 15:21:13','Intento de inicio de sesión fallido para el usuario Francesco Josué Rinaldi Colombo'),(74,'::1',NULL,'2026-11-05 15:21:17','Intento de inicio de sesión fallido para el usuario Jesús Enrique Mendoza Mendoza'),(75,'::1',NULL,'2026-11-05 15:21:21','Intento de inicio de sesión fallido para el usuario Fabián Zaid Durán Díaz'),(76,'::1',NULL,'2026-11-05 15:21:24','Intento de inicio de sesión fallido para el usuario Ángel Gabriel Rodríguez Colmenares'),(77,'::1',NULL,'2026-11-05 15:21:28','Intento de inicio de sesión fallido para el usuario Yuliana Sari Rodríguez Suárez'),(78,'::1',NULL,'2026-11-05 15:21:32','Intento de inicio de sesión fallido para el usuario Armelis Sarai Salcedo Torrealba'),(79,'::1',NULL,'2026-11-05 15:21:35','Intento de inicio de sesión fallido para el usuario Kimberly Gabriela Archila Arrieche'),(80,'::1',NULL,'2026-11-05 15:21:40','Intento de inicio de sesión fallido para el usuario Jonathan Isaa Virguez Torín'),(81,'::1',NULL,'2026-11-05 15:21:43','Intento de inicio de sesión fallido para el usuario Diego  Sanoja Boves'),(82,'::1',NULL,'2026-11-05 15:21:47','Intento de inicio de sesión fallido para el usuario Raicelis Alejandra Suárez Oropeza'),(83,'::1',NULL,'2026-11-05 15:21:52','Intento de inicio de sesión fallido para el usuario Hecsimar Yarahy Arroyo Barreto'),(84,'::1',NULL,'2026-11-05 15:21:56','Intento de inicio de sesión fallido para el usuario Fabián David García Guerrero'),(85,'::1',NULL,'2026-11-05 15:22:00','Intento de inicio de sesión fallido para el usuario Daniel Alejandro Saavedra Mendoza'),(86,'::1',NULL,'2026-11-05 15:22:03','Intento de inicio de sesión fallido para el usuario Yoiber Alejandro Caldera Arraiz'),(87,'::1',NULL,'2026-11-05 15:22:06','Intento de inicio de sesión fallido para el usuario Alejandro José Franco Colmenarez'),(88,'::1',NULL,'2026-11-05 15:22:10','Intento de inicio de sesión fallido para el usuario Josué David Vargas Montes'),(89,'::1',NULL,'2026-11-05 15:22:15','ZIANYA YáNEZ ha ingresado al sistema'),(90,'::1',NULL,'2026-11-05 15:28:32','El cliente Zianya Verónica Yánez Mambell (30353443) registró un pago remoto. referencia:95402002241, monto:16738.11, cedula/rif:2134925, metodo de pago:mobile_payment'),(91,'::1',NULL,'2026-11-05 15:28:45','El cliente Zianya Verónica Yánez Mambell (30353443) registró un pago remoto. referencia:95402002241, monto:16738.11, cedula/rif:2134925, metodo de pago:mobile_payment'),(92,'::1',NULL,'2026-11-05 15:28:53','El cliente Zianya Verónica Yánez Mambell (30353443) registró un pago remoto. referencia:95402002241, monto:16738.11, cedula/rif:2134925, metodo de pago:mobile_payment'),(93,NULL,NULL,'2026-11-05 15:29:16','Una persona ha borrado manualmente un pago remoto de un cliente con los siguientes datos:  id:35, related_id:12, related_with:client, payment_method_type:mobile_payment, payment_method:3, price:16738.11, ref:95402002241, document:2134925, capture:1793906912.jpg, state:Por revisar, response:NULL, created_at:2026-11-05 15:28:32'),(94,NULL,NULL,'2026-11-05 15:29:16','Una persona ha borrado manualmente un pago remoto de un cliente con los siguientes datos:  id:36, related_id:12, related_with:client, payment_method_type:mobile_payment, payment_method:3, price:16738.11, ref:95402002241, document:2134925, capture:1793906925.jpg, state:Por revisar, response:NULL, created_at:2026-11-05 15:28:45'),(95,'::1',2,'2026-11-05 15:32:29','Actualizó el estado del pago remoto 37 perteneciente al cliente Yánez Mambell Zianya Verónica de cédula: 30353443'),(96,'::1',2,'2026-11-05 15:34:21','Actualizó el estado del pago remoto 37 perteneciente al cliente Yánez Mambell Zianya Verónica cédula: 30353443 al estado: Conciliado por motivo: Su pago ha sido conciliado.'),(97,NULL,NULL,'2026-11-05 15:47:28','Una persona ha borrado manualmente un pago remoto de un cliente con los siguientes datos:  id:37, related_id:12, related_with:client, payment_method_type:mobile_payment, payment_method:3, price:16738.11, ref:82559574949, document:2134925, capture:1793906933.jpg, state:Conciliado, response:Su pago ha sido conciliado., created_at:2026-11-05 15:28:53'),(98,NULL,NULL,'2026-11-05 15:47:40','Una persona ha borrado manualmente un  con los siguientes datos:  id:33, created_at:2026-11-05 11:55:50'),(99,NULL,NULL,'2026-11-05 15:47:40','Una persona ha borrado manualmente un  con los siguientes datos:  id:37, created_at:2026-11-05 15:18:56'),(100,'::1',2,'2026-11-05 15:47:55','Ha ingresado al sistema'),(101,'172.31.2.45',2,'2026-11-06 10:41:28','Ha ingresado al sistema'),(102,'::1',NULL,'2026-11-06 12:38:24','ZIANYA YáNEZ ha ingresado al sistema'),(103,'172.31.2.45',2,'2026-11-06 15:05:19','Ha ingresado al sistema'),(104,'172.31.2.45',2,'2026-11-06 15:06:03','Atualizó la tasa del Dólar con un valor de 896.1225 para la fecha 06/11/2026'),(105,'172.31.2.45',2,'2026-11-06 15:26:46','Importó 589 ingresos no identificados'),(106,'172.31.2.45',NULL,'2026-11-06 15:27:43','ZIANYA YáNEZ ha ingresado al sistema'),(107,'172.31.2.45',NULL,'2026-11-06 15:37:33','El cliente Zianya Verónica Yánez Mambell (30353443) registró un pago remoto. referencia:14502002241, monto:8015.98, cedula/rif:2134925, metodo de pago:mobile_payment'),(108,'172.31.2.45',2,'2026-11-06 15:49:16','Actualizó el estado del pago remoto 38 perteneciente al cliente Yánez Mambell Zianya Verónica de cédula: 30353443'),(109,'172.31.2.45',2,'2026-11-06 15:49:46','Actualizó el estado del pago remoto 38 perteneciente al cliente Yánez Mambell Zianya Verónica de cédula: 30353443'),(110,'172.31.2.45',2,'2026-11-06 15:50:12','Actualizó el estado del pago remoto 38 perteneciente al cliente Yánez Mambell Zianya Verónica cédula: 30353443 al estado: Conciliado por motivo: Su pago ha sido conciliado.'),(111,'172.31.2.45',NULL,'2026-11-06 16:06:01','ZIANYA YáNEZ cerró sesión'),(112,'172.31.2.45',NULL,'2026-11-06 16:06:03','Intento de inicio de sesión fallido para el usuario Mayerlin Paola Fernández Castillo'),(113,'172.31.2.45',NULL,'2026-11-06 16:06:11','Intento de inicio de sesión fallido para el usuario Paola Valentina Escobar Soteldo'),(114,'172.31.2.45',NULL,'2026-11-06 16:06:17','Intento de inicio de sesión fallido para el usuario Josniell Alejandro Ambrocio Sánchez'),(115,'172.31.2.45',NULL,'2026-11-06 16:06:21','Intento de inicio de sesión fallido para el usuario Diego  Sanoja Boves'),(116,'172.31.2.45',NULL,'2026-11-06 16:06:25','Intento de inicio de sesión fallido para el usuario Santiago Alejandro Puerta Añez'),(117,'172.31.2.45',NULL,'2026-11-06 16:06:31','Intento de inicio de sesión fallido para el usuario Mayerlin Paola Fernández Castillo'),(118,'172.31.2.45',2,'2026-11-06 16:07:25','Cerró sesión'),(119,'::1',2,'2026-11-09 10:47:11','Ha ingresado al sistema'),(120,'::1',2,'2026-11-09 10:47:20','Atualizó la tasa del Dólar con un valor de 897.5383 para la fecha 07/11/2026'),(121,NULL,NULL,'2026-11-09 10:58:56','Una persona ha borrado manualmente un cliente  con los siguientes datos:  id:12, cedula:30353443, names:Zianya Verónica, surnames:Yánez Mambell, address:Ruiz Pineda 1 con vereda 7 callejón 1A parroquia Ana Soto municipio Iribarren estado Lara, phone:04128497367, is_student:1, created_at:2026-11-05 15:22:15'),(122,'::1',NULL,'2026-11-09 10:59:10','ZIANYA YáNEZ ha ingresado al sistema'),(123,'::1',2,'2026-11-09 10:59:44','Creó la factura Nº 6, Numero de control: 6. Al cliente Zianya Verónica Yánez Mambell de cédula 30353443'),(124,'::1',2,'2026-11-09 11:18:53','Creó la factura Nº 7, Numero de control: 7. Al cliente Zianya Verónica Yánez Mambell de cédula 30353443'),(125,'::1',2,'2026-11-09 11:21:07','Creó la factura Nº 8, Numero de control: 8. Al cliente Zianya Verónica Yánez Mambell de cédula 30353443'),(126,'::1',2,'2026-11-09 11:21:23','Cerró sesión'),(127,'::1',2,'2026-11-12 07:21:34','Ha ingresado al sistema'),(128,'::1',2,'2026-11-12 07:21:49','Atualizó la tasa del Dólar con un valor de 904.4485 para la fecha 12/11/2026'),(129,NULL,NULL,'2026-11-12 08:13:15','Una persona ha modificado manualmente un método de pago de id 1 con los siguientes datos:  id:1 => 1, name:Efectivo => Efectivo, created_at:2025-07-23 09:33:50 => 2025-07-23 09:33:50'),(130,NULL,NULL,'2026-11-12 08:13:15','Una persona ha modificado manualmente un método de pago de id 4 con los siguientes datos:  id:4 => 4, name:Tarjeta de déb => Tarjeta de déb, created_at:2025-09-08 08:36:28 => 2025-09-08 08:36:28'),(131,NULL,NULL,'2026-11-12 08:13:15','Una persona ha modificado manualmente un método de pago de id 3 con los siguientes datos:  id:3 => 3, name:Pago móvil => Pago móvil, created_at:2025-07-23 09:33:50 => 2025-07-23 09:33:50'),(132,NULL,NULL,'2026-11-12 08:13:15','Una persona ha modificado manualmente un método de pago de id 2 con los siguientes datos:  id:2 => 2, name:Transferencia => Transferencia, created_at:2025-07-23 09:33:50 => 2025-07-23 09:33:50'),(133,NULL,NULL,'2026-11-12 08:13:15','Una persona ha modificado manualmente un método de pago de id 5 con los siguientes datos:  id:5 => 5, name:2uwusito => 2uwusito, created_at:2026-01-23 15:34:50 => 2026-01-23 15:34:50'),(134,'::1',2,'2026-11-12 08:33:58','Actualizó el método de pago 2uwusito. Al nombre 2uwusito2'),(135,'::1',2,'2026-11-12 08:34:01','Actualizó el método de pago 2uwusito2. Al número de documento 1'),(136,'::1',2,'2026-11-12 08:34:12','Actualizó el método de pago 2uwusito2. Al nombre 2uwusito0. Al banco 1. Al punto de venta 1'),(137,'::1',2,'2026-11-12 09:11:50','Borró el método de pago 2uwusito0'),(138,'::1',2,'2026-11-12 14:34:27','Ha ingresado al sistema'),(139,'::1',2,'2026-11-12 14:53:49','Cerró sesión'),(140,'::1',NULL,'2026-11-12 14:53:59','ZIANYA YáNEZ ha ingresado al sistema'),(141,NULL,NULL,'2026-11-12 14:54:20','Una persona ha borrado manualmente una factura  con los siguientes datos:  id:7, invoice_number:6, control_number:6, account:11, observation:NULL, active:1, period:49, created_at:2026-11-09 10:59:44, rate_date:2026-11-09'),(142,NULL,NULL,'2026-11-12 14:54:20','Una persona ha borrado manualmente una factura  con los siguientes datos:  id:8, invoice_number:7, control_number:7, account:11, observation:NULL, active:1, period:49, created_at:2026-11-09 11:18:53, rate_date:2026-11-09'),(143,NULL,NULL,'2026-11-12 14:54:20','Una persona ha borrado manualmente una factura  con los siguientes datos:  id:9, invoice_number:8, control_number:8, account:11, observation:NULL, active:1, period:49, created_at:2026-11-09 11:21:07, rate_date:2026-11-09'),(144,'::1',NULL,'2026-11-12 14:56:22','El cliente Zianya Verónica Yánez Mambell (30353443) registró un pago remoto. referencia:123456789, monto:97680.44, cedula/rif:2134925, metodo de pago:mobile_payment'),(145,'::1',NULL,'2026-11-12 14:57:36','El cliente Zianya Verónica Yánez Mambell (30353443) registró un pago remoto. referencia:234567891, monto:48840.22, cedula/rif:2134925, metodo de pago:mobile_payment'),(146,'::1',NULL,'2026-11-12 14:57:52','ZIANYA YáNEZ cerró sesión'),(147,'::1',2,'2026-11-12 14:57:59','Ha ingresado al sistema'),(148,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6069 con los siguientes datos: id:6069 => 6069,date:2025-09-01 => 2026-11-12,price:832821.88 => 832821.88,ref:14502002241 => 14502002241,description:CANCELACION RESUMEN DE VENTAS Y RETENCIO => CANCELACION RESUMEN DE VENTAS Y RETENCIO,remote_payment:38 => 38,generation:38 => 38'),(149,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6070 con los siguientes datos: id:6070 => 6070,date:2025-09-01 => 2026-11-12,price:7059.84 => 7059.84,ref:82559975040 => 82559975040,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(150,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6071 con los siguientes datos: id:6071 => 6071,date:2025-09-01 => 2026-11-12,price:7059.84 => 7059.84,ref:82558118087 => 82558118087,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(151,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6072 con los siguientes datos: id:6072 => 6072,date:2025-09-01 => 2026-11-12,price:6618.60 => 6618.60,ref:82558183822 => 82558183822,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(152,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6073 con los siguientes datos: id:6073 => 6073,date:2025-09-01 => 2026-11-12,price:2206.20 => 2206.20,ref:82558378075 => 82558378075,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(153,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6074 con los siguientes datos: id:6074 => 6074,date:2025-09-01 => 2026-11-12,price:5884.00 => 5884.00,ref:82555018635 => 82555018635,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(154,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6075 con los siguientes datos: id:6075 => 6075,date:2025-09-01 => 2026-11-12,price:6679.80 => 6679.80,ref:82558963449 => 82558963449,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(155,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6076 con los siguientes datos: id:6076 => 6076,date:2025-09-01 => 2026-11-12,price:130278.33 => 130278.33,ref:14502002242 => 14502002242,description:CANCELACION RESUMEN DE VENTAS Y RETENCIO => CANCELACION RESUMEN DE VENTAS Y RETENCIO,remote_payment:NULL => NULL,generation:38 => 38'),(156,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6077 con los siguientes datos: id:6077 => 6077,date:2025-09-01 => 2026-11-12,price:6619.00 => 6619.00,ref:82553004102 => 82553004102,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(157,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6078 con los siguientes datos: id:6078 => 6078,date:2025-09-01 => 2026-11-12,price:7059.84 => 7059.84,ref:82559466854 => 82559466854,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(158,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6079 con los siguientes datos: id:6079 => 6079,date:2025-09-01 => 2026-11-12,price:5883.20 => 5883.20,ref:82559691861 => 82559691861,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(159,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6080 con los siguientes datos: id:6080 => 6080,date:2025-09-01 => 2026-11-12,price:6679.80 => 6679.80,ref:82552490252 => 82552490252,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(160,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6081 con los siguientes datos: id:6081 => 6081,date:2025-09-01 => 2026-11-12,price:6679.80 => 6679.80,ref:82550759247 => 82550759247,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(161,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6082 con los siguientes datos: id:6082 => 6082,date:2025-09-01 => 2026-11-12,price:6679.80 => 6679.80,ref:82550887283 => 82550887283,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(162,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6083 con los siguientes datos: id:6083 => 6083,date:2025-09-01 => 2026-11-12,price:1485.00 => 1485.00,ref:82554024156 => 82554024156,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(163,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6084 con los siguientes datos: id:6084 => 6084,date:2025-09-01 => 2026-11-12,price:2968.80 => 2968.80,ref:82554518628 => 82554518628,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(164,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6085 con los siguientes datos: id:6085 => 6085,date:2025-09-01 => 2026-11-12,price:7125.12 => 7125.12,ref:82550488284 => 82550488284,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(165,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6086 con los siguientes datos: id:6086 => 6086,date:2025-09-01 => 2026-11-12,price:5937.60 => 5937.60,ref:82551000304 => 82551000304,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(166,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6087 con los siguientes datos: id:6087 => 6087,date:2025-09-01 => 2026-11-12,price:6679.80 => 6679.80,ref:82551217630 => 82551217630,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(167,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6088 con los siguientes datos: id:6088 => 6088,date:2025-09-02 => 2026-11-12,price:5978.80 => 5978.80,ref:82556754312 => 82556754312,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(168,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6089 con los siguientes datos: id:6089 => 6089,date:2025-09-02 => 2026-11-12,price:6726.15 => 6726.15,ref:82556698815 => 82556698815,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(169,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6090 con los siguientes datos: id:6090 => 6090,date:2025-09-02 => 2026-11-12,price:5978.80 => 5978.80,ref:82551593202 => 82551593202,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(170,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6091 con los siguientes datos: id:6091 => 6091,date:2025-09-02 => 2026-11-12,price:747.35 => 747.35,ref:82551604084 => 82551604084,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(171,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6092 con los siguientes datos: id:6092 => 6092,date:2025-09-02 => 2026-11-12,price:6726.15 => 6726.15,ref:82557502611 => 82557502611,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(172,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6093 con los siguientes datos: id:6093 => 6093,date:2025-09-02 => 2026-11-12,price:5978.80 => 5978.80,ref:82554041174 => 82554041174,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(173,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6094 con los siguientes datos: id:6094 => 6094,date:2025-09-02 => 2026-11-12,price:4978.80 => 4978.80,ref:82551026023 => 82551026023,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(174,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6095 con los siguientes datos: id:6095 => 6095,date:2025-09-02 => 2026-11-12,price:6726.15 => 6726.15,ref:82551918163 => 82551918163,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(175,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6096 con los siguientes datos: id:6096 => 6096,date:2025-09-02 => 2026-11-12,price:6726.15 => 6726.15,ref:82556012939 => 82556012939,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(176,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6097 con los siguientes datos: id:6097 => 6097,date:2025-09-02 => 2026-11-12,price:5978.80 => 5978.80,ref:82559844755 => 82559844755,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(177,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6098 con los siguientes datos: id:6098 => 6098,date:2025-09-02 => 2026-11-12,price:6726.15 => 6726.15,ref:82558005750 => 82558005750,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(178,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6099 con los siguientes datos: id:6099 => 6099,date:2025-09-02 => 2026-11-12,price:5978.80 => 5978.80,ref:82552465140 => 82552465140,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(179,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6100 con los siguientes datos: id:6100 => 6100,date:2025-09-02 => 2026-11-12,price:6726.15 => 6726.15,ref:82558040284 => 82558040284,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(180,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6101 con los siguientes datos: id:6101 => 6101,date:2025-09-02 => 2026-11-12,price:6726.15 => 6726.15,ref:82552009115 => 82552009115,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(181,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6102 con los siguientes datos: id:6102 => 6102,date:2025-09-03 => 2026-11-12,price:174053.57 => 174053.57,ref:14502002245 => 14502002245,description:CANCELACION RESUMEN DE VENTAS Y RETENCIO => CANCELACION RESUMEN DE VENTAS Y RETENCIO,remote_payment:NULL => NULL,generation:38 => 38'),(182,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6103 con los siguientes datos: id:6103 => 6103,date:2025-09-03 => 2026-11-12,price:6786.00 => 6786.00,ref:84847526474 => 84847526474,description:PAGO MOVIL COMERCIAL => PAGO MOVIL COMERCIAL,remote_payment:NULL => NULL,generation:38 => 38'),(183,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6104 con los siguientes datos: id:6104 => 6104,date:2025-09-03 => 2026-11-12,price:6031.00 => 6031.00,ref:82559538307 => 82559538307,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(184,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6105 con los siguientes datos: id:6105 => 6105,date:2025-09-03 => 2026-11-12,price:6786.00 => 6786.00,ref:82556011641 => 82556011641,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(185,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6106 con los siguientes datos: id:6106 => 6106,date:2025-09-03 => 2026-11-12,price:6786.00 => 6786.00,ref:82556008498 => 82556008498,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(186,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6107 con los siguientes datos: id:6107 => 6107,date:2025-09-03 => 2026-11-12,price:6785.55 => 6785.55,ref:82553007615 => 82553007615,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(187,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6108 con los siguientes datos: id:6108 => 6108,date:2025-09-03 => 2026-11-12,price:6786.00 => 6786.00,ref:82553388593 => 82553388593,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(188,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6109 con los siguientes datos: id:6109 => 6109,date:2025-09-03 => 2026-11-12,price:42224.00 => 42224.00,ref:82559084004 => 82559084004,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(189,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6110 con los siguientes datos: id:6110 => 6110,date:2025-09-03 => 2026-11-12,price:6786.00 => 6786.00,ref:82558009166 => 82558009166,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(190,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6111 con los siguientes datos: id:6111 => 6111,date:2025-09-03 => 2026-11-12,price:754.00 => 754.00,ref:82553749665 => 82553749665,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(191,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6112 con los siguientes datos: id:6112 => 6112,date:2025-09-03 => 2026-11-12,price:6786.00 => 6786.00,ref:84847536440 => 84847536440,description:PAGO MOVIL COMERCIAL => PAGO MOVIL COMERCIAL,remote_payment:NULL => NULL,generation:38 => 38'),(192,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6113 con los siguientes datos: id:6113 => 6113,date:2025-09-03 => 2026-11-12,price:754.00 => 754.00,ref:82557200506 => 82557200506,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(193,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6114 con los siguientes datos: id:6114 => 6114,date:2025-09-03 => 2026-11-12,price:1008.85 => 1008.85,ref:82556311203 => 82556311203,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(194,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6115 con los siguientes datos: id:6115 => 6115,date:2025-09-03 => 2026-11-12,price:754.00 => 754.00,ref:82550893810 => 82550893810,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(195,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6116 con los siguientes datos: id:6116 => 6116,date:2025-09-03 => 2026-11-12,price:9501.40 => 9501.40,ref:84847537203 => 84847537203,description:PAGO MOVIL COMERCIAL => PAGO MOVIL COMERCIAL,remote_payment:NULL => NULL,generation:38 => 38'),(196,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6117 con los siguientes datos: id:6117 => 6117,date:2025-09-04 => 2026-11-12,price:123130.28 => 123130.28,ref:14502002246 => 14502002246,description:CANCELACION RESUMEN DE VENTAS Y RETENCIO => CANCELACION RESUMEN DE VENTAS Y RETENCIO,remote_payment:NULL => NULL,generation:38 => 38'),(197,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6118 con los siguientes datos: id:6118 => 6118,date:2025-09-04 => 2026-11-12,price:6829.20 => 6829.20,ref:82554101677 => 82554101677,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(198,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6119 con los siguientes datos: id:6119 => 6119,date:2025-09-04 => 2026-11-12,price:6070.40 => 6070.40,ref:82550323895 => 82550323895,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(199,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6120 con los siguientes datos: id:6120 => 6120,date:2025-09-04 => 2026-11-12,price:6830.00 => 6830.00,ref:82558655306 => 82558655306,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(200,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6121 con los siguientes datos: id:6121 => 6121,date:2025-09-04 => 2026-11-12,price:758.80 => 758.80,ref:82554006063 => 82554006063,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(201,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6122 con los siguientes datos: id:6122 => 6122,date:2025-09-04 => 2026-11-12,price:758.80 => 758.80,ref:82555000316 => 82555000316,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(202,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6123 con los siguientes datos: id:6123 => 6123,date:2025-09-04 => 2026-11-12,price:4552.80 => 4552.80,ref:82552006064 => 82552006064,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(203,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6124 con los siguientes datos: id:6124 => 6124,date:2025-09-04 => 2026-11-12,price:6829.20 => 6829.20,ref:82557001412 => 82557001412,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(204,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6125 con los siguientes datos: id:6125 => 6125,date:2025-09-05 => 2026-11-12,price:181165.28 => 181165.28,ref:14502002247 => 14502002247,description:CANCELACION RESUMEN DE VENTAS Y RETENCIO => CANCELACION RESUMEN DE VENTAS Y RETENCIO,remote_payment:NULL => NULL,generation:38 => 38'),(205,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6126 con los siguientes datos: id:6126 => 6126,date:2025-09-05 => 2026-11-12,price:6113.00 => 6113.00,ref:84847549685 => 84847549685,description:PAGO MOVIL COMERCIAL => PAGO MOVIL COMERCIAL,remote_payment:NULL => NULL,generation:38 => 38'),(206,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6127 con los siguientes datos: id:6127 => 6127,date:2025-09-05 => 2026-11-12,price:6876.90 => 6876.90,ref:82551190280 => 82551190280,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(207,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6128 con los siguientes datos: id:6128 => 6128,date:2025-09-05 => 2026-11-12,price:6725.70 => 6725.70,ref:82553007279 => 82553007279,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(208,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6129 con los siguientes datos: id:6129 => 6129,date:2025-09-05 => 2026-11-12,price:6725.30 => 6725.30,ref:82553007280 => 82553007280,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(209,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6130 con los siguientes datos: id:6130 => 6130,date:2025-09-05 => 2026-11-12,price:6876.90 => 6876.90,ref:82554012421 => 82554012421,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(210,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6131 con los siguientes datos: id:6131 => 6131,date:2025-09-05 => 2026-11-12,price:6876.90 => 6876.90,ref:82557005932 => 82557005932,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(211,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6132 con los siguientes datos: id:6132 => 6132,date:2025-09-05 => 2026-11-12,price:6876.90 => 6876.90,ref:82552304683 => 82552304683,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(212,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6133 con los siguientes datos: id:6133 => 6133,date:2025-09-05 => 2026-11-12,price:6876.90 => 6876.90,ref:82557590365 => 82557590365,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(213,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6134 con los siguientes datos: id:6134 => 6134,date:2025-09-05 => 2026-11-12,price:6876.90 => 6876.90,ref:82554014919 => 82554014919,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(214,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6135 con los siguientes datos: id:6135 => 6135,date:2025-09-05 => 2026-11-12,price:6876.90 => 6876.90,ref:82551010211 => 82551010211,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(215,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6136 con los siguientes datos: id:6136 => 6136,date:2025-09-05 => 2026-11-12,price:6876.90 => 6876.90,ref:82556547816 => 82556547816,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(216,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6137 con los siguientes datos: id:6137 => 6137,date:2025-09-05 => 2026-11-12,price:6876.90 => 6876.90,ref:82556587947 => 82556587947,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(217,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6138 con los siguientes datos: id:6138 => 6138,date:2025-09-08 => 2026-11-12,price:1375.39 => 1375.39,ref:14502002248 => 14502002248,description:CANCELACION RESUMEN DE VENTAS Y RETENCIO => CANCELACION RESUMEN DE VENTAS Y RETENCIO,remote_payment:NULL => NULL,generation:38 => 38'),(218,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6139 con los siguientes datos: id:6139 => 6139,date:2025-09-08 => 2026-11-12,price:6876.90 => 6876.90,ref:82558254293 => 82558254293,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(219,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6140 con los siguientes datos: id:6140 => 6140,date:2025-09-08 => 2026-11-12,price:6930.49 => 6930.49,ref:82552966529 => 82552966529,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(220,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6141 con los siguientes datos: id:6141 => 6141,date:2025-09-08 => 2026-11-12,price:8405.19 => 8405.19,ref:82551008343 => 82551008343,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(221,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6142 con los siguientes datos: id:6142 => 6142,date:2025-09-08 => 2026-11-12,price:6160.80 => 6160.80,ref:82558609477 => 82558609477,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(222,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6143 con los siguientes datos: id:6143 => 6143,date:2025-09-08 => 2026-11-12,price:6876.90 => 6876.90,ref:84847566794 => 84847566794,description:PAGO MOVIL COMERCIAL => PAGO MOVIL COMERCIAL,remote_payment:NULL => NULL,generation:38 => 38'),(223,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6144 con los siguientes datos: id:6144 => 6144,date:2025-09-08 => 2026-11-12,price:6876.90 => 6876.90,ref:82555001563 => 82555001563,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(224,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6145 con los siguientes datos: id:6145 => 6145,date:2025-09-08 => 2026-11-12,price:6930.45 => 6930.45,ref:84847569334 => 84847569334,description:PAGO MOVIL COMERCIAL => PAGO MOVIL COMERCIAL,remote_payment:NULL => NULL,generation:38 => 38'),(225,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6146 con los siguientes datos: id:6146 => 6146,date:2025-09-08 => 2026-11-12,price:1530.00 => 1530.00,ref:82553010524 => 82553010524,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(226,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6147 con los siguientes datos: id:6147 => 6147,date:2025-09-08 => 2026-11-12,price:765.00 => 765.00,ref:82556010525 => 82556010525,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(227,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6148 con los siguientes datos: id:6148 => 6148,date:2025-09-08 => 2026-11-12,price:6876.90 => 6876.90,ref:82557615505 => 82557615505,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(228,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6149 con los siguientes datos: id:6149 => 6149,date:2025-09-08 => 2026-11-12,price:6850.00 => 6850.00,ref:82551006324 => 82551006324,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(229,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6150 con los siguientes datos: id:6150 => 6150,date:2025-09-08 => 2026-11-12,price:6931.00 => 6931.00,ref:82551006221 => 82551006221,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(230,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6151 con los siguientes datos: id:6151 => 6151,date:2025-09-08 => 2026-11-12,price:6876.90 => 6876.90,ref:82557012876 => 82557012876,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(231,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6152 con los siguientes datos: id:6152 => 6152,date:2025-09-08 => 2026-11-12,price:6876.90 => 6876.90,ref:82558397643 => 82558397643,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(232,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6153 con los siguientes datos: id:6153 => 6153,date:2025-09-08 => 2026-11-12,price:3820.50 => 3820.50,ref:82558165037 => 82558165037,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(233,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6154 con los siguientes datos: id:6154 => 6154,date:2025-09-08 => 2026-11-12,price:2292.30 => 2292.30,ref:82550990548 => 82550990548,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(234,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6155 con los siguientes datos: id:6155 => 6155,date:2025-09-08 => 2026-11-12,price:6876.90 => 6876.90,ref:82558567759 => 82558567759,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(235,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6156 con los siguientes datos: id:6156 => 6156,date:2025-09-08 => 2026-11-12,price:3930.00 => 3930.00,ref:82552678424 => 82552678424,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(236,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6157 con los siguientes datos: id:6157 => 6157,date:2025-09-08 => 2026-11-12,price:3000.00 => 3000.00,ref:82552681695 => 82552681695,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(237,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6158 con los siguientes datos: id:6158 => 6158,date:2025-09-08 => 2026-11-12,price:6876.90 => 6876.90,ref:82554153101 => 82554153101,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(238,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6159 con los siguientes datos: id:6159 => 6159,date:2025-09-08 => 2026-11-12,price:6876.90 => 6876.90,ref:82557001481 => 82557001481,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(239,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6160 con los siguientes datos: id:6160 => 6160,date:2025-09-08 => 2026-11-12,price:6930.45 => 6930.45,ref:82553023229 => 82553023229,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(240,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6161 con los siguientes datos: id:6161 => 6161,date:2025-09-08 => 2026-11-12,price:771.00 => 771.00,ref:82557041334 => 82557041334,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(241,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6162 con los siguientes datos: id:6162 => 6162,date:2025-09-08 => 2026-11-12,price:6930.45 => 6930.45,ref:82554010898 => 82554010898,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(242,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6163 con los siguientes datos: id:6163 => 6163,date:2025-09-08 => 2026-11-12,price:6930.45 => 6930.45,ref:82559705246 => 82559705246,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(243,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6164 con los siguientes datos: id:6164 => 6164,date:2025-09-08 => 2026-11-12,price:6160.40 => 6160.40,ref:82556010389 => 82556010389,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(244,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6165 con los siguientes datos: id:6165 => 6165,date:2025-09-08 => 2026-11-12,price:6974.10 => 6974.10,ref:82559644017 => 82559644017,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(245,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6166 con los siguientes datos: id:6166 => 6166,date:2025-09-08 => 2026-11-12,price:6974.10 => 6974.10,ref:82553654335 => 82553654335,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(246,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6167 con los siguientes datos: id:6167 => 6167,date:2025-09-08 => 2026-11-12,price:6930.49 => 6930.49,ref:82554898649 => 82554898649,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(247,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6168 con los siguientes datos: id:6168 => 6168,date:2025-09-08 => 2026-11-12,price:2325.00 => 2325.00,ref:84847589916 => 84847589916,description:PAGO MOVIL COMERCIAL => PAGO MOVIL COMERCIAL,remote_payment:NULL => NULL,generation:38 => 38'),(248,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6169 con los siguientes datos: id:6169 => 6169,date:2025-09-09 => 2026-11-12,price:47835.77 => 47835.77,ref:14502002251 => 14502002251,description:CANCELACION RESUMEN DE VENTAS Y RETENCIO => CANCELACION RESUMEN DE VENTAS Y RETENCIO,remote_payment:NULL => NULL,generation:38 => 38'),(249,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6170 con los siguientes datos: id:6170 => 6170,date:2025-09-09 => 2026-11-12,price:15401.00 => 15401.00,ref:82556062914 => 82556062914,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(250,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6171 con los siguientes datos: id:6171 => 6171,date:2025-09-09 => 2026-11-12,price:6974.21 => 6974.21,ref:82555123168 => 82555123168,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(251,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6172 con los siguientes datos: id:6172 => 6172,date:2025-09-09 => 2026-11-12,price:6974.21 => 6974.21,ref:82555149075 => 82555149075,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(252,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6173 con los siguientes datos: id:6173 => 6173,date:2025-09-09 => 2026-11-12,price:6974.10 => 6974.10,ref:82550607499 => 82550607499,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(253,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6174 con los siguientes datos: id:6174 => 6174,date:2025-09-09 => 2026-11-12,price:6199.20 => 6199.20,ref:82556001318 => 82556001318,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(254,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6175 con los siguientes datos: id:6175 => 6175,date:2025-09-09 => 2026-11-12,price:774.90 => 774.90,ref:82555001319 => 82555001319,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(255,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6176 con los siguientes datos: id:6176 => 6176,date:2025-09-09 => 2026-11-12,price:6975.00 => 6975.00,ref:82555014443 => 82555014443,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(256,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6177 con los siguientes datos: id:6177 => 6177,date:2025-09-09 => 2026-11-12,price:3409.56 => 3409.56,ref:82557016270 => 82557016270,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(257,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6178 con los siguientes datos: id:6178 => 6178,date:2025-09-09 => 2026-11-12,price:6945.00 => 6945.00,ref:82559574949 => 82559574949,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(258,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6179 con los siguientes datos: id:6179 => 6179,date:2025-09-10 => 2026-11-12,price:7036.65 => 7036.65,ref:82558706566 => 82558706566,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(259,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6180 con los siguientes datos: id:6180 => 6180,date:2025-09-10 => 2026-11-12,price:7036.65 => 7036.65,ref:82551531409 => 82551531409,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(260,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6181 con los siguientes datos: id:6181 => 6181,date:2025-09-10 => 2026-11-12,price:7036.65 => 7036.65,ref:84847600312 => 84847600312,description:PAGO MOVIL COMERCIAL => PAGO MOVIL COMERCIAL,remote_payment:NULL => NULL,generation:38 => 38'),(261,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6182 con los siguientes datos: id:6182 => 6182,date:2025-09-10 => 2026-11-12,price:7036.65 => 7036.65,ref:82551889156 => 82551889156,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(262,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6183 con los siguientes datos: id:6183 => 6183,date:2025-09-10 => 2026-11-12,price:7036.65 => 7036.65,ref:82559858115 => 82559858115,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(263,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6184 con los siguientes datos: id:6184 => 6184,date:2025-09-10 => 2026-11-12,price:7063.65 => 7063.65,ref:82552050088 => 82552050088,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(264,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6185 con los siguientes datos: id:6185 => 6185,date:2025-09-10 => 2026-11-12,price:7036.65 => 7036.65,ref:82550292120 => 82550292120,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(265,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6186 con los siguientes datos: id:6186 => 6186,date:2025-09-10 => 2026-11-12,price:7036.65 => 7036.65,ref:82552186932 => 82552186932,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(266,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6187 con los siguientes datos: id:6187 => 6187,date:2025-09-10 => 2026-11-12,price:7036.65 => 7036.65,ref:84847606534 => 84847606534,description:PAGO MOVIL COMERCIAL => PAGO MOVIL COMERCIAL,remote_payment:NULL => NULL,generation:38 => 38'),(267,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6188 con los siguientes datos: id:6188 => 6188,date:2025-09-10 => 2026-11-12,price:7036.65 => 7036.65,ref:84847606896 => 84847606896,description:PAGO MOVIL COMERCIAL => PAGO MOVIL COMERCIAL,remote_payment:NULL => NULL,generation:38 => 38'),(268,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6189 con los siguientes datos: id:6189 => 6189,date:2025-09-10 => 2026-11-12,price:7037.00 => 7037.00,ref:82552431870 => 82552431870,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(269,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6190 con los siguientes datos: id:6190 => 6190,date:2025-09-11 => 2026-11-12,price:15142.08 => 15142.08,ref:82555023785 => 82555023785,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(270,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6191 con los siguientes datos: id:6191 => 6191,date:2025-09-11 => 2026-11-12,price:6802.20 => 6802.20,ref:82551334603 => 82551334603,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(271,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6192 con los siguientes datos: id:6192 => 6192,date:2025-09-11 => 2026-11-12,price:7097.85 => 7097.85,ref:82551365298 => 82551365298,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(272,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6193 con los siguientes datos: id:6193 => 6193,date:2025-09-11 => 2026-11-12,price:3160.00 => 3160.00,ref:82550199093 => 82550199093,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(273,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6194 con los siguientes datos: id:6194 => 6194,date:2025-09-11 => 2026-11-12,price:6309.00 => 6309.00,ref:82550199277 => 82550199277,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(274,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6195 con los siguientes datos: id:6195 => 6195,date:2025-09-11 => 2026-11-12,price:7081.65 => 7081.65,ref:82551725024 => 82551725024,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(275,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6196 con los siguientes datos: id:6196 => 6196,date:2025-09-11 => 2026-11-12,price:7097.85 => 7097.85,ref:82552907572 => 82552907572,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(276,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6197 con los siguientes datos: id:6197 => 6197,date:2025-09-11 => 2026-11-12,price:7081.65 => 7081.65,ref:82552019840 => 82552019840,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(277,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6198 con los siguientes datos: id:6198 => 6198,date:2025-09-11 => 2026-11-12,price:7097.85 => 7097.85,ref:82553028809 => 82553028809,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(278,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6199 con los siguientes datos: id:6199 => 6199,date:2025-09-11 => 2026-11-12,price:7097.85 => 7097.85,ref:25588499422 => 25588499422,description:PAGO A TERCEROS VIA INTERNET => PAGO A TERCEROS VIA INTERNET,remote_payment:NULL => NULL,generation:38 => 38'),(279,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6200 con los siguientes datos: id:6200 => 6200,date:2025-09-11 => 2026-11-12,price:315.46 => 315.46,ref:84847612684 => 84847612684,description:PAGO MOVIL COMERCIAL => PAGO MOVIL COMERCIAL,remote_payment:NULL => NULL,generation:38 => 38'),(280,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6201 con los siguientes datos: id:6201 => 6201,date:2025-09-11 => 2026-11-12,price:7097.85 => 7097.85,ref:82553007525 => 82553007525,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(281,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6202 con los siguientes datos: id:6202 => 6202,date:2025-09-11 => 2026-11-12,price:7097.85 => 7097.85,ref:84847613741 => 84847613741,description:PAGO MOVIL COMERCIAL => PAGO MOVIL COMERCIAL,remote_payment:NULL => NULL,generation:38 => 38'),(282,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6203 con los siguientes datos: id:6203 => 6203,date:2025-09-11 => 2026-11-12,price:7097.85 => 7097.85,ref:84847613861 => 84847613861,description:PAGO MOVIL COMERCIAL => PAGO MOVIL COMERCIAL,remote_payment:NULL => NULL,generation:38 => 38'),(283,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6204 con los siguientes datos: id:6204 => 6204,date:2025-09-11 => 2026-11-12,price:788.65 => 788.65,ref:82550836549 => 82550836549,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(284,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6205 con los siguientes datos: id:6205 => 6205,date:2025-09-11 => 2026-11-12,price:7097.85 => 7097.85,ref:82550838124 => 82550838124,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(285,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6206 con los siguientes datos: id:6206 => 6206,date:2025-09-11 => 2026-11-12,price:3549.00 => 3549.00,ref:82553336981 => 82553336981,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(286,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6207 con los siguientes datos: id:6207 => 6207,date:2025-09-11 => 2026-11-12,price:7097.85 => 7097.85,ref:84847615293 => 84847615293,description:PAGO MOVIL COMERCIAL => PAGO MOVIL COMERCIAL,remote_payment:NULL => NULL,generation:38 => 38'),(287,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6208 con los siguientes datos: id:6208 => 6208,date:2025-09-11 => 2026-11-12,price:7097.85 => 7097.85,ref:82553351148 => 82553351148,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(288,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6209 con los siguientes datos: id:6209 => 6209,date:2025-09-11 => 2026-11-12,price:7097.85 => 7097.85,ref:82553355819 => 82553355819,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(289,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6210 con los siguientes datos: id:6210 => 6210,date:2025-09-11 => 2026-11-12,price:6308.80 => 6308.80,ref:82553356963 => 82553356963,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(290,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6211 con los siguientes datos: id:6211 => 6211,date:2025-09-11 => 2026-11-12,price:7097.40 => 7097.40,ref:82551011080 => 82551011080,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(291,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6212 con los siguientes datos: id:6212 => 6212,date:2025-09-11 => 2026-11-12,price:7097.85 => 7097.85,ref:82553019034 => 82553019034,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(292,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6213 con los siguientes datos: id:6213 => 6213,date:2025-09-11 => 2026-11-12,price:7151.85 => 7151.85,ref:82550849364 => 82550849364,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(293,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6214 con los siguientes datos: id:6214 => 6214,date:2025-09-11 => 2026-11-12,price:7097.85 => 7097.85,ref:82553552708 => 82553552708,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(294,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6215 con los siguientes datos: id:6215 => 6215,date:2025-09-11 => 2026-11-12,price:7097.85 => 7097.85,ref:82556910326 => 82556910326,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(295,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6216 con los siguientes datos: id:6216 => 6216,date:2025-09-11 => 2026-11-12,price:7097.85 => 7097.85,ref:82553579282 => 82553579282,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(296,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6217 con los siguientes datos: id:6217 => 6217,date:2025-09-11 => 2026-11-12,price:7152.00 => 7152.00,ref:82553568435 => 82553568435,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(297,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6218 con los siguientes datos: id:6218 => 6218,date:2025-09-11 => 2026-11-12,price:6310.00 => 6310.00,ref:82552007923 => 82552007923,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(298,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6219 con los siguientes datos: id:6219 => 6219,date:2025-09-11 => 2026-11-12,price:789.00 => 789.00,ref:82555007924 => 82555007924,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(299,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6220 con los siguientes datos: id:6220 => 6220,date:2025-09-11 => 2026-11-12,price:7097.85 => 7097.85,ref:82553618086 => 82553618086,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(300,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6221 con los siguientes datos: id:6221 => 6221,date:2025-09-11 => 2026-11-12,price:7097.85 => 7097.85,ref:82553743761 => 82553743761,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(301,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6222 con los siguientes datos: id:6222 => 6222,date:2025-09-11 => 2026-11-12,price:1097.85 => 1097.85,ref:82553759997 => 82553759997,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(302,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6223 con los siguientes datos: id:6223 => 6223,date:2025-09-11 => 2026-11-12,price:6000.00 => 6000.00,ref:82553760507 => 82553760507,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(303,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6224 con los siguientes datos: id:6224 => 6224,date:2025-09-12 => 2026-11-12,price:8900.00 => 8900.00,ref:82558005446 => 82558005446,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(304,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6225 con los siguientes datos: id:6225 => 6225,date:2025-09-12 => 2026-11-12,price:7151.85 => 7151.85,ref:82553875230 => 82553875230,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(305,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6226 con los siguientes datos: id:6226 => 6226,date:2025-09-12 => 2026-11-12,price:794.60 => 794.60,ref:82557002518 => 82557002518,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(306,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6227 con los siguientes datos: id:6227 => 6227,date:2025-09-12 => 2026-11-12,price:6357.20 => 6357.20,ref:82550610675 => 82550610675,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(307,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6228 con los siguientes datos: id:6228 => 6228,date:2025-09-12 => 2026-11-12,price:7151.85 => 7151.85,ref:82554024880 => 82554024880,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(308,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6229 con los siguientes datos: id:6229 => 6229,date:2025-09-12 => 2026-11-12,price:7155.00 => 7155.00,ref:82554235276 => 82554235276,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(309,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6230 con los siguientes datos: id:6230 => 6230,date:2025-09-12 => 2026-11-12,price:7151.85 => 7151.85,ref:82554042155 => 82554042155,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(310,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6231 con los siguientes datos: id:6231 => 6231,date:2025-09-12 => 2026-11-12,price:7628.64 => 7628.64,ref:82554104810 => 82554104810,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(311,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6232 con los siguientes datos: id:6232 => 6232,date:2025-09-12 => 2026-11-12,price:7151.85 => 7151.85,ref:82554123406 => 82554123406,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(312,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6233 con los siguientes datos: id:6233 => 6233,date:2025-09-12 => 2026-11-12,price:7151.85 => 7151.85,ref:82559000551 => 82559000551,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(313,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6234 con los siguientes datos: id:6234 => 6234,date:2025-09-12 => 2026-11-12,price:6240.00 => 6240.00,ref:82555790795 => 82555790795,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(314,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6235 con los siguientes datos: id:6235 => 6235,date:2025-09-12 => 2026-11-12,price:7151.85 => 7151.85,ref:82555082585 => 82555082585,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(315,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6236 con los siguientes datos: id:6236 => 6236,date:2025-09-12 => 2026-11-12,price:7151.85 => 7151.85,ref:84847620745 => 84847620745,description:PAGO MOVIL COMERCIAL => PAGO MOVIL COMERCIAL,remote_payment:NULL => NULL,generation:38 => 38'),(316,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6237 con los siguientes datos: id:6237 => 6237,date:2025-09-12 => 2026-11-12,price:7151.85 => 7151.85,ref:82557257984 => 82557257984,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(317,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6238 con los siguientes datos: id:6238 => 6238,date:2025-09-12 => 2026-11-12,price:7151.85 => 7151.85,ref:82556419261 => 82556419261,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(318,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6239 con los siguientes datos: id:6239 => 6239,date:2025-09-12 => 2026-11-12,price:7151.85 => 7151.85,ref:84847621530 => 84847621530,description:PAGO MOVIL COMERCIAL => PAGO MOVIL COMERCIAL,remote_payment:NULL => NULL,generation:38 => 38'),(319,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6240 con los siguientes datos: id:6240 => 6240,date:2025-09-12 => 2026-11-12,price:7151.85 => 7151.85,ref:84847621839 => 84847621839,description:PAGO MOVIL COMERCIAL => PAGO MOVIL COMERCIAL,remote_payment:NULL => NULL,generation:38 => 38'),(320,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6241 con los siguientes datos: id:6241 => 6241,date:2025-09-12 => 2026-11-12,price:7151.85 => 7151.85,ref:82554352632 => 82554352632,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(321,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6242 con los siguientes datos: id:6242 => 6242,date:2025-09-12 => 2026-11-12,price:7151.85 => 7151.85,ref:84847622839 => 84847622839,description:PAGO MOVIL COMERCIAL => PAGO MOVIL COMERCIAL,remote_payment:NULL => NULL,generation:38 => 38'),(322,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6243 con los siguientes datos: id:6243 => 6243,date:2025-09-12 => 2026-11-12,price:911.40 => 911.40,ref:82559820499 => 82559820499,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(323,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6244 con los siguientes datos: id:6244 => 6244,date:2025-09-12 => 2026-11-12,price:7151.80 => 7151.80,ref:82558612189 => 82558612189,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(324,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6245 con los siguientes datos: id:6245 => 6245,date:2025-09-12 => 2026-11-12,price:7151.85 => 7151.85,ref:82554570198 => 82554570198,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(325,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6246 con los siguientes datos: id:6246 => 6246,date:2025-09-12 => 2026-11-12,price:6357.20 => 6357.20,ref:82557570976 => 82557570976,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(326,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6247 con los siguientes datos: id:6247 => 6247,date:2025-09-12 => 2026-11-12,price:7151.85 => 7151.85,ref:82554663124 => 82554663124,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(327,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6248 con los siguientes datos: id:6248 => 6248,date:2025-09-12 => 2026-11-12,price:794.65 => 794.65,ref:82551946917 => 82551946917,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(328,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6249 con los siguientes datos: id:6249 => 6249,date:2025-09-12 => 2026-11-12,price:6357.20 => 6357.20,ref:82551002211 => 82551002211,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(329,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6250 con los siguientes datos: id:6250 => 6250,date:2025-09-12 => 2026-11-12,price:7151.85 => 7151.85,ref:82550921226 => 82550921226,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(330,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6251 con los siguientes datos: id:6251 => 6251,date:2025-09-12 => 2026-11-12,price:7152.00 => 7152.00,ref:84847626321 => 84847626321,description:PAGO MOVIL COMERCIAL => PAGO MOVIL COMERCIAL,remote_payment:NULL => NULL,generation:38 => 38'),(331,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6252 con los siguientes datos: id:6252 => 6252,date:2025-09-12 => 2026-11-12,price:7151.85 => 7151.85,ref:82554753868 => 82554753868,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(332,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6253 con los siguientes datos: id:6253 => 6253,date:2025-09-12 => 2026-11-12,price:7151.85 => 7151.85,ref:82554805511 => 82554805511,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(333,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6254 con los siguientes datos: id:6254 => 6254,date:2025-09-12 => 2026-11-12,price:7151.85 => 7151.85,ref:82551000128 => 82551000128,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(334,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6255 con los siguientes datos: id:6255 => 6255,date:2025-09-12 => 2026-11-12,price:7151.85 => 7151.85,ref:82556716538 => 82556716538,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(335,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6256 con los siguientes datos: id:6256 => 6256,date:2025-09-12 => 2026-11-12,price:7151.85 => 7151.85,ref:84847628224 => 84847628224,description:PAGO MOVIL COMERCIAL => PAGO MOVIL COMERCIAL,remote_payment:NULL => NULL,generation:38 => 38'),(336,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6257 con los siguientes datos: id:6257 => 6257,date:2025-09-12 => 2026-11-12,price:7151.85 => 7151.85,ref:82555061208 => 82555061208,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(337,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6258 con los siguientes datos: id:6258 => 6258,date:2025-09-12 => 2026-11-12,price:7151.85 => 7151.85,ref:82552000179 => 82552000179,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(338,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6259 con los siguientes datos: id:6259 => 6259,date:2025-09-12 => 2026-11-12,price:9535.80 => 9535.80,ref:82556986444 => 82556986444,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(339,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6260 con los siguientes datos: id:6260 => 6260,date:2025-09-12 => 2026-11-12,price:7152.00 => 7152.00,ref:82555212200 => 82555212200,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(340,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6261 con los siguientes datos: id:6261 => 6261,date:2025-09-12 => 2026-11-12,price:7151.85 => 7151.85,ref:82555241427 => 82555241427,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(341,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6262 con los siguientes datos: id:6262 => 6262,date:2025-09-12 => 2026-11-12,price:7151.85 => 7151.85,ref:82555331623 => 82555331623,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(342,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6263 con los siguientes datos: id:6263 => 6263,date:2025-09-16 => 2026-11-12,price:2383.95 => 2383.95,ref:82554005629 => 82554005629,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(343,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6264 con los siguientes datos: id:6264 => 6264,date:2025-09-16 => 2026-11-12,price:7151.85 => 7151.85,ref:82558068098 => 82558068098,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(344,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6265 con los siguientes datos: id:6265 => 6265,date:2025-09-16 => 2026-11-12,price:3178.60 => 3178.60,ref:82555648992 => 82555648992,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(345,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6266 con los siguientes datos: id:6266 => 6266,date:2025-09-16 => 2026-11-12,price:7151.85 => 7151.85,ref:82555656570 => 82555656570,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(346,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6267 con los siguientes datos: id:6267 => 6267,date:2025-09-16 => 2026-11-12,price:7151.85 => 7151.85,ref:82553251549 => 82553251549,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(347,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6268 con los siguientes datos: id:6268 => 6268,date:2025-09-16 => 2026-11-12,price:7151.85 => 7151.85,ref:82555780941 => 82555780941,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(348,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6269 con los siguientes datos: id:6269 => 6269,date:2025-09-16 => 2026-11-12,price:7151.85 => 7151.85,ref:82559330437 => 82559330437,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(349,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6270 con los siguientes datos: id:6270 => 6270,date:2025-09-16 => 2026-11-12,price:7151.85 => 7151.85,ref:82557331581 => 82557331581,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(350,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6271 con los siguientes datos: id:6271 => 6271,date:2025-09-16 => 2026-11-12,price:7151.85 => 7151.85,ref:82555926842 => 82555926842,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(351,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6272 con los siguientes datos: id:6272 => 6272,date:2025-09-16 => 2026-11-12,price:7151.85 => 7151.85,ref:82555926453 => 82555926453,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(352,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6273 con los siguientes datos: id:6273 => 6273,date:2025-09-16 => 2026-11-12,price:7220.16 => 7220.16,ref:82558297701 => 82558297701,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(353,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6274 con los siguientes datos: id:6274 => 6274,date:2025-09-16 => 2026-11-12,price:3178.60 => 3178.60,ref:82556031678 => 82556031678,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(354,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6275 con los siguientes datos: id:6275 => 6275,date:2025-09-16 => 2026-11-12,price:6357.20 => 6357.20,ref:82559003247 => 82559003247,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(355,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6276 con los siguientes datos: id:6276 => 6276,date:2025-09-16 => 2026-11-12,price:7151.85 => 7151.85,ref:82556109734 => 82556109734,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(356,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6277 con los siguientes datos: id:6277 => 6277,date:2025-09-16 => 2026-11-12,price:7151.85 => 7151.85,ref:82556180196 => 82556180196,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(357,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6278 con los siguientes datos: id:6278 => 6278,date:2025-09-16 => 2026-11-12,price:7151.85 => 7151.85,ref:84847635148 => 84847635148,description:PAGO MOVIL COMERCIAL => PAGO MOVIL COMERCIAL,remote_payment:NULL => NULL,generation:38 => 38'),(358,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6279 con los siguientes datos: id:6279 => 6279,date:2025-09-16 => 2026-11-12,price:7151.85 => 7151.85,ref:84847635687 => 84847635687,description:PAGO MOVIL COMERCIAL => PAGO MOVIL COMERCIAL,remote_payment:NULL => NULL,generation:38 => 38'),(359,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6280 con los siguientes datos: id:6280 => 6280,date:2025-09-16 => 2026-11-12,price:7151.85 => 7151.85,ref:82556375333 => 82556375333,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(360,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6281 con los siguientes datos: id:6281 => 6281,date:2025-09-16 => 2026-11-12,price:7220.00 => 7220.00,ref:82551157881 => 82551157881,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(361,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6282 con los siguientes datos: id:6282 => 6282,date:2025-09-16 => 2026-11-12,price:7151.85 => 7151.85,ref:82556406109 => 82556406109,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(362,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6283 con los siguientes datos: id:6283 => 6283,date:2025-09-16 => 2026-11-12,price:7151.85 => 7151.85,ref:82556740473 => 82556740473,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(363,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6284 con los siguientes datos: id:6284 => 6284,date:2025-09-16 => 2026-11-12,price:7151.85 => 7151.85,ref:84847638785 => 84847638785,description:PAGO MOVIL COMERCIAL => PAGO MOVIL COMERCIAL,remote_payment:NULL => NULL,generation:38 => 38'),(364,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6285 con los siguientes datos: id:6285 => 6285,date:2025-09-16 => 2026-11-12,price:7151.85 => 7151.85,ref:84847638900 => 84847638900,description:PAGO MOVIL COMERCIAL => PAGO MOVIL COMERCIAL,remote_payment:NULL => NULL,generation:38 => 38'),(365,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6286 con los siguientes datos: id:6286 => 6286,date:2025-09-16 => 2026-11-12,price:794.65 => 794.65,ref:82556784004 => 82556784004,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(366,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6287 con los siguientes datos: id:6287 => 6287,date:2025-09-16 => 2026-11-12,price:7151.85 => 7151.85,ref:82550363522 => 82550363522,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(367,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6288 con los siguientes datos: id:6288 => 6288,date:2025-09-16 => 2026-11-12,price:6357.20 => 6357.20,ref:82551086225 => 82551086225,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(368,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6289 con los siguientes datos: id:6289 => 6289,date:2025-09-16 => 2026-11-12,price:15257.28 => 15257.28,ref:82556872297 => 82556872297,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(369,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6290 con los siguientes datos: id:6290 => 6290,date:2025-09-16 => 2026-11-12,price:7151.85 => 7151.85,ref:82556950562 => 82556950562,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(370,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6291 con los siguientes datos: id:6291 => 6291,date:2025-09-16 => 2026-11-12,price:7151.85 => 7151.85,ref:82557478103 => 82557478103,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(371,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6292 con los siguientes datos: id:6292 => 6292,date:2025-09-16 => 2026-11-12,price:7151.85 => 7151.85,ref:82557543174 => 82557543174,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(372,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6293 con los siguientes datos: id:6293 => 6293,date:2025-09-16 => 2026-11-12,price:7151.85 => 7151.85,ref:82557570808 => 82557570808,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(373,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6294 con los siguientes datos: id:6294 => 6294,date:2025-09-16 => 2026-11-12,price:7097.85 => 7097.85,ref:82557585574 => 82557585574,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(374,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6295 con los siguientes datos: id:6295 => 6295,date:2025-09-16 => 2026-11-12,price:7151.85 => 7151.85,ref:82559247977 => 82559247977,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(375,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6296 con los siguientes datos: id:6296 => 6296,date:2025-09-16 => 2026-11-12,price:7151.85 => 7151.85,ref:84847645007 => 84847645007,description:PAGO MOVIL COMERCIAL => PAGO MOVIL COMERCIAL,remote_payment:NULL => NULL,generation:38 => 38'),(376,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6297 con los siguientes datos: id:6297 => 6297,date:2025-09-16 => 2026-11-12,price:7220.25 => 7220.25,ref:82559490595 => 82559490595,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(377,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6298 con los siguientes datos: id:6298 => 6298,date:2025-09-16 => 2026-11-12,price:7151.85 => 7151.85,ref:82557113894 => 82557113894,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(378,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6299 con los siguientes datos: id:6299 => 6299,date:2025-09-16 => 2026-11-12,price:7151.85 => 7151.85,ref:84847645617 => 84847645617,description:PAGO MOVIL COMERCIAL => PAGO MOVIL COMERCIAL,remote_payment:NULL => NULL,generation:38 => 38'),(379,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6300 con los siguientes datos: id:6300 => 6300,date:2025-09-16 => 2026-11-12,price:7151.85 => 7151.85,ref:82558021439 => 82558021439,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(380,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6301 con los siguientes datos: id:6301 => 6301,date:2025-09-16 => 2026-11-12,price:7151.85 => 7151.85,ref:82557004615 => 82557004615,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(381,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6302 con los siguientes datos: id:6302 => 6302,date:2025-09-16 => 2026-11-12,price:7151.85 => 7151.85,ref:82556196603 => 82556196603,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(382,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6303 con los siguientes datos: id:6303 => 6303,date:2025-09-16 => 2026-11-12,price:6357.20 => 6357.20,ref:82552855808 => 82552855808,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(383,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6304 con los siguientes datos: id:6304 => 6304,date:2025-09-16 => 2026-11-12,price:794.65 => 794.65,ref:82552858342 => 82552858342,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(384,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6305 con los siguientes datos: id:6305 => 6305,date:2025-09-16 => 2026-11-12,price:7151.85 => 7151.85,ref:82558014165 => 82558014165,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(385,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6306 con los siguientes datos: id:6306 => 6306,date:2025-09-16 => 2026-11-12,price:7151.85 => 7151.85,ref:82558521979 => 82558521979,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(386,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6307 con los siguientes datos: id:6307 => 6307,date:2025-09-16 => 2026-11-12,price:7151.85 => 7151.85,ref:82558563768 => 82558563768,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(387,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6308 con los siguientes datos: id:6308 => 6308,date:2025-09-16 => 2026-11-12,price:7151.85 => 7151.85,ref:82558568057 => 82558568057,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(388,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6309 con los siguientes datos: id:6309 => 6309,date:2025-09-16 => 2026-11-12,price:6417.60 => 6417.60,ref:84847648693 => 84847648693,description:PAGO MOVIL COMERCIAL => PAGO MOVIL COMERCIAL,remote_payment:NULL => NULL,generation:38 => 38'),(389,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6310 con los siguientes datos: id:6310 => 6310,date:2025-09-16 => 2026-11-12,price:7151.85 => 7151.85,ref:82551481021 => 82551481021,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(390,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6311 con los siguientes datos: id:6311 => 6311,date:2025-09-16 => 2026-11-12,price:7151.80 => 7151.80,ref:82556022407 => 82556022407,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(391,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6312 con los siguientes datos: id:6312 => 6312,date:2025-09-16 => 2026-11-12,price:2542.86 => 2542.86,ref:82559022408 => 82559022408,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(392,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6313 con los siguientes datos: id:6313 => 6313,date:2025-09-16 => 2026-11-12,price:7152.00 => 7152.00,ref:84847649316 => 84847649316,description:PAGO MOVIL COMERCIAL => PAGO MOVIL COMERCIAL,remote_payment:NULL => NULL,generation:38 => 38'),(393,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6314 con los siguientes datos: id:6314 => 6314,date:2025-09-16 => 2026-11-12,price:7151.85 => 7151.85,ref:82558746586 => 82558746586,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(394,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6315 con los siguientes datos: id:6315 => 6315,date:2025-09-16 => 2026-11-12,price:3208.80 => 3208.80,ref:84847650048 => 84847650048,description:PAGO MOVIL COMERCIAL => PAGO MOVIL COMERCIAL,remote_payment:NULL => NULL,generation:38 => 38'),(395,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6316 con los siguientes datos: id:6316 => 6316,date:2025-09-16 => 2026-11-12,price:4011.00 => 4011.00,ref:84847650534 => 84847650534,description:PAGO MOVIL COMERCIAL => PAGO MOVIL COMERCIAL,remote_payment:NULL => NULL,generation:38 => 38'),(396,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6317 con los siguientes datos: id:6317 => 6317,date:2025-09-16 => 2026-11-12,price:6417.60 => 6417.60,ref:82559001322 => 82559001322,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(397,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6318 con los siguientes datos: id:6318 => 6318,date:2025-09-16 => 2026-11-12,price:3208.80 => 3208.80,ref:82554001323 => 82554001323,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(398,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6319 con los siguientes datos: id:6319 => 6319,date:2025-09-16 => 2026-11-12,price:3209.00 => 3209.00,ref:82558861089 => 82558861089,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(399,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6320 con los siguientes datos: id:6320 => 6320,date:2025-09-16 => 2026-11-12,price:635.72 => 635.72,ref:82558866697 => 82558866697,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(400,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6321 con los siguientes datos: id:6321 => 6321,date:2025-09-16 => 2026-11-12,price:7151.85 => 7151.85,ref:82558870763 => 82558870763,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(401,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6322 con los siguientes datos: id:6322 => 6322,date:2025-09-16 => 2026-11-12,price:7153.00 => 7153.00,ref:82558875625 => 82558875625,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(402,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6323 con los siguientes datos: id:6323 => 6323,date:2025-09-16 => 2026-11-12,price:7152.00 => 7152.00,ref:82556032320 => 82556032320,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(403,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6324 con los siguientes datos: id:6324 => 6324,date:2025-09-16 => 2026-11-12,price:7151.85 => 7151.85,ref:82554050861 => 82554050861,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(404,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6325 con los siguientes datos: id:6325 => 6325,date:2025-09-16 => 2026-11-12,price:7151.85 => 7151.85,ref:82553820609 => 82553820609,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(405,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6326 con los siguientes datos: id:6326 => 6326,date:2025-09-16 => 2026-11-12,price:7151.85 => 7151.85,ref:84847651631 => 84847651631,description:PAGO MOVIL COMERCIAL => PAGO MOVIL COMERCIAL,remote_payment:NULL => NULL,generation:38 => 38'),(406,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6327 con los siguientes datos: id:6327 => 6327,date:2025-09-16 => 2026-11-12,price:7219.80 => 7219.80,ref:82553001325 => 82553001325,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(407,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6328 con los siguientes datos: id:6328 => 6328,date:2025-09-16 => 2026-11-12,price:7220.25 => 7220.25,ref:82554015525 => 82554015525,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(408,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6329 con los siguientes datos: id:6329 => 6329,date:2025-09-16 => 2026-11-12,price:7151.85 => 7151.85,ref:82555011006 => 82555011006,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(409,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6330 con los siguientes datos: id:6330 => 6330,date:2025-09-16 => 2026-11-12,price:7151.85 => 7151.85,ref:82559016449 => 82559016449,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(410,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6331 con los siguientes datos: id:6331 => 6331,date:2025-09-16 => 2026-11-12,price:7220.25 => 7220.25,ref:82559004863 => 82559004863,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(411,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6332 con los siguientes datos: id:6332 => 6332,date:2025-09-16 => 2026-11-12,price:7151.85 => 7151.85,ref:82554579082 => 82554579082,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(412,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6333 con los siguientes datos: id:6333 => 6333,date:2025-09-16 => 2026-11-12,price:7151.85 => 7151.85,ref:82559202923 => 82559202923,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(413,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6334 con los siguientes datos: id:6334 => 6334,date:2025-09-16 => 2026-11-12,price:7151.85 => 7151.85,ref:82554909181 => 82554909181,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(414,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6335 con los siguientes datos: id:6335 => 6335,date:2025-09-16 => 2026-11-12,price:7151.85 => 7151.85,ref:82559216429 => 82559216429,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(415,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6336 con los siguientes datos: id:6336 => 6336,date:2025-09-16 => 2026-11-12,price:6357.20 => 6357.20,ref:82552002041 => 82552002041,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(416,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6337 con los siguientes datos: id:6337 => 6337,date:2025-09-16 => 2026-11-12,price:7151.85 => 7151.85,ref:82559227227 => 82559227227,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(417,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6338 con los siguientes datos: id:6338 => 6338,date:2025-09-16 => 2026-11-12,price:7221.00 => 7221.00,ref:82559001064 => 82559001064,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(418,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6339 con los siguientes datos: id:6339 => 6339,date:2025-09-16 => 2026-11-12,price:7151.85 => 7151.85,ref:82555017341 => 82555017341,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(419,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6340 con los siguientes datos: id:6340 => 6340,date:2025-09-16 => 2026-11-12,price:7220.25 => 7220.25,ref:82557001098 => 82557001098,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(420,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6341 con los siguientes datos: id:6341 => 6341,date:2025-09-16 => 2026-11-12,price:7151.85 => 7151.85,ref:82559365573 => 82559365573,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(421,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6342 con los siguientes datos: id:6342 => 6342,date:2025-09-16 => 2026-11-12,price:7151.85 => 7151.85,ref:82552675996 => 82552675996,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(422,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6343 con los siguientes datos: id:6343 => 6343,date:2025-09-16 => 2026-11-12,price:7151.85 => 7151.85,ref:82552021157 => 82552021157,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(423,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6344 con los siguientes datos: id:6344 => 6344,date:2025-09-16 => 2026-11-12,price:7151.85 => 7151.85,ref:82557864786 => 82557864786,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(424,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6345 con los siguientes datos: id:6345 => 6345,date:2025-09-16 => 2026-11-12,price:7220.25 => 7220.25,ref:82557012848 => 82557012848,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(425,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6346 con los siguientes datos: id:6346 => 6346,date:2025-09-16 => 2026-11-12,price:7220.25 => 7220.25,ref:82559410930 => 82559410930,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(426,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6347 con los siguientes datos: id:6347 => 6347,date:2025-09-16 => 2026-11-12,price:7152.00 => 7152.00,ref:82559412940 => 82559412940,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(427,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6348 con los siguientes datos: id:6348 => 6348,date:2025-09-16 => 2026-11-12,price:7151.85 => 7151.85,ref:82559414038 => 82559414038,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(428,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6349 con los siguientes datos: id:6349 => 6349,date:2025-09-16 => 2026-11-12,price:6418.00 => 6418.00,ref:82559422077 => 82559422077,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(429,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6350 con los siguientes datos: id:6350 => 6350,date:2025-09-16 => 2026-11-12,price:7151.85 => 7151.85,ref:82552709552 => 82552709552,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(430,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6351 con los siguientes datos: id:6351 => 6351,date:2025-09-16 => 2026-11-12,price:7220.25 => 7220.25,ref:84847657301 => 84847657301,description:PAGO MOVIL COMERCIAL => PAGO MOVIL COMERCIAL,remote_payment:NULL => NULL,generation:38 => 38'),(431,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6352 con los siguientes datos: id:6352 => 6352,date:2025-09-16 => 2026-11-12,price:7152.00 => 7152.00,ref:82555706124 => 82555706124,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(432,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6353 con los siguientes datos: id:6353 => 6353,date:2025-09-16 => 2026-11-12,price:7151.85 => 7151.85,ref:82556753303 => 82556753303,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(433,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6354 con los siguientes datos: id:6354 => 6354,date:2025-09-16 => 2026-11-12,price:1700.00 => 1700.00,ref:82556021271 => 82556021271,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(434,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6355 con los siguientes datos: id:6355 => 6355,date:2025-09-16 => 2026-11-12,price:7220.16 => 7220.16,ref:82559630047 => 82559630047,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(435,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6356 con los siguientes datos: id:6356 => 6356,date:2025-09-16 => 2026-11-12,price:7151.85 => 7151.85,ref:82559682796 => 82559682796,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(436,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6357 con los siguientes datos: id:6357 => 6357,date:2025-09-16 => 2026-11-12,price:6357.20 => 6357.20,ref:82552001713 => 82552001713,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(437,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6358 con los siguientes datos: id:6358 => 6358,date:2025-09-16 => 2026-11-12,price:275771.87 => 275771.87,ref:14502002258 => 14502002258,description:CANCELACION RESUMEN DE VENTAS Y RETENCIO => CANCELACION RESUMEN DE VENTAS Y RETENCIO,remote_payment:NULL => NULL,generation:38 => 38'),(438,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6359 con los siguientes datos: id:6359 => 6359,date:2025-09-16 => 2026-11-12,price:7220.25 => 7220.25,ref:82553829099 => 82553829099,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(439,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6360 con los siguientes datos: id:6360 => 6360,date:2025-09-16 => 2026-11-12,price:7220.25 => 7220.25,ref:82552028293 => 82552028293,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(440,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6361 con los siguientes datos: id:6361 => 6361,date:2025-09-16 => 2026-11-12,price:7220.25 => 7220.25,ref:84847659357 => 84847659357,description:PAGO MOVIL COMERCIAL => PAGO MOVIL COMERCIAL,remote_payment:NULL => NULL,generation:38 => 38'),(441,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6362 con los siguientes datos: id:6362 => 6362,date:2025-09-16 => 2026-11-12,price:1604.50 => 1604.50,ref:84847659362 => 84847659362,description:PAGO MOVIL COMERCIAL => PAGO MOVIL COMERCIAL,remote_payment:NULL => NULL,generation:38 => 38'),(442,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6363 con los siguientes datos: id:6363 => 6363,date:2025-09-16 => 2026-11-12,price:7220.25 => 7220.25,ref:82559981319 => 82559981319,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(443,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6364 con los siguientes datos: id:6364 => 6364,date:2025-09-16 => 2026-11-12,price:7220.25 => 7220.25,ref:82550010085 => 82550010085,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(444,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6365 con los siguientes datos: id:6365 => 6365,date:2025-09-16 => 2026-11-12,price:7219.80 => 7219.80,ref:82550015988 => 82550015988,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(445,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6366 con los siguientes datos: id:6366 => 6366,date:2025-09-16 => 2026-11-12,price:7220.25 => 7220.25,ref:82556553940 => 82556553940,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(446,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6367 con los siguientes datos: id:6367 => 6367,date:2025-09-16 => 2026-11-12,price:6418.00 => 6418.00,ref:82553008284 => 82553008284,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(447,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6368 con los siguientes datos: id:6368 => 6368,date:2025-09-16 => 2026-11-12,price:7221.00 => 7221.00,ref:82556731853 => 82556731853,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(448,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6369 con los siguientes datos: id:6369 => 6369,date:2025-09-16 => 2026-11-12,price:7220.25 => 7220.25,ref:82557001889 => 82557001889,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(449,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6370 con los siguientes datos: id:6370 => 6370,date:2025-09-16 => 2026-11-12,price:1283.52 => 1283.52,ref:82557014967 => 82557014967,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(450,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6371 con los siguientes datos: id:6371 => 6371,date:2025-09-16 => 2026-11-12,price:6418.00 => 6418.00,ref:82551279148 => 82551279148,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(451,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6372 con los siguientes datos: id:6372 => 6372,date:2025-09-16 => 2026-11-12,price:7220.25 => 7220.25,ref:82557483830 => 82557483830,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(452,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6373 con los siguientes datos: id:6373 => 6373,date:2025-09-16 => 2026-11-12,price:7220.25 => 7220.25,ref:82557023415 => 82557023415,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(453,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6374 con los siguientes datos: id:6374 => 6374,date:2025-09-16 => 2026-11-12,price:6418.00 => 6418.00,ref:82552015858 => 82552015858,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(454,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6375 con los siguientes datos: id:6375 => 6375,date:2025-09-16 => 2026-11-12,price:7220.25 => 7220.25,ref:82552002184 => 82552002184,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(455,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6376 con los siguientes datos: id:6376 => 6376,date:2025-09-16 => 2026-11-12,price:7220.25 => 7220.25,ref:82550566597 => 82550566597,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(456,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6377 con los siguientes datos: id:6377 => 6377,date:2025-09-16 => 2026-11-12,price:802.20 => 802.20,ref:82550604253 => 82550604253,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(457,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6378 con los siguientes datos: id:6378 => 6378,date:2025-09-16 => 2026-11-12,price:3209.00 => 3209.00,ref:82555604084 => 82555604084,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(458,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6379 con los siguientes datos: id:6379 => 6379,date:2025-09-16 => 2026-11-12,price:7245.00 => 7245.00,ref:84847665595 => 84847665595,description:PAGO MOVIL COMERCIAL => PAGO MOVIL COMERCIAL,remote_payment:NULL => NULL,generation:38 => 38'),(459,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6380 con los siguientes datos: id:6380 => 6380,date:2025-09-16 => 2026-11-12,price:1604.50 => 1604.50,ref:82550724980 => 82550724980,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(460,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6381 con los siguientes datos: id:6381 => 6381,date:2025-09-16 => 2026-11-12,price:7220.25 => 7220.25,ref:82550741659 => 82550741659,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(461,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6382 con los siguientes datos: id:6382 => 6382,date:2025-09-16 => 2026-11-12,price:6418.20 => 6418.20,ref:82558377040 => 82558377040,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(462,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6383 con los siguientes datos: id:6383 => 6383,date:2025-09-16 => 2026-11-12,price:7220.25 => 7220.25,ref:82557011247 => 82557011247,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(463,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6384 con los siguientes datos: id:6384 => 6384,date:2025-09-16 => 2026-11-12,price:7221.00 => 7221.00,ref:82550826683 => 82550826683,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(464,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6385 con los siguientes datos: id:6385 => 6385,date:2025-09-16 => 2026-11-12,price:6418.00 => 6418.00,ref:82556150636 => 82556150636,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(465,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6386 con los siguientes datos: id:6386 => 6386,date:2025-09-16 => 2026-11-12,price:2406.75 => 2406.75,ref:82551010335 => 82551010335,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(466,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6387 con los siguientes datos: id:6387 => 6387,date:2025-09-16 => 2026-11-12,price:7220.25 => 7220.25,ref:82551275858 => 82551275858,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(467,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6388 con los siguientes datos: id:6388 => 6388,date:2025-09-16 => 2026-11-12,price:7220.25 => 7220.25,ref:82558305771 => 82558305771,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(468,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6389 con los siguientes datos: id:6389 => 6389,date:2025-09-16 => 2026-11-12,price:7220.25 => 7220.25,ref:82551637561 => 82551637561,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(469,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6390 con los siguientes datos: id:6390 => 6390,date:2025-09-16 => 2026-11-12,price:7220.25 => 7220.25,ref:82557017385 => 82557017385,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(470,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6391 con los siguientes datos: id:6391 => 6391,date:2025-09-16 => 2026-11-12,price:6418.00 => 6418.00,ref:82551156786 => 82551156786,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(471,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6392 con los siguientes datos: id:6392 => 6392,date:2025-09-16 => 2026-11-12,price:802.25 => 802.25,ref:82551170663 => 82551170663,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(472,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6393 con los siguientes datos: id:6393 => 6393,date:2025-09-16 => 2026-11-12,price:7220.25 => 7220.25,ref:82550234942 => 82550234942,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(473,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6394 con los siguientes datos: id:6394 => 6394,date:2025-09-16 => 2026-11-12,price:7220.25 => 7220.25,ref:82557012327 => 82557012327,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(474,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6395 con los siguientes datos: id:6395 => 6395,date:2025-09-17 => 2026-11-12,price:228189.12 => 228189.12,ref:14502002259 => 14502002259,description:CANCELACION RESUMEN DE VENTAS Y RETENCIO => CANCELACION RESUMEN DE VENTAS Y RETENCIO,remote_payment:NULL => NULL,generation:38 => 38'),(475,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6396 con los siguientes datos: id:6396 => 6396,date:2025-09-17 => 2026-11-12,price:7285.05 => 7285.05,ref:82551316731 => 82551316731,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(476,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6397 con los siguientes datos: id:6397 => 6397,date:2025-09-17 => 2026-11-12,price:7285.00 => 7285.00,ref:84847669671 => 84847669671,description:PAGO MOVIL COMERCIAL => PAGO MOVIL COMERCIAL,remote_payment:NULL => NULL,generation:38 => 38'),(477,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6398 con los siguientes datos: id:6398 => 6398,date:2025-09-17 => 2026-11-12,price:7284.06 => 7284.06,ref:82550012058 => 82550012058,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(478,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6399 con los siguientes datos: id:6399 => 6399,date:2025-09-17 => 2026-11-12,price:7285.05 => 7285.05,ref:82554013337 => 82554013337,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(479,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6400 con los siguientes datos: id:6400 => 6400,date:2025-09-17 => 2026-11-12,price:7220.25 => 7220.25,ref:82555404994 => 82555404994,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(480,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6401 con los siguientes datos: id:6401 => 6401,date:2025-09-17 => 2026-11-12,price:7285.05 => 7285.05,ref:84847670403 => 84847670403,description:PAGO MOVIL COMERCIAL => PAGO MOVIL COMERCIAL,remote_payment:NULL => NULL,generation:38 => 38'),(481,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6402 con los siguientes datos: id:6402 => 6402,date:2025-09-17 => 2026-11-12,price:809.40 => 809.40,ref:82559422166 => 82559422166,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(482,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6403 con los siguientes datos: id:6403 => 6403,date:2025-09-17 => 2026-11-12,price:6476.00 => 6476.00,ref:82551477947 => 82551477947,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(483,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6404 con los siguientes datos: id:6404 => 6404,date:2025-09-17 => 2026-11-12,price:7284.60 => 7284.60,ref:82551486769 => 82551486769,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(484,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6405 con los siguientes datos: id:6405 => 6405,date:2025-09-17 => 2026-11-12,price:5666.15 => 5666.15,ref:82551489938 => 82551489938,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(485,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6406 con los siguientes datos: id:6406 => 6406,date:2025-09-17 => 2026-11-12,price:7285.05 => 7285.05,ref:82551016699 => 82551016699,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(486,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6407 con los siguientes datos: id:6407 => 6407,date:2025-09-17 => 2026-11-12,price:7285.05 => 7285.05,ref:82553031624 => 82553031624,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(487,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6408 con los siguientes datos: id:6408 => 6408,date:2025-09-17 => 2026-11-12,price:7285.05 => 7285.05,ref:25569467562 => 25569467562,description:PAGO A TERCEROS VIA INTERNET => PAGO A TERCEROS VIA INTERNET,remote_payment:NULL => NULL,generation:38 => 38'),(488,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6409 con los siguientes datos: id:6409 => 6409,date:2025-09-17 => 2026-11-12,price:7151.85 => 7151.85,ref:84847672166 => 84847672166,description:PAGO MOVIL COMERCIAL => PAGO MOVIL COMERCIAL,remote_payment:NULL => NULL,generation:38 => 38'),(489,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6410 con los siguientes datos: id:6410 => 6410,date:2025-09-17 => 2026-11-12,price:7285.05 => 7285.05,ref:82551666297 => 82551666297,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(490,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6411 con los siguientes datos: id:6411 => 6411,date:2025-09-17 => 2026-11-12,price:1000.00 => 1000.00,ref:82551689444 => 82551689444,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(491,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6412 con los siguientes datos: id:6412 => 6412,date:2025-09-17 => 2026-11-12,price:7285.05 => 7285.05,ref:82550067445 => 82550067445,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(492,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6413 con los siguientes datos: id:6413 => 6413,date:2025-09-17 => 2026-11-12,price:7285.05 => 7285.05,ref:82551765029 => 82551765029,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(493,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6414 con los siguientes datos: id:6414 => 6414,date:2025-09-17 => 2026-11-12,price:7286.00 => 7286.00,ref:84847673204 => 84847673204,description:PAGO MOVIL COMERCIAL => PAGO MOVIL COMERCIAL,remote_payment:NULL => NULL,generation:38 => 38'),(494,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6415 con los siguientes datos: id:6415 => 6415,date:2025-09-17 => 2026-11-12,price:809.40 => 809.40,ref:82555001723 => 82555001723,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(495,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6416 con los siguientes datos: id:6416 => 6416,date:2025-09-17 => 2026-11-12,price:7285.05 => 7285.05,ref:82551839162 => 82551839162,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(496,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6417 con los siguientes datos: id:6417 => 6417,date:2025-09-17 => 2026-11-12,price:6480.00 => 6480.00,ref:82550556772 => 82550556772,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(497,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6418 con los siguientes datos: id:6418 => 6418,date:2025-09-17 => 2026-11-12,price:7285.05 => 7285.05,ref:82550004632 => 82550004632,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(498,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6419 con los siguientes datos: id:6419 => 6419,date:2025-09-17 => 2026-11-12,price:7284.60 => 7284.60,ref:84847674640 => 84847674640,description:PAGO MOVIL COMERCIAL => PAGO MOVIL COMERCIAL,remote_payment:NULL => NULL,generation:38 => 38'),(499,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6420 con los siguientes datos: id:6420 => 6420,date:2025-09-17 => 2026-11-12,price:7285.05 => 7285.05,ref:82554002582 => 82554002582,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(500,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6421 con los siguientes datos: id:6421 => 6421,date:2025-09-17 => 2026-11-12,price:16180.00 => 16180.00,ref:82551990918 => 82551990918,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(501,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6422 con los siguientes datos: id:6422 => 6422,date:2025-09-17 => 2026-11-12,price:810.00 => 810.00,ref:82550745196 => 82550745196,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(502,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6423 con los siguientes datos: id:6423 => 6423,date:2025-09-17 => 2026-11-12,price:7286.05 => 7286.05,ref:82550683248 => 82550683248,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(503,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6424 con los siguientes datos: id:6424 => 6424,date:2025-09-17 => 2026-11-12,price:7285.05 => 7285.05,ref:82552118086 => 82552118086,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(504,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6425 con los siguientes datos: id:6425 => 6425,date:2025-09-17 => 2026-11-12,price:7284.60 => 7284.60,ref:82552162265 => 82552162265,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(505,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6426 con los siguientes datos: id:6426 => 6426,date:2025-09-17 => 2026-11-12,price:7285.05 => 7285.05,ref:82551847867 => 82551847867,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(506,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6427 con los siguientes datos: id:6427 => 6427,date:2025-09-17 => 2026-11-12,price:7285.05 => 7285.05,ref:82551863460 => 82551863460,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(507,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6428 con los siguientes datos: id:6428 => 6428,date:2025-09-17 => 2026-11-12,price:7285.05 => 7285.05,ref:82552238390 => 82552238390,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(508,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6429 con los siguientes datos: id:6429 => 6429,date:2025-09-17 => 2026-11-12,price:7285.05 => 7285.05,ref:82552243418 => 82552243418,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(509,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6430 con los siguientes datos: id:6430 => 6430,date:2025-09-17 => 2026-11-12,price:7285.05 => 7285.05,ref:82559111814 => 82559111814,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(510,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6431 con los siguientes datos: id:6431 => 6431,date:2025-09-17 => 2026-11-12,price:1781.00 => 1781.00,ref:84847677488 => 84847677488,description:PAGO MOVIL COMERCIAL => PAGO MOVIL COMERCIAL,remote_payment:NULL => NULL,generation:38 => 38'),(511,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6432 con los siguientes datos: id:6432 => 6432,date:2025-09-17 => 2026-11-12,price:7205.05 => 7205.05,ref:84847677583 => 84847677583,description:PAGO MOVIL COMERCIAL => PAGO MOVIL COMERCIAL,remote_payment:NULL => NULL,generation:38 => 38'),(512,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6433 con los siguientes datos: id:6433 => 6433,date:2025-09-17 => 2026-11-12,price:7285.05 => 7285.05,ref:82552339503 => 82552339503,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(513,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6434 con los siguientes datos: id:6434 => 6434,date:2025-09-17 => 2026-11-12,price:7285.05 => 7285.05,ref:82552371897 => 82552371897,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(514,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6435 con los siguientes datos: id:6435 => 6435,date:2025-09-17 => 2026-11-12,price:7285.05 => 7285.05,ref:82556784728 => 82556784728,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(515,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6436 con los siguientes datos: id:6436 => 6436,date:2025-09-17 => 2026-11-12,price:809.45 => 809.45,ref:82556018751 => 82556018751,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(516,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6437 con los siguientes datos: id:6437 => 6437,date:2025-09-17 => 2026-11-12,price:7285.05 => 7285.05,ref:82552517216 => 82552517216,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(517,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6438 con los siguientes datos: id:6438 => 6438,date:2025-09-17 => 2026-11-12,price:7285.05 => 7285.05,ref:82551925375 => 82551925375,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(518,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6439 con los siguientes datos: id:6439 => 6439,date:2025-09-17 => 2026-11-12,price:7290.00 => 7290.00,ref:82555841757 => 82555841757,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(519,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6440 con los siguientes datos: id:6440 => 6440,date:2025-09-17 => 2026-11-12,price:7123.16 => 7123.16,ref:82552584848 => 82552584848,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(520,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6441 con los siguientes datos: id:6441 => 6441,date:2025-09-18 => 2026-11-12,price:292115.23 => 292115.23,ref:14502002260 => 14502002260,description:CANCELACION RESUMEN DE VENTAS Y RETENCIO => CANCELACION RESUMEN DE VENTAS Y RETENCIO,remote_payment:NULL => NULL,generation:38 => 38'),(521,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6442 con los siguientes datos: id:6442 => 6442,date:2025-09-18 => 2026-11-12,price:7364.25 => 7364.25,ref:82552051169 => 82552051169,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(522,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6443 con los siguientes datos: id:6443 => 6443,date:2025-09-18 => 2026-11-12,price:7364.25 => 7364.25,ref:82552177170 => 82552177170,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(523,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6444 con los siguientes datos: id:6444 => 6444,date:2025-09-18 => 2026-11-12,price:7364.25 => 7364.25,ref:82556936944 => 82556936944,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(524,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6445 con los siguientes datos: id:6445 => 6445,date:2025-09-18 => 2026-11-12,price:7364.25 => 7364.25,ref:82552367763 => 82552367763,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(525,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6446 con los siguientes datos: id:6446 => 6446,date:2025-09-18 => 2026-11-12,price:7364.25 => 7364.25,ref:82552372327 => 82552372327,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(526,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6447 con los siguientes datos: id:6447 => 6447,date:2025-09-18 => 2026-11-12,price:7364.25 => 7364.25,ref:82552880610 => 82552880610,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(527,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6448 con los siguientes datos: id:6448 => 6448,date:2025-09-18 => 2026-11-12,price:7364.25 => 7364.25,ref:82552406976 => 82552406976,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(528,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6449 con los siguientes datos: id:6449 => 6449,date:2025-09-18 => 2026-11-12,price:7364.30 => 7364.30,ref:82553593081 => 82553593081,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(529,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6450 con los siguientes datos: id:6450 => 6450,date:2025-09-18 => 2026-11-12,price:7364.25 => 7364.25,ref:82552660757 => 82552660757,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(530,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6451 con los siguientes datos: id:6451 => 6451,date:2025-09-18 => 2026-11-12,price:7363.80 => 7363.80,ref:82552692839 => 82552692839,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(531,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6452 con los siguientes datos: id:6452 => 6452,date:2025-09-18 => 2026-11-12,price:7373.00 => 7373.00,ref:82553046153 => 82553046153,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(532,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6453 con los siguientes datos: id:6453 => 6453,date:2025-09-18 => 2026-11-12,price:7364.25 => 7364.25,ref:82553051740 => 82553051740,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(533,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6454 con los siguientes datos: id:6454 => 6454,date:2025-09-18 => 2026-11-12,price:6545.60 => 6545.60,ref:82553156285 => 82553156285,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(534,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6455 con los siguientes datos: id:6455 => 6455,date:2025-09-18 => 2026-11-12,price:7364.25 => 7364.25,ref:82553161271 => 82553161271,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(535,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6456 con los siguientes datos: id:6456 => 6456,date:2025-09-18 => 2026-11-12,price:7364.25 => 7364.25,ref:82555009162 => 82555009162,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(536,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6457 con los siguientes datos: id:6457 => 6457,date:2025-09-18 => 2026-11-12,price:7364.25 => 7364.25,ref:82552021042 => 82552021042,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(537,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6458 con los siguientes datos: id:6458 => 6458,date:2025-09-18 => 2026-11-12,price:7364.25 => 7364.25,ref:82554001263 => 82554001263,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(538,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6459 con los siguientes datos: id:6459 => 6459,date:2025-09-18 => 2026-11-12,price:818.20 => 818.20,ref:82553213846 => 82553213846,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(539,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6460 con los siguientes datos: id:6460 => 6460,date:2025-09-18 => 2026-11-12,price:7364.25 => 7364.25,ref:82553357511 => 82553357511,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(540,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6461 con los siguientes datos: id:6461 => 6461,date:2025-09-18 => 2026-11-12,price:7364.25 => 7364.25,ref:82553459417 => 82553459417,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(541,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6462 con los siguientes datos: id:6462 => 6462,date:2025-09-18 => 2026-11-12,price:7364.25 => 7364.25,ref:82553390225 => 82553390225,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(542,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6463 con los siguientes datos: id:6463 => 6463,date:2025-09-18 => 2026-11-12,price:7364.25 => 7364.25,ref:82553393191 => 82553393191,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(543,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6464 con los siguientes datos: id:6464 => 6464,date:2025-09-18 => 2026-11-12,price:7364.25 => 7364.25,ref:82553394533 => 82553394533,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(544,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6465 con los siguientes datos: id:6465 => 6465,date:2025-09-18 => 2026-11-12,price:1800.15 => 1800.15,ref:82552475985 => 82552475985,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(545,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6466 con los siguientes datos: id:6466 => 6466,date:2025-09-18 => 2026-11-12,price:7364.25 => 7364.25,ref:82555002506 => 82555002506,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(546,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6467 con los siguientes datos: id:6467 => 6467,date:2025-09-18 => 2026-11-12,price:7364.25 => 7364.25,ref:82553660005 => 82553660005,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(547,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6468 con los siguientes datos: id:6468 => 6468,date:2025-09-18 => 2026-11-12,price:7364.25 => 7364.25,ref:82559037727 => 82559037727,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(548,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6469 con los siguientes datos: id:6469 => 6469,date:2025-09-18 => 2026-11-12,price:7364.25 => 7364.25,ref:82553489996 => 82553489996,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(549,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6470 con los siguientes datos: id:6470 => 6470,date:2025-09-18 => 2026-11-12,price:7364.25 => 7364.25,ref:82553813714 => 82553813714,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(550,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6471 con los siguientes datos: id:6471 => 6471,date:2025-09-18 => 2026-11-12,price:7364.25 => 7364.25,ref:82550012533 => 82550012533,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(551,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6472 con los siguientes datos: id:6472 => 6472,date:2025-09-18 => 2026-11-12,price:7364.25 => 7364.25,ref:82558001632 => 82558001632,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(552,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6473 con los siguientes datos: id:6473 => 6473,date:2025-09-18 => 2026-11-12,price:7444.00 => 7444.00,ref:82553769942 => 82553769942,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(553,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6474 con los siguientes datos: id:6474 => 6474,date:2025-09-18 => 2026-11-12,price:7364.25 => 7364.25,ref:82550000796 => 82550000796,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(554,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6475 con los siguientes datos: id:6475 => 6475,date:2025-09-18 => 2026-11-12,price:7364.25 => 7364.25,ref:82554505752 => 82554505752,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(555,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6476 con los siguientes datos: id:6476 => 6476,date:2025-09-18 => 2026-11-12,price:3600.30 => 3600.30,ref:84847687063 => 84847687063,description:PAGO MOVIL COMERCIAL => PAGO MOVIL COMERCIAL,remote_payment:NULL => NULL,generation:38 => 38'),(556,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6477 con los siguientes datos: id:6477 => 6477,date:2025-09-18 => 2026-11-12,price:7364.25 => 7364.25,ref:82550004151 => 82550004151,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(557,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6478 con los siguientes datos: id:6478 => 6478,date:2025-09-18 => 2026-11-12,price:7364.25 => 7364.25,ref:82553887076 => 82553887076,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(558,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6479 con los siguientes datos: id:6479 => 6479,date:2025-09-18 => 2026-11-12,price:7364.25 => 7364.25,ref:82557005150 => 82557005150,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(559,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6480 con los siguientes datos: id:6480 => 6480,date:2025-09-19 => 2026-11-12,price:118153.34 => 118153.34,ref:14502002261 => 14502002261,description:CANCELACION RESUMEN DE VENTAS Y RETENCIO => CANCELACION RESUMEN DE VENTAS Y RETENCIO,remote_payment:NULL => NULL,generation:38 => 38'),(560,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6481 con los siguientes datos: id:6481 => 6481,date:2025-09-19 => 2026-11-12,price:7443.45 => 7443.45,ref:82550931771 => 82550931771,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(561,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6482 con los siguientes datos: id:6482 => 6482,date:2025-09-19 => 2026-11-12,price:5743.45 => 5743.45,ref:82552021315 => 82552021315,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(562,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6483 con los siguientes datos: id:6483 => 6483,date:2025-09-19 => 2026-11-12,price:7443.45 => 7443.45,ref:82554183025 => 82554183025,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(563,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6484 con los siguientes datos: id:6484 => 6484,date:2025-09-19 => 2026-11-12,price:7444.00 => 7444.00,ref:82554215968 => 82554215968,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(564,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6485 con los siguientes datos: id:6485 => 6485,date:2025-09-19 => 2026-11-12,price:7443.45 => 7443.45,ref:82550029765 => 82550029765,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(565,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6486 con los siguientes datos: id:6486 => 6486,date:2025-09-19 => 2026-11-12,price:7443.45 => 7443.45,ref:82554262071 => 82554262071,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(566,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6487 con los siguientes datos: id:6487 => 6487,date:2025-09-19 => 2026-11-12,price:7443.50 => 7443.50,ref:82554286465 => 82554286465,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(567,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6488 con los siguientes datos: id:6488 => 6488,date:2025-09-19 => 2026-11-12,price:7443.45 => 7443.45,ref:82554340009 => 82554340009,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(568,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6489 con los siguientes datos: id:6489 => 6489,date:2025-09-19 => 2026-11-12,price:7443.45 => 7443.45,ref:82554365234 => 82554365234,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(569,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6490 con los siguientes datos: id:6490 => 6490,date:2025-09-19 => 2026-11-12,price:7443.45 => 7443.45,ref:82556743669 => 82556743669,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(570,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6491 con los siguientes datos: id:6491 => 6491,date:2025-09-19 => 2026-11-12,price:7443.45 => 7443.45,ref:82554395913 => 82554395913,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(571,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6492 con los siguientes datos: id:6492 => 6492,date:2025-09-19 => 2026-11-12,price:7443.45 => 7443.45,ref:82554402165 => 82554402165,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(572,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6493 con los siguientes datos: id:6493 => 6493,date:2025-09-19 => 2026-11-12,price:7443.45 => 7443.45,ref:82552011076 => 82552011076,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(573,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6494 con los siguientes datos: id:6494 => 6494,date:2025-09-19 => 2026-11-12,price:827.05 => 827.05,ref:82551483101 => 82551483101,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(574,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6495 con los siguientes datos: id:6495 => 6495,date:2025-09-19 => 2026-11-12,price:6616.40 => 6616.40,ref:82556048751 => 82556048751,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(575,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6496 con los siguientes datos: id:6496 => 6496,date:2025-09-19 => 2026-11-12,price:7443.45 => 7443.45,ref:82555979462 => 82555979462,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(576,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6497 con los siguientes datos: id:6497 => 6497,date:2025-09-19 => 2026-11-12,price:827.05 => 827.05,ref:82551048752 => 82551048752,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(577,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6498 con los siguientes datos: id:6498 => 6498,date:2025-09-19 => 2026-11-12,price:7443.45 => 7443.45,ref:82554499856 => 82554499856,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(578,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6499 con los siguientes datos: id:6499 => 6499,date:2025-09-19 => 2026-11-12,price:29773.80 => 29773.80,ref:82550309206 => 82550309206,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(579,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6500 con los siguientes datos: id:6500 => 6500,date:2025-09-19 => 2026-11-12,price:7444.00 => 7444.00,ref:82554516941 => 82554516941,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(580,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6501 con los siguientes datos: id:6501 => 6501,date:2025-09-19 => 2026-11-12,price:7443.45 => 7443.45,ref:82554014804 => 82554014804,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(581,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6502 con los siguientes datos: id:6502 => 6502,date:2025-09-19 => 2026-11-12,price:7443.45 => 7443.45,ref:82554591516 => 82554591516,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(582,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6503 con los siguientes datos: id:6503 => 6503,date:2025-09-19 => 2026-11-12,price:7443.45 => 7443.45,ref:82556370984 => 82556370984,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(583,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6504 con los siguientes datos: id:6504 => 6504,date:2025-09-19 => 2026-11-12,price:827.05 => 827.05,ref:82553213349 => 82553213349,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(584,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6505 con los siguientes datos: id:6505 => 6505,date:2025-09-19 => 2026-11-12,price:7285.05 => 7285.05,ref:82554700236 => 82554700236,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(585,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6506 con los siguientes datos: id:6506 => 6506,date:2025-09-19 => 2026-11-12,price:7443.45 => 7443.45,ref:82554707789 => 82554707789,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(586,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6507 con los siguientes datos: id:6507 => 6507,date:2025-09-19 => 2026-11-12,price:7443.45 => 7443.45,ref:82556819524 => 82556819524,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(587,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6508 con los siguientes datos: id:6508 => 6508,date:2025-09-19 => 2026-11-12,price:7443.45 => 7443.45,ref:82552002610 => 82552002610,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(588,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6509 con los siguientes datos: id:6509 => 6509,date:2025-09-19 => 2026-11-12,price:7443.45 => 7443.45,ref:82554774830 => 82554774830,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(589,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6510 con los siguientes datos: id:6510 => 6510,date:2025-09-19 => 2026-11-12,price:7443.45 => 7443.45,ref:82554783309 => 82554783309,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(590,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6511 con los siguientes datos: id:6511 => 6511,date:2025-09-19 => 2026-11-12,price:7443.45 => 7443.45,ref:82554800672 => 82554800672,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(591,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6512 con los siguientes datos: id:6512 => 6512,date:2025-09-19 => 2026-11-12,price:7443.45 => 7443.45,ref:82556004340 => 82556004340,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(592,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6513 con los siguientes datos: id:6513 => 6513,date:2025-09-19 => 2026-11-12,price:7444.00 => 7444.00,ref:82554815029 => 82554815029,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(593,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6514 con los siguientes datos: id:6514 => 6514,date:2025-09-19 => 2026-11-12,price:7443.45 => 7443.45,ref:82551019000 => 82551019000,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(594,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6515 con los siguientes datos: id:6515 => 6515,date:2025-09-19 => 2026-11-12,price:6616.40 => 6616.40,ref:82557126402 => 82557126402,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(595,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6516 con los siguientes datos: id:6516 => 6516,date:2025-09-19 => 2026-11-12,price:6616.40 => 6616.40,ref:82557021781 => 82557021781,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(596,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6517 con los siguientes datos: id:6517 => 6517,date:2025-09-19 => 2026-11-12,price:6616.40 => 6616.40,ref:82554946649 => 82554946649,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(597,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6518 con los siguientes datos: id:6518 => 6518,date:2025-09-19 => 2026-11-12,price:827.05 => 827.05,ref:82554952938 => 82554952938,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(598,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6519 con los siguientes datos: id:6519 => 6519,date:2025-09-19 => 2026-11-12,price:7443.45 => 7443.45,ref:82557287236 => 82557287236,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(599,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6520 con los siguientes datos: id:6520 => 6520,date:2025-09-19 => 2026-11-12,price:7443.45 => 7443.45,ref:82551003617 => 82551003617,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(600,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6521 con los siguientes datos: id:6521 => 6521,date:2025-09-19 => 2026-11-12,price:7364.25 => 7364.25,ref:82557340268 => 82557340268,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(601,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6522 con los siguientes datos: id:6522 => 6522,date:2025-09-19 => 2026-11-12,price:7443.45 => 7443.45,ref:82554004471 => 82554004471,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(602,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6523 con los siguientes datos: id:6523 => 6523,date:2025-09-19 => 2026-11-12,price:7443.75 => 7443.75,ref:82553456599 => 82553456599,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(603,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6524 con los siguientes datos: id:6524 => 6524,date:2025-09-19 => 2026-11-12,price:7443.45 => 7443.45,ref:82553465880 => 82553465880,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(604,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6525 con los siguientes datos: id:6525 => 6525,date:2025-09-19 => 2026-11-12,price:7443.45 => 7443.45,ref:82558124398 => 82558124398,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(605,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6526 con los siguientes datos: id:6526 => 6526,date:2025-09-19 => 2026-11-12,price:7443.45 => 7443.45,ref:82555090819 => 82555090819,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(606,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6527 con los siguientes datos: id:6527 => 6527,date:2025-09-19 => 2026-11-12,price:7443.45 => 7443.45,ref:82559006844 => 82559006844,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(607,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6528 con los siguientes datos: id:6528 => 6528,date:2025-09-19 => 2026-11-12,price:7443.45 => 7443.45,ref:82552725052 => 82552725052,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(608,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6529 con los siguientes datos: id:6529 => 6529,date:2025-09-19 => 2026-11-12,price:827.05 => 827.05,ref:82559021782 => 82559021782,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(609,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6530 con los siguientes datos: id:6530 => 6530,date:2025-09-19 => 2026-11-12,price:7443.45 => 7443.45,ref:82551512288 => 82551512288,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(610,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6531 con los siguientes datos: id:6531 => 6531,date:2025-09-19 => 2026-11-12,price:7443.45 => 7443.45,ref:82558005482 => 82558005482,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(611,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6532 con los siguientes datos: id:6532 => 6532,date:2025-09-19 => 2026-11-12,price:7496.10 => 7496.10,ref:82559735364 => 82559735364,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(612,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6533 con los siguientes datos: id:6533 => 6533,date:2025-09-19 => 2026-11-12,price:7443.50 => 7443.50,ref:82558002885 => 82558002885,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(613,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6534 con los siguientes datos: id:6534 => 6534,date:2025-09-19 => 2026-11-12,price:7443.45 => 7443.45,ref:82555219175 => 82555219175,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(614,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6535 con los siguientes datos: id:6535 => 6535,date:2025-09-19 => 2026-11-12,price:7443.00 => 7443.00,ref:82552882767 => 82552882767,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(615,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6536 con los siguientes datos: id:6536 => 6536,date:2025-09-19 => 2026-11-12,price:7443.45 => 7443.45,ref:82555249885 => 82555249885,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(616,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6537 con los siguientes datos: id:6537 => 6537,date:2025-09-19 => 2026-11-12,price:20.00 => 20.00,ref:82553884184 => 82553884184,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(617,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6538 con los siguientes datos: id:6538 => 6538,date:2025-09-19 => 2026-11-12,price:7443.45 => 7443.45,ref:82557925179 => 82557925179,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(618,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6539 con los siguientes datos: id:6539 => 6539,date:2025-09-19 => 2026-11-12,price:7445.00 => 7445.00,ref:82550003064 => 82550003064,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(619,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6540 con los siguientes datos: id:6540 => 6540,date:2025-09-19 => 2026-11-12,price:7443.45 => 7443.45,ref:82551051654 => 82551051654,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(620,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6541 con los siguientes datos: id:6541 => 6541,date:2025-09-19 => 2026-11-12,price:7444.00 => 7444.00,ref:82552904894 => 82552904894,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(621,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6542 con los siguientes datos: id:6542 => 6542,date:2025-09-19 => 2026-11-12,price:7496.10 => 7496.10,ref:82555352858 => 82555352858,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(622,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6543 con los siguientes datos: id:6543 => 6543,date:2025-09-19 => 2026-11-12,price:7443.45 => 7443.45,ref:84847697068 => 84847697068,description:PAGO MOVIL COMERCIAL => PAGO MOVIL COMERCIAL,remote_payment:NULL => NULL,generation:38 => 38'),(623,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6544 con los siguientes datos: id:6544 => 6544,date:2025-09-19 => 2026-11-12,price:7443.45 => 7443.45,ref:82551011043 => 82551011043,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(624,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6545 con los siguientes datos: id:6545 => 6545,date:2025-09-19 => 2026-11-12,price:7443.45 => 7443.45,ref:84847697132 => 84847697132,description:PAGO MOVIL COMERCIAL => PAGO MOVIL COMERCIAL,remote_payment:NULL => NULL,generation:38 => 38'),(625,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6546 con los siguientes datos: id:6546 => 6546,date:2025-09-22 => 2026-11-12,price:209430.56 => 209430.56,ref:14502002262 => 14502002262,description:CANCELACION RESUMEN DE VENTAS Y RETENCIO => CANCELACION RESUMEN DE VENTAS Y RETENCIO,remote_payment:NULL => NULL,generation:38 => 38'),(626,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6547 con los siguientes datos: id:6547 => 6547,date:2025-09-22 => 2026-11-12,price:7443.45 => 7443.45,ref:82555470830 => 82555470830,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(627,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6548 con los siguientes datos: id:6548 => 6548,date:2025-09-22 => 2026-11-12,price:7443.45 => 7443.45,ref:84847697419 => 84847697419,description:PAGO MOVIL COMERCIAL => PAGO MOVIL COMERCIAL,remote_payment:NULL => NULL,generation:38 => 38'),(628,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6549 con los siguientes datos: id:6549 => 6549,date:2025-09-22 => 2026-11-12,price:7443.45 => 7443.45,ref:82555971560 => 82555971560,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(629,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6550 con los siguientes datos: id:6550 => 6550,date:2025-09-22 => 2026-11-12,price:7443.45 => 7443.45,ref:82552979696 => 82552979696,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(630,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6551 con los siguientes datos: id:6551 => 6551,date:2025-09-22 => 2026-11-12,price:7496.10 => 7496.10,ref:84847697594 => 84847697594,description:PAGO MOVIL COMERCIAL => PAGO MOVIL COMERCIAL,remote_payment:NULL => NULL,generation:38 => 38'),(631,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6552 con los siguientes datos: id:6552 => 6552,date:2025-09-22 => 2026-11-12,price:7443.45 => 7443.45,ref:82555584725 => 82555584725,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(632,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6553 con los siguientes datos: id:6553 => 6553,date:2025-09-22 => 2026-11-12,price:7443.45 => 7443.45,ref:82558010752 => 82558010752,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(633,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6554 con los siguientes datos: id:6554 => 6554,date:2025-09-22 => 2026-11-12,price:7443.45 => 7443.45,ref:82559013831 => 82559013831,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(634,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6555 con los siguientes datos: id:6555 => 6555,date:2025-09-22 => 2026-11-12,price:7443.45 => 7443.45,ref:82558525638 => 82558525638,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(635,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6556 con los siguientes datos: id:6556 => 6556,date:2025-09-22 => 2026-11-12,price:7443.45 => 7443.45,ref:82555658766 => 82555658766,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(636,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6557 con los siguientes datos: id:6557 => 6557,date:2025-09-22 => 2026-11-12,price:7515.00 => 7515.00,ref:82555672178 => 82555672178,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(637,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6558 con los siguientes datos: id:6558 => 6558,date:2025-09-22 => 2026-11-12,price:7443.45 => 7443.45,ref:82551545311 => 82551545311,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(638,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6559 con los siguientes datos: id:6559 => 6559,date:2025-09-22 => 2026-11-12,price:7443.45 => 7443.45,ref:82554053235 => 82554053235,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(639,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6560 con los siguientes datos: id:6560 => 6560,date:2025-09-22 => 2026-11-12,price:7443.45 => 7443.45,ref:82555746068 => 82555746068,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(640,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6561 con los siguientes datos: id:6561 => 6561,date:2025-09-22 => 2026-11-12,price:7444.00 => 7444.00,ref:82552273517 => 82552273517,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(641,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6562 con los siguientes datos: id:6562 => 6562,date:2025-09-22 => 2026-11-12,price:7443.45 => 7443.45,ref:82558833923 => 82558833923,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(642,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6563 con los siguientes datos: id:6563 => 6563,date:2025-09-22 => 2026-11-12,price:7443.45 => 7443.45,ref:84847699043 => 84847699043,description:PAGO MOVIL COMERCIAL => PAGO MOVIL COMERCIAL,remote_payment:NULL => NULL,generation:38 => 38'),(643,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6564 con los siguientes datos: id:6564 => 6564,date:2025-09-22 => 2026-11-12,price:7443.45 => 7443.45,ref:82555824108 => 82555824108,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(644,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6565 con los siguientes datos: id:6565 => 6565,date:2025-09-22 => 2026-11-12,price:7443.45 => 7443.45,ref:82550123723 => 82550123723,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(645,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6566 con los siguientes datos: id:6566 => 6566,date:2025-09-22 => 2026-11-12,price:6616.40 => 6616.40,ref:82555864074 => 82555864074,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(646,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6567 con los siguientes datos: id:6567 => 6567,date:2025-09-22 => 2026-11-12,price:7443.45 => 7443.45,ref:82559008766 => 82559008766,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(647,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6568 con los siguientes datos: id:6568 => 6568,date:2025-09-22 => 2026-11-12,price:7496.10 => 7496.10,ref:84847699532 => 84847699532,description:PAGO MOVIL COMERCIAL => PAGO MOVIL COMERCIAL,remote_payment:NULL => NULL,generation:38 => 38'),(648,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6569 con los siguientes datos: id:6569 => 6569,date:2025-09-22 => 2026-11-12,price:7444.00 => 7444.00,ref:82555890956 => 82555890956,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(649,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6570 con los siguientes datos: id:6570 => 6570,date:2025-09-22 => 2026-11-12,price:7443.45 => 7443.45,ref:82552012458 => 82552012458,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(650,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6571 con los siguientes datos: id:6571 => 6571,date:2025-09-22 => 2026-11-12,price:7443.45 => 7443.45,ref:82559319610 => 82559319610,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(651,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6572 con los siguientes datos: id:6572 => 6572,date:2025-09-22 => 2026-11-12,price:7447.95 => 7447.95,ref:82555942482 => 82555942482,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(652,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6573 con los siguientes datos: id:6573 => 6573,date:2025-09-22 => 2026-11-12,price:7443.45 => 7443.45,ref:82550016009 => 82550016009,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(653,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6574 con los siguientes datos: id:6574 => 6574,date:2025-09-22 => 2026-11-12,price:7443.45 => 7443.45,ref:82555972132 => 82555972132,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(654,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6575 con los siguientes datos: id:6575 => 6575,date:2025-09-22 => 2026-11-12,price:7443.45 => 7443.45,ref:82558000134 => 82558000134,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(655,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6576 con los siguientes datos: id:6576 => 6576,date:2025-09-22 => 2026-11-12,price:7443.45 => 7443.45,ref:82556001278 => 82556001278,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(656,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6577 con los siguientes datos: id:6577 => 6577,date:2025-09-22 => 2026-11-12,price:7444.00 => 7444.00,ref:82559562550 => 82559562550,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(657,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6578 con los siguientes datos: id:6578 => 6578,date:2025-09-22 => 2026-11-12,price:4962.30 => 4962.30,ref:84847700800 => 84847700800,description:PAGO MOVIL COMERCIAL => PAGO MOVIL COMERCIAL,remote_payment:NULL => NULL,generation:38 => 38'),(658,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6579 con los siguientes datos: id:6579 => 6579,date:2025-09-22 => 2026-11-12,price:7497.00 => 7497.00,ref:82554218858 => 82554218858,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(659,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6580 con los siguientes datos: id:6580 => 6580,date:2025-09-22 => 2026-11-12,price:7443.45 => 7443.45,ref:82554224591 => 82554224591,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(660,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6581 con los siguientes datos: id:6581 => 6581,date:2025-09-22 => 2026-11-12,price:1654.10 => 1654.10,ref:84847700932 => 84847700932,description:PAGO MOVIL COMERCIAL => PAGO MOVIL COMERCIAL,remote_payment:NULL => NULL,generation:38 => 38'),(661,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6582 con los siguientes datos: id:6582 => 6582,date:2025-09-22 => 2026-11-12,price:7443.45 => 7443.45,ref:82556007883 => 82556007883,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(662,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6583 con los siguientes datos: id:6583 => 6583,date:2025-09-22 => 2026-11-12,price:7443.45 => 7443.45,ref:82559985481 => 82559985481,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(663,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6584 con los siguientes datos: id:6584 => 6584,date:2025-09-22 => 2026-11-12,price:7443.45 => 7443.45,ref:82550095846 => 82550095846,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(664,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6585 con los siguientes datos: id:6585 => 6585,date:2025-09-22 => 2026-11-12,price:7443.45 => 7443.45,ref:82553312695 => 82553312695,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(665,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6586 con los siguientes datos: id:6586 => 6586,date:2025-09-22 => 2026-11-12,price:6616.40 => 6616.40,ref:82557017869 => 82557017869,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(666,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6587 con los siguientes datos: id:6587 => 6587,date:2025-09-22 => 2026-11-12,price:7443.45 => 7443.45,ref:82550030985 => 82550030985,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(667,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6588 con los siguientes datos: id:6588 => 6588,date:2025-09-22 => 2026-11-12,price:7443.45 => 7443.45,ref:82556425832 => 82556425832,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(668,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6589 con los siguientes datos: id:6589 => 6589,date:2025-09-22 => 2026-11-12,price:7444.00 => 7444.00,ref:82556429500 => 82556429500,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(669,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6590 con los siguientes datos: id:6590 => 6590,date:2025-09-22 => 2026-11-12,price:7443.45 => 7443.45,ref:82556430681 => 82556430681,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(670,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6591 con los siguientes datos: id:6591 => 6591,date:2025-09-22 => 2026-11-12,price:7443.45 => 7443.45,ref:82556432669 => 82556432669,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(671,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6592 con los siguientes datos: id:6592 => 6592,date:2025-09-22 => 2026-11-12,price:3084.43 => 3084.43,ref:82557016365 => 82557016365,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(672,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6593 con los siguientes datos: id:6593 => 6593,date:2025-09-22 => 2026-11-12,price:720.00 => 720.00,ref:82551016366 => 82551016366,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(673,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6594 con los siguientes datos: id:6594 => 6594,date:2025-09-22 => 2026-11-12,price:827.05 => 827.05,ref:82556452670 => 82556452670,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(674,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6595 con los siguientes datos: id:6595 => 6595,date:2025-09-22 => 2026-11-12,price:827.05 => 827.05,ref:82555017873 => 82555017873,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(675,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6596 con los siguientes datos: id:6596 => 6596,date:2025-09-22 => 2026-11-12,price:7443.45 => 7443.45,ref:82556482756 => 82556482756,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(676,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6597 con los siguientes datos: id:6597 => 6597,date:2025-09-22 => 2026-11-12,price:7443.45 => 7443.45,ref:82556498559 => 82556498559,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(677,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6598 con los siguientes datos: id:6598 => 6598,date:2025-09-22 => 2026-11-12,price:7443.45 => 7443.45,ref:82556507597 => 82556507597,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(678,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6599 con los siguientes datos: id:6599 => 6599,date:2025-09-22 => 2026-11-12,price:7443.45 => 7443.45,ref:82556510096 => 82556510096,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(679,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6600 con los siguientes datos: id:6600 => 6600,date:2025-09-22 => 2026-11-12,price:7444.00 => 7444.00,ref:82550837987 => 82550837987,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(680,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6601 con los siguientes datos: id:6601 => 6601,date:2025-09-22 => 2026-11-12,price:7443.45 => 7443.45,ref:82556546971 => 82556546971,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(681,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6602 con los siguientes datos: id:6602 => 6602,date:2025-09-22 => 2026-11-12,price:6616.40 => 6616.40,ref:82550946174 => 82550946174,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(682,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6603 con los siguientes datos: id:6603 => 6603,date:2025-09-22 => 2026-11-12,price:7443.45 => 7443.45,ref:82556581558 => 82556581558,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(683,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6604 con los siguientes datos: id:6604 => 6604,date:2025-09-22 => 2026-11-12,price:827.05 => 827.05,ref:82550959308 => 82550959308,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(684,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6605 con los siguientes datos: id:6605 => 6605,date:2025-09-22 => 2026-11-12,price:7443.45 => 7443.45,ref:84847704142 => 84847704142,description:PAGO MOVIL COMERCIAL => PAGO MOVIL COMERCIAL,remote_payment:NULL => NULL,generation:38 => 38'),(685,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6606 con los siguientes datos: id:6606 => 6606,date:2025-09-22 => 2026-11-12,price:7443.45 => 7443.45,ref:82556033860 => 82556033860,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(686,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6607 con los siguientes datos: id:6607 => 6607,date:2025-09-22 => 2026-11-12,price:8105.09 => 8105.09,ref:84847704317 => 84847704317,description:PAGO MOVIL COMERCIAL => PAGO MOVIL COMERCIAL,remote_payment:NULL => NULL,generation:38 => 38'),(687,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6608 con los siguientes datos: id:6608 => 6608,date:2025-09-22 => 2026-11-12,price:832.92 => 832.92,ref:84847704321 => 84847704321,description:PAGO MOVIL COMERCIAL => PAGO MOVIL COMERCIAL,remote_payment:NULL => NULL,generation:38 => 38'),(688,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6609 con los siguientes datos: id:6609 => 6609,date:2025-09-22 => 2026-11-12,price:8105.09 => 8105.09,ref:84847704349 => 84847704349,description:PAGO MOVIL COMERCIAL => PAGO MOVIL COMERCIAL,remote_payment:NULL => NULL,generation:38 => 38'),(689,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6610 con los siguientes datos: id:6610 => 6610,date:2025-09-22 => 2026-11-12,price:8105.09 => 8105.09,ref:84847704355 => 84847704355,description:PAGO MOVIL COMERCIAL => PAGO MOVIL COMERCIAL,remote_payment:NULL => NULL,generation:38 => 38'),(690,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6611 con los siguientes datos: id:6611 => 6611,date:2025-09-22 => 2026-11-12,price:7443.45 => 7443.45,ref:82556007179 => 82556007179,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(691,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6612 con los siguientes datos: id:6612 => 6612,date:2025-09-22 => 2026-11-12,price:7443.45 => 7443.45,ref:82550858613 => 82550858613,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(692,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6613 con los siguientes datos: id:6613 => 6613,date:2025-09-22 => 2026-11-12,price:7496.10 => 7496.10,ref:82556717700 => 82556717700,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(693,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6614 con los siguientes datos: id:6614 => 6614,date:2025-09-22 => 2026-11-12,price:7443.45 => 7443.45,ref:82555441939 => 82555441939,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(694,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6615 con los siguientes datos: id:6615 => 6615,date:2025-09-22 => 2026-11-12,price:7443.45 => 7443.45,ref:82551093155 => 82551093155,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(695,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6616 con los siguientes datos: id:6616 => 6616,date:2025-09-22 => 2026-11-12,price:7443.45 => 7443.45,ref:82556676091 => 82556676091,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(696,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6617 con los siguientes datos: id:6617 => 6617,date:2025-09-22 => 2026-11-12,price:7443.45 => 7443.45,ref:82551491071 => 82551491071,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(697,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6618 con los siguientes datos: id:6618 => 6618,date:2025-09-22 => 2026-11-12,price:8932.14 => 8932.14,ref:82557192887 => 82557192887,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(698,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6619 con los siguientes datos: id:6619 => 6619,date:2025-09-22 => 2026-11-12,price:7443.45 => 7443.45,ref:82557626247 => 82557626247,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(699,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6620 con los siguientes datos: id:6620 => 6620,date:2025-09-22 => 2026-11-12,price:8995.32 => 8995.32,ref:82558088670 => 82558088670,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(700,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6621 con los siguientes datos: id:6621 => 6621,date:2025-09-22 => 2026-11-12,price:6663.20 => 6663.20,ref:82553104911 => 82553104911,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(701,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6622 con los siguientes datos: id:6622 => 6622,date:2025-09-22 => 2026-11-12,price:7496.10 => 7496.10,ref:82550013065 => 82550013065,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(702,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6623 con los siguientes datos: id:6623 => 6623,date:2025-09-22 => 2026-11-12,price:3331.60 => 3331.60,ref:82558684009 => 82558684009,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(703,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6624 con los siguientes datos: id:6624 => 6624,date:2025-09-22 => 2026-11-12,price:1665.80 => 1665.80,ref:82550291019 => 82550291019,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(704,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6625 con los siguientes datos: id:6625 => 6625,date:2025-09-23 => 2026-11-12,price:66633.33 => 66633.33,ref:14502002265 => 14502002265,description:CANCELACION RESUMEN DE VENTAS Y RETENCIO => CANCELACION RESUMEN DE VENTAS Y RETENCIO,remote_payment:NULL => NULL,generation:38 => 38'),(705,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6626 con los siguientes datos: id:6626 => 6626,date:2025-09-23 => 2026-11-12,price:7578.90 => 7578.90,ref:82559651091 => 82559651091,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(706,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6627 con los siguientes datos: id:6627 => 6627,date:2025-09-23 => 2026-11-12,price:7578.90 => 7578.90,ref:82559833456 => 82559833456,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(707,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6628 con los siguientes datos: id:6628 => 6628,date:2025-09-23 => 2026-11-12,price:9094.68 => 9094.68,ref:82550256459 => 82550256459,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(708,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6629 con los siguientes datos: id:6629 => 6629,date:2025-09-23 => 2026-11-12,price:7578.90 => 7578.90,ref:82551916434 => 82551916434,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(709,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6630 con los siguientes datos: id:6630 => 6630,date:2025-09-23 => 2026-11-12,price:1700.00 => 1700.00,ref:82553002332 => 82553002332,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(710,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6631 con los siguientes datos: id:6631 => 6631,date:2025-09-24 => 2026-11-12,price:29135.94 => 29135.94,ref:14502002266 => 14502002266,description:CANCELACION RESUMEN DE VENTAS Y RETENCIO => CANCELACION RESUMEN DE VENTAS Y RETENCIO,remote_payment:NULL => NULL,generation:38 => 38'),(711,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6632 con los siguientes datos: id:6632 => 6632,date:2025-09-24 => 2026-11-12,price:7649.10 => 7649.10,ref:82551276870 => 82551276870,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(712,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6633 con los siguientes datos: id:6633 => 6633,date:2025-09-24 => 2026-11-12,price:1529.82 => 1529.82,ref:82551278887 => 82551278887,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(713,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6634 con los siguientes datos: id:6634 => 6634,date:2025-09-24 => 2026-11-12,price:7649.10 => 7649.10,ref:82551279759 => 82551279759,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(714,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6635 con los siguientes datos: id:6635 => 6635,date:2025-09-24 => 2026-11-12,price:7649.10 => 7649.10,ref:82550229741 => 82550229741,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(715,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6636 con los siguientes datos: id:6636 => 6636,date:2025-09-25 => 2026-11-12,price:117387.07 => 117387.07,ref:14502002267 => 14502002267,description:CANCELACION RESUMEN DE VENTAS Y RETENCIO => CANCELACION RESUMEN DE VENTAS Y RETENCIO,remote_payment:NULL => NULL,generation:38 => 38'),(716,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6637 con los siguientes datos: id:6637 => 6637,date:2025-09-25 => 2026-11-12,price:9279.90 => 9279.90,ref:82551975944 => 82551975944,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(717,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6638 con los siguientes datos: id:6638 => 6638,date:2025-09-25 => 2026-11-12,price:7733.25 => 7733.25,ref:82553475323 => 82553475323,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(718,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6639 con los siguientes datos: id:6639 => 6639,date:2025-09-26 => 2026-11-12,price:51424.85 => 51424.85,ref:14502002268 => 14502002268,description:CANCELACION RESUMEN DE VENTAS Y RETENCIO => CANCELACION RESUMEN DE VENTAS Y RETENCIO,remote_payment:NULL => NULL,generation:38 => 38'),(719,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6640 con los siguientes datos: id:6640 => 6640,date:2025-09-29 => 2026-11-12,price:96630.52 => 96630.52,ref:14502002269 => 14502002269,description:CANCELACION RESUMEN DE VENTAS Y RETENCIO => CANCELACION RESUMEN DE VENTAS Y RETENCIO,remote_payment:NULL => NULL,generation:38 => 38'),(720,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6641 con los siguientes datos: id:6641 => 6641,date:2025-09-29 => 2026-11-12,price:7818.30 => 7818.30,ref:82555749080 => 82555749080,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(721,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6642 con los siguientes datos: id:6642 => 6642,date:2025-09-29 => 2026-11-12,price:7904.11 => 7904.11,ref:82553810953 => 82553810953,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(722,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6643 con los siguientes datos: id:6643 => 6643,date:2025-09-29 => 2026-11-12,price:1737.40 => 1737.40,ref:82554073176 => 82554073176,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(723,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6644 con los siguientes datos: id:6644 => 6644,date:2025-09-29 => 2026-11-12,price:7817.85 => 7817.85,ref:84847760385 => 84847760385,description:PAGO MOVIL COMERCIAL => PAGO MOVIL COMERCIAL,remote_payment:NULL => NULL,generation:38 => 38'),(724,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6645 con los siguientes datos: id:6645 => 6645,date:2025-09-29 => 2026-11-12,price:8431.20 => 8431.20,ref:82557729632 => 82557729632,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(725,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6646 con los siguientes datos: id:6646 => 6646,date:2025-09-29 => 2026-11-12,price:4392.00 => 4392.00,ref:82557845967 => 82557845967,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(726,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6647 con los siguientes datos: id:6647 => 6647,date:2025-09-29 => 2026-11-12,price:7904.25 => 7904.25,ref:82559001670 => 82559001670,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(727,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6648 con los siguientes datos: id:6648 => 6648,date:2025-09-30 => 2026-11-12,price:58841.78 => 58841.78,ref:14502002272 => 14502002272,description:CANCELACION RESUMEN DE VENTAS Y RETENCIO => CANCELACION RESUMEN DE VENTAS Y RETENCIO,remote_payment:NULL => NULL,generation:38 => 38'),(728,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6649 con los siguientes datos: id:6649 => 6649,date:2025-09-30 => 2026-11-12,price:7992.45 => 7992.45,ref:82557027934 => 82557027934,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(729,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6650 con los siguientes datos: id:6650 => 6650,date:2025-09-30 => 2026-11-12,price:7993.00 => 7993.00,ref:84847777084 => 84847777084,description:PAGO MOVIL COMERCIAL => PAGO MOVIL COMERCIAL,remote_payment:NULL => NULL,generation:38 => 38'),(730,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6651 con los siguientes datos: id:6651 => 6651,date:2025-09-30 => 2026-11-12,price:1776.14 => 1776.14,ref:82559088494 => 82559088494,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(731,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6652 con los siguientes datos: id:6652 => 6652,date:2025-09-30 => 2026-11-12,price:7104.40 => 7104.40,ref:82556009253 => 82556009253,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(732,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6653 con los siguientes datos: id:6653 => 6653,date:2025-09-30 => 2026-11-12,price:1776.10 => 1776.10,ref:82551477394 => 82551477394,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(733,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6654 con los siguientes datos: id:6654 => 6654,date:2025-09-30 => 2026-11-12,price:7992.45 => 7992.45,ref:82550008672 => 82550008672,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(734,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6655 con los siguientes datos: id:6655 => 6655,date:2025-09-30 => 2026-11-12,price:7992.45 => 7992.45,ref:82559215094 => 82559215094,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(735,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6656 con los siguientes datos: id:6656 => 6656,date:2025-09-30 => 2026-11-12,price:2664.15 => 2664.15,ref:82559368195 => 82559368195,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(736,NULL,NULL,'2026-11-12 14:58:40','Una persona ha modificado manualmente un ingreso desconocido de id 6657 con los siguientes datos: id:6657 => 6657,date:2025-09-30 => 2026-11-12,price:7992.45 => 7992.45,ref:82550022730 => 82550022730,description:PAGO MOVIL COMERCIAL INTERBANCARIO => PAGO MOVIL COMERCIAL INTERBANCARIO,remote_payment:NULL => NULL,generation:38 => 38'),(737,'::1',2,'2026-11-12 14:59:04','Actualizó el estado del pago remoto 40 perteneciente al cliente Yánez Mambell Zianya Verónica de cédula: 30353443'),(738,'::1',2,'2026-11-12 14:59:17','Actualizó el estado del pago remoto 40 perteneciente al cliente Yánez Mambell Zianya Verónica cédula: 30353443 al estado: Conciliado por motivo: Su pago ha sido conciliado.'),(739,NULL,NULL,'2026-11-12 15:01:17','Una persona ha modificado manualmente un producto pagado remotamente del carrito de un cliente de id 74 con los siguientes datos:  id:74 => 74, product:1-2026 Mensualidad Febrero con mora => 1-2026 Mensualidad Febrero con mora, price:54.00 => 54.00, period:0 => 49, payment:40 => 40'),(740,NULL,NULL,'2026-11-12 15:01:17','Una persona ha modificado manualmente un producto pagado remotamente del carrito de un cliente de id 73 con los siguientes datos:  id:73 => 73, product:1-2026 Mensualidad Marzo con mora => 1-2026 Mensualidad Marzo con mora, price:54.00 => 54.00, period:0 => 49, payment:39 => 39'),(741,NULL,NULL,'2026-11-12 15:01:17','Una persona ha modificado manualmente un producto pagado remotamente del carrito de un cliente de id 72 con los siguientes datos:  id:72 => 72, product:1-2026 Mensualidad Febrero con mora => 1-2026 Mensualidad Febrero con mora, price:54.00 => 54.00, period:0 => 49, payment:39 => 39'),(742,NULL,NULL,'2026-11-12 15:01:28','Una persona ha modificado manualmente un producto pagado remotamente del carrito de un cliente de id 74 con los siguientes datos:  id:74 => 74, product:1-2026 Mensualidad Febrero con mora => 1-2026 Mensualidad Febrero con mora, price:54.00 => 54.00, period:49 => 48, payment:40 => 40'),(743,NULL,NULL,'2026-11-12 15:01:28','Una persona ha modificado manualmente un producto pagado remotamente del carrito de un cliente de id 73 con los siguientes datos:  id:73 => 73, product:1-2026 Mensualidad Marzo con mora => 1-2026 Mensualidad Marzo con mora, price:54.00 => 54.00, period:49 => 48, payment:39 => 39'),(744,NULL,NULL,'2026-11-12 15:01:28','Una persona ha modificado manualmente un producto pagado remotamente del carrito de un cliente de id 72 con los siguientes datos:  id:72 => 72, product:1-2026 Mensualidad Febrero con mora => 1-2026 Mensualidad Febrero con mora, price:54.00 => 54.00, period:49 => 48, payment:39 => 39'),(745,'::1',2,'2026-11-12 15:15:24','Creó la factura Nº 9, Numero de control: 9. Al cliente Zianya Verónica Yánez Mambell de cédula 30353443'),(746,'::1',2,'2026-11-12 15:16:17','Cerró sesión'),(747,'::1',NULL,'2026-11-12 15:16:24','ZIANYA YáNEZ ha ingresado al sistema'),(748,'::1',NULL,'2026-11-12 15:27:13','ZIANYA YáNEZ cerró sesión'),(749,'::1',2,'2026-11-12 15:27:16','Ha ingresado al sistema'),(750,'::1',2,'2026-11-12 15:28:31','Cerró sesión'),(751,'::1',NULL,'2026-11-12 15:28:33','ZIANYA YáNEZ ha ingresado al sistema'),(752,'::1',NULL,'2026-11-12 15:28:43','ZIANYA YáNEZ cerró sesión'),(753,'::1',2,'2026-11-12 15:28:47','Ha ingresado al sistema'),(754,'::1',2,'2026-11-12 15:28:57','Cerró sesión'),(755,'::1',NULL,'2026-11-12 15:28:59','JOSE ANZOLA ha ingresado al sistema'),(756,'::1',NULL,'2026-11-12 15:30:10','JOSE ANZOLA cerró sesión'),(757,'::1',2,'2026-11-12 15:30:14','Ha ingresado al sistema'),(758,NULL,NULL,'2026-11-12 15:38:22','Una persona ha modificado manualmente un cliente de id 1 con los siguientes datos:  id:1 => 1, cedula:29762740 => 29762740, names:Mayerlin Paola => Mayerlin Paola, surnames:Fernández Castillo => Fernández Castillo, address:Cerritos blanco vereda 22 entre calles 3 y 4 casa 48 Municipio Iribarren parroquia Ana Soto estado Lara => Cerritos blanco vereda 22 entre calles 3 y 4 casa 48 Municipio Iribarren parroquia Ana Soto estado Lara, phone:4120517774 => 4120517774, is_student:1 => 1, created_at:2026-10-26 08:04:18 => 2026-10-26 08:04:18'),(759,NULL,NULL,'2026-11-12 15:38:22','Una persona ha modificado manualmente un cliente de id 2 con los siguientes datos:  id:2 => 2, cedula:32825093 => 32825093, names:Mishell Alexandra => Mishell Alexandra, surnames:Arroyo Rodríguez => Arroyo Rodríguez, address:Comunidad el trompillo parte baja calle mirador con calle negro primero casa S/N Municipio Iribarren Parroquia Unión estado Lara => Comunidad el trompillo parte baja calle mirador con calle negro primero casa S/N Municipio Iribarren Parroquia Unión estado Lara, phone:4245183585 => 4245183585, is_student:1 => 1, created_at:2026-10-27 15:39:38 => 2026-10-27 15:39:38'),(760,NULL,NULL,'2026-11-12 15:38:22','Una persona ha modificado manualmente un cliente de id 3 con los siguientes datos:  id:3 => 3, cedula:32552376 => 32552376, names:Santiago Alejandro => Santiago Alejandro, surnames:Puerta Añez => Puerta Añez, address:Final de la calle 21 con Av Ribereña casa ) municipio Iribarren Parroquia Catedral estado Lara => Final de la calle 21 con Av Ribereña casa ) municipio Iribarren Parroquia Catedral estado Lara, phone:4246209607 => 4246209607, is_student:1 => 1, created_at:2026-10-27 15:43:11 => 2026-10-27 15:43:11'),(761,NULL,NULL,'2026-11-12 15:38:22','Una persona ha modificado manualmente un cliente de id 4 con los siguientes datos:  id:4 => 4, cedula:32431963 => 32431963, names:Diego  => Diego , surnames:Sanoja Boves => Sanoja Boves, address:Urb. las mercedes casa 16-11 Cabudare, Palavecino. => Urb. las mercedes casa 16-11 Cabudare, Palavecino., phone:04129241753 => 04129241753, is_student:1 => 1, created_at:2026-10-28 15:00:35 => 2026-10-28 15:00:35'),(762,NULL,NULL,'2026-11-12 15:38:22','Una persona ha modificado manualmente un cliente de id 5 con los siguientes datos:  id:5 => 5, cedula:29944926 => 29944926, names:Josniell Alejandro => Josniell Alejandro, surnames:Ambrocio Sánchez => Ambrocio Sánchez, address:Terraza La ensenada Conjunto 1 casa 1A 71 Municipio Peña Parroquia San Andrés Estado Yaracuy => Terraza La ensenada Conjunto 1 casa 1A 71 Municipio Peña Parroquia San Andrés Estado Yaracuy, phone:4145098641 => 4145098641, is_student:1 => 1, created_at:2026-10-28 15:28:16 => 2026-10-28 15:28:16'),(763,NULL,NULL,'2026-11-12 15:38:22','Una persona ha modificado manualmente un cliente de id 6 con los siguientes datos:  id:6 => 6, cedula:32714884 => 32714884, names:Paola Valentina => Paola Valentina, surnames:Escobar Soteldo => Escobar Soteldo, address:Calle 8 entre av 2 y 3 n de casa 2-81 Cocorote Yaracuy  => Calle 8 entre av 2 y 3 n de casa 2-81 Cocorote Yaracuy , phone:04226880109 => 04226880109, is_student:1 => 1, created_at:2026-10-28 15:31:26 => 2026-10-28 15:31:26'),(764,NULL,NULL,'2026-11-12 15:38:22','Una persona ha modificado manualmente un cliente de id 7 con los siguientes datos:  id:7 => 7, cedula:28019228 => 28019228, names:GABRIEL ALBERTO => GABRIEL ALBERTO, surnames:SILVA MONTILLA => SILVA MONTILLA, address:carrera 17 entre calles 45 y 46 #45-29 => carrera 17 entre calles 45 y 46 #45-29, phone:4163567008 => 4163567008, is_student:1 => 1, created_at:2026-11-04 09:45:28 => 2026-11-04 09:45:28'),(765,NULL,NULL,'2026-11-12 15:38:22','Una persona ha modificado manualmente un cliente de id 8 con los siguientes datos:  id:8 => 8, cedula:30880745 => 30880745, names:Brayan Daniel => Brayan Daniel, surnames:Pérez Freitez => Pérez Freitez, address:Comunidad La peña sector I casa 98 Municipio Iribarren Parroquia Unión Estado Lara => Comunidad La peña sector I casa 98 Municipio Iribarren Parroquia Unión Estado Lara, phone:414571265 => 414571265, is_student:1 => 1, created_at:2026-11-04 09:55:20 => 2026-11-04 09:55:20'),(766,NULL,NULL,'2026-11-12 15:38:22','Una persona ha modificado manualmente un cliente de id 9 con los siguientes datos:  id:9 => 9, cedula:31271779 => 31271779, names:Víctor Jesús => Víctor Jesús, surnames:Molina Cordero => Molina Cordero, address:Calle 53 entre carreras 16 y 17 casa 16-42 Municipio Iribarren Parroquia Concepción Estado Lara => Calle 53 entre carreras 16 y 17 casa 16-42 Municipio Iribarren Parroquia Concepción Estado Lara, phone:4145099368 => 4145099368, is_student:1 => 1, created_at:2026-11-04 11:36:57 => 2026-11-04 11:36:57'),(767,NULL,NULL,'2026-11-12 15:38:22','Una persona ha modificado manualmente un cliente de id 10 con los siguientes datos:  id:10 => 10, cedula:32667657 => 32667657, names:Leonardo José => Leonardo José, surnames:Romero Cañizales => Romero Cañizales, address:Residencia las doñas. Piso 2 aprto. 2.8 Av Florencio Jiménez. Iribarren  => Residencia las doñas. Piso 2 aprto. 2.8 Av Florencio Jiménez. Iribarren , phone:04127613883 => 04127613883, is_student:1 => 1, created_at:2026-11-04 14:19:50 => 2026-11-04 14:19:50'),(768,NULL,NULL,'2026-11-12 15:38:22','Una persona ha modificado manualmente un cliente de id 11 con los siguientes datos:  id:11 => 11, cedula:28720333 => 28720333, names:José David => José David, surnames:Anzola Alvarez => Anzola Alvarez, address:Urb. la Puerta, calle 7 sur Cabudare => Urb. la Puerta, calle 7 sur Cabudare, phone:04149507880 => 04149507880, is_student:1 => 1, created_at:2026-11-05 11:20:08 => 2026-11-05 11:20:08'),(769,NULL,NULL,'2026-11-12 15:38:22','Una persona ha modificado manualmente un cliente de id 13 con los siguientes datos:  id:13 => 13, cedula:30353443 => 30353443, names:Zianya Verónica => Zianya Verónica, surnames:Yánez Mambell => Yánez Mambell, address:Ruiz Pineda 1 con vereda 7 callejón 1A parroquia Ana Soto municipio Iribarren estado Lara => Ruiz Pineda 1 con vereda 7 callejón 1A parroquia Ana Soto municipio Iribarren estado Lara, phone:04128497367 => 04128497367, is_student:1 => 1, created_at:2026-11-09 10:59:10 => 2026-11-09 10:59:10'),(770,'::1',2,'2026-11-12 15:44:08','Actualizó el cliente Brayan Daniel Pérez Freitez'),(771,'::1',2,'2026-11-12 15:44:12','Actualizó el cliente Brayan Daniel Pérez Freitez'),(772,'::1',2,'2026-11-12 15:46:07','Actualizó el cliente Brayan Daniel Pérez Freitez. A la cédula 30880745. A la letra de cédula E'),(773,'::1',2,'2026-11-12 15:46:11','Actualizó el cliente Brayan Daniel Pérez Freitez. A la cédula 30880745. A la letra de cédula V'),(774,'::1',2,'2026-11-12 15:46:32','Cerró sesión'),(775,'::1',2,'2026-11-13 15:14:41','Ha ingresado al sistema'),(776,'::1',2,'2026-11-13 15:14:53','Atualizó la tasa del Dólar con un valor de 911.6243 para la fecha 13/11/2026'),(777,'::1',2,'2026-11-13 15:36:24','Cerró sesión'),(778,'::1',NULL,'2026-11-13 15:37:49','JESUS ANGULO ha ingresado al sistema'),(779,NULL,NULL,'2026-11-13 15:42:18','Una persona ha modificado manualmente un cliente de id 14 con los siguientes datos:  id:14 => 14, cedula:28113673 => 28113673, names:JESUS ANTONIO => JESUS ANTONIO, surnames:ANGULO  OLIVEROS => ANGULO  OLIVEROS, address:CUJI TAMACA SEGUNDA AVENIDA EL TRAPICHE, SECTOR LAS ACASIAS CON CALLE LOS ABUELOS => CUJI TAMACA SEGUNDA AVENIDA EL TRAPICHE, SECTOR LAS ACASIAS CON CALLE LOS ABUELOS, phone:412-5671732 => 412-5671732, is_student:1 => 1, created_at:2026-11-13 15:36:27 => 2026-11-13 15:36:27'),(780,'::1',2,'2026-11-13 15:50:07','Ha ingresado al sistema'),(781,'::1',2,'2026-11-13 15:50:17','Ha ingresado al sistema'),(782,'::1',2,'2026-11-13 15:50:20','Cerró sesión'),(783,'::1',NULL,'2026-11-13 15:50:55','RAFAEL JIMENEZ ha ingresado al sistema'),(784,'::1',2,'2026-11-16 15:16:49','Ha ingresado al sistema'),(785,'::1',2,'2026-11-16 15:17:03','Atualizó la tasa del Dólar con un valor de 914.0218 para la fecha 14/11/2026'),(786,'::1',NULL,'2026-11-23 09:06:58','JESUS PERAZA ha ingresado al sistema'),(787,'::1',NULL,'2026-11-23 09:17:43','FABIAN DA ha ingresado al sistema'),(788,'::1',NULL,'2026-11-23 09:17:48','FABIAN DA cerró sesión'),(789,'::1',2,'2026-11-23 09:17:53','Ha ingresado al sistema'),(790,'::1',2,'2026-11-23 09:18:07','Atualizó la tasa del Dólar con un valor de 919.8227 para la fecha 21/11/2026'),(791,'::1',2,'2026-11-23 09:19:15','Cerró sesión'),(792,'::1',NULL,'2026-11-23 09:19:22','KEYBERT RIVERO ha ingresado al sistema'),(793,'::1',NULL,'2026-11-23 09:42:20','KEYBERT RIVERO cerró sesión'),(794,'::1',2,'2026-11-23 09:42:24','Ha ingresado al sistema'),(795,'::1',2,'2026-11-23 10:14:53','Ha ingresado al sistema'),(796,NULL,NULL,'2026-11-23 11:36:24','Una persona ha agregado manualmente una variable global  con los siguientes datos:  id:7, name:Numero de nota de credito'),(797,NULL,NULL,'2026-11-23 11:36:24','Una persona ha modificado manualmente una variable global de id 6 con los siguientes datos:  id:6 => 6, name:Numero de factura => Numero de factura'),(798,NULL,NULL,'2026-11-23 11:36:24','Una persona ha modificado manualmente una variable global de id 5 con los siguientes datos:  id:5 => 5, name:Numero de control => Numero de control'),(799,NULL,NULL,'2026-11-23 11:36:43','Una persona ha agregado manualmente un historial de variable global  con los siguientes datos:  id:21, global_var:7, value:1.00, current:1, created_at:2026-11-23 11:36:43'),(800,NULL,NULL,'2026-11-23 11:59:01','Una persona ha modificado manualmente una factura de id 10 con los siguientes datos:  id:10 => 10, invoice_number:9 => 9, control_number:9 => 9, account:11 => 11, observation:NULL => NULL, active:1 => 1, period:49 => 49, created_at:2026-11-12 15:15:24 => 2026-11-12 15:15:24, rate_date:2026-11-12 => 2026-11-12'),(801,NULL,NULL,'2026-11-23 11:59:28','Una persona ha modificado manualmente una factura de id 10 con los siguientes datos:  id:10 => 10, invoice_number:9 => 9, control_number:9 => 9, account:11 => 11, observation:NULL => NULL, active:1 => 1, period:49 => 49, created_at:2026-11-12 15:15:24 => 2026-11-12 15:15:24, rate_date:2026-11-12 => 2026-11-12'),(802,'::1',2,'2026-11-23 11:59:34','Creó la nota de crédito para la factura de número 9'),(803,NULL,NULL,'2026-11-23 11:59:47','Una persona ha modificado manualmente una factura de id 10 con los siguientes datos:  id:10 => 10, invoice_number:9 => 9, control_number:9 => 9, account:11 => 11, observation:NULL => NULL, active:1 => 1, period:49 => 49, created_at:2026-11-12 15:15:24 => 2026-11-12 15:15:24, rate_date:2026-11-12 => 2026-11-12'),(804,'::1',2,'2026-11-23 12:00:00','Creó la nota de crédito para la factura de número 9'),(805,'::1',2,'2026-11-23 14:04:06','Ha ingresado al sistema'),(806,'::1',2,'2026-11-23 15:09:40','Ha ingresado al sistema'),(807,'::1',2,'2026-11-24 11:11:00','Ha ingresado al sistema'),(808,'::1',2,'2026-11-24 11:11:16','Atualizó la tasa del Dólar con un valor de 919.8227 para la fecha 24/11/2026'),(809,'::1',2,'2026-11-24 11:55:08','Ha ingresado al sistema'),(810,'::1',2,'2026-11-24 13:31:03','Ha ingresado al sistema'),(811,NULL,NULL,'2026-11-24 13:54:46','Una persona ha modificado manualmente una variable global de id 5 con los siguientes datos:  id:5 => 5, name:Numero de control => Numero de control'),(812,NULL,NULL,'2026-11-24 15:25:51','Una persona ha modificado manualmente una factura de id 4 con los siguientes datos:  id:4 => 4, invoice_number:3 => 3, control_number:3 => 3, account:4 => 4, observation:NULL => NULL, active:1 => 1, period:49 => 49, created_at:2026-10-28 15:01:17 => 2026-10-28 15:01:17, rate_date:2026-10-28 => 2026-11-24'),(813,NULL,NULL,'2026-11-24 15:26:17','Una persona ha modificado manualmente una factura de id 4 con los siguientes datos:  id:4 => 4, invoice_number:3 => 3, control_number:3 => 3, account:4 => 4, observation:NULL => NULL, active:1 => 1, period:49 => 49, created_at:2026-10-28 15:01:17 => 2026-11-24 15:01:17, rate_date:2026-11-24 => 2026-11-24'),(814,'::1',2,'2026-11-24 15:26:40','Anuló la factura de número 3 por motivo: Mucha plata'),(815,'::1',2,'2026-11-25 08:12:22','Ha ingresado al sistema'),(816,'::1',2,'2026-11-25 08:13:18','Atualizó la tasa del Dólar con un valor de 922.5637 para la fecha 25/11/2026'),(817,'::1',2,'2026-11-25 09:29:28','Creó la factura Nº 10, Numero de control: 14. Al cliente Zianya Verónica Yánez Mambell de cédula 30353443'),(818,'::1',2,'2026-11-25 09:30:42','Creó la factura Nº 11, Numero de control: 15. Al cliente Zianya Verónica Yánez Mambell de cédula 30353443'),(819,'::1',2,'2026-11-25 09:31:21','Creó la factura Nº 12, Numero de control: 16. Al cliente Zianya Verónica Yánez Mambell de cédula 30353443'),(820,'::1',2,'2026-11-25 09:32:07','Creó la factura Nº 13, Numero de control: 17. Al cliente Zianya Verónica Yánez Mambell de cédula 30353443'),(821,'::1',2,'2026-11-25 10:47:23','Ha ingresado al sistema'),(822,'::1',2,'2026-11-25 10:48:31','Anuló la factura de número 11 por motivo: Porque si'),(823,'::1',2,'2026-11-25 10:50:19','Creó la factura Nº 14, Numero de control: 18. Al cliente Zianya Verónica Yánez Mambell de cédula 30353443'),(824,NULL,NULL,'2026-11-25 14:31:26','Una persona ha agregado manualmente un rol con los siguientes datos:  id:6, name:Administrador, created_at:2026-11-25 14:31:26'),(825,'::1',2,'2026-11-25 14:37:51','Ha ingresado al sistema'),(826,'::1',2,'2026-11-25 14:37:56','Cerró sesión'),(827,NULL,NULL,'2026-11-25 14:38:07','Una persona ha modificado manualmente un administrador de id 2 con los siguientes datos:  id:2 => 2, name:Gabrielito => Gabrielito, cedula:28019228 => 28019228, role:1 => 6, active:0 => 0, created_at:2025-10-17 14:52:24 => 2025-10-17 14:52:24'),(828,'::1',2,'2026-11-25 14:38:14','Ha ingresado al sistema'),(829,'::1',2,'2026-11-25 14:38:40','Ha ingresado al sistema'),(830,NULL,NULL,'2026-11-25 15:42:18','Una persona ha modificado manualmente un administrador de id 3 con los siguientes datos:  id:3 => 3, name:José Navas => José Navas, cedula:12020454 => 12020454, role:3 => 1, active:1 => 1, created_at:2026-01-23 11:38:09 => 2026-01-23 11:38:09'),(831,NULL,NULL,'2026-11-25 15:44:13','Una persona ha borrado manualmente un rol con los siguientes datos:  id:3, name:Tecnologia, created_at:2025-07-23 09:30:19'),(832,'::1',2,'2026-11-25 15:55:10','Cerró sesión'),(833,'::1',2,'2026-11-25 15:55:14','Ha ingresado al sistema'),(834,'::1',2,'2026-11-25 15:55:56','Cerró sesión'),(835,'::1',2,'2026-11-25 15:55:59','Ha ingresado al sistema'),(836,'::1',2,'2026-11-25 15:56:08','Cerró sesión'),(837,'::1',2,'2026-11-25 15:57:24','Ha ingresado al sistema'),(838,'::1',2,'2026-11-25 15:57:33','Cerró sesión'),(839,NULL,NULL,'2026-11-25 15:57:44','Una persona ha modificado manualmente un administrador de id 2 con los siguientes datos:  id:2 => 2, name:Gabrielito => Gabrielito, cedula:28019228 => 28019228, role:6 => 6, active:0 => 1, created_at:2025-10-17 14:52:24 => 2025-10-17 14:52:24'),(840,'::1',2,'2026-11-25 15:57:49','Ha ingresado al sistema'),(841,'::1',2,'2026-11-26 07:50:08','Ha ingresado al sistema'),(842,'::1',2,'2026-11-26 08:04:06','Modificó al admin José Navas. Al estado activo Si'),(843,'::1',2,'2026-11-26 08:05:21','Modificó al admin José Navas. Al estado activo Si'),(844,'::1',2,'2026-11-26 08:05:24','Cerró sesión'),(845,'::1',3,'2026-11-26 08:05:31','Ha ingresado al sistema'),(846,'::1',3,'2026-11-26 08:05:42','Atualizó la tasa del Dólar con un valor de 924.3534 para la fecha 26/11/2026'),(847,NULL,NULL,'2026-11-26 08:12:07','Una persona ha modificado manualmente un administrador de id 3 con los siguientes datos:  id:3 => 3, name:José Navas => José Navas, cedula:12020454 => 12020454, role:1 => 1, active:1 => 1, created_at:2026-01-23 11:38:09 => 2026-01-23 11:38:09'),(848,'::1',3,'2026-11-26 08:12:14','Creó la nota de crédito para la factura de número 5'),(849,'::1',3,'2026-11-26 08:27:41','Intentó crear una nota de crédito sin autorización'),(850,'::1',3,'2026-11-26 08:32:21','Ha ingresado al sistema'),(851,'::1',3,'2026-11-26 08:39:13','Creó la factura Nº 15, Numero de control: 20. Al cliente Annerys Gabriela Naranjo Zozzaro de cédula 31766434'),(852,'::1',3,'2026-11-26 08:40:12','Anuló la factura de número 15 por motivo: No puedo'),(853,'::1',3,'2026-11-26 08:42:51','Creó la factura Nº 16, Numero de control: 21. Al cliente Annerys Gabriela Naranjo Zozzaro de cédula 31766434'),(854,'::1',3,'2026-11-26 08:43:13','Intentó crear una nota de crédito sin autorización'),(855,'::1',3,'2026-11-26 08:59:05','Cerró sesión'),(856,'::1',2,'2026-11-26 08:59:09','Ha ingresado al sistema'),(857,'::1',3,'2026-11-26 09:49:24','Ha ingresado al sistema'),(858,'::1',3,'2026-11-26 09:49:29','Cerró sesión'),(859,'::1',2,'2026-11-26 09:49:32','Ha ingresado al sistema'),(860,'::1',2,'2026-11-26 10:17:45','Actualizó el rango de meses del periodo 2-2026. Al mes de fin 11'),(861,'::1',2,'2026-11-26 10:18:01','Actualizó el rango de meses del periodo 2-2026. Al mes de inicio 7'),(862,'::1',2,'2026-11-26 11:17:37','Ha ingresado al sistema'),(863,'::1',2,'2026-11-26 11:27:44','Actualizó el rango de meses del periodo 2-2026No'),(864,'::1',2,'2026-11-26 11:27:47','Actualizó el rango de meses del periodo 2-2026No'),(865,'::1',2,'2026-11-26 11:27:50','Actualizó el rango de meses del periodo 2-2026No'),(866,'::1',2,'2026-11-26 12:11:42','Ha ingresado al sistema'),(867,'::1',2,'2026-11-26 14:16:50','Ha ingresado al sistema'),(868,'::1',2,'2026-11-26 14:19:19','Actualizó el rango de meses del periodo 2-2026No'),(869,'::1',2,'2026-11-26 14:19:39','Actualizó el rango de meses del periodo 2-2026No'),(870,'::1',2,'2026-11-27 09:01:27','Ha ingresado al sistema'),(871,'::1',2,'2026-11-27 09:01:41','Atualizó la tasa del Dólar con un valor de 926.3592 para la fecha 27/11/2026'),(872,'::1',NULL,'2026-11-27 10:51:38','Intento de inicio de sesión fallido para el usuario GABRIEL ALBERTO SILVA MONTILLA'),(873,'::1',2,'2026-11-27 10:51:43','Ha ingresado al sistema'),(874,'::1',2,'2026-11-27 14:11:04','Ha ingresado al sistema'),(875,'::1',2,'2026-11-27 15:22:48','Ha ingresado al sistema'),(876,'::1',2,'2026-11-27 15:41:03','Creo el absolución del estudiante Angelina Nicol Ciliberti Meléndez de cédula: V32722365. Y los siguientes conceptos: FOC, 1, 2'),(877,'::1',2,'2026-11-27 15:41:26','Creo el absolución del estudiante Angelina Nicol Ciliberti Meléndez de cédula: V32722365. Y los siguientes conceptos: FOC, 1, 2'),(878,'::1',2,'2026-11-30 14:01:03','Ha ingresado al sistema'),(879,'::1',2,'2026-11-30 14:01:07','Cerró sesión'),(880,'::1',2,'2026-12-01 08:29:03','Ha ingresado al sistema'),(881,'::1',2,'2026-12-01 08:39:58','Atualizó la tasa del Dólar con un valor de 930.0032 para la fecha 01/12/2026'),(882,'::1',2,'2026-12-01 08:48:03','Actualizó la absolución del estudiante   de cédula: V32722365. Al periodo 2-2026. Añadió o removió los siguientes conceptos: +12, '),(883,'::1',2,'2026-12-01 08:48:27','Actualizó la absolución del estudiante   de cédula: V32722365. Al periodo 2-2026. Añadió o removió los siguientes conceptos: +6, +7, +8, +9, -FOC, -1, -2, -12, '),(884,'::1',2,'2026-12-01 09:37:03','Actualizó la absolución del estudiante   de cédula: V32722365. Al periodo 2-2026. Añadió o removió los siguientes conceptos: +FOC, '),(885,'::1',NULL,'2026-12-01 10:36:50','DANIEL RODRìGUEZ ha ingresado al sistema'),(886,'::1',2,'2026-12-01 10:37:21','Ha ingresado al sistema'),(887,'::1',NULL,'2026-12-01 11:20:38','DANIEL RODRìGUEZ ha ingresado al sistema'),(888,'::1',2,'2026-12-01 11:20:44','Ha ingresado al sistema'),(889,'::1',2,'2026-12-01 11:40:03','Creo el absolución del estudiante Daniel José Rodrìguez Sira de cédula: V31297396. Y los siguientes conceptos: FOC'),(890,'::1',2,'2026-12-01 11:41:55','Actualizó la absolución del estudiante   de cédula: V31297396. Al periodo 2-2024. Añadió o removió los siguientes conceptos: +1, +2, +10, +11, +12, '),(891,'::1',NULL,'2026-12-01 12:11:38','DANIEL RODRìGUEZ ha ingresado al sistema'),(892,NULL,NULL,'2026-12-01 12:55:38','Una persona ha modificado manualmente un producto de id 1 con los siguientes datos:  id:1 => 1, name:Mensualidad => Mensualidad, active:1 => 1, created_at:2025-07-23 10:37:23 => 2025-07-23 10:37:23'),(893,NULL,NULL,'2026-12-01 12:55:38','Una persona ha modificado manualmente un producto de id 2 con los siguientes datos:  id:2 => 2, name:Cinta => Cinta, active:1 => 1, created_at:2025-07-23 10:37:45 => 2025-07-23 10:37:45'),(894,NULL,NULL,'2026-12-01 12:55:38','Una persona ha modificado manualmente un producto de id 3 con los siguientes datos:  id:3 => 3, name:FOC => FOC, active:1 => 1, created_at:2025-07-23 10:38:00 => 2025-07-23 10:38:00'),(895,NULL,NULL,'2026-12-01 12:55:38','Una persona ha modificado manualmente un producto de id 4 con los siguientes datos:  id:4 => 4, name:Diferencia Mensualidad => Diferencia Mensualidad, active:1 => 1, created_at:2025-09-05 10:21:54 => 2025-09-05 10:21:54'),(896,NULL,NULL,'2026-12-01 12:55:38','Una persona ha modificado manualmente un producto de id 5 con los siguientes datos:  id:5 => 5, name:Saldo Mensualidad => Saldo Mensualidad, active:1 => 1, created_at:2025-09-05 15:09:16 => 2025-09-05 15:09:16'),(897,NULL,NULL,'2026-12-01 12:55:38','Una persona ha modificado manualmente un producto de id 6 con los siguientes datos:  id:6 => 6, name:Abono Mensualidad => Abono Mensualidad, active:1 => 1, created_at:2025-09-05 15:10:15 => 2025-09-05 15:10:15'),(898,'::1',2,'2026-12-01 15:16:37','Ha ingresado al sistema'),(899,'::1',2,'2026-12-01 15:33:43','Creo la categoría Pepe'),(900,'::1',2,'2026-12-02 08:08:09','Ha ingresado al sistema'),(901,'::1',2,'2026-12-02 08:08:23','Atualizó la tasa del Dólar con un valor de 932.0864 para la fecha 02/12/2026'),(902,'::1',2,'2026-12-02 08:08:37','Actualizó el producto Abono Mensualidad. Al estado activo Si. Al precio 0.00'),(903,'::1',2,'2026-12-02 08:08:40','Actualizó el producto Abono Mensualidad. Al estado activo Si. Al precio 0.00'),(904,'::1',2,'2026-12-02 09:08:40','Borró el producto Cinta'),(905,'::1',2,'2026-12-02 09:09:09','Creo el producto Cinta con el precio 3'),(906,'::1',2,'2026-12-02 10:11:44','Actualizó el producto Cinta. Al estado activo Si. Al precio 3.00'),(907,'::1',2,'2026-12-02 10:13:56','Borró la categoría de producto Pepe'),(908,'::1',NULL,'2026-12-02 10:14:22','Intento de inicio de sesión fallido para el usuario Annerys Gabriela Naranjo Zozzaro'),(909,'::1',NULL,'2026-12-02 10:14:30','ZIANYA YáNEZ ha ingresado al sistema'),(910,'::1',NULL,'2026-12-02 10:24:34','ZIANYA YáNEZ ha ingresado al sistema'),(911,'::1',2,'2026-12-02 11:27:18','Ha ingresado al sistema'),(912,'::1',2,'2026-12-03 08:01:31','Ha ingresado al sistema'),(913,'::1',2,'2026-12-03 08:01:43','Atualizó la tasa del Dólar con un valor de 934.2954 para la fecha 03/12/2026'),(914,'::1',2,'2026-12-03 08:01:54','Cerró sesión'),(915,'::1',NULL,'2026-12-03 08:02:04','Intento de inicio de sesión fallido para el usuario Luis Alfonso González Torrealba'),(916,'::1',NULL,'2026-12-03 08:02:08','Intento de inicio de sesión fallido para el usuario Lorena Alexandra Carucí Seijas'),(917,'::1',NULL,'2026-12-03 08:02:11','Intento de inicio de sesión fallido para el usuario Jesús Enrique Mendoza Mendoza'),(918,'::1',NULL,'2026-12-03 08:02:14','Intento de inicio de sesión fallido para el usuario Francesco Josué Rinaldi Colombo'),(919,'::1',NULL,'2026-12-03 08:02:17','Intento de inicio de sesión fallido para el usuario Jefferson Alejandro Partidas Dugarte'),(920,'::1',NULL,'2026-12-03 08:02:21','Intento de inicio de sesión fallido para el usuario Mayerlin Paola Fernández Castillo'),(921,'::1',NULL,'2026-12-03 08:02:29','Intento de inicio de sesión fallido para el usuario Angelina Nicol Ciliberti Meléndez'),(922,'::1',NULL,'2026-12-03 08:02:34','Intento de inicio de sesión fallido para el usuario Santiago Alejandro Puerta Añez'),(923,'::1',NULL,'2026-12-03 08:02:38','Intento de inicio de sesión fallido para el usuario Paola Valentina Escobar Soteldo'),(924,'::1',NULL,'2026-12-03 08:02:42','LEONARDO ROMERO ha ingresado al sistema'),(925,'::1',NULL,'2026-12-03 09:59:22','LEONARDO ROMERO ha ingresado al sistema'),(926,'::1',NULL,'2026-12-03 10:43:00','LEONARDO ROMERO ha ingresado al sistema'),(927,'::1',NULL,'2026-12-03 14:04:57','LEONARDO ROMERO ha ingresado al sistema'),(928,'::1',NULL,'2026-12-03 14:39:51','LEONARDO ROMERO ha ingresado al sistema'),(929,'::1',2,'2026-12-04 08:07:26','Ha ingresado al sistema'),(930,'::1',2,'2026-12-04 08:07:37','Atualizó la tasa del Dólar con un valor de 935.4819 para la fecha 04/12/2026'),(931,'::1',2,'2026-12-04 08:07:43','Cerró sesión'),(932,'::1',NULL,'2026-12-04 08:07:55','LEONARDO ROMERO ha ingresado al sistema'),(933,'::1',2,'2026-12-04 09:28:46','Ha ingresado al sistema'),(934,'::1',NULL,'2026-12-04 10:31:09','LEONARDO ROMERO ha ingresado al sistema'),(935,'::1',NULL,'2026-12-04 11:32:49','LEONARDO ROMERO ha ingresado al sistema'),(936,'::1',NULL,'2026-12-04 13:22:20','LEONARDO ROMERO ha ingresado al sistema'),(937,'::1',2,'2026-12-07 07:39:49','Ha ingresado al sistema'),(938,'::1',2,'2026-12-07 07:40:05','Atualizó la tasa del Dólar con un valor de 936.3518 para la fecha 05/12/2026'),(939,'::1',2,'2026-12-07 08:34:20','Ha ingresado al sistema'),(940,'::1',2,'2026-12-08 07:45:52','Ha ingresado al sistema'),(941,'::1',2,'2026-12-08 07:46:03','Atualizó la tasa del Dólar con un valor de 936.9604 para la fecha 08/12/2026'),(942,'::1',2,'2026-12-08 08:11:55','Actualizó el rango de meses del periodo 3-2026. Al mes de inicio 12'),(943,'::1',2,'2026-12-08 08:16:15','Cerró sesión'),(944,'::1',NULL,'2026-12-08 08:16:17','ANGELINA CILIBERTI ha ingresado al sistema'),(945,'::1',NULL,'2026-12-08 08:16:33','ANGELINA CILIBERTI cerró sesión'),(946,'::1',NULL,'2026-12-08 08:16:35','Intento de inicio de sesión fallido para el usuario Manuel Fernando Carrasco Peña'),(947,'::1',NULL,'2026-12-08 08:18:08','ANYELIS ALDAZORO ha ingresado al sistema'),(948,'::1',NULL,'2026-12-08 09:00:28','ANYELIS ALDAZORO cerró sesión'),(949,'::1',2,'2026-12-08 09:00:31','Ha ingresado al sistema'),(950,'::1',2,'2026-12-08 09:00:59','Cerró sesión'),(951,'::1',NULL,'2026-12-08 09:01:12','MANUEL CARRASCO ha ingresado al sistema'),(952,'::1',NULL,'2026-12-08 09:07:32','MANUEL CARRASCO cerró sesión'),(953,'::1',2,'2026-12-08 09:07:36','Ha ingresado al sistema'),(954,'::1',2,'2026-12-08 09:17:58','Cerró sesión'),(955,'::1',NULL,'2026-12-08 09:18:04','JESúS PIRE ha ingresado al sistema'),(956,'::1',NULL,'2026-12-08 09:28:34','JESúS PIRE cerró sesión'),(957,'::1',2,'2026-12-08 09:28:37','Ha ingresado al sistema'),(958,'::1',2,'2026-12-08 09:29:33','Actualizó el producto Cinta. Al estado activo Si. Al precio 3.00'),(959,'::1',2,'2026-12-08 09:38:44','Actualizó el producto Abono Mensualidad. Al estado activo Si. Al precio 0.00'),(960,'::1',2,'2026-12-08 09:39:58','Actualizó el producto Diferencia Mensualidad. Al estado activo Si. Al precio 0.00'),(961,'::1',2,'2026-12-08 09:40:36','Actualizó el producto FOC. Al estado activo Si. Al precio 15.00'),(962,'::1',2,'2026-12-08 09:41:19','Actualizó el producto Mensualidad. Al estado activo Si. Al precio 50.00'),(963,'::1',2,'2026-12-08 09:41:44','Actualizó el producto Mensualidad. Al estado activo Si. Al precio 50.00'),(964,'::1',2,'2026-12-08 09:42:31','Actualizó el producto Saldo Mensualidad. Al estado activo Si. Al precio 0.00'),(965,'::1',2,'2026-12-08 09:42:38','Cerró sesión'),(966,'::1',NULL,'2026-12-08 09:42:43','DIOSNAITYS CARRASCO ha ingresado al sistema'),(967,'::1',NULL,'2026-12-08 14:33:49','JOSé HURTADO ha ingresado al sistema'),(968,'::1',2,'2026-12-09 08:35:10','Ha ingresado al sistema'),(969,'::1',2,'2026-12-09 08:35:22','Atualizó la tasa del Dólar con un valor de 937.3539 para la fecha 09/12/2026'),(970,'::1',2,'2026-12-09 08:35:41','Cerró sesión'),(971,'::1',NULL,'2026-12-09 08:35:56','SOLIMAR GARCíA ha ingresado al sistema'),(972,'::1',NULL,'2026-12-09 09:15:48','NICOLLE NAYAR ha ingresado al sistema'),(973,'::1',NULL,'2026-12-09 10:51:57','DIEGO SáNCHEZ ha ingresado al sistema'),(974,'::1',NULL,'2026-12-09 11:45:42','NICOLLE NAYAR ha ingresado al sistema'),(975,'::1',NULL,'2026-12-09 13:27:37','ANYELIS ALDAZORO ha ingresado al sistema'),(976,'::1',NULL,'2026-12-09 13:33:20','ANYELIS ALDAZORO cerró sesión'),(977,'::1',NULL,'2026-12-09 13:33:36','Intento de inicio de sesión fallido para el usuario Jetsalen Anggelina Velazco Silva'),(978,'::1',NULL,'2026-12-09 13:33:45','JESúS PERAZA ha ingresado al sistema'),(979,'::1',2,'2026-12-11 07:08:14','Ha ingresado al sistema'),(980,'::1',2,'2026-12-11 07:44:38','Ha ingresado al sistema'),(981,'::1',2,'2026-12-11 07:44:50','Atualizó la tasa del Dólar con un valor de 939.3233 para la fecha 11/12/2026'),(982,'::1',2,'2026-12-11 07:44:55','Cerró sesión'),(983,'::1',NULL,'2026-12-11 07:45:25','JESúS PIRE ha ingresado al sistema'),(984,'::1',2,'2026-12-11 08:41:17','Ha ingresado al sistema'),(985,'::1',2,'2026-12-11 08:41:46','Cerró sesión'),(986,'::1',NULL,'2026-12-11 08:41:50','ORIANA PERNALETE ha ingresado al sistema'),(987,'::1',NULL,'2026-12-11 14:48:41','ANYELIS ALDAZORO ha ingresado al sistema'),(988,'::1',2,'2026-12-14 08:22:38','Ha ingresado al sistema'),(989,'::1',2,'2026-12-14 08:22:49','Atualizó la tasa del Dólar con un valor de 939.5581 para la fecha 12/12/2026'),(990,'::1',2,'2026-12-14 09:08:31','Creo el banco de número de cuenta01234567890123456789'),(991,'::1',2,'2026-12-14 09:16:59','Actualizó el banco BANCO VENEZOLANO DE CREDITO S.A.. Al número de cuenta 12345678901234567891. Al banco BANCO VENEZOLANO DE CREDITO S.A.'),(992,'::1',2,'2026-12-14 09:17:31','Actualizó el banco BANCO VENEZOLANO DE CREDITO S.A.'),(993,'::1',2,'2026-12-14 09:17:41','Actualizó el banco BANCO VENEZOLANO DE CREDITO S.A.'),(994,'::1',2,'2026-12-14 09:17:47','Actualizó el banco BANCO VENEZOLANO DE CREDITO S.A.. Al número de cuenta 01234567890123456789'),(995,NULL,NULL,'2026-12-14 10:04:30','Una persona ha borrado manualmente una factura  con los siguientes datos:  id:1, invoice_number:1, control_number:1, account:1, observation:NULL, invoice_state:Activa, period:49, created_at:2026-10-26 08:04:36, rate_date:2026-10-26'),(996,NULL,NULL,'2026-12-14 10:04:30','Una persona ha borrado manualmente una factura  con los siguientes datos:  id:3, invoice_number:2, control_number:2, account:3, observation:NULL, invoice_state:Activa, period:49, created_at:2026-10-27 15:48:29, rate_date:2026-10-27'),(997,NULL,NULL,'2026-12-14 10:04:30','Una persona ha borrado manualmente una factura  con los siguientes datos:  id:4, invoice_number:3, control_number:3, account:4, observation:NULL, invoice_state:Anulada, period:49, created_at:2026-11-24 15:01:17, rate_date:2026-11-24'),(998,NULL,NULL,'2026-12-14 10:04:30','Una persona ha borrado manualmente una factura  con los siguientes datos:  id:5, invoice_number:4, control_number:4, account:5, observation:NULL, invoice_state:Activa, period:49, created_at:2026-10-28 15:29:09, rate_date:2026-10-28'),(999,NULL,NULL,'2026-12-14 10:04:30','Una persona ha borrado manualmente una factura  con los siguientes datos:  id:6, invoice_number:5, control_number:5, account:6, observation:NULL, invoice_state:Reversada, period:49, created_at:2026-10-28 15:32:03, rate_date:2026-10-28'),(1000,NULL,NULL,'2026-12-14 10:04:30','Una persona ha borrado manualmente una factura  con los siguientes datos:  id:10, invoice_number:9, control_number:9, account:11, observation:NULL, invoice_state:Reversada, period:49, created_at:2026-11-12 15:15:24, rate_date:2026-11-12'),(1001,NULL,NULL,'2026-12-14 10:04:30','Una persona ha borrado manualmente una factura  con los siguientes datos:  id:11, invoice_number:10, control_number:14, account:11, observation:NULL, invoice_state:Activa, period:49, created_at:2026-11-25 09:29:28, rate_date:2026-11-25'),(1002,NULL,NULL,'2026-12-14 10:04:30','Una persona ha borrado manualmente una factura  con los siguientes datos:  id:12, invoice_number:11, control_number:15, account:11, observation:NULL, invoice_state:Anulada, period:49, created_at:2026-11-25 09:30:42, rate_date:2026-11-25'),(1003,NULL,NULL,'2026-12-14 10:04:30','Una persona ha borrado manualmente una factura  con los siguientes datos:  id:13, invoice_number:12, control_number:16, account:11, observation:NULL, invoice_state:Activa, period:49, created_at:2026-11-25 09:31:21, rate_date:2026-11-25'),(1004,NULL,NULL,'2026-12-14 10:04:30','Una persona ha borrado manualmente una factura  con los siguientes datos:  id:14, invoice_number:13, control_number:17, account:11, observation:NULL, invoice_state:Activa, period:49, created_at:2026-11-25 09:32:07, rate_date:2026-11-25'),(1005,NULL,NULL,'2026-12-14 10:04:30','Una persona ha borrado manualmente una factura  con los siguientes datos:  id:15, invoice_number:14, control_number:18, account:11, observation:NULL, invoice_state:Activa, period:49, created_at:2026-11-25 10:50:19, rate_date:2026-11-25'),(1006,NULL,NULL,'2026-12-14 10:04:30','Una persona ha borrado manualmente una factura  con los siguientes datos:  id:16, invoice_number:15, control_number:20, account:16, observation:NULL, invoice_state:Anulada, period:49, created_at:2026-11-26 08:39:13, rate_date:2026-11-26'),(1007,NULL,NULL,'2026-12-14 10:04:30','Una persona ha borrado manualmente una factura  con los siguientes datos:  id:17, invoice_number:16, control_number:21, account:16, observation:NULL, invoice_state:Activa, period:49, created_at:2026-11-26 08:42:51, rate_date:2026-11-26'),(1008,NULL,NULL,'2026-12-14 10:18:00','Una persona ha borrado manualmente un pago remoto de un cliente con los siguientes datos:  id:38, related_id:12, related_with:client, payment_method_type:mobile_payment, payment_method:3, price:8015.98, ref:14502002241, document:2134925, capture:1793993853.png, state:Conciliado, response:Su pago ha sido conciliado., created_at:2026-11-06 15:37:33'),(1009,NULL,NULL,'2026-12-14 10:18:00','Una persona ha borrado manualmente un pago remoto de un cliente con los siguientes datos:  id:39, related_id:13, related_with:client, payment_method_type:mobile_payment, payment_method:3, price:97680.44, ref:123456789, document:2134925, capture:1794509782.png, state:Por revisar, response:NULL, created_at:2026-11-12 14:56:22'),(1010,NULL,NULL,'2026-12-14 10:18:00','Una persona ha borrado manualmente un pago remoto de un cliente con los siguientes datos:  id:40, related_id:10, related_with:invoice, payment_method_type:mobile_payment, payment_method:3, price:48840.22, ref:82559975040, document:2134925, capture:1794509856.png, state:Conciliado, response:Su pago ha sido conciliado., created_at:2026-11-12 14:57:36'),(1011,'::1',2,'2026-12-14 10:32:20','Ha ingresado al sistema'),(1012,'::1',2,'2026-12-14 10:32:28','Actualizó el banco BANCO VENEZOLANO DE CREDITO S.A.. Al estado activo No'),(1013,'::1',2,'2026-12-14 11:41:23','Ha ingresado al sistema'),(1014,'::1',2,'2026-12-14 13:49:03','Ha ingresado al sistema'),(1015,'::1',2,'2026-12-14 13:50:31','Creo el pago móvil de teléfono 0416-3567008 con el documento V-28019228 banco: BANCO VENEZOLANO DE CREDITO S.A.'),(1016,'::1',2,'2026-12-14 13:53:27','Creo el pago móvil de teléfono 0416-3567008 con el documento V-28019228 banco: BANCO VENEZOLANO DE CREDITO S.A.'),(1017,'::1',2,'2026-12-14 13:53:32','Creo el pago móvil de teléfono 0416-3567008 con el documento V-28019228 banco: BANCO VENEZOLANO DE CREDITO S.A.'),(1018,'::1',2,'2026-12-14 14:01:46','Actualizó el pago móvil de id 8. Al banco BANCO VENEZOLANO DE CREDITO S.A.. Al teléono 0422-3567008'),(1019,'::1',2,'2026-12-14 14:01:50','Actualizó el pago móvil de id 8. Al banco BANCO VENEZOLANO DE CREDITO S.A.NoNo'),(1020,'::1',2,'2026-12-14 14:01:54','Actualizó el pago móvil de id 8. Al banco BANCO VENEZOLANO DE CREDITO S.A.NoNo'),(1021,'::1',2,'2026-12-14 14:03:02','Actualizó el pago móvil de id 8. Al banco BANCO VENEZOLANO DE CREDITO S.A.. Al requiere fecha No. Al requiere monto No'),(1022,'::1',2,'2026-12-14 14:03:16','Actualizó el pago móvil de id 8. Al banco BANCO VENEZOLANO DE CREDITO S.A.. Al requiere fecha Sí. Al requiere monto Sí'),(1023,'::1',2,'2026-12-14 14:03:22','Actualizó el pago móvil de id 8. Al banco BANCO VENEZOLANO DE CREDITO S.A.. Al teléono 0416-3567008'),(1024,NULL,NULL,'2026-12-14 14:05:21','Una persona ha borrado manualmente un pago móvil con los siguientes datos:  id:4, phone:3567008, bank:43, document_letter:V, document_number:28019228, active:1, created_at:2026-12-14 11:50:03'),(1025,NULL,NULL,'2026-12-14 14:05:21','Una persona ha borrado manualmente un pago móvil con los siguientes datos:  id:5, phone:3567008, bank:43, document_letter:V, document_number:28019228, active:1, created_at:2026-12-14 11:51:26'),(1026,NULL,NULL,'2026-12-14 14:05:21','Una persona ha borrado manualmente un pago móvil con los siguientes datos:  id:6, phone:3567008, bank:43, document_letter:V, document_number:28019228, active:1, created_at:2026-12-14 13:50:31'),(1027,NULL,NULL,'2026-12-14 14:05:21','Una persona ha borrado manualmente un pago móvil con los siguientes datos:  id:7, phone:3567008, bank:43, document_letter:V, document_number:28019228, active:1, created_at:2026-12-14 13:53:27'),(1028,NULL,NULL,'2026-12-14 14:05:21','Una persona ha borrado manualmente un pago móvil con los siguientes datos:  id:8, phone:3567008, bank:43, document_letter:V, document_number:28019228, active:1, created_at:2026-12-14 13:53:32'),(1029,'::1',2,'2026-12-14 14:05:39','Creo el pago móvil de teléfono 0416-3567008 con el documento V-28019228 banco: BANCO VENEZOLANO DE CREDITO S.A.'),(1030,'::1',2,'2026-12-14 14:27:07','Borró el pago móvil '),(1031,'::1',2,'2026-12-14 14:27:14','Borró el pago móvil '),(1032,'::1',2,'2026-12-14 14:28:04','Creo el pago móvil de teléfono 0422-1231231 con el documento V-231231212 banco: BANCO VENEZOLANO DE CREDITO S.A.'),(1033,'::1',2,'2026-12-14 14:28:06','Borró el pago móvil '),(1034,'::1',2,'2026-12-14 14:28:22','Creo el banco de número de cuenta12312312312312312312'),(1035,'::1',2,'2026-12-14 14:50:39','Borró el banco recaudador de número de cuenta 12312312312312312312'),(1036,'::1',2,'2026-12-14 14:50:52','Borró el banco recaudador de número de cuenta 12312312312312312312'),(1037,'::1',2,'2026-12-14 14:51:24','Borró el banco recaudador de número de cuenta 12312312312312312312'),(1038,'::1',2,'2026-12-14 14:51:30','Actualizó el banco BANCO VENEZOLANO DE CREDITO S.A.. Al estado activo Si'),(1039,'::1',2,'2026-12-14 15:06:07','Cerró sesión'),(1040,'::1',NULL,'2026-12-14 15:06:14','JOSé HURTADO ha ingresado al sistema'),(1041,'::1',2,'2026-12-15 07:22:45','Ha ingresado al sistema'),(1042,'::1',2,'2026-12-15 07:23:01','Atualizó la tasa del Dólar con un valor de 939.5581 para la fecha 15/12/2026'),(1043,'::1',2,'2026-12-15 07:26:08','Cerró sesión'),(1044,'::1',NULL,'2026-12-15 07:26:15','DANIEL SàNCHEZ ha ingresado al sistema'),(1045,'::1',NULL,'2026-12-15 08:41:20','DIOSNAITYS CARRASCO ha ingresado al sistema'),(1046,'::1',NULL,'2026-12-15 10:11:48','JOSé HURTADO ha ingresado al sistema'),(1047,'::1',NULL,'2026-12-15 11:20:45','JESúS PIRE ha ingresado al sistema'),(1048,'::1',NULL,'2026-12-15 13:29:57','NICOLLE NAYAR ha ingresado al sistema'),(1049,'::1',2,'2026-12-16 14:23:49','Ha ingresado al sistema'),(1050,'::1',2,'2026-12-16 14:24:02','Atualizó la tasa del Dólar con un valor de 939.7554 para la fecha 16/12/2026'),(1051,'::1',2,'2026-12-16 14:24:15','Cerró sesión'),(1052,'::1',NULL,'2026-12-16 14:24:41','SEBASTIáN RODRíGUEZ ha ingresado al sistema'),(1053,'::1',NULL,'2026-12-16 14:24:46','SEBASTIáN RODRíGUEZ cerró sesión'),(1054,'::1',2,'2026-12-16 14:24:49','Ha ingresado al sistema'),(1055,'::1',2,'2026-12-16 14:34:42','Creo la cuenta de transferencias de numero de cuenta  con el documento V-28019228 con el banco 43'),(1056,'::1',2,'2026-12-16 15:17:34','Actualizó la cuenta de transferencias de id 3. Al banco BANCO VENEZOLANO DE CREDITO S.A.. Al teléono V-28019229. Al requiere banco Sí. Al requiere referencia Sí. Al requiere fecha Sí. Al requiere monto Sí'),(1057,'::1',2,'2026-12-16 15:17:38','Actualizó la cuenta de transferencias de id 3. Al banco BANCO VENEZOLANO DE CREDITO S.A.. Al teléono V-28019228'),(1058,'::1',2,'2026-12-16 15:19:40','Cerró sesión'),(1059,'::1',NULL,'2026-12-16 15:19:45','JOSé HURTADO ha ingresado al sistema'),(1060,'::1',2,'2026-12-17 07:43:20','Ha ingresado al sistema'),(1061,'::1',2,'2026-12-17 07:43:31','Atualizó la tasa del Dólar con un valor de 939.9151 para la fecha 17/12/2026'),(1062,'::1',2,'2026-12-17 07:43:35','Cerró sesión'),(1063,'::1',NULL,'2026-12-17 07:43:49','JOSé HURTADO ha ingresado al sistema'),(1064,'::1',NULL,'2026-12-17 11:14:09','JOSé HURTADO cerró sesión'),(1065,'::1',2,'2026-12-17 11:14:14','Ha ingresado al sistema'),(1066,'::1',2,'2026-12-17 11:14:35','Creo al admin Henrry Alvarez cedula 28679428 rol  activo Si'),(1067,NULL,NULL,'2026-12-17 11:16:02','Una persona ha modificado manualmente un administrador de id 5 con los siguientes datos:  id:5 => 5, name:Henrry Alvarez => Henrry Alvarez, cedula:28679428 => 28679428, role:1 => 6, active:1 => 1, created_at:2026-12-17 11:14:35 => 2026-12-17 11:14:35'),(1068,NULL,NULL,'2026-12-17 11:16:02','Una persona ha modificado manualmente un administrador de id 3 con los siguientes datos:  id:3 => 3, name:José Navas => José Navas, cedula:12020454 => 12020454, role:1 => 6, active:1 => 1, created_at:2026-01-23 11:38:09 => 2026-01-23 11:38:09');
/*!40000 ALTER TABLE `binnacle` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `coin_history`
--

DROP TABLE IF EXISTS `coin_history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `coin_history` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `coin` int unsigned NOT NULL,
  `price` decimal(10,4) NOT NULL,
  `current` tinyint NOT NULL DEFAULT '1',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id_UNIQUE` (`id`),
  KEY `coin_history_coin_idx` (`coin`),
  CONSTRAINT `coin_history_coin` FOREIGN KEY (`coin`) REFERENCES `coins` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=140 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `coin_history`
--

LOCK TABLES `coin_history` WRITE;
/*!40000 ALTER TABLE `coin_history` DISABLE KEYS */;
INSERT INTO `coin_history` VALUES (1,1,0.0000,0,'2025-07-23 10:23:44'),(2,2,120.4200,0,'2025-07-23 10:24:12'),(3,3,141.3200,0,'2025-07-23 10:24:34'),(4,2,121.3500,0,'2025-07-25 07:40:10'),(5,3,142.3500,0,'2025-07-25 07:40:10'),(6,1,1.0000,1,'2025-07-25 11:06:11'),(7,2,144.3700,0,'2025-08-27 08:40:29'),(8,3,168.3400,0,'2025-08-27 08:40:29'),(9,2,148.4440,0,'2025-09-01 11:43:15'),(10,2,149.4677,0,'2025-09-02 07:28:28'),(11,2,151.7627,0,'2025-09-04 11:11:19'),(13,2,152.8216,0,'2025-09-05 07:55:57'),(14,2,154.0108,0,'2025-09-08 07:43:31'),(15,2,154.9825,0,'2025-09-09 07:46:00'),(16,2,153.3739,0,'2025-09-10 07:33:14'),(17,2,157.7287,0,'2025-09-11 07:31:57'),(18,2,158.9289,0,'2025-09-12 08:10:51'),(19,2,160.4479,0,'2025-09-15 07:39:37'),(20,2,160.4479,0,'2025-09-16 08:12:09'),(21,2,161.8880,0,'2025-09-17 09:49:52'),(23,2,163.6474,0,'2025-09-18 09:19:39'),(24,2,165.4101,0,'2025-09-19 07:28:26'),(25,2,166.5834,0,'2025-09-22 07:40:07'),(26,2,168.4157,0,'2025-09-23 08:10:36'),(27,2,169.9761,0,'2025-09-24 07:21:16'),(28,2,171.8458,0,'2025-09-25 11:11:19'),(29,2,173.7361,0,'2025-09-26 07:45:05'),(30,2,175.6471,0,'2025-09-29 07:25:11'),(31,2,181.3037,0,'2025-10-02 14:59:35'),(32,2,183.1369,0,'2025-10-03 07:18:37'),(33,2,185.3983,0,'2025-10-06 07:31:23'),(35,2,187.2983,0,'2025-10-07 09:23:54'),(36,2,189.2594,0,'2025-10-08 07:20:37'),(37,2,191.3661,0,'2025-10-09 07:42:20'),(38,2,193.2996,0,'2025-10-10 07:12:47'),(40,3,226.0359,0,'2025-10-13 09:57:35'),(41,2,195.2491,0,'2025-10-13 10:13:45'),(42,2,197.2456,0,'2025-10-14 07:38:27'),(43,2,199.1072,0,'2025-10-15 07:32:24'),(44,2,201.4665,0,'2025-10-16 08:15:16'),(45,3,237.9237,0,'2025-10-16 15:43:22'),(46,2,203.7420,0,'2025-10-17 07:59:14'),(47,2,212.4837,0,'2025-10-23 08:12:49'),(48,2,214.4190,0,'2025-10-24 07:08:04'),(50,2,361.4906,0,'2026-01-28 09:03:30'),(51,2,361.4906,0,'2026-01-28 09:04:01'),(52,2,361.4906,0,'2026-01-28 09:04:29'),(53,2,361.4906,0,'2026-01-28 09:04:54'),(54,2,361.4906,0,'2026-01-28 09:05:07'),(55,2,363.6623,0,'2026-01-29 09:20:25'),(56,2,367.3069,0,'2026-01-30 15:16:55'),(57,2,370.2544,0,'2026-02-02 10:45:05'),(58,2,378.4582,0,'2026-02-05 11:08:07'),(59,2,381.1074,0,'2026-02-06 14:31:43'),(60,2,382.6318,0,'2026-02-09 07:27:05'),(61,3,382.6318,1,'2026-02-09 10:54:52'),(62,2,385.2720,0,'2026-02-10 07:33:15'),(63,2,390.2944,0,'2026-02-12 09:02:54'),(64,2,393.2216,0,'2026-02-13 10:16:20'),(65,2,431.0113,0,'2026-03-06 08:05:24'),(66,2,430.1526,0,'2026-03-09 08:47:38'),(67,2,436.2419,0,'2026-03-10 08:33:30'),(68,2,500.4781,0,'2026-03-11 00:00:00'),(69,2,501.1234,0,'2026-03-16 00:00:00'),(70,2,501.1234,0,'2026-03-15 00:00:00'),(71,2,501.1234,0,'2026-03-14 00:00:00'),(72,2,430.1526,0,'2026-03-08 00:00:00'),(73,2,430.1526,0,'2026-03-07 00:00:00'),(74,2,100.1234,0,'2025-12-01 00:00:00'),(75,2,100.1234,0,'2025-11-30 00:00:00'),(76,2,100.1234,0,'2025-11-29 00:00:00'),(77,2,438.2050,0,'2026-03-11 07:42:07'),(78,2,440.9657,0,'2026-03-12 07:23:40'),(79,2,443.2587,0,'2026-03-13 07:42:22'),(80,2,448.3686,0,'2026-03-17 09:37:16'),(81,2,804.8109,0,'2026-09-03 11:31:35'),(82,2,814.6908,0,'2026-09-08 08:13:41'),(83,2,820.1018,0,'2026-09-09 08:09:37'),(84,2,827.7371,0,'2026-09-10 09:02:20'),(85,2,848.5458,0,'2026-09-17 15:41:40'),(86,2,848.5458,0,'2026-09-18 07:48:48'),(87,2,849.5640,0,'2026-09-21 11:55:01'),(88,2,849.5640,0,'2026-09-20 00:00:00'),(89,2,849.5640,0,'2026-09-19 00:00:00'),(90,2,852.4168,0,'2026-09-22 09:27:46'),(91,2,853.4993,0,'2026-09-23 14:01:05'),(92,2,854.4637,0,'2026-09-24 07:48:57'),(93,2,855.6625,0,'2026-09-25 07:49:11'),(94,2,883.3963,0,'2026-10-21 10:53:22'),(95,2,884.7496,0,'2026-10-22 14:03:14'),(96,2,886.2271,0,'2026-10-23 08:10:58'),(97,2,887.3020,0,'2026-10-26 07:35:22'),(98,2,887.3020,0,'2026-10-25 00:00:00'),(99,2,887.3020,0,'2026-10-24 00:00:00'),(100,2,887.3020,0,'2026-10-27 11:09:24'),(101,2,888.1183,0,'2026-10-28 11:47:00'),(102,2,889.5754,0,'2026-11-02 14:27:38'),(103,2,889.5754,0,'2026-11-01 00:00:00'),(104,2,889.5754,0,'2026-10-31 00:00:00'),(105,2,891.1054,0,'2026-11-03 08:44:06'),(106,2,893.2173,0,'2026-11-04 09:45:02'),(107,2,894.8876,0,'2026-11-05 10:43:23'),(108,2,896.1225,0,'2026-11-06 15:06:03'),(109,2,897.5383,0,'2026-11-09 10:47:20'),(110,2,897.5383,0,'2026-11-08 00:00:00'),(111,2,897.5383,0,'2026-11-07 00:00:00'),(112,2,904.4485,0,'2026-11-12 07:21:49'),(113,2,911.6243,0,'2026-11-13 15:14:53'),(114,2,914.0218,0,'2026-11-16 15:17:03'),(115,2,914.0218,0,'2026-11-15 00:00:00'),(116,2,914.0218,0,'2026-11-14 00:00:00'),(117,2,919.8227,0,'2026-11-23 09:18:07'),(118,2,919.8227,0,'2026-11-22 00:00:00'),(119,2,919.8227,0,'2026-11-21 00:00:00'),(120,2,919.8227,0,'2026-11-24 11:11:16'),(121,2,922.5637,0,'2026-11-25 08:13:18'),(122,2,924.3534,0,'2026-11-26 08:05:42'),(123,2,926.3592,0,'2026-11-27 09:01:41'),(124,2,930.0032,0,'2026-12-01 08:39:58'),(125,2,932.0864,0,'2026-12-02 08:08:23'),(126,2,934.2954,0,'2026-12-03 08:01:43'),(127,2,935.4819,0,'2026-12-04 08:07:37'),(128,2,936.3518,0,'2026-12-07 07:40:05'),(129,2,936.3518,0,'2026-12-06 00:00:00'),(130,2,936.3518,0,'2026-12-05 00:00:00'),(131,2,936.9604,0,'2026-12-08 07:46:03'),(132,2,937.3539,0,'2026-12-09 08:35:22'),(133,2,939.3233,0,'2026-12-11 07:44:50'),(134,2,939.5581,0,'2026-12-14 08:22:49'),(135,2,939.5581,0,'2026-12-13 00:00:00'),(136,2,939.5581,0,'2026-12-12 00:00:00'),(137,2,939.5581,0,'2026-12-15 07:22:59'),(138,2,939.7554,0,'2026-12-16 14:24:02'),(139,2,939.9151,1,'2026-12-17 07:43:31');
/*!40000 ALTER TABLE `coin_history` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `MANUAL_coin_history_AFTER_INSERT` AFTER INSERT ON `coin_history` FOR EACH ROW BEGIN
    IF @app_audit IS NULL THEN
        INSERT INTO binnacle (action) VALUES (
            CONCAT(
                'Una persona ha agregado manualmente un historial de moneda ',
                ' con los siguientes datos: ',
                ' id:', COALESCE(NEW.id, 'NULL'), ',',
                ' coin:', COALESCE(NEW.coin, 'NULL'), ',',
                ' price:', COALESCE(NEW.price, 'NULL'), ',',
                ' current:', COALESCE(NEW.current, 'NULL'), ',',
                ' created_at:', COALESCE(NEW.created_at, 'NULL')
            )
        );
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `MANUAL_coin_history_AFTER_UPDATE` AFTER UPDATE ON `coin_history` FOR EACH ROW BEGIN
    IF @app_audit IS NULL THEN
        INSERT INTO binnacle (action) VALUES (
            CONCAT(
                'Una persona ha modificado manualmente un historial de moneda de id ',
                COALESCE(OLD.id, 'NULL'),
                ' con los siguientes datos: ',
                ' id:', COALESCE(OLD.id, 'NULL'), ' => ', COALESCE(NEW.id, 'NULL'), ',',
                ' coin:', COALESCE(OLD.coin, 'NULL'), ' => ', COALESCE(NEW.coin, 'NULL'), ',',
                ' price:', COALESCE(OLD.price, 'NULL'), ' => ', COALESCE(NEW.price, 'NULL'), ',',
                ' current:', COALESCE(OLD.current, 'NULL'), ' => ', COALESCE(NEW.current, 'NULL'), ',',
                ' created_at:', COALESCE(OLD.created_at, 'NULL'), ' => ', COALESCE(NEW.created_at, 'NULL')
            )
        );
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `MANUAL_coin_history_AFTER_DELETE` AFTER DELETE ON `coin_history` FOR EACH ROW BEGIN
    IF @app_audit IS NULL THEN
        INSERT INTO binnacle (action) VALUES (
            CONCAT(
                'Una persona ha borrado manualmente un historial de moneda ',
                ' con los siguientes datos: ',
                ' id:', COALESCE(OLD.id, 'NULL'), ',',
                ' coin:', COALESCE(OLD.coin, 'NULL'), ',',
                ' price:', COALESCE(OLD.price, 'NULL'), ',',
                ' current:', COALESCE(OLD.current, 'NULL'), ',',
                ' created_at:', COALESCE(OLD.created_at, 'NULL')
            )
        );
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `coins`
--

DROP TABLE IF EXISTS `coins`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `coins` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `url` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `active` tinyint(1) NOT NULL DEFAULT '1',
  `auto_update` tinyint NOT NULL DEFAULT '1',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id_UNIQUE` (`id`),
  UNIQUE KEY `name_UNIQUE` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `coins`
--

LOCK TABLES `coins` WRITE;
/*!40000 ALTER TABLE `coins` DISABLE KEYS */;
INSERT INTO `coins` VALUES (1,'Bolívar','',1,0,'2025-07-23 10:23:44'),(2,'Dólar','https://neocaja.iujobarquisimeto.com/usd',1,0,'2025-07-23 10:24:12'),(3,'Euro','https://neocaja.iujobarquisimeto.com/eur',1,0,'2025-07-23 10:24:34');
/*!40000 ALTER TABLE `coins` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `MANUAL_coins_AFTER_INSERT` AFTER INSERT ON `coins` FOR EACH ROW BEGIN
    IF @app_audit IS NULL THEN
        INSERT INTO binnacle (action) VALUES (
            CONCAT(
                'Una persona ha agregado manualmente una moneda ',
                ' con los siguientes datos: ',
                ' id:', COALESCE(NEW.id, 'NULL'), ',',
                ' name:', COALESCE(NEW.name, 'NULL'), ',',
                ' url:', COALESCE(NEW.url, 'NULL'), ',',
                ' active:', COALESCE(NEW.active, 'NULL'), ',',
                ' auto_update:', COALESCE(NEW.auto_update, 'NULL'), ',',
                ' created_at:', COALESCE(NEW.created_at, 'NULL')
            )
        );
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `MANUAL_coins_AFTER_UPDATE` AFTER UPDATE ON `coins` FOR EACH ROW BEGIN
    IF @app_audit IS NULL THEN
        INSERT INTO binnacle (action) VALUES (
            CONCAT(
                'Una persona ha modificado manualmente una moneda de id ',
                COALESCE(OLD.id, 'NULL'),
                ' con los siguientes datos: ',
                ' id:', COALESCE(OLD.id, 'NULL'), ' => ', COALESCE(NEW.id, 'NULL'), ',',
                ' name:', COALESCE(OLD.name, 'NULL'), ' => ', COALESCE(NEW.name, 'NULL'), ',',
                ' url:', COALESCE(OLD.url, 'NULL'), ' => ', COALESCE(NEW.url, 'NULL'), ',',
                ' active:', COALESCE(OLD.active, 'NULL'), ' => ', COALESCE(NEW.active, 'NULL'), ',',
                ' auto_update:', COALESCE(OLD.auto_update, 'NULL'), ' => ', COALESCE(NEW.auto_update, 'NULL'), ',',
                ' created_at:', COALESCE(OLD.created_at, 'NULL'), ' => ', COALESCE(NEW.created_at, 'NULL')
            )
        );
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `MANUAL_coins_AFTER_DELETE` AFTER DELETE ON `coins` FOR EACH ROW BEGIN
    IF @app_audit IS NULL THEN
        INSERT INTO binnacle (action) VALUES (
            CONCAT(
                'Una persona ha borrado manualmente una moneda ',
                ' con los siguientes datos: ',
                ' id:', COALESCE(OLD.id, 'NULL'), ',',
                ' name:', COALESCE(OLD.name, 'NULL'), ',',
                ' url:', COALESCE(OLD.url, 'NULL'), ',',
                ' active:', COALESCE(OLD.active, 'NULL'), ',',
                ' auto_update:', COALESCE(OLD.auto_update, 'NULL'), ',',
                ' created_at:', COALESCE(OLD.created_at, 'NULL')
            )
        );
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `companies`
--

DROP TABLE IF EXISTS `companies`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `companies` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `rif_letter` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `rif_number` varchar(9) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `address` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id_UNIQUE` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `companies`
--

LOCK TABLES `companies` WRITE;
/*!40000 ALTER TABLE `companies` DISABLE KEYS */;
INSERT INTO `companies` VALUES (1,'Granel SA','J','123456789','carrera 18 entre calles 47 y 48','2025-07-23 10:20:03');
/*!40000 ALTER TABLE `companies` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `MANUAL_companies_AFTER_INSERT` AFTER INSERT ON `companies` FOR EACH ROW BEGIN
    IF @app_audit IS NULL THEN
        INSERT INTO binnacle (action) VALUES (
            CONCAT(
                'Una persona ha agregado manualmente una empresa ',
                ' con los siguientes datos: ',
                ' id:', COALESCE(NEW.id, 'NULL'), ',',
                ' name:', COALESCE(NEW.name, 'NULL'), ',',
                ' rif_letter:', COALESCE(NEW.rif_letter, 'NULL'), ',',
                ' rif_number:', COALESCE(NEW.rif_number, 'NULL'), ',',
                ' address:', COALESCE(NEW.address, 'NULL'), ',',
                ' created_at:', COALESCE(NEW.created_at, 'NULL')
            )
        );
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `MANUAL_companies_AFTER_UPDATE` AFTER UPDATE ON `companies` FOR EACH ROW BEGIN
    IF @app_audit IS NULL THEN
        INSERT INTO binnacle (action) VALUES (
            CONCAT(
                'Una persona ha modificado manualmente una empresa de id ',
                COALESCE(OLD.id, 'NULL'),
                ' con los siguientes datos: ',
                ' id:', COALESCE(OLD.id, 'NULL'), ' => ', COALESCE(NEW.id, 'NULL'), ',',
                ' name:', COALESCE(OLD.name, 'NULL'), ' => ', COALESCE(NEW.name, 'NULL'), ',',
                ' rif_letter:', COALESCE(OLD.rif_letter, 'NULL'), ' => ', COALESCE(NEW.rif_letter, 'NULL'), ',',
                ' rif_number:', COALESCE(OLD.rif_number, 'NULL'), ' => ', COALESCE(NEW.rif_number, 'NULL'), ',',
                ' address:', COALESCE(OLD.address, 'NULL'), ' => ', COALESCE(NEW.address, 'NULL'), ',',
                ' created_at:', COALESCE(OLD.created_at, 'NULL'), ' => ', COALESCE(NEW.created_at, 'NULL')
            )
        );
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `MANUAL_companies_AFTER_DELETE` AFTER DELETE ON `companies` FOR EACH ROW BEGIN
    IF @app_audit IS NULL THEN
        INSERT INTO binnacle (action) VALUES (
            CONCAT(
                'Una persona ha borrado manualmente una empresa ',
                ' con los siguientes datos: ',
                ' id:', COALESCE(OLD.id, 'NULL'), ',',
                ' name:', COALESCE(OLD.name, 'NULL'), ',',
                ' rif_letter:', COALESCE(OLD.rif_letter, 'NULL'), ',',
                ' rif_number:', COALESCE(OLD.rif_number, 'NULL'), ',',
                ' address:', COALESCE(OLD.address, 'NULL'), ',',
                ' created_at:', COALESCE(OLD.created_at, 'NULL')
            )
        );
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `concepts`
--

DROP TABLE IF EXISTS `concepts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `concepts` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `invoice` int unsigned NOT NULL,
  `product` int unsigned NOT NULL,
  `price` float(10,2) NOT NULL,
  `month` int DEFAULT NULL,
  `period` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id_UNIQUE` (`id`),
  KEY `concepts_product_history_idx` (`product`),
  KEY `concepts_invoice_idx` (`invoice`),
  CONSTRAINT `concepts_invoice` FOREIGN KEY (`invoice`) REFERENCES `invoices` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `concepts_product_history` FOREIGN KEY (`product`) REFERENCES `product_history` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=91 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `concepts`
--

LOCK TABLES `concepts` WRITE;
/*!40000 ALTER TABLE `concepts` DISABLE KEYS */;
/*!40000 ALTER TABLE `concepts` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `MANUAL_concepts_AFTER_INSERT` AFTER INSERT ON `concepts` FOR EACH ROW BEGIN
    IF @app_audit IS NULL THEN
        INSERT INTO binnacle (action) VALUES (
            CONCAT(
                'Una persona ha agregado manualmente un concepto ',
                ' con los siguientes datos: ',
                ' id:', COALESCE(NEW.id, 'NULL'), ',',
                ' product:', COALESCE(NEW.product, 'NULL'), ',',
                ' price:', COALESCE(NEW.price, 'NULL'), ',',
                ' invoice:', COALESCE(NEW.invoice, 'NULL'), ',',
                ' period:', COALESCE(NEW.period, 'NULL'), ',',
                ' month:', COALESCE(NEW.month, 'NULL')
            )
        );
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `MANUAL_concepts_AFTER_UPDATE` AFTER UPDATE ON `concepts` FOR EACH ROW BEGIN
    IF @app_audit IS NULL THEN
        INSERT INTO binnacle (action) VALUES (
            CONCAT(
                'Una persona ha modificado manualmente un concepto de id ',
                COALESCE(OLD.id, 'NULL'),
                ' con los siguientes datos: ',
                ' id:', COALESCE(OLD.id, 'NULL'), ' => ', COALESCE(NEW.id, 'NULL'), ',',
                ' product:', COALESCE(OLD.product, 'NULL'), ' => ', COALESCE(NEW.product, 'NULL'), ',',
                ' price:', COALESCE(OLD.price, 'NULL'), ' => ', COALESCE(NEW.price, 'NULL'), ',',
                ' invoice:', COALESCE(OLD.invoice, 'NULL'), ' => ', COALESCE(NEW.invoice, 'NULL'), ',',
                ' period:', COALESCE(OLD.period, 'NULL'), ' => ', COALESCE(NEW.period, 'NULL'), ',',
                ' month:', COALESCE(OLD.month, 'NULL'), ' => ', COALESCE(NEW.month, 'NULL')
            )
        );
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `MANUAL_concepts_AFTER_DELETE` AFTER DELETE ON `concepts` FOR EACH ROW BEGIN
    IF @app_audit IS NULL THEN
        INSERT INTO binnacle (action) VALUES (
            CONCAT(
                'Una persona ha borrado manualmente un concepto ',
                ' con los siguientes datos: ',
                ' id:', COALESCE(OLD.id, 'NULL'), ',',
                ' product:', COALESCE(OLD.product, 'NULL'), ',',
                ' price:', COALESCE(OLD.price, 'NULL'), ',',
                ' invoice:', COALESCE(OLD.invoice, 'NULL'), ',',
                ' period:', COALESCE(OLD.period, 'NULL'), ',',
                ' month:', COALESCE(OLD.month, 'NULL')
            )
        );
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `credit_notes`
--

DROP TABLE IF EXISTS `credit_notes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `credit_notes` (
  `id` int NOT NULL AUTO_INCREMENT,
  `invoice` int NOT NULL,
  `reason` varchar(255) NOT NULL,
  `credit_note_number` int NOT NULL,
  `control_number` int NOT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id_UNIQUE` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `credit_notes`
--

LOCK TABLES `credit_notes` WRITE;
/*!40000 ALTER TABLE `credit_notes` DISABLE KEYS */;
INSERT INTO `credit_notes` VALUES (4,10,'Por feo',4,13,'2026-11-23 12:00:00'),(5,6,'Oye ya tu sabe',5,19,'2026-11-26 08:12:14');
/*!40000 ALTER TABLE `credit_notes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `global_vars`
--

DROP TABLE IF EXISTS `global_vars`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `global_vars` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `help` text NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id_UNIQUE` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `global_vars`
--

LOCK TABLES `global_vars` WRITE;
/*!40000 ALTER TABLE `global_vars` DISABLE KEYS */;
INSERT INTO `global_vars` VALUES (1,'Dia tope mora','Ultimo dia para que los estudiantes paguen sin que se le aplique la mora. Ya el siguiente si se les cobra'),(2,'Porcentaje mora','El porcentaje de la mora de mensualidad que se va a cobrar.'),(3,'Becados pagan mora','Si es 0 los becados NO pagan la mora. Si tiene un valor distinto entonces si la pagaran.'),(5,'Numero de control','El número de control corresopndiente de la siguiente factura o nota de crédito'),(6,'Numero de factura','El número de factura correspondiente a la siguiente factura'),(7,'Numero de nota de credito','El número de factura correspondiente a la siguiente nota de crédito');
/*!40000 ALTER TABLE `global_vars` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `MANUAL_global_vars_AFTER_INSERT` AFTER INSERT ON `global_vars` FOR EACH ROW BEGIN
    IF @app_audit IS NULL THEN
        INSERT INTO binnacle (action) VALUES (
            CONCAT(
                'Una persona ha agregado manualmente una variable global ',
                ' con los siguientes datos: ',
                ' id:', COALESCE(NEW.id, 'NULL'), ',',
                ' name:', COALESCE(NEW.name, 'NULL')
            )
        );
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `MANUAL_global_vars_AFTER_UPDATE` AFTER UPDATE ON `global_vars` FOR EACH ROW BEGIN
    IF @app_audit IS NULL THEN
        INSERT INTO binnacle (action) VALUES (
            CONCAT(
                'Una persona ha modificado manualmente una variable global de id ',
                COALESCE(OLD.id, 'NULL'),
                ' con los siguientes datos: ',
                ' id:', COALESCE(OLD.id, 'NULL'), ' => ', COALESCE(NEW.id, 'NULL'), ',',
                ' name:', COALESCE(OLD.name, 'NULL'), ' => ', COALESCE(NEW.name, 'NULL')
            )
        );
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `MANUAL_global_vars_AFTER_DELETE` AFTER DELETE ON `global_vars` FOR EACH ROW BEGIN
    IF @app_audit IS NULL THEN
        INSERT INTO binnacle (action) VALUES (
            CONCAT(
                'Una persona ha borrado manualmente una variable global ',
                ' con los siguientes datos: ',
                ' id:', COALESCE(OLD.id, 'NULL'), ',',
                ' name:', COALESCE(OLD.name, 'NULL')
            )
        );
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `global_vars_history`
--

DROP TABLE IF EXISTS `global_vars_history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `global_vars_history` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `global_var` int unsigned NOT NULL,
  `value` decimal(10,2) NOT NULL,
  `current` tinyint NOT NULL DEFAULT '1',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id_UNIQUE` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `global_vars_history`
--

LOCK TABLES `global_vars_history` WRITE;
/*!40000 ALTER TABLE `global_vars_history` DISABLE KEYS */;
INSERT INTO `global_vars_history` VALUES (1,1,5.00,0,'2025-07-23 09:34:54'),(2,2,20.00,0,'2025-07-23 09:39:23'),(3,3,1.00,0,'2025-10-03 00:00:00'),(4,1,7.00,0,'2026-01-23 15:46:20'),(5,2,20.50,0,'2026-01-26 07:23:39'),(6,2,20.00,0,'2026-01-26 07:23:53'),(7,3,0.00,0,'2026-01-29 10:22:53'),(8,3,1.00,0,'2026-01-29 10:26:17'),(9,3,0.00,0,'2026-01-29 10:28:37'),(10,3,1.00,0,'2026-01-29 10:32:59'),(11,3,7.00,0,'2026-01-29 10:40:11'),(12,3,0.00,0,'2026-01-30 15:37:57'),(13,2,21.00,0,'2026-01-30 15:38:05'),(14,3,1.00,0,'2026-01-30 15:38:10'),(15,1,22.00,0,'2026-01-30 15:38:18'),(16,1,21.00,1,'2026-01-30 15:38:23'),(17,3,0.00,1,'2026-01-30 15:38:27'),(18,2,20.00,1,'2026-01-30 15:38:34'),(19,5,22.00,1,'2026-10-28 14:17:33'),(20,6,17.00,1,'2026-10-28 15:07:02'),(21,7,6.00,1,'2026-11-23 11:36:43');
/*!40000 ALTER TABLE `global_vars_history` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `MANUAL_global_vars_history_AFTER_INSERT` AFTER INSERT ON `global_vars_history` FOR EACH ROW BEGIN
    IF @app_audit IS NULL THEN
        INSERT INTO binnacle (action) VALUES (
            CONCAT(
                'Una persona ha agregado manualmente un historial de variable global ',
                ' con los siguientes datos: ',
                ' id:', COALESCE(NEW.id, 'NULL'), ',',
                ' global_var:', COALESCE(NEW.global_var, 'NULL'), ',',
                ' value:', COALESCE(NEW.value, 'NULL'), ',',
                ' current:', COALESCE(NEW.current, 'NULL'), ',',
                ' created_at:', COALESCE(NEW.created_at, 'NULL')
            )
        );
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `MANUAL_global_vars_history_AFTER_UPDATE` AFTER UPDATE ON `global_vars_history` FOR EACH ROW BEGIN
    IF @app_audit IS NULL THEN
        INSERT INTO binnacle (action) VALUES (
            CONCAT(
                'Una persona ha modificado manualmente un historial de variable global de id ',
                COALESCE(OLD.id, 'NULL'),
                ' con los siguientes datos: ',
                ' id:', COALESCE(OLD.id, 'NULL'), ' => ', COALESCE(NEW.id, 'NULL'), ',',
                ' global_var:', COALESCE(OLD.global_var, 'NULL'), ' => ', COALESCE(NEW.global_var, 'NULL'), ',',
                ' value:', COALESCE(OLD.value, 'NULL'), ' => ', COALESCE(NEW.value, 'NULL'), ',',
                ' current:', COALESCE(OLD.current, 'NULL'), ' => ', COALESCE(NEW.current, 'NULL'), ',',
                ' created_at:', COALESCE(OLD.created_at, 'NULL'), ' => ', COALESCE(NEW.created_at, 'NULL')
            )
        );
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `MANUAL_global_vars_history_AFTER_DELETE` AFTER DELETE ON `global_vars_history` FOR EACH ROW BEGIN
    IF @app_audit IS NULL THEN
        INSERT INTO binnacle (action) VALUES (
            CONCAT(
                'Una persona ha borrado manualmente un historial de variable global ',
                ' con los siguientes datos: ',
                ' id:', COALESCE(OLD.id, 'NULL'), ',',
                ' global_var:', COALESCE(OLD.global_var, 'NULL'), ',',
                ' value:', COALESCE(OLD.value, 'NULL'), ',',
                ' current:', COALESCE(OLD.current, 'NULL'), ',',
                ' created_at:', COALESCE(OLD.created_at, 'NULL')
            )
        );
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `invoice_payment_method`
--

DROP TABLE IF EXISTS `invoice_payment_method`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `invoice_payment_method` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `invoice` int unsigned NOT NULL,
  `type` int unsigned NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `coin` int unsigned NOT NULL,
  `bank` int unsigned DEFAULT NULL,
  `sale_point` int unsigned DEFAULT NULL,
  `document_number` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `igtf` tinyint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `id_UNIQUE` (`id`),
  KEY `invoice_payment_method_invoice_idx` (`invoice`),
  KEY `invoice_payment_method_payment_method_type_idx` (`type`),
  KEY `invoice_payment_method_bank_idx` (`bank`),
  KEY `invoice_payment_method_sale_point_idx` (`sale_point`),
  KEY `invoice_payment_method_coin_history_idx` (`coin`),
  CONSTRAINT `invoice_payment_method_bank` FOREIGN KEY (`bank`) REFERENCES `iujo_banks` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `invoice_payment_method_coin_history` FOREIGN KEY (`coin`) REFERENCES `coin_history` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `invoice_payment_method_invoice` FOREIGN KEY (`invoice`) REFERENCES `invoices` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `invoice_payment_method_payment_method_type` FOREIGN KEY (`type`) REFERENCES `payment_method_types` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `invoice_payment_method_sale_point` FOREIGN KEY (`sale_point`) REFERENCES `sale_points` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=125 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `invoice_payment_method`
--

LOCK TABLES `invoice_payment_method` WRITE;
/*!40000 ALTER TABLE `invoice_payment_method` DISABLE KEYS */;
/*!40000 ALTER TABLE `invoice_payment_method` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `MANUAL_invoice_payment_method_AFTER_INSERT` AFTER INSERT ON `invoice_payment_method` FOR EACH ROW BEGIN
    IF @app_audit IS NULL THEN
        INSERT INTO binnacle (action) VALUES (
            CONCAT(
                'Una persona ha agregado manualmente un método de pago de una factura ',
                ' con los siguientes datos: ',
                ' id:', COALESCE(NEW.id, 'NULL'), ',',
                ' invoice:', COALESCE(NEW.invoice, 'NULL'), ',',
                ' type:', COALESCE(NEW.type, 'NULL'), ',',
                ' price:', COALESCE(NEW.price, 'NULL'), ',',
                ' coin:', COALESCE(NEW.coin, 'NULL'), ',',
                ' bank:', COALESCE(NEW.bank, 'NULL'), ',',
                ' sale_point:', COALESCE(NEW.sale_point, 'NULL'), ',',
                ' document_number:', COALESCE(NEW.document_number, 'NULL'), ',',
                ' igtf:', COALESCE(NEW.igtf, 'NULL')
            )
        );
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `MANUAL_invoice_payment_method_AFTER_UPDATE` AFTER UPDATE ON `invoice_payment_method` FOR EACH ROW BEGIN
    IF @app_audit IS NULL THEN
        INSERT INTO binnacle (action) VALUES (
            CONCAT(
                'Una persona ha modificado manualmente un método de pago de una factura de id ', 
                COALESCE(OLD.id, 'NULL'),
                ' con los siguientes datos: ',
                ' id:', COALESCE(OLD.id, 'NULL'), ' => ', COALESCE(NEW.id, 'NULL'), ',',
                ' invoice:', COALESCE(OLD.invoice, 'NULL'), ' => ', COALESCE(NEW.invoice, 'NULL'), ',',
                ' type:', COALESCE(OLD.type, 'NULL'), ' => ', COALESCE(NEW.type, 'NULL'), ',',
                ' price:', COALESCE(OLD.price, 'NULL'), ' => ', COALESCE(NEW.price, 'NULL'), ',',
                ' coin:', COALESCE(OLD.coin, 'NULL'), ' => ', COALESCE(NEW.coin, 'NULL'), ',',
                ' bank:', COALESCE(OLD.bank, 'NULL'), ' => ', COALESCE(NEW.bank, 'NULL'), ',',
                ' sale_point:', COALESCE(OLD.sale_point, 'NULL'), ' => ', COALESCE(NEW.sale_point, 'NULL'), ',',
                ' document_number:', COALESCE(OLD.document_number, 'NULL'), ' => ', COALESCE(NEW.document_number, 'NULL'), ',',
                ' igtf:', COALESCE(OLD.igtf, 'NULL'), ' => ', COALESCE(NEW.igtf, 'NULL')
            )
        );
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `MANUAL_invoice_payment_method_AFTER_DELETE` AFTER DELETE ON `invoice_payment_method` FOR EACH ROW BEGIN
    IF @app_audit IS NULL THEN
        INSERT INTO binnacle (action) VALUES (
            CONCAT(
                'Una persona ha borrado manualmente un método de pago de una factura',
                ' con los siguientes datos: ',
                ' id:', COALESCE(OLD.id, 'NULL'), ',',
                ' invoice:', COALESCE(OLD.invoice, 'NULL'), ',',
                ' type:', COALESCE(OLD.type, 'NULL'), ',',
                ' price:', COALESCE(OLD.price, 'NULL'), ',',
                ' coin:', COALESCE(OLD.coin, 'NULL'), ',',
                ' bank:', COALESCE(OLD.bank, 'NULL'), ',',
                ' sale_point:', COALESCE(OLD.sale_point, 'NULL'), ',',
                ' document_number:', COALESCE(OLD.document_number, 'NULL'), ',',
                ' igtf:', COALESCE(OLD.igtf, 'NULL')
            )
        );
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `invoices`
--

DROP TABLE IF EXISTS `invoices`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `invoices` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `invoice_number` int unsigned NOT NULL,
  `control_number` int unsigned NOT NULL,
  `account` int unsigned NOT NULL,
  `observation` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci,
  `anull_reason` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `invoice_state` varchar(50) COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'Activa',
  `period` int unsigned NOT NULL,
  `rate_date` date NOT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id_UNIQUE` (`id`),
  UNIQUE KEY `invoice_number_UNIQUE` (`invoice_number`),
  UNIQUE KEY `control_number_UNIQUE` (`control_number`),
  KEY `invoices_account_history_idx` (`account`),
  CONSTRAINT `invoices_account_history` FOREIGN KEY (`account`) REFERENCES `account_history` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `invoices`
--

LOCK TABLES `invoices` WRITE;
/*!40000 ALTER TABLE `invoices` DISABLE KEYS */;
/*!40000 ALTER TABLE `invoices` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `MANUAL_invoices_AFTER_INSERT` AFTER INSERT ON `invoices` FOR EACH ROW BEGIN
    IF @app_audit IS NULL THEN
        INSERT INTO binnacle (action) VALUES (
            CONCAT(
                'Una persona ha agregado manualmente una factura ',
                ' con los siguientes datos: ',
                ' id:', COALESCE(NEW.id, 'NULL'), ',',
                ' invoice_number:', COALESCE(NEW.invoice_number, 'NULL'), ',',
                ' control_number:', COALESCE(NEW.control_number, 'NULL'), ',',
                ' account:', COALESCE(NEW.account, 'NULL'), ',',
                ' observation:', COALESCE(NEW.observation, 'NULL'), ',',
                ' invoice_state:', COALESCE(NEW.invoice_state, 'NULL'), ',',
                ' period:', COALESCE(NEW.period, 'NULL'), ',',
                ' created_at:', COALESCE(NEW.created_at, 'NULL'), ',',
                ' rate_date:', COALESCE(NEW.rate_date, 'NULL')
            )
        );
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `MANUAL_invoices_AFTER_UPDATE` AFTER UPDATE ON `invoices` FOR EACH ROW BEGIN
    IF @app_audit IS NULL THEN
        INSERT INTO binnacle (action) VALUES (
            CONCAT(
                'Una persona ha modificado manualmente una factura de id ', 
                COALESCE(OLD.id, 'NULL'),
                ' con los siguientes datos: ',
                ' id:', COALESCE(OLD.id, 'NULL'), ' => ', COALESCE(NEW.id, 'NULL'), ',',
                ' invoice_number:', COALESCE(OLD.invoice_number, 'NULL'), ' => ', COALESCE(NEW.invoice_number, 'NULL'), ',',
                ' control_number:', COALESCE(OLD.control_number, 'NULL'), ' => ', COALESCE(NEW.control_number, 'NULL'), ',',
                ' account:', COALESCE(OLD.account, 'NULL'), ' => ', COALESCE(NEW.account, 'NULL'), ',',
                ' observation:', COALESCE(OLD.observation, 'NULL'), ' => ', COALESCE(NEW.observation, 'NULL'), ',',
                ' invoice_state:', COALESCE(OLD.invoice_state, 'NULL'), ' => ', COALESCE(NEW.invoice_state, 'NULL'), ',',
                ' period:', COALESCE(OLD.period, 'NULL'), ' => ', COALESCE(NEW.period, 'NULL'), ',',
                ' created_at:', COALESCE(OLD.created_at, 'NULL'), ' => ', COALESCE(NEW.created_at, 'NULL'), ',',
                ' rate_date:', COALESCE(OLD.rate_date, 'NULL'), ' => ', COALESCE(NEW.rate_date, 'NULL')
            )
        );
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `MANUAL_invoices_AFTER_DELETE` AFTER DELETE ON `invoices` FOR EACH ROW BEGIN
    IF @app_audit IS NULL THEN
        INSERT INTO binnacle (action) VALUES (
            CONCAT(
                'Una persona ha borrado manualmente una factura ',
                ' con los siguientes datos: ',
                ' id:', COALESCE(OLD.id, 'NULL'), ',',
                ' invoice_number:', COALESCE(OLD.invoice_number, 'NULL'), ',',
                ' control_number:', COALESCE(OLD.control_number, 'NULL'), ',',
                ' account:', COALESCE(OLD.account, 'NULL'), ',',
                ' observation:', COALESCE(OLD.observation, 'NULL'), ',',
                ' invoice_state:', COALESCE(OLD.invoice_state, 'NULL'), ',',
                ' period:', COALESCE(OLD.period, 'NULL'), ',',
                ' created_at:', COALESCE(OLD.created_at, 'NULL'), ',',
                ' rate_date:', COALESCE(OLD.rate_date, 'NULL')
            )
    );
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `iujo_banks`
--

DROP TABLE IF EXISTS `iujo_banks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `iujo_banks` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `bank` tinyint unsigned NOT NULL,
  `account_number` varchar(20) COLLATE utf8mb4_general_ci NOT NULL,
  `active` tinyint NOT NULL DEFAULT '1',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id_UNIQUE` (`id`),
  UNIQUE KEY `account_number_UNIQUE` (`account_number`)
) ENGINE=InnoDB AUTO_INCREMENT=47 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `iujo_banks`
--

LOCK TABLES `iujo_banks` WRITE;
/*!40000 ALTER TABLE `iujo_banks` DISABLE KEYS */;
INSERT INTO `iujo_banks` VALUES (43,22,'01234567890123456789',1,'2026-12-14 09:08:31');
/*!40000 ALTER TABLE `iujo_banks` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `login_history`
--

DROP TABLE IF EXISTS `login_history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `login_history` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `cedula` varchar(25) NOT NULL,
  `success` tinyint NOT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id_UNIQUE` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=314 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `login_history`
--

LOCK TABLES `login_history` WRITE;
/*!40000 ALTER TABLE `login_history` DISABLE KEYS */;
INSERT INTO `login_history` VALUES (1,'28019228',1,'2026-02-11 14:26:46'),(2,'28019228',1,'2026-02-11 14:26:59'),(3,'28019228',0,'2026-02-11 14:27:07'),(4,'28019228',0,'2026-02-11 14:27:22'),(5,'28019228',0,'2026-02-11 14:27:28'),(6,'28019228',0,'2026-02-11 14:28:15'),(7,'28019228',0,'2026-02-11 14:28:47'),(8,'28019228',0,'2026-02-11 14:31:10'),(9,'28019228',0,'2026-02-11 14:31:32'),(10,'28019228',0,'2026-02-11 14:31:48'),(11,'28019228',0,'2026-02-11 14:32:07'),(12,'28019228',1,'2026-02-11 15:25:18'),(13,'28019228',0,'2026-02-13 10:08:01'),(14,'28019228',0,'2026-02-13 10:08:05'),(15,'28019228',0,'2026-02-13 10:08:08'),(16,'31181474',1,'2026-02-13 10:16:31'),(17,'28019228',1,'2026-02-19 10:01:12'),(18,'29997652',1,'2026-03-06 08:05:32'),(19,'31181474',1,'2026-03-06 08:37:46'),(20,'31181474',1,'2026-03-06 08:54:00'),(21,'31181474',1,'2026-03-09 08:49:23'),(22,'31181474',1,'2026-03-10 08:42:51'),(23,'31181474',1,'2026-03-10 09:52:45'),(24,'31181474',1,'2026-03-10 14:02:58'),(25,'NuevaCajaSuper',1,'2026-03-11 15:52:50'),(26,'NuevaCajaSuper',1,'2026-03-11 15:53:08'),(27,'NuevaCajaSuper',1,'2026-03-12 07:23:23'),(28,'NuevaCajaSuper',1,'2026-03-12 09:22:32'),(29,'NuevaCajaSuper',1,'2026-03-12 14:15:29'),(30,'31181474',1,'2026-03-12 15:46:29'),(31,'NuevaCajaSuper',1,'2026-03-13 07:42:09'),(32,'NuevaCajaSuper',1,'2026-03-13 09:14:27'),(33,'31181474',1,'2026-03-13 09:28:13'),(34,'NuevaCajaSuper',1,'2026-03-13 09:34:09'),(35,'31181474',1,'2026-03-13 10:41:58'),(36,'31181474',1,'2026-03-13 11:02:54'),(37,'NuevaCajaSuper',1,'2026-03-13 13:49:26'),(38,'31181474',1,'2026-03-13 13:49:31'),(39,'31181474',1,'2026-03-13 15:48:42'),(40,'31181474',1,'2026-03-16 07:18:14'),(41,'31181474',1,'2026-03-16 08:36:16'),(42,'31181474',1,'2026-03-16 14:08:52'),(43,'31181474',1,'2026-03-16 15:15:03'),(44,'31181474',1,'2026-03-17 08:56:45'),(45,'NuevaCajaSuper',0,'2026-03-17 09:36:46'),(46,'NuevaCajaSuper',1,'2026-03-17 09:36:53'),(47,'31181474',1,'2026-03-17 09:56:08'),(48,'31181474',1,'2026-03-17 10:12:59'),(49,'NuevaCajaSuper',1,'2026-03-17 10:13:18'),(50,'28019228',1,'2026-03-17 10:29:38'),(51,'NuevaCajaSuper',1,'2026-03-17 10:41:03'),(52,'*53N14TU5R*',1,'2026-03-17 10:47:14'),(53,'NuevaCajaSuper',1,'2026-03-17 11:15:06'),(54,'NuevaCajaSuper',1,'2026-03-17 15:41:18'),(55,'28019228',1,'2026-09-03 11:31:14'),(56,'28019228',1,'2026-09-03 14:41:56'),(57,'NuevaCajaSuper',1,'2026-09-03 15:47:22'),(58,'28019228',1,'2026-09-03 15:47:29'),(59,'28019228',1,'2026-09-03 15:47:50'),(60,'28019228',1,'2026-09-03 15:48:15'),(61,'28019228',1,'2026-09-04 08:40:51'),(62,'28019228',1,'2026-09-04 09:14:29'),(63,'28019228',1,'2026-09-04 11:43:12'),(64,'28019228',1,'2026-09-08 08:13:20'),(65,'28019228',1,'2026-09-08 09:19:29'),(66,'28019228',1,'2026-09-08 10:41:02'),(67,'31181474',1,'2026-09-08 11:34:33'),(68,'28019228',1,'2026-09-08 13:31:49'),(69,'28019228',1,'2026-09-08 15:27:42'),(70,'28019228',1,'2026-09-09 08:01:57'),(71,'28019228',1,'2026-09-09 09:10:21'),(72,'28019228',0,'2026-09-09 11:31:13'),(73,'28019228',1,'2026-09-09 11:31:17'),(74,'29997652',1,'2026-09-09 11:31:26'),(75,'28019228',1,'2026-09-09 14:06:46'),(76,'29997652',1,'2026-09-09 14:10:55'),(77,'28019228',1,'2026-09-10 09:02:04'),(78,'28019228',1,'2026-09-10 10:20:16'),(79,'28019228',1,'2026-09-10 11:56:37'),(80,'28019228',1,'2026-09-10 13:57:19'),(81,'28019228',1,'2026-09-17 15:34:28'),(82,'26577195',1,'2026-09-17 15:44:15'),(83,'30676029',1,'2026-09-18 07:48:25'),(84,'28019228',1,'2026-09-18 07:48:36'),(85,'31297396',1,'2026-09-18 07:51:55'),(86,'31297396',1,'2026-09-18 10:49:37'),(87,'30676029',1,'2026-09-18 13:41:33'),(88,'28019228',1,'2026-09-18 14:26:49'),(89,'30676029',1,'2026-09-18 14:55:14'),(90,'28019228',1,'2026-09-18 15:43:16'),(91,'28019228',1,'2026-09-21 11:54:46'),(92,'28019228',1,'2026-09-21 14:32:57'),(93,'28019228',1,'2026-09-22 09:27:33'),(94,'28019228',1,'2026-09-22 11:10:50'),(95,'28019228',1,'2026-09-22 13:51:51'),(96,'28019228',1,'2026-09-22 15:02:31'),(97,'28019228',1,'2026-09-23 13:59:49'),(98,'28019228',1,'2026-09-23 15:47:51'),(99,'28019228',1,'2026-09-24 07:47:46'),(100,'28019228',1,'2026-09-24 10:33:29'),(101,'28019228',1,'2026-09-24 15:44:05'),(102,'28019228',1,'2026-09-25 07:48:59'),(103,'28019228',1,'2026-09-25 11:53:08'),(104,'28019228',1,'2026-09-25 13:39:59'),(105,'28019228',1,'2026-10-21 10:52:50'),(106,'28019228',1,'2026-10-21 14:37:19'),(107,'28019228',1,'2026-10-22 14:02:59'),(108,'28019228',1,'2026-10-23 08:10:44'),(109,'28019228',1,'2026-10-23 08:16:34'),(110,'28019228',1,'2026-10-23 08:16:56'),(111,'28019228',1,'2026-10-23 12:56:39'),(112,'28019228',1,'2026-10-23 15:27:07'),(113,'28019228',1,'2026-10-26 07:35:03'),(114,'28019228',1,'2026-10-27 10:48:12'),(115,'28019228',1,'2026-10-27 14:39:28'),(116,'28019228',1,'2026-10-27 15:27:11'),(117,'28019228',1,'2026-10-28 11:46:46'),(118,'28019228',1,'2026-10-28 14:58:54'),(119,'28019228',1,'2026-11-02 14:27:10'),(120,'28019228',1,'2026-11-03 08:43:53'),(121,'28019228',1,'2026-11-03 11:02:21'),(122,'28019228',1,'2026-11-03 11:50:38'),(123,'28019228',1,'2026-11-04 09:44:51'),(124,'28019228',1,'2026-11-04 11:35:56'),(125,'28019228',1,'2026-11-04 14:06:26'),(126,'28019228',1,'2026-11-05 10:43:09'),(127,'28019228',1,'2026-11-05 11:18:45'),(128,'28019228',1,'2026-11-05 11:19:49'),(129,'28720333',1,'2026-11-05 11:20:08'),(130,'28019228',1,'2026-11-05 14:15:22'),(131,'33496979',0,'2026-11-05 15:21:00'),(132,'31271779',0,'2026-11-05 15:21:03'),(133,'32714884',0,'2026-11-05 15:21:08'),(134,'32728000',0,'2026-11-05 15:21:13'),(135,'32958287',0,'2026-11-05 15:21:17'),(136,'31631379',0,'2026-11-05 15:21:21'),(137,'32398257',0,'2026-11-05 15:21:24'),(138,'31174308',0,'2026-11-05 15:21:28'),(139,'29693419',0,'2026-11-05 15:21:32'),(140,'32735691',0,'2026-11-05 15:21:35'),(141,'32781791',0,'2026-11-05 15:21:40'),(142,'32431963',0,'2026-11-05 15:21:43'),(143,'20941654',0,'2026-11-05 15:21:47'),(144,'29873787',0,'2026-11-05 15:21:52'),(145,'32572295',0,'2026-11-05 15:21:56'),(146,'30759253',0,'2026-11-05 15:22:00'),(147,'30716892',0,'2026-11-05 15:22:03'),(148,'27554751',0,'2026-11-05 15:22:06'),(149,'26799051',0,'2026-11-05 15:22:10'),(150,'30353443',1,'2026-11-05 15:22:15'),(151,'28019228',1,'2026-11-05 15:47:55'),(152,'28019228',1,'2026-11-06 10:41:28'),(153,'30353443',1,'2026-11-06 12:38:24'),(154,'28019228',1,'2026-11-06 15:05:19'),(155,'30353443',1,'2026-11-06 15:27:43'),(156,'29762740',0,'2026-11-06 16:06:03'),(157,'32714884',0,'2026-11-06 16:06:11'),(158,'29944926',0,'2026-11-06 16:06:17'),(159,'32431963',0,'2026-11-06 16:06:21'),(160,'32552376',0,'2026-11-06 16:06:25'),(161,'29762740',0,'2026-11-06 16:06:31'),(162,'28019228',1,'2026-11-09 10:47:10'),(163,'30353443',1,'2026-11-09 10:59:10'),(164,'28019228',1,'2026-11-12 07:21:34'),(165,'28019228',1,'2026-11-12 14:34:27'),(166,'30353443',1,'2026-11-12 14:53:59'),(167,'28019228',1,'2026-11-12 14:57:59'),(168,'30353443',1,'2026-11-12 15:16:24'),(169,'28019228',1,'2026-11-12 15:27:16'),(170,'30353443',1,'2026-11-12 15:28:33'),(171,'28019228',1,'2026-11-12 15:28:47'),(172,'28720333',1,'2026-11-12 15:28:59'),(173,'28019228',1,'2026-11-12 15:30:14'),(174,'28019228',1,'2026-11-13 15:14:41'),(175,'28113673',1,'2026-11-13 15:36:27'),(176,'28113673',1,'2026-11-13 15:37:49'),(177,'28113673',1,'2026-11-13 15:44:59'),(178,'28113673',1,'2026-11-13 15:46:18'),(179,'28113673',1,'2026-11-13 15:46:33'),(180,'28113673',1,'2026-11-13 15:46:38'),(181,'28113673',1,'2026-11-13 15:46:56'),(182,'28113673',1,'2026-11-13 15:47:04'),(183,'28113673',1,'2026-11-13 15:48:27'),(184,'28019228',1,'2026-11-13 15:49:02'),(185,'28019228',1,'2026-11-13 15:49:46'),(186,'28019228',1,'2026-11-13 15:50:07'),(187,'28019228',1,'2026-11-13 15:50:17'),(188,'31025775',1,'2026-11-13 15:50:25'),(189,'31025775',1,'2026-11-13 15:50:55'),(190,'28019228',1,'2026-11-16 15:16:48'),(191,'26577195',1,'2026-11-23 09:06:58'),(192,'31221679',1,'2026-11-23 09:12:58'),(193,'31221679',1,'2026-11-23 09:13:45'),(194,'31221679',1,'2026-11-23 09:14:17'),(195,'31221679',1,'2026-11-23 09:16:55'),(196,'31221679',1,'2026-11-23 09:17:04'),(197,'31221679',1,'2026-11-23 09:17:35'),(198,'31221679',1,'2026-11-23 09:17:43'),(199,'28019228',1,'2026-11-23 09:17:53'),(200,'28466582',1,'2026-11-23 09:19:22'),(201,'28019228',1,'2026-11-23 09:42:24'),(202,'28019228',1,'2026-11-23 10:14:53'),(203,'28019228',1,'2026-11-23 14:04:06'),(204,'28019228',1,'2026-11-23 15:09:40'),(205,'28019228',1,'2026-11-24 11:11:00'),(206,'28019228',1,'2026-11-24 11:55:08'),(207,'28019228',1,'2026-11-24 13:31:02'),(208,'28019228',1,'2026-11-25 08:12:22'),(209,'28019228',1,'2026-11-25 10:47:23'),(210,'28019228',1,'2026-11-25 14:37:51'),(211,'28019228',1,'2026-11-25 14:38:13'),(212,'28019228',1,'2026-11-25 14:38:40'),(213,'28019228',1,'2026-11-25 15:55:14'),(214,'28019228',1,'2026-11-25 15:55:59'),(215,'28019228',1,'2026-11-25 15:56:11'),(216,'28019228',1,'2026-11-25 15:56:40'),(217,'28019228',1,'2026-11-25 15:57:21'),(218,'28019228',1,'2026-11-25 15:57:24'),(219,'28019228',1,'2026-11-25 15:57:37'),(220,'28019228',1,'2026-11-25 15:57:49'),(221,'28019228',1,'2026-11-26 07:50:08'),(222,'12020454',1,'2026-11-26 08:05:31'),(223,'12020454',1,'2026-11-26 08:32:21'),(224,'28019228',1,'2026-11-26 08:59:09'),(225,'12020454',1,'2026-11-26 09:49:24'),(226,'28019228',1,'2026-11-26 09:49:32'),(227,'28019228',1,'2026-11-26 11:17:37'),(228,'28019228',1,'2026-11-26 12:11:42'),(229,'28019228',1,'2026-11-26 14:16:50'),(230,'28019228',1,'2026-11-27 09:01:27'),(231,'28019228',0,'2026-11-27 10:51:38'),(232,'28019228',1,'2026-11-27 10:51:43'),(233,'28019228',1,'2026-11-27 14:11:04'),(234,'28019228',1,'2026-11-27 15:22:48'),(235,'28019228',1,'2026-11-30 14:01:03'),(236,'28019228',1,'2026-12-01 08:29:03'),(237,'31297396',1,'2026-12-01 10:36:50'),(238,'28019228',1,'2026-12-01 10:37:21'),(239,'31297396',1,'2026-12-01 11:20:38'),(240,'28019228',1,'2026-12-01 11:20:44'),(241,'31297396',1,'2026-12-01 12:11:38'),(242,'28019228',1,'2026-12-01 15:16:37'),(243,'28019228',1,'2026-12-02 08:08:09'),(244,'31766434',0,'2026-12-02 10:14:22'),(245,'30353443',1,'2026-12-02 10:14:30'),(246,'30353443',1,'2026-12-02 10:24:34'),(247,'28019228',1,'2026-12-02 11:27:18'),(248,'28019228',1,'2026-12-03 08:01:30'),(249,'32599591',0,'2026-12-03 08:02:04'),(250,'32161933',0,'2026-12-03 08:02:08'),(251,'32958287',0,'2026-12-03 08:02:11'),(252,'32728000',0,'2026-12-03 08:02:14'),(253,'27524344',0,'2026-12-03 08:02:17'),(254,'29762740',0,'2026-12-03 08:02:21'),(255,'32722365',0,'2026-12-03 08:02:29'),(256,'32552376',0,'2026-12-03 08:02:34'),(257,'32714884',0,'2026-12-03 08:02:38'),(258,'32667657',1,'2026-12-03 08:02:42'),(259,'32667657',1,'2026-12-03 09:59:22'),(260,'32667657',1,'2026-12-03 10:43:00'),(261,'32667657',1,'2026-12-03 14:04:57'),(262,'32667657',1,'2026-12-03 14:39:51'),(263,'28019228',1,'2026-12-04 08:07:26'),(264,'32667657',1,'2026-12-04 08:07:55'),(265,'28019228',1,'2026-12-04 09:28:46'),(266,'32667657',1,'2026-12-04 10:31:09'),(267,'32667657',1,'2026-12-04 11:32:49'),(268,'32667657',1,'2026-12-04 13:22:20'),(269,'28019228',1,'2026-12-07 07:39:49'),(270,'28019228',1,'2026-12-07 08:34:20'),(271,'28019228',1,'2026-12-08 07:45:51'),(272,'32722365',1,'2026-12-08 08:16:17'),(273,'26007248',0,'2026-12-08 08:16:35'),(274,'31536032',1,'2026-12-08 08:18:08'),(275,'28019228',1,'2026-12-08 09:00:31'),(276,'26007248',1,'2026-12-08 09:01:12'),(277,'28019228',1,'2026-12-08 09:07:36'),(278,'31631285',1,'2026-12-08 09:18:04'),(279,'28019228',1,'2026-12-08 09:28:37'),(280,'32646322',1,'2026-12-08 09:42:43'),(281,'32864555',1,'2026-12-08 14:33:48'),(282,'28019228',1,'2026-12-09 08:35:10'),(283,'33144066',1,'2026-12-09 08:35:56'),(284,'30797526',1,'2026-12-09 09:15:48'),(285,'32571022',1,'2026-12-09 10:51:57'),(286,'30797526',1,'2026-12-09 11:45:42'),(287,'31536032',1,'2026-12-09 13:27:37'),(288,'28247922',0,'2026-12-09 13:33:36'),(289,'26577195',1,'2026-12-09 13:33:45'),(290,'28019228',1,'2026-12-11 07:08:14'),(291,'28019228',1,'2026-12-11 07:44:38'),(292,'31631285',1,'2026-12-11 07:45:25'),(293,'28019228',1,'2026-12-11 08:41:17'),(294,'33496985',1,'2026-12-11 08:41:50'),(295,'31536032',1,'2026-12-11 14:48:41'),(296,'28019228',1,'2026-12-14 08:22:37'),(297,'28019228',1,'2026-12-14 10:32:20'),(298,'28019228',1,'2026-12-14 11:41:23'),(299,'28019228',1,'2026-12-14 13:49:03'),(300,'32864555',1,'2026-12-14 15:06:14'),(301,'28019228',1,'2026-12-15 07:22:45'),(302,'33034306',1,'2026-12-15 07:26:14'),(303,'32646322',1,'2026-12-15 08:41:20'),(304,'32864555',1,'2026-12-15 10:11:48'),(305,'31631285',1,'2026-12-15 11:20:45'),(306,'30797526',1,'2026-12-15 13:29:57'),(307,'28019228',1,'2026-12-16 14:23:49'),(308,'30894943',1,'2026-12-16 14:24:41'),(309,'28019228',1,'2026-12-16 14:24:49'),(310,'32864555',1,'2026-12-16 15:19:45'),(311,'28019228',1,'2026-12-17 07:43:20'),(312,'32864555',1,'2026-12-17 07:43:49'),(313,'28019228',1,'2026-12-17 11:14:14');
/*!40000 ALTER TABLE `login_history` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `MANUAL_login_history_AFTER_INSERT` AFTER INSERT ON `login_history` FOR EACH ROW BEGIN
    IF @app_audit IS NULL THEN
        INSERT INTO binnacle (action) VALUES (
            CONCAT(
                'Una persona ha agregado manualmente un historial de login ',
                ' con los siguientes datos: ',
                ' id:', COALESCE(NEW.id, 'NULL'), ',',
                ' cedula:', COALESCE(NEW.cedula, 'NULL'), ',',
                ' success:', COALESCE(NEW.success, 'NULL'), ',',
                ' created_at:', COALESCE(NEW.created_at, 'NULL')
            )
        );
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `MANUAL_login_history_AFTER_UPDATE` AFTER UPDATE ON `login_history` FOR EACH ROW BEGIN
    IF @app_audit IS NULL THEN
        INSERT INTO binnacle (action) VALUES (
            CONCAT(
                'Una persona ha modificado manualmente un historial de login de id ', 
                COALESCE(OLD.id, 'NULL'),
                ' con los siguientes datos: ',
                ' id:', COALESCE(OLD.id, 'NULL'), ' => ', COALESCE(NEW.id, 'NULL'), ',',
                ' cedula:', COALESCE(OLD.cedula, 'NULL'), ' => ', COALESCE(NEW.cedula, 'NULL'), ',',
                ' success:', COALESCE(OLD.success, 'NULL'), ' => ', COALESCE(NEW.success, 'NULL'), ',',
                ' created_at:', COALESCE(OLD.created_at, 'NULL'), ' => ', COALESCE(NEW.created_at, 'NULL')
            )
        );
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `MANUAL_login_history_AFTER_DELETE` AFTER DELETE ON `login_history` FOR EACH ROW BEGIN
    IF @app_audit IS NULL THEN
        INSERT INTO binnacle (action) VALUES (
            CONCAT(
                'Una persona ha borrado manualmente una factura ',
                ' con los siguientes datos: ',
                ' id:', COALESCE(OLD.id, 'NULL'), ',',
                ' cedula:', COALESCE(OLD.cedula, 'NULL'), ',',
                ' success:', COALESCE(OLD.success, 'NULL'), ',',
                ' created_at:', COALESCE(OLD.created_at, 'NULL')
            )
    );
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `mobile_payments`
--

DROP TABLE IF EXISTS `mobile_payments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mobile_payments` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `bank` int unsigned NOT NULL,
  `phone_prefix` varchar(4) NOT NULL,
  `phone` varchar(11) NOT NULL,
  `document_letter` char(1) NOT NULL,
  `document_number` varchar(20) NOT NULL,
  `require_bank` tinyint NOT NULL DEFAULT '0',
  `require_ref` tinyint NOT NULL DEFAULT '0',
  `require_date` tinyint NOT NULL DEFAULT '0',
  `require_price` tinyint NOT NULL DEFAULT '0',
  `active` tinyint NOT NULL DEFAULT '1',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id_UNIQUE` (`id`),
  KEY `mobile_payment_bank_idx` (`bank`),
  CONSTRAINT `mobile_payment_bank` FOREIGN KEY (`bank`) REFERENCES `iujo_banks` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `mobile_payments`
--

LOCK TABLES `mobile_payments` WRITE;
/*!40000 ALTER TABLE `mobile_payments` DISABLE KEYS */;
INSERT INTO `mobile_payments` VALUES (9,43,'0416','3567008','V','28019228',1,1,1,1,1,'2026-12-14 14:05:39');
/*!40000 ALTER TABLE `mobile_payments` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `MANUAL_mobile_payments_AFTER_INSERT` AFTER INSERT ON `mobile_payments` FOR EACH ROW BEGIN
    IF @app_audit IS NULL THEN
        INSERT INTO binnacle (action) VALUES (
        CONCAT(
            'Una persona ha agregado manualmente un pago móvil',
            ' con los siguientes datos: ',
            ' id:', COALESCE(NEW.id, 'NULL'), ',',
            ' phone:', COALESCE(NEW.phone, 'NULL'), ',',
            ' bank:', COALESCE(NEW.bank, 'NULL'), ',',
            ' document_letter:', COALESCE(NEW.document_letter, 'NULL'), ',',
            ' document_number:', COALESCE(NEW.document_number, 'NULL'), ',',
            ' active:', COALESCE(NEW.active, 'NULL'), ',',
            ' created_at:', COALESCE(NEW.created_at, 'NULL')
        )
    );
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `MANUAL_mobile_payments_AFTER_UPDATE` AFTER UPDATE ON `mobile_payments` FOR EACH ROW BEGIN
    IF @app_audit IS NULL THEN
        INSERT INTO binnacle (action) VALUES (
            CONCAT(
                'Una persona ha modificado manualmente un pago móvil de id ', 
                COALESCE(OLD.id, 'NULL'),
                ' con los siguientes datos: ',
                ' id:', COALESCE(OLD.id, 'NULL'), ' => ', COALESCE(NEW.id, 'NULL'), ',',
                ' phone:', COALESCE(OLD.phone, 'NULL'), ' => ', COALESCE(NEW.phone, 'NULL'), ',',
                ' bank:', COALESCE(OLD.bank, 'NULL'), ' => ', COALESCE(NEW.bank, 'NULL'), ',',
                ' document_letter:', COALESCE(OLD.document_letter, 'NULL'), ' => ', COALESCE(NEW.document_letter, 'NULL'), ',',
                ' document_number:', COALESCE(OLD.document_number, 'NULL'), ' => ', COALESCE(NEW.document_number, 'NULL'), ',',
                ' active:', COALESCE(OLD.active, 'NULL'), ' => ', COALESCE(NEW.active, 'NULL'), ',',
                ' created_at:', COALESCE(OLD.created_at, 'NULL'), ' => ', COALESCE(NEW.created_at, 'NULL')
            )
        );
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `MANUAL_mobile_payments_AFTER_DELETE` AFTER DELETE ON `mobile_payments` FOR EACH ROW BEGIN
    IF @app_audit IS NULL THEN
        INSERT INTO binnacle (action) VALUES (
            CONCAT(
                'Una persona ha borrado manualmente un pago móvil',
                ' con los siguientes datos: ',
                ' id:', COALESCE(OLD.id, 'NULL'), ',',
                ' phone:', COALESCE(OLD.phone, 'NULL'), ',',
                ' bank:', COALESCE(OLD.bank, 'NULL'), ',',
                ' document_letter:', COALESCE(OLD.document_letter, 'NULL'), ',',
                ' document_number:', COALESCE(OLD.document_number, 'NULL'), ',',
                ' active:', COALESCE(OLD.active, 'NULL'), ',',
                ' created_at:', COALESCE(OLD.created_at, 'NULL')
            )
        );
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `notifications`
--

DROP TABLE IF EXISTS `notifications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `notifications` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `cedula` varchar(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `cedula_letter` char(1) COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'V',
  `message` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `viewed` tinyint NOT NULL DEFAULT '0',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id_UNIQUE` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=33 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notifications`
--

LOCK TABLES `notifications` WRITE;
/*!40000 ALTER TABLE `notifications` DISABLE KEYS */;
INSERT INTO `notifications` VALUES (1,'28019228','V','Tu pago remoto realizado el 25/09/2025fue actualizado al estado \"Aprobado\". Respuesta: Pago verificado exitosamente. Acuda al instituto para retirar su factura.',1,'2025-09-29 12:01:43'),(2,'28019228','V','Tu pago remoto realizado el 13/10/2025 fue actualizado al estado \"Aprobado\". Respuesta: Pago verificado exitosamente. Acuda al instituto para retirar su factura.',1,'2025-10-13 11:20:02'),(3,'28019228','V','Tu pago remoto realizado el 14/10/2025 fue actualizado al estado \"Aprobado\". Respuesta: Pago verificado exitosamente. Acuda al instituto para retirar su factura.',1,'2025-10-14 15:05:08'),(4,'28019228','V','Tu pago remoto realizado el 14/10/2025 fue actualizado al estado \"Aprobado\". Respuesta: Pago verificado exitosamente. Acuda al instituto para retirar su factura.',1,'2025-10-14 15:06:48'),(5,'28019228','V','Tu pago remoto realizado el 14/10/2025 fue actualizado al estado \"Aprobado\". Respuesta: Pago verificado exitosamente. Acuda al instituto para retirar su factura.',1,'2025-10-14 15:39:49'),(6,'28019228','V','Tu pago remoto realizado el 14/10/2025 fue actualizado al estado \"Aprobado\". Respuesta: Pago verificado exitosamente. Acuda al instituto para retirar su factura.',1,'2025-10-14 15:40:46'),(7,'29997652','V','Tu pago remoto realizado el 14/10/2025 fue actualizado al estado \"Aprobado\". Respuesta: Pago verificado exitosamente. Acuda al instituto para retirar su factura.',1,'2025-10-16 11:38:33'),(8,'29997652','V','Tu pago remoto realizado el 14/10/2025 fue actualizado al estado \"Aprobado\". Respuesta: Pago verificado exitosamente. Acuda al instituto para retirar su factura.',1,'2025-10-16 11:57:11'),(9,'28019228','V','Tu pago remoto realizado el 16/10/2025 fue actualizado al estado \"Aprobado\". Respuesta: Su pago ha sido conciliado, acuda al instituto para retirar su factura.',1,'2025-10-16 14:27:48'),(10,'28595433','V','Tu pago remoto realizado el 17/10/2025 fue actualizado al estado \"Aprobado\". Respuesta: Su pago ha sido conciliado, acuda al instituto para retirar su factura.',0,'2025-10-17 09:44:58'),(11,'31181474','V','Tu pago remoto realizado el 28/01/2026 fue actualizado al estado \"Rechazado\". Respuesta: Color de piel incorrecto',1,'2026-01-28 09:13:45'),(12,'31181474','V','Tu pago remoto realizado el 28/01/2026 fue actualizado al estado \"Aprobado\". Respuesta: Su pago ha sido conciliado, acuda al instituto para retirar su factura.',1,'2026-02-05 15:36:29'),(13,'31181474','V','Tu pago remoto realizado el 28/01/2026 fue actualizado al estado \"Rechazado\". Respuesta: asasdasd',1,'2026-02-05 15:36:47'),(14,'31181474','V','Tu pago remoto realizado el 28/01/2026 fue actualizado al estado \"Aprobado\". Respuesta: Su pago ha sido conciliado, acuda al instituto para retirar su factura.',1,'2026-02-05 15:36:52'),(15,'31181474','V','Tu pago remoto realizado el 28/01/2026 fue actualizado al estado \"Aprobado\". Respuesta: Su pago ha sido conciliado, acuda al instituto para retirar su factura.',1,'2026-02-05 15:37:01'),(16,'31181474','V','Tu pago remoto realizado el 10/02/2026 fue actualizado al estado \"Aprobado\". Respuesta: Su pago ha sido conciliado, acuda al instituto para retirar su factura.',1,'2026-02-10 15:19:59'),(17,'31181474','V','Tu pago remoto realizado el 28/01/2026 fue actualizado al estado \"Aprobado\". Respuesta: Su pago ha sido conciliado.',1,'2026-03-06 08:53:39'),(18,'31181474','V','Tu pago remoto realizado el 28/01/2026 fue actualizado al estado \"Conciliado\". Respuesta: Su pago ha sido conciliado.',1,'2026-03-11 14:54:37'),(19,'31181474','V','Tu pago remoto realizado el 28/01/2026 fue actualizado al estado \"Rechazado\". Respuesta: El pago móvil nunca cayó',1,'2026-03-11 14:57:59'),(20,'31181474','V','Tu pago remoto realizado el 28/01/2026 fue actualizado al estado \"Rechazado\". Respuesta: El pago móvil nunca cayó',1,'2026-03-11 14:58:14'),(21,'31181474','V','Tu pago remoto realizado el 28/01/2026 fue actualizado al estado \"Rechazado\". Respuesta: Muy complicao',1,'2026-03-11 15:01:06'),(22,'31181474','V','Tu pago remoto realizado el 28/01/2026 fue actualizado al estado \"Rechazado\". Respuesta: asdada',1,'2026-03-11 15:01:13'),(23,'31181474','V','Tu pago remoto realizado el 28/01/2026 fue actualizado al estado \"Conciliado\". Respuesta: Su pago ha sido conciliado.',1,'2026-03-12 07:47:05'),(24,'31181474','V','Tu pago remoto realizado el 28/01/2026 fue actualizado al estado \"Conciliado\". Respuesta: Su pago ha sido conciliado.',1,'2026-03-12 09:33:47'),(25,'31181474','V','Tu pago remoto realizado el 28/01/2026 fue actualizado al estado \"Conciliado\". Respuesta: Su pago ha sido conciliado.',1,'2026-03-12 09:36:22'),(26,'31181474','V','Tu pago remoto realizado el 28/01/2026 fue actualizado al estado \"Conciliado\". Respuesta: Su pago ha sido conciliado.',1,'2026-03-12 11:18:46'),(27,'31181474','V','Tu pago remoto realizado el 28/01/2026 fue actualizado al estado \"Rechazado\". Respuesta: mamalo',1,'2026-03-12 11:19:07'),(28,'31181474','V','Tu pago remoto realizado el 28/01/2026 fue actualizado al estado \"Conciliado\". Respuesta: Su pago ha sido conciliado.',1,'2026-03-12 11:21:52'),(29,'31181474','V','Tu pago remoto realizado el 17/03/2026 fue actualizado al estado \"Conciliado\". Respuesta: Su pago ha sido conciliado.',0,'2026-03-17 10:17:05'),(30,'30353443','V','Tu pago remoto realizado el 05/11/2026 fue actualizado al estado \"Conciliado\". Respuesta: Su pago ha sido conciliado.',1,'2026-11-05 15:34:21'),(31,'30353443','V','Tu pago remoto realizado el 06/11/2026 fue actualizado al estado \"Conciliado\". Respuesta: Su pago ha sido conciliado.',1,'2026-11-06 15:50:12'),(32,'30353443','V','Tu pago remoto realizado el 12/11/2026 fue actualizado al estado \"Conciliado\". Respuesta: Su pago ha sido conciliado.',1,'2026-11-12 14:59:17');
/*!40000 ALTER TABLE `notifications` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `MANUAL_notifications_AFTER_INSERT` AFTER INSERT ON `notifications` FOR EACH ROW BEGIN
    IF @app_audit IS NULL THEN
        INSERT INTO binnacle (action) VALUES (
            CONCAT(
                'Una persona ha agregado manualmente una notificación ',
                ' con los siguientes datos: ',
                ' id:', COALESCE(NEW.id, 'NULL'), ',',
                ' cedula:', COALESCE(NEW.cedula, 'NULL'), ',',
                ' message:', COALESCE(NEW.message, 'NULL'), ',',
                ' viewed:', COALESCE(NEW.viewed, 'NULL'), ',',
                ' created_at:', COALESCE(NEW.created_at, 'NULL')
            )
        );
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `MANUAL_notifications_AFTER_UPDATE` AFTER UPDATE ON `notifications` FOR EACH ROW BEGIN
    IF @app_audit IS NULL THEN
        INSERT INTO binnacle (action) VALUES (
            CONCAT(
                'Una persona ha modificado manualmente una notificación de id ', 
                COALESCE(OLD.id, 'NULL'),
                ' con los siguientes datos: ',
                ' id:', COALESCE(OLD.id, 'NULL'), ' => ', COALESCE(NEW.id, 'NULL'), ',',
                ' cedula:', COALESCE(OLD.cedula, 'NULL'), ' => ', COALESCE(NEW.cedula, 'NULL'), ',',
                ' message:', COALESCE(OLD.message, 'NULL'), ' => ', COALESCE(NEW.message, 'NULL'), ',',
                ' viewed:', COALESCE(OLD.viewed, 'NULL'), ' => ', COALESCE(NEW.viewed, 'NULL'), ',',
                ' created_at:', COALESCE(OLD.created_at, 'NULL'), ' => ', COALESCE(NEW.created_at, 'NULL')
            )
        );
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `MANUAL_notifications_AFTER_DELETE` AFTER DELETE ON `notifications` FOR EACH ROW BEGIN
    IF @app_audit IS NULL THEN
        INSERT INTO binnacle (action) VALUES (
            CONCAT(
                'Una persona ha borrado manualmente una notificación',
                ' con los siguientes datos: ',
                ' id:', COALESCE(OLD.id, 'NULL'), ',',
                ' cedula:', COALESCE(OLD.cedula, 'NULL'), ',',
                ' message:', COALESCE(OLD.message, 'NULL'), ',',
                ' viewed:', COALESCE(OLD.viewed, 'NULL'), ',',
                ' created_at:', COALESCE(OLD.created_at, 'NULL')
            )
        );
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `payment_method_types`
--

DROP TABLE IF EXISTS `payment_method_types`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payment_method_types` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `document_number` tinyint NOT NULL DEFAULT '0',
  `bank` tinyint NOT NULL DEFAULT '0',
  `sale_point` tinyint NOT NULL DEFAULT '0',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id_UNIQUE` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payment_method_types`
--

LOCK TABLES `payment_method_types` WRITE;
/*!40000 ALTER TABLE `payment_method_types` DISABLE KEYS */;
INSERT INTO `payment_method_types` VALUES (1,'Efectivo',0,0,0,'2025-07-23 09:33:50'),(2,'Transferencia',1,1,0,'2025-07-23 09:33:50'),(3,'Pago móvil',1,1,0,'2025-07-23 09:33:50'),(4,'Tarjeta de déb',1,1,1,'2025-09-08 08:36:28');
/*!40000 ALTER TABLE `payment_method_types` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `MANUAL_payment_method_types_AFTER_INSERT` AFTER INSERT ON `payment_method_types` FOR EACH ROW BEGIN
    IF @app_audit IS NULL THEN
        INSERT INTO binnacle (action) VALUES (
            CONCAT(
                'Una persona ha agregado manualmente un método de pago',
                ' con los siguientes datos: ',
                ' id:', COALESCE(NEW.id, 'NULL'), ',',
                ' name:', COALESCE(NEW.name, 'NULL'), ',',
                ' created_at:', COALESCE(NEW.created_at, 'NULL')
            )
        );
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `MANUAL_payment_method_types_AFTER_UPDATE` AFTER UPDATE ON `payment_method_types` FOR EACH ROW BEGIN
    IF @app_audit IS NULL THEN
        INSERT INTO binnacle (action) VALUES (
            CONCAT(
                'Una persona ha modificado manualmente un método de pago de id ', 
                COALESCE(OLD.id, 'NULL'),
                ' con los siguientes datos: ',
                ' id:', COALESCE(OLD.id, 'NULL'), ' => ', COALESCE(NEW.id, 'NULL'), ',',
                ' name:', COALESCE(OLD.name, 'NULL'), ' => ', COALESCE(NEW.name, 'NULL'), ',',
                ' created_at:', COALESCE(OLD.created_at, 'NULL'), ' => ', COALESCE(NEW.created_at, 'NULL')
            )
        );
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `MANUAL_payment_method_types_AFTER_DELETE` AFTER DELETE ON `payment_method_types` FOR EACH ROW BEGIN
    IF @app_audit IS NULL THEN
        INSERT INTO binnacle (action) VALUES (
            CONCAT(
                'Una persona ha borrado manualmente un método de pago',
                ' con los siguientes datos: ',
                ' id:', COALESCE(OLD.id, 'NULL'), ',',
                ' name:', COALESCE(OLD.name, 'NULL'), ',',
                ' created_at:', COALESCE(OLD.created_at, 'NULL')
            )
        );
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `period_ranges`
--

DROP TABLE IF EXISTS `period_ranges`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `period_ranges` (
  `id` int NOT NULL AUTO_INCREMENT,
  `period` int NOT NULL,
  `start_month` int NOT NULL,
  `end_month` int NOT NULL,
  `first_semester_extra_month` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id_UNIQUE` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `period_ranges`
--

LOCK TABLES `period_ranges` WRITE;
/*!40000 ALTER TABLE `period_ranges` DISABLE KEYS */;
INSERT INTO `period_ranges` VALUES (1,49,7,11,1,'2026-11-03 11:04:00'),(2,50,12,5,0,'2026-11-03 11:54:36'),(3,48,2,6,0,'2026-11-04 14:53:05'),(4,47,9,1,0,'2026-11-05 11:21:56'),(5,46,3,8,0,'2026-11-05 11:22:11'),(6,45,10,2,0,'2026-11-05 11:22:25'),(7,43,5,9,0,'2026-11-05 11:22:37'),(8,42,12,4,0,'2026-11-05 11:22:49'),(9,41,7,11,0,'2026-11-05 11:23:18'),(10,40,2,6,0,'2026-11-05 11:23:31'),(11,39,9,1,0,'2026-11-05 11:23:48'),(12,38,3,8,0,'2026-11-05 11:24:03'),(13,37,9,2,0,'2026-11-05 11:24:32'),(14,36,3,8,0,'2026-11-05 11:24:44'),(15,35,9,2,0,'2026-11-05 11:25:02'),(16,34,3,8,0,'2026-11-05 11:25:17');
/*!40000 ALTER TABLE `period_ranges` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_categories`
--

DROP TABLE IF EXISTS `product_categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_categories` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id_UNIQUE` (`id`),
  UNIQUE KEY `name_UNIQUE` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_categories`
--

LOCK TABLES `product_categories` WRITE;
/*!40000 ALTER TABLE `product_categories` DISABLE KEYS */;
INSERT INTO `product_categories` VALUES (1,'Mensualidad','2026-12-01 12:53:59');
/*!40000 ALTER TABLE `product_categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_history`
--

DROP TABLE IF EXISTS `product_history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_history` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `product` int unsigned NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `current` tinyint NOT NULL DEFAULT '1',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id_UNIQUE` (`id`),
  KEY `product_history_product_idx` (`product`),
  CONSTRAINT `product_history_product` FOREIGN KEY (`product`) REFERENCES `products` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=35 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_history`
--

LOCK TABLES `product_history` WRITE;
/*!40000 ALTER TABLE `product_history` DISABLE KEYS */;
INSERT INTO `product_history` VALUES (3,3,10.00,0,'2023-01-30 00:00:00'),(4,4,0.00,0,'2025-09-05 10:21:54'),(5,5,0.00,0,'2025-09-05 15:09:16'),(6,6,0.00,0,'2025-09-05 15:10:15'),(14,1,30.00,0,'2023-01-30 00:00:00'),(15,1,35.00,0,'2023-06-19 00:00:00'),(16,1,40.00,0,'2023-11-27 00:00:00'),(17,1,40.00,0,'2024-05-06 00:00:00'),(18,1,40.00,0,'2024-10-14 00:00:00'),(19,1,40.00,0,'2025-03-17 00:00:00'),(20,1,45.00,0,'2025-09-01 00:00:00'),(21,1,45.00,0,'2026-02-02 00:00:00'),(22,1,50.00,0,'2026-06-22 00:00:00'),(23,3,15.00,0,'2026-06-22 00:00:00'),(24,6,0.00,0,'2026-12-02 08:08:37'),(25,6,0.00,0,'2026-12-02 08:08:40'),(26,9,3.00,0,'2026-12-02 09:09:09'),(27,9,3.00,0,'2026-12-02 10:11:44'),(28,9,3.00,1,'2026-12-08 09:29:33'),(29,6,0.00,1,'2026-12-08 09:38:44'),(30,4,0.00,1,'2026-12-08 09:39:58'),(31,3,15.00,1,'2026-12-08 09:40:36'),(32,1,50.00,0,'2026-12-08 09:41:19'),(33,1,50.00,1,'2026-12-08 09:41:44'),(34,5,0.00,1,'2026-12-08 09:42:31');
/*!40000 ALTER TABLE `product_history` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `MANUAL_product_history_AFTER_INSERT` AFTER INSERT ON `product_history` FOR EACH ROW BEGIN
    IF @app_audit IS NULL THEN
        INSERT INTO binnacle (action) VALUES (
            CONCAT(
                'Una persona ha agregado manualmente un historial de producto',
                ' con los siguientes datos: ',
                ' id:', COALESCE(NEW.id, 'NULL'), ',',
                ' product:', COALESCE(NEW.product, 'NULL'), ',',
                ' price:', COALESCE(NEW.price, 'NULL'), ',',
                ' current:', COALESCE(NEW.current, 'NULL'), ',',
                ' created_at:', COALESCE(NEW.created_at, 'NULL')
            )
        );
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `MANUAL_product_history_AFTER_UPDATE` AFTER UPDATE ON `product_history` FOR EACH ROW BEGIN
    IF @app_audit IS NULL THEN
        INSERT INTO binnacle (action) VALUES (
            CONCAT(
                'Una persona ha modificado manualmente un historial de producto de id ', 
                COALESCE(OLD.id, 'NULL'),
                ' con los siguientes datos: ',
                ' id:', COALESCE(OLD.id, 'NULL'), ' => ', COALESCE(NEW.id, 'NULL'), ',',
                ' product:', COALESCE(OLD.product, 'NULL'), ' => ', COALESCE(NEW.product, 'NULL'), ',',
                ' price:', COALESCE(OLD.price, 'NULL'), ' => ', COALESCE(NEW.price, 'NULL'), ',',
                ' current:', COALESCE(OLD.current, 'NULL'), ' => ', COALESCE(NEW.current, 'NULL'), ',',
                ' created_at:', COALESCE(OLD.created_at, 'NULL'), ' => ', COALESCE(NEW.created_at, 'NULL')
            )
            );
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `MANUAL_product_history_AFTER_DELETE` AFTER DELETE ON `product_history` FOR EACH ROW BEGIN
    IF @app_audit IS NULL THEN
        INSERT INTO binnacle (action) VALUES (
            CONCAT(
                'Una persona ha borrado manualmente un historial de producto',
                ' con los siguientes datos: ',
                ' id:', COALESCE(OLD.id, 'NULL'), ',',
                ' product:', COALESCE(OLD.product, 'NULL'), ',',
                ' price:', COALESCE(OLD.price, 'NULL'), ',',
                ' current:', COALESCE(OLD.current, 'NULL'), ',',
                ' created_at:', COALESCE(OLD.created_at, 'NULL')
            )
        );
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `products`
--

DROP TABLE IF EXISTS `products`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `products` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `help` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `category` int unsigned NOT NULL,
  `remotable` tinyint NOT NULL DEFAULT '1',
  `active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id_UNIQUE` (`id`),
  UNIQUE KEY `name_UNIQUE` (`name`),
  KEY `products_prodcut_category_idx` (`category`),
  CONSTRAINT `products_product_category` FOREIGN KEY (`category`) REFERENCES `product_categories` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products`
--

LOCK TABLES `products` WRITE;
/*!40000 ALTER TABLE `products` DISABLE KEYS */;
INSERT INTO `products` VALUES (1,'Mensualidad','El pago completo correspondiente a una mensualidad. No se puede pagar si se tiene una mora, debe pagar la mora primero.',1,1,1,'2025-07-23 10:37:23'),(3,'FOC','Pago de Formación Complementaria correspondiente a una de las materias FOC inscritas en un periodo.',1,1,1,'2025-07-23 10:38:00'),(4,'Diferencia Mensualidad','El monto correspondiente a la mora de la mensualidad una vez sobrepasado el día tope.',1,1,1,'2025-09-05 10:21:54'),(5,'Saldo Mensualidad','Monto restante para finalizar el pago de una mensualidad luego de un abono anteriormente registrado.',1,1,1,'2025-09-05 15:09:16'),(6,'Abono Mensualidad','Monto que se desea abonar a una mensualidad. No se puede abonar si se tiene una mora, debe pagar la mora primero.',1,1,1,'2025-09-05 15:10:15'),(9,'Cinta','Cinta de color para vestir el carnet',1,1,1,'2026-12-02 09:09:09');
/*!40000 ALTER TABLE `products` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `MANUAL_products_AFTER_INSERT` AFTER INSERT ON `products` FOR EACH ROW BEGIN
    IF @app_audit IS NULL THEN
        INSERT INTO binnacle (action) VALUES (
            CONCAT(
                'Una persona ha agregado manualmente un producto',
                ' con los siguientes datos: ',
                ' id:', COALESCE(NEW.id, 'NULL'), ',',
                ' name:', COALESCE(NEW.name, 'NULL'), ',',
                ' active:', COALESCE(NEW.active, 'NULL'), ',',
                ' created_at:', COALESCE(NEW.created_at, 'NULL')
            )
        );
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `MANUAL_products_AFTER_UPDATE` AFTER UPDATE ON `products` FOR EACH ROW BEGIN
    IF @app_audit IS NULL THEN
        INSERT INTO binnacle (action) VALUES (
            CONCAT(
                'Una persona ha modificado manualmente un producto de id ', 
                COALESCE(OLD.id, 'NULL'),
                ' con los siguientes datos: ',
                ' id:', COALESCE(OLD.id, 'NULL'), ' => ', COALESCE(NEW.id, 'NULL'), ',',
                ' name:', COALESCE(OLD.name, 'NULL'), ' => ', COALESCE(NEW.name, 'NULL'), ',',
                ' active:', COALESCE(OLD.active, 'NULL'), ' => ', COALESCE(NEW.active, 'NULL'), ',',
                ' created_at:', COALESCE(OLD.created_at, 'NULL'), ' => ', COALESCE(NEW.created_at, 'NULL')
            )
        );
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `MANUAL_products_AFTER_DELETE` AFTER DELETE ON `products` FOR EACH ROW BEGIN
    IF @app_audit IS NULL THEN
        INSERT INTO binnacle (action) VALUES (
            CONCAT(
                'Una persona ha borrado manualmente un producto',
                ' con los siguientes datos: ',
                ' id:', COALESCE(OLD.id, 'NULL'), ',',
                ' name:', COALESCE(OLD.name, 'NULL'), ',',
                ' active:', COALESCE(OLD.active, 'NULL'), ',',
                ' created_at:', COALESCE(OLD.created_at, 'NULL')
            )
            );
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `remote_payments`
--

DROP TABLE IF EXISTS `remote_payments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `remote_payments` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `invoice` int unsigned NOT NULL,
  `payment_method_type` varchar(50) NOT NULL,
  `payment_method` int unsigned NOT NULL,
  `capture` varchar(45) NOT NULL,
  `ref` varchar(40) NOT NULL,
  `document` varchar(30) NOT NULL,
  `document_letter` char(1) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id_UNIQUE` (`id`),
  KEY `remote_payments_invoice_idx` (`invoice`),
  CONSTRAINT `remote_payments_invoice` FOREIGN KEY (`invoice`) REFERENCES `invoices` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=41 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `remote_payments`
--

LOCK TABLES `remote_payments` WRITE;
/*!40000 ALTER TABLE `remote_payments` DISABLE KEYS */;
/*!40000 ALTER TABLE `remote_payments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `roles`
--

DROP TABLE IF EXISTS `roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `roles` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id_UNIQUE` (`id`),
  UNIQUE KEY `name_UNIQUE` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `roles`
--

LOCK TABLES `roles` WRITE;
/*!40000 ALTER TABLE `roles` DISABLE KEYS */;
INSERT INTO `roles` VALUES (1,'Cajero','2025-07-23 09:30:19'),(2,'Supervisor','2025-07-23 09:30:19'),(4,'Super','2025-08-29 14:40:51'),(5,'SENIAT','2025-01-30 15:43:42'),(6,'Administrador','2026-11-25 14:31:26');
/*!40000 ALTER TABLE `roles` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `MANUAL_roles_AFTER_INSERT` AFTER INSERT ON `roles` FOR EACH ROW BEGIN
    IF @app_audit IS NULL THEN
        INSERT INTO binnacle (action) VALUES (
            CONCAT(
                'Una persona ha agregado manualmente un rol',
                ' con los siguientes datos: ',
                ' id:', COALESCE(NEW.id, 'NULL'), ',',
                ' name:', COALESCE(NEW.name, 'NULL'), ',',
                ' created_at:', COALESCE(NEW.created_at, 'NULL')
            )
        );
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `MANUAL_roles_AFTER_UPDATE` AFTER UPDATE ON `roles` FOR EACH ROW BEGIN
    IF @app_audit IS NULL THEN
        INSERT INTO binnacle (action) VALUES (
            CONCAT(
                'Una persona ha modificado manualmente un rol de id ', 
                COALESCE(OLD.id, 'NULL'),
                ' con los siguientes datos: ',
                ' id:', COALESCE(OLD.id, 'NULL'), ' => ', COALESCE(NEW.id, 'NULL'), ',',
                ' name:', COALESCE(OLD.name, 'NULL'), ' => ', COALESCE(NEW.name, 'NULL'), ',',
                ' created_at:', COALESCE(OLD.created_at, 'NULL'), ' => ', COALESCE(NEW.created_at, 'NULL')
            )
        );
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `MANUAL_roles_AFTER_DELETE` AFTER DELETE ON `roles` FOR EACH ROW BEGIN
    IF @app_audit IS NULL THEN
        INSERT INTO binnacle (action) VALUES (
            CONCAT(
                'Una persona ha borrado manualmente un rol',
                ' con los siguientes datos: ',
                ' id:', COALESCE(OLD.id, 'NULL'), ',',
                ' name:', COALESCE(OLD.name, 'NULL'), ',',
                ' created_at:', COALESCE(OLD.created_at, 'NULL')
            )
        );
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `sale_points`
--

DROP TABLE IF EXISTS `sale_points`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sale_points` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `code` varchar(9) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `bank` int unsigned NOT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id_UNIQUE` (`id`),
  UNIQUE KEY `code_UNIQUE` (`code`),
  KEY `sale_points_banks_idx` (`bank`),
  CONSTRAINT `sale_points_banks` FOREIGN KEY (`bank`) REFERENCES `iujo_banks` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sale_points`
--

LOCK TABLES `sale_points` WRITE;
/*!40000 ALTER TABLE `sale_points` DISABLE KEYS */;
/*!40000 ALTER TABLE `sale_points` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `MANUAL_sale_points_AFTER_INSERT` AFTER INSERT ON `sale_points` FOR EACH ROW BEGIN
    IF @app_audit IS NULL THEN
        INSERT INTO binnacle (action) VALUES (
            CONCAT(
                'Una persona ha agregado manualmente un punto de venta',
                ' con los siguientes datos: ',
                ' id:', COALESCE(NEW.id, 'NULL'), ',',
                ' code:', COALESCE(NEW.code, 'NULL'), ',',
                ' bank:', COALESCE(NEW.bank, 'NULL'), ',',
                ' created_at:', COALESCE(NEW.created_at, 'NULL')
            )
        );
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `MANUAL_sale_points_AFTER_UPDATE` AFTER UPDATE ON `sale_points` FOR EACH ROW BEGIN
    IF @app_audit IS NULL THEN
        INSERT INTO binnacle (action) VALUES (
            CONCAT(
                'Una persona ha modificado manualmente un punto de venta de id ', 
                COALESCE(OLD.id, 'NULL'),
                ' con los siguientes datos: ',
                'id:', COALESCE(OLD.id, 'NULL'), ' => ', COALESCE(NEW.id, 'NULL'), ',',
                'code:', COALESCE(OLD.code, 'NULL'), ' => ', COALESCE(NEW.code, 'NULL'), ',',
                'bank:', COALESCE(OLD.bank, 'NULL'), ' => ', COALESCE(NEW.bank, 'NULL'), ',',
                'created_at:', COALESCE(OLD.created_at, 'NULL'), ' => ', COALESCE(NEW.created_at, 'NULL')
            )
        );
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `MANUAL_sale_points_AFTER_DELETE` AFTER DELETE ON `sale_points` FOR EACH ROW BEGIN
    IF @app_audit IS NULL THEN
        INSERT INTO binnacle (action) VALUES (
            CONCAT(
                'Una persona ha borrado manualmente un punto de venta',
                ' con los siguientes datos: ',
                ' id:', COALESCE(OLD.id, 'NULL'), ',',
                ' code:', COALESCE(OLD.code, 'NULL'), ',',
                ' bank:', COALESCE(OLD.bank, 'NULL'), ',',
                ' created_at:', COALESCE(OLD.created_at, 'NULL')
            )
        );
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `scholarships`
--

DROP TABLE IF EXISTS `scholarships`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `scholarships` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id_UNIQUE` (`id`),
  UNIQUE KEY `name_UNIQUE` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `scholarships`
--

LOCK TABLES `scholarships` WRITE;
/*!40000 ALTER TABLE `scholarships` DISABLE KEYS */;
INSERT INTO `scholarships` VALUES (1,'Amigos del IUJO','2025-07-23 10:18:29'),(2,'Bequita','2026-01-23 14:21:06');
/*!40000 ALTER TABLE `scholarships` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `MANUAL_scholarships_AFTER_INSERT` AFTER INSERT ON `scholarships` FOR EACH ROW BEGIN
    IF @app_audit IS NULL THEN
        INSERT INTO binnacle (action) VALUES (
            CONCAT(
                'Una persona ha agregado manualmente una beca',
                ' con los siguientes datos: ',
                ' id:', COALESCE(NEW.id, 'NULL'), ',',
                ' name:', COALESCE(NEW.name, 'NULL'), ',',
                ' created_at:', COALESCE(NEW.created_at, 'NULL')
            )
            );
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `MANUAL_scholarships_AFTER_UPDATE` AFTER UPDATE ON `scholarships` FOR EACH ROW BEGIN
        IF @app_audit IS NULL THEN
            INSERT INTO binnacle (action) VALUES (
            CONCAT(
                'Una persona ha modificado manualmente una beca de id ', 
                COALESCE(OLD.id, 'NULL'),
                ' con los siguientes datos: ',
                ' id:', COALESCE(OLD.id, 'NULL'), ' => ', COALESCE(NEW.id, 'NULL'), ',',
                ' name:', COALESCE(OLD.name, 'NULL'), ' => ', COALESCE(NEW.name, 'NULL'), ',',
                ' created_at:', COALESCE(OLD.created_at, 'NULL'), ' => ', COALESCE(NEW.created_at, 'NULL')
            )
        );
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `MANUAL_scholarships_AFTER_DELETE` AFTER DELETE ON `scholarships` FOR EACH ROW BEGIN
    IF @app_audit IS NULL THEN
        INSERT INTO binnacle (action) VALUES (
            CONCAT(
                'Una persona ha borrado manualmente una beca',
                ' con los siguientes datos: ',
                ' id:', COALESCE(OLD.id, 'NULL'), ',',
                ' name:', COALESCE(OLD.name, 'NULL'), ',',
                ' created_at:', COALESCE(OLD.created_at, 'NULL')
            )
        );
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `self_data`
--

DROP TABLE IF EXISTS `self_data`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `self_data` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `fullname` varchar(255) NOT NULL,
  `city` varchar(255) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id_UNIQUE` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `self_data`
--

LOCK TABLES `self_data` WRITE;
/*!40000 ALTER TABLE `self_data` DISABLE KEYS */;
INSERT INTO `self_data` VALUES (1,'Instituto Universitario Jesús Obrero Extensión Barquisimeto','Barquisimeto');
/*!40000 ALTER TABLE `self_data` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `MANUAL_self_data_AFTER_INSERT` AFTER INSERT ON `self_data` FOR EACH ROW BEGIN
    IF @app_audit IS NULL THEN
        INSERT INTO binnacle (action) VALUES (
            CONCAT(
                'Una persona ha agregado manualmente una información propia ',
                ' con los siguientes datos: ',
                ' id:', COALESCE(NEW.id, 'NULL'), ',',
                ' fullname:', COALESCE(NEW.fullname, 'NULL'), ',',
                ' city:', COALESCE(NEW.city, 'NULL')
            )
        );
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `MANUAL_self_data_AFTER_UPDATE` AFTER UPDATE ON `self_data` FOR EACH ROW BEGIN
    IF @app_audit IS NULL THEN
        INSERT INTO binnacle (action) VALUES (
            CONCAT(
                'Una persona ha modificado manualmente una información propia de id ', 
                COALESCE(OLD.id, 'NULL'),
                ' con los siguientes datos: ',
                ' id:', COALESCE(OLD.id, 'NULL'), ' => ', COALESCE(NEW.id, 'NULL'), ',',
                ' fullname:', COALESCE(OLD.fullname, 'NULL'), ' => ', COALESCE(NEW.fullname, 'NULL'), ',',
                ' city:', COALESCE(OLD.city, 'NULL'), ' => ', COALESCE(NEW.city, 'NULL')
            )
        );
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `MANUAL_self_data_AFTER_DELETE` AFTER DELETE ON `self_data` FOR EACH ROW BEGIN
    IF @app_audit IS NULL THEN
        INSERT INTO binnacle (action) VALUES (
            CONCAT(
                'Una persona ha borrado manualmente una información propia',
                ' con los siguientes datos: ',
                ' id:', COALESCE(OLD.id, 'NULL'), ',',
                ' fullname:', COALESCE(OLD.fullname, 'NULL'), ',',
                ' city:', COALESCE(OLD.city, 'NULL')
            ));
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `transfers`
--

DROP TABLE IF EXISTS `transfers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `transfers` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `bank` int unsigned NOT NULL,
  `document_letter` char(1) NOT NULL,
  `document_number` varchar(45) NOT NULL,
  `phone_prefix` varchar(4) NOT NULL,
  `phone` varchar(11) NOT NULL,
  `active` tinyint NOT NULL DEFAULT '1',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `require_bank` tinyint(1) NOT NULL DEFAULT '0',
  `require_ref` tinyint(1) NOT NULL DEFAULT '0',
  `require_date` tinyint(1) NOT NULL DEFAULT '0',
  `require_price` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `id_UNIQUE` (`id`),
  KEY `transfer_bank_idx` (`bank`),
  CONSTRAINT `transfer_bank` FOREIGN KEY (`bank`) REFERENCES `iujo_banks` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `transfers`
--

LOCK TABLES `transfers` WRITE;
/*!40000 ALTER TABLE `transfers` DISABLE KEYS */;
INSERT INTO `transfers` VALUES (3,43,'V','28019228','0416','3567008',1,'2026-12-16 14:34:42',1,1,1,1);
/*!40000 ALTER TABLE `transfers` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `MANUAL_transfers_AFTER_INSERT` AFTER INSERT ON `transfers` FOR EACH ROW BEGIN
    IF @app_audit IS NULL THEN
        INSERT INTO binnacle (action) VALUES (
            CONCAT(
                'Una persona ha agregado manualmente una cuenta de transferencias',
                ' con los siguientes datos: ',
                ' id:', COALESCE(NEW.id, 'NULL'), ',',
                ' account_number:', COALESCE(NEW.account_number, 'NULL'), ',',
                ' document_letter:', COALESCE(NEW.document_letter, 'NULL'), ',',
                ' document_number:', COALESCE(NEW.document_number, 'NULL'), ',',
                ' bank:', COALESCE(NEW.bank, 'NULL'), ',',
                ' active:', COALESCE(NEW.active, 'NULL'), ',',
                ' created_at:', COALESCE(NEW.created_at, 'NULL')
            )
        );
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `MANUAL_transfers_AFTER_UPDATE` AFTER UPDATE ON `transfers` FOR EACH ROW BEGIN
    IF @app_audit IS NULL THEN
        INSERT INTO binnacle (action) VALUES (
            CONCAT(
                'Una persona ha modificado manualmente una cuenta de transferencias de id ', 
                COALESCE(OLD.id, 'NULL'),
                ' con los siguientes datos: ',
                ' id:', COALESCE(OLD.id, 'NULL'), ' => ', COALESCE(NEW.id, 'NULL'), ',',
                ' account_number:', COALESCE(OLD.account_number, 'NULL'), ' => ', COALESCE(NEW.account_number, 'NULL'), ',',
                ' document_letter:', COALESCE(OLD.document_letter, 'NULL'), ' => ', COALESCE(NEW.document_letter, 'NULL'), ',',
                ' document_number:', COALESCE(OLD.document_number, 'NULL'), ' => ', COALESCE(NEW.document_number, 'NULL'), ',',
                ' bank:', COALESCE(OLD.bank, 'NULL'), ' => ', COALESCE(NEW.bank, 'NULL'), ',',
                ' active:', COALESCE(OLD.active, 'NULL'), ' => ', COALESCE(NEW.active, 'NULL'), ',',
                ' created_at:', COALESCE(OLD.created_at, 'NULL'), ' => ', COALESCE(NEW.created_at, 'NULL')
            )
        );
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `MANUAL_transfers_AFTER_DELETE` AFTER DELETE ON `transfers` FOR EACH ROW BEGIN
    IF @app_audit IS NULL THEN
        INSERT INTO binnacle (action) VALUES (
            CONCAT(
                'Una persona ha borrado manualmente una cuenta de transferencias',
                ' con los siguientes datos: ',
                ' id:', COALESCE(OLD.id, 'NULL'), ',',
                ' account_number:', COALESCE(OLD.account_number, 'NULL'), ',',
                ' document_letter:', COALESCE(OLD.document_letter, 'NULL'), ',',
                ' document_number:', COALESCE(OLD.document_number, 'NULL'), ',',
                ' bank:', COALESCE(OLD.bank, 'NULL'), ',',
                ' active:', COALESCE(OLD.active, 'NULL'), ',',
                ' created_at:', COALESCE(OLD.created_at, 'NULL')
            )
        );
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `unknown_incomes`
--

DROP TABLE IF EXISTS `unknown_incomes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `unknown_incomes` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `date` date NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `ref` varchar(100) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `remote_payment` int unsigned DEFAULT NULL,
  `generation` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id_UNIQUE` (`id`),
  KEY `unknown_incomes_unknown_incomes_generation_idx` (`generation`),
  KEY `unknown_incomes_account_payments_idx` (`remote_payment`),
  CONSTRAINT `unknown_incomes_account_payments` FOREIGN KEY (`remote_payment`) REFERENCES `remote_payments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `unknown_incomes_unknown_incomes_generation` FOREIGN KEY (`generation`) REFERENCES `unknown_incomes_generations` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=6658 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `unknown_incomes`
--

LOCK TABLES `unknown_incomes` WRITE;
/*!40000 ALTER TABLE `unknown_incomes` DISABLE KEYS */;
INSERT INTO `unknown_incomes` VALUES (6071,'2026-11-12',7059.84,'82558118087','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6072,'2026-11-12',6618.60,'82558183822','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6073,'2026-11-12',2206.20,'82558378075','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6074,'2026-11-12',5884.00,'82555018635','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6075,'2026-11-12',6679.80,'82558963449','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6076,'2026-11-12',130278.33,'14502002242','CANCELACION RESUMEN DE VENTAS Y RETENCIO',NULL,38),(6077,'2026-11-12',6619.00,'82553004102','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6078,'2026-11-12',7059.84,'82559466854','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6079,'2026-11-12',5883.20,'82559691861','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6080,'2026-11-12',6679.80,'82552490252','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6081,'2026-11-12',6679.80,'82550759247','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6082,'2026-11-12',6679.80,'82550887283','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6083,'2026-11-12',1485.00,'82554024156','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6084,'2026-11-12',2968.80,'82554518628','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6085,'2026-11-12',7125.12,'82550488284','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6086,'2026-11-12',5937.60,'82551000304','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6087,'2026-11-12',6679.80,'82551217630','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6088,'2026-11-12',5978.80,'82556754312','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6089,'2026-11-12',6726.15,'82556698815','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6090,'2026-11-12',5978.80,'82551593202','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6091,'2026-11-12',747.35,'82551604084','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6092,'2026-11-12',6726.15,'82557502611','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6093,'2026-11-12',5978.80,'82554041174','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6094,'2026-11-12',4978.80,'82551026023','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6095,'2026-11-12',6726.15,'82551918163','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6096,'2026-11-12',6726.15,'82556012939','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6097,'2026-11-12',5978.80,'82559844755','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6098,'2026-11-12',6726.15,'82558005750','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6099,'2026-11-12',5978.80,'82552465140','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6100,'2026-11-12',6726.15,'82558040284','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6101,'2026-11-12',6726.15,'82552009115','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6102,'2026-11-12',174053.57,'14502002245','CANCELACION RESUMEN DE VENTAS Y RETENCIO',NULL,38),(6103,'2026-11-12',6786.00,'84847526474','PAGO MOVIL COMERCIAL',NULL,38),(6104,'2026-11-12',6031.00,'82559538307','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6105,'2026-11-12',6786.00,'82556011641','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6106,'2026-11-12',6786.00,'82556008498','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6107,'2026-11-12',6785.55,'82553007615','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6108,'2026-11-12',6786.00,'82553388593','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6109,'2026-11-12',42224.00,'82559084004','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6110,'2026-11-12',6786.00,'82558009166','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6111,'2026-11-12',754.00,'82553749665','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6112,'2026-11-12',6786.00,'84847536440','PAGO MOVIL COMERCIAL',NULL,38),(6113,'2026-11-12',754.00,'82557200506','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6114,'2026-11-12',1008.85,'82556311203','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6115,'2026-11-12',754.00,'82550893810','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6116,'2026-11-12',9501.40,'84847537203','PAGO MOVIL COMERCIAL',NULL,38),(6117,'2026-11-12',123130.28,'14502002246','CANCELACION RESUMEN DE VENTAS Y RETENCIO',NULL,38),(6118,'2026-11-12',6829.20,'82554101677','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6119,'2026-11-12',6070.40,'82550323895','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6120,'2026-11-12',6830.00,'82558655306','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6121,'2026-11-12',758.80,'82554006063','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6122,'2026-11-12',758.80,'82555000316','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6123,'2026-11-12',4552.80,'82552006064','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6124,'2026-11-12',6829.20,'82557001412','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6125,'2026-11-12',181165.28,'14502002247','CANCELACION RESUMEN DE VENTAS Y RETENCIO',NULL,38),(6126,'2026-11-12',6113.00,'84847549685','PAGO MOVIL COMERCIAL',NULL,38),(6127,'2026-11-12',6876.90,'82551190280','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6128,'2026-11-12',6725.70,'82553007279','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6129,'2026-11-12',6725.30,'82553007280','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6130,'2026-11-12',6876.90,'82554012421','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6131,'2026-11-12',6876.90,'82557005932','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6132,'2026-11-12',6876.90,'82552304683','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6133,'2026-11-12',6876.90,'82557590365','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6134,'2026-11-12',6876.90,'82554014919','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6135,'2026-11-12',6876.90,'82551010211','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6136,'2026-11-12',6876.90,'82556547816','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6137,'2026-11-12',6876.90,'82556587947','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6138,'2026-11-12',1375.39,'14502002248','CANCELACION RESUMEN DE VENTAS Y RETENCIO',NULL,38),(6139,'2026-11-12',6876.90,'82558254293','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6140,'2026-11-12',6930.49,'82552966529','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6141,'2026-11-12',8405.19,'82551008343','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6142,'2026-11-12',6160.80,'82558609477','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6143,'2026-11-12',6876.90,'84847566794','PAGO MOVIL COMERCIAL',NULL,38),(6144,'2026-11-12',6876.90,'82555001563','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6145,'2026-11-12',6930.45,'84847569334','PAGO MOVIL COMERCIAL',NULL,38),(6146,'2026-11-12',1530.00,'82553010524','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6147,'2026-11-12',765.00,'82556010525','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6148,'2026-11-12',6876.90,'82557615505','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6149,'2026-11-12',6850.00,'82551006324','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6150,'2026-11-12',6931.00,'82551006221','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6151,'2026-11-12',6876.90,'82557012876','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6152,'2026-11-12',6876.90,'82558397643','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6153,'2026-11-12',3820.50,'82558165037','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6154,'2026-11-12',2292.30,'82550990548','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6155,'2026-11-12',6876.90,'82558567759','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6156,'2026-11-12',3930.00,'82552678424','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6157,'2026-11-12',3000.00,'82552681695','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6158,'2026-11-12',6876.90,'82554153101','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6159,'2026-11-12',6876.90,'82557001481','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6160,'2026-11-12',6930.45,'82553023229','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6161,'2026-11-12',771.00,'82557041334','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6162,'2026-11-12',6930.45,'82554010898','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6163,'2026-11-12',6930.45,'82559705246','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6164,'2026-11-12',6160.40,'82556010389','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6165,'2026-11-12',6974.10,'82559644017','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6166,'2026-11-12',6974.10,'82553654335','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6167,'2026-11-12',6930.49,'82554898649','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6168,'2026-11-12',2325.00,'84847589916','PAGO MOVIL COMERCIAL',NULL,38),(6169,'2026-11-12',47835.77,'14502002251','CANCELACION RESUMEN DE VENTAS Y RETENCIO',NULL,38),(6170,'2026-11-12',15401.00,'82556062914','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6171,'2026-11-12',6974.21,'82555123168','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6172,'2026-11-12',6974.21,'82555149075','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6173,'2026-11-12',6974.10,'82550607499','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6174,'2026-11-12',6199.20,'82556001318','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6175,'2026-11-12',774.90,'82555001319','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6176,'2026-11-12',6975.00,'82555014443','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6177,'2026-11-12',3409.56,'82557016270','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6178,'2026-11-12',6945.00,'82559574949','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6179,'2026-11-12',7036.65,'82558706566','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6180,'2026-11-12',7036.65,'82551531409','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6181,'2026-11-12',7036.65,'84847600312','PAGO MOVIL COMERCIAL',NULL,38),(6182,'2026-11-12',7036.65,'82551889156','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6183,'2026-11-12',7036.65,'82559858115','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6184,'2026-11-12',7063.65,'82552050088','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6185,'2026-11-12',7036.65,'82550292120','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6186,'2026-11-12',7036.65,'82552186932','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6187,'2026-11-12',7036.65,'84847606534','PAGO MOVIL COMERCIAL',NULL,38),(6188,'2026-11-12',7036.65,'84847606896','PAGO MOVIL COMERCIAL',NULL,38),(6189,'2026-11-12',7037.00,'82552431870','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6190,'2026-11-12',15142.08,'82555023785','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6191,'2026-11-12',6802.20,'82551334603','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6192,'2026-11-12',7097.85,'82551365298','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6193,'2026-11-12',3160.00,'82550199093','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6194,'2026-11-12',6309.00,'82550199277','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6195,'2026-11-12',7081.65,'82551725024','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6196,'2026-11-12',7097.85,'82552907572','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6197,'2026-11-12',7081.65,'82552019840','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6198,'2026-11-12',7097.85,'82553028809','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6199,'2026-11-12',7097.85,'25588499422','PAGO A TERCEROS VIA INTERNET',NULL,38),(6200,'2026-11-12',315.46,'84847612684','PAGO MOVIL COMERCIAL',NULL,38),(6201,'2026-11-12',7097.85,'82553007525','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6202,'2026-11-12',7097.85,'84847613741','PAGO MOVIL COMERCIAL',NULL,38),(6203,'2026-11-12',7097.85,'84847613861','PAGO MOVIL COMERCIAL',NULL,38),(6204,'2026-11-12',788.65,'82550836549','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6205,'2026-11-12',7097.85,'82550838124','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6206,'2026-11-12',3549.00,'82553336981','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6207,'2026-11-12',7097.85,'84847615293','PAGO MOVIL COMERCIAL',NULL,38),(6208,'2026-11-12',7097.85,'82553351148','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6209,'2026-11-12',7097.85,'82553355819','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6210,'2026-11-12',6308.80,'82553356963','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6211,'2026-11-12',7097.40,'82551011080','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6212,'2026-11-12',7097.85,'82553019034','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6213,'2026-11-12',7151.85,'82550849364','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6214,'2026-11-12',7097.85,'82553552708','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6215,'2026-11-12',7097.85,'82556910326','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6216,'2026-11-12',7097.85,'82553579282','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6217,'2026-11-12',7152.00,'82553568435','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6218,'2026-11-12',6310.00,'82552007923','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6219,'2026-11-12',789.00,'82555007924','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6220,'2026-11-12',7097.85,'82553618086','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6221,'2026-11-12',7097.85,'82553743761','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6222,'2026-11-12',1097.85,'82553759997','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6223,'2026-11-12',6000.00,'82553760507','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6224,'2026-11-12',8900.00,'82558005446','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6225,'2026-11-12',7151.85,'82553875230','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6226,'2026-11-12',794.60,'82557002518','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6227,'2026-11-12',6357.20,'82550610675','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6228,'2026-11-12',7151.85,'82554024880','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6229,'2026-11-12',7155.00,'82554235276','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6230,'2026-11-12',7151.85,'82554042155','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6231,'2026-11-12',7628.64,'82554104810','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6232,'2026-11-12',7151.85,'82554123406','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6233,'2026-11-12',7151.85,'82559000551','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6234,'2026-11-12',6240.00,'82555790795','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6235,'2026-11-12',7151.85,'82555082585','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6236,'2026-11-12',7151.85,'84847620745','PAGO MOVIL COMERCIAL',NULL,38),(6237,'2026-11-12',7151.85,'82557257984','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6238,'2026-11-12',7151.85,'82556419261','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6239,'2026-11-12',7151.85,'84847621530','PAGO MOVIL COMERCIAL',NULL,38),(6240,'2026-11-12',7151.85,'84847621839','PAGO MOVIL COMERCIAL',NULL,38),(6241,'2026-11-12',7151.85,'82554352632','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6242,'2026-11-12',7151.85,'84847622839','PAGO MOVIL COMERCIAL',NULL,38),(6243,'2026-11-12',911.40,'82559820499','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6244,'2026-11-12',7151.80,'82558612189','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6245,'2026-11-12',7151.85,'82554570198','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6246,'2026-11-12',6357.20,'82557570976','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6247,'2026-11-12',7151.85,'82554663124','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6248,'2026-11-12',794.65,'82551946917','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6249,'2026-11-12',6357.20,'82551002211','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6250,'2026-11-12',7151.85,'82550921226','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6251,'2026-11-12',7152.00,'84847626321','PAGO MOVIL COMERCIAL',NULL,38),(6252,'2026-11-12',7151.85,'82554753868','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6253,'2026-11-12',7151.85,'82554805511','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6254,'2026-11-12',7151.85,'82551000128','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6255,'2026-11-12',7151.85,'82556716538','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6256,'2026-11-12',7151.85,'84847628224','PAGO MOVIL COMERCIAL',NULL,38),(6257,'2026-11-12',7151.85,'82555061208','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6258,'2026-11-12',7151.85,'82552000179','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6259,'2026-11-12',9535.80,'82556986444','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6260,'2026-11-12',7152.00,'82555212200','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6261,'2026-11-12',7151.85,'82555241427','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6262,'2026-11-12',7151.85,'82555331623','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6263,'2026-11-12',2383.95,'82554005629','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6264,'2026-11-12',7151.85,'82558068098','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6265,'2026-11-12',3178.60,'82555648992','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6266,'2026-11-12',7151.85,'82555656570','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6267,'2026-11-12',7151.85,'82553251549','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6268,'2026-11-12',7151.85,'82555780941','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6269,'2026-11-12',7151.85,'82559330437','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6270,'2026-11-12',7151.85,'82557331581','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6271,'2026-11-12',7151.85,'82555926842','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6272,'2026-11-12',7151.85,'82555926453','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6273,'2026-11-12',7220.16,'82558297701','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6274,'2026-11-12',3178.60,'82556031678','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6275,'2026-11-12',6357.20,'82559003247','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6276,'2026-11-12',7151.85,'82556109734','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6277,'2026-11-12',7151.85,'82556180196','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6278,'2026-11-12',7151.85,'84847635148','PAGO MOVIL COMERCIAL',NULL,38),(6279,'2026-11-12',7151.85,'84847635687','PAGO MOVIL COMERCIAL',NULL,38),(6280,'2026-11-12',7151.85,'82556375333','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6281,'2026-11-12',7220.00,'82551157881','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6282,'2026-11-12',7151.85,'82556406109','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6283,'2026-11-12',7151.85,'82556740473','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6284,'2026-11-12',7151.85,'84847638785','PAGO MOVIL COMERCIAL',NULL,38),(6285,'2026-11-12',7151.85,'84847638900','PAGO MOVIL COMERCIAL',NULL,38),(6286,'2026-11-12',794.65,'82556784004','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6287,'2026-11-12',7151.85,'82550363522','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6288,'2026-11-12',6357.20,'82551086225','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6289,'2026-11-12',15257.28,'82556872297','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6290,'2026-11-12',7151.85,'82556950562','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6291,'2026-11-12',7151.85,'82557478103','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6292,'2026-11-12',7151.85,'82557543174','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6293,'2026-11-12',7151.85,'82557570808','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6294,'2026-11-12',7097.85,'82557585574','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6295,'2026-11-12',7151.85,'82559247977','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6296,'2026-11-12',7151.85,'84847645007','PAGO MOVIL COMERCIAL',NULL,38),(6297,'2026-11-12',7220.25,'82559490595','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6298,'2026-11-12',7151.85,'82557113894','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6299,'2026-11-12',7151.85,'84847645617','PAGO MOVIL COMERCIAL',NULL,38),(6300,'2026-11-12',7151.85,'82558021439','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6301,'2026-11-12',7151.85,'82557004615','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6302,'2026-11-12',7151.85,'82556196603','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6303,'2026-11-12',6357.20,'82552855808','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6304,'2026-11-12',794.65,'82552858342','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6305,'2026-11-12',7151.85,'82558014165','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6306,'2026-11-12',7151.85,'82558521979','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6307,'2026-11-12',7151.85,'82558563768','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6308,'2026-11-12',7151.85,'82558568057','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6309,'2026-11-12',6417.60,'84847648693','PAGO MOVIL COMERCIAL',NULL,38),(6310,'2026-11-12',7151.85,'82551481021','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6311,'2026-11-12',7151.80,'82556022407','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6312,'2026-11-12',2542.86,'82559022408','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6313,'2026-11-12',7152.00,'84847649316','PAGO MOVIL COMERCIAL',NULL,38),(6314,'2026-11-12',7151.85,'82558746586','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6315,'2026-11-12',3208.80,'84847650048','PAGO MOVIL COMERCIAL',NULL,38),(6316,'2026-11-12',4011.00,'84847650534','PAGO MOVIL COMERCIAL',NULL,38),(6317,'2026-11-12',6417.60,'82559001322','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6318,'2026-11-12',3208.80,'82554001323','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6319,'2026-11-12',3209.00,'82558861089','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6320,'2026-11-12',635.72,'82558866697','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6321,'2026-11-12',7151.85,'82558870763','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6322,'2026-11-12',7153.00,'82558875625','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6323,'2026-11-12',7152.00,'82556032320','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6324,'2026-11-12',7151.85,'82554050861','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6325,'2026-11-12',7151.85,'82553820609','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6326,'2026-11-12',7151.85,'84847651631','PAGO MOVIL COMERCIAL',NULL,38),(6327,'2026-11-12',7219.80,'82553001325','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6328,'2026-11-12',7220.25,'82554015525','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6329,'2026-11-12',7151.85,'82555011006','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6330,'2026-11-12',7151.85,'82559016449','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6331,'2026-11-12',7220.25,'82559004863','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6332,'2026-11-12',7151.85,'82554579082','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6333,'2026-11-12',7151.85,'82559202923','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6334,'2026-11-12',7151.85,'82554909181','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6335,'2026-11-12',7151.85,'82559216429','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6336,'2026-11-12',6357.20,'82552002041','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6337,'2026-11-12',7151.85,'82559227227','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6338,'2026-11-12',7221.00,'82559001064','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6339,'2026-11-12',7151.85,'82555017341','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6340,'2026-11-12',7220.25,'82557001098','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6341,'2026-11-12',7151.85,'82559365573','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6342,'2026-11-12',7151.85,'82552675996','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6343,'2026-11-12',7151.85,'82552021157','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6344,'2026-11-12',7151.85,'82557864786','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6345,'2026-11-12',7220.25,'82557012848','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6346,'2026-11-12',7220.25,'82559410930','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6347,'2026-11-12',7152.00,'82559412940','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6348,'2026-11-12',7151.85,'82559414038','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6349,'2026-11-12',6418.00,'82559422077','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6350,'2026-11-12',7151.85,'82552709552','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6351,'2026-11-12',7220.25,'84847657301','PAGO MOVIL COMERCIAL',NULL,38),(6352,'2026-11-12',7152.00,'82555706124','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6353,'2026-11-12',7151.85,'82556753303','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6354,'2026-11-12',1700.00,'82556021271','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6355,'2026-11-12',7220.16,'82559630047','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6356,'2026-11-12',7151.85,'82559682796','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6357,'2026-11-12',6357.20,'82552001713','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6358,'2026-11-12',275771.87,'14502002258','CANCELACION RESUMEN DE VENTAS Y RETENCIO',NULL,38),(6359,'2026-11-12',7220.25,'82553829099','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6360,'2026-11-12',7220.25,'82552028293','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6361,'2026-11-12',7220.25,'84847659357','PAGO MOVIL COMERCIAL',NULL,38),(6362,'2026-11-12',1604.50,'84847659362','PAGO MOVIL COMERCIAL',NULL,38),(6363,'2026-11-12',7220.25,'82559981319','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6364,'2026-11-12',7220.25,'82550010085','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6365,'2026-11-12',7219.80,'82550015988','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6366,'2026-11-12',7220.25,'82556553940','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6367,'2026-11-12',6418.00,'82553008284','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6368,'2026-11-12',7221.00,'82556731853','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6369,'2026-11-12',7220.25,'82557001889','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6370,'2026-11-12',1283.52,'82557014967','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6371,'2026-11-12',6418.00,'82551279148','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6372,'2026-11-12',7220.25,'82557483830','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6373,'2026-11-12',7220.25,'82557023415','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6374,'2026-11-12',6418.00,'82552015858','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6375,'2026-11-12',7220.25,'82552002184','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6376,'2026-11-12',7220.25,'82550566597','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6377,'2026-11-12',802.20,'82550604253','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6378,'2026-11-12',3209.00,'82555604084','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6379,'2026-11-12',7245.00,'84847665595','PAGO MOVIL COMERCIAL',NULL,38),(6380,'2026-11-12',1604.50,'82550724980','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6381,'2026-11-12',7220.25,'82550741659','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6382,'2026-11-12',6418.20,'82558377040','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6383,'2026-11-12',7220.25,'82557011247','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6384,'2026-11-12',7221.00,'82550826683','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6385,'2026-11-12',6418.00,'82556150636','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6386,'2026-11-12',2406.75,'82551010335','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6387,'2026-11-12',7220.25,'82551275858','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6388,'2026-11-12',7220.25,'82558305771','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6389,'2026-11-12',7220.25,'82551637561','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6390,'2026-11-12',7220.25,'82557017385','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6391,'2026-11-12',6418.00,'82551156786','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6392,'2026-11-12',802.25,'82551170663','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6393,'2026-11-12',7220.25,'82550234942','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6394,'2026-11-12',7220.25,'82557012327','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6395,'2026-11-12',228189.12,'14502002259','CANCELACION RESUMEN DE VENTAS Y RETENCIO',NULL,38),(6396,'2026-11-12',7285.05,'82551316731','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6397,'2026-11-12',7285.00,'84847669671','PAGO MOVIL COMERCIAL',NULL,38),(6398,'2026-11-12',7284.06,'82550012058','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6399,'2026-11-12',7285.05,'82554013337','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6400,'2026-11-12',7220.25,'82555404994','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6401,'2026-11-12',7285.05,'84847670403','PAGO MOVIL COMERCIAL',NULL,38),(6402,'2026-11-12',809.40,'82559422166','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6403,'2026-11-12',6476.00,'82551477947','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6404,'2026-11-12',7284.60,'82551486769','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6405,'2026-11-12',5666.15,'82551489938','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6406,'2026-11-12',7285.05,'82551016699','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6407,'2026-11-12',7285.05,'82553031624','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6408,'2026-11-12',7285.05,'25569467562','PAGO A TERCEROS VIA INTERNET',NULL,38),(6409,'2026-11-12',7151.85,'84847672166','PAGO MOVIL COMERCIAL',NULL,38),(6410,'2026-11-12',7285.05,'82551666297','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6411,'2026-11-12',1000.00,'82551689444','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6412,'2026-11-12',7285.05,'82550067445','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6413,'2026-11-12',7285.05,'82551765029','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6414,'2026-11-12',7286.00,'84847673204','PAGO MOVIL COMERCIAL',NULL,38),(6415,'2026-11-12',809.40,'82555001723','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6416,'2026-11-12',7285.05,'82551839162','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6417,'2026-11-12',6480.00,'82550556772','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6418,'2026-11-12',7285.05,'82550004632','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6419,'2026-11-12',7284.60,'84847674640','PAGO MOVIL COMERCIAL',NULL,38),(6420,'2026-11-12',7285.05,'82554002582','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6421,'2026-11-12',16180.00,'82551990918','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6422,'2026-11-12',810.00,'82550745196','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6423,'2026-11-12',7286.05,'82550683248','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6424,'2026-11-12',7285.05,'82552118086','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6425,'2026-11-12',7284.60,'82552162265','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6426,'2026-11-12',7285.05,'82551847867','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6427,'2026-11-12',7285.05,'82551863460','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6428,'2026-11-12',7285.05,'82552238390','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6429,'2026-11-12',7285.05,'82552243418','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6430,'2026-11-12',7285.05,'82559111814','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6431,'2026-11-12',1781.00,'84847677488','PAGO MOVIL COMERCIAL',NULL,38),(6432,'2026-11-12',7205.05,'84847677583','PAGO MOVIL COMERCIAL',NULL,38),(6433,'2026-11-12',7285.05,'82552339503','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6434,'2026-11-12',7285.05,'82552371897','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6435,'2026-11-12',7285.05,'82556784728','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6436,'2026-11-12',809.45,'82556018751','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6437,'2026-11-12',7285.05,'82552517216','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6438,'2026-11-12',7285.05,'82551925375','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6439,'2026-11-12',7290.00,'82555841757','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6440,'2026-11-12',7123.16,'82552584848','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6441,'2026-11-12',292115.23,'14502002260','CANCELACION RESUMEN DE VENTAS Y RETENCIO',NULL,38),(6442,'2026-11-12',7364.25,'82552051169','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6443,'2026-11-12',7364.25,'82552177170','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6444,'2026-11-12',7364.25,'82556936944','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6445,'2026-11-12',7364.25,'82552367763','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6446,'2026-11-12',7364.25,'82552372327','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6447,'2026-11-12',7364.25,'82552880610','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6448,'2026-11-12',7364.25,'82552406976','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6449,'2026-11-12',7364.30,'82553593081','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6450,'2026-11-12',7364.25,'82552660757','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6451,'2026-11-12',7363.80,'82552692839','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6452,'2026-11-12',7373.00,'82553046153','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6453,'2026-11-12',7364.25,'82553051740','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6454,'2026-11-12',6545.60,'82553156285','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6455,'2026-11-12',7364.25,'82553161271','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6456,'2026-11-12',7364.25,'82555009162','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6457,'2026-11-12',7364.25,'82552021042','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6458,'2026-11-12',7364.25,'82554001263','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6459,'2026-11-12',818.20,'82553213846','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6460,'2026-11-12',7364.25,'82553357511','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6461,'2026-11-12',7364.25,'82553459417','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6462,'2026-11-12',7364.25,'82553390225','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6463,'2026-11-12',7364.25,'82553393191','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6464,'2026-11-12',7364.25,'82553394533','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6465,'2026-11-12',1800.15,'82552475985','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6466,'2026-11-12',7364.25,'82555002506','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6467,'2026-11-12',7364.25,'82553660005','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6468,'2026-11-12',7364.25,'82559037727','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6469,'2026-11-12',7364.25,'82553489996','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6470,'2026-11-12',7364.25,'82553813714','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6471,'2026-11-12',7364.25,'82550012533','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6472,'2026-11-12',7364.25,'82558001632','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6473,'2026-11-12',7444.00,'82553769942','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6474,'2026-11-12',7364.25,'82550000796','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6475,'2026-11-12',7364.25,'82554505752','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6476,'2026-11-12',3600.30,'84847687063','PAGO MOVIL COMERCIAL',NULL,38),(6477,'2026-11-12',7364.25,'82550004151','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6478,'2026-11-12',7364.25,'82553887076','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6479,'2026-11-12',7364.25,'82557005150','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6480,'2026-11-12',118153.34,'14502002261','CANCELACION RESUMEN DE VENTAS Y RETENCIO',NULL,38),(6481,'2026-11-12',7443.45,'82550931771','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6482,'2026-11-12',5743.45,'82552021315','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6483,'2026-11-12',7443.45,'82554183025','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6484,'2026-11-12',7444.00,'82554215968','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6485,'2026-11-12',7443.45,'82550029765','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6486,'2026-11-12',7443.45,'82554262071','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6487,'2026-11-12',7443.50,'82554286465','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6488,'2026-11-12',7443.45,'82554340009','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6489,'2026-11-12',7443.45,'82554365234','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6490,'2026-11-12',7443.45,'82556743669','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6491,'2026-11-12',7443.45,'82554395913','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6492,'2026-11-12',7443.45,'82554402165','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6493,'2026-11-12',7443.45,'82552011076','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6494,'2026-11-12',827.05,'82551483101','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6495,'2026-11-12',6616.40,'82556048751','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6496,'2026-11-12',7443.45,'82555979462','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6497,'2026-11-12',827.05,'82551048752','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6498,'2026-11-12',7443.45,'82554499856','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6499,'2026-11-12',29773.80,'82550309206','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6500,'2026-11-12',7444.00,'82554516941','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6501,'2026-11-12',7443.45,'82554014804','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6502,'2026-11-12',7443.45,'82554591516','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6503,'2026-11-12',7443.45,'82556370984','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6504,'2026-11-12',827.05,'82553213349','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6505,'2026-11-12',7285.05,'82554700236','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6506,'2026-11-12',7443.45,'82554707789','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6507,'2026-11-12',7443.45,'82556819524','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6508,'2026-11-12',7443.45,'82552002610','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6509,'2026-11-12',7443.45,'82554774830','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6510,'2026-11-12',7443.45,'82554783309','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6511,'2026-11-12',7443.45,'82554800672','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6512,'2026-11-12',7443.45,'82556004340','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6513,'2026-11-12',7444.00,'82554815029','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6514,'2026-11-12',7443.45,'82551019000','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6515,'2026-11-12',6616.40,'82557126402','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6516,'2026-11-12',6616.40,'82557021781','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6517,'2026-11-12',6616.40,'82554946649','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6518,'2026-11-12',827.05,'82554952938','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6519,'2026-11-12',7443.45,'82557287236','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6520,'2026-11-12',7443.45,'82551003617','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6521,'2026-11-12',7364.25,'82557340268','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6522,'2026-11-12',7443.45,'82554004471','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6523,'2026-11-12',7443.75,'82553456599','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6524,'2026-11-12',7443.45,'82553465880','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6525,'2026-11-12',7443.45,'82558124398','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6526,'2026-11-12',7443.45,'82555090819','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6527,'2026-11-12',7443.45,'82559006844','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6528,'2026-11-12',7443.45,'82552725052','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6529,'2026-11-12',827.05,'82559021782','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6530,'2026-11-12',7443.45,'82551512288','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6531,'2026-11-12',7443.45,'82558005482','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6532,'2026-11-12',7496.10,'82559735364','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6533,'2026-11-12',7443.50,'82558002885','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6534,'2026-11-12',7443.45,'82555219175','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6535,'2026-11-12',7443.00,'82552882767','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6536,'2026-11-12',7443.45,'82555249885','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6537,'2026-11-12',20.00,'82553884184','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6538,'2026-11-12',7443.45,'82557925179','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6539,'2026-11-12',7445.00,'82550003064','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6540,'2026-11-12',7443.45,'82551051654','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6541,'2026-11-12',7444.00,'82552904894','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6542,'2026-11-12',7496.10,'82555352858','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6543,'2026-11-12',7443.45,'84847697068','PAGO MOVIL COMERCIAL',NULL,38),(6544,'2026-11-12',7443.45,'82551011043','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6545,'2026-11-12',7443.45,'84847697132','PAGO MOVIL COMERCIAL',NULL,38),(6546,'2026-11-12',209430.56,'14502002262','CANCELACION RESUMEN DE VENTAS Y RETENCIO',NULL,38),(6547,'2026-11-12',7443.45,'82555470830','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6548,'2026-11-12',7443.45,'84847697419','PAGO MOVIL COMERCIAL',NULL,38),(6549,'2026-11-12',7443.45,'82555971560','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6550,'2026-11-12',7443.45,'82552979696','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6551,'2026-11-12',7496.10,'84847697594','PAGO MOVIL COMERCIAL',NULL,38),(6552,'2026-11-12',7443.45,'82555584725','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6553,'2026-11-12',7443.45,'82558010752','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6554,'2026-11-12',7443.45,'82559013831','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6555,'2026-11-12',7443.45,'82558525638','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6556,'2026-11-12',7443.45,'82555658766','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6557,'2026-11-12',7515.00,'82555672178','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6558,'2026-11-12',7443.45,'82551545311','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6559,'2026-11-12',7443.45,'82554053235','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6560,'2026-11-12',7443.45,'82555746068','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6561,'2026-11-12',7444.00,'82552273517','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6562,'2026-11-12',7443.45,'82558833923','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6563,'2026-11-12',7443.45,'84847699043','PAGO MOVIL COMERCIAL',NULL,38),(6564,'2026-11-12',7443.45,'82555824108','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6565,'2026-11-12',7443.45,'82550123723','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6566,'2026-11-12',6616.40,'82555864074','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6567,'2026-11-12',7443.45,'82559008766','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6568,'2026-11-12',7496.10,'84847699532','PAGO MOVIL COMERCIAL',NULL,38),(6569,'2026-11-12',7444.00,'82555890956','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6570,'2026-11-12',7443.45,'82552012458','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6571,'2026-11-12',7443.45,'82559319610','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6572,'2026-11-12',7447.95,'82555942482','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6573,'2026-11-12',7443.45,'82550016009','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6574,'2026-11-12',7443.45,'82555972132','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6575,'2026-11-12',7443.45,'82558000134','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6576,'2026-11-12',7443.45,'82556001278','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6577,'2026-11-12',7444.00,'82559562550','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6578,'2026-11-12',4962.30,'84847700800','PAGO MOVIL COMERCIAL',NULL,38),(6579,'2026-11-12',7497.00,'82554218858','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6580,'2026-11-12',7443.45,'82554224591','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6581,'2026-11-12',1654.10,'84847700932','PAGO MOVIL COMERCIAL',NULL,38),(6582,'2026-11-12',7443.45,'82556007883','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6583,'2026-11-12',7443.45,'82559985481','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6584,'2026-11-12',7443.45,'82550095846','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6585,'2026-11-12',7443.45,'82553312695','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6586,'2026-11-12',6616.40,'82557017869','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6587,'2026-11-12',7443.45,'82550030985','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6588,'2026-11-12',7443.45,'82556425832','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6589,'2026-11-12',7444.00,'82556429500','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6590,'2026-11-12',7443.45,'82556430681','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6591,'2026-11-12',7443.45,'82556432669','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6592,'2026-11-12',3084.43,'82557016365','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6593,'2026-11-12',720.00,'82551016366','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6594,'2026-11-12',827.05,'82556452670','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6595,'2026-11-12',827.05,'82555017873','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6596,'2026-11-12',7443.45,'82556482756','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6597,'2026-11-12',7443.45,'82556498559','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6598,'2026-11-12',7443.45,'82556507597','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6599,'2026-11-12',7443.45,'82556510096','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6600,'2026-11-12',7444.00,'82550837987','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6601,'2026-11-12',7443.45,'82556546971','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6602,'2026-11-12',6616.40,'82550946174','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6603,'2026-11-12',7443.45,'82556581558','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6604,'2026-11-12',827.05,'82550959308','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6605,'2026-11-12',7443.45,'84847704142','PAGO MOVIL COMERCIAL',NULL,38),(6606,'2026-11-12',7443.45,'82556033860','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6607,'2026-11-12',8105.09,'84847704317','PAGO MOVIL COMERCIAL',NULL,38),(6608,'2026-11-12',832.92,'84847704321','PAGO MOVIL COMERCIAL',NULL,38),(6609,'2026-11-12',8105.09,'84847704349','PAGO MOVIL COMERCIAL',NULL,38),(6610,'2026-11-12',8105.09,'84847704355','PAGO MOVIL COMERCIAL',NULL,38),(6611,'2026-11-12',7443.45,'82556007179','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6612,'2026-11-12',7443.45,'82550858613','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6613,'2026-11-12',7496.10,'82556717700','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6614,'2026-11-12',7443.45,'82555441939','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6615,'2026-11-12',7443.45,'82551093155','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6616,'2026-11-12',7443.45,'82556676091','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6617,'2026-11-12',7443.45,'82551491071','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6618,'2026-11-12',8932.14,'82557192887','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6619,'2026-11-12',7443.45,'82557626247','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6620,'2026-11-12',8995.32,'82558088670','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6621,'2026-11-12',6663.20,'82553104911','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6622,'2026-11-12',7496.10,'82550013065','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6623,'2026-11-12',3331.60,'82558684009','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6624,'2026-11-12',1665.80,'82550291019','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6625,'2026-11-12',66633.33,'14502002265','CANCELACION RESUMEN DE VENTAS Y RETENCIO',NULL,38),(6626,'2026-11-12',7578.90,'82559651091','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6627,'2026-11-12',7578.90,'82559833456','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6628,'2026-11-12',9094.68,'82550256459','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6629,'2026-11-12',7578.90,'82551916434','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6630,'2026-11-12',1700.00,'82553002332','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6631,'2026-11-12',29135.94,'14502002266','CANCELACION RESUMEN DE VENTAS Y RETENCIO',NULL,38),(6632,'2026-11-12',7649.10,'82551276870','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6633,'2026-11-12',1529.82,'82551278887','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6634,'2026-11-12',7649.10,'82551279759','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6635,'2026-11-12',7649.10,'82550229741','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6636,'2026-11-12',117387.07,'14502002267','CANCELACION RESUMEN DE VENTAS Y RETENCIO',NULL,38),(6637,'2026-11-12',9279.90,'82551975944','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6638,'2026-11-12',7733.25,'82553475323','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6639,'2026-11-12',51424.85,'14502002268','CANCELACION RESUMEN DE VENTAS Y RETENCIO',NULL,38),(6640,'2026-11-12',96630.52,'14502002269','CANCELACION RESUMEN DE VENTAS Y RETENCIO',NULL,38),(6641,'2026-11-12',7818.30,'82555749080','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6642,'2026-11-12',7904.11,'82553810953','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6643,'2026-11-12',1737.40,'82554073176','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6644,'2026-11-12',7817.85,'84847760385','PAGO MOVIL COMERCIAL',NULL,38),(6645,'2026-11-12',8431.20,'82557729632','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6646,'2026-11-12',4392.00,'82557845967','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6647,'2026-11-12',7904.25,'82559001670','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6648,'2026-11-12',58841.78,'14502002272','CANCELACION RESUMEN DE VENTAS Y RETENCIO',NULL,38),(6649,'2026-11-12',7992.45,'82557027934','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6650,'2026-11-12',7993.00,'84847777084','PAGO MOVIL COMERCIAL',NULL,38),(6651,'2026-11-12',1776.14,'82559088494','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6652,'2026-11-12',7104.40,'82556009253','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6653,'2026-11-12',1776.10,'82551477394','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6654,'2026-11-12',7992.45,'82550008672','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6655,'2026-11-12',7992.45,'82559215094','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6656,'2026-11-12',2664.15,'82559368195','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38),(6657,'2026-11-12',7992.45,'82550022730','PAGO MOVIL COMERCIAL INTERBANCARIO',NULL,38);
/*!40000 ALTER TABLE `unknown_incomes` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `MANUAL_unknown_incomes_AFTER_INSERT` AFTER INSERT ON `unknown_incomes` FOR EACH ROW BEGIN
    IF @app_audit IS NULL THEN
        INSERT INTO binnacle (action) VALUES (
            CONCAT(
                'Una persona ha agregado manualmente un ingreso desconocido',
                ' con los siguientes datos: ',
                ' id:', COALESCE(NEW.id, 'NULL'), ',',
                ' date:', COALESCE(NEW.date, 'NULL'), ',',
                ' price:', COALESCE(NEW.price, 'NULL'), ',',
                ' ref:', COALESCE(NEW.ref, 'NULL'), ',',
                ' description:', COALESCE(NEW.description, 'NULL'), ',',
                ' remote_payment:', COALESCE(NEW.remote_payment, 'NULL'), ',',
                ' generation:', COALESCE(NEW.generation, 'NULL')
            )
        );
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `MANUAL_unknown_incomes_AFTER_UPDATE` AFTER UPDATE ON `unknown_incomes` FOR EACH ROW BEGIN
    IF @app_audit IS NULL THEN
        INSERT INTO binnacle (action) VALUES (
            CONCAT(
                'Una persona ha modificado manualmente un ingreso desconocido de id ', 
                COALESCE(OLD.id, 'NULL'),
                ' con los siguientes datos: ',
                'id:', COALESCE(OLD.id, 'NULL'), ' => ', COALESCE(NEW.id, 'NULL'), ',',
                'date:', COALESCE(OLD.date, 'NULL'), ' => ', COALESCE(NEW.date, 'NULL'), ',',
                'price:', COALESCE(OLD.price, 'NULL'), ' => ', COALESCE(NEW.price, 'NULL'), ',',
                'ref:', COALESCE(OLD.ref, 'NULL'), ' => ', COALESCE(NEW.ref, 'NULL'), ',',
                'description:', COALESCE(OLD.description, 'NULL'), ' => ', COALESCE(NEW.description, 'NULL'), ',',
                'remote_payment:', COALESCE(OLD.remote_payment, 'NULL'), ' => ', COALESCE(NEW.remote_payment, 'NULL'), ',',
                'generation:', COALESCE(OLD.generation, 'NULL'), ' => ', COALESCE(NEW.generation, 'NULL')
            ));
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `MANUAL_unknown_incomes_AFTER_DELETE` AFTER DELETE ON `unknown_incomes` FOR EACH ROW BEGIN
    IF @app_audit IS NULL THEN
        INSERT INTO binnacle (action) VALUES (
            CONCAT(
                'Una persona ha borrado manualmente un ingreso desconocido',
                ' con los siguientes datos: ',
                ' id:', COALESCE(OLD.id, 'NULL'), ',',
                ' date:', COALESCE(OLD.date, 'NULL'), ',',
                ' price:', COALESCE(OLD.price, 'NULL'), ',',
                ' ref:', COALESCE(OLD.ref, 'NULL'), ',',
                ' description:', COALESCE(OLD.description, 'NULL'), ',',
                ' remote_payment:', COALESCE(OLD.remote_payment, 'NULL'), ',',
                ' generation:', COALESCE(OLD.generation, 'NULL')
            )
        );
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `unknown_incomes_generations`
--

DROP TABLE IF EXISTS `unknown_incomes_generations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `unknown_incomes_generations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id_UNIQUE` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=39 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `unknown_incomes_generations`
--

LOCK TABLES `unknown_incomes_generations` WRITE;
/*!40000 ALTER TABLE `unknown_incomes_generations` DISABLE KEYS */;
INSERT INTO `unknown_incomes_generations` VALUES (38,'2026-11-06 15:26:46');
/*!40000 ALTER TABLE `unknown_incomes_generations` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `MANUAL_unknown_incomes_generations_AFTER_INSERT` AFTER INSERT ON `unknown_incomes_generations` FOR EACH ROW BEGIN
    IF @app_audit IS NULL THEN
        INSERT INTO binnacle (action) VALUES (
            CONCAT(
                'Una persona ha agregado manualmente una generación de ingresos desconocidos',
                ' con los siguientes datos: ',
                ' id:', COALESCE(NEW.id, 'NULL'), ',',
                ' created_at:', COALESCE(NEW.created_at, 'NULL')
            )
        );
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `MANUAL_unknown_incomes_generations_AFTER_UPDATE` AFTER UPDATE ON `unknown_incomes_generations` FOR EACH ROW BEGIN
    IF @app_audit IS NULL THEN
        INSERT INTO binnacle (action) VALUES (
            CONCAT(
                'Una persona ha modificado manualmente una generación de ingresos desconocidos de id ', 
                COALESCE(OLD.id, 'NULL'),
                ' con los siguientes datos: ',
                ' id:', COALESCE(OLD.id, 'NULL'), ' => ', COALESCE(NEW.id, 'NULL'), ',',
                ' created_at:', COALESCE(OLD.created_at, 'NULL'), ' => ', COALESCE(NEW.created_at, 'NULL')
            )
        );
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `MANUAL_unknown_incomes_generations_AFTER_DELETE` AFTER DELETE ON `unknown_incomes_generations` FOR EACH ROW BEGIN
    IF @app_audit IS NULL THEN
        INSERT INTO binnacle (action) VALUES (
            CONCAT(
                'Una persona ha borrado manualmente un ',
                ' con los siguientes datos: ',
                ' id:', COALESCE(OLD.id, 'NULL'), ',',
                ' created_at:', COALESCE(OLD.created_at, 'NULL')
            )
        );
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-17 11:16:07
