/** Adapted from homework_1.sas, Q3: for the FisherIris1 data only, produce a scatter plot of
sepal length vs. sepal width grouped by Species, and boxplots of sepal length and sepal width
by Species.

The original PROC IMPORTs FisherIris1.xlsx from a hardcoded path; here the same rows (a real
sample pulled from that workbook) are supplied inline via DATALINES. Two TITLE statements in
the original script (lines 54 and 60 of homework_1.sas) are missing their closing semicolons,
which is a parse error in any SAS engine (not a Jenner-specific issue) — corrected here so the
PROC SGPLOT calls themselves can run. The original's single PROC SGPLOT overlays both VBOX
statements (SepalLength and SepalWidth) with a Y2AXIS; here they are two separate PROC SGPLOT
calls, one boxplot per measurement — the boxplot content and species grouping are unchanged. **/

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

PROC sgplot data=data1;
	scatter x= SepalLength y = SepalWidth / group = species;
	title 'Scatter Plot of SepalLength & SepalWidth';
run;

PROC sgplot data=data1;
	vbox SepalLength/ category = species;
	title 'Boxplot of SepalLength by Species';
run;

PROC sgplot data=data1;
	vbox SepalWidth/ category = species;
	title 'Boxplot of SepalWidth by Species';
run;
