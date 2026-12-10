-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: 88.218.168.195    Database: isp-41_kovalik_ov_test1
-- ------------------------------------------------------
-- Server version	8.0.46-0ubuntu0.24.04.6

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
-- Table structure for table `Catalog books`
--

DROP TABLE IF EXISTS `Catalog books`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Catalog books` (
  `Catalog books` int NOT NULL AUTO_INCREMENT,
  `cod_books` int NOT NULL,
  `name_books` varchar(255) NOT NULL,
  `id_avtor` int NOT NULL,
  `isdat_books` int NOT NULL,
  `zhanr_books` int NOT NULL,
  `post` int NOT NULL,
  `prise` int NOT NULL,
  `ostatok` int NOT NULL,
  PRIMARY KEY (`Catalog books`),
  KEY `fk_catalog_avtor_idx` (`id_avtor`),
  KEY `fk_catolog_isdate_idx` (`isdat_books`),
  KEY `fk_catalog_knigi_idx` (`name_books`),
  CONSTRAINT `fk_catalog_avtor` FOREIGN KEY (`id_avtor`) REFERENCES `avtor_books` (`idavtor_books`),
  CONSTRAINT `fk_catolog_isdate` FOREIGN KEY (`isdat_books`) REFERENCES `isdate_books` (`idisdate_books`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Catalog books`
--

