/* cap input rows for the captured run */
options obs=100;

/* sample stand-in for the course ORION library */
libname orion ".";
data orion.employee_donations;
	input Employee_ID Qtr1 Qtr2 Qtr3 Qtr4 Recipients :$20. Paid_By :$10.;
datalines;
120265 . . . . . Monthly
120267 15 15 15 15 Cancer_Society Monthly
120269 20 20 20 20 Cancer_Society Monthly
120660 . 10 . 10 Cancer_Society Monthly
120660 25 25 25 25 Red_Cross Monthly
120670 . . 30 30 Red_Cross Monthly
;
