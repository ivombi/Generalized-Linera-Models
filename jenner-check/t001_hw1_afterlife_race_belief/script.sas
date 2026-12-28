*Solution for Homework one GLM;
*Question One;
*Creating the Race and opinion after life data set;

DATA afterlife;
input race $ believe $ count;
cards;
white yes 621
white no 239
black yes 89
black no 42
;
run;

*Printing data set;
proc print data = afterlife;

*Calculating risk difference or difference in proportion;
proc freq data = afterlife order=data ;
tables race*believe/riskdiff alpha= 0.1 ;
weight count;
run;


*Calculating Relative Risk ratio;
proc freq data = afterlife order=data;
tables race*believe/relrisk alpha= 0.1;
weight count;
run;

*Calculating chisqaure;
proc freq data = afterlife;
tables race*believe/expected chisq measures;
weight count;
run;

