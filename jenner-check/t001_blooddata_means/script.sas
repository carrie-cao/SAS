/*read data */
data mylib.blood;
infile datalines;
input pid gender$ blood_type$ age_group$ rbc chole;
datalines;
1    Female AB Young 7710   7.4  258
2    Male   AB Old   6560   4.7  .
3    Male   A  Young 5690   7.53 184
4    Male   B  Old   6680   6.85 .
5    Male   A  Young .      7.72 187
6    Male   A  Old   6140   3.69 142
7    Female A  Young 6550   4.78 290
8    Male   O  Old   5200   4.96 151
9    Male   O  Young .      5.66 311
10   Female O  Young 7710   5.55 .
11   Male   B  Young .      5.62 152
12   Female O  Young 7410   5.85 241
13   Male   O  Young 5780   4.37 .
14   Female O  Old   5590   6.94 152
15   Female A  Old   6520   6.03 217
16   Female O  Young 7210   5.17 193
17   Male   A  Old   .      5.63 .
18   Male   O  Old   6410   6.02 224
19   Female A  Old   6360   3.74 211
20   Male   A  Young 7580   5.13 179
21   Female A  Old   7150   6.35 200
22   Female A  Young 8710   5.12 211
23   Female O  Young 7660   4.91 .
24   Female B  Young 8280   6.14 .
25   Female AB Old   7480   4.7  183
26   Male   O  Young 8320   4.74 186
27   Female A  Old   8020   5.03 182
28   Female A  Old   7040   3.8  .
29   Female A  Young 7890   7.54 178
30   Male   O  Young 7490   7.24 227
;
run;
proc print data=mylib.blood;
run;
proc means data=mylib.blood;
run;

/*
PROC MEANS Option            Statistic Produced
N                            Number of non-missing values
NMISS                        Number of missing values
MEAN                         Mean or Average
SUM                          Sum of the values
MIN                          Minimum (non-missing) value
MAX                          Maximum value
MEDIAN                       Median value
STD                          Standard deviation
VAR                          Variance

*/

/*Adding a VAR*/
title "Selected Statistics Using PROC MEANS";
proc means data=mylib.blood n nmiss mean median
min max maxdec=1 var;
var  RBC chole;
run;
title "CLASS Statement";
proc means data=mylib.blood n nmiss mean median
min max maxdec=2;
class Gender;
var RBC chole;
run;


/*summary data*/
proc means data=mylib.blood ;
var RBC chole;
output out = my_summary 
mean = RBC chole;
run;
title "SUMMARY";
proc print data=my_summary noobs;
run;
/*Output more*/
proc means data=mylib.blood noprint;
var RBC chole;
output out = many_stats(drop=_type_ _freq_)
mean = M_RBC M_chole
n = N_RBC N_chole
nmiss = Miss_RBC Miss_chole
median = Med_RBC Med_chole;
run;
proc print data= many_stats;
run;

/*AUTONAME*/
proc means data=my.blood noprint;
var RBC chole;
output out = many_stats
mean =
n =
nmiss =
median = / autoname;
run;
proc print data= many_stats;
run;
/*two CLASS variables */
proc means data=mylib.blood ;
class Gender Age_Group;
var RBC chole;
output out = summary
mean =
n = / autoname;
run;
proc print data= summary ;
run;

/*different statistics for each variable*/
proc means data=mylib.blood  ;
class Gender Age_Group;
output out = summary2
mean(RBC chole) =
n(RBC ) =
median(Chole) = / autoname
 ;
run;
proc print data= summary2 ;
run;


