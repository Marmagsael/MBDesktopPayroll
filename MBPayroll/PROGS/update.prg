**---  Route table ------------------------------------------------------------------------**
msql = " ALTER TABLE "+xpis+".`coinfo` ADD COLUMN `EmpCnt` INTEGER UNSIGNED DEFAULT 250;"
SQLEXEC(nconn,msql) 

*--- Create pay settings ----------------------------------------------------
msql = " CREATE TABLE  " + xpay + ".settings ( " + ; 
		 "  Id 					int unsigned NOT NULL AUTO_INCREMENT, " + ; 
		 "  Yeartodays 			int unsigned 		DEFAULT '293', " + ; 
		 "  Semiannualtodays 	int unsigned 		DEFAULT '148', " + ; 
		 "  Monthtodays 		int unsigned 		DEFAULT '22', " + ; 
		 "  SemiMonthtodays 	int unsigned 		DEFAULT '10', " + ; 
		 "  DaysPerWeek 		int unsigned 		DEFAULT '5', " + ; 
		 "  Daytohours 			int unsigned 		DEFAULT '8', " + ; 
		 "  NDStart 			int unsigned 		DEFAULT '2200', " + ; 
		 "  NDEnd 				int unsigned 		DEFAULT '600', " + ; 
		 "  PayrollType 		char(10) 			DEFAULT 'Bi-Monthly', " + ; 
		 "  TaxPeriodCode 		char(3) 			DEFAULT 'SM', " + ; 
		 "  AllowedMoPrd 		int unsigned 		DEFAULT '3', " + ; 
		 "  CoShortName 		char(15) 			DEFAULT '', " + ; 
		 "  CoFullName 			char(80) 			DEFAULT '', " + ; 
		 "  CoAddress 			char(160) 			DEFAULT '', " + ; 
		 "  CoContactNos 		char(80) 			DEFAULT '', " + ; 
		 "  RegNo 				char(25) 			DEFAULT '', " + ; 
		 "  TIN 				char(25) 			DEFAULT '', " + ; 
		 "  SSSNo 				char(25) 			DEFAULT '', " + ; 
		 "  PhicNo 				char(25) 			DEFAULT '', " + ; 
		 "  PagibigNo 			char(25) 			DEFAULT '', " + ; 
		 "  RevTax 				char(7) NOT NULL 	DEFAULT '2023-01', " + ; 
		 "  RevSSS 				char(7) NOT NULL 	DEFAULT '2025-01', " + ; 
		 "  RevPHIC 			char(7) NOT NULL 	DEFAULT '2025-01', " + ; 
		 "  RevPagibig 			char(7) NOT NULL 	DEFAULT '2019-01', " + ; 
		 "  PRIMARY KEY (Id) ) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=latin1; "
		 
SQLEXEC(nconn,msql) 
SQLEXEC(nconn,'show errors','InsertError')

msql = "select * from " + xpay + ".settings limit 1"
SQLEXEC(nconn,msql,'xsettings')
IF RECCOUNT('xsettings') < 1 
	msql = " insert into "+xpay+".Settings (Daytohours) values (8); " 
	SQLEXEC(nconn, msql)  
ENDIF 



		 


RETURN
	
msql = "CREATE DATABASE " + xtrucking  
SQLEXEC(nconn,msql) 

msql = " CREATE TABLE  " + xtrucking + ".`vehicle` ( " + ; 
		  " `plateno` 		CHAR(10) NOT NULL, " + ; 
		  " `mvfileno` 		CHAR(20), " + ; 
		  " `engineno` 		CHAR(20), " + ; 
		  " `chasisno` 		CHAR(20), " + ; 
		  " `denomination` 	CHAR(20), " + ; 
		  " `pistondisp` 	CHAR(20), " + ; 
		  " `cylinder` 		CHAR(20), " + ; 
		  " `fuel` 			CHAR(10), " + ; 
		  " `make` 			CHAR(40), " + ; 
		  " `series` 		CHAR(40), " + ; 
		  " `bodyType` 		VARCHAR(45), " + ; 
		  " `bodyno` 		CHAR(20), " + ; 
		  " `yearmodel` 	CHAR(4), " + ; 
		  " `grosswt` 		CHAR(20), " + ; 
		  " `netwt` 		CHAR(20), " + ; 
		  " `shippingwt` 	CHAR(20), " + ; 
		  " `netcapcity` 	CHAR(20), " + ; 
		  " `driver` 		CHAR(5), " + ; 
		  " `crno` 			CHAR(15), " + ; 
		  " `crdate` 		DATE DEFAULT '0000-00-00', " + ; 
		  " `orno` 			CHAR(15) DEFAULT ' ', " + ; 
		  " `ordate` 		DATE DEFAULT '0000-00-00', " + ; 
		  " `status` 		char(1) default 'A' , " + ; 
		  " PRIMARY KEY (`plateno`)	) ENGINE = InnoDB;"
SQLEXEC(nconn,msql)  

**---  Route table ------------------------------------------------------------------------**
msql = " CREATE TABLE "+xtrucking+".`route` ( " + ; 
	  " `idroute` 		INTEGER UNSIGNED NOT NULL AUTO_INCREMENT, " + ; 
	  " `origin` 		VARCHAR(60), " + ; 
	  " `destination` 	VARCHAR(60), " + ; 
	  " `status` 		char(1) default 'A' , " + ; 
	  " PRIMARY KEY (`idroute`)) ENGINE = InnoDB;"
SQLEXEC(nconn,msql) 

*--- Trip table ----------------------------------------------------------------------------
msql = " CREATE TABLE "+xtrucking+".`trip` ( " + ; 
		 " `tripcode` 	CHAR(20) DEFAULT ' ', " + ; 
		 " `idroute` 	INTEGER UNSIGNED DEFAULT 0, " + ; 
		 " `etd` 		DATETIME DEFAULT '0000-00-00 00:00:00', " + ; 
		 " `eta` 		DATETIME DEFAULT '0000-00-00 00:00:00', " + ; 
		 " `etr` 		DATETIME DEFAULT '0000-00-00 00:00:00', " + ; 
		 " `created` 	DATETIME DEFAULT '0000-00-00 00:00:00', " + ; 
		 " `createdby` 	CHAR(25) DEFAULT ' ', " + ; 
		 " `status` 	CHAR(10) DEFAULT 'In-Transit', " + ; 
		 " PRIMARY KEY (`tripcode`)) ENGINE = InnoDB; " 
