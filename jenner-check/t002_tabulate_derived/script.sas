/** Adapted from homework_1.sas, Q2: for the FisherIris1 data only, define a new length variable
(average of sepal length and petal length) and a new width variable (average of sepal width and
petal width), then report mean, standard deviation, median, 1st quartile, and 3rd quartile of
the two new variables grouped by Species via PROC TABULATE.

The original PROC IMPORTs FisherIris1.xlsx from a hardcoded path; here the same rows (a real
sample pulled from that workbook) are supplied inline via DATALINES. The derived-variable DATA
step and the PROC TABULATE statement are otherwise unchanged. **/

DATA data1;
	length species $10;
	input species $ SepalLength SepalWidth PetalLength PetalWidth;
	datalines;
Setosa 50 33 14 2
Setosa 46 34 14 3
Setosa 46 36 10 2
Setosa 51 33 17 5
Setosa 55 35 13 2
Setosa 48 31 16 2
Setosa 52 34 14 2
Setosa 49 36 14 1
Setosa 44 32 13 2
Setosa 50 35 16 6
Versicolor 65 28 46 15
Versicolor 62 22 45 15
Versicolor 59 32 48 18
Versicolor 61 30 46 14
Versicolor 60 27 51 16
Versicolor 56 25 39 11
Versicolor 57 28 45 13
Versicolor 63 33 47 16
Versicolor 70 32 47 14
Versicolor 64 32 45 15
;
run;

DATA data1_dataset;
	SET data1;
	average_length = (SepalLength + PetalLength) / 2;
	average_width =  (SepalWidth + PetalWidth) / 2;
run;

proc tabulate data=data1_dataset;
	class species;
	var average_length average_width;
	table species, average_length*(mean std median q1 q3) average_width*(mean std median q1 q3);
	title 'Average of Length & Width';
run;
