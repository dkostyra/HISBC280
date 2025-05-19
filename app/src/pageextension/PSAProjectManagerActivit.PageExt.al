pageextension 50203 HISPSAProjectManagerActivit extends KVSPSAProjectManagerActivit
{
    layout
    {
        addlast(MyJobsasJobManager)
        {
            field(HISFieldsWithoutForecast; Rec.HISFieldsWithoutForecast)
            {
                ApplicationArea = All;
                DrillDownPageId = "Job List";
            }
        }
        addafter(CompletedJobsasPM)
        {
            field(HISLostJobsAsPM; Rec.HISLostJobsAsPM)
            {
                ApplicationArea = All;
                DrillDownPageId = "Job List";
            }
        }
    }
}
