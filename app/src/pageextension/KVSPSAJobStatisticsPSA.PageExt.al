pageextension 50192 "HISKVSPSAJob Statistics PSA" extends "KVSPSAJob Statistics PSA"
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
        // modify(JobProgressCtrlrogress)
        // {
        //     //Unsupported feature: Property Insertion (DecimalPlaces) on "JobProgress(Control 5025961)".

        //     Description = 'KVS Add Decimalplaces';
        // }
        addafter(BudgetLCY)
        {
            field(HISForecastTotalCostLCY; ForecastTotalCostLCY)
            {
                ApplicationArea = All;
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
                ApplicationArea = All;
                Description = 'KVS New';
                Visible = false;
            }
        }
        addafter(Control5025972)
        {
            field(HISControl50001; Text000)
            {
                ApplicationArea = All;
                Description = 'KVS New';
                Visible = false;
            }
        }
        addafter(Control5025974)
        {
            field(HISControl50003; Text000)
            {
                ApplicationArea = All;
                Description = 'KVS New';
                Visible = false;
            }
        }
    }

    var
        ForecastTotalCostLCY: Decimal;
        Text000: Label '--------------';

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
    // ToDo : JobUsageTotalCost in Job Statistics
    // local procedure GetJobProgressFromPSPLine(): Decimal
    // var
    //     PSAJobPSPLineLoc: Record KVSPSAJobPSPLine;
    // begin
    //     // START KVS001.stw
    //     PSAJobPSPLineLoc.Reset;
    //     PSAJobPSPLineLoc.SetRange("Job No.", "No.");
    //     PSAJobPSPLineLoc.SetRange(Active, true);
    //     PSAJobPSPLineLoc.SetRange(Type, PSAJobPSPLineLoc.Type::"Work Package");
    //     PSAJobPSPLineLoc.CalcSums("HISTotal Cost (LCY) FC");
    //     ForecastTotalCostLCY := PSAJobPSPLineLoc."HISTotal Cost (LCY) FC";
    //     if ForecastTotalCostLCY = 0 then begin
    //         exit(0);
    //     end;
    //     exit(Rec.JobUsageTotalCost[4] / ForecastTotalCostLCY * 100);
    //     // STOP KVS001.stw
    // end;
}
