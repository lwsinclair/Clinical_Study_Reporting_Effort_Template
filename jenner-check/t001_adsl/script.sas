/*****************************************************************************\
* Program: ADSL.sas  (prod/adam/ADSL.sas)
* Purpose: Create ADaM ADSL dataset from SDTM.DM
* Source : dominodatalab/Clinical_Study_Reporting_Effort_Template
*
* Environment and input data are set up by autoexec.sas in this bundle.
* Upstream the libnames are defined by:  %include "/mnt/code/domino.sas";
\*****************************************************************************/

data adam.adsl;
	set sdtm.dm;
run;

/* Show the resulting ADSL */
proc print data=adam.adsl; run;
