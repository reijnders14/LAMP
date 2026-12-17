/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.19  Distrib 10.5.29-MariaDB, for debian-linux-gnu (x86_64)
--
-- Host: localhost    Database: digital_twin
-- ------------------------------------------------------
-- Server version	10.4.34-MariaDB-1:10.4.34+maria~ubu2004

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `manutenzione`
--

DROP TABLE IF EXISTS `manutenzione`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `manutenzione` (
  `id_manutenzione` int(11) NOT NULL AUTO_INCREMENT,
  `data_intervento` date NOT NULL,
  `descrizione` text NOT NULL,
  `esito` varchar(50) DEFAULT NULL,
  `id_ponte` int(11) DEFAULT NULL,
  PRIMARY KEY (`id_manutenzione`),
  KEY `id_ponte` (`id_ponte`),
  CONSTRAINT `manutenzione_ibfk_1` FOREIGN KEY (`id_ponte`) REFERENCES `ponte` (`id_ponte`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `manutenzione`
--

LOCK TABLES `manutenzione` WRITE;
/*!40000 ALTER TABLE `manutenzione` DISABLE KEYS */;
INSERT INTO `manutenzione` VALUES (1,'2025-06-10','Sostituzione cavi di rete sensori','Completato con successo',1),(2,'2026-02-15','Controllo usura e ricalibrazione estensimetro','Anomalia risolta',2);
/*!40000 ALTER TABLE `manutenzione` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `misurazione`
--

DROP TABLE IF EXISTS `misurazione`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `misurazione` (
  `id_misurazione` bigint(20) NOT NULL AUTO_INCREMENT,
  `data_ora` datetime NOT NULL,
  `valore` decimal(10,4) NOT NULL,
  `id_sensore` int(11) DEFAULT NULL,
  PRIMARY KEY (`id_misurazione`),
  KEY `id_sensore` (`id_sensore`),
  CONSTRAINT `misurazione_ibfk_1` FOREIGN KEY (`id_sensore`) REFERENCES `sensore` (`id_sensore`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `misurazione`
--

LOCK TABLES `misurazione` WRITE;
/*!40000 ALTER TABLE `misurazione` DISABLE KEYS */;
INSERT INTO `misurazione` VALUES (1,'2026-12-17 10:00:00',0.0125,1),(2,'2026-12-17 10:05:00',0.0150,1),(3,'2026-12-17 10:00:00',14.5000,2),(4,'2026-12-17 10:00:00',0.0030,3);
/*!40000 ALTER TABLE `misurazione` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ponte`
--

DROP TABLE IF EXISTS `ponte`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `ponte` (
  `id_ponte` int(11) NOT NULL AUTO_INCREMENT,
  `nome` varchar(100) NOT NULL,
  `tratta_ferroviaria` varchar(100) NOT NULL,
  `anno_costruzione` int(11) DEFAULT NULL,
  `lunghezza_m` decimal(8,2) DEFAULT NULL,
  PRIMARY KEY (`id_ponte`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ponte`
--

LOCK TABLES `ponte` WRITE;
/*!40000 ALTER TABLE `ponte` DISABLE KEYS */;
INSERT INTO `ponte` VALUES (1,'Ponte sul Po','Milano-Bologna',2006,400.50),(2,'Viadotto Appennino','Bologna-Firenze',2009,850.00),(3,'Ponte sul Po','Milano-Bologna',2006,400.50),(4,'Viadotto Appennino','Bologna-Firenze',2009,850.00);
/*!40000 ALTER TABLE `ponte` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sensore`
--

DROP TABLE IF EXISTS `sensore`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `sensore` (
  `id_sensore` int(11) NOT NULL AUTO_INCREMENT,
  `tipologia` varchar(50) NOT NULL,
  `modello` varchar(50) DEFAULT NULL,
  `unita_misura` varchar(20) NOT NULL,
  `data_installazione` date DEFAULT NULL,
  `posizione_ponte` varchar(100) DEFAULT NULL,
  `stato` varchar(30) DEFAULT NULL,
  `id_ponte` int(11) DEFAULT NULL,
  PRIMARY KEY (`id_sensore`),
  KEY `id_ponte` (`id_ponte`),
  CONSTRAINT `sensore_ibfk_1` FOREIGN KEY (`id_ponte`) REFERENCES `ponte` (`id_ponte`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sensore`
--

LOCK TABLES `sensore` WRITE;
/*!40000 ALTER TABLE `sensore` DISABLE KEYS */;
INSERT INTO `sensore` VALUES (1,'Accelerometro','ACC-X1','g','2023-05-10','Campata 1','Attivo',1),(2,'Sensore di Temperatura','TEMP-A2','Celsius','2024-01-15','Pilone centrale','Attivo',1),(3,'Estensimetro','EST-Z3','mm/m','2022-11-20','Campata sud','In Manutenzione',2);
/*!40000 ALTER TABLE `sensore` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-17 22:21:36
