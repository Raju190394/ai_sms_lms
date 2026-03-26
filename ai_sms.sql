-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Mar 26, 2026 at 07:54 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `ai_sms`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin_menu`
--

CREATE TABLE `admin_menu` (
  `id` int(10) UNSIGNED NOT NULL,
  `parent_id` int(11) NOT NULL DEFAULT 0,
  `order` int(11) NOT NULL DEFAULT 0,
  `title` varchar(50) NOT NULL,
  `icon` varchar(50) NOT NULL,
  `uri` varchar(255) DEFAULT NULL,
  `permission` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `admin_menu`
--

INSERT INTO `admin_menu` (`id`, `parent_id`, `order`, `title`, `icon`, `uri`, `permission`, `created_at`, `updated_at`) VALUES
(1, 0, 1, 'Dashboard', 'icon-chart-bar', '/', NULL, NULL, NULL),
(2, 0, 2, 'Admin', 'icon-server', '', NULL, NULL, NULL),
(3, 2, 3, 'Users', 'icon-users', 'auth/users', NULL, NULL, NULL),
(4, 2, 4, 'Roles', 'icon-user', 'auth/roles', NULL, NULL, NULL),
(5, 2, 5, 'Permission', 'icon-ban', 'auth/permissions', NULL, NULL, NULL),
(6, 2, 6, 'Menu', 'icon-bars', 'auth/menu', NULL, NULL, NULL),
(7, 2, 7, 'Operation log', 'icon-history', 'auth/logs', NULL, NULL, NULL),
(8, 0, 2, 'Categories', 'icon-tags', 'categories', NULL, '2026-03-25 23:19:23', '2026-03-25 23:19:23'),
(9, 0, 3, 'Courses', 'icon-book', 'courses', NULL, '2026-03-25 23:19:23', '2026-03-25 23:19:23'),
(10, 0, 4, 'Lessons', 'icon-list', 'lessons', NULL, '2026-03-25 23:19:23', '2026-03-25 23:19:23'),
(14, 0, 5, 'Quizzes', 'icon-question-circle', 'quizzes', NULL, '2026-03-25 23:49:22', '2026-03-25 23:49:22'),
(15, 0, 6, 'Orders', 'icon-shopping-cart', 'orders', NULL, '2026-03-25 23:49:22', '2026-03-25 23:49:22'),
(16, 0, 7, 'Reviews', 'icon-star', 'reviews', NULL, '2026-03-25 23:49:22', '2026-03-25 23:49:22');

-- --------------------------------------------------------

--
-- Table structure for table `admin_operation_log`
--

CREATE TABLE `admin_operation_log` (
  `id` int(10) UNSIGNED NOT NULL,
  `user_id` int(11) NOT NULL,
  `path` varchar(255) NOT NULL,
  `method` varchar(10) NOT NULL,
  `ip` varchar(255) NOT NULL,
  `input` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `admin_operation_log`
--

INSERT INTO `admin_operation_log` (`id`, `user_id`, `path`, `method`, `ip`, `input`, `created_at`, `updated_at`) VALUES
(1, 1, 'admin', 'GET', '127.0.0.1', '[]', '2026-03-25 23:56:16', '2026-03-25 23:56:16'),
(2, 1, 'admin/categories', 'GET', '127.0.0.1', '[]', '2026-03-25 23:56:22', '2026-03-25 23:56:22'),
(3, 1, 'admin/auth/users', 'GET', '127.0.0.1', '[]', '2026-03-25 23:56:27', '2026-03-25 23:56:27'),
(4, 1, 'admin/auth/users/create', 'GET', '127.0.0.1', '[]', '2026-03-25 23:56:30', '2026-03-25 23:56:30'),
(5, 1, 'admin/auth/users/create', 'GET', '127.0.0.1', '[]', '2026-03-25 23:57:26', '2026-03-25 23:57:26'),
(6, 1, 'admin/auth/users', 'POST', '127.0.0.1', '{\"username\":\"Test\",\"name\":\"Test\",\"password\":\"*****-filtered-out-*****\",\"password_confirmation\":\"test\",\"roles\":[\"1\",null],\"search_terms\":null,\"permissions\":[\"1\",null],\"_token\":\"Ci8KQWXljJ3gnauaj8TdSXzwOkb4cMRH1P4zxhDE\",\"after-save\":\"continue_editing\"}', '2026-03-25 23:58:26', '2026-03-25 23:58:26'),
(7, 1, 'admin/auth/users/2/edit', 'GET', '127.0.0.1', '[]', '2026-03-25 23:58:27', '2026-03-25 23:58:27'),
(8, 1, 'admin/auth/users/2', 'PUT', '127.0.0.1', '{\"username\":\"Test\",\"name\":\"Test\",\"password\":\"*****-filtered-out-*****\",\"password_confirmation\":\"$2y$12$ylhXhgfGeeFBOhagxj9GiOTMYDNE\\/P9bFm1SsP1jbbNOsNO9e1QWq\",\"roles\":[\"1\",null],\"search_terms\":null,\"permissions\":[\"1\",null],\"_token\":\"Ci8KQWXljJ3gnauaj8TdSXzwOkb4cMRH1P4zxhDE\",\"_method\":\"PUT\",\"_previous_\":\"http:\\/\\/localhost:8000\\/admin\\/auth\\/users\\/create\"}', '2026-03-25 23:58:33', '2026-03-25 23:58:33'),
(9, 1, 'admin/auth/users/create', 'GET', '127.0.0.1', '[]', '2026-03-25 23:58:34', '2026-03-25 23:58:34'),
(10, 1, 'admin/auth/users', 'GET', '127.0.0.1', '[]', '2026-03-25 23:58:41', '2026-03-25 23:58:41'),
(11, 1, 'admin/auth/menu', 'GET', '127.0.0.1', '[]', '2026-03-25 23:58:45', '2026-03-25 23:58:45'),
(12, 1, 'admin/auth/permissions', 'GET', '127.0.0.1', '[]', '2026-03-25 23:58:53', '2026-03-25 23:58:53'),
(13, 1, 'admin/auth/menu', 'GET', '127.0.0.1', '[]', '2026-03-25 23:59:16', '2026-03-25 23:59:16'),
(14, 1, 'admin/auth/permissions', 'GET', '127.0.0.1', '[]', '2026-03-25 23:59:22', '2026-03-25 23:59:22'),
(15, 1, 'admin/auth/menu', 'GET', '127.0.0.1', '[]', '2026-03-25 23:59:24', '2026-03-25 23:59:24'),
(16, 1, 'admin/auth/menu', 'GET', '127.0.0.1', '[]', '2026-03-25 23:59:26', '2026-03-25 23:59:26'),
(17, 1, 'admin/categories', 'GET', '127.0.0.1', '[]', '2026-03-25 23:59:39', '2026-03-25 23:59:39'),
(18, 1, 'admin/categories', 'GET', '127.0.0.1', '[]', '2026-03-25 23:59:40', '2026-03-25 23:59:40'),
(19, 1, 'admin/categories', 'GET', '127.0.0.1', '[]', '2026-03-25 23:59:42', '2026-03-25 23:59:42'),
(20, 1, 'admin/lessons', 'GET', '127.0.0.1', '[]', '2026-03-26 00:00:19', '2026-03-26 00:00:19'),
(21, 1, 'admin/lessons/create', 'GET', '127.0.0.1', '[]', '2026-03-26 00:00:22', '2026-03-26 00:00:22'),
(22, 1, 'admin', 'GET', '127.0.0.1', '[]', '2026-03-26 00:01:03', '2026-03-26 00:01:03'),
(23, 1, 'admin/auth/logout', 'GET', '127.0.0.1', '[]', '2026-03-26 00:01:07', '2026-03-26 00:01:07'),
(24, 1, 'admin', 'GET', '127.0.0.1', '[]', '2026-03-26 00:02:26', '2026-03-26 00:02:26'),
(25, 1, 'admin/auth/users', 'GET', '127.0.0.1', '[]', '2026-03-26 00:02:41', '2026-03-26 00:02:41'),
(26, 1, 'admin/auth/roles', 'GET', '127.0.0.1', '[]', '2026-03-26 00:02:43', '2026-03-26 00:02:43'),
(27, 1, 'admin/auth/roles/create', 'GET', '127.0.0.1', '[]', '2026-03-26 00:02:46', '2026-03-26 00:02:46'),
(28, 1, 'admin/auth/roles', 'GET', '127.0.0.1', '[]', '2026-03-26 00:03:05', '2026-03-26 00:03:05'),
(29, 1, 'admin/categories', 'GET', '127.0.0.1', '[]', '2026-03-26 00:03:18', '2026-03-26 00:03:18'),
(30, 1, 'admin/courses', 'GET', '127.0.0.1', '[]', '2026-03-26 00:03:20', '2026-03-26 00:03:20'),
(31, 1, 'admin/courses/create', 'GET', '127.0.0.1', '[]', '2026-03-26 00:03:22', '2026-03-26 00:03:22'),
(32, 1, 'admin/courses', 'GET', '127.0.0.1', '[]', '2026-03-26 00:03:26', '2026-03-26 00:03:26'),
(33, 1, 'admin/auth/users', 'GET', '127.0.0.1', '[]', '2026-03-26 00:03:29', '2026-03-26 00:03:29'),
(34, 1, 'admin/auth/users/2', 'DELETE', '127.0.0.1', '{\"_method\":\"delete\",\"_token\":\"Ie5lLuO0kiMSALxHprYuVUhErXd9x72qMZkSW9dF\"}', '2026-03-26 00:03:37', '2026-03-26 00:03:37'),
(35, 1, 'admin/auth/users', 'GET', '127.0.0.1', '[]', '2026-03-26 00:03:37', '2026-03-26 00:03:37'),
(36, 1, 'admin/auth/setting', 'GET', '127.0.0.1', '[]', '2026-03-26 00:03:56', '2026-03-26 00:03:56'),
(37, 1, 'admin/auth/logout', 'GET', '127.0.0.1', '[]', '2026-03-26 00:04:02', '2026-03-26 00:04:02'),
(38, 1, 'admin', 'GET', '127.0.0.1', '[]', '2026-03-26 00:11:09', '2026-03-26 00:11:09'),
(39, 1, 'admin/auth/users', 'GET', '127.0.0.1', '[]', '2026-03-26 00:11:15', '2026-03-26 00:11:15'),
(40, 1, 'admin/auth/users', 'GET', '127.0.0.1', '[]', '2026-03-26 00:13:24', '2026-03-26 00:13:24'),
(41, 1, 'admin/auth/logout', 'GET', '127.0.0.1', '[]', '2026-03-26 00:13:29', '2026-03-26 00:13:29'),
(42, 1, 'admin', 'GET', '127.0.0.1', '[]', '2026-03-26 00:30:58', '2026-03-26 00:30:58'),
(43, 1, 'admin/auth/logout', 'GET', '127.0.0.1', '[]', '2026-03-26 00:31:05', '2026-03-26 00:31:05'),
(44, 1, 'admin', 'GET', '127.0.0.1', '[]', '2026-03-26 00:34:51', '2026-03-26 00:34:51'),
(45, 1, 'admin/courses', 'GET', '127.0.0.1', '[]', '2026-03-26 00:34:56', '2026-03-26 00:34:56'),
(46, 1, 'admin/courses/create', 'GET', '127.0.0.1', '[]', '2026-03-26 00:34:58', '2026-03-26 00:34:58'),
(47, 1, 'admin/categories', 'GET', '127.0.0.1', '[]', '2026-03-26 00:35:08', '2026-03-26 00:35:08'),
(48, 1, 'admin/categories/create', 'GET', '127.0.0.1', '[]', '2026-03-26 00:35:10', '2026-03-26 00:35:10'),
(49, 1, 'admin/categories', 'POST', '127.0.0.1', '{\"name\":\"test\",\"slug\":\"test\",\"_token\":\"DqUqrnhaoflhEwFYNcyZqlggzgeitcgtd3VeV9O9\"}', '2026-03-26 00:35:17', '2026-03-26 00:35:17'),
(50, 1, 'admin/categories', 'GET', '127.0.0.1', '[]', '2026-03-26 00:35:17', '2026-03-26 00:35:17'),
(51, 1, 'admin/courses', 'GET', '127.0.0.1', '[]', '2026-03-26 00:35:19', '2026-03-26 00:35:19'),
(52, 1, 'admin/courses/create', 'GET', '127.0.0.1', '[]', '2026-03-26 00:35:21', '2026-03-26 00:35:21'),
(53, 1, 'admin/courses', 'POST', '127.0.0.1', '{\"instructor_id\":\"1\",\"search_terms\":null,\"category_id\":\"1\",\"title\":\"test-title\",\"slug\":\"test-title\",\"description\":null,\"price\":null,\"is_free\":\"on\",\"is_free_cb\":\"on\",\"status\":null,\"_token\":\"DqUqrnhaoflhEwFYNcyZqlggzgeitcgtd3VeV9O9\"}', '2026-03-26 00:35:53', '2026-03-26 00:35:53'),
(54, 1, 'admin/courses/create', 'GET', '127.0.0.1', '[]', '2026-03-26 00:35:55', '2026-03-26 00:35:55'),
(55, 1, 'admin/courses/create', 'GET', '127.0.0.1', '[]', '2026-03-26 00:37:08', '2026-03-26 00:37:08'),
(56, 1, 'admin/courses', 'POST', '127.0.0.1', '{\"instructor_id\":\"1\",\"search_terms\":null,\"category_id\":\"1\",\"title\":\"title\",\"slug\":\"title\",\"description\":null,\"price\":null,\"is_free\":\"on\",\"is_free_cb\":\"on\",\"status\":null,\"_token\":\"DqUqrnhaoflhEwFYNcyZqlggzgeitcgtd3VeV9O9\"}', '2026-03-26 00:37:37', '2026-03-26 00:37:37'),
(57, 1, 'admin/courses/create', 'GET', '127.0.0.1', '[]', '2026-03-26 00:37:39', '2026-03-26 00:37:39'),
(58, 1, 'admin/courses', 'POST', '127.0.0.1', '{\"instructor_id\":\"1\",\"search_terms\":null,\"category_id\":\"1\",\"title\":\"title\",\"slug\":\"title\",\"description\":null,\"price\":null,\"is_free\":\"on\",\"is_free_cb\":\"on\",\"status\":null,\"_token\":\"DqUqrnhaoflhEwFYNcyZqlggzgeitcgtd3VeV9O9\"}', '2026-03-26 00:39:28', '2026-03-26 00:39:28'),
(59, 1, 'admin/courses/create', 'GET', '127.0.0.1', '[]', '2026-03-26 00:39:28', '2026-03-26 00:39:28'),
(60, 1, 'admin/courses', 'POST', '127.0.0.1', '{\"instructor_id\":\"1\",\"search_terms\":null,\"category_id\":\"1\",\"title\":\"title\",\"slug\":\"title\",\"description\":null,\"price\":null,\"is_free\":\"on\",\"is_free_cb\":\"on\",\"status\":\"draft\",\"_token\":\"DqUqrnhaoflhEwFYNcyZqlggzgeitcgtd3VeV9O9\"}', '2026-03-26 00:39:35', '2026-03-26 00:39:35'),
(61, 1, 'admin/courses', 'GET', '127.0.0.1', '[]', '2026-03-26 00:39:35', '2026-03-26 00:39:35'),
(62, 1, 'admin/courses/1/edit', 'GET', '127.0.0.1', '[]', '2026-03-26 00:39:39', '2026-03-26 00:39:39'),
(63, 1, 'admin/courses/1', 'PUT', '127.0.0.1', '{\"instructor_id\":\"1\",\"search_terms\":null,\"category_id\":\"1\",\"title\":\"title\",\"slug\":\"title\",\"description\":null,\"price\":\"0\",\"is_free\":\"1\",\"is_free_cb\":\"on\",\"status\":\"published\",\"_token\":\"DqUqrnhaoflhEwFYNcyZqlggzgeitcgtd3VeV9O9\",\"_method\":\"PUT\"}', '2026-03-26 00:39:43', '2026-03-26 00:39:43'),
(64, 1, 'admin/courses', 'GET', '127.0.0.1', '[]', '2026-03-26 00:39:43', '2026-03-26 00:39:43'),
(65, 1, 'admin/lessons', 'GET', '127.0.0.1', '[]', '2026-03-26 00:39:47', '2026-03-26 00:39:47'),
(66, 1, 'admin/lessons/create', 'GET', '127.0.0.1', '[]', '2026-03-26 00:39:49', '2026-03-26 00:39:49'),
(67, 1, 'admin/lessons', 'POST', '127.0.0.1', '{\"course_id\":\"1\",\"search_terms\":null,\"title\":\"test\",\"slug\":\"test\",\"content\":null,\"video_url\":null,\"order\":\"1\",\"_token\":\"DqUqrnhaoflhEwFYNcyZqlggzgeitcgtd3VeV9O9\"}', '2026-03-26 00:40:04', '2026-03-26 00:40:04'),
(68, 1, 'admin/lessons', 'GET', '127.0.0.1', '[]', '2026-03-26 00:40:04', '2026-03-26 00:40:04'),
(69, 1, 'admin/quizzes', 'GET', '127.0.0.1', '[]', '2026-03-26 00:40:07', '2026-03-26 00:40:07'),
(70, 1, 'admin/orders', 'GET', '127.0.0.1', '[]', '2026-03-26 00:40:10', '2026-03-26 00:40:10'),
(71, 1, 'admin/auth/logout', 'GET', '127.0.0.1', '[]', '2026-03-26 00:40:14', '2026-03-26 00:40:14'),
(72, 1, 'admin', 'GET', '127.0.0.1', '[]', '2026-03-26 01:23:57', '2026-03-26 01:23:57'),
(73, 1, 'admin/courses', 'GET', '127.0.0.1', '[]', '2026-03-26 01:24:01', '2026-03-26 01:24:01'),
(74, 1, 'admin/reviews', 'GET', '127.0.0.1', '[]', '2026-03-26 01:24:12', '2026-03-26 01:24:12'),
(75, 1, 'admin/auth/logout', 'GET', '127.0.0.1', '[]', '2026-03-26 01:24:22', '2026-03-26 01:24:22');

-- --------------------------------------------------------

--
-- Table structure for table `admin_permissions`
--

CREATE TABLE `admin_permissions` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(50) NOT NULL,
  `slug` varchar(50) NOT NULL,
  `http_method` varchar(255) DEFAULT NULL,
  `http_path` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `admin_permissions`
--

INSERT INTO `admin_permissions` (`id`, `name`, `slug`, `http_method`, `http_path`, `created_at`, `updated_at`) VALUES
(1, 'All permission', '*', '', '*', NULL, NULL),
(2, 'Dashboard', 'dashboard', 'GET', '/', NULL, NULL),
(3, 'Login', 'auth.login', '', '/auth/login\r\n/auth/logout', NULL, NULL),
(4, 'User setting', 'auth.setting', 'GET,PUT', '/auth/setting', NULL, NULL),
(5, 'Auth management', 'auth.management', '', '/auth/roles\r\n/auth/permissions\r\n/auth/menu\r\n/auth/logs', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `admin_roles`
--

CREATE TABLE `admin_roles` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(50) NOT NULL,
  `slug` varchar(50) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `admin_roles`
--

INSERT INTO `admin_roles` (`id`, `name`, `slug`, `created_at`, `updated_at`) VALUES
(1, 'Administrator', 'administrator', '2026-03-25 23:07:35', '2026-03-25 23:07:35');

-- --------------------------------------------------------

--
-- Table structure for table `admin_role_menu`
--

CREATE TABLE `admin_role_menu` (
  `role_id` int(11) NOT NULL,
  `menu_id` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `admin_role_menu`
--

INSERT INTO `admin_role_menu` (`role_id`, `menu_id`, `created_at`, `updated_at`) VALUES
(1, 2, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `admin_role_permissions`
--

CREATE TABLE `admin_role_permissions` (
  `role_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `admin_role_permissions`
