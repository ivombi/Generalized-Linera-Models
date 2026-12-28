*Creating Byssinosis data set;

data byssinosis;
input smoke dusty diseased count;
cards;
0 1 1 81
0 1 0 364
0 0 1 37
0 0 0 2696
1 1 1 18
1 1 0 196
1 0 1 24
1 0 0 1988
run;

*Testing if smoke is a confounder;

*smoke vs dust;
proc freq data= byssinosis;
tables smoke*dusty/relrisk;
weight count;
run; *Results gives an OR of 0.6532 which indicates a dependency between smoke and dust;

*smoke vs disease;
proc freq data= byssinosis;
tables smoke*diseased/relrisk;
weight count;
run; *Results gives an OR of 0.4987 which indicates a dependency between smoke and diseased.The odds of not been diseased for those not smoking is 0.4987 lower than those who smoke. Indirectly Those who smoke have a higher chance of been diseased ;

*Interpretation: smoke is a confounder because it is associtated with dust and diseased;

*Also we can test for confounding by comparing marginal vs partial OR;
*Partial OR;
proc freq data = byssinosis;
tables smoke*dusty*diseased/relrisk;
weight count;
run; * results: OR for dusty vs diseased for smoke yes is 7.6071 and for smoke No is 16.2144;

*Marginal OR;
proc freq data = byssinosis;
tables dusty*diseased/relrisk;
weight count;
run; *Results: OR for dusty and diseased without controlling for smoke is 13.5748;
