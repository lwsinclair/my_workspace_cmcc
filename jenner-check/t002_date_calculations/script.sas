/* my_date.sas - date format calculations for pipeline scheduling */
/* init date */
data _null_;
call symput("start_day",put(INTNX('day',"07may2020"d,0),date9.));
call symput("end_day",put(INTNX('day',"13may2020"d,0),date9.));
run;

data _null_;
call symput("span",intck('day', "&start_day"d, "&end_day"d));
run;

data _null_;
call symput("start_dt",put(INTNX('day',"&start_day"d,0),YYMMDDN8.));
call symput("end_dt",put(INTNX('day',"&end_day"d,0),YYMMDDN8.));
call symput("start_date",put(INTNX('day',"&start_day"d,0),YYMMDD10.));
call symput("end_date",put(INTNX('day',"&end_day"d,0),YYMMDD10.));
run;

%put start_day=&start_day end_day=&end_day span=&span;
%put start_dt=&start_dt end_dt=&end_dt;
%put start_date=&start_date end_date=&end_date;

/* relative date */
data _null_;
call symput("pre_day",put(INTNX('day',date(),-1),date9.));
call symput("cur_day",put(INTNX('day',date(),0),date9.));
call symput("pre_dt",put(INTNX('day',date(),-1),YYMMDDN8.));
call symput("cur_dt",put(INTNX('day',date(),0),YYMMDDN8.));
run;

%put pre_day=&pre_day cur_day=&cur_day;
%put pre_dt=&pre_dt cur_dt=&cur_dt;

data _null_;
call symput("cur_month",put(INTNX('month',INTNX('day',date(),0),0),YYMMN6.));
call symput("pre_month",put(INTNX('month',INTNX('day',date(),0),-1),YYMMN6.));
run;

%put cur_month=&cur_month pre_month=&pre_month;
