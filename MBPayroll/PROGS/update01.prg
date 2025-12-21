msql = " ALTER TABLE "+xpis+".`refer` ADD COLUMN `Id` INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY FIRST" 
SQLEXEC(nconn,msql)  
SQLEXEC(nconn,'show errors','refer_error')  

msql = " ALTER TABLE "+xpis+".`employ` ADD COLUMN `Id` INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY " 
SQLEXEC(nconn,msql)  

msql = " ALTER TABLE "+xpis+".`children` ADD COLUMN `Id` INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY " 
SQLEXEC(nconn,msql)  

msql = " ALTER TABLE "+xpis+".`family` ADD COLUMN `Id` INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY " 
SQLEXEC(nconn,msql)  

msql = " ALTER TABLE "+xpis+".`train` ADD COLUMN `Id` INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY " 
SQLEXEC(nconn,msql)  



*--- Allow nullable to parent's dob -------------------------------------------------
msql = " ALTER TABLE "+xpis+".`parent` MODIFY COLUMN `dob` DATETIME DEFAULT NULL, ENGINE = InnoDB; " 
SQLEXEC(nconn,msql)  


*--- LS Compliance switch -------------------------------------------------
msql =  " ALTER TABLE " + xLumpSum +".`emprate` " + ; 
		" ADD COLUMN `wtax` SMALLINT UNSIGNED DEFAULT 0 AFTER `uom`, " + ; 
		"  ADD COLUMN `wsss` SMALLINT UNSIGNED DEFAULT 0 AFTER `wtax`, " + ; 
		"  ADD COLUMN `wphic` SMALLINT UNSIGNED DEFAULT 0 AFTER `wsss`, " + ; 
		"  ADD COLUMN `wpagibig` SMALLINT UNSIGNED DEFAULT 0 AFTER `wphic`, ENGINE = InnoDB;  "
SQLEXEC(nconn,msql)  


*------------------------------------------------------------------------------
msql = " ALTER TABLE  " + xLumpSum + ".`pbmadtlproj` MODIFY COLUMN `amount` DOUBLE(10,4) DEFAULT 0, " + ; 
		 " ADD COLUMN `qty` DOUBLE(12,4) DEFAULT 0 AFTER `ProjName`, " + ; 
		 " ADD COLUMN `price` DOUBLE(12,4) DEFAULT 0 AFTER `qty`, ENGINE = InnoDB;" 
SQLEXEC(nconn,msql)  
msql = " ALTER TABLE  " + xLumpSum + ".`tmppbmadtlproj` MODIFY COLUMN `amount` DOUBLE(10,4) DEFAULT 0, " + ; 
		 " ADD COLUMN `qty` DOUBLE(12,4) DEFAULT 0 AFTER `ProjName`, " + ; 
		 " ADD COLUMN `price` DOUBLE(12,4) DEFAULT 0 AFTER `qty`, ENGINE = InnoDB;" 
SQLEXEC(nconn,msql)  
SQLEXEC(nconn,'show errors','tmppbmadtlproj_error')  




*--- Pay Settings -------------------------------------------------
msql = "CREATE TABLE " + xpay + ".`paySettings` ( "  + ;  
		  " `Id` 			INTEGER UNSIGNED NOT NULL AUTO_INCREMENT,  " + ;  
		  "	payVersion 		Int, " + ; 
		  " `TaxPrd` 		CHAR(10) NOT NULL, " + ; 
		  " `SSSPrd` 		CHAR(10) NOT NULL, " + ; 
		  " `PHICPrd` 		CHAR(10) NOT NULL, " + ; 
		  " `PagibigPrd` 	CHAR(10) NOT NULL, " + ; 
		  " PRIMARY KEY(`Id`)) ENGINE = InnoDB; " 
SQLEXEC(nconn,msql)  

