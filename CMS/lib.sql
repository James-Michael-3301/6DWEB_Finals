-- --------------------------------------------------------
-- Database: `games library`
-- --------------------------------------------------------

--
-- Table structure for table genre
--

CREATE TABLE `genre` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(254) COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table genre
--

INSERT INTO `genre` (`id`, `name`, `description`, `is_active`) VALUES
(1, 'Action', 'Fast-paced gameplay and physical challenges', 1),
(2, 'Strategy', 'Tactical decision making and planning', 1),
(3, 'RPG', 'Role-playing games with character progression', 1),
(4, 'Simulation', 'Realistic recreations of real-world activities', 1);

-- --------------------------------------------------------

--
-- Table structure for table developer
--

CREATE TABLE `developer` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(254) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(254) COLLATE utf8mb4_unicode_ci NOT NULL,
  `founded` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `logo` varchar(254) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table developer
--

INSERT INTO `developer` (`id`, `name`, `email`, `founded`) VALUES
(1, 'FromSoftware', 'support@fromsoftware.jp', '1986-11-01 00:00:00'),
(2, 'CD Projekt Red', 'contact@cdprojektred.com', '2002-02-01 00:00:00'),
(3, 'Rockstar North', 'info@rockstargames.com', '1987-01-01 00:00:00'),
(4, 'Firaxis Games', 'contact@firaxis.com', '1996-05-01 00:00:00'),
(5, 'Polyphony Digital', 'support@polyphony.co.jp', '1998-04-02 00:00:00'),
(6, 'Supergiant Games', 'hello@supergiantgames.com', '2009-09-01 00:00:00'),
(7, 'Team Cherry', 'press@teamcherry.com.au', '2014-01-01 00:00:00'),
(8, 'ConcernedApe', 'support@stardewvalley.net', '2012-01-01 00:00:00'),
(9, 'Wube Software', 'support@factorio.com', '2014-09-01 00:00:00'),
(10, 'Ludeon Studios', 'contact@ludeon.com', '2013-01-01 00:00:00'),
(11, 'Re-Logic', 'contact@re-logic.com', '2011-01-01 00:00:00'),
(12, 'Innersloth', 'hello@innersloth.com', '2015-01-01 00:00:00'),
(13, 'Mega Crit Games', 'support@megacrit.com', '2017-01-01 00:00:00'),
(14, 'Moppy', 'dev@moppy.com', '2015-01-01 00:00:00'),
(15, 'Toby Fox', 'fwugamy@tobyfox.com', '2015-09-15 00:00:00'),
(16, 'Subset Games', 'contact@subsetgames.com', '2012-01-01 00:00:00');

-- --------------------------------------------------------

--
-- Table structure for table media
--

CREATE TABLE `media` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `file_name` varchar(254) COLLATE utf8mb4_unicode_ci NOT NULL,
  `alt_text` varchar(1000) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table media
--

INSERT INTO `media` (`id`, `file_name`, `alt_text`) VALUES
(1, 'elden-ring.jpg', 'Elden Ring Key Art'),
(2, 'cyberpunk.jpg', 'Cyberpunk 2077 Night City'),
(3, 'gta5.jpg', 'Grand Theft Auto V cover'),
(4, 'civ6.jpg', 'Civilization VI globe'),
(5, 'gt7.jpg', 'Gran Turismo 7 racing car'),
(6, 'hades.jpg', 'Zagreus in Hades'),
(7, 'hollow-knight.jpg', 'The Knight in Hallownest'),
(8, 'stardew.jpg', 'Stardew Valley farm'),
(9, 'factorio.jpg', 'Factorio industrial complex'),
(10, 'rimworld.jpg', 'RimWorld colony survivors'),
(11, 'terraria.jpg', 'Terraria exploration'),
(12, 'among-us.jpg', 'Among Us characters'),
(13, 'slay-the-spire.jpg', 'Slay the Spire combat'),
(14, 'transistor.jpg', 'Transistor city landscape'),
(15, 'undertale.jpg', 'Undertale battle screen'),
(16, 'ftl.jpg', 'FTL spaceship combat'),
(17, 'into-the-breach.jpg', 'Into the Breach tactical map'),
(18, 'pyre.jpg', 'Pyre ritual match'),
(19, 'dont-starve.jpg', 'Dont Starve survival'),
(20, 'stray.jpg', 'Cat in the neon city');

-- --------------------------------------------------------

--
-- Table structure for table game
--

