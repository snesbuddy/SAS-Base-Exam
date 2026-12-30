/* cap input rows for the captured run */
options obs=100;

/* sample stand-in for the course ORION library */
libname orion ".";
data orion.staff;
	input Employee_ID Birth_Date :date9. Salary;
	format Birth_Date date9.;
datalines;
120101 18AUG1979 163040
120102 11AUG1974 108255
120103 22JAN1959 87975
120104 11MAY1989 46230
120105 27FEB1964 27110
;
data orion.supplier;
	input Supplier_ID Supplier_Name :$20. Country :$2.;
datalines;
1 Scandinavian_Clothing DK
2 Petterson_AB SE
3 Prime_Sports US
4 Top_Sports CA
5 Sportico ES
;
data orion.customer_dim;
	input Customer_FirstName :$10. Customer_LastName :$10. Customer_BirthDate :date9. Customer_Age;
	format Customer_BirthDate date9.;
datalines;
Kyle Rosales 03JAN1990 19
Wilma Yeargan 15APR1960 66
Sandrina Stephano 29JUL1980 46
Cornelia Krahl 12NOV1950 76
Markus Sepke 20FEB2000 26
;
data orion.orders;
	input Order_ID Employee_ID Customer_ID Order_Type Order_Date :date9.;
	format Order_Date date9.;
datalines;
1 121039 63 1 11JAN2007
2 99999999 5 2 15FEB2007
3 120174 45 3 03MAR2007
4 120134 31 1 21APR2007
;
