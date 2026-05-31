-- MySQL dump 10.13  Distrib 8.0.42, for Win64 (x86_64)
--
-- Host: localhost    Database: ecommercedb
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
-- Table structure for table `customers`
--

DROP TABLE IF EXISTS `customers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `customers` (
  `customer_id` int DEFAULT NULL,
  `name` text,
  `email` text,
  `signup_date` text,
  `region` text
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `customers`
--

LOCK TABLES `customers` WRITE;
/*!40000 ALTER TABLE `customers` DISABLE KEYS */;
INSERT INTO `customers` VALUES (1,'Piyush Thool','piyush.thool@example.com','01-01-2022','East'),(2,'Chaintanya Bhendarkar','chaitanya@example.com','16-01-2022','West'),(3,'Jiya Mohod','jiya.mohod@example.com','31-01-2022','North'),(4,'Disha Pandey','disha.pandey@example.com','15-02-2022','East'),(5,'Pritee Gogulwar','pgogulwar@example.com','02-03-2022','East'),(6,'Sanjana Dindewar','sanjana@example.com','17-03-2022','West'),(7,'Riya Manusmare','riyam@example.com','01-04-2022','North'),(8,'Sahil Khan','khansahil@example.com','16-04-2022','North'),(9,'Vaibhav Pissude','vaibhavp@example.com','01-05-2022','East'),(10,'Gayatri Aglwave','gayatria@example.com','16-05-2022','South'),(11,'Yukti Chaudhari','yukti.chaudhari@example.com','31-05-2022','East'),(12,'Sharvari Fulzele','sharvari@example.com','15-06-2022','East'),(13,'Pritish Adak','pritish@example.com','30-06-2022','East'),(14,'Prachee Meshram','prachee@example.com','15-07-2022','East'),(15,'Trupti Wasade','truptiwasade@example.com','30-07-2022','West'),(16,'Pranjali Narekar','pranjali.n@example.com','14-08-2022','North'),(17,'Veena Punde','veena.punde@example.com','29-08-2022','West'),(18,'Vivek Hanwat','vivekhanwat@example.com','13-09-2022','West'),(19,'Ghosh Bisen','ghoshbisen@example.com','28-09-2022','West'),(20,'Adarsh Wahewal','adarshwahewal@example.com','13-10-2022','East');
/*!40000 ALTER TABLE `customers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order_items`
--

DROP TABLE IF EXISTS `order_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_items` (
  `order_item_id` int DEFAULT NULL,
  `order_id` int DEFAULT NULL,
  `product_id` int DEFAULT NULL,
  `quantity` int DEFAULT NULL,
  `item_price` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_items`
--

LOCK TABLES `order_items` WRITE;
/*!40000 ALTER TABLE `order_items` DISABLE KEYS */;
INSERT INTO `order_items` VALUES (1,21,5,1,317),(2,24,10,3,498),(3,26,7,1,426),(4,25,7,2,433),(5,28,9,2,137),(6,28,10,4,48),(8,13,3,3,369),(9,9,7,1,138),(10,29,1,4,276),(11,15,4,1,485),(12,13,4,1,450),(13,1,5,3,482),(15,7,7,2,160),(16,9,4,1,424),(17,24,7,4,487),(18,1,3,2,307),(19,12,6,4,108),(20,8,2,2,272),(22,11,9,3,153),(23,19,5,4,355),(24,17,6,3,121),(25,8,4,3,69),(26,3,10,4,378),(27,3,7,3,11),(28,1,9,1,394),(29,27,7,3,313),(30,5,1,2,263),(31,10,1,4,149),(32,7,9,1,462),(33,26,9,4,46),(36,7,3,2,242),(38,8,6,3,156),(39,12,8,4,313),(40,2,9,4,217),(42,16,1,1,413),(43,23,3,4,161),(44,23,10,3,63),(45,30,8,2,129),(46,24,6,4,170),(47,5,8,1,417),(48,3,9,3,125),(49,12,4,4,84),(50,8,1,4,122),(51,22,1,3,465),(52,27,10,4,429),(53,3,4,3,431),(54,1,7,2,113),(55,3,2,3,349),(56,5,3,3,263),(57,15,1,3,236),(58,14,5,4,121),(59,3,1,4,482),(60,1,8,3,108);
/*!40000 ALTER TABLE `order_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `order_id` int DEFAULT NULL,
  `customer_id` int DEFAULT NULL,
  `order_date` text,
  `total_amount` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES (1,10,'2023-01-01',921),(2,16,'2023-01-04',437),(3,15,'2023-01-07',51),(4,15,'2023-01-10',439),(5,19,'2023-01-13',615),(6,12,'2023-01-16',155),(7,20,'2023-01-19',821),(8,3,'2023-01-22',871),(9,5,'2023-01-25',526),(10,19,'2023-01-28',752),(11,7,'2023-01-31',451),(12,9,'2023-02-03',779),(13,7,'2023-02-06',605),(14,18,'2023-02-09',211),(15,4,'2023-02-12',251),(16,14,'2023-02-15',319),(17,18,'2023-02-18',912),(18,9,'2023-02-21',865),(19,2,'2023-02-24',320),(20,20,'2023-02-27',505),(21,15,'2023-03-02',511),(22,7,'2023-03-05',776),(23,12,'2023-03-08',301),(24,8,'2023-03-11',751),(25,15,'2023-03-14',345),(26,3,'2023-03-17',774),(27,14,'2023-03-20',769),(28,17,'2023-03-23',798),(29,4,'2023-03-26',387),(30,18,'2023-03-29',928);
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `products`
--

DROP TABLE IF EXISTS `products`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `products` (
  `product_id` int DEFAULT NULL,
  `name` text,
  `category` text,
  `price` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products`
--

LOCK TABLES `products` WRITE;
/*!40000 ALTER TABLE `products` DISABLE KEYS */;
INSERT INTO `products` VALUES (1,'Saree','Clothing',286),(2,'Mixer','Electronics',170),(3,'Suit Set','Clothing',469),(4,'Lipstick','Beauty',323),(5,'Kajal','Beauty',31),(6,'Tshirt','Clothing',262),(7,'Shirt','Clothing',245),(8,'Jeans','Clothing',354),(9,'Compact Powder','Beauty',58),(10,'Eye Liner','Beauty',484);
/*!40000 ALTER TABLE `products` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `returns`
--

DROP TABLE IF EXISTS `returns`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `returns` (
  `return_id` int DEFAULT NULL,
  `order_id` int DEFAULT NULL,
  `return_date` text,
  `reason` text
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `returns`
--

LOCK TABLES `returns` WRITE;
/*!40000 ALTER TABLE `returns` DISABLE KEYS */;
INSERT INTO `returns` VALUES (1,25,'2023-03-01','Not needed'),(2,29,'2023-03-08','Not needed'),(3,18,'2023-03-15','Wrong item'),(4,14,'2023-03-22','Damaged'),(5,18,'2023-03-29','Damaged');
/*!40000 ALTER TABLE `returns` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-04-16 15:45:30