--

INSERT INTO `admin_role_permissions` (`role_id`, `permission_id`, `created_at`, `updated_at`) VALUES
(1, 1, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `admin_role_users`
--

CREATE TABLE `admin_role_users` (
  `role_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `admin_role_users`
--

INSERT INTO `admin_role_users` (`role_id`, `user_id`, `created_at`, `updated_at`) VALUES
(1, 1, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `admin_users`
--

CREATE TABLE `admin_users` (
  `id` int(10) UNSIGNED NOT NULL,
  `username` varchar(190) NOT NULL,
  `password` varchar(60) NOT NULL,
  `name` varchar(255) NOT NULL,
  `avatar` varchar(255) DEFAULT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `admin_users`
--

INSERT INTO `admin_users` (`id`, `username`, `password`, `name`, `avatar`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'admin', '$2y$12$ReldQfboOrJYKiCQ6mDWpuofXdExpVC5ok/46/8s5adZrJ22F80BG', 'Administrator', NULL, NULL, '2026-03-25 23:07:35', '2026-03-25 23:55:21');

-- --------------------------------------------------------

--
-- Table structure for table `admin_user_permissions`
--

CREATE TABLE `admin_user_permissions` (
  `user_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`, `slug`, `description`, `created_at`, `updated_at`) VALUES
(1, 'test', 'test', NULL, '2026-03-26 00:35:17', '2026-03-26 00:35:17');

-- --------------------------------------------------------

--
-- Table structure for table `courses`
--

CREATE TABLE `courses` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `instructor_id` bigint(20) UNSIGNED NOT NULL,
  `category_id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `description` longtext DEFAULT NULL,
  `price` decimal(10,2) DEFAULT NULL,
  `is_free` tinyint(1) NOT NULL DEFAULT 0,
  `thumbnail` varchar(255) DEFAULT NULL,
  `status` enum('draft','published','closed') NOT NULL DEFAULT 'draft',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `courses`
--

INSERT INTO `courses` (`id`, `instructor_id`, `category_id`, `title`, `slug`, `description`, `price`, `is_free`, `thumbnail`, `status`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 'title', 'title', NULL, 0.00, 1, NULL, 'published', '2026-03-26 00:39:35', '2026-03-26 00:39:43');

-- --------------------------------------------------------

--
-- Table structure for table `enrollments`
--

CREATE TABLE `enrollments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `student_id` bigint(20) UNSIGNED NOT NULL,
  `course_id` bigint(20) UNSIGNED NOT NULL,
  `status` enum('active','completed','cancelled') NOT NULL DEFAULT 'active',
  `progress_percentage` int(11) NOT NULL DEFAULT 0,
  `last_watched_lesson_id` bigint(20) UNSIGNED DEFAULT NULL,
  `last_watched_time` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `lessons`
--

CREATE TABLE `lessons` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `course_id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `content` longtext DEFAULT NULL,
  `video_url` varchar(255) DEFAULT NULL,
  `duration` int(11) DEFAULT NULL,
  `order` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `lessons`
--

INSERT INTO `lessons` (`id`, `course_id`, `title`, `slug`, `content`, `video_url`, `duration`, `order`, `created_at`, `updated_at`) VALUES
(1, 1, 'test', 'test', NULL, NULL, NULL, 1, '2026-03-26 00:40:04', '2026-03-26 00:40:04');

-- --------------------------------------------------------

--
-- Table structure for table `media`
--

CREATE TABLE `media` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `model_type` varchar(255) NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL,
  `uuid` char(36) DEFAULT NULL,
  `collection_name` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `file_name` varchar(255) NOT NULL,
  `mime_type` varchar(255) DEFAULT NULL,
  `disk` varchar(255) NOT NULL,
  `conversions_disk` varchar(255) DEFAULT NULL,
  `size` bigint(20) UNSIGNED NOT NULL,
  `manipulations` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`manipulations`)),
  `custom_properties` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`custom_properties`)),
  `generated_conversions` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`generated_conversions`)),
  `responsive_images` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`responsive_images`)),
  `order_column` int(10) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2026_03_25_061523_create_permission_tables', 1),
