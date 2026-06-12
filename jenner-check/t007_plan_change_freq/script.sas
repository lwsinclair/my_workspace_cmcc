/* plan_change.sas - 5G plan upgrade/downgrade analysis with PROC FREQ
   External libname share_yy replaced with inline mock data */

data jd;
input user_id plan_offer_id_202006 plan_offer_id_next
      plan_flag_202006 plan_flag_next;
if plan_flag_202006=0 and plan_flag_next=0 then change_type=0;
if plan_flag_202006=0 and plan_flag_next=1 then change_type=1;
if plan_flag_202006=1 and plan_flag_next=0 then change_type=2;
if plan_flag_202006=1 and plan_flag_next=1 then change_type=3;
datalines;
1001 501 502 0 0
1002 501 601 0 1
1003 601 501 1 0
1004 601 602 1 1
1005 501 502 0 0
1006 601 602 1 1
1007 501 601 0 1
1008 601 502 1 0
1009 501 501 0 0
1010 601 601 1 1
;
run;

proc freq DATA = jd order=freq;
    table change_type ;
RUN;

proc freq DATA = jd(WHERE=(change_type=0)) order=freq;
    table plan_offer_id_202006 plan_offer_id_next ;
RUN;

proc freq DATA = jd(WHERE=(change_type=1)) order=freq;
    table plan_offer_id_202006 plan_offer_id_next ;
RUN;
