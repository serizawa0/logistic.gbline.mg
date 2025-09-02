/*
SQLyog Professional v13.1.1 (64 bit)
MySQL - 8.0.31 : Database - suivi_stock
*********************************************************************
*/

/*!40101 SET NAMES utf8 */;

/*!40101 SET SQL_MODE=''*/;

/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;
CREATE DATABASE /*!32312 IF NOT EXISTS*/`suivi_stock` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `suivi_stock`;

/*Table structure for table `contenu_img` */

DROP TABLE IF EXISTS `contenu_img`;

CREATE TABLE `contenu_img` (
  `id_contenu` int NOT NULL AUTO_INCREMENT,
  `id_tool` int DEFAULT NULL,
  `id_image` int DEFAULT NULL,
  PRIMARY KEY (`id_contenu`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `contenu_img` */

/*Table structure for table `images` */

DROP TABLE IF EXISTS `images`;

CREATE TABLE `images` (
  `id_image` int NOT NULL AUTO_INCREMENT,
  `nom_image` varchar(255) DEFAULT NULL,
  `creer_le` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id_image`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `images` */

/*Table structure for table `retour` */

DROP TABLE IF EXISTS `retour`;

CREATE TABLE `retour` (
  `id_retour` int NOT NULL AUTO_INCREMENT,
  `date_retour` varchar(255) DEFAULT NULL,
  `date_depart_r` varchar(255) DEFAULT NULL,
  `destination_r` varchar(255) DEFAULT NULL,
  `id_sortie` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id_retour`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `retour` */

/*Table structure for table `sortie` */

DROP TABLE IF EXISTS `sortie`;

CREATE TABLE `sortie` (
  `id_sortie` int NOT NULL AUTO_INCREMENT,
  `date_sortie` varchar(255) DEFAULT NULL,
  `lieu_depart` varchar(255) DEFAULT NULL,
  `destination` varchar(255) DEFAULT NULL,
  `travaux_a_faire` varchar(255) DEFAULT NULL,
  `id_sup` varchar(255) DEFAULT NULL,
  `id_tool` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id_sortie`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `sortie` */

/*Table structure for table `superviseur` */

DROP TABLE IF EXISTS `superviseur`;

CREATE TABLE `superviseur` (
  `id_sup` int NOT NULL AUTO_INCREMENT,
  `nom_sup` varchar(255) DEFAULT NULL,
  `prenom_sup` varchar(255) DEFAULT NULL,
  `matricule_sup` varchar(255) DEFAULT NULL,
  `cin_sup` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id_sup`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `superviseur` */

/*Table structure for table `tools` */

DROP TABLE IF EXISTS `tools`;

CREATE TABLE `tools` (
  `id_tool` int NOT NULL AUTO_INCREMENT,
  `ref` varchar(255) DEFAULT NULL,
  `designation` varchar(255) DEFAULT NULL,
  `marque` varchar(255) DEFAULT NULL,
  `couleur` varchar(255) DEFAULT NULL,
  `ref_gbl` varchar(255) DEFAULT NULL,
  `remarque` text,
  `categorie` varchar(255) DEFAULT NULL,
  `id_user` int DEFAULT NULL,
  `date_entree` varchar(255) DEFAULT NULL,
  `date_modification` varchar(255) DEFAULT NULL,
  `statut` varchar(50) DEFAULT NULL,
  `id_modificateur` int DEFAULT NULL,
  `id_suppr` int DEFAULT NULL,
  PRIMARY KEY (`id_tool`)
) ENGINE=MyISAM AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `tools` */

insert  into `tools`(`id_tool`,`ref`,`designation`,`marque`,`couleur`,`ref_gbl`,`remarque`,`categorie`,`id_user`,`date_entree`,`date_modification`,`statut`,`id_modificateur`,`id_suppr`) values 
(1,'test','test','test','test','test','test','test',1,'04/03/2024',NULL,'',2,NULL),
(3,'12','bolt','mrq','gris',NULL,NULL,NULL,2,'05/03/204',NULL,NULL,1,NULL),
(4,'13','reducteur','mrq','gris',NULL,NULL,NULL,1,'05/03/204',NULL,NULL,1,NULL),
(5,'pm','reducteur','reduct','noir',NULL,NULL,NULL,2,'24/03/2024','25/03/2024',NULL,1,NULL);

/*Table structure for table `user` */

DROP TABLE IF EXISTS `user`;

CREATE TABLE `user` (
  `id_user` int NOT NULL AUTO_INCREMENT,
  `nom_user` varchar(255) DEFAULT NULL,
  `prenom_user` varchar(255) DEFAULT NULL,
  `pseudo` varchar(255) DEFAULT NULL,
  `mdp` varchar(255) DEFAULT NULL,
  `fonction` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id_user`)
) ENGINE=MyISAM AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `user` */

insert  into `user`(`id_user`,`nom_user`,`prenom_user`,`pseudo`,`mdp`,`fonction`) values 
(1,'Rakotoalitera','Hary Naina Fanantenana','Fanah','13b9083ff45d91b327e441a8d0c4e053','admin'),
(2,'Rabarijoelina','Njiva Mickaël','Mickael','3ac95b3c064db2ccfa8aa61cf152a72f','admin');

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;
