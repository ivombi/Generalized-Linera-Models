*Exercise Three;
*Creating Data set;
* Scores are coded as 1 2 3 4 5 ;
data maternalalcohol;
input  malform alcohol counts;
cards;
0 1 17066
0 2 14464
0 3 788
0 4 126
0 5 37
1 1 28 
1 2 38
1 3 5 
1 4 1 
1 5 1 
;
run;
proc print data = maternalalcohol;
run;


proc corr data = maternalalcohol;
var alcohol malform;
freq counts;
run; *Correlation of 0.0003;

proc freq data = maternalalcohol; 
tables alcohol*malform/chisq cmh1 measures scorout;
weight counts;
run; *Results shows that Likelihood Ratio Chi-Square with 4df, value of  12.0708 and p value of 0.0168. While Mantel-Haenszel Chi-Square with 1df, value of  12.8416 and p value of 0.0003. Both test having almost equal values. Manner in which score was coded didn't really affect values. Correlation of 0.0003 between variables was significant; 

* Scores are coded as 0,0.5,1.5,4,8 ;
data maternalalcohol2;
input  malform alcohol counts;
cards;
0 0 17066
0 0.5 14464
0 1.5 788
0 4 126
0 8 37
1 0 28 
1 0.5 38
1 1.5 5 
1 4 1 
1 8 1 
;
run;
proc print data = maternalalcohol2;
run;

proc corr data = maternalalcohol2;
var alcohol malform;
freq counts;
run;*Correlation is 0.0244. Higher than previous method of scoring; 


proc freq data = maternalalcohol2;
tables alcohol*malform/chisq cmh1 measures scorout;
exact MHCHI;
weight counts;
run; 