(5, '2026_03_25_061532_create_media_table', 1),
(6, '2026_03_25_064701_create_categories_table', 1),
(7, '2026_03_25_064701_create_courses_table', 1),
(8, '2026_03_25_064701_create_lessons_table', 1),
(9, '2026_03_25_064702_create_enrollments_table', 1),
(10, '2026_03_25_064702_create_quizzes_table', 1),
(11, '2026_03_25_064703_create_orders_table', 1),
(12, '2026_03_25_064703_create_questions_table', 1),
(13, '2026_03_25_064703_create_reviews_table', 1),
(14, '2026_03_25_072217_create_personal_access_tokens_table', 1),
(15, '2016_01_04_173148_create_admin_tables', 2),
(16, '2026_03_26_055002_add_avatar_to_users_table', 3),
(17, '2026_03_26_060625_make_price_nullable_in_courses_table', 4);

-- --------------------------------------------------------

--
-- Table structure for table `model_has_permissions`
--

CREATE TABLE `model_has_permissions` (
  `permission_id` bigint(20) UNSIGNED NOT NULL,
  `model_type` varchar(255) NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `model_has_roles`
--

CREATE TABLE `model_has_roles` (
  `role_id` bigint(20) UNSIGNED NOT NULL,
  `model_type` varchar(255) NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `model_has_roles`
--

INSERT INTO `model_has_roles` (`role_id`, `model_type`, `model_id`) VALUES
(1, 'App\\Models\\User', 1),
(2, 'App\\Models\\User', 2),
(3, 'App\\Models\\User', 3);

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `course_id` bigint(20) UNSIGNED NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `status` enum('pending','completed','failed','refunded') NOT NULL DEFAULT 'pending',
  `transaction_id` varchar(255) DEFAULT NULL,
  `payment_method` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `permissions`
--

CREATE TABLE `permissions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `guard_name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `permissions`
--

INSERT INTO `permissions` (`id`, `name`, `guard_name`, `created_at`, `updated_at`) VALUES
(1, 'manage courses', 'web', '2026-03-25 02:53:52', '2026-03-25 02:53:52'),
(2, 'create courses', 'web', '2026-03-25 02:53:52', '2026-03-25 02:53:52'),
(3, 'edit courses', 'web', '2026-03-25 02:53:52', '2026-03-25 02:53:52'),
(4, 'delete courses', 'web', '2026-03-25 02:53:52', '2026-03-25 02:53:52'),
(5, 'manage lessons', 'web', '2026-03-25 02:53:52', '2026-03-25 02:53:52'),
(6, 'manage enrollments', 'web', '2026-03-25 02:53:52', '2026-03-25 02:53:52'),
(7, 'view analytics', 'web', '2026-03-25 02:53:52', '2026-03-25 02:53:52'),
(8, 'enroll in course', 'web', '2026-03-25 02:53:52', '2026-03-25 02:53:52'),
(9, 'watch lessons', 'web', '2026-03-25 02:53:52', '2026-03-25 02:53:52'),
(10, 'submit quiz', 'web', '2026-03-25 02:53:52', '2026-03-25 02:53:52'),
(11, 'add reviews', 'web', '2026-03-25 02:53:52', '2026-03-25 02:53:52'),
(12, 'manage users', 'web', '2026-03-25 02:53:52', '2026-03-25 02:53:52'),
(13, 'manage categories', 'web', '2026-03-25 02:53:52', '2026-03-25 02:53:52');

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` text NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `questions`
--

CREATE TABLE `questions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `quiz_id` bigint(20) UNSIGNED NOT NULL,
  `question_text` text NOT NULL,
  `options` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`options`)),
  `correct_option` int(11) NOT NULL,
  `type` enum('mcq','tf') NOT NULL DEFAULT 'mcq',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `quizzes`
