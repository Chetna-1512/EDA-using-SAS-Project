/* Adapted from Med_App_Program.sas (Chetna-1512/EDA-using-SAS-Project)
   Original question: "Is the time difference between the scheduling
   and appointment related to whether a patient will show up for an
   appointment or not?" The day_diff bucketing DATA step and the two
   PROC FREQ calls below are copied unmodified from the source script.
   Feeding data is an inline DATALINES block carrying Show and a
   precomputed day_diff, standing in for the upstream date-part
   extraction (Schld_date/Apt_date) earlier in the pipeline. */

data eda;
	input Show day_diff;
	datalines;
1 0
1 0
1 2
0 5
1 1
1 3
0 9
1 0
1 16
0 20
1 4
1 1
0 12
1 0
1 2
0 6
1 18
1 0
0 3
1 1
1 22
0 8
1 0
1 5
0 14
;
run;

*Is the time difference between the scheduling and appointment related
to whether a patient will show up for an appointment or not?;
data day_cat;
set eda;
length day_diff2 $ 16;
if day_diff <= 0 then day_diff2 = 'Same Day';
else if day_diff <= 4 then day_diff2 = 'Few Days';
else if day_diff > 4 and day_diff <= 15 then day_diff2 = 'More than 4';
else day_diff2 = 'More than 15';
run;

proc freq data=day_cat;
tables day_diff2/nocum;
run;

ods graphics on;
proc freq data=day_cat;
tables show*day_diff2 /plots=freqplot(twoway=cluster);
run;
ods graphics off;
