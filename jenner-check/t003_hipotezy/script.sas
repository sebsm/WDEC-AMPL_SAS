data new;
	infile datalines;
	input Ad $ Sales;
datalines;
display 58
display 52
display 60
display 49
display 50
display 65
display 51
display 59
paper 82
paper 65
paper 80
paper 70
paper 65
paper 66
paper 77
paper 77
people 60
people 65
people 60
people 75
people 71
people 59
people 76
people 61
radio 69
radio 80
radio 63
radio 80
radio 80
radio 74
radio 63
radio 69
;
run;
proc print data =Work.new (obs=10);
run;
data new1;
	infile datalines;
	input Ad $ Area $ Sales;
datalines;
display urban 55
display urban 58
display urban 63
display urban 67
display rural 48
display rural 47
display rural 53
display rural 49
paper urban 73
paper urban 76
paper urban 81
paper urban 73
paper rural 62
paper rural 61
paper rural 66
paper rural 75
people urban 77
people urban 74
people urban 78
people urban 78
people rural 65
people rural 63
people rural 61
people rural 59
radio urban 75
radio urban 70
radio urban 77
radio urban 84
radio rural 73
radio rural 68
radio rural 72
radio rural 67
;
run;
proc print data =Work.new1 (obs=10);
run;

PROC Sort data=Work.new;
BY Ad;
run;
PROC MEANS data=Work.new N MAX MIN NMISS MEAN;
by Ad;
run;
PROC Sort data=Work.new1;
BY Ad;
run;
PROC MEANS data=Work.new1 N MAX MIN NMISS MEAN;
by Ad;
run;
PROC Sort data=Work.new1;
BY Area;
run;
PROC MEANS data=Work.new1 N MAX MIN NMISS MEAN;
by Area;
run;

title 'Statystyki sprzedazy dla poszczegolnych typow reklamy';
proc sgplot data = Work.new;
vbox Sales/category=Ad;
xaxis display=(nolabel);
run;

proc glm data= Work.new;
class Ad;
model Sales=Ad/solution;

proc glm data= Work.new1;
class Ad Area;
model Sales=Ad Area;

