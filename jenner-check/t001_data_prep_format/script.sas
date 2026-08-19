* Adapted from STAT6250-01_w17-team-1_project1_data_preparation.sas.
Original loaded the NTSB Aviation Accident Database via PROC HTTP from a
now-dead filebin.ca mirror of http://app.ntsb.gov/aviationquery/Download.ashx.
That network load is replaced below with a small inline sample carrying the
same columns (Event_Id, Injury_Severity, Aircraft_Damage, Amateur_Built,
Broad_Phase_of_Flight, Weather_Condition, ...) and the same real category
values (e.g. "Fatal(4)", "Non-Fatal", "Substantial", "VMC") found in the
original AviationAccidentDatabase.csv. Everything after the load - the
$Fatality_bins format, the uppercase-all-character-variables array loop, and
the retain/keep analytic dataset build - is unmodified from the original;
;

proc format;
	value $Fatality_bins
		"NON-FATAL"
		="NON-FATAL"
		other
		="FATAL"
	;

* stand-in for the PROC HTTP + PROC IMPORT load of AviationAccidentDatabase.csv;
data Avi_Data;
	length Event_Id $20 Injury_Severity $20 Aircraft_Damage $20
	       Amateur_Built $3 Broad_Phase_of_Flight $15 Weather_Condition $5
	       Make $20 Model $10 Airport_Name $30 Location $30 Country $20
	       Purpose_of_Flight $20;
	input Event_Id $ Injury_Severity $ Aircraft_Damage $ Amateur_Built $
	      Broad_Phase_of_Flight $ Weather_Condition $ Make $ Model $
	      Airport_Name $ Location $ Country $ Purpose_of_Flight $
	      Total_Fatal_Injuries Total_Minor_Injuries Total_Serious_Injuries
	      Total_Uninjured Number_of_Engines Latitude Longitude;
	datalines;
20170103X43747 Non-Fatal Substantial No CRUISE VMC SOFTEX V-24L N/A Paradise UnitedStates Personal 0 0 2 0 1 0 0
20161230X55950 Fatal(4) Substantial No CRUISE VMC CESSNA 182 N/A Dabob UnitedStates Personal 4 0 0 0 1 47.82 -122.79
20161229X93022 Non-Fatal Substantial No LANDING VMC PIPER PA22 N/A Piedmont UnitedStates Personal 0 0 0 1 1 0 0
20161227X80237 Non-Fatal Substantial Yes TAKEOFF VMC MEAD RV8A FARMINGTONRGNL Farmington UnitedStates Personal 0 1 1 0 1 37.76 -90.43
20161220X11223 Fatal(2) Destroyed No APPROACH IMC BEECH 35 MERRILLFIELD Anchorage UnitedStates Business 2 0 0 0 2 61.21 -149.9
20161215X33445 Non-Fatal Minor No TAXI VMC CESSNA 172 CENTENNIAL Denver UnitedStates Instructional 0 0 1 1 1 39.57 -104.85
20161210X55667 Fatal(1) Substantial Yes MANEUVERING VMC PIPER PA18 VANNUYS LosAngeles UnitedStates Personal 1 0 0 0 1 34.21 -118.49
20161205X77889 Non-Fatal Substantial No LANDING UNK CESSNA 150 FALCONFIELD Mesa UnitedStates Instructional 0 0 0 2 1 33.42 -111.73
20161130X99001 Fatal(3) Destroyed No CRUISE IMC BEECH 58 N/A Boone UnitedStates AerialApplication 3 0 0 0 2 0 0
20161125X22334 Non-Fatal Substantial No STANDING VMC CESSNA 172 NORTHLASVEGAS LasVegas UnitedStates Personal 0 0 0 3 1 36.21 -115.19
;
run;

data Avi_Data1;
  set Avi_Data;
/* this array groups all the character variables together into one array*/
  array vars(*) _character_;
  do i=1 to dim(vars);
/*use the UPCASE function to uppercase each value*/
    vars(i)=upcase(vars(i));
  end;
  drop i;
run;

* Build analytic dataset AviationAccidentDatabase based on Avi_Data file filtering
out items which would not be needed for analysis;
data AviationAccidentDatabase;
    retain
        Aircraft_Damage
		Airport_Name
		Amateur_Built
		Broad_Phase_of_Flight
		Country
		Event_Date
		Injury_Severity
		Latitude
		Location
		Longitude
		Make
		Model
		Number_of_Engines
		Purpose_of_Flight
		Total_Fatal_Injuries
		Total_Minor_Injuries
		Total_Serious_Injuries
		Total_Uninjured
		Weather_Condition
    ;
    keep
        Aircraft_Damage
		Airport_Name
		Amateur_Built
		Broad_Phase_of_Flight
		Country
		Event_Date
		Injury_Severity
		Latitude
		Location
		Longitude
		Make
		Model
		Number_of_Engines
		Purpose_of_Flight
		Total_Fatal_Injuries
		Total_Minor_Injuries
		Total_Serious_Injuries
		Total_Uninjured
		Weather_Condition
    ;
    set Avi_Data1;
run;

proc print data=AviationAccidentDatabase;
	format Injury_Severity $Fatality_bins.;
run;
