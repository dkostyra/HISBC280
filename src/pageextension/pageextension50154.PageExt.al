pageextension 50154 HISpageextension50154 extends "Job Project Manager RC"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-30  stw     153          Add Action for Lost Jobs
    actions
    {
        addafter(JobsCompleted)
        {
            action(HISJobsLost)
            {
                Caption = 'Lost';
                Description = 'KVS New';
                RunObject = Page "Job List";
                ApplicationArea = All;
                // ToDo : Job Status Filter
                //RunPageView = WHERE (Status = FILTER (Lost));
            }
        }
    }
}

