CREATE DATABASE  IF NOT EXISTS `db_ortopedia` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `db_ortopedia`;
-- MySQL dump 10.13  Distrib 8.0.44, for Win64 (x86_64)
--
-- Host: localhost    Database: db_ortopedia
-- ------------------------------------------------------
-- Server version	9.5.0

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
SET @MYSQLDUMP_TEMP_LOG_BIN = @@SESSION.SQL_LOG_BIN;
SET @@SESSION.SQL_LOG_BIN= 0;

--
-- GTID state at the beginning of the backup 
--

SET @@GLOBAL.GTID_PURGED=/*!80000 '+'*/ 'abb4cb6e-d1eb-11f0-b5b6-0a0027000005:1-78';

--
-- Table structure for table `auditoria`
--

DROP TABLE IF EXISTS `auditoria`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auditoria` (
  `id_auditoria` int NOT NULL AUTO_INCREMENT,
  `entidad_afectada` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `id_registro` int NOT NULL,
  `operacion` enum('insert','update','delete') COLLATE utf8mb4_unicode_ci NOT NULL,
  `fecha_hora` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `id_usuario` int DEFAULT NULL,
  `datos_anteriores` text COLLATE utf8mb4_unicode_ci,
  `datos_nuevos` text COLLATE utf8mb4_unicode_ci,
  PRIMARY KEY (`id_auditoria`),
  KEY `fk_auditoria_usuario` (`id_usuario`),
  CONSTRAINT `fk_auditoria_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `usuario` (`id_usuario`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auditoria`
--

LOCK TABLES `auditoria` WRITE;
/*!40000 ALTER TABLE `auditoria` DISABLE KEYS */;
INSERT INTO `auditoria` VALUES (1,'usuario',5,'insert','2025-12-09 05:07:15',1,NULL,'{\"nombres\":\"Edwin\",\"apellidos\":\"Salas\",\"tipo_documento\":\"C.I\",\"nro_documento\":\"3438597\",\"correo\":\"edwin.ss@hospital.local\",\"telefono\":\"763243560\",\"nombre_usuario\":\"Salas20\",\"estado\":\"activo\",\"password_hash\":\"$2y$10$JpaIWfHkFOzFwZPiYrVz\\/.6z20stJ\\/Mdc0ueBAlaOWviUbeCUSzCu\"}'),(2,'usuario',5,'update','2025-12-09 05:29:40',1,NULL,'{\"nombres\":\"Edwin\",\"apellidos\":\"Salas\",\"tipo_documento\":\"C.I\",\"nro_documento\":\"3438597\",\"correo\":\"edwin.ss@hospital.local\",\"telefono\":\"763243560\",\"nombre_usuario\":\"Salas20\",\"estado\":\"activo\",\"password_hash\":\"$2y$10$3ImOXidMMZWzEiYqQwiTTO9gVmFf6gso64yoXzo.jIbUrnt97NzK6\"}'),(3,'equipo',1,'insert','2025-12-09 06:12:11',1,NULL,'{\"codigo_inventario\":\"333\",\"nombre\":\"Silla de ruedas\",\"descripcion\":\"silla de ruedas manual, color rojo\",\"id_categoria\":1,\"estado_equipo\":\"disponible\",\"id_ubicacion_actual\":4,\"observaciones\":\"sin observaciones\"}'),(4,'prestamo',1,'insert','2025-12-09 06:48:12',1,NULL,'{\"id_beneficiario\":1,\"id_usuario_responsable\":1,\"fecha_solicitud\":\"2025-12-09 06:48:12\",\"fecha_prestamo\":\"2025-12-09 06:48:12\",\"fecha_prevista_devolucion\":\"2026-01-14T13:47\",\"estado_prestamo\":\"activo\",\"observaciones\":\"\"}'),(5,'usuario',3,'update','2025-12-09 08:12:32',1,NULL,'{\"nombres\":\"Mael\",\"apellidos\":\"Paco\",\"tipo_documento\":\"CI\",\"nro_documento\":\"3442234\",\"correo\":\"paco.mael@hospital.local\",\"telefono\":\"69926185\",\"nombre_usuario\":\"MaelP\",\"estado\":\"activo\",\"password_hash\":\"\"}'),(6,'equipo',2,'insert','2025-12-11 04:31:15',1,NULL,'{\"codigo_inventario\":\"128\",\"nombre\":\"Baston\",\"descripcion\":\"Baston color gris con goma antideslizante\",\"id_categoria\":2,\"estado_equipo\":\"en_mantenimiento\",\"id_ubicacion_actual\":6,\"observaciones\":\"La goma se encuentra desgastada\"}'),(7,'equipo',3,'insert','2025-12-12 10:37:05',1,NULL,'{\"codigo_inventario\":\"1200\",\"nombre\":\"Ortesis de muñeca\",\"descripcion\":\"Ortesis de muñeca estabilizadora\",\"id_categoria\":4,\"estado_equipo\":\"baja\",\"id_ubicacion_actual\":5,\"observaciones\":\"la parte rigida de la ortesis se cuenta quebrada\"}'),(8,'equipo',4,'insert','2025-12-12 10:39:45',1,NULL,'{\"codigo_inventario\":\"110\",\"nombre\":\"zapato post operatorio\",\"descripcion\":\"zapato color azul nuevo\",\"id_categoria\":6,\"estado_equipo\":\"disponible\",\"id_ubicacion_actual\":4,\"observaciones\":\"sin observaciones\"}'),(9,'equipo',5,'insert','2025-12-12 10:41:25',1,NULL,'{\"codigo_inventario\":\"690\",\"nombre\":\"Ortesis rodilla\",\"descripcion\":\"ortesis de rodilla de articulacion libre\",\"id_categoria\":3,\"estado_equipo\":\"disponible\",\"id_ubicacion_actual\":6,\"observaciones\":\"ligero desgaste en la parte interior\"}'),(10,'equipo',6,'insert','2025-12-12 10:45:26',1,NULL,'{\"codigo_inventario\":\"787\",\"nombre\":\"plantilla pie izquierdo\",\"descripcion\":\"plantilla para la correccion del pie o tobillo\",\"id_categoria\":3,\"estado_equipo\":\"en_mantenimiento\",\"id_ubicacion_actual\":4,\"observaciones\":\"plantilla en mantenimento por uso\"}'),(11,'equipo',8,'insert','2025-12-12 10:46:28',1,NULL,'{\"codigo_inventario\":\"334\",\"nombre\":\"baston largo\",\"descripcion\":\"baston largo de madera\",\"id_categoria\":2,\"estado_equipo\":\"dañado\",\"id_ubicacion_actual\":6,\"observaciones\":\"se esta por partir el baston, bastante uso\"}'),(12,'prestamo',2,'insert','2025-12-12 10:49:12',1,NULL,'{\"id_beneficiario\":2,\"id_usuario_responsable\":1,\"fecha_solicitud\":\"2025-12-12 10:49:12\",\"fecha_prestamo\":\"2025-12-12 10:49:12\",\"fecha_prevista_devolucion\":\"2026-02-18T10:30\",\"estado_prestamo\":\"activo\",\"observaciones\":\"sin observaciones\"}'),(13,'prestamo',1,'update','2025-12-12 10:49:38',1,NULL,'{\"id_prestamo\":1,\"fecha_devolucion\":\"2025-12-12 10:49:38\",\"id_usuario_receptor\":1,\"tipo_devolucion\":\"completa\",\"observaciones\":\"sin observaciones\"}'),(14,'equipo',9,'insert','2025-12-12 10:50:39',1,NULL,'{\"codigo_inventario\":\"3123\",\"nombre\":\"Baston metalico\",\"descripcion\":\"Baston metalico reforzado\",\"id_categoria\":2,\"estado_equipo\":\"disponible\",\"id_ubicacion_actual\":4,\"observaciones\":\"\"}'),(15,'equipo',10,'insert','2025-12-12 10:51:22',1,NULL,'{\"codigo_inventario\":\"2343\",\"nombre\":\"silla de ruedas\",\"descripcion\":\"Silla de ruedas nueva\",\"id_categoria\":1,\"estado_equipo\":\"disponible\",\"id_ubicacion_actual\":4,\"observaciones\":\"\"}');
/*!40000 ALTER TABLE `auditoria` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `beneficiario`
--

DROP TABLE IF EXISTS `beneficiario`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `beneficiario` (
  `id_beneficiario` int NOT NULL AUTO_INCREMENT,
  `nombres` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `apellidos` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tipo_documento` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nro_documento` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `fecha_nacimiento` date DEFAULT NULL,
  `direccion` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `telefono` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `contacto_emergencia` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `observaciones` text COLLATE utf8mb4_unicode_ci,
  PRIMARY KEY (`id_beneficiario`),
  UNIQUE KEY `uk_beneficiario_documento` (`tipo_documento`,`nro_documento`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `beneficiario`
--

LOCK TABLES `beneficiario` WRITE;
/*!40000 ALTER TABLE `beneficiario` DISABLE KEYS */;
INSERT INTO `beneficiario` VALUES (1,'Diego Javier','Gutierrez Quispe','C.I.','990347467',NULL,'Av. Busch Edificio Girasoles N°492 Miraflores','721430480','64943948',''),(2,'Leonel Edson','Rios','C.I. ','43252523',NULL,'parque pura pura','64234328','78754435','');
/*!40000 ALTER TABLE `beneficiario` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `categoria_equipo`
--

DROP TABLE IF EXISTS `categoria_equipo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categoria_equipo` (
  `id_categoria` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `descripcion` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `estado` enum('activa','inactiva') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'activa',
  `fecha_creacion` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_categoria`),
  UNIQUE KEY `uk_categoria_nombre` (`nombre`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categoria_equipo`
--

LOCK TABLES `categoria_equipo` WRITE;
/*!40000 ALTER TABLE `categoria_equipo` DISABLE KEYS */;
INSERT INTO `categoria_equipo` VALUES (1,'Sillas de ruedas','Sillas de ruedas manuales y pediátricas','activa','2025-12-09 01:04:06'),(2,'Andadores y bastones','Andadores, bastones, muletas','activa','2025-12-09 01:04:06'),(3,'Ortesis de miembro inferior','Rodilleras, tobilleras, férulas','activa','2025-12-09 01:04:06'),(4,'Ortesis de miembro superior','Cabestrillos, férulas de mano','activa','2025-12-09 01:04:06'),(5,'Prótesis','Prótesis de miembro superior e inferior','activa','2025-12-09 01:04:06'),(6,'Equipos de terapia física','Equipos para rehabilitación y terapia física','activa','2025-12-09 01:04:06');
/*!40000 ALTER TABLE `categoria_equipo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `detalle_devolucion`
--

DROP TABLE IF EXISTS `detalle_devolucion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `detalle_devolucion` (
  `id_detalle_devolucion` int NOT NULL AUTO_INCREMENT,
  `id_devolucion` int NOT NULL,
  `id_detalle_prestamo` int NOT NULL,
  `estado_equipo_devuelto` enum('bueno','danado','perdido') COLLATE utf8mb4_unicode_ci NOT NULL,
  `observaciones` text COLLATE utf8mb4_unicode_ci,
  PRIMARY KEY (`id_detalle_devolucion`),
  KEY `fk_detalledevolucion_devolucion` (`id_devolucion`),
  KEY `fk_detalledevolucion_detalleprestamo` (`id_detalle_prestamo`),
  CONSTRAINT `fk_detalledevolucion_detalleprestamo` FOREIGN KEY (`id_detalle_prestamo`) REFERENCES `detalle_prestamo` (`id_detalle_prestamo`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_detalledevolucion_devolucion` FOREIGN KEY (`id_devolucion`) REFERENCES `devolucion` (`id_devolucion`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `detalle_devolucion`
--

LOCK TABLES `detalle_devolucion` WRITE;
/*!40000 ALTER TABLE `detalle_devolucion` DISABLE KEYS */;
INSERT INTO `detalle_devolucion` VALUES (1,1,1,'bueno',NULL);
/*!40000 ALTER TABLE `detalle_devolucion` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `detalle_prestamo`
--

DROP TABLE IF EXISTS `detalle_prestamo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `detalle_prestamo` (
  `id_detalle_prestamo` int NOT NULL AUTO_INCREMENT,
  `id_prestamo` int NOT NULL,
  `id_equipo` int NOT NULL,
  `cantidad` int NOT NULL DEFAULT '1',
  `estado_entrega` enum('bueno','usado','otro') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'bueno',
  `observaciones` text COLLATE utf8mb4_unicode_ci,
  PRIMARY KEY (`id_detalle_prestamo`),
  KEY `fk_detalleprestamo_prestamo` (`id_prestamo`),
  KEY `fk_detalleprestamo_equipo` (`id_equipo`),
  CONSTRAINT `fk_detalleprestamo_equipo` FOREIGN KEY (`id_equipo`) REFERENCES `equipo` (`id_equipo`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_detalleprestamo_prestamo` FOREIGN KEY (`id_prestamo`) REFERENCES `prestamo` (`id_prestamo`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `detalle_prestamo`
--

LOCK TABLES `detalle_prestamo` WRITE;
/*!40000 ALTER TABLE `detalle_prestamo` DISABLE KEYS */;
INSERT INTO `detalle_prestamo` VALUES (1,1,1,1,'bueno',NULL),(2,2,5,1,'bueno',NULL);
/*!40000 ALTER TABLE `detalle_prestamo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `devolucion`
--

DROP TABLE IF EXISTS `devolucion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `devolucion` (
  `id_devolucion` int NOT NULL AUTO_INCREMENT,
  `id_prestamo` int NOT NULL,
  `fecha_devolucion` datetime NOT NULL,
  `id_usuario_receptor` int NOT NULL,
  `tipo_devolucion` enum('completa','parcial') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'completa',
  `observaciones_generales` text COLLATE utf8mb4_unicode_ci,
  PRIMARY KEY (`id_devolucion`),
  KEY `fk_devolucion_prestamo` (`id_prestamo`),
  KEY `fk_devolucion_usuario` (`id_usuario_receptor`),
  CONSTRAINT `fk_devolucion_prestamo` FOREIGN KEY (`id_prestamo`) REFERENCES `prestamo` (`id_prestamo`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_devolucion_usuario` FOREIGN KEY (`id_usuario_receptor`) REFERENCES `usuario` (`id_usuario`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `devolucion`
--

LOCK TABLES `devolucion` WRITE;
/*!40000 ALTER TABLE `devolucion` DISABLE KEYS */;
INSERT INTO `devolucion` VALUES (1,1,'2025-12-12 10:49:38',1,'completa','sin observaciones');
/*!40000 ALTER TABLE `devolucion` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `equipo`
--

DROP TABLE IF EXISTS `equipo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `equipo` (
  `id_equipo` int NOT NULL AUTO_INCREMENT,
  `codigo_inventario` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nombre` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `descripcion` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `id_categoria` int NOT NULL,
  `estado_equipo` enum('disponible','prestado','en_mantenimiento','danado','baja') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'disponible',
  `id_ubicacion_actual` int NOT NULL,
  `observaciones` text COLLATE utf8mb4_unicode_ci,
  PRIMARY KEY (`id_equipo`),
  UNIQUE KEY `uk_equipo_codigo` (`codigo_inventario`),
  KEY `fk_equipo_categoria` (`id_categoria`),
  KEY `fk_equipo_ubicacion` (`id_ubicacion_actual`),
  CONSTRAINT `fk_equipo_categoria` FOREIGN KEY (`id_categoria`) REFERENCES `categoria_equipo` (`id_categoria`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_equipo_ubicacion` FOREIGN KEY (`id_ubicacion_actual`) REFERENCES `ubicacion` (`id_ubicacion`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `equipo`
--

LOCK TABLES `equipo` WRITE;
/*!40000 ALTER TABLE `equipo` DISABLE KEYS */;
INSERT INTO `equipo` VALUES (1,'333','Silla de ruedas','silla de ruedas manual, color rojo',1,'disponible',4,'sin observaciones'),(2,'128','Baston','Baston color gris con goma antideslizante',2,'en_mantenimiento',6,'La goma se encuentra desgastada'),(3,'1200','Ortesis de muñeca','Ortesis de muñeca estabilizadora',4,'baja',5,'la parte rigida de la ortesis se cuenta quebrada'),(4,'110','zapato post operatorio','zapato color azul nuevo',6,'disponible',4,'sin observaciones'),(5,'690','Ortesis rodilla','ortesis de rodilla de articulacion libre',3,'prestado',6,'ligero desgaste en la parte interior'),(6,'787','plantilla pie izquierdo','plantilla para la correccion del pie o tobillo',3,'en_mantenimiento',4,'plantilla en mantenimento por uso'),(8,'334','baston largo','baston largo de madera',2,'danado',6,'se esta por partir el baston, bastante uso'),(9,'3123','Baston metalico','Baston metalico reforzado',2,'disponible',4,''),(10,'2343','silla de ruedas','Silla de ruedas nueva',1,'disponible',4,'');
/*!40000 ALTER TABLE `equipo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `mantenimiento`
--

DROP TABLE IF EXISTS `mantenimiento`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mantenimiento` (
  `id_mantenimiento` int NOT NULL AUTO_INCREMENT,
  `id_equipo` int NOT NULL,
  `tipo_mantenimiento` enum('preventivo','correctivo') COLLATE utf8mb4_unicode_ci NOT NULL,
  `fecha_inicio` datetime NOT NULL,
  `fecha_fin` datetime DEFAULT NULL,
  `resultado` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `observaciones` text COLLATE utf8mb4_unicode_ci,
  PRIMARY KEY (`id_mantenimiento`),
  KEY `fk_mantenimiento_equipo` (`id_equipo`),
  CONSTRAINT `fk_mantenimiento_equipo` FOREIGN KEY (`id_equipo`) REFERENCES `equipo` (`id_equipo`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `mantenimiento`
--

LOCK TABLES `mantenimiento` WRITE;
/*!40000 ALTER TABLE `mantenimiento` DISABLE KEYS */;
/*!40000 ALTER TABLE `mantenimiento` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `movimiento_inventario`
--

DROP TABLE IF EXISTS `movimiento_inventario`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `movimiento_inventario` (
  `id_movimiento` int NOT NULL AUTO_INCREMENT,
  `id_equipo` int NOT NULL,
  `tipo_movimiento` enum('alta','baja','prestamo','devolucion','traslado','mantenimiento','ajuste') COLLATE utf8mb4_unicode_ci NOT NULL,
  `fecha_hora` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `id_usuario` int NOT NULL,
  `cantidad` int NOT NULL DEFAULT '1',
  `motivo` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `referencia_tipo` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `referencia_id` int DEFAULT NULL,
  PRIMARY KEY (`id_movimiento`),
  KEY `fk_movimiento_equipo` (`id_equipo`),
  KEY `fk_movimiento_usuario` (`id_usuario`),
  CONSTRAINT `fk_movimiento_equipo` FOREIGN KEY (`id_equipo`) REFERENCES `equipo` (`id_equipo`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_movimiento_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `usuario` (`id_usuario`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `movimiento_inventario`
--

LOCK TABLES `movimiento_inventario` WRITE;
/*!40000 ALTER TABLE `movimiento_inventario` DISABLE KEYS */;
INSERT INTO `movimiento_inventario` VALUES (1,1,'alta','2025-12-09 01:12:11',1,1,'Alta inicial de equipo',NULL,NULL),(2,1,'prestamo','2025-12-09 01:48:12',1,1,'Préstamo asociado al id 1','PRESTAMO',1),(3,2,'alta','2025-12-10 23:31:15',1,1,'Alta inicial de equipo',NULL,NULL),(4,3,'alta','2025-12-12 05:37:05',1,1,'Alta inicial de equipo',NULL,NULL),(5,4,'alta','2025-12-12 05:39:45',1,1,'Alta inicial de equipo',NULL,NULL),(6,5,'alta','2025-12-12 05:41:25',1,1,'Alta inicial de equipo',NULL,NULL),(7,6,'alta','2025-12-12 05:45:26',1,1,'Alta inicial de equipo',NULL,NULL),(8,8,'alta','2025-12-12 05:46:28',1,1,'Alta inicial de equipo',NULL,NULL),(9,5,'prestamo','2025-12-12 05:49:12',1,1,'Préstamo asociado al id 2','PRESTAMO',2),(10,1,'devolucion','2025-12-12 05:49:38',1,1,'Devolución asociada al préstamo 1','PRESTAMO',1),(11,9,'alta','2025-12-12 05:50:39',1,1,'Alta inicial de equipo',NULL,NULL),(12,10,'alta','2025-12-12 05:51:22',1,1,'Alta inicial de equipo',NULL,NULL);
/*!40000 ALTER TABLE `movimiento_inventario` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `prestamo`
--

DROP TABLE IF EXISTS `prestamo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `prestamo` (
  `id_prestamo` int NOT NULL AUTO_INCREMENT,
  `codigo_prestamo` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `id_beneficiario` int NOT NULL,
  `id_usuario_responsable` int NOT NULL,
  `fecha_solicitud` datetime NOT NULL,
  `fecha_prestamo` datetime DEFAULT NULL,
  `fecha_prevista_devolucion` datetime DEFAULT NULL,
  `estado_prestamo` enum('pendiente','activo','cerrado','cancelado') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pendiente',
  `observaciones` text COLLATE utf8mb4_unicode_ci,
  PRIMARY KEY (`id_prestamo`),
  UNIQUE KEY `uk_prestamo_codigo` (`codigo_prestamo`),
  KEY `fk_prestamo_beneficiario` (`id_beneficiario`),
  KEY `fk_prestamo_usuario` (`id_usuario_responsable`),
  CONSTRAINT `fk_prestamo_beneficiario` FOREIGN KEY (`id_beneficiario`) REFERENCES `beneficiario` (`id_beneficiario`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_prestamo_usuario` FOREIGN KEY (`id_usuario_responsable`) REFERENCES `usuario` (`id_usuario`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `prestamo`
--

LOCK TABLES `prestamo` WRITE;
/*!40000 ALTER TABLE `prestamo` DISABLE KEYS */;
INSERT INTO `prestamo` VALUES (1,'PR-20251209064812',1,1,'2025-12-09 06:48:12','2025-12-09 06:48:12','2026-01-14 13:47:00','cerrado',''),(2,'PR-20251212104912',2,1,'2025-12-12 10:49:12','2025-12-12 10:49:12','2026-02-18 10:30:00','activo','sin observaciones');
/*!40000 ALTER TABLE `prestamo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rol`
--

DROP TABLE IF EXISTS `rol`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rol` (
  `id_rol` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `descripcion` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id_rol`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rol`
--

LOCK TABLES `rol` WRITE;
/*!40000 ALTER TABLE `rol` DISABLE KEYS */;
INSERT INTO `rol` VALUES (1,'ADMIN','Administrador del sistema: acceso total, incluye gestión de usuarios y auditoría'),(2,'INVENTARIO','Responsable de inventario: gestiona equipos y ubicaciones'),(3,'PRESTAMOS','Responsable de préstamos: registra préstamos y devoluciones'),(4,'CONSULTA','Usuario de solo lectura: puede ver reportes y listados, sin modificar');
/*!40000 ALTER TABLE `rol` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sede`
--

DROP TABLE IF EXISTS `sede`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sede` (
  `id_sede` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `direccion` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `telefono` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ciudad` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id_sede`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sede`
--

LOCK TABLES `sede` WRITE;
/*!40000 ALTER TABLE `sede` DISABLE KEYS */;
INSERT INTO `sede` VALUES (1,'Sede central','Av. Principal 123','2222222','La Paz');
/*!40000 ALTER TABLE `sede` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ubicacion`
--

DROP TABLE IF EXISTS `ubicacion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ubicacion` (
  `id_ubicacion` int NOT NULL AUTO_INCREMENT,
  `id_sede` int NOT NULL,
  `nombre` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tipo` enum('almacen','consultorio','externo','otro') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'almacen',
  `descripcion` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id_ubicacion`),
  KEY `fk_ubicacion_sede` (`id_sede`),
  CONSTRAINT `fk_ubicacion_sede` FOREIGN KEY (`id_sede`) REFERENCES `sede` (`id_sede`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ubicacion`
--

LOCK TABLES `ubicacion` WRITE;
/*!40000 ALTER TABLE `ubicacion` DISABLE KEYS */;
INSERT INTO `ubicacion` VALUES (4,1,'Sucursal 1 - Obrajes','almacen','Sucursal Obrajes, La Paz'),(5,1,'Sucursal 2 - Miraflores','almacen','Sucursal Miraflores, La Paz'),(6,1,'Sucursal 3 - Av. Arce','almacen','Sucursal Av. Arce, La Paz');
/*!40000 ALTER TABLE `ubicacion` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usuario`
--

DROP TABLE IF EXISTS `usuario`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `usuario` (
  `id_usuario` int NOT NULL AUTO_INCREMENT,
  `nombres` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `apellidos` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tipo_documento` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nro_documento` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `correo` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `telefono` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nombre_usuario` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password_hash` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `estado` enum('activo','inactivo') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'activo',
  `fecha_creacion` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_usuario`),
  UNIQUE KEY `uk_usuario_documento` (`tipo_documento`,`nro_documento`),
  UNIQUE KEY `uk_usuario_username` (`nombre_usuario`),
  UNIQUE KEY `uk_usuario_correo` (`correo`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuario`
--

LOCK TABLES `usuario` WRITE;
/*!40000 ALTER TABLE `usuario` DISABLE KEYS */;
INSERT INTO `usuario` VALUES (1,'Fabian','Lopez','CI','9900377','lopez.fabian@hospital.local','76281407','Queso22','$2y$10$b4cJY4qVYaDbreah2LgdG.WJbMVyK91dYUp6Asi1Ue/enV2c5wEJS','activo','2025-12-08 19:59:58'),(2,'Diego','Gutierrez','CI','7842456','diego.uyi@hospital.local','76281454','DiegoG','$2y$10$L0HHDax7BZK0xBckB57gMuWwhUHvCcX3O6/ZgnxF9ogoRys0HY5.y','activo','2025-12-08 19:59:58'),(3,'Mael','Paco','CI','3442234','paco.mael@hospital.local','69926185','MaelP','$2y$10$S.CSHUDdLql6BTw5ecXMOeavkTvdCCErZSPSCsKioDLxGlQOdK.B2','activo','2025-12-08 19:59:58'),(4,'Consulta-vista','V','N/a','0000000','consulta.vista@hospital.local','0000000','consulta','$2y$10$0qe9Cy.21yOamivOEbEQj.8zonkf4kIv0GRJ7nJgZzIJ3uUDVy18a','activo','2025-12-08 19:59:58'),(5,'Edwin','Salas','C.I','3438597','edwin.ss@hospital.local','763243560','Salas20','$2y$10$3ImOXidMMZWzEiYqQwiTTO9gVmFf6gso64yoXzo.jIbUrnt97NzK6','activo','2025-12-09 00:07:15');
/*!40000 ALTER TABLE `usuario` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usuario_rol`
--

DROP TABLE IF EXISTS `usuario_rol`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `usuario_rol` (
  `id_usuario` int NOT NULL,
  `id_rol` int NOT NULL,
  `fecha_asignacion` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_usuario`,`id_rol`),
  KEY `fk_usuariorol_rol` (`id_rol`),
  CONSTRAINT `fk_usuariorol_rol` FOREIGN KEY (`id_rol`) REFERENCES `rol` (`id_rol`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_usuariorol_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `usuario` (`id_usuario`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuario_rol`
--

LOCK TABLES `usuario_rol` WRITE;
/*!40000 ALTER TABLE `usuario_rol` DISABLE KEYS */;
INSERT INTO `usuario_rol` VALUES (1,1,'2025-12-08 20:01:18'),(1,2,'2025-12-08 20:01:18'),(1,3,'2025-12-08 20:01:18'),(1,4,'2025-12-08 20:01:18'),(2,2,'2025-12-08 20:01:18'),(3,2,'2025-12-09 03:12:32'),(3,3,'2025-12-09 03:12:32'),(4,4,'2025-12-08 20:01:18'),(5,2,'2025-12-09 00:29:39'),(5,3,'2025-12-09 00:29:39');
/*!40000 ALTER TABLE `usuario_rol` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'db_ortopedia'
--

--
-- Dumping routines for database 'db_ortopedia'
--
SET @@SESSION.SQL_LOG_BIN = @MYSQLDUMP_TEMP_LOG_BIN;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-12-12  6:18:30
