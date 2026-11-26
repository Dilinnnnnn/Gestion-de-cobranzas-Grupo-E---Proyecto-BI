-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1:3306
-- Tiempo de generación: 24-11-2026 a las 19:08:51
-- Versión del servidor: 11.8.9-MariaDB-log
-- Versión de PHP: 7.2.34

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `u898049063_abmlaw_db`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `AuditoriaSistema`
--

CREATE TABLE `AuditoriaSistema` (
  `id_log` int(11) NOT NULL,
  `id_usuario` int(11) DEFAULT NULL,
  `accion` varchar(50) NOT NULL,
  `tabla_afectada` varchar(50) NOT NULL,
  `id_registro` int(11) DEFAULT NULL,
  `descripcion` text DEFAULT NULL,
  `fecha` datetime NOT NULL DEFAULT current_timestamp(),
  `ip` varchar(45) DEFAULT NULL,
  `user_agent` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `AuditoriaSistema`
--

INSERT INTO `AuditoriaSistema` (`id_log`, `id_usuario`, `accion`, `tabla_afectada`, `id_registro`, `descripcion`, `fecha`, `ip`, `user_agent`) VALUES
(1, 1, 'LOGIN', 'Usuario', 1, 'Inicio de sesión exitoso', '2026-11-12 21:27:56', '190.96.108.62', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36'),
(2, 1, 'LOGIN', 'Usuario', 1, 'Inicio de sesión exitoso', '2026-11-12 23:46:23', '186.65.38.56', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Mobile Safari/537.36'),
(3, 1, 'LOGIN', 'Usuario', 1, 'Inicio de sesión exitoso', '2026-11-12 23:54:31', '2803:4180:301:3d52:3058:33fb:1590:893b', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36'),
(4, 1, 'LOGIN', 'Usuario', 1, 'Inicio de sesión exitoso', '2026-11-12 23:54:42', '2800:bf0:458b:b364:2982:dc8:cbde:6845', 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_7 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/27.2 Mobile/15E148 Safari/604.1'),
(5, 1, 'CREAR', 'Empresa', 1, 'Empresa creada: TECNOSOLUCIONES DEL ECUADOR S.A.', '2026-11-12 23:59:15', '2803:4180:301:3d52:3058:33fb:1590:893b', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36'),
(6, 1, 'CREAR', 'Cliente', 1, 'Cliente creado: Andrés Alejandro Morales Ruiz', '2026-11-13 00:00:43', '2803:4180:301:3d52:3058:33fb:1590:893b', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36'),
(7, 1, 'CREAR', 'Cliente', 2, 'Cliente creado: Daniela Fernanda Castro López', '2026-11-13 00:01:13', '2803:4180:301:3d52:3058:33fb:1590:893b', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36'),
(8, 1, 'CREAR', 'Cliente', 3, 'Cliente creado: Miguel Ángel Sánchez Vera', '2026-11-13 00:01:25', '2803:4180:301:3d52:3058:33fb:1590:893b', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36'),
(9, 1, 'CREAR', 'Cliente', 4, 'Cliente creado: Valeria Nicole Torres Gómez', '2026-11-13 00:01:37', '2803:4180:301:3d52:3058:33fb:1590:893b', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36'),
(10, 1, 'CREAR', 'Cliente', 5, 'Cliente creado: Sebastián David Herrera Cruz', '2026-11-13 00:01:45', '2803:4180:301:3d52:3058:33fb:1590:893b', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36'),
(11, 1, 'CREAR', 'Cliente', 6, 'Cliente creado: Camila Alejandra Flores Paz', '2026-11-13 00:01:57', '2803:4180:301:3d52:3058:33fb:1590:893b', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36'),
(12, 1, 'CREAR', 'Cliente', 7, 'Cliente creado: Mateo Alejandro Vargas León', '2026-11-13 00:02:05', '2803:4180:301:3d52:3058:33fb:1590:893b', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36'),
(13, 1, 'CREAR', 'Cliente', 8, 'Cliente creado: Gabriela Belén Cárdenas Ruiz', '2026-11-13 00:02:16', '2803:4180:301:3d52:3058:33fb:1590:893b', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36'),
(14, 1, 'CREAR', 'Cliente', 9, 'Cliente creado: Diego Fernando Paredes Silva', '2026-11-13 00:02:25', '2803:4180:301:3d52:3058:33fb:1590:893b', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36'),
(15, 1, 'CREAR', 'Cliente', 10, 'Cliente creado: Sofía Valentina Romero Díaz', '2026-11-13 00:02:38', '2803:4180:301:3d52:3058:33fb:1590:893b', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36'),
(16, 1, 'CREAR', 'Empresa', 2, 'Empresa creada: SERVICIOS DIGITALES QUITO S.A.S.', '2026-11-13 00:13:40', '2803:4180:301:3d52:3058:33fb:1590:893b', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36'),
(17, 1, 'CREAR', 'Cliente', 11, 'Cliente creado: Luis Eduardo Benítez Mora', '2026-11-13 00:14:26', '2803:4180:301:3d52:3058:33fb:1590:893b', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36'),
(18, 1, 'LOGIN', 'Usuario', 1, 'Inicio de sesión exitoso', '2026-11-13 01:54:00', '2800:bf0:1c7:194:d0c0:e30a:252b:b28a', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36 Edg/157.0.0.0'),
(19, 1, 'CREAR', 'Honorario', 1, 'Honorario creado: $56', '2026-11-13 01:57:54', '2800:bf0:1c7:194:d0c0:e30a:252b:b28a', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36 Edg/157.0.0.0'),
(20, 1, 'PAPELERA', 'Honorario', 1, 'Registro movido a papelera', '2026-11-13 01:58:07', '2800:bf0:1c7:194:d0c0:e30a:252b:b28a', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36 Edg/157.0.0.0'),
(21, 1, 'LOGIN', 'Usuario', 1, 'Inicio de sesión exitoso', '2026-11-13 02:41:31', '2800:440:9807:9a00:acf8:40b1:9c2d:1930', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36 Edg/157.0.0.0'),
(22, 1, 'LOGIN', 'Usuario', 1, 'Inicio de sesión exitoso', '2026-11-13 02:44:16', '2800:bf0:4588:70ff:44e3:f07e:2c53:36a3', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36'),
(23, 1, 'LOGIN', 'Usuario', 1, 'Inicio de sesión exitoso', '2026-11-13 02:51:52', '2803:4180:301:3d52:12c1:3170:8276:29eb', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36'),
(24, 1, 'LOGIN', 'Usuario', 1, 'Inicio de sesión exitoso', '2026-11-13 02:58:40', '2803:4180:301:3d52:12c1:3170:8276:29eb', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36'),
(25, 1, 'LOGOUT', 'Usuario', 1, 'Cierre de sesión', '2026-11-13 03:01:46', '2800:440:9807:9a00:acf8:40b1:9c2d:1930', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36 Edg/157.0.0.0'),
(26, 1, 'LOGIN', 'Usuario', 1, 'Inicio de sesión exitoso', '2026-11-13 03:01:48', '2800:440:9807:9a00:acf8:40b1:9c2d:1930', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36 Edg/157.0.0.0'),
(27, 1, 'LOGIN', 'Usuario', 1, 'Inicio de sesión exitoso', '2026-11-13 12:30:34', '190.96.108.33', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36 Edg/157.0.0.0'),
(28, 1, 'PAGO', 'Honorario', 28, 'Pago de $115 registrado. Nuevo saldo: $0', '2026-11-13 12:40:24', '190.96.108.33', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36 Edg/157.0.0.0'),
(29, 1, 'ELIMINAR_DEFINITIVO', 'Honorario', 28, 'Registro eliminado definitivamente', '2026-11-13 12:40:33', '190.96.108.33', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36 Edg/157.0.0.0'),
(30, 1, 'LOGIN', 'Usuario', 1, 'Inicio de sesión exitoso', '2026-11-21 22:33:12', '2800:bf0:4588:70ff:8d9f:44df:95b6:98cd', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `Cliente`
--

CREATE TABLE `Cliente` (
  `id_cliente` int(11) NOT NULL,
  `cedula` varchar(10) NOT NULL,
  `nombres` varchar(150) NOT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `direccion` varchar(200) DEFAULT NULL,
  `email` varchar(120) DEFAULT NULL,
  `id_empresa` int(11) NOT NULL,
  `creado_por` int(11) DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL,
  `deleted_by` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `Cliente`
--

INSERT INTO `Cliente` (`id_cliente`, `cedula`, `nombres`, `telefono`, `direccion`, `email`, `id_empresa`, `creado_por`, `deleted_at`, `deleted_by`) VALUES
(1, 'T000000001', 'CLIENTE DEMO 001', NULL, 'DATO SINTETICO', NULL, 1, 1, NULL, NULL),
(2, 'T000000002', 'CLIENTE DEMO 002', NULL, 'DATO SINTETICO', NULL, 1, 1, NULL, NULL),
(3, 'T000000003', 'CLIENTE DEMO 003', NULL, 'DATO SINTETICO', NULL, 1, 1, NULL, NULL),
(4, 'T000000004', 'CLIENTE DEMO 004', NULL, 'DATO SINTETICO', NULL, 1, 1, NULL, NULL),
(5, 'T000000005', 'CLIENTE DEMO 005', NULL, 'DATO SINTETICO', NULL, 1, 1, NULL, NULL),
(6, 'T000000006', 'CLIENTE DEMO 006', NULL, 'DATO SINTETICO', NULL, 1, 1, NULL, NULL),
(7, 'T000000007', 'CLIENTE DEMO 007', NULL, 'DATO SINTETICO', NULL, 1, 1, NULL, NULL),
(8, 'T000000008', 'CLIENTE DEMO 008', NULL, 'DATO SINTETICO', NULL, 1, 1, NULL, NULL),
(9, 'T000000009', 'CLIENTE DEMO 009', NULL, 'DATO SINTETICO', NULL, 1, 1, NULL, NULL),
(10, 'T000000010', 'CLIENTE DEMO 010', NULL, 'DATO SINTETICO', NULL, 1, 1, NULL, NULL),
(11, 'T000000011', 'CLIENTE DEMO 011', NULL, 'DATO SINTETICO', NULL, 1, 1, NULL, NULL),
(12, 'T000000012', 'CLIENTE DEMO 012', NULL, 'DATO SINTETICO', NULL, 1, 1, NULL, NULL),
(13, 'T000000013', 'CLIENTE DEMO 013', NULL, 'DATO SINTETICO', NULL, 1, 1, NULL, NULL),
(14, 'T000000014', 'CLIENTE DEMO 014', NULL, 'DATO SINTETICO', NULL, 2, 1, NULL, NULL),
(15, 'T000000015', 'CLIENTE DEMO 015', NULL, 'DATO SINTETICO', NULL, 2, 1, NULL, NULL),
(16, 'T000000016', 'CLIENTE DEMO 016', NULL, 'DATO SINTETICO', NULL, 2, 1, NULL, NULL),
(17, 'T000000017', 'CLIENTE DEMO 017', NULL, 'DATO SINTETICO', NULL, 2, 1, NULL, NULL),
(18, 'T000000018', 'CLIENTE DEMO 018', NULL, 'DATO SINTETICO', NULL, 2, 1, NULL, NULL),
(19, 'T000000019', 'CLIENTE DEMO 019', NULL, 'DATO SINTETICO', NULL, 2, 1, NULL, NULL),
(20, 'T000000020', 'CLIENTE DEMO 020', NULL, 'DATO SINTETICO', NULL, 2, 1, NULL, NULL),
(21, 'T000000021', 'CLIENTE DEMO 021', NULL, 'DATO SINTETICO', NULL, 2, 1, NULL, NULL),
(22, 'T000000022', 'CLIENTE DEMO 022', NULL, 'DATO SINTETICO', NULL, 2, 1, NULL, NULL),
(23, 'T000000023', 'CLIENTE DEMO 023', NULL, 'DATO SINTETICO', NULL, 2, 1, NULL, NULL),
(24, 'T000000024', 'CLIENTE DEMO 024', NULL, 'DATO SINTETICO', NULL, 2, 1, NULL, NULL),
(25, 'T000000025', 'CLIENTE DEMO 025', NULL, 'DATO SINTETICO', NULL, 2, 1, NULL, NULL),
(26, 'T000000026', 'CLIENTE DEMO 026', NULL, 'DATO SINTETICO', NULL, 2, 1, NULL, NULL),
(27, 'T000000027', 'CLIENTE DEMO 027', NULL, 'DATO SINTETICO', NULL, 3, 1, NULL, NULL),
(28, 'T000000028', 'CLIENTE DEMO 028', NULL, 'DATO SINTETICO', NULL, 3, 1, NULL, NULL),
(29, 'T000000029', 'CLIENTE DEMO 029', NULL, 'DATO SINTETICO', NULL, 3, 1, NULL, NULL),
(30, 'T000000030', 'CLIENTE DEMO 030', NULL, 'DATO SINTETICO', NULL, 3, 1, NULL, NULL),
(31, 'T000000031', 'CLIENTE DEMO 031', NULL, 'DATO SINTETICO', NULL, 3, 1, NULL, NULL),
(32, 'T000000032', 'CLIENTE DEMO 032', NULL, 'DATO SINTETICO', NULL, 3, 1, NULL, NULL),
(33, 'T000000033', 'CLIENTE DEMO 033', NULL, 'DATO SINTETICO', NULL, 3, 1, NULL, NULL),
(34, 'T000000034', 'CLIENTE DEMO 034', NULL, 'DATO SINTETICO', NULL, 3, 1, NULL, NULL),
(35, 'T000000035', 'CLIENTE DEMO 035', NULL, 'DATO SINTETICO', NULL, 3, 1, NULL, NULL),
(36, 'T000000036', 'CLIENTE DEMO 036', NULL, 'DATO SINTETICO', NULL, 3, 1, NULL, NULL),
(37, 'T000000037', 'CLIENTE DEMO 037', NULL, 'DATO SINTETICO', NULL, 3, 1, NULL, NULL),
(38, 'T000000038', 'CLIENTE DEMO 038', NULL, 'DATO SINTETICO', NULL, 3, 1, NULL, NULL),
(39, 'T000000039', 'CLIENTE DEMO 039', NULL, 'DATO SINTETICO', NULL, 4, 1, NULL, NULL),
(40, 'T000000040', 'CLIENTE DEMO 040', NULL, 'DATO SINTETICO', NULL, 4, 1, NULL, NULL),
(41, 'T000000041', 'CLIENTE DEMO 041', NULL, 'DATO SINTETICO', NULL, 4, 1, NULL, NULL),
(42, 'T000000042', 'CLIENTE DEMO 042', NULL, 'DATO SINTETICO', NULL, 4, 1, NULL, NULL),
(43, 'T000000043', 'CLIENTE DEMO 043', NULL, 'DATO SINTETICO', NULL, 4, 1, NULL, NULL),
(44, 'T000000044', 'CLIENTE DEMO 044', NULL, 'DATO SINTETICO', NULL, 4, 1, NULL, NULL),
(45, 'T000000045', 'CLIENTE DEMO 045', NULL, 'DATO SINTETICO', NULL, 4, 1, NULL, NULL),
(46, 'T000000046', 'CLIENTE DEMO 046', NULL, 'DATO SINTETICO', NULL, 4, 1, NULL, NULL),
(47, 'T000000047', 'CLIENTE DEMO 047', NULL, 'DATO SINTETICO', NULL, 4, 1, NULL, NULL),
(48, 'T000000048', 'CLIENTE DEMO 048', NULL, 'DATO SINTETICO', NULL, 4, 1, NULL, NULL),
(49, 'T000000049', 'CLIENTE DEMO 049', NULL, 'DATO SINTETICO', NULL, 4, 1, NULL, NULL),
(50, 'T000000050', 'CLIENTE DEMO 050', NULL, 'DATO SINTETICO', NULL, 4, 1, NULL, NULL),
(51, 'T000000051', 'CLIENTE DEMO 051', NULL, 'DATO SINTETICO', NULL, 3, NULL, NULL, NULL),
(52, 'T000000052', 'CLIENTE DEMO 052', NULL, 'DATO SINTETICO', NULL, 3, NULL, NULL, NULL),
(53, 'T000000053', 'CLIENTE DEMO 053', NULL, 'DATO SINTETICO', NULL, 3, NULL, NULL, NULL),
(54, 'T000000054', 'CLIENTE DEMO 054', NULL, 'DATO SINTETICO', NULL, 3, NULL, NULL, NULL),
(55, 'T000000055', 'CLIENTE DEMO 055', NULL, 'DATO SINTETICO', NULL, 3, NULL, NULL, NULL),
(56, 'T000000056', 'CLIENTE DEMO 056', NULL, 'DATO SINTETICO', NULL, 3, NULL, NULL, NULL),
(57, 'T000000057', 'CLIENTE DEMO 057', NULL, 'DATO SINTETICO', NULL, 3, NULL, NULL, NULL),
(58, 'T000000058', 'CLIENTE DEMO 058', NULL, 'DATO SINTETICO', NULL, 3, NULL, NULL, NULL),
(59, 'T000000059', 'CLIENTE DEMO 059', NULL, 'DATO SINTETICO', NULL, 3, NULL, NULL, NULL),
(60, 'T000000060', 'CLIENTE DEMO 060', NULL, 'DATO SINTETICO', NULL, 3, NULL, NULL, NULL),
(61, 'T000000061', 'CLIENTE DEMO 061', NULL, 'DATO SINTETICO', NULL, 4, NULL, NULL, NULL),
(62, 'T000000062', 'CLIENTE DEMO 062', NULL, 'DATO SINTETICO', NULL, 4, NULL, NULL, NULL),
(63, 'T000000063', 'CLIENTE DEMO 063', NULL, 'DATO SINTETICO', NULL, 4, NULL, NULL, NULL),
(64, 'T000000064', 'CLIENTE DEMO 064', NULL, 'DATO SINTETICO', NULL, 4, NULL, NULL, NULL),
(65, 'T000000065', 'CLIENTE DEMO 065', NULL, 'DATO SINTETICO', NULL, 4, NULL, NULL, NULL),
(66, 'T000000066', 'CLIENTE DEMO 066', NULL, 'DATO SINTETICO', NULL, 4, NULL, NULL, NULL),
(67, 'T000000067', 'CLIENTE DEMO 067', NULL, 'DATO SINTETICO', NULL, 4, NULL, NULL, NULL),
(68, 'T000000068', 'CLIENTE DEMO 068', NULL, 'DATO SINTETICO', NULL, 4, NULL, NULL, NULL),
(69, 'T000000069', 'CLIENTE DEMO 069', NULL, 'DATO SINTETICO', NULL, 4, NULL, NULL, NULL),
(70, 'T000000070', 'CLIENTE DEMO 070', NULL, 'DATO SINTETICO', NULL, 4, NULL, NULL, NULL),
(71, 'T000000071', 'CLIENTE DEMO 071', NULL, 'DATO SINTETICO', NULL, 4, NULL, NULL, NULL),
(72, 'T000000072', 'CLIENTE DEMO 072', NULL, 'DATO SINTETICO', NULL, 4, NULL, NULL, NULL),
(73, 'T000000073', 'CLIENTE DEMO 073', NULL, 'DATO SINTETICO', NULL, 4, NULL, NULL, NULL),
(74, 'T000000074', 'CLIENTE DEMO 074', NULL, 'DATO SINTETICO', NULL, 4, NULL, NULL, NULL),
(75, 'T000000075', 'CLIENTE DEMO 075', NULL, 'DATO SINTETICO', NULL, 4, NULL, NULL, NULL),
(76, 'T000000076', 'CLIENTE DEMO 076', NULL, 'DATO SINTETICO', NULL, 4, NULL, NULL, NULL),
(77, 'T000000077', 'CLIENTE DEMO 077', NULL, 'DATO SINTETICO', NULL, 4, NULL, NULL, NULL),
(78, 'T000000078', 'CLIENTE DEMO 078', NULL, 'DATO SINTETICO', NULL, 4, NULL, NULL, NULL),
(79, 'T000000079', 'CLIENTE DEMO 079', NULL, 'DATO SINTETICO', NULL, 4, NULL, NULL, NULL),
(80, 'T000000080', 'CLIENTE DEMO 080', NULL, 'DATO SINTETICO', NULL, 4, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `correo`
--

CREATE TABLE `correo` (
  `id_correo` int(11) NOT NULL,
  `fecha` datetime NOT NULL,
  `emisor` varchar(150) NOT NULL,
  `receptor` varchar(150) NOT NULL,
  `id_cliente` int(11) NOT NULL,
  `id_documento` int(11) DEFAULT NULL,
  `creado_por` int(11) DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL,
  `deleted_by` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `correo`
--

INSERT INTO `correo` (`id_correo`, `fecha`, `emisor`, `receptor`, `id_cliente`, `id_documento`, `creado_por`, `deleted_at`, `deleted_by`) VALUES
(1, '2026-04-07 09:00:00', 'cobranza@example.invalid', 'cliente2@example.invalid', 2, NULL, NULL, NULL, NULL),
(2, '2026-11-01 09:00:00', 'cobranza@example.invalid', 'cliente3@example.invalid', 3, NULL, NULL, NULL, NULL),
(3, '2026-04-27 09:00:00', 'cobranza@example.invalid', 'cliente5@example.invalid', 5, NULL, NULL, NULL, NULL),
(4, '2026-06-12 09:00:00', 'cobranza@example.invalid', 'cliente6@example.invalid', 6, NULL, NULL, NULL, NULL),
(5, '2026-10-22 09:00:00', 'cobranza@example.invalid', 'cliente8@example.invalid', 8, NULL, NULL, NULL, NULL),
(6, '2026-09-06 09:00:00', 'cobranza@example.invalid', 'cliente9@example.invalid', 9, NULL, NULL, NULL, NULL),
(7, '2026-04-08 09:00:00', 'cobranza@example.invalid', 'cliente11@example.invalid', 11, NULL, NULL, NULL, NULL),
(8, '2026-09-04 09:00:00', 'cobranza@example.invalid', 'cliente12@example.invalid', 12, NULL, NULL, NULL, NULL),
(9, '2026-05-02 09:00:00', 'cobranza@example.invalid', 'cliente14@example.invalid', 14, NULL, NULL, NULL, NULL),
(10, '2026-06-29 09:00:00', 'cobranza@example.invalid', 'cliente15@example.invalid', 15, NULL, NULL, NULL, NULL),
(11, '2025-12-23 09:00:00', 'cobranza@example.invalid', 'cliente17@example.invalid', 17, NULL, NULL, NULL, NULL),
(12, '2026-05-22 09:00:00', 'cobranza@example.invalid', 'cliente18@example.invalid', 18, NULL, NULL, NULL, NULL),
(13, '2026-06-25 09:00:00', 'cobranza@example.invalid', 'cliente20@example.invalid', 20, NULL, NULL, NULL, NULL),
(14, '2026-06-16 09:00:00', 'cobranza@example.invalid', 'cliente21@example.invalid', 21, NULL, NULL, NULL, NULL),
(15, '2026-01-01 09:00:00', 'cobranza@example.invalid', 'cliente23@example.invalid', 23, NULL, NULL, NULL, NULL),
(16, '2026-02-19 09:00:00', 'cobranza@example.invalid', 'cliente24@example.invalid', 24, NULL, NULL, NULL, NULL),
(17, '2026-06-08 09:00:00', 'cobranza@example.invalid', 'cliente26@example.invalid', 26, NULL, NULL, NULL, NULL),
(18, '2026-01-23 09:00:00', 'cobranza@example.invalid', 'cliente27@example.invalid', 27, NULL, NULL, NULL, NULL),
(19, '2026-09-25 09:00:00', 'cobranza@example.invalid', 'cliente29@example.invalid', 29, NULL, NULL, NULL, NULL),
(20, '2026-03-18 09:00:00', 'cobranza@example.invalid', 'cliente30@example.invalid', 30, NULL, NULL, NULL, NULL),
(21, '2026-01-14 09:00:00', 'cobranza@example.invalid', 'cliente32@example.invalid', 32, NULL, NULL, NULL, NULL),
(22, '2026-03-02 09:00:00', 'cobranza@example.invalid', 'cliente33@example.invalid', 33, NULL, NULL, NULL, NULL),
(23, '2026-07-02 09:00:00', 'cobranza@example.invalid', 'cliente35@example.invalid', 35, NULL, NULL, NULL, NULL),
(24, '2026-03-03 09:00:00', 'cobranza@example.invalid', 'cliente36@example.invalid', 36, NULL, NULL, NULL, NULL),
(25, '2026-08-27 09:00:00', 'cobranza@example.invalid', 'cliente38@example.invalid', 38, NULL, NULL, NULL, NULL),
(26, '2026-09-23 09:00:00', 'cobranza@example.invalid', 'cliente39@example.invalid', 39, NULL, NULL, NULL, NULL),
(27, '2026-05-21 09:00:00', 'cobranza@example.invalid', 'cliente41@example.invalid', 41, NULL, NULL, NULL, NULL),
(28, '2026-03-28 09:00:00', 'cobranza@example.invalid', 'cliente42@example.invalid', 42, NULL, NULL, NULL, NULL),
(29, '2026-06-17 09:00:00', 'cobranza@example.invalid', 'cliente44@example.invalid', 44, NULL, NULL, NULL, NULL),
(30, '2026-10-22 09:00:00', 'cobranza@example.invalid', 'cliente45@example.invalid', 45, NULL, NULL, NULL, NULL),
(31, '2026-04-06 09:00:00', 'cobranza@example.invalid', 'cliente47@example.invalid', 47, NULL, NULL, NULL, NULL),
(32, '2026-05-08 09:00:00', 'cobranza@example.invalid', 'cliente48@example.invalid', 48, NULL, NULL, NULL, NULL),
(33, '2026-03-11 09:00:00', 'cobranza@example.invalid', 'cliente50@example.invalid', 50, NULL, NULL, NULL, NULL),
(34, '2026-09-25 09:00:00', 'cobranza@example.invalid', 'cliente51@example.invalid', 51, NULL, NULL, NULL, NULL),
(35, '2026-09-02 09:00:00', 'cobranza@example.invalid', 'cliente53@example.invalid', 53, NULL, NULL, NULL, NULL),
(36, '2026-10-18 09:00:00', 'cobranza@example.invalid', 'cliente54@example.invalid', 54, NULL, NULL, NULL, NULL),
(37, '2026-02-12 09:00:00', 'cobranza@example.invalid', 'cliente56@example.invalid', 56, NULL, NULL, NULL, NULL),
(38, '2025-12-24 09:00:00', 'cobranza@example.invalid', 'cliente57@example.invalid', 57, NULL, NULL, NULL, NULL),
(39, '2026-06-02 09:00:00', 'cobranza@example.invalid', 'cliente59@example.invalid', 59, NULL, NULL, NULL, NULL),
(40, '2026-11-03 09:00:00', 'cobranza@example.invalid', 'cliente60@example.invalid', 60, NULL, NULL, NULL, NULL),
(41, '2026-09-23 09:00:00', 'cobranza@example.invalid', 'cliente62@example.invalid', 62, NULL, NULL, NULL, NULL),
(42, '2026-02-23 09:00:00', 'cobranza@example.invalid', 'cliente63@example.invalid', 63, NULL, NULL, NULL, NULL),
(43, '2026-08-23 09:00:00', 'cobranza@example.invalid', 'cliente65@example.invalid', 65, NULL, NULL, NULL, NULL),
(44, '2026-06-15 09:00:00', 'cobranza@example.invalid', 'cliente66@example.invalid', 66, NULL, NULL, NULL, NULL),
(45, '2026-10-29 09:00:00', 'cobranza@example.invalid', 'cliente68@example.invalid', 68, NULL, NULL, NULL, NULL),
(46, '2026-06-20 09:00:00', 'cobranza@example.invalid', 'cliente69@example.invalid', 69, NULL, NULL, NULL, NULL),
(47, '2026-03-07 09:00:00', 'cobranza@example.invalid', 'cliente71@example.invalid', 71, NULL, NULL, NULL, NULL),
(48, '2025-12-27 09:00:00', 'cobranza@example.invalid', 'cliente72@example.invalid', 72, NULL, NULL, NULL, NULL),
(49, '2026-07-09 09:00:00', 'cobranza@example.invalid', 'cliente74@example.invalid', 74, NULL, NULL, NULL, NULL),
(50, '2026-07-09 09:00:00', 'cobranza@example.invalid', 'cliente75@example.invalid', 75, NULL, NULL, NULL, NULL),
(51, '2026-07-06 09:00:00', 'cobranza@example.invalid', 'cliente77@example.invalid', 77, NULL, NULL, NULL, NULL),
(52, '2026-04-11 09:00:00', 'cobranza@example.invalid', 'cliente78@example.invalid', 78, NULL, NULL, NULL, NULL),
(53, '2026-05-04 09:00:00', 'cobranza@example.invalid', 'cliente80@example.invalid', 80, NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `Documento`
--

CREATE TABLE `Documento` (
  `id_documento` int(11) NOT NULL,
  `tipo_documento` enum('EXPEDIENTE','ANEXO','PAGO','CORREO','OTRO') NOT NULL,
  `ruta_archivo` varchar(255) NOT NULL,
  `nombre_original` varchar(255) NOT NULL,
  `mime_type` varchar(100) NOT NULL,
  `peso` int(11) DEFAULT NULL,
  `fecha_subida` datetime NOT NULL,
  `descripcion` text DEFAULT NULL,
  `id_cliente` int(11) NOT NULL,
  `creado_por` int(11) DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL,
  `deleted_by` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `Empresa`
--

CREATE TABLE `Empresa` (
  `id_empresa` int(11) NOT NULL,
  `nombre` varchar(150) NOT NULL,
  `ruc` varchar(13) NOT NULL,
  `direccion` varchar(200) DEFAULT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `creado_por` int(11) DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL,
  `deleted_by` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `Empresa`
--

INSERT INTO `Empresa` (`id_empresa`, `nombre`, `ruc`, `direccion`, `telefono`, `creado_por`, `deleted_at`, `deleted_by`) VALUES
(1, 'EMPRESA DEMO 1', 'DEMO000000001', 'ENTORNO SINTETICO', 'NO APLICA', NULL, NULL, NULL),
(2, 'EMPRESA DEMO 2', 'DEMO000000002', 'ENTORNO SINTETICO', 'NO APLICA', NULL, NULL, NULL),
(3, 'EMPRESA DEMO 3', 'DEMO000000003', 'ENTORNO SINTETICO', 'NO APLICA', NULL, NULL, NULL),
(4, 'EMPRESA DEMO 4', 'DEMO000000004', 'ENTORNO SINTETICO', 'NO APLICA', NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `Honorario`
--

CREATE TABLE `Honorario` (
  `id_honorario` int(11) NOT NULL,
  `monto_total` decimal(10,2) NOT NULL,
  `saldo` decimal(10,2) NOT NULL,
  `fecha_inicio` date NOT NULL,
  `fecha_vencimiento` date DEFAULT NULL,
  `estado` varchar(30) DEFAULT NULL,
  `id_cliente` int(11) NOT NULL,
  `creado_por` int(11) DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL,
  `deleted_by` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `Honorario`
--

INSERT INTO `Honorario` (`id_honorario`, `monto_total`, `saldo`, `fecha_inicio`, `fecha_vencimiento`, `estado`, `id_cliente`, `creado_por`, `deleted_at`, `deleted_by`) VALUES
(1, 300.00, 300.00, '2026-04-25', '2026-06-24', 'Pendiente', 1, NULL, NULL, NULL),
(2, 975.00, 0.00, '2026-09-07', '2026-11-06', 'Pagado', 1, NULL, NULL, NULL),
(3, 750.00, 375.00, '2026-03-28', '2026-04-27', 'Parcial', 2, NULL, NULL, NULL),
(4, 250.00, 0.00, '2026-08-10', '2026-10-09', 'Pagado', 2, NULL, NULL, NULL),
(5, 1275.00, 637.50, '2026-04-04', '2026-06-03', 'Parcial', 3, NULL, NULL, NULL),
(6, 1050.00, 840.00, '2026-10-22', '2026-12-21', 'Parcial', 3, NULL, NULL, NULL),
(7, 900.00, 900.00, '2026-09-06', '2026-10-06', 'Pendiente', 4, NULL, NULL, NULL),
(8, 1475.00, 1106.25, '2026-05-12', '2026-06-26', 'Parcial', 4, NULL, NULL, NULL),
(9, 1475.00, 737.50, '2026-04-17', '2026-05-17', 'Parcial', 5, NULL, NULL, NULL),
(10, 650.00, 487.50, '2025-12-09', '2026-02-07', 'Parcial', 5, NULL, NULL, NULL),
(11, 875.00, 437.50, '2026-09-29', '2026-11-13', 'Parcial', 6, NULL, NULL, NULL),
(12, 1725.00, 862.50, '2026-06-02', '2026-08-01', 'Parcial', 6, NULL, NULL, NULL),
(13, 1075.00, 537.50, '2026-05-23', '2026-06-22', 'Parcial', 7, NULL, NULL, NULL),
(14, 525.00, 525.00, '2026-04-15', '2026-05-30', 'Pendiente', 7, NULL, NULL, NULL),
(15, 1775.00, 1331.25, '2026-10-12', '2026-12-11', 'Parcial', 8, NULL, NULL, NULL),
(16, 1000.00, 0.00, '2026-03-12', '2026-04-26', 'Pagado', 8, NULL, NULL, NULL),
(17, 975.00, 731.25, '2026-09-17', '2026-11-16', 'Parcial', 9, NULL, NULL, NULL),
(18, 250.00, 0.00, '2026-08-27', '2026-10-11', 'Pagado', 9, NULL, NULL, NULL),
(19, 650.00, 650.00, '2026-01-19', '2026-03-05', 'Pendiente', 10, NULL, NULL, NULL),
(20, 1450.00, 1087.50, '2025-12-18', '2026-02-01', 'Parcial', 10, NULL, NULL, NULL),
(21, 1725.00, 1725.00, '2026-03-29', '2026-05-13', 'Pendiente', 11, NULL, NULL, NULL),
(22, 725.00, 543.75, '2026-01-18', '2026-03-19', 'Parcial', 11, NULL, NULL, NULL),
(23, 175.00, 87.50, '2026-09-25', '2026-11-24', 'Parcial', 12, NULL, NULL, NULL),
(24, 1100.00, 550.00, '2026-08-25', '2026-09-24', 'Parcial', 12, NULL, NULL, NULL),
(25, 300.00, 300.00, '2026-02-20', '2026-03-22', 'Pendiente', 13, NULL, NULL, NULL),
(26, 1425.00, 1068.75, '2025-12-24', '2026-02-22', 'Parcial', 13, NULL, NULL, NULL),
(27, 1000.00, 0.00, '2026-04-22', '2026-06-21', 'Pagado', 14, NULL, NULL, NULL),
(28, 1100.00, 0.00, '2026-07-21', '2026-09-19', 'Pagado', 14, NULL, NULL, NULL),
(29, 225.00, 0.00, '2026-01-25', '2026-02-24', 'Pagado', 15, NULL, NULL, NULL),
(30, 1575.00, 0.00, '2026-06-19', '2026-08-18', 'Pagado', 15, NULL, NULL, NULL),
(31, 1475.00, 1475.00, '2026-10-02', '2026-11-01', 'Pendiente', 16, NULL, NULL, NULL),
(32, 675.00, 506.25, '2026-01-08', '2026-02-07', 'Parcial', 16, NULL, NULL, NULL),
(33, 1600.00, 1200.00, '2025-12-13', '2026-01-27', 'Parcial', 17, NULL, NULL, NULL),
(34, 425.00, 255.00, '2026-10-17', '2026-11-16', 'Parcial', 17, NULL, NULL, NULL),
(35, 1575.00, 1181.25, '2026-08-31', '2026-10-15', 'Parcial', 18, NULL, NULL, NULL),
(36, 500.00, 500.00, '2026-05-12', '2026-06-11', 'Pendiente', 18, NULL, NULL, NULL),
(37, 575.00, 0.00, '2026-02-16', '2026-04-02', 'Pagado', 19, NULL, NULL, NULL),
(38, 1125.00, 562.50, '2026-07-11', '2026-09-09', 'Parcial', 19, NULL, NULL, NULL),
(39, 525.00, 393.75, '2026-06-15', '2026-07-30', 'Parcial', 20, NULL, NULL, NULL),
(40, 1325.00, 993.75, '2026-10-09', '2026-12-08', 'Parcial', 20, NULL, NULL, NULL),
(41, 1425.00, 1425.00, '2026-05-18', '2026-06-17', 'Pendiente', 21, NULL, NULL, NULL),
(42, 1650.00, 0.00, '2026-06-06', '2026-07-21', 'Pagado', 21, NULL, NULL, NULL),
(43, 1425.00, 1425.00, '2026-09-27', '2026-10-27', 'Pendiente', 22, NULL, NULL, NULL),
(44, 1125.00, 0.00, '2026-04-10', '2026-05-25', 'Pagado', 22, NULL, NULL, NULL),
(45, 425.00, 425.00, '2025-12-22', '2026-01-21', 'Pendiente', 23, NULL, NULL, NULL),
(46, 1275.00, 1275.00, '2026-04-29', '2026-05-29', 'Pendiente', 23, NULL, NULL, NULL),
(47, 1650.00, 1650.00, '2026-07-30', '2026-09-13', 'Pendiente', 24, NULL, NULL, NULL),
(48, 350.00, 175.00, '2026-02-09', '2026-04-10', 'Parcial', 24, NULL, NULL, NULL),
(49, 1550.00, 1550.00, '2026-03-20', '2026-05-04', 'Pendiente', 25, NULL, NULL, NULL),
(50, 225.00, 168.75, '2026-04-24', '2026-06-23', 'Parcial', 25, NULL, NULL, NULL),
(51, 1125.00, 562.50, '2026-05-29', '2026-07-28', 'Parcial', 26, NULL, NULL, NULL),
(52, 1275.00, 637.50, '2026-07-30', '2026-08-29', 'Parcial', 26, NULL, NULL, NULL),
(53, 750.00, 562.50, '2026-08-25', '2026-10-24', 'Parcial', 27, NULL, NULL, NULL),
(54, 1750.00, 0.00, '2026-01-13', '2026-02-27', 'Pagado', 27, NULL, NULL, NULL),
(55, 1350.00, 1350.00, '2026-04-02', '2026-05-17', 'Pendiente', 28, NULL, NULL, NULL),
(56, 1650.00, 825.00, '2026-10-05', '2026-12-04', 'Parcial', 28, NULL, NULL, NULL),
(57, 450.00, 225.00, '2026-09-15', '2026-11-14', 'Parcial', 29, NULL, NULL, NULL),
(58, 350.00, 350.00, '2026-08-17', '2026-10-16', 'Pendiente', 29, NULL, NULL, NULL),
(59, 1475.00, 737.50, '2026-07-19', '2026-09-17', 'Parcial', 30, NULL, NULL, NULL),
(60, 825.00, 618.75, '2026-03-08', '2026-04-07', 'Parcial', 30, NULL, NULL, NULL),
(61, 450.00, 0.00, '2026-06-02', '2026-08-01', 'Pagado', 31, NULL, NULL, NULL),
(62, 1750.00, 0.00, '2026-01-31', '2026-03-17', 'Pagado', 31, NULL, NULL, NULL),
(63, 1725.00, 0.00, '2026-01-04', '2026-02-18', 'Pagado', 32, NULL, NULL, NULL),
(64, 325.00, 243.75, '2026-03-24', '2026-05-08', 'Parcial', 32, NULL, NULL, NULL),
(65, 950.00, 712.50, '2026-07-04', '2026-09-02', 'Parcial', 33, NULL, NULL, NULL),
(66, 1000.00, 500.00, '2026-02-20', '2026-04-21', 'Parcial', 33, NULL, NULL, NULL),
(67, 1275.00, 637.50, '2026-07-03', '2026-08-17', 'Parcial', 34, NULL, NULL, NULL),
(68, 850.00, 425.00, '2026-05-02', '2026-06-16', 'Parcial', 34, NULL, NULL, NULL),
(69, 1650.00, 1237.50, '2026-06-22', '2026-08-21', 'Parcial', 35, NULL, NULL, NULL),
(70, 1275.00, 956.25, '2025-12-01', '2025-12-31', 'Parcial', 35, NULL, NULL, NULL),
(71, 900.00, 0.00, '2026-07-22', '2026-09-05', 'Pagado', 36, NULL, NULL, NULL),
(72, 200.00, 150.00, '2026-02-21', '2026-04-22', 'Parcial', 36, NULL, NULL, NULL),
(73, 1175.00, 1175.00, '2026-09-01', '2026-10-31', 'Pendiente', 37, NULL, NULL, NULL),
(74, 1475.00, 737.50, '2026-06-15', '2026-08-14', 'Parcial', 37, NULL, NULL, NULL),
(75, 1000.00, 500.00, '2026-08-17', '2026-10-16', 'Parcial', 38, NULL, NULL, NULL),
(76, 975.00, 487.50, '2026-05-29', '2026-07-28', 'Parcial', 38, NULL, NULL, NULL),
(77, 1025.00, 1025.00, '2026-06-05', '2026-07-20', 'Pendiente', 39, NULL, NULL, NULL),
(78, 950.00, 0.00, '2026-09-13', '2026-11-12', 'Pagado', 39, NULL, NULL, NULL),
(79, 800.00, 400.00, '2025-12-30', '2026-01-29', 'Parcial', 40, NULL, NULL, NULL),
(80, 825.00, 825.00, '2026-03-21', '2026-05-05', 'Pendiente', 40, NULL, NULL, NULL),
(81, 1300.00, 1300.00, '2026-05-11', '2026-06-10', 'Pendiente', 41, NULL, NULL, NULL),
(82, 250.00, 0.00, '2026-06-15', '2026-08-14', 'Pagado', 41, NULL, NULL, NULL),
(83, 1825.00, 0.00, '2026-08-17', '2026-09-16', 'Pagado', 42, NULL, NULL, NULL),
(84, 825.00, 825.00, '2026-03-18', '2026-05-17', 'Pendiente', 42, NULL, NULL, NULL),
(85, 1600.00, 1600.00, '2025-12-21', '2026-01-20', 'Pendiente', 43, NULL, NULL, NULL),
(86, 950.00, 475.00, '2026-03-12', '2026-05-11', 'Parcial', 43, NULL, NULL, NULL),
(87, 1600.00, 0.00, '2026-06-07', '2026-08-06', 'Pagado', 44, NULL, NULL, NULL),
(88, 1725.00, 1725.00, '2026-06-22', '2026-07-22', 'Pendiente', 44, NULL, NULL, NULL),
(89, 1075.00, 537.50, '2025-12-08', '2026-01-07', 'Parcial', 45, NULL, NULL, NULL),
(90, 1625.00, 1218.75, '2026-10-12', '2026-11-26', 'Parcial', 45, NULL, NULL, NULL),
(91, 900.00, 0.00, '2026-04-22', '2026-06-21', 'Pagado', 46, NULL, NULL, NULL),
(92, 1200.00, 0.00, '2026-08-12', '2026-09-11', 'Pagado', 46, NULL, NULL, NULL),
(93, 625.00, 312.50, '2026-03-27', '2026-04-26', 'Parcial', 47, NULL, NULL, NULL),
(94, 1825.00, 912.50, '2026-05-07', '2026-06-06', 'Parcial', 47, NULL, NULL, NULL),
(95, 1825.00, 1825.00, '2026-07-11', '2026-09-09', 'Pendiente', 48, NULL, NULL, NULL),
(96, 1725.00, 1293.75, '2026-04-28', '2026-06-12', 'Parcial', 48, NULL, NULL, NULL),
(97, 1675.00, 1675.00, '2026-06-06', '2026-07-21', 'Pendiente', 49, NULL, NULL, NULL),
(98, 675.00, 0.00, '2026-03-30', '2026-05-14', 'Pagado', 49, NULL, NULL, NULL),
(99, 1875.00, 1406.25, '2026-03-01', '2026-04-15', 'Parcial', 50, NULL, NULL, NULL),
(100, 1725.00, 1293.75, '2026-03-15', '2026-05-14', 'Parcial', 50, NULL, NULL, NULL),
(101, 1400.00, 700.00, '2026-07-02', '2026-08-16', 'Parcial', 51, NULL, NULL, NULL),
(102, 1325.00, 0.00, '2026-09-15', '2026-10-15', 'Pagado', 51, NULL, NULL, NULL),
(103, 1125.00, 562.50, '2026-08-14', '2026-09-13', 'Parcial', 52, NULL, NULL, NULL),
(104, 1500.00, 750.00, '2026-03-30', '2026-05-14', 'Parcial', 52, NULL, NULL, NULL),
(105, 825.00, 618.75, '2026-08-23', '2026-10-07', 'Parcial', 53, NULL, NULL, NULL),
(106, 1175.00, 881.25, '2026-03-27', '2026-05-26', 'Parcial', 53, NULL, NULL, NULL),
(107, 1050.00, 0.00, '2026-02-03', '2026-04-04', 'Pagado', 54, NULL, NULL, NULL),
(108, 1275.00, 637.50, '2026-10-08', '2026-11-07', 'Parcial', 54, NULL, NULL, NULL),
(109, 1250.00, 1250.00, '2026-07-19', '2026-09-17', 'Pendiente', 55, NULL, NULL, NULL),
(110, 1625.00, 0.00, '2025-12-04', '2026-01-18', 'Pagado', 55, NULL, NULL, NULL),
(111, 900.00, 675.00, '2026-02-02', '2026-04-03', 'Parcial', 56, NULL, NULL, NULL),
(112, 625.00, 312.50, '2026-06-02', '2026-07-17', 'Parcial', 56, NULL, NULL, NULL),
(113, 1850.00, 925.00, '2026-03-20', '2026-05-19', 'Parcial', 57, NULL, NULL, NULL),
(114, 1275.00, 0.00, '2025-12-14', '2026-01-13', 'Pagado', 57, NULL, NULL, NULL),
(115, 275.00, 275.00, '2026-01-29', '2026-03-30', 'Pendiente', 58, NULL, NULL, NULL),
(116, 1825.00, 1368.75, '2026-09-27', '2026-10-27', 'Parcial', 58, NULL, NULL, NULL),
(117, 1550.00, 775.00, '2026-05-23', '2026-07-07', 'Parcial', 59, NULL, NULL, NULL),
(118, 1050.00, 525.00, '2026-06-14', '2026-08-13', 'Parcial', 59, NULL, NULL, NULL),
(119, 1225.00, 612.50, '2026-07-14', '2026-09-12', 'Parcial', 60, NULL, NULL, NULL),
(120, 475.00, 475.00, '2026-10-24', '2026-11-23', 'Pendiente', 60, NULL, NULL, NULL),
(121, 300.00, 150.00, '2026-04-22', '2026-06-06', 'Parcial', 61, NULL, NULL, NULL),
(122, 250.00, 125.00, '2026-07-05', '2026-09-03', 'Parcial', 61, NULL, NULL, NULL),
(123, 1625.00, 812.50, '2026-09-13', '2026-10-13', 'Parcial', 62, NULL, NULL, NULL),
(124, 925.00, 0.00, '2026-06-11', '2026-07-11', 'Pagado', 62, NULL, NULL, NULL),
(125, 1850.00, 0.00, '2026-01-27', '2026-02-26', 'Pagado', 63, NULL, NULL, NULL),
(126, 1200.00, 0.00, '2026-02-13', '2026-03-30', 'Pagado', 63, NULL, NULL, NULL),
(127, 925.00, 0.00, '2026-05-11', '2026-07-10', 'Pagado', 64, NULL, NULL, NULL),
(128, 725.00, 725.00, '2026-04-19', '2026-05-19', 'Pendiente', 64, NULL, NULL, NULL),
(129, 950.00, 475.00, '2026-08-13', '2026-09-27', 'Parcial', 65, NULL, NULL, NULL),
(130, 1700.00, 850.00, '2026-04-17', '2026-05-17', 'Parcial', 65, NULL, NULL, NULL),
(131, 450.00, 337.50, '2026-04-28', '2026-06-12', 'Parcial', 66, NULL, NULL, NULL),
(132, 825.00, 0.00, '2026-06-05', '2026-07-05', 'Pagado', 66, NULL, NULL, NULL),
(133, 275.00, 137.50, '2026-05-05', '2026-06-04', 'Parcial', 67, NULL, NULL, NULL),
(134, 1850.00, 0.00, '2026-03-24', '2026-04-23', 'Pagado', 67, NULL, NULL, NULL),
(135, 550.00, 412.50, '2026-10-19', '2026-11-18', 'Parcial', 68, NULL, NULL, NULL),
(136, 275.00, 220.00, '2026-10-07', '2026-11-21', 'Parcial', 68, NULL, NULL, NULL),
(137, 300.00, 225.00, '2026-06-11', '2026-07-11', 'Parcial', 69, NULL, NULL, NULL),
(138, 1875.00, 937.50, '2026-06-10', '2026-08-09', 'Parcial', 69, NULL, NULL, NULL),
(139, 1375.00, 0.00, '2026-09-07', '2026-11-06', 'Pagado', 70, NULL, NULL, NULL),
(140, 250.00, 250.00, '2025-12-02', '2026-01-31', 'Pendiente', 70, NULL, NULL, NULL),
(141, 1525.00, 0.00, '2026-02-25', '2026-04-11', 'Pagado', 71, NULL, NULL, NULL),
(142, 550.00, 550.00, '2026-05-27', '2026-06-26', 'Pendiente', 71, NULL, NULL, NULL),
(143, 1775.00, 1331.25, '2026-04-03', '2026-06-02', 'Parcial', 72, NULL, NULL, NULL),
(144, 1350.00, 675.00, '2025-12-17', '2026-01-31', 'Parcial', 72, NULL, NULL, NULL),
(145, 450.00, 225.00, '2026-01-20', '2026-03-21', 'Parcial', 73, NULL, NULL, NULL),
(146, 750.00, 375.00, '2026-08-30', '2026-10-29', 'Parcial', 73, NULL, NULL, NULL),
(147, 500.00, 0.00, '2026-06-29', '2026-08-13', 'Pagado', 74, NULL, NULL, NULL),
(148, 1400.00, 700.00, '2026-02-12', '2026-03-14', 'Parcial', 74, NULL, NULL, NULL),
(149, 375.00, 187.50, '2026-05-05', '2026-06-04', 'Parcial', 75, NULL, NULL, NULL),
(150, 550.00, 0.00, '2026-06-29', '2026-08-13', 'Pagado', 75, NULL, NULL, NULL),
(151, 1525.00, 1143.75, '2025-12-25', '2026-01-24', 'Parcial', 76, NULL, NULL, NULL),
(152, 975.00, 731.25, '2026-06-03', '2026-08-02', 'Parcial', 76, NULL, NULL, NULL),
(153, 1375.00, 1031.25, '2026-06-26', '2026-07-26', 'Parcial', 77, NULL, NULL, NULL),
(154, 575.00, 0.00, '2026-05-14', '2026-06-13', 'Pagado', 77, NULL, NULL, NULL),
(155, 1600.00, 1600.00, '2026-02-05', '2026-03-22', 'Pendiente', 78, NULL, NULL, NULL),
(156, 800.00, 600.00, '2026-04-01', '2026-05-31', 'Parcial', 78, NULL, NULL, NULL),
(157, 1300.00, 975.00, '2026-01-24', '2026-03-25', 'Parcial', 79, NULL, NULL, NULL),
(158, 400.00, 300.00, '2026-08-13', '2026-10-12', 'Parcial', 79, NULL, NULL, NULL),
(159, 575.00, 575.00, '2026-04-24', '2026-06-08', 'Pendiente', 80, NULL, NULL, NULL),
(160, 675.00, 337.50, '2026-10-04', '2026-11-18', 'Parcial', 80, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `Llamada`
--

CREATE TABLE `Llamada` (
  `id_llamada` int(11) NOT NULL,
  `fecha` datetime NOT NULL,
  `resultado` text DEFAULT NULL,
  `id_cliente` int(11) NOT NULL,
  `creado_por` int(11) DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL,
  `deleted_by` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `Llamada`
--

INSERT INTO `Llamada` (`id_llamada`, `fecha`, `resultado`, `id_cliente`, `creado_por`, `deleted_at`, `deleted_by`) VALUES
(1, '2026-08-11 15:00:00', 'Solicita nueva llamada', 1, NULL, NULL, NULL),
(2, '2026-06-26 15:00:00', 'Solicita nueva llamada', 1, NULL, NULL, NULL),
(3, '2026-11-13 15:00:00', 'Contactado', 1, NULL, NULL, NULL),
(4, '2026-10-14 15:00:00', 'No contesta', 1, NULL, NULL, NULL),
(5, '2026-11-03 15:00:00', 'Promesa de pago', 1, NULL, NULL, NULL),
(6, '2026-04-15 10:00:00', 'Promesa de pago', 2, NULL, NULL, NULL),
(7, '2026-05-05 10:00:00', 'Promesa de pago', 2, NULL, NULL, NULL),
(8, '2026-10-28 15:00:00', 'Promesa de pago', 2, NULL, NULL, NULL),
(9, '2026-08-15 15:00:00', 'No contesta', 2, NULL, NULL, NULL),
(10, '2026-10-10 15:00:00', 'No contesta', 2, NULL, NULL, NULL),
(11, '2026-09-10 10:00:00', 'Promesa de pago', 2, NULL, NULL, NULL),
(12, '2026-11-01 15:00:00', 'No contesta', 2, NULL, NULL, NULL),
(13, '2026-04-17 10:00:00', 'Contactado', 3, NULL, NULL, NULL),
(14, '2026-05-10 10:00:00', 'Promesa de pago', 3, NULL, NULL, NULL),
(15, '2026-10-02 15:00:00', 'No contesta', 3, NULL, NULL, NULL),
(16, '2026-08-17 15:00:00', 'Solicita nueva llamada', 3, NULL, NULL, NULL),
(17, '2026-09-06 15:00:00', 'No contesta', 3, NULL, NULL, NULL),
(18, '2026-11-11 10:00:00', 'Promesa de pago', 3, NULL, NULL, NULL),
(19, '2026-11-18 15:00:00', 'Solicita nueva llamada', 3, NULL, NULL, NULL),
(20, '2026-11-05 15:00:00', 'Solicita nueva llamada', 3, NULL, NULL, NULL),
(21, '2026-10-29 15:00:00', 'Solicita nueva llamada', 3, NULL, NULL, NULL),
(22, '2026-09-18 15:00:00', 'Solicita nueva llamada', 4, NULL, NULL, NULL),
(23, '2026-10-12 15:00:00', 'Contactado', 4, NULL, NULL, NULL),
(24, '2026-09-25 15:00:00', 'Contactado', 4, NULL, NULL, NULL),
(25, '2026-05-24 10:00:00', 'Promesa de pago', 4, NULL, NULL, NULL),
(26, '2026-05-12 15:00:00', 'Promesa de pago', 4, NULL, NULL, NULL),
(27, '2026-05-08 10:00:00', 'Contactado', 5, NULL, NULL, NULL),
(28, '2026-06-16 15:00:00', 'No contesta', 5, NULL, NULL, NULL),
(29, '2026-06-06 15:00:00', 'No contesta', 5, NULL, NULL, NULL),
(30, '2025-12-28 10:00:00', 'Promesa de pago', 5, NULL, NULL, NULL),
(31, '2026-04-09 15:00:00', 'No contesta', 5, NULL, NULL, NULL),
(32, '2026-01-25 15:00:00', 'Contactado', 5, NULL, NULL, NULL),
(33, '2026-10-18 10:00:00', 'Promesa de pago', 6, NULL, NULL, NULL),
(34, '2026-11-11 10:00:00', 'Contactado', 6, NULL, NULL, NULL),
(35, '2026-11-04 15:00:00', 'Solicita nueva llamada', 6, NULL, NULL, NULL),
(36, '2026-10-04 15:00:00', 'Solicita nueva llamada', 6, NULL, NULL, NULL),
(37, '2026-10-18 15:00:00', 'Solicita nueva llamada', 6, NULL, NULL, NULL),
(38, '2026-06-27 10:00:00', 'Contactado', 6, NULL, NULL, NULL),
(39, '2026-07-07 10:00:00', 'Promesa de pago', 6, NULL, NULL, NULL),
(40, '2026-07-07 15:00:00', 'Solicita nueva llamada', 6, NULL, NULL, NULL),
(41, '2026-10-09 15:00:00', 'Solicita nueva llamada', 6, NULL, NULL, NULL),
(42, '2026-06-11 10:00:00', 'Contactado', 7, NULL, NULL, NULL),
(43, '2026-06-28 10:00:00', 'Promesa de pago', 7, NULL, NULL, NULL),
(44, '2026-07-27 15:00:00', 'Solicita nueva llamada', 7, NULL, NULL, NULL),
(45, '2026-11-21 15:00:00', 'Contactado', 7, NULL, NULL, NULL),
(46, '2026-11-10 15:00:00', 'Solicita nueva llamada', 7, NULL, NULL, NULL),
(47, '2026-11-14 15:00:00', 'Contactado', 7, NULL, NULL, NULL),
(48, '2026-10-24 15:00:00', 'Promesa de pago', 7, NULL, NULL, NULL),
(49, '2026-11-02 10:00:00', 'Solicita informacion', 8, NULL, NULL, NULL),
(50, '2026-10-20 15:00:00', 'Promesa de pago', 8, NULL, NULL, NULL),
(51, '2026-10-30 15:00:00', 'Contactado', 8, NULL, NULL, NULL),
(52, '2026-10-14 15:00:00', 'Promesa de pago', 8, NULL, NULL, NULL),
(53, '2026-03-27 10:00:00', 'Contactado', 8, NULL, NULL, NULL),
(54, '2026-04-25 10:00:00', 'Contactado', 8, NULL, NULL, NULL),
(55, '2026-06-24 15:00:00', 'Promesa de pago', 8, NULL, NULL, NULL),
(56, '2026-10-01 10:00:00', 'Solicita informacion', 9, NULL, NULL, NULL),
(57, '2026-10-08 15:00:00', 'Contactado', 9, NULL, NULL, NULL),
(58, '2026-10-09 10:00:00', 'Contactado', 9, NULL, NULL, NULL),
(59, '2026-10-29 15:00:00', 'Solicita nueva llamada', 9, NULL, NULL, NULL),
(60, '2026-10-02 15:00:00', 'No contesta', 10, NULL, NULL, NULL),
(61, '2026-05-13 15:00:00', 'Solicita nueva llamada', 10, NULL, NULL, NULL),
(62, '2025-12-31 10:00:00', 'Promesa de pago', 10, NULL, NULL, NULL),
(63, '2026-07-23 15:00:00', 'Promesa de pago', 10, NULL, NULL, NULL),
(64, '2026-08-31 15:00:00', 'Promesa de pago', 10, NULL, NULL, NULL),
(65, '2026-07-01 15:00:00', 'Contactado', 10, NULL, NULL, NULL),
(66, '2026-07-25 15:00:00', 'No contesta', 11, NULL, NULL, NULL),
(67, '2026-04-25 15:00:00', 'No contesta', 11, NULL, NULL, NULL),
(68, '2026-02-09 10:00:00', 'Promesa de pago', 11, NULL, NULL, NULL),
(69, '2026-05-11 15:00:00', 'Solicita nueva llamada', 11, NULL, NULL, NULL),
(70, '2026-09-13 15:00:00', 'Contactado', 11, NULL, NULL, NULL),
(71, '2026-06-05 15:00:00', 'Contactado', 11, NULL, NULL, NULL),
(72, '2026-10-08 10:00:00', 'Solicita informacion', 12, NULL, NULL, NULL),
(73, '2026-11-10 10:00:00', 'Solicita informacion', 12, NULL, NULL, NULL),
(74, '2026-10-11 15:00:00', 'Promesa de pago', 12, NULL, NULL, NULL),
(75, '2026-09-12 10:00:00', 'Contactado', 12, NULL, NULL, NULL),
(76, '2026-10-14 10:00:00', 'Promesa de pago', 12, NULL, NULL, NULL),
(77, '2026-08-25 15:00:00', 'No contesta', 12, NULL, NULL, NULL),
(78, '2026-10-13 15:00:00', 'Contactado', 12, NULL, NULL, NULL),
(79, '2026-08-02 15:00:00', 'No contesta', 13, NULL, NULL, NULL),
(80, '2026-03-28 15:00:00', 'Promesa de pago', 13, NULL, NULL, NULL),
(81, '2026-01-04 10:00:00', 'Contactado', 13, NULL, NULL, NULL),
(82, '2026-11-19 15:00:00', 'No contesta', 13, NULL, NULL, NULL),
(83, '2026-09-10 15:00:00', 'Contactado', 13, NULL, NULL, NULL),
(84, '2026-06-02 10:00:00', 'Contactado', 14, NULL, NULL, NULL),
(85, '2026-05-09 15:00:00', 'No contesta', 14, NULL, NULL, NULL),
(86, '2026-07-31 10:00:00', 'Solicita informacion', 14, NULL, NULL, NULL),
(87, '2026-11-20 15:00:00', 'Promesa de pago', 14, NULL, NULL, NULL),
(88, '2026-09-13 15:00:00', 'Contactado', 14, NULL, NULL, NULL),
(89, '2026-10-08 15:00:00', 'Solicita nueva llamada', 14, NULL, NULL, NULL),
(90, '2026-05-31 15:00:00', 'Promesa de pago', 15, NULL, NULL, NULL),
(91, '2026-07-15 15:00:00', 'No contesta', 15, NULL, NULL, NULL),
(92, '2026-09-16 15:00:00', 'No contesta', 15, NULL, NULL, NULL),
(93, '2026-07-08 10:00:00', 'Solicita informacion', 15, NULL, NULL, NULL),
(94, '2026-08-01 10:00:00', 'Solicita informacion', 15, NULL, NULL, NULL),
(95, '2026-06-28 15:00:00', 'Solicita nueva llamada', 15, NULL, NULL, NULL),
(96, '2026-10-14 15:00:00', 'No contesta', 16, NULL, NULL, NULL),
(97, '2026-10-19 15:00:00', 'Promesa de pago', 16, NULL, NULL, NULL),
(98, '2026-01-15 10:00:00', 'Promesa de pago', 16, NULL, NULL, NULL),
(99, '2026-10-11 15:00:00', 'Contactado', 16, NULL, NULL, NULL),
(100, '2026-01-07 10:00:00', 'Promesa de pago', 17, NULL, NULL, NULL),
(101, '2026-02-16 15:00:00', 'Promesa de pago', 17, NULL, NULL, NULL),
(102, '2026-10-24 15:00:00', 'Contactado', 17, NULL, NULL, NULL),
(103, '2026-11-14 15:00:00', 'Contactado', 17, NULL, NULL, NULL),
(104, '2026-10-09 15:00:00', 'Contactado', 18, NULL, NULL, NULL),
(105, '2026-10-04 15:00:00', 'No contesta', 18, NULL, NULL, NULL),
(106, '2026-10-02 15:00:00', 'Promesa de pago', 18, NULL, NULL, NULL),
(107, '2026-10-11 15:00:00', 'No contesta', 18, NULL, NULL, NULL),
(108, '2026-05-23 15:00:00', 'Contactado', 18, NULL, NULL, NULL),
(109, '2026-03-02 10:00:00', 'Contactado', 19, NULL, NULL, NULL),
(110, '2026-05-12 15:00:00', 'Contactado', 19, NULL, NULL, NULL),
(111, '2026-04-08 15:00:00', 'Promesa de pago', 19, NULL, NULL, NULL),
(112, '2026-08-25 10:00:00', 'Promesa de pago', 19, NULL, NULL, NULL),
(113, '2026-08-18 15:00:00', 'No contesta', 19, NULL, NULL, NULL),
(114, '2026-11-21 15:00:00', 'Promesa de pago', 19, NULL, NULL, NULL),
(115, '2026-10-08 15:00:00', 'Solicita nueva llamada', 19, NULL, NULL, NULL),
(116, '2026-08-21 15:00:00', 'Solicita nueva llamada', 20, NULL, NULL, NULL),
(117, '2026-11-07 15:00:00', 'Contactado', 20, NULL, NULL, NULL),
(118, '2026-10-22 10:00:00', 'Solicita informacion', 20, NULL, NULL, NULL),
(119, '2026-10-27 15:00:00', 'Contactado', 20, NULL, NULL, NULL),
(120, '2026-10-14 15:00:00', 'No contesta', 20, NULL, NULL, NULL),
(121, '2026-07-02 15:00:00', 'Promesa de pago', 21, NULL, NULL, NULL),
(122, '2026-07-03 15:00:00', 'Contactado', 21, NULL, NULL, NULL),
(123, '2026-06-17 10:00:00', 'Promesa de pago', 21, NULL, NULL, NULL),
(124, '2026-08-15 15:00:00', 'No contesta', 21, NULL, NULL, NULL),
(125, '2026-11-09 15:00:00', 'No contesta', 22, NULL, NULL, NULL),
(126, '2026-08-10 15:00:00', 'Solicita nueva llamada', 22, NULL, NULL, NULL),
(127, '2026-05-24 15:00:00', 'No contesta', 22, NULL, NULL, NULL),
(128, '2026-10-21 15:00:00', 'Contactado', 22, NULL, NULL, NULL),
(129, '2026-07-13 15:00:00', 'No contesta', 23, NULL, NULL, NULL),
(130, '2026-11-17 15:00:00', 'Promesa de pago', 23, NULL, NULL, NULL),
(131, '2026-09-04 15:00:00', 'No contesta', 23, NULL, NULL, NULL),
(132, '2026-06-24 15:00:00', 'Promesa de pago', 23, NULL, NULL, NULL),
(133, '2026-09-16 15:00:00', 'No contesta', 24, NULL, NULL, NULL),
(134, '2026-09-02 15:00:00', 'Contactado', 24, NULL, NULL, NULL),
(135, '2026-09-30 15:00:00', 'No contesta', 24, NULL, NULL, NULL),
(136, '2026-02-24 10:00:00', 'Contactado', 24, NULL, NULL, NULL),
(137, '2026-03-23 10:00:00', 'Solicita informacion', 24, NULL, NULL, NULL),
(138, '2026-08-31 15:00:00', 'Solicita nueva llamada', 24, NULL, NULL, NULL),
(139, '2026-09-07 15:00:00', 'Solicita nueva llamada', 24, NULL, NULL, NULL),
(140, '2026-09-20 15:00:00', 'Contactado', 25, NULL, NULL, NULL),
(141, '2026-06-19 15:00:00', 'Promesa de pago', 25, NULL, NULL, NULL),
(142, '2026-06-19 15:00:00', 'Promesa de pago', 25, NULL, NULL, NULL),
(143, '2026-08-27 15:00:00', 'Promesa de pago', 26, NULL, NULL, NULL),
(144, '2026-07-07 15:00:00', 'Solicita nueva llamada', 26, NULL, NULL, NULL),
(145, '2026-10-29 15:00:00', 'No contesta', 26, NULL, NULL, NULL),
(146, '2026-09-18 10:00:00', 'Promesa de pago', 26, NULL, NULL, NULL),
(147, '2026-09-09 15:00:00', 'Solicita nueva llamada', 26, NULL, NULL, NULL),
(148, '2026-10-25 15:00:00', 'Promesa de pago', 27, NULL, NULL, NULL),
(149, '2026-01-24 10:00:00', 'Promesa de pago', 27, NULL, NULL, NULL),
(150, '2026-02-23 10:00:00', 'Solicita informacion', 27, NULL, NULL, NULL),
(151, '2026-04-09 15:00:00', 'Promesa de pago', 27, NULL, NULL, NULL),
(152, '2026-04-07 15:00:00', 'Promesa de pago', 28, NULL, NULL, NULL),
(153, '2026-11-18 10:00:00', 'Contactado', 28, NULL, NULL, NULL),
(154, '2026-11-12 15:00:00', 'No contesta', 28, NULL, NULL, NULL),
(155, '2026-11-19 15:00:00', 'Solicita nueva llamada', 28, NULL, NULL, NULL),
(156, '2026-11-05 15:00:00', 'Promesa de pago', 28, NULL, NULL, NULL),
(157, '2026-09-29 10:00:00', 'Solicita informacion', 29, NULL, NULL, NULL),
(158, '2026-10-28 10:00:00', 'Solicita informacion', 29, NULL, NULL, NULL),
(159, '2026-11-18 15:00:00', 'Solicita nueva llamada', 29, NULL, NULL, NULL),
(160, '2026-09-20 15:00:00', 'Contactado', 29, NULL, NULL, NULL),
(161, '2026-11-13 15:00:00', 'Promesa de pago', 29, NULL, NULL, NULL),
(162, '2026-10-13 15:00:00', 'Solicita nueva llamada', 29, NULL, NULL, NULL),
(163, '2026-08-12 15:00:00', 'Contactado', 30, NULL, NULL, NULL),
(164, '2026-09-16 15:00:00', 'Promesa de pago', 30, NULL, NULL, NULL),
(165, '2026-08-22 15:00:00', 'No contesta', 30, NULL, NULL, NULL),
(166, '2026-10-24 15:00:00', 'Promesa de pago', 30, NULL, NULL, NULL),
(167, '2026-09-17 15:00:00', 'Solicita nueva llamada', 30, NULL, NULL, NULL),
(168, '2026-10-19 15:00:00', 'No contesta', 30, NULL, NULL, NULL),
(169, '2026-06-22 10:00:00', 'Promesa de pago', 31, NULL, NULL, NULL),
(170, '2026-07-10 10:00:00', 'Solicita informacion', 31, NULL, NULL, NULL),
(171, '2026-11-05 15:00:00', 'Solicita nueva llamada', 31, NULL, NULL, NULL),
(172, '2026-02-13 10:00:00', 'Promesa de pago', 31, NULL, NULL, NULL),
(173, '2026-03-18 10:00:00', 'Promesa de pago', 31, NULL, NULL, NULL),
(174, '2026-02-04 15:00:00', 'Promesa de pago', 31, NULL, NULL, NULL),
(175, '2026-07-19 15:00:00', 'Contactado', 31, NULL, NULL, NULL),
(176, '2026-08-18 15:00:00', 'Solicita nueva llamada', 31, NULL, NULL, NULL),
(177, '2026-01-23 10:00:00', 'Contactado', 32, NULL, NULL, NULL),
(178, '2026-02-19 10:00:00', 'Contactado', 32, NULL, NULL, NULL),
(179, '2026-03-07 15:00:00', 'Solicita nueva llamada', 32, NULL, NULL, NULL),
(180, '2026-11-13 15:00:00', 'Contactado', 32, NULL, NULL, NULL),
(181, '2026-05-25 15:00:00', 'No contesta', 32, NULL, NULL, NULL),
(182, '2026-06-14 15:00:00', 'No contesta', 32, NULL, NULL, NULL),
(183, '2026-07-19 10:00:00', 'Promesa de pago', 33, NULL, NULL, NULL),
(184, '2026-10-26 15:00:00', 'Solicita nueva llamada', 33, NULL, NULL, NULL),
(185, '2026-07-15 15:00:00', 'Contactado', 33, NULL, NULL, NULL),
(186, '2026-04-09 10:00:00', 'Promesa de pago', 33, NULL, NULL, NULL),
(187, '2026-04-20 15:00:00', 'Solicita nueva llamada', 33, NULL, NULL, NULL),
(188, '2026-03-31 15:00:00', 'Contactado', 33, NULL, NULL, NULL),
(189, '2026-03-26 15:00:00', 'Solicita nueva llamada', 33, NULL, NULL, NULL),
(190, '2026-08-13 10:00:00', 'Promesa de pago', 34, NULL, NULL, NULL),
(191, '2026-09-05 15:00:00', 'Solicita nueva llamada', 34, NULL, NULL, NULL),
(192, '2026-09-12 15:00:00', 'Promesa de pago', 34, NULL, NULL, NULL),
(193, '2026-10-12 15:00:00', 'No contesta', 34, NULL, NULL, NULL),
(194, '2026-05-20 10:00:00', 'Promesa de pago', 34, NULL, NULL, NULL),
(195, '2026-11-15 15:00:00', 'No contesta', 34, NULL, NULL, NULL),
(196, '2026-10-23 15:00:00', 'Solicita nueva llamada', 34, NULL, NULL, NULL),
(197, '2026-05-10 15:00:00', 'Contactado', 34, NULL, NULL, NULL),
(198, '2026-07-08 10:00:00', 'Solicita informacion', 35, NULL, NULL, NULL),
(199, '2026-11-04 15:00:00', 'No contesta', 35, NULL, NULL, NULL),
(200, '2026-09-28 15:00:00', 'Contactado', 35, NULL, NULL, NULL),
(201, '2025-12-17 10:00:00', 'Promesa de pago', 35, NULL, NULL, NULL),
(202, '2026-03-02 15:00:00', 'Solicita nueva llamada', 35, NULL, NULL, NULL),
(203, '2026-01-09 15:00:00', 'Contactado', 35, NULL, NULL, NULL),
(204, '2026-01-07 15:00:00', 'Solicita nueva llamada', 35, NULL, NULL, NULL),
(205, '2026-09-07 10:00:00', 'Contactado', 36, NULL, NULL, NULL),
(206, '2026-10-13 15:00:00', 'No contesta', 36, NULL, NULL, NULL),
(207, '2026-03-03 10:00:00', 'Contactado', 36, NULL, NULL, NULL),
(208, '2026-05-31 15:00:00', 'No contesta', 36, NULL, NULL, NULL),
(209, '2026-10-17 15:00:00', 'Contactado', 36, NULL, NULL, NULL),
(210, '2026-07-24 15:00:00', 'Contactado', 36, NULL, NULL, NULL),
(211, '2026-11-09 15:00:00', 'No contesta', 37, NULL, NULL, NULL),
(212, '2026-06-22 10:00:00', 'Contactado', 37, NULL, NULL, NULL),
(213, '2026-07-23 10:00:00', 'Promesa de pago', 37, NULL, NULL, NULL),
(214, '2026-07-22 15:00:00', 'Promesa de pago', 37, NULL, NULL, NULL),
(215, '2026-09-01 10:00:00', 'Contactado', 38, NULL, NULL, NULL),
(216, '2026-09-21 10:00:00', 'Promesa de pago', 38, NULL, NULL, NULL),
(217, '2026-11-06 15:00:00', 'Contactado', 38, NULL, NULL, NULL),
(218, '2026-07-06 10:00:00', 'Promesa de pago', 38, NULL, NULL, NULL),
(219, '2026-07-26 15:00:00', 'Contactado', 38, NULL, NULL, NULL),
(220, '2026-09-09 15:00:00', 'Contactado', 39, NULL, NULL, NULL),
(221, '2026-06-19 15:00:00', 'Contactado', 39, NULL, NULL, NULL),
(222, '2026-09-24 10:00:00', 'Solicita informacion', 39, NULL, NULL, NULL),
(223, '2026-10-17 10:00:00', 'Contactado', 39, NULL, NULL, NULL),
(224, '2026-10-16 15:00:00', 'Contactado', 39, NULL, NULL, NULL),
(225, '2026-01-12 10:00:00', 'Solicita informacion', 40, NULL, NULL, NULL),
(226, '2026-02-06 10:00:00', 'Promesa de pago', 40, NULL, NULL, NULL),
(227, '2026-07-16 15:00:00', 'No contesta', 40, NULL, NULL, NULL),
(228, '2026-01-02 15:00:00', 'No contesta', 40, NULL, NULL, NULL),
(229, '2026-01-20 15:00:00', 'Contactado', 40, NULL, NULL, NULL),
(230, '2026-07-20 15:00:00', 'No contesta', 40, NULL, NULL, NULL),
(231, '2026-06-30 15:00:00', 'Solicita nueva llamada', 41, NULL, NULL, NULL),
(232, '2026-08-30 15:00:00', 'Contactado', 41, NULL, NULL, NULL),
(233, '2026-05-31 15:00:00', 'No contesta', 41, NULL, NULL, NULL),
(234, '2026-07-05 10:00:00', 'Promesa de pago', 41, NULL, NULL, NULL),
(235, '2026-07-25 10:00:00', 'Contactado', 41, NULL, NULL, NULL),
(236, '2026-09-03 15:00:00', 'Contactado', 41, NULL, NULL, NULL),
(237, '2026-09-05 10:00:00', 'Solicita informacion', 42, NULL, NULL, NULL),
(238, '2026-09-20 10:00:00', 'Contactado', 42, NULL, NULL, NULL),
(239, '2026-09-29 15:00:00', 'Contactado', 42, NULL, NULL, NULL),
(240, '2026-09-01 15:00:00', 'No contesta', 42, NULL, NULL, NULL),
(241, '2026-10-09 15:00:00', 'Contactado', 42, NULL, NULL, NULL),
(242, '2026-08-10 15:00:00', 'No contesta', 42, NULL, NULL, NULL),
(243, '2026-03-29 15:00:00', 'No contesta', 43, NULL, NULL, NULL),
(244, '2026-03-25 15:00:00', 'Solicita nueva llamada', 43, NULL, NULL, NULL),
(245, '2026-11-18 15:00:00', 'Contactado', 43, NULL, NULL, NULL),
(246, '2026-03-31 10:00:00', 'Promesa de pago', 43, NULL, NULL, NULL),
(247, '2026-06-15 15:00:00', 'No contesta', 43, NULL, NULL, NULL),
(248, '2026-07-14 10:00:00', 'Contactado', 44, NULL, NULL, NULL),
(249, '2026-06-30 15:00:00', 'Contactado', 44, NULL, NULL, NULL),
(250, '2026-10-08 15:00:00', 'No contesta', 44, NULL, NULL, NULL),
(251, '2026-10-05 15:00:00', 'Contactado', 44, NULL, NULL, NULL),
(252, '2026-01-16 10:00:00', 'Solicita informacion', 45, NULL, NULL, NULL),
(253, '2026-08-22 15:00:00', 'Promesa de pago', 45, NULL, NULL, NULL),
(254, '2026-06-13 15:00:00', 'Contactado', 45, NULL, NULL, NULL),
(255, '2026-10-15 15:00:00', 'No contesta', 45, NULL, NULL, NULL),
(256, '2026-05-13 10:00:00', 'Contactado', 46, NULL, NULL, NULL),
(257, '2026-06-03 10:00:00', 'Solicita informacion', 46, NULL, NULL, NULL),
(258, '2026-07-20 15:00:00', 'Solicita nueva llamada', 46, NULL, NULL, NULL),
(259, '2026-05-24 15:00:00', 'Promesa de pago', 46, NULL, NULL, NULL),
(260, '2026-09-09 15:00:00', 'Solicita nueva llamada', 46, NULL, NULL, NULL),
(261, '2026-08-31 10:00:00', 'Promesa de pago', 46, NULL, NULL, NULL),
(262, '2026-09-15 10:00:00', 'Contactado', 46, NULL, NULL, NULL),
(263, '2026-11-15 15:00:00', 'Solicita nueva llamada', 46, NULL, NULL, NULL),
(264, '2026-08-21 15:00:00', 'Promesa de pago', 46, NULL, NULL, NULL),
(265, '2026-09-20 15:00:00', 'Contactado', 46, NULL, NULL, NULL),
(266, '2026-05-01 10:00:00', 'Contactado', 47, NULL, NULL, NULL),
(267, '2026-10-10 15:00:00', 'Solicita nueva llamada', 47, NULL, NULL, NULL),
(268, '2026-06-19 15:00:00', 'Contactado', 47, NULL, NULL, NULL),
(269, '2026-08-30 15:00:00', 'Contactado', 47, NULL, NULL, NULL),
(270, '2026-05-20 10:00:00', 'Promesa de pago', 47, NULL, NULL, NULL),
(271, '2026-06-23 10:00:00', 'Contactado', 47, NULL, NULL, NULL),
(272, '2026-08-08 15:00:00', 'No contesta', 47, NULL, NULL, NULL),
(273, '2026-11-07 15:00:00', 'No contesta', 47, NULL, NULL, NULL),
(274, '2026-06-12 15:00:00', 'Contactado', 47, NULL, NULL, NULL),
(275, '2026-09-19 15:00:00', 'Solicita nueva llamada', 48, NULL, NULL, NULL),
(276, '2026-11-18 15:00:00', 'Solicita nueva llamada', 48, NULL, NULL, NULL),
(277, '2026-10-02 15:00:00', 'Contactado', 48, NULL, NULL, NULL),
(278, '2026-06-19 15:00:00', 'Promesa de pago', 48, NULL, NULL, NULL),
(279, '2026-11-08 15:00:00', 'Promesa de pago', 48, NULL, NULL, NULL),
(280, '2026-09-30 15:00:00', 'Contactado', 48, NULL, NULL, NULL),
(281, '2026-06-23 15:00:00', 'No contesta', 49, NULL, NULL, NULL),
(282, '2026-09-09 15:00:00', 'Solicita nueva llamada', 49, NULL, NULL, NULL),
(283, '2026-07-01 15:00:00', 'No contesta', 49, NULL, NULL, NULL),
(284, '2026-04-17 10:00:00', 'Promesa de pago', 49, NULL, NULL, NULL),
(285, '2026-05-01 10:00:00', 'Promesa de pago', 49, NULL, NULL, NULL),
(286, '2026-10-23 15:00:00', 'Promesa de pago', 49, NULL, NULL, NULL),
(287, '2026-03-30 15:00:00', 'No contesta', 50, NULL, NULL, NULL),
(288, '2026-07-28 15:00:00', 'No contesta', 50, NULL, NULL, NULL),
(289, '2026-03-22 10:00:00', 'Solicita informacion', 50, NULL, NULL, NULL),
(290, '2026-11-05 15:00:00', 'Promesa de pago', 50, NULL, NULL, NULL),
(291, '2026-08-30 15:00:00', 'Solicita nueva llamada', 50, NULL, NULL, NULL),
(292, '2026-03-29 15:00:00', 'No contesta', 50, NULL, NULL, NULL),
(293, '2026-07-24 10:00:00', 'Contactado', 51, NULL, NULL, NULL),
(294, '2026-08-08 10:00:00', 'Promesa de pago', 51, NULL, NULL, NULL),
(295, '2026-07-22 15:00:00', 'Contactado', 51, NULL, NULL, NULL),
(296, '2026-09-10 15:00:00', 'No contesta', 51, NULL, NULL, NULL),
(297, '2026-10-30 10:00:00', 'Promesa de pago', 51, NULL, NULL, NULL),
(298, '2026-09-19 15:00:00', 'Promesa de pago', 51, NULL, NULL, NULL),
(299, '2026-11-09 15:00:00', 'No contesta', 51, NULL, NULL, NULL),
(300, '2026-10-01 10:00:00', 'Promesa de pago', 52, NULL, NULL, NULL),
(301, '2026-10-19 15:00:00', 'Contactado', 52, NULL, NULL, NULL),
(302, '2026-09-20 15:00:00', 'Contactado', 52, NULL, NULL, NULL),
(303, '2026-04-09 10:00:00', 'Promesa de pago', 52, NULL, NULL, NULL),
(304, '2026-05-11 10:00:00', 'Solicita informacion', 52, NULL, NULL, NULL),
(305, '2026-04-27 15:00:00', 'Promesa de pago', 52, NULL, NULL, NULL),
(306, '2026-09-08 10:00:00', 'Solicita informacion', 53, NULL, NULL, NULL),
(307, '2026-10-04 15:00:00', 'Solicita nueva llamada', 53, NULL, NULL, NULL),
(308, '2026-04-09 10:00:00', 'Contactado', 53, NULL, NULL, NULL),
(309, '2026-09-29 15:00:00', 'Contactado', 53, NULL, NULL, NULL),
(310, '2026-06-10 15:00:00', 'No contesta', 53, NULL, NULL, NULL),
(311, '2026-04-17 15:00:00', 'Solicita nueva llamada', 53, NULL, NULL, NULL),
(312, '2026-02-23 10:00:00', 'Promesa de pago', 54, NULL, NULL, NULL),
(313, '2026-06-20 15:00:00', 'Contactado', 54, NULL, NULL, NULL),
(314, '2026-10-18 15:00:00', 'Solicita nueva llamada', 54, NULL, NULL, NULL),
(315, '2026-10-27 15:00:00', 'No contesta', 54, NULL, NULL, NULL),
(316, '2026-08-24 15:00:00', 'No contesta', 55, NULL, NULL, NULL),
(317, '2025-12-22 10:00:00', 'Contactado', 55, NULL, NULL, NULL),
(318, '2026-01-17 10:00:00', 'Promesa de pago', 55, NULL, NULL, NULL),
(319, '2026-08-03 15:00:00', 'Solicita nueva llamada', 55, NULL, NULL, NULL),
(320, '2026-02-17 10:00:00', 'Solicita informacion', 56, NULL, NULL, NULL),
(321, '2026-11-15 15:00:00', 'Promesa de pago', 56, NULL, NULL, NULL),
(322, '2026-06-15 10:00:00', 'Solicita informacion', 56, NULL, NULL, NULL),
(323, '2026-09-16 15:00:00', 'Promesa de pago', 56, NULL, NULL, NULL),
(324, '2026-11-16 15:00:00', 'Promesa de pago', 56, NULL, NULL, NULL),
(325, '2026-06-24 15:00:00', 'No contesta', 56, NULL, NULL, NULL),
(326, '2026-04-23 10:00:00', 'Solicita informacion', 57, NULL, NULL, NULL),
(327, '2026-08-17 15:00:00', 'No contesta', 57, NULL, NULL, NULL),
(328, '2026-11-04 15:00:00', 'Solicita nueva llamada', 57, NULL, NULL, NULL),
(329, '2025-12-26 10:00:00', 'Solicita informacion', 57, NULL, NULL, NULL),
(330, '2026-01-19 10:00:00', 'Promesa de pago', 57, NULL, NULL, NULL),
(331, '2026-09-21 15:00:00', 'Contactado', 57, NULL, NULL, NULL),
(332, '2026-01-27 15:00:00', 'Solicita nueva llamada', 57, NULL, NULL, NULL),
(333, '2026-04-19 15:00:00', 'No contesta', 57, NULL, NULL, NULL),
(334, '2026-03-16 15:00:00', 'Solicita nueva llamada', 58, NULL, NULL, NULL),
(335, '2026-10-10 10:00:00', 'Contactado', 58, NULL, NULL, NULL),
(336, '2026-09-29 15:00:00', 'Solicita nueva llamada', 58, NULL, NULL, NULL),
(337, '2026-06-30 10:00:00', 'Contactado', 59, NULL, NULL, NULL),
(338, '2026-08-10 15:00:00', 'Solicita nueva llamada', 59, NULL, NULL, NULL),
(339, '2026-05-29 15:00:00', 'No contesta', 59, NULL, NULL, NULL),
(340, '2026-06-19 10:00:00', 'Promesa de pago', 59, NULL, NULL, NULL),
(341, '2026-07-20 10:00:00', 'Promesa de pago', 59, NULL, NULL, NULL),
(342, '2026-11-17 15:00:00', 'Solicita nueva llamada', 59, NULL, NULL, NULL),
(343, '2026-10-28 15:00:00', 'Promesa de pago', 59, NULL, NULL, NULL),
(344, '2026-07-20 15:00:00', 'Promesa de pago', 59, NULL, NULL, NULL),
(345, '2026-08-30 10:00:00', 'Contactado', 60, NULL, NULL, NULL),
(346, '2026-07-19 15:00:00', 'Promesa de pago', 60, NULL, NULL, NULL),
(347, '2026-08-15 15:00:00', 'No contesta', 60, NULL, NULL, NULL),
(348, '2026-10-30 15:00:00', 'Solicita nueva llamada', 60, NULL, NULL, NULL),
(349, '2026-05-04 10:00:00', 'Promesa de pago', 61, NULL, NULL, NULL),
(350, '2026-06-02 10:00:00', 'Solicita informacion', 61, NULL, NULL, NULL),
(351, '2026-10-02 15:00:00', 'Contactado', 61, NULL, NULL, NULL),
(352, '2026-07-31 15:00:00', 'Solicita nueva llamada', 61, NULL, NULL, NULL),
(353, '2026-10-14 15:00:00', 'Contactado', 61, NULL, NULL, NULL),
(354, '2026-08-19 10:00:00', 'Solicita informacion', 61, NULL, NULL, NULL),
(355, '2026-10-26 15:00:00', 'Contactado', 61, NULL, NULL, NULL),
(356, '2026-10-24 10:00:00', 'Solicita informacion', 62, NULL, NULL, NULL),
(357, '2026-10-03 15:00:00', 'Contactado', 62, NULL, NULL, NULL),
(358, '2026-10-11 15:00:00', 'No contesta', 62, NULL, NULL, NULL),
(359, '2026-06-28 10:00:00', 'Solicita informacion', 62, NULL, NULL, NULL),
(360, '2026-11-15 15:00:00', 'No contesta', 62, NULL, NULL, NULL),
(361, '2026-10-27 15:00:00', 'Contactado', 62, NULL, NULL, NULL),
(362, '2026-06-29 15:00:00', 'Contactado', 62, NULL, NULL, NULL),
(363, '2026-02-05 10:00:00', 'Contactado', 63, NULL, NULL, NULL),
(364, '2026-09-07 15:00:00', 'Solicita nueva llamada', 63, NULL, NULL, NULL),
(365, '2026-07-15 15:00:00', 'Solicita nueva llamada', 63, NULL, NULL, NULL),
(366, '2026-07-06 15:00:00', 'Solicita nueva llamada', 63, NULL, NULL, NULL),
(367, '2026-04-04 10:00:00', 'Contactado', 63, NULL, NULL, NULL),
(368, '2026-08-26 15:00:00', 'Promesa de pago', 63, NULL, NULL, NULL),
(369, '2026-04-01 15:00:00', 'No contesta', 63, NULL, NULL, NULL),
(370, '2026-02-16 15:00:00', 'Promesa de pago', 63, NULL, NULL, NULL),
(371, '2026-05-26 10:00:00', 'Promesa de pago', 64, NULL, NULL, NULL),
(372, '2026-06-28 10:00:00', 'Contactado', 64, NULL, NULL, NULL),
(373, '2026-06-20 15:00:00', 'Contactado', 64, NULL, NULL, NULL),
(374, '2026-08-04 15:00:00', 'Promesa de pago', 64, NULL, NULL, NULL),
(375, '2026-08-20 15:00:00', 'Contactado', 64, NULL, NULL, NULL),
(376, '2026-08-30 10:00:00', 'Solicita informacion', 65, NULL, NULL, NULL),
(377, '2026-09-22 15:00:00', 'No contesta', 65, NULL, NULL, NULL),
(378, '2026-06-01 10:00:00', 'Contactado', 65, NULL, NULL, NULL),
(379, '2026-07-09 15:00:00', 'Solicita nueva llamada', 65, NULL, NULL, NULL),
(380, '2026-07-24 15:00:00', 'Solicita nueva llamada', 65, NULL, NULL, NULL),
(381, '2026-04-28 15:00:00', 'Promesa de pago', 65, NULL, NULL, NULL),
(382, '2026-05-14 10:00:00', 'Contactado', 66, NULL, NULL, NULL),
(383, '2026-06-29 15:00:00', 'No contesta', 66, NULL, NULL, NULL),
(384, '2026-10-13 15:00:00', 'No contesta', 66, NULL, NULL, NULL),
(385, '2026-10-13 15:00:00', 'Contactado', 66, NULL, NULL, NULL),
(386, '2026-06-25 10:00:00', 'Solicita informacion', 66, NULL, NULL, NULL),
(387, '2026-07-19 10:00:00', 'Contactado', 66, NULL, NULL, NULL),
(388, '2026-08-21 15:00:00', 'Solicita nueva llamada', 66, NULL, NULL, NULL),
(389, '2026-06-06 10:00:00', 'Promesa de pago', 67, NULL, NULL, NULL),
(390, '2026-11-05 15:00:00', 'Contactado', 67, NULL, NULL, NULL),
(391, '2026-09-23 15:00:00', 'No contesta', 67, NULL, NULL, NULL),
(392, '2026-10-30 15:00:00', 'Solicita nueva llamada', 67, NULL, NULL, NULL),
(393, '2026-04-11 10:00:00', 'Solicita informacion', 67, NULL, NULL, NULL),
(394, '2026-05-07 10:00:00', 'Solicita informacion', 67, NULL, NULL, NULL),
(395, '2026-03-29 15:00:00', 'No contesta', 67, NULL, NULL, NULL),
(396, '2026-11-18 15:00:00', 'Solicita nueva llamada', 68, NULL, NULL, NULL),
(397, '2026-10-23 10:00:00', 'Contactado', 68, NULL, NULL, NULL),
(398, '2026-11-15 15:00:00', 'No contesta', 68, NULL, NULL, NULL),
(399, '2026-10-10 15:00:00', 'Contactado', 68, NULL, NULL, NULL),
(400, '2026-11-21 15:00:00', 'No contesta', 68, NULL, NULL, NULL),
(401, '2026-06-28 10:00:00', 'Contactado', 69, NULL, NULL, NULL),
(402, '2026-09-15 15:00:00', 'Contactado', 69, NULL, NULL, NULL),
(403, '2026-06-14 15:00:00', 'Solicita nueva llamada', 69, NULL, NULL, NULL),
(404, '2026-06-28 10:00:00', 'Contactado', 69, NULL, NULL, NULL),
(405, '2026-07-17 10:00:00', 'Promesa de pago', 69, NULL, NULL, NULL),
(406, '2026-06-12 15:00:00', 'Solicita nueva llamada', 69, NULL, NULL, NULL),
(407, '2026-09-18 15:00:00', 'No contesta', 69, NULL, NULL, NULL),
(408, '2026-09-11 15:00:00', 'No contesta', 69, NULL, NULL, NULL),
(409, '2026-09-26 10:00:00', 'Promesa de pago', 70, NULL, NULL, NULL),
(410, '2026-10-17 10:00:00', 'Contactado', 70, NULL, NULL, NULL),
(411, '2026-10-01 15:00:00', 'Contactado', 70, NULL, NULL, NULL),
(412, '2026-11-06 15:00:00', 'No contesta', 70, NULL, NULL, NULL),
(413, '2026-11-18 15:00:00', 'Promesa de pago', 70, NULL, NULL, NULL),
(414, '2026-09-03 15:00:00', 'No contesta', 70, NULL, NULL, NULL),
(415, '2026-03-06 15:00:00', 'Solicita nueva llamada', 70, NULL, NULL, NULL),
(416, '2026-04-01 10:00:00', 'Promesa de pago', 71, NULL, NULL, NULL),
(417, '2026-09-20 15:00:00', 'Solicita nueva llamada', 71, NULL, NULL, NULL),
(418, '2026-11-15 15:00:00', 'Solicita nueva llamada', 71, NULL, NULL, NULL),
(419, '2026-05-14 15:00:00', 'Solicita nueva llamada', 71, NULL, NULL, NULL),
(420, '2026-10-31 15:00:00', 'No contesta', 71, NULL, NULL, NULL),
(421, '2026-10-28 15:00:00', 'Solicita nueva llamada', 71, NULL, NULL, NULL),
(422, '2026-11-20 15:00:00', 'No contesta', 72, NULL, NULL, NULL),
(423, '2025-12-27 10:00:00', 'Promesa de pago', 72, NULL, NULL, NULL),
(424, '2026-01-24 10:00:00', 'Contactado', 72, NULL, NULL, NULL),
(425, '2026-09-13 15:00:00', 'Promesa de pago', 72, NULL, NULL, NULL),
(426, '2026-07-03 15:00:00', 'Promesa de pago', 72, NULL, NULL, NULL),
(427, '2026-04-16 15:00:00', 'Promesa de pago', 72, NULL, NULL, NULL),
(428, '2026-01-30 10:00:00', 'Promesa de pago', 73, NULL, NULL, NULL),
(429, '2026-03-06 10:00:00', 'Contactado', 73, NULL, NULL, NULL),
(430, '2026-05-18 15:00:00', 'Contactado', 73, NULL, NULL, NULL),
(431, '2026-05-04 15:00:00', 'Solicita nueva llamada', 73, NULL, NULL, NULL),
(432, '2026-01-21 15:00:00', 'Solicita nueva llamada', 73, NULL, NULL, NULL),
(433, '2026-09-10 10:00:00', 'Solicita informacion', 73, NULL, NULL, NULL),
(434, '2026-11-16 15:00:00', 'Promesa de pago', 73, NULL, NULL, NULL),
(435, '2026-10-14 15:00:00', 'Solicita nueva llamada', 73, NULL, NULL, NULL),
(436, '2026-10-11 15:00:00', 'Contactado', 73, NULL, NULL, NULL),
(437, '2026-07-16 10:00:00', 'Solicita informacion', 74, NULL, NULL, NULL),
(438, '2026-11-01 15:00:00', 'Promesa de pago', 74, NULL, NULL, NULL),
(439, '2026-11-07 15:00:00', 'Solicita nueva llamada', 74, NULL, NULL, NULL),
(440, '2026-03-19 10:00:00', 'Solicita informacion', 74, NULL, NULL, NULL),
(441, '2026-05-09 15:00:00', 'No contesta', 74, NULL, NULL, NULL),
(442, '2026-05-22 10:00:00', 'Contactado', 75, NULL, NULL, NULL),
(443, '2026-06-06 10:00:00', 'Promesa de pago', 75, NULL, NULL, NULL),
(444, '2026-09-23 15:00:00', 'Solicita nueva llamada', 75, NULL, NULL, NULL),
(445, '2026-07-18 15:00:00', 'Solicita nueva llamada', 75, NULL, NULL, NULL),
(446, '2026-07-17 10:00:00', 'Solicita informacion', 75, NULL, NULL, NULL),
(447, '2026-08-10 10:00:00', 'Contactado', 75, NULL, NULL, NULL),
(448, '2026-10-27 15:00:00', 'Solicita nueva llamada', 75, NULL, NULL, NULL),
(449, '2026-08-25 15:00:00', 'Solicita nueva llamada', 76, NULL, NULL, NULL),
(450, '2026-06-18 10:00:00', 'Promesa de pago', 76, NULL, NULL, NULL),
(451, '2026-08-08 15:00:00', 'No contesta', 76, NULL, NULL, NULL),
(452, '2026-07-14 10:00:00', 'Promesa de pago', 77, NULL, NULL, NULL),
(453, '2026-07-23 15:00:00', 'No contesta', 77, NULL, NULL, NULL),
(454, '2026-10-30 15:00:00', 'Solicita nueva llamada', 77, NULL, NULL, NULL),
(455, '2026-08-21 15:00:00', 'Solicita nueva llamada', 77, NULL, NULL, NULL),
(456, '2026-06-04 10:00:00', 'Solicita informacion', 77, NULL, NULL, NULL),
(457, '2026-06-23 10:00:00', 'Promesa de pago', 77, NULL, NULL, NULL),
(458, '2026-06-03 15:00:00', 'Promesa de pago', 77, NULL, NULL, NULL),
(459, '2026-08-16 15:00:00', 'Promesa de pago', 78, NULL, NULL, NULL),
(460, '2026-02-14 15:00:00', 'Promesa de pago', 78, NULL, NULL, NULL),
(461, '2026-05-18 15:00:00', 'No contesta', 78, NULL, NULL, NULL),
(462, '2026-06-21 15:00:00', 'No contesta', 78, NULL, NULL, NULL),
(463, '2026-02-04 10:00:00', 'Promesa de pago', 79, NULL, NULL, NULL),
(464, '2026-03-05 15:00:00', 'Contactado', 79, NULL, NULL, NULL),
(465, '2026-07-23 15:00:00', 'No contesta', 79, NULL, NULL, NULL),
(466, '2026-11-18 15:00:00', 'No contesta', 79, NULL, NULL, NULL),
(467, '2026-09-04 10:00:00', 'Contactado', 79, NULL, NULL, NULL),
(468, '2026-08-27 15:00:00', 'Contactado', 79, NULL, NULL, NULL),
(469, '2026-08-21 15:00:00', 'No contesta', 79, NULL, NULL, NULL),
(470, '2026-06-18 15:00:00', 'Solicita nueva llamada', 80, NULL, NULL, NULL),
(471, '2026-06-04 15:00:00', 'Contactado', 80, NULL, NULL, NULL),
(472, '2026-09-23 15:00:00', 'No contesta', 80, NULL, NULL, NULL),
(473, '2026-11-04 15:00:00', 'Solicita nueva llamada', 80, NULL, NULL, NULL),
(474, '2026-10-18 15:00:00', 'Contactado', 80, NULL, NULL, NULL),
(475, '2026-10-13 15:00:00', 'Promesa de pago', 80, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `Observacion`
--

CREATE TABLE `Observacion` (
  `id_observacion` int(11) NOT NULL,
  `descripcion` text NOT NULL,
  `fecha` datetime NOT NULL,
  `id_cliente` int(11) NOT NULL,
  `creado_por` int(11) DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL,
  `deleted_by` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `Observacion`
--

INSERT INTO `Observacion` (`id_observacion`, `descripcion`, `fecha`, `id_cliente`, `creado_por`, `deleted_at`, `deleted_by`) VALUES
(1, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-06-24 16:00:00', 1, NULL, NULL, NULL),
(2, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-11-06 16:00:00', 1, NULL, NULL, NULL),
(3, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-04-27 16:00:00', 2, NULL, NULL, NULL),
(4, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-10-09 16:00:00', 2, NULL, NULL, NULL),
(5, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-06-03 16:00:00', 3, NULL, NULL, NULL),
(6, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-11-21 16:00:00', 3, NULL, NULL, NULL),
(7, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-10-06 16:00:00', 4, NULL, NULL, NULL),
(8, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-06-26 16:00:00', 4, NULL, NULL, NULL),
(9, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-05-17 16:00:00', 5, NULL, NULL, NULL),
(10, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-02-07 16:00:00', 5, NULL, NULL, NULL),
(11, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-11-13 16:00:00', 6, NULL, NULL, NULL),
(12, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-08-01 16:00:00', 6, NULL, NULL, NULL),
(13, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-06-22 16:00:00', 7, NULL, NULL, NULL),
(14, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-05-30 16:00:00', 7, NULL, NULL, NULL),
(15, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-11-21 16:00:00', 8, NULL, NULL, NULL),
(16, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-04-26 16:00:00', 8, NULL, NULL, NULL),
(17, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-11-16 16:00:00', 9, NULL, NULL, NULL),
(18, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-10-11 16:00:00', 9, NULL, NULL, NULL),
(19, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-03-05 16:00:00', 10, NULL, NULL, NULL),
(20, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-02-01 16:00:00', 10, NULL, NULL, NULL),
(21, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-05-13 16:00:00', 11, NULL, NULL, NULL),
(22, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-03-19 16:00:00', 11, NULL, NULL, NULL),
(23, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-11-21 16:00:00', 12, NULL, NULL, NULL),
(24, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-09-24 16:00:00', 12, NULL, NULL, NULL),
(25, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-03-22 16:00:00', 13, NULL, NULL, NULL),
(26, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-02-22 16:00:00', 13, NULL, NULL, NULL),
(27, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-06-21 16:00:00', 14, NULL, NULL, NULL),
(28, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-09-19 16:00:00', 14, NULL, NULL, NULL),
(29, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-02-24 16:00:00', 15, NULL, NULL, NULL),
(30, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-08-18 16:00:00', 15, NULL, NULL, NULL),
(31, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-11-01 16:00:00', 16, NULL, NULL, NULL),
(32, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-02-07 16:00:00', 16, NULL, NULL, NULL),
(33, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-01-27 16:00:00', 17, NULL, NULL, NULL),
(34, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-11-16 16:00:00', 17, NULL, NULL, NULL),
(35, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-10-15 16:00:00', 18, NULL, NULL, NULL),
(36, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-06-11 16:00:00', 18, NULL, NULL, NULL),
(37, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-04-02 16:00:00', 19, NULL, NULL, NULL),
(38, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-09-09 16:00:00', 19, NULL, NULL, NULL),
(39, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-07-30 16:00:00', 20, NULL, NULL, NULL),
(40, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-11-21 16:00:00', 20, NULL, NULL, NULL),
(41, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-06-17 16:00:00', 21, NULL, NULL, NULL),
(42, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-07-21 16:00:00', 21, NULL, NULL, NULL),
(43, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-10-27 16:00:00', 22, NULL, NULL, NULL),
(44, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-05-25 16:00:00', 22, NULL, NULL, NULL),
(45, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-01-21 16:00:00', 23, NULL, NULL, NULL),
(46, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-05-29 16:00:00', 23, NULL, NULL, NULL),
(47, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-09-13 16:00:00', 24, NULL, NULL, NULL),
(48, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-04-10 16:00:00', 24, NULL, NULL, NULL),
(49, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-05-04 16:00:00', 25, NULL, NULL, NULL),
(50, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-06-23 16:00:00', 25, NULL, NULL, NULL),
(51, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-07-28 16:00:00', 26, NULL, NULL, NULL),
(52, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-08-29 16:00:00', 26, NULL, NULL, NULL),
(53, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-10-24 16:00:00', 27, NULL, NULL, NULL),
(54, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-02-27 16:00:00', 27, NULL, NULL, NULL),
(55, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-05-17 16:00:00', 28, NULL, NULL, NULL),
(56, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-11-21 16:00:00', 28, NULL, NULL, NULL),
(57, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-11-14 16:00:00', 29, NULL, NULL, NULL),
(58, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-10-16 16:00:00', 29, NULL, NULL, NULL),
(59, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-09-17 16:00:00', 30, NULL, NULL, NULL),
(60, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-04-07 16:00:00', 30, NULL, NULL, NULL),
(61, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-08-01 16:00:00', 31, NULL, NULL, NULL),
(62, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-03-17 16:00:00', 31, NULL, NULL, NULL),
(63, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-02-18 16:00:00', 32, NULL, NULL, NULL),
(64, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-05-08 16:00:00', 32, NULL, NULL, NULL),
(65, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-09-02 16:00:00', 33, NULL, NULL, NULL),
(66, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-04-21 16:00:00', 33, NULL, NULL, NULL),
(67, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-08-17 16:00:00', 34, NULL, NULL, NULL),
(68, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-06-16 16:00:00', 34, NULL, NULL, NULL),
(69, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-08-21 16:00:00', 35, NULL, NULL, NULL),
(70, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2025-12-31 16:00:00', 35, NULL, NULL, NULL),
(71, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-09-05 16:00:00', 36, NULL, NULL, NULL),
(72, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-04-22 16:00:00', 36, NULL, NULL, NULL),
(73, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-10-31 16:00:00', 37, NULL, NULL, NULL),
(74, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-08-14 16:00:00', 37, NULL, NULL, NULL),
(75, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-10-16 16:00:00', 38, NULL, NULL, NULL),
(76, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-07-28 16:00:00', 38, NULL, NULL, NULL),
(77, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-07-20 16:00:00', 39, NULL, NULL, NULL),
(78, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-11-12 16:00:00', 39, NULL, NULL, NULL),
(79, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-01-29 16:00:00', 40, NULL, NULL, NULL),
(80, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-05-05 16:00:00', 40, NULL, NULL, NULL),
(81, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-06-10 16:00:00', 41, NULL, NULL, NULL),
(82, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-08-14 16:00:00', 41, NULL, NULL, NULL),
(83, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-09-16 16:00:00', 42, NULL, NULL, NULL),
(84, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-05-17 16:00:00', 42, NULL, NULL, NULL),
(85, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-01-20 16:00:00', 43, NULL, NULL, NULL),
(86, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-05-11 16:00:00', 43, NULL, NULL, NULL),
(87, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-08-06 16:00:00', 44, NULL, NULL, NULL),
(88, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-07-22 16:00:00', 44, NULL, NULL, NULL),
(89, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-01-07 16:00:00', 45, NULL, NULL, NULL),
(90, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-11-21 16:00:00', 45, NULL, NULL, NULL),
(91, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-06-21 16:00:00', 46, NULL, NULL, NULL),
(92, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-09-11 16:00:00', 46, NULL, NULL, NULL),
(93, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-04-26 16:00:00', 47, NULL, NULL, NULL),
(94, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-06-06 16:00:00', 47, NULL, NULL, NULL),
(95, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-09-09 16:00:00', 48, NULL, NULL, NULL),
(96, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-06-12 16:00:00', 48, NULL, NULL, NULL),
(97, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-07-21 16:00:00', 49, NULL, NULL, NULL),
(98, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-05-14 16:00:00', 49, NULL, NULL, NULL),
(99, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-04-15 16:00:00', 50, NULL, NULL, NULL),
(100, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-05-14 16:00:00', 50, NULL, NULL, NULL),
(101, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-08-16 16:00:00', 51, NULL, NULL, NULL),
(102, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-10-15 16:00:00', 51, NULL, NULL, NULL),
(103, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-09-13 16:00:00', 52, NULL, NULL, NULL),
(104, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-05-14 16:00:00', 52, NULL, NULL, NULL),
(105, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-10-07 16:00:00', 53, NULL, NULL, NULL),
(106, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-05-26 16:00:00', 53, NULL, NULL, NULL),
(107, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-04-04 16:00:00', 54, NULL, NULL, NULL),
(108, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-11-07 16:00:00', 54, NULL, NULL, NULL),
(109, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-09-17 16:00:00', 55, NULL, NULL, NULL),
(110, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-01-18 16:00:00', 55, NULL, NULL, NULL),
(111, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-04-03 16:00:00', 56, NULL, NULL, NULL),
(112, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-07-17 16:00:00', 56, NULL, NULL, NULL),
(113, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-05-19 16:00:00', 57, NULL, NULL, NULL),
(114, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-01-13 16:00:00', 57, NULL, NULL, NULL),
(115, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-03-30 16:00:00', 58, NULL, NULL, NULL),
(116, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-10-27 16:00:00', 58, NULL, NULL, NULL),
(117, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-07-07 16:00:00', 59, NULL, NULL, NULL),
(118, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-08-13 16:00:00', 59, NULL, NULL, NULL),
(119, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-09-12 16:00:00', 60, NULL, NULL, NULL),
(120, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-11-21 16:00:00', 60, NULL, NULL, NULL),
(121, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-06-06 16:00:00', 61, NULL, NULL, NULL),
(122, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-09-03 16:00:00', 61, NULL, NULL, NULL),
(123, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-10-13 16:00:00', 62, NULL, NULL, NULL),
(124, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-07-11 16:00:00', 62, NULL, NULL, NULL),
(125, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-02-26 16:00:00', 63, NULL, NULL, NULL),
(126, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-03-30 16:00:00', 63, NULL, NULL, NULL),
(127, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-07-10 16:00:00', 64, NULL, NULL, NULL),
(128, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-05-19 16:00:00', 64, NULL, NULL, NULL),
(129, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-09-27 16:00:00', 65, NULL, NULL, NULL),
(130, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-05-17 16:00:00', 65, NULL, NULL, NULL),
(131, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-06-12 16:00:00', 66, NULL, NULL, NULL),
(132, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-07-05 16:00:00', 66, NULL, NULL, NULL),
(133, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-06-04 16:00:00', 67, NULL, NULL, NULL),
(134, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-04-23 16:00:00', 67, NULL, NULL, NULL),
(135, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-11-18 16:00:00', 68, NULL, NULL, NULL),
(136, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-11-21 16:00:00', 68, NULL, NULL, NULL),
(137, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-07-11 16:00:00', 69, NULL, NULL, NULL),
(138, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-08-09 16:00:00', 69, NULL, NULL, NULL),
(139, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-11-06 16:00:00', 70, NULL, NULL, NULL),
(140, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-01-31 16:00:00', 70, NULL, NULL, NULL),
(141, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-04-11 16:00:00', 71, NULL, NULL, NULL),
(142, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-06-26 16:00:00', 71, NULL, NULL, NULL),
(143, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-06-02 16:00:00', 72, NULL, NULL, NULL),
(144, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-01-31 16:00:00', 72, NULL, NULL, NULL),
(145, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-03-21 16:00:00', 73, NULL, NULL, NULL),
(146, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-10-29 16:00:00', 73, NULL, NULL, NULL),
(147, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-08-13 16:00:00', 74, NULL, NULL, NULL),
(148, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-03-14 16:00:00', 74, NULL, NULL, NULL),
(149, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-06-04 16:00:00', 75, NULL, NULL, NULL),
(150, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-08-13 16:00:00', 75, NULL, NULL, NULL),
(151, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-01-24 16:00:00', 76, NULL, NULL, NULL),
(152, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-08-02 16:00:00', 76, NULL, NULL, NULL),
(153, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-07-26 16:00:00', 77, NULL, NULL, NULL),
(154, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-06-13 16:00:00', 77, NULL, NULL, NULL),
(155, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-03-22 16:00:00', 78, NULL, NULL, NULL),
(156, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-05-31 16:00:00', 78, NULL, NULL, NULL),
(157, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-03-25 16:00:00', 79, NULL, NULL, NULL),
(158, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-10-12 16:00:00', 79, NULL, NULL, NULL),
(159, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-06-08 16:00:00', 80, NULL, NULL, NULL),
(160, 'SIMULACION: seguimiento de cuenta; no representa un contacto real.', '2026-11-18 16:00:00', 80, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `Pago`
--

CREATE TABLE `Pago` (
  `id_pago` int(11) NOT NULL,
  `monto` decimal(10,2) NOT NULL,
  `fecha` date NOT NULL,
  `metodo` varchar(50) DEFAULT NULL,
  `id_documento` int(11) DEFAULT NULL,
  `id_honorario` int(11) NOT NULL,
  `creado_por` int(11) DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL,
  `deleted_by` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `Pago`
--

INSERT INTO `Pago` (`id_pago`, `monto`, `fecha`, `metodo`, `id_documento`, `id_honorario`, `creado_por`, `deleted_at`, `deleted_by`) VALUES
(1, 390.00, '2026-09-28', 'Efectivo', NULL, 2, NULL, NULL, NULL),
(2, 585.00, '2026-10-15', 'Transferencia', NULL, 2, NULL, NULL, NULL),
(3, 150.00, '2026-04-18', 'Transferencia', NULL, 3, NULL, NULL, NULL),
(4, 225.00, '2026-05-12', 'Transferencia', NULL, 3, NULL, NULL, NULL),
(5, 100.00, '2026-08-27', 'Cheque', NULL, 4, NULL, NULL, NULL),
(6, 150.00, '2026-09-16', 'Transferencia', NULL, 4, NULL, NULL, NULL),
(7, 255.00, '2026-04-18', 'Cheque', NULL, 5, NULL, NULL, NULL),
(8, 382.50, '2026-05-16', 'Efectivo', NULL, 5, NULL, NULL, NULL),
(9, 210.00, '2026-11-14', 'Efectivo', NULL, 6, NULL, NULL, NULL),
(10, 368.75, '2026-05-31', 'Efectivo', NULL, 8, NULL, NULL, NULL),
(11, 295.00, '2026-05-09', 'Efectivo', NULL, 9, NULL, NULL, NULL),
(12, 442.50, '2026-06-07', 'Cheque', NULL, 9, NULL, NULL, NULL),
(13, 162.50, '2026-01-01', 'Cheque', NULL, 10, NULL, NULL, NULL),
(14, 175.00, '2026-10-20', 'Transferencia', NULL, 11, NULL, NULL, NULL),
(15, 262.50, '2026-11-17', 'Transferencia', NULL, 11, NULL, NULL, NULL),
(16, 345.00, '2026-06-28', 'Efectivo', NULL, 12, NULL, NULL, NULL),
(17, 517.50, '2026-07-10', 'Efectivo', NULL, 12, NULL, NULL, NULL),
(18, 215.00, '2026-06-16', 'Transferencia', NULL, 13, NULL, NULL, NULL),
(19, 322.50, '2026-07-01', 'Transferencia', NULL, 13, NULL, NULL, NULL),
(20, 443.75, '2026-11-05', 'Transferencia', NULL, 15, NULL, NULL, NULL),
(21, 400.00, '2026-03-31', 'Efectivo', NULL, 16, NULL, NULL, NULL),
(22, 600.00, '2026-04-30', 'Cheque', NULL, 16, NULL, NULL, NULL),
(23, 243.75, '2026-10-08', 'Efectivo', NULL, 17, NULL, NULL, NULL),
(24, 100.00, '2026-09-15', 'Cheque', NULL, 18, NULL, NULL, NULL),
(25, 150.00, '2026-10-15', 'Efectivo', NULL, 18, NULL, NULL, NULL),
(26, 362.50, '2026-01-02', 'Efectivo', NULL, 20, NULL, NULL, NULL),
(27, 181.25, '2026-02-11', 'Efectivo', NULL, 22, NULL, NULL, NULL),
(28, 35.00, '2026-10-13', 'Transferencia', NULL, 23, NULL, NULL, NULL),
(29, 52.50, '2026-11-13', 'Cheque', NULL, 23, NULL, NULL, NULL),
(30, 220.00, '2026-09-19', 'Cheque', NULL, 24, NULL, NULL, NULL),
(31, 330.00, '2026-10-15', 'Efectivo', NULL, 24, NULL, NULL, NULL),
(32, 356.25, '2026-01-07', 'Cheque', NULL, 26, NULL, NULL, NULL),
(33, 400.00, '2026-05-13', 'Efectivo', NULL, 27, NULL, NULL, NULL),
(34, 600.00, '2026-06-04', 'Cheque', NULL, 27, NULL, NULL, NULL),
(35, 440.00, '2026-08-02', 'Cheque', NULL, 28, NULL, NULL, NULL),
(36, 660.00, '2026-09-03', 'Transferencia', NULL, 28, NULL, NULL, NULL),
(37, 90.00, '2026-02-12', 'Transferencia', NULL, 29, NULL, NULL, NULL),
(38, 135.00, '2026-03-04', 'Cheque', NULL, 29, NULL, NULL, NULL),
(39, 630.00, '2026-07-10', 'Transferencia', NULL, 30, NULL, NULL, NULL),
(40, 945.00, '2026-08-06', 'Transferencia', NULL, 30, NULL, NULL, NULL),
(41, 168.75, '2026-01-22', 'Efectivo', NULL, 32, NULL, NULL, NULL),
(42, 400.00, '2026-01-08', 'Efectivo', NULL, 33, NULL, NULL, NULL),
(43, 170.00, '2026-10-30', 'Cheque', NULL, 34, NULL, NULL, NULL),
(44, 393.75, '2026-09-12', 'Cheque', NULL, 35, NULL, NULL, NULL),
(45, 230.00, '2026-03-08', 'Cheque', NULL, 37, NULL, NULL, NULL),
(46, 345.00, '2026-04-08', 'Transferencia', NULL, 37, NULL, NULL, NULL),
(47, 225.00, '2026-07-27', 'Efectivo', NULL, 38, NULL, NULL, NULL),
(48, 337.50, '2026-08-29', 'Transferencia', NULL, 38, NULL, NULL, NULL),
(49, 131.25, '2026-07-05', 'Cheque', NULL, 39, NULL, NULL, NULL),
(50, 331.25, '2026-10-27', 'Efectivo', NULL, 40, NULL, NULL, NULL),
(51, 660.00, '2026-06-24', 'Efectivo', NULL, 42, NULL, NULL, NULL),
(52, 990.00, '2026-07-19', 'Cheque', NULL, 42, NULL, NULL, NULL),
(53, 450.00, '2026-04-27', 'Transferencia', NULL, 44, NULL, NULL, NULL),
(54, 675.00, '2026-05-24', 'Cheque', NULL, 44, NULL, NULL, NULL),
(55, 70.00, '2026-02-27', 'Transferencia', NULL, 48, NULL, NULL, NULL),
(56, 105.00, '2026-03-25', 'Transferencia', NULL, 48, NULL, NULL, NULL),
(57, 56.25, '2026-05-19', 'Cheque', NULL, 50, NULL, NULL, NULL),
(58, 225.00, '2026-06-13', 'Efectivo', NULL, 51, NULL, NULL, NULL),
(59, 337.50, '2026-07-18', 'Transferencia', NULL, 51, NULL, NULL, NULL),
(60, 255.00, '2026-08-16', 'Cheque', NULL, 52, NULL, NULL, NULL),
(61, 382.50, '2026-09-19', 'Transferencia', NULL, 52, NULL, NULL, NULL),
(62, 187.50, '2026-09-20', 'Cheque', NULL, 53, NULL, NULL, NULL),
(63, 700.00, '2026-01-28', 'Cheque', NULL, 54, NULL, NULL, NULL),
(64, 1050.00, '2026-02-25', 'Cheque', NULL, 54, NULL, NULL, NULL),
(65, 330.00, '2026-10-23', 'Transferencia', NULL, 56, NULL, NULL, NULL),
(66, 495.00, '2026-11-21', 'Efectivo', NULL, 56, NULL, NULL, NULL),
(67, 90.00, '2026-10-05', 'Cheque', NULL, 57, NULL, NULL, NULL),
(68, 135.00, '2026-10-29', 'Cheque', NULL, 57, NULL, NULL, NULL),
(69, 295.00, '2026-08-12', 'Transferencia', NULL, 59, NULL, NULL, NULL),
(70, 442.50, '2026-09-04', 'Cheque', NULL, 59, NULL, NULL, NULL),
(71, 206.25, '2026-03-21', 'Efectivo', NULL, 60, NULL, NULL, NULL),
(72, 180.00, '2026-06-24', 'Cheque', NULL, 61, NULL, NULL, NULL),
(73, 270.00, '2026-07-15', 'Cheque', NULL, 61, NULL, NULL, NULL),
(74, 700.00, '2026-02-17', 'Transferencia', NULL, 62, NULL, NULL, NULL),
(75, 1050.00, '2026-03-19', 'Efectivo', NULL, 62, NULL, NULL, NULL),
(76, 690.00, '2026-01-26', 'Cheque', NULL, 63, NULL, NULL, NULL),
(77, 1035.00, '2026-02-23', 'Transferencia', NULL, 63, NULL, NULL, NULL),
(78, 81.25, '2026-04-05', 'Transferencia', NULL, 64, NULL, NULL, NULL),
(79, 237.50, '2026-07-20', 'Efectivo', NULL, 65, NULL, NULL, NULL),
(80, 200.00, '2026-03-11', 'Efectivo', NULL, 66, NULL, NULL, NULL),
(81, 300.00, '2026-04-12', 'Transferencia', NULL, 66, NULL, NULL, NULL),
(82, 255.00, '2026-07-15', 'Efectivo', NULL, 67, NULL, NULL, NULL),
(83, 382.50, '2026-08-14', 'Cheque', NULL, 67, NULL, NULL, NULL),
(84, 170.00, '2026-05-23', 'Transferencia', NULL, 68, NULL, NULL, NULL),
(85, 255.00, '2026-06-13', 'Cheque', NULL, 68, NULL, NULL, NULL),
(86, 412.50, '2026-07-12', 'Transferencia', NULL, 69, NULL, NULL, NULL),
(87, 318.75, '2025-12-23', 'Efectivo', NULL, 70, NULL, NULL, NULL),
(88, 360.00, '2026-08-06', 'Transferencia', NULL, 71, NULL, NULL, NULL),
(89, 540.00, '2026-09-09', 'Cheque', NULL, 71, NULL, NULL, NULL),
(90, 50.00, '2026-03-06', 'Cheque', NULL, 72, NULL, NULL, NULL),
(91, 295.00, '2026-06-28', 'Transferencia', NULL, 74, NULL, NULL, NULL),
(92, 442.50, '2026-07-28', 'Efectivo', NULL, 74, NULL, NULL, NULL),
(93, 200.00, '2026-09-07', 'Cheque', NULL, 75, NULL, NULL, NULL),
(94, 300.00, '2026-09-23', 'Cheque', NULL, 75, NULL, NULL, NULL),
(95, 195.00, '2026-06-22', 'Cheque', NULL, 76, NULL, NULL, NULL),
(96, 292.50, '2026-07-08', 'Cheque', NULL, 76, NULL, NULL, NULL),
(97, 380.00, '2026-09-26', 'Cheque', NULL, 78, NULL, NULL, NULL),
(98, 570.00, '2026-10-21', 'Cheque', NULL, 78, NULL, NULL, NULL),
(99, 160.00, '2026-01-17', 'Cheque', NULL, 79, NULL, NULL, NULL),
(100, 240.00, '2026-02-07', 'Efectivo', NULL, 79, NULL, NULL, NULL),
(101, 100.00, '2026-07-09', 'Efectivo', NULL, 82, NULL, NULL, NULL),
(102, 150.00, '2026-07-29', 'Efectivo', NULL, 82, NULL, NULL, NULL),
(103, 730.00, '2026-09-12', 'Cheque', NULL, 83, NULL, NULL, NULL),
(104, 1095.00, '2026-09-27', 'Cheque', NULL, 83, NULL, NULL, NULL),
(105, 190.00, '2026-04-06', 'Transferencia', NULL, 86, NULL, NULL, NULL),
(106, 285.00, '2026-04-24', 'Transferencia', NULL, 86, NULL, NULL, NULL),
(107, 640.00, '2026-06-27', 'Cheque', NULL, 87, NULL, NULL, NULL),
(108, 960.00, '2026-07-18', 'Efectivo', NULL, 87, NULL, NULL, NULL),
(109, 215.00, '2025-12-20', 'Efectivo', NULL, 89, NULL, NULL, NULL),
(110, 322.50, '2026-01-19', 'Efectivo', NULL, 89, NULL, NULL, NULL),
(111, 406.25, '2026-11-04', 'Cheque', NULL, 90, NULL, NULL, NULL),
(112, 360.00, '2026-05-18', 'Cheque', NULL, 91, NULL, NULL, NULL),
(113, 540.00, '2026-06-04', 'Transferencia', NULL, 91, NULL, NULL, NULL),
(114, 480.00, '2026-09-04', 'Cheque', NULL, 92, NULL, NULL, NULL),
(115, 720.00, '2026-09-22', 'Transferencia', NULL, 92, NULL, NULL, NULL),
(116, 125.00, '2026-04-21', 'Transferencia', NULL, 93, NULL, NULL, NULL),
(117, 187.50, '2026-05-04', 'Efectivo', NULL, 93, NULL, NULL, NULL),
(118, 365.00, '2026-05-21', 'Efectivo', NULL, 94, NULL, NULL, NULL),
(119, 547.50, '2026-06-25', 'Cheque', NULL, 94, NULL, NULL, NULL),
(120, 431.25, '2026-05-14', 'Transferencia', NULL, 96, NULL, NULL, NULL),
(121, 270.00, '2026-04-21', 'Efectivo', NULL, 98, NULL, NULL, NULL),
(122, 405.00, '2026-05-06', 'Cheque', NULL, 98, NULL, NULL, NULL),
(123, 468.75, '2026-03-22', 'Efectivo', NULL, 99, NULL, NULL, NULL),
(124, 431.25, '2026-03-28', 'Efectivo', NULL, 100, NULL, NULL, NULL),
(125, 280.00, '2026-07-27', 'Transferencia', NULL, 101, NULL, NULL, NULL),
(126, 420.00, '2026-08-13', 'Cheque', NULL, 101, NULL, NULL, NULL),
(127, 530.00, '2026-10-10', 'Efectivo', NULL, 102, NULL, NULL, NULL),
(128, 795.00, '2026-11-04', 'Transferencia', NULL, 102, NULL, NULL, NULL),
(129, 225.00, '2026-08-30', 'Efectivo', NULL, 103, NULL, NULL, NULL),
(130, 337.50, '2026-10-04', 'Efectivo', NULL, 103, NULL, NULL, NULL),
(131, 300.00, '2026-04-12', 'Efectivo', NULL, 104, NULL, NULL, NULL),
(132, 450.00, '2026-05-15', 'Transferencia', NULL, 104, NULL, NULL, NULL),
(133, 206.25, '2026-09-11', 'Cheque', NULL, 105, NULL, NULL, NULL),
(134, 293.75, '2026-04-10', 'Cheque', NULL, 106, NULL, NULL, NULL),
(135, 420.00, '2026-02-24', 'Efectivo', NULL, 107, NULL, NULL, NULL),
(136, 630.00, '2026-03-16', 'Cheque', NULL, 107, NULL, NULL, NULL),
(137, 255.00, '2026-10-28', 'Cheque', NULL, 108, NULL, NULL, NULL),
(138, 382.50, '2026-11-17', 'Transferencia', NULL, 108, NULL, NULL, NULL),
(139, 650.00, '2025-12-26', 'Transferencia', NULL, 110, NULL, NULL, NULL),
(140, 975.00, '2026-01-19', 'Efectivo', NULL, 110, NULL, NULL, NULL),
(141, 225.00, '2026-02-22', 'Cheque', NULL, 111, NULL, NULL, NULL),
(142, 125.00, '2026-06-21', 'Cheque', NULL, 112, NULL, NULL, NULL),
(143, 187.50, '2026-07-23', 'Efectivo', NULL, 112, NULL, NULL, NULL),
(144, 370.00, '2026-04-13', 'Efectivo', NULL, 113, NULL, NULL, NULL),
(145, 555.00, '2026-04-30', 'Transferencia', NULL, 113, NULL, NULL, NULL),
(146, 510.00, '2025-12-29', 'Cheque', NULL, 114, NULL, NULL, NULL),
(147, 765.00, '2026-01-24', 'Cheque', NULL, 114, NULL, NULL, NULL),
(148, 456.25, '2026-10-16', 'Cheque', NULL, 116, NULL, NULL, NULL),
(149, 310.00, '2026-06-09', 'Cheque', NULL, 117, NULL, NULL, NULL),
(150, 465.00, '2026-07-05', 'Cheque', NULL, 117, NULL, NULL, NULL),
(151, 210.00, '2026-06-26', 'Transferencia', NULL, 118, NULL, NULL, NULL),
(152, 315.00, '2026-07-23', 'Cheque', NULL, 118, NULL, NULL, NULL),
(153, 245.00, '2026-08-04', 'Efectivo', NULL, 119, NULL, NULL, NULL),
(154, 367.50, '2026-09-01', 'Efectivo', NULL, 119, NULL, NULL, NULL),
(155, 60.00, '2026-05-05', 'Transferencia', NULL, 121, NULL, NULL, NULL),
(156, 90.00, '2026-06-05', 'Cheque', NULL, 121, NULL, NULL, NULL),
(157, 50.00, '2026-07-21', 'Cheque', NULL, 122, NULL, NULL, NULL),
(158, 75.00, '2026-08-22', 'Efectivo', NULL, 122, NULL, NULL, NULL),
(159, 325.00, '2026-10-09', 'Transferencia', NULL, 123, NULL, NULL, NULL),
(160, 487.50, '2026-10-27', 'Efectivo', NULL, 123, NULL, NULL, NULL),
(161, 370.00, '2026-07-01', 'Cheque', NULL, 124, NULL, NULL, NULL),
(162, 555.00, '2026-07-27', 'Transferencia', NULL, 124, NULL, NULL, NULL),
(163, 740.00, '2026-02-09', 'Cheque', NULL, 125, NULL, NULL, NULL),
(164, 1110.00, '2026-03-12', 'Transferencia', NULL, 125, NULL, NULL, NULL),
(165, 480.00, '2026-03-08', 'Efectivo', NULL, 126, NULL, NULL, NULL),
(166, 720.00, '2026-04-05', 'Transferencia', NULL, 126, NULL, NULL, NULL),
(167, 370.00, '2026-05-29', 'Cheque', NULL, 127, NULL, NULL, NULL),
(168, 555.00, '2026-07-01', 'Efectivo', NULL, 127, NULL, NULL, NULL),
(169, 190.00, '2026-09-05', 'Efectivo', NULL, 129, NULL, NULL, NULL),
(170, 285.00, '2026-10-01', 'Transferencia', NULL, 129, NULL, NULL, NULL),
(171, 340.00, '2026-05-01', 'Transferencia', NULL, 130, NULL, NULL, NULL),
(172, 510.00, '2026-06-07', 'Transferencia', NULL, 130, NULL, NULL, NULL),
(173, 112.50, '2026-05-17', 'Cheque', NULL, 131, NULL, NULL, NULL),
(174, 330.00, '2026-06-29', 'Efectivo', NULL, 132, NULL, NULL, NULL),
(175, 495.00, '2026-07-24', 'Cheque', NULL, 132, NULL, NULL, NULL),
(176, 55.00, '2026-05-28', 'Cheque', NULL, 133, NULL, NULL, NULL),
(177, 82.50, '2026-06-12', 'Transferencia', NULL, 133, NULL, NULL, NULL),
(178, 740.00, '2026-04-12', 'Efectivo', NULL, 134, NULL, NULL, NULL),
(179, 1110.00, '2026-05-08', 'Cheque', NULL, 134, NULL, NULL, NULL),
(180, 137.50, '2026-11-05', 'Transferencia', NULL, 135, NULL, NULL, NULL),
(181, 55.00, '2026-10-27', 'Efectivo', NULL, 136, NULL, NULL, NULL),
(182, 75.00, '2026-07-05', 'Efectivo', NULL, 137, NULL, NULL, NULL),
(183, 375.00, '2026-07-01', 'Transferencia', NULL, 138, NULL, NULL, NULL),
(184, 562.50, '2026-07-22', 'Transferencia', NULL, 138, NULL, NULL, NULL),
(185, 550.00, '2026-09-28', 'Cheque', NULL, 139, NULL, NULL, NULL),
(186, 825.00, '2026-10-23', 'Efectivo', NULL, 139, NULL, NULL, NULL),
(187, 610.00, '2026-03-18', 'Efectivo', NULL, 141, NULL, NULL, NULL),
(188, 915.00, '2026-04-03', 'Efectivo', NULL, 141, NULL, NULL, NULL),
(189, 443.75, '2026-04-19', 'Cheque', NULL, 143, NULL, NULL, NULL),
(190, 270.00, '2026-01-02', 'Transferencia', NULL, 144, NULL, NULL, NULL),
(191, 405.00, '2026-01-26', 'Efectivo', NULL, 144, NULL, NULL, NULL),
(192, 90.00, '2026-02-06', 'Cheque', NULL, 145, NULL, NULL, NULL),
(193, 135.00, '2026-03-08', 'Efectivo', NULL, 145, NULL, NULL, NULL),
(194, 150.00, '2026-09-12', 'Cheque', NULL, 146, NULL, NULL, NULL),
(195, 225.00, '2026-10-14', 'Cheque', NULL, 146, NULL, NULL, NULL),
(196, 200.00, '2026-07-20', 'Cheque', NULL, 147, NULL, NULL, NULL),
(197, 300.00, '2026-08-10', 'Cheque', NULL, 147, NULL, NULL, NULL),
(198, 280.00, '2026-03-04', 'Efectivo', NULL, 148, NULL, NULL, NULL),
(199, 420.00, '2026-03-24', 'Efectivo', NULL, 148, NULL, NULL, NULL),
(200, 75.00, '2026-05-24', 'Cheque', NULL, 149, NULL, NULL, NULL),
(201, 112.50, '2026-06-12', 'Transferencia', NULL, 149, NULL, NULL, NULL),
(202, 220.00, '2026-07-19', 'Transferencia', NULL, 150, NULL, NULL, NULL),
(203, 330.00, '2026-08-14', 'Cheque', NULL, 150, NULL, NULL, NULL),
(204, 381.25, '2026-01-06', 'Transferencia', NULL, 151, NULL, NULL, NULL),
(205, 243.75, '2026-06-23', 'Cheque', NULL, 152, NULL, NULL, NULL),
(206, 343.75, '2026-07-15', 'Cheque', NULL, 153, NULL, NULL, NULL),
(207, 230.00, '2026-06-09', 'Cheque', NULL, 154, NULL, NULL, NULL),
(208, 345.00, '2026-06-26', 'Transferencia', NULL, 154, NULL, NULL, NULL),
(209, 200.00, '2026-04-14', 'Cheque', NULL, 156, NULL, NULL, NULL),
(210, 325.00, '2026-02-09', 'Cheque', NULL, 157, NULL, NULL, NULL),
(211, 100.00, '2026-09-07', 'Cheque', NULL, 158, NULL, NULL, NULL),
(212, 135.00, '2026-10-20', 'Transferencia', NULL, 160, NULL, NULL, NULL),
(213, 202.50, '2026-11-15', 'Cheque', NULL, 160, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `RegistroAcceso`
--

CREATE TABLE `RegistroAcceso` (
  `id_acceso` int(11) NOT NULL,
  `tabla` varchar(50) NOT NULL,
  `id_registro` int(11) NOT NULL,
  `id_usuario` int(11) NOT NULL,
  `fecha_inicio` datetime NOT NULL DEFAULT current_timestamp(),
  `fecha_fin` datetime DEFAULT NULL,
  `otorgado_por` int(11) NOT NULL,
  `motivo` varchar(255) DEFAULT NULL,
  `creado_en` datetime NOT NULL DEFAULT current_timestamp(),
  `nivel_acceso` enum('ver','editar') NOT NULL DEFAULT 'ver'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `Usuario`
--

CREATE TABLE `Usuario` (
  `id_usuario` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `correo` varchar(120) NOT NULL,
  `password` varchar(255) NOT NULL,
  `rol` enum('Administrador','Operador','Pasante') NOT NULL,
  `deleted_at` datetime DEFAULT NULL,
  `deleted_by` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `Usuario`
--

INSERT INTO `Usuario` (`id_usuario`, `nombre`, `correo`, `password`, `rol`, `deleted_at`, `deleted_by`) VALUES
(1, 'administrador', 'admin@abmlaw.test', '$2y$10$kJRosqT5XKX.OhFaqSrerORcV2KA/0RSMIXaEDxHw3Blfq1ndT582', 'Administrador', NULL, NULL);

-- --------------------------------------------------------

--
-- Estructura Stand-in para la vista `vw_correo_activo`
-- (Véase abajo para la vista actual)
--
CREATE TABLE `vw_correo_activo` (
`id_correo` int(11)
,`fecha` datetime
,`emisor` varchar(150)
,`receptor` varchar(150)
,`id_cliente` int(11)
,`id_documento` int(11)
,`creado_por` int(11)
,`deleted_at` datetime
,`deleted_by` int(11)
);

-- --------------------------------------------------------

--
-- Estructura Stand-in para la vista `vw_documento_activo`
-- (Véase abajo para la vista actual)
--
CREATE TABLE `vw_documento_activo` (
`id_documento` int(11)
,`tipo_documento` enum('EXPEDIENTE','ANEXO','PAGO','CORREO','OTRO')
,`ruta_archivo` varchar(255)
,`nombre_original` varchar(255)
,`mime_type` varchar(100)
,`peso` int(11)
,`fecha_subida` datetime
,`descripcion` text
,`id_cliente` int(11)
,`creado_por` int(11)
,`deleted_at` datetime
,`deleted_by` int(11)
);

-- --------------------------------------------------------

--
-- Estructura Stand-in para la vista `vw_empresa_activa`
-- (Véase abajo para la vista actual)
--
CREATE TABLE `vw_empresa_activa` (
`id_empresa` int(11)
,`nombre` varchar(150)
,`ruc` varchar(13)
,`direccion` varchar(200)
,`telefono` varchar(20)
,`creado_por` int(11)
,`deleted_at` datetime
,`deleted_by` int(11)
);

-- --------------------------------------------------------

--
-- Estructura Stand-in para la vista `vw_honorario_activo`
-- (Véase abajo para la vista actual)
--
CREATE TABLE `vw_honorario_activo` (
`id_honorario` int(11)
,`monto_total` decimal(10,2)
,`saldo` decimal(10,2)
,`fecha_inicio` date
,`fecha_vencimiento` date
,`estado` varchar(30)
,`id_cliente` int(11)
,`creado_por` int(11)
,`deleted_at` datetime
,`deleted_by` int(11)
);

-- --------------------------------------------------------

--
-- Estructura Stand-in para la vista `vw_llamada_activa`
-- (Véase abajo para la vista actual)
--
CREATE TABLE `vw_llamada_activa` (
`id_llamada` int(11)
,`fecha` datetime
,`resultado` text
,`id_cliente` int(11)
,`creado_por` int(11)
,`deleted_at` datetime
,`deleted_by` int(11)
);

-- --------------------------------------------------------

--
-- Estructura Stand-in para la vista `vw_observacion_activa`
-- (Véase abajo para la vista actual)
--
CREATE TABLE `vw_observacion_activa` (
`id_observacion` int(11)
,`descripcion` text
,`fecha` datetime
,`id_cliente` int(11)
,`creado_por` int(11)
,`deleted_at` datetime
,`deleted_by` int(11)
);

-- --------------------------------------------------------

--
-- Estructura Stand-in para la vista `vw_pago_activo`
-- (Véase abajo para la vista actual)
--
CREATE TABLE `vw_pago_activo` (
`id_pago` int(11)
,`monto` decimal(10,2)
,`fecha` date
,`metodo` varchar(50)
,`id_documento` int(11)
,`id_honorario` int(11)
,`creado_por` int(11)
,`deleted_at` datetime
,`deleted_by` int(11)
);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `AuditoriaSistema`
--
ALTER TABLE `AuditoriaSistema`
  ADD PRIMARY KEY (`id_log`),
  ADD KEY `idx_auditoria_fecha` (`fecha`),
  ADD KEY `idx_auditoria_usuario` (`id_usuario`),
  ADD KEY `idx_auditoria_tabla_registro` (`tabla_afectada`,`id_registro`);

--
-- Indices de la tabla `Cliente`
--
ALTER TABLE `Cliente`
  ADD PRIMARY KEY (`id_cliente`),
  ADD KEY `fk_cliente_empresa` (`id_empresa`),
  ADD KEY `idx_cliente_creado_por` (`creado_por`),
  ADD KEY `idx_cliente_deleted_at` (`deleted_at`),
  ADD KEY `fk_cliente_deleted_by` (`deleted_by`);

--
-- Indices de la tabla `correo`
--
ALTER TABLE `correo`
  ADD PRIMARY KEY (`id_correo`),
  ADD KEY `fk_correo_cliente` (`id_cliente`),
  ADD KEY `fk_correo_documento` (`id_documento`),
  ADD KEY `idx_correo_creado_por` (`creado_por`),
  ADD KEY `idx_correo_deleted_at` (`deleted_at`),
  ADD KEY `fk_correo_deleted_by` (`deleted_by`);

--
-- Indices de la tabla `Documento`
--
ALTER TABLE `Documento`
  ADD PRIMARY KEY (`id_documento`),
  ADD KEY `fk_documento_cliente` (`id_cliente`),
  ADD KEY `idx_documento_creado_por` (`creado_por`),
  ADD KEY `idx_documento_deleted_at` (`deleted_at`),
  ADD KEY `fk_documento_deleted_by` (`deleted_by`);

--
-- Indices de la tabla `Empresa`
--
ALTER TABLE `Empresa`
  ADD PRIMARY KEY (`id_empresa`),
  ADD KEY `idx_empresa_creado_por` (`creado_por`),
  ADD KEY `idx_empresa_deleted_at` (`deleted_at`),
  ADD KEY `fk_empresa_deleted_by` (`deleted_by`);

--
-- Indices de la tabla `Honorario`
--
ALTER TABLE `Honorario`
  ADD PRIMARY KEY (`id_honorario`),
  ADD KEY `fk_honorario_cliente` (`id_cliente`),
  ADD KEY `idx_honorario_creado_por` (`creado_por`),
  ADD KEY `idx_honorario_deleted_at` (`deleted_at`),
  ADD KEY `fk_honorario_deleted_by` (`deleted_by`);

--
-- Indices de la tabla `Llamada`
--
ALTER TABLE `Llamada`
  ADD PRIMARY KEY (`id_llamada`),
  ADD KEY `fk_llamada_cliente` (`id_cliente`),
  ADD KEY `idx_llamada_creado_por` (`creado_por`),
  ADD KEY `idx_llamada_deleted_at` (`deleted_at`),
  ADD KEY `fk_llamada_deleted_by` (`deleted_by`);

--
-- Indices de la tabla `Observacion`
--
ALTER TABLE `Observacion`
  ADD PRIMARY KEY (`id_observacion`),
  ADD KEY `fk_observacion_cliente` (`id_cliente`),
  ADD KEY `idx_observacion_creado_por` (`creado_por`),
  ADD KEY `idx_observacion_deleted_at` (`deleted_at`),
  ADD KEY `fk_observacion_deleted_by` (`deleted_by`);

--
-- Indices de la tabla `Pago`
--
ALTER TABLE `Pago`
  ADD PRIMARY KEY (`id_pago`),
  ADD KEY `fk_pago_honorario` (`id_honorario`),
  ADD KEY `fk_pago_documento` (`id_documento`),
  ADD KEY `idx_pago_creado_por` (`creado_por`),
  ADD KEY `idx_pago_deleted_at` (`deleted_at`),
  ADD KEY `fk_pago_deleted_by` (`deleted_by`);

--
-- Indices de la tabla `RegistroAcceso`
--
ALTER TABLE `RegistroAcceso`
  ADD PRIMARY KEY (`id_acceso`),
  ADD KEY `idx_registroacceso_usuario` (`id_usuario`),
  ADD KEY `idx_registroacceso_tabla_registro` (`tabla`,`id_registro`),
  ADD KEY `idx_registroacceso_fechafin` (`fecha_fin`),
  ADD KEY `fk_registroacceso_otorgado_por` (`otorgado_por`);

--
-- Indices de la tabla `Usuario`
--
ALTER TABLE `Usuario`
  ADD PRIMARY KEY (`id_usuario`),
  ADD UNIQUE KEY `correo` (`correo`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `AuditoriaSistema`
--
ALTER TABLE `AuditoriaSistema`
  MODIFY `id_log` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT de la tabla `Cliente`
--
ALTER TABLE `Cliente`
  MODIFY `id_cliente` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=81;

--
-- AUTO_INCREMENT de la tabla `correo`
--
ALTER TABLE `correo`
  MODIFY `id_correo` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=54;

--
-- AUTO_INCREMENT de la tabla `Documento`
--
ALTER TABLE `Documento`
  MODIFY `id_documento` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `Empresa`
--
ALTER TABLE `Empresa`
  MODIFY `id_empresa` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `Honorario`
--
ALTER TABLE `Honorario`
  MODIFY `id_honorario` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=161;

--
-- AUTO_INCREMENT de la tabla `Llamada`
--
ALTER TABLE `Llamada`
  MODIFY `id_llamada` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=476;

--
-- AUTO_INCREMENT de la tabla `Observacion`
--
ALTER TABLE `Observacion`
  MODIFY `id_observacion` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=161;

--
-- AUTO_INCREMENT de la tabla `Pago`
--
ALTER TABLE `Pago`
  MODIFY `id_pago` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=63226;

--
-- AUTO_INCREMENT de la tabla `RegistroAcceso`
--
ALTER TABLE `RegistroAcceso`
  MODIFY `id_acceso` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `Usuario`
--
ALTER TABLE `Usuario`
  MODIFY `id_usuario` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

-- --------------------------------------------------------

--
-- Estructura para la vista `vw_correo_activo`
--
DROP TABLE IF EXISTS `vw_correo_activo`;

CREATE ALGORITHM=UNDEFINED DEFINER=`u898049063_abmlaw_user`@`127.0.0.1` SQL SECURITY DEFINER VIEW `vw_correo_activo`  AS SELECT `correo`.`id_correo` AS `id_correo`, `correo`.`fecha` AS `fecha`, `correo`.`emisor` AS `emisor`, `correo`.`receptor` AS `receptor`, `correo`.`id_cliente` AS `id_cliente`, `correo`.`id_documento` AS `id_documento`, `correo`.`creado_por` AS `creado_por`, `correo`.`deleted_at` AS `deleted_at`, `correo`.`deleted_by` AS `deleted_by` FROM `correo` WHERE `correo`.`deleted_at` is null ;

-- --------------------------------------------------------

--
-- Estructura para la vista `vw_documento_activo`
--
DROP TABLE IF EXISTS `vw_documento_activo`;

CREATE ALGORITHM=UNDEFINED DEFINER=`u898049063_abmlaw_user`@`127.0.0.1` SQL SECURITY DEFINER VIEW `vw_documento_activo`  AS SELECT `Documento`.`id_documento` AS `id_documento`, `Documento`.`tipo_documento` AS `tipo_documento`, `Documento`.`ruta_archivo` AS `ruta_archivo`, `Documento`.`nombre_original` AS `nombre_original`, `Documento`.`mime_type` AS `mime_type`, `Documento`.`peso` AS `peso`, `Documento`.`fecha_subida` AS `fecha_subida`, `Documento`.`descripcion` AS `descripcion`, `Documento`.`id_cliente` AS `id_cliente`, `Documento`.`creado_por` AS `creado_por`, `Documento`.`deleted_at` AS `deleted_at`, `Documento`.`deleted_by` AS `deleted_by` FROM `Documento` WHERE `Documento`.`deleted_at` is null ;

-- --------------------------------------------------------

--
-- Estructura para la vista `vw_empresa_activa`
--
DROP TABLE IF EXISTS `vw_empresa_activa`;

CREATE ALGORITHM=UNDEFINED DEFINER=`u898049063_abmlaw_user`@`127.0.0.1` SQL SECURITY DEFINER VIEW `vw_empresa_activa`  AS SELECT `Empresa`.`id_empresa` AS `id_empresa`, `Empresa`.`nombre` AS `nombre`, `Empresa`.`ruc` AS `ruc`, `Empresa`.`direccion` AS `direccion`, `Empresa`.`telefono` AS `telefono`, `Empresa`.`creado_por` AS `creado_por`, `Empresa`.`deleted_at` AS `deleted_at`, `Empresa`.`deleted_by` AS `deleted_by` FROM `Empresa` WHERE `Empresa`.`deleted_at` is null ;

-- --------------------------------------------------------

--
-- Estructura para la vista `vw_honorario_activo`
--
DROP TABLE IF EXISTS `vw_honorario_activo`;

CREATE ALGORITHM=UNDEFINED DEFINER=`u898049063_abmlaw_user`@`127.0.0.1` SQL SECURITY DEFINER VIEW `vw_honorario_activo`  AS SELECT `Honorario`.`id_honorario` AS `id_honorario`, `Honorario`.`monto_total` AS `monto_total`, `Honorario`.`saldo` AS `saldo`, `Honorario`.`fecha_inicio` AS `fecha_inicio`, `Honorario`.`fecha_vencimiento` AS `fecha_vencimiento`, `Honorario`.`estado` AS `estado`, `Honorario`.`id_cliente` AS `id_cliente`, `Honorario`.`creado_por` AS `creado_por`, `Honorario`.`deleted_at` AS `deleted_at`, `Honorario`.`deleted_by` AS `deleted_by` FROM `Honorario` WHERE `Honorario`.`deleted_at` is null ;

-- --------------------------------------------------------

--
-- Estructura para la vista `vw_llamada_activa`
--
DROP TABLE IF EXISTS `vw_llamada_activa`;

CREATE ALGORITHM=UNDEFINED DEFINER=`u898049063_abmlaw_user`@`127.0.0.1` SQL SECURITY DEFINER VIEW `vw_llamada_activa`  AS SELECT `Llamada`.`id_llamada` AS `id_llamada`, `Llamada`.`fecha` AS `fecha`, `Llamada`.`resultado` AS `resultado`, `Llamada`.`id_cliente` AS `id_cliente`, `Llamada`.`creado_por` AS `creado_por`, `Llamada`.`deleted_at` AS `deleted_at`, `Llamada`.`deleted_by` AS `deleted_by` FROM `Llamada` WHERE `Llamada`.`deleted_at` is null ;

-- --------------------------------------------------------

--
-- Estructura para la vista `vw_observacion_activa`
--
DROP TABLE IF EXISTS `vw_observacion_activa`;

CREATE ALGORITHM=UNDEFINED DEFINER=`u898049063_abmlaw_user`@`127.0.0.1` SQL SECURITY DEFINER VIEW `vw_observacion_activa`  AS SELECT `Observacion`.`id_observacion` AS `id_observacion`, `Observacion`.`descripcion` AS `descripcion`, `Observacion`.`fecha` AS `fecha`, `Observacion`.`id_cliente` AS `id_cliente`, `Observacion`.`creado_por` AS `creado_por`, `Observacion`.`deleted_at` AS `deleted_at`, `Observacion`.`deleted_by` AS `deleted_by` FROM `Observacion` WHERE `Observacion`.`deleted_at` is null ;

-- --------------------------------------------------------

--
-- Estructura para la vista `vw_pago_activo`
--
DROP TABLE IF EXISTS `vw_pago_activo`;

CREATE ALGORITHM=UNDEFINED DEFINER=`u898049063_abmlaw_user`@`127.0.0.1` SQL SECURITY DEFINER VIEW `vw_pago_activo`  AS SELECT `Pago`.`id_pago` AS `id_pago`, `Pago`.`monto` AS `monto`, `Pago`.`fecha` AS `fecha`, `Pago`.`metodo` AS `metodo`, `Pago`.`id_documento` AS `id_documento`, `Pago`.`id_honorario` AS `id_honorario`, `Pago`.`creado_por` AS `creado_por`, `Pago`.`deleted_at` AS `deleted_at`, `Pago`.`deleted_by` AS `deleted_by` FROM `Pago` WHERE `Pago`.`deleted_at` is null ;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `Cliente`
--
ALTER TABLE `Cliente`
  ADD CONSTRAINT `rel_Cliente_id_empresa` FOREIGN KEY (`id_empresa`) REFERENCES `Empresa` (`id_empresa`);

--
-- Filtros para la tabla `correo`
--
ALTER TABLE `correo`
  ADD CONSTRAINT `rel_correo_id_cliente` FOREIGN KEY (`id_cliente`) REFERENCES `Cliente` (`id_cliente`),
  ADD CONSTRAINT `rel_correo_id_documento` FOREIGN KEY (`id_documento`) REFERENCES `Documento` (`id_documento`);

--
-- Filtros para la tabla `Documento`
--
ALTER TABLE `Documento`
  ADD CONSTRAINT `rel_Documento_id_cliente` FOREIGN KEY (`id_cliente`) REFERENCES `Cliente` (`id_cliente`);

--
-- Filtros para la tabla `Honorario`
--
ALTER TABLE `Honorario`
  ADD CONSTRAINT `rel_Honorario_id_cliente` FOREIGN KEY (`id_cliente`) REFERENCES `Cliente` (`id_cliente`);

--
-- Filtros para la tabla `Llamada`
--
ALTER TABLE `Llamada`
  ADD CONSTRAINT `rel_Llamada_id_cliente` FOREIGN KEY (`id_cliente`) REFERENCES `Cliente` (`id_cliente`);

--
-- Filtros para la tabla `Observacion`
--
ALTER TABLE `Observacion`
  ADD CONSTRAINT `rel_Observacion_id_cliente` FOREIGN KEY (`id_cliente`) REFERENCES `Cliente` (`id_cliente`);

--
-- Filtros para la tabla `Pago`
--
ALTER TABLE `Pago`
  ADD CONSTRAINT `rel_Pago_id_documento` FOREIGN KEY (`id_documento`) REFERENCES `Documento` (`id_documento`),
  ADD CONSTRAINT `rel_Pago_id_honorario` FOREIGN KEY (`id_honorario`) REFERENCES `Honorario` (`id_honorario`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