msql = "select * from " + xpay + ".PaySettings limit 1"
SQLEXEC(xconn,msql,'cps')
IF 	RECCOUNT('cps') < 1 
	msql =  " insert into " + xpay + ".PaySettings " + ; 
				" (payVersion, TaxPrd, SSSPrd, PHICPrd, PagibigPrd) values " + ; 
				" ('2024', 	   '2024', '2024', '2024',  '2024')"
	SQLEXEC(xconn,msql,'cps')
ENDIF 
SELECT cps 
USE 

*--- Tax Table -------------------------------------------------
msql = " CREATE TABLE  if NOT exists " + xpay + ".PayTaxtbl ( " + ; 
	   " Id 		int(10) unsigned NOT NULL AUTO_INCREMENT,  " + ;
	   " prd	 	char(5) Default '2024',  " + ;
	   " sched	 	char(2) Default ' ',  " + ;
	   " samt 		double(12,4) NOT NULL DEFAULT '0.0000' 	COMMENT 'starting amount',  " + ; 
	   " eamt 		double(12,2) NOT NULL DEFAULT '0.00' 	COMMENT 'ending amount',  " + ; 
	   " fix 		double(12,4) NOT NULL DEFAULT '0.0000' 	COMMENT 'fixed deduction',  " + ; 
	   " percentage	double(12,4) NOT NULL DEFAULT '0.0000' 	COMMENT 'percentage',  " + ; 
	   " PRIMARY KEY (`Id`)) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=latin1; " 
SQLEXEC(nconn,msql)  

msql = "select * from " + xpay + ".PayTaxtbl limit 1"
SQLEXEC(xconn,msql,'cptt')

