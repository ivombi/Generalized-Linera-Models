*Exercise 4;
*Creating data set;

data sports;
input injury surgery count;
cards;
0 2 3
0 1 2
1 2 7
1 1 1
;
run;
proc corr data = sports;
var injury surgery;
freq count;
run;

proc freq data = sports;
tables injury*surgery/relrisk;
weight count;
run;

