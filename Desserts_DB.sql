CREATE DATABASE  IF NOT EXISTS `desserts_db`;
USE `desserts_db`;

DROP TABLE IF EXISTS `geo`;
CREATE TABLE `geo` (
  `GeoID` varchar(4) NOT NULL,
  `Geo` text,
  `Region` text,
  PRIMARY KEY (`GeoID`)
);
LOCK TABLES `geo` WRITE;
INSERT INTO `geo` VALUES 
('G1', 'Brazil', 'LATAM'),
('G2', 'Mexico', 'LATAM'),
('G3', 'Chile', 'LATAM'),
('G4', 'Japan', 'APAC'),
('G5', 'South Korea', 'APAC'),
('G6', 'Germany', 'Europe');
UNLOCK TABLES;

DROP TABLE IF EXISTS `people`;
CREATE TABLE `people` (
  `Salesperson` text,
  `SPID` varchar(6) NOT NULL,
  `Team` text,
  `Location` text,
  PRIMARY KEY (`SPID`)
);
LOCK TABLES `people` WRITE;
INSERT INTO `people` VALUES 
('Arthur Vance','SP01','Alpha','Tokyo'),
('Brenda Jenkins','SP02','Alpha','Tokyo'),
('Marcus O Connor','SP03','Alpha','Tokyo'),
('Sarah Tanaka','SP04','Beta','Tokyo'),
('Liam Rostova','SP05','Beta','Tokyo'),
('Yuki Santana','SP06','Beta','Tokyo'),
('Elena Chen','SP07','Beta','Tokyo'),
('Carlos Vaughn','SP08','','Tokyo'),
('Mei Silva','SP09','Gamma','Tokyo'),
('Oliver Kovalev','SP10','Gamma','Berlin'),
('Sofia Dubois','SP11','Alpha','Berlin'),
('Dmitri Weber','SP12','Alpha','Berlin'),
('Chloe Patel','SP13','Beta','Berlin'),
('Hans Gomez','SP14','Beta','Berlin'),
('Aisha Novak','SP15','Alpha','Berlin'),
('Mateo Yamamoto','SP16','Gamma','Berlin'),
('Zoe Hassan','SP17','','Berlin'),
('Kenji Moreau','SP18','Gamma','Berlin'),
('Fatima Rossi','SP19','Gamma','Chicago'),
('Lucas Kim','SP20','Gamma','Chicago'),
('Nina Schmidt','SP21','','Chicago'),
('Amara Alvarez','SP22','','Chicago'),
('Gabriel Nielsen','SP23','Alpha','Chicago'),
('Hana Costa','SP24','Beta','Chicago'),
('Julian Dubois','SP25','Beta','Chicago'),
('Mia Müller','SP26','Beta','Madrid'),
('Sven Lopez','SP27','Gamma','Madrid'),
('Priya Kowalski','SP28','','Madrid'),
('Leo Singh','SP29','Alpha','Madrid'),
('Maya Tan','SP30','Alpha','Madrid'),
('Finn Berg','SP31','Beta','Madrid'),
('Clara Wong','SP32','Gamma','Madrid'),
('Arthur Santos','SP33','Gamma','Madrid');
UNLOCK TABLES;

