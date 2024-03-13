pageextension 50242 "HISKVSPSAZDE-Header Subform" extends "KVSPSAZDE-Header Subform"
{
    // #1..15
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
