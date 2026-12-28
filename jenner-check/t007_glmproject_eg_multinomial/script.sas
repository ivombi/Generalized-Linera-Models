
*Author:Kubam Ivo
Purpose:GLM Project
Date: 1/4/2019;

*Importing data set;
data eg;
input id dose response;
if response = 2 or response = 3 then response_new = 1; *Creating a new variable to hold binary response:dead or malform = 1 and normal = 0;
else response_new = 0; 
*creating dummies for dose;
d2=0;d3=0;d4=0;
if dose = 0.75 then d2 = 1; if dose = 1.5 then d3=1;if dose=3 then d4=1;
datalines;
1 0 3
1 0 1
1 0 1
1 0 2
2 0 1
2 0 1
2 0 1
3 0 1
3 0 1
3 0 1
4 0 1
4 0 2
4 0 1
4 0 1
4 0 1
5 0 1
5 0 1
5 0 3
6 0.75 1
6 0.75 1
6 0.75 1
7 0.75 1
7 0.75 1
7 0.75 3
7 0.75 1
7 0.75 1
8 0.75 1
8 0.75 1
8 0.75 2
8 0.75 1
8 0.75 1
9 0.75 2
9 0.75 1
9 0.75 1
9 0.75 1
10 0.75 1
10 0.75 1
10 0.75 1
10 0.75 2
11 1.5 2
11 1.5 2
11 1.5 3
12 1.5 1
12 1.5 2
12 1.5 1
12 1.5 2
12 1.5 1
13 1.5 1
13 1.5 1
13 1.5 1
13 1.5 2
14 1.5 2
14 1.5 3
14 1.5 1
14 1.5 2
14 1.5 2
15 1.5 3
15 1.5 1
15 1.5 1
15 1.5 1
15 1.5 2
16 3 1
16 3 3
16 3 3
17 3 3
17 3 1
17 3 2
17 3 3
17 3 1
18 3 2
18 3 3
18 3 2
18 3 1
19 3 1
19 3 1
19 3 2
19 3 3
20 3 1
20 3 2
20 3 1
;
run;

*Printing imported dataset"
proc print data = eg;
run;

/*Baseline Logit, no clustering*/
proc logistic data = eg;
model response(ref='3')= d2 d3 d4/link=glogit aggregate=(d2 d3 d4) scale =none;
run;

/*Adjacent logit model with equal slopes, no clustering*/
proc logistic data = eg;
model response = d2 d3 d4/link=alogit aggregate=(d2 d3 d4) scale = none;
run;

/*Adjacent logit model with unequal slopes,no clustering*/
proc logistic data = eg;
model response = d2 d3 d4/link=alogit unequalslopes=(d2 d3 d4) aggregate=(d2 d3 d4) scale = none;
run;

/*Cummulative-link models*/
/*Proportional odds model, no clustering*/
proc logistic data = eg;
model response = d2 d3 d4 /aggregate link=logit scale=none;
run;

/*cummulative-probits model, no clustering*/
proc logistic data = eg;
model response = d2 d3 d4 /aggregate link=probit scale=none;
run;

/*cummulative-log-log link model, no clustering*/
proc logistic data = eg;
model response = d2 d3 d4 /aggregate link=cloglog scale=none;
run;
