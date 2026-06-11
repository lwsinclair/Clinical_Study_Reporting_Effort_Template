/* ============================================================================
   Bundle setup (replaces the env-var-driven domino.sas autoexec).
   The upstream domino.sas derives the SDTM/ADAM libnames from Domino platform
   environment variables. Here the libnames point at the working directory so
   the program runs standalone.
   ============================================================================ */
options obs=100;

libname sdtm ".";
libname adam ".";

/* --------------------------------------------------------------------------
   Mock SDTM.DM in the CDISC pilot (Xanomeline) shape that ADSL.sas reads.
   -------------------------------------------------------------------------- */
data sdtm.dm;
  length usubjid $20 actarm $24 sex $1 age 8;
  infile datalines dlm='|';
  input usubjid $ actarm $ age sex $;
  datalines;
01-701-1015|Placebo|63|F
01-701-1023|Placebo|64|M
01-701-1028|Xanomeline High Dose|71|M
01-701-1033|Xanomeline Low Dose|74|F
01-701-1034|Xanomeline High Dose|77|F
01-701-1047|Placebo|85|F
01-701-1057|Xanomeline Low Dose|59|F
01-701-1097|Xanomeline High Dose|68|M
01-701-1111|Xanomeline Low Dose|82|F
01-701-1115|Placebo|52|M
;
run;
