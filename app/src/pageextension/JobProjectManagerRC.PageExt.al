pageextension 50154 "HISJob Project Manager RC" extends "Job Project Manager RC"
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
                ApplicationArea = All;
                Caption = 'Lost';
                Description = 'KVS New';
                RunObject = page "Job List";
                // ToDo : Job Status Filter
                //RunPageView = WHERE (Status = FILTER (Lost));
            }
        }
    }
}
