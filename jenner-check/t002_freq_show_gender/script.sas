/* Adapted from Med_App_Program.sas (Chetna-1512/EDA-using-SAS-Project)
   Original question: "Is gender related to whether a patient will be
   there at the scheduled appointment or not?" The PROC FREQ call below
   is copied unmodified from the source script. Feeding data is an
   inline DATALINES block matching the cleaned EDA dataset's shape
   (Show recoded to 1/0, Gender kept as-is), standing in for the
   Kaggle-derived import + cleaning steps upstream in the pipeline. */

data eda;
	length Gender $1;
	input Show Gender $ Age;
	datalines;
1 F 62
1 M 56
1 F 62
1 F 8
1 F 56
1 F 76
0 F 23
0 F 39
1 F 21
1 F 19
1 F 30
0 M 29
1 F 22
1 M 28
1 F 54
1 F 15
1 M 50
0 F 40
1 F 30
1 F 45
1 M 33
0 M 41
1 F 19
1 F 60
0 F 27
;
run;

*Is gender related to whether a patient will be there at the scheduled appointment or not?;
ods graphics on;
proc freq data=eda;
tables show*gender/
	plots=freqplot(twoway=stacked);
run;
ods graphics off;
