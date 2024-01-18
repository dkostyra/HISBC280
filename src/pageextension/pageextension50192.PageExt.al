pageextension 50192 HISpageextension50192 extends "Job Statistics PSA"
{
    // #1..38
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-26  stw     77           Add Forecast Value, FC value for Job Progress Calculation
    layout
    {
        modify(JobProgress)
        {

            //Unsupported feature: Property Insertion (DecimalPlaces) on "JobProgress(Control 5025961)".

            Description = 'KVS Add Decimalplaces';
        }
        addafter("Budget (LCY)")
        {
            field(HISForecastTotalCostLCY; ForecastTotalCostLCY)
            {
                AutoFormatType = 1;
                Caption = 'Forecast Total Cost (LCY)';
                Description = 'KVS New';
                Editable = false;
            }
        }
        addafter(Control5025970)
        {
            field(HISControl50002; Text000)
            {
                Description = 'KVS New';
                Visible = false;
            }
        }
        addafter(Control5025972)
        {
            field(HISControl50001; Text000)
            {
                Description = 'KVS New';
                Visible = false;
            }
        }
        addafter(Control5025974)
        {
            field(HISControl50003; Text000)
            {
                Description = 'KVS New';
                Visible = false;
            }
        }
    }

    var
        _KVSV_: Boolean;
        ForecastTotalCostLCY: Decimal;


        //Unsupported feature: Code Modification on "OnAfterGetRecord".

        //trigger OnAfterGetRecord()
        //>>>> ORIGINAL CODE:
        //begin
        /*
        //start psa06.mr  Transfered form OnOpenPage
        CalcFields("Active Job Budget Name","Active Version No.");
        if "Active Job Budget Name" <> '' then begin
        #4..136

        if PSAJobBudgetTotalCost[4] <> 0 then
          JobProgress := Round(ProgressAmount * 100 / PSAJobBudgetTotalCost[4]);
        "Earned Value" := 0;
        "Cost Variance" := 0;
        "Cost Variance percentage" := 0;
        #143..158
        CostVarianceOnFormat;
        CostVariance37OnFormat;
        CostEfficiencyOnFormat;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..139
        // START KVS001.stw
        JobProgress := GetJobProgressFromPSPLine;
        // STOP KVS001.stw
        #140..161
        */
        //end;

    local procedure _KVSF_()
    begin
    end;

    local procedure GetJobProgressFromPSPLine(): Decimal
    var
        PSAJobPSPLineLoc: Record "PSA Job PSP Line";
    begin
        // START KVS001.stw
        PSAJobPSPLineLoc.Reset;
        PSAJobPSPLineLoc.SetRange("Job No.", "No.");
        PSAJobPSPLineLoc.SetRange(Active, true);
        PSAJobPSPLineLoc.SetRange(Type, PSAJobPSPLineLoc.Type::"Work Package");
        PSAJobPSPLineLoc.CalcSums("Total Cost (LCY) FC");
        ForecastTotalCostLCY := PSAJobPSPLineLoc."Total Cost (LCY) FC";
        if ForecastTotalCostLCY = 0 then begin
            exit(0);
        end;
        exit(JobUsageTotalCost[4] / ForecastTotalCostLCY * 100);
        // STOP KVS001.stw
    end;
}

