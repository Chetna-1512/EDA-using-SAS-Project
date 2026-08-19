/* Adapted from Med_App_Program.sas (Chetna-1512/EDA-using-SAS-Project)
   Original question: "Is there an effect of Age if the patient will
   turn up for their appointment or not?" The PROC UNIVARIATE call
   below (CLASS show, histogram age with overlay) is copied unmodified
   from the source script. Feeding data is an inline DATALINES block
   with the same Show(0/1) x Age shape the cleaned EDA dataset carries. */

data eda;
	input Show Age;
	datalines;
1 62
1 56
1 62
1 8
1 56
1 76
0 23
0 39
1 21
1 19
1 30
0 29
1 22
1 28
1 54
1 15
1 50
0 40
1 30
1 45
1 33
0 41
1 19
1 60
0 27
1 44
0 33
1 58
1 12
0 66
;
run;

*Is there an effect of Age if the patient will turn up for their appointment or not?;
proc univariate data=eda;
	class show;
	var age;
	histogram age/ overlay;
run;
