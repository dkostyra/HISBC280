pageextension 50243 "HISKVSPSAPostZDEHeaderSubform" extends "KVSPSAPost. ZDE-Header Subform"
{
    // #1..14
    //
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-25  stw     85           Hide Reason Absence
    layout
    {
        modify(ReasonAbsenceCode)
        {
            Description = 'KVS Visible FALSE';
            Visible = false;
        }
    }
}
