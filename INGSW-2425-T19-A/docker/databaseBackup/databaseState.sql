-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: db
-- Creato il: Giu 17, 2025 alle 08:32
-- Versione del server: 8.1.0
-- Versione PHP: 8.2.27

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `database`
--

-- --------------------------------------------------------

--
-- Struttura della tabella `Appelli`
--

CREATE TABLE `Appelli` (
  `Id` int NOT NULL,
  `Insegnamento` int NOT NULL,
  `InsegnamentoNome` text NOT NULL,
  `DataEsame` datetime DEFAULT NULL,
  `DataOrale` datetime DEFAULT NULL,
  `Aula` json DEFAULT NULL,
  `Tipo` enum('Scritto','Orale','Scritto + Orale') CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `Sessione` int NOT NULL,
  `Stato` enum('Definitivo','Temporaneo') NOT NULL,
  `AnnoAcc` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dump dei dati per la tabella `Appelli`
--

INSERT INTO `Appelli` (`Id`, `Insegnamento`, `InsegnamentoNome`, `DataEsame`, `DataOrale`, `Aula`, `Tipo`, `Sessione`, `Stato`, `AnnoAcc`) VALUES
(250, 1, 'Algoritmi', NULL, NULL, NULL, 'Scritto', 301, 'Temporaneo', 2025),
(251, 1, 'Algoritmi', NULL, NULL, NULL, 'Scritto', 301, 'Temporaneo', 2025),
(252, 1, 'Algoritmi', NULL, NULL, NULL, 'Scritto', 301, 'Temporaneo', 2025),
(253, 1, 'Algoritmi', NULL, NULL, NULL, 'Scritto + Orale', 302, 'Temporaneo', 2025),
(254, 2, 'Algebra', NULL, NULL, NULL, 'Scritto', 301, 'Temporaneo', 2025),
(255, 2, 'Algebra', NULL, NULL, NULL, 'Scritto', 301, 'Temporaneo', 2025),
(256, 2, 'Algebra', NULL, NULL, NULL, 'Scritto', 301, 'Temporaneo', 2025),
(257, 2, 'Algebra', NULL, NULL, NULL, 'Scritto + Orale', 302, 'Temporaneo', 2025),
(260, 4, 'Architettura degli elaboratori', NULL, NULL, NULL, 'Scritto + Orale', 300, 'Temporaneo', 2025),
(261, 4, 'Architettura degli elaboratori', NULL, NULL, NULL, 'Scritto + Orale', 300, 'Temporaneo', 2025),
(262, 5, 'Programmazione A', NULL, NULL, NULL, 'Scritto + Orale', 300, 'Temporaneo', 2025),
(263, 5, 'Programmazione A', NULL, NULL, NULL, 'Scritto + Orale', 300, 'Temporaneo', 2025),
(264, 5, 'Programmazione A', NULL, NULL, NULL, 'Orale', 300, 'Temporaneo', 2025),
(265, 6, 'Programmazione B', NULL, NULL, NULL, 'Scritto + Orale', 301, 'Temporaneo', 2025),
(266, 6, 'Programmazione B', NULL, NULL, NULL, 'Scritto + Orale', 301, 'Temporaneo', 2025),
(267, 6, 'Programmazione B', NULL, NULL, NULL, 'Scritto + Orale', 301, 'Temporaneo', 2025),
(272, 7, 'Database', NULL, NULL, NULL, 'Scritto', 300, 'Temporaneo', 2025),
(273, 7, 'Database', NULL, NULL, NULL, 'Scritto + Orale', 300, 'Temporaneo', 2025),
(274, 8, 'Probabilità', NULL, NULL, NULL, 'Scritto', 300, 'Temporaneo', 2025),
(279, 9, 'Metodologie di programmazione', NULL, NULL, NULL, 'Scritto + Orale', 300, 'Temporaneo', 2025),
(280, 9, 'Metodologie di programmazione', NULL, NULL, NULL, 'Scritto + Orale', 300, 'Temporaneo', 2025),
(281, 9, 'Metodologie di programmazione', NULL, NULL, NULL, 'Scritto + Orale', 300, 'Temporaneo', 2025),
(283, 10, 'Sistemi Operativi', NULL, NULL, NULL, 'Scritto + Orale', 301, 'Temporaneo', 2025),
(286, 11, 'Calcolo Numerico', NULL, NULL, NULL, 'Scritto', 301, 'Temporaneo', 2025),
(287, 11, 'Calcolo Numerico', NULL, NULL, NULL, 'Scritto', 301, 'Temporaneo', 2025),
(288, 11, 'Calcolo Numerico', NULL, NULL, NULL, 'Scritto + Orale', 302, 'Temporaneo', 2025),
(289, 12, 'Laboratorio di Algoritmi', NULL, NULL, NULL, 'Scritto + Orale', 301, 'Temporaneo', 2025),
(290, 12, 'Laboratorio di Algoritmi', NULL, NULL, NULL, 'Scritto + Orale', 301, 'Temporaneo', 2025),
(291, 12, 'Laboratorio di Algoritmi', NULL, NULL, NULL, 'Scritto', 301, 'Temporaneo', 2025),
(293, 13, 'Ingegneria del Software', NULL, NULL, NULL, 'Scritto + Orale', 300, 'Temporaneo', 2025),
(294, 13, 'Ingegneria del Software', NULL, NULL, NULL, 'Scritto + Orale', 300, 'Temporaneo', 2025),
(296, 14, 'Reti di Calcolatori', NULL, NULL, NULL, 'Scritto + Orale', 300, 'Temporaneo', 2025),
(297, 14, 'Reti di Calcolatori', NULL, NULL, NULL, 'Scritto + Orale', 300, 'Temporaneo', 2025),
(298, 14, 'Reti di Calcolatori', NULL, NULL, NULL, 'Scritto', 300, 'Temporaneo', 2025),
(299, 15, 'Programmazione parallela e HPC', NULL, NULL, NULL, 'Orale', 301, 'Temporaneo', 2025),
(300, 15, 'Programmazione parallela e HPC', NULL, NULL, NULL, 'Orale', 301, 'Temporaneo', 2025),
(301, 15, 'Programmazione parallela e HPC', NULL, NULL, NULL, 'Orale', 302, 'Temporaneo', 2025),
(306, 4, 'Architettura degli elaboratori', NULL, NULL, NULL, 'Scritto + Orale', 302, 'Temporaneo', 2025),
(307, 5, 'Programmazione A', NULL, NULL, NULL, 'Scritto + Orale', 301, 'Temporaneo', 2025),
(308, 5, 'Programmazione A', NULL, NULL, NULL, 'Scritto + Orale', 301, 'Temporaneo', 2025),
(310, 7, 'Database', NULL, NULL, NULL, 'Scritto', 301, 'Temporaneo', 2025),
(311, 7, 'Database', NULL, NULL, NULL, 'Scritto', 301, 'Temporaneo', 2025),
(312, 8, 'Probabilità', NULL, NULL, NULL, 'Orale', 301, 'Temporaneo', 2025),
(313, 8, 'Probabilità', NULL, NULL, NULL, 'Orale', 302, 'Temporaneo', 2025),
(314, 9, 'Metodologie di programmazione', NULL, NULL, NULL, 'Scritto + Orale', 301, 'Temporaneo', 2025),
(315, 9, 'Metodologie di programmazione', NULL, NULL, NULL, 'Scritto + Orale', 301, 'Temporaneo', 2025),
(316, 9, 'Metodologie di programmazione', NULL, NULL, NULL, 'Scritto + Orale', 302, 'Temporaneo', 2025),
(317, 13, 'Ingegneria del Software', NULL, NULL, NULL, 'Scritto + Orale', 301, 'Temporaneo', 2025),
(318, 13, 'Ingegneria del Software', NULL, NULL, NULL, 'Scritto + Orale', 301, 'Temporaneo', 2025),
(319, 14, 'Reti di Calcolatori', NULL, NULL, NULL, 'Scritto + Orale', 301, 'Temporaneo', 2025),
(320, 14, 'Reti di Calcolatori', NULL, NULL, NULL, 'Scritto', 302, 'Temporaneo', 2025),
(323, 18, 'Algoritmi', NULL, NULL, NULL, 'Scritto', 308, 'Temporaneo', 2023),
(324, 18, 'Algoritmi', NULL, NULL, NULL, 'Scritto', 308, 'Temporaneo', 2023),
(325, 18, 'Algoritmi', NULL, NULL, NULL, 'Scritto + Orale', 309, 'Temporaneo', 2023),
(326, 19, 'Algebra', NULL, NULL, NULL, 'Scritto', 308, 'Temporaneo', 2023),
(327, 19, 'Algebra', NULL, NULL, NULL, 'Scritto', 308, 'Temporaneo', 2023),
(328, 19, 'Algebra', NULL, NULL, NULL, 'Scritto', 308, 'Temporaneo', 2023),
(329, 19, 'Algebra', NULL, NULL, NULL, 'Scritto + Orale', 309, 'Temporaneo', 2023),
(330, 20, 'Architettura degli elaboratori', NULL, NULL, NULL, 'Scritto + Orale', 307, 'Temporaneo', 2023),
(332, 21, 'Programmazione A', NULL, NULL, NULL, 'Scritto + Orale', 307, 'Temporaneo', 2023),
(333, 21, 'Programmazione A', NULL, NULL, NULL, 'Scritto + Orale', 307, 'Temporaneo', 2023),
(334, 21, 'Programmazione A', NULL, NULL, NULL, 'Orale', 307, 'Temporaneo', 2023),
(335, 22, 'Programmazione B', NULL, NULL, NULL, 'Scritto + Orale', 308, 'Temporaneo', 2023),
(336, 22, 'Programmazione B', NULL, NULL, NULL, 'Scritto + Orale', 308, 'Temporaneo', 2023),
(337, 22, 'Programmazione B', NULL, NULL, NULL, 'Scritto + Orale', 308, 'Temporaneo', 2023),
(338, 23, 'Database', NULL, NULL, NULL, 'Scritto', 307, 'Temporaneo', 2023),
(339, 23, 'Database', NULL, NULL, NULL, 'Scritto + Orale', 307, 'Temporaneo', 2023),
(340, 24, 'Probabilità', NULL, NULL, NULL, 'Scritto', 307, 'Temporaneo', 2023),
(341, 25, 'Metodologie di programmazione', NULL, NULL, NULL, 'Scritto + Orale', 307, 'Temporaneo', 2023),
(342, 25, 'Metodologie di programmazione', NULL, NULL, NULL, 'Scritto + Orale', 307, 'Temporaneo', 2023),
(343, 25, 'Metodologie di programmazione', NULL, NULL, NULL, 'Scritto + Orale', 307, 'Temporaneo', 2023),
(344, 26, 'Sistemi Operativi', NULL, NULL, NULL, 'Scritto + Orale', 308, 'Temporaneo', 2023),
(345, 26, 'Sistemi Operativi', NULL, NULL, NULL, 'Scritto', 308, 'Temporaneo', 2023),
(346, 17, 'Calcolo Numerico', NULL, NULL, NULL, 'Scritto', 308, 'Temporaneo', 2023),
(347, 17, 'Calcolo Numerico', NULL, NULL, NULL, 'Scritto', 308, 'Temporaneo', 2023),
(348, 17, 'Calcolo Numerico', NULL, NULL, NULL, 'Scritto + Orale', 309, 'Temporaneo', 2023),
(349, 27, 'Laboratorio di Algoritmi', NULL, NULL, NULL, 'Scritto + Orale', 308, 'Temporaneo', 2023),
(350, 27, 'Laboratorio di Algoritmi', NULL, NULL, NULL, 'Scritto + Orale', 308, 'Temporaneo', 2023),
(351, 27, 'Laboratorio di Algoritmi', NULL, NULL, NULL, 'Scritto', 308, 'Temporaneo', 2023),
(352, 28, 'Ingegneria del Software', NULL, NULL, NULL, 'Scritto + Orale', 307, 'Temporaneo', 2023),
(353, 28, 'Ingegneria del Software', NULL, NULL, NULL, 'Scritto + Orale', 307, 'Temporaneo', 2023),
(354, 29, 'Reti di Calcolatori', NULL, NULL, NULL, 'Scritto + Orale', 307, 'Temporaneo', 2023),
(355, 29, 'Reti di Calcolatori', NULL, NULL, NULL, 'Scritto + Orale', 307, 'Temporaneo', 2023),
(356, 29, 'Reti di Calcolatori', NULL, NULL, NULL, 'Scritto', 307, 'Temporaneo', 2023),
(357, 30, 'Programmazione parallela e HPC', NULL, NULL, NULL, 'Orale', 308, 'Temporaneo', 2023),
(358, 30, 'Programmazione parallela e HPC', NULL, NULL, NULL, 'Orale', 308, 'Temporaneo', 2023),
(360, 30, 'Architettura degli elaboratori', NULL, NULL, NULL, 'Scritto + Orale', 309, 'Temporaneo', 2023),
(361, 21, 'Programmazione A', NULL, NULL, NULL, 'Scritto + Orale', 308, 'Temporaneo', 2023),
(362, 21, 'Programmazione A', NULL, NULL, NULL, 'Scritto + Orale', 308, 'Temporaneo', 2023),
(363, 23, 'Database', NULL, NULL, NULL, 'Scritto', 308, 'Temporaneo', 2023),
(364, 23, 'Database', NULL, NULL, NULL, 'Scritto', 308, 'Temporaneo', 2023),
(365, 24, 'Probabilità', NULL, NULL, NULL, 'Orale', 308, 'Temporaneo', 2023),
(366, 24, 'Probabilità', NULL, NULL, NULL, 'Orale', 309, 'Temporaneo', 2023),
(367, 25, 'Metodologie di programmazione', NULL, NULL, NULL, 'Scritto + Orale', 308, 'Temporaneo', 2023),
(368, 25, 'Metodologie di programmazione', NULL, NULL, NULL, 'Scritto + Orale', 308, 'Temporaneo', 2023),
(369, 25, 'Metodologie di programmazione', NULL, NULL, NULL, 'Scritto + Orale', 309, 'Temporaneo', 2023),
(370, 28, 'Ingegneria del Software', NULL, NULL, NULL, 'Scritto + Orale', 308, 'Temporaneo', 2023),
(371, 28, 'Ingegneria del Software', NULL, NULL, NULL, 'Scritto + Orale', 308, 'Temporaneo', 2023),
(372, 29, 'Reti di Calcolatori', NULL, NULL, NULL, 'Scritto + Orale', 308, 'Temporaneo', 2023),
(373, 29, 'Reti di Calcolatori', NULL, NULL, NULL, 'Scritto', 309, 'Temporaneo', 2023),
(426, 51, 'Algoritmi', '2025-07-07 00:00:00', NULL, '{\"id\": 8, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"I\"}', 'Scritto', 311, 'Definitivo', 2024),
(427, 51, 'Algoritmi', '2025-07-29 00:00:00', NULL, '{\"id\": 9, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"L\"}', 'Scritto', 311, 'Definitivo', 2024),
(428, 51, 'Algoritmi', '2025-06-09 00:00:00', NULL, '{\"id\": 2, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"B\"}', 'Scritto', 311, 'Definitivo', 2024),
(429, 51, 'Algoritmi', '2025-09-08 00:00:00', NULL, '{\"id\": 2, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"B\"}', 'Scritto + Orale', 312, 'Definitivo', 2024),
(430, 52, 'Algebra', '2025-06-27 00:00:00', NULL, '{\"id\": 1, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"A\"}', 'Scritto', 311, 'Definitivo', 2024),
(431, 52, 'Algebra', '2025-06-20 00:00:00', NULL, '{\"id\": 8, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"I\"}', 'Scritto', 311, 'Definitivo', 2024),
(432, 52, 'Algebra', '2025-08-12 00:00:00', NULL, '{\"id\": 9, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"L\"}', 'Scritto', 311, 'Definitivo', 2024),
(433, 52, 'Algebra', '2025-09-26 00:00:00', NULL, '{\"id\": 9, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"L\"}', 'Scritto + Orale', 312, 'Definitivo', 2024),
(434, 53, 'Architettura degli elaboratori', '2025-01-16 00:00:00', NULL, '{\"id\": 7, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"H\"}', 'Scritto + Orale', 310, 'Definitivo', 2024),
(435, 53, 'Architettura degli elaboratori', '2025-01-23 00:00:00', NULL, '{\"id\": 8, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"I\"}', 'Scritto + Orale', 310, 'Definitivo', 2024),
(436, 54, 'Programmazione A', '2025-02-06 00:00:00', NULL, '{\"id\": 2, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"B\"}', 'Scritto + Orale', 310, 'Definitivo', 2024),
(437, 54, 'Programmazione A', '2025-02-04 00:00:00', NULL, '{\"id\": 2, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"B\"}', 'Scritto + Orale', 310, 'Definitivo', 2024),
(438, 54, 'Programmazione A', NULL, '2025-01-10 00:00:00', '{\"id\": 1, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"A\"}', 'Orale', 310, 'Definitivo', 2024),
(439, 55, 'Programmazione B', '2025-08-14 00:00:00', NULL, '{\"id\": 1, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"A\"}', 'Scritto + Orale', 311, 'Definitivo', 2024),
(440, 55, 'Programmazione B', '2025-07-01 00:00:00', NULL, '{\"id\": 7, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"H\"}', 'Scritto + Orale', 311, 'Definitivo', 2024),
(441, 55, 'Programmazione B', '2025-07-15 00:00:00', NULL, '{\"id\": 7, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"H\"}', 'Scritto + Orale', 311, 'Definitivo', 2024),
(442, 56, 'Database', '2025-02-11 00:00:00', NULL, '{\"id\": 3, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"C\"}', 'Scritto', 310, 'Definitivo', 2024),
(443, 56, 'Database', '2025-01-08 00:00:00', NULL, '{\"id\": 3, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"C\"}', 'Scritto + Orale', 310, 'Definitivo', 2024),
(444, 57, 'Probabilità', '2025-01-21 00:00:00', NULL, '{\"id\": 9, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"L\"}', 'Scritto', 310, 'Definitivo', 2024),
(445, 58, 'Metodologie di programmazione', '2025-02-05 00:00:00', NULL, '{\"id\": 3, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"C\"}', 'Scritto + Orale', 310, 'Definitivo', 2024),
(446, 58, 'Metodologie di programmazione', '2025-01-29 00:00:00', NULL, '{\"id\": 10, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"M\"}', 'Scritto + Orale', 310, 'Definitivo', 2024),
(447, 58, 'Metodologie di programmazione', '2025-01-16 00:00:00', NULL, '{\"id\": 4, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"D\"}', 'Scritto + Orale', 310, 'Definitivo', 2024),
(448, 59, 'Sistemi Operativi', '2025-08-15 00:00:00', NULL, '{\"id\": 4, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"D\"}', 'Scritto + Orale', 311, 'Definitivo', 2024),
(449, 59, 'Sistemi Operativi', '2025-06-10 00:00:00', NULL, '{\"id\": 10, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"M\"}', 'Scritto', 311, 'Definitivo', 2024),
(450, 60, 'Calcolo Numerico', '2025-07-31 00:00:00', NULL, '{\"id\": 10, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"M\"}', 'Scritto', 311, 'Definitivo', 2024),
(451, 60, 'Calcolo Numerico', '2025-08-05 00:00:00', NULL, '{\"id\": 4, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"D\"}', 'Scritto', 311, 'Definitivo', 2024),
(452, 60, 'Calcolo Numerico', '2025-09-18 00:00:00', NULL, '{\"id\": 4, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"D\"}', 'Scritto + Orale', 312, 'Definitivo', 2024),
(453, 61, 'Laboratorio di Algoritmi', '2025-06-23 00:00:00', NULL, '{\"id\": 10, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"M\"}', 'Scritto + Orale', 311, 'Definitivo', 2024),
(454, 61, 'Laboratorio di Algoritmi', '2025-07-08 00:00:00', NULL, '{\"id\": 10, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"M\"}', 'Scritto + Orale', 311, 'Definitivo', 2024),
(455, 61, 'Laboratorio di Algoritmi', '2025-09-01 00:00:00', NULL, '{\"id\": 11, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"N\"}', 'Scritto', 311, 'Definitivo', 2024),
(456, 62, 'Ingegneria del Software', '2025-01-08 00:00:00', NULL, '{\"id\": 5, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"E\"}', 'Scritto + Orale', 310, 'Definitivo', 2024),
(457, 62, 'Ingegneria del Software', '2025-01-28 00:00:00', NULL, '{\"id\": 12, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"O\"}', 'Scritto + Orale', 310, 'Definitivo', 2024),
(458, 63, 'Reti di Calcolatori', '2025-02-10 00:00:00', NULL, '{\"id\": 5, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"E\"}', 'Scritto + Orale', 310, 'Definitivo', 2024),
(459, 63, 'Reti di Calcolatori', '2025-01-15 00:00:00', NULL, '{\"id\": 6, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"F\"}', 'Scritto + Orale', 310, 'Definitivo', 2024),
(460, 63, 'Reti di Calcolatori', '2025-02-06 00:00:00', NULL, '{\"id\": 12, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"O\"}', 'Scritto', 310, 'Definitivo', 2024),
(464, 53, 'Architettura degli elaboratori', '2025-09-18 00:00:00', NULL, '{\"id\": 2, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"B\"}', 'Scritto + Orale', 312, 'Definitivo', 2024),
(465, 54, 'Programmazione A', '2025-07-24 00:00:00', NULL, '{\"id\": 1, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"A\"}', 'Scritto + Orale', 311, 'Definitivo', 2024),
(466, 54, 'Programmazione A', '2025-06-16 00:00:00', NULL, '{\"id\": 7, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"H\"}', 'Scritto + Orale', 311, 'Definitivo', 2024),
(467, 56, 'Database', '2025-06-06 00:00:00', NULL, '{\"id\": 4, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"D\"}', 'Scritto', 311, 'Definitivo', 2024),
(468, 56, 'Database', '2025-08-22 00:00:00', NULL, '{\"id\": 10, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"M\"}', 'Scritto', 311, 'Definitivo', 2024),
(469, 57, 'Probabilità', NULL, '2025-07-18 00:00:00', '{\"id\": 11, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"N\"}', 'Orale', 311, 'Definitivo', 2024),
(470, 57, 'Probabilità', NULL, '2025-09-04 00:00:00', '{\"id\": 4, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"D\"}', 'Orale', 312, 'Definitivo', 2024),
(471, 58, 'Metodologie di programmazione', '2025-07-17 00:00:00', NULL, '{\"id\": 11, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"N\"}', 'Scritto + Orale', 311, 'Definitivo', 2024),
(472, 58, 'Metodologie di programmazione', '2025-06-17 00:00:00', NULL, '{\"id\": 11, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"N\"}', 'Scritto + Orale', 311, 'Definitivo', 2024),
(473, 58, 'Metodologie di programmazione', '2025-09-11 00:00:00', NULL, '{\"id\": 11, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"N\"}', 'Scritto + Orale', 312, 'Definitivo', 2024),
(474, 62, 'Ingegneria del Software', '2025-06-23 00:00:00', NULL, '{\"id\": 6, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"F\"}', 'Scritto + Orale', 311, 'Definitivo', 2024),
(475, 62, 'Ingegneria del Software', '2025-06-10 00:00:00', NULL, '{\"id\": 5, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"E\"}', 'Scritto + Orale', 311, 'Definitivo', 2024),
(476, 63, 'Reti di Calcolatori', '2025-07-01 00:00:00', NULL, '{\"id\": 12, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"O\"}', 'Scritto + Orale', 311, 'Definitivo', 2024),
(477, 63, 'Reti di Calcolatori', '2025-09-16 00:00:00', NULL, '{\"id\": 6, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"F\"}', 'Scritto', 312, 'Definitivo', 2024),
(478, 64, 'Programmazione parallela e HPC', NULL, '2025-07-15 00:00:00', '{\"id\": 5, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"E\"}', 'Orale', 311, 'Definitivo', 2024),
(479, 64, 'Programmazione parallela e HPC', NULL, '2025-08-05 00:00:00', '{\"id\": 12, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"O\"}', 'Orale', 311, 'Definitivo', 2024),
(480, 64, 'Programmazione parallela e HPC', NULL, '2025-10-01 00:00:00', '{\"id\": 6, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"F\"}', 'Orale', 312, 'Definitivo', 2024),
(481, 51, 'Algoritmi', '2025-06-06 00:00:00', NULL, '{\"id\": 1, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"A\"}', 'Scritto', 311, 'Definitivo', 2024),
(482, 51, 'Algoritmi', '2025-08-26 00:00:00', NULL, '{\"id\": 7, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"H\"}', 'Scritto', 311, 'Definitivo', 2024),
(483, 51, 'Algoritmi', '2025-07-14 00:00:00', NULL, '{\"id\": 8, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"I\"}', 'Scritto', 311, 'Definitivo', 2024),
(484, 51, 'Algoritmi', '2025-09-15 00:00:00', NULL, '{\"id\": 9, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"L\"}', 'Scritto + Orale', 312, 'Definitivo', 2024);

-- --------------------------------------------------------

--
-- Struttura della tabella `Aula_Corso_Anno_Sessione`
--

CREATE TABLE `Aula_Corso_Anno_Sessione` (
  `Aula` int NOT NULL,
  `Corso` int NOT NULL,
  `Anno` int NOT NULL,
  `Sessione` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dump dei dati per la tabella `Aula_Corso_Anno_Sessione`
--

INSERT INTO `Aula_Corso_Anno_Sessione` (`Aula`, `Corso`, `Anno`, `Sessione`) VALUES
(1, 101, 1, 300),
(1, 101, 1, 301),
(1, 101, 1, 307),
(1, 101, 1, 308),
(1, 101, 1, 310),
(1, 101, 1, 311),
(2, 101, 1, 300),
(2, 101, 1, 301),
(2, 101, 1, 302),
(2, 101, 1, 307),
(2, 101, 1, 308),
(2, 101, 1, 309),
(2, 101, 1, 311),
(2, 101, 1, 312),
(3, 101, 2, 300),
(3, 101, 2, 301),
(3, 101, 2, 307),
(3, 101, 2, 308),
(3, 101, 2, 310),
(4, 101, 2, 300),
(4, 101, 2, 301),
(4, 101, 2, 302),
(4, 101, 2, 307),
(4, 101, 2, 308),
(4, 101, 2, 309),
(4, 101, 2, 310),
(4, 101, 2, 311),
(4, 101, 2, 312),
(5, 101, 3, 300),
(5, 101, 3, 301),
(5, 101, 3, 307),
(5, 101, 3, 308),
(5, 101, 3, 310),
(5, 101, 3, 311),
(6, 101, 3, 300),
(6, 101, 3, 301),
(6, 101, 3, 302),
(6, 101, 3, 307),
(6, 101, 3, 308),
(6, 101, 3, 309),
(6, 101, 3, 310),
(6, 101, 3, 311),
(6, 101, 3, 312),
(7, 101, 1, 300),
(7, 101, 1, 301),
(7, 101, 1, 307),
(7, 101, 1, 308),
(7, 101, 1, 310),
(7, 101, 1, 311),
(8, 101, 1, 300),
(8, 101, 1, 301),
(8, 101, 1, 307),
(8, 101, 1, 308),
(8, 101, 1, 310),
(8, 101, 1, 311),
(9, 101, 1, 302),
(9, 101, 1, 309),
(9, 101, 1, 312),
(9, 101, 2, 300),
(9, 101, 2, 307),
(9, 101, 2, 310),
(10, 101, 2, 300),
(10, 101, 2, 301),
(10, 101, 2, 307),
(10, 101, 2, 308),
(10, 101, 2, 310),
(10, 101, 2, 311),
(11, 101, 2, 301),
(11, 101, 2, 302),
(11, 101, 2, 308),
(11, 101, 2, 309),
(11, 101, 2, 311),
(11, 101, 2, 312),
(12, 101, 3, 300),
(12, 101, 3, 301),
(12, 101, 3, 307),
(12, 101, 3, 308),
(12, 101, 3, 310),
(12, 101, 3, 311);

-- --------------------------------------------------------

--
-- Struttura della tabella `Aule`
--

CREATE TABLE `Aule` (
  `Id` int NOT NULL,
  `Plesso` varchar(255) NOT NULL,
  `Lettera` char(5) NOT NULL,
  `Stato` enum('Libera','Occupata') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dump dei dati per la tabella `Aule`
--

INSERT INTO `Aule` (`Id`, `Plesso`, `Lettera`, `Stato`) VALUES
(1, 'Informatica', 'A', 'Libera'),
(2, 'Informatica', 'B', 'Libera'),
(3, 'Informatica', 'C', 'Libera'),
(4, 'Informatica', 'D', 'Libera'),
(5, 'Informatica', 'E', 'Libera'),
(6, 'Informatica', 'F', 'Libera'),
(7, 'Informatica', 'H', 'Libera'),
(8, 'Informatica', 'I', 'Libera'),
(9, 'Informatica', 'L', 'Libera'),
(10, 'Informatica', 'M', 'Libera'),
(11, 'Informatica', 'N', 'Libera'),
(12, 'Informatica', 'O', 'Libera'),
(13, 'Matematica', 'A', 'Libera');

-- --------------------------------------------------------

--
-- Struttura della tabella `Calendario`
--

CREATE TABLE `Calendario` (
  `Id` int NOT NULL,
  `arrAppelli` json NOT NULL,
  `Corso` int NOT NULL,
  `Anno` int NOT NULL,
  `Stato` enum('Confermato','NonConfermato') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dump dei dati per la tabella `Calendario`
--

INSERT INTO `Calendario` (`Id`, `arrAppelli`, `Corso`, `Anno`, `Stato`) VALUES
(1043, '[{\"id\": 429, \"aula\": {\"id\": 2, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"B\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 312, \"dataOrale\": null, \"dataScritto\": \"2025-09-08 00:00:00\", \"insegnamento\": 51, \"nomeInsegnamento\": \"Algoritmi\"}, {\"id\": 484, \"aula\": {\"id\": 9, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"L\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 312, \"dataOrale\": null, \"dataScritto\": \"2025-09-15 00:00:00\", \"insegnamento\": 51, \"nomeInsegnamento\": \"Algoritmi\"}, {\"id\": 464, \"aula\": {\"id\": 2, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"B\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 312, \"dataOrale\": null, \"dataScritto\": \"2025-09-18 00:00:00\", \"insegnamento\": 53, \"nomeInsegnamento\": \"Architettura degli elaboratori\"}, {\"id\": 433, \"aula\": {\"id\": 9, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"L\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 312, \"dataOrale\": null, \"dataScritto\": \"2025-09-26 00:00:00\", \"insegnamento\": 52, \"nomeInsegnamento\": \"Algebra\"}, {\"id\": 481, \"aula\": {\"id\": 1, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"A\"}, \"tipo\": \"Scritto\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-06-06 00:00:00\", \"insegnamento\": 51, \"nomeInsegnamento\": \"Algoritmi\"}, {\"id\": 428, \"aula\": {\"id\": 2, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"B\"}, \"tipo\": \"Scritto\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-06-09 00:00:00\", \"insegnamento\": 51, \"nomeInsegnamento\": \"Algoritmi\"}, {\"id\": 466, \"aula\": {\"id\": 7, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"H\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-06-16 00:00:00\", \"insegnamento\": 54, \"nomeInsegnamento\": \"Programmazione A\"}, {\"id\": 431, \"aula\": {\"id\": 8, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"I\"}, \"tipo\": \"Scritto\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-06-20 00:00:00\", \"insegnamento\": 52, \"nomeInsegnamento\": \"Algebra\"}, {\"id\": 430, \"aula\": {\"id\": 1, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"A\"}, \"tipo\": \"Scritto\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-06-27 00:00:00\", \"insegnamento\": 52, \"nomeInsegnamento\": \"Algebra\"}, {\"id\": 440, \"aula\": {\"id\": 7, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"H\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-07-01 00:00:00\", \"insegnamento\": 55, \"nomeInsegnamento\": \"Programmazione B\"}, {\"id\": 426, \"aula\": {\"id\": 8, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"I\"}, \"tipo\": \"Scritto\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-07-07 00:00:00\", \"insegnamento\": 51, \"nomeInsegnamento\": \"Algoritmi\"}, {\"id\": 483, \"aula\": {\"id\": 8, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"I\"}, \"tipo\": \"Scritto\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-07-14 00:00:00\", \"insegnamento\": 51, \"nomeInsegnamento\": \"Algoritmi\"}, {\"id\": 441, \"aula\": {\"id\": 7, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"H\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-07-15 00:00:00\", \"insegnamento\": 55, \"nomeInsegnamento\": \"Programmazione B\"}, {\"id\": 465, \"aula\": {\"id\": 1, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"A\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-07-24 00:00:00\", \"insegnamento\": 54, \"nomeInsegnamento\": \"Programmazione A\"}, {\"id\": 427, \"aula\": {\"id\": 9, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"L\"}, \"tipo\": \"Scritto\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-07-29 00:00:00\", \"insegnamento\": 51, \"nomeInsegnamento\": \"Algoritmi\"}, {\"id\": 432, \"aula\": {\"id\": 9, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"L\"}, \"tipo\": \"Scritto\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-08-12 00:00:00\", \"insegnamento\": 52, \"nomeInsegnamento\": \"Algebra\"}, {\"id\": 439, \"aula\": {\"id\": 1, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"A\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-08-14 00:00:00\", \"insegnamento\": 55, \"nomeInsegnamento\": \"Programmazione B\"}, {\"id\": 482, \"aula\": {\"id\": 7, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"H\"}, \"tipo\": \"Scritto\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-08-26 00:00:00\", \"insegnamento\": 51, \"nomeInsegnamento\": \"Algoritmi\"}, {\"id\": 438, \"aula\": {\"id\": 1, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"A\"}, \"tipo\": \"Orale\", \"stato\": \"Definitivo\", \"sessione\": 310, \"dataOrale\": \"2025-01-10 00:00:00\", \"dataScritto\": null, \"insegnamento\": 54, \"nomeInsegnamento\": \"Programmazione A\"}, {\"id\": 434, \"aula\": {\"id\": 7, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"H\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 310, \"dataOrale\": null, \"dataScritto\": \"2025-01-16 00:00:00\", \"insegnamento\": 53, \"nomeInsegnamento\": \"Architettura degli elaboratori\"}, {\"id\": 435, \"aula\": {\"id\": 8, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"I\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 310, \"dataOrale\": null, \"dataScritto\": \"2025-01-23 00:00:00\", \"insegnamento\": 53, \"nomeInsegnamento\": \"Architettura degli elaboratori\"}, {\"id\": 437, \"aula\": {\"id\": 2, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"B\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 310, \"dataOrale\": null, \"dataScritto\": \"2025-02-04 00:00:00\", \"insegnamento\": 54, \"nomeInsegnamento\": \"Programmazione A\"}, {\"id\": 436, \"aula\": {\"id\": 2, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"B\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 310, \"dataOrale\": null, \"dataScritto\": \"2025-02-06 00:00:00\", \"insegnamento\": 54, \"nomeInsegnamento\": \"Programmazione A\"}, {\"id\": 470, \"aula\": {\"id\": 4, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"D\"}, \"tipo\": \"Orale\", \"stato\": \"Definitivo\", \"sessione\": 312, \"dataOrale\": \"2025-09-04 00:00:00\", \"dataScritto\": null, \"insegnamento\": 57, \"nomeInsegnamento\": \"Probabilità\"}, {\"id\": 473, \"aula\": {\"id\": 11, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"N\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 312, \"dataOrale\": null, \"dataScritto\": \"2025-09-11 00:00:00\", \"insegnamento\": 58, \"nomeInsegnamento\": \"Metodologie di programmazione\"}, {\"id\": 452, \"aula\": {\"id\": 4, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"D\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 312, \"dataOrale\": null, \"dataScritto\": \"2025-09-18 00:00:00\", \"insegnamento\": 60, \"nomeInsegnamento\": \"Calcolo Numerico\"}, {\"id\": 467, \"aula\": {\"id\": 4, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"D\"}, \"tipo\": \"Scritto\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-06-06 00:00:00\", \"insegnamento\": 56, \"nomeInsegnamento\": \"Database\"}, {\"id\": 449, \"aula\": {\"id\": 10, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"M\"}, \"tipo\": \"Scritto\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-06-10 00:00:00\", \"insegnamento\": 59, \"nomeInsegnamento\": \"Sistemi Operativi\"}, {\"id\": 472, \"aula\": {\"id\": 11, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"N\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-06-17 00:00:00\", \"insegnamento\": 58, \"nomeInsegnamento\": \"Metodologie di programmazione\"}, {\"id\": 453, \"aula\": {\"id\": 10, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"M\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-06-23 00:00:00\", \"insegnamento\": 61, \"nomeInsegnamento\": \"Laboratorio di Algoritmi\"}, {\"id\": 454, \"aula\": {\"id\": 10, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"M\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-07-08 00:00:00\", \"insegnamento\": 61, \"nomeInsegnamento\": \"Laboratorio di Algoritmi\"}, {\"id\": 469, \"aula\": {\"id\": 11, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"N\"}, \"tipo\": \"Orale\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": \"2025-07-18 00:00:00\", \"dataScritto\": null, \"insegnamento\": 57, \"nomeInsegnamento\": \"Probabilità\"}, {\"id\": 471, \"aula\": {\"id\": 11, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"N\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-07-17 00:00:00\", \"insegnamento\": 58, \"nomeInsegnamento\": \"Metodologie di programmazione\"}, {\"id\": 450, \"aula\": {\"id\": 10, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"M\"}, \"tipo\": \"Scritto\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-07-31 00:00:00\", \"insegnamento\": 60, \"nomeInsegnamento\": \"Calcolo Numerico\"}, {\"id\": 451, \"aula\": {\"id\": 4, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"D\"}, \"tipo\": \"Scritto\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-08-05 00:00:00\", \"insegnamento\": 60, \"nomeInsegnamento\": \"Calcolo Numerico\"}, {\"id\": 448, \"aula\": {\"id\": 4, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"D\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-08-15 00:00:00\", \"insegnamento\": 59, \"nomeInsegnamento\": \"Sistemi Operativi\"}, {\"id\": 468, \"aula\": {\"id\": 10, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"M\"}, \"tipo\": \"Scritto\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-08-22 00:00:00\", \"insegnamento\": 56, \"nomeInsegnamento\": \"Database\"}, {\"id\": 455, \"aula\": {\"id\": 11, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"N\"}, \"tipo\": \"Scritto\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-09-01 00:00:00\", \"insegnamento\": 61, \"nomeInsegnamento\": \"Laboratorio di Algoritmi\"}, {\"id\": 443, \"aula\": {\"id\": 3, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"C\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 310, \"dataOrale\": null, \"dataScritto\": \"2025-01-08 00:00:00\", \"insegnamento\": 56, \"nomeInsegnamento\": \"Database\"}, {\"id\": 447, \"aula\": {\"id\": 4, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"D\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 310, \"dataOrale\": null, \"dataScritto\": \"2025-01-16 00:00:00\", \"insegnamento\": 58, \"nomeInsegnamento\": \"Metodologie di programmazione\"}, {\"id\": 444, \"aula\": {\"id\": 9, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"L\"}, \"tipo\": \"Scritto\", \"stato\": \"Definitivo\", \"sessione\": 310, \"dataOrale\": null, \"dataScritto\": \"2025-01-21 00:00:00\", \"insegnamento\": 57, \"nomeInsegnamento\": \"Probabilità\"}, {\"id\": 446, \"aula\": {\"id\": 10, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"M\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 310, \"dataOrale\": null, \"dataScritto\": \"2025-01-29 00:00:00\", \"insegnamento\": 58, \"nomeInsegnamento\": \"Metodologie di programmazione\"}, {\"id\": 445, \"aula\": {\"id\": 3, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"C\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 310, \"dataOrale\": null, \"dataScritto\": \"2025-02-05 00:00:00\", \"insegnamento\": 58, \"nomeInsegnamento\": \"Metodologie di programmazione\"}, {\"id\": 442, \"aula\": {\"id\": 3, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"C\"}, \"tipo\": \"Scritto\", \"stato\": \"Definitivo\", \"sessione\": 310, \"dataOrale\": null, \"dataScritto\": \"2025-02-11 00:00:00\", \"insegnamento\": 56, \"nomeInsegnamento\": \"Database\"}, {\"id\": 477, \"aula\": {\"id\": 6, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"F\"}, \"tipo\": \"Scritto\", \"stato\": \"Definitivo\", \"sessione\": 312, \"dataOrale\": null, \"dataScritto\": \"2025-09-16 00:00:00\", \"insegnamento\": 63, \"nomeInsegnamento\": \"Reti di Calcolatori\"}, {\"id\": 480, \"aula\": {\"id\": 6, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"F\"}, \"tipo\": \"Orale\", \"stato\": \"Definitivo\", \"sessione\": 312, \"dataOrale\": \"2025-10-01 00:00:00\", \"dataScritto\": null, \"insegnamento\": 64, \"nomeInsegnamento\": \"Programmazione parallela e HPC\"}, {\"id\": 475, \"aula\": {\"id\": 5, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"E\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-06-10 00:00:00\", \"insegnamento\": 62, \"nomeInsegnamento\": \"Ingegneria del Software\"}, {\"id\": 474, \"aula\": {\"id\": 6, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"F\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-06-23 00:00:00\", \"insegnamento\": 62, \"nomeInsegnamento\": \"Ingegneria del Software\"}, {\"id\": 476, \"aula\": {\"id\": 12, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"O\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-07-01 00:00:00\", \"insegnamento\": 63, \"nomeInsegnamento\": \"Reti di Calcolatori\"}, {\"id\": 478, \"aula\": {\"id\": 5, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"E\"}, \"tipo\": \"Orale\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": \"2025-07-15 00:00:00\", \"dataScritto\": null, \"insegnamento\": 64, \"nomeInsegnamento\": \"Programmazione parallela e HPC\"}, {\"id\": 479, \"aula\": {\"id\": 12, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"O\"}, \"tipo\": \"Orale\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": \"2025-08-05 00:00:00\", \"dataScritto\": null, \"insegnamento\": 64, \"nomeInsegnamento\": \"Programmazione parallela e HPC\"}, {\"id\": 456, \"aula\": {\"id\": 5, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"E\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 310, \"dataOrale\": null, \"dataScritto\": \"2025-01-08 00:00:00\", \"insegnamento\": 62, \"nomeInsegnamento\": \"Ingegneria del Software\"}, {\"id\": 459, \"aula\": {\"id\": 6, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"F\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 310, \"dataOrale\": null, \"dataScritto\": \"2025-01-15 00:00:00\", \"insegnamento\": 63, \"nomeInsegnamento\": \"Reti di Calcolatori\"}, {\"id\": 457, \"aula\": {\"id\": 12, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"O\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 310, \"dataOrale\": null, \"dataScritto\": \"2025-01-28 00:00:00\", \"insegnamento\": 62, \"nomeInsegnamento\": \"Ingegneria del Software\"}, {\"id\": 460, \"aula\": {\"id\": 12, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"O\"}, \"tipo\": \"Scritto\", \"stato\": \"Definitivo\", \"sessione\": 310, \"dataOrale\": null, \"dataScritto\": \"2025-02-06 00:00:00\", \"insegnamento\": 63, \"nomeInsegnamento\": \"Reti di Calcolatori\"}, {\"id\": 458, \"aula\": {\"id\": 5, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"E\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 310, \"dataOrale\": null, \"dataScritto\": \"2025-02-10 00:00:00\", \"insegnamento\": 63, \"nomeInsegnamento\": \"Reti di Calcolatori\"}]', 101, 2024, 'Confermato'),
(1044, '[{\"id\": 429, \"aula\": {\"id\": 2, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"B\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 312, \"dataOrale\": null, \"dataScritto\": \"2025-09-08 00:00:00\", \"insegnamento\": 51, \"nomeInsegnamento\": \"Algoritmi\"}, {\"id\": 484, \"aula\": {\"id\": 9, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"L\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 312, \"dataOrale\": null, \"dataScritto\": \"2025-09-15 00:00:00\", \"insegnamento\": 51, \"nomeInsegnamento\": \"Algoritmi\"}, {\"id\": 464, \"aula\": {\"id\": 3, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"C\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 312, \"dataOrale\": null, \"dataScritto\": \"2025-09-18 00:00:00\", \"insegnamento\": 53, \"nomeInsegnamento\": \"Architettura degli elaboratori\"}, {\"id\": 433, \"aula\": {\"id\": 3, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"C\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 312, \"dataOrale\": null, \"dataScritto\": \"2025-09-26 00:00:00\", \"insegnamento\": 52, \"nomeInsegnamento\": \"Algebra\"}, {\"id\": 481, \"aula\": {\"id\": 1, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"A\"}, \"tipo\": \"Scritto\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-06-06 00:00:00\", \"insegnamento\": 51, \"nomeInsegnamento\": \"Algoritmi\"}, {\"id\": 428, \"aula\": {\"id\": 2, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"B\"}, \"tipo\": \"Scritto\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-06-09 00:00:00\", \"insegnamento\": 51, \"nomeInsegnamento\": \"Algoritmi\"}, {\"id\": 466, \"aula\": {\"id\": 7, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"H\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-06-16 00:00:00\", \"insegnamento\": 54, \"nomeInsegnamento\": \"Programmazione A\"}, {\"id\": 431, \"aula\": {\"id\": 8, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"I\"}, \"tipo\": \"Scritto\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-06-20 00:00:00\", \"insegnamento\": 52, \"nomeInsegnamento\": \"Algebra\"}, {\"id\": 430, \"aula\": {\"id\": 5, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"E\"}, \"tipo\": \"Scritto\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-06-27 00:00:00\", \"insegnamento\": 52, \"nomeInsegnamento\": \"Algebra\"}, {\"id\": 440, \"aula\": {\"id\": 6, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"F\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-07-01 00:00:00\", \"insegnamento\": 55, \"nomeInsegnamento\": \"Programmazione B\"}, {\"id\": 426, \"aula\": {\"id\": 12, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"O\"}, \"tipo\": \"Scritto\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-07-07 00:00:00\", \"insegnamento\": 51, \"nomeInsegnamento\": \"Algoritmi\"}, {\"id\": 483, \"aula\": {\"id\": 12, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"O\"}, \"tipo\": \"Scritto\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-07-14 00:00:00\", \"insegnamento\": 51, \"nomeInsegnamento\": \"Algoritmi\"}, {\"id\": 441, \"aula\": {\"id\": 6, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"F\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-07-15 00:00:00\", \"insegnamento\": 55, \"nomeInsegnamento\": \"Programmazione B\"}, {\"id\": 465, \"aula\": {\"id\": 5, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"E\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-07-24 00:00:00\", \"insegnamento\": 54, \"nomeInsegnamento\": \"Programmazione A\"}, {\"id\": 427, \"aula\": {\"id\": 3, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"C\"}, \"tipo\": \"Scritto\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-07-29 00:00:00\", \"insegnamento\": 51, \"nomeInsegnamento\": \"Algoritmi\"}, {\"id\": 432, \"aula\": {\"id\": 8, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"I\"}, \"tipo\": \"Scritto\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-08-12 00:00:00\", \"insegnamento\": 52, \"nomeInsegnamento\": \"Algebra\"}, {\"id\": 439, \"aula\": {\"id\": 11, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"N\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-08-14 00:00:00\", \"insegnamento\": 55, \"nomeInsegnamento\": \"Programmazione B\"}, {\"id\": 482, \"aula\": {\"id\": 11, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"N\"}, \"tipo\": \"Scritto\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-08-26 00:00:00\", \"insegnamento\": 51, \"nomeInsegnamento\": \"Algoritmi\"}, {\"id\": 438, \"aula\": {\"id\": 1, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"A\"}, \"tipo\": \"Orale\", \"stato\": \"Definitivo\", \"sessione\": 310, \"dataOrale\": \"2025-01-10 00:00:00\", \"dataScritto\": null, \"insegnamento\": 54, \"nomeInsegnamento\": \"Programmazione A\"}, {\"id\": 434, \"aula\": {\"id\": 7, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"H\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 310, \"dataOrale\": null, \"dataScritto\": \"2025-01-16 00:00:00\", \"insegnamento\": 53, \"nomeInsegnamento\": \"Architettura degli elaboratori\"}, {\"id\": 435, \"aula\": {\"id\": 8, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"I\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 310, \"dataOrale\": null, \"dataScritto\": \"2025-01-23 00:00:00\", \"insegnamento\": 53, \"nomeInsegnamento\": \"Architettura degli elaboratori\"}, {\"id\": 437, \"aula\": {\"id\": 3, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"C\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 310, \"dataOrale\": null, \"dataScritto\": \"2025-02-04 00:00:00\", \"insegnamento\": 54, \"nomeInsegnamento\": \"Programmazione A\"}, {\"id\": 436, \"aula\": {\"id\": 5, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"E\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 310, \"dataOrale\": null, \"dataScritto\": \"2025-02-06 00:00:00\", \"insegnamento\": 54, \"nomeInsegnamento\": \"Programmazione A\"}, {\"id\": 470, \"aula\": {\"id\": 4, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"D\"}, \"tipo\": \"Orale\", \"stato\": \"Definitivo\", \"sessione\": 312, \"dataOrale\": \"2025-09-04 00:00:00\", \"dataScritto\": null, \"insegnamento\": 57, \"nomeInsegnamento\": \"Probabilità\"}, {\"id\": 473, \"aula\": {\"id\": 11, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"N\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 312, \"dataOrale\": null, \"dataScritto\": \"2025-09-11 00:00:00\", \"insegnamento\": 58, \"nomeInsegnamento\": \"Metodologie di programmazione\"}, {\"id\": 452, \"aula\": {\"id\": 6, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"F\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 312, \"dataOrale\": null, \"dataScritto\": \"2025-09-18 00:00:00\", \"insegnamento\": 60, \"nomeInsegnamento\": \"Calcolo Numerico\"}, {\"id\": 467, \"aula\": {\"id\": 4, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"D\"}, \"tipo\": \"Scritto\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-06-06 00:00:00\", \"insegnamento\": 56, \"nomeInsegnamento\": \"Database\"}, {\"id\": 449, \"aula\": {\"id\": 10, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"M\"}, \"tipo\": \"Scritto\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-06-10 00:00:00\", \"insegnamento\": 59, \"nomeInsegnamento\": \"Sistemi Operativi\"}, {\"id\": 472, \"aula\": {\"id\": 11, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"N\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-06-17 00:00:00\", \"insegnamento\": 58, \"nomeInsegnamento\": \"Metodologie di programmazione\"}, {\"id\": 453, \"aula\": {\"id\": 12, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"O\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-06-23 00:00:00\", \"insegnamento\": 61, \"nomeInsegnamento\": \"Laboratorio di Algoritmi\"}, {\"id\": 454, \"aula\": {\"id\": 9, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"L\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-07-08 00:00:00\", \"insegnamento\": 61, \"nomeInsegnamento\": \"Laboratorio di Algoritmi\"}, {\"id\": 469, \"aula\": {\"id\": 9, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"L\"}, \"tipo\": \"Orale\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": \"2025-07-18 00:00:00\", \"dataScritto\": null, \"insegnamento\": 57, \"nomeInsegnamento\": \"Probabilità\"}, {\"id\": 471, \"aula\": {\"id\": 12, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"O\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-07-17 00:00:00\", \"insegnamento\": 58, \"nomeInsegnamento\": \"Metodologie di programmazione\"}, {\"id\": 450, \"aula\": {\"id\": 6, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"F\"}, \"tipo\": \"Scritto\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-07-31 00:00:00\", \"insegnamento\": 60, \"nomeInsegnamento\": \"Calcolo Numerico\"}, {\"id\": 451, \"aula\": {\"id\": 10, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"M\"}, \"tipo\": \"Scritto\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-08-05 00:00:00\", \"insegnamento\": 60, \"nomeInsegnamento\": \"Calcolo Numerico\"}, {\"id\": 448, \"aula\": {\"id\": 5, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"E\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-08-15 00:00:00\", \"insegnamento\": 59, \"nomeInsegnamento\": \"Sistemi Operativi\"}, {\"id\": 468, \"aula\": {\"id\": 3, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"C\"}, \"tipo\": \"Scritto\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-08-22 00:00:00\", \"insegnamento\": 56, \"nomeInsegnamento\": \"Database\"}, {\"id\": 455, \"aula\": {\"id\": 8, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"I\"}, \"tipo\": \"Scritto\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-09-01 00:00:00\", \"insegnamento\": 61, \"nomeInsegnamento\": \"Laboratorio di Algoritmi\"}, {\"id\": 443, \"aula\": {\"id\": 3, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"C\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 310, \"dataOrale\": null, \"dataScritto\": \"2025-01-08 00:00:00\", \"insegnamento\": 56, \"nomeInsegnamento\": \"Database\"}, {\"id\": 447, \"aula\": {\"id\": 4, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"D\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 310, \"dataOrale\": null, \"dataScritto\": \"2025-01-16 00:00:00\", \"insegnamento\": 58, \"nomeInsegnamento\": \"Metodologie di programmazione\"}, {\"id\": 444, \"aula\": {\"id\": 9, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"L\"}, \"tipo\": \"Scritto\", \"stato\": \"Definitivo\", \"sessione\": 310, \"dataOrale\": null, \"dataScritto\": \"2025-01-21 00:00:00\", \"insegnamento\": 57, \"nomeInsegnamento\": \"Probabilità\"}, {\"id\": 446, \"aula\": {\"id\": 10, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"M\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 310, \"dataOrale\": null, \"dataScritto\": \"2025-01-29 00:00:00\", \"insegnamento\": 58, \"nomeInsegnamento\": \"Metodologie di programmazione\"}, {\"id\": 445, \"aula\": {\"id\": 7, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"H\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 310, \"dataOrale\": null, \"dataScritto\": \"2025-02-05 00:00:00\", \"insegnamento\": 58, \"nomeInsegnamento\": \"Metodologie di programmazione\"}, {\"id\": 442, \"aula\": {\"id\": 1, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"A\"}, \"tipo\": \"Scritto\", \"stato\": \"Definitivo\", \"sessione\": 310, \"dataOrale\": null, \"dataScritto\": \"2025-02-11 00:00:00\", \"insegnamento\": 56, \"nomeInsegnamento\": \"Database\"}, {\"id\": 477, \"aula\": {\"id\": 6, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"F\"}, \"tipo\": \"Scritto\", \"stato\": \"Definitivo\", \"sessione\": 312, \"dataOrale\": null, \"dataScritto\": \"2025-09-16 00:00:00\", \"insegnamento\": 63, \"nomeInsegnamento\": \"Reti di Calcolatori\"}, {\"id\": 480, \"aula\": {\"id\": 2, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"B\"}, \"tipo\": \"Orale\", \"stato\": \"Definitivo\", \"sessione\": 312, \"dataOrale\": \"2025-10-01 00:00:00\", \"dataScritto\": null, \"insegnamento\": 64, \"nomeInsegnamento\": \"Programmazione parallela e HPC\"}, {\"id\": 475, \"aula\": {\"id\": 5, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"E\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-06-10 00:00:00\", \"insegnamento\": 62, \"nomeInsegnamento\": \"Ingegneria del Software\"}, {\"id\": 474, \"aula\": {\"id\": 6, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"F\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-06-23 00:00:00\", \"insegnamento\": 62, \"nomeInsegnamento\": \"Ingegneria del Software\"}, {\"id\": 476, \"aula\": {\"id\": 12, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"O\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-07-01 00:00:00\", \"insegnamento\": 63, \"nomeInsegnamento\": \"Reti di Calcolatori\"}, {\"id\": 478, \"aula\": {\"id\": 2, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"B\"}, \"tipo\": \"Orale\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": \"2025-07-15 00:00:00\", \"dataScritto\": null, \"insegnamento\": 64, \"nomeInsegnamento\": \"Programmazione parallela e HPC\"}, {\"id\": 479, \"aula\": {\"id\": 1, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"A\"}, \"tipo\": \"Orale\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": \"2025-08-05 00:00:00\", \"dataScritto\": null, \"insegnamento\": 64, \"nomeInsegnamento\": \"Programmazione parallela e HPC\"}, {\"id\": 456, \"aula\": {\"id\": 5, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"E\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 310, \"dataOrale\": null, \"dataScritto\": \"2025-01-08 00:00:00\", \"insegnamento\": 62, \"nomeInsegnamento\": \"Ingegneria del Software\"}, {\"id\": 459, \"aula\": {\"id\": 6, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"F\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 310, \"dataOrale\": null, \"dataScritto\": \"2025-01-15 00:00:00\", \"insegnamento\": 63, \"nomeInsegnamento\": \"Reti di Calcolatori\"}, {\"id\": 457, \"aula\": {\"id\": 12, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"O\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 310, \"dataOrale\": null, \"dataScritto\": \"2025-01-28 00:00:00\", \"insegnamento\": 62, \"nomeInsegnamento\": \"Ingegneria del Software\"}, {\"id\": 460, \"aula\": {\"id\": 7, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"H\"}, \"tipo\": \"Scritto\", \"stato\": \"Definitivo\", \"sessione\": 310, \"dataOrale\": null, \"dataScritto\": \"2025-02-06 00:00:00\", \"insegnamento\": 63, \"nomeInsegnamento\": \"Reti di Calcolatori\"}, {\"id\": 458, \"aula\": {\"id\": 8, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"I\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 310, \"dataOrale\": null, \"dataScritto\": \"2025-02-10 00:00:00\", \"insegnamento\": 63, \"nomeInsegnamento\": \"Reti di Calcolatori\"}]', 101, 2024, 'NonConfermato');
INSERT INTO `Calendario` (`Id`, `arrAppelli`, `Corso`, `Anno`, `Stato`) VALUES
(1045, '[{\"id\": 429, \"aula\": {\"id\": 2, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"B\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 312, \"dataOrale\": null, \"dataScritto\": \"2025-09-08 00:00:00\", \"insegnamento\": 51, \"nomeInsegnamento\": \"Algoritmi\"}, {\"id\": 484, \"aula\": {\"id\": 9, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"L\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 312, \"dataOrale\": null, \"dataScritto\": \"2025-09-15 00:00:00\", \"insegnamento\": 51, \"nomeInsegnamento\": \"Algoritmi\"}, {\"id\": 464, \"aula\": {\"id\": 8, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"I\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 312, \"dataOrale\": null, \"dataScritto\": \"2025-09-18 00:00:00\", \"insegnamento\": 53, \"nomeInsegnamento\": \"Architettura degli elaboratori\"}, {\"id\": 433, \"aula\": {\"id\": 7, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"H\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 312, \"dataOrale\": null, \"dataScritto\": \"2025-09-26 00:00:00\", \"insegnamento\": 52, \"nomeInsegnamento\": \"Algebra\"}, {\"id\": 481, \"aula\": {\"id\": 1, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"A\"}, \"tipo\": \"Scritto\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-06-06 00:00:00\", \"insegnamento\": 51, \"nomeInsegnamento\": \"Algoritmi\"}, {\"id\": 428, \"aula\": {\"id\": 2, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"B\"}, \"tipo\": \"Scritto\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-06-09 00:00:00\", \"insegnamento\": 51, \"nomeInsegnamento\": \"Algoritmi\"}, {\"id\": 466, \"aula\": {\"id\": 7, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"H\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-06-16 00:00:00\", \"insegnamento\": 54, \"nomeInsegnamento\": \"Programmazione A\"}, {\"id\": 431, \"aula\": {\"id\": 8, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"I\"}, \"tipo\": \"Scritto\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-06-20 00:00:00\", \"insegnamento\": 52, \"nomeInsegnamento\": \"Algebra\"}, {\"id\": 430, \"aula\": {\"id\": 3, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"C\"}, \"tipo\": \"Scritto\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-06-27 00:00:00\", \"insegnamento\": 52, \"nomeInsegnamento\": \"Algebra\"}, {\"id\": 440, \"aula\": {\"id\": 10, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"M\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-07-01 00:00:00\", \"insegnamento\": 55, \"nomeInsegnamento\": \"Programmazione B\"}, {\"id\": 426, \"aula\": {\"id\": 4, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"D\"}, \"tipo\": \"Scritto\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-07-07 00:00:00\", \"insegnamento\": 51, \"nomeInsegnamento\": \"Algoritmi\"}, {\"id\": 483, \"aula\": {\"id\": 11, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"N\"}, \"tipo\": \"Scritto\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-07-14 00:00:00\", \"insegnamento\": 51, \"nomeInsegnamento\": \"Algoritmi\"}, {\"id\": 441, \"aula\": {\"id\": 11, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"N\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-07-15 00:00:00\", \"insegnamento\": 55, \"nomeInsegnamento\": \"Programmazione B\"}, {\"id\": 465, \"aula\": {\"id\": 4, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"D\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-07-24 00:00:00\", \"insegnamento\": 54, \"nomeInsegnamento\": \"Programmazione A\"}, {\"id\": 427, \"aula\": {\"id\": 10, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"M\"}, \"tipo\": \"Scritto\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-07-29 00:00:00\", \"insegnamento\": 51, \"nomeInsegnamento\": \"Algoritmi\"}, {\"id\": 432, \"aula\": {\"id\": 3, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"C\"}, \"tipo\": \"Scritto\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-08-12 00:00:00\", \"insegnamento\": 52, \"nomeInsegnamento\": \"Algebra\"}, {\"id\": 439, \"aula\": {\"id\": 9, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"L\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-08-14 00:00:00\", \"insegnamento\": 55, \"nomeInsegnamento\": \"Programmazione B\"}, {\"id\": 482, \"aula\": {\"id\": 1, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"A\"}, \"tipo\": \"Scritto\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-08-26 00:00:00\", \"insegnamento\": 51, \"nomeInsegnamento\": \"Algoritmi\"}, {\"id\": 438, \"aula\": {\"id\": 1, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"A\"}, \"tipo\": \"Orale\", \"stato\": \"Definitivo\", \"sessione\": 310, \"dataOrale\": \"2025-01-10 00:00:00\", \"dataScritto\": null, \"insegnamento\": 54, \"nomeInsegnamento\": \"Programmazione A\"}, {\"id\": 434, \"aula\": {\"id\": 7, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"H\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 310, \"dataOrale\": null, \"dataScritto\": \"2025-01-16 00:00:00\", \"insegnamento\": 53, \"nomeInsegnamento\": \"Architettura degli elaboratori\"}, {\"id\": 435, \"aula\": {\"id\": 8, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"I\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 310, \"dataOrale\": null, \"dataScritto\": \"2025-01-23 00:00:00\", \"insegnamento\": 53, \"nomeInsegnamento\": \"Architettura degli elaboratori\"}, {\"id\": 437, \"aula\": {\"id\": 5, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"E\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 310, \"dataOrale\": null, \"dataScritto\": \"2025-02-04 00:00:00\", \"insegnamento\": 54, \"nomeInsegnamento\": \"Programmazione A\"}, {\"id\": 436, \"aula\": {\"id\": 9, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"L\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 310, \"dataOrale\": null, \"dataScritto\": \"2025-02-06 00:00:00\", \"insegnamento\": 54, \"nomeInsegnamento\": \"Programmazione A\"}, {\"id\": 470, \"aula\": {\"id\": 4, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"D\"}, \"tipo\": \"Orale\", \"stato\": \"Definitivo\", \"sessione\": 312, \"dataOrale\": \"2025-09-04 00:00:00\", \"dataScritto\": null, \"insegnamento\": 57, \"nomeInsegnamento\": \"Probabilità\"}, {\"id\": 473, \"aula\": {\"id\": 11, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"N\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 312, \"dataOrale\": null, \"dataScritto\": \"2025-09-11 00:00:00\", \"insegnamento\": 58, \"nomeInsegnamento\": \"Metodologie di programmazione\"}, {\"id\": 452, \"aula\": {\"id\": 12, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"O\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 312, \"dataOrale\": null, \"dataScritto\": \"2025-09-18 00:00:00\", \"insegnamento\": 60, \"nomeInsegnamento\": \"Calcolo Numerico\"}, {\"id\": 467, \"aula\": {\"id\": 4, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"D\"}, \"tipo\": \"Scritto\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-06-06 00:00:00\", \"insegnamento\": 56, \"nomeInsegnamento\": \"Database\"}, {\"id\": 449, \"aula\": {\"id\": 10, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"M\"}, \"tipo\": \"Scritto\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-06-10 00:00:00\", \"insegnamento\": 59, \"nomeInsegnamento\": \"Sistemi Operativi\"}, {\"id\": 472, \"aula\": {\"id\": 11, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"N\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-06-17 00:00:00\", \"insegnamento\": 58, \"nomeInsegnamento\": \"Metodologie di programmazione\"}, {\"id\": 453, \"aula\": {\"id\": 5, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"E\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-06-23 00:00:00\", \"insegnamento\": 61, \"nomeInsegnamento\": \"Laboratorio di Algoritmi\"}, {\"id\": 454, \"aula\": {\"id\": 12, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"O\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-07-08 00:00:00\", \"insegnamento\": 61, \"nomeInsegnamento\": \"Laboratorio di Algoritmi\"}, {\"id\": 469, \"aula\": {\"id\": 3, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"C\"}, \"tipo\": \"Orale\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": \"2025-07-18 00:00:00\", \"dataScritto\": null, \"insegnamento\": 57, \"nomeInsegnamento\": \"Probabilità\"}, {\"id\": 471, \"aula\": {\"id\": 2, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"B\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-07-17 00:00:00\", \"insegnamento\": 58, \"nomeInsegnamento\": \"Metodologie di programmazione\"}, {\"id\": 450, \"aula\": {\"id\": 2, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"B\"}, \"tipo\": \"Scritto\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-07-31 00:00:00\", \"insegnamento\": 60, \"nomeInsegnamento\": \"Calcolo Numerico\"}, {\"id\": 451, \"aula\": {\"id\": 6, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"F\"}, \"tipo\": \"Scritto\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-08-05 00:00:00\", \"insegnamento\": 60, \"nomeInsegnamento\": \"Calcolo Numerico\"}, {\"id\": 448, \"aula\": {\"id\": 6, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"F\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-08-15 00:00:00\", \"insegnamento\": 59, \"nomeInsegnamento\": \"Sistemi Operativi\"}, {\"id\": 468, \"aula\": {\"id\": 12, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"O\"}, \"tipo\": \"Scritto\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-08-22 00:00:00\", \"insegnamento\": 56, \"nomeInsegnamento\": \"Database\"}, {\"id\": 455, \"aula\": {\"id\": 3, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"C\"}, \"tipo\": \"Scritto\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-09-01 00:00:00\", \"insegnamento\": 61, \"nomeInsegnamento\": \"Laboratorio di Algoritmi\"}, {\"id\": 443, \"aula\": {\"id\": 3, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"C\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 310, \"dataOrale\": null, \"dataScritto\": \"2025-01-08 00:00:00\", \"insegnamento\": 56, \"nomeInsegnamento\": \"Database\"}, {\"id\": 447, \"aula\": {\"id\": 4, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"D\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 310, \"dataOrale\": null, \"dataScritto\": \"2025-01-16 00:00:00\", \"insegnamento\": 58, \"nomeInsegnamento\": \"Metodologie di programmazione\"}, {\"id\": 444, \"aula\": {\"id\": 9, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"L\"}, \"tipo\": \"Scritto\", \"stato\": \"Definitivo\", \"sessione\": 310, \"dataOrale\": null, \"dataScritto\": \"2025-01-21 00:00:00\", \"insegnamento\": 57, \"nomeInsegnamento\": \"Probabilità\"}, {\"id\": 446, \"aula\": {\"id\": 10, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"M\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 310, \"dataOrale\": null, \"dataScritto\": \"2025-01-29 00:00:00\", \"insegnamento\": 58, \"nomeInsegnamento\": \"Metodologie di programmazione\"}, {\"id\": 445, \"aula\": {\"id\": 5, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"E\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 310, \"dataOrale\": null, \"dataScritto\": \"2025-02-05 00:00:00\", \"insegnamento\": 58, \"nomeInsegnamento\": \"Metodologie di programmazione\"}, {\"id\": 442, \"aula\": {\"id\": 7, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"H\"}, \"tipo\": \"Scritto\", \"stato\": \"Definitivo\", \"sessione\": 310, \"dataOrale\": null, \"dataScritto\": \"2025-02-11 00:00:00\", \"insegnamento\": 56, \"nomeInsegnamento\": \"Database\"}, {\"id\": 477, \"aula\": {\"id\": 6, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"F\"}, \"tipo\": \"Scritto\", \"stato\": \"Definitivo\", \"sessione\": 312, \"dataOrale\": null, \"dataScritto\": \"2025-09-16 00:00:00\", \"insegnamento\": 63, \"nomeInsegnamento\": \"Reti di Calcolatori\"}, {\"id\": 480, \"aula\": {\"id\": 1, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"A\"}, \"tipo\": \"Orale\", \"stato\": \"Definitivo\", \"sessione\": 312, \"dataOrale\": \"2025-10-01 00:00:00\", \"dataScritto\": null, \"insegnamento\": 64, \"nomeInsegnamento\": \"Programmazione parallela e HPC\"}, {\"id\": 475, \"aula\": {\"id\": 5, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"E\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-06-10 00:00:00\", \"insegnamento\": 62, \"nomeInsegnamento\": \"Ingegneria del Software\"}, {\"id\": 474, \"aula\": {\"id\": 6, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"F\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-06-23 00:00:00\", \"insegnamento\": 62, \"nomeInsegnamento\": \"Ingegneria del Software\"}, {\"id\": 476, \"aula\": {\"id\": 12, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"O\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-07-01 00:00:00\", \"insegnamento\": 63, \"nomeInsegnamento\": \"Reti di Calcolatori\"}, {\"id\": 478, \"aula\": {\"id\": 8, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"I\"}, \"tipo\": \"Orale\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": \"2025-07-15 00:00:00\", \"dataScritto\": null, \"insegnamento\": 64, \"nomeInsegnamento\": \"Programmazione parallela e HPC\"}, {\"id\": 479, \"aula\": {\"id\": 8, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"I\"}, \"tipo\": \"Orale\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": \"2025-08-05 00:00:00\", \"dataScritto\": null, \"insegnamento\": 64, \"nomeInsegnamento\": \"Programmazione parallela e HPC\"}, {\"id\": 456, \"aula\": {\"id\": 5, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"E\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 310, \"dataOrale\": null, \"dataScritto\": \"2025-01-08 00:00:00\", \"insegnamento\": 62, \"nomeInsegnamento\": \"Ingegneria del Software\"}, {\"id\": 459, \"aula\": {\"id\": 6, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"F\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 310, \"dataOrale\": null, \"dataScritto\": \"2025-01-15 00:00:00\", \"insegnamento\": 63, \"nomeInsegnamento\": \"Reti di Calcolatori\"}, {\"id\": 457, \"aula\": {\"id\": 12, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"O\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 310, \"dataOrale\": null, \"dataScritto\": \"2025-01-28 00:00:00\", \"insegnamento\": 62, \"nomeInsegnamento\": \"Ingegneria del Software\"}, {\"id\": 460, \"aula\": {\"id\": 1, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"A\"}, \"tipo\": \"Scritto\", \"stato\": \"Definitivo\", \"sessione\": 310, \"dataOrale\": null, \"dataScritto\": \"2025-02-06 00:00:00\", \"insegnamento\": 63, \"nomeInsegnamento\": \"Reti di Calcolatori\"}, {\"id\": 458, \"aula\": {\"id\": 7, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"H\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 310, \"dataOrale\": null, \"dataScritto\": \"2025-02-10 00:00:00\", \"insegnamento\": 63, \"nomeInsegnamento\": \"Reti di Calcolatori\"}]', 101, 2024, 'NonConfermato'),
(1046, '[{\"id\": 429, \"aula\": {\"id\": 2, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"B\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 312, \"dataOrale\": null, \"dataScritto\": \"2025-09-08 00:00:00\", \"insegnamento\": 51, \"nomeInsegnamento\": \"Algoritmi\"}, {\"id\": 484, \"aula\": {\"id\": 9, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"L\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 312, \"dataOrale\": null, \"dataScritto\": \"2025-09-15 00:00:00\", \"insegnamento\": 51, \"nomeInsegnamento\": \"Algoritmi\"}, {\"id\": 464, \"aula\": {\"id\": 10, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"M\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 312, \"dataOrale\": null, \"dataScritto\": \"2025-09-18 00:00:00\", \"insegnamento\": 53, \"nomeInsegnamento\": \"Architettura degli elaboratori\"}, {\"id\": 433, \"aula\": {\"id\": 11, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"N\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 312, \"dataOrale\": null, \"dataScritto\": \"2025-09-26 00:00:00\", \"insegnamento\": 52, \"nomeInsegnamento\": \"Algebra\"}, {\"id\": 481, \"aula\": {\"id\": 1, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"A\"}, \"tipo\": \"Scritto\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-06-06 00:00:00\", \"insegnamento\": 51, \"nomeInsegnamento\": \"Algoritmi\"}, {\"id\": 428, \"aula\": {\"id\": 2, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"B\"}, \"tipo\": \"Scritto\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-06-09 00:00:00\", \"insegnamento\": 51, \"nomeInsegnamento\": \"Algoritmi\"}, {\"id\": 466, \"aula\": {\"id\": 7, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"H\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-06-16 00:00:00\", \"insegnamento\": 54, \"nomeInsegnamento\": \"Programmazione A\"}, {\"id\": 431, \"aula\": {\"id\": 8, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"I\"}, \"tipo\": \"Scritto\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-06-20 00:00:00\", \"insegnamento\": 52, \"nomeInsegnamento\": \"Algebra\"}, {\"id\": 430, \"aula\": {\"id\": 11, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"N\"}, \"tipo\": \"Scritto\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-06-27 00:00:00\", \"insegnamento\": 52, \"nomeInsegnamento\": \"Algebra\"}, {\"id\": 440, \"aula\": {\"id\": 9, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"L\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-07-01 00:00:00\", \"insegnamento\": 55, \"nomeInsegnamento\": \"Programmazione B\"}, {\"id\": 426, \"aula\": {\"id\": 10, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"M\"}, \"tipo\": \"Scritto\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-07-07 00:00:00\", \"insegnamento\": 51, \"nomeInsegnamento\": \"Algoritmi\"}, {\"id\": 483, \"aula\": {\"id\": 3, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"C\"}, \"tipo\": \"Scritto\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-07-14 00:00:00\", \"insegnamento\": 51, \"nomeInsegnamento\": \"Algoritmi\"}, {\"id\": 441, \"aula\": {\"id\": 4, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"D\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-07-15 00:00:00\", \"insegnamento\": 55, \"nomeInsegnamento\": \"Programmazione B\"}, {\"id\": 465, \"aula\": {\"id\": 3, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"C\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-07-24 00:00:00\", \"insegnamento\": 54, \"nomeInsegnamento\": \"Programmazione A\"}, {\"id\": 427, \"aula\": {\"id\": 4, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"D\"}, \"tipo\": \"Scritto\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-07-29 00:00:00\", \"insegnamento\": 51, \"nomeInsegnamento\": \"Algoritmi\"}, {\"id\": 432, \"aula\": {\"id\": 10, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"M\"}, \"tipo\": \"Scritto\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-08-12 00:00:00\", \"insegnamento\": 52, \"nomeInsegnamento\": \"Algebra\"}, {\"id\": 439, \"aula\": {\"id\": 7, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"H\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-08-14 00:00:00\", \"insegnamento\": 55, \"nomeInsegnamento\": \"Programmazione B\"}, {\"id\": 482, \"aula\": {\"id\": 9, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"L\"}, \"tipo\": \"Scritto\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-08-26 00:00:00\", \"insegnamento\": 51, \"nomeInsegnamento\": \"Algoritmi\"}, {\"id\": 438, \"aula\": {\"id\": 1, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"A\"}, \"tipo\": \"Orale\", \"stato\": \"Definitivo\", \"sessione\": 310, \"dataOrale\": \"2025-01-10 00:00:00\", \"dataScritto\": null, \"insegnamento\": 54, \"nomeInsegnamento\": \"Programmazione A\"}, {\"id\": 434, \"aula\": {\"id\": 7, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"H\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 310, \"dataOrale\": null, \"dataScritto\": \"2025-01-16 00:00:00\", \"insegnamento\": 53, \"nomeInsegnamento\": \"Architettura degli elaboratori\"}, {\"id\": 435, \"aula\": {\"id\": 8, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"I\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 310, \"dataOrale\": null, \"dataScritto\": \"2025-01-23 00:00:00\", \"insegnamento\": 53, \"nomeInsegnamento\": \"Architettura degli elaboratori\"}, {\"id\": 437, \"aula\": {\"id\": 11, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"N\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 310, \"dataOrale\": null, \"dataScritto\": \"2025-02-04 00:00:00\", \"insegnamento\": 54, \"nomeInsegnamento\": \"Programmazione A\"}, {\"id\": 436, \"aula\": {\"id\": 11, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"N\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 310, \"dataOrale\": null, \"dataScritto\": \"2025-02-06 00:00:00\", \"insegnamento\": 54, \"nomeInsegnamento\": \"Programmazione A\"}, {\"id\": 470, \"aula\": {\"id\": 4, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"D\"}, \"tipo\": \"Orale\", \"stato\": \"Definitivo\", \"sessione\": 312, \"dataOrale\": \"2025-09-04 00:00:00\", \"dataScritto\": null, \"insegnamento\": 57, \"nomeInsegnamento\": \"Probabilità\"}, {\"id\": 473, \"aula\": {\"id\": 11, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"N\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 312, \"dataOrale\": null, \"dataScritto\": \"2025-09-11 00:00:00\", \"insegnamento\": 58, \"nomeInsegnamento\": \"Metodologie di programmazione\"}, {\"id\": 452, \"aula\": {\"id\": 5, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"E\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 312, \"dataOrale\": null, \"dataScritto\": \"2025-09-18 00:00:00\", \"insegnamento\": 60, \"nomeInsegnamento\": \"Calcolo Numerico\"}, {\"id\": 467, \"aula\": {\"id\": 4, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"D\"}, \"tipo\": \"Scritto\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-06-06 00:00:00\", \"insegnamento\": 56, \"nomeInsegnamento\": \"Database\"}, {\"id\": 449, \"aula\": {\"id\": 10, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"M\"}, \"tipo\": \"Scritto\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-06-10 00:00:00\", \"insegnamento\": 59, \"nomeInsegnamento\": \"Sistemi Operativi\"}, {\"id\": 472, \"aula\": {\"id\": 11, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"N\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-06-17 00:00:00\", \"insegnamento\": 58, \"nomeInsegnamento\": \"Metodologie di programmazione\"}, {\"id\": 453, \"aula\": {\"id\": 2, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"B\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-06-23 00:00:00\", \"insegnamento\": 61, \"nomeInsegnamento\": \"Laboratorio di Algoritmi\"}, {\"id\": 454, \"aula\": {\"id\": 2, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"B\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-07-08 00:00:00\", \"insegnamento\": 61, \"nomeInsegnamento\": \"Laboratorio di Algoritmi\"}, {\"id\": 469, \"aula\": {\"id\": 12, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"O\"}, \"tipo\": \"Orale\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": \"2025-07-18 00:00:00\", \"dataScritto\": null, \"insegnamento\": 57, \"nomeInsegnamento\": \"Probabilità\"}, {\"id\": 471, \"aula\": {\"id\": 5, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"E\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-07-17 00:00:00\", \"insegnamento\": 58, \"nomeInsegnamento\": \"Metodologie di programmazione\"}, {\"id\": 450, \"aula\": {\"id\": 12, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"O\"}, \"tipo\": \"Scritto\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-07-31 00:00:00\", \"insegnamento\": 60, \"nomeInsegnamento\": \"Calcolo Numerico\"}, {\"id\": 451, \"aula\": {\"id\": 9, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"L\"}, \"tipo\": \"Scritto\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-08-05 00:00:00\", \"insegnamento\": 60, \"nomeInsegnamento\": \"Calcolo Numerico\"}, {\"id\": 448, \"aula\": {\"id\": 1, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"A\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-08-15 00:00:00\", \"insegnamento\": 59, \"nomeInsegnamento\": \"Sistemi Operativi\"}, {\"id\": 468, \"aula\": {\"id\": 8, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"I\"}, \"tipo\": \"Scritto\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-08-22 00:00:00\", \"insegnamento\": 56, \"nomeInsegnamento\": \"Database\"}, {\"id\": 455, \"aula\": {\"id\": 6, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"F\"}, \"tipo\": \"Scritto\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-09-01 00:00:00\", \"insegnamento\": 61, \"nomeInsegnamento\": \"Laboratorio di Algoritmi\"}, {\"id\": 443, \"aula\": {\"id\": 3, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"C\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 310, \"dataOrale\": null, \"dataScritto\": \"2025-01-08 00:00:00\", \"insegnamento\": 56, \"nomeInsegnamento\": \"Database\"}, {\"id\": 447, \"aula\": {\"id\": 4, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"D\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 310, \"dataOrale\": null, \"dataScritto\": \"2025-01-16 00:00:00\", \"insegnamento\": 58, \"nomeInsegnamento\": \"Metodologie di programmazione\"}, {\"id\": 444, \"aula\": {\"id\": 9, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"L\"}, \"tipo\": \"Scritto\", \"stato\": \"Definitivo\", \"sessione\": 310, \"dataOrale\": null, \"dataScritto\": \"2025-01-21 00:00:00\", \"insegnamento\": 57, \"nomeInsegnamento\": \"Probabilità\"}, {\"id\": 446, \"aula\": {\"id\": 10, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"M\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 310, \"dataOrale\": null, \"dataScritto\": \"2025-01-29 00:00:00\", \"insegnamento\": 58, \"nomeInsegnamento\": \"Metodologie di programmazione\"}, {\"id\": 445, \"aula\": {\"id\": 6, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"F\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 310, \"dataOrale\": null, \"dataScritto\": \"2025-02-05 00:00:00\", \"insegnamento\": 58, \"nomeInsegnamento\": \"Metodologie di programmazione\"}, {\"id\": 442, \"aula\": {\"id\": 8, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"I\"}, \"tipo\": \"Scritto\", \"stato\": \"Definitivo\", \"sessione\": 310, \"dataOrale\": null, \"dataScritto\": \"2025-02-11 00:00:00\", \"insegnamento\": 56, \"nomeInsegnamento\": \"Database\"}, {\"id\": 477, \"aula\": {\"id\": 6, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"F\"}, \"tipo\": \"Scritto\", \"stato\": \"Definitivo\", \"sessione\": 312, \"dataOrale\": null, \"dataScritto\": \"2025-09-16 00:00:00\", \"insegnamento\": 63, \"nomeInsegnamento\": \"Reti di Calcolatori\"}, {\"id\": 480, \"aula\": {\"id\": 3, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"C\"}, \"tipo\": \"Orale\", \"stato\": \"Definitivo\", \"sessione\": 312, \"dataOrale\": \"2025-10-01 00:00:00\", \"dataScritto\": null, \"insegnamento\": 64, \"nomeInsegnamento\": \"Programmazione parallela e HPC\"}, {\"id\": 475, \"aula\": {\"id\": 5, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"E\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-06-10 00:00:00\", \"insegnamento\": 62, \"nomeInsegnamento\": \"Ingegneria del Software\"}, {\"id\": 474, \"aula\": {\"id\": 6, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"F\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-06-23 00:00:00\", \"insegnamento\": 62, \"nomeInsegnamento\": \"Ingegneria del Software\"}, {\"id\": 476, \"aula\": {\"id\": 12, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"O\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": null, \"dataScritto\": \"2025-07-01 00:00:00\", \"insegnamento\": 63, \"nomeInsegnamento\": \"Reti di Calcolatori\"}, {\"id\": 478, \"aula\": {\"id\": 1, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"A\"}, \"tipo\": \"Orale\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": \"2025-07-15 00:00:00\", \"dataScritto\": null, \"insegnamento\": 64, \"nomeInsegnamento\": \"Programmazione parallela e HPC\"}, {\"id\": 479, \"aula\": {\"id\": 2, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"B\"}, \"tipo\": \"Orale\", \"stato\": \"Definitivo\", \"sessione\": 311, \"dataOrale\": \"2025-08-05 00:00:00\", \"dataScritto\": null, \"insegnamento\": 64, \"nomeInsegnamento\": \"Programmazione parallela e HPC\"}, {\"id\": 456, \"aula\": {\"id\": 5, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"E\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 310, \"dataOrale\": null, \"dataScritto\": \"2025-01-08 00:00:00\", \"insegnamento\": 62, \"nomeInsegnamento\": \"Ingegneria del Software\"}, {\"id\": 459, \"aula\": {\"id\": 6, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"F\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 310, \"dataOrale\": null, \"dataScritto\": \"2025-01-15 00:00:00\", \"insegnamento\": 63, \"nomeInsegnamento\": \"Reti di Calcolatori\"}, {\"id\": 457, \"aula\": {\"id\": 12, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"O\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 310, \"dataOrale\": null, \"dataScritto\": \"2025-01-28 00:00:00\", \"insegnamento\": 62, \"nomeInsegnamento\": \"Ingegneria del Software\"}, {\"id\": 460, \"aula\": {\"id\": 3, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"C\"}, \"tipo\": \"Scritto\", \"stato\": \"Definitivo\", \"sessione\": 310, \"dataOrale\": null, \"dataScritto\": \"2025-02-06 00:00:00\", \"insegnamento\": 63, \"nomeInsegnamento\": \"Reti di Calcolatori\"}, {\"id\": 458, \"aula\": {\"id\": 2, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"B\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 310, \"dataOrale\": null, \"dataScritto\": \"2025-02-10 00:00:00\", \"insegnamento\": 63, \"nomeInsegnamento\": \"Reti di Calcolatori\"}]', 101, 2024, 'NonConfermato');
INSERT INTO `Calendario` (`Id`, `arrAppelli`, `Corso`, `Anno`, `Stato`) VALUES
(1047, '[{\"id\": 325, \"aula\": {\"id\": 2, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"B\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 309, \"dataOrale\": null, \"dataScritto\": \"2024-09-03 00:00:00\", \"insegnamento\": 18, \"nomeInsegnamento\": \"Algoritmi\"}, {\"id\": 329, \"aula\": {\"id\": 9, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"L\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 309, \"dataOrale\": null, \"dataScritto\": \"2024-09-12 00:00:00\", \"insegnamento\": 19, \"nomeInsegnamento\": \"Algebra\"}, {\"id\": 361, \"aula\": {\"id\": 1, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"A\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 308, \"dataOrale\": null, \"dataScritto\": \"2024-06-06 00:00:00\", \"insegnamento\": 21, \"nomeInsegnamento\": \"Programmazione A\"}, {\"id\": 328, \"aula\": {\"id\": 2, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"B\"}, \"tipo\": \"Scritto\", \"stato\": \"Definitivo\", \"sessione\": 308, \"dataOrale\": null, \"dataScritto\": \"2024-06-12 00:00:00\", \"insegnamento\": 19, \"nomeInsegnamento\": \"Algebra\"}, {\"id\": 336, \"aula\": {\"id\": 7, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"H\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 308, \"dataOrale\": null, \"dataScritto\": \"2024-06-20 00:00:00\", \"insegnamento\": 22, \"nomeInsegnamento\": \"Programmazione B\"}, {\"id\": 323, \"aula\": {\"id\": 8, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"I\"}, \"tipo\": \"Scritto\", \"stato\": \"Definitivo\", \"sessione\": 308, \"dataOrale\": null, \"dataScritto\": \"2024-06-28 00:00:00\", \"insegnamento\": 18, \"nomeInsegnamento\": \"Algoritmi\"}, {\"id\": 326, \"aula\": {\"id\": 9, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"L\"}, \"tipo\": \"Scritto\", \"stato\": \"Definitivo\", \"sessione\": 308, \"dataOrale\": null, \"dataScritto\": \"2024-06-26 00:00:00\", \"insegnamento\": 19, \"nomeInsegnamento\": \"Algebra\"}, {\"id\": 337, \"aula\": {\"id\": 1, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"A\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 308, \"dataOrale\": null, \"dataScritto\": \"2024-07-16 00:00:00\", \"insegnamento\": 22, \"nomeInsegnamento\": \"Programmazione B\"}, {\"id\": 327, \"aula\": {\"id\": 7, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"H\"}, \"tipo\": \"Scritto\", \"stato\": \"Definitivo\", \"sessione\": 308, \"dataOrale\": null, \"dataScritto\": \"2024-07-23 00:00:00\", \"insegnamento\": 19, \"nomeInsegnamento\": \"Algebra\"}, {\"id\": 324, \"aula\": {\"id\": 8, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"I\"}, \"tipo\": \"Scritto\", \"stato\": \"Definitivo\", \"sessione\": 308, \"dataOrale\": null, \"dataScritto\": \"2024-07-30 00:00:00\", \"insegnamento\": 18, \"nomeInsegnamento\": \"Algoritmi\"}, {\"id\": 335, \"aula\": {\"id\": 8, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"I\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 308, \"dataOrale\": null, \"dataScritto\": \"2024-08-08 00:00:00\", \"insegnamento\": 22, \"nomeInsegnamento\": \"Programmazione B\"}, {\"id\": 362, \"aula\": {\"id\": 7, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"H\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 308, \"dataOrale\": null, \"dataScritto\": \"2024-08-13 00:00:00\", \"insegnamento\": 21, \"nomeInsegnamento\": \"Programmazione A\"}, {\"id\": 332, \"aula\": {\"id\": 1, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"A\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 307, \"dataOrale\": null, \"dataScritto\": \"2024-01-11 00:00:00\", \"insegnamento\": 21, \"nomeInsegnamento\": \"Programmazione A\"}, {\"id\": 334, \"aula\": {\"id\": 2, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"B\"}, \"tipo\": \"Orale\", \"stato\": \"Definitivo\", \"sessione\": 307, \"dataOrale\": \"2024-01-17 00:00:00\", \"dataScritto\": null, \"insegnamento\": 21, \"nomeInsegnamento\": \"Programmazione A\"}, {\"id\": 330, \"aula\": {\"id\": 7, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"H\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 307, \"dataOrale\": null, \"dataScritto\": \"2024-01-23 00:00:00\", \"insegnamento\": 20, \"nomeInsegnamento\": \"Architettura degli elaboratori\"}, {\"id\": 333, \"aula\": {\"id\": 8, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"I\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 307, \"dataOrale\": null, \"dataScritto\": \"2024-02-14 00:00:00\", \"insegnamento\": 21, \"nomeInsegnamento\": \"Programmazione A\"}, {\"id\": 369, \"aula\": {\"id\": 4, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"D\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 309, \"dataOrale\": null, \"dataScritto\": \"2024-09-05 00:00:00\", \"insegnamento\": 25, \"nomeInsegnamento\": \"Metodologie di programmazione\"}, {\"id\": 348, \"aula\": {\"id\": 11, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"N\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 309, \"dataOrale\": null, \"dataScritto\": \"2024-09-13 00:00:00\", \"insegnamento\": 17, \"nomeInsegnamento\": \"Calcolo Numerico\"}, {\"id\": 366, \"aula\": {\"id\": 4, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"D\"}, \"tipo\": \"Orale\", \"stato\": \"Definitivo\", \"sessione\": 309, \"dataOrale\": \"2024-09-17 00:00:00\", \"dataScritto\": null, \"insegnamento\": 24, \"nomeInsegnamento\": \"Probabilità\"}, {\"id\": 346, \"aula\": {\"id\": 3, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"C\"}, \"tipo\": \"Scritto\", \"stato\": \"Definitivo\", \"sessione\": 308, \"dataOrale\": null, \"dataScritto\": \"2024-06-11 00:00:00\", \"insegnamento\": 17, \"nomeInsegnamento\": \"Calcolo Numerico\"}, {\"id\": 347, \"aula\": {\"id\": 4, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"D\"}, \"tipo\": \"Scritto\", \"stato\": \"Definitivo\", \"sessione\": 308, \"dataOrale\": null, \"dataScritto\": \"2024-06-17 00:00:00\", \"insegnamento\": 17, \"nomeInsegnamento\": \"Calcolo Numerico\"}, {\"id\": 363, \"aula\": {\"id\": 10, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"M\"}, \"tipo\": \"Scritto\", \"stato\": \"Definitivo\", \"sessione\": 308, \"dataOrale\": null, \"dataScritto\": \"2024-06-21 00:00:00\", \"insegnamento\": 23, \"nomeInsegnamento\": \"Database\"}, {\"id\": 345, \"aula\": {\"id\": 11, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"N\"}, \"tipo\": \"Scritto\", \"stato\": \"Definitivo\", \"sessione\": 308, \"dataOrale\": null, \"dataScritto\": \"2024-06-28 00:00:00\", \"insegnamento\": 26, \"nomeInsegnamento\": \"Sistemi Operativi\"}, {\"id\": 368, \"aula\": {\"id\": 3, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"C\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 308, \"dataOrale\": null, \"dataScritto\": \"2024-07-03 00:00:00\", \"insegnamento\": 25, \"nomeInsegnamento\": \"Metodologie di programmazione\"}, {\"id\": 344, \"aula\": {\"id\": 10, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"M\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 308, \"dataOrale\": null, \"dataScritto\": \"2024-07-09 00:00:00\", \"insegnamento\": 26, \"nomeInsegnamento\": \"Sistemi Operativi\"}, {\"id\": 367, \"aula\": {\"id\": 10, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"M\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 308, \"dataOrale\": null, \"dataScritto\": \"2024-07-15 00:00:00\", \"insegnamento\": 25, \"nomeInsegnamento\": \"Metodologie di programmazione\"}, {\"id\": 364, \"aula\": {\"id\": 3, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"C\"}, \"tipo\": \"Scritto\", \"stato\": \"Definitivo\", \"sessione\": 308, \"dataOrale\": null, \"dataScritto\": \"2024-07-22 00:00:00\", \"insegnamento\": 23, \"nomeInsegnamento\": \"Database\"}, {\"id\": 350, \"aula\": {\"id\": 11, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"N\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 308, \"dataOrale\": null, \"dataScritto\": \"2024-07-30 00:00:00\", \"insegnamento\": 27, \"nomeInsegnamento\": \"Laboratorio di Algoritmi\"}, {\"id\": 365, \"aula\": {\"id\": 9, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"L\"}, \"tipo\": \"Orale\", \"stato\": \"Definitivo\", \"sessione\": 308, \"dataOrale\": \"2024-08-06 00:00:00\", \"dataScritto\": null, \"insegnamento\": 24, \"nomeInsegnamento\": \"Probabilità\"}, {\"id\": 351, \"aula\": {\"id\": 9, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"L\"}, \"tipo\": \"Scritto\", \"stato\": \"Definitivo\", \"sessione\": 308, \"dataOrale\": null, \"dataScritto\": \"2024-08-12 00:00:00\", \"insegnamento\": 27, \"nomeInsegnamento\": \"Laboratorio di Algoritmi\"}, {\"id\": 349, \"aula\": {\"id\": 11, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"N\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 308, \"dataOrale\": null, \"dataScritto\": \"2024-08-05 00:00:00\", \"insegnamento\": 27, \"nomeInsegnamento\": \"Laboratorio di Algoritmi\"}, {\"id\": 343, \"aula\": {\"id\": 3, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"C\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 307, \"dataOrale\": null, \"dataScritto\": \"2024-01-09 00:00:00\", \"insegnamento\": 25, \"nomeInsegnamento\": \"Metodologie di programmazione\"}, {\"id\": 342, \"aula\": {\"id\": 4, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"D\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 307, \"dataOrale\": null, \"dataScritto\": \"2024-01-15 00:00:00\", \"insegnamento\": 25, \"nomeInsegnamento\": \"Metodologie di programmazione\"}, {\"id\": 340, \"aula\": {\"id\": 9, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"L\"}, \"tipo\": \"Scritto\", \"stato\": \"Definitivo\", \"sessione\": 307, \"dataOrale\": null, \"dataScritto\": \"2024-01-22 00:00:00\", \"insegnamento\": 24, \"nomeInsegnamento\": \"Probabilità\"}, {\"id\": 338, \"aula\": {\"id\": 10, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"M\"}, \"tipo\": \"Scritto\", \"stato\": \"Definitivo\", \"sessione\": 307, \"dataOrale\": null, \"dataScritto\": \"2024-01-28 00:00:00\", \"insegnamento\": 23, \"nomeInsegnamento\": \"Database\"}, {\"id\": 339, \"aula\": {\"id\": 1, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"A\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 307, \"dataOrale\": null, \"dataScritto\": \"2024-01-29 00:00:00\", \"insegnamento\": 23, \"nomeInsegnamento\": \"Database\"}, {\"id\": 341, \"aula\": {\"id\": 2, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"B\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 307, \"dataOrale\": null, \"dataScritto\": \"2024-02-12 00:00:00\", \"insegnamento\": 25, \"nomeInsegnamento\": \"Metodologie di programmazione\"}, {\"id\": 360, \"aula\": {\"id\": 6, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"F\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 309, \"dataOrale\": null, \"dataScritto\": \"2024-09-02 00:00:00\", \"insegnamento\": 30, \"nomeInsegnamento\": \"Architettura degli elaboratori\"}, {\"id\": 373, \"aula\": {\"id\": 6, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"F\"}, \"tipo\": \"Scritto\", \"stato\": \"Definitivo\", \"sessione\": 309, \"dataOrale\": null, \"dataScritto\": \"2024-09-16 00:00:00\", \"insegnamento\": 29, \"nomeInsegnamento\": \"Reti di Calcolatori\"}, {\"id\": 372, \"aula\": {\"id\": 5, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"E\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 308, \"dataOrale\": null, \"dataScritto\": \"2024-06-12 00:00:00\", \"insegnamento\": 29, \"nomeInsegnamento\": \"Reti di Calcolatori\"}, {\"id\": 371, \"aula\": {\"id\": 6, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"F\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 308, \"dataOrale\": null, \"dataScritto\": \"2024-06-24 00:00:00\", \"insegnamento\": 28, \"nomeInsegnamento\": \"Ingegneria del Software\"}, {\"id\": 370, \"aula\": {\"id\": 12, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"O\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 308, \"dataOrale\": null, \"dataScritto\": \"2024-07-09 00:00:00\", \"insegnamento\": 28, \"nomeInsegnamento\": \"Ingegneria del Software\"}, {\"id\": 358, \"aula\": {\"id\": 5, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"E\"}, \"tipo\": \"Orale\", \"stato\": \"Definitivo\", \"sessione\": 308, \"dataOrale\": \"2024-07-24 00:00:00\", \"dataScritto\": null, \"insegnamento\": 30, \"nomeInsegnamento\": \"Programmazione parallela e HPC\"}, {\"id\": 357, \"aula\": {\"id\": 12, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"O\"}, \"tipo\": \"Orale\", \"stato\": \"Definitivo\", \"sessione\": 308, \"dataOrale\": \"2024-08-20 00:00:00\", \"dataScritto\": null, \"insegnamento\": 30, \"nomeInsegnamento\": \"Programmazione parallela e HPC\"}, {\"id\": 354, \"aula\": {\"id\": 5, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"E\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 307, \"dataOrale\": null, \"dataScritto\": \"2024-01-09 00:00:00\", \"insegnamento\": 29, \"nomeInsegnamento\": \"Reti di Calcolatori\"}, {\"id\": 355, \"aula\": {\"id\": 6, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"F\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 307, \"dataOrale\": null, \"dataScritto\": \"2024-01-22 00:00:00\", \"insegnamento\": 29, \"nomeInsegnamento\": \"Reti di Calcolatori\"}, {\"id\": 356, \"aula\": {\"id\": 12, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"O\"}, \"tipo\": \"Scritto\", \"stato\": \"Definitivo\", \"sessione\": 307, \"dataOrale\": null, \"dataScritto\": \"2024-01-25 00:00:00\", \"insegnamento\": 29, \"nomeInsegnamento\": \"Reti di Calcolatori\"}, {\"id\": 353, \"aula\": {\"id\": 12, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"O\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 307, \"dataOrale\": null, \"dataScritto\": \"2024-02-08 00:00:00\", \"insegnamento\": 28, \"nomeInsegnamento\": \"Ingegneria del Software\"}, {\"id\": 352, \"aula\": {\"id\": 5, \"stato\": \"Libera\", \"plesso\": \"Informatica\", \"lettera\": \"E\"}, \"tipo\": \"Scritto + Orale\", \"stato\": \"Definitivo\", \"sessione\": 307, \"dataOrale\": null, \"dataScritto\": \"2024-02-22 00:00:00\", \"insegnamento\": 28, \"nomeInsegnamento\": \"Ingegneria del Software\"}]', 101, 2023, 'Confermato');

-- --------------------------------------------------------

--
-- Struttura della tabella `Corsi`
--

CREATE TABLE `Corsi` (
  `Id` int NOT NULL,
  `Nome` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `Durata` tinyint NOT NULL,
  `AnnoAcc` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dump dei dati per la tabella `Corsi`
--

INSERT INTO `Corsi` (`Id`, `Nome`, `Durata`, `AnnoAcc`) VALUES
(101, 'Informatica', 3, 2025),
(105, 'Informatica', 3, 2024);

-- --------------------------------------------------------

--
-- Struttura della tabella `Corsi_Insegnamenti`
--

CREATE TABLE `Corsi_Insegnamenti` (
  `Corso` int NOT NULL,
  `Insegnamento` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dump dei dati per la tabella `Corsi_Insegnamenti`
--

INSERT INTO `Corsi_Insegnamenti` (`Corso`, `Insegnamento`) VALUES
(101, 1),
(101, 2),
(101, 3),
(101, 4),
(101, 5),
(101, 6),
(101, 7),
(101, 8),
(101, 9),
(101, 10),
(101, 11),
(101, 12),
(101, 13),
(101, 14),
(101, 15),
(101, 16),
(101, 17),
(101, 18),
(101, 19),
(101, 20),
(101, 21),
(101, 22),
(101, 23),
(101, 24),
(101, 25),
(101, 26),
(101, 27),
(101, 28),
(101, 29),
(101, 30),
(101, 51),
(101, 52),
(101, 53),
(101, 54),
(101, 55),
(101, 56),
(101, 57),
(101, 58),
(101, 59),
(101, 60),
(101, 61),
(101, 62),
(101, 63),
(101, 64);

-- --------------------------------------------------------

--
-- Struttura della tabella `Insegnamenti`
--

CREATE TABLE `Insegnamenti` (
  `Id` int NOT NULL,
  `Nome` varchar(255) NOT NULL,
  `Anno` int NOT NULL,
  `AnnoAcc` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dump dei dati per la tabella `Insegnamenti`
--

INSERT INTO `Insegnamenti` (`Id`, `Nome`, `Anno`, `AnnoAcc`) VALUES
(1, 'Algoritmi', 1, 2025),
(2, 'Algebra', 1, 2025),
(4, 'Architettura degli elaboratori', 1, 2025),
(5, 'Programmazione A', 1, 2025),
(6, 'Programmazione B', 1, 2025),
(7, 'Database', 2, 2025),
(8, 'Probabilità', 2, 2025),
(9, 'Metodologie di programmazione', 2, 2025),
(10, 'Sistemi Operativi', 2, 2025),
(11, 'Calcolo Numerico', 2, 2025),
(12, 'Laboratorio di Algoritmi', 2, 2025),
(13, 'Ingegneria del Software', 3, 2025),
(14, 'Reti di Calcolatori', 3, 2025),
(15, 'Programmazione parallela e HPC', 3, 2025),
(17, 'Calcolo Numerico', 2, 2023),
(18, 'Algoritmi', 1, 2023),
(19, 'Algebra', 1, 2023),
(20, 'Architettura degli elaboratori', 1, 2023),
(21, 'Programmazione A', 1, 2023),
(22, 'Programmazione B', 1, 2023),
(23, 'Database', 2, 2023),
(24, 'Probabilità', 2, 2023),
(25, 'Metodologie di programmazione', 2, 2023),
(26, 'Sistemi Operativi', 2, 2023),
(27, 'Laboratorio di Algoritmi', 2, 2023),
(28, 'Ingegneria del Software', 3, 2023),
(29, 'Reti di Calcolatori', 3, 2023),
(30, 'Programmazione parallela e HPC', 3, 2023),
(51, 'Algoritmi', 1, 2024),
(52, 'Algebra', 1, 2024),
(53, 'Architettura degli elaboratori', 1, 2024),
(54, 'Programmazione A', 1, 2024),
(55, 'Programmazione B', 1, 2024),
(56, 'Database', 2, 2024),
(57, 'Probabilità', 2, 2024),
(58, 'Metodologie di programmazione', 2, 2024),
(59, 'Sistemi Operativi', 2, 2024),
(60, 'Calcolo Numerico', 2, 2024),
(61, 'Laboratorio di Algoritmi', 2, 2024),
(62, 'Ingegneria del Software', 3, 2024),
(63, 'Reti di Calcolatori', 3, 2024),
(64, 'Programmazione parallela e HPC', 3, 2024);

-- --------------------------------------------------------

--
-- Struttura della tabella `Professori`
--

CREATE TABLE `Professori` (
  `Id` int NOT NULL,
  `Nome` varchar(255) NOT NULL,
  `Cognome` varchar(255) NOT NULL,
  `Corso` int DEFAULT NULL,
  `Ruolo` enum('Professore + Presidente','Professore') CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dump dei dati per la tabella `Professori`
--

INSERT INTO `Professori` (`Id`, `Nome`, `Cognome`, `Corso`, `Ruolo`) VALUES
(1, 'Francesco ', 'Bravi', NULL, 'Professore'),
(2, 'Mario', 'Rossi', 101, 'Professore + Presidente'),
(3, 'GianCarlo', 'Gialli', NULL, 'Professore'),
(4, 'Luigi', 'Verdi', NULL, 'Professore'),
(5, 'Roberto', 'Violi', NULL, 'Professore'),
(6, 'Elena', 'Brambilla', NULL, 'Professore'),
(7, 'Sofia', 'Bergamaschi', NULL, 'Professore'),
(8, 'Chiara', 'Avanzini', NULL, 'Professore');

-- --------------------------------------------------------

--
-- Struttura della tabella `Professori_Appelli`
--

CREATE TABLE `Professori_Appelli` (
  `Professore` int NOT NULL,
  `Appello` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dump dei dati per la tabella `Professori_Appelli`
--

INSERT INTO `Professori_Appelli` (`Professore`, `Appello`) VALUES
(1, 262),
(1, 263),
(1, 264),
(1, 265),
(1, 266),
(1, 267),
(1, 307),
(1, 308),
(1, 332),
(1, 333),
(1, 334),
(1, 335),
(1, 336),
(1, 337),
(1, 361),
(1, 362),
(1, 436),
(1, 437),
(1, 438),
(1, 439),
(1, 440),
(1, 441),
(1, 465),
(1, 466),
(2, 250),
(2, 251),
(2, 252),
(2, 253),
(2, 260),
(2, 261),
(2, 289),
(2, 290),
(2, 291),
(2, 306),
(2, 323),
(2, 324),
(2, 325),
(2, 330),
(2, 349),
(2, 350),
(2, 351),
(2, 426),
(2, 427),
(2, 428),
(2, 429),
(2, 434),
(2, 435),
(2, 453),
(2, 454),
(2, 455),
(2, 464),
(3, 296),
(3, 297),
(3, 298),
(3, 299),
(3, 300),
(3, 301),
(3, 319),
(3, 320),
(3, 354),
(3, 355),
(3, 356),
(3, 357),
(3, 358),
(3, 360),
(3, 372),
(3, 373),
(3, 458),
(3, 459),
(3, 460),
(3, 476),
(3, 477),
(4, 274),
(4, 286),
(4, 287),
(4, 288),
(4, 312),
(4, 313),
(4, 340),
(4, 346),
(4, 347),
(4, 348),
(4, 365),
(4, 366),
(4, 444),
(4, 450),
(4, 451),
(4, 452),
(4, 469),
(4, 470),
(5, 279),
(5, 280),
(5, 281),
(5, 314),
(5, 315),
(5, 316),
(5, 341),
(5, 342),
(5, 343),
(5, 367),
(5, 368),
(5, 369),
(5, 445),
(5, 446),
(5, 447),
(5, 471),
(5, 472),
(5, 473),
(6, 254),
(6, 255),
(6, 256),
(6, 257),
(6, 326),
(6, 327),
(6, 328),
(6, 329),
(6, 430),
(6, 431),
(6, 432),
(6, 433),
(7, 272),
(7, 273),
(7, 283),
(7, 310),
(7, 311),
(7, 338),
(7, 339),
(7, 344),
(7, 345),
(7, 363),
(7, 364),
(7, 442),
(7, 443),
(7, 448),
(7, 449),
(7, 467),
(7, 468),
(8, 293),
(8, 294),
(8, 317),
(8, 318),
(8, 352),
(8, 353),
(8, 370),
(8, 371),
(8, 456),
(8, 457),
(8, 474),
(8, 475);

-- --------------------------------------------------------

--
-- Struttura della tabella `Professori_Insegnamenti`
--

CREATE TABLE `Professori_Insegnamenti` (
  `Professore` int NOT NULL,
  `Insegnamento` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dump dei dati per la tabella `Professori_Insegnamenti`
--

INSERT INTO `Professori_Insegnamenti` (`Professore`, `Insegnamento`) VALUES
(1, 5),
(1, 6),
(1, 21),
(1, 22),
(1, 54),
(1, 55),
(2, 1),
(2, 4),
(2, 12),
(2, 18),
(2, 20),
(2, 27),
(2, 51),
(2, 53),
(2, 61),
(3, 14),
(3, 15),
(3, 29),
(3, 30),
(3, 63),
(3, 64),
(4, 8),
(4, 11),
(4, 17),
(4, 24),
(4, 57),
(4, 60),
(5, 9),
(5, 16),
(5, 25),
(5, 58),
(6, 2),
(6, 3),
(6, 19),
(6, 52),
(7, 7),
(7, 10),
(7, 23),
(7, 26),
(7, 56),
(7, 59),
(8, 13),
(8, 28),
(8, 62);

-- --------------------------------------------------------

--
-- Struttura della tabella `Professori_Sessioni`
--

CREATE TABLE `Professori_Sessioni` (
  `Sessione` int NOT NULL,
  `Professore` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dump dei dati per la tabella `Professori_Sessioni`
--

INSERT INTO `Professori_Sessioni` (`Sessione`, `Professore`) VALUES
(300, 1),
(300, 2),
(300, 3),
(300, 4),
(300, 5),
(300, 6),
(300, 7),
(300, 8),
(301, 1),
(301, 2),
(301, 3),
(301, 4),
(301, 5),
(301, 6),
(301, 7),
(301, 8),
(302, 1),
(302, 2),
(302, 3),
(302, 4),
(302, 5),
(302, 6),
(302, 7),
(302, 8),
(307, 1),
(307, 2),
(307, 3),
(307, 4),
(307, 5),
(307, 6),
(307, 7),
(307, 8),
(308, 1),
(308, 2),
(308, 3),
(308, 4),
(308, 5),
(308, 6),
(308, 7),
(308, 8),
(309, 1),
(309, 2),
(309, 3),
(309, 4),
(309, 5),
(309, 6),
(309, 7),
(309, 8),
(310, 1),
(310, 2),
(310, 3),
(310, 4),
(310, 5),
(310, 6),
(310, 7),
(310, 8),
(311, 1),
(311, 2),
(311, 3),
(311, 4),
(311, 5),
(311, 6),
(311, 7),
(311, 8),
(312, 1),
(312, 2),
(312, 3),
(312, 4),
(312, 5),
(312, 6),
(312, 7),
(312, 8);

-- --------------------------------------------------------

--
-- Struttura della tabella `Proposte`
--

CREATE TABLE `Proposte` (
  `Id` int NOT NULL,
  `DataProposta` datetime DEFAULT NULL,
  `DataOrale` datetime DEFAULT NULL,
  `Appello` int NOT NULL,
  `Professore` int NOT NULL,
  `Preferenza` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dump dei dati per la tabella `Proposte`
--

INSERT INTO `Proposte` (`Id`, `DataProposta`, `DataOrale`, `Appello`, `Professore`, `Preferenza`) VALUES
(3233, NULL, '2025-02-17 13:30:00', 438, 1, 2),
(3234, NULL, '2025-01-10 12:30:00', 438, 1, 3),
(3235, NULL, '2025-01-31 15:30:00', 438, 1, 1),
(3236, '2025-02-26 11:30:00', NULL, 437, 1, 5),
(3237, '2025-02-03 14:30:00', NULL, 436, 1, 5),
(3238, '2025-01-23 09:30:00', NULL, 435, 2, 4),
(3239, '2025-01-27 16:30:00', NULL, 434, 2, 5),
(3240, '2025-02-26 10:30:00', NULL, 460, 3, 3),
(3241, '2025-01-23 09:30:00', NULL, 459, 3, 2),
(3242, '2025-01-28 10:30:00', NULL, 458, 3, 1),
(3243, '2025-01-21 16:30:00', NULL, 444, 4, 5),
(3244, '2025-01-16 15:30:00', NULL, 447, 5, 5),
(3245, '2025-01-22 12:30:00', NULL, 446, 5, 4),
(3246, '2025-01-14 16:30:00', NULL, 445, 5, 4),
(3247, '2025-01-21 11:30:00', NULL, 443, 7, 1),
(3248, '2025-02-11 16:30:00', NULL, 442, 7, 1),
(3249, '2025-01-20 13:30:00', NULL, 457, 8, 1),
(3250, '2025-01-27 11:30:00', NULL, 456, 8, 5),
(3251, '2025-01-27 08:30:00', NULL, 437, 1, 2),
(3252, '2025-02-06 09:30:00', NULL, 436, 1, 5),
(3253, '2025-01-31 14:30:00', NULL, 435, 2, 5),
(3254, '2025-02-18 08:30:00', NULL, 434, 2, 2),
(3255, '2025-02-06 09:30:00', NULL, 460, 3, 4),
(3256, '2025-01-15 12:30:00', NULL, 459, 3, 3),
(3257, '2025-02-24 08:30:00', NULL, 458, 3, 1),
(3258, '2025-02-13 13:30:00', NULL, 444, 4, 2),
(3259, '2025-02-11 10:30:00', NULL, 447, 5, 1),
(3260, '2025-02-20 09:30:00', NULL, 446, 5, 4),
(3261, '2025-01-20 11:30:00', NULL, 445, 5, 5),
(3262, '2025-01-17 10:30:00', NULL, 443, 7, 1),
(3263, '2025-01-29 08:30:00', NULL, 442, 7, 1),
(3264, '2025-01-23 13:30:00', NULL, 457, 8, 2),
(3265, '2025-01-14 14:30:00', NULL, 456, 8, 5),
(3266, '2025-01-13 15:30:00', NULL, 437, 1, 4),
(3267, '2025-02-04 16:30:00', NULL, 436, 1, 2),
(3268, '2025-02-13 10:30:00', NULL, 435, 2, 5),
(3269, '2025-01-16 12:30:00', NULL, 434, 2, 2),
(3270, '2025-02-18 13:30:00', NULL, 460, 3, 2),
(3271, '2025-02-19 14:30:00', NULL, 459, 3, 3),
(3272, '2025-02-05 14:30:00', NULL, 458, 3, 3),
(3273, '2025-01-20 10:30:00', NULL, 444, 4, 3),
(3274, '2025-02-17 12:30:00', NULL, 447, 5, 2),
(3275, '2025-01-22 14:30:00', NULL, 446, 5, 3),
(3276, '2025-02-05 15:30:00', NULL, 445, 5, 2),
(3277, '2025-01-20 08:30:00', NULL, 443, 7, 5),
(3278, '2025-01-21 13:30:00', NULL, 442, 7, 2),
(3279, '2025-02-06 08:30:00', NULL, 457, 8, 1),
(3280, '2025-01-08 13:30:00', NULL, 456, 8, 4),
(3281, '2025-02-04 15:30:00', NULL, 437, 1, 5),
(3282, '2025-01-23 11:30:00', NULL, 436, 1, 4),
(3283, '2025-01-20 10:30:00', NULL, 435, 2, 2),
(3284, '2025-01-28 10:30:00', NULL, 434, 2, 3),
(3285, '2025-02-21 14:30:00', NULL, 460, 3, 1),
(3286, '2025-02-25 13:30:00', NULL, 459, 3, 2),
(3287, '2025-02-10 16:30:00', NULL, 458, 3, 2),
(3288, '2025-02-07 16:30:00', NULL, 444, 4, 1),
(3289, '2025-02-13 14:30:00', NULL, 447, 5, 2),
(3290, '2025-01-29 08:30:00', NULL, 446, 5, 2),
(3291, '2025-02-19 16:30:00', NULL, 445, 5, 3),
(3292, '2025-01-08 11:30:00', NULL, 443, 7, 4),
(3293, '2025-01-08 09:30:00', NULL, 442, 7, 2),
(3294, '2025-01-28 14:30:00', NULL, 457, 8, 5),
(3295, '2025-02-10 16:30:00', NULL, 456, 8, 3),
(3296, '2025-06-16 15:30:00', NULL, 466, 1, 5),
(3297, '2025-07-14 10:30:00', NULL, 465, 1, 2),
(3298, '2025-06-16 13:30:00', NULL, 441, 1, 4),
(3299, '2025-06-18 12:30:00', NULL, 440, 1, 4),
(3300, '2025-08-26 12:30:00', NULL, 439, 1, 3),
(3301, '2025-06-09 08:30:00', NULL, 428, 2, 3),
(3302, '2025-07-29 16:30:00', NULL, 427, 2, 3),
(3303, '2025-07-07 09:30:00', NULL, 426, 2, 3),
(3304, '2025-07-08 11:30:00', NULL, 455, 2, 2),
(3305, '2025-07-08 11:30:00', NULL, 454, 2, 5),
(3306, '2025-07-30 15:30:00', NULL, 453, 2, 2),
(3307, '2025-08-22 16:30:00', NULL, 476, 3, 3),
(3308, '2025-07-07 09:30:00', NULL, 451, 4, 3),
(3309, '2025-07-08 08:30:00', NULL, 450, 4, 3),
(3310, '2025-07-11 16:30:00', NULL, 472, 5, 2),
(3311, '2025-06-10 13:30:00', NULL, 471, 5, 2),
(3312, '2025-08-12 10:30:00', NULL, 432, 6, 4),
(3313, '2025-07-08 09:30:00', NULL, 431, 6, 3),
(3314, '2025-08-13 10:30:00', NULL, 430, 6, 2),
(3315, '2025-08-22 15:30:00', NULL, 468, 7, 4),
(3316, '2025-06-06 09:30:00', NULL, 467, 7, 5),
(3317, '2025-06-10 13:30:00', NULL, 449, 7, 4),
(3318, '2025-08-15 11:30:00', NULL, 448, 7, 4),
(3319, '2025-06-10 09:30:00', NULL, 475, 8, 1),
(3320, '2025-07-31 13:30:00', NULL, 474, 8, 4),
(3327, '2025-06-12 15:30:00', NULL, 466, 1, 2),
(3328, '2025-08-29 16:30:00', NULL, 465, 1, 1),
(3329, '2025-08-15 12:30:00', NULL, 441, 1, 4),
(3331, '2025-08-14 15:30:00', NULL, 439, 1, 5),
(3332, '2025-06-27 11:30:00', NULL, 428, 2, 3),
(3333, '2025-07-09 11:30:00', NULL, 427, 2, 4),
(3334, '2025-07-01 08:30:00', NULL, 426, 2, 2),
(3335, '2025-07-30 09:30:00', NULL, 455, 2, 2),
(3336, '2025-07-21 11:30:00', NULL, 454, 2, 4),
(3337, '2025-08-18 14:30:00', NULL, 453, 2, 2),
(3338, '2025-08-07 08:30:00', NULL, 476, 3, 5),
(3339, '2025-06-20 11:30:00', NULL, 451, 4, 2),
(3340, '2025-07-31 16:30:00', NULL, 450, 4, 3),
(3341, '2025-08-12 11:30:00', NULL, 472, 5, 1),
(3342, '2025-07-17 09:30:00', NULL, 471, 5, 5),
(3343, '2025-07-15 14:30:00', NULL, 432, 6, 2),
(3344, '2025-07-15 16:30:00', NULL, 431, 6, 1),
(3345, '2025-06-16 13:30:00', NULL, 430, 6, 2),
(3346, '2025-08-26 08:30:00', NULL, 468, 7, 1),
(3347, '2025-06-24 15:30:00', NULL, 467, 7, 5),
(3348, '2025-08-28 13:30:00', NULL, 449, 7, 1),
(3349, '2025-08-08 14:30:00', NULL, 448, 7, 4),
(3350, '2025-07-08 13:30:00', NULL, 475, 8, 3),
(3351, '2025-06-23 16:30:00', NULL, 474, 8, 3),
(3358, '2025-08-12 08:30:00', NULL, 466, 1, 1),
(3359, '2025-08-26 09:30:00', NULL, 465, 1, 3),
(3360, '2025-07-30 16:30:00', NULL, 441, 1, 4),
(3361, '2025-08-05 10:30:00', NULL, 440, 1, 2),
(3362, '2025-07-01 10:30:00', NULL, 439, 1, 4),
(3363, '2025-07-09 12:30:00', NULL, 428, 2, 1),
(3364, '2025-08-20 14:30:00', NULL, 427, 2, 2),
(3365, '2025-06-10 10:30:00', NULL, 426, 2, 2),
(3366, '2025-06-10 16:30:00', NULL, 455, 2, 3),
(3367, '2025-07-21 09:30:00', NULL, 454, 2, 5),
(3368, '2025-06-23 14:30:00', NULL, 453, 2, 1),
(3369, '2025-07-01 09:30:00', NULL, 476, 3, 5),
(3370, '2025-08-05 15:30:00', NULL, 451, 4, 4),
(3371, '2025-08-01 15:30:00', NULL, 450, 4, 1),
(3372, '2025-06-17 11:30:00', NULL, 472, 5, 4),
(3373, '2025-07-30 13:30:00', NULL, 471, 5, 2),
(3374, '2025-08-25 16:30:00', NULL, 432, 6, 3),
(3376, '2025-07-31 15:30:00', NULL, 430, 6, 5),
(3377, '2025-08-13 12:30:00', NULL, 468, 7, 1),
(3378, '2025-07-01 08:30:00', NULL, 467, 7, 1),
(3379, '2025-07-15 14:30:00', NULL, 449, 7, 1),
(3380, '2025-06-10 13:30:00', NULL, 448, 7, 1),
(3381, '2025-08-19 14:30:00', NULL, 475, 8, 2),
(3382, '2025-06-16 14:30:00', NULL, 474, 8, 3),
(3389, '2025-08-04 12:30:00', NULL, 466, 1, 2),
(3390, '2025-07-24 12:30:00', NULL, 465, 1, 5),
(3391, '2025-07-15 15:30:00', NULL, 441, 1, 5),
(3392, '2025-07-01 12:30:00', NULL, 440, 1, 5),
(3393, '2025-07-03 09:30:00', NULL, 439, 1, 1),
(3394, '2025-06-30 12:30:00', NULL, 428, 2, 2),
(3395, '2025-07-09 08:30:00', NULL, 427, 2, 1),
(3396, '2025-08-14 12:30:00', NULL, 426, 2, 3),
(3397, '2025-09-01 12:30:00', NULL, 455, 2, 3),
(3398, '2025-07-21 09:30:00', NULL, 454, 2, 1),
(3399, '2025-07-28 08:30:00', NULL, 453, 2, 5),
(3400, '2025-08-04 15:30:00', NULL, 476, 3, 4),
(3401, '2025-07-11 16:30:00', NULL, 451, 4, 5),
(3402, '2025-08-11 10:30:00', NULL, 450, 4, 4),
(3403, '2025-07-21 13:30:00', NULL, 472, 5, 2),
(3404, '2025-07-02 10:30:00', NULL, 471, 5, 3),
(3405, '2025-06-16 10:30:00', NULL, 432, 6, 2),
(3406, '2025-06-20 15:30:00', NULL, 431, 6, 5),
(3407, '2025-06-27 11:30:00', NULL, 430, 6, 3),
(3408, '2025-07-07 10:30:00', NULL, 468, 7, 3),
(3409, '2025-07-03 10:30:00', NULL, 467, 7, 1),
(3410, '2025-08-25 11:30:00', NULL, 449, 7, 1),
(3412, '2025-06-25 08:30:00', NULL, 475, 8, 1),
(3413, '2025-08-11 11:30:00', NULL, 474, 8, 4),
(3422, NULL, '2025-07-18 12:30:00', 469, 4, 5),
(3425, NULL, '2025-07-28 09:30:00', 469, 4, 2),
(3428, NULL, '2025-07-17 08:30:00', 469, 4, 5),
(3430, NULL, '2025-09-19 08:30:00', 470, 4, 5),
(3433, NULL, '2025-09-04 09:30:00', 470, 4, 5),
(3436, NULL, '2025-09-15 11:30:00', 470, 4, 5),
(3439, NULL, '2025-09-19 14:30:00', 470, 4, 5),
(3441, '2025-09-22 13:30:00', NULL, 429, 2, 5),
(3442, '2025-09-15 08:30:00', NULL, 464, 2, 2),
(3443, '2025-09-16 11:30:00', NULL, 477, 3, 2),
(3444, '2025-09-25 13:30:00', NULL, 452, 4, 3),
(3445, '2025-09-24 15:30:00', NULL, 473, 5, 3),
(3446, '2025-09-18 12:30:00', NULL, 433, 6, 1),
(3448, '2025-09-22 09:30:00', NULL, 429, 2, 4),
(3449, '2025-09-18 09:30:00', NULL, 464, 2, 5),
(3450, '2025-09-23 11:30:00', NULL, 477, 3, 1),
(3451, '2025-09-15 10:30:00', NULL, 452, 4, 5),
(3452, '2025-09-08 12:30:00', NULL, 473, 5, 1),
(3453, '2025-09-26 12:30:00', NULL, 433, 6, 1),
(3455, '2025-09-30 15:30:00', NULL, 429, 2, 3),
(3456, '2025-09-29 08:30:00', NULL, 464, 2, 5),
(3457, '2025-09-18 12:30:00', NULL, 477, 3, 3),
(3458, '2025-09-18 13:30:00', NULL, 452, 4, 4),
(3459, '2025-09-08 10:30:00', NULL, 473, 5, 1),
(3460, '2025-10-01 12:30:00', NULL, 433, 6, 2),
(3462, '2025-09-08 13:30:00', NULL, 429, 2, 3),
(3463, '2025-09-25 13:30:00', NULL, 464, 2, 4),
(3464, '2025-09-18 09:30:00', NULL, 477, 3, 1),
(3465, '2025-09-02 10:30:00', NULL, 452, 4, 4),
(3466, '2025-09-11 15:30:00', NULL, 473, 5, 4),
(3467, '2025-09-15 08:30:00', NULL, 433, 6, 1),
(3469, '2025-09-08 08:30:00', NULL, 429, 2, 1),
(3470, '2025-09-17 15:30:00', NULL, 464, 2, 4),
(3471, '2025-09-22 10:30:00', NULL, 477, 3, 3),
(3472, '2025-09-23 13:30:00', NULL, 452, 4, 1),
(3473, '2025-09-30 12:30:00', NULL, 473, 5, 4),
(3474, '2025-09-12 12:30:00', NULL, 433, 6, 1),
(3480, NULL, '2027-11-13 09:30:00', 479, 3, 5),
(3481, NULL, '2028-08-11 14:30:00', 479, 3, 1),
(3482, NULL, '2027-03-23 08:30:00', 479, 3, 4),
(3483, NULL, '2025-08-05 10:30:00', 479, 3, 4),
(3484, NULL, '2025-11-13 09:30:00', 478, 3, 5),
(3485, NULL, '2025-07-15 15:30:00', 478, 3, 1),
(3486, NULL, '2028-02-04 13:30:00', 478, 3, 5),
(3487, NULL, '2027-12-07 13:30:00', 480, 3, 2),
(3488, NULL, '2027-08-03 10:30:00', 480, 3, 3),
(3489, NULL, '2025-10-01 11:30:00', 480, 3, 1),
(3490, NULL, '2027-10-31 09:30:00', 480, 3, 3),
(3491, '2025-07-28 16:30:00', NULL, 481, 2, 1),
(3492, '2025-06-06 12:30:00', NULL, 481, 2, 3),
(3493, '2025-07-28 13:30:00', NULL, 481, 2, 2),
(3494, '2025-06-10 11:30:00', NULL, 481, 2, 5),
(3495, '2025-07-07 09:30:00', NULL, 482, 2, 2),
(3496, '2025-08-26 14:30:00', NULL, 482, 2, 3),
(3497, '2025-08-12 16:30:00', NULL, 482, 2, 1),
(3498, '2025-06-06 13:30:00', NULL, 482, 2, 1),
(3499, '2025-09-01 09:30:00', NULL, 482, 2, 3),
(3500, '2025-08-19 08:30:00', NULL, 483, 2, 3),
(3501, '2025-06-13 08:30:00', NULL, 483, 2, 2),
(3502, '2025-08-28 14:30:00', NULL, 483, 2, 3),
(3503, '2025-07-14 13:30:00', NULL, 483, 2, 4),
(3504, '2025-09-09 08:30:00', NULL, 484, 2, 3),
(3505, '2025-09-22 12:30:00', NULL, 484, 2, 5),
(3506, '2025-09-25 08:30:00', NULL, 484, 2, 3),
(3507, '2025-09-16 15:30:00', NULL, 484, 2, 3),
(3508, '2025-09-15 08:30:00', NULL, 484, 2, 3),
(3509, '2024-02-27 15:30:00', NULL, 333, 1, 5),
(3510, '2024-02-05 14:30:00', NULL, 332, 1, 1),
(3511, '2024-02-06 12:30:00', NULL, 330, 2, 4),
(3512, '2024-02-08 09:30:00', NULL, 356, 3, 1),
(3513, '2024-01-10 11:30:00', NULL, 355, 3, 4),
(3514, '2024-02-14 09:30:00', NULL, 354, 3, 2),
(3515, '2024-01-22 16:30:00', NULL, 340, 4, 3),
(3516, '2024-01-09 09:30:00', NULL, 343, 5, 3),
(3517, '2024-01-15 09:30:00', NULL, 342, 5, 3),
(3518, '2024-02-12 10:30:00', NULL, 341, 5, 1),
(3519, '2024-01-23 16:30:00', NULL, 339, 7, 2),
(3520, '2024-01-18 14:30:00', NULL, 338, 7, 3),
(3521, '2024-02-08 08:30:00', NULL, 353, 8, 4),
(3522, '2024-02-20 16:30:00', NULL, 352, 8, 1),
(3524, '2024-08-13 13:30:00', NULL, 362, 1, 3),
(3525, '2024-07-30 08:30:00', NULL, 361, 1, 5),
(3526, '2024-08-22 14:30:00', NULL, 337, 1, 4),
(3527, '2024-07-25 11:30:00', NULL, 336, 1, 5),
(3528, '2024-08-15 12:30:00', NULL, 335, 1, 2),
(3529, '2024-07-16 12:30:00', NULL, 324, 2, 1),
(3530, '2024-06-28 15:30:00', NULL, 323, 2, 5),
(3531, '2024-08-19 13:30:00', NULL, 351, 2, 3),
(3532, '2024-08-15 14:30:00', NULL, 350, 2, 4),
(3533, '2024-06-10 16:30:00', NULL, 349, 2, 1),
(3534, '2024-06-12 12:30:00', NULL, 372, 3, 2),
(3535, '2024-06-17 13:30:00', NULL, 347, 4, 5),
(3537, '2024-07-08 11:30:00', NULL, 368, 5, 4),
(3538, '2024-07-23 11:30:00', NULL, 367, 5, 3),
(3539, '2024-08-14 14:30:00', NULL, 328, 6, 4),
(3540, '2024-08-12 10:30:00', NULL, 327, 6, 1),
(3541, '2024-08-01 10:30:00', NULL, 326, 6, 2),
(3542, '2024-07-22 12:30:00', NULL, 364, 7, 4),
(3543, '2024-07-03 12:30:00', NULL, 363, 7, 2),
(3544, '2024-06-28 11:30:00', NULL, 345, 7, 3),
(3545, '2024-06-19 10:30:00', NULL, 344, 7, 1),
(3546, '2024-07-23 10:30:00', NULL, 371, 8, 4),
(3547, '2024-08-20 13:30:00', NULL, 370, 8, 2),
(3555, '2024-09-25 10:30:00', NULL, 325, 2, 4),
(3556, '2024-09-27 14:30:00', NULL, 373, 3, 3),
(3557, '2024-09-12 11:30:00', NULL, 360, 3, 4),
(3558, '2024-09-13 08:30:00', NULL, 348, 4, 5),
(3559, '2024-09-11 08:30:00', NULL, 369, 5, 5),
(3560, '2024-09-26 10:30:00', NULL, 329, 6, 2),
(3562, NULL, '2024-09-10 15:30:00', 366, 4, 4),
(3563, NULL, '2024-09-09 14:30:00', 366, 4, 1),
(3564, NULL, '2024-09-17 16:30:00', 366, 4, 3),
(3565, NULL, '2024-07-24 11:30:00', 358, 3, 1),
(3566, NULL, '2024-06-25 09:30:00', 357, 3, 3),
(3567, NULL, '2024-06-18 14:30:00', 365, 4, 1),
(3568, NULL, '2024-06-26 10:30:00', 358, 3, 4),
(3569, NULL, '2024-07-09 10:30:00', 357, 3, 1),
(3570, NULL, '2024-07-01 12:30:00', 365, 4, 2),
(3571, NULL, '2024-08-02 14:30:00', 358, 3, 2),
(3572, NULL, '2024-08-20 15:30:00', 357, 3, 2),
(3573, NULL, '2024-08-06 11:30:00', 365, 4, 4),
(3574, NULL, '2024-02-07 09:30:00', 334, 1, 5),
(3575, NULL, '2024-02-02 13:30:00', 334, 1, 3),
(3576, NULL, '2024-01-17 14:30:00', 334, 1, 3),
(3577, '2024-02-14 09:30:00', NULL, 333, 1, 4),
(3578, '2024-01-31 08:30:00', NULL, 332, 1, 1),
(3579, '2024-01-23 14:30:00', NULL, 330, 2, 1),
(3580, '2024-02-07 11:30:00', NULL, 356, 3, 4),
(3581, '2024-02-19 13:30:00', NULL, 355, 3, 4),
(3582, '2024-02-07 08:30:00', NULL, 354, 3, 4),
(3583, '2024-01-22 13:30:00', NULL, 340, 4, 4),
(3584, '2024-01-26 14:30:00', NULL, 343, 5, 5),
(3585, '2024-02-06 14:30:00', NULL, 342, 5, 5),
(3586, '2024-02-23 12:30:00', NULL, 341, 5, 5),
(3587, '2024-01-29 09:30:00', NULL, 339, 7, 3),
(3588, '2024-01-28 13:30:00', NULL, 338, 7, 4),
(3589, '2024-02-14 11:30:00', NULL, 353, 8, 5),
(3590, '2024-01-09 09:30:00', NULL, 352, 8, 3),
(3592, '2024-02-16 13:30:00', NULL, 333, 1, 4),
(3593, '2024-01-11 11:30:00', NULL, 332, 1, 2),
(3594, '2024-02-12 10:30:00', NULL, 330, 2, 1),
(3595, '2024-02-13 16:30:00', NULL, 356, 3, 5),
(3596, '2024-02-27 10:30:00', NULL, 355, 3, 4),
(3597, '2024-01-09 12:30:00', NULL, 354, 3, 4),
(3598, '2024-02-05 13:30:00', NULL, 340, 4, 3),
(3599, '2024-02-20 12:30:00', NULL, 343, 5, 5),
(3600, '2024-02-14 14:30:00', NULL, 342, 5, 1),
(3601, '2024-01-22 16:30:00', NULL, 341, 5, 1),
(3602, '2024-01-22 13:30:00', NULL, 339, 7, 3),
(3603, '2024-01-26 08:30:00', NULL, 338, 7, 3),
(3604, '2024-01-24 12:30:00', NULL, 353, 8, 1),
(3605, '2024-02-22 12:30:00', NULL, 352, 8, 5),
(3607, '2024-02-27 15:30:00', NULL, 333, 1, 4),
(3608, '2024-01-16 13:30:00', NULL, 332, 1, 1),
(3609, '2024-02-14 13:30:00', NULL, 330, 2, 3),
(3610, '2024-01-25 08:30:00', NULL, 356, 3, 2),
(3611, '2024-01-22 13:30:00', NULL, 355, 3, 4),
(3612, '2024-01-30 15:30:00', NULL, 354, 3, 2),
(3613, '2024-02-27 09:30:00', NULL, 340, 4, 5),
(3614, '2024-01-15 13:30:00', NULL, 343, 5, 4),
(3615, '2024-02-12 13:30:00', NULL, 342, 5, 3),
(3616, '2024-01-25 09:30:00', NULL, 341, 5, 2),
(3617, '2024-02-14 14:30:00', NULL, 339, 7, 4),
(3618, '2024-02-27 12:30:00', NULL, 338, 7, 5),
(3619, '2024-01-09 08:30:00', NULL, 353, 8, 1),
(3620, '2024-01-22 16:30:00', NULL, 352, 8, 2),
(3622, '2024-08-16 12:30:00', NULL, 362, 1, 1),
(3623, '2024-06-06 14:30:00', NULL, 361, 1, 4),
(3624, '2024-08-06 16:30:00', NULL, 337, 1, 2),
(3625, '2024-07-17 12:30:00', NULL, 336, 1, 3),
(3626, '2024-08-08 14:30:00', NULL, 335, 1, 3),
(3627, '2024-08-12 10:30:00', NULL, 324, 2, 4),
(3628, '2024-06-19 16:30:00', NULL, 323, 2, 4),
(3629, '2024-08-19 08:30:00', NULL, 351, 2, 2),
(3630, '2024-07-30 12:30:00', NULL, 350, 2, 3),
(3631, '2024-07-22 11:30:00', NULL, 349, 2, 2),
(3632, '2024-07-19 11:30:00', NULL, 372, 3, 5),
(3633, '2024-08-01 12:30:00', NULL, 347, 4, 5),
(3634, '2024-06-11 14:30:00', NULL, 346, 4, 5),
(3635, '2024-07-03 08:30:00', NULL, 368, 5, 5),
(3636, '2024-07-15 08:30:00', NULL, 367, 5, 4),
(3637, '2024-08-21 11:30:00', NULL, 328, 6, 3),
(3638, '2024-08-09 11:30:00', NULL, 327, 6, 2),
(3639, '2024-06-26 14:30:00', NULL, 326, 6, 2),
(3641, '2024-08-13 14:30:00', NULL, 363, 7, 1),
(3642, '2024-07-25 11:30:00', NULL, 345, 7, 2),
(3643, '2024-08-05 15:30:00', NULL, 344, 7, 3),
(3644, '2024-08-05 09:30:00', NULL, 371, 8, 4),
(3645, '2024-08-26 16:30:00', NULL, 370, 8, 2),
(3653, '2024-08-09 11:30:00', NULL, 362, 1, 1),
(3654, '2024-08-28 09:30:00', NULL, 361, 1, 4),
(3655, '2024-07-29 14:30:00', NULL, 337, 1, 1),
(3656, '2024-06-20 16:30:00', NULL, 336, 1, 5),
(3657, '2024-07-26 13:30:00', NULL, 335, 1, 3),
(3658, '2024-07-30 10:30:00', NULL, 324, 2, 4),
(3659, '2024-07-04 13:30:00', NULL, 323, 2, 4),
(3660, '2024-08-20 09:30:00', NULL, 351, 2, 1),
(3661, '2024-08-06 16:30:00', NULL, 350, 2, 2),
(3662, '2024-08-05 10:30:00', NULL, 349, 2, 3),
(3663, '2024-08-27 10:30:00', NULL, 372, 3, 3),
(3664, '2024-08-26 16:30:00', NULL, 347, 4, 1),
(3665, '2024-07-05 15:30:00', NULL, 346, 4, 3),
(3666, '2024-08-21 09:30:00', NULL, 368, 5, 5),
(3667, '2024-07-01 10:30:00', NULL, 367, 5, 1),
(3668, '2024-07-08 09:30:00', NULL, 328, 6, 4),
(3669, '2024-07-23 16:30:00', NULL, 327, 6, 3),
(3670, '2024-08-05 09:30:00', NULL, 326, 6, 1),
(3671, '2024-06-13 09:30:00', NULL, 364, 7, 2),
(3672, '2024-07-26 09:30:00', NULL, 363, 7, 5),
(3673, '2024-07-01 09:30:00', NULL, 345, 7, 1),
(3674, '2024-07-09 13:30:00', NULL, 344, 7, 4),
(3675, '2024-06-24 10:30:00', NULL, 371, 8, 5),
(3676, '2024-07-09 12:30:00', NULL, 370, 8, 5),
(3684, '2024-07-22 13:30:00', NULL, 362, 1, 1),
(3685, '2024-06-07 13:30:00', NULL, 361, 1, 4),
(3686, '2024-07-16 11:30:00', NULL, 337, 1, 2),
(3687, '2024-08-16 15:30:00', NULL, 336, 1, 3),
(3688, '2024-07-22 11:30:00', NULL, 335, 1, 3),
(3689, '2024-08-19 09:30:00', NULL, 324, 2, 4),
(3690, '2024-06-21 15:30:00', NULL, 323, 2, 4),
(3691, '2024-08-12 13:30:00', NULL, 351, 2, 5),
(3692, '2024-07-01 13:30:00', NULL, 350, 2, 4),
(3693, '2024-06-25 09:30:00', NULL, 349, 2, 2),
(3694, '2024-07-10 15:30:00', NULL, 372, 3, 3),
(3695, '2024-08-14 14:30:00', NULL, 347, 4, 5),
(3696, '2024-08-13 08:30:00', NULL, 346, 4, 3),
(3697, '2024-08-20 10:30:00', NULL, 368, 5, 1),
(3698, '2024-07-23 08:30:00', NULL, 367, 5, 3),
(3699, '2024-06-12 12:30:00', NULL, 328, 6, 4),
(3700, '2024-08-06 10:30:00', NULL, 327, 6, 1),
(3701, '2024-07-19 15:30:00', NULL, 326, 6, 1),
(3702, '2024-07-11 09:30:00', NULL, 364, 7, 3),
(3703, '2024-06-21 13:30:00', NULL, 363, 7, 3),
(3704, '2024-08-08 11:30:00', NULL, 345, 7, 2),
(3705, '2024-07-17 16:30:00', NULL, 344, 7, 2),
(3706, '2024-07-18 14:30:00', NULL, 371, 8, 2),
(3707, '2024-08-27 13:30:00', NULL, 370, 8, 5),
(3715, '2024-09-17 09:30:00', NULL, 325, 2, 5),
(3716, '2024-09-04 15:30:00', NULL, 373, 3, 4),
(3717, '2024-09-02 12:30:00', NULL, 360, 3, 2),
(3718, '2024-09-27 11:30:00', NULL, 348, 4, 5),
(3719, '2024-09-03 08:30:00', NULL, 369, 5, 2),
(3720, '2024-09-05 12:30:00', NULL, 329, 6, 1),
(3722, '2024-09-03 08:30:00', NULL, 325, 2, 2),
(3723, '2024-09-16 16:30:00', NULL, 373, 3, 4),
(3724, '2024-09-10 14:30:00', NULL, 360, 3, 5),
(3725, '2024-09-03 12:30:00', NULL, 348, 4, 2),
(3726, '2024-09-05 13:30:00', NULL, 369, 5, 5),
(3727, '2024-09-12 12:30:00', NULL, 329, 6, 1),
(3729, '2024-09-17 14:30:00', NULL, 325, 2, 3),
(3730, '2024-09-09 15:30:00', NULL, 373, 3, 3),
(3731, '2024-09-17 10:30:00', NULL, 360, 3, 3),
(3732, '2024-09-23 16:30:00', NULL, 348, 4, 1),
(3733, '2024-09-10 15:30:00', NULL, 369, 5, 2),
(3734, '2024-09-19 11:30:00', NULL, 329, 6, 2),
(3741, '2026-01-20 12:30:00', NULL, 298, 3, 1),
(3742, '2026-02-03 10:30:00', NULL, 274, 4, 2),
(3743, '2026-01-27 15:30:00', NULL, 272, 7, 5),
(3744, '2026-01-26 09:30:00', NULL, 298, 3, 5),
(3745, '2026-01-19 11:30:00', NULL, 274, 4, 3),
(3746, '2026-02-17 12:30:00', NULL, 272, 7, 2),
(3747, '2026-01-30 12:30:00', NULL, 298, 3, 3),
(3748, '2026-01-23 16:30:00', NULL, 274, 4, 5),
(3749, '2026-02-27 10:30:00', NULL, 272, 7, 1),
(3750, '2026-01-12 13:30:00', NULL, 298, 3, 3),
(3751, '2026-02-09 16:30:00', NULL, 274, 4, 3),
(3752, '2026-01-20 15:30:00', NULL, 272, 7, 5),
(3753, '2026-01-15 00:00:00', '2026-02-02 00:00:00', 263, 1, 1),
(3754, '2026-02-05 00:00:00', '2026-02-17 00:00:00', 262, 1, 1),
(3755, '2026-01-21 00:00:00', '2026-01-12 00:00:00', 261, 2, 3),
(3756, '2026-01-15 00:00:00', '2026-01-26 00:00:00', 260, 2, 2),
(3757, '2026-01-08 15:30:00', '2026-02-20 16:30:00', 297, 3, 2),
(3758, '2026-01-30 14:30:00', '2026-02-09 13:30:00', 296, 3, 5),
(3759, '2026-01-27 08:30:00', '2026-01-13 12:30:00', 281, 5, 3),
(3760, '2026-02-03 10:30:00', '2026-02-24 15:30:00', 280, 5, 5),
(3761, '2026-02-12 09:30:00', '2026-02-23 11:30:00', 279, 5, 2),
(3762, '2026-02-23 16:30:00', '2026-02-03 11:30:00', 273, 7, 5),
(3763, '2026-02-03 11:30:00', '2026-01-22 14:30:00', 294, 8, 5),
(3764, '2026-01-22 08:30:00', '2026-02-27 11:30:00', 293, 8, 1),
(3768, '2026-02-18 00:00:00', '2026-02-25 00:00:00', 263, 1, 2),
(3769, '2026-02-02 00:00:00', '2026-02-03 00:00:00', 262, 1, 2),
(3770, '2026-02-17 00:00:00', '2026-01-14 00:00:00', 261, 2, 2),
(3771, '2026-01-14 00:00:00', '2026-02-17 00:00:00', 260, 2, 3),
(3772, '2026-01-23 10:30:00', '2026-02-26 11:30:00', 297, 3, 5),
(3773, '2026-01-29 08:30:00', '2026-02-06 10:30:00', 296, 3, 4),
(3774, '2026-01-28 10:30:00', '2026-01-19 10:30:00', 281, 5, 4),
(3775, '2026-01-07 11:30:00', '2026-02-23 11:30:00', 280, 5, 3),
(3776, '2026-02-23 16:30:00', '2026-02-16 16:30:00', 279, 5, 2),
(3777, '2026-01-16 14:30:00', '2026-02-25 15:30:00', 273, 7, 2),
(3778, '2026-02-02 13:30:00', '2026-02-04 09:30:00', 294, 8, 2),
(3779, '2026-02-18 14:30:00', '2026-01-20 09:30:00', 293, 8, 5),
(3783, '2026-01-29 00:00:00', '2026-01-29 00:00:00', 263, 1, 5),
(3784, '2026-01-12 00:00:00', '2026-02-13 00:00:00', 262, 1, 3),
(3785, '2026-02-26 00:00:00', '2026-02-03 00:00:00', 261, 2, 4),
(3786, '2026-01-19 00:00:00', '2026-02-23 00:00:00', 260, 2, 5),
(3787, '2026-01-19 09:30:00', '2026-02-16 14:30:00', 297, 3, 1),
(3788, '2026-01-19 11:30:00', '2026-02-23 16:30:00', 296, 3, 5),
(3789, '2026-02-09 12:30:00', '2026-01-27 14:30:00', 281, 5, 1),
(3790, '2026-02-09 11:30:00', '2026-02-16 12:30:00', 280, 5, 4),
(3791, '2026-02-10 13:30:00', '2026-02-20 13:30:00', 279, 5, 2),
(3792, '2026-01-19 13:30:00', '2026-01-12 13:30:00', 273, 7, 5),
(3793, '2026-02-23 09:30:00', '2026-02-20 10:30:00', 294, 8, 4),
(3794, '2026-02-18 16:30:00', '2026-01-13 11:30:00', 293, 8, 5),
(3798, '2026-01-30 00:00:00', '2026-02-13 00:00:00', 263, 1, 2),
(3799, '2026-01-21 00:00:00', '2026-02-03 00:00:00', 262, 1, 4),
(3800, '2026-02-23 00:00:00', '2026-01-26 00:00:00', 261, 2, 2),
(3801, '2026-02-24 00:00:00', '2026-02-27 00:00:00', 260, 2, 2),
(3802, '2026-02-13 12:30:00', '2026-02-16 13:30:00', 297, 3, 4),
(3803, '2026-01-19 09:30:00', '2026-01-12 10:30:00', 296, 3, 3),
(3804, '2026-02-12 12:30:00', '2026-02-16 12:30:00', 281, 5, 5),
(3805, '2026-02-11 16:30:00', '2026-01-08 11:30:00', 280, 5, 1),
(3806, '2026-01-26 08:30:00', '2026-01-27 15:30:00', 279, 5, 5),
(3807, '2026-02-05 12:30:00', '2026-02-27 15:30:00', 273, 7, 2),
(3808, '2026-01-14 12:30:00', '2026-01-13 15:30:00', 294, 8, 1),
(3809, '2026-02-17 08:30:00', '2026-02-26 11:30:00', 293, 8, 3),
(3816, NULL, '2026-06-08 13:30:00', 300, 3, 4),
(3817, NULL, '2026-07-13 16:30:00', 299, 3, 5),
(3818, NULL, '2026-07-22 14:30:00', 312, 4, 5),
(3819, NULL, '2026-06-29 14:30:00', 300, 3, 2),
(3820, NULL, '2026-07-30 11:30:00', 299, 3, 2),
(3821, NULL, '2026-07-22 16:30:00', 312, 4, 5),
(3824, NULL, '2026-08-03 11:30:00', 312, 4, 3),
(3825, '2026-08-07 12:30:00', '2026-08-06 08:30:00', 308, 1, 3),
(3826, '2026-08-24 12:30:00', '2026-07-10 16:30:00', 307, 1, 2),
(3827, '2026-08-17 15:30:00', '2026-07-17 14:30:00', 267, 1, 5),
(3828, '2026-07-08 13:30:00', '2026-07-08 15:30:00', 266, 1, 5),
(3829, '2026-06-29 14:30:00', '2026-08-17 16:30:00', 265, 1, 2),
(3830, '2026-08-18 16:30:00', '2026-07-08 10:30:00', 290, 2, 2),
(3831, '2026-08-13 11:30:00', '2026-08-14 11:30:00', 289, 2, 4),
(3832, '2026-08-24 09:30:00', '2026-07-21 11:30:00', 319, 3, 5),
(3833, '2026-08-04 15:30:00', '2026-08-14 13:30:00', 315, 5, 1),
(3834, '2026-08-13 13:30:00', '2026-08-20 15:30:00', 314, 5, 5),
(3835, '2026-06-22 11:30:00', '2026-06-12 12:30:00', 283, 7, 5),
(3836, '2026-08-18 09:30:00', '2026-08-05 08:30:00', 318, 8, 1),
(3837, '2026-08-31 15:30:00', '2026-08-25 13:30:00', 317, 8, 4),
(3840, '2026-08-25 11:30:00', '2026-06-24 16:30:00', 308, 1, 2),
(3841, '2026-06-08 10:30:00', '2026-06-09 15:30:00', 307, 1, 1),
(3842, '2026-08-11 13:30:00', '2026-07-07 11:30:00', 267, 1, 3),
(3843, '2026-08-28 09:30:00', '2026-07-30 10:30:00', 266, 1, 2),
(3844, '2026-07-07 16:30:00', '2026-07-07 12:30:00', 265, 1, 5),
(3845, '2026-07-27 09:30:00', '2026-06-18 14:30:00', 290, 2, 5),
(3846, '2026-07-17 16:30:00', '2026-07-20 08:30:00', 289, 2, 1),
(3847, '2026-07-23 09:30:00', '2026-08-07 08:30:00', 319, 3, 5),
(3848, '2026-08-14 16:30:00', '2026-06-09 08:30:00', 315, 5, 4),
(3849, '2026-08-17 09:30:00', '2026-08-10 10:30:00', 314, 5, 2),
(3850, '2026-08-25 10:30:00', '2026-08-21 09:30:00', 283, 7, 4),
(3851, '2026-08-25 14:30:00', '2026-07-21 09:30:00', 318, 8, 5),
(3852, '2026-07-17 15:30:00', '2026-07-17 08:30:00', 317, 8, 3),
(3855, '2026-06-30 08:30:00', '2026-07-21 14:30:00', 308, 1, 5),
(3856, '2026-07-23 16:30:00', '2026-06-30 11:30:00', 307, 1, 4),
(3857, '2026-07-20 11:30:00', '2026-07-29 16:30:00', 267, 1, 3),
(3858, '2026-08-25 10:30:00', '2026-08-24 14:30:00', 266, 1, 4),
(3859, '2026-06-23 16:30:00', '2026-07-22 12:30:00', 265, 1, 1),
(3860, '2026-07-07 16:30:00', '2026-06-16 10:30:00', 290, 2, 3),
(3861, '2026-07-29 16:30:00', '2026-07-03 16:30:00', 289, 2, 4),
(3862, '2026-07-28 08:30:00', '2026-08-18 09:30:00', 319, 3, 2),
(3863, '2026-07-13 08:30:00', '2026-08-24 14:30:00', 315, 5, 2),
(3864, '2026-08-11 12:30:00', '2026-08-28 11:30:00', 314, 5, 3),
(3865, '2026-08-04 09:30:00', '2026-08-21 14:30:00', 283, 7, 2),
(3866, '2026-06-19 11:30:00', '2026-08-04 12:30:00', 318, 8, 1),
(3867, '2026-08-26 10:30:00', '2026-08-06 11:30:00', 317, 8, 4),
(3870, '2026-08-17 09:30:00', '2026-08-17 12:30:00', 308, 1, 4),
(3871, '2026-08-11 08:30:00', '2026-08-18 11:30:00', 307, 1, 5),
(3872, '2026-06-12 15:30:00', '2026-07-31 09:30:00', 267, 1, 5),
(3873, '2026-06-08 09:30:00', '2026-06-09 13:30:00', 266, 1, 2),
(3874, '2026-08-24 11:30:00', '2026-08-24 14:30:00', 265, 1, 5),
(3875, '2026-07-01 12:30:00', '2026-06-15 16:30:00', 290, 2, 3),
(3876, '2026-07-15 09:30:00', '2026-08-04 09:30:00', 289, 2, 5),
(3877, '2026-08-18 10:30:00', '2026-07-07 10:30:00', 319, 3, 1),
(3878, '2026-08-18 08:30:00', '2026-07-30 16:30:00', 315, 5, 4),
(3879, '2026-07-27 12:30:00', '2026-08-11 13:30:00', 314, 5, 1),
(3880, '2026-07-21 09:30:00', '2026-06-09 11:30:00', 283, 7, 4),
(3881, '2026-07-06 12:30:00', '2026-08-04 09:30:00', 318, 8, 2),
(3882, '2026-07-07 09:30:00', '2026-08-24 13:30:00', 317, 8, 3),
(3885, '2026-06-11 08:30:00', NULL, 252, 2, 1),
(3886, '2026-07-21 16:30:00', NULL, 251, 2, 2),
(3887, '2026-07-27 11:30:00', NULL, 250, 2, 1),
(3888, '2026-06-26 08:30:00', NULL, 291, 2, 4),
(3889, '2026-07-10 08:30:00', NULL, 287, 4, 1),
(3890, '2026-07-13 09:30:00', NULL, 286, 4, 4),
(3891, '2026-06-29 15:30:00', NULL, 256, 6, 2),
(3892, '2026-07-23 14:30:00', NULL, 255, 6, 5),
(3893, '2026-06-08 09:30:00', NULL, 254, 6, 2),
(3894, '2026-06-11 13:30:00', NULL, 311, 7, 4),
(3895, '2026-06-24 13:30:00', NULL, 310, 7, 1),
(3900, '2026-06-29 08:30:00', NULL, 252, 2, 1),
(3901, '2026-07-13 14:30:00', NULL, 251, 2, 1),
(3902, '2026-08-19 10:30:00', NULL, 250, 2, 2),
(3903, '2026-07-28 10:30:00', NULL, 291, 2, 2),
(3904, '2026-08-03 11:30:00', NULL, 287, 4, 2),
(3905, '2026-06-08 11:30:00', NULL, 286, 4, 5),
(3906, '2026-07-28 12:30:00', NULL, 256, 6, 2),
(3907, '2026-07-06 10:30:00', NULL, 255, 6, 1),
(3908, '2026-06-17 08:30:00', NULL, 254, 6, 3),
(3909, '2026-07-20 12:30:00', NULL, 311, 7, 4),
(3910, '2026-06-15 10:30:00', NULL, 310, 7, 3),
(3915, '2026-08-24 15:30:00', NULL, 252, 2, 4),
(3916, '2026-08-10 10:30:00', NULL, 251, 2, 4),
(3917, '2026-08-18 16:30:00', NULL, 250, 2, 2),
(3918, '2026-06-29 08:30:00', NULL, 291, 2, 1),
(3919, '2026-06-24 12:30:00', NULL, 287, 4, 3),
(3920, '2026-08-10 08:30:00', NULL, 286, 4, 2),
(3921, '2026-07-23 15:30:00', NULL, 256, 6, 4),
(3922, '2026-08-04 15:30:00', NULL, 255, 6, 3),
(3923, '2026-06-19 15:30:00', NULL, 254, 6, 3),
(3924, '2026-08-10 15:30:00', NULL, 311, 7, 2),
(3925, '2026-07-30 12:30:00', NULL, 310, 7, 1),
(3930, '2026-09-29 15:30:00', NULL, 320, 3, 3),
(3931, '2026-09-08 15:30:00', NULL, 320, 3, 4),
(3932, '2026-09-30 12:30:00', NULL, 320, 3, 3),
(3933, NULL, '2026-09-15 12:30:00', 301, 3, 5),
(3934, NULL, '2026-09-16 16:30:00', 313, 4, 4),
(3937, NULL, '2026-09-22 10:30:00', 313, 4, 4),
(3940, NULL, '2026-09-21 16:30:00', 313, 4, 1),
(3943, NULL, '2026-09-24 15:30:00', 313, 4, 3),
(3945, '2026-09-08 08:30:00', '2026-09-14 09:30:00', 253, 2, 3),
(3946, '2026-09-28 14:30:00', '2026-09-08 13:30:00', 306, 2, 2),
(3947, '2026-09-22 12:30:00', '2026-09-25 09:30:00', 288, 4, 5),
(3948, '2026-09-29 11:30:00', '2026-09-28 11:30:00', 316, 5, 3),
(3949, '2026-09-08 09:30:00', '2026-09-16 08:30:00', 257, 6, 5),
(3952, '2026-09-07 16:30:00', '2026-09-07 09:30:00', 253, 2, 3),
(3953, '2026-09-18 10:30:00', '2026-09-21 15:30:00', 306, 2, 2),
(3954, '2026-09-23 11:30:00', '2026-09-28 13:30:00', 288, 4, 5),
(3955, '2026-09-08 10:30:00', '2026-09-04 14:30:00', 316, 5, 5),
(3956, '2026-09-15 16:30:00', '2026-09-18 12:30:00', 257, 6, 3),
(3959, '2026-09-25 08:30:00', '2026-09-04 12:30:00', 253, 2, 1),
(3960, '2026-09-14 13:30:00', '2026-09-25 15:30:00', 306, 2, 4),
(3961, '2026-09-01 14:30:00', '2026-09-02 13:30:00', 288, 4, 1),
(3962, '2026-09-21 15:30:00', '2026-09-29 12:30:00', 316, 5, 4),
(3963, '2026-09-11 08:30:00', '2026-09-24 08:30:00', 257, 6, 5),
(3966, '2026-09-10 15:30:00', '2026-09-21 11:30:00', 253, 2, 3),
(3967, '2026-09-04 08:30:00', '2026-09-11 15:30:00', 306, 2, 2),
(3968, '2026-09-28 13:30:00', '2026-09-04 16:30:00', 288, 4, 1),
(3969, '2026-09-23 15:30:00', '2026-09-22 12:30:00', 316, 5, 2),
(3970, '2026-09-07 13:30:00', '2026-09-02 12:30:00', 257, 6, 5),
(3973, NULL, '2026-02-12 08:30:00', 264, 1, 2),
(3974, NULL, '2026-02-09 16:30:00', 264, 1, 1),
(3975, NULL, '2026-02-03 11:30:00', 264, 1, 5),
(3976, NULL, '2026-01-13 16:30:00', 264, 1, 4),
(3977, NULL, '2026-01-13 13:30:00', 264, 1, 4),
(4020, NULL, '2026-07-01 11:30:00', 299, 3, 4);

-- --------------------------------------------------------

--
-- Struttura della tabella `Sessioni`
--

CREATE TABLE `Sessioni` (
  `Id` int NOT NULL,
  `Inizio` date NOT NULL,
  `Fine` date NOT NULL,
  `Stato` enum('Attiva','Disattiva') NOT NULL,
  `AnnoAcc` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dump dei dati per la tabella `Sessioni`
--

INSERT INTO `Sessioni` (`Id`, `Inizio`, `Fine`, `Stato`, `AnnoAcc`) VALUES
(300, '2026-01-07', '2026-02-28', 'Attiva', 2025),
(301, '2026-06-06', '2026-08-31', 'Attiva', 2025),
(302, '2026-09-01', '2026-10-01', 'Attiva', 2025),
(307, '2024-01-07', '2024-02-28', 'Attiva', 2023),
(308, '2024-06-06', '2024-08-31', 'Attiva', 2023),
(309, '2024-09-01', '2024-10-01', 'Attiva', 2023),
(310, '2025-01-07', '2025-02-28', 'Attiva', 2024),
(311, '2025-06-06', '2025-08-31', 'Attiva', 2024),
(312, '2025-09-01', '2025-10-01', 'Attiva', 2024);

-- --------------------------------------------------------

--
-- Struttura della tabella `Utenti`
--

CREATE TABLE `Utenti` (
  `Id` int NOT NULL,
  `Username` varchar(255) NOT NULL,
  `Password` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dump dei dati per la tabella `Utenti`
--

INSERT INTO `Utenti` (`Id`, `Username`, `Password`) VALUES
(1, 'francesco.bravi@docenti.unipr.it', 'Francescobravi1$'),
(2, 'mario.rossi@docenti.unipr.it', 'Mariorossi1$'),
(3, 'giancarlo.gialli@docenti.unipr.it', 'Giancarlogialli1$'),
(4, 'luigi.verdi@docenti.unipr.it', 'LuigiVerdi1$'),
(5, 'roberto.violi@docenti.unipr.it', 'Robertovioli1$'),
(6, 'elena.brambilla@docenti.unipr.it', 'Elenabrambilla1$'),
(7, 'sofia.bergamaschi@docenti.unipr.it', 'Sofiabergamaschi1$'),
(8, 'chiara.avanzini@docenti.unipr.it', 'Chiaraavanzini1$');

--
-- Indici per le tabelle scaricate
--

--
-- Indici per le tabelle `Appelli`
--
ALTER TABLE `Appelli`
  ADD PRIMARY KEY (`Id`);

--
-- Indici per le tabelle `Aula_Corso_Anno_Sessione`
--
ALTER TABLE `Aula_Corso_Anno_Sessione`
  ADD PRIMARY KEY (`Aula`,`Corso`,`Anno`,`Sessione`);

--
-- Indici per le tabelle `Aule`
--
ALTER TABLE `Aule`
  ADD PRIMARY KEY (`Id`);

--
-- Indici per le tabelle `Calendario`
--
ALTER TABLE `Calendario`
  ADD PRIMARY KEY (`Id`);

--
-- Indici per le tabelle `Corsi`
--
ALTER TABLE `Corsi`
  ADD PRIMARY KEY (`Id`);

--
-- Indici per le tabelle `Corsi_Insegnamenti`
--
ALTER TABLE `Corsi_Insegnamenti`
  ADD PRIMARY KEY (`Insegnamento`,`Corso`) USING BTREE;

--
-- Indici per le tabelle `Insegnamenti`
--
ALTER TABLE `Insegnamenti`
  ADD PRIMARY KEY (`Id`);

--
-- Indici per le tabelle `Professori`
--
ALTER TABLE `Professori`
  ADD PRIMARY KEY (`Id`);

--
-- Indici per le tabelle `Professori_Appelli`
--
ALTER TABLE `Professori_Appelli`
  ADD PRIMARY KEY (`Professore`,`Appello`);

--
-- Indici per le tabelle `Professori_Insegnamenti`
--
ALTER TABLE `Professori_Insegnamenti`
  ADD PRIMARY KEY (`Professore`,`Insegnamento`);

--
-- Indici per le tabelle `Professori_Sessioni`
--
ALTER TABLE `Professori_Sessioni`
  ADD PRIMARY KEY (`Sessione`,`Professore`);

--
-- Indici per le tabelle `Proposte`
--
ALTER TABLE `Proposte`
  ADD PRIMARY KEY (`Id`);

--
-- Indici per le tabelle `Sessioni`
--
ALTER TABLE `Sessioni`
  ADD PRIMARY KEY (`Id`);

--
-- Indici per le tabelle `Utenti`
--
ALTER TABLE `Utenti`
  ADD PRIMARY KEY (`Id`),
  ADD UNIQUE KEY `Username` (`Username`);

--
-- AUTO_INCREMENT per le tabelle scaricate
--

--
-- AUTO_INCREMENT per la tabella `Appelli`
--
ALTER TABLE `Appelli`
  MODIFY `Id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=485;

--
-- AUTO_INCREMENT per la tabella `Aule`
--
ALTER TABLE `Aule`
  MODIFY `Id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT per la tabella `Calendario`
--
ALTER TABLE `Calendario`
  MODIFY `Id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1259;

--
-- AUTO_INCREMENT per la tabella `Corsi`
--
ALTER TABLE `Corsi`
  MODIFY `Id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=107;

--
-- AUTO_INCREMENT per la tabella `Insegnamenti`
--
ALTER TABLE `Insegnamenti`
  MODIFY `Id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=65;

--
-- AUTO_INCREMENT per la tabella `Professori`
--
ALTER TABLE `Professori`
  MODIFY `Id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT per la tabella `Proposte`
--
ALTER TABLE `Proposte`
  MODIFY `Id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4021;

--
-- AUTO_INCREMENT per la tabella `Sessioni`
--
ALTER TABLE `Sessioni`
  MODIFY `Id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=313;

--
-- AUTO_INCREMENT per la tabella `Utenti`
--
ALTER TABLE `Utenti`
  MODIFY `Id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=199;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
