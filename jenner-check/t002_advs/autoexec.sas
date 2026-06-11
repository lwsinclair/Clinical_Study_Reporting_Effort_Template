/* ============================================================================
   Bundle setup (replaces the env-var-driven domino.sas autoexec).
   Libnames point at the working directory so the program runs standalone.
   ============================================================================ */
options obs=100;

libname sdtm ".";
libname adam ".";

/* --------------------------------------------------------------------------
   Mock ADAM.ADSL (subject-level) and SDTM.VS (vital signs) in the CDISC
   pilot (Xanomeline) shape that ADVS.sas merges by USUBJID.
   -------------------------------------------------------------------------- */
data adam.adsl;
  length usubjid $20 actarm $24 sex $1 age 8;
  infile datalines dlm='|';
  input usubjid $ actarm $ age sex $;
  datalines;
01-701-1015|Placebo|63|F
01-701-1028|Xanomeline High Dose|71|M
01-701-1033|Xanomeline Low Dose|74|F
01-701-1047|Placebo|85|F
;
run;

data sdtm.vs;
  length usubjid $20 vstestcd $8 vstest $24 vsstresn 8 visitnum 8;
  infile datalines dlm='|';
  input usubjid $ vstestcd $ vstest $ vsstresn visitnum;
  datalines;
01-701-1015|SYSBP|Systolic|128|3
01-701-1015|DIABP|Diastolic|78|3
01-701-1015|PULSE|Pulse Rate|66|3
01-701-1028|SYSBP|Systolic|145|4
01-701-1028|DIABP|Diastolic|95|4
01-701-1028|PULSE|Pulse Rate|58|4
01-701-1033|SYSBP|Systolic|118|3
01-701-1033|PULSE|Pulse Rate|72|12
01-701-1047|SYSBP|Systolic|88|4
01-701-1047|DIABP|Diastolic|55|4
;
run;
