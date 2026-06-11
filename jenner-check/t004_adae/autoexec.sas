/* ============================================================================
   Bundle setup (replaces the env-var-driven domino.sas autoexec).
   Libnames point at the working directory; mock ADAM.ADSL, SDTM.AE (adverse
   events) and SDTM.EX (exposure) in the CDISC pilot (Xanomeline) shape that
   ADAE.sas merges and visit-windows.
   ============================================================================ */
options obs=100;

libname adam ".";
libname sdtm ".";

data adam.adsl;
  length usubjid $20 actarm $24 age 8;
  infile datalines dlm='|'; input usubjid $ actarm $ age;
  datalines;
01-701-1015|Placebo|63
01-701-1028|Xanomeline High Dose|71
01-701-1033|Xanomeline Low Dose|74
;
run;

data sdtm.ae;
  length usubjid $20 aedecod $40 aesoc $40 aestdy 8;
  infile datalines dlm='|'; input usubjid $ aedecod $ aesoc $ aestdy;
  datalines;
01-701-1015|HEADACHE|Nervous system disorders|5
01-701-1015|NAUSEA|Gastrointestinal disorders|40
01-701-1028|DIZZINESS|Nervous system disorders|170
01-701-1033|RASH|Skin disorders|12
;
run;

data sdtm.ex;
  length usubjid $20 exdose 8 visitnum 8;
  infile datalines dlm='|'; input usubjid $ exdose visitnum;
  datalines;
01-701-1015|0|3
01-701-1015|0|4
01-701-1028|81|12
01-701-1033|54|3
;
run;