SQLEXEC(nconn,msql) 
msql = " CREATE TABLE "+xtrucking+".`tripRem` ( " + ; 
		 " `tripcode` 	CHAR(20) DEFAULT ' ', " + ; 
		 " `Remarks` 	VARCHAR(100) DEFAULT '', " + ; 
		 " PRIMARY KEY (`tripcode`)) ENGINE = InnoDB; " 
SQLEXEC(nconn,msql) 

*--- Trucking Account ----------------------------------------
msql = 	" CREATE TABLE "+xtrucking+".`truckingAcct` (`acctNumber` CHAR(5) NOT NULL, " + ; 
		"   PRIMARY KEY (`acctNumber`)) ENGINE = InnoDB; " 
SQLEXEC(nconn,msql) 		
		
*--- Trip Budget Allocation ---------------------------------------------------------------
msql = " CREATE TABLE " + xtrucking + ".`trip_budgetAllocation` ( " + ; 
		  " `idbudgetAllocation` INTEGER UNSIGNED NOT NULL AUTO_INCREMENT, " + ; 
		  " `tripcode` CHAR(20) NOT NULL, " + ; 
		  " `acctNumber` CHAR(5) NOT NULL, " + ; 
		  " `amount` DOUBLE(18,4) NOT NULL, " + ; 
		  " PRIMARY KEY (`idbudgetAllocation`)) ENGINE = InnoDB; " 
SQLEXEC(nconn,msql) 	

*--- Trip Actual Expenses ----------------------------------------------------------------------
msql = " CREATE TABLE " + xtrucking + ".`trip_ActualExpenses` ( " + ; 
	   " `idtrip_ActualExpenses` INTEGER UNSIGNED NOT NULL AUTO_INCREMENT, " + ; 
	   " `tripcode` CHAR(20) DEFAULT ' ', " + ; 
	   " `acctNumber` CHAR(5) DEFAULT ' ', " + ; 
	   " `price` DOUBLE(18,4) DEFAULT 0, " + ; 
	   " `uom` CHAR(10) DEFAULT ' ', " + ; 
	   " `qty` DOUBLE(12,4) DEFAULT 0, " + ; 
	   " PRIMARY KEY (`idtrip_ActualExpenses`)) ENGINE = InnoDB; " 
SQLEXEC(nconn,msql) 	

*--- Trucker Masterfile -----------------------------------------------------------------------
msql = 	" CREATE TABLE "+xtrucking+".`trucker` ( " + ; 
	  	" `empnumber` CHAR(5) NOT NULL, " + ; 
	  	" `idRole` INTEGER UNSIGNED DEFAULT 0, " + ; 
	  	" PRIMARY KEY (`empnumber`)	)	ENGINE = InnoDB; " 
SQLEXEC(nconn,msql) 	

*--- Trucker Role -----------------------------------------------------------------------
msql = 	" CREATE TABLE `trucking`.`TruckerRole` ( " + ;
		  " `idTruckerRole` INTEGER UNSIGNED NOT NULL AUTO_INCREMENT, " + ;
		  " `Role` VARCHAR(45) NOT NULL, " + ;
		  " PRIMARY KEY (`idTruckerRole`))ENGINE = InnoDB " 
SQLEXEC(nconn,msql) 	

*--- Trip Personnel --------------------------------------------------------------------
msql = 	" CREATE TABLE " + xtrucking + ".`trip_personnel` ( " + ; 
		" `tripcode` CHAR(20) NOT NULL, " + ; 
		"   `empnumber` CHAR(5) DEFAULT ' ', " + ; 
		"   `idrole` INTEGER UNSIGNED DEFAULT 0, " + ; 
		"   PRIMARY KEY (`tripcode`, `empnumber`)) ENGINE = InnoDB; "
SQLEXEC(nconn,msql)

*--- Trucker Assignment ---------------------------------------------------------------
msql = " CREATE TABLE " + xtrucking + ".`trucker_assignment` ( " + ; 
		 " `empnumber` CHAR(5) NOT NULL, " + ; 
		 " `plateno` CHAR(10) NOT NULL DEFAULT ' ', " + ; 
		 " `idrole` INTEGER UNSIGNED NOT NULL DEFAULT 0, " + ; 
		 " PRIMARY KEY (`empnumber`, `plateno`)) ENGINE = InnoDB; "
SQLEXEC(nconn,msql)

*--- Trip Deduction ------------------------------------------------------------------
msql =	" CREATE TABLE " + xtrucking + ".`trip_emp_ded` ( " + ; 
		"   `tripcode` CHAR(20) NOT NULL, " + ; 
		"   `empnumber` CHAR(5) DEFAULT ' ', " + ; 
		"   `acctNumber` CHAR(5) DEFAULT ' ', " + ; 
		"   `amount` DOUBLE(18,4) DEFAULT 0, " + ; 
		"   PRIMARY KEY (`tripcode`, `empnumber`, `acctNumber`)	)ENGINE = InnoDB; " 
SQLEXEC(nconn,msql)

*--- Trip Payment --------------------------------------------------------------------
msql = " CREATE TABLE " + xtrucking + ".`trip_payRates` ( " + ; 
		 " `idtrip_payRates` 	INTEGER UNSIGNED NOT NULL AUTO_INCREMENT, " + ; 
		 " `tripcode` 			CHAR(20) NOT NULL, " + ; 
		 "  `empnumber` 		CHAR(5) 		DEFAULT ' ', " + ; 
		 "  `acctNumber` 		CHAR(5) 		DEFAULT ' ', " + ; 
		 "  `rates` 			DOUBLE(18,4) 	DEFAULT 0, " + ; 
		 "  `qty` 				DOUBLE(18,4) 	DEFAULT 0, " + ; 
		 "  PRIMARY KEY (`idtrip_payRates`)) ENGINE = InnoDB " 
