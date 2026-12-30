/* create library */
/* LIB5 points at the WORK library for the hosted run */
libname LIB5 (work);

/* import txt file - the sample rows are read inline (first 40 rows of t_dane_2.txt) */
data LIB5.t_dane_lib5;
	infile datalines dlm=";";
	input VAR1 VAR2 $ VAR3 VAR4 VAR5;
datalines;
1;s4_niep;0.8146222675;5.0868014961;16.450813699
2;s4_parz;2.725973565;-3.603970849;31.193868861
3;s4_niep;3.1552933651;-7.214194407;50.024416082
4;s4_parz;0.3813858649;-12.89701846;66.468721468
5;s4_niep;-0.080881229;-19.3591453;75.810440598
6;s4_parz;2.6444134445;2.4228930602;92.973148751
7;s4_niep;-0.610537351;22.131225312;105.89300799
8;s4_parz;2.6715910298;11.378208239;122.12484809
9;s4_niep;2.5362676897;4.7577686608;143.82061466
10;s4_parz;2.8203975623;-0.279476245;162.54225324
11;s4_niep;1.4387689365;5.4796105335;159.22784936
12;s4_parz;-0.092062327;-3.535104394;179.40613996
13;s4_niep;-0.236162589;-18.28784864;195.51915408
14;s4_parz;0.9680027324;3.1053372677;243.00295516
15;s4_niep;1.2976107953;11.97820105;241.65880207
16;s4_parz;3.2974371809;-12.10558536;237.60429598
17;s4_niep;0.9626801377;-15.16492393;262.00970147
18;s4_parz;-0.09353093;9.3403861012;265.33105678
19;s4_niep;-0.188867446;20.555662803;265.3087526
20;s4_parz;0.1765822494;0.6825960962;276.669489
21;s4_niep;0.4010662057;-11.70398826;319.59104108
22;s4_parz;1.8496487545;-18.91873781;368.55531112
23;s4_niep;0.7526067569;-5.778772888;319.13146185
24;s4_parz;3.0008210945;9.1667141463;348.57852774
25;s4_niep;2.0948538557;-2.86948319;381.07319456
26;s4_parz;0.8211543056;0.7221298035;421.38317298
27;s4_niep;0.0012113703;1.8258978368;375.80222872
28;s4_parz;-0.740789996;14.472571958;390.06146218
29;s4_niep;3.8447173763;2.1932672922;441.05543398
30;s4_parz;0.1502122209;10.223928219;428.37416991
31;s4_niep;2.1172851534;-8.836362437;491.98390788
32;s4_parz;-0.897144881;-17.24180331;461.26731502
33;s4_niep;3.1590902508;15.620899258;542.72447427
34;s4_parz;3.9350726022;11.98443887;489.03810358
35;s4_niep;0.7843590406;-1.644132587;498.29621277
36;s4_parz;0.0801894758;-0.283772088;503.62298292
37;s4_niep;1.0942013395;-3.496225514;612.34962874
38;s4_parz;-0.309135133;-11.98532464;588.00198762
39;s4_niep;2.7268083653;1.5354229187;542.82741184
40;s4_parz;-0.746535206;2.0172360647;674.18536889
;
run;

data LIB5.t_dane_lib5_2;
	set LIB5.t_dane_lib5;
run;

/* histogram VAR3 */
proc univariate data=LIB5.t_dane_lib5;
	var VAR3;
	histogram;
run;

/* VAR5 ~ VAR1 */
proc sgplot data=LIB5.t_dane_lib5;
	/*plot*/
	scatter x=VAR1 y=VAR5;
run;

/* proc means for VAR5 */
proc means data=LIB5.t_dane_lib5 N NMISS MAX MIN MEAN;
	var VAR5;
run;

/* proc means for classified data (using class) */
proc means data=LIB5.t_dane_lib5 N NMISS MAX MIN MEAN;
	var VAR5;
	class VAR2;
run;

/* proc means for classified data (using by) */
proc sort data=LIB5.t_dane_lib5 out=LIB5.t_dane_lib5_mean;
	by VAR2;
run;

proc means data=LIB5.t_dane_lib5_mean N NMISS MAX MIN MEAN;
	by VAR2;
	var VAR5;
run;

/* proc reg for even ids */
proc reg data=LIB5.t_dane_lib5;
	model VAR5=VAR1;
	where (VAR2="s4_parz");
	run;

	/* a = 40.97727, b = 14.86533 */
	/* Task 8. */
data LIB5.reg;
	set LIB5.t_dane_lib5;
	ye=40.97727+ 14.86533 * VAR1;
	where (VAR2="s4_niep");
run;

/* Task 9. */
proc sgplot data=LIB5.reg (obs=10);
	/*plot*/
	scatter x=VAR1 y=ye;
run;

proc sgplot data=LIB5.reg (obs=10);
	scatter x=VAR1 y=VAR5;
run;

proc sgplot data=LIB5.reg (obs=100);
	/*plot*/
	scatter x=VAR1 y=ye;
run;

proc sgplot data=LIB5.reg (obs=100);
	scatter x=VAR1 y=VAR5;
run;

proc sgplot data=LIB5.reg;
	/*plot*/
	scatter x=VAR1 y=ye;
run;

proc sgplot data=LIB5.reg;
	scatter x=VAR1 y=VAR5;
run;