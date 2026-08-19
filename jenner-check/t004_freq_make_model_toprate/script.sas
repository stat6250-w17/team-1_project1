* Adapted from STAT6250-01_w17-team-1_project1_data_analysis_by_WF.sas.
Original ran against AviationAccidentDatabase, built by %include-ing
STAT6250-01_w17-team-1_project1_data_preparation.sas. Network load replaced
with a small inline sample carrying the same Make / Model columns. The
PROC FREQ (noprint, out=), PROC SORT by descending Count, and the PROC
PRINT with the VAR/SUM statement combination are unmodified from the
original;

title1
"Research Question: What are the makes and models of aircraft that have the high accident or incident rate?"
;
title2
"Rationale: want to know what make and model has bad safety record in general."
;

data AviationAccidentDatabase;
	length Make $20 Model $10;
	input Make $ Model $;
	datalines;
CESSNA 172
CESSNA 172
CESSNA 172
CESSNA 150
PIPER PA18
PIPER PA22
PIPER PA28
BEECH 35
BEECH 58
CESSNA 182
CESSNA 182
MEAD RV8A
SOFTEX V-24L
PIPER PA18
CESSNA 172
;
run;

proc freq noprint data=AviationAccidentDatabase order=freq;
     tables Make * Model /out=make_model_highrate_temp;
run;
proc sort data=make_model_highrate_temp;
	by descending Count;
run;
proc print noobs data=make_model_highrate_temp(obs=10);
	var Make Model Count PERCENT;
	sum PERCENT;
run;
title;
