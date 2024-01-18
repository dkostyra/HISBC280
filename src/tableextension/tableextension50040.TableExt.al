tableextension 50040 HIStableextension50040 extends "Reversal Entry"
{
    // #1..23
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-08  stw     153          Extend Status with Lost


    //Unsupported feature: Code Modification on "CheckJob(PROCEDURE 5025852)".

    //procedure CheckJob();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    JobLoc.Get(JobLedgEntry."Job No.");
    CheckPostingDate(
      JobLedgEntry."Posting Date",JobLedgEntry.TableCaption,JobLedgEntry."Entry No.");
    if JobLoc.Status = JobLoc.Status::Completed then
      Error(TextPSA003,JobLoc."No.");
    // Start psa04.dde
    if (JobLoc.Blocked > 0) and
    #8..18
       JobLedgEntry."In Invoice Suggestion"
    then
      Error(TextPSA005,JobLedgEntry.TableCaption,JobLedgEntry."Entry No.");
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..3
    // START KVS001.stw
    // IF JobLoc.Status = JobLoc.Status::Completed THEN
    if JobLoc.Status in [JobLoc.Status::Completed,JobLoc.Status::Lost] then
    // STOP KVS001.stw
    #5..21
    */
    //end;
}