SQLEXEC(nconn,msql)
		  
		
*--- TRucking mark in payroll group -------------------------------------------------------
msql = "ALTER TABLE "+xpis+".`client` ADD COLUMN `isTrucking` INTEGER UNSIGNED DEFAULT 0 AFTER `sgcode`" 	  	
SQLEXEC(nconn,msql)

*--- Lump mark in payroll group -------------------------------------------------------
msql = "ALTER TABLE "+xpis+".`client` ADD COLUMN `isLumpsum` INTEGER UNSIGNED DEFAULT 0 " 	  	
SQLEXEC(nconn,msql)

*--- Trucking Group ----------------------------------------------------------------------------------
msql = " CREATE TABLE " + xtrucking + ".`paygrp` ( " + ; 
		 " `clnumber` 		CHAR(5) 		NOT NULL DEFAULT ' ', " + ; 
		 " `empnumber` 		CHAR(5) 		NOT NULL DEFAULT ' ', " + ; 
		 " `rate` 			DOUBLE(18,2) 	NOT NULL DEFAULT 0, " + ; 
		 "  PRIMARY KEY (`clnumber`, `empnumber`)) ENGINE = InnoDB "
SQLEXEC(nconn,msql)		

*-------------------------------------
msql = "ALTER TABLE "+xpay+".`tmploans` ADD COLUMN `trn` CHAR(12) DEFAULT ' ' " 
SQLEXEC(nconn,msql)		

msql =  " ALTER TABLE "+xpay+".`loansref` ADD COLUMN `loanAmt` DOUBLE(18,4) NOT NULL DEFAULT 0, " + ; 
		" ADD COLUMN `cvno` INTEGER UNSIGNED NOT NULL DEFAULT 0 AFTER `loanAmt`, ROW_FORMAT = DYNAMIC;"
SQLEXEC(nconn,msql)		

*--- loan vs temploans -----------------------------------------------------------------------------------
*!*	msql = "select * from loans where 0=1" 
*!*	SQLEXEC(nconn,msql,'loans')


*!*	msql = "select * from tmploans where 0=1" 
*!*	SQLEXEC(nconn,msql,'loans')

*!*	
		
*---- Create Schema of Lumpsum pay ---------------------------------------
mlumpsum = ALLTRIM(NVL(fileloc.schemalumpsum,''))
IF !EMPTY(mlumpsum)
	SQLEXEC(nconn,'create database if not exists ' + mlumpsum  )
	SQLEXEC(nconn,'show errors','serror')	
ENDIF 

msql =  " CREATE TABLE  " + xlumpsum + ".`ls_acct` (  `acctNumber` char(5) NOT NULL,  " + ; 
		" PRIMARY KEY (`acctNumber`)) ENGINE=InnoDB DEFAULT CHARSET=latin1; " 
SQLEXEC(nconn,msql)		

*--- Lumpsum personnel ------------------------------------------------------
msql = 	" CREATE TABLE  "+xlumpsum+".`lspersonnel` " + ; 
		" (`empnumber` char(5) NOT NULL ,  " + ; 
		" PRIMARY KEY (`empnumber`)) ENGINE=InnoDB DEFAULT CHARSET=latin1; " 
SQLEXEC(nconn,msql)		

*--- Payroll Group -----------------------------------------------------------
msql =  " CREATE TABLE  " + xlumpsum + ".`paygrp` (  `clnumber` char(5) NOT NULL DEFAULT '',  " + ; 
		" `empnumber` char(5) NOT NULL DEFAULT '',  `rate` double(18,2) NOT NULL DEFAULT '0.00',  " + ; 
		" PRIMARY KEY (`clnumber`,`empnumber`)) ENGINE=InnoDB DEFAULT CHARSET=latin1; " 
SQLEXEC(nconn,msql)		


*--- UOM table ---------------------------------------------------------------
msql = " CREATE TABLE " + xpay + ".`uom` (`single` CHAR(10) NOT NULL, " + ; 
  		" `multi` CHAR(10) NOT NULL,PRIMARY KEY (`single`))ENGINE = InnoDB; " 
SQLEXEC(nconn,msql)		

msql =  "insert into " + xpay + ".uom values ('hr','hrs'), ('day','days'),  ('pc','pcs'),  ('pck','pcks'), " + ; 
		" ('lot', 'lots'),  ('trip','trips')" 		
SQLEXEC(nconn,msql)		

*--- Lumpsum Employee Rate -------------------------------------
msql = " CREATE TABLE " + xlumpsum + ".`empRate` ( " + ; 
		 " `empnumber` 	CHAR(5) NOT NULL DEFAULT ' ', " + ; 
		 " `acctNumber` CHAR(5) NOT NULL DEFAULT ' ', " + ; 
		 " `amount` 	DOUBLE(12,2) NOT NULL DEFAULT 0, " + ; 
		 " `uom` 		CHAR(10) NOT NULL, " + ; 
		 " PRIMARY KEY (`empnumber`, `acctNumber`)) ENGINE = InnoDB; " 
SQLEXEC(nconn,msql)		
	
*--- Schema AMS ----------------------------------------------------
msql =  " ALTER TABLE " + xpis + ".`coinfo` " + ; 
		" ADD COLUMN `schemapis` VARCHAR(45), ENGINE = InnoDB;	" 
SQLEXEC(nconn,msql)

msql =  " ALTER TABLE " + xpis + ".`coinfo` " + ; 
		" ADD COLUMN `schemapay` VARCHAR(45), ENGINE = InnoDB;	" 
SQLEXEC(nconn,msql)

msql =  " ALTER TABLE " + xpis + ".`coinfo` " + ; 
		" ADD COLUMN `schemaams` VARCHAR(45), ENGINE = InnoDB;	" 
SQLEXEC(nconn,msql)
		
