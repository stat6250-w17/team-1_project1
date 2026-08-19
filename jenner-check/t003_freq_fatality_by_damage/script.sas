* Adapted from STAT6250-01_w17-team-1_project1_data_analysis_by_MG.sas.
Original ran against AviationAccidentDatabase, built by %include-ing
STAT6250-01_w17-team-1_project1_data_preparation.sas (which also defines the
$Fatality_bins format used below). Network load replaced with a small inline
sample carrying the same Injury_Severity / Aircraft_Damage / Amateur_Built
columns. The PROC FORMAT, both PROC FREQ two-way tables (Injury_Severity by
Amateur_Built, and Injury_Severity by Aircraft_Damage with norow/nocol), and
the format statements applying $Fatality_bins are unmodified from the
original;

proc format;
	value $Fatality_bins
		"NON-FATAL"
		="NON-FATAL"
		other
		="FATAL"
	;

data AviationAccidentDatabase;
	length Injury_Severity $20 Aircraft_Damage $20 Amateur_Built $3;
	input Injury_Severity $ Aircraft_Damage $ Amateur_Built $;
	datalines;
NON-FATAL SUBSTANTIAL NO
FATAL(4) SUBSTANTIAL NO
NON-FATAL SUBSTANTIAL NO
NON-FATAL SUBSTANTIAL YES
FATAL(2) DESTROYED NO
NON-FATAL MINOR NO
FATAL(1) SUBSTANTIAL YES
NON-FATAL SUBSTANTIAL NO
FATAL(3) DESTROYED NO
NON-FATAL SUBSTANTIAL NO
NON-FATAL DESTROYED YES
FATAL(1) DESTROYED NO
;
run;

title1 "Research Question:What proportion of accidents from amateur built
aircraft resulted in a fatality and how does it compare to non amateur
built aircraft?";

title2 "Rationale: This will help identify if amateur built aircraft need
additional safe guards or regulations in an attempt to reduce fatalities.";

proc freq data=AviationAccidentDatabase order=freq;
	tables Injury_Severity*Amateur_Built;
	format Injury_Severity $Fatality_bins.;
run;
title;

title1 "Research Question: What is the porportion of fatal and non-fatal
injury severity depending on aircraft damage?";

title2 "Rationale: To better understand the likelihood of survival or injury
based on the amount of damage that is inflicted on the aircraft.";

proc freq data=AviationAccidentDatabase order=freq;
    tables Injury_Severity*Aircraft_Damage
    / norow nocol;
    format Injury_Severity $Fatality_bins.;
run;
title;
