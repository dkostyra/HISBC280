report 50054 "HISUpdate Job FC Detail Line"
{
    ApplicationArea = All;
    UsageCategory = None;
    // HIS130_tmp

    Caption = 'Update Job Forecast Detail Line';
    ProcessingOnly = true;

    dataset
    {
        dataitem("Job Forecast Detail Line"; HISJobForecastDetailLine)
        {
            trigger OnAfterGetRecord()
            var
                Job: Record Job;
            begin
                "Gen. Prod. Posting Group" := GetGeneralProductPostingGroup();
                if Job.Get("Job No.") then
                    "Responsibility Center" := Job."KVSPSAResponsibility Center";
                Modify(false);
            end;
        }
    }

    labels { }
}