msql =  " ALTER TABLE " + xpis + ".`coinfo` " + ; 
		" ADD COLUMN `schemalumpsum` VARCHAR(45), ENGINE = InnoDB;	" 
SQLEXEC(nconn,msql)

msql =  " ALTER TABLE " + xpis + ".`coinfo` " + ; 
		" ADD COLUMN `schematruc` VARCHAR(45), ENGINE = InnoDB;	" 
SQLEXEC(nconn,msql)

msql =  " ALTER TABLE " + xpis + ".`coinfo` " + ; 
		" ADD COLUMN `schemaipay` VARCHAR(45), ENGINE = InnoDB;	" 
SQLEXEC(nconn,msql)


*--- Payroll Source of tbltran ---------------------------------
msql = "ALTER TABLE " + xpay + ".`tbltran` ADD COLUMN `source` CHAR(5) DEFAULT 'main', ENGINE = InnoDB;" 
SQLEXEC(nconn,msql)


*--- lumpsum tbltran ------------------------------------------
msql = " CREATE TABLE " + xlumpsum + ".`tbltran` ( " + ; 
		 "  `trn` CHAR(12) NOT NULL, " + ; 
		 "  `empnumber` CHAR(5) NOT NULL DEFAULT ' ', " + ; 
		 "  `acctNumber` CHAR(5) NOT NULL DEFAULT ' ', " + ; 
		 "  `labor` DOUBLE(12,2) DEFAULT 0, " + ; 
		 "  `rate` DOUBLE(12,2) DEFAULT 0, " + ; 
		 "  `uom` CHAR(10) DEFAULT ' ', " + ; 
		 "  `amount` DOUBLE(12,4) DEFAULT 0, " + ; 
		 "  PRIMARY KEY(`trn`, `empnumber`, `acctNumber`)) ENGINE = InnoDB; "
SQLEXEC(nconn,msql)	
SQLEXEC(nconn,'show errors','eerror')	


msql = " CREATE TABLE " + xlumpsum + ".`tmptbltran` ( " + ; 
		 "  `trn` CHAR(12) NOT NULL, " + ; 
		 "  `empnumber` CHAR(5) NOT NULL DEFAULT ' ', " + ; 
		 "  `acctNumber` CHAR(5) NOT NULL DEFAULT ' ', " + ; 
		 "  `labor` DOUBLE(12,2) DEFAULT 0, " + ; 
		 "  `rate` DOUBLE(12,2) DEFAULT 0, " + ; 
		 "  `uom` CHAR(10) DEFAULT ' ', " + ; 
		 "  `amount` DOUBLE(12,4) DEFAULT 0, " + ; 
		 "  PRIMARY KEY(`trn`, `empnumber`, `acctNumber`)) ENGINE = InnoDB; "
SQLEXEC(nconn,msql)	


*--- Increase Lenght to Loans fields ----------------------
msql =  " ALTER TABLE " + xpay + ".`loans` MODIFY COLUMN `ENCODEDT` VARCHAR(20) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL, " + ; 
		" MODIFY COLUMN `CHANGEDT` VARCHAR(20) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL " + ; 
		" , ENGINE = InnoDB; " 
SQLEXEC(nconn,msql)	

*--- Increase Lenght to tmpLoans fields ----------------------
msql =  " ALTER TABLE " + xpay + ".`tmploans` MODIFY COLUMN `ENCODEDT` VARCHAR(20) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL, " + ; 
		" MODIFY COLUMN `CHANGEDT` VARCHAR(20) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL " + ; 
		" , ENGINE = InnoDB; " 
SQLEXEC(nconn,msql)	

**--- UOM to tbltrandtl ----------------------------------------
msql =  " ALTER TABLE " + xpay + ".`tbltrandtl` ADD COLUMN `UOM` CHAR(10) DEFAULT 'hr' AFTER `nVal`, ENGINE = InnoDB;" 
SQLEXEC(nconn,msql)	
msql =  " ALTER TABLE " + xpay + ".`tmptbltrandtl` ADD COLUMN `UOM` CHAR(10) DEFAULT 'hr' AFTER `nVal`, ENGINE = InnoDB;" 
SQLEXEC(nconn,msql)	


*--- 
msql =  " ALTER TABLE " + xpay + ".`tblotherearnings` ADD COLUMN `effective` " + ; 
		" DATE DEFAULT '0000-00-00' AFTER `CONTROL_NO`, " + ; 
		" ADD COLUMN `contproc` INTEGER UNSIGNED DEFAULT 0 AFTER `effective` , ENGINE = InnoDB;" 
SQLEXEC(nconn,msql)	

msql =  " ALTER TABLE " + xpay + ".`paymainhdr` ADD COLUMN `attStart` DATE NOT NULL DEFAULT '0000-00-00' , " + ;
		"  ADD COLUMN `attEnd` DATE NOT NULL DEFAULT '0000-00-00' , ENGINE = InnoDB; " 
SQLEXEC(nconn,msql)	

*--- Audit Trail --------------------------------------------------
msql = "CREATE TABLE " + xpay + ".`audit_trail` ( " + ; 
	  " `idaudit_trail` INTEGER UNSIGNED NOT NULL AUTO_INCREMENT, " + ; 
	  " `tdate` DATETIME NOT NULL, " + ; 
	  " `source` CHAR(5) NOT NULL, " + ; 
	  " `action` CHAR(45) NOT NULL, " + ; 
	  " `userName` CHAR(25) NOT NULL, " + ; 
	  " PRIMARY KEY (`idaudit_trail`))ENGINE = InnoDB; "
SQLEXEC(nconn,msql)	

*--- Hdr Project Based Manual Allocation *------------------
msql = " CREATE TABLE "+xlumpsum+".`PBMAHdr` ( " + ;
		  " `projcode` 		CHAR(15) NOT NULL, " + ; 
		  " `descr` 			CHAR(50), " + ;
		  " `paygrp` 		CHAR(5), " + ;
		  " `yr` 			char(4), " + ;
		  " `mo` 			CHAR(2), " + ;
		  " `prd` 			CHAR(2), " + ;
		  " `acctNumber` 	CHAR(5), " + ;
		  " `status` 		CHAR(10), " + ;
		  " PRIMARY KEY (`projcode`)) ENGINE = InnoDB; "