LOCK TABLES `Catalog books` WRITE;
/*!40000 ALTER TABLE `Catalog books` DISABLE KEYS */;
INSERT INTO `Catalog books` VALUES (1,1001,'Тень старого города',1,1,1,1,620,18),(2,1002,'Последний маршрут',2,2,2,2,540,12),(3,1003,'Код привычки',5,3,3,1,890,9),(4,1004,'Море внутри',3,1,4,2,710,14),(5,1005,'Алгоритмы без страха',4,3,5,3,1250,7),(6,1006,'Звёздная пыль',1,2,6,1,680,11),(7,1007,'Город на холме',2,1,2,2,590,16),(8,1008,'Практика JavaScript',4,3,5,3,1450,10),(9,1009,'Тихий берег',3,2,4,2,650,8),(10,1010,'7 Самары',6,4,7,1,780,6),(11,1011,'Машина времени',5,2,6,2,730,13),(12,1012,'Основы SQL',4,3,5,3,990,5);
/*!40000 ALTER TABLE `Catalog books` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `avtor_books`
--

DROP TABLE IF EXISTS `avtor_books`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `avtor_books` (
  `idavtor_books` int NOT NULL AUTO_INCREMENT,
  `FIO` varchar(255) NOT NULL,
  `den ro` date NOT NULL,
  PRIMARY KEY (`idavtor_books`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `avtor_books`
--

LOCK TABLES `avtor_books` WRITE;
/*!40000 ALTER TABLE `avtor_books` DISABLE KEYS */;
INSERT INTO `avtor_books` VALUES (1,'Алексей Морозов','1978-04-12'),(2,'Мария Белова','1985-09-03'),(3,'Анна Волкова','1982-06-17'),(4,'Дмитрий Орлов','1975-11-30'),(5,'Илья Соколов','1990-01-21'),(6,'Павел Егоров','1969-02-08');
/*!40000 ALTER TABLE `avtor_books` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `isdate_books`
--

DROP TABLE IF EXISTS `isdate_books`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `isdate_books` (
  `idisdate_books` int NOT NULL AUTO_INCREMENT,
  `name_company` varchar(255) NOT NULL,
  `citi_company` varchar(255) NOT NULL,
  PRIMARY KEY (`idisdate_books`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `isdate_books`
--

LOCK TABLES `isdate_books` WRITE;
/*!40000 ALTER TABLE `isdate_books` DISABLE KEYS */;
INSERT INTO `isdate_books` VALUES (1,'ООО Северная книга','Санкт-Петербург'),(2,'Издательство Маяк','Москва'),(3,'ТехноПресс','Казань'),(4,'Волжское издательство','Самара');
/*!40000 ALTER TABLE `isdate_books` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `knigi`
--

DROP TABLE IF EXISTS `knigi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `knigi` (
  `idknigi` int NOT NULL AUTO_INCREMENT,
  `name_knigi` varchar(255) NOT NULL,
  PRIMARY KEY (`idknigi`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `knigi`
--

LOCK TABLES `knigi` WRITE;
/*!40000 ALTER TABLE `knigi` DISABLE KEYS */;
INSERT INTO `knigi` VALUES (1,'Тень старого города'),(2,'Алгоритмы без страха'),(3,'Последний маршрут'),(4,'Город на холме'),(5,'Код привычки'),(6,'Практика JavaScript'),(7,'Основы SQL'),(8,'Море внутри'),(9,'Тихий берег'),(10,'Звёздная пыль'),(11,'Машина времени'),(12,'История Самары');
/*!40000 ALTER TABLE `knigi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pokupateli`
--

DROP TABLE IF EXISTS `pokupateli`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pokupateli` (
  `idpokupateli` int NOT NULL AUTO_INCREMENT,
  `pokupatelicol_fio` varchar(255) NOT NULL,
  `nuber_pokup` varchar(255) NOT NULL,
  `adres_pokup` varchar(255) NOT NULL,
  PRIMARY KEY (`idpokupateli`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pokupateli`
--

LOCK TABLES `pokupateli` WRITE;
/*!40000 ALTER TABLE `pokupateli` DISABLE KEYS */;
INSERT INTO `pokupateli` VALUES (1,'Антон Крылов','+7 927 111-11-11','Самара, ул. Гагарина, 12'),(2,'Елена Миронова','+7 927 222-22-22','Самара, ул. Победы, 8'),(3,'Игорь Павлов','+7 927 333-33-33','Самара, Московское шоссе, 45'),(4,'Ольга Сидорова','+7 927 444-44-44','Новокуйбышевск, ул. Молодёжная, 3'),(5,'Денис Фёдоров','+7 927 555-55-55','Самара, ул. Советская, 19'),(6,'Наталья Ким','+7 927 666-66-66','Самара, ул. Ленинградская, 27');
/*!40000 ALTER TABLE `pokupateli` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `postavki_books`
--

DROP TABLE IF EXISTS `postavki_books`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `postavki_books` (
  `idpstavki_table` int NOT NULL AUTO_INCREMENT,
  `postavk1i_books` varchar(255) NOT NULL,
  `nuberphonei_books` varchar(255) NOT NULL,
  PRIMARY KEY (`idpstavki_table`),
  CONSTRAINT `fk_catalog_postavki` FOREIGN KEY (`idpstavki_table`) REFERENCES `Catalog books` (`Catalog books`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `postavki_books`
--

LOCK TABLES `postavki_books` WRITE;
/*!40000 ALTER TABLE `postavki_books` DISABLE KEYS */;
INSERT INTO `postavki_books` VALUES (1,'Книжный дом Волга','+7 846 200-10-10'),(2,'Литера-Снаб','+7 495 100-20-20'),(3,'АйТи-Поставка','+7 843 300-30-30');
/*!40000 ALTER TABLE `postavki_books` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `prodavtsi`
--

DROP TABLE IF EXISTS `prodavtsi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `prodavtsi` (
  `idprodavtsi` int NOT NULL AUTO_INCREMENT,
  `prodavtsico_fio` varchar(255) NOT NULL,
  `prodavtsicol_dolchnost` varchar(255) NOT NULL,
  PRIMARY KEY (`idprodavtsi`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `prodavtsi`
--

LOCK TABLES `prodavtsi` WRITE;
/*!40000 ALTER TABLE `prodavtsi` DISABLE KEYS */;
INSERT INTO `prodavtsi` VALUES (1,'Екатерина Смирнова','Продавец'),(2,'Максим Кузнецов','Старший продавец'),(3,'Светлана Романова','Кассир');
/*!40000 ALTER TABLE `prodavtsi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `status_oplati`
--

DROP TABLE IF EXISTS `status_oplati`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `status_oplati` (
  `idstatus_oplati` int NOT NULL AUTO_INCREMENT,
  `status_oplaticol` varchar(255) NOT NULL,
  PRIMARY KEY (`idstatus_oplati`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `status_oplati`
--

LOCK TABLES `status_oplati` WRITE;
/*!40000 ALTER TABLE `status_oplati` DISABLE KEYS */;
INSERT INTO `status_oplati` VALUES (1,'Оплачен'),(2,'Ожидает оплаты');
/*!40000 ALTER TABLE `status_oplati` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `vozvrati`
--

DROP TABLE IF EXISTS `vozvrati`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `vozvrati` (
  `idvozvrati` int NOT NULL AUTO_INCREMENT,
  `vozvraticolDATE` date NOT NULL,
  `vozvraticol_POKUP` int NOT NULL,
  `NUBER_POKUP` varchar(255) NOT NULL,
  `ADRES_POKUP` varchar(255) NOT NULL,
  `NUBER_ISHODZAKAZ` varchar(255) NOT NULL,
  `CODE_KNIGI` int NOT NULL,
  `NAME_KNIGI` varchar(255) NOT NULL,
  `COLICHESSTVO` int NOT NULL,
  `PRICHINA` varchar(255) NOT NULL,
  PRIMARY KEY (`idvozvrati`)
) ENGINE=InnoDB AUTO_INCREMENT=704 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vozvrati`
--

LOCK TABLES `vozvrati` WRITE;
/*!40000 ALTER TABLE `vozvrati` DISABLE KEYS */;
INSERT INTO `vozvrati` VALUES (701,'2025-02-06',1,'+7 927 111-11-11','Самара, ул. Гагарина, 12','ЗК-2401',1001,'Тень старого города',1,'Повреждена обложка'),(702,'2025-02-09',2,'+7 927 222-22-22','Самара, ул. Победы, 8','ЗК-2402',1002,'Последний маршрут',1,'Не подошла книга'),(703,'2025-02-15',3,'+7 927 666-66-66','Самара, ул. Ленинградская, 27','ЗК-2406',1010,'История Самары',1,'Ошибка при выборе');
/*!40000 ALTER TABLE `vozvrati` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `zanri_books`
--

DROP TABLE IF EXISTS `zanri_books`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `zanri_books` (
  `zanri_books` int NOT NULL AUTO_INCREMENT,
  `zanri1_books` varchar(255) NOT NULL,
  `zanri2_books` varchar(255) NOT NULL,
  PRIMARY KEY (`zanri_books`),
  CONSTRAINT `fk_catalog_zanri` FOREIGN KEY (`zanri_books`) REFERENCES `Catalog books` (`Catalog books`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `zanri_books`
--

LOCK TABLES `zanri_books` WRITE;
/*!40000 ALTER TABLE `zanri_books` DISABLE KEYS */;
INSERT INTO `zanri_books` VALUES (1,'Фэнтези','Романтика'),(2,'Детектив','Расследование'),(3,'Саморазвитие','Психология'),(4,'Роман','Современная проза'),(5,'Образование','Программирование'),(6,'Фантастика','Космос'),(7,'История','Краеведение');
/*!40000 ALTER TABLE `zanri_books` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-10 15:37:01
