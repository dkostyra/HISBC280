report 50054 "HISUpdate Job FC Detail Line"
{
    // HIS130_tmp

    Caption = 'Update Job Forecast Detail Line';
    ProcessingOnly = true;

    dataset
    {
        dataitem("Job Forecast Detail Line"; "HISJob Forecast Detail Line")
        {

            trigger OnAfterGetRecord()
            var
                Job: Record Job;
            begin
                "Gen. Prod. Posting Group" := GetGenProdPostingGrp;
                if Job.Get("Job No.") then
                    "Responsibility Center" := Job."KVSPSAResponsibility Center";
                Modify(false);
            end;
        }
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
    }

    labels
    {
    }
}

