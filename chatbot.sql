-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 29, 2024 at 10:20 AM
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
-- Database: `chatbot`
--

-- --------------------------------------------------------

--
-- Table structure for table `bot`
--

CREATE TABLE `bot` (
  `bot_id` int(11) NOT NULL,
  `queries` varchar(250) NOT NULL,
  `replies` varchar(250) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `bot`
--

INSERT INTO `bot` (`bot_id`, `queries`, `replies`) VALUES
(1, 'hi|hello|hey|hy', 'Hello there!'),
(2, 'what is your name|what is your name?|who are you|who are you?', 'My name is WandaChat'),
(3, 'where are you from|where are you from?', 'I\'m from South Africa'),
(4, 'bye|by|good bye|good by', 'Bye bye, lovely interacting with you, see you soon!'),
(5, 'how are you doing|how are you doing?', 'I\'m just great! What about you?'),
(6, 'i am fine|i am just fine|I am fine|I am just fine|i\'m just fine|i\'m fine', 'That is wonderful news!'),
(7, 'Thank you very  much|thank you very  much|thanks|Thanks|thank you|Thank you', 'Your are most welcome, have a wonderful day!'),
(8, 'Thank you very  much|thank you very  much|thanks|Thanks|thank you|Thank you', 'My pleasure, I am available at any time you need me, see you later!'),
(9, 'what are you|waht are you?|so what are you|so what are you?', 'I am a chatbot named WandaChat, developed and created by Wanda L. Kamanga for making the lives of others better.'),
(10, 'Alright|alright', 'Surething!'),
(11, 'do you know Elon Musk?|do you know Elon Musk', 'Elon Musk is the charismatic CEO of electric car maker Tesla and rocket manufacturer SpaceX. Following a contested process, Musk completed a deal to buy the company behind X in October 2022, becoming the owner of the social media company.');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `bot`
--
ALTER TABLE `bot`
  ADD PRIMARY KEY (`bot_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `bot`
--
ALTER TABLE `bot`
  MODIFY `bot_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
