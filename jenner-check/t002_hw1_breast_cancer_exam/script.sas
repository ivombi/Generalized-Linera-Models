*Exercise Two;

*Creating the data set;

data breast_cancer;
input test $ score detect $ count;
cards;
never 0 notlikely 13
never 0 somewhatlikey 77
never 0 verylikely 144
overoneyearago 1 notlikely 4
overoneyearago 1 somewhatlikey 16
overoneyearago 1 verylikely 54
withinpasttwoyear 2 notlikely 1
withinpasttwoyear 2 somewhatlikey 12
withinpasttwoyear 2 verylikely 91
;
run;

proc print data = breast_cancer;

*Calculating chis square and likelihood ratio ;
proc freq data = breast_cancer;
tables test*detect/expected chisq;
weight count;
run;

*Calculating M2 test ;

proc freq data = breast_cancer;
tables test*detect/expected chisq cmh measures scorout;
weight count;
run;


