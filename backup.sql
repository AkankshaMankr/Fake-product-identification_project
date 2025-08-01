-- MySQL dump 10.13  Distrib 8.0.31, for Win64 (x86_64)
--
-- Host: localhost    Database: prod_bc_server2db
-- ------------------------------------------------------
-- Server version	8.0.29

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
-- Current Database: `prod_bc_server2db`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `prod_bc_server2db` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `prod_bc_server2db`;

--
-- Temporary view structure for view `gettrasactions`
--

DROP TABLE IF EXISTS `gettrasactions`;
/*!50001 DROP VIEW IF EXISTS `gettrasactions`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `gettrasactions` AS SELECT 
 1 AS `transid`,
 1 AS `thash`,
 1 AS `prevHash`,
 1 AS `userid`,
 1 AS `prodId`,
 1 AS `prodName`,
 1 AS `price`,
 1 AS `sellerUserid`,
 1 AS `sellerName`,
 1 AS `dt`,
 1 AS `tm`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `transactions`
--

DROP TABLE IF EXISTS `transactions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `transactions` (
  `transid` int NOT NULL,
  `thash` longblob,
  `prevHash` longblob,
  `userid` longblob,
  `prodId` int DEFAULT NULL,
  `prodName` longblob,
  `price` double DEFAULT NULL,
  `sellerUserid` longblob,
  `sellerName` longblob,
  `dt` varchar(200) DEFAULT NULL,
  `tm` varchar(200) DEFAULT NULL,
  PRIMARY KEY (`transid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `transactions`
--

LOCK TABLES `transactions` WRITE;
/*!40000 ALTER TABLE `transactions` DISABLE KEYS */;
/*!40000 ALTER TABLE `transactions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'prod_bc_server2db'
--

--
-- Dumping routines for database 'prod_bc_server2db'
--
/*!50003 DROP PROCEDURE IF EXISTS `insertTrans` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `insertTrans`(in userid1 varchar(200),in prodid1 integer,in prodName1 varchar(200), in price1 double,
in selleruid1 varchar(200),in sellernm1 varchar(200), in dt1 varchar(30), in tm1 varchar(200) )
begin
declare mxid integer;
declare prevHash1 text;
IF EXISTS (select thash from transactions where   transid=(select max(transid) from transactions))
 Then
  set prevHash1=(select thash from transactions where  transid=(select max(transid) from transactions));
else
set prevHash1='NA';  
END if;
set mxid=(select ifnull(max(transid),1000) from transactions);
set mxid=mxid+1;
insert into transactions values(mxid,SHA2(mxid,256),prevHash1,aes_encrypt(userid1,mxid),prodid1,aes_encrypt(prodName1,mxid),price1
,aes_encrypt(selleruid1,mxid),aes_encrypt(sellernm1,mxid),dt1,tm1);
select mxid as transid;
end ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Current Database: `prod_bc_server1db`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `prod_bc_server1db` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `prod_bc_server1db`;

--
-- Temporary view structure for view `gettrasactions`
--

DROP TABLE IF EXISTS `gettrasactions`;
/*!50001 DROP VIEW IF EXISTS `gettrasactions`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `gettrasactions` AS SELECT 
 1 AS `transid`,
 1 AS `thash`,
 1 AS `prevHash`,
 1 AS `userid`,
 1 AS `prodId`,
 1 AS `prodName`,
 1 AS `price`,
 1 AS `sellerUserid`,
 1 AS `sellerName`,
 1 AS `dt`,
 1 AS `tm`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `transactions`
--

DROP TABLE IF EXISTS `transactions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `transactions` (
  `transid` int NOT NULL,
  `thash` longblob,
  `prevHash` longblob,
  `userid` longblob,
  `prodId` int DEFAULT NULL,
  `prodName` longblob,
  `price` double DEFAULT NULL,
  `sellerUserid` longblob,
  `sellerName` longblob,
  `dt` varchar(200) DEFAULT NULL,
  `tm` varchar(200) DEFAULT NULL,
  PRIMARY KEY (`transid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `transactions`
--

LOCK TABLES `transactions` WRITE;
/*!40000 ALTER TABLE `transactions` DISABLE KEYS */;
INSERT INTO `transactions` VALUES (1001,_binary 'fe675fe7aaee830b6fed09b64e034f84dcbdaeb429d9cccd4ebb90e15af8dd71',_binary 'NA',_binary 'èN>\€[\È9õ”Æ)\"',1004,_binary '%\0e\—\»{\Z∫¿\Ì\nØ|z\Õ',60,_binary 'À≥l\r≤XI¡§X˚Ñ',_binary 'À≥l\r≤XI¡§X˚Ñ','20/2/2024','19:54'),(1002,_binary 'b281bc2c616cb3c3a097215fdc9397ae87e6e06b156cc34e656be7a1a9ce8839',_binary 'fe675fe7aaee830b6fed09b64e034f84dcbdaeb429d9cccd4ebb90e15af8dd71',_binary '5«áÒÅT∑ùçuL3ˆÚ',1005,_binary '\„»ìºü\\SG\\ÙÑ)Mù\ÿ\Z',70,_binary '¡˘∫n\ﬁ\—{D)Gl\Œ',_binary '∞éÜ\÷\∆yéë|I*\◊¡ä','20/2/2024','20:13');
/*!40000 ALTER TABLE `transactions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'prod_bc_server1db'
--

--
-- Dumping routines for database 'prod_bc_server1db'
--
/*!50003 DROP PROCEDURE IF EXISTS `insertTrans` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `insertTrans`(in userid1 varchar(200),in prodid1 integer,in prodName1 varchar(200), in price1 double,
in selleruid1 varchar(200),in sellernm1 varchar(200), in dt1 varchar(30), in tm1 varchar(200) )
begin
declare mxid integer;
declare prevHash1 text;
IF EXISTS (select thash from transactions where   transid=(select max(transid) from transactions))
 Then
  set prevHash1=(select thash from transactions where  transid=(select max(transid) from transactions));
else
set prevHash1='NA';  
END if;
set mxid=(select ifnull(max(transid),1000) from transactions);
set mxid=mxid+1;
insert into transactions values(mxid,SHA2(mxid,256),prevHash1,aes_encrypt(userid1,mxid),prodid1,aes_encrypt(prodName1,mxid),price1
,aes_encrypt(selleruid1,mxid),aes_encrypt(sellernm1,mxid),dt1,tm1);
select mxid as transid;
end ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Current Database: `fake_prod_detection_db`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `fake_prod_detection_db` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `fake_prod_detection_db`;

--
-- Table structure for table `cart`
--

DROP TABLE IF EXISTS `cart`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cart` (
  `cartId` int NOT NULL,
  `userid` varchar(200) DEFAULT NULL,
  `prodTitle` varchar(200) DEFAULT NULL,
  `prodId` int DEFAULT NULL,
  `quantity` int DEFAULT NULL,
  `price` double DEFAULT NULL,
  `totalprice` double DEFAULT NULL,
  `dt` varchar(200) DEFAULT NULL,
  `category` varchar(200) DEFAULT NULL,
  `subcategory` varchar(200) DEFAULT NULL,
  `sellerUserid` varchar(200) DEFAULT NULL,
  `sellerUserName` varchar(200) DEFAULT NULL,
  `sellerType` varchar(200) DEFAULT NULL,
  PRIMARY KEY (`cartId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cart`
--

LOCK TABLES `cart` WRITE;
/*!40000 ALTER TABLE `cart` DISABLE KEYS */;
/*!40000 ALTER TABLE `cart` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `categories`
--

DROP TABLE IF EXISTS `categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categories` (
  `cateid` int NOT NULL,
  `cate` varchar(200) DEFAULT NULL,
  PRIMARY KEY (`cateid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categories`
--

LOCK TABLES `categories` WRITE;
/*!40000 ALTER TABLE `categories` DISABLE KEYS */;
INSERT INTO `categories` VALUES (1,'Branded Foods'),(2,'Households'),(3,'Kitchen'),(4,'Soft Drinks'),(5,'Juices'),(6,'Bread & Bakery');
/*!40000 ALTER TABLE `categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cities`
--

DROP TABLE IF EXISTS `cities`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cities` (
  `city` text,
  `state` text
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cities`
--

LOCK TABLES `cities` WRITE;
/*!40000 ALTER TABLE `cities` DISABLE KEYS */;
INSERT INTO `cities` VALUES ('city','state'),('city','state'),('Cachar','Assam'),('Darrang','Assam'),('Dhemaji','Assam'),('Dima Hasao','Assam'),('Kamrup','Assam'),('Karbi Anglong','Assam'),('Lakhimpur','Assam'),('Sivasagar','Assam'),('Sonitpur','Assam'),('Tinsukia','Assam'),('Abhayapuri','Assam'),('Amguri','Assam'),('Anandnagaar','Assam'),('Barpeta','Assam'),('Barpeta Road','Assam'),('Bilasipara','Assam'),('Bongaigaon','Assam'),('Dhekiajuli','Assam'),('Dhubri','Assam'),('Dibrugarh','Assam'),('Digboi','Assam'),('Diphu','Assam'),('Dispur*','Assam'),('Duliajan Oil Town','Assam'),('Gauripur','Assam'),('Goalpara','Assam'),('Golaghat','Assam'),('Guwahati','Assam'),('Haflong','Assam'),('Hailakandi','Assam'),('Hojai','Assam'),('Jorhat','Assam'),('Karimganj','Assam'),('Kokrajhar','Assam'),('Lanka','Assam'),('Lumding','Assam'),('Mangaldoi','Assam'),('Mankachar','Assam'),('Margherita','Assam'),('Mariani','Assam'),('Marigaon','Assam'),('Nagaon','Assam'),('Nalbari','Assam'),('North Lakhimpur','Assam'),('Anantnag','Jammu and Kashmir'),('Bandipora','Jammu and Kashmir'),('Baramulla','Jammu and Kashmir'),('Budgam','Jammu and Kashmir'),('Doda','Jammu and Kashmir'),('Jammu','Jammu and Kashmir'),('Kargil','Jammu and Kashmir'),('Kathua','Jammu and Kashmir'),('Kupwara','Jammu and Kashmir'),('Leh','Jammu and Kashmir'),('Poonch','Jammu and Kashmir'),('Pulwama','Jammu and Kashmir'),('Rajouri','Jammu and Kashmir'),('Reasi','Jammu and Kashmir'),('Shopian','Jammu and Kashmir'),('Srinagar','Jammu and Kashmir'),('Udhampur','Jammu and Kashmir'),('Achalpur','Maharashtra'),('Ahmednagar','Maharashtra'),('Ahmedpur','Maharashtra'),('Ajra','Maharashtra'),('Akkalkot','Maharashtra'),('Akola','Maharashtra'),('Akot','Maharashtra'),('Alandi','Maharashtra'),('Alibag','Maharashtra'),('Amalner','Maharashtra'),('Ambad','Maharashtra'),('Ambejogai','Maharashtra'),('Ambivali Tarf Wankhal','Maharashtra'),('Amravati','Maharashtra'),('Anjangaon','Maharashtra'),('Arvi','Maharashtra'),('Ashta','Maharashtra'),('Aurangabad','Maharashtra'),('Ausa','Maharashtra'),('Baramati','Maharashtra'),('Bhandara','Maharashtra'),('Beed','Maharashtra'),('Bhiwandi','Maharashtra'),('Bhusawal','Maharashtra'),('Buldhana','Maharashtra'),('Chalisgaon','Maharashtra'),('Chandrapur','Maharashtra'),('Chinchani','Maharashtra'),('Chiplun','Maharashtra'),('Daund','Maharashtra'),('Devgarh','Maharashtra'),('Dhule','Maharashtra'),('Dombivli','Maharashtra'),('Durgapur','Maharashtra'),('Gadchiroli','Maharashtra'),('Ghatanji','Maharashtra'),('Gondiya','Maharashtra'),('Hingoli','Maharashtra'),('Ichalkaranji','Maharashtra'),('Jalgaon','Maharashtra'),('Jalna','Maharashtra'),('Junnar','Maharashtra'),('Kalyan','Maharashtra'),('Kamthi','Maharashtra'),('Karad','Maharashtra'),('karjat','Maharashtra'),('Kolhapur','Maharashtra'),('Latur','Maharashtra'),('Loha','Maharashtra'),('Lonar','Maharashtra'),('Lonavla','Maharashtra'),('Mahabaleswar','Maharashtra'),('Mahad','Maharashtra'),('Mahuli','Maharashtra'),('Malegaon','Maharashtra'),('Malkapur','Maharashtra'),('Manchar','Maharashtra'),('Mangalvedhe','Maharashtra'),('Mangrulpir','Maharashtra'),('Manjlegaon','Maharashtra'),('Manmad','Maharashtra'),('Manwath','Maharashtra'),('Mehkar','Maharashtra'),('Mhaswad','Maharashtra'),('Mira-Bhayandar','Maharashtra'),('Miraj','Maharashtra'),('Morshi','Maharashtra'),('Mukhed','Maharashtra'),('Mul','Maharashtra'),('Mumbai','Maharashtra'),('Murtijapur','Maharashtra'),('Nagpur','Maharashtra'),('Nalasopara','Maharashtra'),('Nanded-Waghala','Maharashtra'),('Nandgaon','Maharashtra'),('Nandura','Maharashtra'),('Nandurbar','Maharashtra'),('Narkhed','Maharashtra'),('Nashik','Maharashtra'),('Navi Mumbai','Maharashtra'),('Nawapur','Maharashtra'),('Nilanga','Maharashtra'),('Osmanabad','Maharashtra'),('Ozar','Maharashtra'),('Pachora','Maharashtra'),('Paithan','Maharashtra'),('Palghar','Maharashtra'),('Pandharkaoda','Maharashtra'),('Pandharpur','Maharashtra'),('Panvel','Maharashtra'),('Parbhani','Maharashtra'),('Parli','Maharashtra'),('Parola','Maharashtra'),('Partur','Maharashtra'),('Pathardi','Maharashtra'),('Pathri','Maharashtra'),('Patur','Maharashtra'),('Pauni','Maharashtra'),('Pen','Maharashtra'),('Phaltan','Maharashtra'),('Pulgaon','Maharashtra'),('Pune','Maharashtra'),('Purna','Maharashtra'),('Pusad','Maharashtra'),('Raigad','Maharashtra'),('Ratnagiri','Maharashtra'),('Sangli','Maharashtra'),('Satara','Maharashtra'),('Sindhudurg','Maharashtra'),('Solapur','Maharashtra'),('Thane','Maharashtra'),('Wardha','Maharashtra'),('Washim','Maharashtra'),('Yavatmal','Maharashtra'),('Achhnera','Uttar Pradesh'),('Adari','Uttar Pradesh'),('Agra','Uttar Pradesh'),('Aligarh','Uttar Pradesh'),('Allahabad','Uttar Pradesh'),('Ambedkar Nagar','Uttar Pradesh'),('Amroha','Uttar Pradesh'),('Auraiya','Uttar Pradesh'),('Azamgarh','Uttar Pradesh'),('Badaun','Uttar Pradesh'),('Bagpat','Uttar Pradesh'),('Bahraich','Uttar Pradesh'),('Ballia','Uttar Pradesh'),('Balrampur','Uttar Pradesh'),('Banda','Uttar Pradesh'),('Barabanki','Uttar Pradesh'),('Bareilly','Uttar Pradesh'),('Bharthana','Uttar Pradesh'),('Bijnor','Uttar Pradesh'),('Budaun','Uttar Pradesh'),('Bulandshahr','Uttar Pradesh'),('Chakeri','Uttar Pradesh'),('Chandauli','Uttar Pradesh'),('Chandausi','Uttar Pradesh'),('Charkhari','Uttar Pradesh'),('Chitrakoot','Uttar Pradesh'),('Dadri','Uttar Pradesh'),('Deoria','Uttar Pradesh'),('Dhampur','Uttar Pradesh'),('Etah','Uttar Pradesh'),('Etawah','Uttar Pradesh'),('Faizabad','Uttar Pradesh'),('Farrukhabad','Uttar Pradesh'),('Fatehabad','Uttar Pradesh'),('Fatehgarh','Uttar Pradesh'),('Fatehpur','Uttar Pradesh'),('Fatehpur','Uttar Pradesh'),('Fatehpur Chaurasi','Uttar Pradesh'),('Fatehpur Sikri','Uttar Pradesh'),('Firozabad','Uttar Pradesh'),('Ghatampur','Uttar Pradesh'),('Gautam Buddha Nagar','Uttar Pradesh'),('Ghaziabad','Uttar Pradesh'),('Ghazipur','Uttar Pradesh'),('Gonda','Uttar Pradesh'),('Gorakhpur','Uttar Pradesh'),('Greater Noida','Uttar Pradesh'),('Hamirpur','Uttar Pradesh'),('Hapur','Uttar Pradesh'),('Hardoi','Uttar Pradesh'),('Hastinapur','Uttar Pradesh'),('Hathras','Uttar Pradesh'),('Jais','Uttar Pradesh'),('Jajmau','Uttar Pradesh'),('Jalaun','Uttar Pradesh'),('Jaunpur','Uttar Pradesh'),('Jhansi','Uttar Pradesh'),('Jyotiba Phule Nagar','Uttar Pradesh'),('Kannauj','Uttar Pradesh'),('Kalpi','Uttar Pradesh'),('Kanpur','Uttar Pradesh'),('Kanpur Nagar','Uttar Pradesh'),('Kaushambi','Uttar Pradesh'),('Kheri','Uttar Pradesh'),('Kota','Uttar Pradesh'),('Kulpahar','Uttar Pradesh'),('Kushinagar','Uttar Pradesh'),('Laharpur','Uttar Pradesh'),('Lakhimpur','Uttar Pradesh'),('Lal Gopalganj Nindaura','Uttar Pradesh'),('Lalganj','Uttar Pradesh'),('Lalitpur','Uttar Pradesh'),('Lar','Uttar Pradesh'),('Loni','Uttar Pradesh'),('Lucknow','Uttar Pradesh'),('Mahoba','Uttar Pradesh'),('Maharajganj','Uttar Pradesh'),('Mainpuri','Uttar Pradesh'),('Mathura','Uttar Pradesh'),('Mau','Uttar Pradesh'),('Meerut','Uttar Pradesh'),('Mirzapur','Uttar Pradesh'),('Modinagar','Uttar Pradesh'),('Moradabad','Uttar Pradesh'),('Muradnagar','Uttar Pradesh'),('Muzaffarnagar','Uttar Pradesh'),('Nagina','Uttar Pradesh'),('Najibabad','Uttar Pradesh'),('Nakur','Uttar Pradesh'),('Nanpara','Uttar Pradesh'),('Naraura','Uttar Pradesh'),('Naugawan Sadat','Uttar Pradesh'),('Nautanwa','Uttar Pradesh'),('Nawabganj','Uttar Pradesh'),('Nehtaur','Uttar Pradesh'),('Noida','Uttar Pradesh'),('Noorpur','Uttar Pradesh'),('Obra','Uttar Pradesh'),('Orai','Uttar Pradesh'),('Padrauna','Uttar Pradesh'),('Palia Kalan','Uttar Pradesh'),('Parasi','Uttar Pradesh'),('Phulpur','Uttar Pradesh'),('Pihani','Uttar Pradesh'),('Pilibhit','Uttar Pradesh'),('Pilkhuwa','Uttar Pradesh'),('Powayan','Uttar Pradesh'),('Pratapgarh','Uttar Pradesh'),('Pukhrayan','Uttar Pradesh'),('Puranpur','Uttar Pradesh'),('Purquazi','Uttar Pradesh'),('Purwa','Uttar Pradesh'),('Raebareli','Uttar Pradesh'),('Ramabai Nagar','Uttar Pradesh'),('Rampur','Uttar Pradesh'),('Saharanpur','Uttar Pradesh'),('Sant Kabir Nagar','Uttar Pradesh'),('Sant Ravidas Nagar','Uttar Pradesh'),('Shahjahanpur','Uttar Pradesh'),('Shravasti','Uttar Pradesh'),('Siddharthnagar','Uttar Pradesh'),('Sitapur','Uttar Pradesh'),('Sonbhadra','Uttar Pradesh'),('Sultanpur','Uttar Pradesh'),('Unnao','Uttar Pradesh'),('Varanasi','Uttar Pradesh'),('Adalaj','Gujarat'),('Adityana','Gujarat'),('Ahmedabad','Gujarat'),('Alang','Gujarat'),('Ambaji','Gujarat'),('Ambaliyasan','Gujarat'),('Amreli','Gujarat'),('Anand','Gujarat'),('Andada','Gujarat'),('Anjar','Gujarat'),('Anklav','Gujarat'),('Ankleshwar','Gujarat'),('Antaliya','Gujarat'),('Arambhada','Gujarat'),('Atul','Gujarat'),('Banaskantha','Gujarat'),('Bharuch','Gujarat'),('Bhavnagar','Gujarat'),('Bhuj','Gujarat'),('Cambay','Gujarat'),('Dahod','Gujarat'),('Dang','Gujarat'),('Deesa','Gujarat'),('Dehgam','Gujarat'),('Dharampur','Gujarat'),('Dholka','Gujarat'),('Dwarka','Gujarat'),('Gandhidham','Gujarat'),('Gandhinagar','Gujarat'),('Godhra','Gujarat'),('Himatnagar','Gujarat'),('Idar','Gujarat'),('Jamnagar','Gujarat'),('Junagadh','Gujarat'),('Kachchh','Gujarat'),('Kadi','Gujarat'),('Kalavad','Gujarat'),('Kalol','Gujarat'),('Kapadvanj','Gujarat'),('Karjan','Gujarat'),('Keshod','Gujarat'),('Khambhalia','Gujarat'),('Khambhat','Gujarat'),('Kheda','Gujarat'),('Khedbrahma','Gujarat'),('Kheralu','Gujarat'),('Kodinar','Gujarat'),('Lathi','Gujarat'),('Limbdi','Gujarat'),('Lunawada','Gujarat'),('Mahesana','Gujarat'),('Mahuva','Gujarat'),('Manavadar','Gujarat'),('Mandvi','Gujarat'),('Mangrol','Gujarat'),('Mansa','Gujarat'),('Mehmedabad','Gujarat'),('Mithapur','Gujarat'),('Modasa','Gujarat'),('Morvi','Gujarat'),('Nadiad','Gujarat'),('Narmada','Gujarat'),('Navsari','Gujarat'),('Padra','Gujarat'),('Palanpur','Gujarat'),('Palitana','Gujarat'),('Panchmahal','Gujarat'),('Pardi','Gujarat'),('Patan','Gujarat'),('Petlad','Gujarat'),('Porbandar','Gujarat'),('Rajkot','Gujarat'),('Sabarkantha','Gujarat'),('Surat','Gujarat'),('Surendranagar','Gujarat'),('Tapi','Gujarat'),('Vadodara','Gujarat'),('Valsad','Gujarat'),('Adoni','Andhra Pradesh'),('Amadalavalasa','Andhra Pradesh'),('Amalapuram','Andhra Pradesh'),('Anakapalle','Andhra Pradesh'),('Anantapur','Andhra Pradesh'),('Badepalle','Andhra Pradesh'),('Banganapalle','Andhra Pradesh'),('Bapatla','Andhra Pradesh'),('Bellampalle','Andhra Pradesh'),('Bethamcherla','Andhra Pradesh'),('Bhadrachalam','Andhra Pradesh'),('Bhainsa','Andhra Pradesh'),('Bheemunipatnam','Andhra Pradesh'),('Bhimavaram','Andhra Pradesh'),('Bhongir','Andhra Pradesh'),('Bobbili','Andhra Pradesh'),('Bodhan','Andhra Pradesh'),('Chapirevula','Andhra Pradesh'),('Chilakaluripet','Andhra Pradesh'),('Chirala','Andhra Pradesh'),('Chittoor','Andhra Pradesh'),('Cuddapah','Andhra Pradesh'),('Devarakonda','Andhra Pradesh'),('Dharmavaram','Andhra Pradesh'),('Eluru','Andhra Pradesh'),('Farooqnagar','Andhra Pradesh'),('Gadwal','Andhra Pradesh'),('Gooty','Andhra Pradesh'),('Gudivada','Andhra Pradesh'),('Gudur','Andhra Pradesh'),('Guntakal','Andhra Pradesh'),('Guntur','Andhra Pradesh'),('Hanuman Junction','Andhra Pradesh'),('Hindupur','Andhra Pradesh'),('Ichchapuram','Andhra Pradesh'),('Jaggaiahpet','Andhra Pradesh'),('Jagtial','Andhra Pradesh'),('Jammalamadugu','Andhra Pradesh'),('Jangaon','Andhra Pradesh'),('Kadapa','Andhra Pradesh'),('Kadiri','Andhra Pradesh'),('Kagaznagar','Andhra Pradesh'),('Kakinada','Andhra Pradesh'),('Kalyandurg','Andhra Pradesh'),('Kamareddy','Andhra Pradesh'),('Kandukur','Andhra Pradesh'),('Kavali','Andhra Pradesh'),('Kodad','Andhra Pradesh'),('Koratla','Andhra Pradesh'),('Kothagudem','Andhra Pradesh'),('Kothapeta','Andhra Pradesh'),('Kovvur','Andhra Pradesh'),('Kurnool','Andhra Pradesh'),('Kyathampalle','Andhra Pradesh'),('Macherla','Andhra Pradesh'),('Machilipatnam','Andhra Pradesh'),('Madanapalle','Andhra Pradesh'),('Mancherial','Andhra Pradesh'),('Mandamarri','Andhra Pradesh'),('Mandapeta','Andhra Pradesh'),('Mangalagiri','Andhra Pradesh'),('Manuguru','Andhra Pradesh'),('Markapur','Andhra Pradesh'),('Miryalaguda','Andhra Pradesh'),('Mogalthur','Andhra Pradesh'),('Nagari','Andhra Pradesh'),('Nagarkurnool','Andhra Pradesh'),('Nandyal','Andhra Pradesh'),('Narasapur','Andhra Pradesh'),('Narasaraopet','Andhra Pradesh'),('Narayanpet','Andhra Pradesh'),('Narsipatnam','Andhra Pradesh'),('Nellore','Andhra Pradesh'),('Nidadavole','Andhra Pradesh'),('Nirmal','Andhra Pradesh'),('Nuzvid','Andhra Pradesh'),('Ongole','Andhra Pradesh'),('Palacole','Andhra Pradesh'),('Palasa Kasibugga','Andhra Pradesh'),('Palwancha','Andhra Pradesh'),('Parvathipuram','Andhra Pradesh'),('Pedana','Andhra Pradesh'),('Peddapuram','Andhra Pradesh'),('Pithapuram','Andhra Pradesh'),('Pondur','Andhra Pradesh'),('Ponnur','Andhra Pradesh'),('Proddatur','Andhra Pradesh'),('Punganur','Andhra Pradesh'),('Puttur','Andhra Pradesh'),('East godavari','Andhra Pradesh'),('Krishna','Andhra Pradesh'),('Prakasam','Andhra Pradesh'),('Sri Potti Sriramulu Nellore','Andhra Pradesh'),('Srikakulam','Andhra Pradesh'),('Visakhapatanam','Andhra Pradesh'),('Vizianagaram','Andhra Pradesh'),('West Godavari','Andhra Pradesh'),('YSR district','Andhra Pradesh'),('Aalanavara','Karnataka'),('Adyar','Karnataka'),('Afzalpura','Karnataka'),('Alandha','Karnataka'),('Alur','Karnataka'),('Ambikaanagara','Karnataka'),('Anekal','Karnataka'),('Ankola','Karnataka'),('Annigeri','Karnataka'),('Arkalgud','Karnataka'),('Arsikere','Karnataka'),('Athni','Karnataka'),('Aurad','Karnataka'),('Bagalkot','Karnataka'),('Bellary','Karnataka'),('Bangalore','Karnataka'),('Belgaum','Karnataka'),('Bengaluru','Karnataka'),('Bidar','Karnataka'),('Bijapur','Karnataka'),('Chamarajanagara','Karnataka'),('Chikaballapura','Karnataka'),('Chikkamagalur','Karnataka'),('Chikkodi','Karnataka'),('Chinthaamani','Karnataka'),('Chitradurga','Karnataka'),('Davanagere','Karnataka'),('Dharwad','Karnataka'),('Gadhaga','Karnataka'),('Gadag','Karnataka'),('Gokak','Karnataka'),('Gulbarga','Karnataka'),('Gundlupet','Karnataka'),('Hassan','Karnataka'),('Haveri','Karnataka'),('Hosapet','Karnataka'),('Hubbali','Karnataka'),('Hukkeri','Karnataka'),('Kaarkala','Karnataka'),('Kalburgi','Karnataka'),('Karwar','Karnataka'),('Kodagu','Karnataka'),('Kolar','Karnataka'),('Kota','Karnataka'),('Koppal','Karnataka'),('Lakshmishawara','Karnataka'),('Lingsuguru','Karnataka'),('Maagadi','Karnataka'),('Maaluru','Karnataka'),('Maanvi','Karnataka'),('Maddhuru','Karnataka'),('Madhugiri','Karnataka'),('Madikeri','Karnataka'),('Mahalingapura','Karnataka'),('Malavalli','Karnataka'),('Mandya','Karnataka'),('Mangalooru','Karnataka'),('Mudabidri','Karnataka'),('Mudalagi','Karnataka'),('Muddebihala','Karnataka'),('Mudhola','Karnataka'),('Mulabaagilu','Karnataka'),('Mundaragi','Karnataka'),('Mysore','Karnataka'),('Nanjanagoodu','Karnataka'),('Nippani','Karnataka'),('Paavagada','Karnataka'),('Pereyaapatna','Karnataka'),('Puthooru','Karnataka'),('Raichur','Karnataka'),('Ramanagara','Karnataka'),('Shimoga','Karnataka'),('Tumkur','Karnataka'),('Udupi','Karnataka'),('Uttara Kannada','Karnataka'),('Yadgir','Karnataka'),('Adoor','Kerala'),('Akathiyoor','Kerala'),('Alappuzha','Kerala'),('Ancharakandy','Kerala'),('Aroor','Kerala'),('Ashtamichira','Kerala'),('Attingal','Kerala'),('Avinissery','Kerala'),('Chalakudy','Kerala'),('Changanassery','Kerala'),('Chendamangalam','Kerala'),('Chengannur','Kerala'),('Cherthala','Kerala'),('Cheruthazham','Kerala'),('Chittur-Thathamangalam','Kerala'),('Chockli','Kerala'),('Ernakulam','Kerala'),('Erattupetta','Kerala'),('Guruvayoor','Kerala'),('Idukki','Kerala'),('Irinjalakuda','Kerala'),('Kadirur','Kerala'),('Kalliasseri','Kerala'),('Kalpetta','Kerala'),('Kanhangad','Kerala'),('Kanjikkuzhi','Kerala'),('Kannur','Kerala'),('Kasaragod','Kerala'),('Kayamkulam','Kerala'),('Kochi','Kerala'),('Kodungallur','Kerala'),('Kollam','Kerala'),('Koothuparamba','Kerala'),('Kothamangalam','Kerala'),('Kottayam','Kerala'),('Kozhikode','Kerala'),('Kunnamkulam','Kerala'),('Mahe','Kerala'),('Malappuram','Kerala'),('Mattannur','Kerala'),('Mavelikkara','Kerala'),('Mavoor','Kerala'),('Muvattupuzha','Kerala'),('Nedumangad','Kerala'),('Neyyattinkara','Kerala'),('Nilambur','Kerala'),('Ottappalam','Kerala'),('Palai','Kerala'),('Palakkad','Kerala'),('Panamattom','Kerala'),('Panniyannur','Kerala'),('Pappinisseri','Kerala'),('Paravoor','Kerala'),('Pathanamthitta','Kerala'),('Peringathur','Kerala'),('Perinthalmanna','Kerala'),('Perumbavoor','Kerala'),('Ponkunnam','Kerala'),('Ponnani','Kerala'),('Punalur','Kerala'),('Puthuppally','Kerala'),('Thrissur','Kerala'),('Wayanad','Kerala'),('Adra','West Bengal'),('Alipurduar','West Bengal'),('Arambagh','West Bengal'),('Asansol','West Bengal'),('Baharampur','West Bengal'),('Bally','West Bengal'),('Balurghat','West Bengal'),('Bankura','West Bengal'),('Barakar','West Bengal'),('Barasat','West Bengal'),('Bardhaman','West Bengal'),('Barrackpur','West Bengal'),('Bidhan Nagar','West Bengal'),('Birbhum','West Bengal'),('Chinsura','West Bengal'),('Contai','West Bengal'),('Cooch Behar','West Bengal'),('Dakshin Dinajpur','West Bengal'),('Dalkhola','West Bengal'),('Darjeeling','West Bengal'),('Dhulian','West Bengal'),('Dumdum','West Bengal'),('Durgapur','West Bengal'),('Habra*','West Bengal'),('Haldia','West Bengal'),('Howrah','West Bengal'),('Hugli-Chuchura','West Bengal'),('Islampur','West Bengal'),('Jalpaiguri','West Bengal'),('Jhargram','West Bengal'),('Kalimpong','West Bengal'),('Kharagpur','West Bengal'),('Kolkata','West Bengal'),('Konnagar','West Bengal'),('Krishnanagar','West Bengal'),('Mainaguri','West Bengal'),('Mal','West Bengal'),('Maldah','West Bengal'),('Mathabhanga','West Bengal'),('Medinipur','West Bengal'),('Memari','West Bengal'),('Monoharpur','West Bengal'),('Murshidabad','West Bengal'),('Nabadwip','West Bengal'),('Nadia','West Bengal'),('Naihati','West Bengal'),('Panchla','West Bengal'),('Pandua','West Bengal'),('Paschim Punropara','West Bengal'),('Purulia','West Bengal'),('North 24 Parganas','West Bengal'),('Paschim Medinipur','West Bengal'),('Purba Medinipur','West Bengal'),('Purulia','West Bengal'),('South 24 Parganas','West Bengal'),('Uttar Dinajpur','West Bengal'),('Agartala','Tripura'),('Badharghat','Tripura'),('Dhalai','Tripura'),('North Tripura','Tripura'),('South Tripura','Tripura'),('West Tripura','Tripura'),('Dharmanagar','Tripura'),('Indranagar','Tripura'),('Jogendranagar','Tripura'),('Kailasahar','Tripura'),('Khowai','Tripura'),('Pratapgarh','Tripura'),('Ahiwara','Chhattisgarh'),('Akaltara','Chhattisgarh'),('Ambagarh Chowki','Chhattisgarh'),('Ambikapur','Chhattisgarh'),('Arang','Chhattisgarh'),('Bade Bacheli','Chhattisgarh'),('Balod','Chhattisgarh'),('Baloda Bazar','Chhattisgarh'),('Bastar','Chhattisgarh'),('Basna','Chhattisgarh'),('Bemetra','Chhattisgarh'),('Bhatapara','Chhattisgarh'),('Bhilai','Chhattisgarh'),('Bilaspur','Chhattisgarh'),('Bijapur','Chhattisgarh'),('Birgaon','Chhattisgarh'),('Champa','Chhattisgarh'),('Chirmiri','Chhattisgarh'),('Dantewada','Chhattisgarh'),('Dalli-Rajhara','Chhattisgarh'),('Dhamtari','Chhattisgarh'),('Dipka','Chhattisgarh'),('Dongargarh','Chhattisgarh'),('Durg-Bhilai Nagar','Chhattisgarh'),('Gobranawapara','Chhattisgarh'),('Jagdalpur','Chhattisgarh'),('Janjgir','Chhattisgarh'),('Jashpurnagar','Chhattisgarh'),('Kabirdham','Chhattisgarh'),('Kanker','Chhattisgarh'),('Kawardha','Chhattisgarh'),('Kondagaon','Chhattisgarh'),('Korba','Chhattisgarh'),('Koriya','Chhattisgarh'),('Mahasamund','Chhattisgarh'),('Mahendragarh','Chhattisgarh'),('Mungeli','Chhattisgarh'),('Naila Janjgir','Chhattisgarh'),('Narayanpur','Chhattisgarh'),('Raigarh','Chhattisgarh'),('Raipur','Chhattisgarh'),('Rajnandgaon','Chhattisgarh'),('Surguja','Chhattisgarh'),('Ahmedgarh','Punjab'),('Amritsar','Punjab'),('Barnala','Punjab'),('Batala','Punjab'),('Bathinda','Punjab'),('Bhagha Purana','Punjab'),('Budhlada','Punjab'),('Dasua','Punjab'),('Dhuri','Punjab'),('Dinanagar','Punjab'),('Faridkot','Punjab'),('Fazilka','Punjab'),('Firozpur','Punjab'),('Firozpur Cantt.','Punjab'),('Fatehgarh Sahib','Punjab'),('Giddarbaha','Punjab'),('Gobindgarh','Punjab'),('Gurdaspur','Punjab'),('Hoshiarpur','Punjab'),('Jagraon','Punjab'),('Jaitu','Punjab'),('Jalalabad','Punjab'),('Jalandhar','Punjab'),('Jalandhar Cantt.','Punjab'),('Jandiala','Punjab'),('Kamahi Devi','Punjab'),('Kapurthala','Punjab'),('Karoran','Punjab'),('Kartarpur','Punjab'),('Khanna','Punjab'),('Kharar','Punjab'),('Kot Kapura','Punjab'),('Kurali','Punjab'),('Longowal','Punjab'),('Ludhiana','Punjab'),('Malerkotla','Punjab'),('Malout','Punjab'),('Mansa','Punjab'),('Maur','Punjab'),('Moga','Punjab'),('Mohali','Punjab'),('Morinda','Punjab'),('Mukatsar','Punjab'),('Mukerian','Punjab'),('Muktsar','Punjab'),('Nabha','Punjab'),('Nakodar','Punjab'),('Nangal','Punjab'),('Nawanshahr','Punjab'),('Pathankot','Punjab'),('Patiala','Punjab'),('Patran','Punjab'),('Patti','Punjab'),('Phagwara','Punjab'),('Phillaur','Punjab'),('Rupnagar','Punjab'),('Sangrur','Punjab'),('Shahid Bhagat Singh Nagar','Punjab'),('Tarn Taran','Punjab'),('Aizawl','Mizoram'),('Champhai','Mizoram'),('Kolasib','Mizoram'),('Lawngtlai','Mizoram'),('Lunglei','Mizoram'),('Mamit','Mizoram'),('Saiha','Mizoram'),('Serchhip','Mizoram'),('Ajmer','Rajasthan'),('Alwar','Rajasthan'),('Bali','Rajasthan'),('Bandikui','Rajasthan'),('Banswara','Rajasthan'),('Baran','Rajasthan'),('Barmer','Rajasthan'),('Beawar','Rajasthan'),('Bharatpur','Rajasthan'),('Bhilwara','Rajasthan'),('Bhinmal','Rajasthan'),('Bikaner','Rajasthan'),('Bilara','Rajasthan'),('Biwani','Rajasthan'),('Bundi','Rajasthan'),('Chittorgarh','Rajasthan'),('Churu','Rajasthan'),('Dausa','Rajasthan'),('Dholpur','Rajasthan'),('Devgarh','Rajasthan'),('Dungarpur','Rajasthan'),('Falna','Rajasthan'),('Fatehpur','Rajasthan'),('Ganganagar','Rajasthan'),('Hanumangarh','Rajasthan'),('Harsawa','Rajasthan'),('Jaipur','Rajasthan'),('Jaisalmer','Rajasthan'),('Jaitaran','Rajasthan'),('Jalore','Rajasthan'),('Jhalawar','Rajasthan'),('Jhunjhunu','Rajasthan'),('Jodhpur','Rajasthan'),('Karauli','Rajasthan'),('Kota','Rajasthan'),('Lachhmangarh','Rajasthan'),('Ladnu','Rajasthan'),('Lakheri','Rajasthan'),('Lalsot','Rajasthan'),('Losal','Rajasthan'),('Mahwa','Rajasthan'),('Makrana','Rajasthan'),('Malpura','Rajasthan'),('Mandalgarh','Rajasthan'),('Mandawa','Rajasthan'),('Mangrol','Rajasthan'),('Merta City','Rajasthan'),('Mount Abu','Rajasthan'),('Nadbai','Rajasthan'),('Nagar','Rajasthan'),('Nagaur','Rajasthan'),('Nargund','Rajasthan'),('Nasirabad','Rajasthan'),('Nathdwara','Rajasthan'),('Navalgund','Rajasthan'),('Nawalgarh','Rajasthan'),('Neem-Ka-Thana','Rajasthan'),('Nelamangala','Rajasthan'),('Nimbahera','Rajasthan'),('Niwai','Rajasthan'),('Nohar','Rajasthan'),('Nokha','Rajasthan'),('Pali','Rajasthan'),('Phalodi','Rajasthan'),('Phulera','Rajasthan'),('Pilani','Rajasthan'),('Pilibanga','Rajasthan'),('Pindwara','Rajasthan'),('Pipar City','Rajasthan'),('Prantij','Rajasthan'),('Pratapgarh','Rajasthan'),('Rajsamand','Rajasthan'),('Sawai Madhopur','Rajasthan'),('Sikar','Rajasthan'),('Sirohi','Rajasthan'),('Tonk','Rajasthan'),('Udaipur','Rajasthan'),('Aldona','Goa'),('Curchorem Cacora','Goa'),('Goa Velha','Goa'),('Madgaon','Goa'),('Mapusa','Goa'),('Margao','Goa'),('Marmagao','Goa'),('North Goa','Goa'),('Panaji','Goa'),('South Goa','Goa'),('Almora','Uttarakhand'),('Bageshwar','Uttarakhand'),('Bazpur','Uttarakhand'),('Berinag','Uttarakhand'),('Chamoli','Uttarakhand'),('Chamba','Uttarakhand'),('Champawat','Uttarakhand'),('Chaukori','Uttarakhand'),('Dehradun','Uttarakhand'),('Haldwani','Uttarakhand'),('Haridwar','Uttarakhand'),('Jaspur','Uttarakhand'),('Kanda','Uttarakhand'),('Kashipur','Uttarakhand'),('kichha','Uttarakhand'),('Kotdwara','Uttarakhand'),('Manglaur','Uttarakhand'),('Mussoorie','Uttarakhand'),('Nagla','Uttarakhand'),('Nainital','Uttarakhand'),('Pauri','Uttarakhand'),('Pithoragarh','Uttarakhand'),('Rudraprayag','Uttarakhand'),('Tehri Garhwal','Uttarakhand'),('Udham Singh Nagar','Uttarakhand'),('Uttarkashi','Uttarakhand'),('Dibang Valley','Arunachal Pradesh'),('East Kameng','Arunachal Pradesh'),('East Siang','Arunachal Pradesh'),('Kurung Kumey','Arunachal Pradesh'),('Lohit','Arunachal Pradesh'),('Lower Dibang Valley','Arunachal Pradesh'),('Lower Subansiri','Arunachal Pradesh'),('Papum Pare','Arunachal Pradesh'),('Tawang','Arunachal Pradesh'),('Tirap','Arunachal Pradesh'),('Upper Siang','Arunachal Pradesh'),('Upper Subansiri','Arunachal Pradesh'),('West Kameng','Arunachal Pradesh'),('West Siang','Arunachal Pradesh'),('Amarpur','Bihar'),('Araria','Bihar'),('Areraj','Bihar'),('Arrah','Bihar'),('Arwal','Bihar'),('Asarganj','Bihar'),('Aurangabad','Bihar'),('Bagaha','Bihar'),('Bahadurganj','Bihar'),('Bairgania','Bihar'),('Bakhtiarpur','Bihar'),('Banka','Bihar'),('Banmankhi Bazar','Bihar'),('Barahiya','Bihar'),('Barauli','Bihar'),('Barbigha','Bihar'),('Barh','Bihar'),('Begusarai','Bihar'),('Behea','Bihar'),('Bettiah','Bihar'),('Bhabua','Bihar'),('Bhagalpur','Bihar'),('Bhojpur','Bihar'),('Bihar Sharif','Bihar'),('Bikramganj','Bihar'),('Bodh Gaya','Bihar'),('Buxar','Bihar'),('Chandan Bara','Bihar'),('Chanpatia','Bihar'),('Chhapra','Bihar'),('Colgong','Bihar'),('Dalsinghsarai','Bihar'),('Darbhanga','Bihar'),('Daudnagar','Bihar'),('Dehri-on-Sone','Bihar'),('Dighwara','Bihar'),('Dumraon','Bihar'),('East Champaran','Bihar'),('Fatwah','Bihar'),('Forbesganj','Bihar'),('Gaya','Bihar'),('Gogri Jamalpur','Bihar'),('Gopalganj','Bihar'),('Hajipur','Bihar'),('Hilsa','Bihar'),('Hisua','Bihar'),('Islampur','Bihar'),('Jagdispur','Bihar'),('Jamalpur','Bihar'),('Jamui','Bihar'),('Jehanabad','Bihar'),('Jhajha','Bihar'),('Jhanjharpur','Bihar'),('Jogabani','Bihar'),('Kaimur','Bihar'),('Kanti','Bihar'),('Katihar','Bihar'),('Khagaria','Bihar'),('Kharagpur','Bihar'),('Kishanganj','Bihar'),('Lakhisarai','Bihar'),('Lalganj','Bihar'),('Madhepura','Bihar'),('Madhubani','Bihar'),('Maharajganj','Bihar'),('Mahnar Bazar','Bihar'),('Makhdumpur','Bihar'),('Maner','Bihar'),('Manihari','Bihar'),('Marhaura','Bihar'),('Masaurhi','Bihar'),('Mirganj','Bihar'),('Mohania','Bihar'),('Mokama','Bihar'),('Mokameh','Bihar'),('Motihari','Bihar'),('Motipur','Bihar'),('Munger','Bihar');
/*!40000 ALTER TABLE `cities` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `getpurchasedprod`
--

DROP TABLE IF EXISTS `getpurchasedprod`;
/*!50001 DROP VIEW IF EXISTS `getpurchasedprod`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `getpurchasedprod` AS SELECT 
 1 AS `prodDesc`,
 1 AS `userid`,
 1 AS `purchasedQuan`,
 1 AS `date`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `orderedprods`
--

DROP TABLE IF EXISTS `orderedprods`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orderedprods` (
  `opid` bigint NOT NULL AUTO_INCREMENT,
  `orderno` int DEFAULT NULL,
  `company` varchar(200) DEFAULT NULL,
  `productname` varchar(200) DEFAULT NULL,
  `productid` int DEFAULT NULL,
  `quantity` int DEFAULT NULL,
  `price` float DEFAULT NULL,
  `total` float DEFAULT NULL,
  `date` varchar(200) DEFAULT NULL,
  `userid` varchar(200) DEFAULT NULL,
  PRIMARY KEY (`opid`)
) ENGINE=InnoDB AUTO_INCREMENT=81 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orderedprods`
--

LOCK TABLES `orderedprods` WRITE;
/*!40000 ALTER TABLE `orderedprods` DISABLE KEYS */;
INSERT INTO `orderedprods` VALUES (77,1001,'NA','Lahsun Sev',1002,1,40,40,'18/2/2024','rohan'),(78,1002,'NA','Lahsun Sev',1002,1,40,40,'20/2/2024','rohan'),(79,1003,'NA','knorr Soup',1004,1,60,60,'20/2/2024','surya'),(80,1004,'NA','Knorr Soup',1005,1,70,70,'20/2/2024','sheetal');
/*!40000 ALTER TABLE `orderedprods` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `orderno` int NOT NULL,
  `netbill` float DEFAULT NULL,
  `userid` varchar(200) DEFAULT NULL,
  `products` varchar(9000) DEFAULT NULL,
  `paymentmode` varchar(200) DEFAULT NULL,
  `orderstatus` varchar(100) DEFAULT NULL,
  `date` varchar(200) DEFAULT NULL,
  `paymentsts` varchar(100) DEFAULT NULL,
  `sellerUserid` varchar(200) DEFAULT NULL,
  `sellerUserName` varchar(200) DEFAULT NULL,
  `sellerType` varchar(200) DEFAULT NULL,
  PRIMARY KEY (`orderno`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES (1001,40,'rohan','Lahsun Sev','cashondelivery','paid','18/2/2024','paid','haldiram','Halidiram','manufacturer'),(1002,40,'rohan','Lahsun Sev','cashondelivery','paid','20/2/2024','paid','haldiram','Halidiram','manufacturer'),(1003,60,'surya','knorr Soup','cashondelivery','paid','20/2/2024','paid','knorr','knorr','manufacturer'),(1004,70,'sheetal','Knorr Soup','cashondelivery','paid','20/2/2024','paid','surya','Surya Supplier','supplier');
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `prodprices`
--

DROP TABLE IF EXISTS `prodprices`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `prodprices` (
  `priceId` bigint NOT NULL AUTO_INCREMENT,
  `prodId` int DEFAULT NULL,
  `unit` varchar(200) DEFAULT NULL,
  `price` double DEFAULT NULL,
  PRIMARY KEY (`priceId`)
) ENGINE=InnoDB AUTO_INCREMENT=73 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `prodprices`
--

LOCK TABLES `prodprices` WRITE;
/*!40000 ALTER TABLE `prodprices` DISABLE KEYS */;
/*!40000 ALTER TABLE `prodprices` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `products`
--

DROP TABLE IF EXISTS `products`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `products` (
  `prodId` int NOT NULL,
  `title` varchar(200) DEFAULT NULL,
  `prodDesc` varchar(900) DEFAULT NULL,
  `coverPhoto` varchar(200) DEFAULT NULL,
  `price` float DEFAULT NULL,
  `unit` varchar(200) DEFAULT NULL,
  `userid` varchar(200) DEFAULT NULL,
  `dt` varchar(200) DEFAULT NULL,
  `tm` varchar(200) DEFAULT NULL,
  `availQuantity` float DEFAULT NULL,
  `prodType` varchar(200) DEFAULT NULL,
  `usertype` varchar(200) DEFAULT NULL,
  `username` varchar(200) DEFAULT NULL,
  `transId` longblob,
  `qrcode` varchar(200) DEFAULT NULL,
  `category` varchar(200) DEFAULT NULL,
  `mrp` double DEFAULT NULL,
  PRIMARY KEY (`prodId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products`
--

LOCK TABLES `products` WRITE;
/*!40000 ALTER TABLE `products` DISABLE KEYS */;
INSERT INTO `products` VALUES (1002,'Lahsun Sev','Haldiram Lahsun Sev','1002.png',40,'NA','haldiram','18/2/2024','21:43',98,'manufacturerProduct','manufacturer','Halidiram',_binary '0','1002_qr.jpg','Branded Foods',60),(1003,'Lahsun Sev','Haldiram','1003.png',50,'NA','rohan','20/2/2024','10:50',100,'supplierProduct','supplier','rohan',_binary '0,1002','1003_qr.jpg','Branded Foods',60),(1004,'knorr Soup','masala soup','1004.png',60,'NA','knorr','20/2/2024','19:50',1999,'manufacturerProduct','manufacturer','knorr',_binary '0','1004_qr.jpg','Branded Foods',100),(1005,'Knorr Soup','sdfdsf','1005.png',70,'NA','surya','20/2/2024','19:58',99,'supplierProduct','supplier','Surya Supplier',_binary '0,1001','1005_qr.jpg','Branded Foods',100);
/*!40000 ALTER TABLE `products` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `productsview`
--

DROP TABLE IF EXISTS `productsview`;
/*!50001 DROP VIEW IF EXISTS `productsview`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `productsview` AS SELECT 
 1 AS `prodId`,
 1 AS `title`,
 1 AS `prodDesc`,
 1 AS `coverPhoto`,
 1 AS `price`,
 1 AS `unit`,
 1 AS `userid`,
 1 AS `dt`,
 1 AS `tm`,
 1 AS `availQuantity`,
 1 AS `prodType`,
 1 AS `usertype`,
 1 AS `username`,
 1 AS `transId`,
 1 AS `prodType1`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `purchasedproducts`
--

DROP TABLE IF EXISTS `purchasedproducts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `purchasedproducts` (
  `pid` bigint NOT NULL,
  `userid` varchar(200) DEFAULT NULL,
  `prodId` int DEFAULT NULL,
  `prodName` varchar(200) DEFAULT NULL,
  `transId` longblob,
  PRIMARY KEY (`pid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `purchasedproducts`
--

LOCK TABLES `purchasedproducts` WRITE;
/*!40000 ALTER TABLE `purchasedproducts` DISABLE KEYS */;
INSERT INTO `purchasedproducts` VALUES (1005,'rohan',1002,'Lahsun Sev',_binary '0,1001'),(1006,'rohan',1002,'Lahsun Sev',_binary '0,1002'),(1007,'surya',1004,'knorr Soup',_binary '0,1001'),(1008,'sheetal',1005,'Knorr Soup',_binary '0,1001,1002');
/*!40000 ALTER TABLE `purchasedproducts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `purchasedproductsview`
--

DROP TABLE IF EXISTS `purchasedproductsview`;
/*!50001 DROP VIEW IF EXISTS `purchasedproductsview`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `purchasedproductsview` AS SELECT 
 1 AS `prodId`,
 1 AS `userid`,
 1 AS `prodName`,
 1 AS `pid`,
 1 AS `transId`,
 1 AS `price`,
 1 AS `unit`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `statemaster`
--

DROP TABLE IF EXISTS `statemaster`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `statemaster` (
  `state` varchar(200) NOT NULL,
  PRIMARY KEY (`state`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `statemaster`
--

LOCK TABLES `statemaster` WRITE;
/*!40000 ALTER TABLE `statemaster` DISABLE KEYS */;
INSERT INTO `statemaster` VALUES ('Andhra Pradesh'),('Arunachal Pradesh'),('Assam'),('Bihar'),('Chandigarh'),('Chhattisgarh'),('Dadra and Nagar Haveli'),('Daman and Diu'),('Delhi'),('Goa'),('Gujarat'),('Haryana'),('Himachal Pradesh'),('Jammu and Kashmir'),('Jharkhand'),('Karnataka'),('Kerala'),('Lakshadweep'),('Madhya Pradesh'),('Maharashtra'),('Mizoram'),('Orissa'),('Punjab'),('Rajasthan'),('Tamil Nadu'),('Tripura'),('Uttar Pradesh'),('Uttarakhand'),('West Bengal');
/*!40000 ALTER TABLE `statemaster` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `userdetails`
--

DROP TABLE IF EXISTS `userdetails`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `userdetails` (
  `id` int NOT NULL,
  `userName` varchar(200) DEFAULT NULL,
  `userid` varchar(200) DEFAULT NULL,
  `mobile` varchar(200) DEFAULT NULL,
  `email` varchar(200) DEFAULT NULL,
  `state` varchar(200) DEFAULT NULL,
  `city` varchar(200) DEFAULT NULL,
  `gender` varchar(200) DEFAULT NULL,
  `dob` varchar(200) DEFAULT NULL,
  `addr` varchar(200) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `userdetails`
--

LOCK TABLES `userdetails` WRITE;
/*!40000 ALTER TABLE `userdetails` DISABLE KEYS */;
INSERT INTO `userdetails` VALUES (1001,'rohit','rohit','9889876765','spiderprojects1@gmail.com','Maharashtra','Amravati','Male','1990-12-12','amt'),(1002,'rohan','rohan','9889876765','spiderprojects1@gmail.com','Maharashtra','Amravati','Male','1990-12-12','amt'),(1003,'suresh','suresh','9889876765','spiderprojects1@gmail.com','Maharashtra','Amravati','Male','1990-12-12','amt'),(1004,'Halidiram','haldiram','9889876765','spiderprojects1@gmail.com','Maharashtra','Amravati','Male','1990-12-12','amt'),(1005,'knorr','knorr','9878765654','knorr@gmail.com','Maharashtra','Amravati','Male','1990-12-11','amt'),(1006,'Surya Supplier','surya','9878765654','surya@gmail.com','Maharashtra','Amravati','Male','1990-12-12','amt'),(1007,'sheetal','sheetal','9878765654','sheetal@gmail.com','Maharashtra','Achalpur','Male','2000-11-12','achalpur');
/*!40000 ALTER TABLE `userdetails` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `userid` varchar(200) NOT NULL,
  `username` varchar(200) DEFAULT NULL,
  `pass` varchar(200) DEFAULT NULL,
  `loginsts` varchar(200) DEFAULT NULL,
  `utype` varchar(200) DEFAULT NULL,
  `email` varchar(200) DEFAULT NULL,
  PRIMARY KEY (`userid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES ('admin','admin','admin@123','active','admin','NA'),('haldiram','Halidiram','test','active','manufacturer','spiderprojects1@gmail.com'),('knorr','knorr','test','active','manufacturer','knorr@gmail.com'),('rohan','rohan','test','active','supplier','spiderprojects1@gmail.com'),('rohit','rohit','test','active','manufacturer','spiderprojects1@gmail.com'),('sheetal','sheetal','test','active','customer','sheetal@gmail.com'),('suresh','suresh','test','active','customer','spiderprojects1@gmail.com'),('surya','Surya Supplier','test','active','supplier','surya@gmail.com');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'fake_prod_detection_db'
--

--
-- Dumping routines for database 'fake_prod_detection_db'
--
/*!50003 DROP PROCEDURE IF EXISTS `changePassword` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `changePassword`(in userid1 varchar(200),in pass1 varchar(200))
BEGIN
update users set pass=pass1 where userid=userid1;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `checkProductInCart` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `checkProductInCart`(in prodId1 integer,in userid1 varchar(200))
begin
select * from cart where prodId=prodId1 and userid=userid1;
end ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `chkPass` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `chkPass`(in userid1 varchar(200),in pass1 varchar(200))
BEGIN
select * from users where userid=userid1 and pass=pass1;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `deleteProducts` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `deleteProducts`(in prodId1 integer)
BEGIN
delete from products where prodId=prodId1;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `getCartDetails` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `getCartDetails`(in userid1 varchar(200))
begin
select * from cart where userid=userid1;
end ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `getcities` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `getcities`(in state1 varchar(200))
begin
select * from cities where state=state1;
end ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `getMaxIdProd` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `getMaxIdProd`()
BEGIN
select ifnull(max(prodId),1000) as mxid from products;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `getMyOrders` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `getMyOrders`(in userid1 varchar(200))
BEGIN
 select * from orders where userid=userid1 order by orderno desc;
 END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `getOrderDetails` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `getOrderDetails`(in orderno1 integer)
BEGIN
 select * from orderedprods where orderno=orderno1;
 END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `getPaidOrders` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `getPaidOrders`(in uid1 varchar(200))
BEGIN
 select o.*,u.userName,u.addr,u.city,u.state,u.mobile,u.email from orders o inner join userdetails u on o.userid=u.userid where o.orderstatus='paid' and o.sellerUserid=uid1 order by orderno desc;
 END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `getPendingOrders` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `getPendingOrders`(in uid1 varchar(200))
BEGIN
 select o.*,u.userName,u.addr,u.city,u.state,u.mobile,u.email from orders o inner join userdetails u on o.userid=u.userid where o.orderstatus='pending' and o.sellerUserid=uid1 order by orderno desc;
 END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `getProcessedOrders` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `getProcessedOrders`(in uid1 varchar(200))
BEGIN
 select o.*,u.userName,u.addr,u.city,u.state,u.mobile,u.email from orders o inner join userdetails u on o.userid=u.userid where o.orderstatus='processed' and o.sellerUserid=uid1 order by orderno desc;
 END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `getProducts` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `getProducts`(in userid1 varchar(200))
BEGIN
select * from products where userid=userid1;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `getProducts1` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `getProducts1`(in userid1 varchar(200),in cate varchar(200))
BEGIN
select * from products where category=cate and userid=userid1;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `getstates` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `getstates`()
begin
select distinct(state) from statemaster;
end ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `getTotalItemsInCart` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `getTotalItemsInCart`(in userid1 varchar(200))
begin
select count(*) as items from cart where userid=userid1;
end ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `getusers` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `getusers`(in utype1 varchar(200))
BEGIN
select u.*,us.utype from userdetails u inner join users us on u.userid=us.userid where us.utype=utype1;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `insertCart` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `insertCart`(in userid1 varchar(200),in title varchar(200), in prodId1 integer, in quan integer, 
in price1 double,totalprice1 double,dt1 varchar(200),cate varchar(300),subcate varchar(200),selleruid varchar(200),sellerunm varchar(200),sellertyp varchar(200))
begin
declare mxid integer;
set mxid=(select ifnull(max(cartId),1000) from cart);
set mxid=mxid+1;
insert into cart values(mxid,userid1,title,prodId1,quan,price1,totalprice1,dt1,cate,subcate,selleruid,sellerunm,sellertyp); 
end ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `insertOrders` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `insertOrders`(in userid1 varchar(200),in dt1 varchar(200),selleruid varchar(200),sellerunm varchar(200),sellertyp varchar(200) )
begin
declare mxid integer;
declare products1 varchar(9000); 
declare netbill1 double;
set mxid=(select ifnull(max(orderno),1000) from orders);
set mxid=mxid+1; 
set netbill1=(select sum(totalprice) as bill from cart where userid=userid1);
set products1=(select GROUP_CONCAT(prodTitle) from cart where userid=userid1);
insert into orders values(mxid,netbill1,userid1,products1,'cashondelivery','pending',dt1,'pending',selleruid,sellerunm,sellertyp); 
INSERT INTO orderedprods (orderno,company,productname,productid,quantity,price,total,date,userid) select mxid as orderno,'NA',prodTitle,prodId,quantity,price,totalprice,dt,userid from cart c where userid=userid1 and sellerUserid=selleruid;
delete from cart where userid=userid1;
select mxid as orderno;
end ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `insertProducts` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `insertProducts`(in userid1 varchar(200),in title1 varchar(200), in desc1 varchar(900), in coverphoto1 varchar(200), in price1 float,unit1 varchar(200),dt1 varchar(200),tm1 varchar(200),in quan float,
prodTyp1 varchar(200),in utype1 varchar(200),in usernm1 varchar(200),in transId1 longblob,in qrcode1 varchar(200),in cate varchar(200),in mrp1 double)
begin
declare mxid integer;
set mxid=(select ifnull(max(prodId),1000) from products);
set mxid=mxid+1;
insert into products values(mxid,title1,desc1,coverphoto1,price1,unit1,userid1,dt1,tm1,quan,prodTyp1,utype1,usernm1,transId1,qrcode1,cate,mrp1);
 
end ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `insertPurchasedProd` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `insertPurchasedProd`(in userid1 varchar(200),in transid1 varchar(200), in prodid1 integer, in prodname1 varchar(200) )
begin
declare mxid integer;
set mxid=(select ifnull(max(pid),1000) from purchasedProducts);
set mxid=mxid+1;
insert into purchasedProducts values(mxid,userid1,prodid1,prodname1,transid1);
 
end ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `insertUser` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `insertUser`(in userid1 varchar(200),in pass1 varchar(200), in userName1 varchar(200), in mob varchar(30), in emailId varchar(200)
,city1 varchar(200),state1 varchar(200),in gender1 varchar(200),in addr1 varchar(200),in dob1 varchar(200),in utype1 varchar(200))
begin
declare mxid integer;
set mxid=(select ifnull(max(id),1000) from userdetails);
set mxid=mxid+1;
insert into userdetails values(mxid,userName1,userid1,mob,emailId,state1,city1,gender1,dob1,addr1);
insert into users values(userid1,userName1,pass1,'active',utype1,emailId); 
end ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `removeItemFromCart` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `removeItemFromCart`(in cartId1 integer)
begin
delete from cart where cartId=cartId1;
end ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `updateCartItem` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `updateCartItem`(in cartId1 integer,in quantity1 integer )
begin
update cart set quantity=quantity1,totalprice=(price*quantity1) where cartId=cartId1;
end ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `updatePassword` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `updatePassword`(in userid1 varchar(200),in pass1 varchar(200))
BEGIN
update users set pass=pass1 where userid=userid1;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `updateProductPrice` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `updateProductPrice`(in prodId1 integer,in price1 double)
BEGIN
update products set price=price1 where prodId=prodId1;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `updateProducts` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `updateProducts`(in prodId1 integer,in quan double)
BEGIN
update products set availQuantity=quan where prodId=prodId1;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `useridAuth` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `useridAuth`(in userid1 varchar(200))
BEGIN
select * from users where userid=userid1;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `userlogin` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `userlogin`(in userid1 varchar(200),in pass1 varchar(200))
begin
select * from users where userid=userid1 and pass=pass1 and loginsts='active';
end ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Current Database: `prod_bc_server2db`
--

USE `prod_bc_server2db`;

--
-- Final view structure for view `gettrasactions`
--

/*!50001 DROP VIEW IF EXISTS `gettrasactions`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `gettrasactions` AS select `transactions`.`transid` AS `transid`,`transactions`.`thash` AS `thash`,`transactions`.`prevHash` AS `prevHash`,aes_decrypt(`transactions`.`userid`,`transactions`.`transid`) AS `userid`,`transactions`.`prodId` AS `prodId`,aes_decrypt(`transactions`.`prodName`,`transactions`.`transid`) AS `prodName`,`transactions`.`price` AS `price`,aes_decrypt(`transactions`.`sellerUserid`,`transactions`.`transid`) AS `sellerUserid`,aes_decrypt(`transactions`.`sellerName`,`transactions`.`transid`) AS `sellerName`,`transactions`.`dt` AS `dt`,`transactions`.`tm` AS `tm` from `transactions` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Current Database: `prod_bc_server1db`
--

USE `prod_bc_server1db`;

--
-- Final view structure for view `gettrasactions`
--

/*!50001 DROP VIEW IF EXISTS `gettrasactions`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `gettrasactions` AS select `transactions`.`transid` AS `transid`,`transactions`.`thash` AS `thash`,`transactions`.`prevHash` AS `prevHash`,aes_decrypt(`transactions`.`userid`,`transactions`.`transid`) AS `userid`,`transactions`.`prodId` AS `prodId`,aes_decrypt(`transactions`.`prodName`,`transactions`.`transid`) AS `prodName`,`transactions`.`price` AS `price`,aes_decrypt(`transactions`.`sellerUserid`,`transactions`.`transid`) AS `sellerUserid`,aes_decrypt(`transactions`.`sellerName`,`transactions`.`transid`) AS `sellerName`,`transactions`.`dt` AS `dt`,`transactions`.`tm` AS `tm` from `transactions` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Current Database: `fake_prod_detection_db`
--

USE `fake_prod_detection_db`;

--
-- Final view structure for view `getpurchasedprod`
--

/*!50001 DROP VIEW IF EXISTS `getpurchasedprod`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `getpurchasedprod` AS select `p`.`prodDesc` AS `prodDesc`,`p`.`userid` AS `userid`,sum(`o`.`quantity`) AS `purchasedQuan`,`o`.`date` AS `date` from (`products` `p` join `orderedprods` `o` on((`p`.`prodId` = `o`.`productid`))) group by `p`.`userid`,`p`.`prodId`,`o`.`date` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `productsview`
--

/*!50001 DROP VIEW IF EXISTS `productsview`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `productsview` AS select `products`.`prodId` AS `prodId`,`products`.`title` AS `title`,`products`.`prodDesc` AS `prodDesc`,`products`.`coverPhoto` AS `coverPhoto`,`products`.`price` AS `price`,`products`.`unit` AS `unit`,`products`.`userid` AS `userid`,`products`.`dt` AS `dt`,`products`.`tm` AS `tm`,`products`.`availQuantity` AS `availQuantity`,`products`.`prodType` AS `prodType`,`products`.`usertype` AS `usertype`,`products`.`username` AS `username`,`products`.`transId` AS `transId`,(case when ((`products`.`unit` = 'Quintal') or (`products`.`unit` = 'kg') or (`products`.`unit` = 'Gram')) then 'Solid' else 'Liquid' end) AS `prodType1` from `products` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `purchasedproductsview`
--

/*!50001 DROP VIEW IF EXISTS `purchasedproductsview`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `purchasedproductsview` AS select `p`.`prodId` AS `prodId`,`p`.`userid` AS `userid`,`p`.`prodName` AS `prodName`,`p`.`pid` AS `pid`,`p`.`transId` AS `transId`,`op`.`price` AS `price`,`op`.`unit` AS `unit` from (`purchasedproducts` `p` join `products` `op` on((`p`.`prodId` = `op`.`prodId`))) */;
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

-- Dump completed on 2024-02-20 20:47:57