IF 	RECCOUNT('cptt') < 1 
	*----------- Annual -----------------------------------------------------------------------
	msql =  " insert into " + xpay + ".PayTaxtbl " + ; 
				"  (prd, 	sched, samt, 		eamt, 			fix, 		percentage) values " + ; 
				"  ('2024', 'Y',	0, 	  		249999.99, 		0,	  		0) " + ; 
				" ,('2024', 'Y',	250000, 	399999.99, 		0,			.15) " + ;
				" ,('2024', 'Y',	400000, 	799999.99, 		22500,		.20) " + ;
				" ,('2024', 'Y',	800000, 	1999999.99, 	102500,		.25) " + ;
				" ,('2024', 'Y',	2000000, 	7949999.99, 	402500,		.30) " + ;
				" ,('2024', 'Y',	8000000, 	999999999.99, 	2202500,	.35) "			
	SQLEXEC(xconn,msql,'cps')
	SQLEXEC(xconn,'show errors','cptt_ErrorY')
	
	*----------- Monthly -----------------------------------------------------------------------
	msql =  " insert into " + xpay + ".PayTaxtbl " + ; 
				"  (prd, 	sched, samt, 		eamt, 			fix, 		percentage) values " + ; 
				"  ('2024', 'M',	0, 	  		20833.33, 		0,	  		0) " + ; 
				" ,('2024', 'M',	20833.33, 	33333.33, 		0,			.15) " + ;
				" ,('2024', 'M',	33333.34, 	66666.67, 		1875,		.20) " + ;
				" ,('2024', 'M',	66666.68, 	166666.67, 		8541.67,	.25) " + ;
				" ,('2024', 'M',	166666.68, 	666666.67, 		33541.67,	.30) " + ;
				" ,('2024', 'M',	666666.68, 	999999999.99, 	183541.67,	.35) "			
	SQLEXEC(xconn,msql,'cps')
	SQLEXEC(xconn,'show errors','cptt_ErrorM')
	
	*----------- Bi-Monthly -----------------------------------------------------------------------
	msql =  " insert into " + xpay + ".PayTaxtbl " + ; 
				"  (prd, 	sched, samt, 		eamt, 			fix, 		percentage) values " + ; 
				"  ('2024', 'SM',	0, 	  		10416.67, 		0,	  		0) " + ; 
				" ,('2024', 'SM',	10416.68, 	16666.67, 		0,			.15) " + ;
				" ,('2024', 'SM',	16666.68, 	33333.33, 		937.50,		.20) " + ;
				" ,('2024', 'SM',	33333.34, 	83333.33, 		4270.83,	.25) " + ;
				" ,('2024', 'SM',	83333.34, 	666666.67, 		16770.83,	.30) " + ;
				" ,('2024', 'SM',	333333.34, 	999999999.99, 	91770.83,	.35) "			
	SQLEXEC(xconn,msql,'cps')
	SQLEXEC(xconn,'show errors','cptt_ErrorSM')
	
	*----------- Weekly -----------------------------------------------------------------------
	msql =  " insert into " + xpay + ".PayTaxtbl " + ; 
				"  (prd, 	sched, samt, 		eamt, 			fix, 		percentage) values " + ; 
				"  ('2024', 'W',	0, 	  		4167.00, 		0,	  		0) " + ; 
				" ,('2024', 'W',	4167.01, 	6250.00, 		0,			.15) " + ;
				" ,('2024', 'W',	6250.01, 	12500.00, 		312.50,		.20) " + ;
				" ,('2024', 'W',	12500.01, 	31250.00, 		1708.33,	.25) " + ;
				" ,('2024', 'W',	31250.01, 	125000.00, 		6708.33,	.30) " + ;
				" ,('2024', 'W',	125000.01, 	999999999.99, 	36708.33,	.35) "			
	SQLEXEC(xconn,msql,'cps')
	SQLEXEC(xconn,'show errors','cptt_ErrorW')
		
	*----------- Daily -----------------------------------------------------------------------
	msql =  " insert into " + xpay + ".PayTaxtbl " + ; 
				"  (prd, 	sched, samt, 		eamt, 			fix, 		percentage) values " + ; 
				"  ('2024', 'D',	0, 	  		138.89, 		0,	  		0) " + ; 
				" ,('2024', 'D',	138.90, 	208.33, 		0,			.15) " + ;
				" ,('2024', 'D',	208.34, 	416.67, 		312.50,		.20) " + ;
				" ,('2024', 'D',	416.68, 	1041.67, 		1708.33,	.25) " + ;
				" ,('2024', 'D',	1041.68, 	4166.67, 		6708.33,	.30) " + ;
				" ,('2024', 'D',	4166.68, 	999999999.99, 	36708.33,	.35) "			
	SQLEXEC(xconn,msql,'cps')
	SQLEXEC(xconn,'show errors','cptt_ErrorD')
	
ENDIF 
SELECT cptt
USE 



msql = "CREATE TABLE  "+xpay+".`PaySSSTbl` (  " + ; 
		" prd	 			char(5) 				Default '2024',  " + ;
		" FSTART 			double(8,2) NOT NULL,    " + ; 
		" FEND 				double(8,2) NOT NULL 	DEFAULT 0.00, " + ; 
		" compensation 		double(12,2) 			DEFAULT 0.00, " + ; 
		" FSSSEE 			double(6,2) 			DEFAULT NULL, " + ; 
		" FSSSER 			double(6,2) 			DEFAULT NULL, " + ;
		" FECC 				double(6,2) 			DEFAULT NULL, " + ; 
		" PRIMARY KEY (prd, `FSTART`,`FEND`)) 	ENGINE=InnoDB " + ;
		" DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;"
SQLEXEC(nconn,msql)  
SQLEXEC(xconn,'show errors','PaySSSTbl_ErrorD')
	   
