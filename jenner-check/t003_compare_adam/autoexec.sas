/* ============================================================================
   Bundle setup (replaces the env-var-driven domino.sas autoexec).
   The QC workflow compares production ADaM datasets (ADAM library) against the
   independently-programmed QC copies (ADAMQC library) with PROC COMPARE. Here
   both libraries point at the working directory and carry mock ADSL datasets
   that differ in one value, so the compare surfaces a real discrepancy.
   ============================================================================ */
options obs=100;

libname adam   "./adam";
libname adamqc "./adamqc";

/* Production ADSL */
data adam.adsl;
  length usubjid $20 actarm $24 age 8 sex $1;
  infile datalines dlm='|';
  input usubjid $ actarm $ age sex $;
  datalines;
01-701-1015|Placebo|63|F
01-701-1023|Placebo|64|M
01-701-1028|Xanomeline High Dose|71|M
01-701-1033|Xanomeline Low Dose|74|F
01-701-1047|Placebo|85|F
;
run;

/* Independent QC ADSL -- one AGE value intentionally differs (subject 1028) */
data adamqc.adsl;
  length usubjid $20 actarm $24 age 8 sex $1;
  infile datalines dlm='|';
  input usubjid $ actarm $ age sex $;
  datalines;
01-701-1015|Placebo|63|F
01-701-1023|Placebo|64|M
01-701-1028|Xanomeline High Dose|72|M
01-701-1033|Xanomeline Low Dose|74|F
01-701-1047|Placebo|85|F
;
run;