SQLEXEC(nconn,msql)	


*--- Dtl Personnel (Project Based Manual Allocation) *------------------
msql = " CREATE TABLE "+xlumpsum+".`PBMADtlPer` ( " + ;
		  " `projcode` 		CHAR(15) NOT NULL, " + ; 
		  " `empnumber` 	CHAR(5), " + ;
		  " `amount` 		double(10,4), " + ;
		  " PRIMARY KEY (`projcode`,`empnumber`)) ENGINE = InnoDB; "
SQLEXEC(nconn,msql)	


*--- Dtl Project (Project Based Manual Allocation) *------------------
msql = " CREATE TABLE "+xlumpsum+".`PBMADtlProj` ( " + ;
		  " `projcode` 		CHAR(15) NOT NULL, " + ; 
		  " `ProjName` 		CHAR(25), " + ;
		  " `amount` 		double(10,4), " + ;
		  " PRIMARY KEY (`projcode`,`ProjName`)) ENGINE = InnoDB; "
SQLEXEC(nconn,msql)	

*-----  Default Account of Project Based Allocation -----------------***
msql = "ALTER TABLE "+xpay+".`acctconfig` ADD COLUMN `projBDefAcct` CHAR(5) Default '' " 
SQLEXEC(nconn,msql)	



**************************************************************************
*** Temporay table *******************************************************
**************************************************************************
	*--- Dtl Personnel (Project Based Manual Allocation) *------------------
	msql = " CREATE TABLE "+xlumpsum+".`TmpPBMADtlPer` ( " + ;
			  " `projcode` 		CHAR(15) NOT NULL, " + ; 
			  " `yr` 			char(4), " + ;
			  " `mo` 			CHAR(2), " + ;
			  " `prd` 			CHAR(2), " + ;
			  " `empnumber` 	CHAR(5), " + ;
			  " `amount` 		double(10,4), " + ;
			  " PRIMARY KEY (`projcode`,`empnumber`)) ENGINE = InnoDB; "
	SQLEXEC(nconn,msql)	


	*--- Dtl Project (Project Based Manual Allocation) *------------------
	msql = " CREATE TABLE "+xlumpsum+".`TmpPBMADtlProj` ( " + ;
			  " `projcode` 		CHAR(15) NOT NULL, " + ; 
			  " `ProjName` 		CHAR(25), " + ;
			  " `yr` 			char(4), " + ;
			  " `mo` 			CHAR(2), " + ;
			  " `prd` 			CHAR(2), " + ;
			  " `amount` 		double(10,4), " + ;
			  " PRIMARY KEY (`projcode`,`ProjName`)) ENGINE = InnoDB; "
	SQLEXEC(nconn,msql)	
**************************************************************************
**************************************************************************
**************************************************************************

*--- Lumpsum Tax Rate ------------------------------------------------------
msql = " CREATE TABLE "+xlumpsum+".`taxType` ( " + ; 
		 " `idTaxType` INTEGER UNSIGNED NOT NULL AUTO_INCREMENT, " + ; 
		 " `descr` CHAR(15) NOT NULL DEFAULT ' ', " + ; 
		 " `rate` INTEGER UNSIGNED NOT NULL DEFAULT 0, " + ; 
		 " `acctNumber` CHAR(5) NOT NULL DEFAULT ' ', " + ; 
		 " PRIMARY KEY (`idTaxType`))ENGINE = InnoDB; " 
SQLEXEC(nconn,msql)	


msql = " ALTER TABLE `paylumpsum`.`pbmahdr` ADD COLUMN `idTaxType` INTEGER UNSIGNED DEFAULT 0 , " + ;
		 " ADD COLUMN `TaxRAte` INTEGER UNSIGNED DEFAULT 0 , " + ;
		 " ADD COLUMN `taxAcct` CHAR(5) DEFAULT ' ' " 
SQLEXEC(nconn,msql)	


*---- Project based deductions -------------------------------------------------------
msql = " CREATE TABLE " + xlumpsum + ".`pbDeduction` ( " + ; 
		  " `yr` 		 INTEGER UNSIGNED DEFAULT 0, " + ; 
		  " `mo` 		 CHAR(2) DEFAULT '00',  " + ; 
		  " `prd` 		 CHAR(2) DEFAULT '00', " + ; 
		  " `empnumber`  CHAR(5) DEFAULT ' ', " + ; 
		  " `acctnumber` CHAR(5) DEFAULT ' ', " + ; 
		  " `amount` 	 DECIMAL(18,4) DEFAULT 0, " + ; 
		  " `status` 	 CHAR(1) DEFAULT 'N',  " + ; 
		  " PRIMARY KEY (`yr`, `prd`, `mo`, `empnumber`, acctnumber)) ENGINE = InnoDB; " 
SQLEXEC(nconn,msql)	
SQLEXEC(nconn,'show errors','lsderror')	

