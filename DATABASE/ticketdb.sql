-- MySQL dump 10.13  Distrib 8.0.43, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: ticketdb
-- ------------------------------------------------------
-- Server version	8.0.43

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
-- Table structure for table `adm_cat_categoria`
--

DROP TABLE IF EXISTS `adm_cat_categoria`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `adm_cat_categoria` (
  `codigocategoria` int NOT NULL AUTO_INCREMENT,
  `nombrecategoria` varchar(200) DEFAULT NULL,
  `descripcioncategoria` varchar(200) DEFAULT NULL,
  `codigoestado` int DEFAULT NULL,
  PRIMARY KEY (`codigocategoria`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `adm_cat_categoria`
--

LOCK TABLES `adm_cat_categoria` WRITE;
/*!40000 ALTER TABLE `adm_cat_categoria` DISABLE KEYS */;
INSERT INTO `adm_cat_categoria` VALUES (1,'Cat12','categ12',1),(2,'fdfdf','aa',1),(3,'a1','ba',1);
/*!40000 ALTER TABLE `adm_cat_categoria` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `adm_cat_clientes`
--

DROP TABLE IF EXISTS `adm_cat_clientes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `adm_cat_clientes` (
  `codigocliente` int NOT NULL AUTO_INCREMENT,
  `nombrecliente` varchar(200) DEFAULT NULL,
  `apellidocliente` varchar(200) DEFAULT NULL,
  `correo` varchar(150) DEFAULT NULL,
  `direccion` varchar(200) DEFAULT NULL,
  `codigoestado` int DEFAULT NULL,
  PRIMARY KEY (`codigocliente`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `adm_cat_clientes`
--

LOCK TABLES `adm_cat_clientes` WRITE;
/*!40000 ALTER TABLE `adm_cat_clientes` DISABLE KEYS */;
INSERT INTO `adm_cat_clientes` VALUES (10,'Bladymir','Garcia','bgarcia@gmail.com','Guatemala',1),(11,'Angel','García','agarcia','2',1);
/*!40000 ALTER TABLE `adm_cat_clientes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `adm_cat_depto`
--

DROP TABLE IF EXISTS `adm_cat_depto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `adm_cat_depto` (
  `codigodepto` int NOT NULL AUTO_INCREMENT COMMENT 'ID del departamento',
  `nombredepto` varchar(255) NOT NULL COMMENT 'FK hacia organizaciones',
  `descripciondepto` varchar(500) NOT NULL COMMENT 'Nombre del departamento',
  `codigoestado` int DEFAULT NULL,
  `fechacreacion` datetime DEFAULT NULL,
  `fechamodificacion` datetime DEFAULT NULL,
  PRIMARY KEY (`codigodepto`),
  UNIQUE KEY `uq_depto_org_nombre` (`nombredepto`,`descripciondepto`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `adm_cat_depto`
--

LOCK TABLES `adm_cat_depto` WRITE;
/*!40000 ALTER TABLE `adm_cat_depto` DISABLE KEYS */;
INSERT INTO `adm_cat_depto` VALUES (4,'Analista','',0,'2025-11-06 00:00:00','0001-01-01 00:00:00'),(5,'Informatica','Departamento de Informatica',0,'2025-11-06 00:00:00','0001-01-01 00:00:00');
/*!40000 ALTER TABLE `adm_cat_depto` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `adm_cat_empresa`
--

DROP TABLE IF EXISTS `adm_cat_empresa`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `adm_cat_empresa` (
  `codigoempresa` int NOT NULL AUTO_INCREMENT,
  `nombreempresa` varchar(200) DEFAULT NULL,
  `paginaweb` varchar(200) DEFAULT NULL,
  `codigoestado` int DEFAULT NULL,
  `fechacreacion` datetime DEFAULT NULL,
  `fechamodificacion` datetime DEFAULT NULL,
  PRIMARY KEY (`codigoempresa`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `adm_cat_empresa`
--

LOCK TABLES `adm_cat_empresa` WRITE;
/*!40000 ALTER TABLE `adm_cat_empresa` DISABLE KEYS */;
/*!40000 ALTER TABLE `adm_cat_empresa` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `adm_cat_estados`
--

DROP TABLE IF EXISTS `adm_cat_estados`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `adm_cat_estados` (
  `codigoestado` int NOT NULL AUTO_INCREMENT,
  `nombreestado` varchar(200) DEFAULT NULL,
  `descripcionestado` varchar(200) DEFAULT NULL,
  `fechacreacion` datetime DEFAULT NULL,
  `fechamodificacion` datetime DEFAULT NULL,
  PRIMARY KEY (`codigoestado`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `adm_cat_estados`
--

LOCK TABLES `adm_cat_estados` WRITE;
/*!40000 ALTER TABLE `adm_cat_estados` DISABLE KEYS */;
INSERT INTO `adm_cat_estados` VALUES (1,'Activo','Estado activo','2025-10-16 00:00:00','0001-01-01 00:00:00'),(2,'Pausa','estado en pausa','2025-10-27 00:00:00','0001-01-01 00:00:00'),(4,'ab','b','2025-10-27 00:00:00','0001-01-01 00:00:00');
/*!40000 ALTER TABLE `adm_cat_estados` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `adm_cat_permisos`
--

DROP TABLE IF EXISTS `adm_cat_permisos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `adm_cat_permisos` (
  `codigopermiso` int NOT NULL,
  `nombrepermiso` varchar(155) DEFAULT NULL,
  `descripcionpermiso` varchar(200) DEFAULT NULL,
  `estado` int DEFAULT NULL,
  `fechacreacion` datetime DEFAULT NULL,
  `fechamodificacion` datetime DEFAULT NULL,
  PRIMARY KEY (`codigopermiso`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `adm_cat_permisos`
--

LOCK TABLES `adm_cat_permisos` WRITE;
/*!40000 ALTER TABLE `adm_cat_permisos` DISABLE KEYS */;
/*!40000 ALTER TABLE `adm_cat_permisos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `adm_cat_prioridades`
--

DROP TABLE IF EXISTS `adm_cat_prioridades`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `adm_cat_prioridades` (
  `codigoprioridad` int NOT NULL AUTO_INCREMENT,
  `nombreprioridad` varchar(200) DEFAULT NULL,
  `descripcionprioridad` varchar(200) DEFAULT NULL,
  `nivelprioridad` int DEFAULT NULL,
  `fechacreacion` datetime DEFAULT NULL,
  `fechamodificacion` datetime DEFAULT NULL,
  PRIMARY KEY (`codigoprioridad`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `adm_cat_prioridades`
--

LOCK TABLES `adm_cat_prioridades` WRITE;
/*!40000 ALTER TABLE `adm_cat_prioridades` DISABLE KEYS */;
INSERT INTO `adm_cat_prioridades` VALUES (1,'Alta','Criticidad Alta',1,'2025-11-06 00:00:00','2025-11-06 00:00:00'),(2,'Media','Criticidad Media',2,'2025-11-06 00:00:00','2025-11-06 00:00:00'),(3,'Baja','Criticidad Baja',3,'2025-11-06 00:00:00','2025-11-06 00:00:00');
/*!40000 ALTER TABLE `adm_cat_prioridades` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `adm_cat_roles`
--

DROP TABLE IF EXISTS `adm_cat_roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `adm_cat_roles` (
  `codigorol` int NOT NULL,
  `nombrerol` varchar(200) DEFAULT NULL,
  `descripcionrol` varchar(200) DEFAULT NULL,
  `estado` int DEFAULT NULL,
  `fechacreacion` datetime DEFAULT NULL,
  `fechamodificacion` datetime DEFAULT NULL,
  PRIMARY KEY (`codigorol`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `adm_cat_roles`
--

LOCK TABLES `adm_cat_roles` WRITE;
/*!40000 ALTER TABLE `adm_cat_roles` DISABLE KEYS */;
/*!40000 ALTER TABLE `adm_cat_roles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `adm_cat_usuarios`
--

DROP TABLE IF EXISTS `adm_cat_usuarios`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `adm_cat_usuarios` (
  `codigousuario` int NOT NULL AUTO_INCREMENT,
  `nombreusuario` varchar(200) DEFAULT NULL,
  `apellidousuario` varchar(200) DEFAULT NULL,
  `correo` varchar(150) DEFAULT NULL,
  `direccion` varchar(200) DEFAULT NULL,
  `codigoestado` int DEFAULT NULL,
  `codigodepto` int DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `fechacreacion` datetime DEFAULT NULL,
  `fechamodificacion` datetime DEFAULT NULL,
  `ultimologin` datetime DEFAULT NULL,
  PRIMARY KEY (`codigousuario`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `adm_cat_usuarios`
--

LOCK TABLES `adm_cat_usuarios` WRITE;
/*!40000 ALTER TABLE `adm_cat_usuarios` DISABLE KEYS */;
INSERT INTO `adm_cat_usuarios` VALUES (10,'Freddy','García','fbgarcia3@miumg.edu.gt','Guatemala',0,1,'5994471ABB01112AFCC18159F6CC74B4F511B99806DA59B3CAF5A9C173CACFC5','2025-11-06 00:00:00','2025-11-06 04:44:38','2025-11-06 04:44:38');
/*!40000 ALTER TABLE `adm_cat_usuarios` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `adm_rol_permisos`
--

DROP TABLE IF EXISTS `adm_rol_permisos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `adm_rol_permisos` (
  `codigo` int NOT NULL AUTO_INCREMENT,
  `codigorol` int DEFAULT NULL,
  `codigopermiso` int DEFAULT NULL,
  `fechacreacion` datetime DEFAULT NULL,
  `fechamodificacion` datetime DEFAULT NULL,
  PRIMARY KEY (`codigo`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `adm_rol_permisos`
--

LOCK TABLES `adm_rol_permisos` WRITE;
/*!40000 ALTER TABLE `adm_rol_permisos` DISABLE KEYS */;
/*!40000 ALTER TABLE `adm_rol_permisos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `adm_ticket_adjuntos`
--

DROP TABLE IF EXISTS `adm_ticket_adjuntos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `adm_ticket_adjuntos` (
  `codigoadjunto` int NOT NULL,
  `codigoticket` int DEFAULT NULL,
  `nombreadjunto` varchar(500) DEFAULT NULL,
  `rutaadjunto` varchar(500) DEFAULT NULL,
  `usuarioadjunto` int DEFAULT NULL,
  `fechacreacion` datetime DEFAULT NULL,
  `fechamodificacion` datetime DEFAULT NULL,
  `codigoestado` int DEFAULT NULL,
  PRIMARY KEY (`codigoadjunto`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `adm_ticket_adjuntos`
--

LOCK TABLES `adm_ticket_adjuntos` WRITE;
/*!40000 ALTER TABLE `adm_ticket_adjuntos` DISABLE KEYS */;
/*!40000 ALTER TABLE `adm_ticket_adjuntos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `adm_ticket_comentarios`
--

DROP TABLE IF EXISTS `adm_ticket_comentarios`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `adm_ticket_comentarios` (
  `codigocomentario` int NOT NULL,
  `codigoticket` int DEFAULT NULL,
  `codigousuario` int DEFAULT NULL,
  `descripcioncomentario` varchar(800) DEFAULT NULL,
  `fechacreacion` datetime DEFAULT NULL,
  `fechamodificacion` datetime DEFAULT NULL,
  PRIMARY KEY (`codigocomentario`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `adm_ticket_comentarios`
--

LOCK TABLES `adm_ticket_comentarios` WRITE;
/*!40000 ALTER TABLE `adm_ticket_comentarios` DISABLE KEYS */;
/*!40000 ALTER TABLE `adm_ticket_comentarios` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `adm_ticket_historial`
--

DROP TABLE IF EXISTS `adm_ticket_historial`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `adm_ticket_historial` (
  `codigohistorial` int NOT NULL,
  `codigoticket` int DEFAULT NULL,
  `usuariomodifico` int DEFAULT NULL,
  `campomodificado` varchar(200) DEFAULT NULL,
  `valoranterior` varchar(800) DEFAULT NULL,
  `valornuevo` varchar(800) DEFAULT NULL,
  `fechamodificacion` datetime DEFAULT NULL,
  PRIMARY KEY (`codigohistorial`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `adm_ticket_historial`
--

LOCK TABLES `adm_ticket_historial` WRITE;
/*!40000 ALTER TABLE `adm_ticket_historial` DISABLE KEYS */;
/*!40000 ALTER TABLE `adm_ticket_historial` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `adm_tickets`
--

DROP TABLE IF EXISTS `adm_tickets`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `adm_tickets` (
  `codigoticket` int NOT NULL AUTO_INCREMENT,
  `descripcionticket` varchar(900) DEFAULT NULL,
  `codigocliente` int DEFAULT NULL,
  `tituloticket` varchar(455) DEFAULT NULL,
  `codigocategoria` int NOT NULL,
  `codigoprioridad` int DEFAULT NULL,
  `codigodepto` int DEFAULT NULL,
  `codigousuario` int DEFAULT NULL,
  `codigoestado` int DEFAULT NULL,
  `usuariocreacion` varchar(50) DEFAULT NULL,
  `fechacreacion` datetime DEFAULT NULL,
  `fechamodificacion` datetime DEFAULT NULL,
  `fechacierre` datetime DEFAULT NULL,
  PRIMARY KEY (`codigoticket`,`codigocategoria`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `adm_tickets`
--

LOCK TABLES `adm_tickets` WRITE;
/*!40000 ALTER TABLE `adm_tickets` DISABLE KEYS */;
INSERT INTO `adm_tickets` VALUES (5,'instalacion de camaras',10,'Infraestructura',1,1,4,10,1,'','2025-11-06 00:00:00','2025-11-06 15:04:56','2025-11-20 00:00:00');
/*!40000 ALTER TABLE `adm_tickets` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `adm_usuario_rol`
--

DROP TABLE IF EXISTS `adm_usuario_rol`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `adm_usuario_rol` (
  `codigo` int NOT NULL,
  `codigousuario` int DEFAULT NULL,
  `codigorol` int DEFAULT NULL,
  `fechacreacion` datetime DEFAULT NULL,
  `fechamodificacion` datetime DEFAULT NULL,
  PRIMARY KEY (`codigo`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `adm_usuario_rol`
--

LOCK TABLES `adm_usuario_rol` WRITE;
/*!40000 ALTER TABLE `adm_usuario_rol` DISABLE KEYS */;
/*!40000 ALTER TABLE `adm_usuario_rol` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-11-06 10:10:36
