/*****************************************************************************\
* Program: ADVS.sas  (prod/adam/ADVS.sas)
* Purpose: Create ADaM ADVS by merging ADSL with SDTM.VS
* Source : dominodatalab/Clinical_Study_Reporting_Effort_Template
*
* Environment and input data are set up by autoexec.sas in this bundle.
* Upstream the libnames are defined by:  %include "/mnt/code/domino.sas";
\*****************************************************************************/

data adam.advs;
	merge adam.adsl sdtm.vs (in = v);
		by usubjid;
	if v;
run;

/* Show the resulting ADVS */
proc print data=adam.advs; run;
