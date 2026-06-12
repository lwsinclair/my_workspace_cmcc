ods html close;
data exprev;
input Country $ 1-24 Emp_ID $ 25-32 Order_Date $  Ship_Date $  Sale_Type $ Quantity Price Cost;

datalines;
Antarctica              99999999 1/1/08 1/7/08 Internet 2 92.60 20.70
Puerto Rico             99999999 1/1/08 1/5/08 Catalog 14 51.20 12.10
Aruba                   99999999 1/1/08 1/4/08 Catalog 30 123.70 59.00
Bahamas                 99999999 1/1/08 1/4/08 Catalog 8 113.40 28.45
Bermuda                 99999999 1/1/08 1/4/08 Catalog 7 41.00 9.25
Belize                  120458   1/2/08 1/2/08 In_Store 2 146.40 36.70
Canada                  99999999 1/2/08 1/5/08 Catalog 100 11.80 5.00
Cayman_Islands          120454   1/2/08 1/2/08 In_Store 20 71.00 32.30
Costa_Rica              99999999 1/2/08 1/6/08 Internet 31 53.00 26.60
Cuba                    121044   1/2/08 1/2/08 Internet 12 42.40 19.35
Dominican_Republic      121040   1/2/08 1/2/08 Internet 13 48.00 23.95
El_Salvador             99999999 1/2/08 1/6/08 Catalog 21 266.40 66.70
Guatemala               120931   1/2/08 1/2/08 In_Store 13 144.40 65.70
Haiti                   121059   1/2/08 1/2/08 Internet 5 47.90 23.45
Honduras                120455   1/2/08 1/2/08 Internet 20 66.40 30.25
Jamaica                 99999999 1/2/08 1/4/08 In_Store 23 169.80 38.70
Mexico                  120127   1/2/08 1/2/08 In_Store 30 211.80 33.65
;
run;

options nodate pageno=1 linesize=80 pagesize=30;
proc print data=exprev double;
   var country price sale_type;
   title 'Monthly Price Per Unit and Sale Type';
   footnote 'prices in USD';
run;
