CREATE DATABASE  IF NOT EXISTS `grupo05_sistema_hotel` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `grupo05_sistema_hotel`;
-- MySQL dump 10.13  Distrib 8.0.30, for Win64 (x86_64)
--
-- Host: localhost    Database: grupo05_sistema_hotel
-- ------------------------------------------------------
-- Server version	8.0.30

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
-- Table structure for table `catalogo`
--

DROP TABLE IF EXISTS `catalogo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `catalogo` (
  `idCatalogo` int NOT NULL AUTO_INCREMENT,
  `descripcion` text,
  `estado` varchar(45) DEFAULT '1',
  PRIMARY KEY (`idCatalogo`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `catalogo`
--

LOCK TABLES `catalogo` WRITE;
/*!40000 ALTER TABLE `catalogo` DISABLE KEYS */;
INSERT INTO `catalogo` VALUES (1,'Tipo Habitación','1'),(2,'Estado Habitación','1'),(3,'Estado Reserva','1'),(4,'Método Pago','1'),(5,'Tipo Servicio Hotel','1'),(6,'Estado Estancia','1'),(7,'Tipo Huésped','1');
/*!40000 ALTER TABLE `catalogo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `datacatalogo`
--

DROP TABLE IF EXISTS `datacatalogo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `datacatalogo` (
  `idDataCatalogo` int NOT NULL AUTO_INCREMENT,
  `descripcion` text,
  `estado` varchar(45) DEFAULT '1',
  `idCatalogo` int NOT NULL,
  PRIMARY KEY (`idDataCatalogo`),
  KEY `idCatalogo` (`idCatalogo`),
  CONSTRAINT `datacatalogo_ibfk_1` FOREIGN KEY (`idCatalogo`) REFERENCES `catalogo` (`idCatalogo`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `datacatalogo`
--

LOCK TABLES `datacatalogo` WRITE;
/*!40000 ALTER TABLE `datacatalogo` DISABLE KEYS */;
INSERT INTO `datacatalogo` VALUES (1,'Simple','1',1),(2,'Doble','1',1),(3,'Suite Executive','1',1),(4,'Disponible','1',2),(5,'Ocupada','1',2),(6,'Mantenimiento','1',2),(7,'Confirmada','1',3),(8,'Cancelada','1',3),(9,'Completada','1',3),(10,'Efectivo','1',4),(11,'Tarjeta','1',4),(12,'Transferencia','1',4),(13,'Alojamiento','1',5),(14,'Consumo','1',5),(15,'Adelanto','1',5),(16,'En curso','1',6),(17,'Finalizada','1',6),(18,'Cancelada','1',6),(19,'Nacional','1',7),(20,'Extranjero','1',7);
/*!40000 ALTER TABLE `datacatalogo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `estancia`
--

