* Adapted from STAT6250-01_w17-team-1_project1_data_analysis_by_MD.sas.
Original ran against AviationAccidentDatabase, built by %include-ing
STAT6250-01_w17-team-1_project1_data_preparation.sas, which loaded the NTSB
Aviation Accident Database over the network. Replaced here with a small
inline sample carrying the same Model / Total_Fatal_Injuries / Total_Minor_
Injuries / Total_Serious_Injuries / Total_Uninjured columns the original
script consumes. The PROC SORT, the two PROC SQL steps computing the
fatality percentage per plane Model, and the PROC PRINT are unmodified from
the original;

title1 "Research Question: Which plane models have the least number of
fatalities when in an Accident.";

title2 "Rationale: This would help identify the safest type of plane to ride
in for survivability purposes.";

data AviationAccidentDatabase;
	length Model $10;
	input Model $ Total_Fatal_Injuries Total_Minor_Injuries
	      Total_Serious_Injuries Total_Uninjured;
	datalines;
182 4 0 0 0
182 0 0 1 2
172 0 0 0 3
172 0 1 0 2
PA22 0 0 0 1
PA22 1 0 1 0
V-24L 0 0 2 0
RV8A 0 1 1 0
35 2 0 0 0
58 3 0 0 0
PA18 1 0 0 0
150 0 0 0 2
;
run;

proc sort data=AviationAccidentDatabase out=work.AviationInfo;
    by Model;
run;

proc sql;
    create table Aviation_Processing as
    select Model,
    COALESCE(sum(Total_Fatal_Injuries),0) as tfi,
    COALESCE(sum(Total_Minor_Injuries),0) as tmi,
    COALESCE(sum(Total_Serious_Injuries),0) as tsi,
    COALESCE(sum(Total_Uninjured),0) as tui
    from work.AviationInfo
    where Model is not missing
    group by Model;
run;

proc sql;
    create table Aviation_Processing_2 as (
    select Model,
    tfi/(tmi + tsi + tui + tfi)*100 as fatality_percentage
    from work.Aviation_Processing
    where (tmi + tsi + tui + tfi) > 0
    )
    order by fatality_percentage asc;
run;

proc print data=work.Aviation_Processing_2;
run;

title;
