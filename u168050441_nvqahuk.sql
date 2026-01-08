-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: Jan 08, 2026 at 11:21 AM
-- Server version: 11.8.3-MariaDB-log
-- PHP Version: 7.2.34

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `u168050441_nvqahuk`
--

-- --------------------------------------------------------

--
-- Table structure for table `academic_levels`
--

CREATE TABLE `academic_levels` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `academic_levels`
--

INSERT INTO `academic_levels` (`id`, `name`) VALUES
(1, 'Level 1'),
(2, 'Level 2'),
(3, 'Level 3'),
(4, 'Level 4'),
(5, 'Level 5'),
(6, 'Level 6'),
(7, 'Level 7'),
(8, 'Level 8');

-- --------------------------------------------------------

--
-- Table structure for table `blogs`
--

CREATE TABLE `blogs` (
  `id` int(10) UNSIGNED NOT NULL,
  `category_id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `canonical` varchar(255) DEFAULT NULL,
  `meta_description` text DEFAULT NULL,
  `description` longtext NOT NULL,
  `image_path` varchar(255) DEFAULT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `is_published` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` int(11) NOT NULL,
  `name` varchar(225) NOT NULL,
  `slug` varchar(225) NOT NULL,
  `created_at` timestamp NOT NULL,
  `updated_at` timestamp NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`, `slug`, `created_at`, `updated_at`) VALUES
(1, 'Assignment Writing', 'assignment-writing', '2025-03-21 17:27:41', '2025-03-21 17:27:41'),
(2, 'Academic Writing', 'academic-writing', '2025-03-21 17:28:02', '2025-03-21 17:28:02'),
(3, 'Content Writing', 'content-writing', '2025-03-21 16:42:10', '2025-03-21 16:42:10'),
(4, 'Essay Writing', 'essay-writing', '2025-03-21 16:42:10', '2025-03-21 16:42:10'),
(5, 'Research Paper', 'research-paper', '2025-03-21 16:43:22', '2025-03-21 16:43:22'),
(6, 'Admission', 'admission', '2025-03-21 16:43:22', '2025-03-21 16:43:22'),
(7, 'Jobs', 'jobs', '2025-03-21 16:43:22', '2025-03-21 16:43:22'),
(8, 'Tips', 'tips', '2025-03-21 16:43:22', '2025-03-21 16:43:22');

-- --------------------------------------------------------

--
-- Table structure for table `contacts`
--

CREATE TABLE `contacts` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `country` varchar(255) NOT NULL,
  `subject` varchar(255) NOT NULL,
  `phone` varchar(255) NOT NULL,
  `detail` mediumtext DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `countries`
--

CREATE TABLE `countries` (
  `id` int(10) UNSIGNED NOT NULL,
  `code` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `countries`
--

INSERT INTO `countries` (`id`, `code`, `name`) VALUES
(1, 'AF', 'Afghanistan'),
(2, 'AL', 'Albania'),
(3, 'DZ', 'Algeria'),
(4, 'AS', 'American Samoa'),
(5, 'AD', 'Andorra'),
(6, 'AO', 'Angola'),
(7, 'AI', 'Anguilla'),
(8, 'AQ', 'Antarctica'),
(9, 'AG', 'Antigua and/or Barbuda'),
(10, 'AR', 'Argentina'),
(11, 'AM', 'Armenia'),
(12, 'AW', 'Aruba'),
(13, 'AU', 'Australia'),
(14, 'AT', 'Austria'),
(15, 'AZ', 'Azerbaijan'),
(16, 'BS', 'Bahamas'),
(17, 'BH', 'Bahrain'),
(18, 'BD', 'Bangladesh'),
(19, 'BB', 'Barbados'),
(20, 'BY', 'Belarus'),
(21, 'BE', 'Belgium'),
(22, 'BZ', 'Belize'),
(23, 'BJ', 'Benin'),
(24, 'BM', 'Bermuda'),
(25, 'BT', 'Bhutan'),
(26, 'BO', 'Bolivia'),
(27, 'BA', 'Bosnia and Herzegovina'),
(28, 'BW', 'Botswana'),
(29, 'BV', 'Bouvet Island'),
(30, 'BR', 'Brazil'),
(31, 'IO', 'British lndian Ocean Territory'),
(32, 'BN', 'Brunei Darussalam'),
(33, 'BG', 'Bulgaria'),
(34, 'BF', 'Burkina Faso'),
(35, 'BI', 'Burundi'),
(36, 'CA', 'Canada'),
(37, 'KH', 'Cambodia'),
(38, 'CM', 'Cameroon'),
(39, 'CV', 'Cape Verde'),
(40, 'KY', 'Cayman Islands'),
(41, 'CF', 'Central African Republic'),
(42, 'TD', 'Chad'),
(43, 'CL', 'Chile'),
(44, 'CN', 'China'),
(45, 'CX', 'Christmas Island'),
(46, 'CC', 'Cocos (Keeling) Islands'),
(47, 'CO', 'Colombia'),
(48, 'KM', 'Comoros'),
(49, 'CG', 'Congo'),
(50, 'CK', 'Cook Islands'),
(51, 'CR', 'Costa Rica'),
(52, 'HR', 'Croatia (Hrvatska)'),
(53, 'CU', 'Cuba'),
(54, 'CY', 'Cyprus'),
(55, 'CZ', 'Czech Republic'),
(56, 'CD', 'Democratic Republic of Congo'),
(57, 'DK', 'Denmark'),
(58, 'DJ', 'Djibouti'),
(59, 'DM', 'Dominica'),
(60, 'DO', 'Dominican Republic'),
(61, 'TP', 'East Timor'),
(62, 'EC', 'Ecudaor'),
(63, 'EG', 'Egypt'),
(64, 'SV', 'El Salvador'),
(65, 'GQ', 'Equatorial Guinea'),
(66, 'ER', 'Eritrea'),
(67, 'EE', 'Estonia'),
(68, 'ET', 'Ethiopia'),
(69, 'FK', 'Falkland Islands (Malvinas)'),
(70, 'FO', 'Faroe Islands'),
(71, 'FJ', 'Fiji'),
(72, 'FI', 'Finland'),
(73, 'FR', 'France'),
(74, 'FX', 'France, Metropolitan'),
(75, 'GF', 'French Guiana'),
(76, 'PF', 'French Polynesia'),
(77, 'TF', 'French Southern Territories'),
(78, 'GA', 'Gabon'),
(79, 'GM', 'Gambia'),
(80, 'GE', 'Georgia'),
(81, 'DE', 'Germany'),
(82, 'GH', 'Ghana'),
(83, 'GI', 'Gibraltar'),
(84, 'GR', 'Greece'),
(85, 'GL', 'Greenland'),
(86, 'GD', 'Grenada'),
(87, 'GP', 'Guadeloupe'),
(88, 'GU', 'Guam'),
(89, 'GT', 'Guatemala'),
(90, 'GN', 'Guinea'),
(91, 'GW', 'Guinea-Bissau'),
(92, 'GY', 'Guyana'),
(93, 'HT', 'Haiti'),
(94, 'HM', 'Heard and Mc Donald Islands'),
(95, 'HN', 'Honduras'),
(96, 'HK', 'Hong Kong'),
(97, 'HU', 'Hungary'),
(98, 'IS', 'Iceland'),
(99, 'IN', 'India'),
(100, 'ID', 'Indonesia'),
(101, 'IR', 'Iran (Islamic Republic of)'),
(102, 'IQ', 'Iraq'),
(103, 'IE', 'Ireland'),
(104, 'IL', 'Israel'),
(105, 'IT', 'Italy'),
(106, 'CI', 'Ivory Coast'),
(107, 'JM', 'Jamaica'),
(108, 'JP', 'Japan'),
(109, 'JO', 'Jordan'),
(110, 'KZ', 'Kazakhstan'),
(111, 'KE', 'Kenya'),
(112, 'KI', 'Kiribati'),
(113, 'KP', 'Korea, Democratic People\'s Republic of'),
(114, 'KR', 'Korea, Republic of'),
(115, 'KW', 'Kuwait'),
(116, 'KG', 'Kyrgyzstan'),
(117, 'LA', 'Lao People\'s Democratic Republic'),
(118, 'LV', 'Latvia'),
(119, 'LB', 'Lebanon'),
(120, 'LS', 'Lesotho'),
(121, 'LR', 'Liberia'),
(122, 'LY', 'Libyan Arab Jamahiriya'),
(123, 'LI', 'Liechtenstein'),
(124, 'LT', 'Lithuania'),
(125, 'LU', 'Luxembourg'),
(126, 'MO', 'Macau'),
(127, 'MK', 'Macedonia'),
(128, 'MG', 'Madagascar'),
(129, 'MW', 'Malawi'),
(130, 'MY', 'Malaysia'),
(131, 'MV', 'Maldives'),
(132, 'ML', 'Mali'),
(133, 'MT', 'Malta'),
(134, 'MH', 'Marshall Islands'),
(135, 'MQ', 'Martinique'),
(136, 'MR', 'Mauritania'),
(137, 'MU', 'Mauritius'),
(138, 'TY', 'Mayotte'),
(139, 'MX', 'Mexico'),
(140, 'FM', 'Micronesia, Federated States of'),
(141, 'MD', 'Moldova, Republic of'),
(142, 'MC', 'Monaco'),
(143, 'MN', 'Mongolia'),
(144, 'MS', 'Montserrat'),
(145, 'MA', 'Morocco'),
(146, 'MZ', 'Mozambique'),
(147, 'MM', 'Myanmar'),
(148, 'NA', 'Namibia'),
(149, 'NR', 'Nauru'),
(150, 'NP', 'Nepal'),
(151, 'NL', 'Netherlands'),
(152, 'AN', 'Netherlands Antilles'),
(153, 'NC', 'New Caledonia'),
(154, 'NZ', 'New Zealand'),
(155, 'NI', 'Nicaragua'),
(156, 'NE', 'Niger'),
(157, 'NG', 'Nigeria'),
(158, 'NU', 'Niue'),
(159, 'NF', 'Norfork Island'),
(160, 'MP', 'Northern Mariana Islands'),
(161, 'NO', 'Norway'),
(162, 'OM', 'Oman'),
(163, 'PK', 'Pakistan'),
(164, 'PW', 'Palau'),
(165, 'PA', 'Panama'),
(166, 'PG', 'Papua New Guinea'),
(167, 'PY', 'Paraguay'),
(168, 'PE', 'Peru'),
(169, 'PH', 'Philippines'),
(170, 'PN', 'Pitcairn'),
(171, 'PL', 'Poland'),
(172, 'PT', 'Portugal'),
(173, 'PR', 'Puerto Rico'),
(174, 'QA', 'Qatar'),
(175, 'SS', 'Republic of South Sudan'),
(176, 'RE', 'Reunion'),
(177, 'RO', 'Romania'),
(178, 'RU', 'Russian Federation'),
(179, 'RW', 'Rwanda'),
(180, 'KN', 'Saint Kitts and Nevis'),
(181, 'LC', 'Saint Lucia'),
(182, 'VC', 'Saint Vincent and the Grenadines'),
(183, 'WS', 'Samoa'),
(184, 'SM', 'San Marino'),
(185, 'ST', 'Sao Tome and Principe'),
(186, 'SA', 'Saudi Arabia'),
(187, 'SN', 'Senegal'),
(188, 'RS', 'Serbia'),
(189, 'SC', 'Seychelles'),
(190, 'SL', 'Sierra Leone'),
(191, 'SG', 'Singapore'),
(192, 'SK', 'Slovakia'),
(193, 'SI', 'Slovenia'),
(194, 'SB', 'Solomon Islands'),
(195, 'SO', 'Somalia'),
(196, 'ZA', 'South Africa'),
(197, 'GS', 'South Georgia South Sandwich Islands'),
(198, 'ES', 'Spain'),
(199, 'LK', 'Sri Lanka'),
(200, 'SH', 'St. Helena'),
(201, 'PM', 'St. Pierre and Miquelon'),
(202, 'SD', 'Sudan'),
(203, 'SR', 'Suriname'),
(204, 'SJ', 'Svalbarn and Jan Mayen Islands'),
(205, 'SZ', 'Swaziland'),
(206, 'SE', 'Sweden'),
(207, 'CH', 'Switzerland'),
(208, 'SY', 'Syrian Arab Republic'),
(209, 'TW', 'Taiwan'),
(210, 'TJ', 'Tajikistan'),
(211, 'TZ', 'Tanzania, United Republic of'),
(212, 'TH', 'Thailand'),
(213, 'TG', 'Togo'),
(214, 'TK', 'Tokelau'),
(215, 'TO', 'Tonga'),
(216, 'TT', 'Trinidad and Tobago'),
(217, 'TN', 'Tunisia'),
(218, 'TR', 'Turkey'),
(219, 'TM', 'Turkmenistan'),
(220, 'TC', 'Turks and Caicos Islands'),
(221, 'TV', 'Tuvalu'),
(222, 'UG', 'Uganda'),
(223, 'UA', 'Ukraine'),
(224, 'AE', 'United Arab Emirates'),
(225, 'GB', 'United Kingdom'),
(226, 'US', 'United States'),
(227, 'UM', 'United States minor outlying islands'),
(228, 'UY', 'Uruguay'),
(229, 'UZ', 'Uzbekistan'),
(230, 'VU', 'Vanuatu'),
(231, 'VA', 'Vatican City State'),
(232, 'VE', 'Venezuela'),
(233, 'VN', 'Vietnam'),
(234, 'VG', 'Virgin Islands (British)'),
(235, 'VI', 'Virgin Islands (U.S.)'),
(236, 'WF', 'Wallis and Futuna Islands'),
(237, 'EH', 'Western Sahara'),
(238, 'YE', 'Yemen'),
(239, 'YU', 'Yugoslavia'),
(240, 'ZR', 'Zaire'),
(241, 'ZM', 'Zambia'),
(242, 'ZW', 'Zimbabwe');

-- --------------------------------------------------------

--
-- Table structure for table `deadlines`
--

CREATE TABLE `deadlines` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `duration_in_days` double(4,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `deadlines`
--

INSERT INTO `deadlines` (`id`, `name`, `duration_in_days`) VALUES
(1, '20 Days +', 20.00),
(2, '15 Days ', 15.00),
(3, '10 Days', 10.00),
(4, '7 Days', 7.00),
(5, '6 Days', 6.00),
(6, '5 Days', 5.00),
(7, '4 Days', 4.00),
(8, '3 Days', 3.00),
(9, '2 Days', 2.00),
(10, '24 Hours', 1.00),
(11, '12 Hours', 0.50),
(12, '6 Hours', 0.25);

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `fares`
--

CREATE TABLE `fares` (
  `id` int(10) UNSIGNED NOT NULL,
  `academic_level_id` int(10) UNSIGNED NOT NULL,
  `deadline_id` int(10) UNSIGNED NOT NULL,
  `per_page_price` double(6,2) NOT NULL,
  `per_slide_price` double(6,2) NOT NULL,
  `per_poster_price` double(6,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `fares`
--

INSERT INTO `fares` (`id`, `academic_level_id`, `deadline_id`, `per_page_price`, `per_slide_price`, `per_poster_price`) VALUES
(845, 1, 1, 4.00, 4.00, 100.00),
(846, 1, 2, 6.00, 6.00, 120.00),
(847, 1, 3, 8.00, 8.00, 140.00),
(848, 1, 4, 10.00, 10.00, 160.00),
(849, 1, 5, 12.00, 12.00, 180.00),
(850, 1, 6, 14.00, 14.00, 200.00),
(851, 1, 7, 16.00, 16.00, 220.00),
(852, 1, 8, 18.00, 18.00, 240.00),
(853, 1, 9, 20.00, 20.00, 260.00),
(854, 1, 10, 22.00, 22.00, 280.00),
(855, 1, 11, 24.00, 24.00, 300.00),
(856, 1, 12, 26.00, 26.00, 320.00),
(857, 2, 1, 4.00, 4.00, 100.00),
(858, 2, 2, 6.00, 6.00, 120.00),
(859, 2, 3, 8.00, 8.00, 140.00),
(860, 2, 4, 10.00, 10.00, 160.00),
(861, 2, 5, 12.00, 12.00, 180.00),
(862, 2, 6, 14.00, 14.00, 200.00),
(863, 2, 7, 16.00, 16.00, 220.00),
(864, 2, 8, 18.00, 18.00, 240.00),
(865, 2, 9, 20.00, 20.00, 260.00),
(866, 2, 10, 22.00, 22.00, 280.00),
(867, 2, 11, 24.00, 24.00, 300.00),
(868, 2, 12, 26.00, 26.00, 320.00),
(869, 3, 1, 6.00, 6.00, 100.00),
(870, 3, 2, 8.00, 8.00, 120.00),
(871, 3, 3, 10.00, 10.00, 140.00),
(872, 3, 4, 12.00, 12.00, 160.00),
(873, 3, 5, 14.00, 14.00, 180.00),
(874, 3, 6, 16.00, 16.00, 200.00),
(875, 3, 7, 18.00, 18.00, 220.00),
(876, 3, 8, 20.00, 20.00, 240.00),
(877, 3, 9, 22.00, 22.00, 260.00),
(878, 3, 10, 24.00, 24.00, 280.00),
(879, 3, 11, 26.00, 26.00, 300.00),
(880, 3, 12, 28.00, 28.00, 320.00),
(881, 4, 1, 6.00, 6.00, 100.00),
(882, 4, 2, 8.00, 8.00, 120.00),
(883, 4, 3, 10.00, 10.00, 140.00),
(884, 4, 4, 12.00, 12.00, 160.00),
(885, 4, 5, 14.00, 14.00, 180.00),
(886, 4, 6, 16.00, 16.00, 200.00),
(887, 4, 7, 18.00, 18.00, 220.00),
(888, 4, 8, 20.00, 20.00, 240.00),
(889, 4, 9, 22.00, 22.00, 260.00),
(890, 4, 10, 24.00, 24.00, 280.00),
(891, 4, 11, 26.00, 26.00, 300.00),
(892, 4, 12, 28.00, 28.00, 320.00),
(893, 5, 1, 8.00, 8.00, 150.00),
(894, 5, 2, 10.00, 10.00, 170.00),
(895, 5, 3, 12.00, 12.00, 190.00),
(896, 5, 4, 14.00, 14.00, 210.00),
(897, 5, 5, 16.00, 16.00, 230.00),
(898, 5, 6, 18.00, 18.00, 250.00),
(899, 5, 7, 20.00, 20.00, 270.00),
(900, 5, 8, 22.00, 22.00, 290.00),
(901, 5, 9, 24.00, 24.00, 310.00),
(902, 5, 10, 26.00, 26.00, 330.00),
(903, 5, 11, 28.00, 28.00, 350.00),
(904, 5, 12, 30.00, 30.00, 370.00),
(905, 6, 1, 8.00, 8.00, 150.00),
(906, 6, 2, 10.00, 10.00, 170.00),
(907, 6, 3, 12.00, 12.00, 190.00),
(908, 6, 4, 14.00, 14.00, 210.00),
(909, 6, 5, 16.00, 16.00, 230.00),
(910, 6, 6, 18.00, 18.00, 250.00),
(911, 6, 7, 20.00, 20.00, 270.00),
(912, 6, 8, 22.00, 22.00, 290.00),
(913, 6, 9, 24.00, 24.00, 310.00),
(914, 6, 10, 26.00, 26.00, 330.00),
(915, 6, 11, 28.00, 28.00, 350.00),
(916, 6, 12, 30.00, 30.00, 370.00),
(917, 7, 3, 14.00, 14.00, 240.00),
(918, 7, 11, 30.00, 30.00, 400.00),
(919, 7, 2, 12.00, 12.00, 220.00),
(920, 7, 9, 26.00, 26.00, 360.00),
(921, 7, 1, 10.00, 10.00, 200.00),
(922, 7, 10, 28.00, 28.00, 380.00),
(923, 7, 8, 24.00, 24.00, 340.00),
(924, 7, 7, 22.00, 22.00, 320.00),
(925, 7, 6, 20.00, 20.00, 300.00),
(926, 7, 5, 18.00, 18.00, 280.00),
(927, 7, 12, 32.00, 32.00, 420.00),
(928, 7, 4, 16.00, 16.00, 260.00),
(932, 8, 3, 16.00, 16.00, 290.00),
(933, 8, 11, 32.00, 32.00, 450.00),
(934, 8, 2, 14.00, 14.00, 270.00),
(935, 8, 9, 28.00, 28.00, 410.00),
(936, 8, 1, 12.00, 12.00, 250.00),
(937, 8, 10, 30.00, 30.00, 430.00),
(938, 8, 8, 26.00, 26.00, 390.00),
(939, 8, 7, 24.00, 24.00, 370.00),
(940, 8, 6, 22.00, 22.00, 350.00),
(941, 8, 5, 20.00, 20.00, 330.00),
(942, 8, 12, 34.00, 34.00, 470.00),
(943, 8, 4, 18.00, 18.00, 310.00),
(947, 7, 1, 10.00, 10.00, 200.00),
(948, 7, 2, 12.00, 12.00, 220.00),
(949, 7, 3, 14.00, 14.00, 240.00),
(950, 7, 4, 16.00, 16.00, 260.00),
(951, 7, 5, 18.00, 18.00, 280.00),
(952, 7, 6, 20.00, 20.00, 300.00),
(953, 7, 7, 22.00, 22.00, 320.00),
(954, 7, 8, 24.00, 24.00, 340.00),
(955, 7, 9, 26.00, 26.00, 360.00),
(956, 7, 10, 28.00, 28.00, 380.00),
(957, 7, 11, 30.00, 30.00, 400.00),
(958, 7, 12, 32.00, 32.00, 420.00),
(962, 8, 1, 12.00, 12.00, 250.00),
(963, 8, 2, 14.00, 14.00, 270.00),
(964, 8, 3, 16.00, 16.00, 290.00),
(965, 8, 4, 18.00, 18.00, 310.00),
(966, 8, 5, 20.00, 20.00, 330.00),
(967, 8, 6, 22.00, 22.00, 350.00),
(968, 8, 7, 24.00, 24.00, 370.00),
(969, 8, 8, 26.00, 26.00, 390.00),
(970, 8, 9, 28.00, 28.00, 410.00),
(971, 8, 10, 30.00, 30.00, 430.00),
(972, 8, 11, 32.00, 32.00, 450.00),
(973, 8, 12, 34.00, 34.00, 470.00);

-- --------------------------------------------------------

--
-- Table structure for table `fares_backup`
--

CREATE TABLE `fares_backup` (
  `id` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `academic_level_id` int(10) UNSIGNED NOT NULL,
  `deadline_id` int(10) UNSIGNED NOT NULL,
  `per_page_price` double(6,2) NOT NULL,
  `per_slide_price` double(6,2) NOT NULL,
  `per_poster_price` double(6,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `fares_backup`
--

INSERT INTO `fares_backup` (`id`, `academic_level_id`, `deadline_id`, `per_page_price`, `per_slide_price`, `per_poster_price`) VALUES
(1, 1, 1, 4.00, 4.00, 10.00),
(3, 1, 3, 4.00, 4.00, 10.00),
(4, 1, 4, 4.00, 4.00, 10.00),
(5, 1, 5, 4.00, 4.00, 10.00),
(6, 1, 6, 4.00, 4.00, 10.00),
(7, 1, 7, 4.00, 4.00, 10.00),
(8, 1, 8, 4.00, 4.00, 10.00),
(9, 1, 9, 4.00, 4.00, 10.00),
(10, 1, 10, 4.00, 4.00, 10.00),
(11, 1, 11, 4.00, 4.00, 10.00),
(12, 2, 1, 4.00, 4.00, 10.00),
(14, 2, 3, 4.00, 4.00, 10.00),
(15, 2, 4, 4.00, 4.00, 10.00),
(16, 2, 5, 4.00, 4.00, 10.00),
(17, 2, 6, 4.00, 4.00, 10.00),
(18, 2, 7, 4.00, 4.00, 10.00),
(19, 2, 8, 4.00, 4.00, 10.00),
(20, 2, 9, 4.00, 4.00, 10.00),
(21, 2, 10, 4.00, 4.00, 10.00),
(22, 2, 11, 4.00, 4.00, 10.00),
(23, 3, 1, 6.00, 6.00, 15.00),
(25, 3, 3, 6.00, 6.00, 15.00),
(26, 3, 4, 6.00, 6.00, 15.00),
(27, 3, 5, 6.00, 6.00, 15.00),
(28, 3, 6, 6.00, 6.00, 15.00),
(29, 3, 7, 6.00, 6.00, 15.00),
(30, 3, 8, 6.00, 6.00, 15.00),
(31, 3, 9, 6.00, 6.00, 15.00),
(32, 3, 10, 6.00, 6.00, 15.00),
(33, 3, 11, 6.00, 6.00, 15.00),
(34, 4, 1, 6.00, 6.00, 15.00),
(36, 4, 3, 6.00, 6.00, 15.00),
(37, 4, 4, 6.00, 6.00, 15.00),
(38, 4, 5, 6.00, 6.00, 15.00),
(39, 4, 6, 6.00, 6.00, 15.00),
(40, 4, 7, 6.00, 6.00, 15.00),
(41, 4, 8, 6.00, 6.00, 15.00),
(42, 4, 9, 6.00, 6.00, 15.00),
(43, 4, 10, 6.00, 6.00, 15.00),
(44, 4, 11, 6.00, 6.00, 15.00),
(45, 1, 12, 4.00, 4.00, 10.00),
(46, 2, 12, 4.00, 4.00, 10.00),
(47, 3, 12, 6.00, 6.00, 15.00),
(48, 4, 12, 6.00, 6.00, 15.00),
(49, 2, 1, 4.00, 4.00, 10.00),
(50, 3, 1, 6.00, 6.00, 15.00),
(51, 4, 1, 6.00, 6.00, 15.00),
(52, 1, 2, 4.00, 4.00, 10.00),
(53, 2, 2, 4.00, 4.00, 10.00),
(54, 3, 2, 6.00, 6.00, 15.00),
(55, 4, 2, 6.00, 6.00, 15.00),
(56, 5, 1, 8.00, 8.00, 20.00),
(57, 5, 3, 8.00, 8.00, 20.00),
(58, 5, 4, 8.00, 8.00, 20.00),
(59, 5, 5, 8.00, 8.00, 20.00),
(60, 5, 6, 8.00, 8.00, 20.00),
(61, 5, 7, 8.00, 8.00, 20.00),
(62, 5, 8, 8.00, 8.00, 20.00),
(63, 5, 9, 8.00, 8.00, 20.00),
(64, 5, 10, 8.00, 8.00, 20.00),
(65, 5, 11, 8.00, 8.00, 20.00),
(66, 5, 12, 8.00, 8.00, 20.00),
(67, 5, 1, 8.00, 8.00, 20.00),
(68, 5, 2, 8.00, 8.00, 20.00),
(71, 6, 1, 10.00, 10.00, 25.00),
(72, 6, 3, 10.00, 10.00, 25.00),
(73, 6, 4, 10.00, 10.00, 25.00),
(74, 6, 5, 10.00, 10.00, 25.00),
(75, 6, 6, 10.00, 10.00, 25.00),
(76, 6, 7, 10.00, 10.00, 25.00),
(77, 6, 8, 10.00, 10.00, 25.00),
(78, 6, 9, 10.00, 10.00, 25.00),
(79, 6, 10, 10.00, 10.00, 25.00),
(80, 6, 11, 10.00, 10.00, 25.00),
(81, 6, 12, 10.00, 10.00, 25.00),
(82, 6, 1, 10.00, 10.00, 25.00),
(83, 6, 2, 10.00, 10.00, 25.00);

-- --------------------------------------------------------

--
-- Table structure for table `fares_backup_2025_10_17`
--

CREATE TABLE `fares_backup_2025_10_17` (
  `id` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `academic_level_id` int(10) UNSIGNED NOT NULL,
  `deadline_id` int(10) UNSIGNED NOT NULL,
  `per_page_price` double(6,2) NOT NULL,
  `per_slide_price` double(6,2) NOT NULL,
  `per_poster_price` double(6,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `fares_backup_2025_10_17`
--

INSERT INTO `fares_backup_2025_10_17` (`id`, `academic_level_id`, `deadline_id`, `per_page_price`, `per_slide_price`, `per_poster_price`) VALUES
(23, 3, 1, 6.00, 6.00, 15.00),
(25, 3, 3, 6.00, 6.00, 15.00),
(26, 3, 4, 6.00, 6.00, 15.00),
(27, 3, 5, 6.00, 6.00, 15.00),
(28, 3, 6, 6.00, 6.00, 15.00),
(29, 3, 7, 6.00, 6.00, 15.00),
(30, 3, 8, 6.00, 6.00, 15.00),
(31, 3, 9, 6.00, 6.00, 15.00),
(32, 3, 10, 6.00, 6.00, 15.00),
(33, 3, 11, 6.00, 6.00, 15.00),
(47, 3, 12, 6.00, 6.00, 15.00),
(50, 3, 1, 6.00, 6.00, 15.00),
(54, 3, 2, 6.00, 6.00, 15.00),
(101, 2, 1, 4.00, 4.00, 10.00),
(102, 2, 3, 4.00, 4.00, 10.00),
(103, 2, 4, 4.00, 4.00, 10.00),
(104, 2, 5, 4.00, 4.00, 10.00),
(105, 2, 6, 4.00, 4.00, 10.00),
(106, 2, 7, 4.00, 4.00, 10.00),
(107, 2, 8, 4.00, 4.00, 10.00),
(108, 2, 9, 4.00, 4.00, 10.00),
(109, 2, 10, 4.00, 4.00, 10.00),
(110, 2, 11, 4.00, 4.00, 10.00),
(111, 2, 12, 4.00, 4.00, 10.00),
(112, 2, 1, 4.00, 4.00, 10.00),
(113, 2, 2, 4.00, 4.00, 10.00),
(116, 4, 1, 6.00, 6.00, 15.00),
(117, 4, 3, 6.00, 6.00, 15.00),
(118, 4, 4, 6.00, 6.00, 15.00),
(119, 4, 5, 6.00, 6.00, 15.00),
(120, 4, 6, 6.00, 6.00, 15.00),
(121, 4, 7, 6.00, 6.00, 15.00),
(122, 4, 8, 6.00, 6.00, 15.00),
(123, 4, 9, 6.00, 6.00, 15.00),
(124, 4, 10, 6.00, 6.00, 15.00),
(125, 4, 11, 6.00, 6.00, 15.00),
(126, 4, 12, 6.00, 6.00, 15.00),
(127, 4, 1, 6.00, 6.00, 15.00),
(128, 4, 2, 6.00, 6.00, 15.00),
(131, 5, 1, 8.00, 8.00, 20.00),
(132, 5, 3, 8.00, 8.00, 20.00),
(133, 5, 4, 8.00, 8.00, 20.00),
(134, 5, 5, 8.00, 8.00, 20.00),
(135, 5, 6, 8.00, 8.00, 20.00),
(136, 5, 7, 8.00, 8.00, 20.00),
(137, 5, 8, 8.00, 8.00, 20.00),
(138, 5, 9, 8.00, 8.00, 20.00),
(139, 5, 10, 8.00, 8.00, 20.00),
(140, 5, 11, 8.00, 8.00, 20.00),
(141, 5, 12, 8.00, 8.00, 20.00),
(142, 5, 1, 8.00, 8.00, 20.00),
(143, 5, 2, 8.00, 8.00, 20.00),
(146, 6, 1, 10.00, 10.00, 25.00),
(147, 6, 3, 10.00, 10.00, 25.00),
(148, 6, 4, 10.00, 10.00, 25.00),
(149, 6, 5, 10.00, 10.00, 25.00),
(150, 6, 6, 10.00, 10.00, 25.00),
(151, 6, 7, 10.00, 10.00, 25.00),
(152, 6, 8, 10.00, 10.00, 25.00),
(153, 6, 9, 10.00, 10.00, 25.00),
(154, 6, 10, 10.00, 10.00, 25.00),
(155, 6, 11, 10.00, 10.00, 25.00),
(156, 6, 12, 10.00, 10.00, 25.00),
(157, 6, 1, 10.00, 10.00, 25.00),
(158, 6, 2, 10.00, 10.00, 25.00);

-- --------------------------------------------------------

--
-- Table structure for table `files`
--

CREATE TABLE `files` (
  `id` int(10) UNSIGNED NOT NULL,
  `order_id` int(10) UNSIGNED NOT NULL,
  `file_path` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `files`
--

INSERT INTO `files` (`id`, `order_id`, `file_path`) VALUES
(12, 116, 'uploads/695cb40965d63_1767683081_registered.webp');

-- --------------------------------------------------------

--
-- Table structure for table `invoices`
--

CREATE TABLE `invoices` (
  `id` int(10) UNSIGNED NOT NULL,
  `ref_no` varchar(255) NOT NULL,
  `gateway` varchar(255) DEFAULT NULL,
  `currency` varchar(255) NOT NULL DEFAULT 'GBP',
  `stripe_id` varchar(255) DEFAULT NULL,
  `amount` double NOT NULL,
  `auto_mail` int(11) NOT NULL DEFAULT 0,
  `status_id` int(10) UNSIGNED NOT NULL DEFAULT 4,
  `user_id` int(10) UNSIGNED NOT NULL,
  `order_id` int(10) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `invoices`
--

INSERT INTO `invoices` (`id`, `ref_no`, `gateway`, `currency`, `stripe_id`, `amount`, `auto_mail`, `status_id`, `user_id`, `order_id`, `created_at`, `updated_at`) VALUES
(113, 'b2313d92-2e16-4507-862f-266c9d822ad9', 'stripe', 'GBP', NULL, 23540, 0, 4, 49, 115, '2026-01-06 07:00:24', '2026-01-06 07:00:24'),
(114, 'ef14930e-e91c-4636-ac88-867f0750be8a', 'stripe', 'GBP', NULL, 7836, 0, 4, 49, 116, '2026-01-06 07:04:41', '2026-01-06 07:04:41'),
(115, '7f753e83-b0f4-40a2-bb43-388fd4f332f8', 'stripe', 'GBP', NULL, 35784, 0, 4, 50, 117, '2026-01-08 08:37:04', '2026-01-08 08:37:04');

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
(1, '2014_10_12_100000_create_password_resets_table', 1),
(2, '2019_08_19_000000_create_failed_jobs_table', 1),
(3, '2021_12_11_104107_create_statuses_table', 1),
(4, '2022_05_24_000001_create_permissions_table', 1),
(5, '2022_05_24_000002_create_roles_table', 1),
(6, '2022_05_24_000003_create_users_table', 1),
(7, '2022_05_24_000004_create_permission_role_pivot_table', 1),
(8, '2022_05_24_000005_create_role_user_pivot_table', 1),
(9, '2022_06_08_085252_create_web_settings_table', 1),
(10, '2022_06_09_072430_create_services_table', 1),
(11, '2022_06_09_103559_create_blogs_table', 1),
(12, '2022_06_11_081924_create_contacts_table', 1),
(13, '2022_06_13_085818_create_paper_types_table', 1),
(14, '2022_06_13_100951_create_academic_levels_table', 1),
(15, '2022_06_13_103131_create_deadlines_table', 1),
(16, '2022_06_13_111450_create_fares_table', 1),
(17, '2022_06_15_085659_create_subjects_table', 1),
(18, '2022_06_15_093044_create_refrence_styles_table', 1),
(19, '2022_06_15_101945_create_countries_table', 1),
(20, '2022_06_20_093634_create_orders_table', 1),
(21, '2022_06_20_093817_create_files_table', 1),
(22, '2023_01_13_094552_create_invoices_table', 1);

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `phone` varchar(255) NOT NULL,
  `country` varchar(255) NOT NULL,
  `subject` varchar(255) NOT NULL,
  `paper_type` varchar(255) NOT NULL,
  `paper_topic` text NOT NULL,
  `academic_level` varchar(255) NOT NULL,
  `number_of_pages` varchar(255) NOT NULL,
  `no_of_slides` int(11) NOT NULL DEFAULT 0,
  `no_of_posters` int(11) NOT NULL DEFAULT 0,
  `reference_style` varchar(255) NOT NULL,
  `no_of_references` int(11) NOT NULL,
  `deadline` varchar(255) NOT NULL,
  `detail` mediumtext DEFAULT NULL,
  `is_complete` tinyint(1) NOT NULL DEFAULT 0,
  `cost_per_page` int(11) NOT NULL,
  `cost_per_slide` varchar(255) NOT NULL,
  `cost_per_poster` varchar(255) NOT NULL,
  `total_price` int(11) NOT NULL,
  `academic_level_id` int(11) DEFAULT NULL,
  `deadline_id` int(11) DEFAULT NULL,
  `user_id` int(10) UNSIGNED DEFAULT NULL,
  `status_id` int(10) UNSIGNED NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `name`, `email`, `phone`, `country`, `subject`, `paper_type`, `paper_topic`, `academic_level`, `number_of_pages`, `no_of_slides`, `no_of_posters`, `reference_style`, `no_of_references`, `deadline`, `detail`, `is_complete`, `cost_per_page`, `cost_per_slide`, `cost_per_poster`, `total_price`, `academic_level_id`, `deadline_id`, `user_id`, `status_id`, `created_at`, `updated_at`) VALUES
(115, 'Amaya Gillespie', 'ayeshaaa.6000@gmail.com', '+447403663991', 'Mexico', 'Advertising', 'Book Report', 'Sed adipisicing aliq', 'Level 1', '90 Pages - 22500 Words', 0, 0, 'Other', 10, '4 Days', 'Non vel do itaque om', 0, 16, '16', '220', 23540, 1, 7, 49, 1, '2026-01-06 07:00:24', '2026-01-06 07:00:24'),
(116, 'Clementine Mcconnell', 'ayeshaaa.6000@gmail.com', '+447403663991', 'Tunisia', 'Creative Writing', 'Dissertation', 'Aut qui voluptates v', 'Level 3', '10 Pages - 2500 Words', 0, 0, 'MLA', 1, '6 Days', 'Quia quia sunt nihi', 0, 12, '12', '180', 7836, 3, 5, 49, 1, '2026-01-06 07:04:41', '2026-01-06 07:04:41'),
(117, 'Kirestin Bradshaw', 'qujaqiqod@mailinator.com', '+19136126127', 'Sudan', 'Communication and Media', 'Dissertation', 'Doloribus amet aute', 'Level 6', '1 Pages - 250 Words', 0, 0, 'Other', 9, '12 Hours', 'Ut voluptatum et ips', 0, 28, '28', '350', 35784, 6, 11, 50, 1, '2026-01-08 08:37:04', '2026-01-08 08:37:04');

-- --------------------------------------------------------

--
-- Table structure for table `paper_types`
--

CREATE TABLE `paper_types` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `paper_types`
--

INSERT INTO `paper_types` (`id`, `name`) VALUES
(11, 'Assignment'),
(2, 'Book Report'),
(7, 'Course Work'),
(6, 'Dissertation'),
(10, 'Dissertation Proposal'),
(1, 'Essay'),
(12, 'Other'),
(3, 'Research Paper'),
(9, 'Research Proposal'),
(4, 'Term Paper'),
(5, 'Thesis'),
(8, 'Thesis Proposal');

-- --------------------------------------------------------

--
-- Table structure for table `password_resets`
--

CREATE TABLE `password_resets` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `password_resets`
--

INSERT INTO `password_resets` (`email`, `token`, `created_at`) VALUES
('dc.usmankhaliq@gmail.com', '$2y$10$CK0wYFzdECuaHCSkpomS7uUa.t6Bn3vzDbxx4JyXKSqGQIxcvbUvG', '2023-01-17 16:44:05');

-- --------------------------------------------------------

--
-- Table structure for table `permissions`
--

CREATE TABLE `permissions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `permissions`
--

INSERT INTO `permissions` (`id`, `title`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'user_management_access', NULL, NULL, NULL),
(2, 'permission_create', NULL, NULL, NULL),
(3, 'permission_edit', NULL, NULL, NULL),
(4, 'permission_show', NULL, NULL, NULL),
(5, 'permission_delete', NULL, NULL, NULL),
(6, 'permission_access', NULL, NULL, NULL),
(7, 'role_create', NULL, NULL, NULL),
(8, 'role_edit', NULL, NULL, NULL),
(9, 'role_show', NULL, NULL, NULL),
(10, 'role_delete', NULL, NULL, NULL),
(11, 'role_access', NULL, NULL, NULL),
(12, 'user_create', NULL, NULL, NULL),
(13, 'user_edit', NULL, NULL, NULL),
(14, 'user_show', NULL, NULL, NULL),
(15, 'user_delete', NULL, NULL, NULL),
(16, 'user_access', NULL, NULL, NULL),
(17, 'profile_password_edit', NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `permission_role`
--

CREATE TABLE `permission_role` (
  `role_id` int(10) UNSIGNED NOT NULL,
  `permission_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `permission_role`
--

INSERT INTO `permission_role` (`role_id`, `permission_id`) VALUES
(1, 1),
(1, 2),
(1, 3),
(1, 4),
(1, 5),
(1, 6),
(1, 7),
(1, 8),
(1, 9),
(1, 10),
(1, 11),
(1, 12),
(1, 13),
(1, 14),
(1, 15),
(1, 16),
(1, 17),
(2, 17);

-- --------------------------------------------------------

--
-- Table structure for table `refrence_styles`
--

CREATE TABLE `refrence_styles` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `active` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `refrence_styles`
--

INSERT INTO `refrence_styles` (`id`, `name`, `active`) VALUES
(1, 'APA', 1),
(2, 'MLA', 1),
(3, 'Chicago', 1),
(4, 'Turabian', 1),
(5, 'Harvard', 1),
(6, 'Oxford', 1),
(7, 'Vancouver', 1),
(8, 'CBE', 1),
(9, 'Other', 1);

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `id` int(10) UNSIGNED NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`id`, `title`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'Admin', NULL, NULL, NULL),
(2, 'User', NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `role_user`
--

CREATE TABLE `role_user` (
  `user_id` int(10) UNSIGNED NOT NULL,
  `role_id` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `role_user`
--

INSERT INTO `role_user` (`user_id`, `role_id`) VALUES
(1, 1),
(31, 2),
(32, 2),
(36, 2),
(37, 2),
(38, 2),
(39, 2),
(40, 2),
(41, 2),
(42, 2),
(43, 2),
(44, 2),
(46, 2),
(47, 2),
(49, 2),
(50, 2);

-- --------------------------------------------------------

--
-- Table structure for table `services`
--

CREATE TABLE `services` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `title` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `canonical` varchar(255) DEFAULT NULL,
  `meta_description` text DEFAULT NULL,
  `html` longtext DEFAULT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `is_published` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `statuses`
--

CREATE TABLE `statuses` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `for` varchar(255) NOT NULL,
  `css_class` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `statuses`
--

INSERT INTO `statuses` (`id`, `name`, `slug`, `for`, `css_class`) VALUES
(1, 'Pending', 'pending', 'order', 'badge-warning'),
(2, 'In Progress', 'in-progress', 'order', 'badge-info'),
(3, 'Completed', 'completed', 'order', 'badge-success'),
(4, 'Unpaid', 'unpaid', 'invoice', 'badge-warning'),
(5, 'Paid', 'paid', 'invoice', 'badge-success');

-- --------------------------------------------------------

--
-- Table structure for table `subjects`
--

CREATE TABLE `subjects` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `active` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `subjects`
--

INSERT INTO `subjects` (`id`, `name`, `active`) VALUES
(1, 'Art', 1),
(2, 'Architecture', 1),
(3, 'Dance', 1),
(4, 'Design Analysis', 1),
(5, 'Drama', 1),
(6, 'Movies', 1),
(7, 'Music', 1),
(8, 'Paintings', 1),
(9, 'Theatre', 1),
(10, 'Biology', 1),
(11, 'Chemistry', 1),
(12, 'Communication and Media', 1),
(13, 'Advertising', 1),
(14, 'Communication Strategies', 1),
(15, 'Journalism', 1),
(16, 'Public Relations', 1),
(17, 'Creative Writing', 1),
(18, 'Economics', 1),
(19, 'Accounting', 1),
(20, 'Case Study', 1),
(21, 'Company Analysis', 1),
(22, 'E-Commerce', 1),
(23, 'Finance', 1),
(24, 'Logistics', 1),
(25, 'Trade', 1),
(26, 'Education', 1),
(27, 'Application Essay', 1),
(28, 'Education Theories', 1),
(29, 'Pedogogy', 1),
(30, 'Teacher\'s Career', 1),
(31, 'Engineering', 1),
(32, 'English', 1),
(33, 'Ethics', 1),
(34, 'History', 1),
(35, 'African-American Studies', 1),
(36, 'American History', 1),
(37, 'Asian Studis', 1),
(38, 'Canadian Studies', 1),
(39, 'East European Studies', 1),
(40, 'Holocaust', 1),
(41, 'Latin-American Studies', 1),
(42, 'Native-American Studies', 1),
(43, 'West European Studies', 1),
(44, 'Law', 1),
(45, 'Criminology', 1),
(46, 'Legal Issues', 1),
(47, 'Linguistics', 1),
(48, 'Literature', 1),
(49, 'American Literature', 1),
(50, 'Antique Literature', 1),
(51, 'Asian Literature', 1),
(52, 'English Literature', 1),
(53, 'Shakespeare Studies', 1),
(54, 'Management', 1),
(55, 'Marketing', 1),
(56, 'Mathematics', 1),
(57, 'Medicine and Health', 1),
(58, 'Alternative Medicine', 1),
(59, 'Healthcare', 1),
(60, 'Nursing', 1),
(61, 'Nurtition', 1),
(62, 'Pharmacology', 1),
(63, 'Sport', 1),
(64, 'Nature', 1),
(65, 'Agricultural Studies', 1),
(66, 'Anthropology', 1),
(67, 'Astronomy', 1),
(68, 'Environmental Issues', 1),
(69, 'Geography', 1),
(70, 'Geology', 1),
(71, 'Philosophy', 1),
(72, 'Physics', 1),
(73, 'Political Science', 1),
(74, 'Psychology', 1),
(75, 'Religion and Theology', 1),
(76, 'Sociology', 1),
(77, 'Technology', 1),
(78, 'Aeronautics', 1),
(79, 'Aviation', 1),
(80, 'Computer Science', 1),
(81, 'Internet', 1),
(82, 'IT Management', 1),
(83, 'Web Design', 1),
(84, 'Toursim', 1),
(85, 'Other', 1);

-- --------------------------------------------------------

--
-- Table structure for table `tags`
--

CREATE TABLE `tags` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `tags`
--

INSERT INTO `tags` (`id`, `name`, `created_at`, `updated_at`) VALUES
(1, 'Assignment', NULL, NULL),
(2, 'Thesis', NULL, NULL),
(3, 'Writing', NULL, NULL),
(4, 'Essay', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `state` varchar(255) DEFAULT NULL,
  `zip_code` varchar(255) DEFAULT NULL,
  `city` varchar(255) DEFAULT NULL,
  `country` varchar(255) DEFAULT NULL,
  `email_verified_at` datetime DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `provider_id` varchar(255) DEFAULT NULL,
  `provider_name` varchar(255) DEFAULT NULL,
  `remember_token` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `phone`, `address`, `state`, `zip_code`, `city`, `country`, `email_verified_at`, `password`, `provider_id`, `provider_name`, `remember_token`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'Admin', 'info@nvqassignmenthelpuk.co.uk', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '$2y$10$lm5QjfVbVzCnNOYz3hn5xu3/i9weMsFdkPa1zxRvsrOzqNtDlvvou', NULL, NULL, 'mDKxEPSmdrcTKxK93boJeDsAMMA05x4steLRkIreFFnZn2z4w3vM229v26Fo', NULL, NULL, NULL),
(31, 'Vincent Lowery', 'umehanihammad@gmail.com', '+14153742823', NULL, NULL, NULL, NULL, 'Jordan', NULL, '$2y$10$dbpxbHtFbbsVRyOOLN6Azu6h/dlrNjhrXPMBGu1PtTJpfKxkl94Li', NULL, NULL, 'W2H2QglWStMn0j9QiHaRR2hoRvMiTDImNk5KlvU78GD0PvXrBXjcoBkk34fD', '2025-03-20 07:17:36', '2025-03-20 07:17:36', NULL),
(32, 'Riffat', 'asmatmushtaq949@gmail.com', '+441158881209', NULL, NULL, NULL, NULL, 'Bahrain', NULL, '$2y$10$H8m.C2.TkocvR.XG3ZVStem1QbSjRL/KPvQN4p.nAnU1rk4tOEZXW', NULL, NULL, NULL, '2025-03-29 08:38:37', '2025-03-29 08:38:37', NULL),
(36, 'Venus Hensley', 'vozymuwyro@mailinator.com', '+18126021226', NULL, NULL, NULL, NULL, 'Belarus', NULL, '$2y$10$JQnfKTrV5Q0bTUKa0bcnJePyWXhBZdl2nQB.wCYIvsY61ajaSXq0y', NULL, NULL, NULL, '2025-04-07 14:02:19', '2025-04-07 14:02:19', NULL),
(37, 'Hamza', 'hamzakarim786@gmail.com', '+443413096652', NULL, NULL, NULL, NULL, 'Pakistan', NULL, '$2y$10$TmP58FmY420bgPisHPWydeVXZRuFCsjYNodETrF.WaNElK3uJpfWy', NULL, NULL, 'ISTxJVJtwmJdYFMxK2MhA302IPGYQN9ffDx7PiS71Lsqm3UeT8J7ukPjG50b', '2025-04-08 11:29:18', '2025-04-08 11:35:49', NULL),
(38, 'Hamza', 'digitcreators@gmail.com', '+443413096652', NULL, NULL, NULL, NULL, NULL, NULL, '$2y$10$N4ZYkFHyjcfYJKbhuG3eK.nSMl/9YHElhBY4COcJ0Rtn6uzsyJJSm', NULL, NULL, NULL, '2025-04-08 11:37:43', '2025-04-08 11:37:43', NULL),
(39, 'Hoyt Wolf', 'gupiqaba@mailinator.com', '+441158881209', NULL, NULL, NULL, NULL, 'American Samoa', NULL, '$2y$10$FzJly.eSugn7OakXqGgFL.hhr1xDesaPnA3Wmxn6RskCyS7rDpvTu', NULL, NULL, NULL, '2025-04-08 13:52:03', '2025-04-08 13:52:03', NULL),
(40, 'Priscilla Moss', 'vyzew@mailinator.com', '+441158881209', NULL, NULL, NULL, NULL, 'Saint Vincent and the Grenadines', NULL, '$2y$10$tTPSfUfWqYnSf72GhDQHYOOQZ4kgBosrj7Ga7.yOjcj9BBytZxdd2', NULL, NULL, NULL, '2025-04-08 13:58:41', '2025-04-08 13:58:41', NULL),
(41, 'Riffat', 'mahik6061@gmail.com', '+601119890389', NULL, NULL, NULL, NULL, 'Bangladesh', NULL, '$2y$10$WZTWOutJuj0t5xpOUAz0R.M6sTJFxYuRqv9GjF5EZTS2QdHYyaNb6', NULL, NULL, NULL, '2025-04-14 09:04:52', '2025-04-14 09:04:52', NULL),
(42, 'RIFFAT PAGAL', 'dckiran97@gmail.com', '+447403663991', NULL, NULL, NULL, NULL, 'United Kingdom', NULL, '$2y$10$lyiQbmZuRn7j8DJmGA.Sze9wAAYCdYCjpF7qqRGb3EDLTRl.PRvOm', NULL, NULL, NULL, '2025-06-11 10:57:44', '2025-06-11 10:57:44', NULL),
(43, 'Neve Sanders', 'mahwishali.kingdomvision@gmail.com', '+447403663991', NULL, NULL, NULL, NULL, 'Bolivia', NULL, '$2y$10$NJnzGZnPOezf.f.FHy8vQO1/0JqrCpPBC9iniV6CY4Tc8zTvUiInm', NULL, NULL, NULL, '2025-06-14 11:05:11', '2025-06-14 11:05:11', NULL),
(44, 'Aline Dickerson', 'fexu@mailinator.com', '+447403663991', NULL, NULL, NULL, NULL, 'Lebanon', NULL, '$2y$10$YTEq2B62fe39EXCMv/JopuryfENsd8ejP.R/H0jy7xPdcX.hp7LQ.', NULL, NULL, NULL, '2025-08-27 08:16:25', '2025-08-27 08:16:25', NULL),
(46, 'Oprah Stanley', 'hunuwuhyf@mailinator.com', '+97450345779', NULL, NULL, NULL, NULL, 'Czech Republic', NULL, '$2y$10$gZWN/3BtNdIZM7k0w9CNH.cdQ/SMcIrgLf/ipoT6XxRG/YW7xDk/S', NULL, NULL, NULL, '2025-10-01 10:15:55', '2025-10-01 10:15:55', NULL),
(47, 'ayesha', 'maliayesha288@gmail.com', '+447403663991', NULL, NULL, NULL, NULL, NULL, NULL, '$2y$10$0BuwVJmTjz9ckkVaC7C1FOITUbKkz0Lj.cIC.TB2AsMKnLcg9PJvW', NULL, NULL, NULL, '2025-10-16 11:42:11', '2025-10-16 11:42:11', NULL),
(49, 'Vaughan Owen', 'ayeshaaa.6000@gmail.com', '+17798445757', NULL, NULL, NULL, NULL, 'Yugoslavia', NULL, '$2y$10$MXSKvXgMvfcULkkNmyG3OORdfrM.GCh5sPOcZL8SeGdkwgKbnhnTu', NULL, NULL, 'IZ8YI9PrpA0yRmSF77ZAgs7xyXmRhgijPDhJwb44xc6VhlBn4xpvuPrmRNkr', '2026-01-06 06:49:23', '2026-01-06 06:53:56', NULL),
(50, 'Kirestin Bradshaw', 'qujaqiqod@mailinator.com', '+19136126127', NULL, NULL, NULL, NULL, 'Sudan', NULL, '$2y$10$bgvYibtUyIxCxcetZ1MqB.MEQHO6V3DYvN8jpxsJuBH57fHwfTW1.', NULL, NULL, NULL, '2026-01-08 08:37:04', '2026-01-08 08:37:04', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `web_settings`
--

CREATE TABLE `web_settings` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `contact` varchar(255) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `facebook_link` varchar(255) DEFAULT NULL,
  `instagram_link` varchar(255) DEFAULT NULL,
  `twitter_link` varchar(255) DEFAULT NULL,
  `linkedin_link` varchar(255) DEFAULT NULL,
  `whatsapp_no` varchar(255) DEFAULT NULL,
  `is_blogs_offers` tinyint(1) NOT NULL DEFAULT 0,
  `is_services_offers` tinyint(1) NOT NULL DEFAULT 0,
  `is_index` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `web_settings`
--

INSERT INTO `web_settings` (`id`, `name`, `email`, `contact`, `address`, `facebook_link`, `instagram_link`, `twitter_link`, `linkedin_link`, `whatsapp_no`, `is_blogs_offers`, `is_services_offers`, `is_index`) VALUES
(1, 'nvqassignmenthelpuk.co.uk', 'info@nvqassignmenthelpuk.co.uk', '+447403663991', 'Lorem ipsum dolor sit amet, consectetur adipisicing elit. Accusantium odio dicta voluptate necessitatibus, error autem tenetur fuga eveniet maxime facilis quo aperiam hic, beatae ullam. Iusto, dolorum doloribus. Sed, cum.', 'https://www.facebook.com/nvqassignmenthelpuk/', 'https://www.instagram.com/nvqassignmenthelpuk/', '-', 'null', 'https://api.whatsapp.com/send?phone=971555947610', 0, 0, 0);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `academic_levels`
--
ALTER TABLE `academic_levels`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `academic_levels_name_unique` (`name`);

--
-- Indexes for table `blogs`
--
ALTER TABLE `blogs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `blogs_academic_level_id_foreign` (`category_id`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `contacts`
--
ALTER TABLE `contacts`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `countries`
--
ALTER TABLE `countries`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `countries_name_unique` (`name`);

--
-- Indexes for table `deadlines`
--
ALTER TABLE `deadlines`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `deadlines_name_unique` (`name`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `fares`
--
ALTER TABLE `fares`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fares_academic_level_id_foreign` (`academic_level_id`),
  ADD KEY `fares_deadline_id_foreign` (`deadline_id`);

--
-- Indexes for table `files`
--
ALTER TABLE `files`
  ADD PRIMARY KEY (`id`),
  ADD KEY `files_order_id_foreign` (`order_id`);

--
-- Indexes for table `invoices`
--
ALTER TABLE `invoices`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `invoices_ref_no_unique` (`ref_no`),
  ADD KEY `invoices_status_id_foreign` (`status_id`),
  ADD KEY `invoices_user_id_foreign` (`user_id`),
  ADD KEY `invoices_order_id_foreign` (`order_id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `orders_user_id_foreign` (`user_id`),
  ADD KEY `orders_status_id_foreign` (`status_id`);

--
-- Indexes for table `paper_types`
--
ALTER TABLE `paper_types`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `paper_types_name_unique` (`name`);

--
-- Indexes for table `password_resets`
--
ALTER TABLE `password_resets`
  ADD KEY `password_resets_email_index` (`email`);

--
-- Indexes for table `permissions`
--
ALTER TABLE `permissions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `permission_role`
--
ALTER TABLE `permission_role`
  ADD KEY `role_id_fk_6657804` (`role_id`),
  ADD KEY `permission_id_fk_6657804` (`permission_id`);

--
-- Indexes for table `refrence_styles`
--
ALTER TABLE `refrence_styles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `refrence_styles_name_unique` (`name`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `role_user`
--
ALTER TABLE `role_user`
  ADD KEY `user_id_fk_6657813` (`user_id`),
  ADD KEY `role_id_fk_6657813` (`role_id`);

--
-- Indexes for table `services`
--
ALTER TABLE `services`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `statuses`
--
ALTER TABLE `statuses`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `statuses_name_unique` (`name`),
  ADD UNIQUE KEY `statuses_slug_unique` (`slug`);

--
-- Indexes for table `subjects`
--
ALTER TABLE `subjects`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `subjects_name_unique` (`name`);

--
-- Indexes for table `tags`
--
ALTER TABLE `tags`
  ADD PRIMARY KEY (`id`);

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
-- AUTO_INCREMENT for table `academic_levels`
--
ALTER TABLE `academic_levels`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `blogs`
--
ALTER TABLE `blogs`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `contacts`
--
ALTER TABLE `contacts`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=50;

--
-- AUTO_INCREMENT for table `countries`
--
ALTER TABLE `countries`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=243;

--
-- AUTO_INCREMENT for table `deadlines`
--
ALTER TABLE `deadlines`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `fares`
--
ALTER TABLE `fares`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=974;

--
-- AUTO_INCREMENT for table `files`
--
ALTER TABLE `files`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `invoices`
--
ALTER TABLE `invoices`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=116;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=118;

--
-- AUTO_INCREMENT for table `paper_types`
--
ALTER TABLE `paper_types`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `permissions`
--
ALTER TABLE `permissions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `refrence_styles`
--
ALTER TABLE `refrence_styles`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `services`
--
ALTER TABLE `services`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=108;

--
-- AUTO_INCREMENT for table `statuses`
--
ALTER TABLE `statuses`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `subjects`
--
ALTER TABLE `subjects`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=86;

--
-- AUTO_INCREMENT for table `tags`
--
ALTER TABLE `tags`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=51;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `blogs`
--
ALTER TABLE `blogs`
  ADD CONSTRAINT `blogs_academic_level_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`);

--
-- Constraints for table `fares`
--
ALTER TABLE `fares`
  ADD CONSTRAINT `fares_academic_level_id_foreign` FOREIGN KEY (`academic_level_id`) REFERENCES `academic_levels` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fares_deadline_id_foreign` FOREIGN KEY (`deadline_id`) REFERENCES `deadlines` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `files`
--
ALTER TABLE `files`
  ADD CONSTRAINT `files_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `invoices`
--
ALTER TABLE `invoices`
  ADD CONSTRAINT `invoices_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `invoices_status_id_foreign` FOREIGN KEY (`status_id`) REFERENCES `statuses` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `invoices_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_status_id_foreign` FOREIGN KEY (`status_id`) REFERENCES `statuses` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `orders_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `permission_role`
--
ALTER TABLE `permission_role`
  ADD CONSTRAINT `permission_id_fk_6657804` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `role_id_fk_6657804` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `role_user`
--
ALTER TABLE `role_user`
  ADD CONSTRAINT `role_id_fk_6657813` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `user_id_fk_6657813` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
