-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 03-12-2025 a las 18:17:26
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `basededatoschucky`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `auth_group`
--

CREATE TABLE `auth_group` (
  `id` int(11) NOT NULL,
  `name` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `auth_group_permissions`
--

CREATE TABLE `auth_group_permissions` (
  `id` bigint(20) NOT NULL,
  `group_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `auth_permission`
--

CREATE TABLE `auth_permission` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `content_type_id` int(11) NOT NULL,
  `codename` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `auth_permission`
--

INSERT INTO `auth_permission` (`id`, `name`, `content_type_id`, `codename`) VALUES
(1, 'Can add log entry', 1, 'add_logentry'),
(2, 'Can change log entry', 1, 'change_logentry'),
(3, 'Can delete log entry', 1, 'delete_logentry'),
(4, 'Can view log entry', 1, 'view_logentry'),
(5, 'Can add permission', 2, 'add_permission'),
(6, 'Can change permission', 2, 'change_permission'),
(7, 'Can delete permission', 2, 'delete_permission'),
(8, 'Can view permission', 2, 'view_permission'),
(9, 'Can add group', 3, 'add_group'),
(10, 'Can change group', 3, 'change_group'),
(11, 'Can delete group', 3, 'delete_group'),
(12, 'Can view group', 3, 'view_group'),
(13, 'Can add content type', 4, 'add_contenttype'),
(14, 'Can change content type', 4, 'change_contenttype'),
(15, 'Can delete content type', 4, 'delete_contenttype'),
(16, 'Can view content type', 4, 'view_contenttype'),
(17, 'Can add session', 5, 'add_session'),
(18, 'Can change session', 5, 'change_session'),
(19, 'Can delete session', 5, 'delete_session'),
(20, 'Can view session', 5, 'view_session'),
(21, 'Can add user', 6, 'add_customuser'),
(22, 'Can change user', 6, 'change_customuser'),
(23, 'Can delete user', 6, 'delete_customuser'),
(24, 'Can view user', 6, 'view_customuser'),
(25, 'Can add alumno', 7, 'add_alumno'),
(26, 'Can change alumno', 7, 'change_alumno'),
(27, 'Can delete alumno', 7, 'delete_alumno'),
(28, 'Can view alumno', 7, 'view_alumno'),
(29, 'Can add curso', 8, 'add_curso'),
(30, 'Can change curso', 8, 'change_curso'),
(31, 'Can delete curso', 8, 'delete_curso'),
(32, 'Can view curso', 8, 'view_curso');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `django_admin_log`
--

CREATE TABLE `django_admin_log` (
  `id` int(11) NOT NULL,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext DEFAULT NULL,
  `object_repr` varchar(200) NOT NULL,
  `action_flag` smallint(5) UNSIGNED NOT NULL CHECK (`action_flag` >= 0),
  `change_message` longtext NOT NULL,
  `content_type_id` int(11) DEFAULT NULL,
  `user_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `django_admin_log`
--

INSERT INTO `django_admin_log` (`id`, `action_time`, `object_id`, `object_repr`, `action_flag`, `change_message`, `content_type_id`, `user_id`) VALUES
(1, '2025-12-03 16:44:08.678244', '2', 'pedro -  ', 1, '[{\"added\": {}}]', 6, 1),
(2, '2025-12-03 16:46:10.433191', '3', 'jose -  ', 1, '[{\"added\": {}}]', 6, 1),
(3, '2025-12-03 16:49:09.322297', '1', 'Matematica (3333)', 1, '[{\"added\": {}}]', 8, 1),
(4, '2025-12-03 16:49:18.244843', '2', 'Ciencias (1234)', 1, '[{\"added\": {}}]', 8, 1),
(5, '2025-12-03 16:49:27.636992', '3', 'Lenguaje (9865)', 1, '[{\"added\": {}}]', 8, 1),
(6, '2025-12-03 16:49:45.006062', '4', 'Historia (12413)', 1, '[{\"added\": {}}]', 8, 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `django_content_type`
--

CREATE TABLE `django_content_type` (
  `id` int(11) NOT NULL,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `django_content_type`
--

INSERT INTO `django_content_type` (`id`, `app_label`, `model`) VALUES
(1, 'admin', 'logentry'),
(3, 'auth', 'group'),
(2, 'auth', 'permission'),
(4, 'contenttypes', 'contenttype'),
(7, 'gestorCursos', 'alumno'),
(8, 'gestorCursos', 'curso'),
(6, 'gestorUser', 'customuser'),
(5, 'sessions', 'session');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `django_migrations`
--

CREATE TABLE `django_migrations` (
  `id` bigint(20) NOT NULL,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `django_migrations`
--

INSERT INTO `django_migrations` (`id`, `app`, `name`, `applied`) VALUES
(1, 'contenttypes', '0001_initial', '2025-12-03 16:41:08.138145'),
(2, 'contenttypes', '0002_remove_content_type_name', '2025-12-03 16:41:08.216101'),
(3, 'auth', '0001_initial', '2025-12-03 16:41:08.535924'),
(4, 'auth', '0002_alter_permission_name_max_length', '2025-12-03 16:41:08.599572'),
(5, 'auth', '0003_alter_user_email_max_length', '2025-12-03 16:41:08.606619'),
(6, 'auth', '0004_alter_user_username_opts', '2025-12-03 16:41:08.614230'),
(7, 'auth', '0005_alter_user_last_login_null', '2025-12-03 16:41:08.622353'),
(8, 'auth', '0006_require_contenttypes_0002', '2025-12-03 16:41:08.625129'),
(9, 'auth', '0007_alter_validators_add_error_messages', '2025-12-03 16:41:08.630988'),
(10, 'auth', '0008_alter_user_username_max_length', '2025-12-03 16:41:08.638959'),
(11, 'auth', '0009_alter_user_last_name_max_length', '2025-12-03 16:41:08.648863'),
(12, 'auth', '0010_alter_group_name_max_length', '2025-12-03 16:41:08.667197'),
(13, 'auth', '0011_update_proxy_permissions', '2025-12-03 16:41:08.679439'),
(14, 'auth', '0012_alter_user_first_name_max_length', '2025-12-03 16:41:08.689819'),
(15, 'gestorUser', '0001_initial', '2025-12-03 16:41:09.047058'),
(16, 'admin', '0001_initial', '2025-12-03 16:41:09.201334'),
(17, 'admin', '0002_logentry_remove_auto_add', '2025-12-03 16:41:09.216766'),
(18, 'admin', '0003_logentry_add_action_flag_choices', '2025-12-03 16:41:09.229716'),
(19, 'gestorCursos', '0001_initial', '2025-12-03 16:41:09.256061'),
(20, 'gestorCursos', '0002_initial', '2025-12-03 16:41:09.429637'),
(21, 'sessions', '0001_initial', '2025-12-03 16:41:09.481982');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `django_session`
--

CREATE TABLE `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `django_session`
--

INSERT INTO `django_session` (`session_key`, `session_data`, `expire_date`) VALUES
('2u7mpec9r0jk1r7zb6sj1f5odr432ld0', '.eJxVjDEOgzAQBP_iOrIMPmxfyvS8wfLdmZgkAglDFeXvAYkiKbbZmd23imlbS9xqXuIo6qqsuvx2lPiZpwPII033WfM8rctI-lD0SavuZ8mv2-n-HZRUy75ma3wmA8hI3AGZxmXcYxoEiwPCIGAdBULv2gFT17EAQOuEfJAQ1OcL1Gs3Yw:1vQqHe:6Q8-FPUVVZmTvTZaszrLntFgRp60jBDGKuwyyGa2zGc', '2025-12-17 17:04:54.035506');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `gestorcursos_alumno`
--

CREATE TABLE `gestorcursos_alumno` (
  `id` bigint(20) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `apellidos` varchar(100) NOT NULL,
  `fecha_nacimiento` date NOT NULL,
  `creado_en` datetime(6) NOT NULL,
  `creador_id` bigint(20) NOT NULL,
  `curso_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `gestorcursos_alumno`
--

INSERT INTO `gestorcursos_alumno` (`id`, `nombre`, `apellidos`, `fecha_nacimiento`, `creado_en`, `creador_id`, `curso_id`) VALUES
(1, 'santiago', 'lopez', '1990-03-12', '2025-12-03 16:59:32.832212', 2, 1),
(2, 'Julian', 'Hernandez', '2001-01-03', '2025-12-03 16:59:55.293451', 2, 3),
(3, 'Sergio', 'Lara', '1999-12-03', '2025-12-03 17:03:33.765899', 2, 2),
(4, 'charlie', 'martinez', '1998-03-12', '2025-12-03 17:03:59.863299', 2, 1),
(5, 'federico', 'castillo', '1989-02-04', '2025-12-03 17:04:20.191986', 2, 3),
(6, 'Marta', 'Rojas', '1999-03-12', '2025-12-03 17:07:41.318460', 3, 1),
(7, 'Eduardo', 'Perez', '2001-03-23', '2025-12-03 17:08:10.281229', 3, 4),
(8, 'Martina', 'Salinas', '2004-02-01', '2025-12-03 17:11:46.626858', 3, 2),
(9, 'Jose', 'Jauregui', '1970-01-12', '2025-12-03 17:14:39.036503', 3, 3),
(10, 'Juan', 'Aravena', '1990-02-10', '2025-12-03 17:15:21.051310', 3, 3);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `gestorcursos_curso`
--

CREATE TABLE `gestorcursos_curso` (
  `id` bigint(20) NOT NULL,
  `nombre` varchar(200) NOT NULL,
  `descripcion` longtext DEFAULT NULL,
  `codigo` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `gestorcursos_curso`
--

INSERT INTO `gestorcursos_curso` (`id`, `nombre`, `descripcion`, `codigo`) VALUES
(1, 'Matematica', '', '3333'),
(2, 'Ciencias', '', '1234'),
(3, 'Lenguaje', '', '9865'),
(4, 'Historia', '', '12413');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `gestoruser_customuser`
--

CREATE TABLE `gestoruser_customuser` (
  `id` bigint(20) NOT NULL,
  `password` varchar(128) NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) NOT NULL,
  `first_name` varchar(150) NOT NULL,
  `last_name` varchar(150) NOT NULL,
  `email` varchar(254) NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL,
  `is_admin_user` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `gestoruser_customuser`
--

INSERT INTO `gestoruser_customuser` (`id`, `password`, `last_login`, `is_superuser`, `username`, `first_name`, `last_name`, `email`, `is_staff`, `is_active`, `date_joined`, `is_admin_user`) VALUES
(1, 'pbkdf2_sha256$720000$TK1pXYUw5nCMKkuHCRCUaJ$guXErop1bkhhYD20kNwbcWQ/5PD7K5Kqmh93++TmSnU=', '2025-12-03 17:04:36.018563', 1, 'Juan', '', '', 'juan1234@gmail.com', 1, 1, '2025-12-03 16:43:22.706699', 0),
(2, 'pbkdf2_sha256$720000$c5HYfYLzxpuYf14g1XgElv$oGk0by1L3pY2lJt/cRloTcNRBXwYYufWTpJt4zmUdHY=', '2025-12-03 16:50:21.972032', 0, 'pedro', '', '', '', 0, 1, '2025-12-03 16:44:07.270920', 0),
(3, 'pbkdf2_sha256$720000$2ki3zxaPp3CYPDMWKWkbC5$wFCK3ad9bP2QPYFEtWEW+0uSafaOHGBUto48d7z6bT4=', '2025-12-03 17:04:54.030175', 0, 'jose', '', '', '', 0, 1, '2025-12-03 16:46:09.050222', 0);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `gestoruser_customuser_groups`
--

CREATE TABLE `gestoruser_customuser_groups` (
  `id` bigint(20) NOT NULL,
  `customuser_id` bigint(20) NOT NULL,
  `group_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `gestoruser_customuser_user_permissions`
--

CREATE TABLE `gestoruser_customuser_user_permissions` (
  `id` bigint(20) NOT NULL,
  `customuser_id` bigint(20) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `auth_group`
--
ALTER TABLE `auth_group`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indices de la tabla `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  ADD KEY `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` (`permission_id`);

--
-- Indices de la tabla `auth_permission`
--
ALTER TABLE `auth_permission`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`);

--
-- Indices de la tabla `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD PRIMARY KEY (`id`),
  ADD KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`),
  ADD KEY `django_admin_log_user_id_c564eba6_fk_gestorUser_customuser_id` (`user_id`);

--
-- Indices de la tabla `django_content_type`
--
ALTER TABLE `django_content_type`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`);

--
-- Indices de la tabla `django_migrations`
--
ALTER TABLE `django_migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `django_session`
--
ALTER TABLE `django_session`
  ADD PRIMARY KEY (`session_key`),
  ADD KEY `django_session_expire_date_a5c62663` (`expire_date`);

--
-- Indices de la tabla `gestorcursos_alumno`
--
ALTER TABLE `gestorcursos_alumno`
  ADD PRIMARY KEY (`id`),
  ADD KEY `gestorCursos_alumno_creador_id_6f8c4b46_fk_gestorUse` (`creador_id`),
  ADD KEY `gestorCursos_alumno_curso_id_e7d324a1_fk_gestorCursos_curso_id` (`curso_id`);

--
-- Indices de la tabla `gestorcursos_curso`
--
ALTER TABLE `gestorcursos_curso`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `gestoruser_customuser`
--
ALTER TABLE `gestoruser_customuser`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indices de la tabla `gestoruser_customuser_groups`
--
ALTER TABLE `gestoruser_customuser_groups`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `gestorUser_customuser_gr_customuser_id_group_id_14acce02_uniq` (`customuser_id`,`group_id`),
  ADD KEY `gestorUser_customuser_groups_group_id_1a976af0_fk_auth_group_id` (`group_id`);

--
-- Indices de la tabla `gestoruser_customuser_user_permissions`
--
ALTER TABLE `gestoruser_customuser_user_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `gestorUser_customuser_us_customuser_id_permission_e2e7cf8d_uniq` (`customuser_id`,`permission_id`),
  ADD KEY `gestorUser_customuse_permission_id_af1ac073_fk_auth_perm` (`permission_id`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `auth_group`
--
ALTER TABLE `auth_group`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `auth_permission`
--
ALTER TABLE `auth_permission`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT de la tabla `django_admin_log`
--
ALTER TABLE `django_admin_log`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de la tabla `django_content_type`
--
ALTER TABLE `django_content_type`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT de la tabla `django_migrations`
--
ALTER TABLE `django_migrations`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT de la tabla `gestorcursos_alumno`
--
ALTER TABLE `gestorcursos_alumno`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de la tabla `gestorcursos_curso`
--
ALTER TABLE `gestorcursos_curso`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `gestoruser_customuser`
--
ALTER TABLE `gestoruser_customuser`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `gestoruser_customuser_groups`
--
ALTER TABLE `gestoruser_customuser_groups`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `gestoruser_customuser_user_permissions`
--
ALTER TABLE `gestoruser_customuser_user_permissions`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  ADD CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  ADD CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`);

--
-- Filtros para la tabla `auth_permission`
--
ALTER TABLE `auth_permission`
  ADD CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`);

--
-- Filtros para la tabla `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  ADD CONSTRAINT `django_admin_log_user_id_c564eba6_fk_gestorUser_customuser_id` FOREIGN KEY (`user_id`) REFERENCES `gestoruser_customuser` (`id`);

--
-- Filtros para la tabla `gestorcursos_alumno`
--
ALTER TABLE `gestorcursos_alumno`
  ADD CONSTRAINT `gestorCursos_alumno_creador_id_6f8c4b46_fk_gestorUse` FOREIGN KEY (`creador_id`) REFERENCES `gestoruser_customuser` (`id`),
  ADD CONSTRAINT `gestorCursos_alumno_curso_id_e7d324a1_fk_gestorCursos_curso_id` FOREIGN KEY (`curso_id`) REFERENCES `gestorcursos_curso` (`id`);

--
-- Filtros para la tabla `gestoruser_customuser_groups`
--
ALTER TABLE `gestoruser_customuser_groups`
  ADD CONSTRAINT `gestorUser_customuse_customuser_id_6db27b8f_fk_gestorUse` FOREIGN KEY (`customuser_id`) REFERENCES `gestoruser_customuser` (`id`),
  ADD CONSTRAINT `gestorUser_customuser_groups_group_id_1a976af0_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`);

--
-- Filtros para la tabla `gestoruser_customuser_user_permissions`
--
ALTER TABLE `gestoruser_customuser_user_permissions`
  ADD CONSTRAINT `gestorUser_customuse_customuser_id_a0cb3d22_fk_gestorUse` FOREIGN KEY (`customuser_id`) REFERENCES `gestoruser_customuser` (`id`),
  ADD CONSTRAINT `gestorUser_customuse_permission_id_af1ac073_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
