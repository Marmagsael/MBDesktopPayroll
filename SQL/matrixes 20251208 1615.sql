-- MySQL Administrator dump 1.4
--
-- ------------------------------------------------------
-- Server version	8.0.43


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8 */;

/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;


--
-- Create schema u1c2pay
--

CREATE DATABASE IF NOT EXISTS u1c2pay;
USE u1c2pay;

--
-- Definition of table `coa`
--

DROP TABLE IF EXISTS `coa`;
CREATE TABLE `coa` (
  `AcctNumber` char(5) NOT NULL,
  `AcctName` varchar(60) NOT NULL DEFAULT ' ',
  `AcctType` char(1) NOT NULL DEFAULT '',
  `ShortDesc` varchar(20) NOT NULL DEFAULT ' ',
  `HasRateOverBasic` int unsigned NOT NULL DEFAULT '999',
  `RateOverBasic` double(5,2) DEFAULT NULL,
  `SortEarn` int unsigned NOT NULL DEFAULT '999',
  `SortDed` int unsigned NOT NULL DEFAULT '999',
  `IsLock` int unsigned NOT NULL DEFAULT '0',
  `IsSelected` smallint DEFAULT '0',
  PRIMARY KEY (`AcctNumber`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Dumping data for table `coa`
--

/*!40000 ALTER TABLE `coa` DISABLE KEYS */;
INSERT INTO `coa` (`AcctNumber`,`AcctName`,`AcctType`,`ShortDesc`,`HasRateOverBasic`,`RateOverBasic`,`SortEarn`,`SortDed`,`IsLock`,`IsSelected`) VALUES 
 ('D001','Witholding Tax','D','W Tax',0,0.00,1,1,1,0),
 ('D002','SSS Premium','D','SSS Prem',0,0.00,2,2,1,0),
 ('D003','Phil. Health Premium','D','PHIC Prem',0,0.00,3,3,1,0),
 ('D004','Pagibig Premium','D','Pagibig Prem',0,0.00,4,4,1,0),
 ('D005','SSS Loan','D','SSS Ln',0,0.00,5,5,1,0),
 ('D006','HDMF Loan','D','HDMF LN',0,0.00,6,6,1,0),
 ('D007','Pagibig Loan','D','PAGIBIB LN',0,0.00,7,7,1,0),
 ('D008','Housing Loan','D','HSE LN',0,0.00,8,8,1,0),
 ('D009','Cash Advances','D','CA',0,0.00,9,9,1,0),
 ('D010','HDMF Calamity Loan','D','HDMF CAL',0,0.00,10,10,1,0),
 ('D011','Personal Loan','D','P LOAN',0,0.00,11,11,1,0),
 ('D012','Canteen','D','CANTEEN',0,0.00,12,12,0,0),
 ('D013','Salary Adjustment','D','SAL ADJ',0,0.00,13,13,0,0),
 ('D014','SSS Condonation','D','SSS COND',0,0.00,14,14,1,0),
 ('D015','Medical','D','MEDICAL',0,0.00,15,15,0,0),
 ('D016','Meals','D','MEALS',0,0.00,16,16,0,0),
 ('D017','License Renewal','D','LICENSE',0,0.00,17,17,0,0),
 ('D018','Medical','D','MEDICAL',0,0.00,18,18,0,0),
 ('D019','Loans','D','LOAN',0,0.00,19,19,0,0),
 ('D020','Donations','D','DONATION',0,0.00,20,20,0,0),
 ('D021','Uniform','D','UNFRM',0,0.00,21,21,0,0),
 ('D022','Hospitalization Assistance','D','HOSP ASS',0,0.00,22,22,0,0),
 ('D023','SSS Calamity Loan','D','SSS CAL',0,0.00,23,23,0,0),
 ('E000','Tardiness','E','TARDINESS',1,-1.00,1,999,1,0),
 ('E001','Basic Pay','E','BASIC',1,1.00,1,999,1,1),
 ('E002','Regular Pay','E','Regular',1,1.00,2,999,1,0),
 ('E003','Reg. OT','E','REG OT',1,1.25,3,999,1,1),
 ('E005','ND Pay','E','ND',1,0.10,4,999,1,0),
 ('E007','Rest Day Pay','E','RD',1,0.30,5,999,1,0),
 ('E009','Rest Day OT Pay','E','RDOT',1,1.69,6,999,1,0),
 ('E011','Legal Holiday Pay','E','LH',1,1.00,7,999,1,0),
 ('E013','Legal Holiday OT Pay','E','LHOT',1,2.60,8,999,1,0),
 ('E015','Special Holiday Pay','E','SH',1,0.30,9,999,1,0),
 ('E017','Special Holiday OT Pay','E','SHOT',1,1.69,10,999,1,0),
 ('E019','Double Hol','E','DH',1,2.00,11,999,1,0),
 ('E021','Double Hol OT','E','DH OT ',1,3.90,12,999,1,0),
 ('E023','RD - Legal Holiday Pay','E','RDLH',1,1.60,13,999,1,0),
 ('E025','RD - Legal Holiday OT Pay','E','RDLHOT',1,3.38,14,999,1,0),
 ('E027','RD - Special Holiday Pay','E','RDSH',1,0.50,15,999,1,0),
 ('E029','RD - Special Holiday OT Pay','E','RDSHOT',1,1.95,16,999,1,0),
 ('E031','RD - Double Hol','E','RD DH ',1,2.90,17,999,1,0),
 ('E033','RD - Double Hol OT','E','RD DHOT',1,5.07,18,999,1,0),
 ('E035','ND - Restday Pay','E','NDRD',1,0.03,19,999,1,0),
 ('E037','ND - Restday OT Pay','E','NDRDOT',1,0.17,20,999,1,0),
 ('E039','ND - Legal Holiday Pay','E','NDLH',1,0.10,21,999,1,0),
 ('E041','ND - Legal Holiday OT','E','NDLHOT',1,0.26,22,999,1,0),
 ('E043','ND - Special Holiday Pay','E','NDSH',1,0.03,23,999,1,0),
 ('E045','ND - Special Holiday OT','E','NDSHOT',1,0.17,24,999,1,0),
 ('E047','ND - Restday Legal Hol Pay','E','NDRDLH',1,0.16,25,999,1,0),
 ('E049','ND - Restday Legal Hol OT Pay','E','NDRDLHOT',1,0.34,26,999,1,0),
 ('E051','ND - Restday Special Hol Pay','E','NDRDSH',1,0.05,27,999,1,0),
 ('E053','ND - Restday Special Hol OT Pay','E','NDRDSHOT',1,0.20,28,999,1,0),
 ('E055','Hazard Pay','E','HAZARD',1,1.00,29,999,1,0),
 ('E057','Allowance','E','ALLOW',0,0.00,30,999,1,0),
 ('E059','Incentive Leave','E','INCENT LV',0,0.00,31,999,1,0),
 ('E061','Functional Incentive','E','F. Incent',0,0.00,32,999,1,0),
 ('E063','13th Month','E','13thMo',0,0.00,33,999,1,0),
 ('E065','Salary Adjust.','E','SAL ADJ.',0,0.00,34,999,1,0),
 ('E067','Refund of Dedn','E','REFND DED',0,0.00,35,999,1,0),
 ('E069','Retro Pay','E','RETROPAY',0,0.00,36,999,1,0),
 ('E071','Tax Refund','E','TAX REFND',0,0.00,37,999,1,0),
 ('E073','Addtl Salary','E','ADD SAL',0,0.00,38,999,1,0),
 ('E075','Bonus','E','BONUS',0,0.00,39,999,1,0),
 ('E077','Annual Incentive','E','A INCENT',0,0.00,40,999,1,0),
 ('E079','Paternity Leave PAY','E','PATERNITY',1,1.00,41,999,1,0),
 ('E081','Maternity Leave Pay','E','MATERNITY',1,1.00,42,999,1,0),
 ('E083','Rice Subsidy','E','RICE',0,0.00,43,999,1,0),
 ('E085','Meal Allowance','E','MEAL',0,0.00,44,999,1,0),
 ('E087','Transpo Allowance','E','TRANSPO',0,0.00,45,999,0,0),
 ('E089','Allowance - Others','E','ALLOW OTHR ',0,0.00,46,999,0,0);
/*!40000 ALTER TABLE `coa` ENABLE KEYS */;


--
-- Definition of table `coapagibig`
--

DROP TABLE IF EXISTS `coapagibig`;
CREATE TABLE `coapagibig` (
  `AcctNumber` char(5) NOT NULL,
  PRIMARY KEY (`AcctNumber`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Dumping data for table `coapagibig`
--

/*!40000 ALTER TABLE `coapagibig` DISABLE KEYS */;
INSERT INTO `coapagibig` (`AcctNumber`) VALUES 
 ('E000'),
 ('E001');
/*!40000 ALTER TABLE `coapagibig` ENABLE KEYS */;


--
-- Definition of table `coaphic`
--

DROP TABLE IF EXISTS `coaphic`;
CREATE TABLE `coaphic` (
  `AcctNumber` char(5) NOT NULL,
  PRIMARY KEY (`AcctNumber`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Dumping data for table `coaphic`
--

/*!40000 ALTER TABLE `coaphic` DISABLE KEYS */;
INSERT INTO `coaphic` (`AcctNumber`) VALUES 
 ('E000'),
 ('E001');
/*!40000 ALTER TABLE `coaphic` ENABLE KEYS */;


--
-- Definition of table `coasss`
--

DROP TABLE IF EXISTS `coasss`;
CREATE TABLE `coasss` (
  `AcctNumber` char(5) NOT NULL,
  PRIMARY KEY (`AcctNumber`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Dumping data for table `coasss`
--

/*!40000 ALTER TABLE `coasss` DISABLE KEYS */;
INSERT INTO `coasss` (`AcctNumber`) VALUES 
 ('E000'),
 ('E001'),
 ('E002'),
 ('E003');
/*!40000 ALTER TABLE `coasss` ENABLE KEYS */;


--
-- Definition of table `coatax`
--

DROP TABLE IF EXISTS `coatax`;
CREATE TABLE `coatax` (
  `AcctNumber` char(5) NOT NULL,
  PRIMARY KEY (`AcctNumber`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Dumping data for table `coatax`
--

/*!40000 ALTER TABLE `coatax` DISABLE KEYS */;
INSERT INTO `coatax` (`AcctNumber`) VALUES 
 ('E000'),
 ('E001'),
 ('E002'),
 ('E003'),
 ('E005'),
 ('E007'),
 ('E009'),
 ('E011'),
 ('E013'),
 ('E015'),
 ('E017'),
 ('E019'),
 ('E021'),
 ('E023'),
 ('E035');
/*!40000 ALTER TABLE `coatax` ENABLE KEYS */;


--
-- Definition of table `dedmandatory`
--

DROP TABLE IF EXISTS `dedmandatory`;
CREATE TABLE `dedmandatory` (
  `Id` int unsigned NOT NULL AUTO_INCREMENT,
  `AcctNumber` varchar(45) DEFAULT NULL,
  `ContAmt` double(12,4) DEFAULT NULL,
  `MaxAmt` double(12,4) DEFAULT NULL,
  `Remarks` varchar(200) DEFAULT ' ',
  `Status` char(1) DEFAULT 'A' COMMENT 'A - Active, I - InActive; S - Stop',
  `P1` int unsigned DEFAULT '0',
  `P2` int unsigned DEFAULT '0',
  `P3` int unsigned DEFAULT '0',
  `P4` int unsigned DEFAULT '0',
  `P5` int unsigned DEFAULT '0',
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `dedmandatory`
--

/*!40000 ALTER TABLE `dedmandatory` DISABLE KEYS */;
INSERT INTO `dedmandatory` (`Id`,`AcctNumber`,`ContAmt`,`MaxAmt`,`Remarks`,`Status`,`P1`,`P2`,`P3`,`P4`,`P5`) VALUES 
 (1,'D021',100.0000,15000.0000,'','N',1,1,0,0,0),
 (2,'D021',50.0000,15000.0000,'','N',1,1,1,1,1),
 (3,'D022',40.0000,4000.0000,'Sample Account\'s  ','N',1,1,0,0,0),
 (4,'D007',100.0000,1000.0000,'234','S',0,1,0,0,0),
 (5,'D006',10.0000,2000.0000,'','S',1,1,0,0,0),
 (6,'D001',1500.0000,60000.0000,'','S',1,1,0,0,0),
 (7,'D021',500.0000,5500.0000,'','A',1,1,0,0,0),
 (8,'D016',50.0000,500.0000,'','A',1,1,0,0,0);
/*!40000 ALTER TABLE `dedmandatory` ENABLE KEYS */;


--
-- Definition of table `dedmandatorytran`
--

DROP TABLE IF EXISTS `dedmandatorytran`;
CREATE TABLE `dedmandatorytran` (
  `EmpmasId` int unsigned NOT NULL DEFAULT '0',
  `AcctNumber` varchar(45) NOT NULL DEFAULT '-',
  `Amount` double(12,4) DEFAULT NULL,
  `RefId` int unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`EmpmasId`,`AcctNumber`,`RefId`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `dedmandatorytran`
--

/*!40000 ALTER TABLE `dedmandatorytran` DISABLE KEYS */;
/*!40000 ALTER TABLE `dedmandatorytran` ENABLE KEYS */;


--
-- Definition of table `deprecsettings`
--

DROP TABLE IF EXISTS `deprecsettings`;
CREATE TABLE `deprecsettings` (
  `EmpmasId` int unsigned NOT NULL DEFAULT '0',
  `Wtax` int unsigned DEFAULT '1',
  `Wsss` int unsigned DEFAULT '1',
  `Wgsis` int unsigned DEFAULT '0',
  `Wpagibig` int unsigned DEFAULT '1',
  `Wphic` int unsigned DEFAULT '1',
  PRIMARY KEY (`EmpmasId`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `deprecsettings`
--

/*!40000 ALTER TABLE `deprecsettings` DISABLE KEYS */;
INSERT INTO `deprecsettings` (`EmpmasId`,`Wtax`,`Wsss`,`Wgsis`,`Wpagibig`,`Wphic`) VALUES 
 (1,1,1,0,1,1),
 (2,1,1,0,1,1),
 (3,1,1,0,1,1),
 (4,1,1,0,1,1);
/*!40000 ALTER TABLE `deprecsettings` ENABLE KEYS */;


--
-- Definition of table `dutyrendered`
--

DROP TABLE IF EXISTS `dutyrendered`;
CREATE TABLE `dutyrendered` (
  `AcctNumber` char(5) NOT NULL,
  `IsLock` int unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`AcctNumber`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Dumping data for table `dutyrendered`
--

/*!40000 ALTER TABLE `dutyrendered` DISABLE KEYS */;
INSERT INTO `dutyrendered` (`AcctNumber`,`IsLock`) VALUES 
 ('E000',0),
 ('E001',1),
 ('E002',1),
 ('E003',1),
 ('E007',1),
 ('E009',1),
 ('E013',1),
 ('E017',1),
 ('E021',1),
 ('E023',0),
 ('E025',1),
 ('E027',0),
 ('E029',1),
 ('E031',0),
 ('E033',1);
/*!40000 ALTER TABLE `dutyrendered` ENABLE KEYS */;


--
-- Definition of table `emprates`
--

DROP TABLE IF EXISTS `emprates`;
CREATE TABLE `emprates` (
  `EmpmasId` int unsigned NOT NULL DEFAULT '0',
  `EmpNumber` char(10) DEFAULT NULL,
  `PayrollgrpId` int unsigned NOT NULL DEFAULT '0',
  `EmpRate` double(12,4) DEFAULT '0.0000',
  `PayrateId` int unsigned DEFAULT '1',
  `UsePaygrpRates` smallint unsigned DEFAULT '1',
  `RatePerHr` double(12,4) DEFAULT '0.0000',
  `RatePerDay` double(12,4) DEFAULT '0.0000',
  `RatePerMonth` double(12,4) DEFAULT '0.0000',
  `RatePerYr` double(12,4) DEFAULT '0.0000',
  PRIMARY KEY (`EmpmasId`,`PayrollgrpId`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `emprates`
--

/*!40000 ALTER TABLE `emprates` DISABLE KEYS */;
INSERT INTO `emprates` (`EmpmasId`,`EmpNumber`,`PayrollgrpId`,`EmpRate`,`PayrateId`,`UsePaygrpRates`,`RatePerHr`,`RatePerDay`,`RatePerMonth`,`RatePerYr`) VALUES 
 (1,'00003',1,580.0000,2,0,72.5000,580.0000,12760.0000,171100.0000),
 (1,'00003',2,100.0000,1,1,100.0000,800.0000,17600.0000,236000.0000),
 (2,'00008',1,150.0000,2,0,18.7500,150.0000,3300.0000,44250.0000),
 (2,'00008',2,800.0000,2,1,100.0000,800.0000,19200.0000,230400.0000),
 (3,'009',1,250.0000,2,0,31.2500,250.0000,5500.0000,73750.0000),
 (4,'00006',1,770.0000,2,0,96.2500,770.0000,16940.0000,227150.0000),
 (4,'00006',3,1200.0000,2,1,150.0000,1200.0000,25000.0000,0.0000);
/*!40000 ALTER TABLE `emprates` ENABLE KEYS */;


--
-- Definition of table `empratesdtl`
--

DROP TABLE IF EXISTS `empratesdtl`;
CREATE TABLE `empratesdtl` (
  `EmpmasId` int unsigned NOT NULL AUTO_INCREMENT,
  `PayrollGrpId` int unsigned NOT NULL,
  `AcctNumber` char(5) NOT NULL,
  `Rate` double(12,4) DEFAULT '0.0000',
  `PayrateId` int unsigned DEFAULT '0',
  PRIMARY KEY (`EmpmasId`,`AcctNumber`,`PayrollGrpId`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `empratesdtl`
--

/*!40000 ALTER TABLE `empratesdtl` DISABLE KEYS */;
INSERT INTO `empratesdtl` (`EmpmasId`,`PayrollGrpId`,`AcctNumber`,`Rate`,`PayrateId`) VALUES 
 (1,1,'E001',580.0000,2),
 (1,2,'E001',100.0000,1),
 (1,1,'E002',72.5000,1),
 (1,2,'E002',100.0000,1),
 (1,1,'E003',90.6250,1),
 (1,2,'E003',125.0000,1),
 (1,1,'E005',7.2500,1),
 (1,2,'E005',10.0000,1),
 (1,1,'E007',21.7500,1),
 (1,2,'E007',30.0000,1),
 (1,1,'E009',122.5250,1),
 (1,2,'E009',169.0000,1),
 (1,1,'E011',72.5000,1),
 (1,2,'E011',100.0000,1),
 (1,1,'E013',188.5000,1),
 (1,2,'E013',260.0000,1),
 (1,1,'E015',21.7500,1),
 (1,2,'E015',30.0000,1),
 (1,1,'E017',122.5250,1),
 (1,2,'E017',169.0000,1),
 (1,1,'E019',145.0000,1),
 (1,2,'E019',200.0000,1),
 (1,1,'E021',282.7500,1),
 (1,2,'E021',390.0000,1),
 (1,1,'E023',116.0000,1),
 (1,2,'E023',160.0000,1),
 (1,1,'E025',245.0500,1),
 (1,2,'E025',338.0000,1),
 (1,1,'E027',36.2500,1),
 (1,2,'E027',50.0000,1),
 (1,1,'E029',141.3750,1),
 (1,2,'E029',195.0000,1),
 (1,1,'E031',210.2500,1),
 (1,2,'E031',290.0000,1),
 (1,1,'E033',367.5750,1),
 (1,2,'E033',507.0000,1),
 (1,1,'E035',2.1750,1),
 (1,2,'E035',3.0000,1),
 (1,1,'E037',12.3250,1),
 (1,2,'E037',17.0000,1),
 (1,1,'E039',7.2500,1),
 (1,2,'E039',10.0000,1),
 (1,1,'E041',18.8500,1),
 (1,2,'E041',26.0000,1),
 (1,1,'E043',2.1750,1),
 (1,2,'E043',3.0000,1),
 (1,1,'E045',12.3250,1),
 (1,2,'E045',17.0000,1),
 (1,1,'E047',11.6000,1),
 (1,2,'E047',16.0000,1),
 (1,1,'E049',24.6500,1),
 (1,2,'E049',34.0000,1),
 (1,1,'E051',3.6250,1),
 (1,2,'E051',5.0000,1),
 (1,1,'E053',14.5000,1),
 (1,2,'E053',20.0000,1),
 (1,1,'E055',72.5000,1),
 (1,2,'E055',100.0000,1),
 (1,1,'E057',72.5000,1),
 (1,2,'E057',100.0000,1),
 (1,1,'E059',72.5000,1),
 (1,2,'E059',100.0000,1),
 (1,1,'E061',72.5000,1),
 (1,2,'E061',100.0000,1),
 (1,1,'E063',72.5000,1),
 (1,2,'E063',100.0000,1),
 (1,1,'E065',72.5000,1),
 (1,2,'E065',100.0000,1),
 (1,1,'E067',72.5000,1),
 (1,2,'E067',100.0000,1),
 (1,1,'E069',72.5000,1),
 (1,2,'E069',100.0000,1),
 (1,1,'E071',72.5000,1),
 (1,2,'E071',100.0000,1),
 (1,1,'E073',72.5000,1),
 (1,2,'E073',100.0000,1),
 (1,1,'E075',72.5000,1),
 (1,2,'E075',100.0000,1),
 (1,1,'E077',72.5000,1),
 (1,2,'E077',100.0000,1),
 (1,1,'E079',72.5000,1),
 (1,2,'E079',100.0000,1),
 (1,1,'E081',72.5000,1),
 (1,2,'E081',100.0000,1),
 (1,1,'E083',72.5000,1),
 (1,2,'E083',100.0000,1),
 (1,1,'E085',72.5000,1),
 (1,2,'E085',100.0000,1),
 (1,1,'E087',72.5000,1),
 (1,2,'E087',100.0000,1),
 (1,1,'E089',72.5000,1),
 (1,2,'E089',100.0000,1),
 (2,1,'E001',150.0000,2),
 (2,2,'E001',800.0000,2),
 (2,1,'E002',18.7500,1),
 (2,2,'E002',100.0000,1),
 (2,1,'E003',23.4375,1),
 (2,2,'E003',125.0000,1),
 (2,1,'E005',1.8750,1),
 (2,2,'E005',10.0000,1),
 (2,1,'E007',5.6250,1),
 (2,2,'E007',30.0000,1),
 (2,1,'E009',31.6875,1),
 (2,2,'E009',169.0000,1),
 (2,1,'E011',18.7500,1),
 (2,2,'E011',100.0000,1),
 (2,1,'E013',48.7500,1),
 (2,2,'E013',260.0000,1),
 (2,1,'E015',5.6250,1),
 (2,2,'E015',30.0000,1),
 (2,1,'E017',31.6875,1),
 (2,2,'E017',169.0000,1),
 (2,1,'E019',37.5000,1),
 (2,2,'E019',200.0000,1),
 (2,1,'E021',73.1250,1),
 (2,2,'E021',390.0000,1),
 (2,1,'E023',30.0000,1),
 (2,2,'E023',160.0000,1),
 (2,1,'E025',63.3750,1),
 (2,2,'E025',338.0000,1),
 (2,1,'E027',9.3750,1),
 (2,2,'E027',50.0000,1),
 (2,1,'E029',36.5625,1),
 (2,2,'E029',195.0000,1),
 (2,1,'E031',54.3750,1),
 (2,2,'E031',290.0000,1),
 (2,1,'E033',95.0625,1),
 (2,2,'E033',507.0000,1),
 (2,1,'E035',0.5625,1),
 (2,2,'E035',3.0000,1),
 (2,1,'E037',3.1875,1),
 (2,2,'E037',17.0000,1),
 (2,1,'E039',1.8750,1),
 (2,2,'E039',10.0000,1),
 (2,1,'E041',4.8750,1),
 (2,2,'E041',26.0000,1),
 (2,1,'E043',0.5625,1),
 (2,2,'E043',3.0000,1),
 (2,1,'E045',3.1875,1),
 (2,2,'E045',17.0000,1),
 (2,1,'E047',3.0000,1),
 (2,2,'E047',16.0000,1),
 (2,1,'E049',6.3750,1),
 (2,2,'E049',34.0000,1),
 (2,1,'E051',0.9375,1),
 (2,2,'E051',5.0000,1),
 (2,1,'E053',3.7500,1),
 (2,2,'E053',20.0000,1),
 (2,1,'E055',18.7500,1),
 (2,2,'E055',100.0000,1),
 (2,1,'E057',18.7500,1),
 (2,2,'E057',100.0000,1),
 (2,1,'E059',18.7500,1),
 (2,2,'E059',100.0000,1),
 (2,1,'E061',18.7500,1),
 (2,2,'E061',100.0000,1),
 (2,1,'E063',18.7500,1),
 (2,2,'E063',100.0000,1),
 (2,1,'E065',18.7500,1),
 (2,2,'E065',100.0000,1),
 (2,1,'E067',18.7500,1),
 (2,2,'E067',100.0000,1),
 (2,1,'E069',18.7500,1),
 (2,2,'E069',100.0000,1),
 (2,1,'E071',18.7500,1),
 (2,2,'E071',100.0000,1),
 (2,1,'E073',18.7500,1),
 (2,2,'E073',100.0000,1),
 (2,1,'E075',18.7500,1),
 (2,2,'E075',100.0000,1),
 (2,1,'E077',18.7500,1),
 (2,2,'E077',100.0000,1),
 (2,1,'E079',18.7500,1),
 (2,2,'E079',100.0000,1),
 (2,1,'E081',18.7500,1),
 (2,2,'E081',100.0000,1),
 (2,1,'E083',18.7500,1),
 (2,2,'E083',100.0000,1),
 (2,1,'E085',18.7500,1),
 (2,2,'E085',100.0000,1),
 (2,1,'E087',18.7500,1),
 (2,2,'E087',100.0000,1),
 (2,1,'E089',18.7500,1),
 (2,2,'E089',100.0000,1),
 (3,1,'E001',250.0000,2),
 (3,2,'E001',800.0000,2),
 (3,1,'E002',31.2500,1),
 (3,2,'E002',100.0000,1),
 (3,1,'E003',39.0625,1),
 (3,2,'E003',125.0000,1),
 (3,1,'E005',3.1250,1),
 (3,2,'E005',10.0000,1),
 (3,1,'E007',9.3750,1),
 (3,2,'E007',30.0000,1),
 (3,1,'E009',52.8125,1),
 (3,2,'E009',169.0000,1),
 (3,1,'E011',31.2500,1),
 (3,2,'E011',100.0000,1),
 (3,1,'E013',81.2500,1),
 (3,2,'E013',260.0000,1),
 (3,1,'E015',9.3750,1),
 (3,2,'E015',30.0000,1),
 (3,1,'E017',52.8125,1),
 (3,2,'E017',169.0000,1),
 (3,1,'E019',62.5000,1),
 (3,2,'E019',200.0000,1),
 (3,1,'E021',121.8750,1),
 (3,2,'E021',390.0000,1),
 (3,1,'E023',50.0000,1),
 (3,2,'E023',160.0000,1),
 (3,1,'E025',105.6250,1),
 (3,2,'E025',338.0000,1),
 (3,1,'E027',15.6250,1),
 (3,2,'E027',50.0000,1),
 (3,1,'E029',60.9375,1),
 (3,2,'E029',195.0000,1),
 (3,1,'E031',90.6250,1),
 (3,2,'E031',290.0000,1),
 (3,1,'E033',158.4375,1),
 (3,2,'E033',507.0000,1),
 (3,1,'E035',0.9375,1),
 (3,2,'E035',3.0000,1),
 (3,1,'E037',5.3125,1),
 (3,2,'E037',17.0000,1),
 (3,1,'E039',3.1250,1),
 (3,2,'E039',10.0000,1),
 (3,1,'E041',8.1250,1),
 (3,2,'E041',26.0000,1),
 (3,1,'E043',0.9375,1),
 (3,2,'E043',3.0000,1),
 (3,1,'E045',5.3125,1),
 (3,2,'E045',17.0000,1),
 (3,1,'E047',5.0000,1),
 (3,2,'E047',16.0000,1),
 (3,1,'E049',10.6250,1),
 (3,2,'E049',34.0000,1),
 (3,1,'E051',1.5625,1),
 (3,2,'E051',5.0000,1),
 (3,1,'E053',6.2500,1),
 (3,2,'E053',20.0000,1),
 (3,1,'E055',31.2500,1),
 (3,2,'E055',100.0000,1),
 (3,1,'E057',31.2500,1),
 (3,2,'E057',100.0000,1),
 (3,1,'E059',31.2500,1),
 (3,2,'E059',100.0000,1),
 (3,1,'E061',31.2500,1),
 (3,2,'E061',100.0000,1),
 (3,1,'E063',31.2500,1),
 (3,2,'E063',100.0000,1),
 (3,1,'E065',31.2500,1),
 (3,2,'E065',100.0000,1),
 (3,1,'E067',31.2500,1),
 (3,2,'E067',100.0000,1),
 (3,1,'E069',31.2500,1),
 (3,2,'E069',100.0000,1),
 (3,1,'E071',31.2500,1),
 (3,2,'E071',100.0000,1),
 (3,1,'E073',31.2500,1),
 (3,2,'E073',100.0000,1),
 (3,1,'E075',31.2500,1),
 (3,2,'E075',100.0000,1),
 (3,1,'E077',31.2500,1),
 (3,2,'E077',100.0000,1),
 (3,1,'E079',31.2500,1),
 (3,2,'E079',100.0000,1),
 (3,1,'E081',31.2500,1),
 (3,2,'E081',100.0000,1),
 (3,1,'E083',31.2500,1),
 (3,2,'E083',100.0000,1),
 (3,1,'E085',31.2500,1),
 (3,2,'E085',100.0000,1),
 (3,1,'E087',31.2500,1),
 (3,2,'E087',100.0000,1),
 (3,1,'E089',31.2500,1),
 (3,2,'E089',100.0000,1),
 (4,3,'E000',-150.0000,1),
 (4,1,'E001',770.0000,2),
 (4,3,'E001',1200.0000,2),
 (4,1,'E002',450.0000,1),
 (4,3,'E002',150.0000,1),
 (4,1,'E003',562.5000,1),
 (4,3,'E003',187.5000,1),
 (4,1,'E005',45.0000,1),
 (4,3,'E005',15.0000,1),
 (4,1,'E007',135.0000,1),
 (4,3,'E007',45.0000,1),
 (4,1,'E009',760.5000,1),
 (4,3,'E009',253.5000,1),
 (4,1,'E011',450.0000,1),
 (4,3,'E011',150.0000,1),
 (4,1,'E013',1170.0000,1),
 (4,3,'E013',390.0000,1),
 (4,1,'E015',135.0000,1),
 (4,3,'E015',45.0000,1),
 (4,1,'E017',760.5000,1),
 (4,3,'E017',253.5000,1),
 (4,1,'E019',900.0000,1),
 (4,3,'E019',300.0000,1),
 (4,1,'E021',1755.0000,1),
 (4,3,'E021',585.0000,1),
 (4,1,'E023',720.0000,1),
 (4,3,'E023',240.0000,1),
 (4,1,'E025',1521.0000,1),
 (4,3,'E025',507.0000,1),
 (4,1,'E027',225.0000,1),
 (4,3,'E027',75.0000,1),
 (4,1,'E029',877.5000,1),
 (4,3,'E029',292.5000,1),
 (4,1,'E031',1305.0000,1),
 (4,3,'E031',435.0000,1),
 (4,1,'E033',2281.5000,1),
 (4,3,'E033',760.5000,1),
 (4,1,'E035',13.5000,1),
 (4,3,'E035',4.5000,1),
 (4,1,'E037',76.5000,1),
 (4,3,'E037',25.5000,1),
 (4,1,'E039',45.0000,1),
 (4,3,'E039',15.0000,1),
 (4,1,'E041',117.0000,1),
 (4,3,'E041',39.0000,1),
 (4,1,'E043',13.5000,1),
 (4,3,'E043',4.5000,1),
 (4,1,'E045',76.5000,1),
 (4,3,'E045',25.5000,1),
 (4,1,'E047',72.0000,1),
 (4,3,'E047',24.0000,1),
 (4,1,'E049',153.0000,1),
 (4,3,'E049',51.0000,1),
 (4,1,'E051',22.5000,1),
 (4,3,'E051',7.5000,1),
 (4,1,'E053',90.0000,1),
 (4,3,'E053',30.0000,1),
 (4,1,'E055',450.0000,1),
 (4,3,'E055',150.0000,1),
 (4,1,'E057',450.0000,1),
 (4,1,'E059',450.0000,1),
 (4,1,'E061',450.0000,1),
 (4,1,'E063',450.0000,1),
 (4,1,'E065',450.0000,1),
 (4,1,'E067',450.0000,1),
 (4,1,'E069',450.0000,1),
 (4,1,'E071',450.0000,1),
 (4,1,'E073',450.0000,1),
 (4,1,'E075',450.0000,1),
 (4,1,'E077',450.0000,1),
 (4,1,'E079',450.0000,1),
 (4,3,'E079',150.0000,1),
 (4,1,'E081',450.0000,1),
 (4,3,'E081',150.0000,1),
 (4,1,'E083',450.0000,1),
 (4,1,'E085',450.0000,1),
 (4,1,'E087',450.0000,1),
 (4,1,'E089',450.0000,1);
/*!40000 ALTER TABLE `empratesdtl` ENABLE KEYS */;


--
-- Definition of table `emprateshist`
--

DROP TABLE IF EXISTS `emprateshist`;
CREATE TABLE `emprateshist` (
  `Id` int unsigned NOT NULL AUTO_INCREMENT,
  `EmpmasId` int unsigned DEFAULT '0',
  `EmpNumber` char(5) DEFAULT '',
  `PayrollgrpId` int unsigned DEFAULT '0',
  `EmpRate` double(12,4) DEFAULT '0.0000',
  `PayRateId` int DEFAULT '1',
  `UsePaygrpRates` smallint unsigned DEFAULT '1',
  `RatePerHr` double(12,4) DEFAULT '0.0000',
  `RatePerDay` double(12,4) DEFAULT '0.0000',
  `RatePerMonth` double(12,4) DEFAULT '0.0000',
  `RatePerYr` double(12,4) DEFAULT '0.0000',
  `Created` datetime DEFAULT NULL,
  `UserId` int unsigned DEFAULT '0',
  `Action` char(10) DEFAULT '',
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `emprateshist`
--

/*!40000 ALTER TABLE `emprateshist` DISABLE KEYS */;
/*!40000 ALTER TABLE `emprateshist` ENABLE KEYS */;


--
-- Definition of table `fixedearnings`
--

DROP TABLE IF EXISTS `fixedearnings`;
CREATE TABLE `fixedearnings` (
  `Id` int unsigned NOT NULL AUTO_INCREMENT,
  `PayrollgrpId` int unsigned DEFAULT NULL,
  `Empnumber` char(5) NOT NULL,
  `DStart` date DEFAULT NULL,
  `DEnd` date DEFAULT NULL,
  `AcctNumber` char(5) DEFAULT '',
  `Amount` double(18,4) DEFAULT '0.0000',
  `IdSched` int unsigned DEFAULT '0' COMMENT '1 - per pay, 2 - every first period, 3 - every 2nd period',
  `CreatedBy` char(25) DEFAULT '',
  `TerminatedBy` char(25) DEFAULT '',
  `DaysPara` double(18,2) DEFAULT '12.00',
  `PerdayEarnings` int unsigned DEFAULT '0',
  `P1` int unsigned DEFAULT '0',
  `P2` int unsigned DEFAULT '0',
  `P3` int unsigned DEFAULT '0',
  `P4` int unsigned DEFAULT '0',
  `P5` int unsigned DEFAULT '0',
  `Status` char(1) DEFAULT 'A',
  `TrnPosted` char(12) DEFAULT '',
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `fixedearnings`
--

/*!40000 ALTER TABLE `fixedearnings` DISABLE KEYS */;
INSERT INTO `fixedearnings` (`Id`,`PayrollgrpId`,`Empnumber`,`DStart`,`DEnd`,`AcctNumber`,`Amount`,`IdSched`,`CreatedBy`,`TerminatedBy`,`DaysPara`,`PerdayEarnings`,`P1`,`P2`,`P3`,`P4`,`P5`,`Status`,`TrnPosted`) VALUES 
 (1,2,'00003','2025-05-11','2025-05-12','E057',300.0000,0,'1','1',0.00,0,1,1,0,0,0,'T',''),
 (2,2,'00003','2025-05-11','2025-05-12','E073',250.0000,0,'1','1',0.00,1,1,0,1,0,0,'A',''),
 (3,2,'00003','2025-05-12','0001-01-01','E057',200.0000,0,'1','',4.00,1,1,1,1,1,1,'A',''),
 (4,1,'009','2025-05-01','2025-05-25','E057',500.0000,0,'1','1',0.00,0,1,0,0,0,0,'T',''),
 (5,1,'009','2025-05-25','2025-05-25','E057',750.0000,0,'1','',0.00,1,1,1,0,0,0,'A','');
/*!40000 ALTER TABLE `fixedearnings` ENABLE KEYS */;


--
-- Definition of table `fixedearnings_grp`
--

DROP TABLE IF EXISTS `fixedearnings_grp`;
CREATE TABLE `fixedearnings_grp` (
  `Id` int unsigned NOT NULL AUTO_INCREMENT,
  `PayrollgrpId` int DEFAULT NULL,
  `DStart` date DEFAULT NULL,
  `DEnd` date DEFAULT NULL,
  `AcctNumber` char(5) DEFAULT '',
  `Amount` double(18,4) DEFAULT '0.0000',
  `CreatedbyId` int DEFAULT NULL,
  `TerminatedbyId` int DEFAULT NULL,
  `DaysPara` double(18,2) DEFAULT '15.00',
  `P1` int DEFAULT '0',
  `P2` int DEFAULT '0',
  `P3` int DEFAULT '0',
  `P4` int DEFAULT '0',
  `P5` int DEFAULT '0',
  `Status` char(1) DEFAULT 'A',
  `PerdayEarnings` int DEFAULT '0',
  `TRNPosted` char(12) DEFAULT '',
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `fixedearnings_grp`
--

/*!40000 ALTER TABLE `fixedearnings_grp` DISABLE KEYS */;
INSERT INTO `fixedearnings_grp` (`Id`,`PayrollgrpId`,`DStart`,`DEnd`,`AcctNumber`,`Amount`,`CreatedbyId`,`TerminatedbyId`,`DaysPara`,`P1`,`P2`,`P3`,`P4`,`P5`,`Status`,`PerdayEarnings`,`TRNPosted`) VALUES 
 (1,1,'2025-05-01','0001-01-01','E057',500.0000,1,0,0.00,1,1,0,0,0,'A',0,NULL),
 (2,1,'2025-05-01','0001-01-01','E089',300.0000,1,0,0.00,1,0,1,0,0,'A',0,NULL),
 (3,1,'2025-05-01','0001-01-01','E087',100.0000,1,0,5.00,0,0,1,0,0,'A',1,NULL),
 (4,2,'2025-05-01','0001-01-01','E073',500.0000,0,0,0.00,1,1,1,0,0,'A',1,NULL),
 (5,2,'2025-05-01','0001-01-01','E057',1500.0000,0,0,0.00,1,1,0,0,0,'A',1,NULL),
 (6,3,'2025-05-01','0001-01-01','E057',500.0000,1,0,0.00,1,1,0,0,0,'A',0,NULL),
 (7,2,'2025-08-01','0001-01-01','E085',1000.0000,1,0,0.00,0,1,0,0,0,'A',0,NULL);
/*!40000 ALTER TABLE `fixedearnings_grp` ENABLE KEYS */;


--
-- Definition of table `fixedearnings_grp_emp`
--

DROP TABLE IF EXISTS `fixedearnings_grp_emp`;
CREATE TABLE `fixedearnings_grp_emp` (
  `FixedEarnings_grpId` int unsigned NOT NULL,
  `EmpmasId` int unsigned NOT NULL,
  PRIMARY KEY (`FixedEarnings_grpId`,`EmpmasId`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `fixedearnings_grp_emp`
--

/*!40000 ALTER TABLE `fixedearnings_grp_emp` DISABLE KEYS */;
INSERT INTO `fixedearnings_grp_emp` (`FixedEarnings_grpId`,`EmpmasId`) VALUES 
 (4,1),
 (5,1),
 (5,2),
 (7,2);
/*!40000 ALTER TABLE `fixedearnings_grp_emp` ENABLE KEYS */;


--
-- Definition of table `loandtl`
--

DROP TABLE IF EXISTS `loandtl`;
CREATE TABLE `loandtl` (
  `Id` int unsigned NOT NULL AUTO_INCREMENT,
  `orno` char(15) NOT NULL,
  `empnumber` char(5) NOT NULL,
  `trn` char(12) DEFAULT NULL,
  `amount` double(18,4) NOT NULL,
  `acctnumber` varchar(5) NOT NULL,
  `loandate` date NOT NULL,
  `amort` double(18,4) NOT NULL,
  `balance` double(18,4) NOT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=10336 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `loandtl`
--

/*!40000 ALTER TABLE `loandtl` DISABLE KEYS */;
/*!40000 ALTER TABLE `loandtl` ENABLE KEYS */;


--
-- Definition of table `loanhdr`
--

DROP TABLE IF EXISTS `loanhdr`;
CREATE TABLE `loanhdr` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `orno` char(15) NOT NULL,
  `paydate` date NOT NULL,
  `yr` char(4) NOT NULL,
  `mo` char(2) NOT NULL,
  `amount` double(18,4) NOT NULL,
  `remarks` varchar(100) DEFAULT NULL,
  `acctcode` varchar(5) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=244 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `loanhdr`
--

/*!40000 ALTER TABLE `loanhdr` DISABLE KEYS */;
/*!40000 ALTER TABLE `loanhdr` ENABLE KEYS */;


--
-- Definition of table `loans`
--

DROP TABLE IF EXISTS `loans`;
CREATE TABLE `loans` (
  `Id` int unsigned NOT NULL AUTO_INCREMENT,
  `EMPNUMBER` char(5) DEFAULT NULL,
  `DATE` date DEFAULT NULL,
  `DEDNCODE` varchar(4) DEFAULT NULL,
  `DEDNDESC` varchar(20) DEFAULT NULL,
  `Principal` double(12,2) DEFAULT '0.00',
  `AMOUNT` double(8,2) DEFAULT NULL,
  `AMORT` double(7,2) DEFAULT NULL,
  `BALANCE` double(8,2) DEFAULT NULL,
  `STATUS` varchar(1) DEFAULT NULL,
  `ENCODEBY` varchar(10) DEFAULT NULL,
  `ENCODEDT` varchar(20) DEFAULT NULL,
  `CHANGEBY` varchar(10) DEFAULT NULL,
  `CHANGEDT` varchar(20) DEFAULT NULL,
  `POSTED` varchar(1) DEFAULT NULL,
  `EMPLASTNM` varchar(15) DEFAULT NULL,
  `POSTFLAG` varchar(24) DEFAULT NULL,
  `REMARKS` varchar(75) DEFAULT NULL,
  `payMode` varchar(2) NOT NULL DEFAULT '',
  `payStart` date DEFAULT NULL,
  `payRes` date DEFAULT NULL,
  `cvno` char(15) DEFAULT '',
  `p1` int unsigned DEFAULT '0',
  `p2` int unsigned DEFAULT '0',
  `p3` int unsigned DEFAULT '0',
  `p4` int unsigned DEFAULT '0',
  `p5` int unsigned DEFAULT '0',
  `TRNLastPosted` char(12) DEFAULT '',
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `loans`
--

/*!40000 ALTER TABLE `loans` DISABLE KEYS */;
INSERT INTO `loans` (`Id`,`EMPNUMBER`,`DATE`,`DEDNCODE`,`DEDNDESC`,`Principal`,`AMOUNT`,`AMORT`,`BALANCE`,`STATUS`,`ENCODEBY`,`ENCODEDT`,`CHANGEBY`,`CHANGEDT`,`POSTED`,`EMPLASTNM`,`POSTFLAG`,`REMARKS`,`payMode`,`payStart`,`payRes`,`cvno`,`p1`,`p2`,`p3`,`p4`,`p5`,`TRNLastPosted`) VALUES 
 (1,'00003','2025-10-01','D023',NULL,15000.00,15000.00,500.00,15000.00,'A','1','10/01/2025 08:01:47',NULL,NULL,NULL,NULL,NULL,NULL,'00','2025-10-01','2025-10-01','123',1,1,0,0,0,''),
 (2,'00003','2025-10-01','D019',NULL,10000.00,10000.00,1000.00,10000.00,'A','1','10/01/2025 08:58:22',NULL,NULL,NULL,NULL,NULL,NULL,'00','2025-10-01','0001-01-01','6666',1,1,0,0,0,''),
 (3,'00008','2025-10-01','D019',NULL,10000.00,10000.00,600.00,10000.00,'A','1','10/01/2025 16:37:53',NULL,NULL,NULL,NULL,NULL,NULL,'00','2025-10-01','0001-01-01','10000',1,1,0,0,0,''),
 (4,'00008','2025-10-01','D023',NULL,5000.00,5000.00,50.00,5000.00,'A','1','10/01/2025 16:39:31',NULL,NULL,NULL,NULL,NULL,NULL,'00','2025-10-01','0001-01-01','321',1,1,0,0,0,''),
 (5,'00008','2025-10-01','D023',NULL,10000.00,10000.00,250.00,10000.00,'A','1','10/01/2025 16:39:31',NULL,NULL,NULL,NULL,NULL,NULL,'00','2025-10-01','2025-10-01','444',1,1,0,0,0,'');
/*!40000 ALTER TABLE `loans` ENABLE KEYS */;


--
-- Definition of table `manhr`
--

DROP TABLE IF EXISTS `manhr`;
CREATE TABLE `manhr` (
  `Trn` varchar(12) NOT NULL DEFAULT ' ',
  `EmpmasId` int NOT NULL DEFAULT '0',
  `EmpNumber` char(10) NOT NULL,
  `AcctNumber` char(5) NOT NULL DEFAULT '',
  `Date` date DEFAULT NULL,
  `DayTypeId` int NOT NULL DEFAULT '0',
  `Qty` double(10,4) NOT NULL DEFAULT '0.0000',
  `Rate` double(10,4) NOT NULL DEFAULT '0.0000',
  `RateTypeId` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`Trn`,`EmpmasId`,`EmpNumber`,`AcctNumber`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `manhr`
--

/*!40000 ALTER TABLE `manhr` DISABLE KEYS */;
/*!40000 ALTER TABLE `manhr` ENABLE KEYS */;


--
-- Definition of table `matrixpagibig`
--

DROP TABLE IF EXISTS `matrixpagibig`;
CREATE TABLE `matrixpagibig` (
  `Id` int unsigned NOT NULL AUTO_INCREMENT,
  `Revision` char(7) NOT NULL DEFAULT '2024-02',
  `DateStart` date DEFAULT NULL,
  `DateEnd` date DEFAULT NULL,
  `FStart` double(8,2) DEFAULT '0.00',
  `FEnd` double(12,2) NOT NULL DEFAULT '0.00',
  `Ee` double(6,2) DEFAULT '0.00',
  `Er` double(6,2) DEFAULT '0.00',
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb3;

--
-- Dumping data for table `matrixpagibig`
--

/*!40000 ALTER TABLE `matrixpagibig` DISABLE KEYS */;
INSERT INTO `matrixpagibig` (`Id`,`Revision`,`DateStart`,`DateEnd`,`FStart`,`FEnd`,`Ee`,`Er`) VALUES 
 (1,'2024-02','2022-01-01','2030-12-31',0.00,10000000.00,200.00,200.00);
/*!40000 ALTER TABLE `matrixpagibig` ENABLE KEYS */;


--
-- Definition of table `matrixphic`
--

DROP TABLE IF EXISTS `matrixphic`;
CREATE TABLE `matrixphic` (
  `Id` int unsigned NOT NULL AUTO_INCREMENT,
  `DateStart` date DEFAULT NULL,
  `DateEnd` date DEFAULT NULL,
  `FStart` double(8,2) DEFAULT '0.00',
  `FEnd` double(8,2) NOT NULL DEFAULT '0.00',
  `Ee` double(6,2) DEFAULT '0.00',
  `Er` double(6,2) DEFAULT '0.00',
  `Percent` double(6,2) DEFAULT '0.00',
  `Revision` char(7) NOT NULL DEFAULT '2025-01',
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb3;

--
-- Dumping data for table `matrixphic`
--

/*!40000 ALTER TABLE `matrixphic` DISABLE KEYS */;
INSERT INTO `matrixphic` (`Id`,`DateStart`,`DateEnd`,`FStart`,`FEnd`,`Ee`,`Er`,`Percent`,`Revision`) VALUES 
 (1,'2022-01-01','2025-12-31',0.00,10000.00,200.00,200.00,0.00,'2025-01'),
 (2,'2022-01-01','2025-12-31',10000.01,79999.99,0.00,0.00,4.00,'2025-01'),
 (3,'2022-01-01','2025-12-31',80000.00,999999.99,900.00,900.00,0.00,'2025-01');
/*!40000 ALTER TABLE `matrixphic` ENABLE KEYS */;


--
-- Definition of table `matrixsss`
--

DROP TABLE IF EXISTS `matrixsss`;
CREATE TABLE `matrixsss` (
  `Id` int unsigned NOT NULL AUTO_INCREMENT,
  `DateStart` date DEFAULT NULL,
  `DateEnd` date DEFAULT NULL,
  `FStart` double(8,2) DEFAULT '0.00',
  `FEnd` double(8,2) NOT NULL DEFAULT '0.00',
  `Ee` double(6,2) DEFAULT '0.00',
  `Er` double(6,2) DEFAULT '0.00',
  `Ecc` double(6,2) DEFAULT '0.00',
  `Compensation` double(10,2) DEFAULT '0.00',
  `Revision` char(7) NOT NULL DEFAULT '2025-01',
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=46 DEFAULT CHARSET=utf8mb3;

--
-- Dumping data for table `matrixsss`
--

/*!40000 ALTER TABLE `matrixsss` DISABLE KEYS */;
INSERT INTO `matrixsss` (`Id`,`DateStart`,`DateEnd`,`FStart`,`FEnd`,`Ee`,`Er`,`Ecc`,`Compensation`,`Revision`) VALUES 
 (1,'2023-01-01','2025-12-31',0.00,3249.99,135.00,255.00,10.00,3000.00,'2025-01'),
 (2,'2023-01-01','2025-12-31',3250.00,3749.99,157.50,297.50,10.00,3500.00,'2025-01'),
 (3,'2023-01-01','2025-12-31',3750.00,4249.99,180.00,340.00,10.00,4000.00,'2025-01'),
 (4,'2023-01-01','2025-12-31',4250.00,4749.99,202.50,382.50,10.00,4500.00,'2025-01'),
 (5,'2023-01-01','2025-12-31',4750.00,5249.99,225.00,425.00,10.00,5000.00,'2025-01'),
 (6,'2023-01-01','2025-12-31',5250.00,5749.99,247.50,467.50,10.00,5500.00,'2025-01'),
 (7,'2023-01-01','2025-12-31',5750.00,6249.99,270.00,510.00,10.00,6000.00,'2025-01'),
 (8,'2023-01-01','2025-12-31',6250.00,6749.99,292.50,552.50,10.00,6500.00,'2025-01'),
 (9,'2023-01-01','2025-12-31',6750.00,7249.99,315.00,595.00,10.00,7000.00,'2025-01'),
 (10,'2023-01-01','2025-12-31',7250.00,7749.99,337.50,637.50,10.00,7500.00,'2025-01'),
 (11,'2023-01-01','2025-12-31',7750.00,8249.99,360.00,680.00,10.00,8000.00,'2025-01'),
 (12,'2023-01-01','2025-12-31',8250.00,8749.99,382.50,722.50,10.00,8500.00,'2025-01'),
 (13,'2023-01-01','2025-12-31',8750.00,9249.99,405.00,765.00,10.00,9000.00,'2025-01'),
 (14,'2023-01-01','2025-12-31',9250.00,9749.99,427.50,807.50,10.00,9500.00,'2025-01'),
 (15,'2023-01-01','2025-12-31',9750.00,10249.99,450.00,850.00,10.00,10000.00,'2025-01'),
 (16,'2023-01-01','2025-12-31',10250.00,10749.99,472.50,892.50,10.00,10500.00,'2025-01'),
 (17,'2023-01-01','2025-12-31',10750.00,11249.99,495.00,935.00,10.00,11000.00,'2025-01'),
 (18,'2023-01-01','2025-12-31',11250.00,11749.99,517.50,977.50,10.00,11500.00,'2025-01'),
 (19,'2023-01-01','2025-12-31',11750.00,12249.99,540.00,1020.00,10.00,12000.00,'2025-01'),
 (20,'2023-01-01','2025-12-31',12250.00,12749.99,562.50,1062.50,10.00,12500.00,'2025-01'),
 (21,'2023-01-01','2025-12-31',12750.00,13249.99,585.00,1105.00,10.00,13000.00,'2025-01'),
 (22,'2023-01-01','2025-12-31',13250.00,13749.99,607.50,1147.50,10.00,13500.00,'2025-01'),
 (23,'2023-01-01','2025-12-31',13750.00,14249.99,630.00,1190.00,10.00,14000.00,'2025-01'),
 (24,'2023-01-01','2025-12-31',14250.00,14749.99,652.50,1232.50,10.00,14500.00,'2025-01'),
 (25,'2023-01-01','2025-12-31',14750.00,15249.99,675.00,1275.00,30.00,15000.00,'2025-01'),
 (26,'2023-01-01','2025-12-31',15250.00,15749.99,697.50,1317.50,30.00,15500.00,'2025-01'),
 (27,'2023-01-01','2025-12-31',15750.00,16249.99,720.00,1360.00,30.00,16000.00,'2025-01'),
 (28,'2023-01-01','2025-12-31',16250.00,16749.99,742.50,1402.50,30.00,16500.00,'2025-01'),
 (29,'2023-01-01','2025-12-31',16750.00,17249.99,765.00,1445.00,30.00,17000.00,'2025-01'),
 (30,'2023-01-01','2025-12-31',17250.00,17749.99,787.50,1487.50,30.00,17500.00,'2025-01'),
 (31,'2023-01-01','2025-12-31',17750.00,18249.99,810.00,1530.00,30.00,18000.00,'2025-01'),
 (32,'2023-01-01','2025-12-31',18250.00,18749.99,832.50,1572.50,30.00,18500.00,'2025-01'),
 (33,'2023-01-01','2025-12-31',18750.00,19249.99,855.00,1615.00,30.00,19000.00,'2025-01'),
 (34,'2023-01-01','2025-12-31',19250.00,19749.99,877.50,1657.50,30.00,19500.00,'2025-01'),
 (35,'2023-01-01','2025-12-31',19750.00,20249.99,900.00,1700.00,30.00,20000.00,'2025-01'),
 (36,'2023-01-01','2025-12-31',20250.00,20749.99,922.50,1742.50,30.00,20500.00,'2025-01'),
 (37,'2023-01-01','2025-12-31',20750.00,21249.99,945.00,1785.00,30.00,21000.00,'2025-01'),
 (38,'2023-01-01','2025-12-31',21250.00,21749.99,967.50,1827.50,30.00,21500.00,'2025-01'),
 (39,'2023-01-01','2025-12-31',21750.00,22249.99,990.00,1870.00,30.00,22000.00,'2025-01'),
 (40,'2023-01-01','2025-12-31',22250.00,22749.99,1012.50,1912.50,30.00,22500.00,'2025-01'),
 (41,'2023-01-01','2025-12-31',22750.00,23249.99,1035.00,1955.00,30.00,23000.00,'2025-01'),
 (42,'2023-01-01','2025-12-31',23250.00,23749.99,1057.50,1997.50,30.00,23500.00,'2025-01'),
 (43,'2023-01-01','2025-12-31',23750.00,24249.99,1080.00,2040.00,30.00,24000.00,'2025-01'),
 (44,'2023-01-01','2025-12-31',24250.00,24749.99,1102.50,2082.50,30.00,24500.00,'2025-01'),
 (45,'2023-01-01','2025-12-31',24750.00,99999.99,1125.00,2125.00,30.00,25000.00,'2025-01');
/*!40000 ALTER TABLE `matrixsss` ENABLE KEYS */;


--
-- Definition of table `matrixwtax`
--

DROP TABLE IF EXISTS `matrixwtax`;
CREATE TABLE `matrixwtax` (
  `Id` int unsigned NOT NULL AUTO_INCREMENT,
  `From_` date DEFAULT NULL,
  `To_` date DEFAULT NULL,
  `CountryCode` char(5) DEFAULT 'PH',
  `PeriodCode` char(2) DEFAULT 'SM',
  `TaxCode` varchar(5) NOT NULL DEFAULT ' ',
  `SAmt` double(10,4) NOT NULL DEFAULT '0.0000',
  `EAmt` double(10,4) NOT NULL DEFAULT '0.0000',
  `Fix` double(10,4) NOT NULL DEFAULT '0.0000',
  `Percentage` double(6,2) DEFAULT '0.00',
  `Revision` char(7) NOT NULL DEFAULT '2023-01',
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `matrixwtax`
--

/*!40000 ALTER TABLE `matrixwtax` DISABLE KEYS */;
INSERT INTO `matrixwtax` (`Id`,`From_`,`To_`,`CountryCode`,`PeriodCode`,`TaxCode`,`SAmt`,`EAmt`,`Fix`,`Percentage`,`Revision`) VALUES 
 (7,'2023-01-01','2025-12-31','PH','Wk','ALL',0.0000,4808.0000,0.0000,0.00,'2023-01'),
 (8,'2023-01-01','2025-12-31','PH','Wk','ALL',4808.0100,7690.9900,4808.0000,0.15,'2023-01'),
 (9,'2023-01-01','2025-12-31','PH','Wk','ALL',7691.0000,15384.9900,7692.0000,0.20,'2023-01'),
 (10,'2023-01-01','2025-12-31','PH','Wk','ALL',15385.0000,38461.9900,15385.0000,0.25,'2023-01'),
 (11,'2023-01-01','2025-12-31','PH','Wk','ALL',38462.0000,153845.9900,38462.0000,0.30,'2023-01'),
 (12,'2023-01-01','2025-12-31','PH','Wk','ALL',153846.0000,999999.9900,153846.6700,0.35,'2023-01'),
 (13,'2023-01-01','2025-12-31','PH','SM','ALL',0.0000,10417.0000,0.0000,0.00,'2023-01'),
 (14,'2023-01-01','2025-12-31','PH','SM','ALL',10417.0100,16666.9900,0.0000,0.15,'2023-01'),
 (15,'2023-01-01','2025-12-31','PH','SM','ALL',16667.0000,33332.9900,1250.0000,0.20,'2023-01'),
 (16,'2023-01-01','2025-12-31','PH','SM','ALL',33333.0000,83332.9900,5416.6700,0.25,'2023-01'),
 (17,'2023-01-01','2025-12-31','PH','SM','ALL',83333.0000,333332.9900,20416.0000,0.30,'2023-01'),
 (18,'2023-01-01','2025-12-31','PH','SM','ALL',333333.0000,999999.9900,100416.6700,0.35,'2023-01');
/*!40000 ALTER TABLE `matrixwtax` ENABLE KEYS */;


--
-- Definition of table `menus`
--

DROP TABLE IF EXISTS `menus`;
CREATE TABLE `menus` (
  `Id` int unsigned NOT NULL,
  `IdParent` int DEFAULT NULL,
  `Indent` int DEFAULT NULL,
  `Type` char(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `Code` char(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `Icon1` varchar(80) DEFAULT NULL,
  `Icon2` varchar(80) DEFAULT NULL,
  `DispText` varchar(80) DEFAULT NULL,
  `IsWithChild` smallint DEFAULT NULL,
  `Controller` varchar(50) DEFAULT NULL,
  `Action` varchar(50) DEFAULT NULL,
  `Odr` smallint DEFAULT '0',
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `menus`
--

/*!40000 ALTER TABLE `menus` DISABLE KEYS */;
/*!40000 ALTER TABLE `menus` ENABLE KEYS */;


--
-- Definition of table `paymaindtl`
--

DROP TABLE IF EXISTS `paymaindtl`;
CREATE TABLE `paymaindtl` (
  `Trn` char(15) NOT NULL DEFAULT '',
  `Empnumber` char(5) NOT NULL DEFAULT '',
  `EmpmasId` int NOT NULL,
  `Sss` double(16,4) DEFAULT '0.0000',
  `SssEr` double(16,4) DEFAULT '0.0000',
  `SssEc` double(16,4) DEFAULT '0.0000',
  `Pagibig` double(16,4) DEFAULT '0.0000',
  `PagibigEr` double(16,4) DEFAULT '0.0000',
  `Phic` double(16,4) DEFAULT '0.0000',
  `PhicEr` double(16,4) DEFAULT '0.0000',
  `PayStatus` char(10) DEFAULT '0',
  `PayrollGrpId` char(10) DEFAULT '0',
  `CompanyId` int DEFAULT NULL,
  `BranchId` int DEFAULT NULL,
  `DayWrk` double(12,4) NOT NULL DEFAULT '0.0000',
  `Absent` double(12,4) DEFAULT '0.0000',
  `Late` double(12,4) DEFAULT '0.0000',
  `UTime` double(12,4) DEFAULT '0.0000',
  `Rn` double(12,4) DEFAULT '0.0000',
  `RnOt` double(12,4) DEFAULT '0.0000',
  `Rot` double(12,4) DEFAULT '0.0000',
  `Rd` double(12,4) DEFAULT '0.0000',
  `RdOt` double(12,4) DEFAULT '0.0000',
  `Lh` double(12,4) DEFAULT '0.0000',
  `LhOt` double(12,4) DEFAULT '0.0000',
  `RdLh` double(12,4) DEFAULT '0.0000',
  `RdLhOt` double(12,4) DEFAULT '0.0000',
  `Sh` double(12,4) DEFAULT '0.0000',
  `ShOt` double(12,4) DEFAULT '0.0000',
  `RdSh` double(12,4) DEFAULT '0.0000',
  `RdShOt` double(12,4) DEFAULT '0.0000',
  `Custom1` double(12,4) DEFAULT '0.0000',
  `Custom2` double(12,4) DEFAULT '0.0000',
  `Custom3` double(12,4) DEFAULT '0.0000',
  `NdRd` double(12,4) DEFAULT '0.0000',
  `NdRdOt` double(12,4) DEFAULT '0.0000',
  `NdRdLh` double(12,4) DEFAULT '0.0000',
  `NdRdLhOt` double(12,4) DEFAULT '0.0000',
  `NdRdSh` double(12,4) DEFAULT '0.0000',
  `NdRdShOt` double(12,4) DEFAULT '0.0000',
  `Nd` double(12,4) DEFAULT '0.0000',
  `NdOt` double(12,4) DEFAULT '0.0000',
  `NdLh` double(12,4) DEFAULT '0.0000',
  `NdLhOt` double(12,4) DEFAULT '0.0000',
  `NdSh` double(12,4) DEFAULT '0.0000',
  `NdShOt` double(12,4) DEFAULT '0.0000',
  `Dh` double(12,4) DEFAULT '0.0000',
  `DhOt` double(12,4) DEFAULT '0.0000',
  `RdDh` double(12,4) DEFAULT '0.0000',
  `RdDhOt` double(12,4) DEFAULT '0.0000',
  PRIMARY KEY (`Trn`,`Empnumber`,`EmpmasId`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `paymaindtl`
--

/*!40000 ALTER TABLE `paymaindtl` DISABLE KEYS */;
/*!40000 ALTER TABLE `paymaindtl` ENABLE KEYS */;


--
-- Definition of table `paymaindtlsetup`
--

DROP TABLE IF EXISTS `paymaindtlsetup`;
CREATE TABLE `paymaindtlsetup` (
  `Id` int NOT NULL DEFAULT '0',
  `daywrk` char(5) DEFAULT '',
  `absent` char(5) DEFAULT '',
  `late` char(5) DEFAULT '',
  `utime` char(5) DEFAULT '',
  `rn` char(5) DEFAULT '',
  `rnot` char(5) DEFAULT '',
  `rot` char(5) DEFAULT '',
  `rd` char(5) DEFAULT '',
  `rdot` char(5) DEFAULT '',
  `lh` char(5) DEFAULT '',
  `lhot` char(5) DEFAULT '',
  `rdlh` char(5) DEFAULT '',
  `rdlhot` char(5) DEFAULT '',
  `sh` char(5) DEFAULT '',
  `shot` char(5) DEFAULT '',
  `rdsh` char(5) DEFAULT '',
  `rdshot` char(5) DEFAULT '',
  `nd` char(5) DEFAULT '',
  `ndot` char(5) DEFAULT '',
  `ndrd` char(5) DEFAULT '',
  `ndrdot` char(5) DEFAULT '',
  `ndrdlh` char(5) DEFAULT '',
  `ndrdlhot` char(5) DEFAULT '',
  `ndrdsh` char(5) DEFAULT '',
  `ndrdshot` varchar(45) DEFAULT '',
  `ndlh` char(5) DEFAULT '',
  `ndlhot` char(5) DEFAULT '',
  `ndsh` char(5) DEFAULT '',
  `ndshot` char(5) DEFAULT '',
  `DH` char(5) DEFAULT '',
  `DHOT` char(5) DEFAULT '',
  `RDDH` char(5) DEFAULT '',
  `RDDHOT` char(5) DEFAULT '',
  `NDDH` char(5) DEFAULT '',
  `NDDHOT` char(5) DEFAULT '',
  `NDRDDH` char(5) DEFAULT '',
  `NDRDDHOT` char(5) DEFAULT '',
  `sss` char(5) DEFAULT '',
  `pagibig` char(5) DEFAULT '',
  `phic` char(5) DEFAULT '',
  `custom1` char(5) DEFAULT '',
  `custom2` char(5) DEFAULT '',
  `custom3` char(5) DEFAULT '',
  `Allowance` char(5) DEFAULT '',
  `CashBond` char(5) DEFAULT '',
  `IncentLeave` char(5) DEFAULT '',
  `mealAllowance` char(5) DEFAULT '',
  `ProvForRetirement` char(5) DEFAULT '',
  `FreeUniform` char(5) DEFAULT '',
  `_13thMo` char(5) DEFAULT '',
  `retropay` char(5) DEFAULT '',
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `paymaindtlsetup`
--

/*!40000 ALTER TABLE `paymaindtlsetup` DISABLE KEYS */;
INSERT INTO `paymaindtlsetup` (`Id`,`daywrk`,`absent`,`late`,`utime`,`rn`,`rnot`,`rot`,`rd`,`rdot`,`lh`,`lhot`,`rdlh`,`rdlhot`,`sh`,`shot`,`rdsh`,`rdshot`,`nd`,`ndot`,`ndrd`,`ndrdot`,`ndrdlh`,`ndrdlhot`,`ndrdsh`,`ndrdshot`,`ndlh`,`ndlhot`,`ndsh`,`ndshot`,`DH`,`DHOT`,`RDDH`,`RDDHOT`,`NDDH`,`NDDHOT`,`NDRDDH`,`NDRDDHOT`,`sss`,`pagibig`,`phic`,`custom1`,`custom2`,`custom3`,`Allowance`,`CashBond`,`IncentLeave`,`mealAllowance`,`ProvForRetirement`,`FreeUniform`,`_13thMo`,`retropay`) VALUES 
 (0,'E001','E002','','','','','E003','E005','E006','E007','E008','E011','E012','E009','E010','E013','E014','E004','','','','','','','','','','','','','','E081','E082','E083','E084','','','D002','D004','D003','','','','','','E018','E029','E028','E025','','E023');
/*!40000 ALTER TABLE `paymaindtlsetup` ENABLE KEYS */;


--
-- Definition of table `paymainhdr`
--

DROP TABLE IF EXISTS `paymainhdr`;
CREATE TABLE `paymainhdr` (
  `Trn` char(12) NOT NULL,
  `ClRate` double(12,4) NOT NULL DEFAULT '0.0000',
  `MinRate` double(12,4) NOT NULL DEFAULT '0.0000',
  `UserId` int NOT NULL DEFAULT '0',
  `Status` char(10) NOT NULL DEFAULT 'New',
  `DateCreated` datetime DEFAULT NULL,
  `DatePosted` datetime DEFAULT NULL,
  `AttStart` date DEFAULT NULL,
  `AttEnd` date DEFAULT NULL,
  PRIMARY KEY (`Trn`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `paymainhdr`
--

/*!40000 ALTER TABLE `paymainhdr` DISABLE KEYS */;
INSERT INTO `paymainhdr` (`Trn`,`ClRate`,`MinRate`,`UserId`,`Status`,`DateCreated`,`DatePosted`,`AttStart`,`AttEnd`) VALUES 
 ('240101-00002',19200.0000,0.0000,1,'Editing','2025-08-17 22:08:14',NULL,NULL,NULL),
 ('250503-00002',19200.0000,0.0000,1,'Posted','2025-11-11 16:54:09','2025-11-11 08:54:34','2025-11-11','2025-11-11');
/*!40000 ALTER TABLE `paymainhdr` ENABLE KEYS */;


--
-- Definition of table `paymainhistory`
--

DROP TABLE IF EXISTS `paymainhistory`;
CREATE TABLE `paymainhistory` (
  `Id` int unsigned NOT NULL AUTO_INCREMENT,
  `Trn` char(12) NOT NULL,
  `UserId` int unsigned NOT NULL,
  `Posted` datetime DEFAULT NULL,
  `Action` varchar(60) DEFAULT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `paymainhistory`
--

/*!40000 ALTER TABLE `paymainhistory` DISABLE KEYS */;
/*!40000 ALTER TABLE `paymainhistory` ENABLE KEYS */;


--
-- Definition of table `paymainvisacct`
--

DROP TABLE IF EXISTS `paymainvisacct`;
CREATE TABLE `paymainvisacct` (
  `Trn` char(12) NOT NULL,
  `AcctNumber` char(10) NOT NULL,
  PRIMARY KEY (`Trn`,`AcctNumber`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `paymainvisacct`
--

/*!40000 ALTER TABLE `paymainvisacct` DISABLE KEYS */;
INSERT INTO `paymainvisacct` (`Trn`,`AcctNumber`) VALUES 
 ('240101-00002','E005');
/*!40000 ALTER TABLE `paymainvisacct` ENABLE KEYS */;


--
-- Definition of table `payrate`
--

DROP TABLE IF EXISTS `payrate`;
CREATE TABLE `payrate` (
  `Id` int unsigned NOT NULL AUTO_INCREMENT,
  `RateName` varchar(80) DEFAULT '',
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `payrate`
--

/*!40000 ALTER TABLE `payrate` DISABLE KEYS */;
INSERT INTO `payrate` (`Id`,`RateName`) VALUES 
 (1,'Hourly'),
 (2,'Daily'),
 (3,'Semi-Monthly'),
 (4,'Monthly'),
 (5,'Semi-Annually'),
 (6,'Annually');
/*!40000 ALTER TABLE `payrate` ENABLE KEYS */;


--
-- Definition of table `payratetype`
--

DROP TABLE IF EXISTS `payratetype`;
CREATE TABLE `payratetype` (
  `Id` int unsigned NOT NULL AUTO_INCREMENT,
  `Code` char(5) NOT NULL,
  `Name` varchar(45) NOT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `payratetype`
--

/*!40000 ALTER TABLE `payratetype` DISABLE KEYS */;
INSERT INTO `payratetype` (`Id`,`Code`,`Name`) VALUES 
 (1,'WK','Weekly'),
 (2,'BWK','Bi-weekly'),
 (3,'SMo','Semi-Monthly'),
 (4,'Mo','Monthly'),
 (5,'ANN','Annually');
/*!40000 ALTER TABLE `payratetype` ENABLE KEYS */;


--
-- Definition of table `payratetypedtls`
--

DROP TABLE IF EXISTS `payratetypedtls`;
CREATE TABLE `payratetypedtls` (
  `Id` int unsigned NOT NULL AUTO_INCREMENT,
  `PayrateTypeId` int DEFAULT NULL,
  `Name` varchar(45) NOT NULL,
  `PeriodCode` char(2) DEFAULT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `payratetypedtls`
--

/*!40000 ALTER TABLE `payratetypedtls` DISABLE KEYS */;
INSERT INTO `payratetypedtls` (`Id`,`PayrateTypeId`,`Name`,`PeriodCode`) VALUES 
 (1,1,'Week 1','01'),
 (2,1,'Week 2','02'),
 (3,1,'Week 3','03'),
 (4,1,'Week 4','04'),
 (5,1,'Week 5','05'),
 (6,2,'First Half','01'),
 (7,2,'Second Half','02'),
 (8,3,'First Half','01'),
 (9,3,'Second Half','02');
/*!40000 ALTER TABLE `payratetypedtls` ENABLE KEYS */;


--
-- Definition of table `payrollgrp`
--

DROP TABLE IF EXISTS `payrollgrp`;
CREATE TABLE `payrollgrp` (
  `Id` int unsigned NOT NULL AUTO_INCREMENT,
  `ClNumber` char(5) DEFAULT '',
  `Name` varchar(80) DEFAULT NULL,
  `RatePerHr` double(12,4) DEFAULT '0.0000',
  `RatePerDay` double(12,4) DEFAULT '0.0000',
  `RatePerMonth` double(12,4) DEFAULT '0.0000',
  `RatePerYr` double(12,4) DEFAULT '0.0000',
  `MinMoRate` double(12,4) DEFAULT '0.0000',
  `Status` char(1) DEFAULT 'A',
  `PayRateId` int DEFAULT '0',
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `payrollgrp`
--

/*!40000 ALTER TABLE `payrollgrp` DISABLE KEYS */;
INSERT INTO `payrollgrp` (`Id`,`ClNumber`,`Name`,`RatePerHr`,`RatePerDay`,`RatePerMonth`,`RatePerYr`,`MinMoRate`,`Status`,`PayRateId`) VALUES 
 (1,'00001','Main',0.0000,0.0000,0.0000,0.0000,0.0000,'A',0),
 (2,'00002','I.T.',100.0000,800.0000,19200.0000,230400.0000,0.0000,'A',0),
 (3,'00003','Accounting',150.0000,1200.0000,25000.0000,0.0000,0.0000,'A',0),
 (4,'00004','Others',0.0000,0.0000,0.0000,0.0000,0.0000,'A',0);
/*!40000 ALTER TABLE `payrollgrp` ENABLE KEYS */;


--
-- Definition of table `payrollgrprates`
--

DROP TABLE IF EXISTS `payrollgrprates`;
CREATE TABLE `payrollgrprates` (
  `PayrollgrpId` int unsigned NOT NULL,
  `coaAcctnumber` char(5) NOT NULL,
  `RateHr` double(12,4) DEFAULT NULL,
  `RateDay` double(12,4) DEFAULT NULL,
  `RateMonth` double(12,4) DEFAULT NULL,
  `RateYr` double(12,4) DEFAULT NULL,
  PRIMARY KEY (`PayrollgrpId`,`coaAcctnumber`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `payrollgrprates`
--

/*!40000 ALTER TABLE `payrollgrprates` DISABLE KEYS */;
/*!40000 ALTER TABLE `payrollgrprates` ENABLE KEYS */;


--
-- Definition of table `payrollprd`
--

DROP TABLE IF EXISTS `payrollprd`;
CREATE TABLE `payrollprd` (
  `Id` int unsigned NOT NULL AUTO_INCREMENT,
  `Yr` int unsigned DEFAULT NULL COMMENT 'YYYY',
  `Mo` char(2) DEFAULT NULL COMMENT '01-12',
  `Prd` char(2) DEFAULT NULL COMMENT '01,02,03,04,05',
  `Openby` int unsigned DEFAULT NULL COMMENT 'UserId',
  `DateOpened` datetime DEFAULT NULL,
  `Closedby` int unsigned DEFAULT NULL COMMENT 'UserId',
  `DateClosed` datetime DEFAULT NULL,
  `Status` char(1) DEFAULT 'O' COMMENT 'A-Active, O-Open, C-Close',
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `payrollprd`
--

/*!40000 ALTER TABLE `payrollprd` DISABLE KEYS */;
INSERT INTO `payrollprd` (`Id`,`Yr`,`Mo`,`Prd`,`Openby`,`DateOpened`,`Closedby`,`DateClosed`,`Status`) VALUES 
 (2,2025,'06','01',NULL,'2025-07-22 23:19:08',1,'2025-08-01 09:57:36','L'),
 (3,2025,'06','02',NULL,'2025-07-22 23:19:08',1,'2025-08-01 09:57:36','L'),
 (4,2025,'05','01',NULL,'2025-07-22 23:19:08',NULL,NULL,'P'),
 (5,2025,'05','02',NULL,'2025-07-22 23:19:08',NULL,NULL,'P'),
 (11,2024,'06','05',1,'2025-08-18 10:37:00',NULL,NULL,'O'),
 (12,2025,'05','03',1,'2025-08-24 09:38:52',NULL,NULL,'A'),
 (13,2025,'07','02',1,'2025-08-24 10:32:33',NULL,NULL,'O');
/*!40000 ALTER TABLE `payrollprd` ENABLE KEYS */;


--
-- Definition of table `paytran`
--

DROP TABLE IF EXISTS `paytran`;
CREATE TABLE `paytran` (
  `Trn` char(12) NOT NULL,
  `EmpmasId` int NOT NULL,
  `PayrollgrpId` int DEFAULT NULL,
  `AttStart` datetime DEFAULT NULL,
  `AttEnd` datetime DEFAULT NULL,
  `E000U` double(12,4) DEFAULT '0.0000',
  `E000R` double(12,4) DEFAULT '0.0000',
  `E000M` double(12,4) DEFAULT '0.0000',
  `E000A` double(12,4) DEFAULT '0.0000',
  `E001U` double(12,4) DEFAULT '0.0000',
  `E001R` double(12,4) DEFAULT '0.0000',
  `E001M` double(12,4) DEFAULT '0.0000',
  `E001A` double(12,4) DEFAULT '0.0000',
  `E002U` double(12,4) DEFAULT '0.0000',
  `E002R` double(12,4) DEFAULT '0.0000',
  `E002M` double(12,4) DEFAULT '0.0000',
  `E002A` double(12,4) DEFAULT '0.0000',
  `E003U` double(12,4) DEFAULT '0.0000',
  `E003R` double(12,4) DEFAULT '0.0000',
  `E003M` double(12,4) DEFAULT '0.0000',
  `E003A` double(12,4) DEFAULT '0.0000',
  `E004U` double(12,4) DEFAULT '0.0000',
  `E004R` double(12,4) DEFAULT '0.0000',
  `E004M` double(12,4) DEFAULT '0.0000',
  `E004A` double(12,4) DEFAULT '0.0000',
  `E005U` double(12,4) DEFAULT '0.0000',
  `E005R` double(12,4) DEFAULT '0.0000',
  `E005M` double(12,4) DEFAULT '0.0000',
  `E005A` double(12,4) DEFAULT '0.0000',
  `E006U` double(12,4) DEFAULT '0.0000',
  `E006R` double(12,4) DEFAULT '0.0000',
  `E006M` double(12,4) DEFAULT '0.0000',
  `E006A` double(12,4) DEFAULT '0.0000',
  `E007U` double(12,4) DEFAULT '0.0000',
  `E007R` double(12,4) DEFAULT '0.0000',
  `E007M` double(12,4) DEFAULT '0.0000',
  `E007A` double(12,4) DEFAULT '0.0000',
  `E008U` double(12,4) DEFAULT '0.0000',
  `E008R` double(12,4) DEFAULT '0.0000',
  `E008M` double(12,4) DEFAULT '0.0000',
  `E008A` double(12,4) DEFAULT '0.0000',
  `E009U` double(12,4) DEFAULT '0.0000',
  `E009R` double(12,4) DEFAULT '0.0000',
  `E009M` double(12,4) DEFAULT '0.0000',
  `E009A` double(12,4) DEFAULT '0.0000',
  `E010U` double(12,4) DEFAULT '0.0000',
  `E010R` double(12,4) DEFAULT '0.0000',
  `E010M` double(12,4) DEFAULT '0.0000',
  `E010A` double(12,4) DEFAULT '0.0000',
  `E011U` double(12,4) DEFAULT '0.0000',
  `E011R` double(12,4) DEFAULT '0.0000',
  `E011M` double(12,4) DEFAULT '0.0000',
  `E011A` double(12,4) DEFAULT '0.0000',
  `E012U` double(12,4) DEFAULT '0.0000',
  `E012R` double(12,4) DEFAULT '0.0000',
  `E012M` double(12,4) DEFAULT '0.0000',
  `E012A` double(12,4) DEFAULT '0.0000',
  `E013U` double(12,4) DEFAULT '0.0000',
  `E013R` double(12,4) DEFAULT '0.0000',
  `E013M` double(12,4) DEFAULT '0.0000',
  `E013A` double(12,4) DEFAULT '0.0000',
  `E014U` double(12,4) DEFAULT '0.0000',
  `E014R` double(12,4) DEFAULT '0.0000',
  `E014M` double(12,4) DEFAULT '0.0000',
  `E014A` double(12,4) DEFAULT '0.0000',
  `E015U` double(12,4) DEFAULT '0.0000',
  `E015R` double(12,4) DEFAULT '0.0000',
  `E015M` double(12,4) DEFAULT '0.0000',
  `E015A` double(12,4) DEFAULT '0.0000',
  `E016U` double(12,4) DEFAULT '0.0000',
  `E016R` double(12,4) DEFAULT '0.0000',
  `E016M` double(12,4) DEFAULT '0.0000',
  `E016A` double(12,4) DEFAULT '0.0000',
  `E017U` double(12,4) DEFAULT '0.0000',
  `E017R` double(12,4) DEFAULT '0.0000',
  `E017M` double(12,4) DEFAULT '0.0000',
  `E017A` double(12,4) DEFAULT '0.0000',
  `E018U` double(12,4) DEFAULT '0.0000',
  `E018R` double(12,4) DEFAULT '0.0000',
  `E018M` double(12,4) DEFAULT '0.0000',
  `E018A` double(12,4) DEFAULT '0.0000',
  `E019U` double(12,4) DEFAULT '0.0000',
  `E019R` double(12,4) DEFAULT '0.0000',
  `E019M` double(12,4) DEFAULT '0.0000',
  `E019A` double(12,4) DEFAULT '0.0000',
  `E020U` double(12,4) DEFAULT '0.0000',
  `E020R` double(12,4) DEFAULT '0.0000',
  `E020M` double(12,4) DEFAULT '0.0000',
  `E020A` double(12,4) DEFAULT '0.0000',
  `E021U` double(12,4) DEFAULT '0.0000',
  `E021R` double(12,4) DEFAULT '0.0000',
  `E021M` double(12,4) DEFAULT '0.0000',
  `E021A` double(12,4) DEFAULT '0.0000',
  `E022U` double(12,4) DEFAULT '0.0000',
  `E022R` double(12,4) DEFAULT '0.0000',
  `E022M` double(12,4) DEFAULT '0.0000',
  `E022A` double(12,4) DEFAULT '0.0000',
  `E023U` double(12,4) DEFAULT '0.0000',
  `E023R` double(12,4) DEFAULT '0.0000',
  `E023M` double(12,4) DEFAULT '0.0000',
  `E023A` double(12,4) DEFAULT '0.0000',
  `E024U` double(12,4) DEFAULT '0.0000',
  `E024R` double(12,4) DEFAULT '0.0000',
  `E024M` double(12,4) DEFAULT '0.0000',
  `E024A` double(12,4) DEFAULT '0.0000',
  `E025U` double(12,4) DEFAULT '0.0000',
  `E025R` double(12,4) DEFAULT '0.0000',
  `E025M` double(12,4) DEFAULT '0.0000',
  `E025A` double(12,4) DEFAULT '0.0000',
  `E026U` double(12,4) DEFAULT '0.0000',
  `E026R` double(12,4) DEFAULT '0.0000',
  `E026M` double(12,4) DEFAULT '0.0000',
  `E026A` double(12,4) DEFAULT '0.0000',
  `E027U` double(12,4) DEFAULT '0.0000',
  `E027R` double(12,4) DEFAULT '0.0000',
  `E027M` double(12,4) DEFAULT '0.0000',
  `E027A` double(12,4) DEFAULT '0.0000',
  `E028U` double(12,4) DEFAULT '0.0000',
  `E028R` double(12,4) DEFAULT '0.0000',
  `E028M` double(12,4) DEFAULT '0.0000',
  `E028A` double(12,4) DEFAULT '0.0000',
  `E029U` double(12,4) DEFAULT '0.0000',
  `E029R` double(12,4) DEFAULT '0.0000',
  `E029M` double(12,4) DEFAULT '0.0000',
  `E029A` double(12,4) DEFAULT '0.0000',
  `E030U` double(12,4) DEFAULT '0.0000',
  `E030R` double(12,4) DEFAULT '0.0000',
  `E030M` double(12,4) DEFAULT '0.0000',
  `E030A` double(12,4) DEFAULT '0.0000',
  `E031U` double(12,4) DEFAULT '0.0000',
  `E031R` double(12,4) DEFAULT '0.0000',
  `E031M` double(12,4) DEFAULT '0.0000',
  `E031A` double(12,4) DEFAULT '0.0000',
  `E032U` double(12,4) DEFAULT '0.0000',
  `E032R` double(12,4) DEFAULT '0.0000',
  `E032M` double(12,4) DEFAULT '0.0000',
  `E032A` double(12,4) DEFAULT '0.0000',
  `E033U` double(12,4) DEFAULT '0.0000',
  `E033R` double(12,4) DEFAULT '0.0000',
  `E033M` double(12,4) DEFAULT '0.0000',
  `E033A` double(12,4) DEFAULT '0.0000',
  `E034U` double(12,4) DEFAULT '0.0000',
  `E034R` double(12,4) DEFAULT '0.0000',
  `E034M` double(12,4) DEFAULT '0.0000',
  `E034A` double(12,4) DEFAULT '0.0000',
  `E035U` double(12,4) DEFAULT '0.0000',
  `E035R` double(12,4) DEFAULT '0.0000',
  `E035M` double(12,4) DEFAULT '0.0000',
  `E035A` double(12,4) DEFAULT '0.0000',
  `E036U` double(12,4) DEFAULT '0.0000',
  `E036R` double(12,4) DEFAULT '0.0000',
  `E036M` double(12,4) DEFAULT '0.0000',
  `E036A` double(12,4) DEFAULT '0.0000',
  `E037U` double(12,4) DEFAULT '0.0000',
  `E037R` double(12,4) DEFAULT '0.0000',
  `E037M` double(12,4) DEFAULT '0.0000',
  `E037A` double(12,4) DEFAULT '0.0000',
  `E038U` double(12,4) DEFAULT '0.0000',
  `E038R` double(12,4) DEFAULT '0.0000',
  `E038M` double(12,4) DEFAULT '0.0000',
  `E038A` double(12,4) DEFAULT '0.0000',
  `E039U` double(12,4) DEFAULT '0.0000',
  `E039R` double(12,4) DEFAULT '0.0000',
  `E039M` double(12,4) DEFAULT '0.0000',
  `E039A` double(12,4) DEFAULT '0.0000',
  `E040U` double(12,4) DEFAULT '0.0000',
  `E040R` double(12,4) DEFAULT '0.0000',
  `E040M` double(12,4) DEFAULT '0.0000',
  `E040A` double(12,4) DEFAULT '0.0000',
  `E041U` double(12,4) DEFAULT '0.0000',
  `E041R` double(12,4) DEFAULT '0.0000',
  `E041M` double(12,4) DEFAULT '0.0000',
  `E041A` double(12,4) DEFAULT '0.0000',
  `E042U` double(12,4) DEFAULT '0.0000',
  `E042R` double(12,4) DEFAULT '0.0000',
  `E042M` double(12,4) DEFAULT '0.0000',
  `E042A` double(12,4) DEFAULT '0.0000',
  `E043U` double(12,4) DEFAULT '0.0000',
  `E043R` double(12,4) DEFAULT '0.0000',
  `E043M` double(12,4) DEFAULT '0.0000',
  `E043A` double(12,4) DEFAULT '0.0000',
  `E044U` double(12,4) DEFAULT '0.0000',
  `E044R` double(12,4) DEFAULT '0.0000',
  `E044M` double(12,4) DEFAULT '0.0000',
  `E044A` double(12,4) DEFAULT '0.0000',
  `E045U` double(12,4) DEFAULT '0.0000',
  `E045R` double(12,4) DEFAULT '0.0000',
  `E045M` double(12,4) DEFAULT '0.0000',
  `E045A` double(12,4) DEFAULT '0.0000',
  `E046U` double(12,4) DEFAULT '0.0000',
  `E046R` double(12,4) DEFAULT '0.0000',
  `E046M` double(12,4) DEFAULT '0.0000',
  `E046A` double(12,4) DEFAULT '0.0000',
  `E047U` double(12,4) DEFAULT '0.0000',
  `E047R` double(12,4) DEFAULT '0.0000',
  `E047M` double(12,4) DEFAULT '0.0000',
  `E047A` double(12,4) DEFAULT '0.0000',
  `E048U` double(12,4) DEFAULT '0.0000',
  `E048R` double(12,4) DEFAULT '0.0000',
  `E048M` double(12,4) DEFAULT '0.0000',
  `E048A` double(12,4) DEFAULT '0.0000',
  `E049U` double(12,4) DEFAULT '0.0000',
  `E049R` double(12,4) DEFAULT '0.0000',
  `E049M` double(12,4) DEFAULT '0.0000',
  `E049A` double(12,4) DEFAULT '0.0000',
  `E050U` double(12,4) DEFAULT '0.0000',
  `E050R` double(12,4) DEFAULT '0.0000',
  `E050M` double(12,4) DEFAULT '0.0000',
  `E050A` double(12,4) DEFAULT '0.0000',
  `E051U` double(12,4) DEFAULT '0.0000',
  `E051R` double(12,4) DEFAULT '0.0000',
  `E051M` double(12,4) DEFAULT '0.0000',
  `E051A` double(12,4) DEFAULT '0.0000',
  `E052U` double(12,4) DEFAULT '0.0000',
  `E052R` double(12,4) DEFAULT '0.0000',
  `E052M` double(12,4) DEFAULT '0.0000',
  `E052A` double(12,4) DEFAULT '0.0000',
  `E053U` double(12,4) DEFAULT '0.0000',
  `E053R` double(12,4) DEFAULT '0.0000',
  `E053M` double(12,4) DEFAULT '0.0000',
  `E053A` double(12,4) DEFAULT '0.0000',
  `E054U` double(12,4) DEFAULT '0.0000',
  `E054R` double(12,4) DEFAULT '0.0000',
  `E054M` double(12,4) DEFAULT '0.0000',
  `E054A` double(12,4) DEFAULT '0.0000',
  `E055U` double(12,4) DEFAULT '0.0000',
  `E055R` double(12,4) DEFAULT '0.0000',
  `E055M` double(12,4) DEFAULT '0.0000',
  `E055A` double(12,4) DEFAULT '0.0000',
  `E056U` double(12,4) DEFAULT '0.0000',
  `E056R` double(12,4) DEFAULT '0.0000',
  `E056M` double(12,4) DEFAULT '0.0000',
  `E056A` double(12,4) DEFAULT '0.0000',
  `E057U` double(12,4) DEFAULT '0.0000',
  `E057R` double(12,4) DEFAULT '0.0000',
  `E057M` double(12,4) DEFAULT '0.0000',
  `E057A` double(12,4) DEFAULT '0.0000',
  `E058U` double(12,4) DEFAULT '0.0000',
  `E058R` double(12,4) DEFAULT '0.0000',
  `E058M` double(12,4) DEFAULT '0.0000',
  `E058A` double(12,4) DEFAULT '0.0000',
  `E059U` double(12,4) DEFAULT '0.0000',
  `E059R` double(12,4) DEFAULT '0.0000',
  `E059M` double(12,4) DEFAULT '0.0000',
  `E059A` double(12,4) DEFAULT '0.0000',
  `E060U` double(12,4) DEFAULT '0.0000',
  `E060R` double(12,4) DEFAULT '0.0000',
  `E060M` double(12,4) DEFAULT '0.0000',
  `E060A` double(12,4) DEFAULT '0.0000',
  `E061U` double(12,4) DEFAULT '0.0000',
  `E061R` double(12,4) DEFAULT '0.0000',
  `E061M` double(12,4) DEFAULT '0.0000',
  `E061A` double(12,4) DEFAULT '0.0000',
  `E062U` double(12,4) DEFAULT '0.0000',
  `E062R` double(12,4) DEFAULT '0.0000',
  `E062M` double(12,4) DEFAULT '0.0000',
  `E062A` double(12,4) DEFAULT '0.0000',
  `E063U` double(12,4) DEFAULT '0.0000',
  `E063R` double(12,4) DEFAULT '0.0000',
  `E063M` double(12,4) DEFAULT '0.0000',
  `E063A` double(12,4) DEFAULT '0.0000',
  `E064U` double(12,4) DEFAULT '0.0000',
  `E064R` double(12,4) DEFAULT '0.0000',
  `E064M` double(12,4) DEFAULT '0.0000',
  `E064A` double(12,4) DEFAULT '0.0000',
  `E065U` double(12,4) DEFAULT '0.0000',
  `E065R` double(12,4) DEFAULT '0.0000',
  `E065M` double(12,4) DEFAULT '0.0000',
  `E065A` double(12,4) DEFAULT '0.0000',
  `E066U` double(12,4) DEFAULT '0.0000',
  `E066R` double(12,4) DEFAULT '0.0000',
  `E066M` double(12,4) DEFAULT '0.0000',
  `E066A` double(12,4) DEFAULT '0.0000',
  `E067U` double(12,4) DEFAULT '0.0000',
  `E067R` double(12,4) DEFAULT '0.0000',
  `E067M` double(12,4) DEFAULT '0.0000',
  `E067A` double(12,4) DEFAULT '0.0000',
  `E068U` double(12,4) DEFAULT '0.0000',
  `E068R` double(12,4) DEFAULT '0.0000',
  `E068M` double(12,4) DEFAULT '0.0000',
  `E068A` double(12,4) DEFAULT '0.0000',
  `E069U` double(12,4) DEFAULT '0.0000',
  `E069R` double(12,4) DEFAULT '0.0000',
  `E069M` double(12,4) DEFAULT '0.0000',
  `E069A` double(12,4) DEFAULT '0.0000',
  `E070U` double(12,4) DEFAULT '0.0000',
  `E070R` double(12,4) DEFAULT '0.0000',
  `E070M` double(12,4) DEFAULT '0.0000',
  `E070A` double(12,4) DEFAULT '0.0000',
  `E071U` double(12,4) DEFAULT '0.0000',
  `E071R` double(12,4) DEFAULT '0.0000',
  `E071M` double(12,4) DEFAULT '0.0000',
  `E071A` double(12,4) DEFAULT '0.0000',
  `E072U` double(12,4) DEFAULT '0.0000',
  `E072R` double(12,4) DEFAULT '0.0000',
  `E072M` double(12,4) DEFAULT '0.0000',
  `E072A` double(12,4) DEFAULT '0.0000',
  `E073U` double(12,4) DEFAULT '0.0000',
  `E073R` double(12,4) DEFAULT '0.0000',
  `E073M` double(12,4) DEFAULT '0.0000',
  `E073A` double(12,4) DEFAULT '0.0000',
  `E074U` double(12,4) DEFAULT '0.0000',
  `E074R` double(12,4) DEFAULT '0.0000',
  `E074M` double(12,4) DEFAULT '0.0000',
  `E074A` double(12,4) DEFAULT '0.0000',
  `E075U` double(12,4) DEFAULT '0.0000',
  `E075R` double(12,4) DEFAULT '0.0000',
  `E075M` double(12,4) DEFAULT '0.0000',
  `E075A` double(12,4) DEFAULT '0.0000',
  `E076U` double(12,4) DEFAULT '0.0000',
  `E076R` double(12,4) DEFAULT '0.0000',
  `E076M` double(12,4) DEFAULT '0.0000',
  `E076A` double(12,4) DEFAULT '0.0000',
  `E077U` double(12,4) DEFAULT '0.0000',
  `E077R` double(12,4) DEFAULT '0.0000',
  `E077M` double(12,4) DEFAULT '0.0000',
  `E077A` double(12,4) DEFAULT '0.0000',
  `E078U` double(12,4) DEFAULT '0.0000',
  `E078R` double(12,4) DEFAULT '0.0000',
  `E078M` double(12,4) DEFAULT '0.0000',
  `E078A` double(12,4) DEFAULT '0.0000',
  `E079U` double(12,4) DEFAULT '0.0000',
  `E079R` double(12,4) DEFAULT '0.0000',
  `E079M` double(12,4) DEFAULT '0.0000',
  `E079A` double(12,4) DEFAULT '0.0000',
  `E080U` double(12,4) DEFAULT '0.0000',
  `E080R` double(12,4) DEFAULT '0.0000',
  `E080M` double(12,4) DEFAULT '0.0000',
  `E080A` double(12,4) DEFAULT '0.0000',
  `E081U` double(12,4) DEFAULT '0.0000',
  `E081R` double(12,4) DEFAULT '0.0000',
  `E081M` double(12,4) DEFAULT '0.0000',
  `E081A` double(12,4) DEFAULT '0.0000',
  `E082U` double(12,4) DEFAULT '0.0000',
  `E082R` double(12,4) DEFAULT '0.0000',
  `E082M` double(12,4) DEFAULT '0.0000',
  `E082A` double(12,4) DEFAULT '0.0000',
  `E083U` double(12,4) DEFAULT '0.0000',
  `E083R` double(12,4) DEFAULT '0.0000',
  `E083M` double(12,4) DEFAULT '0.0000',
  `E083A` double(12,4) DEFAULT '0.0000',
  `E084U` double(12,4) DEFAULT '0.0000',
  `E084R` double(12,4) DEFAULT '0.0000',
  `E084M` double(12,4) DEFAULT '0.0000',
  `E084A` double(12,4) DEFAULT '0.0000',
  `E085U` double(12,4) DEFAULT '0.0000',
  `E085R` double(12,4) DEFAULT '0.0000',
  `E085M` double(12,4) DEFAULT '0.0000',
  `E085A` double(12,4) DEFAULT '0.0000',
  `E086U` double(12,4) DEFAULT '0.0000',
  `E086R` double(12,4) DEFAULT '0.0000',
  `E086M` double(12,4) DEFAULT '0.0000',
  `E086A` double(12,4) DEFAULT '0.0000',
  `E087U` double(12,4) DEFAULT '0.0000',
  `E087R` double(12,4) DEFAULT '0.0000',
  `E087M` double(12,4) DEFAULT '0.0000',
  `E087A` double(12,4) DEFAULT '0.0000',
  `E088U` double(12,4) DEFAULT '0.0000',
  `E088R` double(12,4) DEFAULT '0.0000',
  `E088M` double(12,4) DEFAULT '0.0000',
  `E088A` double(12,4) DEFAULT '0.0000',
  `E089U` double(12,4) DEFAULT '0.0000',
  `E089R` double(12,4) DEFAULT '0.0000',
  `E089M` double(12,4) DEFAULT '0.0000',
  `E089A` double(12,4) DEFAULT '0.0000',
  `E090U` double(12,4) DEFAULT '0.0000',
  `E090R` double(12,4) DEFAULT '0.0000',
  `E090M` double(12,4) DEFAULT '0.0000',
  `E090A` double(12,4) DEFAULT '0.0000',
  `E091U` double(12,4) DEFAULT '0.0000',
  `E091R` double(12,4) DEFAULT '0.0000',
  `E091M` double(12,4) DEFAULT '0.0000',
  `E091A` double(12,4) DEFAULT '0.0000',
  `E092U` double(12,4) DEFAULT '0.0000',
  `E092R` double(12,4) DEFAULT '0.0000',
  `E092M` double(12,4) DEFAULT '0.0000',
  `E092A` double(12,4) DEFAULT '0.0000',
  `E093U` double(12,4) DEFAULT '0.0000',
  `E093R` double(12,4) DEFAULT '0.0000',
  `E093M` double(12,4) DEFAULT '0.0000',
  `E093A` double(12,4) DEFAULT '0.0000',
  `E094U` double(12,4) DEFAULT '0.0000',
  `E094R` double(12,4) DEFAULT '0.0000',
  `E094M` double(12,4) DEFAULT '0.0000',
  `E094A` double(12,4) DEFAULT '0.0000',
  `E095U` double(12,4) DEFAULT '0.0000',
  `E095R` double(12,4) DEFAULT '0.0000',
  `E095M` double(12,4) DEFAULT '0.0000',
  `E095A` double(12,4) DEFAULT '0.0000',
  `E096U` double(12,4) DEFAULT '0.0000',
  `E096R` double(12,4) DEFAULT '0.0000',
  `E096M` double(12,4) DEFAULT '0.0000',
  `E096A` double(12,4) DEFAULT '0.0000',
  `E097U` double(12,4) DEFAULT '0.0000',
  `E097R` double(12,4) DEFAULT '0.0000',
  `E097M` double(12,4) DEFAULT '0.0000',
  `E097A` double(12,4) DEFAULT '0.0000',
  `E098U` double(12,4) DEFAULT '0.0000',
  `E098R` double(12,4) DEFAULT '0.0000',
  `E098M` double(12,4) DEFAULT '0.0000',
  `E098A` double(12,4) DEFAULT '0.0000',
  `E099U` double(12,4) DEFAULT '0.0000',
  `E099R` double(12,4) DEFAULT '0.0000',
  `E099M` double(12,4) DEFAULT '0.0000',
  `E099A` double(12,4) DEFAULT '0.0000',
  `E100U` double(12,4) DEFAULT '0.0000',
  `E100R` double(12,4) DEFAULT '0.0000',
  `E100M` double(12,4) DEFAULT '0.0000',
  `E100A` double(12,4) DEFAULT '0.0000',
  `E101U` double(12,4) DEFAULT '0.0000',
  `E101R` double(12,4) DEFAULT '0.0000',
  `E101M` double(12,4) DEFAULT '0.0000',
  `E101A` double(12,4) DEFAULT '0.0000',
  `E102U` double(12,4) DEFAULT '0.0000',
  `E102R` double(12,4) DEFAULT '0.0000',
  `E102M` double(12,4) DEFAULT '0.0000',
  `E102A` double(12,4) DEFAULT '0.0000',
  `E103U` double(12,4) DEFAULT '0.0000',
  `E103R` double(12,4) DEFAULT '0.0000',
  `E103M` double(12,4) DEFAULT '0.0000',
  `E103A` double(12,4) DEFAULT '0.0000',
  `E104U` double(12,4) DEFAULT '0.0000',
  `E104R` double(12,4) DEFAULT '0.0000',
  `E104M` double(12,4) DEFAULT '0.0000',
  `E104A` double(12,4) DEFAULT '0.0000',
  `E105U` double(12,4) DEFAULT '0.0000',
  `E105R` double(12,4) DEFAULT '0.0000',
  `E105M` double(12,4) DEFAULT '0.0000',
  `E105A` double(12,4) DEFAULT '0.0000',
  `E106U` double(12,4) DEFAULT '0.0000',
  `E106R` double(12,4) DEFAULT '0.0000',
  `E106M` double(12,4) DEFAULT '0.0000',
  `E106A` double(12,4) DEFAULT '0.0000',
  `E107U` double(12,4) DEFAULT '0.0000',
  `E107R` double(12,4) DEFAULT '0.0000',
  `E107M` double(12,4) DEFAULT '0.0000',
  `E107A` double(12,4) DEFAULT '0.0000',
  `E108U` double(12,4) DEFAULT '0.0000',
  `E108R` double(12,4) DEFAULT '0.0000',
  `E108M` double(12,4) DEFAULT '0.0000',
  `E108A` double(12,4) DEFAULT '0.0000',
  `E109U` double(12,4) DEFAULT '0.0000',
  `E109R` double(12,4) DEFAULT '0.0000',
  `E109M` double(12,4) DEFAULT '0.0000',
  `E109A` double(12,4) DEFAULT '0.0000',
  `E110U` double(12,4) DEFAULT '0.0000',
  `E110R` double(12,4) DEFAULT '0.0000',
  `E110M` double(12,4) DEFAULT '0.0000',
  `E110A` double(12,4) DEFAULT '0.0000',
  `E111U` double(12,4) DEFAULT '0.0000',
  `E111R` double(12,4) DEFAULT '0.0000',
  `E111M` double(12,4) DEFAULT '0.0000',
  `E111A` double(12,4) DEFAULT '0.0000',
  `E112U` double(12,4) DEFAULT '0.0000',
  `E112R` double(12,4) DEFAULT '0.0000',
  `E112M` double(12,4) DEFAULT '0.0000',
  `E112A` double(12,4) DEFAULT '0.0000',
  `E113U` double(12,4) DEFAULT '0.0000',
  `E113R` double(12,4) DEFAULT '0.0000',
  `E113M` double(12,4) DEFAULT '0.0000',
  `E113A` double(12,4) DEFAULT '0.0000',
  `E114U` double(12,4) DEFAULT '0.0000',
  `E114R` double(12,4) DEFAULT '0.0000',
  `E114M` double(12,4) DEFAULT '0.0000',
  `E114A` double(12,4) DEFAULT '0.0000',
  `E115U` double(12,4) DEFAULT '0.0000',
  `E115R` double(12,4) DEFAULT '0.0000',
  `E115M` double(12,4) DEFAULT '0.0000',
  `E115A` double(12,4) DEFAULT '0.0000',
  `E116U` double(12,4) DEFAULT '0.0000',
  `E116R` double(12,4) DEFAULT '0.0000',
  `E116M` double(12,4) DEFAULT '0.0000',
  `E116A` double(12,4) DEFAULT '0.0000',
  `E117U` double(12,4) DEFAULT '0.0000',
  `E117R` double(12,4) DEFAULT '0.0000',
  `E117M` double(12,4) DEFAULT '0.0000',
  `E117A` double(12,4) DEFAULT '0.0000',
  `E118U` double(12,4) DEFAULT '0.0000',
  `E118R` double(12,4) DEFAULT '0.0000',
  `E118M` double(12,4) DEFAULT '0.0000',
  `E118A` double(12,4) DEFAULT '0.0000',
  `E119U` double(12,4) DEFAULT '0.0000',
  `E119R` double(12,4) DEFAULT '0.0000',
  `E119M` double(12,4) DEFAULT '0.0000',
  `E119A` double(12,4) DEFAULT '0.0000',
  PRIMARY KEY (`Trn`,`EmpmasId`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `paytran`
--

/*!40000 ALTER TABLE `paytran` DISABLE KEYS */;
INSERT INTO `paytran` (`Trn`,`EmpmasId`,`PayrollgrpId`,`AttStart`,`AttEnd`,`E000U`,`E000R`,`E000M`,`E000A`,`E001U`,`E001R`,`E001M`,`E001A`,`E002U`,`E002R`,`E002M`,`E002A`,`E003U`,`E003R`,`E003M`,`E003A`,`E004U`,`E004R`,`E004M`,`E004A`,`E005U`,`E005R`,`E005M`,`E005A`,`E006U`,`E006R`,`E006M`,`E006A`,`E007U`,`E007R`,`E007M`,`E007A`,`E008U`,`E008R`,`E008M`,`E008A`,`E009U`,`E009R`,`E009M`,`E009A`,`E010U`,`E010R`,`E010M`,`E010A`,`E011U`,`E011R`,`E011M`,`E011A`,`E012U`,`E012R`,`E012M`,`E012A`,`E013U`,`E013R`,`E013M`,`E013A`,`E014U`,`E014R`,`E014M`,`E014A`,`E015U`,`E015R`,`E015M`,`E015A`,`E016U`,`E016R`,`E016M`,`E016A`,`E017U`,`E017R`,`E017M`,`E017A`,`E018U`,`E018R`,`E018M`,`E018A`,`E019U`,`E019R`,`E019M`,`E019A`,`E020U`,`E020R`,`E020M`,`E020A`,`E021U`,`E021R`,`E021M`,`E021A`,`E022U`,`E022R`,`E022M`,`E022A`,`E023U`,`E023R`,`E023M`,`E023A`,`E024U`,`E024R`,`E024M`,`E024A`,`E025U`,`E025R`,`E025M`,`E025A`,`E026U`,`E026R`,`E026M`,`E026A`,`E027U`,`E027R`,`E027M`,`E027A`,`E028U`,`E028R`,`E028M`,`E028A`,`E029U`,`E029R`,`E029M`,`E029A`,`E030U`,`E030R`,`E030M`,`E030A`,`E031U`,`E031R`,`E031M`,`E031A`,`E032U`,`E032R`,`E032M`,`E032A`,`E033U`,`E033R`,`E033M`,`E033A`,`E034U`,`E034R`,`E034M`,`E034A`,`E035U`,`E035R`,`E035M`,`E035A`,`E036U`,`E036R`,`E036M`,`E036A`,`E037U`,`E037R`,`E037M`,`E037A`,`E038U`,`E038R`,`E038M`,`E038A`,`E039U`,`E039R`,`E039M`,`E039A`,`E040U`,`E040R`,`E040M`,`E040A`,`E041U`,`E041R`,`E041M`,`E041A`,`E042U`,`E042R`,`E042M`,`E042A`,`E043U`,`E043R`,`E043M`,`E043A`,`E044U`,`E044R`,`E044M`,`E044A`,`E045U`,`E045R`,`E045M`,`E045A`,`E046U`,`E046R`,`E046M`,`E046A`,`E047U`,`E047R`,`E047M`,`E047A`,`E048U`,`E048R`,`E048M`,`E048A`,`E049U`,`E049R`,`E049M`,`E049A`,`E050U`,`E050R`,`E050M`,`E050A`,`E051U`,`E051R`,`E051M`,`E051A`,`E052U`,`E052R`,`E052M`,`E052A`,`E053U`,`E053R`,`E053M`,`E053A`,`E054U`,`E054R`,`E054M`,`E054A`,`E055U`,`E055R`,`E055M`,`E055A`,`E056U`,`E056R`,`E056M`,`E056A`,`E057U`,`E057R`,`E057M`,`E057A`,`E058U`,`E058R`,`E058M`,`E058A`,`E059U`,`E059R`,`E059M`,`E059A`,`E060U`,`E060R`,`E060M`,`E060A`,`E061U`,`E061R`,`E061M`,`E061A`,`E062U`,`E062R`,`E062M`,`E062A`,`E063U`,`E063R`,`E063M`,`E063A`,`E064U`,`E064R`,`E064M`,`E064A`,`E065U`,`E065R`,`E065M`,`E065A`,`E066U`,`E066R`,`E066M`,`E066A`,`E067U`,`E067R`,`E067M`,`E067A`,`E068U`,`E068R`,`E068M`,`E068A`,`E069U`,`E069R`,`E069M`,`E069A`,`E070U`,`E070R`,`E070M`,`E070A`,`E071U`,`E071R`,`E071M`,`E071A`,`E072U`,`E072R`,`E072M`,`E072A`,`E073U`,`E073R`,`E073M`,`E073A`,`E074U`,`E074R`,`E074M`,`E074A`,`E075U`,`E075R`,`E075M`,`E075A`,`E076U`,`E076R`,`E076M`,`E076A`,`E077U`,`E077R`,`E077M`,`E077A`,`E078U`,`E078R`,`E078M`,`E078A`,`E079U`,`E079R`,`E079M`,`E079A`,`E080U`,`E080R`,`E080M`,`E080A`,`E081U`,`E081R`,`E081M`,`E081A`,`E082U`,`E082R`,`E082M`,`E082A`,`E083U`,`E083R`,`E083M`,`E083A`,`E084U`,`E084R`,`E084M`,`E084A`,`E085U`,`E085R`,`E085M`,`E085A`,`E086U`,`E086R`,`E086M`,`E086A`,`E087U`,`E087R`,`E087M`,`E087A`,`E088U`,`E088R`,`E088M`,`E088A`,`E089U`,`E089R`,`E089M`,`E089A`,`E090U`,`E090R`,`E090M`,`E090A`,`E091U`,`E091R`,`E091M`,`E091A`,`E092U`,`E092R`,`E092M`,`E092A`,`E093U`,`E093R`,`E093M`,`E093A`,`E094U`,`E094R`,`E094M`,`E094A`,`E095U`,`E095R`,`E095M`,`E095A`,`E096U`,`E096R`,`E096M`,`E096A`,`E097U`,`E097R`,`E097M`,`E097A`,`E098U`,`E098R`,`E098M`,`E098A`,`E099U`,`E099R`,`E099M`,`E099A`,`E100U`,`E100R`,`E100M`,`E100A`,`E101U`,`E101R`,`E101M`,`E101A`,`E102U`,`E102R`,`E102M`,`E102A`,`E103U`,`E103R`,`E103M`,`E103A`,`E104U`,`E104R`,`E104M`,`E104A`,`E105U`,`E105R`,`E105M`,`E105A`,`E106U`,`E106R`,`E106M`,`E106A`,`E107U`,`E107R`,`E107M`,`E107A`,`E108U`,`E108R`,`E108M`,`E108A`,`E109U`,`E109R`,`E109M`,`E109A`,`E110U`,`E110R`,`E110M`,`E110A`,`E111U`,`E111R`,`E111M`,`E111A`,`E112U`,`E112R`,`E112M`,`E112A`,`E113U`,`E113R`,`E113M`,`E113A`,`E114U`,`E114R`,`E114M`,`E114A`,`E115U`,`E115R`,`E115M`,`E115A`,`E116U`,`E116R`,`E116M`,`E116A`,`E117U`,`E117R`,`E117M`,`E117A`,`E118U`,`E118R`,`E118M`,`E118A`,`E119U`,`E119R`,`E119M`,`E119A`) VALUES 
 ('250601-00001',1,1,NULL,NULL,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000),
 ('250601-00001',2,1,NULL,NULL,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000);
/*!40000 ALTER TABLE `paytran` ENABLE KEYS */;


--
-- Definition of table `salgrade`
--

DROP TABLE IF EXISTS `salgrade`;
CREATE TABLE `salgrade` (
  `SgCode` char(10) NOT NULL,
  `SGrade` varchar(45) NOT NULL,
  `MonthlyRate` double(12,4) NOT NULL,
  `DailyRate` double(12,4) NOT NULL,
  `HourlyRate` double(12,4) NOT NULL,
  `WTax` int unsigned NOT NULL DEFAULT '0',
  `WSss` int unsigned NOT NULL DEFAULT '0',
  `WGsis` int unsigned NOT NULL DEFAULT '1',
  `WPhic` int unsigned NOT NULL DEFAULT '1',
  `WPagibig` int unsigned NOT NULL DEFAULT '1',
  `IsLock` int unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`SgCode`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `salgrade`
--

/*!40000 ALTER TABLE `salgrade` DISABLE KEYS */;
/*!40000 ALTER TABLE `salgrade` ENABLE KEYS */;


--
-- Definition of table `settings`
--

DROP TABLE IF EXISTS `settings`;
CREATE TABLE `settings` (
  `Id` int unsigned NOT NULL AUTO_INCREMENT,
  `Yeartodays` int unsigned DEFAULT '293',
  `Semiannualtodays` int unsigned DEFAULT '148',
  `Monthtodays` int unsigned DEFAULT '22',
  `SemiMonthtodays` int unsigned DEFAULT '10',
  `DaysPerWeek` int unsigned DEFAULT '5',
  `Daytohours` int unsigned DEFAULT '8',
  `NDStart` int unsigned DEFAULT '2200',
  `NDEnd` int unsigned DEFAULT '600',
  `PayrollType` char(10) DEFAULT 'Bi-Monthly',
  `TaxPeriodCode` char(3) DEFAULT 'SM',
  `AllowedMoPrd` int unsigned DEFAULT '3',
  `CoShortName` char(15) DEFAULT '',
  `CoFullName` char(80) DEFAULT '',
  `CoAddress` char(160) DEFAULT '',
  `CoContactNos` char(80) DEFAULT '',
  `RegNo` char(25) DEFAULT '',
  `TIN` char(25) DEFAULT '',
  `SSSNo` char(25) DEFAULT '',
  `PhicNo` char(25) DEFAULT '',
  `PagibigNo` char(25) DEFAULT '',
  `RevTax` char(7) NOT NULL DEFAULT '2023-01',
  `RevSSS` char(7) NOT NULL DEFAULT '2025-01',
  `RevPHIC` char(7) NOT NULL DEFAULT '2025-01',
  `RevPagibig` char(7) NOT NULL DEFAULT '2019-01',
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `settings`
--

/*!40000 ALTER TABLE `settings` DISABLE KEYS */;
INSERT INTO `settings` (`Id`,`Yeartodays`,`Semiannualtodays`,`Monthtodays`,`SemiMonthtodays`,`DaysPerWeek`,`Daytohours`,`NDStart`,`NDEnd`,`PayrollType`,`TaxPeriodCode`,`AllowedMoPrd`,`CoShortName`,`CoFullName`,`CoAddress`,`CoContactNos`,`RegNo`,`TIN`,`SSSNo`,`PhicNo`,`PagibigNo`,`RevTax`,`RevSSS`,`RevPHIC`,`RevPagibig`) VALUES 
 (1,293,148,22,10,5,8,2200,600,'Bi-Monthly','SM',3,'','','','','','','','','','2023-01','2025-01','2025-01','2024-02');
/*!40000 ALTER TABLE `settings` ENABLE KEYS */;


--
-- Definition of table `systemuser`
--

DROP TABLE IF EXISTS `systemuser`;
CREATE TABLE `systemuser` (
  `SystemId` int unsigned NOT NULL,
  `Status` varchar(2) DEFAULT 'FA',
  `DateInvited` datetime NOT NULL,
  `DateAccepted` datetime NOT NULL,
  `IsApproved` int DEFAULT '0',
  PRIMARY KEY (`SystemId`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `systemuser`
--

/*!40000 ALTER TABLE `systemuser` DISABLE KEYS */;
/*!40000 ALTER TABLE `systemuser` ENABLE KEYS */;


--
-- Definition of table `systemusermoduleaccess`
--

DROP TABLE IF EXISTS `systemusermoduleaccess`;
CREATE TABLE `systemusermoduleaccess` (
  `SystemId` int unsigned NOT NULL,
  `Menus10userId` int unsigned NOT NULL,
  PRIMARY KEY (`SystemId`,`Menus10userId`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `systemusermoduleaccess`
--

/*!40000 ALTER TABLE `systemusermoduleaccess` DISABLE KEYS */;
/*!40000 ALTER TABLE `systemusermoduleaccess` ENABLE KEYS */;


--
-- Definition of table `systemuserotheraccess`
--

DROP TABLE IF EXISTS `systemuserotheraccess`;
CREATE TABLE `systemuserotheraccess` (
  `SystemId` int unsigned NOT NULL,
  `OtherAccessId` int unsigned NOT NULL,
  PRIMARY KEY (`SystemId`,`OtherAccessId`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `systemuserotheraccess`
--

/*!40000 ALTER TABLE `systemuserotheraccess` DISABLE KEYS */;
/*!40000 ALTER TABLE `systemuserotheraccess` ENABLE KEYS */;


--
-- Definition of table `tbltran`
--

DROP TABLE IF EXISTS `tbltran`;
CREATE TABLE `tbltran` (
  `TRN` varchar(12) NOT NULL DEFAULT ' ',
  `EmpmasId` int NOT NULL DEFAULT '0',
  `EmpNumber` char(10) DEFAULT NULL,
  `acctNumber` char(5) NOT NULL,
  `Qty` double(10,4) NOT NULL DEFAULT '0.0000',
  `Rate` double(10,4) NOT NULL DEFAULT '0.0000',
  `RateTypeId` int NOT NULL DEFAULT '0',
  `amount` double(10,4) NOT NULL,
  `dTimeStamp` datetime DEFAULT NULL,
  `postedby` int DEFAULT '0',
  `Source` char(5) DEFAULT '-',
  `Status` char(1) DEFAULT '-',
  `RefId` int DEFAULT '0',
  PRIMARY KEY (`TRN`,`acctNumber`,`EmpmasId`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbltran`
--

/*!40000 ALTER TABLE `tbltran` DISABLE KEYS */;
INSERT INTO `tbltran` (`TRN`,`EmpmasId`,`EmpNumber`,`acctNumber`,`Qty`,`Rate`,`RateTypeId`,`amount`,`dTimeStamp`,`postedby`,`Source`,`Status`,`RefId`) VALUES 
 ('250503-00002',2,'00008','D001',1.0000,237.4485,0,237.4485,'2025-11-11 08:54:34',1,'Tax','P',0),
 ('250503-00002',1,'00003','D002',1.0000,405.0000,0,405.0000,'2025-11-11 08:54:34',1,'SSS','P',0),
 ('250503-00002',2,'00008','D002',1.0000,540.0000,0,540.0000,'2025-11-11 08:54:34',1,'SSS','P',0),
 ('250503-00002',1,'00003','D003',1.0000,200.0000,0,200.0000,'2025-11-11 08:54:34',1,'PHIC','P',0),
 ('250503-00002',2,'00008','D003',1.0000,480.0000,0,480.0000,'2025-11-11 08:54:34',1,'PHIC','P',0),
 ('250503-00002',1,'00003','D004',1.0000,200.0000,0,200.0000,'2025-11-11 08:54:34',1,'Pibig','P',0),
 ('250503-00002',2,'00008','D004',1.0000,200.0000,0,200.0000,'2025-11-11 08:54:34',1,'Pibig','P',0),
 ('250503-00002',1,'00003','D016',1.0000,50.0000,0,50.0000,'2025-11-11 08:54:34',1,'MDed','P',8),
 ('250503-00002',2,'00008','D016',1.0000,50.0000,0,50.0000,'2025-11-11 08:54:34',1,'MDed','P',8),
 ('250503-00002',1,'00003','D021',1.0000,500.0000,0,500.0000,'2025-11-11 08:54:34',1,'MDed','P',7),
 ('250503-00002',2,'00008','D021',1.0000,500.0000,0,500.0000,'2025-11-11 08:54:34',1,'MDed','P',7),
 ('250503-00002',1,'00003','E001',88.0000,100.0000,1,8800.0000,'2025-11-11 08:54:34',1,'-','P',0),
 ('250503-00002',2,'00008','E001',15.0000,800.0000,2,12000.0000,'2025-11-11 08:54:34',1,'-','P',0),
 ('250503-00002',1,'00003','E057',11.0000,200.0000,0,2200.0000,'2025-11-11 08:54:34',1,'FE','P',0),
 ('250503-00002',1,'00003','E073',11.0000,250.0000,0,2750.0000,'2025-11-11 08:54:34',1,'FE','P',0);
/*!40000 ALTER TABLE `tbltran` ENABLE KEYS */;


--
-- Definition of table `tmpmanhr`
--

DROP TABLE IF EXISTS `tmpmanhr`;
CREATE TABLE `tmpmanhr` (
  `Trn` varchar(12) NOT NULL DEFAULT ' ',
  `EmpmasId` int NOT NULL DEFAULT '0',
  `EmpNumber` char(10) NOT NULL,
  `AcctNumber` char(5) NOT NULL DEFAULT '',
  `Date` date DEFAULT NULL,
  `DayTypeId` int NOT NULL DEFAULT '0',
  `Qty` double(10,4) NOT NULL DEFAULT '0.0000',
  `Rate` double(10,4) NOT NULL DEFAULT '0.0000',
  `RateTypeId` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`Trn`,`EmpmasId`,`EmpNumber`,`AcctNumber`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tmpmanhr`
--

/*!40000 ALTER TABLE `tmpmanhr` DISABLE KEYS */;
/*!40000 ALTER TABLE `tmpmanhr` ENABLE KEYS */;


--
-- Definition of table `tmppaymainvisacct`
--

DROP TABLE IF EXISTS `tmppaymainvisacct`;
CREATE TABLE `tmppaymainvisacct` (
  `Trn` char(12) NOT NULL,
  `AcctNumber` char(10) NOT NULL,
  PRIMARY KEY (`Trn`,`AcctNumber`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tmppaymainvisacct`
--

/*!40000 ALTER TABLE `tmppaymainvisacct` DISABLE KEYS */;
INSERT INTO `tmppaymainvisacct` (`Trn`,`AcctNumber`) VALUES 
 ('240101-00002','E001'),
 ('240101-00002','E003'),
 ('240101-00002','E005'),
 ('240101-00002','E007'),
 ('240101-00002','E009'),
 ('240101-00002','E011'),
 ('240101-00002','E013'),
 ('240101-00002','E015'),
 ('240101-00002','E017'),
 ('240101-00002','E019'),
 ('240101-00002','E021'),
 ('240101-00002','E023'),
 ('240101-00002','E025'),
 ('240101-00002','E027'),
 ('240101-00002','E029'),
 ('240101-00002','E031'),
 ('240101-00002','E033'),
 ('250503-00002','E001'),
 ('250503-00002','E003'),
 ('250503-00002','E057'),
 ('250503-00002','E073');
/*!40000 ALTER TABLE `tmppaymainvisacct` ENABLE KEYS */;


--
-- Definition of table `tmptbltran`
--

DROP TABLE IF EXISTS `tmptbltran`;
CREATE TABLE `tmptbltran` (
  `TRN` varchar(12) NOT NULL DEFAULT ' ',
  `EmpmasId` int NOT NULL DEFAULT '0',
  `empNumber` varchar(10) DEFAULT ' ',
  `acctNumber` char(5) NOT NULL,
  `Qty` double(10,4) NOT NULL DEFAULT '1.0000',
  `Rate` double(10,4) NOT NULL DEFAULT '0.0000',
  `RateTypeId` int NOT NULL DEFAULT '1',
  `amount` double(10,4) NOT NULL DEFAULT '0.0000',
  `dTimeStamp` datetime DEFAULT NULL,
  `postedby` int DEFAULT '0',
  `Source` char(5) NOT NULL DEFAULT '-',
  `Status` char(1) DEFAULT '-',
  `RefId` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`TRN`,`acctNumber`,`EmpmasId`,`Source`,`RefId`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tmptbltran`
--

/*!40000 ALTER TABLE `tmptbltran` DISABLE KEYS */;
INSERT INTO `tmptbltran` (`TRN`,`EmpmasId`,`empNumber`,`acctNumber`,`Qty`,`Rate`,`RateTypeId`,`amount`,`dTimeStamp`,`postedby`,`Source`,`Status`,`RefId`) VALUES 
 ('250503-00002',1,'00003','D001',1.0000,0.0000,0,0.0000,'2025-11-11 08:54:34',1,'Tax','P',0),
 ('250503-00002',2,'00008','D001',1.0000,237.4485,0,237.4485,'2025-11-11 08:54:34',1,'Tax','P',0),
 ('250503-00002',1,'00003','D002',1.0000,405.0000,0,405.0000,'2025-11-11 08:54:34',1,'SSS','P',0),
 ('250503-00002',2,'00008','D002',1.0000,540.0000,0,540.0000,'2025-11-11 08:54:34',1,'SSS','P',0),
 ('250503-00002',1,'00003','D003',1.0000,200.0000,0,200.0000,'2025-11-11 08:54:34',1,'PHIC','P',0),
 ('250503-00002',2,'00008','D003',1.0000,480.0000,0,480.0000,'2025-11-11 08:54:34',1,'PHIC','P',0),
 ('250503-00002',1,'00003','D004',1.0000,200.0000,0,200.0000,'2025-11-11 08:54:34',1,'Pibig','P',0),
 ('250503-00002',2,'00008','D004',1.0000,200.0000,0,200.0000,'2025-11-11 08:54:34',1,'Pibig','P',0),
 ('250503-00002',1,'00003','D016',1.0000,50.0000,0,50.0000,'2025-11-11 08:54:34',1,'MDed','P',8),
 ('250503-00002',2,'00008','D016',1.0000,50.0000,0,50.0000,'2025-11-11 08:54:34',1,'MDed','P',8),
 ('250503-00002',1,'00003','D021',1.0000,500.0000,0,500.0000,'2025-11-11 08:54:34',1,'MDed','P',7),
 ('250503-00002',2,'00008','D021',1.0000,500.0000,0,500.0000,'2025-11-11 08:54:34',1,'MDed','P',7),
 ('250503-00002',1,'00003','E001',88.0000,100.0000,1,8800.0000,'2025-11-11 08:54:34',1,'-','P',0),
 ('250503-00002',2,'00008','E001',15.0000,800.0000,2,12000.0000,'2025-11-11 08:54:34',1,'-','P',0),
 ('250503-00002',1,'00003','E003',0.0000,125.0000,1,0.0000,'2025-11-11 08:54:34',1,'-','P',0),
 ('250503-00002',2,'00008','E003',0.0000,125.0000,1,0.0000,'2025-11-11 08:54:34',1,'-','P',0),
 ('250503-00002',1,'00003','E057',11.0000,200.0000,0,2200.0000,'2025-11-11 08:54:34',1,'FE','P',0),
 ('250503-00002',2,'00008','E057',0.0000,0.0000,0,0.0000,'2025-11-11 08:54:34',1,'FE','P',0),
 ('250503-00002',1,'00003','E073',11.0000,250.0000,0,2750.0000,'2025-11-11 08:54:34',1,'FE','P',0),
 ('250503-00002',1,'00003','E073',1.0000,5500.0000,0,5500.0000,'2025-11-11 08:54:34',1,'FEG','P',0),
 ('250503-00002',2,'00008','E073',0.0000,0.0000,0,0.0000,'2025-11-11 08:54:34',1,'FE','P',0),
 ('250503-00002',2,'00008','E073',0.0000,0.0000,0,0.0000,'2025-11-11 08:54:34',1,'FEG','P',0);
/*!40000 ALTER TABLE `tmptbltran` ENABLE KEYS */;


--
-- Definition of table `tmptbltrancoalist`
--

DROP TABLE IF EXISTS `tmptbltrancoalist`;
CREATE TABLE `tmptbltrancoalist` (
  `trn` char(12) NOT NULL,
  `AcctNumber` char(5) NOT NULL,
  PRIMARY KEY (`trn`,`AcctNumber`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tmptbltrancoalist`
--

/*!40000 ALTER TABLE `tmptbltrancoalist` DISABLE KEYS */;
INSERT INTO `tmptbltrancoalist` (`trn`,`AcctNumber`) VALUES 
 ('250502-00001','E001'),
 ('250502-00001','E003'),
 ('250502-00001','E005'),
 ('250502-00002','E001'),
 ('250502-00002','E003'),
 ('250601-00001','E001'),
 ('250601-00001','E003'),
 ('250601-00001','E005'),
 ('250601-00002','E001'),
 ('250601-00002','E003'),
 ('250601-00003','E001'),
 ('250601-00003','E003'),
 ('250702-00002','E057');
/*!40000 ALTER TABLE `tmptbltrancoalist` ENABLE KEYS */;


--
-- Definition of table `tmptbltranemplist`
--

DROP TABLE IF EXISTS `tmptbltranemplist`;
CREATE TABLE `tmptbltranemplist` (
  `trn` char(12) NOT NULL,
  `empmasId` int unsigned NOT NULL,
  `Emprate` double(12,4) NOT NULL,
  `PayrateId` int unsigned NOT NULL,
  `PayrollgrpId` int DEFAULT NULL,
  PRIMARY KEY (`trn`,`empmasId`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tmptbltranemplist`
--

/*!40000 ALTER TABLE `tmptbltranemplist` DISABLE KEYS */;
INSERT INTO `tmptbltranemplist` (`trn`,`empmasId`,`Emprate`,`PayrateId`,`PayrollgrpId`) VALUES 
 ('240101-00002',1,800.0000,2,2),
 ('240101-00002',2,800.0000,2,2),
 ('240101-00002',4,770.0000,2,1),
 ('240101-00002',5,800.0000,2,2),
 ('250503-00002',1,100.0000,1,2),
 ('250503-00002',2,800.0000,2,2);
/*!40000 ALTER TABLE `tmptbltranemplist` ENABLE KEYS */;


--
-- Definition of table `userpayinprocess`
--

DROP TABLE IF EXISTS `userpayinprocess`;
CREATE TABLE `userpayinprocess` (
  `UserId` int unsigned NOT NULL AUTO_INCREMENT,
  `Trn` char(12) DEFAULT NULL,
  `PayrollgrpId` int unsigned DEFAULT NULL,
  `AttStart` datetime DEFAULT NULL,
  `AttEnd` datetime DEFAULT NULL,
  `Yr` int DEFAULT NULL,
  `Month` char(2) DEFAULT NULL,
  `Period` char(2) DEFAULT NULL,
  PRIMARY KEY (`UserId`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `userpayinprocess`
--

/*!40000 ALTER TABLE `userpayinprocess` DISABLE KEYS */;
INSERT INTO `userpayinprocess` (`UserId`,`Trn`,`PayrollgrpId`,`AttStart`,`AttEnd`,`Yr`,`Month`,`Period`) VALUES 
 (1,'250601-00002',2,'2025-06-01 00:00:00','2025-06-15 00:00:00',2025,'06','02');
/*!40000 ALTER TABLE `userpayinprocess` ENABLE KEYS */;




/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