*--- Lumpsum partial deduction ---------------------------------------------------------------
msql = " CREATE TABLE  " + xlumpsum + ".loans (  `NUMBER` int(10) unsigned NOT NULL AUTO_INCREMENT,  " + ; 
			" `EMPNUMBER` 	varchar(5) 	DEFAULT NULL,    " + ; 
			" `DATE` 		date 		DEFAULT '0000-00-00',  " + ; 
			" `acctNumber` char(5) 	DEFAULT NULL,    " + ; 
			" `AMOUNT` 		double(8,2) DEFAULT NULL,    " + ; 
			" `AMORT` 		double(7,2) DEFAULT NULL,    " + ; 
			" `BALANCE` 	double(8,2) DEFAULT NULL,    " + ; 
			" `STATUS` 		varchar(1) 	DEFAULT NULL,    " + ; 
			" `ENCODEBY` 	varchar(25) DEFAULT NULL,    " + ; 
			" `ENCODEDT` 	datetime 	DEFAULT '0000-00-00',    " + ; 
			" `CHANGEBY` 	char(25) 	DEFAULT '',    " + ; 
			" `CHANGEDT` 	datetime 	DEFAULT '0000-00-00',    " + ; 
			" `POSTED` 		varchar(1) 	DEFAULT '',    " + ; 
			" `REMARKS` 	varchar(75) DEFAULT '',    " + ; 
			" `payStart` 	date 		DEFAULT '0000-00-00',    " + ; 
			" `payRes` 		date 		DEFAULT '0000-00-00',    " + ; 
			" `cvno` 		char(15) 	DEFAULT '',    " + ; 
			" `_1prd` 		int DEFAULT 0,    " + ;
			" `_2prd` 		int DEFAULT 0,    " + ;
			" `_3prd` 		int DEFAULT 0,    " + ;
			" `_4prd` 		int DEFAULT 0,    " + ;
			" `_5prd` 		int DEFAULT 0,    " + ;
			" PRIMARY KEY (`NUMBER`)) " + ; 
			" ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=latin1; " 
SQLEXEC(nconn,msql)	
SQLEXEC(nconn,'show errors','loanError')	

msql = " CREATE TABLE " + xlumpsum + ".`loansref` ( " + ; 
		 "  `trn` 			CHAR(12) , " + ;
		 "  `empnumber` 	CHAR(5) , " + ;
		 "  `acctNumber` 	CHAR(5) , " + ;
		 "  `amount` 		DOUBLE(18,4) , " + ;
		 "  `cvno` 			INTEGER UNSIGNED , " + ;
		 "  `number` 		INTEGER UNSIGNED , " + ;
		 "  PRIMARY KEY (`trn`, `empnumber`, `acctNumber`, `cvno`)) ENGINE = InnoDB; "
SQLEXEC(nconn,msql)	

*--- tmploans --------------------------------------------
msql = "CREATE TABLE " + xlumpsum + ".`tmploans` ( " + ;
		  "  `yr` 			INTEGER UNSIGNED NOT NULL, " + ;
		  "  `month` 		CHAR(2) , " + ;
		  "  `prd` 			CHAR(2) , " + ;
		  "  `number` 		INTEGER UNSIGNED, " + ;
		  "  `empnumber` 	CHAR(5) , " + ;
		  "  `acctnumber` 	CHAR(5) , " + ;
		  "  `amount` 		double(18,4), " + ;
		  "  `uname` 		CHAR(25), " + ;
		  "  `encoded` DATETIME, " + ;
		  "  PRIMARY KEY (`number`, `empnumber`, `acctnumber`, `yr`, `month`, `prd`)) ENGINE = InnoDB;" 
SQLEXEC(nconn,msql)	
SQLEXEC(nconn,'show errors','derror')	

*--- Additional date coverage in proj base payroll header -------------------------------------------
msql 	= "ALTER TABLE " + xlumpsum + ".`pbmahdr` ADD COLUMN `cstart` DATE DEFAULT '0000-00-00' AFTER `taxAcct`, " + ;
			" ADD COLUMN `cend` DATE DEFAULT '0000-00-00' AFTER `cstart`; "
SQLEXEC(nconn,msql)	
SQLEXEC(nconn,'show errors','derror')	


*---- Added period field in loans -------------------------------------------------------------------
msql = " desc " + xpay + ".loans"
SQLEXEC(nconn,msql,'ctbl')
SELECT * FROM ctbl WHERE field = 'P1' INTO CURSOR x 

msql = " ALTER TABLE  " + xpay + ".`loans` ADD COLUMN `p1` INTEGER UNSIGNED DEFAULT 0 AFTER `cvno`, " + ; 
		"  ADD COLUMN `p2` INTEGER UNSIGNED DEFAULT 0 AFTER `p1`, " + ; 
		"  ADD COLUMN `p3` INTEGER UNSIGNED DEFAULT 0 AFTER `p2`, " + ; 
		"  ADD COLUMN `p4` INTEGER UNSIGNED DEFAULT 0 AFTER `p3`, " + ; 
		"  ADD COLUMN `p5` INTEGER UNSIGNED DEFAULT 0 AFTER `p4`; " 
SQLEXEC(nconn,msql)	
SQLEXEC(nconn,'show errors','derror')	
IF 	RECCOUNT('x') = 0 
	msql = "update " + xpay + ".loans set p1 = 1, p2 = 1 where paymode = '00'"
	SQLEXEC(nconn,msql)
	
	msql = "update " + xpay + ".loans set p1 = 1 where paymode = '01'"
	SQLEXEC(nconn,msql)
	
	msql = "update " + xpay + ".loans set p2 = 1 where paymode = '02'"
	SQLEXEC(nconn,msql)
ENDIF 
		 
		 

*---- Added period field in Fixed Earnings -------------------------------------------------------------------
msql = " desc " + xpay + ".fixed_earnings"
SQLEXEC(nconn,msql,'ctbl')
SELECT * FROM ctbl WHERE field = 'P1' INTO CURSOR x 
msql = " ALTER TABLE  " + xpay + ".`fixed_earnings` ADD COLUMN `p1` INTEGER UNSIGNED DEFAULT 0 , " + ; 
		"  ADD COLUMN `p2` INTEGER UNSIGNED DEFAULT 0 AFTER `p1`, " + ; 
		"  ADD COLUMN `p3` INTEGER UNSIGNED DEFAULT 0 AFTER `p2`, " + ; 
		"  ADD COLUMN `p4` INTEGER UNSIGNED DEFAULT 0 AFTER `p3`, " + ; 
		"  ADD COLUMN `p5` INTEGER UNSIGNED DEFAULT 0 AFTER `p4`; " 
SQLEXEC(nconn,msql)	
SQLEXEC(nconn,'show errors','derror')	
IF 	RECCOUNT('x') = 0 
	msql = "update " + xpay + ".fixed_earnings set p1 = 1, p2 = 1 where idsched = 1"
	SQLEXEC(nconn,msql)
	
	msql = "update " + xpay + ".fixed_earnings set p1 = 1 where idsched = 2"
	SQLEXEC(nconn,msql)
	
	msql = "update " + xpay + ".fixed_earnings set p2 = 1 where idsched = 3"
	SQLEXEC(nconn,msql)
