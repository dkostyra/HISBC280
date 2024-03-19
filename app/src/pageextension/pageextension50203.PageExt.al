pageextension 50203 HISpageextension50203 extends KVSPSAProjectManagerActivit
{
    // #1..53
    //
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-26  stw     153          Add new "Lost Jobs"-Stack
    layout
    {
        addafter(CompletedJobsasPM)
        {
            field("HISLost Jobs as PM"; Rec."HISLost Jobs as PM")
            {
                ApplicationArea = All;
                DrillDownPageId = "Job List";
            }
        }
    }
}
