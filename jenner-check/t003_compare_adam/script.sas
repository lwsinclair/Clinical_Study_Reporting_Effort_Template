/*****************************************************************************\
* Program: compare_adam.sas  (qc/adam/compare_adam.sas, focused excerpt)
* Purpose: Compare a production ADaM dataset against its independent QC copy,
*          the core of the study's QC workflow.
* Source : dominodatalab/Clinical_Study_Reporting_Effort_Template
*
* The full upstream program wraps PROC COMPARE in the s_compare macro and runs
* it library-wide (ADAM._ALL_ vs ADAMQC._ALL_), emitting a PDF summary and a
* dominostats.json dashboard file. This bundle exercises the heart of that
* workflow -- a production-vs-QC PROC COMPARE -- on the bundled ADSL pair.
* The libnames are set up by autoexec.sas (upstream: %include domino.sas).
\*****************************************************************************/

proc compare base = adam.adsl
             compare = adamqc.adsl
             listall;
    id usubjid;
run;

/* PROC COMPARE sets &sysinfo to a bitmask of the differences it found. */
%put NOTE: PROC COMPARE return code SYSINFO=&sysinfo;
