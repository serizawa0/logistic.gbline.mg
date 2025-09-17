-- phpMyAdmin SQL Dump
-- version 5.1.1deb5ubuntu1
-- https://www.phpmyadmin.net/
--
-- Hôte : localhost:3306
-- Généré le : mar. 11 juin 2024 à 07:15
-- Version du serveur : 10.6.12-MariaDB-0ubuntu0.22.04.1
-- Version de PHP : 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données : `gbline`
--

-- --------------------------------------------------------

--
-- Structure de la table `contenu_img`
--

CREATE TABLE `contenu_img` (
  `id_contenu` int(11) NOT NULL,
  `id_tool` int(11) DEFAULT NULL,
  `id_image` int(11) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Structure de la table `images`
--

CREATE TABLE `images` (
  `id_image` int(11) NOT NULL,
  `nom_image` varchar(255) DEFAULT NULL,
  `creer_le` varchar(255) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Structure de la table `iot_cumulus_hours`
--

CREATE TABLE `iot_cumulus_hours` (
  `id` int(10) UNSIGNED NOT NULL,
  `location_name` varchar(500) DEFAULT NULL,
  `cumuls` int(255) DEFAULT NULL,
  `last_duration` int(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Structure de la table `personnels`
--

CREATE TABLE `personnels` (
  `Matricule` varchar(10) DEFAULT NULL,
  `Nom_et_Prénom` varchar(10) DEFAULT NULL,
  `Fonction` varchar(10) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Structure de la table `personnels_liste`
--

CREATE TABLE `personnels_liste` (
  `Matricule` varchar(225) DEFAULT NULL,
  `nom_et_prenom` varchar(225) DEFAULT NULL,
  `Fonction` varchar(225) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `personnels_liste`
--

INSERT INTO `personnels_liste` (`Matricule`, `nom_et_prenom`, `Fonction`) VALUES
('G001', 'RAKOTONDRAVAO Naina Nirina ', 'General Manager'),
('G003', 'RANDRIANARIJOHN Tovonirina  ', 'Logistic assistant'),
('G004', 'RABARIJOELINA Njiva Mickael Fenohasina', 'NOC technician'),
('G005', 'RAKOTOALITERA Hary Naina Fanantenana', 'NOC technician'),
('G006', 'ANDRIANTSEHENO Vonjy Imanoela ', 'Logistic/Warehouse Manager'),
('G008', 'SENDRANIAINA Hasina Philippine', 'Administrative Officer'),
('G009', 'RAKOTOARISOA NAMBININTSAOTRA Hasiniaina Fanantenanana', 'Power manager'),
('G010', 'RABEHAJA Arinivosoamalalatiana Prisca', 'SHEQ Manager'),
('G011', 'RAKOTOVOAHANGY Mahandrihasina Henry ', 'Tower maintenance manager'),
('G012', 'RAMAHANDRY  Ludo Mélan Yves', 'SHEQ Coordinator'),
('G013', 'VOAHIRANA  Pauline  Patricia', 'SHEQ assistant'),
('G015', 'RAZAFIHERINTSOA Rondrotiana Natacha', 'HR Manager'),
('G016', 'RASOLOMANANA Nestor', 'Energy genset specialist'),
('G017', 'RAKOTOMAMONJY Feno Fanomezantsoa Emmanuel', 'Welder'),
('G018', 'RAKOTONDRAVONY Ambinintsoa Tokiniaina', 'Rigger'),
('G019', 'Lepa', 'Tower technician'),
('G020', 'RATSIMANDAVITRA Tovoniaina Fetrasoa', 'Field'),
('G021', 'RANDRIANARIVELO Tsiry ', 'Energy genset specialist'),
('G022', 'ANDRIANIAINA Rado', 'Energy genset specialist'),
('G023', 'RANDRIANARISOA Ihantsa', 'Coordinator project'),
('G024', 'RANAIVOARISOA Faly Aina', 'Driver'),
('G025', 'RAHARISON Jean Laurent', 'Acquisition'),
('G026', 'ADRIANO Eyrand Lino', 'Acquisition'),
('G027', 'RANDRIAMAHAZONIRINA Sandratra Mionja', 'Acquisition'),
('G028', 'FALIHERINANDRASANA Mamintsoa Michel', 'Energy assistant'),
('G029', 'RAZAFITSIALONINA Njakamahefa Rijatiana Patrick', 'Energy assistant'),
('G030', 'ABDALAH Marcel', 'Driver'),
('G031', 'RAJOELIARISON Mijoro Mahefa', 'Energy assistant'),
('G032', 'RATSIMBARISON Maminiaina', 'Site acquisition manager'),
('G033', 'ANDRIANARISOA Rivolalaina Julien', 'Driver'),
('G034', 'RATOVONDRAHONA Nasandratra Mamiharilanto Gabriella', 'Fleet manager'),
('G035', 'RAZAFITSIAROVANA Yves Robertin', 'Operation Manager'),
('G037', 'RATSIMANDRESY Narivelo', 'Maintenance technician'),
('G038', 'RANDRIAMIARISOA Eddy Stéphane', 'Maintenance technician'),
('G039', 'RANDRIAMORASATA Manda Harinaivo', 'Maintenance technician'),
('G041', 'ANDRIANISETRA DIMBINIAINA Mihaja', 'Maintenance supervisor'),
('G042', 'RAKOTOMAHENINA Lionel Christian', 'Maintenance technician'),
('G043', 'RAKOTOARISOA Solofonirina', 'Energy genset specialist'),
('G044', 'ANDRIANAJAINA Tolotriniavo Franck', 'Driver'),
('G045', 'RAKOTOSON Hobilalaina Erica', 'Driver'),
('G046', 'RAMAHERISON Ida Fin', 'NOC technician'),
('G047', 'RALAISEHENO Fanomezantsoa Eric', 'Logistic/Warehouse assistant'),
('G048', 'ANDRIATAHIANTSOA Zo Herisoa Mendrika', 'Documentation'),
('G049', 'SHARONE Sabrinah', 'Documentation'),
('G050', 'BOTONAVAO REJO Andrianaterambahoaka', 'Civil Engineering Manager'),
('G051', 'RANDRIANANDRASANA Jean Mananarivo', 'IT support'),
('G052', 'RALALANANTENAINA Mirana Vivien', 'IT support'),
('G053', 'RAJAONARIVELO Anjara Fanomezana  Noëmi', 'Maintenance assistant'),
('G054', 'RAKOTOARISON Erick Heriniaina', 'Driver'),
('G055', 'FANOMEZANTSOA Nirina Marc', 'Worker'),
('G056', 'RANDIAMBELONANTENAINA Jean Rochel', 'Worker'),
('G057', 'RARIVO Daniel Luc', 'Driver'),
('G058', 'VOAVY-HOLISON Andriantiana Jacques', 'Driver'),
('G060', 'BEHAMBY Marinaly', 'Energy technician'),
('G061', 'ANDRIAMORASATA Sosthene Bienvenu', 'Driver'),
('G062', 'ANDRIAMAROZAKA Andry Fitivana', 'Energy assistant'),
('G063', 'RALAMBOSOA Santatriniaina', 'Driver'),
('G064', 'RANDRIANARIMANANA Faniry Tinà', 'Maintenance technician'),
('G065', 'ANDRIANAIVO Abraham Tolojanahary', 'Driver'),
('G066', 'RAKOTOMALALA Liantsoa Maminiaina', 'Maintenance technician'),
('G067', 'RAFALIMANANA Edia Soloantsoa', 'Energy genset specialist'),
('G068', 'NOMENTSOA Kantoniaina Romario', 'NOC technician'),
('G069', 'RALAIARISOLO Tahina Andriatsiory', 'Energy genset specialist'),
('G070', 'RAKOTOARIVELO Justin', 'Rigger'),
('G071', 'NAONJA Bien Aimé', 'Rigger'),
('G072', 'RALAIMAMPIANINA Jean', 'Rigger'),
('G073', 'RAKOTONIAINA Fetraniaina Fabrice', 'Rigger'),
('G074', 'RAKOTONIRINA Fanomezantsoa Rinatia', 'Rigger'),
('G075', 'SOLONIAINA Angelo Eugenne', 'Rigger'),
('G076', 'RAKOTOSON Solomona', 'Rigger'),
('G077', 'RAKOTOARINTSALAMA Ando Nantenaina', 'Rigger'),
('G078', 'RAKOTONIRINA Tojonantenaina', 'Rigger'),
('G079', 'RAKOTOSOLOMAMPIONONA Harley', 'Rigger'),
('G080', 'RAKOTONOELINA Maminirina Marc', 'Rigger'),
('G081', 'RAZAFIMAHATRATRA Tojonirina ', 'Rigger'),
('G082', 'SAMADISON Jean Rochel', 'Rigger'),
('G083', 'RAKOTOARISOA Danny Hery Lalaina', 'Rigger'),
('G084', 'RAJAONA Jean Christian', 'Rigger'),
('G085', 'TSIORISAINA John Albert', 'Rigger'),
('G086', 'RAZAKANIVOSOA Lalatiana Jeannot', 'Rigger'),
('G087', 'ZAFIMAHAFALY Nirina', 'Rigger'),
('G088', 'RANDRIANARISON Elie Jean', 'Rigger'),
('G089', 'RAFIDISON Namo Zafinjato', 'Rigger'),
('G090', 'RAKOTONIRINA Rova', 'Rigger'),
('G091', 'RAZAFINDRAINIBONAKA Françis Emmanuel', 'Operation coordinator'),
('G092', 'HERY MANANA Ravo  Mampionona', 'NOC technician'),
('G094', 'RANDRIANARISOA Jean Jacques Alain', 'Rigger'),
('G095', 'RANDRIANARISOA Avotra-Niaina', 'Driver'),
('G096', 'RAZAFIMAHEFA Samson Jean Marie', 'Maintenance technician'),
('G097', 'RAKOTONDRABE AJA Adrien Joel', 'Driver'),
('G098', 'ANDRIANIAINA Jean Clément', 'Driver'),
('G099', 'RANAIVOSON Solomihaja Tokiniaina Renaud', 'Driver'),
('G100', 'RAKOTONANDRASANA Hasinavalona Rinasoa', 'Rigger'),
('G101', 'RAKOTONIAINA Fidèle', 'Rigger'),
('G102', 'RAZANAPARANY Ery Lanja', 'Rigger'),
('G103', 'RAKOTONIAINA Jean Benjamin', 'Rigger'),
('G104', 'RAKOTONIAINA Tovo Hery', 'Rigger'),
('G105', 'RAMINITSOA EDDY Noelson', 'Worker'),
('G106', 'OLIMALALA Zohasina', 'Worker'),
('G107', 'RAMANABOZA Vonjy Ilinika', 'Worker'),
('G108', 'RANAIVOSON Solondraibe Maxime', 'Worker'),
('G109', 'RAKOTOMALALA Nantenaina Eric', 'Worker'),
('G110', 'ANDRIANANTEMAINA Jean Rochel', 'Worker'),
('G111', 'RATSIMBAZAFY Andrianomena Vahatra', 'Worker'),
('G112', 'ROBINSON Jean Renaud', 'Worker'),
('G113', 'RAKOTOMALALA Heritiana Tsilavina', 'Worker'),
('G114', 'RAKOTONIRINA Olivier', 'Worker'),
('G115', 'ANDRIAMIMETEFA Claude Sthenie ', 'Worker'),
('G116', 'RAKOTONIAINA Tsirimalala', 'Worker'),
('G117', 'TOVONAINA RAZAFIMBELO Lahinirina Nodier', 'Field'),
('G118', 'RATOVOMANANA Jeanne Georgette', 'Cleaner'),
('G119', 'RAJAONARISON Herivola Jean Claude', 'Rigger'),
('G120', 'ANDRIAMADISON Eugène', 'Rigger'),
('G121', 'RAKOTOARIMANANA Tafita', 'Rigger'),
('G122', 'MILIARISON Claudin Drouot', 'Acquisition'),
('G123', 'RAKOTONOELINA Heriniaina Mathieu', 'Rigger'),
('G124', 'GASTON Manampy Dimbinirina Denis', 'Regional Project Manager'),
('G125', 'HERIMANANTSOA', 'Regional Project Manger'),
('G126', 'RAFALIARIMANANA Lantoniaina Lovasoa', 'Civil Work Technician'),
('G127', 'RANDRIANANTOANDRO Philbert', 'Civil Work Technician'),
('G128', 'RANDRIARIMALALA Jean Paul', 'Rigger'),
('G129', 'TANTANAMPANAHY Andriniaina ', 'Rigger'),
('G130', 'RAKOTONDRAMASY Haja Nirina Eric', 'Civil Work Technician'),
('G131', 'Rafanomezantsoa Olivier', 'Civil Work Technician'),
('G132', 'RIVOSANDRATANA Lina', 'Project Supervisor'),
('G133', 'RAZAFIMANDIMBY Lucien', 'Project Supervisor'),
('G134', 'RANDRIANASOLO Pierre Olivier', 'Civil Work Technician'),
('G135', 'RANDRIANADRASANA Yves Stéphan', 'Project Supervisor'),
('G136', 'ANDRIATSILAVINA ANJARALOVA Rija Herizo', 'Civil Work Technician'),
('G137', 'RAMIANDRISOA Jean Elexcice', 'Civil Work Technician'),
('G138', 'RANDRIAMANAMPIDY Ali Jean Adelin', 'Rigger'),
('G139', 'RAKOTONIRINA Ali Jean Aderant', 'Rigger'),
('G140', 'PAULSON Nanahary Gabriel', 'Civil Work Technician'),
('G141', 'RAMALAZA Wilson Joseph', 'Project Supervisor'),
('G142', 'RANDRIATSIMIALONA Andry Gilbert ', 'Rigger'),
('G143', 'ANDRIATAHINA Zafimahatratra Mamy ', 'Civil Work Technician'),
('G144', 'RAZANDRIMALALA Zafimahatratra Benjamin', 'Civil Work Technician'),
('G145', 'TODISOA Fabrice', 'Civil Work Technician'),
('G146', 'RANDRIAMIZAKA Donnat  Berson', 'Civil Work Technician'),
('G147', 'RALAIVAO FANOMEZANA Mamy', 'Civil Work Technician'),
('G148', 'RANDRIAMAMORY Johnny Mickael', 'Project Supervisor'),
('G149', 'RAHAJANANDRAINA Patricien', 'Civil Work Technician'),
('G150', 'RATOLOJANAHARY Tsiry Tanjoniaitsara Jean Ferdinand Evariste', 'Rigger '),
('G151', 'RAKOTONINDRINA Desire', 'Civil Work Technician'),
('G152', 'ANDRIANATENAINA fanomezantsoa valerie', 'Civil Work Technician'),
('G153', 'RAZAFIMANANTSOA Herinambinina', 'Rigger'),
('G154', 'RAZANADRAKOTO Andrianaharisoa Onja Michene', 'Project Supervisor'),
('G155', 'RAZAFINDRALAHY Hasiniavo Jean  Elie Martial', 'Rigger'),
('G156', 'RANDRIANIRINA Narindrarizo', 'Rigger '),
('G157', 'ANDRIAMBOAVONJY Harimanga Elie', 'Project Supervisor'),
('G158', 'RAPHAEL', 'Civil Work Technician'),
('G159', 'RAJAONARISON Ezekiela', 'Rigger '),
('G160', 'ANDRIAMANANTENA Radoniaina', 'Civil Work Technician'),
('G161', 'RAMAROLAHY Tahirisoa', 'Civil Work Technician'),
('G162', 'RANDRIAMAVO Hajanirina Sandratra', 'SHEQ Manager'),
('G163', 'ANDRIANARIVO Njakaniaina Jean Rossinah', 'Driver'),
('G164', 'RASOLOMANANA', 'Rigger'),
('G165', 'ANDRIAMIANDRA Emeraude Intsoa', 'Jurist'),
('G166', 'FANOMEZANTSOA Vonjiniaina Sylvain', 'Worker'),
('G167', 'RAKOTONIRINA Sitraka Jean Krismane', 'Worker'),
('G168', 'RAZAFIARISOA Harimanana Jenny', 'Civil engineering technician'),
('G169', 'RAJAONARIVELO Toky Niaina Jacky', 'Civil engineering technician'),
('G170', 'RAJONSON Mamitiana Eric (Rôla)', 'Driver'),
('G171', 'RABARIJOELINA Njiva Mickael Fenohasina', 'Documentation'),
('G172', 'RAKOTOALITERA Hary Naina Fanantenana', 'Supervisor'),
('G173', 'RAJAONARISON Rikki Herimamy', 'Rigger'),
('G174', 'ANDRIATSITOHAINA Zaka', 'Driver'),
('G175', 'RAFANOMEZANTSOA Nomena Joela', 'Driver'),
('G176', 'RANDRIANARIVO Fanomezantsoa Angelo', 'Project Supervisor'),
('G177', 'ANDRINDRAINA Raymond Sylvano', 'Driver'),
('G178', 'RASOLONIAINA Lantoniaina Zackarie', 'Driver'),
('G179', 'RAZAFINDRALAMBO Martin Jean Willy', 'Rigger '),
('G180', 'FANAMBINANTSOA Fandresena', 'Rigger '),
('G181', 'GASTON Mananandro Nandrasana André', 'Rigger '),
('G182', 'RANDRIANANTOANDRO Philbert', 'Rigger '),
('G183', 'RANDRIAPANATENA Radoniaina ', 'Rigger '),
('G184', 'RAKOTOARISOA Haja Harivelo', 'Driver'),
('G185', 'RAFALIMANANA Hervais', 'Worker'),
('G186', 'TOLOJANAHARY Dorice', 'Worker'),
('G187', 'RAKOTONDRAMANANA Hery Tsitohaina ', 'Worker'),
('G188', 'RATOVONARIVOSON Ndrianaivo Isidore', 'Worker'),
('G189', 'RAKOTONANDRASANA Nirina Martial', 'Rigger '),
('G190', 'ANDRIAMANANA Maminiaina', 'Site Rehabilitation Worker'),
('G191', 'TODISOA HERINAVELA Jean Gilbert', 'Rigger '),
('G192', 'RAKOTOZAFY Eric', 'Rigger '),
('G193', 'RAFANOMEZANTSOA Zo Nantenaina Nathanael', 'Rigger '),
('G194', 'RATSARAEFADAHY Rolland', 'Rigger '),
('G195', 'RANARISON Sedera', 'Rigger '),
('G196', 'MAMINIRINA Jean Edhmon', 'Rigger '),
('G197', 'RANDRIAMANALINA Victor', 'Rigger '),
('G198', 'RAFIDISON Stéphan', 'Rigger '),
('G199', 'RANDRIANANTENAINA Tolotriniavo Bienvenue', 'Rigger '),
('G200', 'HERINIAINA Patrice', 'Driver'),
('G201', 'RATOVOARIJAONA Tantely Andrianina', 'Driver'),
('G202', 'RAZAFIMAHEFA Samson Jean Marie', 'Energy technician'),
('G203', 'RAKOTOMALALA Liantsoa Maminiaina', 'Energy technician'),
('G204', 'RAFALIMANANA Edia Soloantsoa', 'Energy technician'),
('G205', 'RAMAHERISON Ida Fin', 'Commercial'),
('G206', 'RAKOTOMAHENINA Lionel Christian', 'Energy technician'),
('G207', 'RATSIMAROFY Setra Tiana Andriamizaka', 'Rigger '),
('G208', 'RALAISEHENO Ruffin', 'Rigger '),
('G209', 'RAMANOELINA Andrianavalona Tsiriniaina', 'Rigger '),
('G210', 'RANAIVOSON Solomihaja Tokiniaina Renaud', 'Driver'),
('G211', 'RAMANATSOA Mamy Tiana', 'Energy technician'),
('G212', 'RANAIVOARIMANANA RAMANITRALA Olivier', 'Energy technician'),
('G213', 'RANDRIANARISON Rivo Henintsoa', 'Energy technician'),
('G214', 'RATOLOJANAHARY Safidy', 'Rigger '),
('G215', 'RABEARINORO Germain Fidahoussen', 'Driver'),
('G216', 'RABEARIVONY Andriamantena Rolly Herman', 'Driver'),
('G217', 'RALAMBOSOA Santatriniaina', 'Driver'),
('G218', 'HERY MANANA Ravo  Mampionona', 'Fleet assistant'),
('G219', 'RAKOTOARIMANGA Nirintsoa Sitrakiniaina Willy Arsène', 'Energy instaler'),
('G220', 'THERDINO Tombo', 'Energy instaler'),
('G221', 'RAZANAKOTO Mahasoa Miaritra', 'Energy instaler'),
('G222', 'ADRIANANTENAINAINTSOA Kanto Safidy', 'Energy instaler');

-- --------------------------------------------------------

--
-- Structure de la table `retour`
--

CREATE TABLE `retour` (
  `id_retour` int(11) NOT NULL,
  `date_retour` varchar(255) DEFAULT NULL,
  `destination_r` varchar(255) DEFAULT NULL,
  `nom_resp_r` varchar(255) NOT NULL,
  `obs_retour` varchar(255) NOT NULL,
  `qte_retour` varchar(255) NOT NULL,
  `id_sortie` varchar(255) DEFAULT NULL,
  `id_user` int(11) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `retour`
--

INSERT INTO `retour` (`id_retour`, `date_retour`, `destination_r`, `nom_resp_r`, `obs_retour`, `qte_retour`, `id_sortie`, `id_user`) VALUES
(21, '2024-06-06', 'Ampefiloha', 'Tojonantenaina', 'test', '10', '109', 1),
(20, '2024-06-06', 'Ampefiloha', 'Tojonantenaina', 'test', '3', '110', 1),
(18, '2024-06-05', 'Ampefiloha', 'Tojonantenaina', 'RAS', '5', '108', 1),
(19, '2024-06-06', 'Ampefiloha', 'Tojonantenaina', 'test', '6', '107', 1),
(17, '2024-06-05', 'Ampefiloha', 'Tojonantenaina', 'RAS', '6', '105', 1),
(16, '2024-06-05', 'Ampefiloha', 'Tojonantenaina', 'RAS', '3', '106', 1),
(22, '2024-05-15', 'Ampefiloha', 'Rakotondravony Tokiniaina', 'Bon etat', '3', '114', 3),
(23, '2024-05-15', 'Ampefiloha', 'Rakotondravony Tokiniaina', 'Bon etat', '1', '113', 3),
(24, '2024-05-15', 'Ampefiloha', 'Rakotondravony Tokiniaina', 'Bon etat', '1', '112', 3),
(25, '2024-05-15', 'Ampefiloha', 'Rakotondravony Tokiniaina', 'Bon etat', '1', '111', 3),
(26, '2024-06-05', 'Ampefiloha', 'RAKOTONIAINA Fetranirina Fabrice', 'Bon etat', '1', '34', 3),
(27, '2024-05-31', 'Ampefiloha', 'RAKOTONIAINA Fetranirina Fabrice', 'Bon etat', '1', '39', 3),
(28, '2024-06-10', 'Ampefiloha', 'Nomentsoa Kantoniaina Romario', 'Bon etat', '1', '115', 3),
(29, '2024-06-10', 'Ampefiloha', 'Nomentsoa Kantoniaina Romario', 'Bon etat', '1', '116', 3),
(30, '2024-06-10', 'n/a', 'Ranaivoarimanana Olivier', 'Bon etat', '2', '127', 3);

-- --------------------------------------------------------

--
-- Structure de la table `sortie`
--

CREATE TABLE `sortie` (
  `id_sortie` int(11) NOT NULL,
  `date_sortie` varchar(255) DEFAULT NULL,
  `lieu_depart` varchar(255) DEFAULT NULL,
  `destination` varchar(255) DEFAULT NULL,
  `travaux_a_faire` varchar(255) DEFAULT NULL,
  `nom_responsable` varchar(255) DEFAULT NULL,
  `obs_sortie` text DEFAULT NULL,
  `quantite_sortie` varchar(255) NOT NULL,
  `id_tool` int(11) DEFAULT NULL,
  `id_user` int(11) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `sortie`
--

INSERT INTO `sortie` (`id_sortie`, `date_sortie`, `lieu_depart`, `destination`, `travaux_a_faire`, `nom_responsable`, `obs_sortie`, `quantite_sortie`, `id_tool`, `id_user`) VALUES
(48, '2024-05-13', 'Ampefiloha', 'Axe RN34', 'TOP GUN', 'Rasolomanana Nestor', 'Bon Etat', '1', 319, 1),
(47, '2024-05-10', 'Ampefiloha', 'Bypass', 'Formation', 'Rakotoniriana Tojonantenaina', 'Bon Etat', '1', 214, 1),
(46, '2024-05-10', 'Ampefiloha', 'Bypass', 'Formation', 'Rakotoniriana Tojonantenaina', 'Bon Etat', '1', 118, 1),
(45, '2024-05-04', 'Ampefiloha', 'N/A', 'TOP GUN', 'Rakotonandrasana Hasinavalona Rinasoa', 'Bon etat', '1', 247, 1),
(44, '2024-05-04', 'Ampefiloha', 'N/A', 'TOP GUN', 'Rakotonandrasana Hasinavalona Rinasoa', 'Bon etat', '1', 295, 1),
(43, '2024-05-04', 'Ampefiloha', 'N/A', 'TOP GUN', 'Rakotonandrasana Hasinavalona Rinasoa', 'Bon etat', '1', 78, 1),
(42, '2024-06-02', 'Ampefiloha', 'Besalampy, Saropitsaha, Ankasakasa, Andrafiatoka, Marovoay, Bekodoka, Mahabe', 'TOP GUN', 'Randrianarivo Fanomezantsoa Angelo', 'Bon Etat', '1', 256, 1),
(38, '2024-05-31', 'Ampefiloha Antananarivo', 'Antsirabe', 'TOP GUN', 'Marinaly et Sylvain', 'Bon Etat', '1', 213, 1),
(37, '2024-05-31', 'Ampefiloha Antananarivo', 'Antsirabe', 'TOP GUN', 'Marinaly et Sylvain', 'Bon Etat', '1', 297, 1),
(36, '2024-05-31', 'Ampefiloha Antananarivo', 'Antsirabe', 'TOP GUN', 'Marinaly et Sylvain', 'Bon Etat', '1', 75, 1),
(35, '2024-04-15', 'Ampefiloha', 'Ivato Ville', 'Renforcement', 'Andrihasina Rakoto', 'Etat du matériel Moyen, équipe Andonantenaina', '1', 5, 1),
(34, '2024-04-19', 'Ampefiloha', 'Nosy Be Hell ville', 'Renforcement', 'Rakotoniaina Fetraniaina Fabrice', 'Etat du matériel Moyen', '0', 4, 1),
(39, '2024-06-02', 'Ampefiloha', 'Besalampy, Saropitsaha, Ankasakasa, Andrafiatoka, Marovoay, Bekodoka, Mahabe', 'TOP GUN', 'Randrianarivo Fanomezantsoa Angelo', 'Bon Etat', '0', 74, 1),
(40, '2024-06-02', 'Ampefiloha', 'Besalampy, Saropitsaha, Ankasakasa, Andrafiatoka, Marovoay, Bekodoka, Mahabe', 'TOP GUN', 'Randrianarivo Fanomezantsoa Angelo', 'Bon Etat', '1', 300, 1),
(41, '2024-06-02', 'Ampefiloha', 'Besalampy, Saropitsaha, Ankasakasa, Andrafiatoka, Marovoay, Bekodoka, Mahabe', 'TOP GUN', 'Randrianarivo Fanomezantsoa Angelo', 'Bon Etat', '1', 176, 1),
(49, '2024-04-04', 'Ampefiloha', 'Ivato Ville Tsarasaotra', 'Renforcement', 'Andonantenaina', 'Etat du Clé dynamo: moyen, Etat du Bolt choc: moyen, Etat Poulie: bon', '1', 66, 1),
(50, '2024-04-04', 'Ampefiloha', 'Ivato Ville Tsarasaotra', 'Renforcement', 'Andonantenaina', 'Etat du Clé dynamo: moyen, Etat du Bolt choc: moyen, Etat Poulie: bon', '1', 87, 1),
(51, '2024-04-04', 'Ampefiloha', 'Ivato Ville Tsarasaotra', 'Renforcement', 'Andonantenaina', 'Etat du Clé dynamo: moyen, Etat du Bolt choc: moyen, Etat Poulie: bon', '1', 250, 1),
(52, '2024-04-04', 'Ampefiloha', 'Ivato Ville Tsarasaotra', 'Renforcement', 'Andonantenaina', 'Etat du Clé dynamo: moyen, Etat du Bolt choc: moyen, Etat Poulie: bon', '1', 251, 1),
(53, '2024-04-20', 'Ampefiloha', 'Ivato Ville Tsarasaotra', 'Renforcement', 'Andonantenaina', 'Bon état', '1', 255, 1),
(54, '2024-04-19', 'Ampefiloha', 'Beronono', 'TOP GUN', 'Angelo Eugène', 'Bon état', '1', 181, 1),
(55, '2024-04-04', 'Ampefiloha', 'Beronono', 'TOP GUN', 'Angelo Eugène', 'BON Etat', '1', 184, 1),
(56, '2024-04-04', 'Ampefiloha', 'Beronono', 'TOP GUN', 'Angelo Eugène', 'Lasan\'ny Fanomezantsoa Angelo ', '1', 261, 1),
(57, '2024-04-17', 'Ampefiloha', 'Ampasapito', 'Formation', 'Andrihasina Rakoto', 'Etat: moyen', '1', 163, 1),
(58, '2024-05-13', 'Ampefiloha', 'N/A', 'TOP GUN', 'Edia', 'Bon Etat et complet', '1', 320, 1),
(59, '2024-04-11', 'Ampefiloha', 'Malaimbady, Manja', 'TOP GUN', 'Equipe SOCL', 'Bon etat', '1', 248, 1),
(60, '2024-04-11', 'Ampefiloha', 'Malaimbady, Manja', 'TOP GUN', 'Equipe SOCL', 'Bon etat', '1', 249, 1),
(61, '2024-04-17', 'Ampefiloha', 'Ilanana', 'Renforcement', 'Harimanga Elie', 'Bon Etat', '1', 166, 1),
(62, '2024-04-17', 'Ampefiloha', 'Ilanana', 'Renforcement', 'Harimanga Elie', 'Bon état', '5', 325, 1),
(63, '2024-04-19', 'Ampefiloha', 'Ilanana', 'Renforcement', 'Harimanga Elie', 'Clé à douille: manque douille18 et clé mixte 19', '1', 6, 1),
(64, '2024-04-19', 'Ampefiloha', 'Ilanana', 'Renforcement', 'Harimanga Elie', 'Clé à douille: manque douille18 et clé mixte 19', '1', 16, 1),
(65, '2024-04-19', 'Ampefiloha', 'Ilanana', 'Renforcement', 'Harimanga Elie', 'Clé à douille: manque douille18 et clé mixte 19', '1', 21, 1),
(66, '2024-04-19', 'Ampefiloha', 'Ilanana', 'Renforcement', 'Harimanga Elie', 'Clé à douille: manque douille18 et clé mixte 19', '1', 83, 1),
(67, '2024-04-19', 'Ampefiloha', 'Ilanana', 'Renforcement', 'Harimanga Elie', 'Clé à douille: manque douille18 et clé mixte 19', '1', 89, 1),
(68, '2024-04-19', 'Ampefiloha', 'Ilanana', 'Renforcement', 'Harimanga Elie', 'Clé à douille: manque douille18 et clé mixte 19', '1', 102, 1),
(69, '2024-04-19', 'Ampefiloha', 'Ilanana', 'Renforcement', 'Harimanga Elie', 'Clé à douille: manque douille18 et clé mixte 19', '1', 105, 1),
(70, '2024-04-19', 'Ampefiloha', 'Ilanana', 'Renforcement', 'Harimanga Elie', 'Clé à douille: manque douille18 et clé mixte 19', '2', 130, 1),
(71, '2024-04-19', 'Ampefiloha', 'Ilanana', 'Renforcement', 'Harimanga Elie', 'Clé à douille: manque douille18 et clé mixte 19', '2', 131, 1),
(72, '2024-04-19', 'Ampefiloha', 'Ilanana', 'Renforcement', 'Harimanga Elie', 'Clé à douille: manque douille18 et clé mixte 19', '2', 133, 1),
(73, '2024-04-19', 'Ampefiloha', 'Ilanana', 'Renforcement', 'Harimanga Elie', 'Clé à douille: manque douille18 et clé mixte 19', '2', 137, 1),
(74, '2024-04-19', 'Ampefiloha', 'Ilanana', 'Renforcement', 'Harimanga Elie', 'Clé à douille: manque douille18 et clé mixte 19', '1', 147, 1),
(75, '2024-04-19', 'Ampefiloha', 'Ilanana', 'Renforcement', 'Harimanga Elie', 'Clé à douille: manque douille18 et clé mixte 19', '1', 150, 1),
(76, '2024-04-19', 'Ampefiloha', 'Ilanana', 'Renforcement', 'Harimanga Elie', 'Clé à douille: manque douille18 et clé mixte 19', '1', 151, 1),
(77, '2024-04-19', 'Ampefiloha', 'Ilanana', 'Renforcement', 'Harimanga Elie', 'Clé à douille: manque douille18 et clé mixte 19', '2', 197, 1),
(78, '2024-04-19', 'Ampefiloha', 'Ilanana', 'Renforcement', 'Harimanga Elie', 'Clé à douille: manque douille18 et clé mixte 19', '1', 207, 1),
(79, '2024-04-19', 'Ampefiloha', 'Ilanana', 'Renforcement', 'Harimanga Elie', 'Clé à douille: manque douille18 et clé mixte 19', '1', 209, 1),
(80, '2024-04-19', 'Ampefiloha', 'Ilanana', 'Renforcement', 'Harimanga Elie', 'Clé à douille: manque douille18 et clé mixte 19', '1', 213, 1),
(81, '2024-04-19', 'Ampefiloha', 'Ilanana', 'Renforcement', 'Harimanga Elie', 'Clé à douille: manque douille18 et clé mixte 19', '3', 215, 1),
(82, '2024-04-19', 'Ampefiloha', 'Ilanana', 'Renforcement', 'Harimanga Elie', 'Clé à douille: manque douille18 et clé mixte 19', '1', 225, 1),
(83, '2024-04-19', 'Ampefiloha', 'Ilanana', 'Renforcement', 'Harimanga Elie', 'Clé à douille: manque douille18 et clé mixte 19', '1', 245, 1),
(84, '2024-04-19', 'Ampefiloha', 'Ilanana', 'Renforcement', 'Harimanga Elie', 'Clé à douille: manque douille18 et clé mixte 19', '1', 258, 1),
(85, '2024-04-19', 'Ampefiloha', 'Ilanana', 'Renforcement', 'Harimanga Elie', 'Clé à douille: manque douille18 et clé mixte 19', '1', 264, 1),
(86, '2024-04-20', 'Ampefiloha', 'Ilanana', 'Renforcement', 'Harimanga Elie', 'Bon Etat', '1', 190, 1),
(87, '2024-04-20', 'Ampefiloha', 'Ilanana', 'Renforcement', 'Harimanga Elie', 'Bon Etat', '1', 292, 1),
(88, '2024-05-22', 'A', 'Tsarasaotra Ambositra', 'Renforcement', 'Harimanga Elie', 'Etat Mat: moyen', '1', 17, 1),
(89, '2024-05-22', 'A', 'Tsarasaotra Ambositra', 'Renforcement', 'Harimanga Elie', 'Etat Mat: moyen', '1', 86, 1),
(90, '2024-04-19', 'Ampefiloha', 'Ilanana', 'Renforcement', 'Harimanga Elie', 'Bon Etat', '1', 159, 1),
(91, '2024-05-13', 'Ampefiloha', 'N/A', 'TOP GUN', 'Rakotomalala Liantsoa', 'Bon Etat', '1', 321, 1),
(92, '2024-04-04', 'Ampefiloha', 'N/A', 'TOP GUN', 'Lionel', 'Bon état', '1', 246, 1),
(93, '2024-04-29', 'Ampefiloha', 'Tanambe Est', 'Tower Maintenance', 'Mamih', 'Etat: Moyen', '1', 62, 1),
(94, '2024-05-17', 'Ampefiloha', 'N/A', 'TOP GUN', 'Mamih', 'Etat: moyen', '1', 326, 1),
(95, '2024-05-17', 'Ampefiloha', 'N/A', 'TOP GUN', 'Mamih', 'Etat: moyen', '1', 306, 1),
(96, '2024-05-17', 'Ampefiloha', 'N/A', 'TOP GUN', 'Mamih', 'Bon état', '1', 177, 1),
(97, '2024-05-17', 'Ampefiloha', 'N/A', 'TOP GUN', 'Mamih', 'Bon état', '1', 298, 1),
(103, '2024-06-05', 'Ampefiloha Antananarivo', 'Ampasapito', 'Formation', 'Tojonantenaina', 'ras', '0', 328, 1),
(104, '2024-06-05', 'Ampefiloha Antananarivo', 'Ampasapito', 'Formation', 'Tojonantenaina', 'RAS', '0', 328, 1),
(105, '2024-06-05', 'Ampefiloha Antananarivo', 'Ampasapito', 'Formation', 'Tojonantenaina', 'RAS', '0', 328, 1),
(106, '2024-06-05', 'Ampefiloha Antananarivo', 'Ampasapito', 'Formation', 'Tojonantenaina', 'RAS', '0', 327, 1),
(107, '2024-06-05', 'Ampefiloha Antananarivo', 'Anosy Be', 'Renforcement pylône', 'Marinaly et Sylvain', 'RAS', '0', 328, 1),
(108, '2024-06-05', 'Ampefiloha Antananarivo', 'Ampasapito', 'Formation', 'Tojonantenaina', 'RAS', '0', 328, 1),
(109, '2024-06-06', 'Ampefiloha', 'Ivato', 'Formation', 'Tojonantenaina', 'test', '0', 328, 1),
(110, '2024-06-06', 'Ampefiloha', 'Ivato', 'Formation', 'Tojonantenaina', 'test', '0', 327, 1),
(111, '2024-05-17', 'Ampefiloha', 'n/a', 'TOP GUN', 'Rakotondravony Tokiniaina', 'Bon etat', '0', 329, 3),
(112, '2024-05-17', 'Ampefiloha', 'n/a', 'TOP GUN', 'Rakotondravony Tokiniaina', 'Bon etat', '0', 294, 3),
(113, '2024-05-17', 'Ampefiloha', 'n/a', 'TOP GUN', 'Rakotondravony Tokiniaina', 'Bon etat', '0', 213, 3),
(114, '2024-05-17', 'Ampefiloha', 'n/a', 'TOP GUN', 'Rakotondravony Tokiniaina', 'Bon etat', '0', 325, 3),
(115, '2024-06-03', 'Ampefiloha', 'Bypass', 'Production TOP GUN', 'Nomentsoa Kantoniaina Romario', 'Bon etat', '0', 4, 3),
(116, '2024-05-31', 'Ampefiloha', 'Bypass', 'Production TOP GUN', 'Nomentsoa Kantoniaina Romario', 'Bon etat', '0', 74, 3),
(117, '2024-06-03', 'Ampefiloha', 'Bypass', 'Production TOP GUN', 'Nomentsoa Kantoniaina Romario', 'Bon etat', '1', 4, 3),
(118, '2024-06-06', 'Ampefiloha', 'TANA Malaza', 'INSPECTION', 'Tsiorisaina John Albert', 'Bon etat', '1', 253, 3),
(119, '2024-06-06', 'Ampefiloha', 'TANA Malaza', 'INSPECTION', 'Tsiorisaina John Albert', 'Bon etat', '1', 213, 3),
(120, '2024-06-06', 'Ampefiloha', 'TANA Malaza', 'INSPECTION', 'Tsiorisaina John Albert', 'Bon etat', '1', 110, 3),
(121, '2024-06-06', 'Ampefiloha', 'TANA Malaza', 'INSPECTION', 'Tsiorisaina John Albert', 'Bon etat', '1', 108, 3),
(122, '2024-06-06', 'Ampefiloha', 'TANA Malaza', 'INSPECTION', 'Tsiorisaina John Albert', 'Bon etat', '1', 106, 3),
(123, '2024-06-06', 'Ampefiloha', 'TANA Malaza', 'INSPECTION', 'Tsiorisaina John Albert', 'Bon etat', '2', 213, 3),
(124, '2024-06-07', 'Ampefiloha', 'AMBOHIPO', 'ROOF TOP', 'RAJAONARIVELO Tokiniaina', 'Bon etat', '1', 70, 3),
(125, '2024-05-13', 'Ampefiloha', 'n/a', 'TOP GUN', 'Ranaivoarimanana Olivier', 'Bon etat', '1', 355, 3),
(126, '2024-05-13', 'Ampefiloha', 'n/a', 'TOP GUN', 'Ranaivoarimanana Olivier', 'Bon etat', '1', 158, 3),
(127, '2024-05-13', 'Ampefiloha', 'n/a', 'TOP GUN', 'Ranaivoarimanana Olivier', 'Bon etat', '1', 356, 3),
(128, '2024-05-13', 'Ampefiloha', 'n/a', 'TOP GUN', 'Ranaivoarimanana Olivier', 'Bon etat', '1', 157, 3),
(129, '2024-06-10', 'Ampefiloha', 'ITASY', 'TOP GUN', 'Rafalimanana EDIA', 'Bon etat', '1', 299, 3),
(130, '2024-06-10', 'Ampefiloha', 'ITASY', 'TOP GUN', 'Rafalimanana EDIA', 'Bon etat', '1', 77, 3),
(131, '2024-06-11', 'Ampefiloha', 'ITASY', 'TOP GUN', 'RAFALIMANANA Edia', 'Moyen', '1', 213, 1),
(132, '2024-06-11', 'Ampefiloha', 'ITASY', 'TOP GUN', 'RAFALIMANANA Edia', 'Moyen', '1', 180, 1),
(133, '2024-06-11', 'Ampefiloha', 'ITASY', 'TOP GUN', 'Rakotomalala Liantsoa', 'Bon état', '1', 174, 1),
(134, '2024-06-11', 'Ampefiloha', 'ITASY', 'TOP GUN', 'Rakotomalala Liantsoa', 'Bon état', '1', 76, 1),
(135, '2024-06-11', 'Ampefiloha', 'ITASY', 'TOP GUN', 'Rakotomalala Liantsoa', 'Bon état', '1', 296, 1);

-- --------------------------------------------------------

--
-- Structure de la table `superviseur`
--

CREATE TABLE `superviseur` (
  `id_sup` int(11) NOT NULL,
  `nom_sup` varchar(255) DEFAULT NULL,
  `prenom_sup` varchar(255) DEFAULT NULL,
  `matricule_sup` varchar(255) DEFAULT NULL,
  `cin_sup` varchar(255) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Structure de la table `tools`
--

CREATE TABLE `tools` (
  `id_tool` int(11) NOT NULL,
  `ref` varchar(255) DEFAULT NULL,
  `designation` varchar(255) DEFAULT NULL,
  `marque` varchar(255) DEFAULT NULL,
  `couleur` varchar(255) DEFAULT NULL,
  `Ref_gbl` varchar(255) DEFAULT NULL,
  `remarque` text DEFAULT NULL,
  `categorie` varchar(255) DEFAULT NULL,
  `id_user` int(11) DEFAULT NULL,
  `date_entree` varchar(255) DEFAULT NULL,
  `date_modification` varchar(255) DEFAULT NULL,
  `statut` varchar(255) DEFAULT NULL,
  `id_modificateur` int(11) DEFAULT NULL,
  `id_suppr` int(11) DEFAULT NULL,
  `garantie` varchar(50) DEFAULT NULL,
  `quantite` varchar(50) DEFAULT NULL,
  `type_tool` varchar(255) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `tools`
--

INSERT INTO `tools` (`id_tool`, `ref`, `designation`, `marque`, `couleur`, `Ref_gbl`, `remarque`, `categorie`, `id_user`, `date_entree`, `date_modification`, `statut`, `id_modificateur`, `id_suppr`, `garantie`, `quantite`, `type_tool`) VALUES
(1, '0906470', 'Perceuse magnetique', 'SIDAMO', 'Noir', 'OTL/GBL/BR/PRM/OO1', 'à réparer', '', 1, '2024', '', '', 0, 0, '3 ans', '1', 'Outillage-éléctrique'),
(2, '0906467', 'Perceuse magnetique', 'SIDAMO', 'Noir', 'OTL/GBL/BR/PRM/OO2', 'Très bon état', '', 1, '2024', '', '', 0, 0, '3 ans ', '1', 'Outillage-éléctrique'),
(3, '0906466', 'Perceuse magnetique', 'SIDAMO', 'Noir', 'OTL/GBL/BR/PRM/OO3', 'Très bon état', '', 1, '2024', '', '', 0, 0, '3 ans', '1', 'Outillage-éléctrique'),
(4, '0905983', 'Perceuse magnetique', 'SIDAMO', 'Noir', 'OTL/GBL/BR/PRM/OO4', 'Moyen', '', 1, '2024', '', 'sortie', 0, 0, '', '0', 'Outillage-éléctrique'),
(5, '1060016490', 'Perceuse magnetique', 'METABO', 'Vert-Noir', 'OTL/GBL/BR/PRM/OO5', 'Moyen', '', 1, '2024', '', 'sortie', 0, 0, '', '0', 'Outillage-éléctrique'),
(6, '1060016486', 'Perceuse magnetique', 'METABO N° 06', 'Vert-Noir', 'OTL/GBL/BR/PRM/OO6', 'MOYEN', '', 1, '2024', '', 'sortie', 0, 0, '', '0', 'Outillage-éléctrique'),
(7, '1060016487', 'Perceuse magnetique', 'METABO N° 03', 'Vert-Noir', 'OTL/GBL/BR/PRM/OO7', 'Problème : Contacteur, Vitesse de rotation', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage-éléctrique'),
(8, '20500117035', 'Perceuse magnetique', 'METABO N° 02', 'Vert-Noir', 'OTL/GBL/BR/PRM/008', 'Problème : source de démarrage', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage-éléctrique'),
(9, '20500117036', 'Perceuse magnetique', 'METABO N° 09', 'Vert-Noir', 'OTL/GBL/BR/PRM/OO9', 'Problème : Contacteur, vis sans tête manquants, languette manquants', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage-éléctrique'),
(10, '1060016491', 'Perceuse magnetique', 'METABO N° 04', 'Vert-Noir', 'OTL/GBL/BR/PRM/O10', 'Réparé', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage-éléctrique'),
(11, 'W230807009', 'Clé dynamométrique 1000 N.m', 'WITE', 'Gris', 'OTL/GBL/BR/CLD/O01', 'Moyen', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage'),
(12, 'W230807008', 'Clé dynamométrique 1000 N.m', 'WITE', 'Gris', 'OTL/GBL/BR/CLD/O02', 'Absence de bouchon', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage'),
(13, 'W20807006', 'Clé dynamométrique 1000 N.m', 'WITE', 'Gris', 'OTL/GBL/BR/CLD/O03', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage'),
(14, 'W230807004', 'Clé dynamométrique 1000 N.m', 'WITE', 'Gris', 'OTL/GBL/BR/CLD/O04', 'Moyen', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage'),
(15, 'W230807003', 'Clé dynamométrique 1000 N.m', 'WITE', 'Gris', 'OTL/GBL/BR/CLD/O05', 'Moyen', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage'),
(16, 'W230807005', 'Clé dynamométrique 1000 N.m', 'WITE', 'Gris', 'OTL/GBL/BR/CLD/O06', 'Moyen', '', 1, '2024', '', 'sortie', 0, 0, '', '0', 'Outillage'),
(17, 'OTL/GBL/BR/CLD/O07', 'Clé dynamométrique  210 N.m', 'HONEST', 'Gris', 'OTL/GBL/BR/CLD/O07', 'Moyen', '', 1, '2024', '', 'sortie', 0, 0, '', '0', 'Outillage'),
(18, 'OTL/GBL/BR/CLD/O08', 'Clé dynamométrique  210 N.m', 'HONEST', 'Gris', 'OTL/GBL/BR/CLD/O08', 'Moyen', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage'),
(19, 'AA3500104', 'Clé dynamométrique  500 N.m', 'DAREX', 'Gris et Vert', 'OTL/GBL/BR/CLD/009', 'Moyen', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage'),
(20, 'AA3500103', 'Clé dynamométrique  500 N.m', 'DAREX', 'Gris et Vert', 'OTL/GBL/BR/CLD/O10', 'Moyen', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage'),
(21, 'AA3500148', 'Clé dynamométrique  500 N.m', 'DAREX', 'Gris et Vert', 'OTL/GBL/BR/CLD/011', 'Moyen', '', 1, '2024', '', 'sortie', 0, 0, '', '0', 'Outillage'),
(22, 'W230807001', 'Clé dynamométrique  1500 N.m', 'WITE', 'Gris et Vert', 'OTL/GBL/BR/CLD/O12', 'BON', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage'),
(23, 'OTL/GBL/BR/CLD/O13', 'Clé dynamométrique  350 N.m', 'HONEST', 'Gris', 'OTL/GBL/BR/CLD/O13', 'Moyen', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage'),
(24, 'OTL/GBL/BR/CLD/O14', 'Clé dynamométrique  420 N.m', 'KSTOOLS', 'NOIR et ROUGE', 'OTL/GBL/BR/CLD/O14', 'Moyen', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage'),
(25, 'OTL/GBL/BR/CLD/O15', 'Clé dynamométrique  420 N.m', 'KSTOOLS', 'NOIR et ROUGE', 'OTL/GBL/BR/CLD/O15', 'Moyen', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage'),
(26, 'OTL/GBL/BR/CLD/O16', 'Clé dynamométrique  420 N.m', 'KSTOOLS', 'NOIR et ROUGE', 'OTL/GBL/BR/CLD/O16', 'Moyen', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage'),
(27, 'OTL/GBL/BR/CLD/O17', 'Clé dynamométrique  420 N.m', 'KSTOOLS', 'NOIR et ROUGE', 'OTL/GBL/BR/CLD/O17', 'Moyen', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage'),
(28, '201,705', 'Clé dynamométrique  800 N.m', 'PALMERA', 'NOIR et ROUGE', 'OTL/GBL/BR/CLD/O18', 'Mouvais', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage'),
(29, 'D231100016', 'Clé dynamométrique  600 N.m', 'DELIXI', 'Noit et Rouge', 'OTL/GBL/BR/CLD/O19', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage'),
(30, 'D231100028', 'Clé dynamométrique  600 N.m', 'DELIXI', 'Noit et Rouge', 'OTL/GBL/BR/CLD/O20', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage'),
(31, 'D231100087', 'Clé dynamométrique  600 N.m', 'DELIXI', 'Noit et Rouge', 'OTL/GBL/BR/CLD/O21', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage'),
(32, 'D231100011', 'Clé dynamométrique  600 N.m', 'DELIXI', 'Noit et Rouge', 'OTL/GBL/BR/CLD/O22', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage'),
(33, 'D231100030', 'Clé dynamométrique  600 N.m', 'DELIXI', 'Noit et Rouge', 'OTL/GBL/BR/CLD/O23', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage'),
(34, 'D231100027', 'Clé dynamométrique  600 N.m', 'DELIXI', 'Noit et Rouge', 'OTL/GBL/BR/CLD/O24', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage'),
(35, 'D231100104', 'Clé dynamométrique  600 N.m', 'DELIXI', 'Noit et Rouge', 'OTL/GBL/BR/CLD/O25', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage'),
(36, 'D231100017', 'Clé dynamométrique  600 N.m', 'DELIXI', 'Noit et Rouge', 'OTL/GBL/BR/CLD/O26', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage'),
(37, 'D231100012', 'Clé dynamométrique  600 N.m', 'DELIXI', 'Noit et Rouge', 'OTL/GBL/BR/CLD/O27', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage'),
(38, 'OTL/GBL/BR/CLD/O28', 'Clé dynamométrique  600 N.m', 'DELIXI', 'Noit et Rouge', 'OTL/GBL/BR/CLD/O28', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage'),
(39, 'AA3500170', 'Clé dynamométrique  500 N.m', 'DAREX', 'Gris et Vert', 'OTL/GBL/BR/CLD/O29', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage'),
(40, 'OTL/GBL/BR/CLD/030', 'Clé dynamométrique  aiguille 300 N.m', 'SATRA', 'Gris et noir', 'OTL/GBL/BR/CLD/O30', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage'),
(41, 'OTL/GBL/BR/CLD/031', 'Clé dynamométrique  aiguille 300 N.m', 'SATRA', 'Gris et noir', 'OTL/GBL/BR/CLD/O31', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage'),
(42, 'OTL/GBL/BR/CLD/032', 'Clé dynamométrique  aiguille 300 N.m', 'SATRA', 'Gris et noir', 'OTL/GBL/BR/CLD/O32', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage'),
(43, 'OTL/GBL/BR/CLD/033', 'Clé dynamométrique  aiguille 300 N.m', 'SATRA', 'Gris et noir', 'OTL/GBL/BR/CLD/O33', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage'),
(44, 'OTL/GBL/BR/CLD/034', 'Clé dynamométrique  aiguille 300 N.m', 'SATRA', 'Gris et noir', 'OTL/GBL/BR/CLD/O34', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage'),
(45, 'OTL/GBL/BR/CLD/035', 'Clé dynamométrique  aiguille 300 N.m', 'SATRA', 'Gris et noir', 'OTL/GBL/BR/CLD/O35', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage'),
(46, 'OTL/GBL/BR/CLD/036', 'Clé dynamométrique  aiguille 300 N.m', 'SATRA', 'Gris et noir', 'OTL/GBL/BR/CLD/O36', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage'),
(47, 'OTL/GBL/BR/CLD/037', 'Clé dynamométrique  aiguille 300 N.m', 'SATRA', 'Gris et noir', 'OTL/GBL/BR/CLD/O37', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage'),
(48, 'OTL/GBL/BR/CLD/038', 'Clé dynamométrique  aiguille 300 N.m', 'SATRA', 'Gris et noir', 'OTL/GBL/BR/CLD/O38', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage'),
(49, 'OTL/GBL/BR/CLD/039', 'Clé dynamométrique  aiguille 300 N.m', 'SATRA', 'Gris et noir', 'OTL/GBL/BR/CLD/O39', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage'),
(50, 'OTL/GBL/BR/CLD/040', 'Clé dynamométrique  aiguille 300 N.m', 'SATRA', 'Gris et noir', 'OTL/GBL/BR/CLD/O40', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage'),
(51, 'OTL/GBL/BR/CLD/041', 'Clé dynamométrique  aiguille 300 N.m', 'SATRA', 'Gris et noir', 'OTL/GBL/BR/CLD/O41', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage'),
(52, 'OTL/GBL/BR/CLD/042', 'Clé dynamométrique  aiguille 300 N.m', 'SATRA', 'Gris et noir', 'OTL/GBL/BR/CLD/O42', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage'),
(53, 'OTL/GBL/BR/CLD/043', 'Clé dynamométrique  aiguille 300 N.m', 'SATRA', 'Gris et noir', 'OTL/GBL/BR/CLD/O43', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage'),
(54, 'OTL/GBL/BR/CLD/044', 'Clé dynamométrique  aiguille 300 N.m', 'SATRA', 'Gris et noir', 'OTL/GBL/BR/CLD/O44', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage'),
(55, 'OTL/GBL/BR/CLD/045', 'Clé dynamométrique  aiguille 300 N.m', 'SATRA', 'Gris et noir', 'OTL/GBL/BR/CLD/O45', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage'),
(56, 'OTL/GBL/BR/CLD/046', 'Clé dynamométrique  aiguille 300 N.m', 'SATRA', 'Gris et noir', 'OTL/GBL/BR/CLD/O46', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage'),
(57, 'OTL/GBL/BR/CLD/047', 'Clé dynamométrique  aiguille 300 N.m', 'SATRA', 'Gris et noir', 'OTL/GBL/BR/CLD/O47', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage'),
(58, 'OTL/GBL/BR/CLD/048', 'Clé dynamométrique  aiguille 300 N.m', 'SATRA', 'Gris et noir', 'OTL/GBL/BR/CLD/O48', 'Bon', '', 1, '    2024', '', '', 0, 0, '', '1', 'Outillage'),
(59, 'OTL/GBL/BR/CLD/049', 'Clé dynamométrique  aiguille 300 N.m', 'SATRA', '', 'OTL/GBL/BR/CLD/O49', '', '', 1, '', '', '', 0, 0, '', '', 'Outillage'),
(60, 'OTL/GBL/BR/CLD/050', 'Clé dynamométrique  aiguille 300 N.m', 'SATRA', 'Gris et noir', 'OTL/GBL/BR/CLD/O50', 'Moyen', '', 1, '    2024', '', '', 0, 0, '', '1', 'Outillage'),
(61, 'OTL/GBL/BR/CLD/O51', 'Clé dynamométrique  1000 N.m', 'WITE', 'Gris-Vert', 'OTL/GBL/BR/CLD/O51', '', '', 1, '    2024', '', '', 0, 0, '', '1', 'Outillage'),
(62, 'OTL/GBL/BR/CLD/O52', 'Clé dynamométrique  350 N.m', 'HONEST', 'Gris', 'OTL/GBL/BR/CLD/O52', '', '', 1, '2024', '', 'sortie', 0, 0, '', '0', 'Outillage'),
(63, 'OTL/GBL/BR/CLD/O53', 'Clé dynamométrique 1500 N.m', 'DAREX', 'Gris-Vert', 'OTL/GBL/BR/CLD/O53', '', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage'),
(64, 'OTL/GBL/BR/CLD/O54', 'Clé dynamométrique 1500 N.m', 'WITE', 'Gris-vert', 'OTL/GBL/BR/CLD/O54', '', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage'),
(65, 'OTL/GBL/BR/CLD/O55', 'Clé dynamométrique 1000 N.m', 'WITE', 'Gris-vert', 'OTL/GBL/BR/CLD/O55', '', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage'),
(66, 'OTL/GBL/BR/CLD/O56', 'Clé dynamométrique 1000 N.m', 'WITE', 'Gris-vert', 'OTL/GBL/BR/CLD/O56', '', '', 1, '2024', '', 'sortie', 0, 0, '', '0', 'Outillage'),
(67, 'OTL/GBL/BR/CLD/O57', 'Clé dynamométrique 420 N.m', 'KSTOOLS', 'Noir-Rouge', 'OTL/GBL/BR/CLD/O57', '', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage'),
(68, 'OTL/GBL/BR/CLD/O58', 'Clé dynamométrique 500 N.m', 'DAREX', 'Gris-vert', 'OTL/GBL/BR/CLD/O58', '', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage'),
(69, 'ID 8508-2', 'Perceuse  électrique', 'INGCO', 'Jaune et Noir', 'OTL/GBL/BR/PRCE/O01', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage  électrique'),
(70, 'OTL/GBL/BR/PRCE/O02', 'Perceuse  électrique', 'BOSCH', 'Vert-Noir', 'OTL/GBL/BR/PRCE/O02', 'Bon', '', 1, '2024', '', 'sortie', 0, 0, '', '0', 'Outillage  électrique'),
(71, '2110086302', 'Perceuse  électrique', 'HONEST PRO', 'Vert-Noir', 'OTL/GBL/BR/PRCE/O03', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage  électrique'),
(72, '2281007304', 'Perceuse  chargeable', 'HONEST PRO', 'bleu-Noir', 'OTL/GBL/BR/PRCC/O00', 'Bon', '', 1, '02/04/2024', '', '', 0, 0, '', '1', 'Outillage  chargeable'),
(73, '20225560530', 'Perceuse  chargeable', 'INGCO', 'Jaune et Noir', 'OTL/GBL/BR/PRCC/O05', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage  chargeable'),
(74, '2281007304', 'Perceuse  chargeable', 'HONEST PRO', 'bleu-Noir', 'OTL/GBL/BR/PRCC/O06', 'Bon', '', 1, '02/04/2024', '', 'sortie', 0, 0, '', '1', 'Outillage  chargeable'),
(75, '2281007304', 'Perceuse  chargeable', 'HONEST PRO', 'bleu-Noir', 'OTL/GBL/BR/PRCC/O07', 'Bon', '', 1, '02/04/2024', '', 'sortie', 0, 0, '', '0', 'Outillage  chargeable'),
(76, 'OTL/GBL/BR/PRCC/O06', 'Perceuse  chargeable', 'HONEST PRO', 'bleu-Noir', 'OTL/GBL/BR/PRCC/O08', 'Bon', '', 1, '02/04/2024', '', 'sortie', 0, 0, '', '0', 'Outillage  chargeable'),
(77, 'OTL/GBL/BR/PRCC/O06', 'Perceuse  chargeable', 'HONEST PRO', 'bleu-Noir', 'OTL/GBL/BR/PRCC/O09', 'Bon', '', 1, '02/04/2024', '', 'sortie', 0, 0, '', '0', 'Outillage  chargeable'),
(78, 'OTL/GBL/BR/PRCC/O06', 'Perceuse  chargeable', 'HONEST PRO', 'bleu-Noir', 'OTL/GBL/BR/PRCC/O10', 'Bon', '', 1, '02/04/2024', '', 'sortie', 0, 0, '', '0', 'Outillage  chargeable'),
(79, 'OTL/GBL/BR/PRCC/O06', 'Perceuse  chargeable', 'HONEST PRO', 'bleu-Noir', 'OTL/GBL/BR/PRCC/O11', 'Bon', '', 1, '02/04/2024', '', '', 0, 0, '', '1', 'Outillage  chargeable'),
(80, 'OTL/GBL/BR/PRCC/O06', 'Perceuse  chargeable', 'HONEST PRO', 'bleu-Noir', 'OTL/GBL/BR/PRCC/O12', 'Bon', '', 1, '02/04/2024', '', '', 0, 0, '', '1', 'Outillage  chargeable'),
(81, 'OTL/GBL/BR/PRCC/O06', 'Perceuse  chargeable', 'HONEST PRO', 'bleu-Noir', 'OTL/GBL/BR/PRCC/O13', 'Bon', '', 1, '02/04/2024', '', '', 0, 0, '', '1', 'Outillage  chargeable'),
(82, '23030311', 'Perceuse Eléctrique', 'DINGQI', 'Jaune', 'OTL/GBL/BR/PRCE/O14', 'Moyen', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage Eléctrique'),
(83, 'OTL/GBL/BR/BLCC/O01', 'Bolt choc chargeable', 'Makita', 'Vert-Noir', 'OTL/GBL/BR/BLCC/O01', 'Moyen', '', 1, '2024', '', 'sortie', 0, 0, '', '0', 'Outillage  chargeable'),
(84, 'OTL/GBL/BR/BLCC/O02', 'Bolt choc chargeable', 'Makita', 'Vert-Noir', 'OTL/GBL/BR/BLCC/O02', 'Moyen', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage  chargeable'),
(85, '20036120111', 'Bolt choc chargeable', 'INGCO', 'Jaune et Noir', 'OTL/GBL/BR/BLCC/O03', 'Moyen', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage  chargeable'),
(86, '20036120150', 'Bolt choc chargeable', 'INGCO', 'Jaune et Noir', 'OTL/GBL/BR/BLCC/O04', 'Moyen', '', 1, '2024', '', 'sortie', 0, 0, '', '0', 'Outillage  chargeable'),
(87, 'OTL/GBL/BR/BLCC/O05', 'Bolt choc chargeable', 'MILWAUKEE', '', 'OTL/GBL/BR/BLCC/O05', 'Moyen', '', 1, '2024', '', 'sortie', 0, 0, '', '0', 'Outillage  chargeable'),
(88, 'OTL/GBL/BR/MLE/O02', 'Meuleuse chargeable  PM', 'DEWALT', 'Jaune et Noir', 'OTL/GBL/BR/MLC/O01', 'Moyen', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage  chargeable'),
(89, '2110074301', 'Meuleuse electrique    PM', 'HONEST', 'Rouge et Noir', 'OTL/GBL/BR/MLE/O02', 'Moyen', '', 1, '2024', '', 'sortie', 0, 0, '', '0', 'Outillage  ELECTRIQUE'),
(90, '2059111305', 'Meuleuse electrique    PM', 'HONEST PLUS', 'Rouge et Noir', 'OTL/GBL/BR/MLE/O03', 'Mauvais', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage  ELECTRIQUE'),
(91, '1881022301', 'Meuleuse electrique    PM', 'HONST', 'Rouge et Noir', 'OTL/GBL/BR/MLE/O04', 'Mauvais', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage  ELECTRIQUE'),
(92, 'OTL/GBL/BR/MLE/O05', 'Meuleuse electrique    GM', 'EKO MAXX', 'Vert-Noir', 'OTL/GBL/BR/MLE/O05', 'Mauvais', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage  ELECTRIQUE'),
(93, 'OTL/GBL/BR/MLE/O06', 'Meuleuse electrique    GM', 'DEWILT', 'Jaune et Noir', 'OTL/GBL/BR/MLE/O06', 'Mauvais', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage  ELECTRIQUE'),
(94, 'WST2238', 'Meuleuse electrique    GM', 'WORKSITE', 'Jaune et Noir', 'OTL/GBL/BR/MLE/O07', 'Mauvais', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage  ELECTRIQUE'),
(95, '20019671142', 'Meuleuse electrique    GM', 'INGCO', 'Jaune et Noir', 'OTL/GBL/BR/MLE/O08', 'Mauvais', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage  ELECTRIQUE'),
(96, 'WST2224', 'Meuleuse electrique    GM', 'WORKSITE', 'Jaune et Noir', 'OTL/GBL/BR/MLE/O09', 'Moyen', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage ELECTRIQUE'),
(97, 'HT-786486', 'Post soudire electrique   ', 'HONST', 'Vert-Noir', 'OTL/GBL/BR/PSTS/O01', 'Mauvais', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage  ELECTRIQUE'),
(98, 'OTL/GBL/BR/BRC/O01', 'Balance electronique', '/', 'bleu', 'OTL/GBL/BR/BRC/O01', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage  ELECTRIQUE'),
(99, 'OTL/GBL/BR/BTD/O01', 'Boîte à douille 8-32 PM', '/', 'Jaune ', 'OTL/GBL/BR/BTD/O01', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage '),
(100, 'OTL/GBL/BR/BTD/O02', 'Boîte à douille 8-32 GM', '/', 'Jaune ', 'OTL/GBL/BR/BTD/O02', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage '),
(101, 'OTL/GBL/BR/BTD/O03', 'Boîte à douille 8-32 GM', '/', 'Jaune ', 'OTL/GBL/BR/BTD/O03', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage '),
(102, 'OTL/GBL/BR/BTD/O04', 'Boîte à douille 8-32 PM', '/', 'Jaune ', 'OTL/GBL/BR/BTD/O04', 'Bon', '', 1, '2024', '', 'sortie', 0, 0, '', '0', 'Outillage '),
(103, 'OTL/GBL/BR/BTD/O05', 'Boîte à douille 8-32 PM', '/', 'Jaune', 'OTL/GBL/BR/BTD/O05', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage'),
(104, 'OTL/GBL/BR/CLAD/O01', 'Boîte à clé-douille ', '/', 'Vert', 'OTL/GBL/BR/CLAD/O01', 'Moyen', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage '),
(105, 'OTL/GBL/BR/CLAD/O02', 'Boîte à clé-douille ', '/', 'Vert', 'OTL/GBL/BR/CLAD/O02', 'Moyen', '', 1, '2024', '', 'sortie', 0, 0, '', '0', 'Outillage '),
(106, 'TD-106', 'Théodolite', 'TOPCON', 'Jaune', 'OTL/GBL/BR/TDL/O01', 'Bon', '', 1, '2024', '', 'sortie', 0, 0, '', '0', 'Equipement Topo'),
(107, '727587', 'Mire', '/', 'Gris', 'OTL/GBL/BR/MR/O01', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Equipement Topo'),
(108, 'OTL/GBL/BR/MR/O02', 'Mire', '/', 'Gris-Rouge', 'OTL/GBL/BR/MR/O02', 'Bon', '', 1, '2024', '', 'sortie', 0, 0, '', '0', 'Equipement Topo'),
(109, 'OTL/GBL/BR/TRP/O01', 'Triple Pied', 'STTLOC', 'Orange', 'OTL/GBL/BR/TRP/O01', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Equipement Topo'),
(110, 'OTL/GBL/BR/TRP/O02', 'Triple Pied', '/', 'Rouge', 'OTL/GBL/BR/TRP/O02', 'Bon', '', 1, '2024', '', 'sortie', 0, 0, '', '0', 'Equipement Topo'),
(111, 'OTL/GBL/BR/TSTB/O01', 'Scléromètre', '/', 'Gris', 'OTL/GBL/BR/TSTB/O01', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage'),
(112, 'OTL/GBL/BR/TSTB/O02', 'Scléromètre', '/', 'Gris', 'OTL/GBL/BR/TSTB/O02', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage'),
(113, 'OTL/GBL/BR/MSRT/O01', 'Mesure de terre', 'SZBJ', 'Noir-Jaune', 'OTL/GBL/BR/MSRT/O01', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage'),
(114, 'BJ221243053', 'Mesure de terre', 'SZBJ', 'Noir-Jaune', 'OTL/GBL/BR/MSRT/O02', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage'),
(115, 'OTL/GBL/BR/CNV/O01', 'Convertisseur 12V', 'BKPEX', 'Rouge-noir', 'OTL/GBL/BR/CNV/O01', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage-éléctrique'),
(116, 'OTL/GBL/BR/CNV/O02', 'Convertisseur 12V', 'SANTOELECT', 'Gris', 'OTL/GBL/BR/CNV/O02', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage-éléctrique'),
(117, '22012934', 'Lever Block', '/', 'Orange', 'OTL/GBL/BR/LVB/O01', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Equipement'),
(118, '22012917', 'Lever Block', '/', 'Orange', 'OTL/GBL/BR/LVB/O02', 'Bon', '', 1, '2024', '', 'sortie', 0, 0, '', '0', 'Equipement'),
(119, '22013141', 'Lever Block', '/', 'Orange', 'OTL/GBL/BR/LVB/O03', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Equipement'),
(120, 'F267301856', 'Lever Block', '/', 'Jaune', 'OTL/GBL/BR/LVB/O04', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Equipement'),
(121, 'F267301905', 'Lever Block', '/', 'Jaune', 'OTL/GBL/BR/LVB/O05', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Equipement'),
(122, 'F267302013', 'Lever Block', '/', 'Jaune', 'OTL/GBL/BR/LVB/O06', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Equipement'),
(123, 'F267301835', 'Lever Block', '/', 'Jaune', 'OTL/GBL/BR/LVB/O07', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Equipement'),
(124, 'F267301889', 'Lever Block', '/', 'Jaune', 'OTL/GBL/BR/LVB/O08', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Equipement'),
(125, 'F267301833', 'Lever Block', '/', 'Jaune', 'OTL/GBL/BR/LVB/O09', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Equipement'),
(126, 'F267301862', 'Lever Block', '/', 'Jaune', 'OTL/GBL/BR/LVB/O10', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Equipement'),
(127, 'OTL/GBL/BR/CL13', 'Clé 13', '/', 'Gris', 'OTL/GBL/BR/CL13', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage'),
(128, 'OTL/GBL/BR/CL16', 'Clé16', '/', 'Gris', 'OTL/GBL/BR/CL16', '', '', 1, '2024', '', '', 0, 0, '', '3', 'Outillage'),
(129, 'OTL/GBL/BR/CL17', 'Clé17', '/', 'Gris', 'OTL/GBL/BR/CL17', '', '', 1, '2024', '', '', 0, 0, '', '2', 'Outillage'),
(130, 'OTL/GBL/BR/CL18', 'Clé18', '/', 'Gris', 'OTL/GBL/BR/CL18', '', '', 1, '2024', '', 'sortie', 0, 0, '', '0', 'Outillage'),
(131, 'OTL/GBL/BR/CL19', 'Clé19', '/', 'Gris', 'OTL/GBL/BR/CL19', '', '', 1, '2024', '', 'sortie', 0, 0, '', '4', 'Outillage'),
(132, 'OTL/GBL/BR/CL22', 'Clé22', '/', 'Gris', 'OTL/GBL/BR/CL22', '', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage'),
(133, 'OTL/GBL/BR/CL24', 'Clé24', '/', 'Gris', 'OTL/GBL/BR/CL24', '', '', 1, '2024', '', 'sortie', 0, 0, '', '4', 'Outillage'),
(134, 'OTL/GBL/BR/CL25', 'Clé25', '/', 'Gris', 'OTL/GBL/BR/CL25', '', '', 1, '2024', '', '', 0, 0, '', '2', 'Outillage'),
(135, 'OTL/GBL/BR/CL26', 'Clé26', '/', 'Gris', 'OTL/GBL/BR/CL26', '', '', 1, '2024', '', '', 0, 0, '', '6', 'Outillage'),
(136, 'OTL/GBL/BR/CL28', 'Clé28', '/', 'Gris', 'OTL/GBL/BR/CL28', '', '', 1, '2024', '', '', 0, 0, '', '6', 'Outillage'),
(137, 'OTL/GBL/BR/CL30', 'Clé30', '/', 'Gris', 'OTL/GBL/BR/CL30', '', '', 1, '2024', '', 'sortie', 0, 0, '', '6', 'Outillage'),
(138, 'OTL/GBL/BR/CL32', 'Clé32', '/', 'Gris', 'OTL/GBL/BR/CL32', '', '', 1, '2024', '', '', 0, 0, '', '3', 'Outillage'),
(139, 'OTL/GBL/BR/CL36', 'Clé36', '/', 'Gris', 'OTL/GBL/BR/CL36', '', '', 1, '2024', '', '', 0, 0, '', '11', 'Outillage'),
(140, 'OTL/GBL/BR/CL46', 'Clé46', '/', 'Gris', 'OTL/GBL/BR/CL46', '', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage'),
(141, 'OTL/GBL/BR/CLB16', 'Clé à bougie 16mm', '/', 'Gris-Rouge', 'OTL/GBL/BR/CLB16', '', '', 1, '2024', '', '', 0, 0, '', '3', 'Outillage'),
(142, 'OTL/GBL/BR/DOU12', 'Douille 12 mm', '/', 'Noir', 'OTL/GBL/BR/DOU12', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage'),
(143, 'OTL/GBL/BR/DOU14', 'Douille 14mm', '/', 'Noir', 'OTL/GBL/BR/DOU14', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage'),
(144, 'OTL/GBL/BR/DOU19', 'Douille 19 mm', '/', 'Noir', 'OTL/GBL/BR/DOU19', 'Bon', '', 1, '2024', '', '', 0, 0, '', '5', 'Outillage'),
(145, 'OTL/GBL/BR/DOU24', 'Douille 24 mm', '/', 'Noir', 'OTL/GBL/BR/DOU24', 'Moyen', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage'),
(146, 'OTL/GBL/BR/DOU30', 'Douille 30 mm', '/', 'Gris', 'OTL/GBL/BR/DOU30', 'Bon', '', 1, '2024', '', '', 0, 0, '', '2', 'Outillage'),
(147, 'OTL/GBL/BR/DOU36', 'Douille 36 mm', '/', 'Gris', 'OTL/GBL/BR/DOU36', 'Bon', '', 1, '2024', '', 'sortie', 0, 0, '', '6', 'Outillage'),
(148, 'OTL/GBL/BR/DOU41', 'Douille 41 mm', '/', 'Noir', 'OTL/GBL/BR/DOU41', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage'),
(149, 'OTL/GBL/BR/DOU46', 'Douille 46 mm', '/', 'Gris', 'OTL/GBL/BR/DOU46', 'Bon', '', 1, '2024', '', '', 0, 0, '', '3', 'Outillage'),
(150, 'OTL/GBL/BR/RDGM', 'Réducteur GM', '/', 'Noir', 'OTL/GBL/BR/RDGM', 'Bon', '', 1, '2024', '', 'sortie', 0, 0, '', '3', 'Outillage'),
(151, 'OTL/GBL/BR/RDPM', 'Réducteur PM', '/', 'Noir', 'OTL/GBL/BR/RDPM', 'Bon', '', 1, '2024', '', 'sortie', 0, 0, '', '4', 'Outillage'),
(152, 'OTL/GBL/BR/PL/001', 'Poulie', '/', 'Rouge', 'OTL/GBL/BR/PL/001', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Equipement'),
(153, 'OTL/GBL/BR/PL/002', 'Poulie', '/', 'Rouge', 'OTL/GBL/BR/PL/002', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Equipement'),
(154, 'OTL/GBL/BR/PL/003', 'Poulie', '/', 'Rouge', 'OTL/GBL/BR/PL/003', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Equipement'),
(155, 'OTL/GBL/BR/CLMT', 'Clé Molette', '/', 'Gris-Rouge', 'OTL/GBL/BR/CLMT', 'Bon', '', 1, '2024', '', '', 0, 0, '', '3', 'Outillage'),
(156, 'OTL/GBL/BR/CLL/001', 'Clé allen', '/', 'Orange-Noir', 'OTL/GBL/BR/CLL/001', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage'),
(157, 'OTL/GBL/BR/PNCC', '¨Pince coupante', '/', '', 'OTL/GBL/BR/PNCC', 'Bon', '', 1, '2024', '', 'sortie', 0, 0, '', '2', 'Outillage'),
(158, 'OTL/GBL/BR/PNCU', 'Pince Universelle', '/', 'Rouge-noir', 'OTL/GBL/BR/PNCU', 'Bon', '', 1, '2024', '', 'sortie', 0, 0, '', '0', 'Outillage'),
(159, 'OTL/GBL/BR/MRT', 'Marteau', '/', '', 'OTL/GBL/BR/MRT', 'Bon', '', 1, '2024', '', 'sortie', 0, 0, '', '3', 'Outillage'),
(160, 'OTL/GBL/BR/PNCS/001', 'Pince à sertir', 'TOPRONET', 'Rouge-noir', 'OTL/GBL/BR/PNCS/001', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage'),
(161, 'OTL/GBL/BR/PNCS/002', 'Pince à sertir', '/', 'Jaune-Noir', 'OTL/GBL/BR/PNCS/002', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage'),
(162, 'OTL/GBL/BR/TRVM', 'Tourne vis mixte', '/', '', 'OTL/GBL/BR/TRVM', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage'),
(163, 'OTL/GBL/BR/TRVPL', 'Tourne vis Plate', '/', '', 'OTL/GBL/BR/TRVPL', 'Bon', '', 1, '2024', '', 'sortie', 0, 0, '', '0', 'Outillage'),
(164, 'OTL/GBL/BR/BRIN', 'Burin', '/', '', 'OTL/GBL/BR/BRIN', 'Bon', '', 1, '2024', '', '', 0, 0, '', '2', 'Outillage'),
(165, 'OTL/GBL/BR/EQR/001', 'Equerre Menusier', 'TOTAL', 'Vert-Gris', 'OTL/GBL/BR/EQR/001', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage'),
(166, 'OTL/GBL/BR/EQR/002', 'Equerre Menusier', '/', 'Gris', 'OTL/GBL/BR/EQR/002', 'Bon', '', 1, '2024', '', 'sortie', 0, 0, '', '0', 'Outillage'),
(167, 'OTL/GBL/BR/EQR/003', 'Equerre Menusier', '/', 'Gris', 'OTL/GBL/BR/EQR/003', 'Bon', '', 1, '24/04/2024', '', '', 0, 0, '', '1', 'Outillage'),
(168, 'ZL200820165715,2', 'Chalumeau', 'KOMANS', 'Jaune', 'OTL/GBL/BR/CHLM/001', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage'),
(169, '2010053304', 'Soffleur Eléctrique', 'HONESTPLUS', 'Rouge', 'OTL/GBL/BR/SFLE/002', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage-éléctrique'),
(170, '2010053304', 'Soffleur Eléctrique', 'HONESTPLUS', 'Rouge', 'OTL/GBL/BR/SFLE/003', 'Mauvais', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage-éléctrique'),
(171, 'OTL/GBL/BR/DECA/001', 'Décamètre 50M', 'GANGCHEN', 'Jaune', 'OTL/GBL/BR/DECA/001', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage'),
(172, 'OTL/GBL/BR/DECA/002', 'Décamètre 50M', 'GANGCHEN', 'Jaune', 'OTL/GBL/BR/DECA/002', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage'),
(173, 'OTL/GBL/BR/DECA/003', 'Décamètre 50M', 'GANGCHEN', 'Jaune', 'OTL/GBL/BR/DECA/003', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage'),
(174, 'OTL/GBL/BR/DECA/004', 'Décamètre 50M', 'GANGCHEN', 'Jaune', 'OTL/GBL/BR/DECA/004', 'Bon', '', 1, '2024', '', 'sortie', 0, 0, '', '0', 'Outillage'),
(175, 'OTL/GBL/BR/DECA/005', 'Décamètre 50M', 'GANGCHEN', 'Jaune', 'OTL/GBL/BR/DECA/005', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage'),
(176, 'OTL/GBL/BR/DECA/006', 'Décamètre 50M', 'GANGCHEN', 'Jaune', 'OTL/GBL/BR/DECA/006', 'Bon', '', 1, '2024', '', 'sortie', 0, 0, '', '0', 'Outillage'),
(177, 'OTL/GBL/BR/DECA/007', 'Décamètre 50M', 'GANGCHEN', 'Jaune', 'OTL/GBL/BR/DECA/007', 'Bon', '', 1, '2024', '', 'sortie', 0, 0, '', '0', 'Outillage'),
(178, 'OTL/GBL/BR/DECA/008', 'Décamètre 50M', 'GANGCHEN', 'Jaune', 'OTL/GBL/BR/DECA/008', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage'),
(179, 'OTL/GBL/BR/DECA/009', 'Décamètre 50M', 'GANGCHEN', 'Jaune', 'OTL/GBL/BR/DECA/009', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage'),
(180, 'OTL/GBL/BR/DECA/010', 'Décamètre 30M', 'MAXX', 'Bleu', 'OTL/GBL/BR/DECA/010', 'Moyen', '', 1, '2024', '', 'sortie', 0, 0, '', '0', 'Outillage'),
(181, 'OTL/GBL/BR/DECA/011', 'Décamètre 100M', 'INGCO', 'Jaune', 'OTL/GBL/BR/DECA/011', 'Bon', '', 1, '2024', '', 'sortie', 0, 0, '', '0', 'Outillage'),
(182, 'OTL/GBL/BR/DECA/012', 'Décamètre 100M', 'INGCO', 'Jaune', 'OTL/GBL/BR/DECA/012', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage'),
(183, 'OTL/GBL/BR/DECA/013', 'Décamètre 50M', 'MAXX', 'Bleu', 'OTL/GBL/BR/DECA/013', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage'),
(184, 'OTL/GBL/BR/DECA/014', 'Décamètre 50M', 'MAXX', 'Bleu', 'OTL/GBL/BR/DECA/014', 'Bon', '', 1, '2024', '', 'sortie', 0, 0, '', '0', 'Outillage'),
(185, 'OTL/GBL/BR/DECA/015', 'Décamètre 50M', 'MAXX', 'Bleu', 'OTL/GBL/BR/DECA/015', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage'),
(186, 'OTL/GBL/BR/MTRR/001', 'Mètre Ruban 10M', 'INGCO', 'Noir-Jaune', 'OTL/GBL/BR/MTRR/001', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage'),
(187, 'OTL/GBL/BR/MTRR/002', 'Mètre Ruban 8M', 'DEXTER', 'bleu-Noir', 'OTL/GBL/BR/MTRR/002', 'Mauvais', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage'),
(188, 'OTL/GBL/BR/MTRR/003', 'Mètre Ruban 3M', '/', 'Noir-Jaune', 'OTL/GBL/BR/MTRR/003', 'Moyen', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage'),
(189, 'OTL/GBL/BR/MTRR/004', 'Mètre Ruban 10M', 'INGCO', 'Noir-Jaune', 'OTL/GBL/BR/MTRR/004', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage'),
(190, 'OTL/GBL/BR/MTRR/005', 'Mètre Ruban 7m5', 'XINCHEN', 'Jaune', 'OTL/GBL/BR/MTRR/005', 'Bon', '', 1, '20/04/2024', '', 'sortie', 0, 0, '', '0', 'Outillage'),
(191, 'ML0002-75', 'Mètre Ruban 7m5', 'MING LI', 'Jaune', 'OTL/GBL/BR/MTRR/006', 'Bon', '', 1, '24/04/2024', '', '', 0, 0, '', '1', ''),
(192, 'OTL/GBL/BR/LHT001', 'Leeb Hardness Tester', '/', 'Bleu', 'OTL/GBL/BR/LHT/001', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage'),
(193, 'OTL/GBL/BR/CTM/001', 'CoatingThickness Meter', '/', 'Vert', 'OTL/GBL/BR/CTM/001', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage'),
(194, 'OTL/GBL/BR/PACM', 'Pied à coulisse Mecanique', '/', 'Gris', 'OTL/GBL/BR/PACM', 'Bon', '', 1, '2024', '', '', 0, 0, '', '3', 'Outillage'),
(195, 'EQP/GBL/BR/MAN4T75', 'Mani 4T75', '/', 'Gris-bleu', 'EQP/GBL/BR/MAN4T75', 'Bon', '', 1, '2024', '', '', 0, 0, '', '26', 'Equipement'),
(196, 'EQP/GBL/BR/MAN3T25', 'Mani 3T25', '/', 'Gris-bleu', 'EQP/GBL/BR/MAN3T25', 'Bon', '', 1, '2024', '', '', 0, 0, '', '3', 'Equipement'),
(197, 'EQP/GBL/BR/MAN3T1Q', 'Mani 3T1/4', '/', 'Gris', 'EQP/GBL/BR/MAN3T1Q', 'Bon', '', 1, '2024', '', 'sortie', 0, 0, '', '27', 'Equipement'),
(198, 'EQP/GBL/BR/MAN4T3Q', 'Mani 4T3Q', '/', 'Gris', 'EQP/GBL/BR/MAN4T3Q', 'Bon', '', 1, '2024', '', '', 0, 0, '', '17', 'Equipement'),
(199, 'EQP/GBL/BR/MANF1T8', 'Mani fileté 1T8 M24', '/', 'Gris', 'EQP/GBL/BR/MANF1T8', 'Bon', '', 1, '2024', '', '', 0, 0, '', '4', 'Equipement'),
(200, 'EQP/GBL/BR/MANF0T7', 'Mani fileté 0T7 M16', '/', 'Gris', 'EQP/GBL/BR/MANF0T7', 'Bon', '', 1, '2024', '', '', 0, 0, '', '8', 'Equipement'),
(201, 'EQP/GBL/BR/SL1T2M5', 'Sling 1T2M5', '/', 'Violet', 'EQP/GBL/BR/SL1T2M5', 'Moyen', '', 1, '2024', '', '', 0, 0, '', '3', 'Equipement'),
(202, 'EQP/GBL/BR/SLJ', 'Sling Jaune', '/', 'Jaune', 'EQP/GBL/BR/SLJ', 'Moyen', '', 1, '2024', '', '', 0, 0, '', '3', 'Equipement'),
(203, 'EQP/GBL/BR/SLETR', 'Etrier', '/', 'Noir-Rouge', 'EQP/GBL/BR/SLETR', 'Moyen', '', 1, '2024', '', '', 0, 0, '', '2', 'Equipement'),
(204, 'EQP/GBL/BR/CBL', 'Cable à tête rouge', '/', 'Gris-Rouge', 'EQP/GBL/BR/CBL', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Equipement'),
(205, 'GBL/BR/GBRT/001', 'Gear Bag tools', 'GRAVITY', 'Noir', 'GBL/BR/GBRT/001', 'Moyen', '', 1, '2024', '', '', 0, 0, '', '1', 'Equipement'),
(206, 'GBL/BR/GBRT/002', 'Gear Bag tools', 'GRAVITY', 'Noir', 'GBL/BR/GBRT/002', 'Moyen', '', 1, '2024', '', '', 0, 0, '', '1', 'Equipement'),
(207, 'GBL/BR/GBRT/003', 'Gear Bag tools', 'GRAVITY', 'Noir', 'GBL/BR/GBRT/003', 'Moyen', '', 1, '2024', '', 'sortie', 0, 0, '', '0', 'Equipement'),
(208, 'GBL/BR/GBRT/004', 'Gear Bag tools', 'GRAVITY', 'Noir', 'GBL/BR/GBRT/004', 'Moyen', '', 1, '2024', '', '', 0, 0, '', '1', 'Equipement'),
(209, 'GBL/BR/GBRT/005', 'Gear Bag tools', 'GRAVITY', 'Noir', 'GBL/BR/GBRT/005', 'Moyen', '', 1, '2024', '', 'sortie', 0, 0, '', '0', 'Equipement'),
(210, 'GBL/BR/GBRT/006', 'Gear Bag tools', 'GRAVITY', 'Noir', 'GBL/BR/GBRT/006', 'Moyen', '', 1, '2024', '', '', 0, 0, '', '1', 'Equipement'),
(211, 'EQP/GBL/BR/GBRK/001', 'Gear Bag Rescue Kit', 'GRAVITY', 'Noir', 'EQP/GBL/BR/GBRK/001', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Equipement'),
(212, 'EQP/GBL/BR/GBRK/002', 'Gear Bag Rescue Kit', 'GRAVITY', 'Rouge', 'EQP/GBL/BR/GBRK/002', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Equipement'),
(213, 'EQP/GBL/BR/SL2T2M', 'Sling 2T2M', '/', 'Vert', 'EQP/GBL/BR/SL2T2M', 'Bon', '', 1, '2024', '', 'sortie', 0, 0, '', '28', 'Equipement'),
(214, 'EQP/GBL/BR/SL2T3M', 'Sling 2T3M', '/', 'Vert', 'EQP/GBL/BR/SL2T3M', 'Bon', '', 1, '2024', '', 'sortie', 0, 0, '', '3', 'Equipement'),
(215, 'EQP/GBL/BR/SL2T1M', 'Sling 2T1M', '/', 'Vert', 'EQP/GBL/BR/SL2T1M', 'Bon', '', 1, '2024', '', 'sortie', 0, 0, '', '0', 'Equipement'),
(216, 'EQP/GBL/BR/SL1T1M', 'Sling 1T1M', '/', 'Violet', 'EQP/GBL/BR/SL1T1M', 'Bon', '', 1, '2024', '', '', 0, 0, '', '4', 'Equipement'),
(217, 'EQP/GBL/BR/GIPALU9/001', 'Gin Pole Accessories9', 'GNS SOLUTION', 'Noir', 'EQP/GBL/BR/GIPALU9/001', 'Moyen', '', 1, '2024', '', '', 0, 0, '', '1', 'Equipement'),
(218, 'EQP/GBL/BR/GIPALU9/002', 'Gin Pole Accessories9', 'GNS SOLUTION', 'Noir', 'EQP/GBL/BR/GIPALU9/002', 'Moyen', '', 1, '2024', '', '', 0, 0, '', '1', 'Equipement'),
(219, 'EQP/GBL/BR/GIPALU9/003', 'Gin Pole Accessories9', 'GNS SOLUTION', 'Noir', 'EQP/GBL/BR/GIPALU9/003', 'Moyen', '', 1, '2024', '', '', 0, 0, '', '1', 'Equipement'),
(220, 'EQP/GBL/BR/GIPALU9/004', 'Gin Pole Accessories9', 'GNS SOLUTION', 'Noir', 'EQP/GBL/BR/GIPALU9/004', 'Moyen', '', 1, '2024', '', '', 0, 0, '', '1', 'Equipement'),
(221, 'EQP/GBL/BR/GIPSTE12/001', 'Gin Pole Accessories12', 'GNS SOLUTION', 'Noir', 'EQP/GBL/BR/GIPSTE12/001', 'Moyen', '', 1, '2024', '', '', 0, 0, '', '1', 'Equipement'),
(222, 'EQP/GBL/BR/GRG/001', 'Gear Bag GM', 'GRAVITY', 'Noir', 'EQP/GBL/BR/GRG/001', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Equipement'),
(223, 'EQP/GBL/BR/GRG/002', 'Gear Bag GM', 'GRAVITY', 'Noir', 'EQP/GBL/BR/GRG/002', 'Moyen', '', 1, '2024', '', '', 0, 0, '', '1', 'Equipement'),
(224, 'EQP/GBL/BR/GRG/003', 'Gear Bag GM', 'GRAVITY', 'Noir', 'EQP/GBL/BR/GRG/003', 'Moyen', '', 1, '2024', '', '', 0, 0, '', '1', 'Equipement'),
(225, 'EQP/GBL/BR/GRG/004', 'Gear Bag GM', 'GRAVITY', 'Noir', 'EQP/GBL/BR/GRG/004', 'Bon', '', 1, '2024', '', 'sortie', 0, 0, '', '0', 'Equipement'),
(226, '2159', 'Poulie 5KN', 'CAMP', 'Gris-Rouge', 'EQP/GBL/PL5KN/001', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Equipement'),
(227, '2159', 'Poulie 5KN', 'CAMP', 'Gris-Rouge', 'EQP/GBL/PL5KN/002', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Equipement'),
(228, '2159', 'Poulie 5KN', 'CAMP', 'Gris-Rouge', 'EQP/GBL/PL5KN/003', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Equipement'),
(229, '2159', 'Poulie 5KN', 'CAMP', 'Gris-Rouge', 'EQP/GBL/PL5KN/004', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Equipement'),
(230, '2159', 'Poulie 5KN', 'CAMP', 'Gris-Rouge', 'EQP/GBL/PL5KN/005', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Equipement'),
(231, '2159', 'Poulie 5KN', 'CAMP', 'Gris-Rouge', 'EQP/GBL/PL5KN/006', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Equipement'),
(232, '2159', 'Poulie 5KN', 'CAMP', 'Gris-Rouge', 'EQP/GBL/PL5KN/007', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Equipement'),
(233, '2159', 'Poulie 5KN', 'CAMP', 'Gris-Rouge', 'EQP/GBL/PL5KN/008', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Equipement'),
(234, '2159', 'Poulie 5KN', 'CAMP', 'Gris-Rouge', 'EQP/GBL/PL5KN/009', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Equipement'),
(235, '2159', 'Poulie 5KN', 'CAMP', 'Gris-Rouge', 'EQP/GBL/PL5KN/010', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Equipement'),
(236, '2159', 'Poulie 5KN', 'CAMP', 'Gris-Rouge', 'EQP/GBL/PL5KN/011', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Equipement'),
(237, '0999', 'Descender Goblin', 'CAMP', 'Rouge', 'EQP/GBL/DSC/001', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Equipement'),
(238, '0999', 'Descender Goblin', 'CAMP', 'Rouge', 'EQP/GBL/DSC/002', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Equipement'),
(239, '0999', 'Descender Goblin', 'CAMP', 'Rouge', 'EQP/GBL/DSC/003', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Equipement'),
(240, '0999', 'Descender Goblin', 'CAMP', 'Rouge', 'EQP/GBL/DSC/004', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Equipement'),
(241, '0999', 'Descender Goblin', 'CAMP', 'Noir', 'EQP/GBL/DSC/005', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Equipement'),
(242, '0999', 'Descender Goblin', 'CAMP', 'Noir', 'EQP/GBL/DSC/006', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Equipement'),
(243, '0999', 'Descender Goblin', 'CAMP', 'Noir', 'EQP/GBL/DSC/007', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Equipement'),
(244, '0999', 'Descender Goblin', 'CAMP', 'Noir', 'EQP/GBL/DSC/008', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Equipement'),
(245, '/', 'Poulie 3T2', '/', 'Jaune', 'NWPL3/GBL/001', 'Bon', '', 1, '2024', '', 'sortie', 0, 0, '', '0', 'Equipement'),
(246, '/', 'Poulie 3T2', '/', 'Jaune', 'NWPL3/GBL/002', 'Bon', '', 1, '2024', '', 'sortie', 0, 0, '', '0', 'Equipement'),
(247, '/', 'Poulie 3T2', '/', 'Jaune', 'NWPL3/GBL/003', 'Bon', '', 1, '2024', '', 'sortie', 0, 0, '', '0', 'Equipement'),
(248, '/', 'Poulie 3T2', '/', 'Jaune', 'NWPL3/GBL/004', 'Bon', '', 1, '2024', '', 'sortie', 0, 0, '', '0', 'Equipement'),
(249, '/', 'Poulie 3T2', '/', 'Jaune', 'NWPL3/GBL/005', 'Bon', '', 1, '2024', '', 'sortie', 0, 0, '', '0', 'Equipement'),
(250, '/', 'Poulie 3T2', '/', 'Jaune', 'NWPL3/GBL/009', 'Bon', '', 1, '2024', '', 'sortie', 0, 0, '', '0', 'Equipement'),
(251, '/', 'Poulie 3T2', '/', 'Jaune', 'NWPL3/GBL/010', 'Bon', '', 1, '2024', '', 'sortie', 0, 0, '', '0', 'Equipement'),
(252, '/', 'Poulie 3T2', '/', 'Jaune', 'NWPL3/GBL/011', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Equipement'),
(253, '/', 'Poulie 3T2', '/', 'Jaune', 'NWPL3/GBL/012', 'Bon', '', 1, '2024', '', 'sortie', 0, 0, '', '0', 'Equipement'),
(254, '/', 'Poulie 3T2', '/', 'Jaune', 'NWPL3/GBL/013', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Equipement'),
(255, '/', 'Poulie 3T2', '/', 'Jaune', 'NWPL3/GBL/014', 'Bon', '', 1, '2024', '', 'sortie', 0, 0, '', '0', 'Equipement'),
(256, '/', 'Poulie 3T2', '/', 'Jaune', 'NWPL3/GBL/015', 'Bon', '', 1, '2024', '', 'sortie', 0, 0, '', '0', 'Equipement'),
(257, '/', 'Poulie 3T2', '/', 'Jaune', 'NWPL3/GBL/016', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Equipement'),
(258, '/', 'Poulie 3T2', '/', 'Jaune', 'NWPL3/GBL/017', 'Bon', '', 1, '2024', '', 'sortie', 0, 0, '', '0', 'Equipement'),
(259, '/', 'Poulie 3T2', '/', 'Jaune', 'NWPL3/GBL/018', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Equipement'),
(260, '/', 'Poulie 3T2', '/', 'Jaune', 'NWPL3/GBL/019', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Equipement'),
(261, '/', 'Poulie 3T2', '/', 'Jaune', 'NWPL3/GBL/020', 'Bon', '', 1, '2024', '', 'sortie', 0, 0, '', '0', 'Equipement'),
(262, '/', 'Poulie 3T2', '/', 'Jaune', 'NWPL3/GBL/021', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Equipement'),
(263, '/', 'Poulie 3T2', '/', 'Jaune', 'NWPL3/GBL/022', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Equipement'),
(264, '/', 'Poulie 3T2', '/', 'Jaune', 'NWPL3/GBL/023', 'Bon', '', 1, '2024', '', 'sortie', 0, 0, '', '0', 'Equipement'),
(265, '/', 'Poulie 3T2', '/', 'Jaune', 'NWPL3/GBL/024', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Equipement'),
(266, '/', 'Poulie 3T2', '/', 'Jaune', 'NWPL3/GBL/025', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Equipement'),
(267, '/', 'Poulie 5T', '/', 'Jaune', 'NWPL5/GBL/001', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Equipement'),
(268, '/', 'Poulie 5T', '/', 'Jaune', 'NWPL5/GBL/002', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Equipement'),
(269, '/', 'Poulie 5T', '/', 'Jaune', 'NWPL5/GBL/003', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Equipement'),
(270, '/', 'Poulie 5T', '/', 'Jaune', 'NWPL5/GBL/004', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Equipement'),
(271, '/', 'Poulie 5T', '/', 'Jaune', 'NWPL5/GBL/005', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Equipement'),
(272, '/', 'Poulie 5T', '/', 'Jaune', 'NWPL5/GBL/006', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Equipement'),
(273, '/', 'Poulie 5T', '/', 'Jaune', 'NWPL5/GBL/007', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Equipement'),
(274, '/', 'Poulie 5T', '/', 'Jaune', 'NWPL5/GBL/008', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Equipement'),
(275, '/', 'Poulie 5T', '/', 'Jaune', 'NWPL5/GBL/009', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Equipement'),
(276, '/', 'Poulie 5T', '/', 'Jaune', 'NWPL5/GBL/010', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Equipement'),
(277, '/', 'Poulie 5T', '/', 'Jaune', 'NWPL5/GBL/011', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Equipement'),
(278, '/', 'Poulie 5T', '/', 'Jaune', 'NWPL5/GBL/012', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Equipement'),
(279, '/', 'Poulie 5T', '/', 'Jaune', 'NWPL5/GBL/013', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Equipement'),
(280, '/', 'Poulie 5T', '/', 'Jaune', 'NWPL5/GBL/014', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Equipement'),
(281, '/', 'Poulie 5T', '/', 'Jaune', 'NWPL5/GBL/015', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Equipement'),
(282, '/', 'Poulie 5T', '/', 'Jaune', 'NWPL5/GBL/016', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Equipement'),
(283, '/', 'Poulie 5T', '/', 'Jaune', 'NWPL5/GBL/017', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Equipement'),
(284, '/', 'Poulie 5T', '/', 'Jaune', 'NWPL5/GBL/018', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Equipement'),
(285, '/', 'Poulie 5T', '/', 'Jaune', 'NWPL5/GBL/019', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Equipement'),
(286, '/', 'Poulie 5T', '/', 'Jaune', 'NWPL5/GBL/020', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Equipement'),
(287, '/', 'Poulie 5T', '/', 'Jaune', 'NWPL5/GBL/021', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Equipement'),
(288, '/', 'Poulie 5T', '/', 'Jaune', 'NWPL5/GBL/022', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Equipement'),
(289, '/', 'Poulie 5T', '/', 'Jaune', 'NWPL5/GBL/023', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Equipement'),
(290, '/', 'Poulie 5T', '/', 'Jaune', 'NWPL5/GBL/024', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Equipement'),
(291, '/', 'Poulie 5T', '/', 'Jaune', 'NWPL5/GBL/025', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Equipement'),
(292, 'HT-653310', 'Niveau 1000MM', 'HONEST', 'Rouge', 'OTL/GBL/BR/NIV/001', 'Bon', '', 1, '20/04/2024', '', 'sortie', 0, 0, '', '0', 'Outillage'),
(293, '191455', 'Niveau 50CM', 'FINDER', 'Orange', 'OTL/GBL/BR/NIV/002', 'Bon', '', 1, '24/04/2024', '', '', 0, 0, '', '1', 'Outillage'),
(294, 'OTL/GBL/BR/SRTC/001', 'Sert cosse', '/', 'Jaune', 'OTL/GBL/BR/SRTC/001', 'Bon', '', 1, '2024', '', 'sortie', 0, 0, '', '1', 'Outillage'),
(295, 'OTL/GBL/BR/SRTC/002', 'Sert cosse', '/', 'Jaune', 'OTL/GBL/BR/SRTC/002', 'Bon', '', 1, '2024', '', 'sortie', 0, 0, '', '0', 'Outillage'),
(296, 'OTL/GBL/BR/SRTC/003', 'Sert cosse', '/', 'Jaune', 'OTL/GBL/BR/SRTC/003', 'Bon', '', 1, '2024', '', 'sortie', 0, 0, '', '0', 'Outillage'),
(297, 'OTL/GBL/BR/SRTC/004', 'Sert cosse', '/', 'Jaune', 'OTL/GBL/BR/SRTC/004', 'Bon', '', 1, '2024', '', 'sortie', 0, 0, '', '0', 'Outillage'),
(298, 'OTL/GBL/BR/SRTC/005', 'Sert cosse', '/', 'Jaune', 'OTL/GBL/BR/SRTC/005', 'Bon', '', 1, '2024', '', 'sortie', 0, 0, '', '0', 'Outillage'),
(299, 'OTL/GBL/BR/SRTC/006', 'Sert cosse', '/', 'Jaune', 'OTL/GBL/BR/SRTC/006', 'Bon', '', 1, '2024', '', 'sortie', 0, 0, '', '0', 'Outillage'),
(300, 'OTL/GBL/BR/SRTC/007', 'Sert cosse', '/', 'Jaune', 'OTL/GBL/BR/SRTC/007', 'Bon', '', 1, '2024', '', 'sortie', 0, 0, '', '0', 'Outillage'),
(301, 'Model:HFJDY-1000', 'Torque Wrench Tester', '/', 'Gris-Beige', 'OLT/GBL/TRWT/001', 'Bon', '', 1, '2024', '', '', 0, 0, '', '1', 'Outillage'),
(302, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(303, 'Test', 'Test', NULL, 'test couleur', NULL, NULL, 'CITERNE', 1, '2024-04-24T21:00:00.000Z', NULL, 'supprime', NULL, 1, NULL, NULL, NULL),
(304, 'OTL/GBL/BTD/009', 'Boîte à douile', '/', 'Jaune', 'OTL/GBL/BTD/009', 'Douile 24 Fissure', NULL, 1, '2024-04-28T21:00:00.000Z', NULL, NULL, NULL, NULL, NULL, '1', NULL),
(305, 'OTL/GBL/BR/BLCC/006', 'Bolt choc', 'MAKITA', 'Vert-Noir', 'OTL/GBL/BR/BLCC/006', '', 'BOLD CHOC', 1, '2024-04-28T21:00:00.000Z', NULL, NULL, NULL, NULL, NULL, '1', NULL),
(306, 'OTL/GBL/BR/MLC/010', 'Meuleuse chargeable', 'DEWALT', 'Jaune', 'OTL/GBL/BR/MLC/010', NULL, 'MEULEUSE', 1, '2024-04-29T21:00:00.000Z', NULL, 'sortie', NULL, NULL, NULL, '0', NULL),
(307, '0517558', 'Perceuse Chargeable', 'MAKITA', 'Bleu-Noir', 'OTL/GBL/BR/PRCC/015', NULL, 'PERCEUSE', 1, '2024-05-01T21:00:00.000Z', NULL, NULL, NULL, NULL, NULL, '1', NULL),
(308, 'reftest0002', 'Test outillage', 'HONEST', 'Rouge', 'OTL/GBL/BR/TST/001', NULL, 'TESTER', 1, '2024-05-06T21:00:00.000Z', NULL, 'supprime', NULL, 1, NULL, '3', 'OUTILLAGE-ELECTRIQUE'),
(309, 'Test', 'Test ok', NULL, NULL, 'test', NULL, 'SCIE', 1, '2024-05-09T21:00:00.000Z', NULL, 'supprime', NULL, 1, NULL, '0', 'OUTILLAGE'),
(310, 'Test n°2', 'Clé pipe', 'vanadium', 'gris', 'OTL/GBL/BR/CLP', NULL, 'CLE', 1, '2024-05-13T21:00:00.000Z', NULL, 'supprime', NULL, 1, NULL, '0', 'OUTILLAGE'),
(311, 'test2', 'Test2', 'dsf', 'Bleu-Noir', 'tstst', NULL, 'PINCE', 1, '2024-05-14T21:00:00.000Z', NULL, 'supprime', NULL, 1, NULL, '0', 'OUTILLAGE'),
(312, '', 'test3', NULL, NULL, 'OTL/GBL/BTD/009', NULL, 'MACHINE', 1, '2024-05-14T21:00:00.000Z', NULL, 'supprime', NULL, 1, NULL, '0', 'OUTILLAGE'),
(313, NULL, 'test4', NULL, NULL, 'sdfsdf', NULL, 'MACHINE', 1, '2024-05-14T21:00:00.000Z', NULL, 'supprime', NULL, 1, NULL, '0', 'OUTILLAGE-CHARGEABLE'),
(314, 'TEST5', 'TEST5', NULL, 'gris', 'TEST5', NULL, 'SCIE', 1, '2024-05-15T21:00:00.000Z', NULL, 'supprime', NULL, 1, NULL, '1', 'OUTILLAGE'),
(315, '001', 'Test1', 'SPM POWER', 'Rouge', '001/GBL', NULL, 'MACHINE', 1, '2024-05-21T21:00:00.000Z', NULL, 'supprime', NULL, 1, NULL, '4', 'OUTILLAGE-ELECTRIQUE'),
(316, '002', 'Test2', 'TOTAL', 'Bleu', '002/GBL', NULL, 'MACHINE', 1, '2024-05-21T21:00:00.000Z', NULL, 'supprime', NULL, 1, NULL, '10', 'OUTILLAGE-ELECTRIQUE'),
(317, '003', 'Test3', 'SDMO', 'Rouge', '003/GBL', NULL, 'MACHINE', 2, '2024-05-21T21:00:00.000Z', NULL, 'supprime', NULL, 1, NULL, '3', 'OUTILLAGE-ELECTRIQUE'),
(318, '95mm', 'Borne viking', 'n/a', 'gris', 'OTL/GBL/BR/BV', 'Test', NULL, 3, '2024-05-29T21:00:00.000Z', NULL, 'supprime', NULL, 3, NULL, '10', 'OUTILLAGE'),
(319, '/', 'Bousole', 'N/A', 'Noir', 'OTL/GBL/BR/BSL/001', NULL, NULL, 1, '2024-05-12T21:00:00.000Z', NULL, 'sortie', NULL, NULL, NULL, '0', 'OUTILLAGE'),
(320, '/', 'Clé à vis pm', 'N/A', 'Rouge', 'OTL/GBL/BR/CLAV/001', NULL, 'CLE', 1, '2024-05-07T21:00:00.000Z', NULL, 'sortie', NULL, NULL, NULL, '0', 'OUTILLAGE'),
(321, '/', 'Clé à vis pm', 'N/A', 'Rouge', 'OTL/GBL/BR/CLAV/002', NULL, 'CLE', 1, '2024-05-07T21:00:00.000Z', NULL, 'sortie', NULL, NULL, NULL, '0', 'OUTILLAGE'),
(322, '/', 'Clé à vis pm', 'N/A', 'Rouge', 'OTL/GBL/BR/CLAV/003', NULL, 'CLE', 1, '2024-05-07T21:00:00.000Z', NULL, NULL, NULL, NULL, NULL, '1', 'OUTILLAGE'),
(323, '/', 'Clé à vis pm', 'N/A', 'Rouge', 'OTL/GBL/BR/CLAV/004', NULL, 'CLE', 1, '2024-05-07T21:00:00.000Z', NULL, NULL, NULL, NULL, NULL, '1', 'OUTILLAGE'),
(324, '/', 'Clé à vis pm', 'N/A', 'Rouge', 'OTL/GBL/BR/CLAV/005', NULL, 'CLE', 1, '2024-05-07T21:00:00.000Z', NULL, NULL, NULL, NULL, NULL, '1', 'OUTILLAGE'),
(325, 'EQP/GBL/BR/MSQ', 'Mousquetons', 'N/A', NULL, 'EQP/GBL/BR/MSQ', NULL, NULL, 1, '2024-05-07T21:00:00.000Z', NULL, 'sortie', NULL, NULL, NULL, '24', 'OUTILLAGE'),
(326, '0517558', 'Perceuse Chargeable', 'MAKITA', 'Bleu-Noir', 'OTL/GBL/BR/PRCC/015', NULL, 'PRECEUSE MAGNETIQUE', 1, '2024-04-29T21:00:00.000Z', NULL, 'sortie', NULL, NULL, NULL, '0', 'OUTILLAGE-CHARGEABLE'),
(327, '001', 'Test_app', 'Honest', 'rouge', 'OTL/GBL/BR/TEST/001', NULL, 'PRECEUSE MAGNETIQUE', 1, '2024-06-03T21:00:00.000Z', NULL, 'sortie', NULL, NULL, NULL, '23', 'OUTILLAGE-ELECTRIQUE'),
(328, '002', 'Test_app2', 'n/a', 'Jaune', 'NWPL3/GBL/TST/001', NULL, 'POULIE', 1, '2024-06-04T21:00:00.000Z', NULL, 'sortie', NULL, NULL, NULL, '16', 'Equiment'),
(329, 'EQP/GBL/BR/CRDG100', 'Corde', NULL, 'Gris', 'EQP/GBL/BR/CRDG100', NULL, NULL, 3, '2023-10-31T21:00:00.000Z', NULL, 'sortie', NULL, NULL, NULL, '3', NULL),
(330, 'EQP/GBL/BR/CRDO200', 'Corde', NULL, 'Orange', 'EQP/GBL/BR/CRDO200', NULL, NULL, 3, '2023-10-31T21:00:00.000Z', NULL, NULL, NULL, NULL, NULL, '1', 'Equiment'),
(331, 'EQP/GBL/BR/CRDRB25M', 'Corde', NULL, 'Rouge-Blanc', 'EQP/GBL/BR/CRDRB25M', NULL, NULL, 3, '2023-10-31T21:00:00.000Z', NULL, NULL, NULL, NULL, NULL, '4', 'Equiment'),
(332, 'EQP/GBL/BR/CRDV100', 'Corde', NULL, 'Vert', 'EQP/GBL/BR/CRDV100', NULL, NULL, 3, '2023-10-31T21:00:00.000Z', NULL, NULL, NULL, NULL, NULL, '1', NULL),
(333, 'SN: 540G771880229061200757', 'Four éléctric', 'SOLSTAR', 'Gris-Noir', 'SN: 540G771880229061200757', NULL, 'MACHINE', 3, '2024-06-06T21:00:00.000Z', NULL, NULL, NULL, NULL, NULL, '1', NULL),
(334, 'GBL/BR/TBLB', 'Table bureau', 'N/A', 'N/A', 'GBL/BR/TBLB', NULL, NULL, 3, '2023-08-31T21:00:00.000Z', NULL, NULL, NULL, NULL, NULL, '13', 'Equiment'),
(335, 'GBL/BR/TBL', 'Table', 'N/A', 'N/A', 'GBL/BR/TBL', NULL, NULL, 3, '2024-10-31T21:00:00.000Z', NULL, NULL, NULL, NULL, NULL, '8', 'Equiment'),
(336, 'GBL/BR/CAIS2P', 'Caisson 2 portes', 'N/A', 'N/A', 'GBL/BR/CAIS2P', NULL, NULL, 3, '2024-10-31T21:00:00.000Z', NULL, NULL, NULL, NULL, NULL, '5', 'Equiment'),
(337, 'GBL/BR/CAIS3P', 'Caisson 3 portes', 'N/A', 'N/A', 'GBL/BR/CAIS3P', NULL, NULL, 3, '2024-10-31T21:00:00.000Z', NULL, NULL, NULL, NULL, NULL, '2', 'Equiment'),
(338, 'GBL/BR/ETG', 'Etagère', 'N/A', 'Gris', 'GBL/BR/ETG', NULL, NULL, 3, '2024-10-31T21:00:00.000Z', NULL, NULL, NULL, NULL, NULL, '5', 'Equiment'),
(339, 'GBL/BR/ETG', 'Etagère', 'N/A', 'Gris', 'GBL/BR/ETG', NULL, NULL, 3, '2024-10-31T21:00:00.000Z', NULL, 'supprime', NULL, 3, NULL, '5', 'Equiment'),
(340, 'GBL/BR/ETG', 'Etagère', 'N/A', 'Gris', 'GBL/BR/ETG', NULL, NULL, 3, '2024-10-31T21:00:00.000Z', NULL, 'supprime', NULL, 3, NULL, '5', 'Equiment');
INSERT INTO `tools` (`id_tool`, `ref`, `designation`, `marque`, `couleur`, `Ref_gbl`, `remarque`, `categorie`, `id_user`, `date_entree`, `date_modification`, `statut`, `id_modificateur`, `id_suppr`, `garantie`, `quantite`, `type_tool`) VALUES
(341, 'GBL/BR/ETG', 'Etagère', 'N/A', 'Gris', 'GBL/BR/ETG', NULL, NULL, 3, '2024-10-31T21:00:00.000Z', NULL, 'supprime', NULL, 3, NULL, '5', 'Equiment'),
(342, 'GBL/BR/ETGM', 'Etagère Metallique', 'N/A', 'Noir et Gris', 'GBL/BR/ETGM', NULL, NULL, 3, '2024-10-31T21:00:00.000Z', NULL, NULL, NULL, NULL, NULL, '3', 'Equiment'),
(343, 'GBL/BR/ETGB', 'Etagère en Bois', NULL, 'N/A', 'GBL/BR/ETGB', NULL, NULL, 3, '2024-11-10T21:00:00.000Z', NULL, NULL, NULL, NULL, NULL, '1', 'Equiment'),
(344, 'GBL/BR/CHP', 'Chaise pliable', 'N/A', 'Rouge et Noir', 'GBL/BR/CHP', NULL, NULL, 3, '2024-10-31T21:00:00.000Z', NULL, NULL, NULL, NULL, NULL, '24', 'Equiment'),
(345, 'GBL/BR/CH', 'Chaise', NULL, 'Noir', 'GBL/BR/CH', NULL, NULL, 3, '2024-10-31T21:00:00.000Z', NULL, 'supprime', NULL, 3, NULL, '19', 'Equiment'),
(346, 'GBL/BR/CHR/001', 'Chaisen Royal', 'N/A', 'Rouge', 'GBL/BR/CHR/001', NULL, NULL, 3, '2024-10-31T21:00:00.000Z', NULL, 'supprime', NULL, 3, NULL, '1', 'Equiment'),
(347, 'GBL/BR/CH', 'Chaise', 'N/A', 'Noir', 'GBL/BR/CH', NULL, NULL, 3, '2024-10-31T21:00:00.000Z', NULL, NULL, NULL, NULL, NULL, '19', 'Equiment'),
(348, 'GBL/BR/CHR', 'Chaise royale', 'N/A', 'Rouge', 'GBL/BR/CHR', NULL, NULL, 3, '2024-10-31T21:00:00.000Z', NULL, NULL, NULL, NULL, NULL, '1', 'Equiment'),
(349, 'GBL/BR/CHRL/001', 'Chaise roullante', 'N/A', 'Noir', 'GBL/BR/CHRL/001', NULL, NULL, 3, '2023-10-31T21:00:00.000Z', NULL, NULL, NULL, NULL, NULL, '1', 'Equiment'),
(350, 'GBL/BR/ARMM/001', 'Armoire Métallique', 'N/A', 'Gris', 'GBL/BR/ARMM/001', NULL, NULL, 3, '2024-05-01T21:00:00.000Z', NULL, NULL, NULL, NULL, NULL, '1', 'Equiment'),
(351, 'OTL/GBL/BR/CUT', 'Cutter', 'N/A', 'Noir-Jaune', 'OTL/GBL/BR/CUT', NULL, NULL, 3, '2024-05-07T21:00:00.000Z', NULL, 'supprime', NULL, 3, NULL, '3', 'OUTILLAGE'),
(352, 'OTL/GBL/BR/CUT', 'Cutter', 'N/A', 'Noir-Jaune', 'OTL/GBL/BR/CUT', NULL, NULL, 3, '2024-05-07T21:00:00.000Z', NULL, 'supprime', NULL, 3, NULL, '3', 'OUTILLAGE'),
(353, 'OTL/GBL/BR/CUT', 'Cutter', 'N/A', 'Noir-Jaune', 'OTL/GBL/BR/CUT', NULL, NULL, 3, '2024-05-07T21:00:00.000Z', NULL, 'supprime', NULL, 3, NULL, '3', 'OUTILLAGE'),
(354, 'OTL/GBL/BR/CUT', 'Cutter', 'N/A', 'Noir-Jaune', 'OTL/GBL/BR/CUT', NULL, NULL, 3, '2024-05-07T21:00:00.000Z', NULL, 'supprime', NULL, 3, NULL, '3', 'OUTILLAGE'),
(355, 'OTL/GBL/BR/CUT', 'Cutter', 'N/A', 'Noir-Jaune', 'OTL/GBL/BR/CUT', NULL, NULL, 3, '2024-05-07T21:00:00.000Z', NULL, 'sortie', NULL, NULL, NULL, '2', 'OUTILLAGE'),
(356, 'OTL/GBL/BR/PNLB', 'Pince Long Bec', 'SANTO', 'N/A', 'OTL/GBL/BR/PNLB', NULL, 'PINCE', 3, '2024-05-07T21:00:00.000Z', NULL, 'sortie', NULL, NULL, NULL, '2', 'OUTILLAGE'),
(357, 'DTG35-8', 'Cosse 35²', NULL, 'Gris', 'Cosse35²(lava)', NULL, NULL, 6, '2024-06-10T21:00:00.000Z', NULL, NULL, NULL, NULL, NULL, '1000', 'OUTILLAGE'),
(358, 'ISO8', 'Isolateur-8', NULL, 'Rouge', 'GBL/ISO8', NULL, 'PERCEUSE', 6, '2024-06-10T21:00:00.000Z', NULL, NULL, NULL, NULL, NULL, '1000', 'Equiment');

-- --------------------------------------------------------

--
-- Structure de la table `user`
--

CREATE TABLE `user` (
  `id_user` int(11) NOT NULL,
  `nom_user` varchar(255) DEFAULT NULL,
  `prenom_user` varchar(255) DEFAULT NULL,
  `pseudo` varchar(255) DEFAULT NULL,
  `mdp` varchar(255) DEFAULT NULL,
  `fonction` varchar(255) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `user`
--

INSERT INTO `user` (`id_user`, `nom_user`, `prenom_user`, `pseudo`, `mdp`, `fonction`) VALUES
(1, 'Rakotoalitera', 'Hary Naina Fanantenana', 'Fanah', '13b9083ff45d91b327e441a8d0c4e053', 'admin'),
(2, 'Rabarijoelina', 'Njiva Mickaël', 'Mickael', '3ac95b3c064db2ccfa8aa61cf152a72f', 'admin'),
(3, 'RAHARISON', 'Laurent', 'laurent', '5b833b77637c6ba8cbd7bb33792cd0f2', 'admin'),
(4, 'Nomentsoa', 'Kantoniaina Romario', 'Kanto', '8965f3d8ce1914eb3cd16f19fb2beb5e', 'admin'),
(5, 'GLOBAL BUSINESS LINE', 'Gbline', 'Gbline', '5c1497ced8be69156526688fa8978184', 'visiteur'),
(6, '	\r\nRANDRIANARIJOHN Tovonirina', 'Tovonirina', 'Jojoh', '6e193ced50b52f7a050dd498918bb2c1', 'admin');

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `contenu_img`
--
ALTER TABLE `contenu_img`
  ADD PRIMARY KEY (`id_contenu`);

--
-- Index pour la table `images`
--
ALTER TABLE `images`
  ADD PRIMARY KEY (`id_image`);

--
-- Index pour la table `iot_cumulus_hours`
--
ALTER TABLE `iot_cumulus_hours`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `retour`
--
ALTER TABLE `retour`
  ADD PRIMARY KEY (`id_retour`);

--
-- Index pour la table `sortie`
--
ALTER TABLE `sortie`
  ADD PRIMARY KEY (`id_sortie`);

--
-- Index pour la table `superviseur`
--
ALTER TABLE `superviseur`
  ADD PRIMARY KEY (`id_sup`);

--
-- Index pour la table `tools`
--
ALTER TABLE `tools`
  ADD PRIMARY KEY (`id_tool`);

--
-- Index pour la table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`id_user`);

--
-- AUTO_INCREMENT pour les tables déchargées
--

--
-- AUTO_INCREMENT pour la table `contenu_img`
--
ALTER TABLE `contenu_img`
  MODIFY `id_contenu` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `images`
--
ALTER TABLE `images`
  MODIFY `id_image` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `iot_cumulus_hours`
--
ALTER TABLE `iot_cumulus_hours`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `retour`
--
ALTER TABLE `retour`
  MODIFY `id_retour` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT pour la table `sortie`
--
ALTER TABLE `sortie`
  MODIFY `id_sortie` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=136;

--
-- AUTO_INCREMENT pour la table `superviseur`
--
ALTER TABLE `superviseur`
  MODIFY `id_sup` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `tools`
--
ALTER TABLE `tools`
  MODIFY `id_tool` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=359;

--
-- AUTO_INCREMENT pour la table `user`
--
ALTER TABLE `user`
  MODIFY `id_user` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
