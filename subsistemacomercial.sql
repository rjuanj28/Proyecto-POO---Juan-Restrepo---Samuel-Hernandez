-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 04-11-2025 a las 05:52:04
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.2.12

CREATE DATABASE IF NOT EXISTS subsistemacomercial
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

USE subsistemacomercial;

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `subsistemacomercial`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `carrito`
--

CREATE TABLE `carrito` (
  `id` int(11) NOT NULL,
  `fecha_creacion` varchar(255) DEFAULT NULL,
  `estado` varchar(255) DEFAULT NULL,
  `fecha` varchar(255) DEFAULT NULL,
  `total` double NOT NULL,
  `cantidad` int(11) NOT NULL,
  `subtotal` double NOT NULL,
  `precio_unit` double NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `carrito`
--

INSERT INTO `carrito` (`id`, `fecha_creacion`, `estado`, `fecha`, `total`, `cantidad`, `subtotal`, `precio_unit`) VALUES
(1, '19/01/2025', 'activo', '19/01/2025', 100, 2, 90, 45),
(3, '19/01/2025', 'activo', '19/01/2025', 100, 2, 90, 45),
(4, '31/10/2025', 'activo', '19/01/2025', 100, 2, 90, 45),
(5, '19/01/2025', 'activo', '19/01/2025', 100, 2, 90, 45),
(6, '31/10/2025', 'activo', '19/01/2025', 100, 2, 90, 45),
(7, '19/01/2025', 'activo', '19/01/2025', 100, 2, 90, 45),
(8, '31/10/2025', 'activo', '19/01/2025', 100, 2, 90, 45),
(9, '19/01/2025', 'activo', '19/01/2025', 100, 2, 90, 45),
(10, '31/10/2025', 'activo', '19/01/2025', 100, 2, 90, 45),
(11, '19/01/2025', 'activo', '19/01/2025', 100, 2, 90, 45),
(12, '31/10/2025', 'activo', '19/01/2025', 100, 2, 90, 45),
(13, '19/01/2025', 'activo', '19/01/2025', 100, 2, 90, 45),
(14, '31/10/2025', 'activo', '19/01/2025', 100, 2, 90, 45),
(15, '19/01/2025', 'activo', '19/01/2025', 100, 2, 90, 45),
(16, '31/10/2025', 'activo', '19/01/2025', 100, 2, 90, 45),
(17, '19/01/2025', 'activo', '19/01/2025', 100, 2, 90, 45),
(18, '31/10/2025', 'activo', '19/01/2025', 100, 2, 90, 45),
(19, '19/01/2025', 'activo', '19/01/2025', 100, 2, 90, 45),
(20, '31/10/2025', 'activo', '19/01/2025', 100, 2, 90, 45),
(21, '19/01/2025', 'activo', '19/01/2025', 100, 2, 90, 45),
(22, '31/10/2025', 'activo', '19/01/2025', 100, 2, 90, 45);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `categoria`
--

CREATE TABLE `categoria` (
  `id` int(11) NOT NULL,
  `nombre` varchar(255) DEFAULT NULL,
  `descripcion` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `compra`
--

CREATE TABLE `compra` (
  `id` int(11) NOT NULL,
  `estado` varchar(255) DEFAULT NULL,
  `fecha` varchar(255) DEFAULT NULL,
  `total` double NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `compra`
--

INSERT INTO `compra` (`id`, `estado`, `fecha`, `total`) VALUES
(1, NULL, '30/07/2025', 300),
(2, NULL, '30/07/2025', 300),
(4, NULL, '30/07/2025', 300),
(5, NULL, '5/08/2025', 500),
(6, NULL, '30/07/2025', 300),
(7, NULL, '5/08/2025', 500),
(8, NULL, '30/07/2025', 300),
(9, NULL, '5/08/2025', 500),
(10, NULL, '30/07/2025', 300),
(11, NULL, '5/08/2025', 500),
(12, NULL, '30/07/2025', 300),
(13, NULL, '5/08/2025', 500),
(14, NULL, '30/07/2025', 300),
(15, NULL, '5/08/2025', 500);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `desarrollador_producto`
--

CREATE TABLE `desarrollador_producto` (
  `id` int(11) NOT NULL,
  `especialidad` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `desarrollador_producto`
--

INSERT INTO `desarrollador_producto` (`id`, `especialidad`) VALUES
(1, 'Cajas'),
(3, 'Juguetes'),
(4, 'Juguetes'),
(5, 'Juguetes'),
(6, 'Juguetes'),
(7, 'Juguetes'),
(8, 'Juguetes'),
(9, 'Juguetes'),
(10, 'Juguetes'),
(11, 'Juguetes'),
(12, 'Juguetes'),
(13, 'Juguetes'),
(14, 'Juguetes');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `fabrica`
--

CREATE TABLE `fabrica` (
  `id` int(11) NOT NULL,
  `capacidad` int(11) DEFAULT NULL,
  `nivel_automatizacion` int(11) DEFAULT NULL,
  `pais` varchar(255) DEFAULT NULL,
  `ciudad` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `linea_carrito`
--

CREATE TABLE `linea_carrito` (
  `id` int(11) NOT NULL,
  `cantidad` int(11) NOT NULL DEFAULT 1,
  `subtotal` double NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `linea_carrito`
--

INSERT INTO `linea_carrito` (`id`, `cantidad`, `subtotal`) VALUES
(1, 1, 350);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `linea_compra`
--

CREATE TABLE `linea_compra` (
  `id` bigint(20) NOT NULL,
  `cantidad` int(11) NOT NULL DEFAULT 1,
  `precioUnit` double NOT NULL DEFAULT 0,
  `subtotal` double NOT NULL,
  `precio_unit` double NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `linea_compra`
--

INSERT INTO `linea_compra` (`id`, `cantidad`, `precioUnit`, `subtotal`, `precio_unit`) VALUES
(1, 1, 0, 0, 300),
(2, 1, 0, 0, 300);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `producto`
--

CREATE TABLE `producto` (
  `id` int(11) NOT NULL,
  `nombre` varchar(255) DEFAULT NULL,
  `descripcion` varchar(255) DEFAULT NULL,
  `fecha_lanzamiento` varchar(255) DEFAULT NULL,
  `precio` double NOT NULL,
  `stock` int(11) NOT NULL,
  `id_categoria` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `trabajador esclavizado`
--

CREATE TABLE `trabajador esclavizado` (
  `edad` int(11) NOT NULL,
  `id` int(11) NOT NULL,
  `asignadoa` varchar(255) DEFAULT NULL,
  `fecha_captura` varchar(255) DEFAULT NULL,
  `nombre` varchar(255) DEFAULT NULL,
  `pais_origen` varchar(255) DEFAULT NULL,
  `salud` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `trabajador esclavizado`
--

INSERT INTO `trabajador esclavizado` (`edad`, `id`, `asignadoa`, `fecha_captura`, `nombre`, `pais_origen`, `salud`) VALUES
(20, 1, 'Dueña', '2/10/2025', 'Amari ', 'Africa ', 'Estable');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuario`
--

CREATE TABLE `usuario` (
  `password_hash` int(11) NOT NULL,
  `id` int(11) NOT NULL,
  `email` varchar(255) DEFAULT NULL,
  `estado_cuenta` varchar(255) DEFAULT NULL,
  `nombre` varchar(255) DEFAULT NULL,
  `rol` varchar(255) DEFAULT NULL,
  `tipo_usuario` varchar(31) NOT NULL,
  `permisos_edicion` varchar(255) DEFAULT NULL,
  `nivel_acceso` int(11) DEFAULT NULL,
  `clave_maestra` int(11) DEFAULT NULL,
  `fecha_coronacion` varchar(255) DEFAULT NULL,
  `direccion_envio` varchar(255) DEFAULT NULL,
  `metodos_de_pago` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `usuario`
--

INSERT INTO `usuario` (`password_hash`, `id`, `email`, `estado_cuenta`, `nombre`, `rol`, `tipo_usuario`, `permisos_edicion`, `nivel_acceso`, `clave_maestra`, `fecha_coronacion`, `direccion_envio`, `metodos_de_pago`) VALUES
(1234, 1, 'pedrito@gmail', 'Abierto', 'Pedro', 'Comprador estrella', 'Usuario', NULL, NULL, NULL, NULL, NULL, NULL),
(8864, 3, 'pepeeeee@gmail.com ', 'Activo', 'Pepe ', 'Administrador ', 'AdministradorUsuario', NULL, 5, NULL, NULL, NULL, NULL),
(6647, 4, 'rawwwwl@gmail.com ', 'Activo', 'Raul ', 'Administrador ', 'AdministradorContenido', 'Todos', NULL, NULL, NULL, NULL, NULL),
(5678, 5, 'sofiiiz@gmail.com ', 'Activo', 'Sofia ', 'Cliente ', 'CLIENTE', NULL, NULL, NULL, NULL, 'Calle 45 #10-30', ' Efectivo'),
(1234, 6, 'estebananote@gmail.com', 'Abierto', 'Esteban', 'Comprador VIP', 'Usuario', NULL, NULL, NULL, NULL, NULL, NULL),
(1234, 7, 'pedrito@gmail', 'Abierto', 'Pedro', 'Comprador estrella', 'Usuario', NULL, NULL, NULL, NULL, NULL, NULL),
(6666, 8, 'ElBeneDictoSHHHH@gmail.com ', 'Oculto', 'Benedicto ', 'Dueña ', 'DUENA', NULL, NULL, 1245, '2/10/2025', NULL, NULL),
(8864, 9, 'pepeeeee@gmail.com ', 'Activo', 'Pepe ', 'Administrador ', 'AdministradorUsuario', NULL, 5, NULL, NULL, NULL, NULL),
(6647, 10, 'rawwwwl@gmail.com ', 'Activo', 'Raul ', 'Administrador ', 'AdministradorContenido', 'Todos', NULL, NULL, NULL, NULL, NULL),
(5678, 11, 'sofiiiz@gmail.com ', 'Activo', 'Sofia ', 'Cliente ', 'CLIENTE', NULL, NULL, NULL, NULL, 'Calle 45 #10-30', ' Efectivo'),
(1234, 12, 'estebananote@gmail.com', 'Abierto', 'Esteban', 'Comprador VIP', 'Usuario', NULL, NULL, NULL, NULL, NULL, NULL),
(1234, 13, 'pedrito@gmail', 'Abierto', 'Pedro', 'Comprador estrella', 'Usuario', NULL, NULL, NULL, NULL, NULL, NULL),
(6666, 14, 'ElBeneDictoSHHHH@gmail.com ', 'Oculto', 'Benedicto ', 'Dueña ', 'DUENA', NULL, NULL, 1245, '2/10/2025', NULL, NULL),
(8864, 15, 'pepeeeee@gmail.com ', 'Activo', 'Pepe ', 'Administrador ', 'AdministradorUsuario', NULL, 5, NULL, NULL, NULL, NULL),
(6647, 16, 'rawwwwl@gmail.com ', 'Activo', 'Raul ', 'Administrador ', 'AdministradorContenido', 'Todos', NULL, NULL, NULL, NULL, NULL),
(5678, 17, 'sofiiiz@gmail.com ', 'Activo', 'Sofia ', 'Cliente ', 'CLIENTE', NULL, NULL, NULL, NULL, 'Calle 45 #10-30', ' Efectivo'),
(1234, 18, 'estebananote@gmail.com', 'Abierto', 'Esteban', 'Comprador VIP', 'Usuario', NULL, NULL, NULL, NULL, NULL, NULL),
(1234, 19, 'pedrito@gmail', 'Abierto', 'Pedro', 'Comprador estrella', 'Usuario', NULL, NULL, NULL, NULL, NULL, NULL),
(6666, 20, 'ElBeneDictoSHHHH@gmail.com ', 'Oculto', 'Benedicto ', 'Dueña ', 'DUENA', NULL, NULL, 1245, '2/10/2025', NULL, NULL),
(8864, 21, 'pepeeeee@gmail.com ', 'Activo', 'Pepe ', 'Administrador ', 'AdministradorUsuario', NULL, 5, NULL, NULL, NULL, NULL),
(6647, 22, 'rawwwwl@gmail.com ', 'Activo', 'Raul ', 'Administrador ', 'AdministradorContenido', 'Todos', NULL, NULL, NULL, NULL, NULL),
(5678, 23, 'sofiiiz@gmail.com ', 'Activo', 'Sofia ', 'Cliente ', 'CLIENTE', NULL, NULL, NULL, NULL, 'Calle 45 #10-30', ' Efectivo'),
(1234, 24, 'estebananote@gmail.com', 'Abierto', 'Esteban', 'Comprador VIP', 'Usuario', NULL, NULL, NULL, NULL, NULL, NULL),
(1234, 25, 'pedrito@gmail', 'Abierto', 'Pedro', 'Comprador estrella', 'Usuario', NULL, NULL, NULL, NULL, NULL, NULL),
(6666, 26, 'ElBeneDictoSHHHH@gmail.com ', 'Oculto', 'Benedicto ', 'Dueña ', 'DUENA', NULL, NULL, 1245, '2/10/2025', NULL, NULL),
(8864, 27, 'pepeeeee@gmail.com ', 'Activo', 'Pepe ', 'Administrador ', 'AdministradorUsuario', NULL, 5, NULL, NULL, NULL, NULL),
(6647, 28, 'rawwwwl@gmail.com ', 'Activo', 'Raul ', 'Administrador ', 'AdministradorContenido', 'Todos', NULL, NULL, NULL, NULL, NULL),
(5678, 29, 'sofiiiz@gmail.com ', 'Activo', 'Sofia ', 'Cliente ', 'CLIENTE', NULL, NULL, NULL, NULL, 'Calle 45 #10-30', ' Efectivo'),
(1234, 30, 'estebananote@gmail.com', 'Abierto', 'Esteban', 'Comprador VIP', 'Usuario', NULL, NULL, NULL, NULL, NULL, NULL),
(1234, 31, 'pedrito@gmail', 'Abierto', 'Pedro', 'Comprador estrella', 'Usuario', NULL, NULL, NULL, NULL, NULL, NULL),
(6666, 32, 'ElBeneDictoSHHHH@gmail.com ', 'Oculto', 'Benedicto ', 'Dueña ', 'DUENA', NULL, NULL, 1245, '2/10/2025', NULL, NULL),
(8864, 33, 'pepeeeee@gmail.com ', 'Activo', 'Pepe ', 'Administrador ', 'AdministradorUsuario', NULL, 5, NULL, NULL, NULL, NULL),
(6647, 34, 'rawwwwl@gmail.com ', 'Activo', 'Raul ', 'Administrador ', 'AdministradorContenido', 'Todos', NULL, NULL, NULL, NULL, NULL),
(5678, 35, 'sofiiiz@gmail.com ', 'Activo', 'Sofia ', 'Cliente ', 'CLIENTE', NULL, NULL, NULL, NULL, 'Calle 45 #10-30', ' Efectivo'),
(1234, 36, 'estebananote@gmail.com', 'Abierto', 'Esteban', 'Comprador VIP', 'Usuario', NULL, NULL, NULL, NULL, NULL, NULL),
(1234, 37, 'pedrito@gmail', 'Abierto', 'Pedro', 'Comprador estrella', 'Usuario', NULL, NULL, NULL, NULL, NULL, NULL),
(6666, 38, 'ElBeneDictoSHHHH@gmail.com ', 'Oculto', 'Benedicto ', 'Dueña ', 'DUENA', NULL, NULL, 1245, '2/10/2025', NULL, NULL),
(8864, 39, 'pepeeeee@gmail.com ', 'Activo', 'Pepe ', 'Administrador ', 'AdministradorUsuario', NULL, 5, NULL, NULL, NULL, NULL),
(6647, 40, 'rawwwwl@gmail.com ', 'Activo', 'Raul ', 'Administrador ', 'AdministradorContenido', 'Todos', NULL, NULL, NULL, NULL, NULL),
(5678, 41, 'sofiiiz@gmail.com ', 'Activo', 'Sofia ', 'Cliente ', 'CLIENTE', NULL, NULL, NULL, NULL, 'Calle 45 #10-30', ' Efectivo'),
(1234, 42, 'estebananote@gmail.com', 'Abierto', 'Esteban', 'Comprador VIP', 'Usuario', NULL, NULL, NULL, NULL, NULL, NULL),
(1234, 43, 'pedrito@gmail', 'Abierto', 'Pedro', 'Comprador estrella', 'Usuario', NULL, NULL, NULL, NULL, NULL, NULL),
(6666, 44, 'ElBeneDictoSHHHH@gmail.com ', 'Oculto', 'Benedicto ', 'Dueña ', 'DUENA', NULL, NULL, 1245, '2/10/2025', NULL, NULL),
(8864, 45, 'pepeeeee@gmail.com ', 'Activo', 'Pepe ', 'Administrador ', 'AdministradorUsuario', NULL, 5, NULL, NULL, NULL, NULL),
(6647, 46, 'rawwwwl@gmail.com ', 'Activo', 'Raul ', 'Administrador ', 'AdministradorContenido', 'Todos', NULL, NULL, NULL, NULL, NULL),
(5678, 47, 'sofiiiz@gmail.com ', 'Activo', 'Sofia ', 'Cliente ', 'CLIENTE', NULL, NULL, NULL, NULL, 'Calle 45 #10-30', ' Efectivo'),
(1234, 48, 'estebananote@gmail.com', 'Abierto', 'Esteban', 'Comprador VIP', 'Usuario', NULL, NULL, NULL, NULL, NULL, NULL),
(1234, 49, 'pedrito@gmail', 'Abierto', 'Pedro', 'Comprador estrella', 'Usuario', NULL, NULL, NULL, NULL, NULL, NULL),
(6666, 50, 'ElBeneDictoSHHHH@gmail.com ', 'Oculto', 'Benedicto ', 'Dueña ', 'DUENA', NULL, NULL, 1245, '2/10/2025', NULL, NULL),
(8864, 51, 'pepeeeee@gmail.com ', 'Activo', 'Pepe ', 'Administrador ', 'AdministradorUsuario', NULL, 5, NULL, NULL, NULL, NULL),
(6647, 52, 'rawwwwl@gmail.com ', 'Activo', 'Raul ', 'Administrador ', 'AdministradorContenido', 'Todos', NULL, NULL, NULL, NULL, NULL),
(5678, 53, 'sofiiiz@gmail.com ', 'Activo', 'Sofia ', 'Cliente ', 'CLIENTE', NULL, NULL, NULL, NULL, 'Calle 45 #10-30', ' Efectivo'),
(1234, 54, 'estebananote@gmail.com', 'Abierto', 'Esteban', 'Comprador VIP', 'Usuario', NULL, NULL, NULL, NULL, NULL, NULL),
(1234, 55, 'pedrito@gmail', 'Abierto', 'Pedro', 'Comprador estrella', 'Usuario', NULL, NULL, NULL, NULL, NULL, NULL),
(6666, 56, 'ElBeneDictoSHHHH@gmail.com ', 'Oculto', 'Benedicto ', 'Dueña ', 'DUENA', NULL, NULL, 1245, '2/10/2025', NULL, NULL),
(8864, 57, 'pepeeeee@gmail.com ', 'Activo', 'Pepe ', 'Administrador ', 'AdministradorUsuario', NULL, 5, NULL, NULL, NULL, NULL),
(6647, 58, 'rawwwwl@gmail.com ', 'Activo', 'Raul ', 'Administrador ', 'AdministradorContenido', 'Todos', NULL, NULL, NULL, NULL, NULL),
(5678, 59, 'sofiiiz@gmail.com ', 'Activo', 'Sofia ', 'Cliente ', 'CLIENTE', NULL, NULL, NULL, NULL, 'Calle 45 #10-30', ' Efectivo'),
(1234, 60, 'estebananote@gmail.com', 'Abierto', 'Esteban', 'Comprador VIP', 'Usuario', NULL, NULL, NULL, NULL, NULL, NULL),
(1234, 61, 'pedrito@gmail', 'Abierto', 'Pedro', 'Comprador estrella', 'Usuario', NULL, NULL, NULL, NULL, NULL, NULL),
(6666, 62, 'ElBeneDictoSHHHH@gmail.com ', 'Oculto', 'Benedicto ', 'Dueña ', 'DUENA', NULL, NULL, 1245, '2/10/2025', NULL, NULL),
(8864, 63, 'pepeeeee@gmail.com ', 'Activo', 'Pepe ', 'Administrador ', 'AdministradorUsuario', NULL, 5, NULL, NULL, NULL, NULL),
(6647, 64, 'rawwwwl@gmail.com ', 'Activo', 'Raul ', 'Administrador ', 'AdministradorContenido', 'Todos', NULL, NULL, NULL, NULL, NULL),
(5678, 65, 'sofiiiz@gmail.com ', 'Activo', 'Sofia ', 'Cliente ', 'CLIENTE', NULL, NULL, NULL, NULL, 'Calle 45 #10-30', ' Efectivo'),
(1234, 66, 'estebananote@gmail.com', 'Abierto', 'Esteban', 'Comprador VIP', 'Usuario', NULL, NULL, NULL, NULL, NULL, NULL),
(1234, 67, 'pedrito@gmail', 'Abierto', 'Pedro', 'Comprador estrella', 'Usuario', NULL, NULL, NULL, NULL, NULL, NULL),
(6666, 68, 'ElBeneDictoSHHHH@gmail.com ', 'Oculto', 'Benedicto ', 'Dueña ', 'DUENA', NULL, NULL, 1245, '2/10/2025', NULL, NULL),
(8864, 69, 'pepeeeee@gmail.com ', 'Activo', 'Pepe ', 'Administrador ', 'AdministradorUsuario', NULL, 5, NULL, NULL, NULL, NULL),
(6647, 70, 'rawwwwl@gmail.com ', 'Activo', 'Raul ', 'Administrador ', 'AdministradorContenido', 'Todos', NULL, NULL, NULL, NULL, NULL),
(5678, 71, 'sofiiiz@gmail.com ', 'Activo', 'Sofia ', 'Cliente ', 'CLIENTE', NULL, NULL, NULL, NULL, 'Calle 45 #10-30', ' Efectivo'),
(1234, 72, 'estebananote@gmail.com', 'Abierto', 'Esteban', 'Comprador VIP', 'Usuario', NULL, NULL, NULL, NULL, NULL, NULL),
(1234, 73, 'pedrito@gmail', 'Abierto', 'Pedro', 'Comprador estrella', 'Usuario', NULL, NULL, NULL, NULL, NULL, NULL),
(6666, 74, 'ElBeneDictoSHHHH@gmail.com ', 'Oculto', 'Benedicto ', 'Dueña ', 'DUENA', NULL, NULL, 1245, '2/10/2025', NULL, NULL),
(8864, 75, 'pepeeeee@gmail.com ', 'Activo', 'Pepe ', 'Administrador ', 'AdministradorUsuario', NULL, 5, NULL, NULL, NULL, NULL),
(6647, 76, 'rawwwwl@gmail.com ', 'Activo', 'Raul ', 'Administrador ', 'AdministradorContenido', 'Todos', NULL, NULL, NULL, NULL, NULL),
(5678, 77, 'sofiiiz@gmail.com ', 'Activo', 'Sofia ', 'Cliente ', 'CLIENTE', NULL, NULL, NULL, NULL, 'Calle 45 #10-30', ' Efectivo'),
(1234, 78, 'estebananote@gmail.com', 'Abierto', 'Esteban', 'Comprador VIP', 'Usuario', NULL, NULL, NULL, NULL, NULL, NULL),
(1234, 79, 'pedrito@gmail', 'Abierto', 'Pedro', 'Comprador estrella', 'Usuario', NULL, NULL, NULL, NULL, NULL, NULL),
(6666, 80, 'ElBeneDictoSHHHH@gmail.com ', 'Oculto', 'Benedicto ', 'Dueña ', 'DUENA', NULL, NULL, 1245, '2/10/2025', NULL, NULL),
(8864, 81, 'pepeeeee@gmail.com ', 'Activo', 'Pepe ', 'Administrador ', 'AdministradorUsuario', NULL, 5, NULL, NULL, NULL, NULL),
(6647, 82, 'rawwwwl@gmail.com ', 'Activo', 'Raul ', 'Administrador ', 'AdministradorContenido', 'Todos', NULL, NULL, NULL, NULL, NULL),
(5678, 83, 'sofiiiz@gmail.com ', 'Activo', 'Sofia ', 'Cliente ', 'CLIENTE', NULL, NULL, NULL, NULL, 'Calle 45 #10-30', ' Efectivo'),
(1234, 84, 'estebananote@gmail.com', 'Abierto', 'Esteban', 'Comprador VIP', 'Usuario', NULL, NULL, NULL, NULL, NULL, NULL),
(2530, 85, 'juan@', 'Activo', 'Juan', 'Cliente', 'Usuario', NULL, NULL, NULL, NULL, NULL, NULL),
(2530, 86, 'juan@gmail.com', 'Activo', 'Juan', 'Cliente', 'Usuario', NULL, NULL, NULL, NULL, NULL, NULL);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `carrito`
--
ALTER TABLE `carrito`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `categoria`
--
ALTER TABLE `categoria`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `compra`
--
ALTER TABLE `compra`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `desarrollador_producto`
--
ALTER TABLE `desarrollador_producto`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `fabrica`
--
ALTER TABLE `fabrica`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `linea_carrito`
--
ALTER TABLE `linea_carrito`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `linea_compra`
--
ALTER TABLE `linea_compra`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `producto`
--
ALTER TABLE `producto`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_producto_categoria` (`id_categoria`);

--
-- Indices de la tabla `trabajador esclavizado`
--
ALTER TABLE `trabajador esclavizado`
  ADD PRIMARY KEY (`id`,`edad`);

--
-- Indices de la tabla `usuario`
--
ALTER TABLE `usuario`
  ADD PRIMARY KEY (`id`,`password_hash`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `carrito`
--
ALTER TABLE `carrito`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT de la tabla `categoria`
--
ALTER TABLE `categoria`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `compra`
--
ALTER TABLE `compra`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT de la tabla `desarrollador_producto`
--
ALTER TABLE `desarrollador_producto`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT de la tabla `fabrica`
--
ALTER TABLE `fabrica`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT de la tabla `linea_carrito`
--
ALTER TABLE `linea_carrito`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `linea_compra`
--
ALTER TABLE `linea_compra`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de la tabla `producto`
--
ALTER TABLE `producto`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `trabajador esclavizado`
--
ALTER TABLE `trabajador esclavizado`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `usuario`
--
ALTER TABLE `usuario`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=87;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `producto`
--
ALTER TABLE `producto`
  ADD CONSTRAINT `fk_producto_categoria` FOREIGN KEY (`id_categoria`) REFERENCES `categoria` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