DROP TABLE IF EXISTS `estancia`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `estancia` (
  `idEstancia` int NOT NULL AUTO_INCREMENT,
  `idReserva` int NOT NULL,
  `idEstadoEstancia` int NOT NULL,
  `checkInReal` datetime DEFAULT CURRENT_TIMESTAMP,
  `checkOutReal` datetime DEFAULT NULL,
  `observaciones` text,
  PRIMARY KEY (`idEstancia`),
  KEY `idReserva` (`idReserva`),
  KEY `idEstadoEstancia` (`idEstadoEstancia`),
  CONSTRAINT `estancia_ibfk_1` FOREIGN KEY (`idReserva`) REFERENCES `reserva` (`idReserva`),
  CONSTRAINT `estancia_ibfk_2` FOREIGN KEY (`idEstadoEstancia`) REFERENCES `datacatalogo` (`idDataCatalogo`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `estancia`
--

LOCK TABLES `estancia` WRITE;
/*!40000 ALTER TABLE `estancia` DISABLE KEYS */;
INSERT INTO `estancia` VALUES (1,3,17,'2026-03-10 14:00:00','2026-03-12 11:00:00','Huésped dejó la habitación sin novedades.'),(2,1,16,'2026-03-20 12:00:00',NULL,'Check-in anticipado concedido.'),(3,2,16,'2026-03-21 15:00:00',NULL,'Requiere cama adicional.'),(4,4,18,'2026-03-15 14:00:00','2026-03-15 18:00:00','Cancelación tardía presencial.'),(5,5,16,'2026-03-22 13:30:00',NULL,'Reserva estándar.');
/*!40000 ALTER TABLE `estancia` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `habitacion`
--

DROP TABLE IF EXISTS `habitacion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `habitacion` (
  `idHabitacion` int NOT NULL AUTO_INCREMENT,
  `idTipoHabitacion` int NOT NULL,
  `idEstadoHabitacion` int NOT NULL,
  `numero` varchar(10) NOT NULL,
  `piso` int DEFAULT '1',
  `precioNoche` decimal(10,2) NOT NULL,
  PRIMARY KEY (`idHabitacion`),
  UNIQUE KEY `numero_UNIQUE` (`numero`),
  KEY `idTipoHabitacion` (`idTipoHabitacion`),
  KEY `idEstadoHabitacion` (`idEstadoHabitacion`),
  CONSTRAINT `habitacion_ibfk_1` FOREIGN KEY (`idTipoHabitacion`) REFERENCES `datacatalogo` (`idDataCatalogo`),
  CONSTRAINT `habitacion_ibfk_2` FOREIGN KEY (`idEstadoHabitacion`) REFERENCES `datacatalogo` (`idDataCatalogo`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `habitacion`
--

LOCK TABLES `habitacion` WRITE;
/*!40000 ALTER TABLE `habitacion` DISABLE KEYS */;
INSERT INTO `habitacion` VALUES (1,1,4,'101',1,120.00),(2,2,5,'102',1,200.00),(3,3,4,'201',2,350.00),(4,2,6,'202',2,200.00),(5,1,4,'301',3,130.00);
/*!40000 ALTER TABLE `habitacion` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `huesped`
--

DROP TABLE IF EXISTS `huesped`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `huesped` (
  `idHuesped` int NOT NULL AUTO_INCREMENT,
  `idUsuario` int NOT NULL,
  `idTipoHuesped` int DEFAULT NULL,
  `nacionalidad` varchar(50) DEFAULT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `estado` varchar(45) DEFAULT '1',
  PRIMARY KEY (`idHuesped`),
  KEY `idUsuario` (`idUsuario`),
  CONSTRAINT `huesped_ibfk_1` FOREIGN KEY (`idUsuario`) REFERENCES `usuario` (`idUsuario`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `huesped`
--

LOCK TABLES `huesped` WRITE;
/*!40000 ALTER TABLE `huesped` DISABLE KEYS */;
INSERT INTO `huesped` VALUES (1,3,19,'Peruana','987111222','1'),(2,4,20,'Mexicana','987333444','1'),(3,5,20,'Colombiana','987555666','1'),(4,1,19,'Peruana','987777888','1'),(5,2,20,'Chilena','987999000','1');
/*!40000 ALTER TABLE `huesped` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `opcion`
--

DROP TABLE IF EXISTS `opcion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `opcion` (
  `idOpcion` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(45) DEFAULT NULL,
  `estado` varchar(45) DEFAULT '1',
  `ruta` text,
  `tipo` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`idOpcion`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `opcion`
--

LOCK TABLES `opcion` WRITE;
/*!40000 ALTER TABLE `opcion` DISABLE KEYS */;
INSERT INTO `opcion` VALUES (1,'Gestión Usuarios','1','crudUsuario','1'),(2,'Habitaciones','1','crudHabitacion','1'),(3,'Reservas','1','reservaRoom','1'),(4,'Check-In/Out','1','checkInOut','1'),(5,'Pagos','1','cajaPagos','1');
/*!40000 ALTER TABLE `opcion` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pago_servicio`
--

DROP TABLE IF EXISTS `pago_servicio`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pago_servicio` (
  `idPago` int NOT NULL AUTO_INCREMENT,
  `idEstancia` int NOT NULL,
  `idMetodoPago` int NOT NULL,
  `idTipoServicio` int NOT NULL,
  `concepto` varchar(100) NOT NULL,
  `monto` decimal(10,2) NOT NULL,
  `fechaPago` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`idPago`),
  KEY `idEstancia` (`idEstancia`),
  KEY `idMetodoPago` (`idMetodoPago`),
  KEY `idTipoServicio` (`idTipoServicio`),
  CONSTRAINT `pago_servicio_ibfk_1` FOREIGN KEY (`idEstancia`) REFERENCES `estancia` (`idEstancia`),
  CONSTRAINT `pago_servicio_ibfk_2` FOREIGN KEY (`idMetodoPago`) REFERENCES `datacatalogo` (`idDataCatalogo`),
  CONSTRAINT `pago_servicio_ibfk_3` FOREIGN KEY (`idTipoServicio`) REFERENCES `datacatalogo` (`idDataCatalogo`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pago_servicio`
--

LOCK TABLES `pago_servicio` WRITE;
/*!40000 ALTER TABLE `pago_servicio` DISABLE KEYS */;
INSERT INTO `pago_servicio` VALUES (1,1,10,13,'Alojamiento 2 noches',700.00,'2026-03-12 11:05:00'),(2,1,10,14,'Consumo de Minibar',45.00,'2026-03-12 11:05:00'),(3,2,11,15,'Adelanto Alojamiento',120.00,'2026-03-20 12:10:00'),(4,3,12,13,'Alojamiento total 4 noches',800.00,'2026-03-21 15:10:00'),(5,5,10,15,'Adelanto Alojamiento',130.00,'2026-03-22 13:35:00');
/*!40000 ALTER TABLE `pago_servicio` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reserva`
--

DROP TABLE IF EXISTS `reserva`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `reserva` (
  `idReserva` int NOT NULL AUTO_INCREMENT,
  `idHuesped` int NOT NULL,
  `idHabitacion` int NOT NULL,
  `idEstadoReserva` int NOT NULL,
  `fechaReserva` datetime DEFAULT CURRENT_TIMESTAMP,
  `fechaEntrada` date NOT NULL,
  `fechaSalida` date NOT NULL,
  PRIMARY KEY (`idReserva`),
  KEY `idHuesped` (`idHuesped`),
  KEY `idHabitacion` (`idHabitacion`),
  KEY `idEstadoReserva` (`idEstadoReserva`),
  CONSTRAINT `reserva_ibfk_1` FOREIGN KEY (`idHuesped`) REFERENCES `huesped` (`idHuesped`),
  CONSTRAINT `reserva_ibfk_2` FOREIGN KEY (`idHabitacion`) REFERENCES `habitacion` (`idHabitacion`),
  CONSTRAINT `reserva_ibfk_3` FOREIGN KEY (`idEstadoReserva`) REFERENCES `datacatalogo` (`idDataCatalogo`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reserva`
--

LOCK TABLES `reserva` WRITE;
/*!40000 ALTER TABLE `reserva` DISABLE KEYS */;
INSERT INTO `reserva` VALUES (1,1,1,7,'2026-03-01 10:00:00','2026-03-20','2026-03-23'),(2,2,2,7,'2026-03-02 11:30:00','2026-03-21','2026-03-25'),(3,3,3,9,'2026-03-03 15:20:00','2026-03-10','2026-03-12'),(4,4,4,8,'2026-03-04 09:00:00','2026-03-15','2026-03-18'),(5,5,5,7,'2026-03-05 16:45:00','2026-03-22','2026-03-24');
/*!40000 ALTER TABLE `reserva` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rol`
--

DROP TABLE IF EXISTS `rol`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rol` (
  `idRol` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(45) DEFAULT NULL,
  `estado` varchar(45) DEFAULT '1',
  PRIMARY KEY (`idRol`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rol`
--

LOCK TABLES `rol` WRITE;
/*!40000 ALTER TABLE `rol` DISABLE KEYS */;
INSERT INTO `rol` VALUES (1,'Administrador','1'),(2,'Recepcionista','1'),(3,'Huésped','1'),(4,'Limpieza','1'),(5,'Cajero','1');
/*!40000 ALTER TABLE `rol` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rol_has_opcion`
--

DROP TABLE IF EXISTS `rol_has_opcion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rol_has_opcion` (
  `idrol` int NOT NULL,
  `idopcion` int NOT NULL,
  PRIMARY KEY (`idrol`,`idopcion`),
  KEY `idopcion` (`idopcion`),
  CONSTRAINT `rol_has_opcion_ibfk_1` FOREIGN KEY (`idrol`) REFERENCES `rol` (`idRol`),
  CONSTRAINT `rol_has_opcion_ibfk_2` FOREIGN KEY (`idopcion`) REFERENCES `opcion` (`idOpcion`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rol_has_opcion`
--

LOCK TABLES `rol_has_opcion` WRITE;
/*!40000 ALTER TABLE `rol_has_opcion` DISABLE KEYS */;
INSERT INTO `rol_has_opcion` VALUES (1,1),(1,2),(2,3),(2,4),(5,5);
/*!40000 ALTER TABLE `rol_has_opcion` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usuario`
--

DROP TABLE IF EXISTS `usuario`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `usuario` (
  `idUsuario` int NOT NULL AUTO_INCREMENT,
  `nombres` varchar(100) DEFAULT NULL,
  `apellidos` varchar(100) DEFAULT NULL,
  `dni` varchar(8) DEFAULT NULL,
  `login` varchar(15) DEFAULT NULL,
  `password` varchar(200) DEFAULT NULL,
  `correo` varchar(45) DEFAULT NULL,
  `fechaRegistro` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`idUsuario`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuario`
--

LOCK TABLES `usuario` WRITE;
/*!40000 ALTER TABLE `usuario` DISABLE KEYS */;
INSERT INTO `usuario` VALUES (1,'Gerente','Hotel','12312312','admin','$2a$10$AEHJ2pMn4iZc7J3gxDAV4e6NeVIHZ/OV06Mu4WymMEez385y2OVIW','admin@hotel.com','2026-01-01 08:00:00'),(2,'Recepción','Mañana','23423423','recep1','$2a$10$AEHJ2pMn4iZc7J3gxDAV4e6NeVIHZ/OV06Mu4WymMEez385y2OVIW','recep1@hotel.com','2026-01-02 08:00:00'),(3,'Jorge','Gutarra','34534534','jgutarra','$2a$10$AEHJ2pMn4iZc7J3gxDAV4e6NeVIHZ/OV06Mu4WymMEez385y2OVIW','jgutarra@gmail.com','2026-01-03 08:00:00'),(4,'Elena','Blanco','45645645','eblanco','$2a$10$AEHJ2pMn4iZc7J3gxDAV4e6NeVIHZ/OV06Mu4WymMEez385y2OVIW','eblanco@gmail.com','2026-01-04 08:00:00'),(5,'Marcos','Rios','56756756','mrios','$2a$10$AEHJ2pMn4iZc7J3gxDAV4e6NeVIHZ/OV06Mu4WymMEez385y2OVIW','mrios@gmail.com','2026-01-05 08:00:00');
/*!40000 ALTER TABLE `usuario` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usuario_has_rol`
--

DROP TABLE IF EXISTS `usuario_has_rol`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `usuario_has_rol` (
  `idUsuario` int NOT NULL,
  `idRol` int NOT NULL,
  PRIMARY KEY (`idUsuario`,`idRol`),
  KEY `idRol` (`idRol`),
  CONSTRAINT `usuario_has_rol_ibfk_1` FOREIGN KEY (`idUsuario`) REFERENCES `usuario` (`idUsuario`),
  CONSTRAINT `usuario_has_rol_ibfk_2` FOREIGN KEY (`idRol`) REFERENCES `rol` (`idRol`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuario_has_rol`
--

LOCK TABLES `usuario_has_rol` WRITE;
/*!40000 ALTER TABLE `usuario_has_rol` DISABLE KEYS */;
INSERT INTO `usuario_has_rol` VALUES (1,1),(2,2),(3,3),(4,3),(5,3);
/*!40000 ALTER TABLE `usuario_has_rol` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-11-12 16:17:38