CREATE TABLE `game` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tagline` varchar(254) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `release_date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `genre_id` int(11) NOT NULL,
  `developer_id` int(11) NOT NULL,
  `media_id` int(11) DEFAULT NULL,
  `price` decimal(10,2) NOT NULL DEFAULT '0.00',
  `is_published` tinyint(4) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `title` (`title`),
  KEY `genre_id` (`genre_id`),
  KEY `developer_id` (`developer_id`),
  KEY `media_id` (`media_id`),
  CONSTRAINT `developer_exists` FOREIGN KEY (`developer_id`) REFERENCES `developer` (`id`),
  CONSTRAINT `genre_exists` FOREIGN KEY (`genre_id`) REFERENCES `genre` (`id`),
  CONSTRAINT `media_exists` FOREIGN KEY (`media_id`) REFERENCES `media` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table game
--

INSERT INTO `game` (`id`, `title`, `tagline`, `description`, `release_date`, `genre_id`, `developer_id`, `media_id`, `price`, `is_published`) VALUES
(1, 'Elden Ring', 'Rise, Tarnished', 'An expansive action RPG where you explore the Lands Between.', '2022-02-25 00:00:00', 3, 1, 1, 59.99, 1),
(2, 'Cyberpunk 2077', 'Forge your own path', 'An open-world adventure in the megalopolis of Night City.', '2020-12-10 00:00:00', 3, 2, 2, 49.99, 1),
(3, 'Grand Theft Auto V', 'Welcome to Los Santos', 'Entangle yourself in the lives of three very different criminals.', '2013-09-17 00:00:00', 1, 3, 3, 29.99, 1),
(4, 'Civilization VI', 'Build an empire', 'Attempt to build an empire to stand the test of time.', '2016-10-21 00:00:00', 2, 4, 4, 59.99, 1),
(5, 'Gran Turismo 7', 'The Real Driving Simulator', 'The pinnacle of racing simulation technology.', '2022-03-04 00:00:00', 4, 5, 5, 69.99, 1),
(6, 'Hades', 'Defy the God of the Dead', 'Battle out of hell in this rogue-like dungeon crawler.', '2020-09-17 00:00:00', 1, 6, 6, 24.99, 1),
(7, 'Hollow Knight', 'Descend into Hallownest', 'A 2D action-adventure through a ruined insect kingdom.', '2017-02-24 00:00:00', 1, 7, 7, 14.99, 1),
(8, 'Stardew Valley', 'Start your new life', 'Escape to the countryside and grow your grandfather''s farm.', '2016-02-26 00:00:00', 4, 8, 8, 14.99, 1),
(9, 'Factorio', 'The factory must grow', 'Build, automate, and defend massive industrial complexes.', '2020-08-14 00:00:00', 2, 9, 9, 35.00, 1),
(10, 'RimWorld', 'A sci-fi colony sim', 'Manage survivors on a crash-landed world.', '2018-10-17 00:00:00', 4, 10, 10, 34.99, 1),
(11, 'Terraria', 'Dig, Fight, Explore, Build', 'The world is at your fingertips as you fight for survival, fortune, and glory.', '2011-05-16 00:00:00', 1, 11, 11, 9.99, 1),
(12, 'Transistor', 'Experience the City of Cloudbank', 'A sci-fi themed action RPG that invites you to wield an extraordinary weapon of unknown origin.', '2014-05-20 00:00:00', 3, 6, 14, 19.99, 1),
(13, 'Pyre', 'Lead your band of exiles', 'A party-based RPG in which you lead a band of exiles to liberty through a series of mystical competitions.', '2017-07-25 00:00:00', 3, 6, 18, 19.99, 1),
(14, 'FTL: Faster Than Light', 'Spaceship simulation roguelike', 'Experience the atmosphere of running a spaceship trying to save the galaxy.', '2012-09-14 00:00:00', 2, 16, 16, 9.99, 1),
(15, 'Into the Breach', 'The remnants of civilization are threatened', 'Control powerful mechs from the future to hold off an alien threat.', '2018-02-27 00:00:00', 2, 16, 17, 14.99, 1),
(16, 'Among Us', 'An Impostor among us', 'An online and local party game of teamwork and betrayal for 4-15 players.', '2018-06-15 00:00:00', 2, 12, 12, 4.99, 1),
(17, 'Slay the Spire', 'The ultimate roguelike deckbuilder', 'Craft a unique deck, encounter bizarre creatures, and discover relics of immense power.', '2019-01-23 00:00:00', 2, 13, 13, 24.99, 1),
(18, 'Undertale', 'The RPG where you dont have to kill anyone', 'Fall into the underworld and meet a world of monsters. Will you fight or befriend them?', '2015-09-15 00:00:00', 3, 15, 15, 9.99, 1),
(19, 'Don’t Starve', 'Survive the wilderness', 'An uncompromising wilderness survival game full of science and magic.', '2013-04-23 00:00:00', 4, 14, 19, 14.99, 1),
(20, 'Stray', 'Lost, alone and separated from family', 'A third-person cat adventure game set amidst the detailed, neon-lit alleys of a decaying cybercity.', '2022-07-19 00:00:00', 1, 14, 20, 29.99, 1);