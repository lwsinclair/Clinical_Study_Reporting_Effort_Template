/*****************************************************************************\
* Program: ADAE.sas  (prod/adam/ADAE.sas)
* Purpose: Create ADaM ADAE -- merge ADSL with adverse events, derive the
*          analysis visit window from AESTDY, then merge on exposure by visit.
* Source : dominodatalab/Clinical_Study_Reporting_Effort_Template
*
* Environment and input data are set up by autoexec.sas in this bundle.
* Upstream the libnames are defined by:  %include "/mnt/code/domino.sas";
\*****************************************************************************/

data adae;
	merge adam.adsl sdtm.ae (in = ae);
		by usubjid;
	if ae;
	if 1 <= aestdy < 13 then visitnum = 3;
	else if 13 <= aestdy < 161 then visitnum = 4;
	else if 162 <= aestdy then visitnum = 12;
run;

proc sort data = adae out = adae_s;
	by usubjid visitnum;
run;

data adam.adae;
	merge adae_s (in = ae) sdtm.ex;
	by usubjid visitnum;
	if ae;
run;

/* Show the derived analysis ADAE */
proc print data=adam.adae; run;
