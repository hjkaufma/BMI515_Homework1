/** Adapted from homework_1.sas, Q1: import both Fisher Iris data sets and merge them into a
single SAS table by Species, then use PROC TABULATE to report the number of observations, the
minimum, and the maximum of the four measurements grouped by Species.

The original script uses PROC IMPORT against two hardcoded xlsx paths
(/home/u62107656/bmi515/FisherIris1.xlsx, FisherIris2.xlsx). Here the same rows (a real sample
pulled from those two workbooks) are supplied inline via DATALINES so the bundle is
self-contained; the MERGE + PROC TABULATE logic is otherwise unchanged. **/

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

DATA data2;
	length species $10;
	input species $ SepalLength SepalWidth PetalLength PetalWidth;
	datalines;
Virginica 64 28 56 22
Virginica 67 31 56 24
Virginica 63 28 51 15
Virginica 69 31 51 23
Virginica 65 30 52 20
Virginica 65 30 55 18
Virginica 58 27 51 19
Virginica 68 32 59 23
Virginica 62 34 54 23
Virginica 77 38 67 22
;
run;

proc sort data=data1; by species; run;
proc sort data=data2; by species; run;

DATA merged;
	MERGE data1 data2;
	BY species;
run;

proc tabulate data=work.merged;
	class species;
	var SepalLength SepalWidth PetalLength PetalWidth;
	table species,N SepalLength*(min max) SepalWidth*(min max) PetalLength*(min max) PetalWidth*(min max);
	title 'results';
run;