--

CREATE TABLE `quizzes` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `lesson_id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `passing_score` int(11) NOT NULL DEFAULT 70,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `reviews`
--

CREATE TABLE `reviews` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `course_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `rating` decimal(2,1) NOT NULL,
  `comment` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `guard_name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`id`, `name`, `guard_name`, `created_at`, `updated_at`) VALUES
(1, 'Admin', 'web', '2026-03-25 02:53:52', '2026-03-25 02:53:52'),
(2, 'Instructor', 'web', '2026-03-25 02:53:52', '2026-03-25 02:53:52'),
(3, 'Student', 'web', '2026-03-25 02:53:52', '2026-03-25 02:53:52');

-- --------------------------------------------------------

--
-- Table structure for table `role_has_permissions`
--

CREATE TABLE `role_has_permissions` (
  `permission_id` bigint(20) UNSIGNED NOT NULL,
  `role_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `role_has_permissions`
--

INSERT INTO `role_has_permissions` (`permission_id`, `role_id`) VALUES
(1, 1),
(2, 1),
(2, 2),
(3, 1),
(3, 2),
(4, 1),
(4, 2),
(5, 1),
(5, 2),
(6, 1),
(7, 1),
(7, 2),
(8, 1),
(8, 3),
(9, 1),
(9, 3),
(10, 1),
(10, 3),
(11, 1),
(11, 3),
(12, 1),
(13, 1);

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('8u2pIVUlAhcMGHRRqRtGWUKmWbVYUOgfAyeHtgnZ', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', 'YTo0OntzOjk6Il9wcmV2aW91cyI7YToyOntzOjM6InVybCI7czoyMToiaHR0cDovL2xvY2FsaG9zdDo4MDAwIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX1zOjY6Il90b2tlbiI7czo0MDoib1VQY1pZdGdCVEtMSTN4a2Iyb2J3djlkMjJ2OGk2ZzRmWDZZVzA2NCI7czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6NDt9', 1774506052),
('KYyH3YfR0egxhts2yeD5GLvEOOayUsHzf1QRgYyZ', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoidW1DZ1VLYm9ZZTVPNTQ1YUdya3FlNnZOdG50a3NVRWZ3S1NJZEQ0dSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjc6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbiI7czo1OiJyb3V0ZSI7czo1OiJsb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fXM6MzoidXJsIjthOjE6e3M6ODoiaW50ZW5kZWQiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7fX0=', 1774505631),
('nBLWA6lIxxPbclMJYSVvKtwLYkWxap9jXQFLP8Wj', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', 'YTozOntzOjk6Il9wcmV2aW91cyI7YToyOntzOjM6InVybCI7czozODoiaHR0cDovLzEyNy4wLjAuMTo4MDAwL2FkbWluL2F1dGgvbG9naW4iO3M6NToicm91dGUiO3M6MTE6ImFkbWluLmxvZ2luIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo2OiJfdG9rZW4iO3M6NDA6Ik5FRnI0UVhnWWVZQ0h6alNxZTVGR3h0d0hiSm9QY1FzM3A0ek04M0EiO30=', 1774508063);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `avatar` varchar(255) DEFAULT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `avatar`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Admin User', 'admin@lms.com', NULL, NULL, '$2y$12$dDZmta3aFER0pkqxf2IZlurbODiC3ujBMKLLluMHaV5vpDayCGaxa', NULL, '2026-03-25 02:53:53', '2026-03-25 02:53:53'),
(2, 'Instructor User', 'instructor@lms.com', NULL, NULL, '$2y$12$JYsUTJ3lUc.XacRFv5uJ1uoIl5k0blFhDVOf/igSZexQmmexEM0BG', NULL, '2026-03-25 02:53:53', '2026-03-25 02:53:53'),
(3, 'Student User', 'student@lms.com', NULL, NULL, '$2y$12$4Oog2tDTYOk88KcsCqLppOHrsSj4TLjkbpWmtOAVaFC4CDR4NE.ou', NULL, '2026-03-25 02:53:53', '2026-03-25 02:53:53'),
(4, 'Test Student', 'user@example.com', 'avatars/DbScx3GKO18F6J0VyYzzwV7pr0oToUoC62750yAt.jpg', NULL, '$2y$12$atFU9fywV8qfe3MjyUQz5OgW9AczDsaJ7L..xU6uzM9UmIXOY2epq', NULL, '2026-03-26 00:13:03', '2026-03-26 00:24:05');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin_menu`
--
ALTER TABLE `admin_menu`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `admin_operation_log`
--
ALTER TABLE `admin_operation_log`
  ADD PRIMARY KEY (`id`),
  ADD KEY `admin_operation_log_user_id_index` (`user_id`);

--
-- Indexes for table `admin_permissions`
--
ALTER TABLE `admin_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `admin_permissions_name_unique` (`name`),
  ADD UNIQUE KEY `admin_permissions_slug_unique` (`slug`);

--
-- Indexes for table `admin_roles`
--
ALTER TABLE `admin_roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `admin_roles_name_unique` (`name`),
  ADD UNIQUE KEY `admin_roles_slug_unique` (`slug`);

--
-- Indexes for table `admin_role_menu`
--
ALTER TABLE `admin_role_menu`
  ADD KEY `admin_role_menu_role_id_menu_id_index` (`role_id`,`menu_id`);

--
-- Indexes for table `admin_role_permissions`
--
ALTER TABLE `admin_role_permissions`
  ADD KEY `admin_role_permissions_role_id_permission_id_index` (`role_id`,`permission_id`);

--
-- Indexes for table `admin_role_users`
--
ALTER TABLE `admin_role_users`
  ADD KEY `admin_role_users_role_id_user_id_index` (`role_id`,`user_id`);

--
-- Indexes for table `admin_users`
--
ALTER TABLE `admin_users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `admin_users_username_unique` (`username`);

--
-- Indexes for table `admin_user_permissions`
--
ALTER TABLE `admin_user_permissions`
  ADD KEY `admin_user_permissions_user_id_permission_id_index` (`user_id`,`permission_id`);

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_expiration_index` (`expiration`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_locks_expiration_index` (`expiration`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `categories_slug_unique` (`slug`);

--
-- Indexes for table `courses`
--
ALTER TABLE `courses`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `courses_slug_unique` (`slug`),
  ADD KEY `courses_instructor_id_foreign` (`instructor_id`),
  ADD KEY `courses_category_id_foreign` (`category_id`);

--
-- Indexes for table `enrollments`
--
ALTER TABLE `enrollments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `enrollments_student_id_foreign` (`student_id`),
  ADD KEY `enrollments_course_id_foreign` (`course_id`),
  ADD KEY `enrollments_last_watched_lesson_id_foreign` (`last_watched_lesson_id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indexes for table `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `lessons`
--
ALTER TABLE `lessons`
  ADD PRIMARY KEY (`id`),
  ADD KEY `lessons_course_id_foreign` (`course_id`);

--
-- Indexes for table `media`
--
ALTER TABLE `media`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `media_uuid_unique` (`uuid`),
  ADD KEY `media_model_type_model_id_index` (`model_type`,`model_id`),
  ADD KEY `media_order_column_index` (`order_column`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`model_id`,`model_type`),
  ADD KEY `model_has_permissions_model_id_model_type_index` (`model_id`,`model_type`);

--
-- Indexes for table `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD PRIMARY KEY (`role_id`,`model_id`,`model_type`),
  ADD KEY `model_has_roles_model_id_model_type_index` (`model_id`,`model_type`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `orders_user_id_foreign` (`user_id`),
  ADD KEY `orders_course_id_foreign` (`course_id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `permissions`
--
ALTER TABLE `permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `permissions_name_guard_name_unique` (`name`,`guard_name`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`),
  ADD KEY `personal_access_tokens_expires_at_index` (`expires_at`);

--
-- Indexes for table `questions`
--
ALTER TABLE `questions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `questions_quiz_id_foreign` (`quiz_id`);

--
-- Indexes for table `quizzes`
--
ALTER TABLE `quizzes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `quizzes_lesson_id_foreign` (`lesson_id`);

--
-- Indexes for table `reviews`
--
ALTER TABLE `reviews`
  ADD PRIMARY KEY (`id`),
  ADD KEY `reviews_course_id_foreign` (`course_id`),
  ADD KEY `reviews_user_id_foreign` (`user_id`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `roles_name_guard_name_unique` (`name`,`guard_name`);

--
-- Indexes for table `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`role_id`),
  ADD KEY `role_has_permissions_role_id_foreign` (`role_id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin_menu`
--
ALTER TABLE `admin_menu`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `admin_operation_log`
--
ALTER TABLE `admin_operation_log`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=76;

--
-- AUTO_INCREMENT for table `admin_permissions`
--
ALTER TABLE `admin_permissions`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `admin_roles`
--
ALTER TABLE `admin_roles`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `admin_users`
--
ALTER TABLE `admin_users`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `courses`
--
ALTER TABLE `courses`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `enrollments`
--
ALTER TABLE `enrollments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `lessons`
--
ALTER TABLE `lessons`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `media`
--
ALTER TABLE `media`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `permissions`
--
ALTER TABLE `permissions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `questions`
--
ALTER TABLE `questions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `quizzes`
--
ALTER TABLE `quizzes`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `reviews`
--
ALTER TABLE `reviews`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `courses`
--
ALTER TABLE `courses`
  ADD CONSTRAINT `courses_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `courses_instructor_id_foreign` FOREIGN KEY (`instructor_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `enrollments`
--
ALTER TABLE `enrollments`
  ADD CONSTRAINT `enrollments_course_id_foreign` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `enrollments_last_watched_lesson_id_foreign` FOREIGN KEY (`last_watched_lesson_id`) REFERENCES `lessons` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `enrollments_student_id_foreign` FOREIGN KEY (`student_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `lessons`
--
ALTER TABLE `lessons`
  ADD CONSTRAINT `lessons_course_id_foreign` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD CONSTRAINT `model_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD CONSTRAINT `model_has_roles_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_course_id_foreign` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `orders_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `questions`
--
ALTER TABLE `questions`
  ADD CONSTRAINT `questions_quiz_id_foreign` FOREIGN KEY (`quiz_id`) REFERENCES `quizzes` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `quizzes`
--
ALTER TABLE `quizzes`
  ADD CONSTRAINT `quizzes_lesson_id_foreign` FOREIGN KEY (`lesson_id`) REFERENCES `lessons` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `reviews`
--
ALTER TABLE `reviews`
  ADD CONSTRAINT `reviews_course_id_foreign` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `reviews_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD CONSTRAINT `role_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `role_has_permissions_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
