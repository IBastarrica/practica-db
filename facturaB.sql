-- Adminer 5.4.2 MariaDB 11.8.6-MariaDB-0+deb13u1 from Debian dump

SET NAMES utf8;
SET time_zone = '+00:00';
SET foreign_key_checks = 0;
SET sql_mode = 'NO_AUTO_VALUE_ON_ZERO';

SET NAMES utf8mb4;

CREATE DATABASE `factura_db` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */;
USE `factura_db`;

CREATE TABLE `Cliente` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `razon_social` varchar(150) NOT NULL,
  `direccion` varchar(200) DEFAULT NULL,
  `localidad` varchar(100) DEFAULT NULL,
  `cuit` varchar(13) DEFAULT NULL,
  `condicion_iva` enum('Monotributo','Exento','Cons.Final') NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `cuit` (`cuit`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


CREATE TABLE `DetalleFactura` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `factura_id` int(11) NOT NULL,
  `cantidad` int(11) NOT NULL,
  `descripcion` varchar(255) NOT NULL,
  `precio_unitario` decimal(10,2) NOT NULL,
  `importe` decimal(12,2) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `factura_id` (`factura_id`),
  CONSTRAINT `DetalleFactura_ibfk_1` FOREIGN KEY (`factura_id`) REFERENCES `Factura` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


CREATE TABLE `Emisor` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `cuit` varchar(13) NOT NULL,
  `ingresos_brutos` varchar(20) DEFAULT NULL,
  `fecha_inicio_actividades` date DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `cuit` (`cuit`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


CREATE TABLE `Factura` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `letra` char(1) NOT NULL,
  `tipo_documento` varchar(20) NOT NULL,
  `nro_comprobante` varchar(20) NOT NULL,
  `fecha` date NOT NULL,
  `condicion_venta` enum('Contado','Cta.Cte.') NOT NULL,
  `remito_nro` varchar(20) DEFAULT NULL,
  `total` decimal(12,2) NOT NULL,
  `texto_legal` varchar(255) DEFAULT NULL,
  `emisor_id` int(11) NOT NULL,
  `cliente_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `nro_comprobante` (`nro_comprobante`),
  KEY `emisor_id` (`emisor_id`),
  KEY `cliente_id` (`cliente_id`),
  CONSTRAINT `Factura_ibfk_1` FOREIGN KEY (`emisor_id`) REFERENCES `Emisor` (`id`),
  CONSTRAINT `Factura_ibfk_2` FOREIGN KEY (`cliente_id`) REFERENCES `Cliente` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


-- 2026-06-28 04:14:28 UTC
