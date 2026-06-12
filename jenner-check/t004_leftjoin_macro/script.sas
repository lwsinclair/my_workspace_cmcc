/* shortcuts.sas - leftjoin macro with mock telecom data */

%MACRO leftjoin(out=t1, TABLE_A=, TABLE_B=, key_a=user_id, key_b=user_id );
proc sql;
create TABLE &out as
select
a.*,
b.plan_fee
from &TABLE_A A
left join &TABLE_B B
on a.&key_a = b.&key_b;
quit;
%MEND leftjoin;

/* Mock user base */
data users;
input user_id plan_id;
datalines;
1001 501
1002 502
1003 503
1004 504
1005 505
;
run;

/* Mock plan fee table */
data plan_fees;
input user_id plan_fee;
datalines;
1001 98
1002 128
1003 198
;
run;

/* Call the leftjoin macro */
%leftjoin(
out=user_with_fee,
table_a=users,
table_b=plan_fees,
key_a=user_id,
key_b=user_id);

proc print data=user_with_fee;
title 'Users with Plan Fee (leftjoin macro)';
run;
