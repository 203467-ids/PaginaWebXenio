/*
SQLyog Ultimate v12.2.6 (64 bit)
MySQL - 10.4.34-MariaDB-log : Database - DBPAGINASWEBV2
*********************************************************************
*/

/*!40101 SET NAMES utf8 */;

/*!40101 SET SQL_MODE=''*/;

/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;
CREATE DATABASE /*!32312 IF NOT EXISTS*/`DBPAGINASWEBV2` /*!40100 DEFAULT CHARACTER SET latin1 COLLATE latin1_spanish_ci */;

USE `DBPAGINASWEBV2`;

/*Table structure for table `ADMClienteCatGiros` */

DROP TABLE IF EXISTS `ADMClienteCatGiros`;

CREATE TABLE `ADMClienteCatGiros` (
  `IDGIRO` int(11) NOT NULL AUTO_INCREMENT,
  `GIRO` varchar(255) DEFAULT NULL,
  `GIRICONO` varchar(250) DEFAULT NULL,
  `GIRORDENGIRO` int(11) DEFAULT NULL,
  `GIRORDENCLIENTES` int(11) DEFAULT NULL,
  `GIRVERPAGINAPRINCIPAL` int(1) DEFAULT NULL,
  `GIRACTIVO` int(1) DEFAULT NULL,
  `IDEMPRESA` int(11) DEFAULT NULL,
  PRIMARY KEY (`IDGIRO`),
  KEY `ADMClienteCatGiros_ibfk_1` (`IDEMPRESA`),
  CONSTRAINT `ADMClienteCatGiros_ibfk_1` FOREIGN KEY (`IDEMPRESA`) REFERENCES `ADMEmpresa` (`IDEMPRESA`)
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=latin1 COLLATE=latin1_spanish_ci;

/*Data for the table `ADMClienteCatGiros` */

insert  into `ADMClienteCatGiros`(`IDGIRO`,`GIRO`,`GIRICONO`,`GIRORDENGIRO`,`GIRORDENCLIENTES`,`GIRVERPAGINAPRINCIPAL`,`GIRACTIVO`,`IDEMPRESA`) values 
(1,'Restaurantes','fa fa-cutlery fa-2x',1,1,1,1,NULL),
(2,'Bares','fa fa-beer',2,2,1,1,NULL),
(3,'Food Truck','fa fa-truck fa-2x',3,3,1,1,NULL),
(4,'Pastelerías','fa fa-birthday-cake fa-2x',4,4,1,1,NULL),
(5,'Materiales para construcción','fa fa-cogs fa-2x',11,5,0,1,NULL),
(6,'Ferreterías eléctricas y electrónicas','fa fa-wrench fa-2x',12,6,0,1,NULL),
(7,'Abarrotes','fa fa-shopping-cart fa-2x',13,7,NULL,1,NULL),
(8,'Papelerías','fa fa fa-scissors fa-2x',6,8,1,1,NULL),
(9,'Jugueterías','fa fa-futbol-o fa-2x',7,9,1,1,NULL),
(10,'Carnicer&iacute;as','fa fa-eercast fa-2x',8,10,1,1,NULL),
(11,'Software','fa fa-laptop fa-2x',9,11,0,1,NULL),
(12,'Franquicia','fa fa-bank fa-2x',10,12,0,1,NULL),
(13,'Páginas web','fa fa-globe fa-2x',16,13,0,1,NULL),
(14,'-------Este id no existía en la copia',NULL,NULL,NULL,NULL,NULL,NULL),
(15,'Consumo local','fa fa-shopping-basket',7,7,1,1,NULL),
(16,'Zapaterias','fa fa-flag-o',14,14,NULL,1,NULL),
(17,'Desarrollo de sistema','fa fa-project-diagram fa-2x',17,15,0,1,NULL);

/*Table structure for table `ADMClientes` */

DROP TABLE IF EXISTS `ADMClientes`;

CREATE TABLE `ADMClientes` (
  `IDCLIENTE` int(11) NOT NULL AUTO_INCREMENT,
  `IDEMPRESA` int(11) DEFAULT NULL,
  `CLINOMBRECOMERCIAL` text DEFAULT NULL,
  `CLIRUTACARPETA` text DEFAULT NULL,
  `CLILOGO` text DEFAULT NULL,
  `CLIVERPAGINAPRINCIPAL` int(2) DEFAULT 0,
  `CLIORDENPAGINAPRINCIPAL` int(10) DEFAULT 0,
  `IDGIRO` int(10) DEFAULT NULL,
  `CLIURLPAGINAWEB` text DEFAULT NULL,
  `CLIACTIVO` int(1) DEFAULT NULL,
  PRIMARY KEY (`IDCLIENTE`),
  KEY `IDGIRO` (`IDGIRO`),
  KEY `ADMClientes_ibfk_2` (`IDEMPRESA`),
  CONSTRAINT `ADMClientes_ibfk_1` FOREIGN KEY (`IDGIRO`) REFERENCES `ADMClienteCatGiros` (`IDGIRO`),
  CONSTRAINT `ADMClientes_ibfk_2` FOREIGN KEY (`IDEMPRESA`) REFERENCES `ADMEmpresa` (`IDEMPRESA`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_spanish_ci;

/*Data for the table `ADMClientes` */

/*Table structure for table `ADMEmpresa` */

DROP TABLE IF EXISTS `ADMEmpresa`;

CREATE TABLE `ADMEmpresa` (
  `IDEMPRESA` int(11) NOT NULL AUTO_INCREMENT,
  `EMPPAGETITULO` varchar(120) DEFAULT NULL,
  `EMPPAGEMETACONTENT` text DEFAULT NULL,
  `EMPRAZONSOCIAL` varchar(350) NOT NULL,
  `EMPPAGEICONO` varchar(200) DEFAULT NULL,
  `EMPPAGELOGO` varchar(200) DEFAULT NULL,
  `EMPPAGELOGO2` varchar(200) DEFAULT NULL,
  `EMPPAGELOGOQR` varchar(200) DEFAULT NULL,
  `EMPDOMINIO` varchar(100) DEFAULT NULL,
  `EMPCLAVE` varchar(7) DEFAULT NULL,
  `EMPCIUDAD` varchar(170) DEFAULT NULL,
  `EMPDIRECCION` varchar(250) DEFAULT NULL,
  `EMPTELEFONO` varchar(60) DEFAULT NULL,
  `EMPPAGINAWEB` varchar(222) DEFAULT NULL,
  `EMPGMAIL` text DEFAULT NULL,
  `EMPFACEBOOK` varchar(100) DEFAULT NULL,
  `EMPYOUTUBE` text DEFAULT NULL,
  `EMPTWITTER` text DEFAULT NULL,
  `EMPINSTAGRAM` text DEFAULT NULL,
  `EMPWHATSAPP` text DEFAULT NULL,
  `EMPDESCRIPCION` text DEFAULT NULL,
  `EMPCOORDENADASALTITUD` varchar(75) DEFAULT NULL,
  `EMPCOORDENADASLONGITUD` varchar(75) DEFAULT NULL,
  `EMPCODIGODEPAISWA` varchar(60) DEFAULT NULL,
  `EMPCODIGODEAREAWA` varchar(60) DEFAULT NULL,
  `EMPMENSAJEWA` text DEFAULT NULL,
  `EMPNUMEROWHATSAPP` varchar(60) DEFAULT NULL,
  PRIMARY KEY (`IDEMPRESA`)
) ENGINE=InnoDB AUTO_INCREMENT=45391 DEFAULT CHARSET=latin1 COLLATE=latin1_spanish_ci;

/*Data for the table `ADMEmpresa` */

insert  into `ADMEmpresa`(`IDEMPRESA`,`EMPPAGETITULO`,`EMPPAGEMETACONTENT`,`EMPRAZONSOCIAL`,`EMPPAGEICONO`,`EMPPAGELOGO`,`EMPPAGELOGO2`,`EMPPAGELOGOQR`,`EMPDOMINIO`,`EMPCLAVE`,`EMPCIUDAD`,`EMPDIRECCION`,`EMPTELEFONO`,`EMPPAGINAWEB`,`EMPGMAIL`,`EMPFACEBOOK`,`EMPYOUTUBE`,`EMPTWITTER`,`EMPINSTAGRAM`,`EMPWHATSAPP`,`EMPDESCRIPCION`,`EMPCOORDENADASALTITUD`,`EMPCOORDENADASLONGITUD`,`EMPCODIGODEPAISWA`,`EMPCODIGODEAREAWA`,`EMPMENSAJEWA`,`EMPNUMEROWHATSAPP`) values 
(71,'Mi Empresa','DEMOSTENES SA','DEMOSTENES SA',NULL,'../../wd/webfiles/files/img/LogoUnoEmpresa/EMPRESA_71/71-706a8d.png','../../wd/webfiles/files/img/LogoDosEmpresa/EMPRESA_71/71-db68bf.png','../../wdv2/files/image/LOGOPDF/EMPRESA_71/71-3a879f.png',NULL,NULL,'DEMO',NULL,'1239897999',NULL,'demo@bit360.mx',NULL,NULL,NULL,NULL,NULL,'DEMOSTENES SA',NULL,NULL,NULL,NULL,NULL,NULL),
(770,'Jorge Luis G&oacute;mez P&eacute;rez ','Jorge Luis G&oacute;mez P&eacute;rez ','Jorge Luis G&oacute;mez P&eacute;rez ',NULL,NULL,NULL,'../../wdv2/files/image/LOGOPDF/EMPRESA_770/770-368caf.jpg',NULL,NULL,'Tuxtla',NULL,'9611982626','casadelosbizcochos','casadelosbizcochos@gmail.com',NULL,NULL,NULL,NULL,NULL,'Jorge Luis G&oacute;mez P&eacute;rez ',NULL,NULL,NULL,NULL,NULL,NULL),
(777,'PALERMO PIZZAS ARGENTINAS S.A. DE C.V','PALERMO PIZZAS ARGENTINAS S.A. DE C.V','PALERMO PIZZAS ARGENTINAS S.A. DE C.V','../../wd/webfiles/files/img/logo/iconXenio.png',NULL,NULL,NULL,NULL,NULL,'Le&oacute;n',NULL,'00000000000',NULL,'palermogeneral@gmail.com',NULL,NULL,NULL,NULL,NULL,'PALERMO PIZZAS ARGENTINAS S.A. DE C.V',NULL,NULL,NULL,NULL,NULL,NULL),
(805,'Tacos Del Frutal','TAQUERIA','TAQUERIA','../../wd/webfiles/files/img/IconoEmpresa/EMPRESA_805/805-1988c0.png','../../wd/webfiles/files/img/LogoUnoEmpresa/EMPRESA_805/805-5b03a1.jpg',NULL,NULL,NULL,NULL,'TUXTLA GUTIERREZ','Calle: 15 oriente sur Num. Ext: 854 Num. Int: S/N Colonia: Santa Cruz C.p: 28000 Ciudad: TUXTLA GUTIERREZ','9613728485',NULL,'dario281@hotmail.com',NULL,'https://www.youtube.com/',NULL,NULL,NULL,'TAQUERIA',NULL,NULL,NULL,NULL,NULL,NULL),
(815,'SANGU&Iacute;NEA MEZCALER&Iacute;A','SANGU&Iacute;NEA MEZCALER&Iacute;A','SANGU&Iacute;NEA MEZCALER&Iacute;A',NULL,'../../wd/webfiles/files/img/LogoUnoEmpresa/EMPRESA_815/815-e22f07.png','../../wd/webfiles/files/img/LogoDosEmpresa/EMPRESA_815/815-e644c2.png','../../wdv2/files/image/LOGOPDF/EMPRESA_815/815-2d51fb.png',NULL,NULL,'Tuxtla','Calle: Calzada Antonio Pariente Num. Ext: 504 Num. Int: 8 Colonia: Los cafetales C.p: 29000 Ciudad: Tuxtla','9611326344',NULL,'roykgarduno@gmail.com',NULL,NULL,NULL,NULL,NULL,'SANGU&Iacute;NEA MEZCALER&Iacute;A',NULL,NULL,NULL,NULL,NULL,NULL),
(829,'Uni&oacute;n Caf&eacute;','Uni&oacute;n caf&eacute;- contenido','UNION CAFE ','../../wd/webfiles/files/img/LogoUnoEmpresa/EMPRESA_829/829-3bb1ff.png','../../wd/webfiles/files/img/LogoUnoEmpresa/EMPRESA_829/829-3bb1ff.png','../../wd/webfiles/files/img/LogoDosEmpresa/EMPRESA_829/829-dd8bfb.png',NULL,'unioncafe','UNIONCA','Uni&oacute;n Ju&aacute;rez, Chiapas.','Calle General Anaya No. 2 esquina con Av. Buenos Aires','9626472042 ','www.unioncafe.org','ventas@unioncafe.org','https://www.facebook.com/unioncafemx',NULL,NULL,NULL,NULL,NULL,'15.061987',' -92.081010',NULL,NULL,NULL,NULL),
(831,'Cevicheria Sayulita','Cevicheria Sayulita','Cevicheria Sayulita','../../wd/webfiles/files/img/logo/iconXenio.png',NULL,NULL,'../../wdv2/files/image/LOGOPDF/EMPRESA_831/831-c5bd51.png',NULL,NULL,'EDITAR',NULL,'1234567789',NULL,'cevicheriasayulita@gmail.com',NULL,NULL,NULL,NULL,NULL,'Cevicheria Sayulita',NULL,NULL,NULL,NULL,NULL,NULL),
(840,'ENSAMBLADOS TUXTLA','ENSAMBLADOS TUXTLA','JOVANNY ALEXANDER AGUILAR HERNANDEZ','../../wd/webfiles/files/img/IconoEmpresa/EMPRESA_840/840-84f36d.png','../../wd/webfiles/files/img/LogoUnoEmpresa/EMPRESA_840/840-37a022.png',NULL,NULL,NULL,'ENS','TUXTLA GUTI&Eacute;RREZ','Libramiento sur oriente 195 A, Col. Francisco I. Madero, C.P. 29090, Tuxtla Guti&eacute;rrez, Chiapas.','9611952979','https://ensambladostuxtla.xenio.mx/','ensambladostuxtla@hotmail.com','https://www.facebook.com/ensambladostuxtla/',NULL,NULL,NULL,NULL,'ENSAMBLADOS TUXTLA','16.731469','-93.096699','52','1','¡Hola! Me interesa uno de tus productos.','9611952979'),
(1047,'Mikel&acute;s Tuxtla','Mikelstools','FRANCISCO JAVIER JUAREZ ZENTENO',NULL,'../../wd/webfiles/files/img/LogoUnoEmpresa/EMPRESA_1047/1047-ef3ba9.jpg','../../wd/webfiles/files/img/LogoDosEmpresa/EMPRESA_1047/1047-ddf3fa.jpg',NULL,NULL,NULL,'Tuxtla Gutierr&eacute;z','Calle: 4ta Oriente Sur Num. Ext: 1111 Num. Int: A Colonia: OBRERA C.p: 29080 Ciudad: Tuxtla Gutierr&eacute;z','9616578393','https://www.mikels-online.com/','mikels.tuxtla@hotmail.com','https://www.facebook.com/MikelsTools','https://www.youtube.com/channel/UC5upLDpomyzbYS01FwoWAUA','https://twitter.com/mikelstools','https://www.instagram.com/mikelstools/',NULL,'Marca 100% Mexicana, equipos, herramientas y accesorios automotrices de la mas alta calidad','16.745585','-93.113495',NULL,NULL,NULL,NULL),
(1116,'XENIO','XENIO GLOBAL TECH S.A. DE C.V.','XENIO GLOBAL TECH S.A. DE C.V.','../../wd/webfiles/files/img/IconoEmpresa/EMPRESA_1116/1116-df7801.png','../../wd/webfiles/files/img/LogoUnoEmpresa/EMPRESA_1116/1116-40396c.png',NULL,NULL,NULL,NULL,'Tuxtla Guti&eacute;rrez ','18 Poniente sur #1667 A, Col. El Zoque. C.P. 29067. Tuxtla Guti&eacute;rrez, Chiapas.','9616105465','https://xenio.mx','xenioerp@gmail.com','https://www.facebook.com/xenioerp','https://www.youtube.com/channel/UCnvwlHyOlUrCiigMR4RIHCA/featured',NULL,NULL,NULL,'XENIO GLOBAL TECH S.A. DE C.V.',NULL,NULL,'52','1','¡Hola! Me interesa uno de sus servicios.','9616105465'),
(1217,'Joyer&iacute;a Guti&eacute;rrez','Joyer&iacute;a Guti&eacute;rrez, joyeria, Joyer&iacute;a Gutierrez, Alajas','Joyer&iacute;a Guti&eacute;rrez','../../wd/webfiles/files/img/LogoUnoEmpresa/EMPRESA_1217/1217-f5f63c.png','../../wd/webfiles/files/img/LogoUnoEmpresa/EMPRESA_1217/1217-f5f63c.png',NULL,NULL,NULL,NULL,'Tuxtla Guti&eacute;rrez','Blvd. Belisario Dom&iacute;nguez #1691 Local 2-A Plaza Crystal Col. Jardines de Tuxtla C.P. 29020','(01) 961 6150246',NULL,'JoyeriaGutierrez@gmail.com','https://www.facebook.com/joyeria.gutierrez.92',NULL,'https://twitter.com/gutierrezjoyeri','https://www.instagram.com/gutierrezjewelry/','9611698198','Enoch Guti&eacute;rrez Cruz',NULL,NULL,'52','1','¡Hola!','9611698198'),
(1233,'Belle Suculente','Belle Suculente','Belle Suculente',NULL,'../../wd/webfiles/files/img/LogoUnoEmpresa/EMPRESA_1233/1233-7ea891.jpeg',NULL,NULL,NULL,NULL,'Tuxtla Gutierrez',NULL,'961',NULL,'BelleSuculente@gmail.com',NULL,NULL,NULL,NULL,NULL,'Belle Suculente',NULL,NULL,NULL,NULL,NULL,NULL),
(1273,'La Casita de Esteban','La Casita de Esteban','La Casita de Esteban','../../wd/webfiles/files/img/LogoUnoEmpresa/EMPRESA_1273/1273-5decd4.png','../../wd/webfiles/files/img/LogoUnoEmpresa/EMPRESA_1273/1273-5decd4.png',NULL,NULL,NULL,'lacasit','Tuxtla Guti&eacute;rrez','Av. de los Tr&eacute;boles 414 D Fraccionamiento Real del Bosque C.P 29050','961 328 4677',NULL,'ferarrmer@hotmail.com','https://www.facebook.com/pages/category/Local-Business/La-Casita-de-Esteban-204712763813339/',NULL,NULL,'https://www.instagram.com/lacasitadeesteban/',NULL,'La Casita de Esteban','16.7029338','-93.1709811',NULL,NULL,NULL,NULL),
(1283,'LA ENVIDIA - Men&uacute; Digital','LA ENVIDIA - Cantina Regional','LA ENVIDIA - Cantina Regional','../../wd/webfiles/files/img/IconoEmpresa/EMPRESA_1283/1283-42f207.png','../../wd/webfiles/files/img/LogoUnoEmpresa/EMPRESA_1283/1283-7cd0dc.png',NULL,'../../wdv2/files/image/LOGOPDF/EMPRESA_1283/1283-cb9f8a.png',NULL,NULL,'EDITAR',NULL,'9612853076',NULL,'laenvidia@gmail.com',NULL,NULL,NULL,NULL,NULL,'LA ENVIDIA - Cantina Regional',NULL,NULL,NULL,NULL,NULL,NULL),
(1294,'RESTAURANTE ANGELES','RESTAURANTE ANGELES','RESTAURANTE ANGELES SA DE CV','../../wd/webfiles/files/img/LogoUnoEmpresa/EMPRESA_1294/1294-150019.jpg','../../wd/webfiles/files/img/LogoUnoEmpresa/EMPRESA_1294/1294-de3e96.png','../../wd/webfiles/files/img/LogoDosEmpresa/EMPRESA_1294/1294-ce672c.png','../../wdv2/files/image/LOGOPDF/EMPRESA_1294/1294-0cb118.png',NULL,NULL,'TAPACHULA CHIAPAS','17 ORIENTE NORTE 100','1234567890',NULL,'restauranteangeles@gmail.com',NULL,NULL,NULL,NULL,NULL,'RESTAURANTE ANGELES',NULL,NULL,NULL,NULL,NULL,NULL),
(1296,'RED DE CONSUMO SANO A.C.','RED DE CONSUMO SANO A.C.','RED DE CONSUMO SANO A.C.','../../wd/webfiles/files/img/IconoEmpresa/EMPRESA_1296/1296-cafd57.png','../../wd/webfiles/files/img/LogoUnoEmpresa/EMPRESA_1296/1296-0d5e2c.png',NULL,NULL,NULL,NULL,'EDITAR',NULL,'9613659190',NULL,'tsanchezo@gmail.com',NULL,NULL,NULL,NULL,NULL,'RED DE CONSUMO SANO A.C.',NULL,NULL,NULL,NULL,NULL,NULL),
(1325,'LEJMEL','LEJMEL','LEJMEL',NULL,NULL,NULL,NULL,NULL,NULL,'EDITAR',NULL,'961111',NULL,'danielacardenasgomez@gmail.com',NULL,NULL,NULL,NULL,NULL,'LEJMEL',NULL,NULL,NULL,NULL,NULL,NULL),
(1328,'Mostachos pizza','Mostachos pizza','MARTHA ESTELA UHLIG KANTER','../../wd/webfiles/files/img/IconoEmpresa/EMPRESA_1328/1328-83bad6.png','../../wd/webfiles/files/img/LogoUnoEmpresa/EMPRESA_1328/1328-5f5211.png',NULL,NULL,NULL,NULL,'HUIXTLA, CHIAPAS.','AV. CENTRAL NORTE # 15 B ZONA CENTRO','(96464) LIN. 1_ 20932;  LIN. 2_ 20351_                     C','1134957',NULL,'https://www.facebook.com/mostachospizzahuixtla',NULL,NULL,NULL,NULL,'Mostachos pizza','15.139123','-92.465618',NULL,NULL,NULL,NULL),
(1340,'QU&Iacute;MICA MEDICA','QU&Iacute;MICA MEDICA','JUANA ROLANDA CASTELLANOS VICTORIA',NULL,'../../wd/webfiles/files/img/LogoUnoEmpresa/EMPRESA_1340/1340-1ca0cc.jpg',NULL,NULL,NULL,NULL,'Tuxtla Gutierrez',NULL,'9616931991',NULL,'quimicamedica@hotmail.com',NULL,NULL,NULL,NULL,NULL,'JUANA ROLANDA CASTELLANOS VICTORIA',NULL,NULL,NULL,NULL,NULL,NULL),
(1356,'Nutrigen','Nutrigen','Jorge Alberto Sanchez Cordova','../../wd/webfiles/files/img/IconoEmpresa/EMPRESA_1356/1356-57dfff.png','../../wd/webfiles/files/img/LogoUnoEmpresa/EMPRESA_1356/1356-e44c02.png','../../wd/webfiles/files/img/LogoDosEmpresa/EMPRESA_1356/1356-694cec.png',NULL,NULL,NULL,'Tuxtla Gutierrez ',NULL,'1010101010','https://nutrigen.xenio.mx/','comerciosekina@gmail.com',NULL,NULL,NULL,NULL,NULL,'Suplementos alimenticios',NULL,NULL,NULL,NULL,NULL,NULL),
(1365,'CASA GRANDE SANTO DOMINGO ','CASA GRANDE SANTO DOMINGO','Sociedad Cooperativa Centro Tur&iacute;stico Santo Domingo S.C.L.','../../wd/webfiles/files/img/IconoEmpresa/EMPRESA_1365/1365-4c432d.png','../../wd/webfiles/files/img/LogoUnoEmpresa/EMPRESA_1365/1365-3b6ab2.jpeg',NULL,NULL,NULL,NULL,'Santo Domingo, Chiapas ',' Espa&ntilde;a 15, C&aacute;rdenas, Santo Domingo, Chiapas ','962 243 88 89','https://casagranderestaurante.xenio.mx/','enrique_braun_1929@hotmail.com',NULL,NULL,NULL,NULL,NULL,'Sociedad Cooperativa Centro Tur&iacute;stico Santo Domingo S.C.L.','15.0300695','-92.1063532',NULL,NULL,NULL,NULL),
(1371,'Mariscos Chuchin','HERNESTINA ITURBE MANDUJANO','HERNESTINA ITURBE MANDUJANO','../../wd/webfiles/files/img/IconoEmpresa/EMPRESA_1371/1371-f85dd5.png','../../wd/webfiles/files/img/LogoUnoEmpresa/EMPRESA_1371/1371-433ca7.png',NULL,'../../wdv2/files/image/LOGOPDF/EMPRESA_1371/1371-8179ba.png',NULL,NULL,'EDITAR',NULL,'9616153507',NULL,'hernestina.iturbe@hotmail.com',NULL,NULL,NULL,NULL,NULL,'HERNESTINA ITURBE MANDUJANO',NULL,NULL,NULL,NULL,NULL,NULL),
(1408,' BENJAMIN LUNA TOLEDO',' BENJAMIN LUNA TOLEDO',' BENJAMIN LUNA TOLEDO',NULL,NULL,NULL,NULL,NULL,NULL,'Cintalapa','Calle: CALLE CENTRAL SUR, ENTRE OCTAVA Y NOVENA SUR ORIENTE Num. Ext: 770 Num. Int: A Colonia: BARRIO GUADALUPE C.p: 30400 Ciudad: Cintalapa','9616907255',NULL,'agrioeste_facturas@hotmail.com',NULL,NULL,NULL,NULL,NULL,' BENJAMIN LUNA TOLEDO',NULL,NULL,NULL,NULL,NULL,NULL),
(1441,'SAFAERA BAR SA DE CV','SAFAERA BAR SA DE CV','SAFAERA BAR SA DE CV',NULL,NULL,NULL,'../../wdv2/files/image/LOGOPDF/EMPRESA_1441/1441-9ab4a7.png',NULL,NULL,'EDITAR',NULL,'10101010101',NULL,'safaera@gmail.com',NULL,NULL,NULL,NULL,NULL,'SAFAERA BAR SA DE CV',NULL,NULL,NULL,NULL,NULL,NULL),
(1445,'Classic by Baruva','Classic by Baruva','Classic by Baruva',NULL,NULL,NULL,NULL,NULL,NULL,'Tuxtla','15 poniente norte','0',NULL,'classic@gmail.com',NULL,NULL,NULL,NULL,NULL,'Classic by Baruva',NULL,NULL,NULL,NULL,NULL,NULL),
(1506,'Belle Suculente','Belle Suculente','Belle Suculente',NULL,'../../wd/webfiles/files/img/LogoUnoEmpresa/EMPRESA_1506/1506-a5cd88.jpeg',NULL,NULL,NULL,NULL,'las  haciendas',NULL,'961','Fraccionamiento las  haciendas, calle hacienda Real #12 San Crist&oacute;bal de las Casas, Chiapas','popoito82@hotmail.com',NULL,NULL,NULL,NULL,NULL,'Belle Suculente',NULL,NULL,NULL,NULL,NULL,NULL),
(2573,'Men&uacute; LaHay','LAHAY','LAHAY',NULL,'../../wd/webfiles/files/img/LogoUnoEmpresa/EMPRESA_2573/2573-aded39.jpg','../../wd/webfiles/files/img/LogoDosEmpresa/EMPRESA_2573/2573-708b18.jpg','../../wdv2/files/image/LOGOPDF/EMPRESA_2573/2573-e5c35b.jpg',NULL,NULL,'Tuxtla Gutierrez ','Boulevar Belisario Dominguez','010101010101',NULL,'admin@lahay.com',NULL,NULL,NULL,NULL,NULL,'LAHAY - NIGHT CLUB',NULL,NULL,NULL,NULL,NULL,NULL),
(4756,'RED JATROPHA CURCAS','RED JATROPHA CURCAS','RED MEXICANA DE BIOPRODUCTORES DE JATROPHA CURCAS',NULL,'../../wd/webfiles/files/img/LogoUnoEmpresa/EMPRESA_4756/4756-3e3047.png',NULL,NULL,NULL,NULL,'Tuxtla Guti&eacute;rrez','Av. 16 de Septiembre #86 entre Tabasco y Pencil','9611737379','www.redjatropha.com','red.njatrophacurcas@gmail.com',NULL,NULL,NULL,NULL,NULL,'RED MEXICANA DE BIOPRODUCTORES DE JATROPHA CURCAS','16.74297183610047','-93.0921338672541',NULL,NULL,NULL,NULL),
(5285,'Xenio ERP','Xenio ERP','Xenio ERP',NULL,NULL,NULL,NULL,NULL,NULL,'EDITAR',NULL,'9999036537',NULL,'xenioerpproducto@gmail.com',NULL,NULL,NULL,NULL,NULL,'Xenio ERP',NULL,NULL,NULL,NULL,NULL,NULL),
(5286,'Xenio Punto de Venta','Xenio Punto de Venta','Xenio Punto de Venta',NULL,NULL,NULL,NULL,NULL,NULL,'EDITAR',NULL,'9999036537',NULL,'xeniopuntoventa@gmail.com',NULL,NULL,NULL,NULL,NULL,'Xenio Punto de Venta',NULL,NULL,NULL,NULL,NULL,NULL),
(5287,'Xenio Men&uacute; Digital','Xenio Men&uacute; Digital','Xenio Men&uacute; Digital',NULL,NULL,NULL,NULL,NULL,NULL,'EDITAR',NULL,'9999036537',NULL,'xeniomenu@gmail.com',NULL,NULL,NULL,NULL,NULL,'Xenio Men&uacute; Digital',NULL,NULL,NULL,NULL,NULL,NULL),
(5288,'Xenio Tienda en Linea','Xenio Tienda en Linea','Xenio Tienda en Linea',NULL,NULL,NULL,NULL,NULL,NULL,'EDITAR',NULL,'9999036537',NULL,'xeniotiendaenlinea@gmail.com',NULL,NULL,NULL,NULL,NULL,'Xenio Tienda en Linea',NULL,NULL,NULL,NULL,NULL,NULL),
(5291,'Xenio Pagina Web','Xenio Pagina Web','Xenio Pagina Web',NULL,NULL,NULL,NULL,NULL,NULL,'EDITAR',NULL,'9999036537',NULL,'paginaweb@gmail.com',NULL,NULL,NULL,NULL,NULL,'Xenio Pagina Web',NULL,NULL,NULL,NULL,NULL,NULL),
(7027,'GASSA','GASSA','GASSA','../../wd/webfiles/files/img/IconoEmpresa/EMPRESA_7027/7027-52bf87.png','../../wd/webfiles/files/img/LogoUnoEmpresa/EMPRESA_7027/7027-d5e8c4.png','../../wd/webfiles/files/img/LogoDosEmpresa/EMPRESA_7027/7027-a5ea43.jpg','../../wdv2/files/image/LOGOPDF/EMPRESA_7027/7027-52deea.jpg',NULL,NULL,'JALISCO','Calle: COOPERACI&Oacute;N Num. Ext: 23 Num. Int: . Colonia: LA JOYA PARQUE INDUSTRIAL C.p: 47410 Ciudad: JALISCO','01','www.gassa.mx','lourdesmeridao@gmail.com','https://www.facebook.com/Gassalud/',NULL,NULL,'https://www.instagram.com/gassa_cofepris/',NULL,'GASSA','16.743468263552415',' -93.16100715557737',NULL,NULL,NULL,NULL),
(8664,'LABORATORIO HERNANDEZ GORDILLO SA DE CV','LABORATORIO HERNANDEZ GORDILLO SA DE CV','LABORATORIO HERNANDEZ GORDILLO SA DE CV',NULL,'../../wd/webfiles/files/img/LogoUnoEmpresa/EMPRESA_8664/8664-8e324d.png',NULL,NULL,NULL,NULL,'TUXTLA',NULL,'9611555658',NULL,'hergogen@gmail.com','https://m.facebook.com/HergogenMatriz',NULL,NULL,NULL,NULL,'LABORATORIO HERNANDEZ GORDILLO SA DE CV',NULL,NULL,'52','1','¡Hola! Me interesa uno de sus servicios.','9611142032'),
(11897,'COMPUTEC','COMPUTEC','COMPUTADORAS Y TECNOLOG&Iacute;AS DE M&Eacute;XICO','../../wd/webfiles/files/img/IconoEmpresa/EMPRESA_11897/11897-851c0b.png','../../wd/webfiles/files/img/LogoUnoEmpresa/EMPRESA_11897/11897-27fdb8.png',NULL,NULL,NULL,NULL,'TUXTLA',NULL,'9613377746','computec.xenio.mx','axelcalderonurieta@gmail.com',NULL,NULL,NULL,NULL,NULL,'COMPUTEC',NULL,NULL,NULL,NULL,NULL,NULL),
(14850,'MQC STORE','MQC STORE','Maya Quetzal Comunicaciones S.A. de C.V.',NULL,'../../wd/webfiles/files/img/LogoUnoEmpresa/EMPRESA_14850/14850-fa4f89.png',NULL,NULL,NULL,NULL,'TUXTLA GUTI&Eacute;RREZ','Calzada al Sumidero #1653.\r\nFracc. Bosques del Parque.\r\nTuxtla Guti&eacute;rrez, Chiapas. C.P. 29034.','9616169134','mqcstore.xenio.mx','rogelio.mendoza@mqc.mx','https://www.facebook.com/','https://www.youtube.com/',NULL,'https://www.instagram.com/',NULL,'MQC STORE',NULL,NULL,'52','1','¡Hola! Me interesa uno de sus productos.','9612521571'),
(16032,'WEFON TELEFONIA','WEFON TELEFONIA','WEFON TELEFONIA',NULL,'../../wd/webfiles/files/img/LogoUnoEmpresa/EMPRESA_16032/16032-e97983.jpg','../../wd/webfiles/files/img/LogoDosEmpresa/EMPRESA_16032/16032-7537cc.jpg','../../wdv2/files/image/LOGOPDF/EMPRESA_16032/16032-d00e02.jpg',NULL,NULL,'Tuxtla Guti&eacute;rrez ',NULL,'9611772409','www.wefon.com','wefon.telefonia@gmail.com',NULL,NULL,NULL,NULL,NULL,'WEFON TELEFONIA',NULL,NULL,NULL,NULL,NULL,NULL),
(17399,'GRUPO ICEBERG DE CHIAPAS SA DE CV','GRUPO ICEBERG DE CHIAPAS SA DE CV','GRUPO ICEBERG DE CHIAPAS SA DE CV',NULL,NULL,NULL,NULL,NULL,NULL,'Tuxtla',NULL,'5617289225','www.menuromani.xenio.mx','romanirestaurante@outlook.es',NULL,NULL,NULL,NULL,NULL,'GRUPO ICEBERG DE CHIAPAS SA DE CV',NULL,NULL,NULL,NULL,NULL,NULL),
(38934,'TURISMO UNION JUAREZ','UNION JUAREZ ','UNION JUAREZ ','../../wd/webfiles/files/img/IconoEmpresa/EMPRESA_38934/38934-a7b24a.png','../../wd/webfiles/files/img/LogoUnoEmpresa/EMPRESA_38934/38934-497940.PNG',NULL,NULL,NULL,'UNIONTU','Uni&oacute;n Ju&aacute;rez, Chiapas.','Calle Mariano Escobedo esquina con av. Hidalgo ','9621061242','https://unionjuarez.gob.mx/','turismounionjuarez2427@gmail.com','https://www.facebook.com/share/15hwNCiJMh/?mibextid=LQQJ4d',NULL,NULL,NULL,NULL,NULL,'15.0609073','-92.0853974',NULL,NULL,NULL,NULL),
(42056,'ground coffee shop','Expendio de caf&eacute; y cafeter&iacute;a','Ground Coffee Shop',NULL,'../../wd/webfiles/files/img/LogoUnoEmpresa/EMPRESA_42056/42056-4738d8.png','../../wd/webfiles/files/img/LogoDosEmpresa/EMPRESA_42056/42056-bac585.png','../../wdv2/files/image/LOGOPDF/EMPRESA_42056/42056-c4adf6.jpeg',NULL,NULL,'Tuxtla Gutierrez','Plaza San Jos&eacute; Local 7, Ter&aacute;n','9611977863','https://groundcoffeeshop.xenio.mx/','groundcoffeeshop.mx@gmail.com','https://www.facebook.com/profile.php?id=61560177115355&amp;mibextid=ZbWKwL','https://www.tiktok.com/@groundcoffeeshop?_t=8nspMWyH47C&amp;_r=1',NULL,'https://www.instagram.com/groundcoffee.mx/',NULL,'Expendio de caf&eacute; y cafeter&iacute;a ubicada en el estado de Chiapas.',NULL,NULL,NULL,NULL,NULL,NULL),
(45390,'TURISMO UNION JUAREZ','TURISMO UNION JUAREZ','TURISMO UNION JUAREZ',NULL,NULL,NULL,NULL,NULL,NULL,'Uni&oacute;n Ju&aacute;rez',NULL,'962010101',NULL,'turismo@unionjuarez.gob.mx',NULL,NULL,NULL,NULL,NULL,'TURISMO UNION JUAREZ',NULL,NULL,NULL,NULL,NULL,NULL);

/*Table structure for table `ADMLogErrores` */

DROP TABLE IF EXISTS `ADMLogErrores`;

CREATE TABLE `ADMLogErrores` (
  `IDLOG` int(11) NOT NULL AUTO_INCREMENT,
  `NUMERO` int(11) DEFAULT NULL,
  `MENSAJE` varchar(500) DEFAULT NULL,
  `REGIDUSUARIO` int(11) DEFAULT NULL,
  `REGFECHA` datetime DEFAULT NULL,
  `IDFUNCION` int(11) DEFAULT NULL,
  `IDSUCURSAL` int(11) DEFAULT NULL,
  `DIRECCIONMAC` varchar(200) DEFAULT NULL,
  `DIRECCIONIP` varchar(200) DEFAULT NULL,
  `IDEMPRESA` int(11) DEFAULT NULL,
  `IDPERFIL` int(11) DEFAULT NULL,
  PRIMARY KEY (`IDLOG`),
  KEY `IDEMPRESA` (`IDEMPRESA`)
) ENGINE=InnoDB AUTO_INCREMENT=12190 DEFAULT CHARSET=latin1 COLLATE=latin1_spanish_ci;

/*Data for the table `ADMLogErrores` */

insert  into `ADMLogErrores`(`IDLOG`,`NUMERO`,`MENSAJE`,`REGIDUSUARIO`,`REGFECHA`,`IDFUNCION`,`IDSUCURSAL`,`DIRECCIONMAC`,`DIRECCIONIP`,`IDEMPRESA`,`IDPERFIL`) values 
(12138,1267,'Illegal mix of collations (latin1_spanish_ci,IMPLICIT) and (latin1_swedish_ci,IMPLICIT) for operation \'=\'',461,'2020-04-17 18:04:31',859,1675,'ARP: IN 1 ENTRIES','187.171.30.252',NULL,NULL),
(12139,1267,'Illegal mix of collations (latin1_spanish_ci,IMPLICIT) and (latin1_swedish_ci,IMPLICIT) for operation \'=\'',NULL,'2020-04-17 18:09:26',NULL,NULL,NULL,NULL,NULL,NULL),
(12140,1267,'Illegal mix of collations (latin1_spanish_ci,IMPLICIT) and (latin1_swedish_ci,IMPLICIT) for operation \'=\'',NULL,'2020-04-17 18:12:33',NULL,NULL,NULL,NULL,NULL,NULL),
(12141,1048,'Column \'IDTIPOSECCION\' cannot be null',461,'2020-04-17 18:31:23',859,1675,'ARP: IN 1 ENTRIES','187.171.30.252',NULL,NULL),
(12142,1265,'Data truncated for column \'MENFECHA\' at row 1',461,'2020-04-17 19:08:06',857,1675,'ARP: IN 1 ENTRIES','187.171.30.252',NULL,NULL),
(12143,1644,'No existen datos de esta empresa en paginas web',461,'2020-04-17 19:11:08',857,1675,'ARP: IN 1 ENTRIES','187.171.30.252',NULL,NULL),
(12144,1062,'Duplicate entry \'13-3\' for key \'IDMENU\'',55,'2020-04-20 12:07:22',857,83,'ARP: IN 1 ENTRIES','189.129.74.138',NULL,NULL),
(12145,1062,'Duplicate entry \'13-3\' for key \'IDMENU\'',55,'2020-04-20 12:07:34',857,83,'ARP: IN 1 ENTRIES','189.129.74.138',NULL,NULL),
(12146,1451,'Cannot delete or update a parent row: a foreign key constraint fails (`DBPAGINASWEBV2`.`WEBMenuSeccionesArticulos`, CONSTRAINT `WEBMenuSeccionesArticulos_ibfk_2` FOREIGN KEY (`IDMENUSECCION`) REFERENCES `WEBMenuSecciones` (`IDMENUSECCION`))',68,'2020-05-13 17:39:53',857,90,'ARP: IN 2 ENTRIES','189.201.153.75',NULL,NULL),
(12147,1451,'Cannot delete or update a parent row: a foreign key constraint fails (`DBPAGINASWEBV2`.`WEBMenuSeccionesArticulos`, CONSTRAINT `WEBMenuSeccionesArticulos_ibfk_2` FOREIGN KEY (`IDMENUSECCION`) REFERENCES `WEBMenuSecciones` (`IDMENUSECCION`))',68,'2020-05-13 17:40:08',857,90,'ARP: IN 2 ENTRIES','189.201.153.75',NULL,NULL),
(12148,1451,'Cannot delete or update a parent row: a foreign key constraint fails (`DBPAGINASWEBV2`.`WEBMenuSeccionesArticulos`, CONSTRAINT `WEBMenuSeccionesArticulos_ibfk_2` FOREIGN KEY (`IDMENUSECCION`) REFERENCES `WEBMenuSecciones` (`IDMENUSECCION`))',68,'2020-05-13 18:08:43',857,90,'ARP: IN 2 ENTRIES','189.201.153.75',NULL,NULL),
(12149,1064,'You have an error in your SQL syntax; check the manual that corresponds to your MariaDB server version for the right syntax to use near \'NULL\' at line 1',68,'2020-05-13 18:13:18',857,90,'ARP: IN 2 ENTRIES','189.201.153.75',NULL,NULL),
(12150,1267,'Illegal mix of collations (latin1_spanish_ci,IMPLICIT) and (latin1_swedish_ci,IMPLICIT) for operation \'=\'',728,'2020-05-13 20:50:58',857,1613,'ARP: IN 2 ENTRIES','187.135.240.99',NULL,NULL),
(12151,1267,'Illegal mix of collations (latin1_spanish_ci,IMPLICIT) and (latin1_swedish_ci,IMPLICIT) for operation \'=\'',728,'2020-05-13 20:58:15',857,1613,'ARP: IN 2 ENTRIES','187.135.240.99',NULL,NULL),
(12152,1267,'Illegal mix of collations (latin1_spanish_ci,IMPLICIT) and (latin1_swedish_ci,IMPLICIT) for operation \'=\'',728,'2020-05-14 10:45:03',857,1613,'ARP: IN 2 ENTRIES','187.135.240.99',NULL,NULL),
(12153,1267,'Illegal mix of collations (latin1_spanish_ci,IMPLICIT) and (latin1_swedish_ci,IMPLICIT) for operation \'=\'',728,'2020-05-14 10:49:02',857,1613,'ARP: IN 2 ENTRIES','187.135.240.99',NULL,NULL),
(12154,1267,'Illegal mix of collations (latin1_spanish_ci,IMPLICIT) and (latin1_swedish_ci,IMPLICIT) for operation \'=\'',728,'2020-05-14 10:49:53',857,1613,'ARP: IN 2 ENTRIES','187.135.240.99',NULL,NULL),
(12155,1267,'Illegal mix of collations (latin1_spanish_ci,IMPLICIT) and (latin1_swedish_ci,IMPLICIT) for operation \'=\'',68,'2020-05-14 11:05:21',857,90,'ARP: IN 2 ENTRIES','189.201.153.75',NULL,NULL),
(12156,1267,'Illegal mix of collations (latin1_spanish_ci,IMPLICIT) and (latin1_swedish_ci,IMPLICIT) for operation \'=\'',68,'2020-05-14 11:09:12',857,90,'ARP: IN 2 ENTRIES','189.201.153.75',NULL,NULL),
(12157,1267,'Illegal mix of collations (latin1_spanish_ci,IMPLICIT) and (latin1_swedish_ci,IMPLICIT) for operation \'=\'',68,'2020-05-14 11:09:49',857,90,'ARP: IN 2 ENTRIES','189.201.153.75',NULL,NULL),
(12158,1267,'Illegal mix of collations (latin1_spanish_ci,IMPLICIT) and (latin1_swedish_ci,IMPLICIT) for operation \'=\'',68,'2020-05-14 11:10:01',857,90,'ARP: IN 2 ENTRIES','189.201.153.75',NULL,NULL),
(12159,1267,'Illegal mix of collations (latin1_spanish_ci,IMPLICIT) and (latin1_swedish_ci,IMPLICIT) for operation \'=\'',68,'2020-05-14 11:51:06',857,90,'ARP: IN 2 ENTRIES','189.201.153.75',NULL,NULL),
(12160,1267,'Illegal mix of collations (latin1_spanish_ci,IMPLICIT) and (latin1_swedish_ci,IMPLICIT) for operation \'=\'',68,'2020-05-14 11:53:37',857,90,'ARP: IN 2 ENTRIES','189.201.153.75',NULL,NULL),
(12161,1267,'Illegal mix of collations (latin1_spanish_ci,IMPLICIT) and (latin1_swedish_ci,IMPLICIT) for operation \'=\'',68,'2020-05-14 12:00:31',857,90,'ARP: IN 2 ENTRIES','189.201.153.75',NULL,NULL),
(12162,1267,'Illegal mix of collations (latin1_spanish_ci,IMPLICIT) and (latin1_swedish_ci,IMPLICIT) for operation \'=\'',68,'2020-05-14 12:18:54',857,90,'ARP: IN 2 ENTRIES','189.201.153.75',NULL,NULL),
(12163,1267,'Illegal mix of collations (latin1_spanish_ci,IMPLICIT) and (latin1_swedish_ci,IMPLICIT) for operation \'=\'',68,'2020-05-14 12:20:32',857,90,'ARP: IN 2 ENTRIES','189.201.153.75',NULL,NULL),
(12164,1267,'Illegal mix of collations (latin1_spanish_ci,IMPLICIT) and (latin1_swedish_ci,IMPLICIT) for operation \'=\'',68,'2020-05-14 12:21:30',857,90,'ARP: IN 2 ENTRIES','189.201.153.75',NULL,NULL),
(12165,1267,'Illegal mix of collations (latin1_spanish_ci,IMPLICIT) and (latin1_swedish_ci,IMPLICIT) for operation \'=\'',68,'2020-05-14 12:25:29',857,90,'ARP: IN 2 ENTRIES','189.201.153.75',NULL,NULL),
(12166,1267,'Illegal mix of collations (latin1_spanish_ci,IMPLICIT) and (latin1_swedish_ci,IMPLICIT) for operation \'=\'',728,'2020-05-14 13:54:05',857,1613,'ARP: IN 2 ENTRIES','187.135.240.99',NULL,NULL),
(12167,1451,'Cannot delete or update a parent row: a foreign key constraint fails (`DBPAGINASWEBV2`.`WEBMenuSeccionesArticulos`, CONSTRAINT `WEBMenuSeccionesArticulos_ibfk_2` FOREIGN KEY (`IDMENUSECCION`) REFERENCES `WEBMenuSecciones` (`IDMENUSECCION`))',728,'2020-05-14 13:57:14',857,1613,'ARP: IN 2 ENTRIES','187.135.240.99',NULL,NULL),
(12168,1451,'Cannot delete or update a parent row: a foreign key constraint fails (`DBPAGINASWEBV2`.`WEBMenuSeccionesArticulos`, CONSTRAINT `WEBMenuSeccionesArticulos_ibfk_2` FOREIGN KEY (`IDMENUSECCION`) REFERENCES `WEBMenuSecciones` (`IDMENUSECCION`))',728,'2020-05-14 13:57:19',857,1613,'ARP: IN 2 ENTRIES','187.135.240.99',NULL,NULL),
(12169,1451,'Cannot delete or update a parent row: a foreign key constraint fails (`DBPAGINASWEBV2`.`WEBMenuSeccionesArticulos`, CONSTRAINT `WEBMenuSeccionesArticulos_ibfk_2` FOREIGN KEY (`IDMENUSECCION`) REFERENCES `WEBMenuSecciones` (`IDMENUSECCION`))',728,'2020-05-14 13:57:33',857,1613,'ARP: IN 2 ENTRIES','187.135.240.99',NULL,NULL),
(12170,1451,'Cannot delete or update a parent row: a foreign key constraint fails (`DBPAGINASWEBV2`.`WEBMenuSeccionesArticulos`, CONSTRAINT `WEBMenuSeccionesArticulos_ibfk_2` FOREIGN KEY (`IDMENUSECCION`) REFERENCES `WEBMenuSecciones` (`IDMENUSECCION`))',728,'2020-05-14 14:15:58',857,1613,'ARP: IN 2 ENTRIES','187.135.240.99',NULL,NULL),
(12171,1267,'Illegal mix of collations (latin1_spanish_ci,IMPLICIT) and (latin1_swedish_ci,IMPLICIT) for operation \'=\'',68,'2020-05-14 15:02:16',857,90,'ARP: IN 2 ENTRIES','189.201.153.75',NULL,NULL),
(12172,1267,'Illegal mix of collations (latin1_spanish_ci,IMPLICIT) and (latin1_swedish_ci,IMPLICIT) for operation \'=\'',68,'2020-05-14 15:03:51',857,90,'ARP: IN 2 ENTRIES','189.201.153.75',NULL,NULL),
(12173,1267,'Illegal mix of collations (latin1_spanish_ci,IMPLICIT) and (latin1_swedish_ci,IMPLICIT) for operation \'=\'',68,'2020-05-14 15:08:11',857,90,'ARP: IN 2 ENTRIES','189.201.153.75',NULL,NULL),
(12174,1267,'Illegal mix of collations (latin1_spanish_ci,IMPLICIT) and (latin1_swedish_ci,IMPLICIT) for operation \'=\'',68,'2020-05-14 15:13:42',857,90,'ARP: IN 2 ENTRIES','189.201.153.75',NULL,NULL),
(12175,1267,'Illegal mix of collations (latin1_spanish_ci,IMPLICIT) and (latin1_swedish_ci,IMPLICIT) for operation \'=\'',68,'2020-05-14 15:17:14',857,90,'ARP: IN 2 ENTRIES','189.201.153.75',NULL,NULL),
(12176,1267,'Illegal mix of collations (latin1_spanish_ci,IMPLICIT) and (latin1_swedish_ci,IMPLICIT) for operation \'=\'',68,'2020-05-14 15:17:54',857,90,'ARP: IN 2 ENTRIES','189.201.153.75',NULL,NULL),
(12177,1267,'Illegal mix of collations (latin1_spanish_ci,IMPLICIT) and (latin1_swedish_ci,IMPLICIT) for operation \'=\'',68,'2020-05-14 15:25:02',857,90,'ARP: IN 2 ENTRIES','189.201.153.75',NULL,NULL),
(12178,1267,'Illegal mix of collations (latin1_spanish_ci,IMPLICIT) and (latin1_swedish_ci,IMPLICIT) for operation \'=\'',68,'2020-05-14 15:32:12',857,90,'ARP: IN 2 ENTRIES','189.201.153.75',NULL,NULL),
(12179,1267,'Illegal mix of collations (latin1_spanish_ci,IMPLICIT) and (latin1_swedish_ci,IMPLICIT) for operation \'=\'',68,'2020-05-14 15:37:15',857,90,'ARP: IN 2 ENTRIES','189.201.153.75',NULL,NULL),
(12180,1267,'Illegal mix of collations (latin1_spanish_ci,IMPLICIT) and (latin1_swedish_ci,IMPLICIT) for operation \'=\'',68,'2020-05-14 15:54:05',857,90,'ARP: IN 2 ENTRIES','189.201.153.75',NULL,NULL),
(12181,1267,'Illegal mix of collations (latin1_spanish_ci,IMPLICIT) and (latin1_swedish_ci,IMPLICIT) for operation \'=\'',68,'2020-05-14 15:54:33',857,90,'ARP: IN 2 ENTRIES','189.201.153.75',NULL,NULL),
(12182,1267,'Illegal mix of collations (latin1_spanish_ci,IMPLICIT) and (latin1_swedish_ci,IMPLICIT) for operation \'=\'',68,'2020-05-14 15:58:04',857,90,'ARP: IN 2 ENTRIES','189.201.153.75',NULL,NULL),
(12183,1267,'Illegal mix of collations (latin1_spanish_ci,IMPLICIT) and (latin1_swedish_ci,IMPLICIT) for operation \'=\'',68,'2020-05-14 15:59:36',857,90,'ARP: IN 2 ENTRIES','189.201.153.75',NULL,NULL),
(12184,1267,'Illegal mix of collations (latin1_spanish_ci,IMPLICIT) and (latin1_swedish_ci,IMPLICIT) for operation \'=\'',68,'2020-05-14 16:00:05',857,90,'ARP: IN 2 ENTRIES','189.201.153.75',NULL,NULL),
(12185,1451,'Cannot delete or update a parent row: a foreign key constraint fails (`DBPAGINASWEBV2`.`WEBMenuSeccionesArticulos`, CONSTRAINT `WEBMenuSeccionesArticulos_ibfk_2` FOREIGN KEY (`IDMENUSECCION`) REFERENCES `WEBMenuSecciones` (`IDMENUSECCION`))',728,'2020-05-14 17:22:21',857,1613,'ARP: IN 2 ENTRIES','187.135.240.99',NULL,NULL),
(12186,1451,'Cannot delete or update a parent row: a foreign key constraint fails (`DBPAGINASWEBV2`.`WEBMenuSeccionesArticulos`, CONSTRAINT `WEBMenuSeccionesArticulos_ibfk_2` FOREIGN KEY (`IDMENUSECCION`) REFERENCES `WEBMenuSecciones` (`IDMENUSECCION`))',68,'2020-05-14 17:23:47',857,90,'ARP: IN 2 ENTRIES','189.201.153.75',NULL,NULL),
(12187,1451,'Cannot delete or update a parent row: a foreign key constraint fails (`DBPAGINASWEBV2`.`WEBMenuSeccionesArticulos`, CONSTRAINT `WEBMenuSeccionesArticulos_ibfk_2` FOREIGN KEY (`IDMENUSECCION`) REFERENCES `WEBMenuSecciones` (`IDMENUSECCION`))',728,'2020-05-16 19:31:34',857,1613,'ARP: IN 2 ENTRIES','189.148.92.165',NULL,NULL),
(12188,1048,'Column \'IDSECCIONTIPOUSO\' cannot be null',744,'2020-08-04 17:59:30',857,2098,'ARP: IN 2 ENTRIES','189.148.5.48',NULL,NULL),
(12189,1451,'Cannot delete or update a parent row: a foreign key constraint fails (`DBPAGINASWEBV2`.`WEBMenuSeccionesArticulos`, CONSTRAINT `WEBMenuSeccionesArticulos_ibfk_2` FOREIGN KEY (`IDMENUSECCION`) REFERENCES `WEBMenuSecciones` (`IDMENUSECCION`))',853,'2021-06-03 10:46:14',857,9400,'ARP: IN 3 ENTRIES','189.201.153.73',NULL,NULL);

/*Table structure for table `ADMUsuarios` */

DROP TABLE IF EXISTS `ADMUsuarios`;

CREATE TABLE `ADMUsuarios` (
  `IDUSUARIO` int(11) NOT NULL AUTO_INCREMENT,
  `IDPERFIL` int(11) NOT NULL COMMENT '2',
  `IDEMPRESA` int(11) DEFAULT NULL,
  `USUARIO` varchar(50) NOT NULL COMMENT '3',
  `USUCONTRASENA` varchar(50) NOT NULL COMMENT '4',
  `USUCONTRASENAC` varchar(50) NOT NULL COMMENT '5',
  `REGIDEMPLEADO` int(11) NOT NULL COMMENT '6-HIDDEN',
  `REGFECHA` datetime NOT NULL COMMENT '7-HIDDEN',
  PRIMARY KEY (`IDUSUARIO`),
  KEY `IDPERFIL` (`IDPERFIL`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=latin1 COLLATE=latin1_spanish_ci;

/*Data for the table `ADMUsuarios` */

insert  into `ADMUsuarios`(`IDUSUARIO`,`IDPERFIL`,`IDEMPRESA`,`USUARIO`,`USUCONTRASENA`,`USUCONTRASENAC`,`REGIDEMPLEADO`,`REGFECHA`) values 
(1,181,71,'casatalentoalumno@gmail.com','a0c769a230ff7264c86be13a2c3b7c94','a0c769a230ff7264c86be13a2c3b7c94',171,'2020-04-05 09:22:05'),
(4,182,71,'casatalento@gmail.com','fd8d34400e7a671a00752626c2ebe519','fd8d34400e7a671a00752626c2ebe519',0,'0000-00-00 00:00:00'),
(7,181,71,'casatalento1@gmail.com','fd8d34400e7a671a00752626c2ebe519','fd8d34400e7a671a00752626c2ebe519',0,'0000-00-00 00:00:00'),
(9,181,71,'megasofia@gmail.com','a0c769a230ff7264c86be13a2c3b7c94','a0c769a230ff7264c86be13a2c3b7c94',171,'2020-04-03 17:41:27'),
(10,181,998,'megamega@gmail.com','a0c769a230ff7264c86be13a2c3b7c94','a0c769a230ff7264c86be13a2c3b7c94',655,'2020-04-03 17:45:24'),
(12,181,71,'p@gmail.com','a0c769a230ff7264c86be13a2c3b7c94','a0c769a230ff7264c86be13a2c3b7c94',171,'2020-04-05 09:22:28'),
(13,181,71,'p2@gmail.com','a0c769a230ff7264c86be13a2c3b7c94','a0c769a230ff7264c86be13a2c3b7c94',171,'2020-04-06 11:59:19');

/*Table structure for table `INVCatProductosMenuSecciones` */

DROP TABLE IF EXISTS `INVCatProductosMenuSecciones`;

CREATE TABLE `INVCatProductosMenuSecciones` (
  `IDPERMENUWEBPAGE` int(11) NOT NULL DEFAULT 0,
  `IDPRODUCTO` int(11) NOT NULL,
  `IDMENU` int(11) NOT NULL,
  `IDPERFILFUNCIONCRITERIO` int(11) DEFAULT NULL,
  `PFNUEVO` int(11) DEFAULT 0,
  `PFEDITAR` int(11) DEFAULT 0,
  `PFELIMINAR` int(11) DEFAULT 0,
  `PFCRITERIOTABLA` text DEFAULT NULL,
  `PFCONSULTAR` int(11) DEFAULT 0,
  `PFPROPIAEMPRESA` int(11) DEFAULT NULL,
  `PFPROPIASUCURSAL` int(11) DEFAULT NULL,
  `PFVERTODO` int(11) DEFAULT 0,
  `PFCRITERIOCONSULTA` text DEFAULT NULL,
  `PFIDUSUARIO` int(11) NOT NULL,
  `PFFECHA` datetime NOT NULL,
  KEY `IDMENU` (`IDMENU`),
  CONSTRAINT `INVCatProductosMenuSecciones_ibfk_1` FOREIGN KEY (`IDMENU`) REFERENCES `WEBMenu` (`IDMENU`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_spanish_ci;

/*Data for the table `INVCatProductosMenuSecciones` */

/*Table structure for table `SYSAuditoria` */

DROP TABLE IF EXISTS `SYSAuditoria`;

CREATE TABLE `SYSAuditoria` (
  `IDAUDITORIA` int(11) NOT NULL AUTO_INCREMENT,
  `IDSUCURSAL` int(11) DEFAULT NULL,
  `IDUSUARIO` int(11) DEFAULT NULL,
  `IDFUNCION` int(11) DEFAULT NULL,
  `IDTABLACAMPO` varchar(700) DEFAULT NULL,
  `IDTABLAVALOR` int(11) DEFAULT NULL,
  `NOMBRETABLA` varchar(500) DEFAULT NULL,
  `TIPOSENTENCIA` varchar(500) DEFAULT NULL,
  `COLUMNAS` varchar(700) DEFAULT NULL,
  `VALORESOLD` varchar(700) DEFAULT NULL,
  `DIRECCIONIP` varchar(200) DEFAULT NULL,
  `DIRECCIONMAC` varchar(200) DEFAULT NULL,
  `FECHA` datetime DEFAULT NULL,
  `IDEMPRESA` int(11) DEFAULT NULL,
  `IDPERFIL` int(11) DEFAULT NULL,
  PRIMARY KEY (`IDAUDITORIA`)
) ENGINE=InnoDB AUTO_INCREMENT=45572 DEFAULT CHARSET=latin1 COLLATE=latin1_spanish_ci;

/*Data for the table `SYSAuditoria` */

insert  into `SYSAuditoria`(`IDAUDITORIA`,`IDSUCURSAL`,`IDUSUARIO`,`IDFUNCION`,`IDTABLACAMPO`,`IDTABLAVALOR`,`NOMBRETABLA`,`TIPOSENTENCIA`,`COLUMNAS`,`VALORESOLD`,`DIRECCIONIP`,`DIRECCIONMAC`,`FECHA`,`IDEMPRESA`,`IDPERFIL`) values 
(45514,1675,461,825,'IDCLIENTE',1,'ADMClientes','editar','CLINOMBRECOMERCIAL,CLIVERPAGINAPRINCIPAL,CLIORDENPAGINAPRINCIPAL,IDGIRO,CLILOGO','El Andariego´,´NULL´,´16´,´1´,´../files/Empresas/ClientesBit360/Logos/EMPRESA_2/2-20eff3.PNG','192.168.1.140','EC:A8:6B:FB:53:7D','2019-12-13 12:11:23',973,59),
(45515,1675,461,825,'IDCLIENTE',1,'ADMClientes','editar','CLINOMBRECOMERCIAL,CLIVERPAGINAPRINCIPAL,CLIORDENPAGINAPRINCIPAL,IDGIRO,CLILOGO','El Andariego´,´NULL´,´16´,´1´,´../files/Empresas/ClientesBit360/Logos/EMPRESA_2/2-20eff3.PNG','192.168.1.140','EC:A8:6B:FB:53:7D','2019-12-13 12:11:31',973,59),
(45516,1675,461,831,'IDGIRO',1,'ADMClienteCatGiros','editar','GIRO,GIRICONO,GIRORDENGIRO,GIRORDENCLIENTES,GIRVERPAGINAPRINCIPAL,GIRACTIVO','Restaurantes´,´fa fa-cutlery fa-2x´,´1´,´1´,´1´,´1','192.168.1.140','EC:A8:6B:FB:53:7D','2019-12-16 12:39:06',973,59),
(45517,1675,461,831,'IDGIRO',1,'ADMClienteCatGiros','editar','GIRO,GIRICONO,GIRORDENGIRO,GIRORDENCLIENTES,GIRVERPAGINAPRINCIPAL,GIRACTIVO','Restaurantes´,´fa fa-home fa-2x´,´1´,´1´,´1´,´1','192.168.1.140','EC:A8:6B:FB:53:7D','2019-12-16 12:39:28',973,59),
(45518,1675,461,831,'IDGIRO',13,'ADMClienteCatGiros','editar','GIRO,GIRICONO,GIRORDENGIRO,GIRORDENCLIENTES,GIRVERPAGINAPRINCIPAL,GIRACTIVO','GirSahana´,´fa fa-home fa-2x´,´2´,´0´,´NULL´,´NULL','192.168.1.140','EC:A8:6B:FB:53:7D','2019-12-16 12:53:27',973,59),
(45519,1675,461,831,'IDGIRO',13,'ADMClienteCatGiros','editar','GIRO,GIRICONO,GIRORDENGIRO,GIRORDENCLIENTES,GIRVERPAGINAPRINCIPAL,GIRACTIVO','GirSahana´,´fa fa-home fa-2x´,´2´,´0´,´NULL´,´1','192.168.1.140','EC:A8:6B:FB:53:7D','2019-12-16 12:54:12',973,59),
(45520,1675,461,831,'IDGIRO',13,'ADMClienteCatGiros','eliminar','GIRO,GIRICONO,GIRORDENGIRO,GIRORDENCLIENTES,GIRVERPAGINAPRINCIPAL,GIRACTIVO','GirSahana´,´fa fa-home fa-2x´,´2´,´0´,´1´,´1','192.168.1.140','EC:A8:6B:FB:53:7D','2019-12-16 12:54:30',973,59),
(45521,1675,461,825,'IDCLIENTE',1,'ADMClientes','editar','CLINOMBRECOMERCIAL,CLIVERPAGINAPRINCIPAL,CLIORDENPAGINAPRINCIPAL,IDGIRO,CLIACTIVO,CLILOGO','El Andariego´,´0´,´16´,´1´,´1´,´../files/Empresas/ClientesBit360/Logos/EMPRESA_2/2-20eff3.PNG','192.168.1.140','EC:A8:6B:FB:53:7D','2019-12-16 13:59:44',973,59),
(45522,1675,461,825,'IDCLIENTE',1,'ADMClientes','editar','CLINOMBRECOMERCIAL,CLIVERPAGINAPRINCIPAL,CLIORDENPAGINAPRINCIPAL,IDGIRO,CLIACTIVO,CLILOGO','El Andariego´,´NULL´,´16´,´1´,´NULL´,´../files/Empresas/ClientesBit360/Logos/EMPRESA_2/2-20eff3.PNG','192.168.1.140','EC:A8:6B:FB:53:7D','2019-12-16 14:00:06',973,59),
(45523,1675,461,831,'IDGIRO',1,'ADMClienteCatGiros','editar','GIRO,GIRICONO,GIRORDENGIRO,GIRORDENCLIENTES,GIRVERPAGINAPRINCIPAL,GIRACTIVO','Restaurantes´,´fa fa-cutlery fa-2x´,´1´,´2´,´1´,´1','192.168.1.140','EC:A8:6B:FB:53:7D','2019-12-17 11:31:43',973,59),
(45524,90,68,849,'IDARTICULO',96,'WEBArticulos','editar','IDSECCION,IDARTPADRE,ARTTITULO,ARTLINK,ARTTEXTO,ARTORDEN,ARTVISIBLE,ARTFECHA','27´,´NULL´,´VIDEO ONLINE´,´<iframe src=\"https://drive.google.com/file/d/1giUUqpdvAlFAYoCqrN117ET9VmMJ1xKH/preview\" ></iframe>´,´NULL´,´0´,´1´,´2019-12-09 13:09:57','192.168.1.184','E0:D5:5E:95:5B:57','2020-03-20 13:33:27',71,59),
(45525,90,68,849,'IDARTICULO',96,'WEBArticulos','editar','IDSECCION,IDARTPADRE,ARTTITULO,ARTLINK,ARTTEXTO,ARTORDEN,ARTVISIBLE,ARTFECHA','27´,´NULL´,´VIDEO ONLINE´,´&lt;iframe src=&quot;https://drive.google.com/file/d/1giUUqpdvAlFAYoCqrN117ET9VmMJ1xKH/preview&quot; &gt;&lt;/iframe&gt;´,´NULL´,´0´,´NULL´,´2020-03-20 13:33:22','192.168.1.184','E0:D5:5E:95:5B:57','2020-03-20 13:39:16',71,59),
(45526,90,68,849,'IDARTICULO',97,'WEBArticulos','editar','IDSECCION,IDARTPADRE,ARTTITULO,ARTLINK,ARTTEXTO,ARTORDEN,ARTVISIBLE,ARTFECHA','27´,´NULL´,´VIDEO ONLINE´,´<iframe src=\"https://drive.google.com/file/d/14ogmr09BmLJKCeIos4dKeIJrDaMmc6pq/preview\" width=\"640\" height=\"480\"></iframe>´,´NULL´,´0´,´1´,´2019-12-09 13:09:57','192.168.1.184','E0:D5:5E:95:5B:57','2020-03-20 13:40:18',71,59),
(45527,90,68,849,'IDARTICULO',96,'WEBArticulos','editar','IDSECCION,IDARTPADRE,ARTTITULO,ARTLINK,ARTTEXTO,ARTORDEN,ARTVISIBLE,ARTFECHA','27´,´NULL´,´VIDEO ONLINE´,´&lt;iframe src=&quot;https://drive.google.com/file/d/1giUUqpdvAlFAYoCqrN117ET9VmMJ1xKH/preview&quot; &gt;&lt;/iframe&gt;´,´NULL´,´0´,´1´,´2020-03-20 13:39:12','192.168.1.184','E0:D5:5E:95:5B:57','2020-03-20 13:45:03',71,59),
(45528,90,68,849,'IDARTICULO',96,'WEBArticulos','editar','IDSECCION,IDARTPADRE,ARTTITULO,ARTLINK,ARTTEXTO,ARTORDEN,ARTVISIBLE,ARTFECHA','27´,´NULL´,´VIDEO ONLINE´,´https://drive.google.com/file/d/14ogmr09BmLJKCeIos4dKeIJrDaMmc6pq/preview´,´NULL´,´0´,´0´,´2020-03-20 13:44:57','192.168.1.184','E0:D5:5E:95:5B:57','2020-03-20 17:26:58',71,59),
(45529,90,68,849,'IDARTICULO',96,'WEBArticulos','editar','IDSECCION,ARTTITULO,ARTIDEMPLEADO,ARTFECHACLASE,ARTLINK,ARTTEXTO,ARTVISIBLE,ARTFECHA','27´,´VIDEO ONLINE´,´NULL´,´NULL´,´https://drive.google.com/file/d/14ogmr09BmLJKCeIos4dKeIJrDaMmc6pq/preview´,´NULL´,´1´,´2020-03-20 17:26:54','192.168.1.184','E0:D5:5E:95:5B:57','2020-03-20 19:06:03',71,59),
(45530,90,68,849,'IDARTICULO',97,'WEBArticulos','editar','IDSECCION,ARTTITULO,ARTIDEMPLEADO,ARTFECHACLASE,ARTLINK,ARTTEXTO,ARTVISIBLE,ARTFECHA','27´,´VIDEO ONLINE´,´NULL´,´NULL´,´https://drive.google.com/file/d/1KGITgkVIwNjS83871NABMa61i4s5wFPJ/preview´,´NULL´,´1´,´2020-03-20 13:40:13','192.168.1.184','E0:D5:5E:95:5B:57','2020-03-20 19:27:34',71,59),
(45531,90,68,849,'IDARTICULO',99,'WEBArticulos','editar','IDSECCION,ARTTITULO,ARTIDEMPLEADO,ARTFECHACLASE,ARTLINK,ARTTEXTO,ARTVISIBLE,ARTFECHA','27´,´VIDEO ONLINE´,´NULL´,´2020-03-20´,´https://drive.google.com/file/d/14ogmr09BmLJKCeIos4dKeIJrDaMmc6pq/preview´,´NULL´,´1´,´2020-03-20 13:40:13','192.168.1.184','E0:D5:5E:95:5B:57','2020-03-20 19:45:07',71,59),
(45532,90,68,849,'IDARTICULO',107,'WEBArticulos','editar','IDSECCION,ARTTITULO,ARTIDEMPLEADO,ARTFECHACLASE,ARTLINK,ARTTEXTO,ARTVISIBLE,ARTFECHA','35´,´VIDEO ONLINE´,´NULL´,´NULL´,´https://drive.google.com/file/d/14ogmr09BmLJKCeIos4dKeIJrDaMmc6pq/preview´,´NULL´,´1´,´2020-03-20 13:40:13','192.168.1.184','E0:D5:5E:95:5B:57','2020-03-20 19:45:30',71,59),
(45533,90,68,849,'IDARTICULO',96,'WEBArticulos','editar','IDSECCION,ARTTITULO,ARTIDEMPLEADO,ARTFECHACLASE,ARTLINK,ARTTEXTO,ARTVISIBLE,ARTFECHA','27´,´VIDEO ONLINE´,´239´,´2020-03-20´,´https://drive.google.com/file/d/14ogmr09BmLJKCeIos4dKeIJrDaMmc6pq/preview´,´NULL´,´1´,´2020-03-20 19:05:24','192.168.1.184','E0:D5:5E:95:5B:57','2020-03-20 19:46:02',71,59),
(45534,90,68,849,'IDARTICULO',118,'WEBArticulos','editar','IDSECCION,ARTTITULO,ARTIDEMPLEADO,ARTFECHACLASE,ARTLINK,ARTIMAGEN,ARTTEXTO,ARTVISIBLE,ARTFECHA','29´,´NULL´,´301´,´2020-03-25´,´https://drive.google.com/file/d/1giUUqpdvAlFAYoCqrN117ET9VmMJ1xKH/preview´,´NULL´,´Video de prueba web casa talento´,´1´,´2020-03-24 16:43:46','192.168.1.105','EC:B1:D7:DF:6C:92','2020-03-24 17:08:39',71,59),
(45535,90,68,849,'IDARTICULO',118,'WEBArticulos','editar','IDSECCION,ARTTITULO,ARTIDEMPLEADO,ARTFECHACLASE,ARTLINK,ARTIMAGEN,ARTTEXTO,ARTVISIBLE,ARTFECHA','29´,´NULL´,´301´,´2020-03-25´,´https://drive.google.com/file/d/14ogmr09BmLJKCeIos4dKeIJrDaMmc6pq/preview´,´NULL´,´Video de prueba web casa talento´,´1´,´2020-03-24 17:08:08','192.168.1.140','EC:A8:6B:FB:53:7D','2020-03-24 17:13:07',71,59),
(45536,90,68,849,'IDARTICULO',118,'WEBArticulos','editar','IDSECCION,ARTTITULO,ARTIDEMPLEADO,ARTFECHACLASE,ARTLINK,ARTIMAGEN,ARTTEXTO,ARTVISIBLE,ARTFECHA','29´,´NULL´,´301´,´2020-03-25´,´https://drive.google.com/file/d/14ogmr09BmLJKCeIos4dKeIJrDaMmc6pq/preview´,´NULL´,´Video de prueba web casa talento´,´1´,´2020-03-24 17:12:55','192.168.1.140','EC:A8:6B:FB:53:7D','2020-03-24 17:19:12',71,59),
(45537,90,68,849,'IDARTICULO',119,'WEBArticulos','editar','IDSECCION,ARTTITULO,ARTIDEMPLEADO,ARTFECHACLASE,ARTLINK,ARTIMAGEN,ARTTEXTO,ARTVISIBLE,ARTFECHA','29´,´NULL´,´301´,´2020-03-01´,´https://drive.google.com/file/d/14ogmr09BmLJKCeIos4dKeIJrDaMmc6pq/preview´,´../files/VideosOnline/Miniaturas/EMPRESA_/-585322.png´,´hggggvjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjnbbbbbbbbbbbbbbbbbbbbbbbkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkgyyyyyyyyyyyyyyyyyyyyyyyyyylk&ntilde;l-kl.j,mhvhnbm,.kl&ntilde;jhkjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmm´,´1´,´2020-03-24 17:38:01','192.168.1.105','EC:B1:D7:DF:6C:92','2020-03-24 17:41:07',71,59),
(45538,90,68,849,'IDARTICULO',119,'WEBArticulos','editar','IDSECCION,ARTTITULO,ARTIDEMPLEADO,ARTFECHACLASE,ARTLINK,ARTIMAGEN,ARTTEXTO,ARTVISIBLE,ARTFECHA','29´,´NULL´,´301´,´2020-03-01´,´https://drive.google.com/file/d/14ogmr09BmLJKCeIos4dKeIJrDaMmc6pq/preview´,´../files/VideosOnline/Miniaturas/EMPRESA_/-585322.png´,´hggggvjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjnbbbbbbbbbbbbbbbbbbbbbbbkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkgyyyyyyyyyyyyyyyyyyyyyyyyyylk&ntilde;l-kl.j,mhvhnbm,.kl&ntilde;jhkjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmAA´,´1´,´2020-03-24 17:40:39','192.168.1.105','EC:B1:D7:DF:6C:92','2020-03-24 17:41:52',71,59),
(45539,90,68,849,'IDARTICULO',119,'WEBArticulos','editar','IDSECCION,ARTTITULO,ARTIDEMPLEADO,ARTFECHACLASE,ARTLINK,ARTIMAGEN,ARTTEXTO,ARTVISIBLE,ARTFECHA','29´,´NULL´,´301´,´2020-03-01´,´https://drive.google.com/file/d/14ogmr09BmLJKCeIos4dKeIJrDaMmc6pq/preview´,´../files/VideosOnline/Miniaturas/EMPRESA_/-585322.png´,´hggggvjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjnbbbb bbbbbbbb bbbbbbbbbbbkkkkkkkkkkkkkkkkkkkkk kkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkgyyyyyyy yyyyyyyyyyyyyyyyyyylk&ntilde;l-kl.j,mhvhnbm,.kl&ntilde;jhkjjjjjjj jjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjj jjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjmmmmmmmmmmmmmmmmmmmmmmm mmmmmmmmmmmmmmmmmmmmmmmmmmAA´,´1´,´2020-03-24 17:41:28','192.168.1.105','EC:B1:D7:DF:6C:92','2020-03-24 17:43:06',71,59),
(45540,90,68,849,'IDARTICULO',119,'WEBArticulos','editar','IDSECCION,ARTTITULO,ARTIDEMPLEADO,ARTFECHACLASE,ARTLINK,ARTIMAGEN,ARTTEXTO,ARTVISIBLE,ARTFECHA','29´,´NULL´,´301´,´2020-03-01´,´https://drive.google.com/file/d/14ogmr09BmLJKCeIos4dKeIJrDaMmc6pq/preview´,´../files/VideosOnline/Miniaturas/EMPRESA_/-585322.png´,´El gato dom&eacute;stico1?2? (Felis silvestris catus), llamado popularmente gato, y de forma coloquial minino,3? michino,4? michi,5? micho,6? mizo,7? miz,8? morro&ntilde;o9? o morrongo,10? entre otros nombres, es un mam&iacute;fero carn&iacute;voro de la familia Felidae. Es una subespecie domesticada por la convivencia con el ser humano.\r\n\r\nEl nombre actual en muchas lenguas proviene del lat&iacute;n vulgar catus. Parad&oacute;jicamente, catus alud&iacute;a a los gatos salvajes, mientras que los gatos dom&eacute;sticos, en lat&iacu','192.168.1.105','EC:B1:D7:DF:6C:92','2020-03-24 17:44:31',71,59),
(45541,90,68,849,'IDARTICULO',119,'WEBArticulos','editar','IDSECCION,ARTTITULO,ARTIDEMPLEADO,ARTFECHACLASE,ARTLINK,ARTIMAGEN,ARTTEXTO,ARTVISIBLE,ARTFECHA','29´,´NULL´,´301´,´2020-03-01´,´https://drive.google.com/file/d/14ogmr09BmLJKCeIos4dKeIJrDaMmc6pq/preview´,´../files/VideosOnline/Miniaturas/EMPRESA_/-585322.png´,´El gato dom&eacute;stico1?2? (Felis silvestris catus), llamado popularmente gato, y de forma coloquial minino,3? michino,4? michi,5? micho,6? mizo,7? miz,8? morro&ntilde;o9? o morrongo,10? entre otros nombres, es un mam&iacute;fero carn&iacute;voro de la familia Felidae. Es una subespecie domesticada por la convivencia con el ser humano.\r\n\r\nEl nombre actual en muchas lenguas proviene del lat&iacute;n vulgar catus. Parad&oacute;jicamente, catus alud&iacute;a a los gatos salvajes, mientras que los gatos dom&eacute;sticos, en lat&iacu','192.168.1.105','EC:B1:D7:DF:6C:92','2020-03-24 17:45:13',71,59),
(45542,90,68,849,'IDARTICULO',96,'WEBArticulos','editar','IDSECCION,ARTTITULO,ARTIDEMPLEADO,ARTFECHACLASE,ARTLINK,ARTIMAGEN,ARTTEXTO,ARTVISIBLE,ARTFECHA','27´,´VIDEO ONLINE´,´239´,´2020-03-20´,´https://drive.google.com/file/d/14ogmr09BmLJKCeIos4dKeIJrDaMmc6pq/preview´,´NULL´,´Ejemplo´,´1´,´2020-03-20 19:45:52','192.168.1.184','E0:D5:5E:95:5B:57','2020-03-27 11:17:34',71,59),
(45543,90,68,849,'IDARTICULO',118,'WEBArticulos','editar','IDSECCION,ARTTITULO,ARTIDEMPLEADO,ARTFECHACLASE,ARTLINK,ARTIMAGEN,ARTTEXTO,ARTVISIBLE,ARTFECHA','29´,´NULL´,´301´,´2020-03-25´,´https://drive.google.com/file/d/14ogmr09BmLJKCeIos4dKeIJrDaMmc6pq/preview´,´../files/VideosOnline/Miniaturas/EMPRESA_/-622a7e.jpg´,´Editado Video de prueba web casa talento´,´1´,´2020-03-24 17:18:57','192.168.1.140','EC:A8:6B:FB:53:7D','2020-03-27 15:31:29',71,59),
(45544,90,68,849,'IDARTICULO',118,'WEBArticulos','editar','IDSECCION,ARTTITULO,ARTIDEMPLEADO,ARTFECHACLASE,ARTLINK,ARTIMAGEN,ARTTEXTO,ARTVISIBLE,ARTFECHA','29´,´NULL´,´301´,´2020-03-25´,´https://drive.google.com/file/d/14ogmr09BmLJKCeIos4dKeIJrDaMmc6pq/preview´,´../files/VideosOnline/Miniaturas/EMPRESA_/-285185.jpg´,´Editado Video de prueba web casa talento´,´1´,´2020-03-27 15:31:19','192.168.1.140','EC:A8:6B:FB:53:7D','2020-03-27 15:38:33',71,59),
(45545,90,68,849,'IDARTICULO',118,'WEBArticulos','editar','IDSECCION,ARTTITULO,ARTIDEMPLEADO,ARTFECHACLASE,ARTLINK,ARTIMAGEN,ARTTEXTO,ARTVISIBLE,ARTFECHA','29´,´NULL´,´301´,´2020-03-25´,´https://drive.google.com/file/d/1T28K76ItPyjB6aCfwGpiUKMJGp4djo9S/preview´,´../files/VideosOnline/Miniaturas/EMPRESA_/-285185.jpg´,´Editado Video de prueba web casa talento´,´1´,´2020-03-27 15:38:26','192.168.1.140','EC:A8:6B:FB:53:7D','2020-03-27 15:39:57',71,59),
(45546,90,68,849,'IDARTICULO',116,'WEBArticulos','editar','IDSECCION,ARTTITULO,ARTIDEMPLEADO,ARTFECHACLASE,ARTLINK,ARTIMAGEN,ARTTEXTO,ARTVISIBLE,ARTFECHA','29´,´VIDEO ONLINE´,´239´,´2020-03-20´,´https://drive.google.com/file/d/14ogmr09BmLJKCeIos4dKeIJrDaMmc6pq/preview´,´NULL´,´NULL´,´1´,´2020-03-20 13:40:13','192.168.1.140','EC:A8:6B:FB:53:7D','2020-03-27 15:41:20',71,59),
(45547,90,68,854,'IDUSUARIO',8,'ADMUsuarios','editar','IDPERFIL,IDEMPRESA,USUARIO,USUCONTRASENA,USUCONTRASENAC,REGIDEMPLEADO,REGFECHA','181´,´71´,´megasofia@gmail.com´,´a0c769a230ff7264c86be13a2c3b7c94´,´a0c769a230ff7264c86be13a2c3b7c94´,´171´,´2020-04-03 17:30:40','187.171.56.77','ARP: IN 1 ENTRIES','2020-04-03 17:32:39',71,59),
(45548,90,68,854,'IDUSUARIO',8,'ADMUsuarios','eliminar','IDPERFIL,IDEMPRESA,USUARIO,USUCONTRASENA,USUCONTRASENAC,REGIDEMPLEADO,REGFECHA','181´,´71´,´megasofia@gmail.com´,´fd8d34400e7a671a00752626c2ebe519´,´fd8d34400e7a671a00752626c2ebe519´,´171´,´2020-04-03 17:32:13','187.171.56.77','ARP: IN 1 ENTRIES','2020-04-03 17:41:27',71,59),
(45549,90,68,854,'IDUSUARIO',11,'ADMUsuarios','editar','IDPERFIL,IDEMPRESA,USUARIO,USUCONTRASENA,USUCONTRASENAC,REGIDEMPLEADO,REGFECHA','181´,´71´,´casacasa@gmail.com´,´a0c769a230ff7264c86be13a2c3b7c94´,´a0c769a230ff7264c86be13a2c3b7c94´,´171´,´2020-04-03 18:04:07','187.242.171.23','ARP: IN 1 ENTRIES','2020-04-03 18:05:33',71,59),
(45550,90,68,854,'IDUSUARIO',11,'ADMUsuarios','eliminar','IDPERFIL,IDEMPRESA,USUARIO,USUCONTRASENA,USUCONTRASENAC,REGIDEMPLEADO,REGFECHA','181´,´71´,´casak@gmail.com´,´cf9c6a08817005166f1f11ebd553d354´,´cf9c6a08817005166f1f11ebd553d354´,´171´,´2020-04-03 18:04:51','187.242.171.23','ARP: IN 1 ENTRIES','2020-04-03 18:08:04',71,59),
(45551,90,68,854,'IDUSUARIO',1,'ADMUsuarios','editar','IDPERFIL,IDEMPRESA,USUARIO,USUCONTRASENA,USUCONTRASENAC,REGIDEMPLEADO,REGFECHA','181´,´71´,´casatalentoalumno@gmail.com´,´fd8d34400e7a671a00752626c2ebe519´,´fd8d34400e7a671a00752626c2ebe519´,´0´,´0000-00-00 00:00:00','187.171.190.73','ARP: IN 1 ENTRIES','2020-04-05 09:22:28',71,59),
(45552,83,416,860,'IDCONFIGURAWEB',7,'SYSConfiguraWeb','editar','IDEMPRESA,IDSUCURSAL,CFWSUBDOMINIO,CFWDOMINIO,CFWUSAPAGINAWEB,IDTEMAPAGEWEB,CFWUSACARRITOONLINE,IDTEMACARRITO,IDEMPRESAWEBBASE,REGIDEMPLEADO,REGFECHA','973´,´NULL´,´atarsoft´,´atarsoft´,´1´,´1´,´1´,´1´,´71´,´0´,´0000-00-00 00:00:00','187.171.30.252','ARP: IN 1 ENTRIES','2020-04-22 09:57:23',2,139),
(45553,1675,461,861,'IDEMPRESA',973,'ADMEmpresa','editar','EMPPAGETITULO,EMPPAGEMETACONTENT,EMPRAZONSOCIAL,EMPPAGEICONO,EMPPAGELOGO,EMPPAGELOGO2,EMPDOMINIO,EMPCLAVE,EMPCIUDAD,EMPDIRECCION,EMPTELEFONO,EMPPAGINAWEB,EMPGMAIL,EMPFACEBOOK,EMPYOUTUBE,EMPTWITTER,EMPINSTAGRAM,EMPDESCRIPCION','Sahana -México´,´Pruebas unitarias´,´Sahana SA de CV´,´NULL´,´files/img/logos/logo.jpg´,´NULL´,´sahana.mx´,´SAHANA´,´Tuxtla Gutiérrez´,´Tuxtla Gutiérrez´,´987654321´,´NULL´,´contacto@clustertichiapas.com.mx´,´https://es-la.facebook.com/ClusterTIChiapas/´,´NULL´,´NULL´,´NULL´,´Clúster TI Chiapas, está integrado por empresas, profesionales y líderes en el Estado de Chiapas, dedicadas a brindar todo tipo de soluciones relacionadas a las Tecnologías de Información y desarrollo de medios interactivos.\r\n\r\n','187.171.30.252','ARP: IN 2 ENTRIES','2020-04-23 12:37:35',973,59),
(45554,90,68,863,'IDARTICULO',235,'WEBArticulos','editar','IDARTPADRE,IDEMPRESA,ARTTITULO,ARTSUBTITULO,ARTBOOTSICON,ARTRUTACARPETA,ARTIMAGEN,ARTVERENCARRUSEL,ARTIMAGENCARRUSEL,ARTTEXTO,ARTTEXTO2,ARTLINK,ARTORDEN,ARTVISIBLE,ARTFECHA,ARTFECHACLASE,ARTIDEMPLEADO','NULL´,´71´,´NULL´,´NULL´,´NULL´,´NULL´,´NULL´,´NULL´,´NULL´,´NULL´,´NULL´,´NULL´,´0´,´1´,´0000-00-00 00:00:00´,´NULL´,´NULL','189.201.153.75','ARP: IN 2 ENTRIES','2020-05-12 17:53:59',71,59),
(45555,90,68,863,'IDARTICULO',235,'WEBArticulos','editar','IDARTPADRE,IDEMPRESA,ARTTITULO,ARTSUBTITULO,ARTBOOTSICON,ARTRUTACARPETA,ARTIMAGEN,ARTVERENCARRUSEL,ARTIMAGENCARRUSEL,ARTTEXTO,ARTTEXTO2,ARTLINK,ARTORDEN,ARTVISIBLE,ARTFECHA,ARTFECHACLASE,ARTIDEMPLEADO','NULL´,´71´,´Contenido´,´NULL´,´NULL´,´NULL´,´NULL´,´NULL´,´NULL´,´NULL´,´NULL´,´NULL´,´0´,´1´,´0000-00-00 00:00:00´,´NULL´,´NULL','189.201.153.75','ARP: IN 2 ENTRIES','2020-05-12 17:54:46',71,59),
(45556,90,68,863,'IDARTICULO',236,'WEBArticulos','eliminar','IDARTPADRE,IDEMPRESA,ARTTITULO,ARTSUBTITULO,ARTBOOTSICON,ARTRUTACARPETA,ARTIMAGEN,ARTVERENCARRUSEL,ARTIMAGENCARRUSEL,ARTTEXTO,ARTTEXTO2,ARTLINK,ARTORDEN,ARTVISIBLE,ARTFECHA,ARTFECHACLASE,ARTIDEMPLEADO','NULL´,´71´,´NULL´,´NULL´,´NULL´,´NULL´,´NULL´,´NULL´,´NULL´,´NULL´,´NULL´,´NULL´,´0´,´1´,´0000-00-00 00:00:00´,´NULL´,´NULL','189.201.153.75','ARP: IN 2 ENTRIES','2020-05-12 17:56:36',71,59),
(45557,90,68,863,'IDARTICULO',237,'WEBArticulos','eliminar','IDARTPADRE,IDEMPRESA,ARTTITULO,ARTSUBTITULO,ARTBOOTSICON,ARTRUTACARPETA,ARTIMAGEN,ARTVERENCARRUSEL,ARTIMAGENCARRUSEL,ARTTEXTO,ARTTEXTO2,ARTLINK,ARTORDEN,ARTVISIBLE,ARTFECHA,ARTFECHACLASE,ARTIDEMPLEADO','NULL´,´71´,´Contenido´,´prueba´,´NULL´,´NULL´,´NULL´,´NULL´,´NULL´,´texto de prueba´,´NULL´,´NULL´,´4´,´1´,´0000-00-00 00:00:00´,´NULL´,´NULL','189.201.153.75','ARP: IN 2 ENTRIES','2020-05-12 18:05:02',71,59),
(45558,90,68,864,'IDMENUSECCIONARTICULO',1,'WEBMenuSeccionesArticulos','editar','IDMENUSECCION,IDARTICULO','117´,´232','189.201.153.75','ARP: IN 2 ENTRIES','2020-05-12 20:21:23',71,59),
(45559,90,68,864,'IDMENUSECCIONARTICULO',4,'WEBMenuSeccionesArticulos','editar','IDMENUSECCION,IDARTICULO','120´,´233','189.201.153.75','ARP: IN 2 ENTRIES','2020-05-13 09:37:21',71,59),
(45560,90,68,863,'IDARTICULO',233,'WEBArticulos','editar','IDARTPADRE,IDEMPRESA,ARTTITULO,ARTSUBTITULO,ARTBOOTSICON,ARTRUTACARPETA,ARTIMAGEN,ARTVERENCARRUSEL,ARTIMAGENCARRUSEL,ARTTEXTO,ARTTEXTO2,ARTLINK,ARTORDEN,ARTVISIBLE,ARTFECHA,ARTFECHACLASE,ARTIDEMPLEADO','NULL´,´71´,´New Event´,´Contacto´,´NULL´,´NULL´,´http://megasoft.mx/plantillasweb/Informativas/new-event/images/contact-bg.jpg´,´NULL´,´NULL´,´Proin sodales convallis urna eu condimentum. Morbi tincidunt augue eros, vitae pretium mi condimentum eget. Suspendisse eu turpis sed elit pretium congue.\r\n\r\nMauris at tincidunt felis, vitae aliquam magna. Sed aliquam fringilla vestibulum. Praesent ullamcorper mauris fermentum turpis scelerisque rutrum eget eget turpis.\r\n\r\nLorem ipsum dolor sit amet, consectetuer adipiscing elit, sed diam nonummy nibh euismod tincidunt ut laoreet. Dolore magna aliquam erat volutpat. Lorem ipsum dolor.´,´NULL´,´NULL´,´1´,´1´,´2020-04-29 15:48:37´,´NULL´,´NULL','189.201.153.75','ARP: IN 2 ENTRIES','2020-05-13 10:45:16',71,59),
(45561,90,68,863,'IDARTICULO',234,'WEBArticulos','editar','IDARTPADRE,IDEMPRESA,ARTTITULO,ARTSUBTITULO,ARTBOOTSICON,ARTRUTACARPETA,ARTIMAGEN,ARTVERENCARRUSEL,ARTIMAGENCARRUSEL,ARTTEXTO,ARTTEXTO2,ARTLINK,ARTORDEN,ARTVISIBLE,ARTFECHA,ARTFECHACLASE,ARTIDEMPLEADO','NULL´,´71´,´Contenido´,´principal´,´NULL´,´NULL´,´NULL´,´NULL´,´NULL´,´in sod´,´NULL´,´NULL´,´2´,´1´,´0000-00-00 00:00:00´,´NULL´,´NULL','189.201.153.75','ARP: IN 2 ENTRIES','2020-05-13 11:18:42',71,59),
(45562,90,68,863,'IDARTICULO',234,'WEBArticulos','editar','IDARTPADRE,IDEMPRESA,ARTTITULO,ARTSUBTITULO,ARTBOOTSICON,ARTRUTACARPETA,ARTIMAGEN,ARTVERENCARRUSEL,ARTIMAGENCARRUSEL,ARTTEXTO,ARTTEXTO2,ARTLINK,ARTORDEN,ARTVISIBLE,ARTFECHA,ARTFECHACLASE,ARTIDEMPLEADO','NULL´,´71´,´Contenido´,´principal´,´NULL´,´NULL´,´NULL´,´NULL´,´NULL´,´in sod´,´NULL´,´NULL´,´2´,´1´,´0000-00-00 00:00:00´,´NULL´,´NULL','189.201.153.75','ARP: IN 2 ENTRIES','2020-05-13 11:26:29',71,59),
(45563,90,68,863,'IDARTICULO',233,'WEBArticulos','editar','IDARTPADRE,IDEMPRESA,ARTTITULO,ARTSUBTITULO,ARTBOOTSICON,ARTRUTACARPETA,ARTIMAGEN,ARTVERENCARRUSEL,ARTIMAGENCARRUSEL,ARTTEXTO,ARTTEXTO2,ARTLINK,ARTORDEN,ARTVISIBLE,ARTFECHA,ARTFECHACLASE,ARTIDEMPLEADO','NULL´,´71´,´New Event´,´Contacto´,´NULL´,´NULL´,´http://megasoft.mx/plantillasweb/Informativas/new-event/images/contact-bg.jpg´,´NULL´,´NULL´,´Proin sodales convallis urna eu condimentum. Morbi tincidunt augue eros, vitae pretium mi condimentum eget. Suspendisse eu turpis sed elit pretium congue.Mauris at tincidunt felis, vitae aliquam magna. Sed aliquam fringilla vestibulum. Praesent ullamcorper mauris fermentum turpis scelerisque rutrum eget eget turpis.Lorem ipsum dolor sit amet, consectetuer adipiscing elit, sed diam nonummy nibh euismod tincidunt ut laoreet. Dolore magna aliquam erat volutpat. Lorem ipsum dolor.´,´NULL´,´NULL´,´1´,´1´,´2020-04-29 15:48:37´,´NULL´,´NULL','189.201.153.75','ARP: IN 2 ENTRIES','2020-05-13 11:28:18',71,59),
(45564,90,68,863,'IDARTICULO',235,'WEBArticulos','editar','IDARTPADRE,IDEMPRESA,ARTTITULO,ARTSUBTITULO,ARTBOOTSICON,ARTRUTACARPETA,ARTIMAGEN,ARTVERENCARRUSEL,ARTIMAGENCARRUSEL,ARTTEXTO,ARTTEXTO2,ARTLINK,ARTORDEN,ARTVISIBLE,ARTFECHA,ARTFECHACLASE,ARTIDEMPLEADO,REGFECHA,REGIDEMPLEADO','NULL´,´71´,´Contenido´,´principal´,´NULL´,´NULL´,´NULL´,´NULL´,´NULL´,´NULL´,´NULL´,´NULL´,´3´,´1´,´0000-00-00 00:00:00´,´NULL´,´NULL´,´NULL´,´NULL','189.201.153.75','ARP: IN 2 ENTRIES','2020-05-13 11:57:10',71,59),
(45565,90,68,863,'IDARTICULO',235,'WEBArticulos','editar','IDARTPADRE,IDEMPRESA,ARTTITULO,ARTSUBTITULO,ARTBOOTSICON,ARTRUTACARPETA,ARTIMAGEN,ARTVERENCARRUSEL,ARTIMAGENCARRUSEL,ARTTEXTO,ARTTEXTO2,ARTLINK,ARTORDEN,ARTVISIBLE,ARTFECHA,ARTFECHACLASE,ARTIDEMPLEADO,REGFECHA,REGIDEMPLEADO','NULL´,´71´,´Contenido´,´principal´,´NULL´,´NULL´,´NULL´,´1´,´NULL´,´text´,´NULL´,´NULL´,´3´,´1´,´0000-00-00 00:00:00´,´NULL´,´NULL´,´NULL´,´NULL','189.201.153.75','ARP: IN 2 ENTRIES','2020-05-13 11:57:34',71,59),
(45566,90,68,863,'IDARTICULO',233,'WEBArticulos','editar','IDARTPADRE,IDEMPRESA,ARTTITULO,ARTSUBTITULO,ARTBOOTSICON,ARTRUTACARPETA,ARTIMAGEN,ARTVERENCARRUSEL,ARTIMAGENCARRUSEL,ARTTEXTO,ARTTEXTO2,ARTLINK,ARTORDEN,ARTVISIBLE,ARTFECHA,ARTFECHACLASE,ARTIDEMPLEADO,REGFECHA,REGIDEMPLEADO','NULL´,´71´,´New Event´,´Contacto´,´NULL´,´NULL´,´NULL´,´NULL´,´NULL´,´Proin sodales convallis urna eu condimentum. Morbi tincidunt augue eros, vitae pretium mi condimentum eget. Suspendisse eu turpis sed elit pretium congue.Mauris at tincidunt felis, vitae aliquam magna. Sed aliquam fringilla vestibulum. Praesent ullamcorper mauris fermentum turpis scelerisque rutrum eget eget turpis.Lorem ipsum dolor sit amet, consectetuer adipiscing elit, sed diam nonummy nibh euismod tincidunt ut laoreet. Dolore magna aliquam erat volutpat. Lorem ipsum dolor.´,´NULL´,´NULL´,´1´,´1´,´2020-04-29 15:48:37´,´NULL´,´NULL´,´NULL´,´NULL','189.201.153.75','ARP: IN 2 ENTRIES','2020-05-13 13:07:24',71,59),
(45567,90,68,863,'IDARTICULO',234,'WEBArticulos','editar','IDARTPADRE,IDEMPRESA,ARTTITULO,ARTSUBTITULO,ARTBOOTSICON,ARTRUTACARPETA,ARTIMAGEN,ARTVERENCARRUSEL,ARTIMAGENCARRUSEL,ARTTEXTO,ARTTEXTO2,ARTLINK,ARTORDEN,ARTVISIBLE,ARTFECHA,ARTFECHACLASE,ARTIDEMPLEADO,REGFECHA,REGIDEMPLEADO','NULL´,´71´,´Contenido´,´principal´,´NULL´,´NULL´,´NULL´,´NULL´,´NULL´,´in sod´,´NULL´,´NULL´,´2´,´1´,´0000-00-00 00:00:00´,´NULL´,´NULL´,´NULL´,´NULL','189.201.153.75','ARP: IN 2 ENTRIES','2020-05-13 14:15:16',71,59),
(45568,90,68,863,'IDARTICULO',234,'WEBArticulos','editar','IDARTPADRE,IDEMPRESA,ARTTITULO,ARTSUBTITULO,ARTBOOTSICON,ARTRUTACARPETA,ARTIMAGEN,ARTVERENCARRUSEL,ARTIMAGENCARRUSEL,ARTTEXTO,ARTTEXTO2,ARTLINK,ARTORDEN,ARTVISIBLE,ARTFECHA,ARTFECHACLASE,ARTIDEMPLEADO,REGFECHA,REGIDEMPLEADO','NULL´,´71´,´Contenido´,´principal´,´NULL´,´NULL´,´NULL´,´NULL´,´NULL´,´in sod´,´NULL´,´NULL´,´2´,´1´,´0000-00-00 00:00:00´,´NULL´,´NULL´,´NULL´,´NULL','189.201.153.75','ARP: IN 2 ENTRIES','2020-05-13 14:15:53',71,59),
(45569,90,68,863,'IDARTICULO',234,'WEBArticulos','editar','IDARTPADRE,IDEMPRESA,ARTTITULO,ARTSUBTITULO,ARTBOOTSICON,ARTRUTACARPETA,ARTIMAGEN,ARTVERENCARRUSEL,ARTIMAGENCARRUSEL,ARTTEXTO,ARTTEXTO2,ARTLINK,ARTORDEN,ARTVISIBLE,ARTFECHA,ARTFECHACLASE,ARTIDEMPLEADO,REGFECHA,REGIDEMPLEADO','NULL´,´71´,´Contenido´,´principal´,´NULL´,´NULL´,´NULL´,´NULL´,´NULL´,´in sod´,´NULL´,´NULL´,´2´,´1´,´0000-00-00 00:00:00´,´NULL´,´NULL´,´NULL´,´NULL','189.201.153.75','ARP: IN 2 ENTRIES','2020-05-13 14:16:29',71,59),
(45570,90,68,863,'IDARTICULO',234,'WEBArticulos','editar','IDARTPADRE,IDEMPRESA,ARTTITULO,ARTSUBTITULO,ARTBOOTSICON,ARTRUTACARPETA,ARTIMAGEN,ARTVERENCARRUSEL,ARTIMAGENCARRUSEL,ARTTEXTO,ARTTEXTO2,ARTLINK,ARTORDEN,ARTVISIBLE,ARTFECHA,ARTFECHACLASE,ARTIDEMPLEADO,REGFECHA,REGIDEMPLEADO','NULL´,´71´,´Contenido´,´principal´,´NULL´,´NULL´,´NULL´,´NULL´,´NULL´,´in sod´,´NULL´,´NULL´,´2´,´1´,´0000-00-00 00:00:00´,´NULL´,´NULL´,´NULL´,´NULL','189.201.153.75','ARP: IN 2 ENTRIES','2020-05-13 14:23:41',71,59),
(45571,90,68,863,'IDARTICULO',234,'WEBArticulos','editar','IDARTPADRE,IDEMPRESA,ARTTITULO,ARTSUBTITULO,ARTBOOTSICON,ARTRUTACARPETA,ARTIMAGEN,ARTVERENCARRUSEL,ARTIMAGENCARRUSEL,ARTTEXTO,ARTTEXTO2,ARTLINK,ARTORDEN,ARTVISIBLE,ARTFECHA,ARTFECHACLASE,ARTIDEMPLEADO,REGFECHA,REGIDEMPLEADO','NULL´,´71´,´Contenido´,´principal´,´NULL´,´NULL´,´NULL´,´NULL´,´NULL´,´in sod´,´NULL´,´NULL´,´2´,´1´,´0000-00-00 00:00:00´,´NULL´,´NULL´,´NULL´,´NULL','189.201.153.75','ARP: IN 2 ENTRIES','2020-05-13 14:57:43',71,59);

/*Table structure for table `SYSConfiguraWeb` */

DROP TABLE IF EXISTS `SYSConfiguraWeb`;

CREATE TABLE `SYSConfiguraWeb` (
  `IDCONFIGURAWEB` int(11) NOT NULL AUTO_INCREMENT,
  `IDEMPRESA` int(11) NOT NULL,
  `IDSUCURSAL` int(11) DEFAULT NULL,
  `CFWSUBDOMINIO` varchar(450) NOT NULL,
  `CFWDOMINIO` varchar(450) DEFAULT NULL,
  `IDEMPRESAWEBBASE` int(11) NOT NULL,
  `REGIDEMPLEADO` int(11) NOT NULL,
  `REGFECHA` datetime NOT NULL,
  `CFWUSAPAGINAWEB` int(11) DEFAULT 1,
  `CFWUSACARRITOONLINE` int(11) DEFAULT NULL,
  `IDTEMAPAGEWEB` int(11) DEFAULT NULL,
  `IDTEMACARRITO` int(11) DEFAULT NULL,
  `IDWEBQR` int(11) NOT NULL,
  PRIMARY KEY (`IDCONFIGURAWEB`),
  UNIQUE KEY `IDEMPRESA` (`IDEMPRESA`),
  KEY `IDTEMAPAGEWEB` (`IDTEMAPAGEWEB`),
  KEY `IDTEMACARRITO` (`IDTEMACARRITO`),
  KEY `IDEMPRESAWEBBASE` (`IDEMPRESAWEBBASE`),
  KEY `IDWEBQR` (`IDWEBQR`),
  CONSTRAINT `SYSConfiguraWeb_ibfk_4` FOREIGN KEY (`IDTEMAPAGEWEB`) REFERENCES `SYSConfiguraWebTemas` (`IDTEMA`),
  CONSTRAINT `SYSConfiguraWeb_ibfk_5` FOREIGN KEY (`IDTEMACARRITO`) REFERENCES `SYSConfiguraWebTemas` (`IDTEMA`),
  CONSTRAINT `SYSConfiguraWeb_ibfk_6` FOREIGN KEY (`IDEMPRESAWEBBASE`) REFERENCES `ADMEmpresa` (`IDEMPRESA`)
) ENGINE=InnoDB AUTO_INCREMENT=94 DEFAULT CHARSET=latin1 COLLATE=latin1_spanish_ci;

/*Data for the table `SYSConfiguraWeb` */

insert  into `SYSConfiguraWeb`(`IDCONFIGURAWEB`,`IDEMPRESA`,`IDSUCURSAL`,`CFWSUBDOMINIO`,`CFWDOMINIO`,`IDEMPRESAWEBBASE`,`REGIDEMPLEADO`,`REGFECHA`,`CFWUSAPAGINAWEB`,`CFWUSACARRITOONLINE`,`IDTEMAPAGEWEB`,`IDTEMACARRITO`,`IDWEBQR`) values 
(16,829,NULL,'unioncafe','unioncafe',829,0,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL,1),
(45,1217,NULL,'joyeriagutierrez','joyeriagutierrez',829,770,'2020-05-29 18:23:33',NULL,NULL,NULL,NULL,1),
(46,1273,NULL,'lacasitadeesteban','lacasitadeesteban',829,770,'2020-06-08 23:42:27',NULL,NULL,NULL,NULL,1),
(48,777,NULL,'palermo',NULL,829,770,'2020-06-13 10:04:16',NULL,NULL,NULL,NULL,1),
(50,1283,NULL,'menulaenvidia','menulaenvidia',829,770,'2021-02-27 12:00:40',NULL,NULL,NULL,NULL,1),
(51,831,NULL,'sayulita',NULL,829,770,'2020-06-22 17:48:43',NULL,NULL,NULL,NULL,1),
(53,1294,NULL,'menuangeles',NULL,829,770,'2020-06-22 18:17:41',NULL,NULL,NULL,NULL,1),
(57,1296,NULL,'redconsumosano',NULL,829,770,'2020-06-22 20:03:11',NULL,NULL,NULL,NULL,1),
(58,71,NULL,'miempresa',NULL,829,770,'2020-06-23 12:58:50',NULL,NULL,NULL,NULL,1),
(60,1325,NULL,'lejmel',NULL,829,770,'2020-06-23 12:58:50',NULL,NULL,NULL,NULL,1),
(61,1047,NULL,'mikels',NULL,829,770,'2020-07-14 11:09:08',NULL,NULL,NULL,NULL,0),
(62,1328,NULL,'mostachospizza',NULL,829,770,'2020-07-14 12:25:03',NULL,NULL,NULL,NULL,0),
(63,840,NULL,'ensambladostuxtla',NULL,829,171,'2020-07-17 20:53:16',NULL,NULL,NULL,NULL,1),
(64,1340,NULL,'Quimidica','QuimicaMedica',829,770,'2021-10-18 09:44:37',1,NULL,NULL,NULL,1),
(65,805,NULL,'TacosDelFrutal',NULL,829,770,'2020-08-11 11:09:41',1,NULL,NULL,NULL,1),
(66,1356,NULL,'nutrigen',NULL,829,770,'2020-08-12 20:03:49',1,NULL,NULL,NULL,1),
(67,1365,NULL,'casagranderestaurante',NULL,1294,770,'2020-08-17 11:40:29',1,NULL,NULL,NULL,1),
(68,1371,NULL,'mariscoschuchin',NULL,1294,770,'2020-08-24 10:01:31',1,NULL,NULL,NULL,1),
(69,815,NULL,'sanguinea',NULL,829,770,'2020-09-11 19:43:44',1,NULL,NULL,NULL,1),
(70,1441,NULL,'safaera',NULL,829,770,'2020-09-24 20:49:50',1,NULL,NULL,NULL,1),
(71,1445,NULL,'classicbybaruva',NULL,1441,770,'2020-11-13 19:44:04',1,NULL,NULL,NULL,1),
(72,1233,NULL,'xxxxBelle',NULL,1217,770,'2020-10-28 10:52:47',1,NULL,NULL,NULL,1),
(73,1506,NULL,'BelleSuculente',NULL,1217,770,'2020-10-28 10:53:07',1,NULL,NULL,NULL,1),
(74,770,NULL,'menucasadelosbizcochos',NULL,829,770,'2020-12-01 12:03:35',1,NULL,NULL,NULL,1),
(75,2573,NULL,'menuNOdisponible',NULL,1445,770,'2021-09-16 16:47:05',1,NULL,NULL,NULL,1),
(76,4756,NULL,'redjatropha','redjatropha',829,770,'2021-01-29 09:10:05',1,NULL,NULL,NULL,1),
(77,5288,NULL,'tienda',NULL,829,770,'2021-02-11 19:34:58',1,NULL,NULL,NULL,1),
(78,5285,NULL,'xenioerp',NULL,829,770,'2021-02-11 19:42:50',1,NULL,NULL,NULL,1),
(79,5287,NULL,'menudigital',NULL,829,770,'2021-02-11 19:44:31',1,NULL,NULL,NULL,1),
(80,5286,NULL,'puntoventa',NULL,829,770,'2021-02-11 19:47:19',1,NULL,NULL,NULL,1),
(81,5291,NULL,'paginasweb',NULL,829,770,'2021-02-12 07:37:22',1,NULL,NULL,NULL,1),
(82,1408,NULL,'gassa','gassa.mx',829,770,'2021-04-01 16:17:20',1,NULL,NULL,NULL,1),
(83,7027,NULL,'gassa','gassa',829,770,'2021-04-01 16:27:48',1,NULL,NULL,NULL,1),
(84,8664,NULL,'laboratoriohergogen','laboratoriohergogen',829,770,'2021-05-31 09:17:07',1,NULL,NULL,NULL,1),
(85,1116,NULL,'','xenio',1217,770,'2021-07-12 04:09:30',1,NULL,NULL,NULL,1),
(86,11897,NULL,'computec',NULL,1217,770,'2021-07-24 13:43:54',1,NULL,NULL,NULL,1),
(87,14850,NULL,'mqcstore','mqcstore',829,770,'2021-11-02 20:43:50',1,NULL,NULL,NULL,1),
(88,16032,NULL,'wefon',NULL,1217,770,'2021-10-30 08:09:40',1,NULL,NULL,NULL,1),
(89,17399,NULL,'romani',NULL,1217,770,'2021-11-22 10:28:14',1,NULL,NULL,NULL,1),
(90,42056,NULL,'groundcoffeeshop','groundcoffeeshop',829,770,'2024-12-09 12:26:36',1,NULL,NULL,NULL,1),
(91,38934,NULL,'unionjuarez','unionjuarez',829,770,'2024-12-11 18:10:49',1,NULL,NULL,NULL,1),
(93,45390,NULL,'turismo','turismo',829,770,'2024-12-11 19:31:40',1,NULL,NULL,NULL,1);

/*Table structure for table `SYSConfiguraWebEmpresaServicios` */

DROP TABLE IF EXISTS `SYSConfiguraWebEmpresaServicios`;

CREATE TABLE `SYSConfiguraWebEmpresaServicios` (
  `IDEMPRESASERVICIO` int(11) NOT NULL AUTO_INCREMENT,
  `IDCONFIGURAWEB` int(11) NOT NULL,
  `IDCONFIGURAWEBSERVICIO` int(11) NOT NULL,
  `IDTEMA` int(11) DEFAULT NULL,
  `CWSACTIVO` int(1) DEFAULT NULL,
  `CWSPRINCIPAL` int(1) DEFAULT NULL,
  `CWSTITULO` varchar(100) DEFAULT NULL,
  `CWSORDEN` int(11) DEFAULT NULL,
  PRIMARY KEY (`IDEMPRESASERVICIO`),
  KEY `IDCONFIGURAWEB` (`IDCONFIGURAWEB`),
  KEY `IDCONFIGURAWEBSERVICIO` (`IDCONFIGURAWEBSERVICIO`),
  KEY `IDTEMA` (`IDTEMA`),
  CONSTRAINT `SYSConfiguraWebEmpresaServicios_ibfk_1` FOREIGN KEY (`IDCONFIGURAWEB`) REFERENCES `SYSConfiguraWeb` (`IDCONFIGURAWEB`),
  CONSTRAINT `SYSConfiguraWebEmpresaServicios_ibfk_2` FOREIGN KEY (`IDCONFIGURAWEBSERVICIO`) REFERENCES `SYSConfiguraWebServicio` (`IDCONFIGURAWEBSERVICIO`),
  CONSTRAINT `SYSConfiguraWebEmpresaServicios_ibfk_3` FOREIGN KEY (`IDTEMA`) REFERENCES `SYSConfiguraWebTemas` (`IDTEMA`)
) ENGINE=InnoDB AUTO_INCREMENT=93 DEFAULT CHARSET=latin1 COLLATE=latin1_spanish_ci;

/*Data for the table `SYSConfiguraWebEmpresaServicios` */

insert  into `SYSConfiguraWebEmpresaServicios`(`IDEMPRESASERVICIO`,`IDCONFIGURAWEB`,`IDCONFIGURAWEBSERVICIO`,`IDTEMA`,`CWSACTIVO`,`CWSPRINCIPAL`,`CWSTITULO`,`CWSORDEN`) values 
(6,53,1,2,1,NULL,'P&aacute;gina web',1),
(7,53,2,6,1,1,'Tienda en l&iacute;nea',2),
(8,58,1,2,1,NULL,'P&aacute;gina web',1),
(9,58,2,1,1,1,'Tienda en l&iacute;nea',2),
(10,58,3,4,1,NULL,'pay',3),
(11,45,1,2,1,NULL,'P&aacute;gina web',1),
(12,45,2,5,1,1,'Tienda en l&iacute;nea',2),
(13,45,3,4,1,NULL,NULL,3),
(14,16,1,2,1,NULL,'Página web',1),
(15,16,2,1,1,1,'Tienda en l&iacute;nea',2),
(16,16,3,4,1,NULL,'pay',3),
(17,46,1,2,1,NULL,'Página web',1),
(18,46,2,1,1,1,'Tienda en línea',2),
(19,46,3,4,1,NULL,NULL,3),
(20,48,1,2,1,NULL,'Página web',1),
(21,48,2,6,1,1,'Tienda en l&iacute;nea',2),
(22,48,3,4,NULL,NULL,'pay',3),
(26,51,1,2,1,NULL,'Página web',1),
(27,51,2,7,1,1,'Tienda en l&iacute;nea',2),
(29,57,1,2,1,NULL,'Página web',1),
(30,57,2,1,1,1,'Tienda en línea',2),
(31,57,3,4,1,NULL,NULL,3),
(32,60,1,2,1,NULL,'Página web',1),
(33,60,2,1,1,1,'Tienda en línea',2),
(34,60,3,4,1,NULL,NULL,3),
(35,61,1,2,1,NULL,'Página web',1),
(36,61,2,1,1,1,'Tienda en línea',2),
(37,61,3,4,1,NULL,NULL,3),
(38,62,1,2,1,NULL,'Página web',1),
(39,62,2,1,1,1,'Tienda en línea',2),
(40,62,3,4,1,NULL,NULL,3),
(42,63,2,1,1,1,'Tienda en línea',2),
(43,63,3,4,1,NULL,NULL,3),
(44,53,3,4,NULL,NULL,'pay',3),
(45,64,1,2,1,NULL,'P&aacute;gina web',1),
(46,64,2,1,1,1,'Tienda en linea',2),
(47,64,3,4,1,NULL,'Pago',3),
(48,65,1,2,1,NULL,'P&aacute;gina Web',1),
(49,65,2,1,1,1,'Tienda En Linea',2),
(50,65,3,4,1,NULL,'Pago',3),
(51,66,2,5,1,1,'Nutrigen-23 ',1),
(52,67,1,2,NULL,NULL,'P&aacute;gina Web',1),
(53,67,2,7,NULL,1,'Men&uacute; Digital',1),
(54,68,2,7,1,1,'Tienda En L&iacute;nea',1),
(55,69,2,7,1,1,'Menu Digital',1),
(56,68,3,4,NULL,NULL,'Carrito',2),
(57,66,3,4,1,NULL,'Pay',3),
(58,70,2,7,1,1,'Tienda en l&iacute;nea',2),
(59,71,2,7,1,1,'Men&uacute;',1),
(60,72,1,2,NULL,NULL,'P&aacute;gina web',1),
(61,72,2,5,1,1,'Tienda en l&iacute;nea',2),
(62,72,3,4,1,NULL,'Pay',3),
(63,73,1,2,NULL,NULL,'P&aacute;gina web',1),
(64,73,2,5,1,1,'Tienda en l&iacute;nea',2),
(65,73,3,4,1,NULL,'Pay',3),
(66,74,2,7,1,1,'Men&uacute;',2),
(67,75,2,7,1,1,'Men&uacute;',1),
(68,76,1,2,1,1,'Red Jatropha',1),
(69,77,1,12,1,1,'Tienda en linea',1),
(70,78,1,10,1,1,'Xenio ERP',1),
(71,79,1,13,1,1,'Xenio Men&uacute; Digital',1),
(72,80,1,11,1,1,'Xenio Punto de Venta',1),
(73,81,1,14,1,1,'Xenio Paginas web',1),
(74,50,2,7,1,1,'Menu',1),
(75,83,1,2,1,1,'GASSA WEB',1),
(76,84,1,10,1,1,'P&aacute;gina web',1),
(77,85,1,9,1,1,'web',1),
(79,86,2,5,1,1,'Tienda en l&iacute;nea',1),
(80,86,3,4,1,NULL,'pay',2),
(81,87,2,15,1,1,'store',1),
(82,87,3,4,1,NULL,'pay',2),
(83,88,2,5,1,1,'Tienda Online',1),
(84,88,3,4,1,NULL,'Pago',2),
(85,89,2,6,1,1,'Tienda en linea',1),
(86,90,1,2,1,1,'P&aacute;gina web',1),
(87,90,2,1,1,NULL,'ecommerce',2),
(88,90,3,4,1,NULL,'pay',3),
(89,91,1,16,1,1,'Pagina web principal',1),
(90,93,1,2,1,1,'Turismo',1);

/*Table structure for table `SYSConfiguraWebQR` */

DROP TABLE IF EXISTS `SYSConfiguraWebQR`;

CREATE TABLE `SYSConfiguraWebQR` (
  `IDWEBQR` int(11) NOT NULL AUTO_INCREMENT,
  `WQRDESCRIPCION` varchar(350) NOT NULL,
  `WQRIMAGENFONDO` varchar(250) DEFAULT NULL,
  `WQRLIENZOALTO` int(11) DEFAULT NULL,
  `WQRLIENZOANCHO` int(11) DEFAULT NULL,
  PRIMARY KEY (`IDWEBQR`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=latin1 COLLATE=latin1_spanish_ci;

/*Data for the table `SYSConfiguraWebQR` */

insert  into `SYSConfiguraWebQR`(`IDWEBQR`,`WQRDESCRIPCION`,`WQRIMAGENFONDO`,`WQRLIENZOALTO`,`WQRLIENZOANCHO`) values 
(1,'Media carta para menú digital','../../wdv2/files/image/FONDOQR/qrmenuback_004.jpg',216,140);

/*Table structure for table `SYSConfiguraWebServicio` */

DROP TABLE IF EXISTS `SYSConfiguraWebServicio`;

CREATE TABLE `SYSConfiguraWebServicio` (
  `IDCONFIGURAWEBSERVICIO` int(11) NOT NULL AUTO_INCREMENT,
  `CWSSERVICIO` varchar(20) NOT NULL,
  PRIMARY KEY (`IDCONFIGURAWEBSERVICIO`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=latin1 COLLATE=latin1_spanish_ci;

/*Data for the table `SYSConfiguraWebServicio` */

insert  into `SYSConfiguraWebServicio`(`IDCONFIGURAWEBSERVICIO`,`CWSSERVICIO`) values 
(1,'web'),
(2,'store'),
(3,'pay');

/*Table structure for table `SYSConfiguraWebTemas` */

DROP TABLE IF EXISTS `SYSConfiguraWebTemas`;

CREATE TABLE `SYSConfiguraWebTemas` (
  `IDTEMA` int(11) NOT NULL AUTO_INCREMENT,
  `IDCONFIGURAWEBSERVICIO` int(11) NOT NULL,
  `IDTEMATIPO` int(11) NOT NULL,
  `TEMA` varchar(450) NOT NULL,
  `DESCRIPCION` varchar(500) NOT NULL,
  `CARACTERISTICAS` text DEFAULT NULL,
  PRIMARY KEY (`IDTEMA`),
  KEY `IDTEMATIPO` (`IDTEMATIPO`),
  KEY `IDCONFIGURAWEBSERVICIO` (`IDCONFIGURAWEBSERVICIO`),
  CONSTRAINT `SYSConfiguraWebTemas_ibfk_1` FOREIGN KEY (`IDTEMATIPO`) REFERENCES `SYSConfiguraWebTemasTipo` (`IDTEMATIPO`),
  CONSTRAINT `SYSConfiguraWebTemas_ibfk_2` FOREIGN KEY (`IDCONFIGURAWEBSERVICIO`) REFERENCES `SYSConfiguraWebServicio` (`IDCONFIGURAWEBSERVICIO`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=latin1 COLLATE=latin1_spanish_ci;

/*Data for the table `SYSConfiguraWebTemas` */

insert  into `SYSConfiguraWebTemas`(`IDTEMA`,`IDCONFIGURAWEBSERVICIO`,`IDTEMATIPO`,`TEMA`,`DESCRIPCION`,`CARACTERISTICAS`) values 
(1,2,2,'TEMA02','Tema 01 / Naranja, Negro (Original)','Filtrado de marcas, ordenado por precio mayor y menor, inicia con productos más vendidos'),
(2,1,1,'TEMA01','Tema 01 / Negro (Original)',NULL),
(3,2,2,'TEMA03','Tema 02 / Blanco, Negro (Original)',NULL),
(4,3,2,'WEBPEDIDO','Tema 01 / Gris, Blanco (Original)',NULL),
(5,2,2,'TEMA04','Tema 03 / Negro (Por Clasificación)',NULL),
(6,2,2,'TEMA05','Tema 04 / Negro (Restaurante)',NULL),
(7,2,2,'TEMA06','Tema 05 / Menú galería',NULL),
(8,1,1,'TEMA07','TEMA 07 / Azul - tema prinicipal Xenio',NULL),
(9,1,1,'TEMA08','TEMA 08 / Azul - tema prinicipal Xenio menu superior',NULL),
(10,1,1,'TEMA10','TEMA 10 / Azul- tema producto erp','Sustituyó al TEMA09 (Tema azul original del erp)'),
(11,1,1,'TEMA11','TEMA 11 / Azul - tema producto punto de venta',NULL),
(12,1,1,'TEMA12','TEMA 12 / Azul - tema producto tienda en linea',NULL),
(13,1,2,'TEMA13','TEMA 13 / Azul - tema producto menu digital',NULL),
(14,1,1,'TEMA14','TEMA14 / Azul - tema producto pagina web',NULL),
(15,2,2,'TEMA15','Tema 15 / MQCStore (Original)','Filtrado de marcas, ordenado por precio mayor y menor, inicia con productos más vendidos'),
(16,1,1,'TEMA16','Tema 16 / Municipios (Original)','Filtrado de marcas, ordenado por precio mayor y menor, inicia con productos más vendidos');

/*Table structure for table `SYSConfiguraWebTemasTipo` */

DROP TABLE IF EXISTS `SYSConfiguraWebTemasTipo`;

CREATE TABLE `SYSConfiguraWebTemasTipo` (
  `IDTEMATIPO` int(11) NOT NULL AUTO_INCREMENT,
  `TEMATIPO` varchar(350) NOT NULL,
  PRIMARY KEY (`IDTEMATIPO`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=latin1 COLLATE=latin1_spanish_ci;

/*Data for the table `SYSConfiguraWebTemasTipo` */

insert  into `SYSConfiguraWebTemasTipo`(`IDTEMATIPO`,`TEMATIPO`) values 
(1,'OnePage'),
(2,'MultiPage');

/*Table structure for table `SYSConfigurawebSucursales` */

DROP TABLE IF EXISTS `SYSConfigurawebSucursales`;

CREATE TABLE `SYSConfigurawebSucursales` (
  `IDCONFIGURAWEBSUCURSALES` int(11) NOT NULL AUTO_INCREMENT,
  `IDCONFIGURAWEB` int(11) DEFAULT NULL,
  `IDSUCURSAL` int(11) DEFAULT NULL,
  `CWSSUCURSALINICIAL` int(11) DEFAULT NULL,
  `REGFECHA` datetime DEFAULT NULL,
  `REGIDUSUARIO` int(11) DEFAULT NULL,
  PRIMARY KEY (`IDCONFIGURAWEBSUCURSALES`),
  UNIQUE KEY `IDSUCURSAL` (`IDSUCURSAL`,`IDCONFIGURAWEB`),
  KEY `IDCONFIGURAWEB` (`IDCONFIGURAWEB`),
  CONSTRAINT `SYSConfigurawebSucursales_ibfk_4` FOREIGN KEY (`IDCONFIGURAWEB`) REFERENCES `SYSConfiguraWeb` (`IDCONFIGURAWEB`)
) ENGINE=InnoDB AUTO_INCREMENT=48 DEFAULT CHARSET=latin1 COLLATE=latin1_spanish_ci;

/*Data for the table `SYSConfigurawebSucursales` */

insert  into `SYSConfigurawebSucursales`(`IDCONFIGURAWEBSUCURSALES`,`IDCONFIGURAWEB`,`IDSUCURSAL`,`CWSSUCURSALINICIAL`,`REGFECHA`,`REGIDUSUARIO`) values 
(2,16,1613,1,NULL,NULL),
(3,45,1989,1,NULL,NULL),
(4,50,2053,1,NULL,NULL),
(5,46,2043,1,NULL,NULL),
(6,48,1569,1,NULL,NULL),
(7,51,1614,1,'2020-06-22 18:34:11',669),
(8,53,2064,1,'2020-06-22 18:38:19',669),
(11,57,2066,1,NULL,NULL),
(12,58,NULL,1,NULL,NULL),
(13,58,90,1,'2020-06-23 12:10:46',669),
(15,60,2095,1,NULL,NULL),
(16,61,1823,1,NULL,NULL),
(17,62,2098,1,NULL,NULL),
(18,63,1621,1,NULL,NULL),
(19,64,2110,1,NULL,NULL),
(20,65,1600,1,NULL,NULL),
(21,66,2126,1,NULL,NULL),
(22,67,2135,1,NULL,NULL),
(23,68,2140,1,NULL,NULL),
(24,69,1611,1,NULL,NULL),
(25,70,2210,1,NULL,NULL),
(26,71,2214,1,NULL,NULL),
(27,72,2005,1,NULL,NULL),
(28,73,2274,1,NULL,NULL),
(29,74,1561,1,NULL,NULL),
(30,75,3335,1,NULL,NULL),
(31,76,5508,1,NULL,NULL),
(32,77,6039,1,NULL,NULL),
(33,78,6036,1,NULL,NULL),
(34,79,6038,1,NULL,NULL),
(35,80,6037,1,NULL,NULL),
(36,81,6042,1,NULL,NULL),
(37,82,2177,1,NULL,NULL),
(38,83,7774,1,NULL,NULL),
(39,84,9400,1,NULL,NULL),
(40,85,1890,1,NULL,NULL),
(41,86,12612,1,NULL,NULL),
(42,87,15548,1,'2021-09-27 12:32:11',NULL),
(43,88,16722,1,NULL,NULL),
(44,89,18082,1,NULL,NULL),
(45,90,42654,1,NULL,NULL),
(46,91,39548,1,NULL,NULL),
(47,93,45970,1,NULL,NULL);

/*Table structure for table `WEBArticulos` */

DROP TABLE IF EXISTS `WEBArticulos`;

CREATE TABLE `WEBArticulos` (
  `IDARTICULO` int(11) NOT NULL AUTO_INCREMENT,
  `IDARTPADRE` int(11) DEFAULT NULL,
  `IDEMPRESA` int(11) NOT NULL,
  `ARTTITULO` text CHARACTER SET latin1 COLLATE latin1_spanish_ci DEFAULT NULL,
  `ARTSUBTITULO` text CHARACTER SET latin1 COLLATE latin1_spanish_ci DEFAULT NULL,
  `ARTBOOTSICON` varchar(150) CHARACTER SET latin1 COLLATE latin1_spanish_ci DEFAULT NULL,
  `ARTRUTACARPETA` text CHARACTER SET latin1 COLLATE latin1_spanish_ci DEFAULT NULL,
  `ARTIMAGEN` text CHARACTER SET latin1 COLLATE latin1_spanish_ci DEFAULT NULL,
  `ARTVERENCARRUSEL` int(11) DEFAULT NULL,
  `ARTIMAGENCARRUSEL` text DEFAULT NULL,
  `ARTTEXTO` text CHARACTER SET latin1 COLLATE latin1_spanish_ci DEFAULT NULL,
  `ARTTEXTO2` text CHARACTER SET latin1 COLLATE latin1_spanish_ci DEFAULT NULL,
  `ARTLINK` text CHARACTER SET latin1 COLLATE latin1_spanish_ci DEFAULT NULL,
  `ARTORDEN` int(11) DEFAULT 0,
  `ARTVISIBLE` int(11) DEFAULT 1,
  `ARTFECHA` datetime DEFAULT current_timestamp() COMMENT 'HH-SS',
  `ARTFECHACLASE` date DEFAULT NULL,
  `ARTIDEMPLEADO` int(11) DEFAULT NULL,
  `REGFECHA` datetime DEFAULT NULL,
  `REGIDEMPLEADO` int(11) DEFAULT NULL,
  PRIMARY KEY (`IDARTICULO`),
  KEY `IDEMPRESA` (`IDEMPRESA`),
  KEY `IDARTPADRE` (`IDARTPADRE`),
  CONSTRAINT `WEBArticulos_ibfk_1` FOREIGN KEY (`IDEMPRESA`) REFERENCES `ADMEmpresa` (`IDEMPRESA`),
  CONSTRAINT `WEBArticulos_ibfk_2` FOREIGN KEY (`IDARTPADRE`) REFERENCES `WEBArticulos` (`IDARTICULO`)
) ENGINE=InnoDB AUTO_INCREMENT=962 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

/*Data for the table `WEBArticulos` */

insert  into `WEBArticulos`(`IDARTICULO`,`IDARTPADRE`,`IDEMPRESA`,`ARTTITULO`,`ARTSUBTITULO`,`ARTBOOTSICON`,`ARTRUTACARPETA`,`ARTIMAGEN`,`ARTVERENCARRUSEL`,`ARTIMAGENCARRUSEL`,`ARTTEXTO`,`ARTTEXTO2`,`ARTLINK`,`ARTORDEN`,`ARTVISIBLE`,`ARTFECHA`,`ARTFECHACLASE`,`ARTIDEMPLEADO`,`REGFECHA`,`REGIDEMPLEADO`) values 
(239,NULL,829,'QUIENES SOMOS','Subtitulo ok',NULL,NULL,'../files/Productos/imagen/EMPRESA_829/829-41a6b1.jpg',NULL,NULL,'El municipio de Uni&oacute;n Ju&aacute;rez pertenece a la regi&oacute;n de Soconusco, ubicado en el sur del Estado de Chiapas, comparte la frontera con Guatemala. Por su geograf&iacute;a Uni&oacute;n Ju&aacute;rez, es uno de los municipios productores de caf&eacute; y a la vez en donde se desarrolla la tur&iacute;stica ruta del caf&eacute; en Chiapas','Texto secundario ok',NULL,1,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(242,NULL,829,'CONTACTANOS','&iexcl;Ponte en contacto con nosotros!',NULL,NULL,'../files/Productos/imagen/EMPRESA_829/829-b5a5d6.jpg',NULL,NULL,'Escr&iacute;benos para m&aacute;s informaci&oacute;n','Texto secundario ok',NULL,1,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(243,NULL,829,'UBICACI&Oacute;N',NULL,NULL,NULL,NULL,NULL,NULL,'Texto secundario ok',NULL,NULL,3,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(244,NULL,829,'UNI&Oacute;N CAF&Eacute; - &iexcl;PROFUNDAMENTE EXQUISITO! HOLA',NULL,NULL,NULL,'../files/Productos/imagen/EMPRESA_829/829-40cff2.jpg',NULL,NULL,'Desde la serenidad, sabidur&iacute;a y el arte del cultivo de caf&eacute;',NULL,NULL,0,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(245,NULL,829,'HISTORIA',NULL,NULL,NULL,'../files/Productos/imagen/EMPRESA_829/829-d8de5c.jpg',NULL,NULL,'El municipio de Uni&oacute;n Ju&aacute;rez se fund&oacute; el 18 de octubre de 1870, por un decreto promulgado por Jos&eacute; Pantel&oacute;n Dom&iacute;nguez, dicho decreto, declaraba a Uni&oacute;n Ju&aacute;rez como un municipio del departamento del Soconusco,y su cabecera bajo el nombre de La Uni&oacute;n de Ju&aacute;rez.  Dicho municipio se integr&oacute; por los habitantes de las familias residentes en los terrenos del Zapotal.  Para septiembre de 1882 se firma el tratado de l&iacute;mites entre M&eacute;xico y Guatemala, defini&eacute;ndose la permanencia e identidad de pueblos que estaban en uno y otro pa&iacute;s, quedando Uni&oacute;n Ju&aacute;rez dentro de Chiapas. Mientras que el 1 de diciembre de 1882 el estado se divide en 12 departamentos administrativos, en el cual el municipio de La Uni&oacute;n de Ju&aacute;rez pasa a llamarse Uni&oacute;n Ju&aacute;rez como es conocido actualmente.',NULL,NULL,0,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(246,NULL,1217,'QUIENES SOMOS',NULL,NULL,NULL,'../files/Productos/imagen/EMPRESA_1217/1217-ac231d.jpg',NULL,NULL,'Hace m&aacute;s de 65 a&ntilde;os se conform&oacute; esta empresa, iniciando como un taller de joyer&iacute;a artesanal y que ahora es uno de los mejores de Tuxtla Guti&eacute;rrez, ya que adem&aacute;s de ser fabricantes tambi&eacute;n son distribuidores de la joyer&iacute;a chiapaneca.',NULL,NULL,1,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(247,NULL,1217,' &iexcl;Padre todos los d&iacute;as!',NULL,NULL,NULL,'../files/Productos/imagen/EMPRESA_1217/1217-1a97f3.jpg',NULL,NULL,'!Visita nuestra tienda en l&iacute;nea para ver las promociones vigentes!','Visita nuestra tienda en l&iacute;nea','http://store.jgutierrez.xenio.mx/?cl=9246444d94f081e3549803b928260f56',0,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(248,NULL,1217,'ART&iacute;CULOS','Env&iacute;anos un mensaje. &iexcl;Te ayudaremos a tomar la mejor decisi&oacute;n!',NULL,NULL,'../files/Productos/imagen/EMPRESA_1217/1217-a8a67d.jpg',NULL,NULL,'Anillos de compromiso, argollas de matrimonio, collares, aretes, pulseras, relojes, arras.',NULL,'http://store.jgutierrez.xenio.mx/',0,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(249,NULL,1273,'Ubicaci&oacute;n','Ubicaci&oacute;n',NULL,NULL,NULL,NULL,NULL,'Ubicaci&oacute;n',NULL,NULL,0,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(250,NULL,1273,'Pasteler&iacute;a y reposter&iacute;a',NULL,NULL,NULL,'../files/Productos/imagen/EMPRESA_1273/1273-a1a42e.png',NULL,'../files/Productos/imagen/EMPRESA_1273/1273-f8badf.png','La Casita de Esteban',NULL,NULL,0,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(251,NULL,1273,'Contacta con nostros','&iexcl;Queremos escucharte!',NULL,NULL,'../files/Productos/imagen/EMPRESA_1273/1273-a74a12.png',NULL,NULL,'Si quieres informaci&oacute;n sobre cualquiera de nuestros productos o tienes alguna sugerencia, rellena nuestro formulario y nos pondremos en contacto contigo lo antes posible.',NULL,NULL,0,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(252,NULL,1273,'Quienes somos',NULL,NULL,NULL,'../files/Productos/imagen/EMPRESA_1273/1273-d39824.png',NULL,NULL,'En el a&ntilde;o 2010 comenzamos como un proyecto familiar que habr&iacute;a de convertirse en poco tiempo en una experiencia de vida maravillosa. De la mano de nuestro buen Dios, hemos transitado por un camino lleno de aprendizajes que nos han ayudado a ser mejores todos los d&iacute;as. Nuestra principal pol&iacute;tica de calidad es usar los mejores ingredientes para lograr el sabor casero que tanto ha gustado a nuestros clientes. Creemos que servir es un privilegio, por eso cada uno de nuestros productos, va impregnado de nuestro sabor y pasi&oacute;n. Siempre que hacemos algo, lo hacemos como para &Eacute;l. Gracias por hacernos parte de sus momentos de alegr&iacute;a.',NULL,NULL,0,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(253,NULL,71,'T&iacute;tulo','Subtitulo',NULL,NULL,'../files/Productos/imagen/EMPRESA_71/71-23e350.jpg',NULL,NULL,'Texto primario',NULL,NULL,0,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(254,NULL,71,'T&iacute;tulo zzz','Subtitulo',NULL,NULL,'../files/Productos/imagen/EMPRESA_71/71-989d6e.jpeg',NULL,NULL,'exto primario',NULL,NULL,0,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(255,NULL,1296,'Para qu&eacute; hacemos esto?','Hagamos sinergia!!!',NULL,NULL,'../files/Productos/imagen/EMPRESA_1296/1296-baf2a8.jpg',1,NULL,'Creemos en la solidaridad y sinergia ciudadana para cambiar nuestra realidad.','Son momentos de sumar las aptitudes y recursos para enfrentar la crisis econ&oacute;mica que esta pandemia del Covid 19 acentu&oacute;. Solo con voluntad colectiva haremos que nuestros productores sigan en el &aacute;nimo de seguir en su actividad, cubriendo as&iacute; con abasto oportuno y precios justos, las necesidades m&aacute;s elementales de alimentaci&oacute;n sana de nuestras redes. ',NULL,0,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(256,NULL,1328,'MOSTACHOS PIZZAS',NULL,NULL,NULL,'../files/Productos/imagen/EMPRESA_1328/1328-9e17db.png',NULL,NULL,'LA PIZZA CON SABOR A HOGAR!',NULL,NULL,0,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(257,NULL,1328,'&iquest;QUIENES SOMOS?',NULL,NULL,NULL,'../files/Productos/imagen/EMPRESA_1328/1328-4edd21.jpeg',NULL,NULL,'SOMOS UN RESTAURANTE INNOVADOR, QUE OFRECE UN AMBIENTE AGRADABLE Y TRANQUILO, CREAMOS UN ESTUDIO ATRACTIVO Y &Uacute;NICO PARA QUIENES DESEEN COMPARTIR UNA PIZZA EN FAMILIA O CON LOS AMIGOS!. LAS PIZZAS SON NUESTRA ESPECIALIDAD, NO TE ARREPENTIR&Aacute;S!!',NULL,NULL,0,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(258,NULL,1328,'UBICACION',NULL,NULL,NULL,NULL,NULL,NULL,'AV. CENTRAL NORTE #25',NULL,NULL,0,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(259,NULL,1328,'CONTACTANOS!','PONTE EN CONTACTO CON NOSOTROS',NULL,NULL,'../files/Productos/imagen/EMPRESA_1328/1328-b1e008.jpeg',NULL,NULL,'ESTAMOS PARA SERVIRTE!',NULL,NULL,0,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(260,NULL,805,'WELCOME',NULL,NULL,NULL,'../files/Productos/imagen/EMPRESA_805/805-aaeee2.jpg',NULL,NULL,'BIENVENIDO',NULL,NULL,1,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(261,NULL,805,'Quienes somos',NULL,NULL,NULL,'../files/Productos/imagen/EMPRESA_805/805-b0c563.png',NULL,NULL,'Somos una empresa mexicana que inici&oacute; operaciones en Septiembre de 2005 en esta ciudad.',NULL,NULL,1,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(262,NULL,805,'Ubicanos',NULL,NULL,NULL,NULL,NULL,NULL,'Ubicacion',NULL,NULL,0,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(263,NULL,805,'Contacto',NULL,NULL,NULL,'../files/Productos/imagen/EMPRESA_805/805-31132e.jpg',NULL,NULL,'&iquest;QUIERES SABER M&Aacute;S DE NOSOTROS?\r\nESCR&Iacute;BENOS Y NOS PONDREMOS EN CONTACTO CONTIGO.',NULL,NULL,1,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(264,NULL,805,'QUIENES SOMOS 2',NULL,NULL,NULL,'../files/Productos/imagen/EMPRESA_805/805-a5632b.jpg',NULL,NULL,'Es as&iacute;, que en el a&ntilde;o 2005 decidimos llegar hasta el cliente final con un concepto &uacute;nico en donde &eacute;ste tiene la opci&oacute;n de adquirir, platillos de alta clasificaci&oacute;n para su degustaci&oacute;n, con la calidad que se merece.',NULL,NULL,2,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(265,NULL,4756,'- Bienvenidos -',NULL,NULL,NULL,'../files/Productos/imagen/EMPRESA_4756/4756-1b8102.jpg',NULL,NULL,'RED NACIONAL MEXICANA DE BIOPRODUCTORES DE JATROPHA CURCAS',NULL,'www.redjatropha.com',0,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(266,NULL,4756,'Quienes Somos',NULL,NULL,NULL,'../files/Productos/imagen/EMPRESA_4756/4756-454c50.png',NULL,NULL,'La asociaci&oacute;n de bio productores de Jatropha Curcas representada por el ING. ARSENIO MORALES MAZA tiene presencia en diferentes estados de la rep&uacute;blica mexicana y algunos pa&iacute;ses de latino am&eacute;rica. \r\n\r\nRiegos tecnificados S.P.R de R.L. CV,  es el organismo encargado de tecnificar, producir e industrializar la Jatropha Curcas en M&eacute;xico. \r\n\r\n','ING. ARSENIO MORALES MAZA',NULL,0,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(267,NULL,4756,'Ubicaci&oacute;n',NULL,NULL,NULL,'../files/Productos/imagen/EMPRESA_4756/4756-7d8334.jpg',NULL,NULL,'OK',NULL,NULL,3,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(268,NULL,5291,'Xenio','paginas',NULL,NULL,'../files/Productos/imagen/EMPRESA_5291/5291-ce3fe4.png',1,NULL,'web',NULL,NULL,0,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(269,NULL,5291,'Crea','tu propia',NULL,NULL,'../files/Productos/imagen/EMPRESA_5291/5291-658bf3.png',1,NULL,'tienda en linea ','hoy',NULL,1,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(270,NULL,5291,'Men&uacute; autoadministrable, productos ilimitados',NULL,NULL,NULL,'../files/Productos/imagen/EMPRESA_5291/5291-f2b938.png',NULL,NULL,'Men&uacute; autoadministrable, productos ilimitados',NULL,NULL,0,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(271,NULL,5291,'C&oacute;digo QR &uacute;nico y exclusivo para tu local',NULL,NULL,NULL,NULL,NULL,NULL,'C&oacute;digo QR &uacute;nico y exclusivo para tu local',NULL,NULL,0,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(272,NULL,5291,'Tus clientes acceden con solo escanear el QR',NULL,NULL,NULL,NULL,NULL,NULL,'Tus clientes acceden con solo escanear el QR',NULL,NULL,0,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(273,NULL,5291,'Restaurantes',NULL,'fa fa-cutlery',NULL,NULL,NULL,NULL,'Restaurantes',NULL,NULL,0,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(274,NULL,5291,'Basico','$1,500.00',NULL,NULL,NULL,NULL,NULL,'MXN Anual','$150.00 MXN Mensual','Contratar ahora',0,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(275,NULL,5291,'Estandar','$3,500.00',NULL,NULL,NULL,NULL,NULL,'MXN Anual','$350.00 MXN Mensual','Contratar ahora',1,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(276,NULL,5291,'Profesional','$5,500.00',NULL,NULL,NULL,NULL,NULL,'MXN Anual','$550.00 MXN Mensual','Ccontratar ahora',2,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(277,274,5291,'Sucursal',NULL,NULL,NULL,NULL,NULL,NULL,'Sucursal','1',NULL,0,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(278,NULL,5291,'Paquete','Cantidad',NULL,NULL,NULL,NULL,NULL,'P. Unitario*','Importe',NULL,0,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(279,NULL,5291,'Paquete 1',' 100',NULL,NULL,NULL,NULL,NULL,'$2.50','$250.00',NULL,1,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(280,NULL,5291,'Paquete 2','300',NULL,NULL,NULL,NULL,NULL,'$2.50','$660.00',NULL,2,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(281,NULL,5291,'Contacto',NULL,NULL,NULL,NULL,NULL,NULL,'Contacto',NULL,NULL,0,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(282,NULL,5291,'Sucursal',NULL,'fa fa-share-alt',NULL,NULL,NULL,NULL,'Sucursal',NULL,NULL,1,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(283,NULL,5291,'Almac&eacute;n',NULL,'fa fa-cubes',NULL,NULL,NULL,NULL,'Almac&eacute;n',NULL,NULL,2,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(284,NULL,5291,'Productos',NULL,'fa fa-list-alt',NULL,NULL,NULL,NULL,'Productos',NULL,NULL,3,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(285,NULL,5291,'Usuarios activos',NULL,'fa fa-check',NULL,NULL,NULL,NULL,'Usuarios activos',NULL,NULL,4,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(286,NULL,5291,'Clientes',NULL,'fa fa-group',NULL,NULL,NULL,NULL,'Clientes',NULL,NULL,5,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(287,NULL,5291,'Gesti&oacute;n venta online',NULL,'fa fa-group',NULL,NULL,NULL,NULL,'Gesti&oacute;n venta online',NULL,NULL,6,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(288,NULL,5291,'Turno de venta activo',NULL,'fa fa-archive',NULL,NULL,NULL,NULL,'Turno de venta activo',NULL,NULL,7,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(289,NULL,5291,'Men&uacute; digital',NULL,'fa fa-file-text',NULL,NULL,NULL,NULL,'Men&uacute; digital',NULL,NULL,8,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(290,NULL,5291,'P&aacute;gina web empresarial',NULL,'fa fa-tag',NULL,NULL,NULL,NULL,'P&aacute;gina web empresarial',NULL,NULL,9,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(291,NULL,5291,'Ventas mensuales',NULL,'fa fa-file-text',NULL,NULL,NULL,NULL,'Ventas mensuales',NULL,NULL,10,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(292,NULL,5291,'Hosting y SubDominio anual sin costo',NULL,'fa fa-check',NULL,NULL,NULL,NULL,'Hosting y SubDominio anual sin costo',NULL,NULL,11,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(293,NULL,5291,'Perfiles',NULL,'fa fa-user-circle',NULL,NULL,NULL,NULL,'Perfiles',NULL,NULL,12,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(294,NULL,5291,'Unidades de medida',NULL,'fa fa-magnet',NULL,NULL,NULL,NULL,'Unidades de medida',NULL,NULL,13,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(295,NULL,5291,'Kardex',NULL,'fa fa-list-alt',NULL,NULL,NULL,NULL,'Kardex',NULL,NULL,14,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(296,NULL,5291,'Empleados',NULL,'fa fa-male',NULL,NULL,NULL,NULL,'Empleados',NULL,NULL,15,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(297,NULL,5291,'Conceptos de vale',NULL,'fa fa-group',NULL,NULL,NULL,NULL,'Conceptos de vale',NULL,NULL,16,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(298,NULL,5291,'Ajustes de inventario',NULL,'fa fa-wrench',NULL,NULL,NULL,NULL,'Ajustes de inventario',NULL,NULL,17,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(299,NULL,5291,'Clasificaci&oacute;n de productos',NULL,'fa fa-tags',NULL,NULL,NULL,NULL,'Clasificaci&oacute;n de productos',NULL,NULL,18,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(300,NULL,5291,'&Aacute;reas de impresi&oacute;n',NULL,'fa fa-tag',NULL,NULL,NULL,NULL,'&Aacute;reas de impresi&oacute;n',NULL,NULL,19,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(301,NULL,5291,'Marcas',NULL,'fa fa-tag',NULL,NULL,NULL,NULL,'Marcas',NULL,NULL,20,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(302,NULL,5291,'Empresa',NULL,'fa fa-building',NULL,NULL,NULL,NULL,'Empresa',NULL,NULL,21,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(303,NULL,5291,'Cuentas por cobrar',NULL,'fa fa-file-text',NULL,NULL,NULL,NULL,'Cuentas por cobrar',NULL,NULL,22,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(304,NULL,5291,'Configuraci&oacute;n de la entrega a domicilio y pasar a recoger (sucursal)',NULL,'fa fa-file-text',NULL,NULL,NULL,NULL,'Configuraci&oacute;n de la entrega a domicilio y pasar a recoger (sucursal)',NULL,NULL,23,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(305,NULL,5291,'Cargo por transacci&oacute;n 5% por uso  de plataforma Xenio',NULL,'fa fa-bar-chart-o',NULL,NULL,NULL,NULL,'Cargo por transacci&oacute;n 5% por uso  de plataforma Xenio',NULL,NULL,24,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(306,NULL,5291,'Facturaci&oacute;n electr. (Timbres no incluidos)',NULL,'fa fa-group',NULL,NULL,NULL,NULL,'Facturaci&oacute;n electr. (Timbres no incluidos)',NULL,NULL,25,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(307,NULL,5291,'Posicionamiento en buscadores',NULL,'fa fa-check',NULL,NULL,NULL,NULL,'Posicionamiento en buscadores',NULL,NULL,26,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(308,NULL,5291,'Reporte de ventas',NULL,'fa fa-file-text',NULL,NULL,NULL,NULL,'Reporte de ventas',NULL,NULL,27,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(309,NULL,5291,'Monedero electr&oacute;nico',NULL,'fa fa-group',NULL,NULL,NULL,NULL,'Monedero electr&oacute;nico',NULL,NULL,28,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(310,NULL,5291,'Compras',NULL,'fa fa-sign-in',NULL,NULL,NULL,NULL,'Compras',NULL,NULL,29,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(311,NULL,5291,'Proveedores',NULL,'fa fa-group',NULL,NULL,NULL,NULL,'Proveedores',NULL,NULL,30,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(312,NULL,5291,'Actualizaciones',NULL,'fa fa-list-alt',NULL,NULL,NULL,NULL,'Actualizaciones',NULL,NULL,31,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(313,NULL,5291,'Cuentas por pagar ',NULL,'fa fa-file-text',NULL,NULL,NULL,NULL,'Cuentas por pagar',NULL,NULL,32,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(314,NULL,5291,'Recepci&oacute;n de compra',NULL,'fa fa-truck',NULL,NULL,NULL,NULL,'Recepci&oacute;n de compra',NULL,NULL,33,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(315,NULL,5291,'Bares',NULL,'fa fa-beer',NULL,NULL,NULL,NULL,'Bares',NULL,NULL,1,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(316,NULL,5291,'Food Truck',NULL,'fa fa-truck',NULL,NULL,NULL,NULL,'Food Truck',NULL,NULL,2,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(317,NULL,5291,'Pasteler&iacute;as',NULL,'fa fa-birthday-cake',NULL,NULL,NULL,NULL,'Pasteler&iacute;as',NULL,NULL,3,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(318,NULL,5291,'Papeler&iacute;as',NULL,'fa fa-scissors',NULL,NULL,NULL,NULL,'Papeler&iacute;as',NULL,NULL,4,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(319,NULL,5291,'Jugueter&iacute;as',NULL,'fa fa-futbol-o',NULL,NULL,NULL,NULL,'Jugueter&iacute;as',NULL,NULL,5,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(320,NULL,5291,'Consumo local',NULL,'fa fa-shopping-basket',NULL,NULL,NULL,NULL,'Consumo local',NULL,NULL,6,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(321,NULL,5291,'Carnicer&iacute;as',NULL,'fa fa-eercast',NULL,NULL,NULL,NULL,'Carnicer&iacute;as',NULL,NULL,7,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(322,NULL,5291,'Software',NULL,'fa fa-laptop',NULL,NULL,NULL,NULL,'Software',NULL,NULL,8,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(323,NULL,5291,'Franquicia',NULL,'fa fa-bank',NULL,NULL,NULL,NULL,'Franquicia',NULL,NULL,9,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(324,NULL,5291,'Materiales para construcci&oacute;n',NULL,'fa fa-cogs',NULL,NULL,NULL,NULL,'Materiales para construcci&oacute;n',NULL,NULL,10,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(325,NULL,5291,'Ferreter&iacute;as el&eacute;ctricas y electr&oacute;nicas',NULL,'fa fa-wrench',NULL,NULL,NULL,NULL,'Ferreter&iacute;as el&eacute;ctricas y electr&oacute;nicas',NULL,NULL,11,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(326,NULL,5291,'Abarrotes',NULL,'fa fa-shopping-cart',NULL,NULL,NULL,NULL,'Abarrotes',NULL,NULL,12,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(327,NULL,5291,'Zapater&iacute;as',NULL,'fa fa-flag-o',NULL,NULL,NULL,NULL,'Zapater&iacute;as',NULL,NULL,13,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(328,274,5291,'Almac&eacute;n',NULL,NULL,NULL,NULL,NULL,NULL,'Almac&eacute;n','1',NULL,1,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(329,274,5291,'Usuarios activos',NULL,NULL,NULL,NULL,NULL,NULL,'Usuarios activos','1',NULL,2,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(330,274,5291,'Productos',NULL,NULL,NULL,NULL,NULL,NULL,'Productos','Ilimitado',NULL,3,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(331,274,5291,'Clientes',NULL,NULL,NULL,NULL,NULL,NULL,'Clientes','Ilimitado',NULL,4,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(332,274,5291,'Turno de venta activo',NULL,NULL,NULL,NULL,NULL,NULL,'Turno de venta activo','1',NULL,5,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(333,274,5291,'Ventas mensuales',NULL,NULL,NULL,NULL,NULL,NULL,'Ventas mensuales','500',NULL,6,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(334,274,5291,'Cuentas por cobrar',NULL,NULL,NULL,NULL,NULL,NULL,'Cuentas por cobrar','Ilimitado',NULL,7,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(335,274,5291,'Entrega de productos',NULL,NULL,NULL,NULL,NULL,NULL,'Entrega de productos','Ilimitado',NULL,8,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(336,274,5291,'Facturaci&oacute;n Electr. (Timbres no incluidos)',NULL,NULL,NULL,NULL,NULL,NULL,'Facturaci&oacute;n Electr. (Timbres no incluidos)','Ilimitado',NULL,9,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(338,274,5291,'Monedero electr&oacute;nico',NULL,NULL,NULL,NULL,NULL,NULL,'Monedero electr&oacute;nico','Ilimitado',NULL,10,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(339,274,5291,'Proveedores',NULL,NULL,NULL,NULL,NULL,NULL,'Proveedores','Ilimitado',NULL,11,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(340,274,5291,'Kardex',NULL,NULL,NULL,NULL,NULL,NULL,'Kardex','Ilimitado',NULL,12,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(341,274,5291,'Conceptos de vale',NULL,NULL,NULL,NULL,NULL,NULL,'Conceptos de vale','Ilimitado',NULL,13,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(342,274,5291,'Empleados',NULL,NULL,NULL,NULL,NULL,NULL,'Empleados','Ilimitado',NULL,14,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(343,274,5291,'Perfiles',NULL,NULL,NULL,NULL,NULL,NULL,'Perfiles','3',NULL,15,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(345,274,5291,'Ajustes de inventario',NULL,NULL,NULL,NULL,NULL,NULL,'Ajustes de inventario','Ilimitado',NULL,17,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(346,274,5291,'Unidades de medida',NULL,NULL,NULL,NULL,NULL,NULL,'Unidades de medida','Ilimitado',NULL,18,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(347,274,5291,'Marcas',NULL,NULL,NULL,NULL,NULL,NULL,'Marcas','Ilimitado',NULL,19,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(348,274,5291,'Clasificaci&oacute;n de Productos',NULL,NULL,NULL,NULL,NULL,NULL,'Clasificaci&oacute;n de Productos','Ilimitado',NULL,20,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(349,274,5291,'&Aacute;reas de impresi&oacute;n',NULL,NULL,NULL,NULL,NULL,NULL,'&Aacute;reas de impresi&oacute;n','1',NULL,21,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(350,274,5291,'Caja mensual',NULL,NULL,NULL,NULL,NULL,NULL,'Caja mensual','1',NULL,22,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(351,275,5291,'Sucursal',NULL,NULL,NULL,NULL,NULL,NULL,'Sucursal','1',NULL,0,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(352,275,5291,'Almac&eacute;n',NULL,NULL,NULL,NULL,NULL,NULL,'Almac&eacute;n','1',NULL,1,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(353,275,5291,'Usuarios activos',NULL,NULL,NULL,NULL,NULL,NULL,'Usuarios activos','3',NULL,2,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(354,275,5291,'Productos',NULL,NULL,NULL,NULL,NULL,NULL,'Productos','Ilimitado',NULL,3,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(355,275,5291,'Clientes',NULL,NULL,NULL,NULL,NULL,NULL,'Clientes','Ilimitado',NULL,4,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(356,275,5291,'Turno de venta activo',NULL,NULL,NULL,NULL,NULL,NULL,'Turno de venta activo','1',NULL,5,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(357,275,5291,'Ventas mensuales',NULL,NULL,NULL,NULL,NULL,NULL,'Ventas mensuales','2000',NULL,6,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(358,275,5291,'Cuentas por cobrar',NULL,NULL,NULL,NULL,NULL,NULL,'Cuentas por cobrar','Ilimitado',NULL,7,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(359,275,5291,'Entrega de productos',NULL,NULL,NULL,NULL,NULL,NULL,'Entrega de productos','Ilimitado',NULL,8,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(360,275,5291,'Facturaci&oacute;n electr. (Timbres no incluidos)',NULL,NULL,NULL,NULL,NULL,NULL,'Facturaci&oacute;n electr. (Timbres no incluidos)','Ilimitado',NULL,9,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(361,275,5291,'Monedero electr&oacute;nico',NULL,NULL,NULL,NULL,NULL,NULL,'Monedero electr&oacute;nico','Ilimitado',NULL,10,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(362,275,5291,'Proveedores',NULL,NULL,NULL,NULL,NULL,NULL,'Proveedores','Ilimitado',NULL,11,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(363,275,5291,'Conceptos de vale',NULL,NULL,NULL,NULL,NULL,NULL,'Conceptos de vale','Ilimitado',NULL,12,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(364,275,5291,'Empleados',NULL,NULL,NULL,NULL,NULL,NULL,'Empleados','Ilimitado',NULL,13,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(365,275,5291,'Perfiles',NULL,NULL,NULL,NULL,NULL,NULL,'Perfiles','3',NULL,14,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(366,275,5291,'Ajuste de inventario',NULL,NULL,NULL,NULL,NULL,NULL,'Ajuste de inventario','Ilimitado',NULL,15,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(367,275,5291,'Unidades de medida',NULL,NULL,NULL,NULL,NULL,NULL,'Unidades de medida','Ilimitado',NULL,16,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(368,275,5291,'Marcas',NULL,NULL,NULL,NULL,NULL,NULL,'Marcas','Ilimitado',NULL,17,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(369,275,5291,'Clasificaci&oacute;n de productos',NULL,NULL,NULL,NULL,NULL,NULL,'Clasificaci&oacute;n de productos','Ilimitado',NULL,18,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(370,275,5291,'&Aacute;reas de impresi&oacute;n',NULL,NULL,NULL,NULL,NULL,NULL,'&Aacute;reas de impresion','1',NULL,19,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(371,275,5291,'Caja mensual',NULL,NULL,NULL,NULL,NULL,NULL,'Caja mensual','1',NULL,20,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(372,276,5291,'Sucursal',NULL,NULL,NULL,NULL,NULL,NULL,'Sucursal','1',NULL,0,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(373,276,5291,'Almac&eacute;n',NULL,NULL,NULL,NULL,NULL,NULL,'Almac&eacute;n','1',NULL,1,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(374,276,5291,'Usuarios activos',NULL,NULL,NULL,NULL,NULL,NULL,'Usuarios activos','5',NULL,2,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(375,276,5291,'Productos',NULL,NULL,NULL,NULL,NULL,NULL,'Productos','Ilimitado',NULL,3,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(376,276,5291,'Clientes',NULL,NULL,NULL,NULL,NULL,NULL,'Clientes','Ilimitado',NULL,4,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(377,276,5291,'Turno de venta activo',NULL,NULL,NULL,NULL,NULL,NULL,'Turno de venta activo','1',NULL,5,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(378,276,5291,'Ventas mensuales',NULL,NULL,NULL,NULL,NULL,NULL,'Ventas mensuales','3000',NULL,6,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(379,276,5291,'Cuentas por cobrar',NULL,NULL,NULL,NULL,NULL,NULL,'Cuentas por cobrar','Ilimitado',NULL,7,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(380,276,5291,'Entrega de productos',NULL,NULL,NULL,NULL,NULL,NULL,'Entrega de productos','Ilimitado',NULL,8,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(381,276,5291,'Facturaci&oacute;n electr. (Timbres no incluidos)',NULL,NULL,NULL,NULL,NULL,NULL,'Facturaci&oacute;n electr. (TImbres no incluidos)','Ilimitado',NULL,9,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(382,276,5291,'Monedero electr&oacute;nico',NULL,NULL,NULL,NULL,NULL,NULL,'Monedero electr&oacute;nico','Ilimitado',NULL,10,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(383,276,5291,'Proveedores',NULL,NULL,NULL,NULL,NULL,NULL,'Proveedores','Ilimitado',NULL,11,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(384,276,5291,'Compras',NULL,NULL,NULL,NULL,NULL,NULL,'Compras','500',NULL,12,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(385,276,5291,'Cuentas por pagar',NULL,NULL,NULL,NULL,NULL,NULL,'Cuentas por pagar','Ilimitado',NULL,13,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(386,276,5291,'Recepci&oacute;n de compra',NULL,NULL,NULL,NULL,NULL,NULL,'Recepci&oacute;n de compra','Ilimitado',NULL,14,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(387,276,5291,'Caja mensual',NULL,NULL,NULL,NULL,NULL,NULL,'Caja mensual','1',NULL,15,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(388,276,5291,'Empresa',NULL,NULL,NULL,NULL,NULL,NULL,'Empresa','1',NULL,16,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(389,276,5291,'Perfiles',NULL,NULL,NULL,NULL,NULL,NULL,'Perfiles','5',NULL,17,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(390,276,5291,'Empleados',NULL,NULL,NULL,NULL,NULL,NULL,'Empleados','Ilimitado',NULL,18,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(391,276,5291,'Unidades de medida',NULL,NULL,NULL,NULL,NULL,NULL,'Unidades de medida','Ilimitado',NULL,19,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(392,276,5291,'Marcas',NULL,NULL,NULL,NULL,NULL,NULL,'Marcas','Ilimitado',NULL,20,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(393,276,5291,'Ajustes de inventario',NULL,NULL,NULL,NULL,NULL,NULL,'Ajustes de inventario','Ilimitado',NULL,21,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(394,276,5291,'Clasificaci&oacute;n de productos',NULL,NULL,NULL,NULL,NULL,NULL,'Clasificaci&oacute;n de productos','Ilimitado',NULL,22,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(395,276,5291,'Kardex',NULL,NULL,NULL,NULL,NULL,NULL,'Kardex','Ilimitado',NULL,23,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(396,276,5291,'&Aacute;reas de impresi&oacute;n',NULL,NULL,NULL,NULL,NULL,NULL,'&Aacute;reas de impresi&oacute;n','3',NULL,24,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(397,276,5291,'Conceptos de vale',NULL,NULL,NULL,NULL,NULL,NULL,'Conceptos de vale','Ilimitado',NULL,25,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(398,NULL,5291,'Paquete 3','500',NULL,NULL,NULL,NULL,NULL,'$2.00','$1,000.00',NULL,3,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(399,NULL,5291,'Paquete 4','1,000',NULL,NULL,NULL,NULL,NULL,'$1.80','$1,800.00',NULL,4,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(400,NULL,5291,'Paquete 5','5,000',NULL,NULL,NULL,NULL,NULL,'$1.00','$5,000.00',NULL,5,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(401,NULL,5291,'Paquete 6','10,000',NULL,NULL,NULL,NULL,NULL,'$0.80','$8,000.00',NULL,6,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(402,NULL,5285,'ERP','Asistente de',NULL,NULL,NULL,1,NULL,'negocios en la nube',NULL,NULL,0,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(403,NULL,5285,'C&oacute;digo QR &uacute;nico y exclusivo para tu local',NULL,NULL,NULL,NULL,NULL,NULL,'C&oacute;digo QR &uacute;nico y exclusivo para tu local',NULL,NULL,0,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(404,NULL,5285,'Sucursal',NULL,NULL,NULL,NULL,NULL,NULL,'Sucursal',NULL,NULL,1,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(405,NULL,5285,'Almac&eacute;n',NULL,NULL,NULL,NULL,NULL,NULL,'Almac&eacute;n',NULL,NULL,2,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(406,NULL,5285,'Productos',NULL,NULL,NULL,NULL,NULL,NULL,'Productos',NULL,NULL,3,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(407,NULL,5285,'Usuarios activos',NULL,NULL,NULL,NULL,NULL,NULL,'Usuarios activos',NULL,NULL,4,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(408,NULL,5285,'Clientes',NULL,NULL,NULL,NULL,NULL,NULL,'CLientes',NULL,NULL,5,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(409,NULL,5285,'Gesti&oacute;n venta online',NULL,NULL,NULL,NULL,NULL,NULL,'Gesti&oacute;n venta online',NULL,NULL,6,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(410,NULL,5285,'Turno de venta activo',NULL,NULL,NULL,NULL,NULL,NULL,'Turno de venta activo',NULL,NULL,7,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(411,NULL,5285,'Men&uacute; digital',NULL,NULL,NULL,NULL,NULL,NULL,'Men&uacute; digital',NULL,NULL,8,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(412,NULL,5285,'P&aacute;gina web empresarial',NULL,NULL,NULL,NULL,NULL,NULL,'P&aacute;gina web empresarial',NULL,NULL,9,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(413,NULL,5285,'Ventas mensuales',NULL,NULL,NULL,NULL,NULL,NULL,'Ventas mensuales',NULL,NULL,10,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(414,NULL,5285,'Hosting y SubDominio anual sin costo',NULL,NULL,NULL,NULL,NULL,NULL,'Hosting y SubDominio anual sin costo',NULL,NULL,11,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(415,NULL,5285,'Perfiles',NULL,NULL,NULL,NULL,NULL,NULL,'Perfiles',NULL,NULL,12,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(416,NULL,5285,'Unidades de medida',NULL,NULL,NULL,NULL,NULL,NULL,'Unidades de medida',NULL,NULL,13,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(417,NULL,5285,'Kardex',NULL,NULL,NULL,NULL,NULL,NULL,'Kardex',NULL,NULL,14,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(418,NULL,5285,'Empleados',NULL,NULL,NULL,NULL,NULL,NULL,'Empleados',NULL,NULL,15,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(419,NULL,5285,'Conceptos de vale',NULL,NULL,NULL,NULL,NULL,NULL,'Conceptos de vale',NULL,NULL,16,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(420,NULL,5285,'Ajustes de inventario',NULL,NULL,NULL,NULL,NULL,NULL,'Ajustes de inventario',NULL,NULL,17,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(421,NULL,5285,'Clasificaci&oacute;n de productos',NULL,NULL,NULL,NULL,NULL,NULL,'Clasificaci&oacute;n de productos',NULL,NULL,18,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(422,NULL,5285,'&Aacute;reas de impresi&oacute;n',NULL,NULL,NULL,NULL,NULL,NULL,'&Aacute;reas de impresi&oacute;n',NULL,NULL,19,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(423,NULL,5285,'Marcas',NULL,NULL,NULL,NULL,NULL,NULL,'Marcas',NULL,NULL,20,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(424,NULL,5285,'Empresa',NULL,NULL,NULL,NULL,NULL,NULL,'Empresa',NULL,NULL,21,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(425,NULL,5285,'Cuentas por cobrar',NULL,NULL,NULL,NULL,NULL,NULL,'Cuentas por cobrar',NULL,NULL,22,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(426,NULL,5285,'Configuraci&oacute;n de la entrega a domicilio y pasar a recoger (sucursal)',NULL,NULL,NULL,NULL,NULL,NULL,'Configuraci&oacute;n de la entrega a domicilio y pasar a recoger (sucursal)',NULL,NULL,23,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(427,NULL,5285,'Cargo por transacci&oacute;n 5% por uso de plataforma Xenio',NULL,NULL,NULL,NULL,NULL,NULL,'Cargo por transacci&oacute;n 5% por uso de plataforma Xenio',NULL,NULL,24,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(428,NULL,5285,'Facturaci&oacute;n electr. (Timbres no incluidos)',NULL,NULL,NULL,NULL,NULL,NULL,'Facturaci&oacute;n electr. (Timbres no incluidos)',NULL,NULL,25,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(429,NULL,5285,'Posicionamiento en buscadores',NULL,NULL,NULL,NULL,NULL,NULL,'Posicionamiento en buscadores',NULL,NULL,26,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(430,NULL,5285,'Reporte de ventas',NULL,NULL,NULL,NULL,NULL,NULL,'Reporte de ventas',NULL,NULL,27,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(431,NULL,5285,'Monedero electr&oacute;nico',NULL,NULL,NULL,NULL,NULL,NULL,'Monedero electr&oacute;nico',NULL,NULL,28,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(432,NULL,5285,'Compras',NULL,NULL,NULL,NULL,NULL,NULL,'Compras',NULL,NULL,29,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(433,NULL,5285,'Proveedores',NULL,NULL,NULL,NULL,NULL,NULL,'Proveedores',NULL,NULL,30,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(434,NULL,5285,'Actualizaciones',NULL,NULL,NULL,NULL,NULL,NULL,'Actualizaciones',NULL,NULL,31,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(435,NULL,5285,'Cuentas por pagar ',NULL,NULL,NULL,NULL,NULL,NULL,'Cuentas por pagar',NULL,NULL,32,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(436,NULL,5285,'Recepci&oacute;n de compra',NULL,NULL,NULL,NULL,NULL,NULL,'Recepci&oacute;n de compra',NULL,NULL,33,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(437,NULL,5285,'Restaurantes',NULL,NULL,NULL,NULL,NULL,NULL,'Restaurantes',NULL,NULL,0,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(438,NULL,5285,'Bares',NULL,NULL,NULL,NULL,NULL,NULL,'Bares',NULL,NULL,1,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(439,NULL,5285,'Food Truck',NULL,NULL,NULL,NULL,NULL,NULL,'Food Truck',NULL,NULL,2,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(440,NULL,5285,'Pasteler&iacute;as',NULL,NULL,NULL,NULL,NULL,NULL,'Pasteler&iacute;as',NULL,NULL,3,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(441,NULL,5285,'Software',NULL,NULL,NULL,NULL,NULL,NULL,'Software',NULL,NULL,8,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(442,NULL,5285,'Franquicia',NULL,NULL,NULL,NULL,NULL,NULL,'Franquicia',NULL,NULL,9,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(443,NULL,5285,'Materiales para construcci&oacute;n',NULL,NULL,NULL,NULL,NULL,NULL,'Materiales para construcci&oacute;n',NULL,NULL,10,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(444,NULL,5285,'Ferreter&iacute;as el&eacute;ctricas y electr&oacute;nicas',NULL,NULL,NULL,NULL,NULL,NULL,'Ferreter&iacute;as el&eacute;ctricas y electr&oacute;nicas',NULL,NULL,11,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(445,NULL,5285,'Abarrotes',NULL,NULL,NULL,NULL,NULL,NULL,'Abarrotes',NULL,NULL,12,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(446,NULL,5285,'Zapater&iacute;as',NULL,NULL,NULL,NULL,NULL,NULL,'Zapater&iacute;as',NULL,NULL,13,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(447,NULL,5285,'Papeler&iacute;as',NULL,NULL,NULL,NULL,NULL,NULL,'Papeler&iacute;as',NULL,NULL,4,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(448,NULL,5285,'Jugueter&iacute;as',NULL,NULL,NULL,NULL,NULL,NULL,'Jugueter&iacute;as',NULL,NULL,5,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(449,NULL,5285,'Consumo local',NULL,NULL,NULL,NULL,NULL,NULL,'Consumo local',NULL,NULL,6,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(450,NULL,5285,'Carnicer&iacute;as',NULL,NULL,NULL,NULL,NULL,NULL,'Carnicer&iacute;as',NULL,NULL,7,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(451,NULL,5285,'Basico','$1,500.00',NULL,NULL,NULL,NULL,NULL,'MXM Anual','$150.00 MXM Mensual','Contratar ahora',0,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(452,NULL,5285,'Estandar','$3,500.00',NULL,NULL,NULL,NULL,NULL,'MXN Anual','$350.00 MXN Mensual','Contratar ahora',1,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(453,NULL,5285,'Profesional','$5,500.00',NULL,NULL,NULL,NULL,NULL,'MXN Anual','$550.00 MXN Mensual','Contratar ahora',2,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(454,451,5285,'Sucursal','1',NULL,NULL,NULL,NULL,NULL,'Sucursal','1',NULL,1,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(455,451,5285,'Almac&eacute;n',NULL,NULL,NULL,NULL,NULL,NULL,'Almac&eacute;n','1',NULL,2,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(456,451,5285,'Usuarios activos ',NULL,NULL,NULL,NULL,NULL,NULL,'Usuarios activos ','1',NULL,3,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(457,451,5285,'Productos',NULL,NULL,NULL,NULL,NULL,NULL,'Productos','Ilimitado',NULL,4,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(458,451,5285,'Clientes',NULL,NULL,NULL,NULL,NULL,NULL,'Clientes','Ilimitado',NULL,5,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(459,451,5285,'Turno de venta activo ',NULL,NULL,NULL,NULL,NULL,NULL,'Turno de venta activo ','1',NULL,6,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(460,451,5285,'Ventas mensuales ',NULL,NULL,NULL,NULL,NULL,NULL,'Ventas mensuales ','500',NULL,7,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(461,451,5285,'Cuentas por cobrar ',NULL,NULL,NULL,NULL,NULL,NULL,'Cuentas por cobrar ','Ilimitado',NULL,8,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(462,451,5285,'Entrega de productos',NULL,NULL,NULL,NULL,NULL,NULL,'Entrega de productos','Ilimitado',NULL,9,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(463,451,5285,'Facturaci&oacute;n Electr. (Timbres no incluidos) ',NULL,NULL,NULL,NULL,NULL,NULL,'Facturaci&oacute;n Electr. (Timbres no incluidos) ','Ilimitado',NULL,10,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(464,451,5285,'Monedero electr&oacute;nico',NULL,NULL,NULL,NULL,NULL,NULL,'Monedero electr&oacute;nico','Ilimitado',NULL,11,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(465,451,5285,'Proveedores',NULL,NULL,NULL,NULL,NULL,NULL,'Proveedores','Ilimitado',NULL,12,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(466,451,5285,'Kardex',NULL,NULL,NULL,NULL,NULL,NULL,'Kardex','Ilimitado',NULL,13,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(467,451,5285,'Conceptos de vale',NULL,NULL,NULL,NULL,NULL,NULL,'Conceptos de vale','Ilimitado',NULL,14,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(468,451,5285,'Empleados',NULL,NULL,NULL,NULL,NULL,NULL,'Empleados','Ilimitado',NULL,15,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(469,451,5285,'Perfiles',NULL,NULL,NULL,NULL,NULL,NULL,'Perfiles','3',NULL,16,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(470,451,5285,'Turno de venta activo',NULL,NULL,NULL,NULL,NULL,NULL,'Turno de venta activo','1',NULL,17,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(471,451,5285,'Ajustes de inventario',NULL,NULL,NULL,NULL,NULL,NULL,'Ajustes de inventario','Ilimitado',NULL,18,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(472,451,5285,'Unidades de medida',NULL,NULL,NULL,NULL,NULL,NULL,'Unidades de medida','Ilimitado',NULL,19,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(473,451,5285,'Marcas',NULL,NULL,NULL,NULL,NULL,NULL,'Marcas','Ilimitado',NULL,20,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(474,451,5285,'Clasificaci&oacute;n de Productos',NULL,NULL,NULL,NULL,NULL,NULL,'Clasificaci&oacute;n de Productos','Ilimitado',NULL,21,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(475,451,5285,'&Aacute;reas de impresi&oacute;n',NULL,NULL,NULL,NULL,NULL,NULL,'&Aacute;reas de impresi&oacute;n','1',NULL,22,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(476,451,5285,'Caja mensual',NULL,NULL,NULL,NULL,NULL,NULL,'Caja mensual','1',NULL,23,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(477,452,5285,'Sucursal',NULL,NULL,NULL,NULL,NULL,NULL,'Sucursal','1',NULL,1,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(478,452,5285,'Almac&eacute;n',NULL,NULL,NULL,NULL,NULL,NULL,'Almac&eacute;n','1',NULL,2,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(479,452,5285,'Usuarios activos',NULL,NULL,NULL,NULL,NULL,NULL,'Usuarios activos','3',NULL,3,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(480,452,5285,'Productos',NULL,NULL,NULL,NULL,NULL,NULL,'Productos','Ilimitados',NULL,4,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(481,452,5285,'Clientes',NULL,NULL,NULL,NULL,NULL,NULL,'Clientes','Ilimitados',NULL,5,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(482,452,5285,'Turno de venta activo ',NULL,NULL,NULL,NULL,NULL,NULL,'Turno de venta activo ','1',NULL,6,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(483,452,5285,'Ventas mensuales',NULL,NULL,NULL,NULL,NULL,NULL,'Ventas mensuales','2000',NULL,7,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(484,452,5285,'Cuentas por cobrar ',NULL,NULL,NULL,NULL,NULL,NULL,'Cuentas por cobrar ','Ilimitado',NULL,8,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(485,452,5285,'Entrega de productos',NULL,NULL,NULL,NULL,NULL,NULL,'Entrega de productos','Ilimitado',NULL,9,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(486,452,5285,'Facturaci&oacute;n electr. (Timbres no incluidos)',NULL,NULL,NULL,NULL,NULL,NULL,'Facturaci&oacute;n electr. (Timbres no incluidos)','Ilimitado',NULL,10,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(487,452,5285,'Monedero electr&oacute;nico',NULL,NULL,NULL,NULL,NULL,NULL,'Monedero electr&oacute;nico','Ilimitado',NULL,11,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(488,452,5285,' 	Proveedores',NULL,NULL,NULL,NULL,NULL,NULL,' 	Proveedores','Ilimitado',NULL,12,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(489,452,5285,'Conceptos de vale',NULL,NULL,NULL,NULL,NULL,NULL,'Conceptos de vale','Proveedores',NULL,13,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(490,452,5285,'Empleados',NULL,NULL,NULL,NULL,NULL,NULL,'Empleados','Ilimitado',NULL,14,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(491,452,5285,'Perfiles',NULL,NULL,NULL,NULL,NULL,NULL,'Perfiles','3',NULL,15,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(492,452,5285,'Ajuste de inventario',NULL,NULL,NULL,NULL,NULL,NULL,'Ajuste de inventario','Ilimitado',NULL,16,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(493,452,5285,'Unidades de medida',NULL,NULL,NULL,NULL,NULL,NULL,'Unidades de medida','Ilimitado',NULL,17,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(494,452,5285,'Marcas',NULL,NULL,NULL,NULL,NULL,NULL,'Marcas','Ilimitado',NULL,18,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(495,452,5285,'Clasificaci&oacute;n de productos',NULL,NULL,NULL,NULL,NULL,NULL,'Clasificaci&oacute;n de productos','Ilimitado',NULL,19,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(496,452,5285,'&Aacute;reas de impresion',NULL,NULL,NULL,NULL,NULL,NULL,'&Aacute;reas de impresion','1',NULL,20,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(497,453,5285,'Sucursal',NULL,NULL,NULL,NULL,NULL,NULL,'Sucursal','1',NULL,1,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(498,453,5285,'Almac&eacute;n',NULL,NULL,NULL,NULL,NULL,NULL,'Almac&eacute;n','1',NULL,2,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(499,453,5285,'Usuarios activos',NULL,NULL,NULL,NULL,NULL,NULL,'Usuarios activos','5',NULL,3,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(500,453,5285,'Productos',NULL,NULL,NULL,NULL,NULL,NULL,'Productos','Ilimitado',NULL,4,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(501,453,5285,'Clientes',NULL,NULL,NULL,NULL,NULL,NULL,'Clientes','Ilimitado',NULL,5,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(502,453,5285,'Turno de venta activo',NULL,NULL,NULL,NULL,NULL,NULL,'Turno de venta activo','1',NULL,6,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(503,453,5285,'Ventas mensuales',NULL,NULL,NULL,NULL,NULL,NULL,'Ventas mensuales','3000',NULL,7,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(504,453,5285,'Cuentas por cobrar',NULL,NULL,NULL,NULL,NULL,NULL,'Cuentas por cobrar','Ilimitado',NULL,8,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(505,453,5285,' Entrega de productos',NULL,NULL,NULL,NULL,NULL,NULL,' Entrega de productos','Ilimitado',NULL,9,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(506,453,5285,'Facturaci&oacute;n electr. (Timbres no incluidos)',NULL,NULL,NULL,NULL,NULL,NULL,'Facturaci&oacute;n electr. (Timbres no incluidos)','Ilimitado',NULL,10,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(507,453,5285,'Monedero electr&oacute;nico',NULL,NULL,NULL,NULL,NULL,NULL,'Monedero electr&oacute;nico','Ilimitado',NULL,11,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(508,453,5285,'Proveedores',NULL,NULL,NULL,NULL,NULL,NULL,'Proveedores','Ilimitado',NULL,12,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(509,453,5285,'Compras',NULL,NULL,NULL,NULL,NULL,NULL,'Compras','500',NULL,13,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(510,453,5285,'Cuentas por pagar',NULL,NULL,NULL,NULL,NULL,NULL,'Cuentas por pagar','Ilimitado',NULL,14,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(511,453,5285,'Recepci&oacute;n de compra',NULL,NULL,NULL,NULL,NULL,NULL,'Recepci&oacute;n de compra','Ilimitado',NULL,15,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(512,453,5285,'Caja mensual',NULL,NULL,NULL,NULL,NULL,NULL,'Caja mensual','1',NULL,16,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(513,453,5285,'Empresa',NULL,NULL,NULL,NULL,NULL,NULL,'Empresa','1',NULL,17,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(514,453,5285,'Perfiles',NULL,NULL,NULL,NULL,NULL,NULL,'Perfiles','5',NULL,18,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(515,453,5285,'Empleados',NULL,NULL,NULL,NULL,NULL,NULL,'Empleados','Ilimitado',NULL,19,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(516,453,5285,'Unidades de medida',NULL,NULL,NULL,NULL,NULL,NULL,'Unidades de medida','Ilimitado',NULL,20,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(517,453,5285,'Marcas',NULL,NULL,NULL,NULL,NULL,NULL,'Marcas','Ilimitado',NULL,21,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(518,453,5285,' Ajustes de inventario',NULL,NULL,NULL,NULL,NULL,NULL,' Ajustes de inventario','Ilimitado',NULL,22,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(519,453,5285,'Clasificaci&oacute;n de productos',NULL,NULL,NULL,NULL,NULL,NULL,'Clasificaci&oacute;n de productos','Ilimitado',NULL,23,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(520,453,5285,'Kardex',NULL,NULL,NULL,NULL,NULL,NULL,'Kardex','Ilimitado',NULL,24,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(521,453,5285,'&Aacute;reas de impresi&oacute;n',NULL,NULL,NULL,NULL,NULL,NULL,'&Aacute;reas de impresi&oacute;n','3',NULL,25,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(522,453,5285,'Conceptos de vale',NULL,NULL,NULL,NULL,NULL,NULL,'Conceptos de vale','Ilimitado',NULL,26,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(523,NULL,5285,'Paquete','Cantidad',NULL,NULL,NULL,NULL,NULL,'P. Unitario*','Importe',NULL,0,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(524,NULL,5285,'Paquete 1','100',NULL,NULL,NULL,NULL,NULL,'$2.50','$250.00',NULL,1,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(525,NULL,5285,'Paquete 2','300',NULL,NULL,NULL,NULL,NULL,'$2.50','$660.00',NULL,2,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(526,NULL,5285,'Paquete 3','500',NULL,NULL,NULL,NULL,NULL,'$2.00','$250.00',NULL,3,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(527,NULL,5285,'Paquete 4','1,000',NULL,NULL,NULL,NULL,NULL,'$1.80','$1,800.00',NULL,4,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(528,NULL,5285,'Paquete 5','5,000',NULL,NULL,NULL,NULL,NULL,'$1.00','$5,000.00',NULL,5,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(529,NULL,5285,'Paquete 6','10,000',NULL,NULL,NULL,NULL,NULL,'$0.80','$8,000.00',NULL,6,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(530,NULL,5285,'Contacto',NULL,NULL,NULL,NULL,NULL,NULL,'COntacto',NULL,NULL,0,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(531,NULL,5286,'Punto',NULL,NULL,NULL,NULL,NULL,NULL,'de venta',NULL,NULL,0,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(532,NULL,5286,'C&oacute;digo QR &uacute;nico y exclusivo para tu local',NULL,NULL,NULL,NULL,NULL,NULL,'C&oacute;digo QR &uacute;nico y exclusivo para tu local',NULL,NULL,1,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(533,NULL,5286,'Sucursal',NULL,NULL,NULL,NULL,NULL,NULL,'Sucursal',NULL,NULL,2,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(534,NULL,5286,'Almac&eacute;n',NULL,NULL,NULL,NULL,NULL,NULL,'Almac&eacute;n',NULL,NULL,3,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(535,NULL,5286,'Productos',NULL,NULL,NULL,NULL,NULL,NULL,'Productos',NULL,NULL,4,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(536,NULL,5286,'Usuarios activos',NULL,NULL,NULL,NULL,NULL,NULL,'Usuarios activos',NULL,NULL,5,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(537,NULL,5286,'Clientes',NULL,NULL,NULL,NULL,NULL,NULL,'Clientes',NULL,NULL,6,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(538,NULL,5286,'Gesti&oacute;n venta online',NULL,NULL,NULL,NULL,NULL,NULL,'Gesti&oacute;n venta online',NULL,NULL,7,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(539,NULL,5286,'Turno de venta activo',NULL,NULL,NULL,NULL,NULL,NULL,'Turno de venta activo',NULL,NULL,8,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(540,NULL,5286,'Men&uacute; digital',NULL,NULL,NULL,NULL,NULL,NULL,'Men&uacute; digital',NULL,NULL,9,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(541,NULL,5286,'P&aacute;gina web empresarial',NULL,NULL,NULL,NULL,NULL,NULL,'P&aacute;gina web empresarial',NULL,NULL,10,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(542,NULL,5286,'Ventas mensuales',NULL,NULL,NULL,NULL,NULL,NULL,'Ventas mensuales',NULL,NULL,11,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(543,NULL,5286,'Hosting y SubDominio anual sin costo',NULL,NULL,NULL,NULL,NULL,NULL,'Hosting y SubDominio anual sin costo',NULL,NULL,12,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(544,NULL,5286,'Perfiles',NULL,NULL,NULL,NULL,NULL,NULL,'Perfiles',NULL,NULL,13,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(545,NULL,5286,'Unidades de medida',NULL,NULL,NULL,NULL,NULL,NULL,'Unidades de medida',NULL,NULL,14,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(546,NULL,5286,'Kardex',NULL,NULL,NULL,NULL,NULL,NULL,'Kardex',NULL,NULL,15,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(547,NULL,5286,'Empleados',NULL,NULL,NULL,NULL,NULL,NULL,'Empleados',NULL,NULL,16,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(548,NULL,5286,'Conceptos de vale',NULL,NULL,NULL,NULL,NULL,NULL,'Conceptos de vale',NULL,NULL,17,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(549,NULL,5286,'Ajustes de inventario',NULL,NULL,NULL,NULL,NULL,NULL,'Ajustes de inventario',NULL,NULL,18,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(550,NULL,5286,'Clasificaci&oacute;n de productos',NULL,NULL,NULL,NULL,NULL,NULL,'Clasificaci&oacute;n de productos',NULL,NULL,19,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(551,NULL,5286,'&Aacute;reas de impresi&oacute;n',NULL,NULL,NULL,NULL,NULL,NULL,'&Aacute;reas de impresi&oacute;n',NULL,NULL,20,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(552,NULL,5286,'Marcas',NULL,NULL,NULL,NULL,NULL,NULL,'Marcas',NULL,NULL,21,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(553,NULL,5286,'Empresa',NULL,NULL,NULL,NULL,NULL,NULL,'Empresa',NULL,NULL,22,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(554,NULL,5286,'Cuentas por cobrar',NULL,NULL,NULL,NULL,NULL,NULL,'Cuentas por cobrar',NULL,NULL,23,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(555,NULL,5286,'Configuraci&oacute;n de la entrega a domicilio y pasar a recoger (sucursal)',NULL,NULL,NULL,NULL,NULL,NULL,'Configuraci&oacute;n de la entrega a domicilio y pasar a recoger (sucursal)',NULL,NULL,24,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(556,NULL,5286,'Cargo por transacci&oacute;n 5% por uso de plataforma Xenio',NULL,NULL,NULL,NULL,NULL,NULL,'Cargo por transacci&oacute;n 5% por uso de plataforma Xenio',NULL,NULL,25,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(557,NULL,5286,'Facturaci&oacute;n electr. (Timbres no incluidos)',NULL,NULL,NULL,NULL,NULL,NULL,'Facturaci&oacute;n electr. (Timbres no incluidos)',NULL,NULL,26,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(558,NULL,5286,'Posicionamiento en buscadores',NULL,NULL,NULL,NULL,NULL,NULL,'Posicionamiento en buscadores',NULL,NULL,25,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(559,NULL,5286,'Reporte de ventas',NULL,NULL,NULL,NULL,NULL,NULL,'Reporte de ventas',NULL,NULL,26,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(560,NULL,5286,'Monedero electr&oacute;nico',NULL,NULL,NULL,NULL,NULL,NULL,'Monedero electr&oacute;nico',NULL,NULL,27,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(561,NULL,5286,'Compras',NULL,NULL,NULL,NULL,NULL,NULL,'Compras',NULL,NULL,28,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(562,NULL,5286,'Proveedores',NULL,NULL,NULL,NULL,NULL,NULL,'Proveedores',NULL,NULL,29,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(563,NULL,5286,'Actualizaciones',NULL,NULL,NULL,NULL,NULL,NULL,'Actualizaciones',NULL,NULL,30,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(564,NULL,5286,'Cuentas por pagar',NULL,NULL,NULL,NULL,NULL,NULL,'Cuentas por pagar',NULL,NULL,31,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(565,NULL,5286,'Recepci&oacute;n de compra',NULL,NULL,NULL,NULL,NULL,NULL,'Recepci&oacute;n de compra',NULL,NULL,32,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(566,NULL,5286,'Restaurantes',NULL,NULL,NULL,NULL,NULL,NULL,'Restaurantes',NULL,NULL,1,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(567,NULL,5286,'Bares',NULL,NULL,NULL,NULL,NULL,NULL,'Bares',NULL,NULL,2,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(568,NULL,5286,'Food Truck',NULL,NULL,NULL,NULL,NULL,NULL,'Food Truck',NULL,NULL,3,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(569,NULL,5286,'Pasteler&iacute;as',NULL,NULL,NULL,NULL,NULL,NULL,'Pasteler&iacute;as',NULL,NULL,4,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(570,NULL,5286,'Papeler&iacute;as',NULL,NULL,NULL,NULL,NULL,NULL,'Papeler&iacute;as',NULL,NULL,5,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(571,NULL,5286,'Jugueter&iacute;as',NULL,NULL,NULL,NULL,NULL,NULL,'Jugueter&iacute;as',NULL,NULL,6,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(572,NULL,5286,'Consumo local',NULL,NULL,NULL,NULL,NULL,NULL,'Consumo local',NULL,NULL,7,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(573,NULL,5286,'Carnicer&iacute;as',NULL,NULL,NULL,NULL,NULL,NULL,'Carnicer&iacute;as',NULL,NULL,8,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(574,NULL,5286,'Software',NULL,NULL,NULL,NULL,NULL,NULL,'Software',NULL,NULL,9,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(575,NULL,5286,'Franquicia',NULL,NULL,NULL,NULL,NULL,NULL,'Franquicia',NULL,NULL,10,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(576,NULL,5286,'Materiales para construcci&oacute;n',NULL,NULL,NULL,NULL,NULL,NULL,'Materiales para construcci&oacute;n',NULL,NULL,11,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(577,NULL,5286,'Ferreter&iacute;as el&eacute;ctricas y electr&oacute;nicas',NULL,NULL,NULL,NULL,NULL,NULL,'Ferreter&iacute;as el&eacute;ctricas y electr&oacute;nicas',NULL,NULL,12,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(578,NULL,5286,'Abarrotes',NULL,NULL,NULL,NULL,NULL,NULL,'Abarrotes',NULL,NULL,13,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(579,NULL,5286,'Zapater&iacute;as',NULL,NULL,NULL,NULL,NULL,NULL,'Zapater&iacute;as',NULL,NULL,14,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(580,NULL,5286,'Basico','$1,500.00',NULL,NULL,NULL,NULL,NULL,'MXN Anual','$350.00 MXN Mensual','Contratar ahora',0,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(581,NULL,5286,'Estandar','$3,500.00',NULL,NULL,NULL,NULL,NULL,'MXN Anual','$350.00 MXN Mensual','Contratar ahora',1,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(582,NULL,5286,'Profesional','$5,500.00',NULL,NULL,NULL,NULL,NULL,'MXN Anual','$550.00 MXN Mensual','Contratar ahora',2,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(583,580,5286,'Sucursal',NULL,NULL,NULL,NULL,NULL,NULL,'Sucursal','1',NULL,1,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(584,580,5286,'Almac&eacute;n',NULL,NULL,NULL,NULL,NULL,NULL,'Almac&eacute;n',NULL,NULL,2,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(585,580,5286,'Usuarios activos',NULL,NULL,NULL,NULL,NULL,NULL,'Usuarios activos',NULL,NULL,3,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(586,580,5286,'Productos',NULL,NULL,NULL,NULL,NULL,NULL,'Productos','Ilimitado',NULL,4,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(587,580,5286,'Clientes',NULL,NULL,NULL,NULL,NULL,NULL,'Clientes','Ilimitado',NULL,5,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(588,580,5286,'Turno de venta activo',NULL,NULL,NULL,NULL,NULL,NULL,'Turno de venta activo','1',NULL,6,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(589,580,5286,'Ventas mensuales',NULL,NULL,NULL,NULL,NULL,NULL,'Ventas mensuales','500',NULL,7,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(590,580,5286,'Cuentas por cobrar',NULL,NULL,NULL,NULL,NULL,NULL,'Cuentas por cobrar','Ilimitado',NULL,8,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(591,580,5286,'Entrega de productos',NULL,NULL,NULL,NULL,NULL,NULL,'Entrega de productos','Ilimitado',NULL,9,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(592,580,5286,'Facturaci&oacute;n Electr. (Timbres no incluidos)',NULL,NULL,NULL,NULL,NULL,NULL,'Facturaci&oacute;n Electr. (Timbres no incluidos)','Ilimitado',NULL,10,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(593,580,5286,'Monedero electr&oacute;nico',NULL,NULL,NULL,NULL,NULL,NULL,'Monedero electr&oacute;nico','Ilimitado',NULL,11,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(594,580,5286,'Proveedores',NULL,NULL,NULL,NULL,NULL,NULL,'Proveedores','Ilimitado',NULL,12,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(595,580,5286,'Kardex',NULL,NULL,NULL,NULL,NULL,NULL,'Kardex','Ilimitado',NULL,13,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(596,580,5286,'Conceptos de vale',NULL,NULL,NULL,NULL,NULL,NULL,'Conceptos de vale','Kardex',NULL,14,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(597,580,5286,'Empleados',NULL,NULL,NULL,NULL,NULL,NULL,'Empleados','Ilimitado',NULL,15,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(598,580,5286,'Perfiles',NULL,NULL,NULL,NULL,NULL,NULL,'Perfiles','3',NULL,16,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(599,580,5286,'Turno de venta activo',NULL,NULL,NULL,NULL,NULL,NULL,'Turno de venta activo','1',NULL,17,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(600,580,5286,'Ajustes de inventario',NULL,NULL,NULL,NULL,NULL,NULL,'Ajustes de inventario','Ilimitado',NULL,18,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(601,580,5286,'Unidades de medida',NULL,NULL,NULL,NULL,NULL,NULL,'Unidades de medida','Ilimitado',NULL,19,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(602,580,5286,'Marcas',NULL,NULL,NULL,NULL,NULL,NULL,'Marcas','Ilimitado',NULL,20,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(603,580,5286,'Clasificaci&oacute;n de Productos',NULL,NULL,NULL,NULL,NULL,NULL,'Clasificaci&oacute;n de Productos','Ilimitado',NULL,21,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(604,580,5286,'&Aacute;reas de impresi&oacute;n',NULL,NULL,NULL,NULL,NULL,NULL,'&Aacute;reas de impresi&oacute;n','1',NULL,22,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(605,580,5286,'Caja mensual',NULL,NULL,NULL,NULL,NULL,NULL,'Caja mensual','1',NULL,23,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(606,581,5286,'Sucursal',NULL,NULL,NULL,NULL,NULL,NULL,'Sucursal','1',NULL,1,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(607,581,5286,'Almac&eacute;n',NULL,NULL,NULL,NULL,NULL,NULL,'Almac&eacute;n','1',NULL,2,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(608,581,5286,'Usuarios activos',NULL,NULL,NULL,NULL,NULL,NULL,'Usuarios activos','3',NULL,3,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(609,581,5286,'Productos',NULL,NULL,NULL,NULL,NULL,NULL,'Productos','Ilimitado',NULL,4,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(610,581,5286,'Clientes',NULL,NULL,NULL,NULL,NULL,NULL,'Clientes','Ilimitado',NULL,5,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(611,581,5286,'Turno de venta activo',NULL,NULL,NULL,NULL,NULL,NULL,'Turno de venta activo','1',NULL,6,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(612,581,5286,'Ventas mensuales',NULL,NULL,NULL,NULL,NULL,NULL,'Ventas mensuales','2000',NULL,7,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(613,581,5286,'Cuentas por cobrar',NULL,NULL,NULL,NULL,NULL,NULL,'Cuentas por cobrar','Ilimitado',NULL,8,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(614,581,5286,'Entrega de productos',NULL,NULL,NULL,NULL,NULL,NULL,'Entrega de productos','Ilimitado',NULL,9,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(615,581,5286,'Facturaci&oacute;n electr. (Timbres no incluidos)',NULL,NULL,NULL,NULL,NULL,NULL,'Facturaci&oacute;n electr. (Timbres no incluidos)','Ilimitado',NULL,10,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(616,581,5286,'Monedero electr&oacute;nico',NULL,NULL,NULL,NULL,NULL,NULL,'Monedero electr&oacute;nico','Ilimitado',NULL,11,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(617,581,5286,'Proveedores',NULL,NULL,NULL,NULL,NULL,NULL,'Proveedores','Ilimitado',NULL,12,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(618,581,5286,'Conceptos de vale',NULL,NULL,NULL,NULL,NULL,NULL,'Conceptos de vale','Ilimitado',NULL,13,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(619,581,5286,'Empleados',NULL,NULL,NULL,NULL,NULL,NULL,'Empleados','Ilimitado',NULL,14,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(620,581,5286,'Perfiles',NULL,NULL,NULL,NULL,NULL,NULL,'Perfiles','3',NULL,15,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(621,581,5286,'Ajuste de inventario',NULL,NULL,NULL,NULL,NULL,NULL,'Ajuste de inventario','Ilimitado',NULL,16,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(622,581,5286,'Unidades de medida',NULL,NULL,NULL,NULL,NULL,NULL,'Unidades de medida','Ilimitado',NULL,17,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(623,581,5286,'Marcas',NULL,NULL,NULL,NULL,NULL,NULL,'Marcas','Ilimitado',NULL,18,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(624,581,5286,'Clasificaci&oacute;n de productos',NULL,NULL,NULL,NULL,NULL,NULL,'Clasificaci&oacute;n de productos','Ilimitado',NULL,19,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(625,581,5286,'&Aacute;reas de impresion',NULL,NULL,NULL,NULL,NULL,NULL,'&Aacute;reas de impresion','1',NULL,20,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(626,582,5286,'Sucursal',NULL,NULL,NULL,NULL,NULL,NULL,'Sucursal','1',NULL,1,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(627,582,5286,'Almac&eacute;n',NULL,NULL,NULL,NULL,NULL,NULL,'Almac&eacute;n','1',NULL,2,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(628,582,5286,'Usuarios activos',NULL,NULL,NULL,NULL,NULL,NULL,'Usuarios activos','5',NULL,3,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(629,582,5286,'Productos',NULL,NULL,NULL,NULL,NULL,NULL,'Productos','Ilimitado',NULL,4,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(630,582,5286,'Clientes',NULL,NULL,NULL,NULL,NULL,NULL,'Clientes','Ilimitado',NULL,5,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(631,582,5286,'Turno de venta activo',NULL,NULL,NULL,NULL,NULL,NULL,'Turno de venta activo','1',NULL,6,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(632,582,5286,'Ventas mensuales',NULL,NULL,NULL,NULL,NULL,NULL,'Ventas mensuales','3000',NULL,7,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(633,582,5286,'Cuentas por cobrar',NULL,NULL,NULL,NULL,NULL,NULL,'Cuentas por cobrar','Ilimitado',NULL,8,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(634,582,5286,'Entrega de productos',NULL,NULL,NULL,NULL,NULL,NULL,'Entrega de productos','Ilimitado',NULL,9,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(635,582,5286,'Facturaci&oacute;n electr. (TImbres no incluidos)',NULL,NULL,NULL,NULL,NULL,NULL,'Facturaci&oacute;n electr. (TImbres no incluidos)','Ilimitado',NULL,10,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(636,582,5286,'Monedero electr&oacute;nico',NULL,NULL,NULL,NULL,NULL,NULL,'Monedero electr&oacute;nico','Ilimitado',NULL,11,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(637,582,5286,'Proveedores',NULL,NULL,NULL,NULL,NULL,NULL,'Proveedores','Ilimitado',NULL,12,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(638,582,5286,'Compras',NULL,NULL,NULL,NULL,NULL,NULL,'Compras','500',NULL,13,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(639,582,5286,' 	Cuentas por pagar',NULL,NULL,NULL,NULL,NULL,NULL,' 	Cuentas por pagar','Ilimitado',NULL,14,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(640,582,5286,'Recepci&oacute;n de compra',NULL,NULL,NULL,NULL,NULL,NULL,'Recepci&oacute;n de compra','Ilimitado',NULL,15,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(641,582,5286,'Caja mensual',NULL,NULL,NULL,NULL,NULL,NULL,'Caja mensual','1',NULL,16,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(642,582,5286,'Empresa',NULL,NULL,NULL,NULL,NULL,NULL,'Empresa','1',NULL,17,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(643,582,5286,'Perfiles',NULL,NULL,NULL,NULL,NULL,NULL,'Perfiles','5',NULL,18,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(644,582,5286,'Empleados',NULL,NULL,NULL,NULL,NULL,NULL,'Empleados','Ilimitado',NULL,19,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(645,582,5286,'Unidades de medida',NULL,NULL,NULL,NULL,NULL,NULL,'Unidades de medida','Ilimitado',NULL,20,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(646,582,5286,'Marcas',NULL,NULL,NULL,NULL,NULL,NULL,'Marcas','Ilimitado',NULL,21,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(647,582,5286,' Ajustes de inventario ',NULL,NULL,NULL,NULL,NULL,NULL,' Ajustes de inventario ','Ilimitado',NULL,22,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(648,582,5286,' Clasificaci&oacute;n de productos ',NULL,NULL,NULL,NULL,NULL,NULL,' Clasificaci&oacute;n de productos ','Ilimitado',NULL,23,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(649,582,5286,'Kardex',NULL,NULL,NULL,NULL,NULL,NULL,'Kardex','Ilimitado',NULL,24,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(650,582,5286,' &Aacute;reas de impresi&oacute;n ',NULL,NULL,NULL,NULL,NULL,NULL,' &Aacute;reas de impresi&oacute;n ','3',NULL,25,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(651,582,5286,' Conceptos de vale ',NULL,NULL,NULL,NULL,NULL,NULL,' Conceptos de vale ','Ilimitado',NULL,26,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(652,NULL,5286,'Contacto',NULL,NULL,NULL,NULL,NULL,NULL,'Contacto',NULL,NULL,0,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(653,NULL,5286,'Paquete','Cantidad',NULL,NULL,NULL,NULL,NULL,'P. Unitario*','Importe',NULL,0,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(654,NULL,5286,'Paquete 1','100',NULL,NULL,NULL,NULL,NULL,'$2.50','$250.00',NULL,1,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(655,NULL,5286,'Paquete 2','300',NULL,NULL,NULL,NULL,NULL,'$2.50','$660.00',NULL,2,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(656,NULL,5286,'Paquete 3','500',NULL,NULL,NULL,NULL,NULL,'$2.00','$1,000.00',NULL,3,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(657,NULL,5286,'Paquete 4','1,000',NULL,NULL,NULL,NULL,NULL,'$1.80','$1,800.00',NULL,4,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(658,NULL,5286,'Paquete 5','5,000',NULL,NULL,NULL,NULL,NULL,'$1.00','$5,000.00',NULL,5,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(659,NULL,5286,'Paquete 6','10,000',NULL,NULL,NULL,NULL,NULL,'$0.80','$8,000.00',NULL,6,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(660,NULL,5287,'Men&uacute; digital','rapido',NULL,NULL,NULL,NULL,NULL,'y facil',NULL,NULL,0,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(661,NULL,5287,'C&oacute;digo QR &uacute;nico y exclusivo para tu local',NULL,NULL,NULL,NULL,NULL,NULL,'C&oacute;digo QR &uacute;nico y exclusivo para tu local',NULL,NULL,1,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(662,NULL,5287,'Sucursal',NULL,NULL,NULL,NULL,NULL,NULL,'Sucursal',NULL,NULL,2,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(663,NULL,5287,'Almac&eacute;n',NULL,NULL,NULL,NULL,NULL,NULL,'Almac&eacute;n',NULL,NULL,3,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(664,NULL,5287,'Productos',NULL,NULL,NULL,NULL,NULL,NULL,'Productos',NULL,NULL,4,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(665,NULL,5287,'Usuarios activos',NULL,NULL,NULL,NULL,NULL,NULL,'Usuarios activos',NULL,NULL,5,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(666,NULL,5287,'Clientes',NULL,NULL,NULL,NULL,NULL,NULL,'Clientes',NULL,NULL,6,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(667,NULL,5287,' Gesti&oacute;n venta online',NULL,NULL,NULL,NULL,NULL,NULL,'\r\nGesti&oacute;n venta online',NULL,NULL,7,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(668,NULL,5287,' Turno de venta activo',NULL,NULL,NULL,NULL,NULL,NULL,'Turno de venta activo\r\n',NULL,NULL,8,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(669,NULL,5287,' Men&uacute; digital',NULL,NULL,NULL,NULL,NULL,NULL,'Men&uacute; digital',NULL,NULL,9,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(670,NULL,5287,' P&aacute;gina web empresarial',NULL,NULL,NULL,NULL,NULL,NULL,'\r\nP&aacute;gina web empresarial',NULL,NULL,10,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(671,NULL,5287,' Ventas mensuales',NULL,NULL,NULL,NULL,NULL,NULL,'Ventas mensuales',NULL,NULL,11,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(672,NULL,5287,' Hosting y SubDominio anual sin costo',NULL,NULL,NULL,NULL,NULL,NULL,'Hosting y SubDominio anual sin costo',NULL,NULL,12,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(673,NULL,5287,'Perfiles',NULL,NULL,NULL,NULL,NULL,NULL,'Perfiles',NULL,NULL,13,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(674,NULL,5287,'Unidades de medida',NULL,NULL,NULL,NULL,NULL,NULL,'Unidades de medida',NULL,NULL,14,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(675,NULL,5287,'Kardex',NULL,NULL,NULL,NULL,NULL,NULL,'Kardex',NULL,NULL,15,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(676,NULL,5287,'Empleados',NULL,NULL,NULL,NULL,NULL,NULL,'Empleados',NULL,NULL,16,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(677,NULL,5287,'Conceptos de vale',NULL,NULL,NULL,NULL,NULL,NULL,'Conceptos de vale',NULL,NULL,17,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(678,NULL,5287,'Ajustes de inventario',NULL,NULL,NULL,NULL,NULL,NULL,'Ajustes de inventario',NULL,NULL,18,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(679,NULL,5287,'Clasificaci&oacute;n de productos',NULL,NULL,NULL,NULL,NULL,NULL,'Clasificaci&oacute;n de productos',NULL,NULL,19,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(680,NULL,5287,'&Aacute;reas de impresi&oacute;n',NULL,NULL,NULL,NULL,NULL,NULL,'&Aacute;reas de impresi&oacute;n',NULL,NULL,20,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(681,NULL,5287,'Marcas',NULL,NULL,NULL,NULL,NULL,NULL,'Marcas',NULL,NULL,21,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(682,NULL,5287,'Empresa',NULL,NULL,NULL,NULL,NULL,NULL,'Empresa',NULL,NULL,22,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(683,NULL,5287,'Cuentas por cobrar',NULL,NULL,NULL,NULL,NULL,NULL,'Cuentas por cobrar',NULL,NULL,23,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(684,NULL,5287,'Configuraci&oacute;n de la entrega a domicilio y pasar a recoger (sucursal)',NULL,NULL,NULL,NULL,NULL,NULL,'Configuraci&oacute;n de la entrega a domicilio y pasar a recoger (sucursal)',NULL,NULL,24,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(685,NULL,5287,'Cargo por transacci&oacute;n 5% por uso de plataforma Xenio',NULL,NULL,NULL,NULL,NULL,NULL,'Cargo por transacci&oacute;n 5% por uso de plataforma Xenio',NULL,NULL,25,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(686,NULL,5287,'Facturaci&oacute;n electr. (Timbres no incluidos)',NULL,NULL,NULL,NULL,NULL,NULL,'Facturaci&oacute;n electr. (Timbres no incluidos)',NULL,NULL,26,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(687,NULL,5287,'Posicionamiento en buscadores',NULL,NULL,NULL,NULL,NULL,NULL,'Posicionamiento en buscadores',NULL,NULL,27,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(688,NULL,5287,'Reporte de ventas',NULL,NULL,NULL,NULL,NULL,NULL,'Reporte de ventas',NULL,NULL,28,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(689,NULL,5287,'Monedero electr&oacute;nico',NULL,NULL,NULL,NULL,NULL,NULL,'Monedero electr&oacute;nico',NULL,NULL,29,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(690,NULL,5287,'Compras',NULL,NULL,NULL,NULL,NULL,NULL,'Compras',NULL,NULL,30,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(691,NULL,5287,'Proveedores',NULL,NULL,NULL,NULL,NULL,NULL,'Proveedores',NULL,NULL,31,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(692,NULL,5287,'Actualizaciones',NULL,NULL,NULL,NULL,NULL,NULL,'Actualizaciones',NULL,NULL,32,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(693,NULL,5287,'Cuentas por pagar ',NULL,NULL,NULL,NULL,NULL,NULL,'Cuentas por pagar ',NULL,NULL,33,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(694,NULL,5287,'Recepci&oacute;n de compra',NULL,NULL,NULL,NULL,NULL,NULL,'Recepci&oacute;n de compra',NULL,NULL,34,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(695,NULL,5287,'Restaurantes',NULL,NULL,NULL,NULL,NULL,NULL,'Restaurantes',NULL,NULL,1,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(696,NULL,5287,'Bares',NULL,NULL,NULL,NULL,NULL,NULL,'Bares',NULL,NULL,2,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(697,NULL,5287,'Food Truck',NULL,NULL,NULL,NULL,NULL,NULL,'Food Truck',NULL,NULL,3,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(698,NULL,5287,'Pasteler&iacute;as',NULL,NULL,NULL,NULL,NULL,NULL,'Pasteler&iacute;as',NULL,NULL,4,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(699,NULL,5287,'Papeler&iacute;as',NULL,NULL,NULL,NULL,NULL,NULL,'Papeler&iacute;as',NULL,NULL,5,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(700,NULL,5287,'Jugueter&iacute;as',NULL,NULL,NULL,NULL,NULL,NULL,'Jugueter&iacute;as',NULL,NULL,6,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(701,NULL,5287,'Consumo local',NULL,NULL,NULL,NULL,NULL,NULL,'Consumo local',NULL,NULL,7,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(702,NULL,5287,'Carnicer&iacute;as',NULL,NULL,NULL,NULL,NULL,NULL,'Carnicer&iacute;as',NULL,NULL,8,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(703,NULL,5287,'Software',NULL,NULL,NULL,NULL,NULL,NULL,'Software',NULL,NULL,9,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(704,NULL,5287,'Franquicia',NULL,NULL,NULL,NULL,NULL,NULL,'Franquicia',NULL,NULL,10,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(705,NULL,5287,'Materiales para construcci&oacute;n',NULL,NULL,NULL,NULL,NULL,NULL,'Materiales para construcci&oacute;n',NULL,NULL,11,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(706,NULL,5287,'Ferreter&iacute;as el&eacute;ctricas y electr&oacute;nicas',NULL,NULL,NULL,NULL,NULL,NULL,'Ferreter&iacute;as el&eacute;ctricas y electr&oacute;nicas',NULL,NULL,12,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(707,NULL,5287,'Abarrotes',NULL,NULL,NULL,NULL,NULL,NULL,'Abarrotes',NULL,NULL,13,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(708,NULL,5287,'Zapater&iacute;as',NULL,NULL,NULL,NULL,NULL,NULL,'Zapater&iacute;as',NULL,NULL,14,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(709,NULL,5287,'Basico','$1,500.00',NULL,NULL,NULL,NULL,NULL,'MXN Anual','$150.00 MXN Mensual','Contratar ahora',0,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(710,NULL,5287,'Estandar','$3,500.00',NULL,NULL,NULL,NULL,NULL,'MXN Anual','$350.00 MXN Mensual','Contratar ahora',1,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(711,NULL,5287,'Profesional','$5,500.00',NULL,NULL,NULL,NULL,NULL,'MXN Anual','$550.00 MXN Mensual','Contratar ahora',2,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(712,709,5287,'Sucursal',NULL,NULL,NULL,NULL,NULL,NULL,'Sucursal','1',NULL,1,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(713,709,5287,'Almac&eacute;n',NULL,NULL,NULL,NULL,NULL,NULL,'Almac&eacute;n','1',NULL,2,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(714,709,5287,' Usuarios activos',NULL,NULL,NULL,NULL,NULL,NULL,' Usuarios activos','1',NULL,3,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(715,709,5287,'Productos',NULL,NULL,NULL,NULL,NULL,NULL,'Productos','Ilimitado',NULL,4,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(716,709,5287,'Clientes',NULL,NULL,NULL,NULL,NULL,NULL,'Clientes','Ilimitado',NULL,5,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(717,709,5287,' Turno de venta activo',NULL,NULL,NULL,NULL,NULL,NULL,' Turno de venta activo','1',NULL,6,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(718,709,5287,' Ventas mensuales',NULL,NULL,NULL,NULL,NULL,NULL,' Ventas mensuales','500','500',7,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(719,709,5287,' Cuentas por cobrar',NULL,NULL,NULL,NULL,NULL,NULL,' Cuentas por cobrar','Ilimitado',NULL,8,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(720,709,5287,' Entrega de productos',NULL,NULL,NULL,NULL,NULL,NULL,' Entrega de productos','Ilimitado',NULL,9,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(721,709,5287,' Facturaci&oacute;n Electr. (Timbres no incluidos)',NULL,NULL,NULL,NULL,NULL,NULL,' Facturaci&oacute;n Electr. (Timbres no incluidos)','Ilimitado',NULL,10,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(722,709,5287,' Monedero electr&oacute;nico',NULL,NULL,NULL,NULL,NULL,NULL,' Monedero electr&oacute;nico','Ilimitado',NULL,11,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(723,709,5287,'Proveedores',NULL,NULL,NULL,NULL,NULL,NULL,'Proveedores','Ilimitado',NULL,12,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(724,709,5287,'Kardex',NULL,NULL,NULL,NULL,NULL,NULL,'Kardex','Ilimitado',NULL,13,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(725,709,5287,' Conceptos de vale ',NULL,NULL,NULL,NULL,NULL,NULL,' Conceptos de vale ','Ilimitado',NULL,14,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(726,709,5287,'Empleados',NULL,NULL,NULL,NULL,NULL,NULL,'Empleados','Ilimitado',NULL,15,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(727,709,5287,' Perfiles ',NULL,NULL,NULL,NULL,NULL,NULL,' Perfiles ','3',NULL,16,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(729,709,5287,' Ajustes de inventario',NULL,NULL,NULL,NULL,NULL,NULL,' Ajustes de inventario','Ilimitado',NULL,18,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(730,709,5287,' Unidades de medida',NULL,NULL,NULL,NULL,NULL,NULL,' Unidades de medida','Ilimitado',NULL,19,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(731,709,5287,'Marcas',NULL,NULL,NULL,NULL,NULL,NULL,'Marcas','Ilimitado',NULL,20,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(732,709,5287,' Clasificaci&oacute;n de Productos ',NULL,NULL,NULL,NULL,NULL,NULL,' Clasificaci&oacute;n de Productos','Ilimitado',NULL,21,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(733,709,5287,' &Aacute;reas de impresi&oacute;n ',NULL,NULL,NULL,NULL,NULL,NULL,' &Aacute;reas de impresi&oacute;n ','1',NULL,22,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(734,709,5287,' Caja mensual ',NULL,NULL,NULL,NULL,NULL,NULL,' Caja mensual ','1',NULL,23,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(735,710,5287,'Sucursal',NULL,NULL,NULL,NULL,NULL,NULL,'Sucursal','1',NULL,1,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(736,710,5287,'Almac&eacute;n',NULL,NULL,NULL,NULL,NULL,NULL,'Almac&eacute;n','1',NULL,2,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(737,710,5287,' Usuarios activos ',NULL,NULL,NULL,NULL,NULL,NULL,' Usuarios activos ','3',NULL,3,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(738,710,5287,'Productos',NULL,NULL,NULL,NULL,NULL,NULL,'Productos','Ilimitado',NULL,4,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(739,710,5287,'Clientes',NULL,NULL,NULL,NULL,NULL,NULL,'Clientes','Ilimitado',NULL,5,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(740,710,5287,' Turno de venta activo ',NULL,NULL,NULL,NULL,NULL,NULL,' Turno de venta activo ','1',NULL,6,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(741,710,5287,' Ventas mensuales ',NULL,NULL,NULL,NULL,NULL,NULL,' Ventas mensuales ','2000',NULL,7,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(742,710,5287,' Cuentas por cobrar ',NULL,NULL,NULL,NULL,NULL,NULL,' Cuentas por cobrar ','Ilimitado',NULL,8,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(743,710,5287,' Entrega de productos ',NULL,NULL,NULL,NULL,NULL,NULL,' Entrega de productos ','Ilimitado',NULL,9,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(744,710,5287,' Facturaci&oacute;n electr. (Timbres no incluidos) ',NULL,NULL,NULL,NULL,NULL,NULL,' Facturaci&oacute;n electr. (Timbres no incluidos) ','Ilimitado',NULL,10,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(745,710,5287,' Monedero electr&oacute;nico ',NULL,NULL,NULL,NULL,NULL,NULL,' Monedero electr&oacute;nico ','Ilimitado',NULL,11,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(746,710,5287,'Proveedores',NULL,NULL,NULL,NULL,NULL,NULL,'Proveedores','Ilimitado',NULL,12,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(747,710,5287,' Conceptos de vale ',NULL,NULL,NULL,NULL,NULL,NULL,' Conceptos de vale ','Ilimitado',NULL,13,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(748,710,5287,'Empleados',NULL,NULL,NULL,NULL,NULL,NULL,'Empleados','Ilimitado',NULL,14,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(749,710,5287,'Perfiles',NULL,NULL,NULL,NULL,NULL,NULL,'Perfiles','3',NULL,15,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(750,710,5287,' Ajuste de inventario ',NULL,NULL,NULL,NULL,NULL,NULL,' Ajuste de inventario ','Ilimitado',NULL,16,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(751,710,5287,' Unidades de medida ',NULL,NULL,NULL,NULL,NULL,NULL,' Unidades de medida ','Ilimitado',NULL,17,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(752,710,5287,'Marcas',NULL,NULL,NULL,NULL,NULL,NULL,'Marcas','Ilimitado',NULL,18,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(753,710,5287,' Clasificaci&oacute;n de productos ',NULL,NULL,NULL,NULL,NULL,NULL,' Clasificaci&oacute;n de productos ','Ilimitado',NULL,19,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(754,710,5287,' &Aacute;reas de impresion ',NULL,NULL,NULL,NULL,NULL,NULL,' &Aacute;reas de impresion ','1',NULL,20,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(755,711,5287,'Sucursal',NULL,NULL,NULL,NULL,NULL,NULL,'Sucursal','1',NULL,1,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(756,711,5287,'Almac&eacute;n',NULL,NULL,NULL,NULL,NULL,NULL,'Almac&eacute;n','1',NULL,2,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(757,711,5287,' Usuarios activos ',NULL,NULL,NULL,NULL,NULL,NULL,' Usuarios activos ','5',NULL,3,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(758,711,5287,'Productos',NULL,NULL,NULL,NULL,NULL,NULL,'Productos','Ilimitado',NULL,4,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(759,711,5287,'Clientes',NULL,NULL,NULL,NULL,NULL,NULL,'Clientes','Ilimitado',NULL,5,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(760,711,5287,' Turno de venta activo ',NULL,NULL,NULL,NULL,NULL,NULL,' Turno de venta activo ','1',NULL,6,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(761,711,5287,' Ventas mensuales ',NULL,NULL,NULL,NULL,NULL,NULL,' Ventas mensuales ','3000',NULL,7,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(762,711,5287,' Cuentas por cobrar ',NULL,NULL,NULL,NULL,NULL,NULL,' Cuentas por cobrar ','Ilimitado',NULL,8,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(763,711,5287,' Entrega de productos ',NULL,NULL,NULL,NULL,NULL,NULL,' Entrega de productos ','Ilimitado',NULL,9,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(764,711,5287,' Facturaci&oacute;n electr. (TImbres no incluidos) ',NULL,NULL,NULL,NULL,NULL,NULL,' Facturaci&oacute;n electr. (TImbres no incluidos) ','Ilimitado',NULL,10,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(765,711,5287,' Monedero electr&oacute;nico ',NULL,NULL,NULL,NULL,NULL,NULL,' Monedero electr&oacute;nico ','Ilimitado',NULL,11,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(766,711,5287,' Proveedores ',NULL,NULL,NULL,NULL,NULL,NULL,' Proveedores ','Ilimitado',NULL,12,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(767,711,5287,'Compras',NULL,NULL,NULL,NULL,NULL,NULL,'Compras','500',NULL,13,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(768,711,5287,' Cuentas por pagar ',NULL,NULL,NULL,NULL,NULL,NULL,' Cuentas por pagar ','Ilimitado',NULL,14,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(769,711,5287,' Recepci&oacute;n de compra ',NULL,NULL,NULL,NULL,NULL,NULL,' Recepci&oacute;n de compra ','Ilimitado',NULL,15,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(770,711,5287,' Caja mensual ',NULL,NULL,NULL,NULL,NULL,NULL,' Caja mensual ','1',NULL,16,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(771,711,5287,'Empresa',NULL,NULL,NULL,NULL,NULL,NULL,'Empresa','1',NULL,17,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(772,711,5287,'Perfiles',NULL,NULL,NULL,NULL,NULL,NULL,'Perfiles','5',NULL,18,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(773,711,5287,'Empleados',NULL,NULL,NULL,NULL,NULL,NULL,'Empleados','Ilimitado',NULL,19,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(774,711,5287,' Unidades de medida ',NULL,NULL,NULL,NULL,NULL,NULL,' Unidades de medida ','Ilimitado',NULL,20,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(775,711,5287,'Marcas',NULL,NULL,NULL,NULL,NULL,NULL,'Marcas','Ilimitado',NULL,21,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(776,711,5287,' Ajustes de inventario ',NULL,NULL,NULL,NULL,NULL,NULL,' Ajustes de inventario ','Ilimitado',NULL,22,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(777,711,5287,' Clasificaci&oacute;n de productos ',NULL,NULL,NULL,NULL,NULL,NULL,' Clasificaci&oacute;n de productos ','Ilimitado',NULL,23,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(778,711,5287,'Kardex',NULL,NULL,NULL,NULL,NULL,NULL,'Kardex','Ilimitado',NULL,24,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(779,711,5287,' &Aacute;reas de impresi&oacute;n ',NULL,NULL,NULL,NULL,NULL,NULL,' &Aacute;reas de impresi&oacute;n ','3',NULL,25,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(780,711,5287,' Conceptos de vale ',NULL,NULL,NULL,NULL,NULL,NULL,' Conceptos de vale ',' Ilimitado',NULL,26,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(781,NULL,5287,'Contacto',NULL,NULL,NULL,NULL,NULL,NULL,'Contacto',NULL,NULL,0,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(782,NULL,5288,'Tienda en',NULL,NULL,NULL,NULL,1,NULL,' linea ',NULL,NULL,0,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(783,NULL,5288,' C&oacute;digo QR &uacute;nico y exclusivo para tu local',NULL,NULL,NULL,NULL,NULL,NULL,'C&oacute;digo QR &uacute;nico y exclusivo para tu local',NULL,NULL,1,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(784,NULL,5288,'Sucursal',NULL,NULL,NULL,NULL,NULL,NULL,'Sucursal',NULL,NULL,2,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(785,NULL,5288,'Almac&eacute;n',NULL,NULL,NULL,NULL,NULL,NULL,'Almac&eacute;n',NULL,NULL,3,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(786,NULL,5288,' Productos',NULL,NULL,NULL,NULL,NULL,NULL,'\r\nProductos\r\n',NULL,NULL,4,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(787,NULL,5288,' Usuarios activos',NULL,NULL,NULL,NULL,NULL,NULL,'Usuarios activos',NULL,NULL,5,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(788,NULL,5288,'Clientes',NULL,NULL,NULL,NULL,NULL,NULL,'Clientes',NULL,NULL,6,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(789,NULL,5288,' Gesti&oacute;n venta online',NULL,NULL,NULL,NULL,NULL,NULL,'Gesti&oacute;n venta online',NULL,NULL,7,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(790,NULL,5288,' Turno de venta activo',NULL,NULL,NULL,NULL,NULL,NULL,'Turno de venta activo',NULL,NULL,8,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(791,NULL,5288,' Men&uacute; digital',NULL,NULL,NULL,NULL,NULL,NULL,'Men&uacute; digital',NULL,NULL,9,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(792,NULL,5288,' P&aacute;gina web empresarial',NULL,NULL,NULL,NULL,NULL,NULL,'P&aacute;gina web empresarial',NULL,NULL,10,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(793,NULL,5288,' Ventas mensuales',NULL,NULL,NULL,NULL,NULL,NULL,'Ventas mensuales',NULL,NULL,11,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(794,NULL,5288,' Hosting y SubDominio anual sin costo',NULL,NULL,NULL,NULL,NULL,NULL,'Hosting y SubDominio anual sin costo',NULL,NULL,12,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(795,NULL,5288,'Perfiles',NULL,NULL,NULL,NULL,NULL,NULL,'Perfiles',NULL,NULL,13,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(796,NULL,5288,'Unidades de medida',NULL,NULL,NULL,NULL,NULL,NULL,'Unidades de medida',NULL,NULL,14,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(797,NULL,5288,'Kardex',NULL,NULL,NULL,NULL,NULL,NULL,'Kardex',NULL,NULL,15,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(798,NULL,5288,'Empleados',NULL,NULL,NULL,NULL,NULL,NULL,'Empleados',NULL,NULL,16,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(799,NULL,5288,'Conceptos de vale',NULL,NULL,NULL,NULL,NULL,NULL,'Conceptos de vale',NULL,NULL,17,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(800,NULL,5288,'Ajustes de inventario',NULL,NULL,NULL,NULL,NULL,NULL,'Ajustes de inventario',NULL,NULL,18,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(801,NULL,5288,'Clasificaci&oacute;n de productos',NULL,NULL,NULL,NULL,NULL,NULL,'Clasificaci&oacute;n de productos',NULL,NULL,19,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(802,NULL,5288,'&Aacute;reas de impresi&oacute;n',NULL,NULL,NULL,NULL,NULL,NULL,'&Aacute;reas de impresi&oacute;n',NULL,NULL,20,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(803,NULL,5288,'Marcas',NULL,NULL,NULL,NULL,NULL,NULL,'Marcas',NULL,NULL,21,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(804,NULL,5288,'Empresa',NULL,NULL,NULL,NULL,NULL,NULL,'Empresa',NULL,NULL,22,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(805,NULL,5288,'Cuentas por cobrar',NULL,NULL,NULL,NULL,NULL,NULL,'Cuentas por cobrar',NULL,NULL,23,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(806,NULL,5288,'Configuraci&oacute;n de la entrega a domicilio y pasar a recoger (sucursal)',NULL,NULL,NULL,NULL,NULL,NULL,'Configuraci&oacute;n de la entrega a domicilio y pasar a recoger (sucursal)',NULL,NULL,24,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(807,NULL,5288,'Cargo por transacci&oacute;n 5% por uso de plataforma Xenio',NULL,NULL,NULL,NULL,NULL,NULL,'Cargo por transacci&oacute;n 5% por uso de plataforma Xenio',NULL,NULL,25,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(808,NULL,5288,'Facturaci&oacute;n electr. (Timbres no incluidos)',NULL,NULL,NULL,NULL,NULL,NULL,'Facturaci&oacute;n electr. (Timbres no incluidos)',NULL,NULL,26,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(809,NULL,5288,'Posicionamiento en buscadores',NULL,NULL,NULL,NULL,NULL,NULL,'Posicionamiento en buscadores',NULL,NULL,27,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(810,NULL,5288,'Reporte de ventas',NULL,NULL,NULL,NULL,NULL,NULL,'Reporte de ventas',NULL,NULL,28,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(811,NULL,5288,'Monedero electr&oacute;nico',NULL,NULL,NULL,NULL,NULL,NULL,'Monedero electr&oacute;nico',NULL,NULL,29,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(812,NULL,5288,'Compras',NULL,NULL,NULL,NULL,NULL,NULL,'Compras',NULL,NULL,30,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(813,NULL,5288,'Proveedores',NULL,NULL,NULL,NULL,NULL,NULL,'Proveedores',NULL,NULL,31,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(814,NULL,5288,'Actualizaciones',NULL,NULL,NULL,NULL,NULL,NULL,'Actualizaciones',NULL,NULL,32,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(815,NULL,5288,'Cuentas por pagar ',NULL,NULL,NULL,NULL,NULL,NULL,'Cuentas por pagar ',NULL,NULL,33,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(816,NULL,5288,'Recepci&oacute;n de compra',NULL,NULL,NULL,NULL,NULL,NULL,'Recepci&oacute;n de compra',NULL,NULL,34,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(817,NULL,5288,'Restaurantes',NULL,NULL,NULL,NULL,NULL,NULL,'Restaurantes',NULL,NULL,1,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(818,NULL,5288,'Bares',NULL,NULL,NULL,NULL,NULL,NULL,'Bares',NULL,NULL,2,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(819,NULL,5288,'Food Truck',NULL,NULL,NULL,NULL,NULL,NULL,'Food Truck',NULL,NULL,3,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(820,NULL,5288,'Pasteler&iacute;as',NULL,NULL,NULL,NULL,NULL,NULL,'Pasteler&iacute;as',NULL,NULL,4,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(821,NULL,5288,'Papeler&iacute;as',NULL,NULL,NULL,NULL,NULL,NULL,'Papeler&iacute;as',NULL,NULL,5,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(822,NULL,5288,'Jugueter&iacute;as',NULL,NULL,NULL,NULL,NULL,NULL,'Jugueter&iacute;as',NULL,NULL,6,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(823,NULL,5288,'Consumo local',NULL,NULL,NULL,NULL,NULL,NULL,'Consumo local',NULL,NULL,7,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(824,NULL,5288,'Carnicer&iacute;as',NULL,NULL,NULL,NULL,NULL,NULL,'Carnicer&iacute;as',NULL,NULL,8,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(825,NULL,5288,'Software',NULL,NULL,NULL,NULL,NULL,NULL,'Software',NULL,NULL,9,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(826,NULL,5288,'Franquicia',NULL,NULL,NULL,NULL,NULL,NULL,'Franquicia',NULL,NULL,10,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(827,NULL,5288,'Materiales para construcci&oacute;n',NULL,NULL,NULL,NULL,NULL,NULL,'Materiales para construcci&oacute;n',NULL,NULL,11,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(828,NULL,5288,'Ferreter&iacute;as el&eacute;ctricas y electr&oacute;nicas',NULL,NULL,NULL,NULL,NULL,NULL,'Ferreter&iacute;as el&eacute;ctricas y electr&oacute;nicas',NULL,NULL,12,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(829,NULL,5288,'Abarrotes',NULL,NULL,NULL,NULL,NULL,NULL,'Abarrotes',NULL,NULL,13,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(830,NULL,5288,'Zapater&iacute;as',NULL,NULL,NULL,NULL,NULL,NULL,'Zapater&iacute;as',NULL,NULL,14,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(831,NULL,5288,'Basico',' $1,500.00',NULL,NULL,NULL,NULL,NULL,'MXN Anual',' $150.00 MXN Mensual','Contratar ahora',0,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(832,NULL,5288,'Estandar','$3,500.00 ',NULL,NULL,NULL,NULL,NULL,'MXN Anual',' $350.00 MXN Mensual','Contrarar ahora',1,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(833,NULL,5288,'Profesional','$5,500.00',NULL,NULL,NULL,NULL,NULL,'MXN Anual',' $550.00 MXN Mensual','Contratar ahora',2,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(834,831,5288,'Sucursal',NULL,NULL,NULL,NULL,NULL,NULL,'Sucursal','1',NULL,1,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(835,831,5288,'Almac&eacute;n',NULL,NULL,NULL,NULL,NULL,NULL,'Almac&eacute;n','1',NULL,2,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(836,831,5288,' Usuarios activos ',NULL,NULL,NULL,NULL,NULL,NULL,' Usuarios activos ','1',NULL,3,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(837,831,5288,'Productos',NULL,NULL,NULL,NULL,NULL,NULL,'Productos','Ilimitado',NULL,4,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(838,831,5288,'Clientes',NULL,NULL,NULL,NULL,NULL,NULL,'Clientes','Ilimitado',NULL,5,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(839,831,5288,' Turno de venta activo ',NULL,NULL,NULL,NULL,NULL,NULL,' Turno de venta activo ','1',NULL,6,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(840,831,5288,' Ventas mensuales ',NULL,NULL,NULL,NULL,NULL,NULL,' Ventas mensuales ','500',NULL,7,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(841,831,5288,' Cuentas por cobrar ',NULL,NULL,NULL,NULL,NULL,NULL,' Cuentas por cobrar ','Ilimitado',NULL,8,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(842,831,5288,' Entrega de productos ',NULL,NULL,NULL,NULL,NULL,NULL,' Entrega de productos ','Ilimitado',NULL,9,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(843,831,5288,' Facturaci&oacute;n Electr. (Timbres no incluidos) ',NULL,NULL,NULL,NULL,NULL,NULL,' Facturaci&oacute;n Electr. (Timbres no incluidos) ','Ilimitado',NULL,10,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(844,831,5288,' Monedero electr&oacute;nico ',NULL,NULL,NULL,NULL,NULL,NULL,' Monedero electr&oacute;nico ','Ilimitado',NULL,11,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(845,831,5288,'Proveedores',NULL,NULL,NULL,NULL,NULL,NULL,'Proveedores','Ilimitado',NULL,12,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(846,831,5288,'Kardex',NULL,NULL,NULL,NULL,NULL,NULL,'Kardex','Ilimitado',NULL,13,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(847,831,5288,' Conceptos de vale ',NULL,NULL,NULL,NULL,NULL,NULL,' Conceptos de vale ','Ilimitado',NULL,14,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(848,831,5288,'Empleados',NULL,NULL,NULL,NULL,NULL,NULL,'Empleados','Ilimitado',NULL,15,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(849,831,5288,'Perfiles',NULL,NULL,NULL,NULL,NULL,NULL,'Perfiles','3',NULL,16,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(850,831,5288,' Ajustes de inventario ',NULL,NULL,NULL,NULL,NULL,NULL,' Ajustes de inventario ','Ilimitado',NULL,17,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(851,831,5288,' Unidades de medida ',NULL,NULL,NULL,NULL,NULL,NULL,' Unidades de medida ','Ilimitado',NULL,18,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(852,831,5288,'Marcas',NULL,NULL,NULL,NULL,NULL,NULL,'Marcas','Ilimitado',NULL,19,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(853,831,5288,' Clasificaci&oacute;n de Productos ',NULL,NULL,NULL,NULL,NULL,NULL,' Clasificaci&oacute;n de Productos ','Ilimitado',NULL,20,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(854,831,5288,' &Aacute;reas de impresi&oacute;n ',NULL,NULL,NULL,NULL,NULL,NULL,' &Aacute;reas de impresi&oacute;n ','1',NULL,21,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(855,831,5288,' Caja mensual ',NULL,NULL,NULL,NULL,NULL,NULL,' Caja mensual ','1',NULL,22,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(856,832,5288,'Sucursal',NULL,NULL,NULL,NULL,NULL,NULL,'Sucursal','1',NULL,1,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(857,832,5288,'Almac&eacute;n',NULL,NULL,NULL,NULL,NULL,NULL,'Almac&eacute;n','1',NULL,2,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(858,832,5288,' Usuarios activos ',NULL,NULL,NULL,NULL,NULL,NULL,' Usuarios activos ','3',NULL,3,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(859,832,5288,'Productos',NULL,NULL,NULL,NULL,NULL,NULL,'Productos','Ilimitado',NULL,4,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(860,832,5288,'Clientes',NULL,NULL,NULL,NULL,NULL,NULL,'Clientes','Ilimitado',NULL,5,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(861,832,5288,' Turno de venta activo ',NULL,NULL,NULL,NULL,NULL,NULL,' Turno de venta activo ','1',NULL,6,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(862,832,5288,' Ventas mensuales ',NULL,NULL,NULL,NULL,NULL,NULL,' Ventas mensuales ','2000',NULL,7,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(863,832,5288,' Cuentas por cobrar ',NULL,NULL,NULL,NULL,NULL,NULL,' Cuentas por cobrar ','Ilimitado',NULL,8,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(864,832,5288,' Entrega de productos ',NULL,NULL,NULL,NULL,NULL,NULL,' Entrega de productos ','Ilimitado',NULL,9,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(865,832,5288,' Facturaci&oacute;n electr. (Timbres no incluidos) ',NULL,NULL,NULL,NULL,NULL,NULL,' Facturaci&oacute;n electr. (Timbres no incluidos) ','Ilimitado',NULL,10,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(866,832,5288,' Monedero electr&oacute;nico ',NULL,NULL,NULL,NULL,NULL,NULL,' Monedero electr&oacute;nico ','Ilimitado',NULL,11,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(867,832,5288,'Proveedores',NULL,NULL,NULL,NULL,NULL,NULL,'Proveedores','Ilimitado',NULL,12,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(868,832,5288,' Conceptos de vale ',NULL,NULL,NULL,NULL,NULL,NULL,' Conceptos de vale ','Ilimitado',NULL,13,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(869,832,5288,'Empleados',NULL,NULL,NULL,NULL,NULL,NULL,'Empleados','Ilimitado',NULL,14,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(870,832,5288,'Perfiles',NULL,NULL,NULL,NULL,NULL,NULL,'Perfiles','3',NULL,15,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(871,832,5288,' Ajuste de inventario ',NULL,NULL,NULL,NULL,NULL,NULL,' Ajuste de inventario ','Ilimitado',NULL,16,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(872,832,5288,' Unidades de medida ',NULL,NULL,NULL,NULL,NULL,NULL,' Unidades de medida ','Ilimitado',NULL,17,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(873,832,5288,'Marcas',NULL,NULL,NULL,NULL,NULL,NULL,'Marcas','Ilimitado',NULL,18,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(874,832,5288,' Clasificaci&oacute;n de productos ',NULL,NULL,NULL,NULL,NULL,NULL,' Clasificaci&oacute;n de productos ','Ilimitado',NULL,19,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(875,832,5288,' &Aacute;reas de impresion ',NULL,NULL,NULL,NULL,NULL,NULL,' &Aacute;reas de impresion ','1',NULL,20,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(876,833,5288,'Sucursal',NULL,NULL,NULL,NULL,NULL,NULL,'Sucursal','1',NULL,1,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(877,833,5288,'Almac&eacute;n',NULL,NULL,NULL,NULL,NULL,NULL,'Almac&eacute;n','1',NULL,2,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(878,833,5288,' Usuarios activos ',NULL,NULL,NULL,NULL,NULL,NULL,' Usuarios activos ','5',NULL,3,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(879,833,5288,'Productos',NULL,NULL,NULL,NULL,NULL,NULL,'Productos','Ilimitado',NULL,4,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(880,833,5288,'Clientes',NULL,NULL,NULL,NULL,NULL,NULL,'Clientes','Ilimitado',NULL,5,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(881,833,5288,' Turno de venta activo ',NULL,NULL,NULL,NULL,NULL,NULL,' Turno de venta activo ','1',NULL,6,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(882,833,5288,' Ventas mensuales ',NULL,NULL,NULL,NULL,NULL,NULL,' Ventas mensuales ','3000',NULL,7,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(883,833,5288,' Cuentas por cobrar ',NULL,NULL,NULL,NULL,NULL,NULL,' Cuentas por cobrar ','Ilimitado',NULL,8,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(884,833,5288,' Entrega de productos ',NULL,NULL,NULL,NULL,NULL,NULL,' Entrega de productos ','Ilimitado',NULL,9,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(885,833,5288,' Facturaci&oacute;n electr. (TImbres no incluidos) ',NULL,NULL,NULL,NULL,NULL,NULL,' Facturaci&oacute;n electr. (TImbres no incluidos) ','Ilimitado',NULL,10,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(886,833,5288,' Monedero electr&oacute;nico ',NULL,NULL,NULL,NULL,NULL,NULL,' Monedero electr&oacute;nico ','Ilimitado',NULL,11,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(887,833,5288,'Proveedores',NULL,NULL,NULL,NULL,NULL,NULL,'Proveedores','Ilimitado',NULL,12,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(888,833,5288,'Compras',NULL,NULL,NULL,NULL,NULL,NULL,'Compras','500',NULL,13,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(889,833,5288,' Cuentas por pagar ',NULL,NULL,NULL,NULL,NULL,NULL,' Cuentas por pagar ','Ilimitado',NULL,14,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(890,833,5288,' Recepci&oacute;n de compra ',NULL,NULL,NULL,NULL,NULL,NULL,' Recepci&oacute;n de compra ','Ilimitado',NULL,15,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(891,833,5288,' Caja mensual ',NULL,NULL,NULL,NULL,NULL,NULL,' Caja mensual ','1',NULL,16,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(892,833,5288,'Empresa',NULL,NULL,NULL,NULL,NULL,NULL,'Empresa','1',NULL,17,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(893,833,5288,'Perfiles',NULL,NULL,NULL,NULL,NULL,NULL,'Perfiles','5',NULL,18,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(894,833,5288,'Empleados',NULL,NULL,NULL,NULL,NULL,NULL,'Empleados','Ilimitado',NULL,19,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(895,833,5288,' Unidades de medida ',NULL,NULL,NULL,NULL,NULL,NULL,' Unidades de medida ','Ilimitado',NULL,20,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(896,833,5288,'Marcas',NULL,NULL,NULL,NULL,NULL,NULL,'Marcas','Ilimitado',NULL,21,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(897,833,5288,' Ajustes de inventario ',NULL,NULL,NULL,NULL,NULL,NULL,' Ajustes de inventario ','Ilimitado',NULL,22,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(898,833,5288,' Clasificaci&oacute;n de productos ',NULL,NULL,NULL,NULL,NULL,NULL,' Clasificaci&oacute;n de productos ','Ilimitado',NULL,23,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(899,833,5288,'Kardex',NULL,NULL,NULL,NULL,NULL,NULL,'Kardex','Ilimitado',NULL,24,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(900,833,5288,' &Aacute;reas de impresi&oacute;n ',NULL,NULL,NULL,NULL,NULL,NULL,' &Aacute;reas de impresi&oacute;n ','3',NULL,25,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(901,833,5288,' Conceptos de vale ',NULL,NULL,NULL,NULL,NULL,NULL,' Conceptos de vale ','Ilimitado',NULL,26,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(902,NULL,5288,'Contacto',NULL,NULL,NULL,NULL,NULL,NULL,'Contacto',NULL,NULL,0,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(903,NULL,7027,'Gestor&iacute;a y Asesor&iacute;a en servicios de salud','TE ACERCA A ELLOS',NULL,NULL,'../files/Productos/imagen/EMPRESA_7027/7027-33512f.jpg',1,NULL,'GASSA TE ACERCA A ELLOS',NULL,NULL,0,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(904,NULL,7027,'Quienes somos',NULL,NULL,NULL,'../files/Productos/imagen/EMPRESA_7027/7027-67efed.jpeg',NULL,NULL,'.',NULL,NULL,2,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(905,NULL,7027,'Cont&aacute;ctanos','&iexcl;PONTE EN CONTACTO CON NOSOTROS!',NULL,NULL,'../files/Productos/imagen/EMPRESA_7027/7027-abd72a.jpg',NULL,NULL,'.',NULL,NULL,1,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(906,NULL,8664,' Primera',NULL,NULL,NULL,'../files/Productos/imagen/EMPRESA_8664/8664-35492e.jpg',NULL,NULL,' ',NULL,NULL,0,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(907,NULL,8664,'Segunda',NULL,NULL,NULL,'../files/Productos/imagen/EMPRESA_8664/8664-f3fcca.jpg',NULL,NULL,' ',NULL,NULL,0,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(908,NULL,8664,' ',NULL,NULL,NULL,NULL,NULL,NULL,'Laboratorio HERGOGEN es una empresa 100% chiapaneca, comprometida\r\ncon el cuidado de la salud.\r\nContamos con equipos de vanguardia, siendo nuestra meta poder brindar un\r\nservicio de calidad a todos nuestros clientes. Nuestra calidad se extiende a\r\nnuestro equipo de analistas, el cual est&aacute; conformado por especialistas en\r\nHematopatologia, qu&iacute;micos titulados, as&iacute; como laboratoristas cl&iacute;nicos\r\nexpertos, quienes est&aacute;n sujetos a una mejora y capacitaci&oacute;n continua.\r\nColaboramos integralmente con expertos m&eacute;dicos especialistas siendo as&iacute;\r\navalados nuestros resultados.',NULL,NULL,0,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(909,NULL,8664,' ',NULL,NULL,NULL,NULL,NULL,NULL,'Nos es grato expresarle que en Laboratorio HERGOGEN estamos muy\r\nagradecidos por seguir contando con su preferencia y confianza. En nuestro\r\nprop&oacute;sito de mejora continua renovamos nuestros esfuerzos para que\r\nnuestro servicio y atenci&oacute;n sea cada vez mejor en la medida de la satisfacci&oacute;n\r\nde sus necesidades y a la vez expandimos nuestro cat&aacute;logo de productos para\r\nofrecerle un servicio m&aacute;s completo.',NULL,NULL,1,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(910,NULL,8664,'9612127622','Matriz,',NULL,NULL,'../files/Productos/imagen/EMPRESA_8664/8664-87ae85.png',NULL,NULL,'1a. sur Poniente #1217,\r\nEl Cerrito, Tuxtla Guti&eacute;rrez, Chiapas.',NULL,'&lt;iframe src=&quot;https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d238.77862281217108!2d-93.1263132915218!3d16.753875921720123!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x85ecd8f0c43e52dd%3A0xaff77e5e418fdf1c!2s%22Hergogen%22%3A%20Laboratorio%20De%20An%C3%A1lisis%20Cl%C3%ADnicos%20Especializados!5e0!3m2!1ses-419!2smx!4v1622670722968!5m2!1ses-419!2smx&quot; width=&quot;600&quot; height=&quot;450&quot; style=&quot;border:0;&quot; allowfullscreen=&quot;&quot; loading=&quot;lazy&quot;&gt;&lt;/iframe&gt;',0,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(911,NULL,8664,'9616901774','SUC. Plaza San Jos&eacute;,',NULL,NULL,'../files/Productos/imagen/EMPRESA_8664/8664-e7c052.png',NULL,NULL,'5a. Poniente Norte #433, L 1a Col Ter&aacute;n, Tuxtla Guti&eacute;rrez, Chiapas',NULL,'&lt;iframe src=&quot;https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d272.70366187867785!2d-93.17009989425078!3d16.75470327922836!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x0%3A0x1f42be46f1637245!2sHergogen%20Sucursal%20Plaza%20San%20Jose!5e0!3m2!1ses-419!2smx!4v1622670882491!5m2!1ses-419!2smx&quot; width=&quot;600&quot; height=&quot;450&quot; style=&quot;border:0;&quot; allowfullscreen=&quot;&quot; loading=&quot;lazy&quot;&gt;&lt;/iframe&gt;',1,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(912,NULL,8664,'9612233243','Suc. Convivencia,',NULL,NULL,'../files/Productos/imagen/EMPRESA_8664/8664-490089.png',NULL,NULL,'Prolongaci&oacute;n de la 5a. Norte Ote. #1777, Col. Maya, Tuxtla Gutierrez, Chiapas',NULL,'&lt;iframe src=&quot;https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d955.0777792453797!2d-93.1050514707656!3d16.761189999278546!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x85ecd9b106ecf845%3A0xf77b6f551e3ff3de!2shergogen%20toma%20de%20muestra%20convivencia!5e0!3m2!1ses-419!2smx!4v1622671003206!5m2!1ses-419!2smx&quot; width=&quot;600&quot; height=&quot;450&quot; style=&quot;border:0;&quot; allowfullscreen=&quot;&quot; loading=&quot;lazy&quot;&gt;&lt;/iframe&gt;',2,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(913,NULL,8664,'Contacto','&iexcl;Cu&eacute;ntanos como podemos ayudarte!',NULL,NULL,NULL,NULL,NULL,'Tu Salud y bienestar es lo m&aacute;s importante para nosotros',NULL,NULL,0,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(914,NULL,8664,'Servicioss',NULL,NULL,NULL,'../files/Productos/imagen/EMPRESA_8664/8664-88d889.png',NULL,NULL,'&deg; Hematolog&iacute;a\r\n&deg; Bacteriolog&iacute;a\r\n&deg; Qu&iacute;mica Cl&iacute;nica\r\n&deg; Uroan&aacute;lisis\r\n&deg; Inmunolog&iacute;a\r\n&deg; Endocrinolog&iacute;a \r\n&deg; Andrologia\r\n&deg; Parasitolog&iacute;a\r\n&deg; Pruebas Hormonales\r\n&deg; Ex&aacute;menes Diversos\r\n&deg; Gen&eacute;tica',NULL,NULL,0,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(915,NULL,8664,'Nuestros valores',NULL,NULL,NULL,'../files/Productos/imagen/EMPRESA_8664/8664-05153b.png',NULL,NULL,'&deg; PUNTUALIDAD\r\n&deg; RESPONSABILIDAD\r\n&deg; SERVICIO AL CLIENTE\r\n&deg; INTEGRIDAD\r\n&deg; HONESTIDAD\r\n&deg; COMPROMISO\r\n&deg; EXCELENCIA\r\n&deg; PROFESIONALISMO\r\n&deg; COMUNICACI&Oacute;N\r\n&deg; TRABAJO EN EQUIPO\r\n&deg; &Eacute;XITO\r\n&deg; LIDERAZGO',NULL,NULL,0,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(916,NULL,8664,'AVISO DE PRIVACIDAD',NULL,NULL,NULL,NULL,NULL,NULL,'&lt;p&gt;LABORATORIO HERNANDEZ GORDILLO SA DE CV, mejor conocido como HERGOGEN, con domicilio en calle 1a&lt;br&gt;\r\nSur Poniente No. 1217, colonia La Lomita, ciudad Tuxtla Guti&eacute;rrez, municipio o delegaci&oacute;n Chiapas, c.p. 29060, en la&lt;br&gt;\r\nentidad de Chiapas, pa&iacute;s Mexico, y portal de internet lab.hergogen@hotmail.com, es el responsable del uso y&lt;br&gt;\r\nprotecci&oacute;n de sus datos personales, y al respecto le informamos lo siguiente:&lt;/p&gt;\r\n&lt;h3&gt;&iquest;Para qu&eacute; fines utilizaremos sus datos personales?&lt;/h3&gt;\r\n&lt;p&gt;De manera adicional, utilizaremos su informaci&oacute;n personal para las siguientes finalidades secundarias que &lt;strong&gt;no son&lt;br&gt;\r\nnecesarias&lt;/strong&gt; para el servicio solicitado, pero que nos permiten y facilitan brindarle una mejor atenci&oacute;n:&lt;/p&gt;\r\n&lt;ul class = &quot;ul-pdf&quot;&gt;\r\n	&lt;li&gt;Verificar y confirmar la identidad del paciente&lt;/li&gt;\r\n	&lt;li&gt;Procesar de manera confiable los estudios solicitados con nosotros&lt;/li&gt;\r\n	&lt;li&gt;Creaci&oacute;n, actualizaci&oacute;n y conservaci&oacute;n del expediente cl&iacute;nico&lt;/li&gt;\r\n	&lt;li&gt;Proveer los resultados de manera oportuna y segura&lt;/li&gt;\r\n	&lt;li&gt;Mercadotecnia o publicitaria&lt;/li&gt;\r\n&lt;/ul&gt;\r\n&lt;p&gt;En caso de que no desee que sus datos personales se utilicen para estos fines secundarios, ind&iacute;quelo a continuaci&oacute;n:&lt;/p&gt;\r\n&lt;p&gt;No consiento que mis datos personales se utilicen para los siguientes fines:&lt;/p&gt;\r\n&lt;p&gt;[ ] Verificar y confirmar la identidad del paciente&lt;br&gt;\r\n[ ] Procesar de manera confiable los estudios solicitados con nosotros&lt;br&gt;\r\n[ ] Creacion, actualizaci&oacute;n y conservaci&oacute;n del expediente cl&iacute;nico&lt;br&gt;\r\n[ ] Proveer los resultados de manera oportuna y segura&lt;br&gt;\r\n[ ] Mercadotecnia o publicitaria&lt;/p&gt;\r\n&lt;p&gt;La negativa para el uso de sus datos personales para estas finalidades no podr&aacute; ser un motivo para que le neguemos&lt;br&gt;\r\nlos servicios y productos que solicita o contrata con nosotros.&lt;/p&gt;\r\n&lt;h3&gt;&iquest;Qu&eacute; datos personales utilizaremos para estos fines?&lt;/h3&gt;	\r\n&lt;p&gt;Para llevar a cabo las finalidades descritas en el presente aviso de privacidad, utilizaremos los siguientes datos&lt;br&gt;\r\npersonales:&lt;/p&gt;\r\n&lt;ul class = &quot;ul-pdf&quot;&gt;\r\n	&lt;li&gt;NombreS&lt;/li&gt;\r\n	&lt;li&gt;Lugar de nacimiento&lt;/li&gt;\r\n	&lt;li&gt;Fecha de nacimiento&lt;/li&gt;\r\n	&lt;li&gt;Nacionalidad&lt;/li&gt;\r\n	&lt;li&gt;Domicilio&lt;/li&gt;\r\n	&lt;li&gt;Tel&eacute;fono particular&lt;/li&gt;\r\n	&lt;li&gt;Tel&eacute;fono celular&lt;/li&gt;\r\n	&lt;li&gt;Correo electr&oacute;nico&lt;/li&gt;\r\n	&lt;li&gt;Firma aut&oacute;grafa&lt;/li&gt;\r\n	&lt;li&gt;Firma electr&oacute;nica&lt;/li&gt;\r\n	&lt;li&gt;Edad&lt;/li&gt;\r\n	&lt;li&gt;Estatura&lt;/li&gt;\r\n	&lt;li&gt;Peso&lt;/li&gt;\r\n	&lt;li&gt;Tipo de sangre&lt;/li&gt;\r\n	&lt;li&gt;Domicilio de trabajo&lt;/li&gt;\r\n	&lt;li&gt;Informaci&oacute;n fiscal&lt;/li&gt;',NULL,NULL,1,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(917,NULL,8664,' Aviso de Privacidad 2',NULL,NULL,NULL,NULL,NULL,NULL,'	&lt;li&gt;Deportes que practica&lt;/li&gt;\r\n	&lt;li&gt;Semanas de gestaci&oacute;n&lt;/li&gt;\r\n	&lt;li&gt;IFE (Credencial de elector)&lt;/li&gt;\r\n	&lt;li&gt;Ultimo ultrasonido&lt;/li&gt;\r\n&lt;/ul&gt;\r\n&lt;p&gt;Adem&aacute;s de los datos personales mencionados anteriormente, para las finalidades informadas en el presente aviso de&lt;br&gt;\r\nprivacidad utilizaremos los siguientes datos personales considerados como sensibles, que requieren de especial&lt;br&gt;\r\nprotecci&oacute;n:&lt;/p&gt;\r\n&lt;ul class = &quot;ul-pdf&quot;&gt;\r\n	&lt;li&gt;Religi&oacute;n que profesa&lt;/li&gt;\r\n	&lt;li&gt; Estado de salud f&iacute;sico presente, pasado o futuro&lt;/li&gt;\r\n	&lt;li&gt; Informaci&oacute;n gen&eacute;tica&lt;/li&gt;\r\n	&lt;li&gt;Preferencias sexuales&lt;/li&gt;\r\n	&lt;li&gt; Pr&aacute;cticas o h&aacute;bitos sexuales&lt;/li&gt;\r\n	&lt;li&gt; Pertenencia a un pueblo, etnia o regi&oacute;n&lt;/li&gt;\r\n	&lt;li&gt; Huella dactilar&lt;/li&gt;\r\n	&lt;li&gt; Fecha de ultima regla&lt;/li&gt;\r\n	&lt;li&gt; Datos sobre vida sexual&lt;/li&gt;\r\n&lt;/ul&gt;\r\n&lt;h3&gt;&iquest;Con qui&eacute;n compartimos su informaci&oacute;n personal y para qu&eacute; fines?&lt;/h3&gt;\r\n&lt;p&gt;Le informamos que sus datos personales son compartidos dentro del pa&iacute;s con las siguientes personas, empresas,&lt;br&gt;\r\norganizaciones o autoridades distintas a nosotros, para los siguientes fines:&lt;/p&gt;\r\n&lt;table border=&quot;1&quot;&gt;\r\n	&lt;thead&gt;\r\n		&lt;tr&gt;\r\n			&lt;td&gt;Destinatario de los datos personales&lt;/td&gt;\r\n			&lt;td style=&quot;width: 250px;&quot;&gt;Finalidad&lt;/td&gt;\r\n			&lt;td&gt;Requiere del consentimiento&lt;/td&gt;\r\n		&lt;/tr&gt;\r\n	&lt;/thead&gt;\r\n	&lt;tbody&gt;\r\n		&lt;tr&gt;\r\n			&lt;td&gt;MEDICO TRATANTE&lt;/td&gt;\r\n			&lt;td&gt;TRATAMIENTO MEDICO&lt;/td&gt;\r\n			&lt;td&gt;S&iacute;&lt;/td&gt;\r\n		&lt;/tr&gt;\r\n		&lt;tr&gt;\r\n			&lt;td&gt;CONVENIOS CON EMPRESAS &lt;/td&gt;\r\n			&lt;td&gt;POLITICAS INTERNAS DE LA&lt;br&gt;EMPRESA&lt;/td&gt;\r\n			&lt;td&gt;No&lt;/td&gt;\r\n		&lt;/tr&gt;\r\n		&lt;tr&gt;\r\n			&lt;td&gt;PACIENTE&lt;/td&gt;\r\n			&lt;td&gt;INTERESES PERSONALES&lt;/td&gt;\r\n			&lt;td&gt;S&iacute;&lt;/td&gt;\r\n		&lt;/tr&gt;\r\n		&lt;tr&gt;\r\n			&lt;td&gt;SECRETARIA DE SALUD Y&lt;br&gt;EPIDEMIOLOGIA&lt;/td&gt;\r\n			&lt;td&gt;CONTROL SANITARIO&lt;/td&gt;\r\n			&lt;td&gt;No&lt;/td&gt;\r\n		&lt;/tr&gt;\r\n	&lt;/tbody&gt;\r\n&lt;/table&gt;',NULL,NULL,2,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(918,NULL,8664,'Aviso de privacidad 3',NULL,NULL,NULL,NULL,NULL,NULL,'&lt;p&gt;Con relaci&oacute;n a las transferencias que requieren de su consentimiento, si usted a continuaci&oacute;n no manifiesta su&lt;br&gt;\r\nnegativa para que &eacute;stas ocurran, entenderemos que nos lo ha otorgado:&lt;/p&gt;\r\n&lt;p&gt;No autorizo que se lleven a cabo las siguientes transferencias de mis datos personales:&lt;/p&gt;\r\n&lt;table border=&quot;1&quot;&gt;\r\n	&lt;thead&gt;\r\n		&lt;tr&gt;\r\n			&lt;td&gt;Destinatario de los datos personales&lt;/td&gt;\r\n			&lt;td style=&quot;width: 250px;&quot;&gt;Finalidad&lt;/td&gt;\r\n			&lt;td&gt;Selecciona&lt;/td&gt;\r\n		&lt;/tr&gt;\r\n	&lt;/thead&gt;\r\n	&lt;tbody&gt;\r\n		&lt;tr&gt;\r\n			&lt;td&gt;MEDICO TRATANTE&lt;/td&gt;\r\n			&lt;td&gt;TRATAMIENTO MEDICO&lt;/td&gt;\r\n			&lt;td&gt;&lt;/td&gt;\r\n		&lt;/tr&gt;\r\n		&lt;tr&gt;\r\n			&lt;td&gt;PACIENTE&lt;/td&gt;\r\n			&lt;td&gt;INTERESES PERSONALES&lt;/td&gt;\r\n			&lt;td&gt;&lt;/td&gt;\r\n		&lt;/tr&gt;\r\n	&lt;/tbody&gt;\r\n&lt;/table&gt;\r\n&lt;h3&gt;&iquest;C&oacute;mo puede acceder, rectificar o cancelar sus datos personales, u oponerse a su uso?&lt;/h3&gt;\r\n&lt;p&gt;Usted tiene derecho a conocer qu&eacute; datos personales tenemos de usted, para qu&eacute; los utilizamos y las condiciones del&lt;br&gt;\r\n	uso que les damos (Acceso). Asimismo, es su derecho solicitar la correcci&oacute;n de su informaci&oacute;n personal en caso de&lt;br&gt;\r\n	que est&eacute; desactualizada, sea inexacta o incompleta (Rectificaci&oacute;n); que la eliminemos de nuestros registros o bases&lt;br&gt;\r\n	de datos cuando considere que la misma no est&aacute; siendo utilizada adecuadamente (Cancelaci&oacute;n); as&iacute; como oponerse&lt;br&gt;\r\n	al uso de sus datos personales para fines espec&iacute;ficos (Oposici&oacute;n). Estos derechos se conocen como derechos&lt;br&gt;\r\n	ARCO.\r\n&lt;/p&gt;\r\n&lt;p&gt;Para el ejercicio de cualquiera de los derechos ARCO, usted deber&aacute; presentar la solicitud respectiva a trav&eacute;s del&lt;br&gt;\r\n	siguiente medio:\r\n&lt;/p&gt;\r\n&lt;p&gt;Llamando a los n&uacute;meros telef&oacute;nicos 961 212 76 22, 961 612 04 55 de la ciudad de Tuxtla Guti&eacute;rrez, Chiapas&lt;/p&gt;\r\n&lt;p&gt;Para conocer el procedimiento y requisitos para el ejercicio de los derechos ARCO, ponemos a su disposici&oacute;n el&lt;br&gt;\r\nsiguiente medio:&lt;/p&gt;\r\n&lt;p&gt;Llamando a los n&uacute;meros telef&oacute;nicos 961 212 76 22, 961 612 04 55 de la ciudad de Tuxtla Guti&eacute;rrez, Chiapas&lt;/p&gt;\r\n&lt;p&gt;Los datos de contacto de la persona o departamento de datos personales, que est&aacute; a cargo de dar tr&aacute;mite a las&lt;br&gt;\r\n	solicitudes de derechos ARCO, son los siguientes:\r\n&lt;/p&gt;',NULL,NULL,3,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(919,NULL,8664,'Aviso de privacidad 4',NULL,NULL,NULL,NULL,NULL,NULL,'&lt;p&gt;a) Nombre de la persona o departamento de datos personales: QFB. Karen Imilzeth P&eacute;rez Pereyra&lt;br&gt;\r\n	b) Domicilio: calle 1a Sur Poniente No. 1217, colonia La Lomita, ciudad Tuxtla Guti&eacute;rrez, municipio o delegaci&oacute;n&lt;br&gt;\r\n	Chiapas, c.p. 29060, en la entidad de Chiapas, pa&iacute;s M&eacute;xico&lt;br&gt;\r\n	c) Correo electr&oacute;nico: lab.hergogen@hotmail.com&lt;br&gt;\r\n	d) N&uacute;mero telef&oacute;nico: Llamando a los n&uacute;meros telef&oacute;nicos 961 212 76 22, 961 612 04 55 de la ciudad de Tuxtla&lt;br&gt;\r\n	Guti&eacute;rrez, Chiapas\r\n&lt;/p&gt;\r\n&lt;h3&gt;Usted puede revocar su consentimiento para el uso de sus datos personales&lt;/h3&gt;\r\n&lt;p&gt;Usted puede revocar el consentimiento que, en su caso, nos haya otorgado para el tratamiento de sus datos&lt;br&gt;\r\n	personales. Sin embargo, es importante que tenga en cuenta que no en todos los casos podremos atender su&lt;br&gt;\r\n	solicitud o concluir el uso de forma inmediata, ya que es posible que por alguna obligaci&oacute;n legal requiramos seguir&lt;br&gt;\r\n	tratando sus datos personales. Asimismo, usted deber&aacute; considerar que para ciertos fines, la revocaci&oacute;n de su&lt;br&gt;\r\n	consentimiento implicar&aacute; que no le podamos seguir prestando el servicio que nos solicit&oacute;, o la conclusi&oacute;n de su&lt;br&gt;\r\n	relaci&oacute;n con nosotros.\r\n	&lt;/p&gt;\r\n&lt;p&gt;Para revocar su consentimiento deber&aacute; presentar su solicitud a trav&eacute;s del siguiente medio:&lt;/p&gt;\r\n&lt;P&gt;Llamando a los n&uacute;meros telef&oacute;nicos 961 212 76 22, 961 612 04 55 de la ciudad de Tuxtla Guti&eacute;rrez, Chiapas&lt;/P&gt;\r\n&lt;P&gt;Para conocer el procedimiento y requisitos para la revocaci&oacute;n del consentimiento, ponemos a su disposici&oacute;n el&lt;br&gt;\r\nsiguiente medio:&lt;/P&gt;\r\n&lt;p&gt;Llamando a los n&uacute;meros telef&oacute;nicos 961 212 76 22, 961 612 04 55 de la ciudad de Tuxtla Guti&eacute;rrez, Chiapas&lt;/p&gt;\r\n&lt;h3&gt;&iquest;C&oacute;mo puede limitar el uso o divulgaci&oacute;n de su informaci&oacute;n personal?&lt;/h3&gt;\r\n&lt;p&gt;Con objeto de que usted pueda limitar el uso y divulgaci&oacute;n de su informaci&oacute;n personal, le ofrecemos los siguientes&lt;br&gt;\r\n	medios:&lt;/p&gt;\r\n&lt;p&gt;Llamando a los n&uacute;meros telef&oacute;nicos 961 212 76 22, 961 612 04 55 de la ciudad de Tuxtla Guti&eacute;rrez, Chiapas&lt;/p&gt;\r\n&lt;h3&gt;&iquest;C&oacute;mo puede conocer los cambios en este aviso de privacidad?&lt;/h3&gt;\r\n&lt;p&gt;El presente aviso de privacidad puede sufrir modificaciones, cambios o actualizaciones derivadas de nuevos&lt;br&gt;\r\n	requerimientos legales; de nuestras propias necesidades por los productos o servicios que ofrecemos; de nuestras&lt;br&gt;\r\n	pr&aacute;cticas de privacidad; de cambios en nuestro modelo de negocio, o por otras causas.&lt;/p&gt;\r\n&lt;p&gt;Nos comprometemos a mantenerlo informado sobre los cambios que pueda sufrir el presente aviso de privacidad, a&lt;br&gt;\r\ntrav&eacute;s de: Llamando a los n&uacute;meros telef&oacute;nicos 961 212 76 22, 961 612 04 55 de la ciudad de Tuxtla Guti&eacute;rrez,&lt;br&gt;\r\nChiapas.&lt;/p&gt;\r\n&lt;p&gt;El procedimiento a trav&eacute;s del cual se llevar&aacute;n a cabo las notificaciones sobre cambios o actualizaciones al presente&lt;br&gt;\r\n	aviso de privacidad es el siguiente:&lt;/p&gt;\r\n&lt;p&gt;Llamando a los n&uacute;meros telef&oacute;nicos 961 212 76 22, 961 612 04 55 de la ciudad de Tuxtla Guti&eacute;rrez, Chiapas&lt;/p&gt;\r\n&lt;p class=&quot;fin-texto&quot;&gt;&Uacute;ltima actualizaci&oacute;n: 26/10/2017&lt;/p&gt;',NULL,NULL,4,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(920,NULL,8664,'Tercera',NULL,NULL,NULL,'../files/Productos/imagen/EMPRESA_8664/8664-737eee.jpg',NULL,NULL,' ',NULL,NULL,0,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(921,NULL,8664,'Cuarta',NULL,NULL,NULL,'../files/Productos/imagen/EMPRESA_8664/8664-42092b.png',NULL,NULL,' ',NULL,NULL,0,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(922,NULL,8664,'Quinta',NULL,NULL,NULL,'../files/Productos/imagen/EMPRESA_8664/8664-b3120f.jpg',NULL,NULL,' ',NULL,NULL,0,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(923,NULL,8664,'Sexta',NULL,NULL,NULL,'../files/Productos/imagen/EMPRESA_8664/8664-a8b5b8.jpg',NULL,NULL,' ',NULL,NULL,0,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(924,NULL,8664,'Septima',NULL,NULL,NULL,'../files/Productos/imagen/EMPRESA_8664/8664-e07ee8.jpg',NULL,NULL,' ',NULL,NULL,0,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(925,NULL,42056,'QUIENES SOMOS',NULL,NULL,NULL,'../files/Productos/imagen/EMPRESA_42056/42056-c4e02d.jpg',1,'../files/Productos/imagen/EMPRESA_42056/42056-4e2af4.jpg','GROUND COFFEE SHOP es una empresa 100% Chiapaneca, con caf&eacute; de productores tseltales, de los municipios de Tenejapa y Oxchuc, con m&aacute;s de 3 d&eacute;cadas de experiencia en la producci&oacute;n de caf&eacute; org&aacute;nico y de especialidad, con un enfoque de conservaci&oacute;n de las caracter&iacute;sticas f&iacute;sicas, sensoriales, visuales y gustativas del caf&eacute;, como son: forma, tama&ntilde;o, humedad, apariencia, recolecci&oacute;n, lavado, secado, tueste y molienda.\r\n\r\nEl caf&eacute; org&aacute;nico se obtiene de cultivos donde se siguen t&eacute;cnicas tradicionales y no se han utilizado pesticidas o fertilizantes sint&eacute;ticos.',NULL,NULL,1,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(926,NULL,42056,'CONTACTANOS','&iexcl;Ponte en contacto con nosotros!',NULL,NULL,'../files/Productos/imagen/EMPRESA_42056/42056-20f8f5.jpg',NULL,NULL,'Escr&iacute;benos para m&aacute;s informaci&oacute;n',NULL,NULL,1,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(927,NULL,42056,'TIPOS DE GRANOS',NULL,NULL,NULL,'../files/Productos/imagen/EMPRESA_42056/42056-e070a1.jpg',NULL,NULL,'Cosechado entre Enero y Abril de cada a&ntilde;o, nuestro caf&eacute; se obtiene directamente de la regi&oacute;n de Tenejapa y Oxchuc, con m&aacute;s de 1,550 MSNM en el estado de Chiapas. Nuestro caf&eacute; se caracteriza por el aroma frutal y su dulzura, que recuerda a los m&aacute;s dulces melocotones. De variedad Ar&aacute;bica (caturra, marago, bourbon y garnica) el caf&eacute; presenta un cuerpo medio y persistente con un puntaje de catador que va entre los 86 y 90 puntos. Son las Familias M&eacute;ndez Luna y M&eacute;ndez L&oacute;pez quienes, en sus fincas, realizan los procesos de lavado y secado de forma artesanal en patio directamente al sol. ',NULL,NULL,2,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(928,928,42056,'GROUND COFFEE SHOP - Expendio de caf&eacute; en grano o molido y Cafeter&iacute;a','Desde Chiapas a tu mesa',NULL,NULL,'../files/Productos/imagen/EMPRESA_42056/42056-82535c.jpg',NULL,NULL,'El arte de un buen caf&eacute;, &iexcl;desc&uacute;brelo!',NULL,NULL,0,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(929,927,42056,'PROCESO DE TOSTADO',NULL,NULL,NULL,'../files/Productos/imagen/EMPRESA_42056/42056-69145d.jpg',1,NULL,'El tostado del Caf&eacute; es un proceso que transforma los granos verdes crudos en los granos arom&aacute;ticos que se utilizan para preparar el caf&eacute;. Los cambios f&iacute;sicos y qu&iacute;micos de los granos afectan su sabor, aroma y cuerpo. En una primera etapa de secado, se elimina la humedad. En el desarrollo de los aromas, los granos pasan de verde a amarillo y despu&eacute;s a marr&oacute;n, donde los aromas empiezan a desarrollarse. Conforme la temperatura aumenta los granos liberan vapor y se expanden con un primer estallido, llegando a una etapa de tueste ligero a medio. Casi al final del tueste los sabores se desarrollan m&aacute;s y es en esta etapa donde se determina el tueste medio, oscuro o muy oscuro. Un segundo estallido indica que hemos llegado al tueste m&aacute;s oscuro, liberando una gran cantidad de aceite y compuestos, resultando en sabores m&aacute;s intensos y a veces amargos.',NULL,NULL,3,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(930,NULL,42056,'TIPOS DE TUESTE',NULL,NULL,NULL,'../files/Productos/imagen/EMPRESA_42056/42056-4ca720.jpg',NULL,NULL,'Cada nivel de tostado influye en el sabor y el aroma del caf&eacute;, pero para decidir cual es el mejor dependemos del gusto de cada persona o del m&eacute;todo de preparaci&oacute;n. Si te gustan los sabores frutales y menos amargos debes elegir el tostado CLARO o LIGERO: granos de color marr&oacute;n claro sin aceites, que conservan m&aacute;s acidez y el sabor original del grano. Si buscas un sabor m&aacute;s equilibrado con notas a nuez, chocolate o caramelo, menos acido y con m&aacute;s cuerpo tu selecci&oacute;n debe ser el tostado MEDIO: granos de color marr&oacute;n medio con algunos aceites en la superficie. Pero si lo tuyo es disfrutar de sabores m&aacute;s profundos, con menos acidez y mucho m&aacute;s cuerpo, incluso con tonos de amargor o quemado debes elegir el tostado INTENSO: granos de color marr&oacute;n oscuro con superficie aceitada. Solo ten en cuenta, que mientras m&aacute;s intenso es m&aacute;s amargo y podr&iacute;a no queda ninguna acidez ni sabor original del grano. Al final, la decisi&oacute;n es tuya.',NULL,NULL,0,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(931,NULL,38934,'NATURALMENTE','INICIO',NULL,NULL,'../files/Productos/imagen/EMPRESA_38934/38934-267599.jpg',NULL,NULL,'AQU&Iacute; COMIENZA M&Eacute;XICO',NULL,NULL,1,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(932,NULL,38934,'CASA CUE XXX','HOSPEDAJEXXX',NULL,NULL,'../files/Productos/imagen/EMPRESA_38934/38934-bdab7d.jpg',NULL,NULL,'&lt;div class=&quot;content&quot;&gt;\r\n    &lt;p&gt;&lt;strong&gt;Direcci&oacute;n:&lt;/strong&gt; Avenida Ju&aacute;rez #8 Uni&oacute;n Ju&aacute;rez&lt;/p&gt;\r\n    &lt;p&gt;&lt;strong&gt;Habitaciones:&lt;/strong&gt; 9&lt;/p&gt;\r\n    &lt;p&gt;&lt;strong&gt;Precios:&lt;/strong&gt;&lt;/p&gt;\r\n    &lt;ul&gt;\r\n        &lt;li&gt;Matrimonial: $700&lt;/li&gt;\r\n        &lt;li&gt;King size: $800 - $1000&lt;/li&gt;\r\n    &lt;/ul&gt;\r\n    &lt;p&gt;&lt;strong&gt;Servicios:&lt;/strong&gt;&lt;/p&gt;\r\n    &lt;ul&gt;\r\n        &lt;li&gt;Wi-Fi&lt;/li&gt;\r\n        &lt;li&gt;Caf&eacute;/T&eacute;&lt;/li&gt;\r\n        &lt;li&gt;TV con cable&lt;/li&gt;\r\n        &lt;li&gt;Agua caliente&lt;/li&gt;\r\n    &lt;/ul&gt;\r\n    &lt;p&gt;&lt;strong&gt;Facebook:&lt;/strong&gt; \r\n        &lt;a href=&quot;https://www.facebook.com/share/15fPDzSne7/?mibextid=LQQJ4d&quot; target=&quot;_blank&quot;&gt;\r\n            Hospedaje Casa Cue\r\n        &lt;/a&gt;\r\n    &lt;/p&gt;\r\n&lt;/div&gt;\r\n',NULL,NULL,2,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(933,NULL,38934,'CASA VALERA HOTEL BOUTIQUE','HOSPEDAJE',NULL,NULL,'../files/Productos/imagen/EMPRESA_38934/38934-31e862.JPG',NULL,NULL,'<div class=\"content\">\r\n    <p><strong>Servicio:</strong> 24 horas</p>\r\n    <p><strong>Habitaciones y Cabañas:</strong></p>\r\n    <ul>\r\n        <li>10 habitaciones</li>\r\n        <li>3 cabañas</li>\r\n    </ul>\r\n    <p><strong>Precios de Habitaciones de Hotel:</strong></p>\r\n    <ul>\r\n        <li>2 personas: $1000 - $1500</li>\r\n        <li>4 personas: $1300 - $2200</li>\r\n        <li>6 personas: $2300</li>\r\n    </ul>\r\n    <p><strong>Detalles:</strong> Habitaciones con terraza o balcón</p>\r\n    <p><strong>Precios de Cabañas:</strong></p>\r\n    <ul>\r\n        <li>4 personas: $1500</li>\r\n        <li>6 personas: $2500</li>\r\n        <li>12 personas: $3500</li>\r\n    </ul>\r\n    <p><em>* Tarifas por temporada vacacional</em></p>\r\n    <p><em>* Servicio de restaurante únicamente en temporada vacacional</em></p>\r\n    <p><strong>Servicios:</strong></p>\r\n    <ul>\r\n        <li>Agua caliente</li>\r\n        <li>TV con cable</li>\r\n        <li>Cafetera</li>\r\n        <li>Café/Té</li>\r\n        <li>Plancha</li>\r\n        <li>Secadora para cabello</li>\r\n        <li>Estacionamiento</li>\r\n        <li>Planta de energía eléctrica</li>\r\n    </ul>\r\n    <p><strong>Dirección:</strong> Avenida Hidalgo entre calle Pípila y calle Aldama, Unión Juárez</p>\r\n    <p><strong>Facebook:</strong> \r\n        <a href=\"https://www.facebook.com/share/1CtB7t8wvs/?mibextid=LQQJ4d\" target=\"_blank\">Ver página</a>\r\n    </p>\r\n</div>\r\n',NULL,'https://www.facebook.com/share/1CtB7t8wvs/?mibextid=LQQJ4d',3,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(934,NULL,38934,'HOTEL SANTO DOMINGO','HOSPEDAJE',NULL,NULL,'../files/Productos/imagen/EMPRESA_38934/38934-af7bca.jpg',NULL,NULL,'<div class=\"content\">\r\n    <p><strong>Servicio:</strong> 24 horas</p>\r\n    <p><strong>Habitaciones:</strong> 10</p>\r\n    <p><strong>Precios:</strong></p>\r\n    <ul>\r\n        <li>Habitación doble: $500</li>\r\n        <li>3-4 personas: $800</li>\r\n    </ul>\r\n    <p><strong>Dirección:</strong> Avenida México, Santo Domingo</p>\r\n    <p><strong>Facebook:</strong>\r\n        <a href=\"https://www.facebook.com/share/HotelSantoDomingo\" target=\"_blank\">\r\n            Hotel Santo Domingo\r\n        </a>\r\n    </p>\r\n</div>\r\n',NULL,NULL,4,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(935,NULL,38934,'La Terraza de Don Julio','COMIDA',NULL,NULL,'../files/Productos/imagen/EMPRESA_38934/38934-c49d51.JPG',NULL,NULL,'    <div class=\"content\">\r\n        <p><strong>Restaurante y Mirador</strong></p>\r\n        <p><strong>Horario:</strong> 9:00 am - 9:00 pm</p>\r\n        <p><strong>Días:</strong> Lunes - Domingo</p>\r\n        <p><strong>Dirección:</strong> Calle 5 de mayo entre Avenida Juárez y Avenida Hidalgo, Unión Juárez</p>\r\n        <p><strong>Costo del mirador:</strong> $35</p>\r\n        <p><strong>Nota:</strong> El consumo no incluye el acceso al mirador más alto.</p>\r\n        <p><strong>Facebook:</strong> <a href=\"https://www.facebook.com/share/18QeaawXgo/?mibextid=LQQJ4d\" target=\"_blank\">Restaurant-café-Mirador y Terraza DON JULIO</a></p>\r\n    </div>',NULL,NULL,1,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(936,NULL,38934,'Restaurante y Cafeter&iacute;a Carmelita','COMIDA',NULL,NULL,'../files/Productos/imagen/EMPRESA_38934/38934-649dde.JPG',NULL,NULL,'    <div class=\"content\">\r\n        <p><strong>Horarios:</strong> 7:00 am - 6:00 pm</p>\r\n        <p><strong>Días:</strong> Lunes a Domingo</p>\r\n        <p><strong>Aforo:</strong> 80 personas</p>\r\n        <p><strong>Dirección:</strong> Calle Mariano Escobedo entre avenida Juárez y Avenida Hidalgo, Unión Juárez</p>\r\n        <p><strong>Facebook:</strong> Pendiente</p>\r\n    </div>',NULL,NULL,2,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(937,NULL,38934,'Centro Tur&iacute;stico Casa Grande','COMIDA',NULL,NULL,'../files/Productos/imagen/EMPRESA_38934/38934-441e6c.jpg',NULL,NULL,'    <div class=\"content\">\r\n        <p><strong>Horario:</strong> 7:00 am - 8:00 pm</p>\r\n        <p><strong>Días:</strong> Lunes - Domingo</p>\r\n        <p><strong>Servicios:</strong></p>\r\n        <ul>\r\n            <li>Restaurante</li>\r\n            <li>Alberca $20 (con consumo entrada gratis)</li>\r\n            <li>Video bar</li>\r\n            <li>Museo $10 (con consumo gratis)</li>\r\n        </ul>\r\n        <p><strong>Dirección:</strong> Av. España 15, Cárdenas, Santo Domingo, Chis.</p>\r\n    </div>\r\n',NULL,NULL,3,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(938,NULL,38934,'Hotel Colonial Campestre ','HOSPEDAJE',NULL,NULL,'../files/Productos/imagen/EMPRESA_38934/38934-691e34.jpg',NULL,NULL,'<div class=\"content\">\r\n    <p><strong>Habitaciones:</strong> 12 habitaciones</p>\r\n    <p><strong>Precios:</strong></p>\r\n    <ul>\r\n        <li>$500 (1 cama)</li>\r\n        <li>$1400 (2 camas)</li>\r\n        <li>$1600 (4 camas)</li>\r\n    </ul>\r\n    <p><strong>Servicios:</strong></p>\r\n    <ul>\r\n        <li>Wi-fi</li>\r\n        <li>Tv c/cable</li>\r\n        <li>Estacionamiento</li>\r\n        <li>Café de cortesía</li>\r\n        <li>Servicio 24 horas</li>\r\n    </ul>\r\n    <p><strong>Dirección:</strong> Avenida Hidalgo entre calle Pipila y calle Aldama, Unión Juárez</p>\r\n    <p><strong>Facebook:</strong> \r\n        <a href=\"https://www.facebook.com/share/19u9GQnQjb/?mibextid=LQQJ4d\" target=\"_blank\">\r\n            Colonial Campestre Chiapas\r\n        </a>\r\n    </p>\r\n</div>\r\n',NULL,NULL,5,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(939,NULL,38934,'Restaurante El Relicario','COMIDA',NULL,NULL,'../files/Productos/imagen/EMPRESA_38934/38934-9f383a.JPG',NULL,NULL,'<div class=\"content\">\r\n    <p><strong>Horario:</strong> 7:00 am - 11:00 pm</p>\r\n    <p><strong>Días:</strong> Lunes - Domingo</p>\r\n    <p><strong>Aforo:</strong> 100 personas</p>\r\n    <p><strong>Dirección:</strong> Santo Domingo, Carretera a Unión Juárez</p>\r\n    <p><strong>Facebook:</strong> \r\n        <a href=\"https://www.facebook.com/share/1AtiFWZpr2/?mibextid=LQQJ4d\" target=\"_blank\">\r\n            Restaurante “El Relicario”\r\n        </a>\r\n    </p>\r\n</div>\r\n',NULL,NULL,4,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(940,NULL,38934,'CONTACTANOS','&iexcl;Ponte en contacto con nosotros!',NULL,NULL,'../files/Productos/imagen/EMPRESA_38934/38934-98b34f.jpg',NULL,NULL,'Escr&iacute;benos para m&aacute;s informaci&oacute;n',NULL,NULL,1,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(941,NULL,38934,'UBICACI&Oacute;N',NULL,NULL,NULL,NULL,NULL,NULL,'.',NULL,NULL,0,1,'0000-00-00 00:00:00',NULL,NULL,'0000-00-00 00:00:00',0),
(942,NULL,38934,'Restaurante y Caba&ntilde;as Camino al Cielo','HOSPEDAJE',NULL,NULL,'../files/Productos/imagen/EMPRESA_38934/38934-115d13.jpg',NULL,NULL,'<div>\r\n    <h3>Horario:</h3>\r\n    <ul>\r\n        <li>9:00 am - 6:00 pm</li>\r\n        <li>Lunes-Domingo (temporada vacacional)</li>\r\n    </ul>\r\n    <h3>Detalles:</h3>\r\n    <ul>\r\n        <li>Aforo: 200 personas</li>\r\n        <li>6 cabañas</li>\r\n    </ul>\r\n    <h3>Precios de Cabañas:</h3>\r\n    <ul>\r\n        <li>$600</li>\r\n        <li>2 camas matrimoniales</li>\r\n        <li>Agua caliente</li>\r\n        <li>TV con cable</li>\r\n    </ul>\r\n    <p><strong>Dirección:</strong> Santo Domingo, carretera a Unión Juárez</p>\r\n    <p><strong>Facebook:</strong> \r\n        <a href=\"https://www.facebook.com/share/14xpXPrxJC/?mibextid=LQQJ4d\" target=\"_blank\">\r\n            Restaurante y Cabañas \"Camino al Cielo\"\r\n        </a>\r\n    </p>\r\n</div>\r\n',NULL,NULL,6,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(943,NULL,38934,'Atracciones C&oacute;rdova - Mirador El Rinc&oacute;n M&aacute;gico ','COMIDA',NULL,NULL,'../files/Productos/imagen/EMPRESA_38934/38934-a1920a.JPG',NULL,NULL,'<div>\r\n    <h3>Horarios:</h3>\r\n    <ul>\r\n        <li>8:00 am - 7:00 pm</li>\r\n        <li>Lunes-Domingo</li>\r\n    </ul>\r\n    <h3>Servicios:</h3>\r\n    <ul>\r\n        <li>2 Terrazas</li>\r\n        <li>Mirador</li>\r\n        <li>Servicio de cafetería y restaurante</li>\r\n        <li>Aforo: 100 personas</li>\r\n    </ul>\r\n    <p><strong>Dirección:</strong> Av. Alaska 140, 30880 Chis., Ejido Cordova Matazanos</p>\r\n</div>\r\n',NULL,NULL,5,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(944,NULL,38934,'Mirador y Restaurante El P&oacute;sito ','COMIDA',NULL,NULL,'../files/Productos/imagen/EMPRESA_38934/38934-de6ae0.JPG',NULL,NULL,'<div>\r\n    <h3>Horario:</h3>\r\n    <ul>\r\n        <li>8:00 am - 6:00 pm</li>\r\n        <li>Lunes-Domingo</li>\r\n    </ul>\r\n    <p><strong>Costo:</strong> $50 (independiente al consumo)</p>\r\n    <p><strong>Dirección:</strong> Avenida Juárez S/N, 30880 Córdova Matasanos, Chis.</p>\r\n    <p><strong>Facebook:</strong> \r\n        <a href=\"https://www.facebook.com/share/15Sm613cmL/?mibextid=LQQJ4d\" target=\"_blank\">\r\n            Mirador El Pósito\r\n        </a>\r\n    </p>\r\n</div>\r\n',NULL,NULL,6,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(945,NULL,38934,'Restaurante La Caba&ntilde;a ','COMIDA',NULL,NULL,'../files/Productos/imagen/EMPRESA_38934/38934-cea154.jpg',NULL,NULL,'<div>\r\n    <h3>Horarios:</h3>\r\n    <ul>\r\n        <li>9:00 am - 5:30 pm</li>\r\n        <li>Martes a domingo</li>\r\n    </ul>\r\n    <p><strong>Aforo:</strong> 100 personas</p>\r\n    <p><strong>Especialidad:</strong> pastas y empanadas</p>\r\n    <p><strong>Dirección:</strong> Fracción San Jerónimo, carretera a Unión Juárez</p>\r\n</div>\r\n',NULL,NULL,7,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(946,NULL,38934,'Parque El Bosquecito','HOSPEDAJE',NULL,NULL,'../files/Productos/imagen/EMPRESA_38934/38934-525103.jpg',NULL,NULL,'<div>\r\n    <h3>Horario:</h3>\r\n    <ul>\r\n        <li>7:00 am - 5:00 pm</li>\r\n        <li>Lunes-Domingo</li>\r\n    </ul>\r\n    <h3>Costos:</h3>\r\n    <ul>\r\n        <li>Entrada: $20</li>\r\n        <li>Por casa de campaña: $50 la noche</li>\r\n        <li>Renta de fogones: $50</li>\r\n    </ul>\r\n    <p><strong>Dirección:</strong> Ejido Talquian, Chiapas</p>\r\n    <p><strong>Facebook:</strong> \r\n        <a href=\"https://www.facebook.com/share/15S7hPqpCQ/?mibextid=LQQJ4d\" target=\"_blank\">\r\n            El Bosquecito\r\n        </a>\r\n    </p>\r\n</div>\r\n',NULL,NULL,7,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(947,NULL,38934,'Cafeter&iacute;a Donde Morayma','COMIDA',NULL,NULL,'../files/Productos/imagen/EMPRESA_38934/38934-232488.jpg',NULL,NULL,'<div>\r\n    <h3>Horario:</h3>\r\n    <ul>\r\n        <li>Viernes-Domingo: 9:00 am - 8:00 pm</li>\r\n    </ul>\r\n    <p><strong>Dirección:</strong> Av Ignacio Zaragoza entre calle Aldama y Calle Pipila</p>\r\n    <p><strong>Facebook:</strong> <em>No especificado</em></p>\r\n</div>\r\n',NULL,NULL,8,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(948,NULL,38934,'La Fazenda','HOSPEDAJE',NULL,NULL,'../files/Productos/imagen/EMPRESA_38934/38934-87b324.jpg',NULL,NULL,'<div>\r\n    <h3>Servicios y Tarifas:</h3>\r\n    <ul>\r\n        <li>6 habitaciones</li>\r\n        <li>Dobles: $1150</li>\r\n        <li>1 cama: $850</li>\r\n        <li>Cama king size: $1550</li>\r\n        <li>Servicio de cafetería</li>\r\n        <li>Desayunos con reservación*</li>\r\n        <li>Wifi</li>\r\n        <li>Agua caliente</li>\r\n    </ul>\r\n    <p><strong>Dirección:</strong> AV AMERICA Y, C. Lázaro Cárdenas, 30880 Unión Juárez, Chis.</p>\r\n    <p><strong>Facebook:</strong> \r\n        <a href=\"https://www.facebook.com/share/156rcpUCff/?mibextid=wwXIfr\" target=\"_blank\">\r\n            Hotel La Fazenda\r\n        </a>\r\n    </p>\r\n</div>\r\n',NULL,NULL,8,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(949,NULL,38934,'Restaurante Quinta Maria Regina ','COMIDA',NULL,NULL,'../files/Productos/imagen/EMPRESA_38934/38934-a79ed1.JPG',NULL,NULL,'<div>\r\n    <h3>Horario:</h3>\r\n    <ul>\r\n        <li>8:00 am - 6:00 pm</li>\r\n        <li>Jueves-Domingo (En temporada de vacaciones abrimos todos los días)</li>\r\n    </ul>\r\n    <p><strong>Facebook:</strong> \r\n        <a href=\"https://www.facebook.com/share/1WhDxPw9VY/?mibextid=wwXIfr\" target=\"_blank\">\r\n            Quinta Maria Regina-Of\r\n        </a>\r\n    </p>\r\n</div>\r\n',NULL,NULL,9,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(950,NULL,38934,'Sophie &ldquo;Cafe al Natural&rdquo;','COMIDA',NULL,NULL,'../files/Productos/imagen/EMPRESA_38934/38934-70db11.jpg',NULL,NULL,'<div>\r\n    <h3>Horarios:</h3>\r\n    <ul>\r\n        <li>Sábados y domingos: 13:00 pm - 10:30 pm</li>\r\n        <li>Lunes, miércoles y viernes: 3:00 pm - 10:30 pm <em>*temporada vacacional*</em></li>\r\n    </ul>\r\n    <p><strong>Dirección:</strong> Calle 5 de mayo, frente al parque central de Unión Juárez</p>\r\n    <p><strong>Facebook:</strong> \r\n        <a href=\"https://www.facebook.com\" target=\"_blank\">\r\n            Sophie “Café Al Natural”\r\n        </a>\r\n    </p>\r\n</div>\r\n',NULL,NULL,10,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(951,NULL,38934,'Resto Caf&eacute; &ldquo;Xalaj&rsquo;te&rdquo;','COMIDA',NULL,NULL,'../files/Productos/imagen/EMPRESA_38934/38934-e05aed.jpg',NULL,NULL,'<div>\r\n    <h3>Horarios:</h3>\r\n    <ul>\r\n        <li>Viernes-Domingo: 3:00 pm - 11:30 pm</li>\r\n        <li>Lunes: 5:00 pm - 11:00 pm</li>\r\n    </ul>\r\n    <p><strong>Dirección:</strong> avenida Juárez, frente al parque central</p>\r\n    <p><strong>Facebook:</strong> \r\n        <a href=\"https://www.facebook.com/share/1BEXjrHFqc/?mibextid=wwXIfr\" target=\"_blank\">\r\n            Resto Café Xalaj’te\r\n        </a>\r\n    </p>\r\n</div>\r\n',NULL,NULL,11,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(952,NULL,38934,'S&uacute;per Campero Uni&oacute;n Ju&aacute;rez ','COMIDA',NULL,NULL,'../files/Productos/imagen/EMPRESA_38934/38934-e69101.jpg',NULL,NULL,'<div>\r\n    <h3>Horario:</h3>\r\n    <ul>\r\n        <li>8:30 am - 5:00 pm</li>\r\n        <li>Lunes-Domingo</li>\r\n    </ul>\r\n    <p><strong>Dirección:</strong> Avenida Juárez</p>\r\n    <p><strong>Aforo:</strong> 20 personas</p>\r\n    <p><strong>Facebook:</strong> <em>No especificado</em></p>\r\n</div>\r\n',NULL,NULL,12,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(953,NULL,38934,'La P&eacute;rgola ','COMIDA',NULL,NULL,'../files/Productos/imagen/EMPRESA_38934/38934-20126b.jpg',NULL,NULL,'<div>\r\n    <h3>Horarios:</h3>\r\n    <ul>\r\n        <li>Lunes, miércoles y jueves: 9:00 am - 4:00 pm</li>\r\n        <li>Viernes y sábado: 9:00 am - 9:00 pm</li>\r\n        <li>Domingo: 9:00 am - 7:00 pm</li>\r\n    </ul>\r\n    <p><strong>Aforo:</strong> 30 personas</p>\r\n    <p><strong>Dirección:</strong> Avenida Hidalgo</p>\r\n</div>\r\n',NULL,NULL,13,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(954,NULL,38934,'Ja Tse Caf&eacute;','COMIDA',NULL,NULL,'../files/Productos/imagen/EMPRESA_38934/38934-394286.jpg',NULL,NULL,'<div>\r\n    <h3>Horario:</h3>\r\n    <ul>\r\n        <li>3:00 pm - 10:00 pm</li>\r\n        <li>Lunes-Domingo</li>\r\n    </ul>\r\n    <p><strong>Dirección:</strong> Ejido Córdova Matazanos</p>\r\n    <p><strong>Aforo:</strong> 60 personas</p>\r\n    <p><strong>Facebook:</strong> \r\n        <a href=\"https://www.facebook.com/share/15PtRBDJzG/?mibextid=wwXIfrh\" target=\"_blank\">\r\n            Ja Tse Café\r\n        </a>\r\n    </p>\r\n</div>',NULL,NULL,14,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(955,NULL,38934,'Dinocrepas &amp; Dinobebidas ','COMIDA',NULL,NULL,'../files/Productos/imagen/EMPRESA_38934/38934-d6d29d.JPG',NULL,NULL,'<div>\r\n    <h3>Horario:</h3>\r\n    <ul>\r\n        <li>Jueves a Lunes: 07:00 pm - 10:30 pm</li>\r\n    </ul>\r\n    <p><strong>Dirección:</strong> Av Francisco Villa, Ejido Once de Abril, frente al lava autos Rodríguez, cuadra y media arriba de la escuela primaria</p>\r\n    <p><strong>Aforo:</strong> 30 personas</p>\r\n    <p><strong>Facebook:</strong> \r\n        <a href=\"https://www.facebook.com/profile.php?id=100090733912895&mibextid=ZbWKwL\" target=\"_blank\">\r\n            Dinocrepas &amp; Dinobebidas\r\n        </a>\r\n    </p>\r\n</div>',NULL,NULL,15,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(956,NULL,38934,'Cafeter&iacute;a T&rsquo; Kape Tat','COMIDA',NULL,NULL,'../files/Productos/imagen/EMPRESA_38934/38934-a6256d.jpg',NULL,NULL,'<div>\r\n    <h3>Horarios:</h3>\r\n    <ul>\r\n        <li>4:00 pm - 10:00 pm</li>\r\n        <li>Martes-Domingo</li>\r\n    </ul>\r\n    <p><strong>Dirección:</strong> Ejido Cordova Matazanos, Av. Alaska, Calle Juárez</p>\r\n    <p><strong>Aforo:</strong> 50 personas</p>\r\n    <p><strong>Facebook:</strong> <em>Cafetería T’Kape Tat</em></p>\r\n</div>',NULL,NULL,16,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(957,NULL,38934,'Mirador &ldquo;El Barquito&rdquo;','COMIDA',NULL,NULL,'../files/Productos/imagen/EMPRESA_38934/38934-ef35df.JPG',NULL,NULL,'<div>\r\n    <h3>Servicio de restaurante</h3>\r\n    <h4>Horarios:</h4>\r\n    <ul>\r\n        <li>9:00 am - 7:00 pm</li>\r\n        <li>Lunes-Domingo</li>\r\n    </ul>\r\n    <p><strong>Aforo:</strong> 30 personas</p>\r\n    <p><strong>Dirección:</strong> Ejido Córdova Matazanos</p>\r\n</div>\r\n',NULL,NULL,17,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(958,NULL,38934,'Restaurante-Mirador-Hotel La Suiza','HOSPEDAJE',NULL,NULL,'../files/Productos/imagen/EMPRESA_38934/38934-f75beb.JPG',NULL,NULL,'<div>\r\n    <h3>Horario:</h3>\r\n    <ul>\r\n        <li>9:00 am - 6:00 pm</li>\r\n        <li>Lunes-Domingo</li>\r\n    </ul>\r\n    <p><strong>Aforo:</strong> (No especificado)</p>\r\n    <p><strong>Dirección:</strong> Carretera Unión Juárez-Córdova</p>\r\n    <p><strong>Facebook:</strong> \r\n        <a href=\"https://www.facebook.com/share/19iF9AyxyS/?mibextid=wwXIfr\" target=\"_blank\">\r\n            La Suiza Hotel-Mirador y Restaurante\r\n        </a>\r\n    </p>\r\n</div>\r\n',NULL,NULL,10,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(959,NULL,38934,'Restaurante &ldquo;El Laurel&rdquo;','COMIDA',NULL,NULL,'../files/Productos/imagen/EMPRESA_38934/38934-61aa4a.jpg',NULL,NULL,'<div>\r\n    <h3>Horario:</h3>\r\n    <ul>\r\n        <li>9:00 am - 7:00 pm</li>\r\n        <li>Lunes-Domingo</li>\r\n    </ul>\r\n    <p><strong>Aforo:</strong> 50 personas</p>\r\n    <p><strong>Dirección:</strong> Entrada a Unión Juárez</p>\r\n    <p><strong>Facebook:</strong> \r\n        <a href=\"https://www.facebook.com/share/1GV6EzmAnY/?mibextid=wwXIfr\" target=\"_blank\">\r\n            Restaurante El Laurel\r\n        </a>\r\n    </p>\r\n</div>\r\n',NULL,NULL,19,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(960,NULL,38934,'Hospedaje La Casa de Don Luis','HOSPEDAJE',NULL,NULL,'../files/Productos/imagen/EMPRESA_38934/38934-5ca2a8.jpg',NULL,NULL,'<div class=\"content\">\r\n    <h3>¿QUÉ ES LA CASA DE DON LUIS?</h3>\r\n    <p>\r\n        Es una acogedora y cómoda Cabaña, ubicada en el corazón de Unión Juárez,\r\n        a unos cuantos pasos del Centro Histórico y muy cerca de todos los negocios principales.\r\n    </p>\r\n\r\n    <h4>LA CABAÑA CUENTA CON:</h4>\r\n    <ul>\r\n        <li>Una habitación en planta baja con cama King Size y un balcón.</li>\r\n        <li>Una habitación en planta alta con una cama Queen y su balcón.</li>\r\n        <li>En la sala, un sofá cama matrimonial.</li>\r\n        <li>\r\n            Cocineta con cristalería, frigobar, horno de microondas y cafetera \r\n            (les dejamos filtros desechables).\r\n        </li>\r\n        <li>TV por cable</li>\r\n        <li>Agua caliente con regadera eléctrica</li>\r\n        <li>WIFI</li>\r\n    </ul>\r\n\r\n    <p><em>Horario de entrada: 3:00 PM &mdash; Horario de salida: 1:00 PM del siguiente día</em></p>\r\n\r\n    <h4>Reserva a los Teléfonos:</h4>\r\n    <ul>\r\n        <li>9621101977</li>\r\n        <li>9621021504</li>\r\n    </ul>\r\n\r\n    <p>\r\n        <em>\r\n            PARA RESERVAR TU FECHA, TE ENVIAMOS UN NÚMERO DE TARJETA Y NOS DEPOSITAS\r\n            EL 50% DE ANTICIPO, EN LAS PRÓXIMAS 24 HRS. ¡GRACIAS!\r\n        </em>\r\n    </p>\r\n\r\n    <p><strong>Dirección:</strong> Avenida Juárez, a una cuadra del Parque Central</p>\r\n\r\n    <p>\r\n        <strong>Facebook:</strong>\r\n        <a href=\"https://www.facebook.com/share/153e3uHcGK/?mibextid=wwXIfr\" target=\"_blank\">\r\n            La Casa de Don Luis\r\n        </a>\r\n    </p>\r\n</div>\r\n',NULL,NULL,9,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL),
(961,NULL,38934,'Restaurante Esquipulas','COMIDA',NULL,NULL,'../files/Productos/imagen/EMPRESA_38934/38934-cfa4c2.jpg',NULL,NULL,'<div>\r\n    <h3>Horarios:</h3>\r\n    <ul>\r\n        <li>9:00 am - 8:00 pm</li>\r\n        <li>Lunes-Domingo</li>\r\n    </ul>\r\n    <p><strong>Aforo:</strong> 55 personas</p>\r\n    <p><strong>Dirección:</strong> Avenida Hidalgo, a un costado de Tienda Neto</p>\r\n    <p><strong>Facebook:</strong> \r\n        <a href=\"https://www.facebook.com/share/155Y9pAAoN/?mibextid=wwXIfr\" target=\"_blank\">\r\n            Restaurante Esquipulas\r\n        </a>\r\n    </p>\r\n</div>\r\n',NULL,NULL,0,1,'0000-00-00 00:00:00',NULL,NULL,NULL,NULL);

/*Table structure for table `WEBContactoMensajes` */

DROP TABLE IF EXISTS `WEBContactoMensajes`;

CREATE TABLE `WEBContactoMensajes` (
  `IDWEBCONTACTOMENSAJE` int(11) NOT NULL AUTO_INCREMENT,
  `IDEMPRESA` int(11) NOT NULL,
  `WCMNOMBRECOMPLETO` varchar(450) NOT NULL,
  `WCMCORREO` varchar(250) NOT NULL,
  `WCMNUMEROTELEFONICO` varchar(250) NOT NULL,
  `WCMMENSAJE` varchar(750) NOT NULL,
  `REGFECHA` datetime DEFAULT NULL,
  PRIMARY KEY (`IDWEBCONTACTOMENSAJE`)
) ENGINE=InnoDB AUTO_INCREMENT=68 DEFAULT CHARSET=latin1 COLLATE=latin1_spanish_ci;

/*Data for the table `WEBContactoMensajes` */

insert  into `WEBContactoMensajes`(`IDWEBCONTACTOMENSAJE`,`IDEMPRESA`,`WCMNOMBRECOMPLETO`,`WCMCORREO`,`WCMNUMEROTELEFONICO`,`WCMMENSAJE`,`REGFECHA`) values 
(3,1217,'Alejandro Calder&oacute;n','calderoncastilloalejandro@gmail.com','9616105465','sdfsdfsfsfdsdfsdfs\r\ndf\r\ns\r\ndf\r\nsdf',NULL),
(5,1273,'Yair Chirino del Solar','jachiso@gmail.com','9999036537','Probando el formulario de mensajes.\r\nSaludos.',NULL),
(7,1116,'Alfonso','fonsusgn@gmail.com','98763423132','FACEBOOK CONTACTO   -     |   Giro: Jugueter&iacute;as',NULL),
(8,1116,'Alfonso','fonsusgn@gmail.com','','XENIO PAGINA WEB   -     |  Asunto: Asunto prueba   |  Giro: Papeler&iacute;as   |  Mensaje: Mensaje xenio 1',NULL),
(9,1116,'Alfonso','fonsusgn@gmail.com','9766501','FACEBOOK CONTACTO   -     |   Giro: Jugueter&iacute;as',NULL),
(10,71,'Alfonso','fonsusgn@gmail.com','564152','XENIO PAGINA WEB   -     |  Empresa: Sahana   |  Tipo servicio: Desarrollo a medida   |  Mensaje: ',NULL),
(11,71,'Alfonso','fonsusgn@gmail.com','564152','XENIO EMPRESA WEB   -     |  Empresa: Sahana   |  Tipo servicio: Marketing digital   |  Mensaje: ',NULL),
(12,1116,'Alfonso','fonsusgn@gmail.com','564152','XENIO EMPRESA WEB   -     |  Empresa: Sahana   |  Tipo servicio: Sistema ERP   |  Mensaje: ',NULL),
(13,829,'Sabina Bergstrom DVM','vyoumans19@hotmail.com','16237669567','user-centric',NULL),
(14,829,'Wanda O&#039;Conner','suecrist@yahoo.com','17587167345','Multi-layered',NULL),
(15,829,'Myrhge Spross','contacto@cdht.mx','5541511204','Buenas tardes, me interesa conseguir sus variedades de caf&eacute;, por lo que le agradecer&eacute; me haga saber aproximadamente su capacidad de producci&oacute;n mensual ya que requiero en promedio 5 toneladas mensuales. ',NULL),
(18,829,'Jerrold Mueller','petetriggs@virginmedia.com','10719822548','Awesome','2020-06-23 02:03:23'),
(19,829,'Emory Ratke','fish-2739.n@ezweb.ne.jp','14708832782','Nevada','2020-06-24 01:38:10'),
(20,829,'Ms. Melba Rath','masterlocksmiths@shaw.ca','15367110634','context-sensitive','2020-06-24 19:51:51'),
(21,829,'Dashawn Muller','xshelleyy@yahoo.com','11087874532','SQL','2020-06-25 01:20:09'),
(22,71,'ccccccccc','aaaaa@aaaa','444444','ghnfgbtfgbgfgv','2020-06-25 19:17:30'),
(23,829,'Mona Paucek','radarink@windstream.net','19862364694','enable','2020-06-25 23:35:43'),
(24,829,'Claudia Harris','raeastman@cox.net','11939204882','Berkshire','2020-06-26 02:38:03'),
(25,829,'Dr. Angelita Murphy','abrianna.boggs@aol.com','18544659916','Paradigm','2020-06-26 14:41:31'),
(26,829,'asdasdasd','jcc@gmail.com','asdasdasd','asdasdasdasdasd','2020-07-04 12:07:24'),
(27,829,'Juwan Cormier','kareem@alkallacpa.com','14363781650','deploy','2020-07-09 17:58:25'),
(28,829,'Adolphus Brakus','wim.wijna@chep.com','19370325824','invoice','2020-07-09 18:01:18'),
(29,829,'Mr. Keanu Ruecker','michaela.savi@yahoo.com','16585331119','fuchsia','2020-07-12 14:48:07'),
(30,829,'Enrique Rodr&iacute;guez','kikonut12@hotmail.com','5510754953','Me interesa su producto, somos una cooperativa en la CDMX.\r\n&quot;La Sexta Declaraci&oacute;n\r\nFusi&oacute;n GastroCultural&quot;\r\nA partir de qu&eacute; cantidad de producto env&iacute;an a la CDMX.','2020-07-13 14:35:56'),
(31,829,'Dino Metz','detralc@yahoo.com','10006677068','Specialist','2020-07-15 07:00:26'),
(32,829,'Christine Bernhard DDS','leannhilton@hiltonmgmt.com','12148860547','black','2020-07-18 16:25:34'),
(33,1328,'USIEL','UZI_41@HOTMAIL.COM','9621837224','COTIZACION PARA EVENTO ESPECIAL!','2020-08-04 18:16:21'),
(34,1328,'USIEL','UZI_41@HOTMAIL.COM','9621837224','HBHBVHJ','2020-08-04 18:25:25'),
(35,1328,'Alejandro Calder&oacute;n','calderoncastilloalejandro@gmail.com','9616105465','Mensaje enviado desde la pagina web','2020-08-05 18:29:23'),
(36,829,'Alejandro Calder&oacute;n','calderoncastilloalejandro@gmail.com','9616105465','VSDFSDFSDFSDF\r\nSD\r\nF\r\nSDF\r\nS\r\nDF','2020-08-07 20:09:56'),
(37,1116,'Punto tuxtleco','karmenlc20@hotmail.com','','XENIO PAGINA WEB   -     |  Asunto: Precio del paquete de sistema   |  Giro: Consumo local   |  Mensaje: ','2020-08-25 10:51:39'),
(38,829,'MARICRUZ SAMAYOA P&Eacute;REZ ','maricruz1218@hotmail.com','9617088768','BUEN D&Iacute;A. ME INTERESA EL PRODUCTO. SI ES TAN AMABLE DE DARME INFORMACI&Oacute;N POR FAVOR.                                     \r\n  PRECIO.                                               \r\n A PARTIR DE QUE CANTIDAD  HACEN EL ENV&Iacute;O.        A TUXTLA GUTI&Eacute;RREZ. ','2020-09-04 08:34:39'),
(39,1116,'','','','XENIO PAGINA WEB   -     |  Asunto:    |  Giro:    |  Mensaje: ','2021-02-05 14:31:24'),
(40,1116,'dth','srthss1qsdfgs@dfd.com','','XENIO PAGINA WEB   -     |  Asunto: cualquiera   |  Giro: Prueba   |  Mensaje: supv','2021-02-05 14:31:54'),
(41,1116,'dth','srthss1qsdfgs@dfd.com','','XENIO PAGINA WEB   -     |  Asunto: cualquiera   |  Giro: Prueba   |  Mensaje: supv','2021-02-05 14:31:56'),
(42,1116,'dth','srthss1qsdfgs@dfd.com','','XENIO PAGINA WEB   -     |  Asunto: cualquiera   |  Giro: Prueba   |  Mensaje: supv','2021-02-05 14:31:57'),
(43,1116,'dth','srthss1qsdfgs@dfd.com','','XENIO PAGINA WEB   -     |  Asunto: cualquiera   |  Giro: Prueba   |  Mensaje: supv','2021-02-05 14:31:57'),
(44,1116,'dth','srthss1qsdfgs@dfd.com','','XENIO PAGINA WEB   -     |  Asunto: cualquiera   |  Giro: Prueba   |  Mensaje: supv','2021-02-05 14:31:58'),
(45,1116,'dth','srthss1qsdfgs@dfd.com','','XENIO PAGINA WEB   -     |  Asunto: cualquiera   |  Giro: Prueba   |  Mensaje: supv','2021-02-05 14:31:58'),
(46,1116,'dth','srthss1qsdfgs@dfd.com','','XENIO PAGINA WEB   -     |  Asunto: cualquiera   |  Giro: Prueba   |  Mensaje: supv','2021-02-05 14:31:58'),
(47,1116,'dth','srthss1qsdfgs@dfd.com','','XENIO PAGINA WEB   -     |  Asunto: cualquiera   |  Giro: Prueba   |  Mensaje: supv','2021-02-05 14:31:58'),
(48,1116,'dth','srthss1qsdfgs@dfd.com','','XENIO PAGINA WEB   -     |  Asunto: cualquiera   |  Giro: Prueba   |  Mensaje: supv','2021-02-05 14:35:21'),
(49,1116,'dth','srthss1qsdfgs@dfd.com','','XENIO PAGINA WEB   -     |  Asunto: cualquiera   |  Giro: Prueba   |  Mensaje: supv','2021-02-05 14:38:52'),
(50,1116,'dth','srthss1qsdfgs@dfd.com','','XENIO PAGINA WEB   -     |  Asunto: cualquiera   |  Giro: Prueba   |  Mensaje: supv','2021-02-05 14:42:31'),
(51,1116,'dth','srthss1qsdfgs@dfd.com','','XENIO PAGINA WEB   -     |  Asunto: cualquiera   |  Giro: Prueba   |  Mensaje: supv','2021-02-05 14:51:11'),
(52,1116,'Aa','lexadj@hotmail.com','9616105465','XENIO EMPRESA WEB   -     |  Empresa: Cxx   |  Tipo servicio: Desarrollo a medida   |  Mensaje: ','2021-02-19 19:16:51'),
(53,829,'Jose Alejandro','lexadj@hotmail.com','12121','asdasdasdadsasd\r\nasd\r\na\r\nsd\r\nasd\r\n','2021-02-25 17:03:55'),
(54,7027,'hola','jachiso@gmail.com','9999036537','Saludos','2021-04-10 12:15:50'),
(55,7027,'Monica Ivette Trujillo bar&oacute;n','dratrujillob@gmail.com','6622759170','Me gustar&iacute;a recibir asesor&iacute;a sobre el aviso de funcionamiento y publicidad ','2021-05-02 15:30:33'),
(56,7027,'LIC. LOURDES M&Eacute;RIDA','gassatramites@gmail.com','5571139919','sssssssss','2021-05-06 12:41:00'),
(57,71,'Yair Chirino del Solar','jachiso@gmail.com','9613344756','sdfsdf','2021-06-02 19:46:28'),
(58,7027,'Itzel G&oacute;mez ','itzelgoro24@gmail.com','9613310674','Abrir&eacute; mi consultorio Dental as&iacute; q me gustar&iacute;a m&aacute;s informaci&oacute;n para el permiso de COFEPRIS','2021-09-02 08:38:57'),
(59,7027,'Eduardo ','ronsonochoaleon@gmail.com','9611345778','Me gustar&iacute;a conocer los costos y aclarar algunas dudas sobre los documentos a entregarles y como maneran estos documentos personales. ','2021-10-23 03:50:36'),
(60,7027,'gassa cofepris ','lourdesmeridao@gmail.com','961145822','inf','2021-11-04 10:03:53'),
(61,829,'GEORGETTE LUDEWIG ORTIZ','spiritpremiun@yahoo.com','5563582943','precio en verde','2021-11-22 10:40:37'),
(62,7027,'Jose David G&oacute;mez Rangel','oncomed791105@hotmail.com','2721390341','Informes, contactarme de preferencia v&iacute;a whatsapp','2021-12-04 08:46:06'),
(63,829,'dsdffsdfssdfsdf','fsdfsdf@gmail.com','sdfsdf335345','dfdfg\r\ndfg\r\ndfg','2022-05-03 11:31:12'),
(64,829,'Armond','armondcohen@gmail.com','5555051234','Buen d&iacute;a, espero que se encuentren bien.\r\n\r\n&iquest;Cuanto tiempo se tardan en hacer el envio a la CDMX?\r\n\r\nSaludos.','2022-12-25 10:47:41'),
(65,1328,'eliel ','AUXOPERMTY3@MET.COM.MX','8331440072','Solicitud de facturaci&oacute;n ','2023-03-27 13:02:41'),
(66,1217,'Alejandra Robles Figueroa','arf0491@hotmail.com','9612689998','Buen d&iacute;a deseo informes sobre argollas de matrimonio, que puedan estar listas antes de 16 de febrero','2024-01-31 09:26:15'),
(67,1217,'Rosa Nelly cruz perez','nelly1904@live.com.mx','9611550947','Buen d&iacute;a busco anillos churumbelas por favor ','2024-11-12 02:01:22');

/*Table structure for table `WEBMenu` */

DROP TABLE IF EXISTS `WEBMenu`;

CREATE TABLE `WEBMenu` (
  `IDMENU` int(11) NOT NULL AUTO_INCREMENT,
  `IDMENUORIGEN` int(11) DEFAULT NULL,
  `IDEMPRESA` int(11) DEFAULT NULL,
  `IDMENUPADRE` int(11) DEFAULT NULL,
  `IDMENUESTATUS` int(11) DEFAULT NULL,
  `IDMENUTIPO` int(11) DEFAULT 1,
  `MENVISIBLE` varchar(35) DEFAULT '1',
  `MENTITULO` varchar(150) NOT NULL,
  `MENTEXTO` text DEFAULT NULL,
  `MENINICIO` int(2) DEFAULT 0,
  `MENICONO` varchar(222) DEFAULT NULL,
  `MENRUTACARPETA` text DEFAULT NULL,
  `MENIMAGEN` varchar(200) DEFAULT NULL,
  `MENLINK` text DEFAULT NULL,
  `MENORDEN` int(11) NOT NULL DEFAULT 0,
  `MENFECHA` datetime DEFAULT current_timestamp(),
  `REGFECHA` datetime DEFAULT NULL,
  `REGIDEMPLEADO` int(11) DEFAULT NULL,
  `MENCANTIDADPERSONASMAX` int(11) DEFAULT NULL,
  `MENCANTIDADPERSONASRESERVA` int(11) DEFAULT NULL,
  `MENCANTIDADPERSONASMIN` int(11) DEFAULT NULL,
  PRIMARY KEY (`IDMENU`),
  KEY `IDEMPRESA` (`IDEMPRESA`),
  KEY `IDMENUPADRE` (`IDMENUPADRE`),
  KEY `IDMENUTIPO` (`IDMENUTIPO`),
  CONSTRAINT `WEBMenu_ibfk_1` FOREIGN KEY (`IDEMPRESA`) REFERENCES `ADMEmpresa` (`IDEMPRESA`),
  CONSTRAINT `WEBMenu_ibfk_2` FOREIGN KEY (`IDMENUPADRE`) REFERENCES `WEBMenu` (`IDMENU`),
  CONSTRAINT `WEBMenu_ibfk_3` FOREIGN KEY (`IDMENUTIPO`) REFERENCES `WEBMenuTipo` (`IDMENUTIPO`)
) ENGINE=InnoDB AUTO_INCREMENT=821 DEFAULT CHARSET=latin1 COLLATE=latin1_spanish_ci;

/*Data for the table `WEBMenu` */

insert  into `WEBMenu`(`IDMENU`,`IDMENUORIGEN`,`IDEMPRESA`,`IDMENUPADRE`,`IDMENUESTATUS`,`IDMENUTIPO`,`MENVISIBLE`,`MENTITULO`,`MENTEXTO`,`MENINICIO`,`MENICONO`,`MENRUTACARPETA`,`MENIMAGEN`,`MENLINK`,`MENORDEN`,`MENFECHA`,`REGFECHA`,`REGIDEMPLEADO`,`MENCANTIDADPERSONASMAX`,`MENCANTIDADPERSONASRESERVA`,`MENCANTIDADPERSONASMIN`) values 
(121,NULL,829,NULL,NULL,1,'1','HOME','Inicio des',1,NULL,NULL,NULL,NULL,1,'2022-05-03 11:13:51','2022-05-03 11:13:51',623,NULL,NULL,NULL),
(122,NULL,829,NULL,NULL,1,'1','QUIENES SOMOS',NULL,NULL,NULL,NULL,NULL,NULL,2,'2020-05-27 12:01:32','2020-05-27 12:01:32',855,NULL,NULL,NULL),
(153,NULL,829,NULL,NULL,1,'1','UBICACI&Oacute;N',NULL,NULL,NULL,NULL,NULL,NULL,3,'2020-05-16 20:20:56','2020-05-16 20:20:56',855,NULL,NULL,NULL),
(154,NULL,829,NULL,NULL,1,'1','CONTACTO',NULL,NULL,NULL,NULL,NULL,NULL,4,'2020-05-25 19:04:02','2020-05-25 19:04:02',855,NULL,NULL,NULL),
(498,121,1217,NULL,NULL,1,'1','INICIO','Inicio des',NULL,NULL,NULL,NULL,NULL,1,'2020-05-29 17:37:28',NULL,NULL,NULL,NULL,NULL),
(499,122,1217,NULL,NULL,1,'1','QUIENES SOMOS',NULL,NULL,NULL,NULL,NULL,NULL,2,'2020-05-29 17:37:28',NULL,NULL,NULL,NULL,NULL),
(500,153,1217,NULL,NULL,1,'1','UBICACI&Oacute;N',NULL,NULL,NULL,NULL,NULL,NULL,3,'2020-05-29 17:37:28',NULL,NULL,NULL,NULL,NULL),
(501,154,1217,NULL,NULL,1,'1','CONTACTO',NULL,NULL,NULL,NULL,NULL,NULL,4,'2020-05-29 17:37:28',NULL,NULL,NULL,NULL,NULL),
(502,121,1273,NULL,NULL,1,'1','INICIO','Inicio des',1,NULL,NULL,NULL,NULL,1,'2020-06-09 00:02:03','2020-06-09 00:02:03',858,NULL,NULL,NULL),
(503,122,1273,NULL,NULL,1,'1','QUIENES SOMOS',NULL,NULL,NULL,NULL,NULL,NULL,2,'2020-06-09 15:07:30','2020-06-09 15:07:30',858,NULL,NULL,NULL),
(504,153,1273,NULL,NULL,1,'1','UBICACI&Oacute;N',NULL,NULL,NULL,NULL,NULL,NULL,3,'2020-06-08 23:39:46',NULL,NULL,NULL,NULL,NULL),
(505,154,1273,NULL,NULL,1,'1','&iexcl;CONTACTANOS!',NULL,NULL,NULL,NULL,NULL,NULL,4,'2020-06-09 00:23:43','2020-06-09 00:23:43',858,NULL,NULL,NULL),
(509,121,777,NULL,NULL,1,'1','INICIO','Inicio des',1,NULL,NULL,NULL,NULL,1,'2020-06-13 10:04:16',NULL,NULL,NULL,NULL,NULL),
(510,122,777,NULL,NULL,1,'1','QUIENES SOMOS',NULL,NULL,NULL,NULL,NULL,NULL,2,'2020-06-13 10:04:16',NULL,NULL,NULL,NULL,NULL),
(511,153,777,NULL,NULL,1,'1','UBICACI&Oacute;N',NULL,NULL,NULL,NULL,NULL,NULL,3,'2020-06-13 10:04:16',NULL,NULL,NULL,NULL,NULL),
(512,154,777,NULL,NULL,1,'1','CONTACTO',NULL,NULL,NULL,NULL,NULL,NULL,4,'2020-06-13 10:04:16',NULL,NULL,NULL,NULL,NULL),
(516,121,1283,NULL,NULL,1,'1','INICIO','Inicio des',1,NULL,NULL,NULL,NULL,1,'2020-06-13 13:44:02',NULL,NULL,NULL,NULL,NULL),
(517,122,1283,NULL,NULL,1,'1','QUIENES SOMOS',NULL,NULL,NULL,NULL,NULL,NULL,2,'2020-06-13 13:44:02',NULL,NULL,NULL,NULL,NULL),
(518,153,1283,NULL,NULL,1,'1','UBICACI&Oacute;N',NULL,NULL,NULL,NULL,NULL,NULL,3,'2020-06-13 13:44:02',NULL,NULL,NULL,NULL,NULL),
(519,154,1283,NULL,NULL,1,'1','CONTACTO',NULL,NULL,NULL,NULL,NULL,NULL,4,'2020-06-13 13:44:02',NULL,NULL,NULL,NULL,NULL),
(520,121,831,NULL,NULL,1,'1','INICIO','Inicio des',1,NULL,NULL,NULL,NULL,1,'2020-06-22 17:48:43',NULL,NULL,NULL,NULL,NULL),
(521,122,831,NULL,NULL,1,'1','QUIENES SOMOS',NULL,NULL,NULL,NULL,NULL,NULL,2,'2020-06-22 17:48:43',NULL,NULL,NULL,NULL,NULL),
(522,153,831,NULL,NULL,1,'1','UBICACI&Oacute;N',NULL,NULL,NULL,NULL,NULL,NULL,3,'2020-06-22 17:48:43',NULL,NULL,NULL,NULL,NULL),
(523,154,831,NULL,NULL,1,'1','CONTACTO',NULL,NULL,NULL,NULL,NULL,NULL,4,'2020-06-22 17:48:43',NULL,NULL,NULL,NULL,NULL),
(527,121,1294,NULL,NULL,1,'1','INICIO','Inicio des',1,NULL,NULL,NULL,NULL,1,'2020-06-22 18:17:41',NULL,NULL,NULL,NULL,NULL),
(528,122,1294,NULL,NULL,1,'1','QUIENES SOMOS',NULL,NULL,NULL,NULL,NULL,NULL,2,'2020-06-22 18:17:41',NULL,NULL,NULL,NULL,NULL),
(529,153,1294,NULL,NULL,1,'1','UBICACI&Oacute;N',NULL,NULL,NULL,NULL,NULL,NULL,3,'2020-06-22 18:17:41',NULL,NULL,NULL,NULL,NULL),
(530,154,1294,NULL,NULL,1,'1','CONTACTO',NULL,NULL,NULL,NULL,NULL,NULL,4,'2020-06-22 18:17:41',NULL,NULL,NULL,NULL,NULL),
(548,121,1296,NULL,NULL,1,'1','INICIO','Inicio des',1,NULL,NULL,NULL,NULL,1,'2020-06-22 19:43:52',NULL,NULL,NULL,NULL,NULL),
(549,122,1296,NULL,NULL,1,'1','QUIENES SOMOS',NULL,NULL,NULL,NULL,NULL,NULL,2,'2020-06-22 19:43:52',NULL,NULL,NULL,NULL,NULL),
(550,153,1296,NULL,NULL,1,'1','UBICACI&Oacute;N',NULL,NULL,NULL,NULL,NULL,NULL,3,'2020-06-22 19:43:52',NULL,NULL,NULL,NULL,NULL),
(551,154,1296,NULL,NULL,1,'1','CONTACTO',NULL,NULL,NULL,NULL,NULL,NULL,4,'2020-06-22 19:43:52',NULL,NULL,NULL,NULL,NULL),
(552,121,71,NULL,NULL,1,'1','INICIO','Inicio des',1,NULL,NULL,NULL,NULL,1,'2020-08-06 14:27:41','2020-08-06 14:27:41',171,NULL,NULL,NULL),
(553,122,71,NULL,NULL,1,'1','QUIENES SOMOS',NULL,NULL,NULL,NULL,NULL,NULL,2,'2020-06-23 12:03:03',NULL,NULL,NULL,NULL,NULL),
(554,153,71,NULL,NULL,1,'1','UBICACI&Oacute;N',NULL,NULL,NULL,NULL,NULL,NULL,3,'2021-06-02 19:29:27','2021-06-02 19:29:27',171,NULL,NULL,NULL),
(555,154,71,NULL,NULL,1,'1','CONTACTO',NULL,NULL,NULL,NULL,NULL,NULL,4,'2020-06-23 12:03:03',NULL,NULL,NULL,NULL,NULL),
(598,121,1325,NULL,NULL,1,'1','INICIO','Inicio des',1,NULL,NULL,NULL,NULL,1,'2020-06-23 12:58:50',NULL,NULL,NULL,NULL,NULL),
(599,122,1325,NULL,NULL,1,'1','QUIENES SOMOS',NULL,NULL,NULL,NULL,NULL,NULL,2,'2020-06-23 12:58:50',NULL,NULL,NULL,NULL,NULL),
(600,153,1325,NULL,NULL,1,'1','UBICACI&Oacute;N',NULL,NULL,NULL,NULL,NULL,NULL,3,'2020-06-23 12:58:50',NULL,NULL,NULL,NULL,NULL),
(601,154,1325,NULL,NULL,1,'1','CONTACTO',NULL,NULL,NULL,NULL,NULL,NULL,4,'2020-06-23 12:58:50',NULL,NULL,NULL,NULL,NULL),
(602,121,1047,NULL,NULL,1,'1','INICIO','Inicio des',1,NULL,NULL,NULL,NULL,1,'2020-07-14 11:09:08',NULL,NULL,NULL,NULL,NULL),
(603,122,1047,NULL,NULL,1,'1','QUIENES SOMOS',NULL,NULL,NULL,NULL,NULL,NULL,2,'2020-07-14 11:09:08',NULL,NULL,NULL,NULL,NULL),
(604,153,1047,NULL,NULL,1,'1','UBICACI&Oacute;N',NULL,NULL,NULL,NULL,NULL,NULL,3,'2020-07-14 11:09:08',NULL,NULL,NULL,NULL,NULL),
(605,154,1047,NULL,NULL,1,'1','CONTACTO',NULL,NULL,NULL,NULL,NULL,NULL,4,'2020-07-14 11:09:08',NULL,NULL,NULL,NULL,NULL),
(609,121,1328,NULL,NULL,1,'1','INICIO','Inicio des',1,NULL,NULL,NULL,NULL,1,'2020-07-14 12:25:03',NULL,NULL,NULL,NULL,NULL),
(610,122,1328,NULL,NULL,1,'1','QUIENES SOMOS',NULL,NULL,NULL,NULL,NULL,NULL,2,'2020-07-14 12:25:03',NULL,NULL,NULL,NULL,NULL),
(611,153,1328,NULL,NULL,1,'1','UBICACI&Oacute;N',NULL,NULL,NULL,NULL,NULL,NULL,3,'2020-07-14 12:25:03',NULL,NULL,NULL,NULL,NULL),
(612,154,1328,NULL,NULL,1,'1','CONTACTO',NULL,NULL,NULL,NULL,NULL,NULL,4,'2020-07-14 12:25:03',NULL,NULL,NULL,NULL,NULL),
(616,121,840,NULL,NULL,1,'1','INICIO','Inicio des',1,NULL,NULL,NULL,NULL,1,'2020-07-17 20:53:16',NULL,NULL,NULL,NULL,NULL),
(617,122,840,NULL,NULL,1,'1','QUIENES SOMOS',NULL,NULL,NULL,NULL,NULL,NULL,2,'2020-07-17 20:53:16',NULL,NULL,NULL,NULL,NULL),
(618,153,840,NULL,NULL,1,'1','UBICACI&Oacute;N',NULL,NULL,NULL,NULL,NULL,NULL,3,'2020-07-17 20:53:16',NULL,NULL,NULL,NULL,NULL),
(619,154,840,NULL,NULL,1,'1','CONTACTO',NULL,NULL,NULL,NULL,NULL,NULL,4,'2020-07-17 20:53:16',NULL,NULL,NULL,NULL,NULL),
(620,121,1340,NULL,NULL,1,'1','INICIO','Inicio des',1,NULL,NULL,NULL,NULL,1,'2020-08-03 17:34:47',NULL,NULL,NULL,NULL,NULL),
(621,122,1340,NULL,NULL,1,'1','QUIENES SOMOS',NULL,NULL,NULL,NULL,NULL,NULL,2,'2020-08-03 17:34:47',NULL,NULL,NULL,NULL,NULL),
(622,153,1340,NULL,NULL,1,'1','UBICACI&Oacute;N',NULL,NULL,NULL,NULL,NULL,NULL,3,'2020-08-03 17:34:47',NULL,NULL,NULL,NULL,NULL),
(623,154,1340,NULL,NULL,1,'1','CONTACTO',NULL,NULL,NULL,NULL,NULL,NULL,4,'2020-08-03 17:34:47',NULL,NULL,NULL,NULL,NULL),
(624,121,805,NULL,NULL,1,'1','INICIO','Inicio des',1,NULL,NULL,NULL,NULL,1,'2020-08-11 11:09:41',NULL,NULL,NULL,NULL,NULL),
(625,122,805,NULL,NULL,1,'1','QUIENES SOMOS',NULL,NULL,NULL,NULL,NULL,NULL,2,'2020-08-11 16:08:08','2020-08-11 16:08:08',670,NULL,NULL,NULL),
(626,153,805,NULL,NULL,1,'1','UBICACI&Oacute;N',NULL,NULL,NULL,NULL,NULL,NULL,3,'2020-08-11 11:09:41',NULL,NULL,NULL,NULL,NULL),
(627,154,805,NULL,NULL,1,'1','CONTACTO',NULL,NULL,NULL,NULL,NULL,NULL,4,'2020-08-11 11:09:41',NULL,NULL,NULL,NULL,NULL),
(631,498,1356,NULL,NULL,1,'1','INICIO','Inicio des',NULL,NULL,NULL,NULL,NULL,1,'2020-08-12 19:59:59',NULL,NULL,NULL,NULL,NULL),
(632,499,1356,NULL,NULL,1,'1','QUIENES SOMOS',NULL,NULL,NULL,NULL,NULL,NULL,2,'2020-08-12 19:59:59',NULL,NULL,NULL,NULL,NULL),
(633,500,1356,NULL,NULL,1,'1','UBICACI&Oacute;N',NULL,NULL,NULL,NULL,NULL,NULL,3,'2020-08-12 19:59:59',NULL,NULL,NULL,NULL,NULL),
(634,501,1356,NULL,NULL,1,'1','CONTACTO',NULL,NULL,NULL,NULL,NULL,NULL,4,'2020-08-12 19:59:59',NULL,NULL,NULL,NULL,NULL),
(635,527,1365,NULL,NULL,1,'1','INICIO','Inicio des',1,NULL,NULL,NULL,NULL,1,'2020-08-17 11:40:29',NULL,NULL,NULL,NULL,NULL),
(636,528,1365,NULL,NULL,1,'1','QUIENES SOMOS',NULL,NULL,NULL,NULL,NULL,NULL,2,'2020-08-17 11:40:29',NULL,NULL,NULL,NULL,NULL),
(637,529,1365,NULL,NULL,1,'1','UBICACI&Oacute;N',NULL,NULL,NULL,NULL,NULL,NULL,3,'2020-08-17 11:40:29',NULL,NULL,NULL,NULL,NULL),
(638,530,1365,NULL,NULL,1,'1','CONTACTO',NULL,NULL,NULL,NULL,NULL,NULL,4,'2020-08-17 11:40:29',NULL,NULL,NULL,NULL,NULL),
(642,527,1371,NULL,NULL,1,'1','INICIO','Inicio des',1,NULL,NULL,NULL,NULL,1,'2020-08-24 10:01:31',NULL,NULL,NULL,NULL,NULL),
(643,528,1371,NULL,NULL,1,'1','QUIENES SOMOS',NULL,NULL,NULL,NULL,NULL,NULL,2,'2020-08-24 10:01:31',NULL,NULL,NULL,NULL,NULL),
(644,529,1371,NULL,NULL,1,'1','UBICACI&Oacute;N',NULL,NULL,NULL,NULL,NULL,NULL,3,'2020-08-24 10:01:31',NULL,NULL,NULL,NULL,NULL),
(645,530,1371,NULL,NULL,1,'1','CONTACTO',NULL,NULL,NULL,NULL,NULL,NULL,4,'2020-08-24 10:01:31',NULL,NULL,NULL,NULL,NULL),
(646,121,815,NULL,NULL,1,'1','INICIO','Inicio des',1,NULL,NULL,NULL,NULL,1,'2020-09-11 19:43:44',NULL,NULL,NULL,NULL,NULL),
(647,122,815,NULL,NULL,1,'1','QUIENES SOMOS',NULL,NULL,NULL,NULL,NULL,NULL,2,'2020-09-11 19:43:44',NULL,NULL,NULL,NULL,NULL),
(648,153,815,NULL,NULL,1,'1','UBICACI&Oacute;N',NULL,NULL,NULL,NULL,NULL,NULL,3,'2020-09-11 19:43:44',NULL,NULL,NULL,NULL,NULL),
(649,154,815,NULL,NULL,1,'1','CONTACTO',NULL,NULL,NULL,NULL,NULL,NULL,4,'2020-09-11 19:43:44',NULL,NULL,NULL,NULL,NULL),
(692,121,1441,NULL,NULL,1,'1','INICIO','Inicio des',1,NULL,NULL,NULL,NULL,1,'2020-09-24 20:49:50',NULL,NULL,NULL,NULL,NULL),
(693,122,1441,NULL,NULL,1,'1','QUIENES SOMOS',NULL,NULL,NULL,NULL,NULL,NULL,2,'2020-09-24 20:49:50',NULL,NULL,NULL,NULL,NULL),
(694,153,1441,NULL,NULL,1,'1','UBICACI&Oacute;N',NULL,NULL,NULL,NULL,NULL,NULL,3,'2020-09-24 20:49:50',NULL,NULL,NULL,NULL,NULL),
(695,154,1441,NULL,NULL,1,'1','CONTACTO',NULL,NULL,NULL,NULL,NULL,NULL,4,'2020-09-24 20:49:50',NULL,NULL,NULL,NULL,NULL),
(699,692,1445,NULL,NULL,1,'1','INICIO','Inicio des',1,NULL,NULL,NULL,NULL,1,'2020-09-25 17:48:19',NULL,NULL,NULL,NULL,NULL),
(700,693,1445,NULL,NULL,1,'1','QUIENES SOMOS',NULL,NULL,NULL,NULL,NULL,NULL,2,'2020-09-25 17:48:19',NULL,NULL,NULL,NULL,NULL),
(701,694,1445,NULL,NULL,1,'1','UBICACI&Oacute;N',NULL,NULL,NULL,NULL,NULL,NULL,3,'2020-09-25 17:48:19',NULL,NULL,NULL,NULL,NULL),
(702,695,1445,NULL,NULL,1,'1','CONTACTO',NULL,NULL,NULL,NULL,NULL,NULL,4,'2020-09-25 17:48:19',NULL,NULL,NULL,NULL,NULL),
(703,498,1233,NULL,NULL,1,'1','INICIO','Inicio des',NULL,NULL,NULL,NULL,NULL,1,'2020-10-22 11:40:00',NULL,NULL,NULL,NULL,NULL),
(704,499,1233,NULL,NULL,1,'1','QUIENES SOMOS',NULL,NULL,NULL,NULL,NULL,NULL,2,'2020-10-22 11:40:00',NULL,NULL,NULL,NULL,NULL),
(705,500,1233,NULL,NULL,1,'1','UBICACI&Oacute;N',NULL,NULL,NULL,NULL,NULL,NULL,3,'2020-10-22 11:40:00',NULL,NULL,NULL,NULL,NULL),
(706,501,1233,NULL,NULL,1,'1','CONTACTO',NULL,NULL,NULL,NULL,NULL,NULL,4,'2020-10-22 11:40:00',NULL,NULL,NULL,NULL,NULL),
(707,498,1506,NULL,NULL,1,'1','INICIO','Inicio des',NULL,NULL,NULL,NULL,NULL,1,'2020-10-28 10:53:07',NULL,NULL,NULL,NULL,NULL),
(708,499,1506,NULL,NULL,1,'1','QUIENES SOMOS',NULL,NULL,NULL,NULL,NULL,NULL,2,'2020-10-28 10:53:07',NULL,NULL,NULL,NULL,NULL),
(709,500,1506,NULL,NULL,1,'1','UBICACI&Oacute;N',NULL,NULL,NULL,NULL,NULL,NULL,3,'2020-10-28 10:53:07',NULL,NULL,NULL,NULL,NULL),
(710,501,1506,NULL,NULL,1,'1','CONTACTO',NULL,NULL,NULL,NULL,NULL,NULL,4,'2020-10-28 10:53:07',NULL,NULL,NULL,NULL,NULL),
(711,121,770,NULL,NULL,1,'1','INICIO','Inicio des',1,NULL,NULL,NULL,NULL,1,'2020-11-30 19:38:49',NULL,NULL,NULL,NULL,NULL),
(712,122,770,NULL,NULL,1,'1','QUIENES SOMOS',NULL,NULL,NULL,NULL,NULL,NULL,2,'2020-11-30 19:38:49',NULL,NULL,NULL,NULL,NULL),
(713,153,770,NULL,NULL,1,'1','UBICACI&Oacute;N',NULL,NULL,NULL,NULL,NULL,NULL,3,'2020-11-30 19:38:49',NULL,NULL,NULL,NULL,NULL),
(714,154,770,NULL,NULL,1,'1','CONTACTO',NULL,NULL,NULL,NULL,NULL,NULL,4,'2020-11-30 19:38:49',NULL,NULL,NULL,NULL,NULL),
(715,699,2573,NULL,NULL,1,'1','INICIO','Inicio des',1,NULL,NULL,NULL,NULL,1,'2020-12-05 18:37:53',NULL,NULL,NULL,NULL,NULL),
(716,700,2573,NULL,NULL,1,'1','QUIENES SOMOS',NULL,NULL,NULL,NULL,NULL,NULL,2,'2020-12-05 18:37:53',NULL,NULL,NULL,NULL,NULL),
(717,701,2573,NULL,NULL,1,'1','UBICACI&Oacute;N',NULL,NULL,NULL,NULL,NULL,NULL,3,'2020-12-05 18:37:53',NULL,NULL,NULL,NULL,NULL),
(718,702,2573,NULL,NULL,1,'1','CONTACTO',NULL,NULL,NULL,NULL,NULL,NULL,4,'2020-12-05 18:37:53',NULL,NULL,NULL,NULL,NULL),
(719,121,4756,NULL,NULL,1,'1','INICIO','Inicio des',1,NULL,NULL,NULL,NULL,1,'2021-01-29 09:07:32',NULL,NULL,NULL,NULL,NULL),
(720,122,4756,NULL,NULL,1,'1','QUIENES SOMOS',NULL,NULL,NULL,NULL,NULL,NULL,2,'2021-02-12 06:27:05','2021-02-12 06:27:05',950,NULL,NULL,NULL),
(721,153,4756,NULL,NULL,1,'1','UBICACI&Oacute;N',NULL,NULL,NULL,NULL,NULL,NULL,3,'2021-01-29 09:07:32',NULL,NULL,NULL,NULL,NULL),
(722,154,4756,NULL,NULL,1,'1','CONTACTO',NULL,NULL,NULL,NULL,NULL,NULL,4,'2021-02-12 06:27:53','2021-02-12 06:27:53',950,NULL,NULL,NULL),
(723,121,5288,NULL,NULL,1,'1','Inicio','Inicio des',1,NULL,NULL,NULL,NULL,1,'2021-02-19 13:48:20','2021-02-19 13:48:20',955,NULL,NULL,NULL),
(724,122,5288,NULL,NULL,1,'1','Funcionalidades',NULL,NULL,NULL,NULL,NULL,NULL,2,'2021-02-19 13:55:05','2021-02-19 13:55:05',955,NULL,NULL,NULL),
(725,153,5288,NULL,NULL,1,'1','Giros',NULL,NULL,NULL,NULL,NULL,NULL,3,'2021-02-19 14:49:30','2021-02-19 14:49:30',955,NULL,NULL,NULL),
(726,154,5288,NULL,NULL,1,'1','Planes',NULL,NULL,NULL,NULL,NULL,NULL,4,'2021-02-19 15:06:30','2021-02-19 15:06:30',955,NULL,NULL,NULL),
(730,121,5285,NULL,NULL,1,'1','Inicio','Inicio des',1,NULL,NULL,NULL,NULL,1,'2021-02-17 12:29:36','2021-02-17 12:29:36',952,NULL,NULL,NULL),
(731,122,5285,NULL,NULL,1,'1','Funcionalidades',NULL,NULL,NULL,NULL,NULL,NULL,2,'2021-07-05 14:11:12','2021-07-05 14:11:12',952,NULL,NULL,NULL),
(732,153,5285,NULL,NULL,1,'1','Giros',NULL,NULL,NULL,NULL,NULL,NULL,3,'2021-02-17 15:43:31','2021-02-17 15:43:31',952,NULL,NULL,NULL),
(733,154,5285,NULL,NULL,1,'1','Planes',NULL,NULL,NULL,NULL,NULL,NULL,4,'2021-02-18 00:39:13','2021-02-18 00:39:13',952,NULL,NULL,NULL),
(737,121,5287,NULL,NULL,1,'1','Inicio','Inicio des',1,NULL,NULL,NULL,NULL,1,'2021-02-18 15:35:05','2021-02-18 15:35:05',954,NULL,NULL,NULL),
(738,122,5287,NULL,NULL,1,'1','Funcionalidades',NULL,NULL,NULL,NULL,NULL,NULL,2,'2021-02-18 16:02:47','2021-02-18 16:02:47',954,NULL,NULL,NULL),
(739,153,5287,NULL,NULL,1,'1','Giros',NULL,NULL,NULL,NULL,NULL,NULL,3,'2021-02-18 18:24:36','2021-02-18 18:24:36',954,NULL,NULL,NULL),
(740,154,5287,NULL,NULL,1,'1','Planes',NULL,NULL,NULL,NULL,NULL,NULL,4,'2021-02-19 13:06:24','2021-02-19 13:06:24',954,NULL,NULL,NULL),
(744,121,5286,NULL,NULL,1,'1','Inicio','Inicio des',1,NULL,NULL,NULL,NULL,1,'2021-02-18 09:55:12','2021-02-18 09:55:12',953,NULL,NULL,NULL),
(745,122,5286,NULL,NULL,1,'1','Funcionalidades',NULL,NULL,NULL,NULL,NULL,NULL,2,'2021-02-18 10:07:49','2021-02-18 10:07:49',953,NULL,NULL,NULL),
(746,153,5286,NULL,NULL,1,'1','Giros',NULL,NULL,NULL,NULL,NULL,NULL,3,'2021-02-18 10:35:42','2021-02-18 10:35:42',953,NULL,NULL,NULL),
(747,154,5286,NULL,NULL,1,'1','Planes',NULL,NULL,NULL,NULL,NULL,NULL,4,'2021-02-18 15:07:42','2021-02-18 15:07:42',953,NULL,NULL,NULL),
(751,121,5291,NULL,NULL,1,'1','Inicio','Inicio des',1,NULL,NULL,NULL,NULL,0,'2021-02-15 09:26:21','2021-02-15 09:26:21',956,NULL,NULL,NULL),
(752,122,5291,NULL,NULL,1,'1','Funcionalidades',NULL,NULL,NULL,NULL,NULL,NULL,1,'2021-02-15 23:11:31','2021-02-15 23:11:31',956,NULL,NULL,NULL),
(753,153,5291,NULL,NULL,1,'1','Giros',NULL,NULL,NULL,NULL,NULL,NULL,2,'2021-02-16 08:07:24','2021-02-16 08:07:24',956,NULL,NULL,NULL),
(754,154,5291,NULL,NULL,1,'1','Planes',NULL,NULL,NULL,NULL,NULL,NULL,3,'2021-02-19 07:20:58','2021-02-19 07:20:58',956,NULL,NULL,NULL),
(758,NULL,5291,NULL,NULL,1,'1','Contacto',NULL,NULL,NULL,NULL,NULL,NULL,5,'2021-02-16 15:11:25','2021-02-16 15:11:25',956,NULL,NULL,NULL),
(759,NULL,5291,NULL,NULL,1,'1','Brochure',NULL,NULL,NULL,NULL,NULL,'https://xenio.mx/web/webpage/files/pdf/Brochure.pdf',6,'2021-02-12 17:29:05','2021-02-12 17:29:05',956,NULL,NULL,NULL),
(760,NULL,5285,NULL,NULL,1,'1','Contacto',NULL,NULL,NULL,NULL,NULL,NULL,5,'2021-02-18 00:47:45','2021-02-18 00:47:45',952,NULL,NULL,NULL),
(761,NULL,5286,NULL,NULL,1,'1','Contactos',NULL,NULL,NULL,NULL,NULL,NULL,5,'2021-07-05 14:12:45','2021-07-05 14:12:45',953,NULL,NULL,NULL),
(762,NULL,5287,NULL,NULL,1,'1','Contactoz',NULL,NULL,NULL,NULL,NULL,NULL,5,'2021-07-05 14:16:23','2021-07-05 14:16:23',954,NULL,NULL,NULL),
(763,NULL,5288,NULL,NULL,1,'1','Contactox',NULL,NULL,NULL,NULL,NULL,NULL,5,'2021-07-05 14:14:51','2021-07-05 14:14:51',955,NULL,NULL,NULL),
(764,121,1408,NULL,NULL,1,'1','INICIO','Inicio des',1,NULL,NULL,NULL,NULL,1,'2021-04-01 16:17:20',NULL,NULL,NULL,NULL,NULL),
(765,122,1408,NULL,NULL,1,'1','QUIENES SOMOS',NULL,NULL,NULL,NULL,NULL,NULL,2,'2021-04-01 16:17:20',NULL,NULL,NULL,NULL,NULL),
(766,153,1408,NULL,NULL,1,'1','UBICACI&Oacute;N',NULL,NULL,NULL,NULL,NULL,NULL,3,'2021-04-01 16:17:20',NULL,NULL,NULL,NULL,NULL),
(767,154,1408,NULL,NULL,1,'1','CONTACTO',NULL,NULL,NULL,NULL,NULL,NULL,4,'2021-04-01 16:17:20',NULL,NULL,NULL,NULL,NULL),
(771,121,7027,NULL,NULL,1,'1','INICIOS','Inicio des',1,NULL,NULL,NULL,NULL,1,'2021-04-10 11:53:56','2021-04-10 11:53:56',970,NULL,NULL,NULL),
(772,122,7027,NULL,NULL,1,'1','QUIENES SOMOS',NULL,NULL,NULL,NULL,NULL,NULL,2,'2021-04-01 16:27:48',NULL,NULL,NULL,NULL,NULL),
(773,153,7027,NULL,NULL,1,NULL,'UBICACI&Oacute;N',NULL,NULL,NULL,NULL,NULL,NULL,3,'2021-04-10 12:13:08','2021-04-10 12:13:08',970,NULL,NULL,NULL),
(774,154,7027,NULL,NULL,1,'1','CONTACTO',NULL,NULL,NULL,NULL,NULL,NULL,4,'2021-04-10 12:13:41','2021-04-10 12:13:41',970,NULL,NULL,NULL),
(775,121,8664,NULL,NULL,1,'1','INICIO','Carrusel de imagenes',1,NULL,NULL,NULL,NULL,1,'2021-05-30 23:06:47','2021-05-30 23:06:47',996,NULL,NULL,NULL),
(776,122,8664,NULL,NULL,1,'1','QUIENES SOMOS',NULL,NULL,NULL,NULL,NULL,NULL,2,'2021-06-03 15:55:31','2021-06-03 15:55:31',996,NULL,NULL,NULL),
(777,153,8664,NULL,NULL,1,'1','UBICACI&Oacute;N',NULL,NULL,NULL,NULL,NULL,NULL,4,'2021-06-07 09:31:31','2021-06-07 09:31:31',996,NULL,NULL,NULL),
(778,154,8664,NULL,NULL,1,'1','CONTACTO',NULL,NULL,NULL,NULL,NULL,NULL,5,'2021-06-07 09:31:53','2021-06-07 09:31:53',996,NULL,NULL,NULL),
(779,NULL,8664,NULL,NULL,1,'1','REPOSITORIO DE EX&Aacute;MENES','https://cyberlab.com.mx/CyberLab/hergogen/index.php',NULL,NULL,NULL,NULL,'https://cyberlab.com.mx/CyberLab/hergogen/index.php',6,'2021-06-03 15:56:04','2021-06-03 15:56:04',996,NULL,NULL,NULL),
(780,NULL,8664,NULL,NULL,1,'1','SERVICIOSs',NULL,NULL,NULL,NULL,NULL,NULL,3,'2022-05-17 14:31:27','2022-05-17 14:31:27',996,NULL,NULL,NULL),
(781,NULL,8664,NULL,NULL,1,'1','AVISO DE PRIVACIDAD',NULL,NULL,NULL,NULL,NULL,'PRIVACIDAD',7,'2021-06-11 01:55:51','2021-06-11 01:55:51',996,NULL,NULL,NULL),
(782,498,1116,NULL,NULL,1,'1','INICIO','Inicio des',NULL,NULL,NULL,NULL,NULL,1,'2021-07-12 04:03:10',NULL,NULL,NULL,NULL,NULL),
(783,499,1116,NULL,NULL,1,'1','QUIENES SOMOS',NULL,NULL,NULL,NULL,NULL,NULL,2,'2021-07-12 04:03:10',NULL,NULL,NULL,NULL,NULL),
(784,500,1116,NULL,NULL,1,'1','UBICACI&Oacute;N',NULL,NULL,NULL,NULL,NULL,NULL,3,'2021-07-12 04:03:10',NULL,NULL,NULL,NULL,NULL),
(785,501,1116,NULL,NULL,1,'1','CONTACTO',NULL,NULL,NULL,NULL,NULL,NULL,4,'2021-07-12 04:03:10',NULL,NULL,NULL,NULL,NULL),
(786,498,11897,NULL,NULL,1,'1','INICIO','Inicio des',NULL,NULL,NULL,NULL,NULL,1,'2021-07-24 13:43:54',NULL,NULL,NULL,NULL,NULL),
(787,499,11897,NULL,NULL,1,'1','QUIENES SOMOS',NULL,NULL,NULL,NULL,NULL,NULL,2,'2021-07-24 13:43:54',NULL,NULL,NULL,NULL,NULL),
(788,500,11897,NULL,NULL,1,'1','UBICACI&Oacute;N',NULL,NULL,NULL,NULL,NULL,NULL,3,'2021-07-24 13:43:54',NULL,NULL,NULL,NULL,NULL),
(789,501,11897,NULL,NULL,1,'1','CONTACTO',NULL,NULL,NULL,NULL,NULL,NULL,4,'2021-07-24 13:43:54',NULL,NULL,NULL,NULL,NULL),
(790,786,16032,NULL,NULL,1,'1','INICIO','Inicio des',NULL,NULL,NULL,NULL,NULL,1,'2021-10-30 08:06:11',NULL,NULL,NULL,NULL,NULL),
(791,787,16032,NULL,NULL,1,'1','QUIENES SOMOS',NULL,NULL,NULL,NULL,NULL,NULL,2,'2021-10-30 08:06:11',NULL,NULL,NULL,NULL,NULL),
(792,788,16032,NULL,NULL,1,'1','UBICACI&Oacute;N',NULL,NULL,NULL,NULL,NULL,NULL,3,'2021-10-30 08:06:11',NULL,NULL,NULL,NULL,NULL),
(793,789,16032,NULL,NULL,1,'1','CONTACTO',NULL,NULL,NULL,NULL,NULL,NULL,4,'2021-10-30 08:06:11',NULL,NULL,NULL,NULL,NULL),
(794,498,17399,NULL,NULL,1,'1','INICIO','Inicio des',NULL,NULL,NULL,NULL,NULL,1,'2021-11-22 10:28:14',NULL,NULL,NULL,NULL,NULL),
(795,499,17399,NULL,NULL,1,'1','QUIENES SOMOS',NULL,NULL,NULL,NULL,NULL,NULL,2,'2021-11-22 10:28:14',NULL,NULL,NULL,NULL,NULL),
(796,500,17399,NULL,NULL,1,'1','UBICACI&Oacute;N',NULL,NULL,NULL,NULL,NULL,NULL,3,'2021-11-22 10:28:14',NULL,NULL,NULL,NULL,NULL),
(797,501,17399,NULL,NULL,1,'1','CONTACTO',NULL,NULL,NULL,NULL,NULL,NULL,4,'2021-11-22 10:28:14',NULL,NULL,NULL,NULL,NULL),
(798,121,42056,NULL,NULL,1,'1','INICIO','Inicio des',1,NULL,NULL,NULL,NULL,1,'2024-07-09 10:48:17','2024-07-09 10:48:17',1446,NULL,NULL,NULL),
(799,122,42056,NULL,NULL,1,'1','QUIENES SOMOS',NULL,NULL,NULL,NULL,NULL,NULL,2,'2024-06-21 20:40:42',NULL,NULL,NULL,NULL,NULL),
(800,153,42056,NULL,NULL,1,'1','UBICACI&Oacute;N',NULL,NULL,NULL,NULL,NULL,NULL,3,'2024-06-21 20:40:42',NULL,NULL,NULL,NULL,NULL),
(801,154,42056,NULL,NULL,1,'1','CONTACTO',NULL,NULL,NULL,NULL,NULL,NULL,6,'2024-07-25 16:26:50','2024-07-25 16:26:50',1446,NULL,NULL,NULL),
(805,NULL,42056,NULL,NULL,1,'1','PROCESO DE TOSTADO','PROCESO DE TOSTADO',NULL,NULL,NULL,NULL,NULL,4,'2024-07-25 16:26:42','2024-07-25 16:26:42',1446,NULL,NULL,NULL),
(806,121,38934,NULL,NULL,1,'1','INICIO','Inicio des',1,NULL,NULL,NULL,NULL,1,'2024-12-15 19:21:02','2024-12-15 19:21:02',1505,NULL,NULL,NULL),
(807,122,38934,NULL,NULL,1,'1','HOSPEDAJE','Encuentra los mejores lugares para descansar en Uni&oacute;n Ju&aacute;rez',NULL,NULL,NULL,NULL,NULL,2,'2024-12-22 19:13:16','2024-12-22 19:13:16',1505,NULL,NULL,NULL),
(808,153,38934,NULL,NULL,1,'1','UBICACI&Oacute;N',NULL,NULL,NULL,NULL,NULL,NULL,4,'2024-12-15 16:07:16','2024-12-15 16:07:16',1505,NULL,NULL,NULL),
(809,154,38934,NULL,NULL,1,'1','CONTACTO',NULL,NULL,NULL,NULL,NULL,NULL,5,'2024-12-15 16:07:24','2024-12-15 16:07:24',1505,NULL,NULL,NULL),
(813,121,45390,NULL,NULL,1,'1','HOME','Inicio des',1,NULL,NULL,NULL,NULL,1,'2024-12-11 19:31:40',NULL,NULL,NULL,NULL,NULL),
(814,122,45390,NULL,NULL,1,'1','QUIENES SOMOS',NULL,NULL,NULL,NULL,NULL,NULL,2,'2024-12-11 19:31:40',NULL,NULL,NULL,NULL,NULL),
(815,153,45390,NULL,NULL,1,'1','UBICACI&Oacute;N',NULL,NULL,NULL,NULL,NULL,NULL,3,'2024-12-11 19:31:40',NULL,NULL,NULL,NULL,NULL),
(816,154,45390,NULL,NULL,1,'1','CONTACTO',NULL,NULL,NULL,NULL,NULL,NULL,4,'2024-12-11 19:31:40',NULL,NULL,NULL,NULL,NULL),
(820,NULL,38934,NULL,NULL,1,'1','COMIDA','Oferte gastronomica de Uni&oacute;n Ju&aacute;rez',NULL,NULL,NULL,NULL,NULL,3,'2024-12-22 19:18:51','2024-12-22 19:18:51',1505,NULL,NULL,NULL);

/*Table structure for table `WEBMenuSecciones` */

DROP TABLE IF EXISTS `WEBMenuSecciones`;

CREATE TABLE `WEBMenuSecciones` (
  `IDMENUSECCION` int(11) NOT NULL AUTO_INCREMENT,
  `IDMENU` int(11) NOT NULL,
  `IDMENUSECCIONPADRE` int(11) DEFAULT NULL,
  `IDSECCIONTIPOUSO` int(11) NOT NULL,
  `IDSECCIONORIGEN` int(11) DEFAULT NULL,
  `SECTITULO` varchar(100) DEFAULT NULL,
  `SECSUBTITULO` text DEFAULT NULL,
  `SECTEXTO` text DEFAULT NULL,
  `SECICONO` varchar(100) DEFAULT NULL,
  `SECVISIBLE` int(2) DEFAULT 1,
  `SECORDEN` int(2) DEFAULT 0,
  `SECRUTAIMAGEN` varchar(750) DEFAULT NULL,
  `SECFECHA` datetime DEFAULT current_timestamp(),
  `REGFECHA` datetime DEFAULT NULL,
  `REGIDEMPLEADO` int(11) DEFAULT NULL,
  PRIMARY KEY (`IDMENUSECCION`),
  KEY `IDMENU` (`IDMENU`),
  KEY `IDSECCIONTIPOUSO` (`IDSECCIONTIPOUSO`),
  KEY `IDMENUSECCIONPADRE` (`IDMENUSECCIONPADRE`),
  CONSTRAINT `WEBMenuSecciones_ibfk_3` FOREIGN KEY (`IDMENU`) REFERENCES `WEBMenu` (`IDMENU`),
  CONSTRAINT `WEBMenuSecciones_ibfk_4` FOREIGN KEY (`IDSECCIONTIPOUSO`) REFERENCES `WEBMenuSeccionesTipoUso` (`IDSECCIONTIPOUSO`),
  CONSTRAINT `WEBMenuSecciones_ibfk_5` FOREIGN KEY (`IDMENUSECCIONPADRE`) REFERENCES `WEBMenuSecciones` (`IDMENUSECCION`)
) ENGINE=InnoDB AUTO_INCREMENT=602 DEFAULT CHARSET=latin1 COLLATE=latin1_spanish_ci;

/*Data for the table `WEBMenuSecciones` */

insert  into `WEBMenuSecciones`(`IDMENUSECCION`,`IDMENU`,`IDMENUSECCIONPADRE`,`IDSECCIONTIPOUSO`,`IDSECCIONORIGEN`,`SECTITULO`,`SECSUBTITULO`,`SECTEXTO`,`SECICONO`,`SECVISIBLE`,`SECORDEN`,`SECRUTAIMAGEN`,`SECFECHA`,`REGFECHA`,`REGIDEMPLEADO`) values 
(132,121,NULL,1,NULL,'No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n',1,1,NULL,'2020-05-16 19:40:00','2020-05-16 19:40:00',855),
(133,122,NULL,2,NULL,'Titulo Quienes somos',NULL,'Texto Quienes somos',NULL,1,1,NULL,'2020-05-26 09:40:15','2020-05-26 09:40:15',855),
(166,153,NULL,5,NULL,'No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n',NULL,1,3,NULL,'2020-05-16 20:20:56','2020-05-16 20:20:56',855),
(167,154,NULL,6,NULL,'OK',NULL,'OK',NULL,1,1,NULL,'2020-05-25 19:02:20','2020-05-25 19:02:20',855),
(168,122,NULL,2,NULL,'ok',NULL,'ok',NULL,1,2,NULL,'2020-05-27 12:01:32','2020-05-27 12:01:32',855),
(232,498,NULL,1,NULL,'No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n',1,1,NULL,'2020-05-16 19:40:00','2020-05-16 19:40:00',855),
(233,499,NULL,2,NULL,'Titulo Quienes somos',NULL,'Texto Quienes somos',NULL,1,1,NULL,'2020-05-26 09:40:15','2020-05-26 09:40:15',855),
(235,500,NULL,5,NULL,'No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n',NULL,1,3,NULL,'2020-05-16 20:20:56','2020-05-16 20:20:56',855),
(236,501,NULL,6,NULL,'OK',NULL,'OK',NULL,1,1,NULL,'2020-05-25 19:02:20','2020-05-25 19:02:20',855),
(237,502,NULL,1,NULL,'Pasteler&iacute;a','Pasteler&iacute;a','Pasteler&iacute;a','No encontr&eacute; su aplicaci&oacute;n',1,1,NULL,'2020-06-09 00:02:03','2020-06-09 00:02:03',858),
(238,503,NULL,2,NULL,'Titulo Quienes somos',NULL,'Texto Quienes somos',NULL,1,1,'../files/Productos/imagen/EMPRESA_1273/1273-0f803e.jpg','2020-06-09 15:07:30','2020-06-09 15:07:30',858),
(239,503,NULL,2,NULL,'ok',NULL,'ok',NULL,1,2,NULL,'2020-05-27 12:01:32','2020-05-27 12:01:32',855),
(240,504,NULL,5,NULL,'No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n',NULL,1,3,NULL,'2020-05-16 20:20:56','2020-05-16 20:20:56',855),
(241,505,NULL,6,NULL,'OK',NULL,'OK',NULL,1,1,NULL,'2020-05-25 19:02:20','2020-05-25 19:02:20',855),
(244,509,NULL,1,NULL,'No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n',1,1,NULL,'2020-05-16 19:40:00','2020-05-16 19:40:00',855),
(245,510,NULL,2,NULL,'Titulo Quienes somos',NULL,'Texto Quienes somos',NULL,1,1,NULL,'2020-05-26 09:40:15','2020-05-26 09:40:15',855),
(246,510,NULL,2,NULL,'ok',NULL,'ok',NULL,1,2,NULL,'2020-05-27 12:01:32','2020-05-27 12:01:32',855),
(247,511,NULL,5,NULL,'No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n',NULL,1,3,NULL,'2020-05-16 20:20:56','2020-05-16 20:20:56',855),
(248,512,NULL,6,NULL,'OK',NULL,'OK',NULL,1,1,NULL,'2020-05-25 19:02:20','2020-05-25 19:02:20',855),
(251,516,NULL,1,NULL,'No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n',1,1,NULL,'2020-05-16 19:40:00','2020-05-16 19:40:00',855),
(252,517,NULL,2,NULL,'Titulo Quienes somos',NULL,'Texto Quienes somos',NULL,1,1,NULL,'2020-05-26 09:40:15','2020-05-26 09:40:15',855),
(253,517,NULL,2,NULL,'ok',NULL,'ok',NULL,1,2,NULL,'2020-05-27 12:01:32','2020-05-27 12:01:32',855),
(254,518,NULL,5,NULL,'No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n',NULL,1,3,NULL,'2020-05-16 20:20:56','2020-05-16 20:20:56',855),
(255,519,NULL,6,NULL,'OK',NULL,'OK',NULL,1,1,NULL,'2020-05-25 19:02:20','2020-05-25 19:02:20',855),
(256,520,NULL,1,NULL,'No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n',1,1,NULL,'2020-05-16 19:40:00','2020-05-16 19:40:00',855),
(257,521,NULL,2,NULL,'Titulo Quienes somos',NULL,'Texto Quienes somos',NULL,1,1,NULL,'2020-05-26 09:40:15','2020-05-26 09:40:15',855),
(258,521,NULL,2,NULL,'ok',NULL,'ok',NULL,1,2,NULL,'2020-05-27 12:01:32','2020-05-27 12:01:32',855),
(259,522,NULL,5,NULL,'No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n',NULL,1,3,NULL,'2020-05-16 20:20:56','2020-05-16 20:20:56',855),
(260,523,NULL,6,NULL,'OK',NULL,'OK',NULL,1,1,NULL,'2020-05-25 19:02:20','2020-05-25 19:02:20',855),
(263,527,NULL,1,NULL,'No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n',1,1,NULL,'2020-05-16 19:40:00','2020-05-16 19:40:00',855),
(264,528,NULL,2,NULL,'Titulo Quienes somos',NULL,'Texto Quienes somos',NULL,1,1,NULL,'2020-05-26 09:40:15','2020-05-26 09:40:15',855),
(265,528,NULL,2,NULL,'ok',NULL,'ok',NULL,1,2,NULL,'2020-05-27 12:01:32','2020-05-27 12:01:32',855),
(266,529,NULL,5,NULL,'No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n',NULL,1,3,NULL,'2020-05-16 20:20:56','2020-05-16 20:20:56',855),
(267,530,NULL,6,NULL,'OK',NULL,'OK',NULL,1,1,NULL,'2020-05-25 19:02:20','2020-05-25 19:02:20',855),
(284,548,NULL,1,NULL,'No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n',1,1,NULL,'2020-05-16 19:40:00','2020-05-16 19:40:00',855),
(285,549,NULL,2,NULL,'Titulo Quienes somos',NULL,'Texto Quienes somos',NULL,1,1,NULL,'2020-05-26 09:40:15','2020-05-26 09:40:15',855),
(286,549,NULL,2,NULL,'ok',NULL,'ok',NULL,1,2,NULL,'2020-05-27 12:01:32','2020-05-27 12:01:32',855),
(287,550,NULL,5,NULL,'No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n',NULL,1,3,NULL,'2020-05-16 20:20:56','2020-05-16 20:20:56',855),
(288,551,NULL,6,NULL,'OK',NULL,'OK',NULL,1,1,NULL,'2020-05-25 19:02:20','2020-05-25 19:02:20',855),
(290,553,NULL,2,NULL,'Titulo Quienes somos',NULL,'Texto Quienes somos',NULL,1,1,NULL,'2020-05-26 09:40:15','2020-05-26 09:40:15',855),
(291,553,NULL,2,NULL,'ok',NULL,'ok',NULL,1,2,NULL,'2020-05-27 12:01:32','2020-05-27 12:01:32',855),
(292,554,NULL,5,NULL,'No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n',NULL,1,3,NULL,'2020-05-16 20:20:56','2020-05-16 20:20:56',855),
(293,555,NULL,6,NULL,'OK',NULL,'OK',NULL,1,1,NULL,'2020-05-25 19:02:20','2020-05-25 19:02:20',855),
(336,598,NULL,1,NULL,'No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n',1,1,NULL,'2020-05-16 19:40:00','2020-05-16 19:40:00',855),
(337,599,NULL,2,NULL,'Titulo Quienes somos',NULL,'Texto Quienes somos',NULL,1,1,NULL,'2020-05-26 09:40:15','2020-05-26 09:40:15',855),
(338,599,NULL,2,NULL,'ok',NULL,'ok',NULL,1,2,NULL,'2020-05-27 12:01:32','2020-05-27 12:01:32',855),
(339,600,NULL,5,NULL,'No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n',NULL,1,3,NULL,'2020-05-16 20:20:56','2020-05-16 20:20:56',855),
(340,601,NULL,6,NULL,'OK',NULL,'OK',NULL,1,1,NULL,'2020-05-25 19:02:20','2020-05-25 19:02:20',855),
(341,602,NULL,1,NULL,'No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n',1,1,NULL,'2020-05-16 19:40:00','2020-05-16 19:40:00',855),
(342,603,NULL,2,NULL,'Titulo Quienes somos',NULL,'Texto Quienes somos',NULL,1,1,NULL,'2020-05-26 09:40:15','2020-05-26 09:40:15',855),
(343,603,NULL,2,NULL,'ok',NULL,'ok',NULL,1,2,NULL,'2020-05-27 12:01:32','2020-05-27 12:01:32',855),
(344,604,NULL,5,NULL,'No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n',NULL,1,3,NULL,'2020-05-16 20:20:56','2020-05-16 20:20:56',855),
(345,605,NULL,6,NULL,'OK',NULL,'OK',NULL,1,1,NULL,'2020-05-25 19:02:20','2020-05-25 19:02:20',855),
(348,609,NULL,1,NULL,'No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n',1,1,NULL,'2020-05-16 19:40:00','2020-05-16 19:40:00',855),
(349,610,NULL,2,NULL,'Titulo Quienes somos',NULL,'Texto Quienes somos',NULL,1,1,NULL,'2020-05-26 09:40:15','2020-05-26 09:40:15',855),
(351,611,NULL,5,NULL,'No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n',NULL,1,3,NULL,'2020-05-16 20:20:56','2020-05-16 20:20:56',855),
(352,612,NULL,6,NULL,'OK',NULL,'OK',NULL,1,1,NULL,'2020-05-25 19:02:20','2020-05-25 19:02:20',855),
(355,616,NULL,1,NULL,'No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n',1,1,NULL,'2020-05-16 19:40:00','2020-05-16 19:40:00',855),
(356,617,NULL,2,NULL,'Titulo Quienes somos',NULL,'Texto Quienes somos',NULL,1,1,NULL,'2020-05-26 09:40:15','2020-05-26 09:40:15',855),
(357,617,NULL,2,NULL,'ok',NULL,'ok',NULL,1,2,NULL,'2020-05-27 12:01:32','2020-05-27 12:01:32',855),
(358,618,NULL,5,NULL,'No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n',NULL,1,3,NULL,'2020-05-16 20:20:56','2020-05-16 20:20:56',855),
(359,619,NULL,6,NULL,'OK',NULL,'OK',NULL,1,1,NULL,'2020-05-25 19:02:20','2020-05-25 19:02:20',855),
(360,620,NULL,1,NULL,'No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n',1,1,NULL,'2020-05-16 19:40:00','2020-05-16 19:40:00',855),
(361,621,NULL,2,NULL,'Titulo Quienes somos',NULL,'Texto Quienes somos',NULL,1,1,NULL,'2020-05-26 09:40:15','2020-05-26 09:40:15',855),
(362,621,NULL,2,NULL,'ok',NULL,'ok',NULL,1,2,NULL,'2020-05-27 12:01:32','2020-05-27 12:01:32',855),
(363,622,NULL,5,NULL,'No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n',NULL,1,3,NULL,'2020-05-16 20:20:56','2020-05-16 20:20:56',855),
(364,623,NULL,6,NULL,'OK',NULL,'OK',NULL,1,1,NULL,'2020-05-25 19:02:20','2020-05-25 19:02:20',855),
(365,552,NULL,2,NULL,'xxxxxxxx',NULL,'xxxxxxxxxdddd',NULL,1,1,NULL,'2020-08-06 14:27:41','2020-08-06 14:27:41',171),
(366,624,NULL,1,NULL,'No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n',1,1,NULL,'2020-05-16 19:40:00','2020-05-16 19:40:00',855),
(367,625,NULL,2,NULL,'Titulo Quienes somos',NULL,'Texto Quienes somos',NULL,1,1,NULL,'2020-05-26 09:40:15','2020-05-26 09:40:15',855),
(368,625,NULL,2,NULL,'ok',NULL,'ok',NULL,1,2,NULL,'2020-08-11 16:08:08','2020-08-11 16:08:08',670),
(369,626,NULL,5,NULL,'No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n',NULL,1,3,NULL,'2020-05-16 20:20:56','2020-05-16 20:20:56',855),
(370,627,NULL,6,NULL,'OK',NULL,'OK',NULL,1,1,NULL,'2020-05-25 19:02:20','2020-05-25 19:02:20',855),
(373,631,NULL,1,NULL,'No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n',1,1,NULL,'2020-05-16 19:40:00','2020-05-16 19:40:00',855),
(374,632,NULL,2,NULL,'Titulo Quienes somos',NULL,'Texto Quienes somos',NULL,1,1,NULL,'2020-05-26 09:40:15','2020-05-26 09:40:15',855),
(375,633,NULL,5,NULL,'No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n',NULL,1,3,NULL,'2020-05-16 20:20:56','2020-05-16 20:20:56',855),
(376,634,NULL,6,NULL,'OK',NULL,'OK',NULL,1,1,NULL,'2020-05-25 19:02:20','2020-05-25 19:02:20',855),
(377,635,NULL,1,NULL,'No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n',1,1,NULL,'2020-05-16 19:40:00','2020-05-16 19:40:00',855),
(378,636,NULL,2,NULL,'Titulo Quienes somos',NULL,'Texto Quienes somos',NULL,1,1,NULL,'2020-05-26 09:40:15','2020-05-26 09:40:15',855),
(379,636,NULL,2,NULL,'ok',NULL,'ok',NULL,1,2,NULL,'2020-05-27 12:01:32','2020-05-27 12:01:32',855),
(380,637,NULL,5,NULL,'No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n',NULL,1,3,NULL,'2020-05-16 20:20:56','2020-05-16 20:20:56',855),
(381,638,NULL,6,NULL,'OK',NULL,'OK',NULL,1,1,NULL,'2020-05-25 19:02:20','2020-05-25 19:02:20',855),
(384,642,NULL,1,NULL,'No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n',1,1,NULL,'2020-05-16 19:40:00','2020-05-16 19:40:00',855),
(385,643,NULL,2,NULL,'Titulo Quienes somos',NULL,'Texto Quienes somos',NULL,1,1,NULL,'2020-05-26 09:40:15','2020-05-26 09:40:15',855),
(386,643,NULL,2,NULL,'ok',NULL,'ok',NULL,1,2,NULL,'2020-05-27 12:01:32','2020-05-27 12:01:32',855),
(387,644,NULL,5,NULL,'No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n',NULL,1,3,NULL,'2020-05-16 20:20:56','2020-05-16 20:20:56',855),
(388,645,NULL,6,NULL,'OK',NULL,'OK',NULL,1,1,NULL,'2020-05-25 19:02:20','2020-05-25 19:02:20',855),
(389,646,NULL,1,NULL,'No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n',1,1,NULL,'2020-05-16 19:40:00','2020-05-16 19:40:00',855),
(390,647,NULL,2,NULL,'Titulo Quienes somos',NULL,'Texto Quienes somos',NULL,1,1,NULL,'2020-05-26 09:40:15','2020-05-26 09:40:15',855),
(391,647,NULL,2,NULL,'ok',NULL,'ok',NULL,1,2,NULL,'2020-05-27 12:01:32','2020-05-27 12:01:32',855),
(392,648,NULL,5,NULL,'No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n',NULL,1,3,NULL,'2020-05-16 20:20:56','2020-05-16 20:20:56',855),
(393,649,NULL,6,NULL,'OK',NULL,'OK',NULL,1,1,NULL,'2020-05-25 19:02:20','2020-05-25 19:02:20',855),
(436,692,NULL,1,NULL,'No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n',1,1,NULL,'2020-05-16 19:40:00','2020-05-16 19:40:00',855),
(437,693,NULL,2,NULL,'Titulo Quienes somos',NULL,'Texto Quienes somos',NULL,1,1,NULL,'2020-05-26 09:40:15','2020-05-26 09:40:15',855),
(438,693,NULL,2,NULL,'ok',NULL,'ok',NULL,1,2,NULL,'2020-05-27 12:01:32','2020-05-27 12:01:32',855),
(439,694,NULL,5,NULL,'No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n',NULL,1,3,NULL,'2020-05-16 20:20:56','2020-05-16 20:20:56',855),
(440,695,NULL,6,NULL,'OK',NULL,'OK',NULL,1,1,NULL,'2020-05-25 19:02:20','2020-05-25 19:02:20',855),
(443,699,NULL,1,NULL,'No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n',1,1,NULL,'2020-05-16 19:40:00','2020-05-16 19:40:00',855),
(444,700,NULL,2,NULL,'Titulo Quienes somos',NULL,'Texto Quienes somos',NULL,1,1,NULL,'2020-05-26 09:40:15','2020-05-26 09:40:15',855),
(445,700,NULL,2,NULL,'ok',NULL,'ok',NULL,1,2,NULL,'2020-05-27 12:01:32','2020-05-27 12:01:32',855),
(446,701,NULL,5,NULL,'No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n',NULL,1,3,NULL,'2020-05-16 20:20:56','2020-05-16 20:20:56',855),
(447,702,NULL,6,NULL,'OK',NULL,'OK',NULL,1,1,NULL,'2020-05-25 19:02:20','2020-05-25 19:02:20',855),
(448,703,NULL,1,NULL,'No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n',1,1,NULL,'2020-05-16 19:40:00','2020-05-16 19:40:00',855),
(449,704,NULL,2,NULL,'Titulo Quienes somos',NULL,'Texto Quienes somos',NULL,1,1,NULL,'2020-05-26 09:40:15','2020-05-26 09:40:15',855),
(450,705,NULL,5,NULL,'No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n',NULL,1,3,NULL,'2020-05-16 20:20:56','2020-05-16 20:20:56',855),
(451,706,NULL,6,NULL,'OK',NULL,'OK',NULL,1,1,NULL,'2020-05-25 19:02:20','2020-05-25 19:02:20',855),
(452,707,NULL,1,NULL,'No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n',1,1,NULL,'2020-05-16 19:40:00','2020-05-16 19:40:00',855),
(453,708,NULL,2,NULL,'Titulo Quienes somos',NULL,'Texto Quienes somos',NULL,1,1,NULL,'2020-05-26 09:40:15','2020-05-26 09:40:15',855),
(454,709,NULL,5,NULL,'No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n',NULL,1,3,NULL,'2020-05-16 20:20:56','2020-05-16 20:20:56',855),
(455,710,NULL,6,NULL,'OK',NULL,'OK',NULL,1,1,NULL,'2020-05-25 19:02:20','2020-05-25 19:02:20',855),
(456,711,NULL,1,NULL,'No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n',1,1,NULL,'2020-05-16 19:40:00','2020-05-16 19:40:00',855),
(457,712,NULL,2,NULL,'Titulo Quienes somos',NULL,'Texto Quienes somos',NULL,1,1,NULL,'2020-05-26 09:40:15','2020-05-26 09:40:15',855),
(458,712,NULL,2,NULL,'ok',NULL,'ok',NULL,1,2,NULL,'2020-05-27 12:01:32','2020-05-27 12:01:32',855),
(459,713,NULL,5,NULL,'No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n',NULL,1,3,NULL,'2020-05-16 20:20:56','2020-05-16 20:20:56',855),
(460,714,NULL,6,NULL,'OK',NULL,'OK',NULL,1,1,NULL,'2020-05-25 19:02:20','2020-05-25 19:02:20',855),
(461,715,NULL,1,NULL,'No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n',1,1,NULL,'2020-05-16 19:40:00','2020-05-16 19:40:00',855),
(462,716,NULL,2,NULL,'Titulo Quienes somos',NULL,'Texto Quienes somos',NULL,1,1,NULL,'2020-05-26 09:40:15','2020-05-26 09:40:15',855),
(463,716,NULL,2,NULL,'ok',NULL,'ok',NULL,1,2,NULL,'2020-05-27 12:01:32','2020-05-27 12:01:32',855),
(464,717,NULL,5,NULL,'No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n',NULL,1,3,NULL,'2020-05-16 20:20:56','2020-05-16 20:20:56',855),
(465,718,NULL,6,NULL,'OK',NULL,'OK',NULL,1,1,NULL,'2020-05-25 19:02:20','2020-05-25 19:02:20',855),
(466,719,NULL,1,NULL,'No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n',1,1,NULL,'2020-05-16 19:40:00','2020-05-16 19:40:00',855),
(467,720,NULL,2,NULL,'Titulo Quienes somos',NULL,'Texto Quienes somos',NULL,1,1,NULL,'2020-05-26 09:40:15','2020-05-26 09:40:15',855),
(468,720,NULL,2,NULL,'ok',NULL,'ok',NULL,1,2,NULL,'2020-05-27 12:01:32','2020-05-27 12:01:32',855),
(469,721,NULL,5,NULL,'No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n',NULL,1,3,NULL,'2020-05-16 20:20:56','2020-05-16 20:20:56',855),
(470,722,NULL,6,NULL,'OK',NULL,'OK',NULL,NULL,1,NULL,'2021-02-12 06:27:46','2021-02-12 06:27:46',950),
(471,723,NULL,1,NULL,'Inicio',' ',' Inicio','No encontr&eacute; su aplicaci&oacute;n',1,1,NULL,'2021-02-19 13:48:20','2021-02-19 13:48:20',955),
(472,724,NULL,8,NULL,'Funcionalidades',NULL,'Funcionalidades',NULL,1,1,NULL,'2021-02-19 13:55:05','2021-02-19 13:55:05',955),
(474,725,NULL,9,NULL,'Giros',NULL,' ',NULL,1,3,NULL,'2021-02-19 14:49:30','2021-02-19 14:49:30',955),
(475,726,NULL,11,NULL,'Planes','*Los precios descritos en la tabla anterior no incluyen el 16% de IVA ','*Los precios descritos en la tabla anterior no incluyen timbres de facturaci&oacute;n ',NULL,1,1,NULL,'2021-02-19 15:06:30','2021-02-19 15:06:30',955),
(478,730,NULL,1,NULL,'No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n',1,1,NULL,'2020-05-16 19:40:00','2020-05-16 19:40:00',855),
(479,731,NULL,8,NULL,'Funcionalidades',NULL,'Funcionalidades',NULL,1,1,NULL,'2021-02-17 12:38:12','2021-02-17 12:38:12',952),
(481,732,NULL,9,NULL,'Software para diferentes giros de empresa',' ',' ',NULL,1,3,NULL,'2021-02-17 15:43:31','2021-02-17 15:43:31',952),
(482,733,NULL,11,NULL,'Planes',NULL,' ',NULL,1,1,NULL,'2021-02-17 19:40:28','2021-02-17 19:40:28',952),
(485,737,NULL,1,NULL,'Inicio',NULL,'Inicio','No encontr&eacute; su aplicaci&oacute;n',1,1,NULL,'2021-02-18 15:35:05','2021-02-18 15:35:05',954),
(486,738,NULL,8,NULL,'Funcionalidades',NULL,'Funcionalidades',NULL,1,1,NULL,'2021-02-18 16:02:47','2021-02-18 16:02:47',954),
(488,739,NULL,9,NULL,'Giros',NULL,' ',NULL,1,3,NULL,'2021-02-18 18:24:36','2021-02-18 18:24:36',954),
(489,740,NULL,11,NULL,'Planes','*Los precios descritos en la tabla anterior no incluyen el 16% de IVA ','*Los precios descritos en la tabla anterior no incluyen timbres de facturaci&oacute;n ',NULL,1,1,NULL,'2021-02-19 13:06:24','2021-02-19 13:06:24',954),
(492,744,NULL,1,NULL,'Inicio',NULL,'Inicio',NULL,1,1,NULL,'2021-02-18 09:55:12','2021-02-18 09:55:12',953),
(493,745,NULL,8,NULL,'Funcionalidades',NULL,'Funcionalidades',NULL,1,1,NULL,'2021-02-18 10:07:06','2021-02-18 10:07:06',953),
(495,746,NULL,9,NULL,'Giros',NULL,'Giros',NULL,1,3,NULL,'2021-02-18 10:35:42','2021-02-18 10:35:42',953),
(496,747,NULL,11,NULL,'Planes','*Los precios descritos en la tabla anterior no incluyen el 16% de IVA ','*Los precios descritos en la tabla anterior no incluyen timbres de facturaci&oacute;n',NULL,1,1,NULL,'2021-02-18 11:53:17','2021-02-18 11:53:17',953),
(499,751,NULL,1,NULL,'Inicio','No encontr&eacute; su aplicaci&oacute;n','Inicio','No encontr&eacute; su aplicaci&oacute;n',1,1,NULL,'2021-02-15 09:26:21','2021-02-15 09:26:21',956),
(500,752,NULL,8,NULL,'Funcionalidades',NULL,'Texto',NULL,1,3,NULL,'2021-02-15 23:11:31','2021-02-15 23:11:31',956),
(502,753,NULL,9,NULL,'Software para diferentes giros de empresa',NULL,'Software para diferentes giros de empresa',NULL,1,3,NULL,'2021-02-16 08:07:24','2021-02-16 08:07:24',956),
(503,754,NULL,11,NULL,'Planes','*Los precios descritos en la tabla anterior no incluyen el 16% de IVA ','*Los precios descritos en la tabla anterior no incluyen timbres de facturaci&oacute;n',NULL,1,7,NULL,'2021-02-16 08:49:21','2021-02-16 08:49:21',956),
(506,758,NULL,6,NULL,'Contacto',NULL,'Texto contacto',NULL,1,7,NULL,'2021-02-16 15:11:25','2021-02-16 15:11:25',956),
(507,754,NULL,12,NULL,'Paquete de timbres para facturaci&oacute;n electr&oacute;nica','*Precio mas IVA',' ',NULL,NULL,8,NULL,'2021-02-19 07:20:58','2021-02-19 07:20:58',956),
(508,733,NULL,12,NULL,'Paquete de timbres para facturaci&oacute;n electr&oacute;nica',NULL,'*Precio mas IVA',NULL,1,2,NULL,'2021-02-18 00:39:13','2021-02-18 00:39:13',952),
(509,760,NULL,6,NULL,'Contactos',NULL,'Contactos',NULL,1,0,NULL,'2021-02-18 00:47:45','2021-02-18 00:47:45',952),
(510,747,NULL,12,NULL,'  Paquete de timbres para facturaci&oacute;n electr&oacute;nica','  *Precio mas IVA',' ',NULL,1,2,NULL,'2021-02-18 15:07:42','2021-02-18 15:07:42',953),
(511,761,NULL,6,NULL,'Contacto',NULL,' ',NULL,1,1,NULL,'2021-02-18 15:20:41','2021-02-18 15:20:41',953),
(512,762,NULL,6,NULL,'Contacto',NULL,' ',NULL,1,1,NULL,'2021-02-19 13:29:19','2021-02-19 13:29:19',954),
(513,763,NULL,6,NULL,'Contacto',NULL,'Contacto',NULL,1,1,NULL,'2021-02-19 16:31:25','2021-02-19 16:31:25',955),
(514,764,NULL,1,NULL,'No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n',1,1,NULL,'2020-05-16 19:40:00','2020-05-16 19:40:00',855),
(515,765,NULL,2,NULL,'Titulo Quienes somos',NULL,'Texto Quienes somos',NULL,1,1,NULL,'2020-05-26 09:40:15','2020-05-26 09:40:15',855),
(516,765,NULL,2,NULL,'ok',NULL,'ok',NULL,1,2,NULL,'2020-05-27 12:01:32','2020-05-27 12:01:32',855),
(517,766,NULL,5,NULL,'No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n',NULL,1,3,NULL,'2020-05-16 20:20:56','2020-05-16 20:20:56',855),
(518,767,NULL,6,NULL,'OK',NULL,'OK',NULL,1,1,NULL,'2020-05-25 19:02:20','2020-05-25 19:02:20',855),
(521,771,NULL,1,NULL,'No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n',1,1,'../files/Productos/imagen/EMPRESA_7027/7027-187610.jpg','2021-04-10 11:51:29','2021-04-10 11:51:29',970),
(522,772,NULL,2,NULL,'Titulo Quienes somos',NULL,'Texto Quienes somos',NULL,1,1,NULL,'2020-05-26 09:40:15','2020-05-26 09:40:15',855),
(523,772,NULL,2,NULL,'ok',NULL,'ok',NULL,1,2,NULL,'2020-05-27 12:01:32','2020-05-27 12:01:32',855),
(524,773,NULL,5,NULL,'No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n',NULL,1,3,NULL,'2020-05-16 20:20:56','2020-05-16 20:20:56',855),
(525,774,NULL,6,NULL,'OK','Escr&iacute;benos','OK',NULL,1,1,NULL,'2021-04-10 12:13:41','2021-04-10 12:13:41',970),
(526,775,NULL,1,NULL,'No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n',1,1,NULL,'2020-05-16 19:40:00','2020-05-16 19:40:00',855),
(527,776,NULL,3,NULL,'Quienes somos',NULL,' ',NULL,1,1,NULL,'2021-06-03 15:55:19','2021-06-03 15:55:19',996),
(529,777,NULL,5,NULL,'No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n',NULL,1,3,NULL,'2020-05-16 20:20:56','2020-05-16 20:20:56',855),
(530,778,NULL,6,NULL,'OK',NULL,'OK',NULL,1,1,NULL,'2020-05-25 19:02:20','2020-05-25 19:02:20',855),
(532,780,NULL,2,NULL,'Servicios',NULL,' ',NULL,1,1,NULL,'2021-06-02 17:59:05','2021-06-02 17:59:05',996),
(534,554,NULL,5,NULL,'fgfg','fgfg','fg',NULL,1,1,NULL,'2021-06-02 19:29:11','2021-06-02 19:29:11',171),
(535,554,NULL,5,NULL,'fdgd','dfg','dfg','dfg',1,2,NULL,'2021-06-02 19:29:27','2021-06-02 19:29:27',171),
(536,776,NULL,2,NULL,'Valores',NULL,' ',NULL,1,2,NULL,'2021-06-03 15:55:31','2021-06-03 15:55:31',996),
(537,781,NULL,4,NULL,'AVISO DE PRIVACIDAD',NULL,' ',NULL,1,1,NULL,'2021-06-04 08:28:36','2021-06-04 08:28:36',996),
(538,782,NULL,1,NULL,'No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n',1,1,NULL,'2020-05-16 19:40:00','2020-05-16 19:40:00',855),
(539,783,NULL,2,NULL,'Titulo Quienes somos',NULL,'Texto Quienes somos',NULL,1,1,NULL,'2020-05-26 09:40:15','2020-05-26 09:40:15',855),
(540,784,NULL,5,NULL,'No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n',NULL,1,3,NULL,'2020-05-16 20:20:56','2020-05-16 20:20:56',855),
(541,785,NULL,6,NULL,'OK',NULL,'OK',NULL,1,1,NULL,'2020-05-25 19:02:20','2020-05-25 19:02:20',855),
(542,786,NULL,1,NULL,'No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n',1,1,NULL,'2020-05-16 19:40:00','2020-05-16 19:40:00',855),
(543,787,NULL,2,NULL,'Titulo Quienes somos',NULL,'Texto Quienes somos',NULL,1,1,NULL,'2020-05-26 09:40:15','2020-05-26 09:40:15',855),
(544,788,NULL,5,NULL,'No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n',NULL,1,3,NULL,'2020-05-16 20:20:56','2020-05-16 20:20:56',855),
(545,789,NULL,6,NULL,'OK',NULL,'OK',NULL,1,1,NULL,'2020-05-25 19:02:20','2020-05-25 19:02:20',855),
(546,790,NULL,1,NULL,'No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n',1,1,NULL,'2020-05-16 19:40:00','2020-05-16 19:40:00',855),
(547,791,NULL,2,NULL,'Titulo Quienes somos',NULL,'Texto Quienes somos',NULL,1,1,NULL,'2020-05-26 09:40:15','2020-05-26 09:40:15',855),
(548,792,NULL,5,NULL,'No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n',NULL,1,3,NULL,'2020-05-16 20:20:56','2020-05-16 20:20:56',855),
(549,793,NULL,6,NULL,'OK',NULL,'OK',NULL,1,1,NULL,'2020-05-25 19:02:20','2020-05-25 19:02:20',855),
(550,794,NULL,1,NULL,'No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n',1,1,NULL,'2020-05-16 19:40:00','2020-05-16 19:40:00',855),
(551,795,NULL,2,NULL,'Titulo Quienes somos',NULL,'Texto Quienes somos',NULL,1,1,NULL,'2020-05-26 09:40:15','2020-05-26 09:40:15',855),
(552,796,NULL,5,NULL,'No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n',NULL,1,3,NULL,'2020-05-16 20:20:56','2020-05-16 20:20:56',855),
(553,797,NULL,6,NULL,'OK',NULL,'OK',NULL,1,1,NULL,'2020-05-25 19:02:20','2020-05-25 19:02:20',855),
(554,798,NULL,1,NULL,'No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n',1,1,NULL,'2020-05-16 19:40:00','2020-05-16 19:40:00',855),
(555,799,NULL,2,NULL,'Titulo Quienes somos',NULL,'Texto Quienes somos',NULL,1,1,NULL,'2020-05-26 09:40:15','2020-05-26 09:40:15',855),
(556,799,NULL,2,NULL,'ok',NULL,'ok',NULL,1,2,NULL,'2020-05-27 12:01:32','2020-05-27 12:01:32',855),
(557,800,NULL,5,NULL,'No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n',NULL,1,3,NULL,'2020-05-16 20:20:56','2020-05-16 20:20:56',855),
(558,801,NULL,6,NULL,'OK',NULL,'OK',NULL,1,1,NULL,'2020-05-25 19:02:20','2020-05-25 19:02:20',855),
(561,805,NULL,2,NULL,'PROCESO',NULL,'PROCESO',NULL,1,3,NULL,'2024-07-25 16:26:04','2024-07-25 16:26:04',1446),
(562,806,NULL,1,NULL,'No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n',1,1,NULL,'2024-12-15 19:13:35','2024-12-15 19:13:35',1505),
(563,807,NULL,2,NULL,'HOSPEDAJE','CASA CUE','.',NULL,1,1,'../files/Productos/imagen/EMPRESA_38934/38934-63fd8b.jpg','2024-12-16 11:04:27','2024-12-16 11:04:27',1505),
(564,807,NULL,2,NULL,'HOSPEDAJE','CASA VALERA HOTEL BOUTIQUE','.',NULL,1,2,NULL,'2024-12-15 20:11:11','2024-12-15 20:11:11',1505),
(565,808,NULL,5,NULL,'No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n',NULL,1,3,NULL,'2020-05-16 20:20:56','2020-05-16 20:20:56',855),
(566,809,NULL,6,NULL,'OK',NULL,'OK',NULL,1,1,NULL,'2020-05-25 19:02:20','2020-05-25 19:02:20',855),
(569,813,NULL,1,NULL,'No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n',1,1,NULL,'2020-05-16 19:40:00','2020-05-16 19:40:00',855),
(570,814,NULL,2,NULL,'Titulo Quienes somos',NULL,'Texto Quienes somos',NULL,1,1,NULL,'2020-05-26 09:40:15','2020-05-26 09:40:15',855),
(571,814,NULL,2,NULL,'ok',NULL,'ok',NULL,1,2,NULL,'2020-05-27 12:01:32','2020-05-27 12:01:32',855),
(572,815,NULL,5,NULL,'No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n','No encontr&eacute; su aplicaci&oacute;n',NULL,1,3,NULL,'2020-05-16 20:20:56','2020-05-16 20:20:56',855),
(573,816,NULL,6,NULL,'OK',NULL,'OK',NULL,1,1,NULL,'2020-05-25 19:02:20','2020-05-25 19:02:20',855),
(576,820,NULL,2,NULL,'La terraza de don Julio',NULL,'.',NULL,1,1,NULL,'2024-12-15 20:33:18','2024-12-15 20:33:18',1505),
(577,807,NULL,2,NULL,'HOSPEDAJE','HOTEL SANTO DOMINGO','.',NULL,1,3,NULL,'2024-12-15 17:26:12','2024-12-15 17:26:12',1505),
(578,820,NULL,2,NULL,'Restaurante y cafeteria Carmelita',NULL,'.',NULL,1,2,NULL,'2024-12-15 20:32:10','2024-12-15 20:32:10',1505),
(579,820,NULL,2,NULL,'Centro Tur&iacute;stico Casa Grande ',NULL,'.',NULL,1,3,NULL,'2024-12-15 20:33:48','2024-12-15 20:33:48',1505),
(580,807,NULL,2,NULL,'HOSPEDAJE','Hotel Colonial Campestre','.',NULL,1,4,NULL,'2024-12-15 20:35:03','2024-12-15 20:35:03',1505),
(581,807,NULL,2,NULL,'HOSPEDAJE','CABA&Ntilde;AS CAMINO AL CIELO','.',NULL,1,5,NULL,'2024-12-17 14:59:57','2024-12-17 14:59:57',1505),
(582,820,NULL,2,NULL,'Atracciones C&oacute;rdova- Mirador El Rinc&oacute;n M&aacute;gico',NULL,'.',NULL,1,4,NULL,'2024-12-17 15:35:54','2024-12-17 15:35:54',1505),
(583,820,NULL,2,NULL,'Mirador y Restaurante El P&oacute;sito',NULL,'.',NULL,1,5,NULL,'2024-12-17 15:45:30','2024-12-17 15:45:30',1505),
(584,820,NULL,2,NULL,'Restaurante la Caba&ntilde;a',NULL,'.',NULL,1,6,NULL,'2024-12-17 15:51:54','2024-12-17 15:51:54',1505),
(585,807,NULL,2,NULL,'HOSPEDAJE','El Bosquecito','.',NULL,1,6,NULL,'2024-12-17 16:30:36','2024-12-17 16:30:36',1505),
(586,807,NULL,2,NULL,'HOSPEDAJE','Hotel Fazenda','.',NULL,1,7,NULL,'2024-12-17 16:30:55','2024-12-17 16:30:55',1505),
(587,820,NULL,2,NULL,'COMIDA','Cafeteria donde Morayma','.',NULL,1,7,NULL,'2024-12-17 16:31:44','2024-12-17 16:31:44',1505),
(588,820,NULL,2,NULL,'Restaurante','Restaurante Quinta Maria Regina','.',NULL,1,8,NULL,'2024-12-17 16:39:37','2024-12-17 16:39:37',1505),
(589,820,NULL,2,NULL,'COMIDA','Sophie &ldquo;Cafe al Natural&quot;','.',NULL,1,9,NULL,'2024-12-17 16:45:08','2024-12-17 16:45:08',1505),
(590,820,NULL,2,NULL,'COMIDA','Resto Caf&eacute; &ldquo;Xalaj&rsquo;te&rdquo;','.',NULL,1,10,NULL,'2024-12-17 16:48:42','2024-12-17 16:48:42',1505),
(591,820,NULL,2,NULL,'COMIDA','SUPER POLLO UNION JUAREZ','.',NULL,1,11,NULL,'2024-12-22 17:12:34','2024-12-22 17:12:34',1505),
(592,820,NULL,2,NULL,'COMIDA','La P&eacute;rgola ','.',NULL,1,12,NULL,'2024-12-22 17:22:18','2024-12-22 17:22:18',1505),
(593,820,NULL,2,NULL,'COMIDA','Ja Tse Caf&eacute;','.',NULL,1,13,NULL,'2024-12-22 17:32:50','2024-12-22 17:32:50',1505),
(594,820,NULL,2,NULL,'COMIDA','Dinocrepas &amp; Dinobebidas ','.',NULL,1,14,NULL,'2024-12-22 17:54:04','2024-12-22 17:54:04',1505),
(595,820,NULL,2,NULL,'COMIDA','Cafeter&iacute;a T&rsquo; Kape Tat','.',NULL,1,15,NULL,'2024-12-22 18:02:52','2024-12-22 18:02:52',1505),
(596,820,NULL,2,NULL,'COMIDA','Mirador &ldquo;El Barquito&rdquo;','.',NULL,1,16,NULL,'2024-12-22 18:23:00','2024-12-22 18:23:00',1505),
(597,820,NULL,2,NULL,'COMIDA','Restaurante-Mirador-Hotel La Suiza','.',NULL,1,17,NULL,'2024-12-22 18:26:38','2024-12-22 18:26:38',1505),
(598,820,NULL,2,NULL,'COMIDA',' Restaurante &ldquo;El Laurel&rdquo;','.',NULL,1,18,NULL,'2024-12-22 18:33:41','2024-12-22 18:33:41',1505),
(599,807,NULL,2,NULL,'HOSPEDAJE','Hospedaje La Casa de Don Luis','.',NULL,1,8,NULL,'2024-12-22 18:50:18','2024-12-22 18:50:18',1505),
(600,807,NULL,2,NULL,'HOSPEDAJE','Restaurante-Mirador-Hotel La Suiza','.',NULL,1,10,NULL,'2024-12-22 19:13:16','2024-12-22 19:13:16',1505),
(601,820,NULL,2,NULL,'COMIDA','Restaurante Esquipulas','.',NULL,1,19,NULL,'2024-12-22 19:18:51','2024-12-22 19:18:51',1505);

/*Table structure for table `WEBMenuSeccionesArticulos` */

DROP TABLE IF EXISTS `WEBMenuSeccionesArticulos`;

CREATE TABLE `WEBMenuSeccionesArticulos` (
  `IDMENUSECCIONARTICULO` int(11) NOT NULL AUTO_INCREMENT,
  `IDMENUSECCION` int(11) NOT NULL,
  `IDARTICULO` int(11) NOT NULL,
  PRIMARY KEY (`IDMENUSECCIONARTICULO`),
  KEY `IDARTICULO` (`IDARTICULO`),
  KEY `IDMENUSECCION` (`IDMENUSECCION`),
  CONSTRAINT `WEBMenuSeccionesArticulos_ibfk_1` FOREIGN KEY (`IDARTICULO`) REFERENCES `WEBArticulos` (`IDARTICULO`),
  CONSTRAINT `WEBMenuSeccionesArticulos_ibfk_2` FOREIGN KEY (`IDMENUSECCION`) REFERENCES `WEBMenuSecciones` (`IDMENUSECCION`)
) ENGINE=InnoDB AUTO_INCREMENT=756 DEFAULT CHARSET=latin1 COLLATE=latin1_spanish_ci;

/*Data for the table `WEBMenuSeccionesArticulos` */

insert  into `WEBMenuSeccionesArticulos`(`IDMENUSECCIONARTICULO`,`IDMENUSECCION`,`IDARTICULO`) values 
(24,166,243),
(25,132,244),
(26,167,242),
(28,133,239),
(29,168,245),
(30,235,246),
(31,232,247),
(32,233,246),
(33,236,248),
(34,240,249),
(35,237,250),
(36,241,251),
(37,238,252),
(39,293,253),
(40,290,254),
(41,348,256),
(42,349,257),
(43,351,258),
(44,352,259),
(45,365,254),
(46,366,260),
(47,367,261),
(48,369,262),
(49,370,263),
(50,367,264),
(51,368,261),
(52,466,265),
(53,467,266),
(54,469,267),
(55,499,268),
(56,499,269),
(57,500,271),
(58,502,273),
(59,503,274),
(60,503,275),
(61,503,276),
(62,503,277),
(63,507,278),
(64,507,279),
(65,507,280),
(66,506,281),
(67,500,282),
(68,500,283),
(69,500,284),
(70,500,285),
(71,500,286),
(72,500,287),
(73,500,288),
(74,500,289),
(75,500,290),
(76,500,291),
(77,500,292),
(78,500,293),
(82,500,294),
(83,500,295),
(84,500,296),
(85,500,297),
(86,500,298),
(88,500,299),
(89,500,300),
(90,500,301),
(91,500,302),
(92,500,303),
(93,500,304),
(94,500,305),
(95,500,306),
(96,500,307),
(97,500,308),
(98,500,309),
(99,500,310),
(100,500,311),
(101,500,312),
(102,500,313),
(103,500,314),
(104,502,315),
(105,502,316),
(106,502,317),
(107,502,318),
(108,502,319),
(109,502,320),
(110,502,321),
(111,502,322),
(112,502,323),
(113,502,324),
(114,502,325),
(115,502,326),
(116,502,327),
(117,503,328),
(118,503,329),
(119,503,330),
(120,503,331),
(121,503,332),
(122,503,333),
(123,503,334),
(124,503,335),
(125,503,336),
(126,503,338),
(127,503,339),
(128,503,340),
(129,503,341),
(130,503,342),
(131,503,343),
(134,503,345),
(135,503,346),
(136,503,347),
(137,503,348),
(138,503,349),
(139,503,350),
(140,503,351),
(141,503,352),
(142,503,353),
(143,503,354),
(144,503,355),
(145,503,356),
(146,503,357),
(147,503,358),
(148,503,359),
(149,503,360),
(150,503,361),
(151,503,362),
(152,503,363),
(153,503,364),
(154,503,365),
(155,503,366),
(156,503,367),
(157,503,368),
(158,503,369),
(159,503,370),
(160,503,372),
(161,503,373),
(162,503,374),
(163,503,375),
(164,503,376),
(165,503,377),
(166,503,378),
(167,503,379),
(168,503,380),
(169,503,381),
(170,503,382),
(171,503,383),
(172,503,384),
(173,503,385),
(174,503,386),
(175,503,387),
(176,503,388),
(177,503,389),
(178,503,390),
(179,503,391),
(180,503,392),
(181,503,393),
(182,503,394),
(183,503,395),
(184,503,396),
(185,503,397),
(186,507,398),
(187,507,399),
(188,507,400),
(189,507,401),
(190,478,402),
(191,479,403),
(192,479,404),
(193,479,405),
(194,479,406),
(195,479,407),
(196,479,408),
(197,479,409),
(198,479,410),
(199,479,411),
(200,479,412),
(201,479,413),
(202,479,414),
(203,479,415),
(204,479,416),
(205,479,417),
(206,479,418),
(207,479,419),
(208,479,420),
(209,479,421),
(210,479,422),
(211,479,423),
(212,479,424),
(213,479,425),
(214,479,426),
(215,479,427),
(216,479,428),
(217,479,429),
(218,479,430),
(219,479,431),
(220,479,432),
(221,479,433),
(222,479,434),
(223,479,435),
(224,479,436),
(225,481,437),
(226,481,438),
(227,481,439),
(228,481,440),
(229,481,441),
(230,481,442),
(231,481,443),
(232,481,444),
(233,481,445),
(234,481,446),
(235,481,447),
(236,481,448),
(237,481,449),
(238,481,450),
(239,482,451),
(240,482,452),
(241,482,453),
(242,482,454),
(243,482,455),
(244,482,456),
(245,482,457),
(246,482,458),
(247,482,459),
(248,482,460),
(249,482,461),
(250,482,462),
(251,482,463),
(252,482,464),
(253,482,465),
(254,482,466),
(255,482,467),
(256,482,468),
(257,482,469),
(258,482,470),
(259,482,471),
(260,482,472),
(261,482,473),
(262,482,474),
(263,482,475),
(264,482,476),
(265,482,477),
(266,482,478),
(267,482,479),
(268,482,480),
(269,482,481),
(270,482,482),
(271,482,483),
(272,482,484),
(273,482,485),
(274,482,486),
(275,482,487),
(276,482,488),
(277,482,489),
(278,482,490),
(279,482,491),
(280,482,492),
(281,482,493),
(282,482,494),
(283,482,495),
(284,482,496),
(285,482,497),
(286,482,498),
(287,482,499),
(288,482,500),
(289,482,501),
(290,482,502),
(291,482,503),
(292,482,504),
(293,482,505),
(294,482,506),
(295,482,507),
(296,482,508),
(297,482,509),
(298,482,510),
(299,482,512),
(300,482,513),
(301,482,514),
(302,482,515),
(303,482,516),
(304,482,517),
(305,482,518),
(306,482,519),
(307,482,520),
(308,482,521),
(309,482,522),
(310,482,511),
(311,508,523),
(312,508,524),
(313,508,525),
(314,508,526),
(315,508,527),
(316,508,528),
(317,508,529),
(318,509,530),
(319,492,531),
(320,493,532),
(321,493,533),
(322,493,534),
(323,493,535),
(324,493,536),
(325,493,537),
(326,493,538),
(327,493,539),
(328,493,540),
(329,493,541),
(330,493,542),
(331,493,543),
(332,493,544),
(333,493,545),
(334,493,546),
(335,493,547),
(336,493,548),
(337,493,549),
(338,493,550),
(339,493,551),
(340,493,552),
(341,493,553),
(342,493,554),
(343,493,555),
(344,493,556),
(345,493,557),
(346,493,558),
(347,493,559),
(348,493,562),
(349,493,563),
(350,493,564),
(351,493,565),
(352,493,560),
(353,493,561),
(354,495,566),
(355,495,567),
(356,495,568),
(357,495,569),
(358,495,570),
(359,495,571),
(360,495,572),
(361,495,573),
(362,495,574),
(363,495,575),
(364,495,576),
(365,495,577),
(366,495,578),
(367,495,579),
(368,496,580),
(369,496,581),
(370,496,582),
(371,496,583),
(372,496,584),
(373,496,585),
(374,496,586),
(375,496,587),
(376,496,599),
(377,496,589),
(378,496,590),
(379,496,591),
(380,496,592),
(381,496,593),
(382,496,594),
(383,496,595),
(384,496,596),
(385,496,597),
(386,496,598),
(387,496,599),
(388,496,600),
(389,496,601),
(390,496,602),
(391,496,603),
(392,496,604),
(393,496,605),
(394,496,606),
(395,496,607),
(396,496,608),
(397,496,609),
(398,496,610),
(399,496,611),
(400,496,612),
(401,496,613),
(402,496,614),
(403,496,615),
(404,496,616),
(405,496,617),
(406,496,618),
(407,496,619),
(408,496,620),
(409,496,621),
(410,496,622),
(411,496,623),
(412,496,624),
(413,496,625),
(414,496,626),
(415,496,627),
(416,496,628),
(417,496,629),
(418,496,630),
(419,496,632),
(420,496,633),
(421,496,634),
(422,496,635),
(423,496,636),
(424,496,637),
(425,496,638),
(426,496,639),
(427,496,640),
(428,496,641),
(429,496,642),
(430,496,643),
(431,496,644),
(432,496,645),
(433,496,646),
(434,496,647),
(435,496,648),
(436,496,649),
(437,496,650),
(438,496,651),
(439,496,631),
(440,510,653),
(441,510,654),
(442,510,655),
(443,510,656),
(444,510,657),
(445,510,658),
(446,510,659),
(447,511,652),
(448,485,660),
(449,486,661),
(450,486,662),
(451,486,663),
(452,486,664),
(453,486,665),
(454,486,666),
(455,486,667),
(456,486,668),
(457,486,669),
(458,486,670),
(459,486,671),
(460,486,672),
(461,486,673),
(462,486,674),
(463,486,675),
(464,486,676),
(465,486,677),
(466,486,678),
(467,486,679),
(468,486,680),
(469,486,681),
(470,486,682),
(471,486,683),
(472,486,684),
(473,486,685),
(474,486,686),
(475,486,687),
(476,486,688),
(477,486,689),
(478,486,690),
(479,486,691),
(480,486,692),
(481,486,693),
(482,486,694),
(483,488,695),
(484,488,696),
(485,488,697),
(486,488,698),
(487,488,699),
(488,488,700),
(489,488,701),
(490,488,702),
(491,488,703),
(492,488,704),
(493,488,705),
(494,488,706),
(495,488,707),
(496,488,708),
(497,489,709),
(498,489,710),
(499,489,711),
(500,489,712),
(501,489,713),
(502,489,714),
(503,489,715),
(504,489,716),
(505,489,717),
(506,489,718),
(507,489,719),
(508,489,720),
(509,489,721),
(510,489,722),
(511,489,723),
(512,489,724),
(513,489,725),
(514,489,726),
(515,489,727),
(517,489,729),
(518,489,730),
(519,489,731),
(520,489,732),
(521,489,733),
(522,489,734),
(523,489,735),
(524,489,736),
(525,489,737),
(526,489,738),
(527,489,739),
(528,489,740),
(529,489,741),
(530,489,742),
(531,489,743),
(532,489,744),
(533,489,745),
(534,489,746),
(535,489,747),
(536,489,748),
(537,489,749),
(538,489,750),
(539,489,751),
(540,489,752),
(541,489,753),
(542,489,754),
(543,489,755),
(544,489,756),
(545,489,757),
(546,489,758),
(547,489,759),
(548,489,760),
(549,489,761),
(550,489,762),
(551,489,763),
(552,489,764),
(553,489,765),
(554,489,766),
(555,489,767),
(556,489,768),
(557,489,769),
(558,489,770),
(559,489,771),
(560,489,772),
(561,489,773),
(562,489,774),
(563,489,775),
(564,489,776),
(565,489,777),
(566,489,778),
(567,489,779),
(568,489,780),
(569,512,781),
(570,471,782),
(571,472,783),
(572,472,784),
(573,472,785),
(574,472,786),
(575,472,787),
(576,472,788),
(577,472,789),
(578,472,790),
(579,472,791),
(580,472,792),
(581,472,793),
(582,472,794),
(583,472,795),
(584,472,796),
(585,472,797),
(586,472,798),
(587,472,799),
(588,472,800),
(589,472,801),
(590,472,802),
(591,472,803),
(592,472,804),
(593,472,806),
(594,472,807),
(595,472,808),
(596,472,809),
(597,472,810),
(598,472,811),
(599,472,812),
(600,472,813),
(601,472,814),
(602,472,815),
(603,472,816),
(604,472,805),
(605,474,817),
(606,474,818),
(607,474,819),
(608,474,820),
(609,474,821),
(610,474,822),
(611,474,823),
(612,474,824),
(613,474,825),
(614,474,826),
(615,474,827),
(616,474,828),
(617,474,829),
(618,474,830),
(619,475,831),
(620,475,832),
(621,475,833),
(622,475,834),
(623,475,835),
(624,475,836),
(625,475,837),
(626,475,838),
(627,475,839),
(628,475,840),
(629,475,841),
(630,475,842),
(631,475,843),
(632,475,844),
(633,475,845),
(634,475,846),
(635,475,847),
(636,475,848),
(637,475,849),
(638,475,850),
(639,475,851),
(640,475,852),
(641,475,853),
(642,475,854),
(643,475,855),
(644,475,856),
(645,475,857),
(646,475,858),
(647,475,859),
(648,475,860),
(649,475,861),
(650,475,862),
(651,475,863),
(652,475,864),
(653,475,865),
(654,475,866),
(655,475,867),
(656,475,868),
(657,475,869),
(658,475,870),
(659,475,871),
(660,475,872),
(661,475,873),
(662,475,874),
(663,475,875),
(664,475,876),
(665,475,877),
(666,475,878),
(667,475,879),
(668,475,880),
(669,475,881),
(670,475,882),
(671,475,883),
(672,475,884),
(673,475,885),
(674,475,886),
(675,475,887),
(676,475,888),
(677,475,889),
(678,475,890),
(679,475,891),
(680,475,892),
(681,475,893),
(682,475,894),
(683,475,895),
(684,475,896),
(685,475,897),
(686,475,898),
(687,475,899),
(688,475,900),
(689,475,901),
(690,513,902),
(691,521,903),
(692,522,904),
(695,525,905),
(696,526,906),
(697,526,907),
(698,527,908),
(699,527,909),
(700,529,910),
(701,529,911),
(702,529,912),
(703,530,913),
(704,532,914),
(706,292,253),
(707,534,253),
(708,535,253),
(709,292,253),
(711,536,915),
(714,537,916),
(715,537,917),
(716,537,918),
(717,537,919),
(718,555,925),
(719,556,927),
(720,554,928),
(721,562,931),
(723,563,932),
(724,564,933),
(725,577,934),
(726,576,935),
(727,578,936),
(728,579,937),
(729,580,938),
(730,566,940),
(731,565,941),
(733,581,942),
(734,582,943),
(735,583,944),
(736,584,945),
(737,585,946),
(738,586,948),
(739,587,947),
(740,588,949),
(741,589,950),
(742,590,951),
(743,591,952),
(745,592,953),
(746,593,954),
(747,594,955),
(748,595,956),
(749,596,957),
(751,598,959),
(753,599,960),
(754,600,958),
(755,601,961);

/*Table structure for table `WEBMenuSeccionesTipoUso` */

DROP TABLE IF EXISTS `WEBMenuSeccionesTipoUso`;

CREATE TABLE `WEBMenuSeccionesTipoUso` (
  `IDSECCIONTIPOUSO` int(11) NOT NULL AUTO_INCREMENT,
  `SECCIONTIPOUSO` varchar(550) NOT NULL,
  PRIMARY KEY (`IDSECCIONTIPOUSO`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=latin1 COLLATE=latin1_spanish_ci;

/*Data for the table `WEBMenuSeccionesTipoUso` */

insert  into `WEBMenuSeccionesTipoUso`(`IDSECCIONTIPOUSO`,`SECCIONTIPOUSO`) values 
(1,'Banner'),
(2,'Diseño 1'),
(3,'Diseño 2'),
(4,'Diseño 3'),
(5,'Mapa'),
(6,'Contacto'),
(7,'Menu digital xenio'),
(8,'Funcionalidades xenio'),
(9,'Giros xenio'),
(10,'Clientes xenio'),
(11,'Planes xenio'),
(12,'Facturacion'),
(13,'Boton Enviar mensaje');

/*Table structure for table `WEBMenuTipo` */

DROP TABLE IF EXISTS `WEBMenuTipo`;

CREATE TABLE `WEBMenuTipo` (
  `IDMENUTIPO` int(11) NOT NULL AUTO_INCREMENT,
  `MENUTIPO` varchar(350) NOT NULL,
  `IDMENUTIPOUSO` int(11) NOT NULL,
  PRIMARY KEY (`IDMENUTIPO`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=latin1 COLLATE=latin1_spanish_ci;

/*Data for the table `WEBMenuTipo` */

insert  into `WEBMenuTipo`(`IDMENUTIPO`,`MENUTIPO`,`IDMENUTIPOUSO`) values 
(1,'Principal',1);

/* Trigger structure for table `SYSConfiguraWeb` */

DELIMITER $$

/*!50003 DROP TRIGGER*//*!50032 IF EXISTS */ /*!50003 `tg_SYSConfiguraWeb_BeforeInsert` */$$

/*!50003 CREATE */ /*!50017 DEFINER = 'root'@'%' */ /*!50003 TRIGGER `tg_SYSConfiguraWeb_BeforeInsert` BEFORE INSERT ON `SYSConfiguraWeb` FOR EACH ROW BEGIN
    DECLARE VV_IDEMPRESA INT;
    DECLARE VV_IDPERFILEMPRESA_COUNT INT;
    
	
	SELECT IDEMPRESA FROM ADMEmpresa WHERE IDEMPRESA = NEW.IDEMPRESA
	LIMIT 1 INTO VV_IDEMPRESA; 
	
	IF VV_IDEMPRESA IS NULL THEN
	
		INSERT INTO ADMEmpresa 
		(`IDEMPRESA`,
		`EMPPAGETITULO`,
		`EMPPAGEMETACONTENT`,
		`EMPRAZONSOCIAL`,
		`EMPCIUDAD`,
		`EMPDIRECCION`,
		`EMPTELEFONO`,
		`EMPPAGINAWEB`,
		`EMPGMAIL`,
		`EMPDESCRIPCION`)
		SELECT 
		IDEMPRESA,
		`EMPRAZONSOCIAL`,
		`EMPRAZONSOCIAL`,
		`EMPRAZONSOCIAL`,
		`EMPLOCALIDAD`,
		CONCAT('Calle: ',`EMPCALLE`,' Num. Ext: ',`EMPNUMEROEXT`,' Num. Int: ',`EMPNUMEROINT`,' Colonia: ',`EMPCOLONIA`,' C.p: ',`EMPCODIGOPOSTAL`,' Ciudad: ',`EMPLOCALIDAD`),
		`EMPTEL`,
		`EMPPAGINAWEB`,
		`EMPCORREO`,
		`EMPRAZONSOCIAL`
		 FROM DBERPAPPV2.`ADMEmpresas` 
		 WHERE IDEMPRESA = NEW.IDEMPRESA;
		 
		 SET VV_IDEMPRESA = NEW.IDEMPRESA;
	
	
	INSERT INTO `DBPAGINASWEBV2`.`WEBMenu` (
	   IDMENUORIGEN,
	  `IDEMPRESA`,
	  `IDMENUPADRE`,
	  `IDMENUESTATUS`,
	  `IDMENUTIPO`,
	  `MENCANTIDADPERSONASRESERVA`,
	  `MENCANTIDADPERSONASMAX`,
	  `MENCANTIDADPERSONASMIN`,
	  `MENVISIBLE`,
	  `MENTITULO`,
	  `MENTEXTO`,
	  `MENINICIO`,
	  `MENICONO`,
	  `MENRUTACARPETA`,
	  `MENIMAGEN`,
	  `MENLINK`,
	  `MENORDEN`,
	  `MENFECHA`
	)SELECT
	  IDMENU,
	  VV_IDEMPRESA,
	  `IDMENUPADRE`,
	  `IDMENUESTATUS`,
	  `IDMENUTIPO`,
	  `MENCANTIDADPERSONASRESERVA`,
	  `MENCANTIDADPERSONASMAX`,
	  `MENCANTIDADPERSONASMIN`,
	  `MENVISIBLE`,
	  `MENTITULO`,
	  `MENTEXTO`,
	  `MENINICIO`,
	  `MENICONO`,
	  `MENRUTACARPETA`,
	  `MENIMAGEN`,
	  `MENLINK`,
	  `MENORDEN`,
	   NEW.REGFECHA
	FROM
	  `DBPAGINASWEBV2`.`WEBMenu`
	WHERE `IDEMPRESA` = NEW.`IDEMPRESAWEBBASE`;
	
	
	INSERT INTO `DBPAGINASWEBV2`.`WEBMenuSecciones` (
	  `IDMENU`,
	  `IDSECCIONTIPOUSO`,
	  `IDSECCIONORIGEN`,
	  `SECTITULO`,
	  `SECSUBTITULO`,
	  `SECTEXTO`,
	  `SECICONO`,
	  `SECVISIBLE`,
	  `SECORDEN`,
	  `SECRUTAIMAGEN`,
	  `SECFECHA`,
	  `REGFECHA`,
	  `REGIDEMPLEADO`
	)SELECT
	   WEBMenu.`IDMENU`,
	  `IDSECCIONTIPOUSO`,
	  `IDSECCIONORIGEN`,
	  `SECTITULO`,
	  `SECSUBTITULO`,
	  `SECTEXTO`,
	  `SECICONO`,
	  `SECVISIBLE`,
	  `SECORDEN`,
	  `SECRUTAIMAGEN`,
	  `SECFECHA`,
	  WEBMenuSecciones.`REGFECHA`,
	  WEBMenuSecciones.`REGIDEMPLEADO`
	FROM
	  `DBPAGINASWEBV2`.`WEBMenuSecciones`
	INNER JOIN `WEBMenu`
	ON `WEBMenuSecciones`.`IDMENU` = `WEBMenu`.`IDMENUORIGEN`
	WHERE `WEBMenu`.`IDEMPRESA` = VV_IDEMPRESA;
	
	
 END IF;
		
UPDATE
`DBERPAPPV2`.`INVCatProductos`
SET
`PROPRECIOVENTAOL` = PROPRECIOVENTA
WHERE  IDEMPRESA = NEW.IDEMPRESA AND (PROPRECIOVENTAOL IS NULL OR PROPRECIOVENTAOL = '0.00');
UPDATE
`DBERPAPPV2`.`INVCatProductos`
SET
`PRODESCRIPCIONOL` = PRODESCRIPCION
WHERE  IDEMPRESA = NEW.IDEMPRESA AND (PRODESCRIPCIONOL IS NULL OR PRODESCRIPCIONOL = '');
UPDATE
`DBERPAPPV2`.`INVCatProductos`
SET
`PROVENTAOL` = 1
WHERE  IDEMPRESA = NEW.IDEMPRESA;
select count(*) 
from `DBERPESTRUCTURAV2`.`SYSPerfilesEmpresa`
where IDEMPRESA = NEW.IDEMPRESA 
and IDPERFIL = 184
limit 1 into VV_IDPERFILEMPRESA_COUNT;
IF VV_IDPERFILEMPRESA_COUNT IS NULL OR VV_IDPERFILEMPRESA_COUNT = 0 THEN
	INSERT INTO `DBERPESTRUCTURAV2`.`SYSPerfilesEmpresa` (
	  `IDEMPRESA`,
	  `IDPERFIL`,
	  `PEMCOMENTARIOS`
	)
	VALUES
	  (
	    NEW.IDEMPRESA,
	    184,
	    'Agregado desde la inserción del registro de configuración de paginas web y tienda online'
	  );
END IF;
  
    END */$$


DELIMITER ;

/* Trigger structure for table `SYSConfiguraWeb` */

DELIMITER $$

/*!50003 DROP TRIGGER*//*!50032 IF EXISTS */ /*!50003 `tg_SYSConfiguraWeb_AfterInsert` */$$

/*!50003 CREATE */ /*!50017 DEFINER = 'root'@'%' */ /*!50003 TRIGGER `tg_SYSConfiguraWeb_AfterInsert` AFTER INSERT ON `SYSConfiguraWeb` FOR EACH ROW BEGIN
    
    DECLARE VV_IDSUCURSAL INT;
 
	select `IDSUCURSAL` 
	from `DBERPAPPV2`.`ADMSucursales`
	where `IDEMPRESA` = NEW.IDEMPRESA AND `IDTIPOSUCURSAL` = 1
	LIMIT 1 INTO VV_IDSUCURSAL;
		
	INSERT INTO `DBPAGINASWEBV2`.`SYSConfigurawebSucursales` (
	  `IDCONFIGURAWEB`,
	  `IDSUCURSAL`,
	  `CWSSUCURSALINICIAL`)
	VALUES
	  (
	    NEW.IDCONFIGURAWEB,
	    VV_IDSUCURSAL,
	    '1');	
    END */$$


DELIMITER ;

/* Trigger structure for table `SYSConfigurawebSucursales` */

DELIMITER $$

/*!50003 DROP TRIGGER*//*!50032 IF EXISTS */ /*!50003 `tg_SYSConfigurawebSucursales_BeforeInsert` */$$

/*!50003 CREATE */ /*!50017 DEFINER = 'root'@'%' */ /*!50003 TRIGGER `tg_SYSConfigurawebSucursales_BeforeInsert` BEFORE INSERT ON `SYSConfigurawebSucursales` FOR EACH ROW BEGIN
	DECLARE VV_COUNT_IDCONFIGURAWEBSUCURSALES INT;
	select count(SYSConfigurawebSucursales.`IDCONFIGURAWEBSUCURSALES`) from SYSConfigurawebSucursales
	where SYSConfigurawebSucursales.`IDCONFIGURAWEB` = NEW.IDCONFIGURAWEB
	AND SYSConfigurawebSucursales.`CWSSUCURSALINICIAL` = 1
	LIMIT 1 INTO VV_COUNT_IDCONFIGURAWEBSUCURSALES;
	
	IF VV_COUNT_IDCONFIGURAWEBSUCURSALES >= 1 AND NEW.CWSSUCURSALINICIAL = 1 THEN
	
		SIGNAL SQLSTATE '12345' SET MESSAGE_TEXT = 'Ya se cuenta con una sucursal principal';
	
	END IF;
    END */$$


DELIMITER ;

/* Trigger structure for table `WEBContactoMensajes` */

DELIMITER $$

/*!50003 DROP TRIGGER*//*!50032 IF EXISTS */ /*!50003 `tg_WEBContactoMensajes_BeforeInsert` */$$

/*!50003 CREATE */ /*!50017 DEFINER = 'root'@'%' */ /*!50003 TRIGGER `tg_WEBContactoMensajes_BeforeInsert` BEFORE INSERT ON `WEBContactoMensajes` FOR EACH ROW BEGIN
    
    
	IF NEW.`REGFECHA` IS NULL THEN
	
		set NEW.`REGFECHA` = NOW();
		
	END IF;
    END */$$


DELIMITER ;

/* Function  structure for function  `fcn_FormatFechaEsp` */

/*!50003 DROP FUNCTION IF EXISTS `fcn_FormatFechaEsp` */;
DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` FUNCTION `fcn_FormatFechaEsp`(VP_FECHA TEXT) RETURNS varchar(100) CHARSET latin1
    DETERMINISTIC
BEGIN
	
	DECLARE VV_FECHAESP VARCHAR(100);
	DECLARE VV_DIA INT;
	DECLARE VV_MES INT;
	DECLARE DIA_LETRA TEXT;
	DECLARE MES_LETRA TEXT;
	
	SET VV_DIA = DATE_FORMAT(VP_FECHA,'%w');
	SET VV_MES = DATE_FORMAT(VP_FECHA,'%m');
	
	
	SET DIA_LETRA = 
	CASE
		WHEN VV_DIA=0 THEN 'Domingo'
		WHEN VV_DIA=1 THEN 'Lunes'
		WHEN VV_DIA=2 THEN 'Martes'
		WHEN VV_DIA=3 THEN 'M&iacute;ercoles'
		WHEN VV_DIA=4 THEN 'Jueves'
		WHEN VV_DIA=5 THEN 'Viernes'
		WHEN VV_DIA=6 THEN 'S&aacute;bado'
		ELSE ''
	END;
	
	SET MES_LETRA =
	CASE
		WHEN VV_MES=01 THEN 'Enero'
		WHEN VV_MES=02 THEN 'Febrero'
		WHEN VV_MES=03 THEN 'Marzo'
		WHEN VV_MES=04 THEN 'Abril'
		WHEN VV_MES=05 THEN 'Mayo'
		WHEN VV_MES=06 THEN 'Junio'
		WHEN VV_MES=07 THEN 'Julio'
		WHEN VV_MES=08 THEN 'Agosto'
		WHEN VV_MES=09 THEN 'Septiembre'
		WHEN VV_MES=10 THEN 'Octubre'
		WHEN VV_MES=11 THEN 'Noviembre'
		WHEN VV_MES=12 THEN 'Diciembre'
		ELSE ''
	END;
	
	SET VV_FECHAESP=DATE_FORMAT(VP_FECHA,CONCAT(DIA_LETRA,' %d',' de ',MES_LETRA,' de ','%Y'));
	RETURN VV_FECHAESP;
END */$$
DELIMITER ;

/* Function  structure for function  `SPLIT_STR` */

/*!50003 DROP FUNCTION IF EXISTS `SPLIT_STR` */;
DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` FUNCTION `SPLIT_STR`(X TEXT,
  delim VARCHAR(12),
  pos INT
) RETURNS text CHARSET latin1 COLLATE latin1_spanish_ci
    DETERMINISTIC
BEGIN 
     RETURN REPLACE(SUBSTRING(SUBSTRING_INDEX(X, delim, pos),
       LENGTH(SUBSTRING_INDEX(X, delim, pos -1)) + 1),
       delim, '');
END */$$
DELIMITER ;

/* Procedure structure for procedure `spFormularioDinamicoCabeceraDetalleGeneral` */

/*!50003 DROP PROCEDURE IF EXISTS  `spFormularioDinamicoCabeceraDetalleGeneral` */;

DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` PROCEDURE `spFormularioDinamicoCabeceraDetalleGeneral`(
  IN `accion` TEXT,/*ACCION NUEVO,EDITAR O ELIMINAR*/
  IN `NombreTabla` TEXT,/*NOMBRE DE LA TABLA*/
  IN `idTablaCampo` TEXT,/*NOMBRE DE LA COMLUMNA ID*/
  IN `idTablaValor` TEXT,/*VALOR DE LA COLUMNA ID*/
  IN `NombreCampos` TEXT,/*NOMBRE DE TODAS LA COLUMNAS DE LA TABLA*/
  IN `DatosCampos` TEXT,/*VALOR DE TODAS LAS COLUMNAS DE LAS TABLAS*/
  
  IN `accionD` TEXT,
  IN `NombreTablaD` TEXT,
  IN `idTablaCampoD` TEXT,
  IN `idTablaValorD` TEXT,
  IN `NombreCamposD` TEXT,
  IN `DatosCamposD` TEXT,
  
  IN `varInfo` TEXT/*CONCATNACION DE REGIDUSUARIO,IDSUCURSAL,IDFUNCION,DIRECCIONMAC, DIRECCIONIP */
)
BEGIN
DECLARE VV_MENSAJENUM TEXT;
DECLARE VV_NUMEROERROR INT DEFAULT NULL;
DECLARE VV_ETIQUETA VARCHAR(250);
DECLARE VV_MENSAJE VARCHAR(200);
DECLARE VV_TIPO ENUM('success','info','warning','danger');
DECLARE VV_AUTOHIDDEN INT;  
DECLARE VV_MENSAJE_CATALOGO TEXT DEFAULT NULL;
DECLARE `_rollback` BOOL DEFAULT 0;
DECLARE CODE CHAR(5) DEFAULT '00000';
DECLARE msg TEXT;
DECLARE msgError TEXT;
DECLARE VV_IDFUNCIONMENSAJE INT;
DECLARE VV_PRFCANTIDADMAXIMA INT;
DECLARE VV_PRFLIMITACONTRATO INT;
DECLARE VV_FORVISTA VARCHAR(550);
DECLARE VV_FECHACONTRATO DATETIME;
DECLARE EXIT HANDLER FOR SQLSTATE '12345'	
BEGIN
	SET `_rollback` = 1;
	ROLLBACK;	
	GET DIAGNOSTICS CONDITION 1 CODE = MYSQL_ERRNO,	msgError = MESSAGE_TEXT;
	SET @VV_CONSDINAM = CONCAT(
	'INSERT INTO ADMLogErrores (NUMERO,MENSAJE,REGFECHA,REGIDUSUARIO,IDSUCURSAL,IDFUNCION,DIRECCIONMAC, DIRECCIONIP) VALUES 
	(',CODE,
	',"',
	msgError,
	'","',
	CURRENT_TIMESTAMP,
	'",',
	varInfo,
	')'
	);
	PREPARE SENTENCIA FROM @VV_CONSDINAM;
	EXECUTE SENTENCIA;
	DEALLOCATE PREPARE SENTENCIA;
	SELECT NUMEROERROR,ETIQUETA,MENSAJE,TIPO,`AUTOHIDDEN` 
	FROM `DBERPESTRUCTURAV2`.`SYSAlerta` 
	WHERE NUMEROERROR=CODE 
	AND IDFUNCION=@VV_IDFUNCION 
	LIMIT 1 INTO VV_NUMEROERROR,VV_ETIQUETA,VV_MENSAJE,VV_TIPO,VV_AUTOHIDDEN;
		
	IF VV_NUMEROERROR IS NULL  THEN
		SELECT NUMEROERROR,ETIQUETA,MENSAJE,TIPO,`AUTOHIDDEN` 
		FROM `DBERPESTRUCTURAV2`.`SYSAlerta` 
		WHERE NUMEROERROR=CODE 
		LIMIT 1 INTO VV_NUMEROERROR,VV_ETIQUETA,VV_MENSAJE,VV_TIPO,VV_AUTOHIDDEN;
	END IF;
	IF VV_NUMEROERROR IS NULL THEN	   
		SELECT 0 AS REGRESOID, 
		CODE AS MENSAJENUM,
		msg AS MENSAJE,
		CODE AS EMENSAJENUM, 
		"danger" AS TIPO, 
		0 AS AUTOHIDDEN, 
		"Error" AS ETIQUETA LIMIT 1;
	ELSE 
		SELECT 
		VV_NUMEROERROR AS EMENSAJENUM,
		VV_ETIQUETA AS ETIQUETA,
		VV_MENSAJE AS MENSAJE,
		VV_TIPO AS TIPO,
		VV_AUTOHIDDEN AS AUTOHIDDEN
		LIMIT 1;
		
	END IF;  
			
END;
DECLARE EXIT HANDLER FOR SQLEXCEPTION
BEGIN
	SET `_rollback` = 1;
	ROLLBACK;
	GET DIAGNOSTICS CONDITION 1 CODE = MYSQL_ERRNO,	msgError = MESSAGE_TEXT;
	SET @VV_CONSDINAM = CONCAT(
	'INSERT INTO ADMLogErrores (NUMERO,MENSAJE,REGFECHA,REGIDUSUARIO,IDSUCURSAL,IDFUNCION,DIRECCIONMAC, DIRECCIONIP) VALUES 
	(',
	CODE,
	',"',
	msgError,
	'","',
	CURRENT_TIMESTAMP,
	'",',
	varInfo,
	')'
	);
	PREPARE SENTENCIA FROM @VV_CONSDINAM;
	EXECUTE SENTENCIA;
	DEALLOCATE PREPARE SENTENCIA;
	SELECT NUMEROERROR,ETIQUETA,MENSAJE,TIPO,`AUTOHIDDEN` 
	FROM `DBERPESTRUCTURAV2`.`SYSAlerta` 
	WHERE NUMEROERROR=CODE 
	AND IDFUNCION=@VV_IDFUNCION 
	LIMIT 1 INTO VV_NUMEROERROR,VV_ETIQUETA,VV_MENSAJE,VV_TIPO,VV_AUTOHIDDEN;
		
	IF VV_NUMEROERROR IS NULL  THEN
		SELECT NUMEROERROR,ETIQUETA,MENSAJE,TIPO,`AUTOHIDDEN` 
		FROM `DBERPESTRUCTURAV2`.`SYSAlerta` 
		WHERE NUMEROERROR=CODE 
		LIMIT 1 INTO VV_NUMEROERROR,VV_ETIQUETA,VV_MENSAJE,VV_TIPO,VV_AUTOHIDDEN;
	END IF;
	IF VV_NUMEROERROR IS NULL THEN	   
		SELECT 0 AS REGRESOID, 
		CODE AS MENSAJENUM,
		msg AS MENSAJE,
		CODE AS EMENSAJENUM, 
		"danger" AS TIPO, 
		0 AS AUTOHIDDEN, 
		"Error" AS ETIQUETA LIMIT 1;
	ELSE 
		SELECT 
		VV_NUMEROERROR AS EMENSAJENUM,
		VV_ETIQUETA AS ETIQUETA,
		VV_MENSAJE AS MENSAJE,
		VV_TIPO AS TIPO,
		VV_AUTOHIDDEN AS AUTOHIDDEN
		LIMIT 1;
		
	END IF;  
			
END;
START TRANSACTION;
  
SET @VV_REGIDUSUARIO = SPLIT_STR(varInfo,",",1);	
SET @VV_IDSUCURSAL   = SPLIT_STR(varInfo,",",2);
SELECT  SPLIT_STR(varInfo,",",3) INTO @VV_IDFUNCION;  
SELECT IFNULL(`IDPERFIL`,0),IFNULL(`IDEMPLEADO`,0)
FROM DBERPAPPV2.`ADMUsuarios` 
WHERE `IDUSUARIO` = @VV_REGIDUSUARIO
LIMIT 1 INTO @VV_IDPERFIL,@VV_IDEMPLEADO;
SELECT ADMSucursales.`IDEMPRESA`
FROM `DBERPAPPV2`.`ADMSucursales`
WHERE `IDSUCURSAL` = @VV_IDSUCURSAL 
LIMIT 1 INTO @VV_IDEMPRESA;
SELECT `PFNUEVO`,`PFEDITAR`,`PFELIMINAR`,`PFCRITERIOTABLA`,`PFCONSULTAR`,`PFCRITERIOCONSULTA`
FROM `DBERPESTRUCTURAV2`.`SYSPerfilFuncion`
WHERE `IDPERFIL` = @VV_IDPERFIL
AND `IDFUNCION` = @VV_IDFUNCION
LIMIT 1 INTO @VV_PFNUEVO,@VV_PFEDITAR,@VV_PFELIMINAR,@VV_PFCRITERIOTABLA,@VV_PFCONSULTAR,@VV_PFCRITERIOCONSULTA;
IF accion = 'nuevo' THEN
	IF idTablaValor IS NULL OR idTablaValor <= 0 THEN
		SET @VV_CONSDINAM = CONCAT(
		'INSERT INTO ',
		NombreTabla,
		' (',
		NombreCampos,
		')',' VALUES (',
		DatosCampos,
		')');
		
	END IF;
	PREPARE SENTENCIA FROM @VV_CONSDINAM;
	EXECUTE SENTENCIA;
	DEALLOCATE PREPARE SENTENCIA;
	SET @VV_ID = LAST_INSERT_ID();
	SET @VV_MENSAJENUM = 1;
	SET VV_MENSAJE='Los datos fueron guardados con éxito';
	
END IF;
IF accion = 'editar'  THEN 
	SET @VV_SELECTPREVIOXX = REPLACE(NombreCampos,',',',"NULL"),COALESCE(');
	SET @VV_SELECTPREVIOXX = CONCAT('COALESCE(',@VV_SELECTPREVIOXX,',"NULL")');
	SET @VV_CONSDINAMSELECT = CONCAT(
	"SELECT CONCAT_WS('´,´',",@VV_SELECTPREVIOXX ,") AS VALORESOLD FROM  ",
	NombreTabla,
	" WHERE ",
	idTablaCampo,
	"=",
	idTablaValor,
	" INTO @VV_ColumnasOld "
	);
	PREPARE SENTENCIA FROM @VV_CONSDINAMSELECT;
	EXECUTE SENTENCIA;
	DEALLOCATE PREPARE SENTENCIA;  
	SET @VV_CONSDINAM = CONCAT(
	'UPDATE ',
	NombreTabla,
	' SET ',
	DatosCampos,
	' WHERE ',
	idTablaCampo,
	'=',
	idTablaValor
	);
	
	PREPARE SENTENCIA FROM @VV_CONSDINAM;
	EXECUTE SENTENCIA;
	DEALLOCATE PREPARE SENTENCIA;
	
	SET @VV_MENSAJENUM = 3;
	SET VV_MENSAJE = "El registro se actualizó correctamente";
END IF;
IF accion = 'eliminar' THEN 
	SET @VV_SELECTPREVIOXX = REPLACE(NombreCampos,',',',"NULL"),COALESCE(');
	SET @VV_SELECTPREVIOXX = CONCAT('COALESCE(',@VV_SELECTPREVIOXX,',"NULL")');
	SET @VV_CONSDINAMSELECT = CONCAT(
	"SELECT CONCAT_WS('´,´',",@VV_SELECTPREVIOXX ,") AS VALORESOLD FROM  ",
	NombreTabla,
	" WHERE ",
	idTablaCampo,
	"=",
	idTablaValor,
	" INTO @VV_ColumnasOld "
	);
	PREPARE SENTENCIA FROM @VV_CONSDINAMSELECT;
	EXECUTE SENTENCIA;
	DEALLOCATE PREPARE SENTENCIA;  
	SET @VV_CONSDINAM = CONCAT(
	'DELETE FROM ',
	NombreTabla,
	' WHERE ',
	idTablaCampo,
	'=',
	idTablaValor
	);
	
	PREPARE SENTENCIA FROM @VV_CONSDINAM;
	EXECUTE SENTENCIA;
	DEALLOCATE PREPARE SENTENCIA;
	
	SET @VV_MENSAJENUM = 2;
	SET VV_MENSAJE='El registro se eliminó correctamente';
	
END IF;
IF accionD = 'nuevo' THEN 
	IF idTablaValor > 0 THEN
		
		SET @VV_ID = idTablaValor;
		
	END IF;
	IF @VV_ID > 0 THEN
	
		SET @NombreCamposD = CONCAT(idTablaCampo, ',', NombreCamposD);
		SET @DatosCamposD = CONCAT(@VV_ID, ',', DatosCamposD);
		SET @VV_CONSDINAM_DETA = CONCAT(
		'INSERT INTO ',
		NombreTablaD,
		' (',
		@NombreCamposD,
		')',
		' VALUES (',
		@DatosCamposD,
		')'
		);
		
		PREPARE SENTENCIA_DETA FROM @VV_CONSDINAM_DETA;
		EXECUTE SENTENCIA_DETA;
		DEALLOCATE PREPARE SENTENCIA_DETA;
		
		SET @VV_MENSAJENUM = 1;
		SET VV_MENSAJE='Los datos fueron guardados con éxito';
	
	END IF;
END IF;
IF accionD = 'editar' THEN 
	SET @VV_SELECTPREVIOXX = REPLACE(NombreCamposD,',',',"NULL"),COALESCE(');
	SET @VV_SELECTPREVIOXX = CONCAT('COALESCE(',@VV_SELECTPREVIOXX,',"NULL")');
	SET @VV_CONSDINAMSELECT = CONCAT(
	"SELECT CONCAT_WS('´,´',",@VV_SELECTPREVIOXX ,") AS VALORESOLD FROM  ",
	NombreTablaD,
	" WHERE ",
	idTablaCampoD,
	"=",
	idTablaValorD,
	" INTO @VV_ColumnasOldD "
	);
	PREPARE SENTENCIA FROM @VV_CONSDINAMSELECT;
	EXECUTE SENTENCIA;
	DEALLOCATE PREPARE SENTENCIA;  
	SET @VV_CONSDINAM_DETA = CONCAT(
	'UPDATE ',
	NombreTablaD,
	' SET ',
	DatosCamposD,
	' WHERE ',
	idTablaCampoD,
	'=',
	idTablaValorD
	);
	
	PREPARE SENTENCIA_DETA FROM @VV_CONSDINAM_DETA;
	EXECUTE SENTENCIA_DETA;
	DEALLOCATE PREPARE SENTENCIA_DETA;
	
	SET @VV_MENSAJENUM = 3;
	SET VV_MENSAJE = "El registro se actualizó correctamente";
	
END IF;
IF accionD = 'eliminar' THEN
	SET @VV_SELECTPREVIOXX = REPLACE(NombreCamposD,',',',"NULL"),COALESCE(');
	SET @VV_SELECTPREVIOXX = CONCAT('COALESCE(',@VV_SELECTPREVIOXX,',"NULL")');
	SET @VV_CONSDINAMSELECT = CONCAT(
	"SELECT CONCAT_WS('´,´',",@VV_SELECTPREVIOXX ,") AS VALORESOLD FROM  ",
	NombreTablaD,
	" WHERE ",
	idTablaCampoD,
	"=",
	idTablaValorD,
	" INTO @VV_ColumnasOldD "
	);
	PREPARE SENTENCIA FROM @VV_CONSDINAMSELECT;
	EXECUTE SENTENCIA;
	DEALLOCATE PREPARE SENTENCIA;  
	SET @VV_CONSDINAM = CONCAT(
	'DELETE FROM ',
	NombreTablaD,
	' WHERE ',
	idTablaCampoD,
	'=',
	idTablaValorD
	);
	PREPARE SENTENCIA FROM @VV_CONSDINAM;
	EXECUTE SENTENCIA;
	DEALLOCATE PREPARE SENTENCIA;
	SET @VV_MENSAJENUM = 2;
	SET VV_MENSAJE='El registro se eliminó correctamente';
END IF;
IF `_rollback` = 0 THEN
	COMMIT;
	-- IF accion='eliminar' OR accion='editar' THEN
	
-- 	SELECT `MENSAJE` 
-- 	FROM `DBERPESTRUCTURAV2`.`SYSFuncionesMensajes` 
-- 	WHERE `DBERPESTRUCTURAV2`.`SYSFuncionesMensajes`.IDFUNCION=@VV_IDFUNCION 
-- 	AND `DBERPESTRUCTURAV2`.`SYSFuncionesMensajes`.ACCION=accion 
-- 	AND `DBERPESTRUCTURAV2`.`SYSFuncionesMensajes`.ACTIVO=1 
-- 	-- AND DBERPESTRUCTURAV2.SYSFuncionesMensajes.`MENSAJETIPO` = @VV_MENSAJETIPO
-- 	LIMIT 1 INTO VV_MENSAJE_CATALOGO;
-- 	
-- 	IF VV_MENSAJE_CATALOGO IS NOT NULL THEN
-- 		SET VV_MENSAJE = VV_MENSAJE_CATALOGO;
-- 	END IF;      
	
	SELECT @VV_MENSAJENUM AS MENSAJENUM,
	VV_ETIQUETA AS ETIQUETA,
	VV_MENSAJE AS MENSAJE,
	VV_TIPO AS TIPO,
	VV_AUTOHIDDEN AS AUTOHIDDEN,
	@VV_ID  AS REGRESOID LIMIT 1;
END IF;
END */$$
DELIMITER ;

/* Procedure structure for procedure `spFormularioDinamicoGeneral` */

/*!50003 DROP PROCEDURE IF EXISTS  `spFormularioDinamicoGeneral` */;

DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` PROCEDURE `spFormularioDinamicoGeneral`(
  IN accion VARCHAR(35),
  IN NombreTabla TEXT,
  IN idTablaCampo TEXT,
  IN idTablaValor INT,
  IN NombreCampos TEXT,
  IN DatosCampos TEXT,
  /*in idTablaDetalleCampo text*/
  IN `varInfo` TEXT
 
)
BEGIN
DECLARE VV_MENSAJENUM TEXT;
DECLARE VV_NUMEROERROR INT DEFAULT NULL;
DECLARE VV_ETIQUETA VARCHAR(50);
DECLARE VV_MENSAJE VARCHAR(200);
DECLARE VV_TIPO ENUM('success','info','warning','danger');
DECLARE VV_AUTOHIDDEN INT;  
DECLARE VV_MENSAJE_CATALOGO TEXT DEFAULT (NULL);
DECLARE `_rollback` BOOL DEFAULT 0;
DECLARE CODE CHAR(5) DEFAULT '00000';
DECLARE msg TEXT;
DECLARE msgError TEXT;
DECLARE CONTINUE HANDLER FOR SQLSTATE '12345'
BEGIN
	SET `_rollback` = 1;
	ROLLBACK;
	GET DIAGNOSTICS CONDITION 1 CODE = MYSQL_ERRNO,
	msg = MESSAGE_TEXT;
	
	SELECT NUMEROERROR,ETIQUETA,MENSAJE,TIPO,`AUTOHIDDEN` 
	FROM `DBERPESTRUCTURAV2`.`SYSAlerta` 
	WHERE NUMEROERROR=CODE 
	AND IDFUNCION=@VV_IDFUNCION 
	LIMIT 1 INTO VV_NUMEROERROR,VV_ETIQUETA,VV_MENSAJE,VV_TIPO,VV_AUTOHIDDEN;
		
	IF VV_NUMEROERROR IS NULL  THEN
		SELECT NUMEROERROR,ETIQUETA,MENSAJE,TIPO,`AUTOHIDDEN` 
		FROM `DBERPESTRUCTURAV2`.`SYSAlerta` 
		WHERE NUMEROERROR=CODE 
		LIMIT 1 INTO VV_NUMEROERROR,VV_ETIQUETA,VV_MENSAJE,VV_TIPO,VV_AUTOHIDDEN;
	END IF;
	IF VV_NUMEROERROR IS NULL THEN	   
		SELECT 0 AS REGRESOID, 
		CODE AS MENSAJENUM,
		msg AS MENSAJE,
		CODE AS EMENSAJENUM, 
		"danger" AS TIPO, 
		0 AS AUTOHIDDEN, 
		"Error" AS ETIQUETA LIMIT 1;
	ELSE 
		SELECT 
		VV_NUMEROERROR AS EMENSAJENUM,
		VV_ETIQUETA AS ETIQUETA,
		VV_MENSAJE AS MENSAJE,
		VV_TIPO AS TIPO,
		VV_AUTOHIDDEN AS AUTOHIDDEN
		LIMIT 1;
		
	END IF;  
	
END;
DECLARE CONTINUE HANDLER FOR SQLEXCEPTION
BEGIN
	SET `_rollback` = 1;
	ROLLBACK;
	GET DIAGNOSTICS CONDITION 1 CODE = MYSQL_ERRNO,
	msg = MESSAGE_TEXT;
	SELECT NUMEROERROR,ETIQUETA,MENSAJE,TIPO,`AUTOHIDDEN` 
	FROM `DBERPESTRUCTURAV2`.`SYSAlerta` 
	WHERE NUMEROERROR=CODE 
	AND IDFUNCION=@VV_IDFUNCION 
	LIMIT 1 INTO VV_NUMEROERROR,VV_ETIQUETA,VV_MENSAJE,VV_TIPO,VV_AUTOHIDDEN;
		
	IF VV_NUMEROERROR IS NULL  THEN
		SELECT NUMEROERROR,ETIQUETA,MENSAJE,TIPO,`AUTOHIDDEN` 
		FROM `DBERPESTRUCTURAV2`.`SYSAlerta` 
		WHERE NUMEROERROR=CODE 
		LIMIT 1 INTO VV_NUMEROERROR,VV_ETIQUETA,VV_MENSAJE,VV_TIPO,VV_AUTOHIDDEN;
	END IF;
	IF VV_NUMEROERROR IS NULL THEN	   
		SELECT 0 AS REGRESOID, 
		CODE AS MENSAJENUM,
		msg AS MENSAJE,
		CODE AS EMENSAJENUM, 
		"danger" AS TIPO, 
		0 AS AUTOHIDDEN, 
		"Error" AS ETIQUETA LIMIT 1;
	ELSE 
		SELECT 
		VV_NUMEROERROR AS EMENSAJENUM,
		VV_ETIQUETA AS ETIQUETA,
		VV_MENSAJE AS MENSAJE,
		VV_TIPO AS TIPO,
		VV_AUTOHIDDEN AS AUTOHIDDEN
		LIMIT 1;
		
	END IF;  
END;
START TRANSACTION;
SET @VV_REGIDUSUARIO = SPLIT_STR(varInfo,",",1);	
SET @VV_IDSUCURSAL   = SPLIT_STR(varInfo,",",2);
SELECT  SPLIT_STR(varInfo,",",3) INTO @VV_IDFUNCION;  
SELECT IFNULL(`IDPERFIL`,0),IFNULL(`IDEMPLEADO`,0)
FROM DBERPAPPV2.`ADMUsuarios` 
WHERE `IDUSUARIO` = @VV_REGIDUSUARIO
LIMIT 1 INTO @VV_IDPERFIL,@VV_IDEMPLEADO;
SELECT ADMSucursales.`IDEMPRESA`
FROM `DBERPAPPV2`.`ADMSucursales`
WHERE `IDSUCURSAL` = @VV_IDSUCURSAL 
LIMIT 1 INTO @VV_IDEMPRESA;
SELECT `PFNUEVO`,`PFEDITAR`,`PFELIMINAR`,`PFCRITERIOTABLA`,`PFCONSULTAR`,`PFCRITERIOCONSULTA`
FROM `DBERPESTRUCTURAV2`.`SYSPerfilFuncion`
WHERE `IDPERFIL` = @VV_IDPERFIL
AND `IDFUNCION` = @VV_IDFUNCION
LIMIT 1 INTO @VV_PFNUEVO,@VV_PFEDITAR,@VV_PFELIMINAR,@VV_PFCRITERIOTABLA,@VV_PFCONSULTAR,@VV_PFCRITERIOCONSULTA;
IF accion = 'nuevo' THEN 
	-- IF @VV_PFNUEVO = 1 THEN
		
		SET @VV_IF = SPLIT_STR (DatosCampos, ',', 3);
		SET @VV_IF = SPLIT_STR (@VV_IF, "'", 2);
		SET @VV_CONSDINAM = CONCAT(
		'INSERT INTO ',
		NombreTabla,
		' (',
		NombreCampos,
		')',
		' VALUES (',
		DatosCampos,
		')'
		);
		PREPARE SENTENCIA FROM @VV_CONSDINAM;
		EXECUTE SENTENCIA;
		DEALLOCATE PREPARE SENTENCIA;
		SET @VV_MENSAJETIPO = 1;
		SET @VV_ID = LAST_INSERT_ID();
		SET @VV_MENSAJENUM = 1;
		SET VV_TIPO='success';
		SET VV_AUTOHIDDEN=1;
		SET VV_ETIQUETA='Correcto';
		SET VV_MENSAJE='Los datos fueron guardados con éxito';
		
END IF;  
IF accion = 'editar'  THEN 
	 
	-- IF @VV_PFEDITAR = 1 THEN
			 
		SET @VV_SELECTPREVIOXX = REPLACE(NombreCampos,',',',"NULL"),COALESCE(');
		SET @VV_SELECTPREVIOXX = CONCAT('COALESCE(',@VV_SELECTPREVIOXX,',"NULL")');
		SET @VV_CONSDINAMSELECT = CONCAT(
		"SELECT CONCAT_WS('´,´',",@VV_SELECTPREVIOXX ,") AS VALORESOLD FROM  ",
		NombreTabla,
		" WHERE ",
		idTablaCampo,
		"=",
		idTablaValor,
		" INTO @VV_ColumnasOld "
		);
		PREPARE SENTENCIA FROM @VV_CONSDINAMSELECT;
		EXECUTE SENTENCIA;
		DEALLOCATE PREPARE SENTENCIA;  
		SET @VV_CONSDINAM = CONCAT(
		'UPDATE ',
		NombreTabla,
		' SET ',
		DatosCampos,
		' WHERE ',
		idTablaCampo,
		'=',
		idTablaValor
		);
		PREPARE SENTENCIA FROM @VV_CONSDINAM;
		EXECUTE SENTENCIA;
		DEALLOCATE PREPARE SENTENCIA;
		SET @VV_MENSAJETIPO = 1;
		SET @VV_MENSAJENUM = 3;
		SET VV_TIPO='info';
		SET VV_AUTOHIDDEN=1;
		SET VV_ETIQUETA='Correcto';
		SET VV_MENSAJE='El registro se actualizó correctamente';
		
END IF;
IF accion = 'eliminar' THEN
	-- IF @VV_PFELIMINAR = 1 THEN
			
		SET @VV_SELECTPREVIOXX = REPLACE(NombreCampos,',',',"NULL"),COALESCE(');
		SET @VV_SELECTPREVIOXX = CONCAT('COALESCE(',@VV_SELECTPREVIOXX,',"NULL")');
		SET @VV_CONSDINAMSELECT = CONCAT(
		"SELECT CONCAT_WS('´,´',",@VV_SELECTPREVIOXX ,") AS VALORESOLD FROM  ",
		NombreTabla,
		" WHERE ",
		idTablaCampo,
		"=",
		idTablaValor,
		" INTO @VV_ColumnasOld "
		);
		PREPARE SENTENCIA FROM @VV_CONSDINAMSELECT;
		EXECUTE SENTENCIA;
		DEALLOCATE PREPARE SENTENCIA;  
		SET @VV_CONSDINAM = CONCAT(
		'DELETE FROM ',
		NombreTabla,
		' WHERE ',
		idTablaCampo,
		'=',
		idTablaValor
		);
		PREPARE SENTENCIA FROM @VV_CONSDINAM;
		EXECUTE SENTENCIA;
		DEALLOCATE PREPARE SENTENCIA;
		SET @VV_MENSAJENUM = 2;
		
		SET @VV_MENSAJETIPO = 1;
		SET VV_TIPO='danger';
		SET VV_AUTOHIDDEN=1;
		SET VV_ETIQUETA='Correcto';
		SET VV_MENSAJE='El registro se eliminó correctamente';
		
	
END IF;  
IF `_rollback` = 0 THEN 
-- 	
-- 	SELECT NUMEROERROR,ETIQUETA,MENSAJE,TIPO,`AUTOHIDDEN` 
-- 	FROM `DBERPESTRUCTURAV2`.`SYSAlerta` 
-- 	WHERE NUMEROERROR=CODE 
-- 	AND IDFUNCION=@VV_IDFUNCION 
-- 	LIMIT 1 INTO VV_NUMEROERROR,VV_ETIQUETA,VV_MENSAJE,VV_TIPO,VV_AUTOHIDDEN;
-- 	
-- 	
-- 	IF VV_NUMEROERROR IS NULL  THEN
-- 		SELECT NUMEROERROR,ETIQUETA,MENSAJE,TIPO,`AUTOHIDDEN` 
-- 		FROM `DBERPESTRUCTURAV2`.`SYSAlerta` 
-- 		WHERE NUMEROERROR=CODE 
-- 		LIMIT 1 INTO VV_NUMEROERROR,VV_ETIQUETA,VV_MENSAJE,VV_TIPO,VV_AUTOHIDDEN;
-- 	END IF;
-- 	IF VV_NUMEROERROR IS NULL THEN	   
-- 		SELECT 0 AS REGRESOID, 
-- 		msg AS MENSAJE,
-- 		CODE AS EMENSAJENUM, 
-- 		"danger" AS TIPO, 
-- 		0 AS AUTOHIDDEN, 
-- 		"Error" AS ETIQUETA LIMIT 1;
-- 	ELSE 
-- 		SELECT 
-- 		VV_NUMEROERROR AS EMENSAJENUM,
-- 		VV_ETIQUETA AS ETIQUETA,
-- 		VV_MENSAJE AS MENSAJE,
-- 		VV_TIPO AS TIPO,
-- 		VV_AUTOHIDDEN AS AUTOHIDDEN
-- 		LIMIT 1;
-- 		
-- 	END IF;  
-- ELSE	  
	COMMIT; 
	     
	SELECT @VV_MENSAJENUM AS MENSAJENUM, VV_ETIQUETA AS ETIQUETA, VV_MENSAJE AS MENSAJE, VV_TIPO AS TIPO, VV_AUTOHIDDEN AS AUTOHIDDEN, @VV_ID  AS REGRESOID LIMIT 1;
END IF;
END */$$
DELIMITER ;

/* Procedure structure for procedure `sp_VOLVentasEnviosTabulador` */

/*!50003 DROP PROCEDURE IF EXISTS  `sp_VOLVentasEnviosTabulador` */;

DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` PROCEDURE `sp_VOLVentasEnviosTabulador`(IN VP_IDEMPRESA_CFG INT, IN VP_IDEMPRESA INT, IN VP_IDSUCURSAL INT, IN VP_IDPAIS INT, IN VP_IDESTADO INT, IN VP_IDMUNICIPIO INT, IN VP_IDCOLONIA INT)
BEGIN
DECLARE VV_IDPROMOCION INT;
DECLARE VV_IDPROMOCIONDETONA INT;
DECLARE VV_MENSAJENUM TEXT;
DECLARE VV_NUMEROERROR INT DEFAULT NULL;
DECLARE VV_ETIQUETA VARCHAR(50);
DECLARE VV_MENSAJE VARCHAR(200);
DECLARE VV_TIPO ENUM('success','info','warning','danger');
DECLARE VV_AUTOHIDDEN INT;  
DECLARE VV_MENSAJE_CATALOGO TEXT DEFAULT (NULL);
DECLARE `_rollback` BOOL DEFAULT 0;
DECLARE CODE CHAR(5) DEFAULT '00000';
DECLARE msg TEXT;
DECLARE VV_IDTABULADORPROVEEDOR INT;
DECLARE VV_IDTABULADOR_IF INT;
DECLARE VV_IDTABULADOR INT;
DECLARE VV_TABPRECIOVENTA DECIMAL(18,4);
DECLARE VV_COLONIA TEXT;
DECLARE VV_EMPRAZONSOCIAL_PROVEEDOR TEXT;
DECLARE VV_TABULADORTIPOUSO TEXT;
DECLARE VV_NOMBREPROVEEDOR_TIPO TEXT;
  DECLARE done INT DEFAULT FALSE ;
  DECLARE cur CURSOR FOR 
  SELECT VOLVentasEnviosTabuladorProveedor.`IDTABULADORPROVEEDOR`
  FROM `VOLVentasEnviosTabuladorProveedor` 
  INNER JOIN `VOLVentasEnviosTabuladorProveedorConfigura`
  ON `VOLVentasEnviosTabuladorProveedor`.`IDTABULADORPROVEEDOR` = `VOLVentasEnviosTabuladorProveedorConfigura`.`IDTABULADORPROVEEDOR`
  WHERE `VOLVentasEnviosTabuladorProveedorConfigura`.`IDEMPRESA` = VP_IDEMPRESA_CFG
  ORDER BY VOLVentasEnviosTabuladorProveedor.`IDTABULADORPROVEEDOR` DESC; 
	 DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE ;
DECLARE CONTINUE HANDLER FOR SQLSTATE '12345'
BEGIN
	SET `_rollback` = 1;
	ROLLBACK;
	GET DIAGNOSTICS CONDITION 1 CODE = MYSQL_ERRNO,
	msg = MESSAGE_TEXT;
END;
DECLARE CONTINUE HANDLER FOR SQLEXCEPTION
BEGIN
	SET `_rollback` = 1;
	ROLLBACK;
	GET DIAGNOSTICS CONDITION 1 CODE = MYSQL_ERRNO,
	msg = MESSAGE_TEXT;
END;
START TRANSACTION;
	
	  CREATE TEMPORARY TABLE VOLVentasEnviosTabulador_TMP (
	 IDTABULADOR INT UNSIGNED NOT NULL DEFAULT 0
	 ,TABPRECIOVENTA VARCHAR(550) NOT NULL
	 ,COLONIA VARCHAR(550) NULL
	 ,EMPRAZONSOCIAL_PROVEEDOR VARCHAR(550) NOT NULL
	 ,TABULADORTIPOUSO VARCHAR(550) NOT NULL
	 ,NOMBREPROVEEDOR_TIPO VARCHAR(550) NOT NULL
	) ENGINE=MEMORY;
	OPEN cur ;
	ins_loop :
	LOOP
	SET done = FALSE ;
	FETCH cur INTO  VV_IDTABULADORPROVEEDOR;
	IF done 
	THEN LEAVE ins_loop ;
	END IF ;	
	SET VV_IDTABULADOR = NULL;
	SET VV_IDTABULADOR_IF = NULL;
	SELECT IDTABULADOR
	FROM vw_VOLVentasEnviosTabulador_Matriz 
	WHERE IDTABULADORESTATUS = 2 
	AND IDEMPRESA_CONFIGURA = VP_IDEMPRESA_CFG 
	AND IDTABULADORPROVEEDOR = VV_IDTABULADORPROVEEDOR
	AND IDCOLONIA = VP_IDCOLONIA
	LIMIT 1 INTO VV_IDTABULADOR;
	
	IF VV_IDTABULADOR = 0 OR VV_IDTABULADOR IS NULL THEN
	
		SELECT IDTABULADOR, TABPRECIOVENTA, COLONIA, EMPRAZONSOCIAL_PROVEEDOR, TABULADORTIPOUSO, NOMBREPROVEEDOR_TIPO 
		FROM vw_VOLVentasEnviosTabulador_Matriz 
		WHERE IDTABULADORESTATUS = 1 
		AND IDEMPRESA_CONFIGURA = VP_IDEMPRESA_CFG 
		AND IDEMPRESA = VP_IDEMPRESA
		AND IDSUCURSAL = VP_IDSUCURSAL
		AND IDCOLONIA = VP_IDCOLONIA
		-- AND IF(IDCOLONIA IS NULL, IDCOLONIA IS NULL , IDCOLONIA = VP_IDCOLONIA)
		AND IDTABULADORPROVEEDOR = VV_IDTABULADORPROVEEDOR
		LIMIT 1 INTO 
		VV_IDTABULADOR,
		VV_TABPRECIOVENTA,
		VV_COLONIA,
		VV_EMPRAZONSOCIAL_PROVEEDOR,
		VV_TABULADORTIPOUSO,
		VV_NOMBREPROVEEDOR_TIPO;
		
		IF VV_IDTABULADOR = 0 OR VV_IDTABULADOR IS NULL THEN
		
			SELECT IDTABULADOR, TABPRECIOVENTA, COLONIA, EMPRAZONSOCIAL_PROVEEDOR, TABULADORTIPOUSO, NOMBREPROVEEDOR_TIPO 
			FROM vw_VOLVentasEnviosTabulador_Matriz 
			WHERE IDTABULADORESTATUS = 1 
			AND IDEMPRESA_CONFIGURA = VP_IDEMPRESA_CFG 
			AND IDEMPRESA = VP_IDEMPRESA
			AND IDSUCURSAL = VP_IDSUCURSAL
			AND IDCOLONIA IS NULL
			-- AND IF(IDCOLONIA IS NULL, IDCOLONIA IS NULL , IDCOLONIA = VP_IDCOLONIA)
			AND IDTABULADORPROVEEDOR = VV_IDTABULADORPROVEEDOR
			LIMIT 1 INTO 
			VV_IDTABULADOR,
			VV_TABPRECIOVENTA,
			VV_COLONIA,
			VV_EMPRAZONSOCIAL_PROVEEDOR,
			VV_TABULADORTIPOUSO,
			VV_NOMBREPROVEEDOR_TIPO;
			
		END IF;		
		
		IF VV_IDTABULADOR = 0 OR VV_IDTABULADOR IS NULL THEN
		
			SELECT IDTABULADOR, TABPRECIOVENTA, COLONIA, EMPRAZONSOCIAL_PROVEEDOR, TABULADORTIPOUSO, NOMBREPROVEEDOR_TIPO 
			FROM vw_VOLVentasEnviosTabulador_Matriz 
			WHERE IDTABULADORESTATUS = 1 
			AND IDEMPRESA_CONFIGURA = VP_IDEMPRESA_CFG 
			AND IDEMPRESA = VP_IDEMPRESA
			AND IDSUCURSAL IS NULL
			AND IDCOLONIA = VP_IDCOLONIA
			-- AND IF(IDCOLONIA IS NULL, IDCOLONIA IS NULL , IDCOLONIA = VP_IDCOLONIA)
			AND IDTABULADORPROVEEDOR = VV_IDTABULADORPROVEEDOR
			LIMIT 1 INTO 
			VV_IDTABULADOR,
			VV_TABPRECIOVENTA,
			VV_COLONIA,
			VV_EMPRAZONSOCIAL_PROVEEDOR,
			VV_TABULADORTIPOUSO,
			VV_NOMBREPROVEEDOR_TIPO;
			
		END IF;
		
		IF VV_IDTABULADOR = 0 OR VV_IDTABULADOR IS NULL THEN
		
			SELECT IDTABULADOR, TABPRECIOVENTA, COLONIA, EMPRAZONSOCIAL_PROVEEDOR, TABULADORTIPOUSO, NOMBREPROVEEDOR_TIPO 
			FROM vw_VOLVentasEnviosTabulador_Matriz 
			WHERE IDTABULADORESTATUS = 1 
			AND IDEMPRESA_CONFIGURA = VP_IDEMPRESA_CFG 
			AND IDEMPRESA = VP_IDEMPRESA
			AND IDSUCURSAL IS NULL
			AND IDCOLONIA IS NULL
			-- AND IF(IDCOLONIA IS NULL, IDCOLONIA IS NULL , IDCOLONIA = VP_IDCOLONIA)
			AND IDTABULADORPROVEEDOR = VV_IDTABULADORPROVEEDOR
			LIMIT 1 INTO 
			VV_IDTABULADOR,
			VV_TABPRECIOVENTA,
			VV_COLONIA,
			VV_EMPRAZONSOCIAL_PROVEEDOR,
			VV_TABULADORTIPOUSO,
			VV_NOMBREPROVEEDOR_TIPO;
			
		END IF;		
				
		IF VV_IDTABULADOR = 0 OR VV_IDTABULADOR IS NULL THEN
		
			SELECT IDTABULADOR, TABPRECIOVENTA, COLONIA, EMPRAZONSOCIAL_PROVEEDOR, TABULADORTIPOUSO, NOMBREPROVEEDOR_TIPO 
			FROM vw_VOLVentasEnviosTabulador_Matriz 
			WHERE IDTABULADORESTATUS = 1 
			AND IDEMPRESA_CONFIGURA = VP_IDEMPRESA_CFG 
			AND IDEMPRESA IS NULL
			AND IDSUCURSAL IS NULL
			AND IDCOLONIA = VP_IDCOLONIA
			-- AND IF(IDCOLONIA IS NULL, IDCOLONIA IS NULL , IDCOLONIA = VP_IDCOLONIA)
			AND IDTABULADORPROVEEDOR = VV_IDTABULADORPROVEEDOR
			LIMIT 1 INTO 
			VV_IDTABULADOR,
			VV_TABPRECIOVENTA,
			VV_COLONIA,
			VV_EMPRAZONSOCIAL_PROVEEDOR,
			VV_TABULADORTIPOUSO,
			VV_NOMBREPROVEEDOR_TIPO;
			
		END IF;
		
		IF VV_IDTABULADOR = 0 OR VV_IDTABULADOR IS NULL THEN
		
			SELECT IDTABULADOR, TABPRECIOVENTA, COLONIA, EMPRAZONSOCIAL_PROVEEDOR, TABULADORTIPOUSO, NOMBREPROVEEDOR_TIPO 
			FROM vw_VOLVentasEnviosTabulador_Matriz 
			WHERE IDTABULADORESTATUS = 1 
			AND IDEMPRESA_CONFIGURA = VP_IDEMPRESA_CFG 
			AND IDEMPRESA = VP_IDEMPRESA
			AND IDSUCURSAL = VP_IDSUCURSAL
			AND IDCOLONIA = VP_IDCOLONIA
			-- AND IF(IDCOLONIA IS NULL, IDCOLONIA IS NULL , IDCOLONIA = VP_IDCOLONIA)
			AND IDTABULADORPROVEEDOR = VV_IDTABULADORPROVEEDOR
			LIMIT 1 INTO 
			VV_IDTABULADOR,
			VV_TABPRECIOVENTA,
			VV_COLONIA,
			VV_EMPRAZONSOCIAL_PROVEEDOR,
			VV_TABULADORTIPOUSO,
			VV_NOMBREPROVEEDOR_TIPO;
			
		END IF;		
		
		
		INSERT INTO VOLVentasEnviosTabulador_TMP 
		(IDTABULADOR,TABPRECIOVENTA,COLONIA,EMPRAZONSOCIAL_PROVEEDOR,TABULADORTIPOUSO,NOMBREPROVEEDOR_TIPO)		
		VALUES(
		VV_IDTABULADOR,
		VV_TABPRECIOVENTA,
		VV_COLONIA,
		VV_EMPRAZONSOCIAL_PROVEEDOR,
		VV_TABULADORTIPOUSO,
		VV_NOMBREPROVEEDOR_TIPO);
		
	END IF;
	
	END LOOP ins_loop ;
	CLOSE cur ;
		
 SELECT *,CONCAT('$',CONVERT(FORMAT(VOLVentasEnviosTabulador_TMP.TABPRECIOVENTA,2) USING utf8mb4)) AS `TABPRECIOVENTA$` FROM VOLVentasEnviosTabulador_TMP;
  DROP TABLE VOLVentasEnviosTabulador_TMP;
  		 
-- 	SET @VV_MENSAJENUM = 1;
-- 	set @VV_ID = VV_IDPROMOCION;
-- 	SET @VV_MENSAJETIPO = 1;
-- 	SET VV_TIPO='danger';
-- 	SET VV_AUTOHIDDEN=1;
-- 	SET VV_ETIQUETA='Correcto';
-- 	SET VV_MENSAJE='¡La promoción fue replicada correctamente!';	 
	 
IF `_rollback` THEN 
  
		SELECT 0 AS REGRESOID, 
		msg AS MENSAJE,
		CODE AS EMENSAJENUM, 
		"danger" AS TIPO, 
		0 AS AUTOHIDDEN, 
		"Error" AS ETIQUETA LIMIT 1;
ELSE	  
	COMMIT; 
     
--  	SELECT @VV_MENSAJENUM AS MENSAJENUM, VV_ETIQUETA AS ETIQUETA, VV_MENSAJE AS MENSAJE, VV_TIPO AS TIPO, VV_AUTOHIDDEN AS AUTOHIDDEN, @VV_ID  AS REGRESOID LIMIT 1;
    END IF;
    END */$$
DELIMITER ;

/*Table structure for table `vw_SYSconfiguraWebTemas_SelectCarrito` */

DROP TABLE IF EXISTS `vw_SYSconfiguraWebTemas_SelectCarrito`;

/*!50001 DROP VIEW IF EXISTS `vw_SYSconfiguraWebTemas_SelectCarrito` */;
/*!50001 DROP TABLE IF EXISTS `vw_SYSconfiguraWebTemas_SelectCarrito` */;

/*!50001 CREATE TABLE  `vw_SYSconfiguraWebTemas_SelectCarrito`(
 `IDTEMACARRITO` int(11) ,
 `TEMACARRITO` varchar(450) ,
 `DESCRIPCION` varchar(500) 
)*/;

/*Table structure for table `vw_WEBContactoMensajes` */

DROP TABLE IF EXISTS `vw_WEBContactoMensajes`;

/*!50001 DROP VIEW IF EXISTS `vw_WEBContactoMensajes` */;
/*!50001 DROP TABLE IF EXISTS `vw_WEBContactoMensajes` */;

/*!50001 CREATE TABLE  `vw_WEBContactoMensajes`(
 `IDWEBCONTACTOMENSAJE` int(11) ,
 `IDEMPRESA` int(11) ,
 `WCMNOMBRECOMPLETO` varchar(450) ,
 `WCMCORREO` varchar(250) ,
 `WCMNUMEROTELEFONICO` varchar(250) ,
 `WCMMENSAJE` varchar(750) ,
 `REGFECHA` varchar(24) 
)*/;

/*Table structure for table `vw_FrmWEBMenuSecciones_Detalle` */

DROP TABLE IF EXISTS `vw_FrmWEBMenuSecciones_Detalle`;

/*!50001 DROP VIEW IF EXISTS `vw_FrmWEBMenuSecciones_Detalle` */;
/*!50001 DROP TABLE IF EXISTS `vw_FrmWEBMenuSecciones_Detalle` */;

/*!50001 CREATE TABLE  `vw_FrmWEBMenuSecciones_Detalle`(
 `IDMENUSECCION` int(11) ,
 `IDMENU` int(11) ,
 `IDSECCIONTIPOUSO` int(11) ,
 `IDSECCIONORIGEN` int(11) ,
 `SECTITULO` varchar(100) ,
 `SECSUBTITULO` text ,
 `SECTEXTO` text ,
 `SECICONO` varchar(100) ,
 `SECVISIBLE` int(2) ,
 `SECORDEN` int(2) ,
 `SECRUTAIMAGEN` varchar(750) ,
 `SECFECHA` datetime ,
 `SECFECHAf` varchar(10) ,
 `REGFECHASEC` datetime ,
 `REGIDEMPLEADOSEC` int(11) ,
 `IDMENUORIGEN` int(11) ,
 `IDEMPRESA` int(11) ,
 `IDMENUPADRE` int(11) ,
 `IDMENUESTATUS` int(11) ,
 `IDMENUTIPO` int(11) ,
 `MENVISIBLE` varchar(35) ,
 `MENTITULO` varchar(150) ,
 `MENTEXTO` text ,
 `MENINICIO` int(2) ,
 `MENICONO` varchar(222) ,
 `MENRUTACARPETA` text ,
 `MENIMAGEN` varchar(200) ,
 `MENLINK` text ,
 `MENORDEN` int(11) ,
 `MENFECHA` datetime ,
 `MENFECHAf` varchar(10) ,
 `REGFECHA` datetime ,
 `REGIDEMPLEADO` int(11) ,
 `MENCANTIDADPERSONASMAX` int(11) ,
 `MENCANTIDADPERSONASRESERVA` int(11) ,
 `MENCANTIDADPERSONASMIN` int(11) ,
 `SECCIONTIPOUSO` varchar(550) 
)*/;

/*Table structure for table `vw_WEBMenu_Seccion` */

DROP TABLE IF EXISTS `vw_WEBMenu_Seccion`;

/*!50001 DROP VIEW IF EXISTS `vw_WEBMenu_Seccion` */;
/*!50001 DROP TABLE IF EXISTS `vw_WEBMenu_Seccion` */;

/*!50001 CREATE TABLE  `vw_WEBMenu_Seccion`(
 `IDMENU` int(11) ,
 `IDEMPRESA` int(11) ,
 `IDMENUPADRE` int(11) ,
 `MENVISIBLE` varchar(35) ,
 `MENTITULO` varchar(150) ,
 `MENTEXTO` text ,
 `MENINICIO` int(2) ,
 `MENICONO` varchar(222) ,
 `MENRUTACARPETA` text ,
 `MENIMAGEN` varchar(200) ,
 `MENLINK` text ,
 `MENORDEN` int(11) ,
 `MENFECHA` datetime 
)*/;

/*Table structure for table `vw_FrmWEBMenu` */

DROP TABLE IF EXISTS `vw_FrmWEBMenu`;

/*!50001 DROP VIEW IF EXISTS `vw_FrmWEBMenu` */;
/*!50001 DROP TABLE IF EXISTS `vw_FrmWEBMenu` */;

/*!50001 CREATE TABLE  `vw_FrmWEBMenu`(
 `IDMENU` int(11) ,
 `IDMENUORIGEN` int(11) ,
 `IDEMPRESA` int(11) ,
 `IDMENUPADRE` int(11) ,
 `IDMENUESTATUS` int(11) ,
 `IDMENUTIPO` int(11) ,
 `MENVISIBLE` varchar(35) ,
 `MENTITULO` varchar(150) ,
 `MENTEXTO` text ,
 `MENINICIO` int(2) ,
 `MENICONO` varchar(222) ,
 `MENRUTACARPETA` text ,
 `MENIMAGEN` varchar(200) ,
 `MENLINK` text ,
 `MENORDEN` int(11) ,
 `MENFECHA` datetime ,
 `REGFECHA` datetime ,
 `REGIDEMPLEADO` int(11) ,
 `MENCANTIDADPERSONASMAX` int(11) ,
 `MENCANTIDADPERSONASRESERVA` int(11) ,
 `MENCANTIDADPERSONASMIN` int(11) ,
 `MENUTIPO` varchar(350) 
)*/;

/*Table structure for table `vw_SYSConfiguraWebSucursales_Select` */

DROP TABLE IF EXISTS `vw_SYSConfiguraWebSucursales_Select`;

/*!50001 DROP VIEW IF EXISTS `vw_SYSConfiguraWebSucursales_Select` */;
/*!50001 DROP TABLE IF EXISTS `vw_SYSConfiguraWebSucursales_Select` */;

/*!50001 CREATE TABLE  `vw_SYSConfiguraWebSucursales_Select`(
 `IDSUCURSAL` int(11) ,
 `SUCURSAL` varchar(150) ,
 `IDEMPRESA` int(11) ,
 `IDCONFIGURAWEB` int(11) 
)*/;

/*Table structure for table `vw_SYSConfiguraWeb` */

DROP TABLE IF EXISTS `vw_SYSConfiguraWeb`;

/*!50001 DROP VIEW IF EXISTS `vw_SYSConfiguraWeb` */;
/*!50001 DROP TABLE IF EXISTS `vw_SYSConfiguraWeb` */;

/*!50001 CREATE TABLE  `vw_SYSConfiguraWeb`(
 `IDCONFIGURAWEB` int(11) ,
 `IDEMPRESA` int(11) ,
 `IDSUCURSAL` int(11) ,
 `CFWUSAPAGINAWEB` int(11) ,
 `IDTEMAPAGEWEB` int(11) ,
 `CFWUSACARRITOONLINE` int(11) ,
 `IDTEMACARRITO` int(11) ,
 `CFWSUBDOMINIO` varchar(450) ,
 `CFWDOMINIO` varchar(450) ,
 `IDEMPRESAWEBBASE` int(11) ,
 `REGIDEMPLEADO` int(11) ,
 `REGFECHA` datetime ,
 `IDWEBQR` int(11) ,
 `EMPPAGETITULO` varchar(120) ,
 `EMPPAGEMETACONTENT` text ,
 `EMPRAZONSOCIAL` varchar(350) ,
 `EMPPAGEICONO` varchar(200) ,
 `EMPPAGELOGO` varchar(200) ,
 `EMPPAGELOGO2` varchar(200) ,
 `EMPDOMINIO` varchar(100) ,
 `EMPCLAVE` varchar(7) ,
 `EMPCIUDAD` varchar(170) ,
 `EMPDIRECCION` varchar(250) ,
 `EMPTELEFONO` varchar(60) ,
 `EMPPAGINAWEB` varchar(222) ,
 `EMPGMAIL` text ,
 `EMPFACEBOOK` varchar(100) ,
 `EMPYOUTUBE` text ,
 `EMPTWITTER` text ,
 `EMPINSTAGRAM` text ,
 `EMPDESCRIPCION` text ,
 `EMPCODIGODEPAISWA` varchar(60) ,
 `EMPCODIGODEAREAWA` varchar(60) ,
 `EMPMENSAJEWA` text ,
 `EMPNUMEROWHATSAPP` varchar(60) ,
 `IDTEMATIPO` int(11) ,
 `TEMA` varchar(450) ,
 `DESCRIPCION` varchar(500) ,
 `TEMATIPO` varchar(350) ,
 `TEMACARRITO` varchar(450) ,
 `DESCRIPCIONONLINE` varchar(500) ,
 `EMPRAZONSOCIALWEBBASE` varchar(350) ,
 `CFVPRECIOSCONIVA` int(11) ,
 `IDMUNICIPIO` int(11) ,
 `NOMBREMUNICIPIO` varchar(60) ,
 `DIRECCIONEMPRESA` text ,
 `WQRDESCRIPCION` varchar(350) ,
 `IDENVIONOTIFICACIONOL` int(1) ,
 `IDENVIOCORREOOL` int(1) 
)*/;

/*Table structure for table `vw_FrmWEBArticulos` */

DROP TABLE IF EXISTS `vw_FrmWEBArticulos`;

/*!50001 DROP VIEW IF EXISTS `vw_FrmWEBArticulos` */;
/*!50001 DROP TABLE IF EXISTS `vw_FrmWEBArticulos` */;

/*!50001 CREATE TABLE  `vw_FrmWEBArticulos`(
 `IDARTICULO` int(11) ,
 `IDARTPADRE` int(11) ,
 `IDEMPRESA` int(11) ,
 `ARTTITULO` text ,
 `ARTSUBTITULO` text ,
 `ARTBOOTSICON` varchar(150) ,
 `ARTRUTACARPETA` text ,
 `ARTIMAGEN` text ,
 `ARTVERENCARRUSEL` int(11) ,
 `ARTIMAGENCARRUSEL` text ,
 `ARTTEXTO` text ,
 `ARTTEXTO2` text ,
 `ARTLINK` text ,
 `ARTORDEN` int(11) ,
 `ARTVISIBLE` int(11) ,
 `ARTFECHA` datetime ,
 `ARTFECHAf` varchar(10) ,
 `ARTFECHACLASE` date ,
 `ARTIDEMPLEADO` int(11) 
)*/;

/*Table structure for table `vw_WEBArticulos` */

DROP TABLE IF EXISTS `vw_WEBArticulos`;

/*!50001 DROP VIEW IF EXISTS `vw_WEBArticulos` */;
/*!50001 DROP TABLE IF EXISTS `vw_WEBArticulos` */;

/*!50001 CREATE TABLE  `vw_WEBArticulos`(
 `IDARTICULO` int(11) ,
 `IDARTPADRE` int(11) ,
 `IDEMPRESA` int(11) ,
 `ARTTITULO` text ,
 `ARTSUBTITULO` text ,
 `ARTBOOTSICON` varchar(150) ,
 `ARTRUTACARPETA` text ,
 `ARTIMAGEN` text ,
 `ARTVERENCARRUSEL` int(11) ,
 `ARTIMAGENCARRUSEL` text ,
 `ARTTEXTO` text ,
 `ARTTEXTO2` text ,
 `ARTLINK` text ,
 `ARTORDEN` int(11) ,
 `ARTVISIBLE` int(11) ,
 `ARTFECHA` datetime ,
 `ARTFECHAf` varchar(10) ,
 `ARTFECHACLASE` date ,
 `ARTIDEMPLEADO` int(11) 
)*/;

/*Table structure for table `vw_SYSConfiguraWebSucursales` */

DROP TABLE IF EXISTS `vw_SYSConfiguraWebSucursales`;

/*!50001 DROP VIEW IF EXISTS `vw_SYSConfiguraWebSucursales` */;
/*!50001 DROP TABLE IF EXISTS `vw_SYSConfiguraWebSucursales` */;

/*!50001 CREATE TABLE  `vw_SYSConfiguraWebSucursales`(
 `IDCONFIGURAWEBSUCURSALES` int(11) ,
 `IDCONFIGURAWEB` int(11) ,
 `IDSUCURSAL` int(11) ,
 `CWSSUCURSALINICIAL` int(11) ,
 `IDEMPRESA` int(11) ,
 `IDWEBQR` int(11) ,
 `SUCURSAL` varchar(150) 
)*/;

/*Table structure for table `vw_SYSConfiguraWebTemas_SelectWeb` */

DROP TABLE IF EXISTS `vw_SYSConfiguraWebTemas_SelectWeb`;

/*!50001 DROP VIEW IF EXISTS `vw_SYSConfiguraWebTemas_SelectWeb` */;
/*!50001 DROP TABLE IF EXISTS `vw_SYSConfiguraWebTemas_SelectWeb` */;

/*!50001 CREATE TABLE  `vw_SYSConfiguraWebTemas_SelectWeb`(
 `IDTEMAPAGEWEB` int(11) ,
 `TEMAWEB` varchar(450) ,
 `DESCRIPCION` varchar(500) 
)*/;

/*Table structure for table `vw_WEBMenu` */

DROP TABLE IF EXISTS `vw_WEBMenu`;

/*!50001 DROP VIEW IF EXISTS `vw_WEBMenu` */;
/*!50001 DROP TABLE IF EXISTS `vw_WEBMenu` */;

/*!50001 CREATE TABLE  `vw_WEBMenu`(
 `IDMENU` int(11) ,
 `IDMENUORIGEN` int(11) ,
 `IDEMPRESA` int(11) ,
 `IDMENUPADRE` int(11) ,
 `IDMENUESTATUS` int(11) ,
 `IDMENUTIPO` int(11) ,
 `MENVISIBLE` varchar(35) ,
 `MENTITULO` varchar(150) ,
 `MENTEXTO` text ,
 `MENINICIO` int(2) ,
 `MENICONO` varchar(222) ,
 `MENRUTACARPETA` text ,
 `MENIMAGEN` varchar(200) ,
 `MENLINK` text ,
 `MENORDEN` int(11) ,
 `MENFECHA` datetime ,
 `REGFECHA` datetime ,
 `REGIDEMPLEADO` int(11) ,
 `MENCANTIDADPERSONASMAX` int(11) ,
 `MENCANTIDADPERSONASRESERVA` int(11) ,
 `MENCANTIDADPERSONASMIN` int(11) ,
 `MENUTIPO` varchar(350) 
)*/;

/*Table structure for table `vw_WEBMenuSecciones_Detalle` */

DROP TABLE IF EXISTS `vw_WEBMenuSecciones_Detalle`;

/*!50001 DROP VIEW IF EXISTS `vw_WEBMenuSecciones_Detalle` */;
/*!50001 DROP TABLE IF EXISTS `vw_WEBMenuSecciones_Detalle` */;

/*!50001 CREATE TABLE  `vw_WEBMenuSecciones_Detalle`(
 `IDMENUSECCION` int(11) ,
 `IDMENU` int(11) ,
 `IDSECCIONTIPOUSO` int(11) ,
 `IDSECCIONORIGEN` int(11) ,
 `SECTITULO` varchar(100) ,
 `SECSUBTITULO` text ,
 `SECTEXTO` text ,
 `SECICONO` varchar(100) ,
 `SECVISIBLE` int(2) ,
 `SECORDEN` int(2) ,
 `SECRUTAIMAGEN` varchar(750) ,
 `SECFECHA` datetime ,
 `SECFECHAf` varchar(10) ,
 `REGFECHASEC` datetime ,
 `REGIDEMPLEADOSEC` int(11) ,
 `IDMENUORIGEN` int(11) ,
 `IDEMPRESA` int(11) ,
 `IDMENUPADRE` int(11) ,
 `IDMENUESTATUS` int(11) ,
 `IDMENUTIPO` int(11) ,
 `MENVISIBLE` varchar(35) ,
 `MENTITULO` varchar(150) ,
 `MENTEXTO` text ,
 `MENINICIO` int(2) ,
 `MENICONO` varchar(222) ,
 `MENRUTACARPETA` text ,
 `MENIMAGEN` varchar(200) ,
 `MENLINK` text ,
 `MENORDEN` int(11) ,
 `MENFECHA` datetime ,
 `MENFECHAf` varchar(10) ,
 `REGFECHA` datetime ,
 `REGIDEMPLEADO` int(11) ,
 `MENCANTIDADPERSONASMAX` int(11) ,
 `MENCANTIDADPERSONASRESERVA` int(11) ,
 `MENCANTIDADPERSONASMIN` int(11) ,
 `SECCIONTIPOUSO` varchar(550) 
)*/;

/*Table structure for table `vw_FrmADMEmpresa` */

DROP TABLE IF EXISTS `vw_FrmADMEmpresa`;

/*!50001 DROP VIEW IF EXISTS `vw_FrmADMEmpresa` */;
/*!50001 DROP TABLE IF EXISTS `vw_FrmADMEmpresa` */;

/*!50001 CREATE TABLE  `vw_FrmADMEmpresa`(
 `IDEMPRESA` int(11) ,
 `EMPPAGETITULO` varchar(120) ,
 `EMPPAGEMETACONTENT` text ,
 `EMPRAZONSOCIAL` varchar(350) ,
 `EMPPAGEICONO` varchar(200) ,
 `EMPPAGELOGO` varchar(200) ,
 `EMPPAGELOGO2` varchar(200) ,
 `EMPDOMINIO` varchar(100) ,
 `EMPCLAVE` varchar(7) ,
 `EMPCIUDAD` varchar(170) ,
 `EMPDIRECCION` varchar(250) ,
 `EMPTELEFONO` varchar(60) ,
 `EMPPAGINAWEB` varchar(222) ,
 `EMPGMAIL` text ,
 `EMPFACEBOOK` varchar(100) ,
 `EMPYOUTUBE` text ,
 `EMPTWITTER` text ,
 `EMPINSTAGRAM` text ,
 `EMPDESCRIPCION` text ,
 `EMPCOORDENADASALTITUD` varchar(75) ,
 `EMPCOORDENADASLONGITUD` varchar(75) 
)*/;

/*Table structure for table `vw_WEBMenuSeccionesArticulos` */

DROP TABLE IF EXISTS `vw_WEBMenuSeccionesArticulos`;

/*!50001 DROP VIEW IF EXISTS `vw_WEBMenuSeccionesArticulos` */;
/*!50001 DROP TABLE IF EXISTS `vw_WEBMenuSeccionesArticulos` */;

/*!50001 CREATE TABLE  `vw_WEBMenuSeccionesArticulos`(
 `IDMENUSECCIONARTICULO` int(11) ,
 `IDMENUSECCION` int(11) ,
 `IDARTICULO` int(11) ,
 `IDMENU` int(11) ,
 `IDEMPRESAMENU` int(11) ,
 `IDSECCIONTIPOUSO` int(11) ,
 `IDSECCIONORIGEN` int(11) ,
 `SECTITULO` varchar(100) ,
 `SECSUBTITULO` text ,
 `SECTEXTO` text ,
 `SECICONO` varchar(100) ,
 `SECVISIBLE` int(2) ,
 `SECORDEN` int(2) ,
 `SECRUTAIMAGEN` varchar(750) ,
 `SECFECHA` datetime ,
 `SECFECHAf` varchar(10) ,
 `REGFECHA` datetime ,
 `REGFECHAf` varchar(10) ,
 `REGIDEMPLEADO` int(11) ,
 `IDARTPADRE` int(11) ,
 `IDEMPRESA` int(11) ,
 `ARTTITULO` text ,
 `ARTSUBTITULO` text ,
 `ARTBOOTSICON` varchar(150) ,
 `ARTRUTACARPETA` text ,
 `ARTIMAGEN` text ,
 `ARTVERENCARRUSEL` int(11) ,
 `ARTIMAGENCARRUSEL` text ,
 `ARTTEXTO` text ,
 `ARTTEXTO2` text ,
 `ARTLINK` text ,
 `ARTORDEN` int(11) ,
 `ARTVISIBLE` int(11) ,
 `ARTFECHAARTICULO` datetime ,
 `ARTFECHAARTICULOf` varchar(10) ,
 `ARTFECHACLASE` date ,
 `ARTIDEMPLEADO` int(11) ,
 `EMPCIUDAD` varchar(170) ,
 `EMPDIRECCION` varchar(250) ,
 `EMPTELEFONO` varchar(60) ,
 `EMPGMAIL` text ,
 `EMPCOORDENADASALTITUD` varchar(75) ,
 `EMPCOORDENADASLONGITUD` varchar(75) 
)*/;

/*Table structure for table `vw_WEBMenuSecciones` */

DROP TABLE IF EXISTS `vw_WEBMenuSecciones`;

/*!50001 DROP VIEW IF EXISTS `vw_WEBMenuSecciones` */;
/*!50001 DROP TABLE IF EXISTS `vw_WEBMenuSecciones` */;

/*!50001 CREATE TABLE  `vw_WEBMenuSecciones`(
 `IDMENUSECCION` int(11) ,
 `IDMENU` int(11) ,
 `IDSECCIONTIPOUSO` int(11) ,
 `IDSECCIONORIGEN` int(11) ,
 `SECTITULO` varchar(100) ,
 `SECSUBTITULO` text ,
 `SECTEXTO` text ,
 `SECICONO` varchar(100) ,
 `SECVISIBLE` int(2) ,
 `SECORDEN` int(2) ,
 `SECRUTAIMAGEN` varchar(750) ,
 `SECFECHA` datetime ,
 `REGFECHA` datetime ,
 `REGIDEMPLEADO` int(11) ,
 `SECCIONTIPOUSO` varchar(550) 
)*/;

/*Table structure for table `vw_SYSConfiguraWebTemas` */

DROP TABLE IF EXISTS `vw_SYSConfiguraWebTemas`;

/*!50001 DROP VIEW IF EXISTS `vw_SYSConfiguraWebTemas` */;
/*!50001 DROP TABLE IF EXISTS `vw_SYSConfiguraWebTemas` */;

/*!50001 CREATE TABLE  `vw_SYSConfiguraWebTemas`(
 `IDTEMA` int(11) ,
 `IDCONFIGURAWEBSERVICIO` int(11) ,
 `IDTEMATIPO` int(11) ,
 `TEMA` varchar(450) ,
 `DESCRIPCION` varchar(500) ,
 `CARACTERISTICAS` text ,
 `TEMATIPO` varchar(350) ,
 `CWSSERVICIO` varchar(20) ,
 `DESCRIPCIONCOMPLETA` text 
)*/;

/*Table structure for table `vw_ADMEmpresa_Select` */

DROP TABLE IF EXISTS `vw_ADMEmpresa_Select`;

/*!50001 DROP VIEW IF EXISTS `vw_ADMEmpresa_Select` */;
/*!50001 DROP TABLE IF EXISTS `vw_ADMEmpresa_Select` */;

/*!50001 CREATE TABLE  `vw_ADMEmpresa_Select`(
 `IDEMPRESA` int(11) ,
 `EMPPAGETITULO` varchar(120) ,
 `EMPPAGEMETACONTENT` text ,
 `EMPRAZONSOCIAL` varchar(350) ,
 `EMPPAGEICONO` varchar(200) ,
 `EMPPAGELOGO` varchar(200) ,
 `EMPPAGELOGO2` varchar(200) ,
 `EMPDOMINIO` varchar(100) ,
 `EMPCLAVE` varchar(7) ,
 `EMPCIUDAD` varchar(170) ,
 `EMPDIRECCION` varchar(250) ,
 `EMPTELEFONO` varchar(60) ,
 `EMPPAGINAWEB` varchar(222) ,
 `EMPGMAIL` text ,
 `EMPFACEBOOK` varchar(100) ,
 `EMPYOUTUBE` text ,
 `EMPTWITTER` text ,
 `EMPINSTAGRAM` text ,
 `EMPDESCRIPCION` text 
)*/;

/*Table structure for table `vw_WEbMenu_Secciones` */

DROP TABLE IF EXISTS `vw_WEbMenu_Secciones`;

/*!50001 DROP VIEW IF EXISTS `vw_WEbMenu_Secciones` */;
/*!50001 DROP TABLE IF EXISTS `vw_WEbMenu_Secciones` */;

/*!50001 CREATE TABLE  `vw_WEbMenu_Secciones`(
 `IDMENU` int(11) ,
 `IDMENUORIGEN` int(11) ,
 `IDEMPRESA` int(11) ,
 `IDMENUPADRE` int(11) ,
 `IDMENUESTATUS` int(11) ,
 `IDMENUTIPO` int(11) ,
 `MENVISIBLE` varchar(35) ,
 `MENTITULO` varchar(150) ,
 `MENTEXTO` text ,
 `MENINICIO` int(2) ,
 `MENICONO` varchar(222) ,
 `MENRUTACARPETA` text ,
 `MENIMAGEN` varchar(200) ,
 `MENLINK` text ,
 `MENORDEN` int(11) ,
 `MENFECHA` datetime ,
 `REGFECHA` datetime ,
 `REGIDEMPLEADO` int(11) ,
 `MENCANTIDADPERSONASMAX` int(11) ,
 `MENCANTIDADPERSONASRESERVA` int(11) ,
 `MENCANTIDADPERSONASMIN` int(11) ,
 `IDMENUSECCION` int(11) ,
 `IDSECCIONTIPOUSO` int(11) ,
 `IDSECCIONORIGEN` int(11) ,
 `SECTITULO` varchar(100) ,
 `SECSUBTITULO` text ,
 `SECTEXTO` text ,
 `SECICONO` varchar(100) ,
 `SECVISIBLE` int(2) ,
 `SECORDEN` int(2) ,
 `SECRUTAIMAGEN` varchar(750) ,
 `SECFECHA` datetime ,
 `REGFECHASECCION` datetime 
)*/;

/*Table structure for table `vw_FrmWEBMenuSeccionesArticulos` */

DROP TABLE IF EXISTS `vw_FrmWEBMenuSeccionesArticulos`;

/*!50001 DROP VIEW IF EXISTS `vw_FrmWEBMenuSeccionesArticulos` */;
/*!50001 DROP TABLE IF EXISTS `vw_FrmWEBMenuSeccionesArticulos` */;

/*!50001 CREATE TABLE  `vw_FrmWEBMenuSeccionesArticulos`(
 `IDMENUSECCIONARTICULO` int(11) ,
 `IDMENUSECCION` int(11) ,
 `IDARTICULO` int(11) ,
 `IDMENU` int(11) ,
 `IDEMPRESAMENU` int(11) ,
 `IDSECCIONTIPOUSO` int(11) ,
 `IDSECCIONORIGEN` int(11) ,
 `SECTITULO` varchar(100) ,
 `SECSUBTITULO` text ,
 `SECTEXTO` text ,
 `SECICONO` varchar(100) ,
 `SECVISIBLE` int(2) ,
 `SECORDEN` int(2) ,
 `SECRUTAIMAGEN` varchar(750) ,
 `SECFECHA` datetime ,
 `SECFECHAf` varchar(10) ,
 `REGFECHA` datetime ,
 `REGFECHAf` varchar(10) ,
 `REGIDEMPLEADO` int(11) ,
 `IDARTPADRE` int(11) ,
 `IDEMPRESA` int(11) ,
 `ARTTITULO` text ,
 `ARTSUBTITULO` text ,
 `ARTBOOTSICON` varchar(150) ,
 `ARTRUTACARPETA` text ,
 `ARTIMAGEN` text ,
 `ARTVERENCARRUSEL` int(11) ,
 `ARTIMAGENCARRUSEL` text ,
 `ARTTEXTO` text ,
 `ARTTEXTO2` text ,
 `ARTLINK` text ,
 `ARTORDEN` int(11) ,
 `ARTVISIBLE` int(11) ,
 `ARTFECHAARTICULO` datetime ,
 `ARTFECHAARTICULOf` varchar(10) ,
 `ARTFECHACLASE` date ,
 `ARTIDEMPLEADO` int(11) 
)*/;

/*Table structure for table `vw_SYSConfiguraWebEmpresaServicios` */

DROP TABLE IF EXISTS `vw_SYSConfiguraWebEmpresaServicios`;

/*!50001 DROP VIEW IF EXISTS `vw_SYSConfiguraWebEmpresaServicios` */;
/*!50001 DROP TABLE IF EXISTS `vw_SYSConfiguraWebEmpresaServicios` */;

/*!50001 CREATE TABLE  `vw_SYSConfiguraWebEmpresaServicios`(
 `IDEMPRESASERVICIO` int(11) ,
 `IDCONFIGURAWEB` int(11) ,
 `CFWSUBDOMINIO` varchar(450) ,
 `CFWDOMINIO` varchar(450) ,
 `IDEMPRESA` int(11) ,
 `IDCONFIGURAWEBSERVICIO` int(11) ,
 `IDTEMA` int(11) ,
 `CWSACTIVO` int(1) ,
 `CWSPRINCIPAL` int(1) ,
 `CWSTITULO` varchar(100) ,
 `CWSORDEN` int(11) ,
 `CWSSERVICIO` varchar(20) ,
 `IDTEMATIPO` int(11) ,
 `TEMA` varchar(450) ,
 `DESCRIPCION` varchar(500) 
)*/;

/*Table structure for table `vw_WEBMenu_OP` */

DROP TABLE IF EXISTS `vw_WEBMenu_OP`;

/*!50001 DROP VIEW IF EXISTS `vw_WEBMenu_OP` */;
/*!50001 DROP TABLE IF EXISTS `vw_WEBMenu_OP` */;

/*!50001 CREATE TABLE  `vw_WEBMenu_OP`(
 `IDMENU` int(11) ,
 `IDMENUORIGEN` int(11) ,
 `IDEMPRESA` int(11) ,
 `IDMENUPADRE` int(11) ,
 `IDMENUESTATUS` int(11) ,
 `IDMENUTIPO` int(11) ,
 `MENVISIBLE` varchar(35) ,
 `MENTITULO` varchar(150) ,
 `MENTEXTO` text ,
 `MENINICIO` int(2) ,
 `MENICONO` varchar(222) ,
 `MENRUTACARPETA` text ,
 `MENIMAGEN` varchar(200) ,
 `MENLINK` text ,
 `MENORDEN` int(11) ,
 `MENFECHA` datetime ,
 `REGFECHA` datetime ,
 `REGIDEMPLEADO` int(11) ,
 `MENCANTIDADPERSONASMAX` int(11) ,
 `MENCANTIDADPERSONASRESERVA` int(11) ,
 `MENCANTIDADPERSONASMIN` int(11) ,
 `IDMENUSECCION` int(11) ,
 `SECTITULO` varchar(100) 
)*/;

/*Table structure for table `vw_WEBMenu_SeccionArticulo` */

DROP TABLE IF EXISTS `vw_WEBMenu_SeccionArticulo`;

/*!50001 DROP VIEW IF EXISTS `vw_WEBMenu_SeccionArticulo` */;
/*!50001 DROP TABLE IF EXISTS `vw_WEBMenu_SeccionArticulo` */;

/*!50001 CREATE TABLE  `vw_WEBMenu_SeccionArticulo`(
 `IDMENU` int(11) ,
 `IDEMPRESA` int(11) ,
 `IDMENUSECCION` int(11) ,
 `IDSECCIONTIPOUSO` int(11) ,
 `IDSECCIONORIGEN` int(11) ,
 `SECTITULO` varchar(100) ,
 `SECSUBTITULO` text ,
 `SECTEXTO` text ,
 `SECICONO` varchar(100) ,
 `SECVISIBLE` int(2) ,
 `SECORDEN` int(2) ,
 `SECRUTAIMAGEN` varchar(750) ,
 `SECFECHA` datetime ,
 `REGFECHA` datetime ,
 `REGIDEMPLEADO` int(11) ,
 `IDARTICULO` int(11) ,
 `IDARTPADRE` int(11) ,
 `ARTTITULO` text ,
 `ARTSUBTITULO` text ,
 `ARTBOOTSICON` varchar(150) ,
 `ARTRUTACARPETA` text ,
 `ARTIMAGEN` text ,
 `ARTVERENCARRUSEL` int(11) ,
 `ARTIMAGENCARRUSEL` text ,
 `ARTTEXTO` text ,
 `ARTTEXTO2` text ,
 `ARTLINK` text ,
 `ARTORDEN` int(11) ,
 `ARTVISIBLE` int(11) ,
 `ARTFECHA` datetime ,
 `ARTFECHACLASE` date ,
 `ARTIDEMPLEADO` int(11) 
)*/;

/*View structure for view vw_SYSconfiguraWebTemas_SelectCarrito */

/*!50001 DROP TABLE IF EXISTS `vw_SYSconfiguraWebTemas_SelectCarrito` */;
/*!50001 DROP VIEW IF EXISTS `vw_SYSconfiguraWebTemas_SelectCarrito` */;

/*!50001 CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`%` SQL SECURITY DEFINER VIEW `vw_SYSconfiguraWebTemas_SelectCarrito` AS (select `SYSConfiguraWebTemas`.`IDTEMA` AS `IDTEMACARRITO`,`SYSConfiguraWebTemas`.`TEMA` AS `TEMACARRITO`,`SYSConfiguraWebTemas`.`DESCRIPCION` AS `DESCRIPCION` from `SYSConfiguraWebTemas`) */;

/*View structure for view vw_WEBContactoMensajes */

/*!50001 DROP TABLE IF EXISTS `vw_WEBContactoMensajes` */;
/*!50001 DROP VIEW IF EXISTS `vw_WEBContactoMensajes` */;

/*!50001 CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`%` SQL SECURITY DEFINER VIEW `vw_WEBContactoMensajes` AS select `WEBContactoMensajes`.`IDWEBCONTACTOMENSAJE` AS `IDWEBCONTACTOMENSAJE`,`WEBContactoMensajes`.`IDEMPRESA` AS `IDEMPRESA`,`WEBContactoMensajes`.`WCMNOMBRECOMPLETO` AS `WCMNOMBRECOMPLETO`,`WEBContactoMensajes`.`WCMCORREO` AS `WCMCORREO`,`WEBContactoMensajes`.`WCMNUMEROTELEFONICO` AS `WCMNUMEROTELEFONICO`,`WEBContactoMensajes`.`WCMMENSAJE` AS `WCMMENSAJE`,date_format(`WEBContactoMensajes`.`REGFECHA`,'%d/%m%/%Y %H:%i:%s') AS `REGFECHA` from `WEBContactoMensajes` */;

/*View structure for view vw_FrmWEBMenuSecciones_Detalle */

/*!50001 DROP TABLE IF EXISTS `vw_FrmWEBMenuSecciones_Detalle` */;
/*!50001 DROP VIEW IF EXISTS `vw_FrmWEBMenuSecciones_Detalle` */;

/*!50001 CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`%` SQL SECURITY DEFINER VIEW `vw_FrmWEBMenuSecciones_Detalle` AS (select `WEBMenuSecciones`.`IDMENUSECCION` AS `IDMENUSECCION`,`WEBMenuSecciones`.`IDMENU` AS `IDMENU`,`WEBMenuSecciones`.`IDSECCIONTIPOUSO` AS `IDSECCIONTIPOUSO`,`WEBMenuSecciones`.`IDSECCIONORIGEN` AS `IDSECCIONORIGEN`,`WEBMenuSecciones`.`SECTITULO` AS `SECTITULO`,`WEBMenuSecciones`.`SECSUBTITULO` AS `SECSUBTITULO`,`WEBMenuSecciones`.`SECTEXTO` AS `SECTEXTO`,`WEBMenuSecciones`.`SECICONO` AS `SECICONO`,`WEBMenuSecciones`.`SECVISIBLE` AS `SECVISIBLE`,`WEBMenuSecciones`.`SECORDEN` AS `SECORDEN`,`WEBMenuSecciones`.`SECRUTAIMAGEN` AS `SECRUTAIMAGEN`,`WEBMenuSecciones`.`SECFECHA` AS `SECFECHA`,date_format(`WEBMenuSecciones`.`SECFECHA`,'%d-%m-%Y') AS `SECFECHAf`,`WEBMenuSecciones`.`REGFECHA` AS `REGFECHASEC`,`WEBMenuSecciones`.`REGIDEMPLEADO` AS `REGIDEMPLEADOSEC`,`WEBMenu`.`IDMENUORIGEN` AS `IDMENUORIGEN`,`WEBMenu`.`IDEMPRESA` AS `IDEMPRESA`,`WEBMenu`.`IDMENUPADRE` AS `IDMENUPADRE`,`WEBMenu`.`IDMENUESTATUS` AS `IDMENUESTATUS`,`WEBMenu`.`IDMENUTIPO` AS `IDMENUTIPO`,`WEBMenu`.`MENVISIBLE` AS `MENVISIBLE`,`WEBMenu`.`MENTITULO` AS `MENTITULO`,`WEBMenu`.`MENTEXTO` AS `MENTEXTO`,`WEBMenu`.`MENINICIO` AS `MENINICIO`,`WEBMenu`.`MENICONO` AS `MENICONO`,`WEBMenu`.`MENRUTACARPETA` AS `MENRUTACARPETA`,`WEBMenu`.`MENIMAGEN` AS `MENIMAGEN`,`WEBMenu`.`MENLINK` AS `MENLINK`,`WEBMenu`.`MENORDEN` AS `MENORDEN`,`WEBMenu`.`MENFECHA` AS `MENFECHA`,date_format(`WEBMenu`.`MENFECHA`,'%d-%m-%Y') AS `MENFECHAf`,`WEBMenu`.`REGFECHA` AS `REGFECHA`,`WEBMenu`.`REGIDEMPLEADO` AS `REGIDEMPLEADO`,`WEBMenu`.`MENCANTIDADPERSONASMAX` AS `MENCANTIDADPERSONASMAX`,`WEBMenu`.`MENCANTIDADPERSONASRESERVA` AS `MENCANTIDADPERSONASRESERVA`,`WEBMenu`.`MENCANTIDADPERSONASMIN` AS `MENCANTIDADPERSONASMIN`,`WEBMenuSeccionesTipoUso`.`SECCIONTIPOUSO` AS `SECCIONTIPOUSO` from ((`WEBMenuSecciones` join `WEBMenu` on(`WEBMenuSecciones`.`IDMENU` = `WEBMenu`.`IDMENU`)) join `WEBMenuSeccionesTipoUso` on(`WEBMenuSecciones`.`IDSECCIONTIPOUSO` = `WEBMenuSeccionesTipoUso`.`IDSECCIONTIPOUSO`)) order by `WEBMenu`.`MENORDEN`,`WEBMenuSecciones`.`SECORDEN`) */;

/*View structure for view vw_WEBMenu_Seccion */

/*!50001 DROP TABLE IF EXISTS `vw_WEBMenu_Seccion` */;
/*!50001 DROP VIEW IF EXISTS `vw_WEBMenu_Seccion` */;

/*!50001 CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`%` SQL SECURITY DEFINER VIEW `vw_WEBMenu_Seccion` AS select `WEBMenu`.`IDMENU` AS `IDMENU`,`WEBMenu`.`IDEMPRESA` AS `IDEMPRESA`,`WEBMenu`.`IDMENUPADRE` AS `IDMENUPADRE`,`WEBMenu`.`MENVISIBLE` AS `MENVISIBLE`,`WEBMenu`.`MENTITULO` AS `MENTITULO`,`WEBMenu`.`MENTEXTO` AS `MENTEXTO`,`WEBMenu`.`MENINICIO` AS `MENINICIO`,`WEBMenu`.`MENICONO` AS `MENICONO`,`WEBMenu`.`MENRUTACARPETA` AS `MENRUTACARPETA`,`WEBMenu`.`MENIMAGEN` AS `MENIMAGEN`,`WEBMenu`.`MENLINK` AS `MENLINK`,`WEBMenu`.`MENORDEN` AS `MENORDEN`,`WEBMenu`.`MENFECHA` AS `MENFECHA` from (`WEBMenu` join `ADMEmpresa` on(`WEBMenu`.`IDEMPRESA` = `ADMEmpresa`.`IDEMPRESA`)) where `WEBMenu`.`IDMENUPADRE` is null and `WEBMenu`.`MENVISIBLE` = 1 order by `WEBMenu`.`MENORDEN` */;

/*View structure for view vw_FrmWEBMenu */

/*!50001 DROP TABLE IF EXISTS `vw_FrmWEBMenu` */;
/*!50001 DROP VIEW IF EXISTS `vw_FrmWEBMenu` */;

/*!50001 CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`%` SQL SECURITY DEFINER VIEW `vw_FrmWEBMenu` AS (select `WEBMenu`.`IDMENU` AS `IDMENU`,`WEBMenu`.`IDMENUORIGEN` AS `IDMENUORIGEN`,`WEBMenu`.`IDEMPRESA` AS `IDEMPRESA`,`WEBMenu`.`IDMENUPADRE` AS `IDMENUPADRE`,`WEBMenu`.`IDMENUESTATUS` AS `IDMENUESTATUS`,`WEBMenu`.`IDMENUTIPO` AS `IDMENUTIPO`,`WEBMenu`.`MENVISIBLE` AS `MENVISIBLE`,`WEBMenu`.`MENTITULO` AS `MENTITULO`,`WEBMenu`.`MENTEXTO` AS `MENTEXTO`,`WEBMenu`.`MENINICIO` AS `MENINICIO`,`WEBMenu`.`MENICONO` AS `MENICONO`,`WEBMenu`.`MENRUTACARPETA` AS `MENRUTACARPETA`,`WEBMenu`.`MENIMAGEN` AS `MENIMAGEN`,`WEBMenu`.`MENLINK` AS `MENLINK`,`WEBMenu`.`MENORDEN` AS `MENORDEN`,`WEBMenu`.`MENFECHA` AS `MENFECHA`,`WEBMenu`.`REGFECHA` AS `REGFECHA`,`WEBMenu`.`REGIDEMPLEADO` AS `REGIDEMPLEADO`,`WEBMenu`.`MENCANTIDADPERSONASMAX` AS `MENCANTIDADPERSONASMAX`,`WEBMenu`.`MENCANTIDADPERSONASRESERVA` AS `MENCANTIDADPERSONASRESERVA`,`WEBMenu`.`MENCANTIDADPERSONASMIN` AS `MENCANTIDADPERSONASMIN`,`WEBMenuTipo`.`MENUTIPO` AS `MENUTIPO` from (`WEBMenu` join `WEBMenuTipo` on(`WEBMenu`.`IDMENUTIPO` = `WEBMenuTipo`.`IDMENUTIPO`)) order by `WEBMenu`.`MENORDEN`) */;

/*View structure for view vw_SYSConfiguraWebSucursales_Select */

/*!50001 DROP TABLE IF EXISTS `vw_SYSConfiguraWebSucursales_Select` */;
/*!50001 DROP VIEW IF EXISTS `vw_SYSConfiguraWebSucursales_Select` */;

/*!50001 CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`%` SQL SECURITY DEFINER VIEW `vw_SYSConfiguraWebSucursales_Select` AS (select `DBERPAPPV2`.`ADMSucursales`.`IDSUCURSAL` AS `IDSUCURSAL`,`DBERPAPPV2`.`ADMSucursales`.`SUCURSAL` AS `SUCURSAL`,`DBPAGINASWEBV2`.`SYSConfiguraWeb`.`IDEMPRESA` AS `IDEMPRESA`,`DBPAGINASWEBV2`.`SYSConfiguraWeb`.`IDCONFIGURAWEB` AS `IDCONFIGURAWEB` from ((`DBPAGINASWEBV2`.`SYSConfiguraWeb` join `DBERPAPPV2`.`ADMSucursales` on(`DBPAGINASWEBV2`.`SYSConfiguraWeb`.`IDEMPRESA` = `DBERPAPPV2`.`ADMSucursales`.`IDEMPRESA`)) left join `DBPAGINASWEBV2`.`SYSConfigurawebSucursales` on(`DBERPAPPV2`.`ADMSucursales`.`IDSUCURSAL` = `DBPAGINASWEBV2`.`SYSConfigurawebSucursales`.`IDSUCURSAL`))) */;

/*View structure for view vw_SYSConfiguraWeb */

/*!50001 DROP TABLE IF EXISTS `vw_SYSConfiguraWeb` */;
/*!50001 DROP VIEW IF EXISTS `vw_SYSConfiguraWeb` */;

/*!50001 CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`%` SQL SECURITY DEFINER VIEW `vw_SYSConfiguraWeb` AS (select `DBPAGINASWEBV2`.`SYSConfiguraWeb`.`IDCONFIGURAWEB` AS `IDCONFIGURAWEB`,`DBPAGINASWEBV2`.`SYSConfiguraWeb`.`IDEMPRESA` AS `IDEMPRESA`,`DBPAGINASWEBV2`.`SYSConfiguraWeb`.`IDSUCURSAL` AS `IDSUCURSAL`,`DBPAGINASWEBV2`.`SYSConfiguraWeb`.`CFWUSAPAGINAWEB` AS `CFWUSAPAGINAWEB`,`DBPAGINASWEBV2`.`SYSConfiguraWeb`.`IDTEMAPAGEWEB` AS `IDTEMAPAGEWEB`,`DBPAGINASWEBV2`.`SYSConfiguraWeb`.`CFWUSACARRITOONLINE` AS `CFWUSACARRITOONLINE`,`DBPAGINASWEBV2`.`SYSConfiguraWeb`.`IDTEMACARRITO` AS `IDTEMACARRITO`,`DBPAGINASWEBV2`.`SYSConfiguraWeb`.`CFWSUBDOMINIO` AS `CFWSUBDOMINIO`,`DBPAGINASWEBV2`.`SYSConfiguraWeb`.`CFWDOMINIO` AS `CFWDOMINIO`,`DBPAGINASWEBV2`.`SYSConfiguraWeb`.`IDEMPRESAWEBBASE` AS `IDEMPRESAWEBBASE`,`DBPAGINASWEBV2`.`SYSConfiguraWeb`.`REGIDEMPLEADO` AS `REGIDEMPLEADO`,`DBPAGINASWEBV2`.`SYSConfiguraWeb`.`REGFECHA` AS `REGFECHA`,`DBPAGINASWEBV2`.`SYSConfiguraWeb`.`IDWEBQR` AS `IDWEBQR`,`DBPAGINASWEBV2`.`ADMEmpresa`.`EMPPAGETITULO` AS `EMPPAGETITULO`,`DBPAGINASWEBV2`.`ADMEmpresa`.`EMPPAGEMETACONTENT` AS `EMPPAGEMETACONTENT`,`DBPAGINASWEBV2`.`ADMEmpresa`.`EMPRAZONSOCIAL` AS `EMPRAZONSOCIAL`,`DBPAGINASWEBV2`.`ADMEmpresa`.`EMPPAGEICONO` AS `EMPPAGEICONO`,`DBPAGINASWEBV2`.`ADMEmpresa`.`EMPPAGELOGO` AS `EMPPAGELOGO`,`DBPAGINASWEBV2`.`ADMEmpresa`.`EMPPAGELOGO2` AS `EMPPAGELOGO2`,`DBPAGINASWEBV2`.`ADMEmpresa`.`EMPDOMINIO` AS `EMPDOMINIO`,`DBPAGINASWEBV2`.`ADMEmpresa`.`EMPCLAVE` AS `EMPCLAVE`,`DBPAGINASWEBV2`.`ADMEmpresa`.`EMPCIUDAD` AS `EMPCIUDAD`,`DBPAGINASWEBV2`.`ADMEmpresa`.`EMPDIRECCION` AS `EMPDIRECCION`,`DBPAGINASWEBV2`.`ADMEmpresa`.`EMPTELEFONO` AS `EMPTELEFONO`,`DBPAGINASWEBV2`.`ADMEmpresa`.`EMPPAGINAWEB` AS `EMPPAGINAWEB`,`DBPAGINASWEBV2`.`ADMEmpresa`.`EMPGMAIL` AS `EMPGMAIL`,`DBPAGINASWEBV2`.`ADMEmpresa`.`EMPFACEBOOK` AS `EMPFACEBOOK`,`DBPAGINASWEBV2`.`ADMEmpresa`.`EMPYOUTUBE` AS `EMPYOUTUBE`,`DBPAGINASWEBV2`.`ADMEmpresa`.`EMPTWITTER` AS `EMPTWITTER`,`DBPAGINASWEBV2`.`ADMEmpresa`.`EMPINSTAGRAM` AS `EMPINSTAGRAM`,`DBPAGINASWEBV2`.`ADMEmpresa`.`EMPDESCRIPCION` AS `EMPDESCRIPCION`,`DBPAGINASWEBV2`.`ADMEmpresa`.`EMPCODIGODEPAISWA` AS `EMPCODIGODEPAISWA`,`DBPAGINASWEBV2`.`ADMEmpresa`.`EMPCODIGODEAREAWA` AS `EMPCODIGODEAREAWA`,`DBPAGINASWEBV2`.`ADMEmpresa`.`EMPMENSAJEWA` AS `EMPMENSAJEWA`,`DBPAGINASWEBV2`.`ADMEmpresa`.`EMPNUMEROWHATSAPP` AS `EMPNUMEROWHATSAPP`,`DBPAGINASWEBV2`.`SYSConfiguraWebTemas`.`IDTEMATIPO` AS `IDTEMATIPO`,`DBPAGINASWEBV2`.`SYSConfiguraWebTemas`.`TEMA` AS `TEMA`,`DBPAGINASWEBV2`.`SYSConfiguraWebTemas`.`DESCRIPCION` AS `DESCRIPCION`,`DBPAGINASWEBV2`.`SYSConfiguraWebTemasTipo`.`TEMATIPO` AS `TEMATIPO`,`TemaCarrito`.`TEMA` AS `TEMACARRITO`,`TemaCarrito`.`DESCRIPCION` AS `DESCRIPCIONONLINE`,`ADMEmpresaBase`.`EMPRAZONSOCIAL` AS `EMPRAZONSOCIALWEBBASE`,`DBERPAPPV2`.`SYSConfiguraVentas`.`CFVPRECIOSCONIVA` AS `CFVPRECIOSCONIVA`,`DBERPAPPV2`.`ADMEmpresas`.`IDMUNICIPIO` AS `IDMUNICIPIO`,`DBERPAPPV2`.`ADMCatUbicaMunicipios`.`NOMBREMUNICIPIO` AS `NOMBREMUNICIPIO`,concat(ifnull(`DBERPAPPV2`.`ADMEmpresas`.`EMPCALLE`,''),' ',ifnull(`DBERPAPPV2`.`ADMEmpresas`.`EMPNUMEROEXT`,''),' ',ifnull(`DBERPAPPV2`.`ADMEmpresas`.`EMPNUMEROINT`,''),' ',ifnull(`DBERPAPPV2`.`ADMEmpresas`.`EMPCOLONIA`,''),' ',ifnull(`DBERPAPPV2`.`ADMEmpresas`.`EMPCODIGOPOSTAL`,'')) AS `DIRECCIONEMPRESA`,`DBPAGINASWEBV2`.`SYSConfiguraWebQR`.`WQRDESCRIPCION` AS `WQRDESCRIPCION`,`DBERPAPPV2`.`SYSConfiguraVentas`.`IDENVIONOTIFICACIONOL` AS `IDENVIONOTIFICACIONOL`,`DBERPAPPV2`.`SYSConfiguraVentas`.`IDENVIOCORREOOL` AS `IDENVIOCORREOOL` from (((((((((`DBPAGINASWEBV2`.`SYSConfiguraWeb` join `DBPAGINASWEBV2`.`ADMEmpresa` on(`DBPAGINASWEBV2`.`SYSConfiguraWeb`.`IDEMPRESA` = `DBPAGINASWEBV2`.`ADMEmpresa`.`IDEMPRESA`)) left join `DBPAGINASWEBV2`.`SYSConfiguraWebTemas` on(`DBPAGINASWEBV2`.`SYSConfiguraWeb`.`IDTEMAPAGEWEB` = `DBPAGINASWEBV2`.`SYSConfiguraWebTemas`.`IDTEMA`)) left join `DBPAGINASWEBV2`.`SYSConfiguraWebQR` on(`DBPAGINASWEBV2`.`SYSConfiguraWeb`.`IDWEBQR` = `DBPAGINASWEBV2`.`SYSConfiguraWebQR`.`IDWEBQR`)) left join `DBPAGINASWEBV2`.`SYSConfiguraWebTemas` `TemaCarrito` on(`DBPAGINASWEBV2`.`SYSConfiguraWeb`.`IDTEMACARRITO` = `TemaCarrito`.`IDTEMA`)) left join `DBPAGINASWEBV2`.`SYSConfiguraWebTemasTipo` on(`DBPAGINASWEBV2`.`SYSConfiguraWebTemas`.`IDTEMATIPO` = `DBPAGINASWEBV2`.`SYSConfiguraWebTemasTipo`.`IDTEMATIPO`)) left join `DBPAGINASWEBV2`.`ADMEmpresa` `ADMEmpresaBase` on(`DBPAGINASWEBV2`.`SYSConfiguraWeb`.`IDEMPRESAWEBBASE` = `ADMEmpresaBase`.`IDEMPRESA`)) join `DBERPAPPV2`.`SYSConfiguraVentas` on(`DBPAGINASWEBV2`.`SYSConfiguraWeb`.`IDEMPRESA` = `DBERPAPPV2`.`SYSConfiguraVentas`.`IDEMPRESA` and `DBERPAPPV2`.`SYSConfiguraVentas`.`IDSUCURSAL` is null)) join `DBERPAPPV2`.`ADMEmpresas` on(`DBERPAPPV2`.`ADMEmpresas`.`IDEMPRESA` = `DBPAGINASWEBV2`.`SYSConfiguraWeb`.`IDEMPRESA`)) join `DBERPAPPV2`.`ADMCatUbicaMunicipios` on(`DBERPAPPV2`.`ADMCatUbicaMunicipios`.`IDMUNICIPIO` = `DBERPAPPV2`.`ADMEmpresas`.`IDMUNICIPIO`))) */;

/*View structure for view vw_FrmWEBArticulos */

/*!50001 DROP TABLE IF EXISTS `vw_FrmWEBArticulos` */;
/*!50001 DROP VIEW IF EXISTS `vw_FrmWEBArticulos` */;

/*!50001 CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`%` SQL SECURITY DEFINER VIEW `vw_FrmWEBArticulos` AS (select `WEBArticulos`.`IDARTICULO` AS `IDARTICULO`,`WEBArticulos`.`IDARTPADRE` AS `IDARTPADRE`,`WEBArticulos`.`IDEMPRESA` AS `IDEMPRESA`,`WEBArticulos`.`ARTTITULO` AS `ARTTITULO`,`WEBArticulos`.`ARTSUBTITULO` AS `ARTSUBTITULO`,`WEBArticulos`.`ARTBOOTSICON` AS `ARTBOOTSICON`,`WEBArticulos`.`ARTRUTACARPETA` AS `ARTRUTACARPETA`,`WEBArticulos`.`ARTIMAGEN` AS `ARTIMAGEN`,`WEBArticulos`.`ARTVERENCARRUSEL` AS `ARTVERENCARRUSEL`,`WEBArticulos`.`ARTIMAGENCARRUSEL` AS `ARTIMAGENCARRUSEL`,`WEBArticulos`.`ARTTEXTO` AS `ARTTEXTO`,`WEBArticulos`.`ARTTEXTO2` AS `ARTTEXTO2`,`WEBArticulos`.`ARTLINK` AS `ARTLINK`,`WEBArticulos`.`ARTORDEN` AS `ARTORDEN`,`WEBArticulos`.`ARTVISIBLE` AS `ARTVISIBLE`,`WEBArticulos`.`ARTFECHA` AS `ARTFECHA`,date_format(`WEBArticulos`.`ARTFECHA`,'%d-%m-%Y') AS `ARTFECHAf`,`WEBArticulos`.`ARTFECHACLASE` AS `ARTFECHACLASE`,`WEBArticulos`.`ARTIDEMPLEADO` AS `ARTIDEMPLEADO` from `WEBArticulos` order by `WEBArticulos`.`ARTORDEN`) */;

/*View structure for view vw_WEBArticulos */

/*!50001 DROP TABLE IF EXISTS `vw_WEBArticulos` */;
/*!50001 DROP VIEW IF EXISTS `vw_WEBArticulos` */;

/*!50001 CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`%` SQL SECURITY DEFINER VIEW `vw_WEBArticulos` AS (select `WEBArticulos`.`IDARTICULO` AS `IDARTICULO`,`WEBArticulos`.`IDARTPADRE` AS `IDARTPADRE`,`WEBArticulos`.`IDEMPRESA` AS `IDEMPRESA`,`WEBArticulos`.`ARTTITULO` AS `ARTTITULO`,`WEBArticulos`.`ARTSUBTITULO` AS `ARTSUBTITULO`,`WEBArticulos`.`ARTBOOTSICON` AS `ARTBOOTSICON`,`WEBArticulos`.`ARTRUTACARPETA` AS `ARTRUTACARPETA`,`WEBArticulos`.`ARTIMAGEN` AS `ARTIMAGEN`,`WEBArticulos`.`ARTVERENCARRUSEL` AS `ARTVERENCARRUSEL`,`WEBArticulos`.`ARTIMAGENCARRUSEL` AS `ARTIMAGENCARRUSEL`,`WEBArticulos`.`ARTTEXTO` AS `ARTTEXTO`,`WEBArticulos`.`ARTTEXTO2` AS `ARTTEXTO2`,`WEBArticulos`.`ARTLINK` AS `ARTLINK`,`WEBArticulos`.`ARTORDEN` AS `ARTORDEN`,`WEBArticulos`.`ARTVISIBLE` AS `ARTVISIBLE`,`WEBArticulos`.`ARTFECHA` AS `ARTFECHA`,date_format(`WEBArticulos`.`ARTFECHA`,'%d-%m-%Y') AS `ARTFECHAf`,`WEBArticulos`.`ARTFECHACLASE` AS `ARTFECHACLASE`,`WEBArticulos`.`ARTIDEMPLEADO` AS `ARTIDEMPLEADO` from `WEBArticulos` where `WEBArticulos`.`ARTVISIBLE` = 1 order by `WEBArticulos`.`ARTORDEN`) */;

/*View structure for view vw_SYSConfiguraWebSucursales */

/*!50001 DROP TABLE IF EXISTS `vw_SYSConfiguraWebSucursales` */;
/*!50001 DROP VIEW IF EXISTS `vw_SYSConfiguraWebSucursales` */;

/*!50001 CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`%` SQL SECURITY DEFINER VIEW `vw_SYSConfiguraWebSucursales` AS (select `DBPAGINASWEBV2`.`SYSConfigurawebSucursales`.`IDCONFIGURAWEBSUCURSALES` AS `IDCONFIGURAWEBSUCURSALES`,`DBPAGINASWEBV2`.`SYSConfigurawebSucursales`.`IDCONFIGURAWEB` AS `IDCONFIGURAWEB`,`DBPAGINASWEBV2`.`SYSConfigurawebSucursales`.`IDSUCURSAL` AS `IDSUCURSAL`,`DBPAGINASWEBV2`.`SYSConfigurawebSucursales`.`CWSSUCURSALINICIAL` AS `CWSSUCURSALINICIAL`,`DBPAGINASWEBV2`.`SYSConfiguraWeb`.`IDEMPRESA` AS `IDEMPRESA`,`DBPAGINASWEBV2`.`SYSConfiguraWeb`.`IDWEBQR` AS `IDWEBQR`,`DBERPAPPV2`.`ADMSucursales`.`SUCURSAL` AS `SUCURSAL` from ((`DBPAGINASWEBV2`.`SYSConfigurawebSucursales` join `DBPAGINASWEBV2`.`SYSConfiguraWeb` on(`DBPAGINASWEBV2`.`SYSConfigurawebSucursales`.`IDCONFIGURAWEB` = `DBPAGINASWEBV2`.`SYSConfiguraWeb`.`IDCONFIGURAWEB`)) join `DBERPAPPV2`.`ADMSucursales` on(`DBERPAPPV2`.`ADMSucursales`.`IDSUCURSAL` = `DBPAGINASWEBV2`.`SYSConfigurawebSucursales`.`IDSUCURSAL`))) */;

/*View structure for view vw_SYSConfiguraWebTemas_SelectWeb */

/*!50001 DROP TABLE IF EXISTS `vw_SYSConfiguraWebTemas_SelectWeb` */;
/*!50001 DROP VIEW IF EXISTS `vw_SYSConfiguraWebTemas_SelectWeb` */;

/*!50001 CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`%` SQL SECURITY DEFINER VIEW `vw_SYSConfiguraWebTemas_SelectWeb` AS (select `SYSConfiguraWebTemas`.`IDTEMA` AS `IDTEMAPAGEWEB`,`SYSConfiguraWebTemas`.`TEMA` AS `TEMAWEB`,`SYSConfiguraWebTemas`.`DESCRIPCION` AS `DESCRIPCION` from `SYSConfiguraWebTemas`) */;

/*View structure for view vw_WEBMenu */

/*!50001 DROP TABLE IF EXISTS `vw_WEBMenu` */;
/*!50001 DROP VIEW IF EXISTS `vw_WEBMenu` */;

/*!50001 CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`%` SQL SECURITY DEFINER VIEW `vw_WEBMenu` AS (select `WEBMenu`.`IDMENU` AS `IDMENU`,`WEBMenu`.`IDMENUORIGEN` AS `IDMENUORIGEN`,`WEBMenu`.`IDEMPRESA` AS `IDEMPRESA`,`WEBMenu`.`IDMENUPADRE` AS `IDMENUPADRE`,`WEBMenu`.`IDMENUESTATUS` AS `IDMENUESTATUS`,`WEBMenu`.`IDMENUTIPO` AS `IDMENUTIPO`,`WEBMenu`.`MENVISIBLE` AS `MENVISIBLE`,`WEBMenu`.`MENTITULO` AS `MENTITULO`,`WEBMenu`.`MENTEXTO` AS `MENTEXTO`,`WEBMenu`.`MENINICIO` AS `MENINICIO`,`WEBMenu`.`MENICONO` AS `MENICONO`,`WEBMenu`.`MENRUTACARPETA` AS `MENRUTACARPETA`,`WEBMenu`.`MENIMAGEN` AS `MENIMAGEN`,`WEBMenu`.`MENLINK` AS `MENLINK`,`WEBMenu`.`MENORDEN` AS `MENORDEN`,`WEBMenu`.`MENFECHA` AS `MENFECHA`,`WEBMenu`.`REGFECHA` AS `REGFECHA`,`WEBMenu`.`REGIDEMPLEADO` AS `REGIDEMPLEADO`,`WEBMenu`.`MENCANTIDADPERSONASMAX` AS `MENCANTIDADPERSONASMAX`,`WEBMenu`.`MENCANTIDADPERSONASRESERVA` AS `MENCANTIDADPERSONASRESERVA`,`WEBMenu`.`MENCANTIDADPERSONASMIN` AS `MENCANTIDADPERSONASMIN`,`WEBMenuTipo`.`MENUTIPO` AS `MENUTIPO` from (`WEBMenu` join `WEBMenuTipo` on(`WEBMenu`.`IDMENUTIPO` = `WEBMenuTipo`.`IDMENUTIPO`)) where `WEBMenu`.`MENVISIBLE` = 1 order by `WEBMenu`.`MENORDEN`) */;

/*View structure for view vw_WEBMenuSecciones_Detalle */

/*!50001 DROP TABLE IF EXISTS `vw_WEBMenuSecciones_Detalle` */;
/*!50001 DROP VIEW IF EXISTS `vw_WEBMenuSecciones_Detalle` */;

/*!50001 CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`%` SQL SECURITY DEFINER VIEW `vw_WEBMenuSecciones_Detalle` AS (select `WEBMenuSecciones`.`IDMENUSECCION` AS `IDMENUSECCION`,`WEBMenuSecciones`.`IDMENU` AS `IDMENU`,`WEBMenuSecciones`.`IDSECCIONTIPOUSO` AS `IDSECCIONTIPOUSO`,`WEBMenuSecciones`.`IDSECCIONORIGEN` AS `IDSECCIONORIGEN`,`WEBMenuSecciones`.`SECTITULO` AS `SECTITULO`,`WEBMenuSecciones`.`SECSUBTITULO` AS `SECSUBTITULO`,`WEBMenuSecciones`.`SECTEXTO` AS `SECTEXTO`,`WEBMenuSecciones`.`SECICONO` AS `SECICONO`,`WEBMenuSecciones`.`SECVISIBLE` AS `SECVISIBLE`,`WEBMenuSecciones`.`SECORDEN` AS `SECORDEN`,`WEBMenuSecciones`.`SECRUTAIMAGEN` AS `SECRUTAIMAGEN`,`WEBMenuSecciones`.`SECFECHA` AS `SECFECHA`,date_format(`WEBMenuSecciones`.`SECFECHA`,'%d-%m-%Y') AS `SECFECHAf`,`WEBMenuSecciones`.`REGFECHA` AS `REGFECHASEC`,`WEBMenuSecciones`.`REGIDEMPLEADO` AS `REGIDEMPLEADOSEC`,`WEBMenu`.`IDMENUORIGEN` AS `IDMENUORIGEN`,`WEBMenu`.`IDEMPRESA` AS `IDEMPRESA`,`WEBMenu`.`IDMENUPADRE` AS `IDMENUPADRE`,`WEBMenu`.`IDMENUESTATUS` AS `IDMENUESTATUS`,`WEBMenu`.`IDMENUTIPO` AS `IDMENUTIPO`,`WEBMenu`.`MENVISIBLE` AS `MENVISIBLE`,`WEBMenu`.`MENTITULO` AS `MENTITULO`,`WEBMenu`.`MENTEXTO` AS `MENTEXTO`,`WEBMenu`.`MENINICIO` AS `MENINICIO`,`WEBMenu`.`MENICONO` AS `MENICONO`,`WEBMenu`.`MENRUTACARPETA` AS `MENRUTACARPETA`,`WEBMenu`.`MENIMAGEN` AS `MENIMAGEN`,`WEBMenu`.`MENLINK` AS `MENLINK`,`WEBMenu`.`MENORDEN` AS `MENORDEN`,`WEBMenu`.`MENFECHA` AS `MENFECHA`,date_format(`WEBMenu`.`MENFECHA`,'%d-%m-%Y') AS `MENFECHAf`,`WEBMenu`.`REGFECHA` AS `REGFECHA`,`WEBMenu`.`REGIDEMPLEADO` AS `REGIDEMPLEADO`,`WEBMenu`.`MENCANTIDADPERSONASMAX` AS `MENCANTIDADPERSONASMAX`,`WEBMenu`.`MENCANTIDADPERSONASRESERVA` AS `MENCANTIDADPERSONASRESERVA`,`WEBMenu`.`MENCANTIDADPERSONASMIN` AS `MENCANTIDADPERSONASMIN`,`WEBMenuSeccionesTipoUso`.`SECCIONTIPOUSO` AS `SECCIONTIPOUSO` from ((`WEBMenuSecciones` join `WEBMenu` on(`WEBMenuSecciones`.`IDMENU` = `WEBMenu`.`IDMENU`)) join `WEBMenuSeccionesTipoUso` on(`WEBMenuSecciones`.`IDSECCIONTIPOUSO` = `WEBMenuSecciones`.`IDSECCIONTIPOUSO`)) where `WEBMenu`.`MENVISIBLE` = 1 and `WEBMenuSecciones`.`SECVISIBLE` = 1 order by `WEBMenu`.`MENORDEN`,`WEBMenuSecciones`.`SECORDEN`) */;

/*View structure for view vw_FrmADMEmpresa */

/*!50001 DROP TABLE IF EXISTS `vw_FrmADMEmpresa` */;
/*!50001 DROP VIEW IF EXISTS `vw_FrmADMEmpresa` */;

/*!50001 CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`%` SQL SECURITY DEFINER VIEW `vw_FrmADMEmpresa` AS (select `ADMEmpresa`.`IDEMPRESA` AS `IDEMPRESA`,`ADMEmpresa`.`EMPPAGETITULO` AS `EMPPAGETITULO`,`ADMEmpresa`.`EMPPAGEMETACONTENT` AS `EMPPAGEMETACONTENT`,`ADMEmpresa`.`EMPRAZONSOCIAL` AS `EMPRAZONSOCIAL`,`ADMEmpresa`.`EMPPAGEICONO` AS `EMPPAGEICONO`,`ADMEmpresa`.`EMPPAGELOGO` AS `EMPPAGELOGO`,`ADMEmpresa`.`EMPPAGELOGO2` AS `EMPPAGELOGO2`,`ADMEmpresa`.`EMPDOMINIO` AS `EMPDOMINIO`,`ADMEmpresa`.`EMPCLAVE` AS `EMPCLAVE`,`ADMEmpresa`.`EMPCIUDAD` AS `EMPCIUDAD`,`ADMEmpresa`.`EMPDIRECCION` AS `EMPDIRECCION`,`ADMEmpresa`.`EMPTELEFONO` AS `EMPTELEFONO`,`ADMEmpresa`.`EMPPAGINAWEB` AS `EMPPAGINAWEB`,`ADMEmpresa`.`EMPGMAIL` AS `EMPGMAIL`,`ADMEmpresa`.`EMPFACEBOOK` AS `EMPFACEBOOK`,`ADMEmpresa`.`EMPYOUTUBE` AS `EMPYOUTUBE`,`ADMEmpresa`.`EMPTWITTER` AS `EMPTWITTER`,`ADMEmpresa`.`EMPINSTAGRAM` AS `EMPINSTAGRAM`,`ADMEmpresa`.`EMPDESCRIPCION` AS `EMPDESCRIPCION`,`ADMEmpresa`.`EMPCOORDENADASALTITUD` AS `EMPCOORDENADASALTITUD`,`ADMEmpresa`.`EMPCOORDENADASLONGITUD` AS `EMPCOORDENADASLONGITUD` from `ADMEmpresa`) */;

/*View structure for view vw_WEBMenuSeccionesArticulos */

/*!50001 DROP TABLE IF EXISTS `vw_WEBMenuSeccionesArticulos` */;
/*!50001 DROP VIEW IF EXISTS `vw_WEBMenuSeccionesArticulos` */;

/*!50001 CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`%` SQL SECURITY DEFINER VIEW `vw_WEBMenuSeccionesArticulos` AS (select `WEBMenuSeccionesArticulos`.`IDMENUSECCIONARTICULO` AS `IDMENUSECCIONARTICULO`,`WEBMenuSeccionesArticulos`.`IDMENUSECCION` AS `IDMENUSECCION`,`WEBMenuSeccionesArticulos`.`IDARTICULO` AS `IDARTICULO`,`WEBMenuSecciones`.`IDMENU` AS `IDMENU`,`WEBMenu`.`IDEMPRESA` AS `IDEMPRESAMENU`,`WEBMenuSecciones`.`IDSECCIONTIPOUSO` AS `IDSECCIONTIPOUSO`,`WEBMenuSecciones`.`IDSECCIONORIGEN` AS `IDSECCIONORIGEN`,`WEBMenuSecciones`.`SECTITULO` AS `SECTITULO`,`WEBMenuSecciones`.`SECSUBTITULO` AS `SECSUBTITULO`,`WEBMenuSecciones`.`SECTEXTO` AS `SECTEXTO`,`WEBMenuSecciones`.`SECICONO` AS `SECICONO`,`WEBMenuSecciones`.`SECVISIBLE` AS `SECVISIBLE`,`WEBMenuSecciones`.`SECORDEN` AS `SECORDEN`,`WEBMenuSecciones`.`SECRUTAIMAGEN` AS `SECRUTAIMAGEN`,`WEBMenuSecciones`.`SECFECHA` AS `SECFECHA`,date_format(`WEBMenuSecciones`.`SECFECHA`,'%d-%m-%Y') AS `SECFECHAf`,`WEBMenuSecciones`.`REGFECHA` AS `REGFECHA`,date_format(`WEBMenuSecciones`.`REGFECHA`,'%d-%m-%Y') AS `REGFECHAf`,`WEBMenuSecciones`.`REGIDEMPLEADO` AS `REGIDEMPLEADO`,`WEBArticulos`.`IDARTPADRE` AS `IDARTPADRE`,`WEBArticulos`.`IDEMPRESA` AS `IDEMPRESA`,`WEBArticulos`.`ARTTITULO` AS `ARTTITULO`,`WEBArticulos`.`ARTSUBTITULO` AS `ARTSUBTITULO`,`WEBArticulos`.`ARTBOOTSICON` AS `ARTBOOTSICON`,`WEBArticulos`.`ARTRUTACARPETA` AS `ARTRUTACARPETA`,`WEBArticulos`.`ARTIMAGEN` AS `ARTIMAGEN`,`WEBArticulos`.`ARTVERENCARRUSEL` AS `ARTVERENCARRUSEL`,`WEBArticulos`.`ARTIMAGENCARRUSEL` AS `ARTIMAGENCARRUSEL`,`WEBArticulos`.`ARTTEXTO` AS `ARTTEXTO`,`WEBArticulos`.`ARTTEXTO2` AS `ARTTEXTO2`,`WEBArticulos`.`ARTLINK` AS `ARTLINK`,`WEBArticulos`.`ARTORDEN` AS `ARTORDEN`,`WEBArticulos`.`ARTVISIBLE` AS `ARTVISIBLE`,`WEBArticulos`.`ARTFECHA` AS `ARTFECHAARTICULO`,date_format(`WEBArticulos`.`ARTFECHA`,'%d-%m-%Y') AS `ARTFECHAARTICULOf`,`WEBArticulos`.`ARTFECHACLASE` AS `ARTFECHACLASE`,`WEBArticulos`.`ARTIDEMPLEADO` AS `ARTIDEMPLEADO`,`ADMEmpresa`.`EMPCIUDAD` AS `EMPCIUDAD`,`ADMEmpresa`.`EMPDIRECCION` AS `EMPDIRECCION`,`ADMEmpresa`.`EMPTELEFONO` AS `EMPTELEFONO`,`ADMEmpresa`.`EMPGMAIL` AS `EMPGMAIL`,`ADMEmpresa`.`EMPCOORDENADASALTITUD` AS `EMPCOORDENADASALTITUD`,`ADMEmpresa`.`EMPCOORDENADASLONGITUD` AS `EMPCOORDENADASLONGITUD` from ((((`WEBMenuSeccionesArticulos` join `WEBMenuSecciones` on(`WEBMenuSeccionesArticulos`.`IDMENUSECCION` = `WEBMenuSecciones`.`IDMENUSECCION`)) join `WEBMenu` on(`WEBMenuSecciones`.`IDMENU` = `WEBMenu`.`IDMENU`)) join `WEBArticulos` on(`WEBMenuSeccionesArticulos`.`IDARTICULO` = `WEBArticulos`.`IDARTICULO`)) join `ADMEmpresa` on(`WEBArticulos`.`IDEMPRESA` = `ADMEmpresa`.`IDEMPRESA`)) where `WEBMenuSecciones`.`SECVISIBLE` = 1 and `WEBArticulos`.`ARTVISIBLE` = 1 order by `WEBMenuSecciones`.`SECORDEN`,`WEBArticulos`.`ARTORDEN`) */;

/*View structure for view vw_WEBMenuSecciones */

/*!50001 DROP TABLE IF EXISTS `vw_WEBMenuSecciones` */;
/*!50001 DROP VIEW IF EXISTS `vw_WEBMenuSecciones` */;

/*!50001 CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`%` SQL SECURITY DEFINER VIEW `vw_WEBMenuSecciones` AS (select `WEBMenuSecciones`.`IDMENUSECCION` AS `IDMENUSECCION`,`WEBMenuSecciones`.`IDMENU` AS `IDMENU`,`WEBMenuSecciones`.`IDSECCIONTIPOUSO` AS `IDSECCIONTIPOUSO`,`WEBMenuSecciones`.`IDSECCIONORIGEN` AS `IDSECCIONORIGEN`,`WEBMenuSecciones`.`SECTITULO` AS `SECTITULO`,`WEBMenuSecciones`.`SECSUBTITULO` AS `SECSUBTITULO`,`WEBMenuSecciones`.`SECTEXTO` AS `SECTEXTO`,`WEBMenuSecciones`.`SECICONO` AS `SECICONO`,`WEBMenuSecciones`.`SECVISIBLE` AS `SECVISIBLE`,`WEBMenuSecciones`.`SECORDEN` AS `SECORDEN`,`WEBMenuSecciones`.`SECRUTAIMAGEN` AS `SECRUTAIMAGEN`,`WEBMenuSecciones`.`SECFECHA` AS `SECFECHA`,`WEBMenuSecciones`.`REGFECHA` AS `REGFECHA`,`WEBMenuSecciones`.`REGIDEMPLEADO` AS `REGIDEMPLEADO`,`WEBMenuSeccionesTipoUso`.`SECCIONTIPOUSO` AS `SECCIONTIPOUSO` from (`WEBMenuSecciones` join `WEBMenuSeccionesTipoUso` on(`WEBMenuSecciones`.`IDSECCIONTIPOUSO` = `WEBMenuSeccionesTipoUso`.`IDSECCIONTIPOUSO`)) where `WEBMenuSecciones`.`SECVISIBLE` = 1 order by `WEBMenuSecciones`.`SECORDEN`) */;

/*View structure for view vw_SYSConfiguraWebTemas */

/*!50001 DROP TABLE IF EXISTS `vw_SYSConfiguraWebTemas` */;
/*!50001 DROP VIEW IF EXISTS `vw_SYSConfiguraWebTemas` */;

/*!50001 CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`%` SQL SECURITY DEFINER VIEW `vw_SYSConfiguraWebTemas` AS select `SYSConfiguraWebTemas`.`IDTEMA` AS `IDTEMA`,`SYSConfiguraWebTemas`.`IDCONFIGURAWEBSERVICIO` AS `IDCONFIGURAWEBSERVICIO`,`SYSConfiguraWebTemas`.`IDTEMATIPO` AS `IDTEMATIPO`,`SYSConfiguraWebTemas`.`TEMA` AS `TEMA`,`SYSConfiguraWebTemas`.`DESCRIPCION` AS `DESCRIPCION`,`SYSConfiguraWebTemas`.`CARACTERISTICAS` AS `CARACTERISTICAS`,`SYSConfiguraWebTemasTipo`.`TEMATIPO` AS `TEMATIPO`,`SYSConfiguraWebServicio`.`CWSSERVICIO` AS `CWSSERVICIO`,concat(`SYSConfiguraWebServicio`.`CWSSERVICIO`,' / ',`SYSConfiguraWebTemasTipo`.`TEMATIPO`,' / ',`SYSConfiguraWebTemas`.`DESCRIPCION`) AS `DESCRIPCIONCOMPLETA` from ((`SYSConfiguraWebTemas` left join `SYSConfiguraWebTemasTipo` on(`SYSConfiguraWebTemas`.`IDTEMATIPO` = `SYSConfiguraWebTemasTipo`.`IDTEMATIPO`)) left join `SYSConfiguraWebServicio` on(`SYSConfiguraWebTemas`.`IDCONFIGURAWEBSERVICIO` = `SYSConfiguraWebServicio`.`IDCONFIGURAWEBSERVICIO`)) order by `SYSConfiguraWebServicio`.`CWSSERVICIO` desc,`SYSConfiguraWebTemasTipo`.`TEMATIPO`,`SYSConfiguraWebTemas`.`DESCRIPCION` */;

/*View structure for view vw_ADMEmpresa_Select */

/*!50001 DROP TABLE IF EXISTS `vw_ADMEmpresa_Select` */;
/*!50001 DROP VIEW IF EXISTS `vw_ADMEmpresa_Select` */;

/*!50001 CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`%` SQL SECURITY DEFINER VIEW `vw_ADMEmpresa_Select` AS (select `ADMEmpresa`.`IDEMPRESA` AS `IDEMPRESA`,`ADMEmpresa`.`EMPPAGETITULO` AS `EMPPAGETITULO`,`ADMEmpresa`.`EMPPAGEMETACONTENT` AS `EMPPAGEMETACONTENT`,`ADMEmpresa`.`EMPRAZONSOCIAL` AS `EMPRAZONSOCIAL`,`ADMEmpresa`.`EMPPAGEICONO` AS `EMPPAGEICONO`,`ADMEmpresa`.`EMPPAGELOGO` AS `EMPPAGELOGO`,`ADMEmpresa`.`EMPPAGELOGO2` AS `EMPPAGELOGO2`,`ADMEmpresa`.`EMPDOMINIO` AS `EMPDOMINIO`,`ADMEmpresa`.`EMPCLAVE` AS `EMPCLAVE`,`ADMEmpresa`.`EMPCIUDAD` AS `EMPCIUDAD`,`ADMEmpresa`.`EMPDIRECCION` AS `EMPDIRECCION`,`ADMEmpresa`.`EMPTELEFONO` AS `EMPTELEFONO`,`ADMEmpresa`.`EMPPAGINAWEB` AS `EMPPAGINAWEB`,`ADMEmpresa`.`EMPGMAIL` AS `EMPGMAIL`,`ADMEmpresa`.`EMPFACEBOOK` AS `EMPFACEBOOK`,`ADMEmpresa`.`EMPYOUTUBE` AS `EMPYOUTUBE`,`ADMEmpresa`.`EMPTWITTER` AS `EMPTWITTER`,`ADMEmpresa`.`EMPINSTAGRAM` AS `EMPINSTAGRAM`,`ADMEmpresa`.`EMPDESCRIPCION` AS `EMPDESCRIPCION` from `ADMEmpresa`) */;

/*View structure for view vw_WEbMenu_Secciones */

/*!50001 DROP TABLE IF EXISTS `vw_WEbMenu_Secciones` */;
/*!50001 DROP VIEW IF EXISTS `vw_WEbMenu_Secciones` */;

/*!50001 CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`%` SQL SECURITY DEFINER VIEW `vw_WEbMenu_Secciones` AS (select `WEBMenu`.`IDMENU` AS `IDMENU`,`WEBMenu`.`IDMENUORIGEN` AS `IDMENUORIGEN`,`WEBMenu`.`IDEMPRESA` AS `IDEMPRESA`,`WEBMenu`.`IDMENUPADRE` AS `IDMENUPADRE`,`WEBMenu`.`IDMENUESTATUS` AS `IDMENUESTATUS`,`WEBMenu`.`IDMENUTIPO` AS `IDMENUTIPO`,`WEBMenu`.`MENVISIBLE` AS `MENVISIBLE`,`WEBMenu`.`MENTITULO` AS `MENTITULO`,`WEBMenu`.`MENTEXTO` AS `MENTEXTO`,`WEBMenu`.`MENINICIO` AS `MENINICIO`,`WEBMenu`.`MENICONO` AS `MENICONO`,`WEBMenu`.`MENRUTACARPETA` AS `MENRUTACARPETA`,`WEBMenu`.`MENIMAGEN` AS `MENIMAGEN`,`WEBMenu`.`MENLINK` AS `MENLINK`,`WEBMenu`.`MENORDEN` AS `MENORDEN`,`WEBMenu`.`MENFECHA` AS `MENFECHA`,`WEBMenu`.`REGFECHA` AS `REGFECHA`,`WEBMenu`.`REGIDEMPLEADO` AS `REGIDEMPLEADO`,`WEBMenu`.`MENCANTIDADPERSONASMAX` AS `MENCANTIDADPERSONASMAX`,`WEBMenu`.`MENCANTIDADPERSONASRESERVA` AS `MENCANTIDADPERSONASRESERVA`,`WEBMenu`.`MENCANTIDADPERSONASMIN` AS `MENCANTIDADPERSONASMIN`,`WEBMenuSecciones`.`IDMENUSECCION` AS `IDMENUSECCION`,`WEBMenuSecciones`.`IDSECCIONTIPOUSO` AS `IDSECCIONTIPOUSO`,`WEBMenuSecciones`.`IDSECCIONORIGEN` AS `IDSECCIONORIGEN`,`WEBMenuSecciones`.`SECTITULO` AS `SECTITULO`,`WEBMenuSecciones`.`SECSUBTITULO` AS `SECSUBTITULO`,`WEBMenuSecciones`.`SECTEXTO` AS `SECTEXTO`,`WEBMenuSecciones`.`SECICONO` AS `SECICONO`,`WEBMenuSecciones`.`SECVISIBLE` AS `SECVISIBLE`,`WEBMenuSecciones`.`SECORDEN` AS `SECORDEN`,`WEBMenuSecciones`.`SECRUTAIMAGEN` AS `SECRUTAIMAGEN`,`WEBMenuSecciones`.`SECFECHA` AS `SECFECHA`,`WEBMenuSecciones`.`REGFECHA` AS `REGFECHASECCION` from (`WEBMenu` join `WEBMenuSecciones` on(`WEBMenu`.`IDMENU` = `WEBMenuSecciones`.`IDMENU`)) where `WEBMenu`.`MENVISIBLE` = 1 and `WEBMenuSecciones`.`SECVISIBLE` = 1 order by `WEBMenu`.`MENORDEN`,`WEBMenuSecciones`.`SECORDEN`) */;

/*View structure for view vw_FrmWEBMenuSeccionesArticulos */

/*!50001 DROP TABLE IF EXISTS `vw_FrmWEBMenuSeccionesArticulos` */;
/*!50001 DROP VIEW IF EXISTS `vw_FrmWEBMenuSeccionesArticulos` */;

/*!50001 CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`%` SQL SECURITY DEFINER VIEW `vw_FrmWEBMenuSeccionesArticulos` AS (select `WEBMenuSeccionesArticulos`.`IDMENUSECCIONARTICULO` AS `IDMENUSECCIONARTICULO`,`WEBMenuSeccionesArticulos`.`IDMENUSECCION` AS `IDMENUSECCION`,`WEBMenuSeccionesArticulos`.`IDARTICULO` AS `IDARTICULO`,`WEBMenuSecciones`.`IDMENU` AS `IDMENU`,`WEBMenu`.`IDEMPRESA` AS `IDEMPRESAMENU`,`WEBMenuSecciones`.`IDSECCIONTIPOUSO` AS `IDSECCIONTIPOUSO`,`WEBMenuSecciones`.`IDSECCIONORIGEN` AS `IDSECCIONORIGEN`,`WEBMenuSecciones`.`SECTITULO` AS `SECTITULO`,`WEBMenuSecciones`.`SECSUBTITULO` AS `SECSUBTITULO`,`WEBMenuSecciones`.`SECTEXTO` AS `SECTEXTO`,`WEBMenuSecciones`.`SECICONO` AS `SECICONO`,`WEBMenuSecciones`.`SECVISIBLE` AS `SECVISIBLE`,`WEBMenuSecciones`.`SECORDEN` AS `SECORDEN`,`WEBMenuSecciones`.`SECRUTAIMAGEN` AS `SECRUTAIMAGEN`,`WEBMenuSecciones`.`SECFECHA` AS `SECFECHA`,date_format(`WEBMenuSecciones`.`SECFECHA`,'%d-%m-%Y') AS `SECFECHAf`,`WEBMenuSecciones`.`REGFECHA` AS `REGFECHA`,date_format(`WEBMenuSecciones`.`REGFECHA`,'%d-%m-%Y') AS `REGFECHAf`,`WEBMenuSecciones`.`REGIDEMPLEADO` AS `REGIDEMPLEADO`,`WEBArticulos`.`IDARTPADRE` AS `IDARTPADRE`,`WEBArticulos`.`IDEMPRESA` AS `IDEMPRESA`,`WEBArticulos`.`ARTTITULO` AS `ARTTITULO`,`WEBArticulos`.`ARTSUBTITULO` AS `ARTSUBTITULO`,`WEBArticulos`.`ARTBOOTSICON` AS `ARTBOOTSICON`,`WEBArticulos`.`ARTRUTACARPETA` AS `ARTRUTACARPETA`,`WEBArticulos`.`ARTIMAGEN` AS `ARTIMAGEN`,`WEBArticulos`.`ARTVERENCARRUSEL` AS `ARTVERENCARRUSEL`,`WEBArticulos`.`ARTIMAGENCARRUSEL` AS `ARTIMAGENCARRUSEL`,`WEBArticulos`.`ARTTEXTO` AS `ARTTEXTO`,`WEBArticulos`.`ARTTEXTO2` AS `ARTTEXTO2`,`WEBArticulos`.`ARTLINK` AS `ARTLINK`,`WEBArticulos`.`ARTORDEN` AS `ARTORDEN`,`WEBArticulos`.`ARTVISIBLE` AS `ARTVISIBLE`,`WEBArticulos`.`ARTFECHA` AS `ARTFECHAARTICULO`,date_format(`WEBArticulos`.`ARTFECHA`,'%d-%m-%Y') AS `ARTFECHAARTICULOf`,`WEBArticulos`.`ARTFECHACLASE` AS `ARTFECHACLASE`,`WEBArticulos`.`ARTIDEMPLEADO` AS `ARTIDEMPLEADO` from (((`WEBMenuSeccionesArticulos` join `WEBMenuSecciones` on(`WEBMenuSeccionesArticulos`.`IDMENUSECCION` = `WEBMenuSecciones`.`IDMENUSECCION`)) join `WEBMenu` on(`WEBMenuSecciones`.`IDMENU` = `WEBMenu`.`IDMENU`)) join `WEBArticulos` on(`WEBMenuSeccionesArticulos`.`IDARTICULO` = `WEBArticulos`.`IDARTICULO`)) order by `WEBMenuSecciones`.`SECORDEN`,`WEBArticulos`.`ARTORDEN`) */;

/*View structure for view vw_SYSConfiguraWebEmpresaServicios */

/*!50001 DROP TABLE IF EXISTS `vw_SYSConfiguraWebEmpresaServicios` */;
/*!50001 DROP VIEW IF EXISTS `vw_SYSConfiguraWebEmpresaServicios` */;

/*!50001 CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`%` SQL SECURITY DEFINER VIEW `vw_SYSConfiguraWebEmpresaServicios` AS select `SYSConfiguraWebEmpresaServicios`.`IDEMPRESASERVICIO` AS `IDEMPRESASERVICIO`,`SYSConfiguraWebEmpresaServicios`.`IDCONFIGURAWEB` AS `IDCONFIGURAWEB`,`SYSConfiguraWeb`.`CFWSUBDOMINIO` AS `CFWSUBDOMINIO`,`SYSConfiguraWeb`.`CFWDOMINIO` AS `CFWDOMINIO`,`SYSConfiguraWeb`.`IDEMPRESA` AS `IDEMPRESA`,`SYSConfiguraWebEmpresaServicios`.`IDCONFIGURAWEBSERVICIO` AS `IDCONFIGURAWEBSERVICIO`,`SYSConfiguraWebEmpresaServicios`.`IDTEMA` AS `IDTEMA`,`SYSConfiguraWebEmpresaServicios`.`CWSACTIVO` AS `CWSACTIVO`,`SYSConfiguraWebEmpresaServicios`.`CWSPRINCIPAL` AS `CWSPRINCIPAL`,ifnull(`SYSConfiguraWebEmpresaServicios`.`CWSTITULO`,`SYSConfiguraWebServicio`.`CWSSERVICIO`) AS `CWSTITULO`,`SYSConfiguraWebEmpresaServicios`.`CWSORDEN` AS `CWSORDEN`,`SYSConfiguraWebServicio`.`CWSSERVICIO` AS `CWSSERVICIO`,`SYSConfiguraWebTemas`.`IDTEMATIPO` AS `IDTEMATIPO`,`SYSConfiguraWebTemas`.`TEMA` AS `TEMA`,`SYSConfiguraWebTemas`.`DESCRIPCION` AS `DESCRIPCION` from (((`SYSConfiguraWebEmpresaServicios` join `SYSConfiguraWeb` on(`SYSConfiguraWebEmpresaServicios`.`IDCONFIGURAWEB` = `SYSConfiguraWeb`.`IDCONFIGURAWEB`)) join `SYSConfiguraWebServicio` on(`SYSConfiguraWebEmpresaServicios`.`IDCONFIGURAWEBSERVICIO` = `SYSConfiguraWebServicio`.`IDCONFIGURAWEBSERVICIO`)) join `SYSConfiguraWebTemas` on(`SYSConfiguraWebTemas`.`IDCONFIGURAWEBSERVICIO` = `SYSConfiguraWebServicio`.`IDCONFIGURAWEBSERVICIO` and `SYSConfiguraWebEmpresaServicios`.`IDTEMA` = `SYSConfiguraWebTemas`.`IDTEMA`)) */;

/*View structure for view vw_WEBMenu_OP */

/*!50001 DROP TABLE IF EXISTS `vw_WEBMenu_OP` */;
/*!50001 DROP VIEW IF EXISTS `vw_WEBMenu_OP` */;

/*!50001 CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`%` SQL SECURITY DEFINER VIEW `vw_WEBMenu_OP` AS (select `WEBMenu`.`IDMENU` AS `IDMENU`,`WEBMenu`.`IDMENUORIGEN` AS `IDMENUORIGEN`,`WEBMenu`.`IDEMPRESA` AS `IDEMPRESA`,`WEBMenu`.`IDMENUPADRE` AS `IDMENUPADRE`,`WEBMenu`.`IDMENUESTATUS` AS `IDMENUESTATUS`,`WEBMenu`.`IDMENUTIPO` AS `IDMENUTIPO`,`WEBMenu`.`MENVISIBLE` AS `MENVISIBLE`,`WEBMenu`.`MENTITULO` AS `MENTITULO`,`WEBMenu`.`MENTEXTO` AS `MENTEXTO`,`WEBMenu`.`MENINICIO` AS `MENINICIO`,`WEBMenu`.`MENICONO` AS `MENICONO`,`WEBMenu`.`MENRUTACARPETA` AS `MENRUTACARPETA`,`WEBMenu`.`MENIMAGEN` AS `MENIMAGEN`,`WEBMenu`.`MENLINK` AS `MENLINK`,`WEBMenu`.`MENORDEN` AS `MENORDEN`,`WEBMenu`.`MENFECHA` AS `MENFECHA`,`WEBMenu`.`REGFECHA` AS `REGFECHA`,`WEBMenu`.`REGIDEMPLEADO` AS `REGIDEMPLEADO`,`WEBMenu`.`MENCANTIDADPERSONASMAX` AS `MENCANTIDADPERSONASMAX`,`WEBMenu`.`MENCANTIDADPERSONASRESERVA` AS `MENCANTIDADPERSONASRESERVA`,`WEBMenu`.`MENCANTIDADPERSONASMIN` AS `MENCANTIDADPERSONASMIN`,`WEBMenuSecciones`.`IDMENUSECCION` AS `IDMENUSECCION`,`WEBMenuSecciones`.`SECTITULO` AS `SECTITULO` from (`WEBMenu` left join `WEBMenuSecciones` on(`WEBMenu`.`IDMENU` = `WEBMenuSecciones`.`IDMENU`)) where `WEBMenu`.`MENVISIBLE` = 1 and `WEBMenuSecciones`.`IDMENUSECCION` is null or `WEBMenu`.`MENVISIBLE` = 1 and `WEBMenuSecciones`.`SECVISIBLE` = 1 group by `WEBMenu`.`IDMENU` order by `WEBMenu`.`MENORDEN`,`WEBMenuSecciones`.`SECORDEN`) */;

/*View structure for view vw_WEBMenu_SeccionArticulo */

/*!50001 DROP TABLE IF EXISTS `vw_WEBMenu_SeccionArticulo` */;
/*!50001 DROP VIEW IF EXISTS `vw_WEBMenu_SeccionArticulo` */;

/*!50001 CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`%` SQL SECURITY DEFINER VIEW `vw_WEBMenu_SeccionArticulo` AS (select `WEBMenu`.`IDMENU` AS `IDMENU`,`WEBMenu`.`IDEMPRESA` AS `IDEMPRESA`,`WEBMenuSecciones`.`IDMENUSECCION` AS `IDMENUSECCION`,`WEBMenuSecciones`.`IDSECCIONTIPOUSO` AS `IDSECCIONTIPOUSO`,`WEBMenuSecciones`.`IDSECCIONORIGEN` AS `IDSECCIONORIGEN`,`WEBMenuSecciones`.`SECTITULO` AS `SECTITULO`,`WEBMenuSecciones`.`SECSUBTITULO` AS `SECSUBTITULO`,`WEBMenuSecciones`.`SECTEXTO` AS `SECTEXTO`,`WEBMenuSecciones`.`SECICONO` AS `SECICONO`,`WEBMenuSecciones`.`SECVISIBLE` AS `SECVISIBLE`,`WEBMenuSecciones`.`SECORDEN` AS `SECORDEN`,`WEBMenuSecciones`.`SECRUTAIMAGEN` AS `SECRUTAIMAGEN`,`WEBMenuSecciones`.`SECFECHA` AS `SECFECHA`,`WEBMenuSecciones`.`REGFECHA` AS `REGFECHA`,`WEBMenuSecciones`.`REGIDEMPLEADO` AS `REGIDEMPLEADO`,`WEBMenuSeccionesArticulos`.`IDARTICULO` AS `IDARTICULO`,`WEBArticulos`.`IDARTPADRE` AS `IDARTPADRE`,`WEBArticulos`.`ARTTITULO` AS `ARTTITULO`,`WEBArticulos`.`ARTSUBTITULO` AS `ARTSUBTITULO`,`WEBArticulos`.`ARTBOOTSICON` AS `ARTBOOTSICON`,`WEBArticulos`.`ARTRUTACARPETA` AS `ARTRUTACARPETA`,`WEBArticulos`.`ARTIMAGEN` AS `ARTIMAGEN`,`WEBArticulos`.`ARTVERENCARRUSEL` AS `ARTVERENCARRUSEL`,`WEBArticulos`.`ARTIMAGENCARRUSEL` AS `ARTIMAGENCARRUSEL`,`WEBArticulos`.`ARTTEXTO` AS `ARTTEXTO`,`WEBArticulos`.`ARTTEXTO2` AS `ARTTEXTO2`,`WEBArticulos`.`ARTLINK` AS `ARTLINK`,`WEBArticulos`.`ARTORDEN` AS `ARTORDEN`,`WEBArticulos`.`ARTVISIBLE` AS `ARTVISIBLE`,`WEBArticulos`.`ARTFECHA` AS `ARTFECHA`,`WEBArticulos`.`ARTFECHACLASE` AS `ARTFECHACLASE`,`WEBArticulos`.`ARTIDEMPLEADO` AS `ARTIDEMPLEADO` from (((`WEBMenu` left join `WEBMenuSecciones` on(`WEBMenu`.`IDMENU` = `WEBMenuSecciones`.`IDMENU`)) join `WEBMenuSeccionesArticulos` on(`WEBMenuSecciones`.`IDMENUSECCION` = `WEBMenuSeccionesArticulos`.`IDMENUSECCION`)) join `WEBArticulos` on(`WEBArticulos`.`IDARTICULO` = `WEBMenuSeccionesArticulos`.`IDARTICULO`)) where `WEBMenu`.`MENVISIBLE` = 1 and `WEBMenuSecciones`.`SECVISIBLE` = 1 and `WEBArticulos`.`ARTVISIBLE` = 1 order by `WEBMenu`.`MENORDEN`,`WEBMenuSecciones`.`SECORDEN`,`WEBArticulos`.`ARTORDEN`) */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;