DROP TABLE IF EXISTS `products`;
CREATE TABLE `products` (
  `PID` varchar(6) NOT NULL,
  `Product` text,
  `Category` text,
  `Size` text,
  `Cost_per_box` double DEFAULT NULL,
  PRIMARY KEY (`PID`)
);
LOCK TABLES `products` WRITE;
INSERT INTO `products` VALUES 
('P01','Creamy Squares','Bars','LARGE',1.52),
('P02','Midnight Truffles','Bites','LARGE',2.57),
('P03','Nut Cluster','Bars','LARGE',9.6),
('P04','Berry Swirl','Bars','LARGE',4.09),
('P05','Frosty Mint','Bars','LARGE',1.54),
('P06','Caramel Eclairs','Bites','LARGE',2.24),
('P07','Hot Cocoa Mix','Other','LARGE',1.62),
('P08','Extra Dark Block','Bars','LARGE',2.47),
('P09','Citrus Crunch','Bars','LARGE',7.14),
('P10','Chili Thins','Bites','LARGE',5.79),
('P11','Mint Thins','Bites','LARGE',4.43),
('P12','Orchard Bar','Bars','LARGE',1.58),
('P13','Dark Squares','Bars','SMALL',0.64),
('P14','Ivory Block','Other','SMALL',0.16),
('P15','Baking Chips','Bars','SMALL',3.4),
('P16','Chocolate Syrup','Other','SMALL',1.47),
('P17','Caramel Bar','Bars','SMALL',0.54),
('P18','Honey Delight','Other','SMALL',4.75),
('P19','Ruby Bites','Bites','SMALL',4.97),
('P20','Salted Butter','Bars','SMALL',2.97),
('P21','Cocoa Almonds','Bites','SMALL',6.17),
('P22','Nut Butter Bites','Bites','SMALL',3.57);
UNLOCK TABLES;

DROP TABLE IF EXISTS `sales`;
CREATE TABLE `sales` (
  `SPID` text,
  `GeoID` text,
  `PID` text,
  `SaleDate` datetime DEFAULT NULL,
  `Amount` int DEFAULT NULL,
  `Customers` int DEFAULT NULL,
  `Boxes` int DEFAULT NULL
);
LOCK TABLES `sales` WRITE;
INSERT INTO `sales` VALUES 
('SP01','G4','P04','2025-01-01 00:00:00',8414,276,495),
('SP02','G3','P14','2025-01-01 00:00:00',532,317,54),
('SP12','G2','P08','2025-01-01 00:00:00',5376,178,269),
('SP01','G4','P15','2025-01-01 00:00:00',259,32,22),
('SP19','G2','P18','2025-01-01 00:00:00',5530,4,179),
('SP17','G1','P13','2025-01-01 00:00:00',2184,63,122),
('SP20','G6','P04','2025-01-01 00:00:00',1057,295,71),
('SP14','G5','P16','2025-01-01 00:00:00',1036,370,37),
('SP10','G5','P17','2025-01-01 00:00:00',4039,536,176),
('SP06','G4','P01','2025-01-01 00:00:00',12894,115,478),
('SP18','G2','P01','2025-01-01 00:00:00',4669,121,180),
('SP04','G4','P16','2025-01-01 00:00:00',6377,184,246),
('SP22','G3','P05','2025-01-01 00:00:00',4599,106,256),
('SP22','G2','P09','2025-01-01 00:00:00',2751,228,251),
('SP10','G1','P06','2025-01-01 00:00:00',15596,32,975),
('SP06','G1','P11','2025-01-01 00:00:00',8561,111,330),
('SP25','G6','P05','2025-01-01 00:00:00',14273,335,752),
('SP02','G4','P13','2025-01-01 00:00:00',2506,99,148),
('SP19','G3','P10','2025-01-01 00:00:00',2387,134,89),
('SP09','G2','P07','2025-01-01 00:00:00',7553,67,280),
('SP22','G4','P22','2024-01-01 00:00:00',3409,93,171),
('SP15','G2','P22','2024-01-01 00:00:00',3878,24,216),
('SP12','G2','P04','2024-01-01 00:00:00',3052,76,204),
('SP18','G2','P21','2024-01-04 00:00:00',19229,64,1013),
('SP15','G6','P21','2024-01-04 00:00:00',1988,179,95),
('SP12','G6','P09','2024-01-04 00:00:00',147,9,11),
('SP20','G6','P12','2024-01-04 00:00:00',2401,407,134),
('SP11','G2','P17','2024-01-04 00:00:00',2814,296,94),
('SP06','G6','P17','2024-01-04 00:00:00',5390,61,216),
('SP23','G3','P02','2024-01-04 00:00:00',3920,16,262),
('SP19','G3','P19','2025-01-04 00:00:00',7539,502,943),
('SP23','G1','P16','2025-01-05 00:00:00',17248,163,664);
UNLOCK TABLES;