ENDIF 
		

*--- Other Earnnigs -------------------------------------------------------------------------------------		
msql = " ALTER TABLE  " + xpay + ".`tblotherearnings` ADD COLUMN `p1` INTEGER UNSIGNED DEFAULT 0 , " + ; 
		"  ADD COLUMN `p2` INTEGER UNSIGNED DEFAULT 0 AFTER `p1`, " + ; 
		"  ADD COLUMN `p3` INTEGER UNSIGNED DEFAULT 0 AFTER `p2`, " + ; 
		"  ADD COLUMN `p4` INTEGER UNSIGNED DEFAULT 0 AFTER `p3`, " + ; 
		"  ADD COLUMN `p5` INTEGER UNSIGNED DEFAULT 0 AFTER `p4`; " 
SQLEXEC(nconn,msql)	

msql = 	" CREATE TABLE " + xpay + ".`tmptblotherearnings` ( " + ; 
		" trn 			char(12) default '' , " + ; 
		" control_no 	int(10) unsigned ,   " + ; 
		" `empNumber` 	varchar(5) ,   " + ; 
		" `acctNumber` 	varchar(5) ,   " + ; 
		" `amount` 		double(10,4) ,   " + ; 
		" PRIMARY KEY (trn, empnumber, acctNumber))  " + ; 
		" ENGINE=InnoDB DEFAULT CHARSET=latin1; " 
SQLEXEC(nconn,msql)	
SQLEXEC(nconn,'show errors','derror')	

*---- TRansaction Source key ----------------------------------------------------
msql = "ALTER TABLE " + xpay + ".`tbltransource` ADD PRIMARY KEY (`source`, `acctNumber`, `empnumber`, `trn`);" 
SQLEXEC(nconn,msql)	
SQLEXEC(nconn,'show errors','derror')	

**************************************************************************************
***** DEDUCTION TABLE UPDATE *********************************************************
**************************************************************************************
*--- TblOtherDeductions --------------------------------------------------------------
msql =  " ALTER TABLE " + xpay + ".`tblotherdeductions` " + ; 
		" ADD COLUMN `contproc` INTEGER UNSIGNED DEFAULT 0, "  + ; 
		" ADD COLUMN `p1` INTEGER UNSIGNED DEFAULT 0 AFTER `contproc`, "  + ; 
		" ADD COLUMN `p2` INTEGER UNSIGNED DEFAULT 0 AFTER `p1`, "  + ; 
		" ADD COLUMN `p3` INTEGER UNSIGNED DEFAULT 0 AFTER `p2`, "  + ; 
		" ADD COLUMN `p4` INTEGER UNSIGNED DEFAULT 0 AFTER `p3`, "  + ; 
		" ADD COLUMN `p5` INTEGER UNSIGNED DEFAULT 0 AFTER `p4`; " 
SQLEXEC(nconn,msql)	

*--- 
msql = "ALTER TABLE " + xpay + ".`tmptblotherdeductions` ADD COLUMN `trn` CHAR(12) ; " 
SQLEXEC(nconn,msql)	

*--- tblOtherDedRef -------------------------------------------
msql = " CREATE TABLE " + xpay + ".`tblOtherDedRef` ( " + ; 
		  " `trn` 			CHAR(12) DEFAULT ' ', " + ; 
		  " year  			INT(10) default 0," + ;
		  " month  			INT(10) default 0," + ;
		  " period  		char(2) default ''," + ;
		  " `empnumber` 	CHAR(5) NOT NULL DEFAULT ' ', " + ; 
		  " `acctnumber` 	CHAR(5) NOT NULL DEFAULT ' ', " + ; 
		  " `amount` 		DOUBLE(12,2) NOT NULL DEFAULT 0, " + ; 
		  " PRIMARY KEY (`year`,`month`,`period`, `empnumber`, `acctnumber`)) ENGINE = InnoDB; " 
SQLEXEC(nconn,msql)	
SQLEXEC(nconn,'show errors','derror')	

*---- 
msql =  " ALTER TABLE " + xpay + ".`dedmandatory` " + ; 
		"  ADD COLUMN `p1` INTEGER UNSIGNED DEFAULT 0 , " + ; 
		"  ADD COLUMN `p2` INTEGER UNSIGNED DEFAULT 0 AFTER `p1`, " + ; 
		"  ADD COLUMN `p3` INTEGER UNSIGNED DEFAULT 0 AFTER `p2`, " + ; 
		"  ADD COLUMN `p4` INTEGER UNSIGNED DEFAULT 0 AFTER `p3`, " + ; 
		"  ADD COLUMN `p5` INTEGER UNSIGNED DEFAULT 0 AFTER `p4`; "
SQLEXEC(nconn,msql)	
SQLEXEC(nconn,'show errors','derror')	


*--- Lumpsum header -------------------------------------------------------
msql = " CREATE TABLE " + xlumpsum + ".`ls_hdr` ( " + ; 
		  " `trn` 	 CHAR(12) 			NOT NULL, " + ; 
		  " `grp` 	 CHAR(5) 			NOT NULL DEFAULT ' ', " 	+ ; 
		  " `year` 	 INTEGER UNSIGNED 	NOT NULL DEFAULT 0, " 		+ ; 
		  " `mo` 	 CHAR(2) 			NOT NULL DEFAULT '00', " 	+ ; 
		  " `prd` 	 CHAR(2) 			NOT NULL DEFAULT '00', " 	+ ; 
		  " `start`  DATE 				NOT NULL DEFAULT '0000-00-00', " + ; 
		  " `end` 	 DATE 				NOT NULL DEFAULT '0000-00-00', " + ; 
		  " `status` CHAR(10) 			NOT NULL DEFAULT 'New', " + ; 
		  " PRIMARY KEY (`trn`)) ENGINE = InnoDB; "
