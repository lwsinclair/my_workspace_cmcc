/* head_format.sas - user segment format definitions for CMCC analysis */
proc format;
value day_seg
1-30='local'
other='other';

value dou_seg
0 ='zero'
0<-100='<=100MB'
100<-1024='100MB-1G'
1024-high='>1G'
other='other';

value mou_seg
    0-10='[0-10min]'
    10<-50='(10-50min]'
    50<-100='(50-100min]'
    100<-300='(100-300min]'
    300<-500='(300-500min]'
    500<-high='500min+';

value mou_binary
0-50='<=50min'
50<-high='>50min';

value comm_seg
0 ='zero'
0<-high='>0'
other='other';

run;

/* Demonstrate the formats on sample telecom user data */
data demo;
input days_local dou_mb mou_min comm_vol;
datalines;
5 50 25 1
15 500 75 0
25 2000 150 3
30 0 0 0
;
run;

proc print data=demo;
format days_local day_seg. dou_mb dou_seg. mou_min mou_seg. comm_vol comm_seg.;
title 'CMCC User Segment Format Demonstration';
run;
