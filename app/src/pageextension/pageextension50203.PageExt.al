pageextension 50203 HISPSAProjectManagerActivit extends KVSPSAProjectManagerActivit
{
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
