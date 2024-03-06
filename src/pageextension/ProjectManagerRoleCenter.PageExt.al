pageextension 50206 "HISProject Manager Role Center" extends "Project Manager Role Center"
{
    // #1..49
    //
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-26  stw     153          New Action for Jobs with Status Lost
    actions
    {
        addafter(Jobs)
        {
            action(HISLost)
            {
                ApplicationArea = All;
                Caption = 'Lost';
                Description = 'KVS New';
                RunObject = page "Job List";
                // ToDo : Job Status
                //RunPageView = WHERE(Status = FILTER(Lost));
            }
        }
    }
}