msql = "select * from " + xpay + ".PaySSSTbl limit 1"
SQLEXEC(xconn,msql,'cPaySSSTbl')
IF reccount('cPaySSSTbl') < 1
	msql = 	"insert into " + xpay + ".PaySSSTbl " + ; 
			"(prd, 		FSTART, 	FEND, 		compensation, FSSSEE, 	FSSSER, 	FECC) values " + ; 
			"(2024,      0,          4249.99,    4000,       180,        380,        10), " + ;
			"(2024,      4250,       4749.99,    4500,       202.5,      427.5,      10), " + ;
			"(2024,      4750,       5249.99,    5000,       225,        475,        10), " + ;
			"(2024,      5250,       5749.99,    5500,       247.5,      522.5,      10), " + ;
			"(2024,      5750,       6249.99,    6000,       270,        570,        10), " + ;
			"(2024,      6250,       6749.99,    6500,       292.5,      617.5,      10), " + ;
			"(2024,      6750,       7249.99,    7000,       315,        665,        10), " + ;
			"(2024,      7250,       7749.99,    7500,       337.5,      712.5,      10), " + ;
			"(2024,      7750,       8249.99,    8000,       360,        760,        10), " + ;
			"(2024,      8250,       8749.99,    8500,       382.5,      807.5,      10), " + ;
			"(2024,      8750,       9249.99,    9000,       405,        855,        10), " + ;
			"(2024,      9250,       9749.99,    9500,       427.5,      902.5,      10), " + ;
			"(2024,      9750,       10249.99,   10000,      450,        950,        10), " + ;
			"(2024,      10250,      10749.99,   10500,      472.5,      997.5,      10), " + ;
			"(2024,      10750,      11249.99,   11000,      495,        1045,       10), " + ;
			"(2024,      11250,      11749.99,   11500,      517.5,      1092.5,     10), " + ;
			"(2024,      11750,      12249.99,   12000,      540,        1140,       10), " + ;
			"(2024,      12250,      12749.99,   12500,      562.5,      1187.5,     10), " + ;
			"(2024,      12750,      13249.99,   13000,      585,        1235,       10), " + ;
			"(2024,      13250,      13749.99,   13500,      607.5,      1282.5,     10), " + ;
			"(2024,      13750,      14249.99,   14000,      630,        1330,       10), " + ;
			"(2024,      14250,      14749.99,   14500,      652.5,      1377.5,     10), " + ;
			"(2024,      14750,      15249.99,   15000,      675,        1425,       30), " + ;
			"(2024,      15250,      15749.99,   15500,      697.5,      1472.5,     30), " + ;
			"(2024,      15750,      16249.99,   16000,      720,        1520,       30), " + ;
			"(2024,      16250,      16749.99,   16500,      742.5,      1567.5,     30), " + ;
			"(2024,      16750,      17249.99,   17000,      765,        1615,       30), " + ;
			"(2024,      17250,      17749.99,   17500,      787.5,      1662.5,     30), " + ;
			"(2024,      17750,      18249.99,   18000,      810,        1710,       30), " + ;
			"(2024,      18250,      18749.99,   18500,      832.5,      1757.5,     30), " + ;
			"(2024,      18750,      19249.99,   19000,      855,        1805,       30), " + ;
			"(2024,      19250,      19749.99,   19500,      877.5,      1852.5,     30), " + ;
			"(2024,      19750,      20249.99,   20000,      900,        1900,       30), " + ;
			"(2024,      20250,      20749.99,   20500,      922.5,      1947.5,     30), " + ;
			"(2024,      20750,      21249.99,   21000,      945,        1995,       30), " + ;
			"(2024,      21250,      21749.99,   21500,      967.5,      2042.5,     30), " + ;
			"(2024,      21750,      22249.99,   22000,      990,        2090,       30), " + ;
			"(2024,      22250,      22749.99,   22500,      1012.5,     2137.5,     30), " + ;
			"(2024,      22750,      23249.99,   23000,      1035,       2185,       30), " + ;
			"(2024,      23250,      23749.99,   23500,      1057.5,     2232.5,     30), " + ;
			"(2024,      23750,      24249.99,   24000,      1080,       2280,       30), " + ;
			"(2024,      24250,      24749.99,   24500,      1102.5,     2327.5,     30), " + ;
			"(2024,      24750,      25249.99,   25000,      1125,       2375,       30), " + ;
			"(2024,      25250,      25749.99,   25500,      1147.5,     2422.5,     30), " + ;
			"(2024,      25750,      26249.99,   26000,      1170,       2470,       30), " + ;
			"(2024,      26250,      26749.99,   26500,      1192.5,     2517.5,     30), " + ;
			"(2024,      26750,      27249.99,   27000,      1215,       2565,       30), " + ;
			"(2024,      27250,      27749.99,   27500,      1237.5,     2612.5,     30), " + ;
			"(2024,      27750,      28249.99,   28000,      1260,       2660,       30), " + ;
			"(2024,      28250,      28749.99,   28500,      1282.5,     2707.5,     30), " + ;
			"(2024,      28750,      29249.99,   29000,      1305,       2755,       30), " + ;
			"(2024,      29250,      29749.99,   29500,      1327.5,     2802.5,     30), " + ;
			"(2024,      29750,      99999.99,   30000,      1350,       2850,       30) "
	
	SQLEXEC(nconn,msql)  
	SQLEXEC(xconn,'show errors','Insert_Error')