SQLEXEC(nconn,msql)	
SQLEXEC(nconn,'show errors','derror')	


*--- IDTaxType on lsPersonnel --------------------------------------------
msql = " ALTER TABLE " + xlumpsum + ".`pbmadtlper` ADD COLUMN `idTaxType` INTEGER UNSIGNED DEFAULT 1 " 
SQLEXEC(nconn,msql)	
SQLEXEC(nconn,'show errors','derror')	

msql = " ALTER TABLE " + xlumpsum + ".`tbltran` ADD COLUMN `source` CHAR(10) DEFAULT ' ' AFTER `amount`;" 
SQLEXEC(nconn,msql)	
SQLEXEC(nconn,'show errors','derror')	

*---- Lumpsum Configuration ----------------------------------------------------------------------------
msql = " CREATE TABLE " + xlumpsum + ".`config` ( " + ; 
		  " `idconfig` INTEGER UNSIGNED NOT NULL AUTO_INCREMENT, " + ; 
		  " `minNetPay` DOUBLE(18,4) DEFAULT 500, " + ;
		  " PRIMARY KEY (`idconfig`)) ENGINE = InnoDB; " 
SQLEXEC(nconn,msql)	
SQLEXEC(nconn,'show errors','derror')	

msql = "select * from " + xlumpsum + ".config"
SQLEXEC(nconn,msql,'x')	
IF 	RECCOUNT('x') = 0 
	msql = "insert into " + xlumpsum + ".config (minNetPay) values (500)"
	SQLEXEC(nconn,msql)	
	SQLEXEC(nconn,'show errors','derror')	
ENDIF 

*--- Additional key on tblran ---------------------------------------------------------------
msql =  " ALTER TABLE `pay`.`tbltran` MODIFY COLUMN `source` CHAR(5) " + ; 
		" CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL DEFAULT 'main', " + ; 
 		" DROP PRIMARY KEY, " + ; 
 		" ADD PRIMARY KEY  USING BTREE(`TRN`, `acctNumber`, `empNumber`, `source`) " 
*SQLEXEC(nconn,msql)	

*--- 

msql = "ALTER TABLE " + xpay + ".`tbltranarchieved` ADD COLUMN `source` CHAR(5) DEFAULT ' ' " 	
SQLEXEC(nconn,msql)	

*-------------------------
msql = "CREATE TABLE  "+xpay+".`tmptbltran` " + ; 
		" (`TRN` varchar(12) NOT NULL,   " + ; 
		" `acctNumber` varchar(5) NOT NULL,  " + ; 
		" `empNumber` varchar(5) NOT NULL,   " + ; 
		" `amount` double(10,4) NOT NULL,  " + ; 
		" `dTimeStamp` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',  " + ; 
		" `postedBy` varchar(45) DEFAULT NULL,   " + ; 
		" PRIMARY KEY (`TRN`,`acctNumber`,`empNumber`) USING BTREE) " + ; 
		" ENGINE=MyISAM DEFAULT CHARSET=utf8; "
SQLEXEC(nconn,msql)	

msql = " CREATE TABLE  " + xpay + ".`tmptbltrandtl` " + ; 
		" (  `TRN` varchar(12) NOT NULL,   " + ; 
		" `EmpNumber` varchar(5) NOT NULL,   " + ; 
		" `DtlCd` varchar(10) NOT NULL,   " + ; 
		" `nVal` double(10,4) NOT NULL,   " + ; 
		" `UOM` char(10) DEFAULT 'hr',   " + ; 
		" PRIMARY KEY (`TRN`,`EmpNumber`,`DtlCd`))  " + ; 
		" ENGINE=InnoDB DEFAULT CHARSET=utf8; " 
SQLEXEC(nconn,msql)	


*--- Add suffix to empmas  ------------------------------------------------
msql = " ALTER TABLE " + xpis + ".`empmas` " + ; 
		" ADD COLUMN `suffix` CHAR(5) DEFAULT ' ' AFTER `emplastnm`, ENGINE = InnoDB; " 
SQLEXEC(nconn,msql)
SQLEXEC(nconn,'show errors','SuffixAddError')		
		


*--- Other EArnings mark on employee status ------------------------------------------------
msql = " ALTER TABLE " + xpis + ".`empstat` ADD COLUMN `inOE` INTEGER UNSIGNED DEFAULT 1, ENGINE = InnoDB;" 
SQLEXEC(nconn,msql)
SQLEXEC(nconn,'show errors','UpdateError')		


*--- Update EArnings Title -----------------------------------------------------------
msql = " update " + xpay + ".sysmenu set dispval = 'Earnings' where dispval = 'Earninigs'" 
SQLEXEC(nconn,msql)
SQLEXEC(nconn,'show errors','UpdateError')

WAIT WINDOW NOWAIT 'Please wait processing update!...' 


*---- Create default deployment of employee -------------------------------------------------------------------
IF 	USED('tbltrandeployment01')
	SELECT tbltrandeployment01
	USE 
ENDIF 

msql 	= " CREATE TABLE " + xpay + ".`tbltrandeployment` ( " + ; 
		  " `trn` CHAR(10), `clnumber` CHAR(5) NOT NULL, PRIMARY KEY(`trn`)) ENGINE = InnoDB; " 
SQLEXEC(nconn,msql)	
SQLEXEC(nconn,'show errors','derror')
		  
msql = "select * from " + xpay + ".`tbltrandeployment` limit 1" 
SQLEXEC(nconn,msql,'tbltrandeployment01')	
IF 	RECCOUNT('tbltrandeployment01') < 1 
	msql = 	" insert into  " + xpay + ".tbltrandeployment " + ; 
			" 		select distinct concat(left(trn,4),'-',trim(empnumber)) trn, right(trn,5) clnumber from  " + xpay + ".tbltran " + ; 
			" 			on duplicate key update clnumber = clnumber;" 
	SQLEXEC(nconn,msql)	
ENDIF 

WAIT WINDOW NOWAIT 'Update complete!' 