ENDIF 

*---- PHIC Table -------------------------------------------------
msql = "CREATE TABLE  " + xpay + ".`PayMedtbl` ( " + ; 
			" prd	 	char(5) 	Default '2024',  " + ;
			" `FSTART` 	double(8,2) 		NOT NULL,   " + ; 
			" `FEND` 	double(8,2) DEFAULT NULL,  " + ;  
			" `FMEDEE` 	double(6,2) DEFAULT NULL,   " + ; 
			" `FMEDER` 	double(6,2) DEFAULT NULL,   " + ; 
			" `percent` double(5,2) DEFAULT 2.75,   " + ; 
			" PRIMARY KEY (Prd, `FSTART`)) ENGINE=InnoDB  " + ; 
			" DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;"
SQLEXEC(nconn,msql)  
SQLEXEC(xconn,'show errors','Create_Error')

msql = "select * from " + xpay + ".PayMedtbl limit 1"
SQLEXEC(xconn,msql,'cres')
IF reccount('cres') < 1
	msql = 	"insert into " + xpay + ".PayMedTbl " + ; 
				" (prd, 	FSTART, 	FEND, 		FMEDEE, 	FMEDER, 	percent) values " + ; 
				" (2024,   	0,          10000,      250,        250,        0), " + ; 
				" (2024,    10000.01,	99999.99,	0,          0,          5), " + ; 
				" (2024,	100000,		999999.99,  2500,		2500,       0)"
				
	SQLEXEC(nconn,msql)  
	SQLEXEC(xconn,'show errors','Insert_Error')
ENDIF 


*---- Pagibig Table -------------------------------------------------
msql = "CREATE TABLE if not exists " + xpay + ".`PayPagibigtbl` ( " + ; 
		" prd	 		char(5) 	Default '2024',  " + ;
		" FSTART 		double(8,2) NOT NULL DEFAULT 0.00,  " + ;
		" FEND 			double(8,2) NOT NULL DEFAULT 0.00,  " + ;
		" EmpCont 		double(6,2) DEFAULT NULL,  " + ;
		" Emplyr 		double(6,2) DEFAULT NULL,  " + ;
		" PRIMARY KEY (`FSTART`,`FEND`)) " + ; 
		" ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;"

SQLEXEC(nconn,msql)  
SQLEXEC(xconn,'show errors','Create_Error')

msql = "select * from " + xpay + ".PayPagibigtbl limit 1"
SQLEXEC(xconn,msql,'cres')
IF reccount('cres') < 1
	msql = 	"insert into " + xpay + ".PayPagibigtbl " + ; 
				" (prd, 	FSTART, 	FEND, 		EmpCont, 	Emplyr) values " + ; 
				" (2024,   	0,          900000,    200,        200) " 
				
	SQLEXEC(nconn,msql)  
	SQLEXEC(xconn,'show errors','Insert_Error')
ENDIF 
