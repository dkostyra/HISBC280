#pragma warning disable AL0432 // TODO: - // ToDo : Forecast
codeunit 50601 "Job Forecast Functions Detail"
{
    var
        JobsSetup: Record "Jobs Setup";
        PSAJobBudgetLine: Record "KVSPSA Job Budget Line";
        HasGotJobSetup: Boolean;
        C_KVS_InternalError: Label 'Internal Error: Please check program code, field is not regarded at this place.';
        C_KVS_WrongForecastBaseErr: Label 'Notice, the budget line (%1 %2 %3 %4 %5) does not exist. That means, the forecast ist probably obsolete and should be recreated.';

    local procedure GetJobSetup()
    begin
        if HasGotJobSetup then
            exit;
        JobsSetup.Get();
        HasGotJobSetup := true;
    end;

    local procedure TransferBudgetLines(var PSAJobPSPLineVar: Record KVSPSAJobPSPLine; var JobForecastLineVar: Record "KVSPSAJob Forecast Line")
    var
        JobForecastDetailLineLoc: Record "HISJob Forecast Detail Line";
        PSAJobBudgetLineLoc: Record "KVSPSA Job Budget Line";
        JobForecastHeaderLoc: Record "KVSPSAJob Forecast Header";
        LineNoLoc: Integer;
    begin
        JobForecastLineVar.TestField("Job Forecast No.");
        JobForecastHeaderLoc.Get(JobForecastLineVar."Job Forecast No.");

        PSAJobBudgetLineLoc.Reset();
        PSAJobBudgetLineLoc.SetRange("Job No.", PSAJobPSPLineVar."Job No.");
        PSAJobBudgetLineLoc.SetRange("Job Budget Name", PSAJobPSPLineVar."Job Budget Name");
        PSAJobBudgetLineLoc.SetRange("Version No.", PSAJobPSPLineVar."Version No.");
        PSAJobBudgetLineLoc.SetRange("PSP Line No.", PSAJobPSPLineVar."Line No.");
        PSAJobBudgetLineLoc.SetFilter("No.", '<>%1', '');
        // ToDo : SetAutoCalcFields in Budget Line
        // PSAJobBudgetLineLoc.SetAutoCalcFields(
        //   "Budget Overhead Level 1 (LCY)", "Budget Overhead Level 2 (LCY)", "Budget Total Cost w. Oh. (LCY)",
        //   "Budget Sales Overhead (LCY)", "Budget Administr. Oh. (LCY)", "Budget Risk Overhead (LCY)", "Budget Interest Overhead (LCY)",
        //   "Usg. Overhead Level 1 (LCY)", "Usg. Overhead Level 2 (LCY)", "Usg. Total Cost with Oh. (LCY)",
        //   "Usg. Sales Overhead (LCY)", "Usg. Administration Oh. (LCY)", "Usg. Risk Overhead (LCY)", "Usg. Interest Overhead (LCY)");
        if not PSAJobBudgetLineLoc.FindSet(false) then
            exit;
        LineNoLoc := 10000;
        repeat
            JobForecastDetailLineLoc.Init();
            JobForecastDetailLineLoc."Job Forecast No." := JobForecastHeaderLoc."No.";
            JobForecastDetailLineLoc."Job Forecast Line No." := JobForecastLineVar."Line No.";
            JobForecastDetailLineLoc."Detail Line No." := LineNoLoc;
            LineNoLoc := LineNoLoc + 10000;
            JobForecastDetailLineLoc."Job No." := JobForecastLineVar."Job No.";
            JobForecastDetailLineLoc."PSP Version No." := JobForecastLineVar."PSP Version No.";
            JobForecastDetailLineLoc."Job Budget Name" := JobForecastLineVar."Job Budget Name";
            JobForecastDetailLineLoc."PSP Line No." := JobForecastLineVar."PSP Line No.";
            JobForecastDetailLineLoc."Budget Line No." := PSAJobBudgetLineLoc."Line No.";
            JobForecastDetailLineLoc."Work Package Code" := PSAJobPSPLineVar."No.";
            JobForecastDetailLineLoc."Phase Code" := PSAJobPSPLineVar."Phase Code";
            JobForecastDetailLineLoc."Task Code" := PSAJobPSPLineVar."Task Code";
            JobForecastDetailLineLoc."Step Code" := PSAJobPSPLineVar."Step Code";
            JobForecastDetailLineLoc.Description := PSAJobBudgetLineLoc.Description;
            JobForecastDetailLineLoc."Starting Date" := PSAJobBudgetLineLoc."Starting Date";
            JobForecastDetailLineLoc."Ending date" := PSAJobBudgetLineLoc."Ending Date";
            JobForecastDetailLineLoc.Type := PSAJobBudgetLineLoc.Type;
            JobForecastDetailLineLoc."No." := PSAJobBudgetLineLoc."No.";
            JobForecastDetailLineLoc."To-Do No." := PSAJobBudgetLineLoc."To-Do No.";
            JobForecastDetailLineLoc."Effort Type Code" := PSAJobBudgetLineLoc."HISEffort Type Code";

            JobForecastDetailLineLoc."FC Overhead Level 1 (LCY)" := PSAJobBudgetLineLoc."HISBudgetOverheadLevel 1 (LCY)";
            JobForecastDetailLineLoc."HISFC Overhead Level 2 (LCY)" := PSAJobBudgetLineLoc."HISBudgetOverheadLevel 2 (LCY)";
            JobForecastDetailLineLoc."FC Administration Oh. (LCY)" := PSAJobBudgetLineLoc."HISBudget Administr. Oh. (LCY)";
            JobForecastDetailLineLoc."FC Sales Overhead (LCY)" := PSAJobBudgetLineLoc."HISBudget Sales Overhead (LCY)";
            JobForecastDetailLineLoc."FC Risk Overhead (LCY)" := PSAJobBudgetLineLoc."HISBudget Risk Overhead (LCY)";
            JobForecastDetailLineLoc."FC Interest Overhead (LCY)" := PSAJobBudgetLineLoc."HISBudgetInterestOverhead(LCY)";
            JobForecastDetailLineLoc."FC Total Cost with Oh. (LCY)" := PSAJobBudgetLineLoc."HISBudgetTotalCost w Oh (LCY)";
            JobForecastDetailLineLoc."Usg. Overhead Level 1 (LCY)" := PSAJobBudgetLineLoc."HISUsg. Overhead Level 1 (LCY)";
            JobForecastDetailLineLoc."Usg. Overhead Level 2 (LCY)" := PSAJobBudgetLineLoc."HISUsg. Overhead Level 2 (LCY)";
            JobForecastDetailLineLoc."Usg. Administration Oh. (LCY)" := PSAJobBudgetLineLoc."HISUsgAdministration Oh (LCY)";
            JobForecastDetailLineLoc."Usg. Sales Overhead (LCY)" := PSAJobBudgetLineLoc."HISUsg. Sales Overhead (LCY)";
            JobForecastDetailLineLoc."Usg. Risk Overhead (LCY)" := PSAJobBudgetLineLoc."HISUsg. Risk Overhead (LCY)";
            JobForecastDetailLineLoc."Usg. Interest Overhead (LCY)" := PSAJobBudgetLineLoc."HISUsgInterest Overhead (LCY)";
            JobForecastDetailLineLoc."Usg. Total Cost with Oh. (LCY)" := PSAJobBudgetLineLoc."HISUsgTotalCost with Oh. (LCY)";

            JobForecastDetailLineLoc."Shortcut Dimension 1 Code" := PSAJobBudgetLineLoc."Shortcut Dimension 1 Code";
            JobForecastDetailLineLoc."Shortcut Dimension 2 Code" := PSAJobBudgetLineLoc."Shortcut Dimension 2 Code";
            JobForecastDetailLineLoc."Dimension Set ID" := PSAJobBudgetLineLoc."Dimension Set ID";

            JobForecastDetailLineLoc.Insert(true);

            CreatePurchaseCommitment(JobForecastDetailLineLoc);
            CreateTimeCommitment(JobForecastDetailLineLoc);
            CreateStockCommitment(JobForecastDetailLineLoc);
            CreateHistJobLedger(JobForecastDetailLineLoc);
            CalculateForcastLine(JobForecastDetailLineLoc);
        until PSAJobBudgetLineLoc.Next() = 0;
    end;

    local procedure CalculateForcastLine(var JobForecastDetailLineVar: Record "HISJob Forecast Detail Line")
    begin
        // Calculating Values for Job Forecast Detail Line
        GetBudgetLine(JobForecastDetailLineVar);

        GetJobSetup();

        CalculateForecastLineHours(JobForecastDetailLineVar);

        CalculateForecastLinePC(JobForecastDetailLineVar);

        CalculateForecastLineMC(JobForecastDetailLineVar);

        CalculateForecastLineSales(JobForecastDetailLineVar);

        CalculateFieldsIfForcastChange(JobForecastDetailLineVar); // calculation of EAC

        // Total Cost
        JobForecastDetailLineVar."Total Cost Expected" := JobForecastDetailLineVar."PC Expected" + JobForecastDetailLineVar."MC Expected";
        JobForecastDetailLineVar."Total Cost Actual" := JobForecastDetailLineVar."PC Actual" + JobForecastDetailLineVar."MC Actual";
        JobForecastDetailLineVar."Total Cost Confirmation" := JobForecastDetailLineVar."PC Confirmation" + JobForecastDetailLineVar."MC Confirmation";
        JobForecastDetailLineVar."Total Cost Forecast" := JobForecastDetailLineVar."PC Forecast" + JobForecastDetailLineVar."MC Forecast";
        JobForecastDetailLineVar."Total Cost Prev. Version" := GetEACPreVersion(JobForecastDetailLineVar, JobForecastDetailLineVar.FieldNo("Total Cost Expected"));
        ;
        JobForecastDetailLineVar."Total Cost Commitment" := JobForecastDetailLineVar."PC Commitment" + JobForecastDetailLineVar."PC Purch. Comm." + JobForecastDetailLineVar."MC Commitment" + JobForecastDetailLineVar."MC Stock Commitment";

        // Job To-Do progress
        JobForecastDetailLineVar."To-Do Progress" := PSAJobBudgetLine."Progress %";

        // progress Percent MD
        JobForecastDetailLineVar.CalculateMDForcastPercent(JobForecastDetailLineVar.FieldNo("H Forecast"));

        // Sales profit
        CalculateEarnedValue(JobForecastDetailLineVar);

        // calculation of differences
        JobForecastDetailLineVar.CalculateDifferenceFields();

        JobForecastDetailLineVar.Modify(true);
    end;

    local procedure CalculateForecastLineHours(var JobForecastDetailLineVar: Record "HISJob Forecast Detail Line")
    begin
        JobForecastDetailLineVar."H Actual" := GetActualValuesJobLedgerEntry(JobForecastDetailLineVar.FieldNo("H Confirmation"));
        JobForecastDetailLineVar."H Expected" := GetExpectedValuesBudgetlines(JobForecastDetailLineVar.FieldNo("H Expected"));
        JobForecastDetailLineVar."H Confirmation" :=
          GetActualValuesJobLedgerEntry(JobForecastDetailLineVar.FieldNo("H Confirmation")) +
          GetPurchaseCommitment(JobForecastDetailLineVar, JobForecastDetailLineVar.FieldNo("H Confirmation"));
        JobForecastDetailLineVar."H Commitment" := GetPurchaseCommitment(JobForecastDetailLineVar, JobForecastDetailLineVar.FieldNo("H Confirmation"));
        JobForecastDetailLineVar."H EAC Prev. Version" := GetEACPreVersion(JobForecastDetailLineVar, JobForecastDetailLineVar.FieldNo("H Expected"));
        if JobForecastDetailLineVar."H EAC Prev. Version" = 0 then
            JobForecastDetailLineVar."H Forecast" := JobForecastDetailLineVar."H Expected" - JobForecastDetailLineVar."H Confirmation"
        else
            JobForecastDetailLineVar."H Forecast" := JobForecastDetailLineVar."H EAC Prev. Version" - JobForecastDetailLineVar."H Confirmation";
        SetZeroIfNegative(JobForecastDetailLineVar."H Forecast");  // Forecast can not be negativ
    end;

    local procedure CalculateForecastLinePC(var JobForecastDetailLineVar: Record "HISJob Forecast Detail Line")
    begin
        JobForecastDetailLineVar."PC Actual" := GetActualValuesJobLedgerEntry(JobForecastDetailLineVar.FieldNo("PC Confirmation"));
        JobForecastDetailLineVar."PC Expected" := GetExpectedValuesBudgetlines(JobForecastDetailLineVar.FieldNo("PC Expected"));
        JobForecastDetailLineVar."PC Commitment" := GetPurchaseCommitment(JobForecastDetailLineVar, JobForecastDetailLineVar.FieldNo("PC Confirmation"));
        JobForecastDetailLineVar."PC Purch. Comm." := GetPurchaseCommitment(JobForecastDetailLineVar, JobForecastDetailLineVar.FieldNo("PC Purch. Comm."));
        JobForecastDetailLineVar."PC EAC Prev. Version" := GetEACPreVersion(JobForecastDetailLineVar, JobForecastDetailLineVar.FieldNo("PC Expected"));
        JobForecastDetailLineVar."PC Confirmation" := JobForecastDetailLineVar."PC Actual" + JobForecastDetailLineVar."PC Commitment" + JobForecastDetailLineVar."PC Purch. Comm.";
        if JobForecastDetailLineVar."PC EAC Prev. Version" = 0 then
            JobForecastDetailLineVar."PC Forecast" := JobForecastDetailLineVar."PC Expected" - JobForecastDetailLineVar."PC Confirmation"
        else
            JobForecastDetailLineVar."PC Forecast" := JobForecastDetailLineVar."PC EAC Prev. Version" - JobForecastDetailLineVar."PC Confirmation";
        SetZeroIfNegative(JobForecastDetailLineVar."PC Forecast");  // Forecast can not be negativ
    end;

    local procedure CalculateForecastLineMC(var JobForecastDetailLineVar: Record "HISJob Forecast Detail Line")
    begin
        JobForecastDetailLineVar."MC Actual" := GetActualValuesJobLedgerEntry(JobForecastDetailLineVar.FieldNo("MC Confirmation"));
        JobForecastDetailLineVar."MC PrePayment" := GetActualValuesJobLedgerEntry(JobForecastDetailLineVar.FieldNo("MC PrePayment"));
        JobForecastDetailLineVar."MC Expected" := GetExpectedValuesBudgetlines(JobForecastDetailLineVar.FieldNo("MC Expected"));
        JobForecastDetailLineVar."MC Commitment" := GetPurchaseCommitment(JobForecastDetailLineVar, JobForecastDetailLineVar.FieldNo("MC Confirmation"));
        JobForecastDetailLineVar."MC Stock Commitment" := GetPurchaseCommitment(JobForecastDetailLineVar, JobForecastDetailLineVar.FieldNo("MC Stock Commitment"));
        JobForecastDetailLineVar."MC EAC Prev. Version" := GetEACPreVersion(JobForecastDetailLineVar, JobForecastDetailLineVar.FieldNo("MC Expected"));
        if JobsSetup."KVSPSAPP in FC IC" then begin
            JobForecastDetailLineVar."MC Commitment" := JobForecastDetailLineVar."MC Commitment" - JobForecastDetailLineVar."MC PrePayment";
            JobForecastDetailLineVar."MC Confirmation" := JobForecastDetailLineVar."MC Actual" + JobForecastDetailLineVar."MC Commitment" + JobForecastDetailLineVar."MC Stock Commitment" + JobForecastDetailLineVar."MC PrePayment";
        end else
            JobForecastDetailLineVar."MC Confirmation" := JobForecastDetailLineVar."MC Actual" + JobForecastDetailLineVar."MC Commitment" + JobForecastDetailLineVar."MC Stock Commitment";
        if JobForecastDetailLineVar."MC EAC Prev. Version" = 0 then
            JobForecastDetailLineVar."MC Forecast" := JobForecastDetailLineVar."MC Expected" - JobForecastDetailLineVar."MC Confirmation"
        else
            JobForecastDetailLineVar."MC Forecast" := JobForecastDetailLineVar."MC EAC Prev. Version" - JobForecastDetailLineVar."MC Confirmation";
        SetZeroIfNegative(JobForecastDetailLineVar."MC Forecast");  // Forecast can not be negativ
    end;

    local procedure CalculateForecastLineSales(var JobForecastDetailLineVar: Record "HISJob Forecast Detail Line")
    begin
        JobForecastDetailLineVar."Sales Profit Actual" := GetActualValuesJobLedgerEntry(JobForecastDetailLineVar.FieldNo("Sales Profit Actual"));
        JobForecastDetailLineVar."Sales Profit Expected" := PSAJobBudgetLine."Total Price (LCY)";
        JobForecastDetailLineVar."Sales Profit Confirmation" := GetTotalPriceActualValuesJLE(JobForecastDetailLineVar.FieldNo("Sales Profit Confirmation"));
        JobForecastDetailLineVar."Sales Profit EAC Prev. Version" := GetEACPreVersion(JobForecastDetailLineVar, JobForecastDetailLineVar.FieldNo("Sales Profit Expected"));
        SetZeroIfNegative(JobForecastDetailLineVar."Sales Profit Forecast");  // Forecast can not be negativ
    end;

    local procedure GetExpectedValuesBudgetlines(FieldNoPar: Integer): Decimal
    var
        JobForecastDetailLineLoc: Record "HISJob Forecast Detail Line";
    begin
        // Definitions of Parameter:
        // FieldNoPar = Field ID for the calculated Value
        Clear(JobForecastDetailLineLoc);
        case FieldNoPar of
            JobForecastDetailLineLoc.FieldNo("H Expected"):
                begin
                    if PSAJobBudgetLine.Type in
                          [PSAJobBudgetLine.Type::Resource, PSAJobBudgetLine.Type::"Group (Resource)"]
                    then
                        exit(PSAJobBudgetLine."Quantity (Base)");
                    exit(0);
                end;

            JobForecastDetailLineLoc.FieldNo("PC Expected"):
                begin
                    if PSAJobBudgetLine.Type in
                          [PSAJobBudgetLine.Type::Resource, PSAJobBudgetLine.Type::"Group (Resource)"]
                    then
                        exit(PSAJobBudgetLine."Total Cost (LCY)");
                    exit(0);
                end;

            JobForecastDetailLineLoc.FieldNo("MC Expected"):
                begin
                    if PSAJobBudgetLine.Type in
                          [PSAJobBudgetLine.Type::Item, PSAJobBudgetLine.Type::"G/L Account"]
                    then
                        exit(PSAJobBudgetLine."Total Cost (LCY)");
                    exit(0);
                end;
        end;
    end;

    local procedure GetEACPreVersion(JobForecastDetailLinePar: Record "HISJob Forecast Detail Line"; FieldNoPar: Integer): Decimal
    var
        JobForecastDetailLineLoc: Record "HISJob Forecast Detail Line";
        JobFCastHdrLoc: Record "KVSPSAJob Forecast Header";
    begin
        JobFCastHdrLoc.Get(JobForecastDetailLinePar."Job Forecast No.");
        if JobFCastHdrLoc."Based on Forecast No." = '' then
            exit;

        // expected values are based on previous forecast
        JobForecastDetailLineLoc.Reset();
        JobForecastDetailLineLoc.SetRange("Job Forecast No.", JobFCastHdrLoc."Based on Forecast No.");
        JobForecastDetailLineLoc.SetRange("Job No.", JobForecastDetailLinePar."Job No.");
        JobForecastDetailLineLoc.SetRange("Job Budget Name", JobForecastDetailLinePar."Job Budget Name");
        JobForecastDetailLineLoc.SetRange("PSP Version No.", JobForecastDetailLinePar."PSP Version No.");
        JobForecastDetailLineLoc.SetRange("PSP Line No.", JobForecastDetailLinePar."PSP Line No.");
        JobForecastDetailLineLoc.SetRange("Budget Line No.", JobForecastDetailLinePar."Budget Line No.");
        JobForecastDetailLineLoc.SetRange("Phase Code", JobForecastDetailLinePar."Phase Code");
        JobForecastDetailLineLoc.SetRange("Task Code", JobForecastDetailLinePar."Task Code");
        JobForecastDetailLineLoc.SetRange("Step Code", JobForecastDetailLinePar."Step Code");
        JobForecastDetailLineLoc.SetRange("Work Package Code", JobForecastDetailLinePar."Work Package Code");
        if not JobForecastDetailLineLoc.FindFirst() then
            exit;
        case FieldNoPar of
            JobForecastDetailLineLoc.FieldNo("H Expected"):
                exit(JobForecastDetailLineLoc."H EAC");
            JobForecastDetailLineLoc.FieldNo("PC Expected"):
                exit(JobForecastDetailLineLoc."PC EAC");
            JobForecastDetailLineLoc.FieldNo("MC Expected"):
                exit(JobForecastDetailLineLoc."MC EAC");
            JobForecastDetailLineLoc.FieldNo("Total Cost Expected"):
                exit(JobForecastDetailLineLoc."PC EAC" + JobForecastDetailLineLoc."MC EAC");
            JobForecastDetailLineLoc.FieldNo("Sales Profit Expected"):
                exit(JobForecastDetailLineLoc."Sales Profit EAC");
            else
                Error(C_KVS_InternalError);
        end;
    end;

    local procedure GetActualValuesJobLedgerEntry(FieldNoPar: Integer): Decimal
    var
        JobForecastDetailLineLoc: Record "HISJob Forecast Detail Line";
        JobLedgerEntryLoc: Record "Job Ledger Entry";
    begin
        // Definitions of Parameter:
        // FieldNoPar = Field ID for the calculated Value
        Clear(JobLedgerEntryLoc);

        JobLedgerEntryLoc.SetCurrentKey("Job No.", "KVSPSAWork Package Code", "KVSPSAPhase Code", "KVSPSATask Code", "KVSPSAStep Code", "Posting Date");
        JobLedgerEntryLoc.SetRange("Job No.", PSAJobBudgetLine."Job No.");
        JobLedgerEntryLoc.SetRange("KVSPSAWork Package Code", PSAJobBudgetLine."Work Package Code");
        JobLedgerEntryLoc.SetRange("KVSPSAPhase Code", PSAJobBudgetLine."Phase Code");
        JobLedgerEntryLoc.SetRange("KVSPSATask Code", PSAJobBudgetLine."Task Code");
        JobLedgerEntryLoc.SetRange("KVSPSAStep Code", PSAJobBudgetLine."Step Code");
        JobLedgerEntryLoc.SetRange("KVSPSABudget Line No.", PSAJobBudgetLine."Line No.");
        // ToDo : Advanve
        //JobLedgerEntryLoc.SetRange(Advance, false);
        case FieldNoPar of
            JobForecastDetailLineLoc.FieldNo("H Confirmation"):
                begin
                    JobLedgerEntryLoc.SetRange(Type, JobLedgerEntryLoc.Type::Resource);
                    JobLedgerEntryLoc.SetRange("Entry Type", JobLedgerEntryLoc."Entry Type"::Usage);
                    JobLedgerEntryLoc.CalcSums("Quantity (Base)");
                    exit(JobLedgerEntryLoc."Quantity (Base)");
                end;
            JobForecastDetailLineLoc.FieldNo("PC Confirmation"):
                begin
                    JobLedgerEntryLoc.SetRange(Type, JobLedgerEntryLoc.Type::Resource);
                    JobLedgerEntryLoc.SetRange("Entry Type", JobLedgerEntryLoc."Entry Type"::Usage);
                    JobLedgerEntryLoc.CalcSums("Total Cost (LCY)");
                    exit(JobLedgerEntryLoc."Total Cost (LCY)");
                end;
            JobForecastDetailLineLoc.FieldNo("MC Confirmation"):
                begin
                    JobLedgerEntryLoc.SetFilter(Type, '%1|%2', JobLedgerEntryLoc.Type::Item, JobLedgerEntryLoc.Type::"G/L Account");
                    JobLedgerEntryLoc.SetRange("Entry Type", JobLedgerEntryLoc."Entry Type"::Usage);
                    JobLedgerEntryLoc.CalcSums("Total Cost (LCY)");
                    exit(JobLedgerEntryLoc."Total Cost (LCY)");
                end;
            JobForecastDetailLineLoc.FieldNo("MC PrePayment"):
                begin
                    JobLedgerEntryLoc.SetFilter(Type, '%1', JobLedgerEntryLoc.Type::"G/L Account");
                    JobLedgerEntryLoc.SetRange("Entry Type", JobLedgerEntryLoc."Entry Type"::Usage);
                    // ToDo : Advance
                    //JobLedgerEntryLoc.SetRange(Advance, true);
                    JobLedgerEntryLoc.CalcSums("Total Cost (LCY)");
                    exit(JobLedgerEntryLoc."Total Cost (LCY)");
                end;
            JobForecastDetailLineLoc.FieldNo("Sales Profit Actual"):
                begin
                    JobLedgerEntryLoc.SetRange("Entry Type", JobLedgerEntryLoc."Entry Type"::Sale);
                    JobLedgerEntryLoc.CalcSums("Total Price (LCY)");
                    exit(-JobLedgerEntryLoc."Total Price (LCY)");
                end;
        end;
    end;

    local procedure GetPurchaseCommitment(JobForecastDetailLinePar: Record "HISJob Forecast Detail Line"; FieldNoPar: Integer): Decimal
    var
        JobForecastDetailLineLoc: Record "HISJob Forecast Detail Line";
        FCHistDataLoc: Record "KVSPSAFC Hist. Data";
        JobTimeLedgerEntryLoc: Record KVSPSAJobTimeLedgerEntry;
        ExtPSAJobBudgetLineLoc: Codeunit "HISExt. PSA Job Budget Line";
    begin
        //Definitions of Parameter:
        //FieldNoPar = Field ID for the calculated Value
        if FieldNoPar = JobForecastDetailLineLoc.FieldNo("MC Stock Commitment") then
            exit(ExtPSAJobBudgetLineLoc.CalcStockLiability(PSAJobBudgetLine));

        if (FieldNoPar = JobForecastDetailLineLoc.FieldNo("H Confirmation")) or
            (FieldNoPar = JobForecastDetailLineLoc.FieldNo("PC Confirmation"))
        then begin
            Clear(JobTimeLedgerEntryLoc);
            JobTimeLedgerEntryLoc.SetCurrentKey(
              "Job No.", "Work Package Code", "Phase Code", "Task Code", "Step Code", "Resource No.", "Posting Date", "Budget Line No.");
            JobTimeLedgerEntryLoc.SetRange("Job No.", JobForecastDetailLinePar."Job No.");
            JobTimeLedgerEntryLoc.SetRange("Work Package Code", JobForecastDetailLinePar."Work Package Code");
            JobTimeLedgerEntryLoc.SetRange("Phase Code", JobForecastDetailLinePar."Phase Code");
            JobTimeLedgerEntryLoc.SetRange("Task Code", JobForecastDetailLinePar."Task Code");
            JobTimeLedgerEntryLoc.SetRange("Step Code", JobForecastDetailLinePar."Step Code");
            JobTimeLedgerEntryLoc.SetRange("Budget Line No.", JobForecastDetailLinePar."Budget Line No.");
            JobTimeLedgerEntryLoc.SetRange("Transfered into Job", false);
            case FieldNoPar of
                JobForecastDetailLineLoc.FieldNo("H Confirmation"):
                    begin
                        JobTimeLedgerEntryLoc.CalcSums("Quantity (Base)");
                        exit(JobTimeLedgerEntryLoc."Quantity (Base)");
                    end;
                JobForecastDetailLineLoc.FieldNo("PC Confirmation"):
                    begin
                        JobTimeLedgerEntryLoc.CalcSums("Total Cost (LCY)");
                        exit(JobTimeLedgerEntryLoc."Total Cost (LCY)");
                    end;
                else
                    Error(C_KVS_InternalError);
            end;
        end;

        FCHistDataLoc.Reset();
        FCHistDataLoc.SetCurrentKey("Job Forecast No.", "Job Forecast Line No.", "Table No.");
        FCHistDataLoc.SetRange("Job Forecast No.", JobForecastDetailLinePar."Job Forecast No.");
        FCHistDataLoc.SetRange("Job Forecast Line No.", JobForecastDetailLinePar."Job Forecast Line No.");
        FCHistDataLoc.SetRange(HISJobForecastDetailLineNo, JobForecastDetailLinePar."Detail Line No.");
        FCHistDataLoc.SetRange("Table No.", Database::"Purchase Line");
        case FieldNoPar of
            JobForecastDetailLineLoc.FieldNo("PC Purch. Comm."):
                FCHistDataLoc.SetRange(Type, FCHistDataLoc.Type::Resource);
            JobForecastDetailLineLoc.FieldNo("MC Confirmation"):

                FCHistDataLoc.SetFilter(Type, '%1|%2', FCHistDataLoc.Type::Item, FCHistDataLoc.Type::"G/L Account");
            else
                Error(C_KVS_InternalError);
        end;

        FCHistDataLoc.CalcSums("Amount (LCY)");
        exit(FCHistDataLoc."Amount (LCY)");
    end;

    local procedure GetTotalPriceActualValuesJLE(FieldNoPar: Integer): Decimal
    var
        JobForecastDetailLineLoc: Record "HISJob Forecast Detail Line";
        JobLedgerEntryLoc: Record "Job Ledger Entry";
    begin
        // Definitions of Parameter:
        // FieldNoPar = Field ID for the calculated Value
        JobLedgerEntryLoc.Reset();
        JobLedgerEntryLoc.SetCurrentKey(JobLedgerEntryLoc."Job No.", JobLedgerEntryLoc."KVSPSAWork Package Code", JobLedgerEntryLoc."KVSPSAPhase Code", JobLedgerEntryLoc."KVSPSATask Code", JobLedgerEntryLoc."KVSPSAStep Code", JobLedgerEntryLoc."Posting Date");
        JobLedgerEntryLoc.SetRange(JobLedgerEntryLoc."Job No.", PSAJobBudgetLine."Job No.");
        JobLedgerEntryLoc.SetRange(JobLedgerEntryLoc."KVSPSAWork Package Code", PSAJobBudgetLine."Work Package Code");
        JobLedgerEntryLoc.SetRange(JobLedgerEntryLoc."KVSPSAPhase Code", PSAJobBudgetLine."Phase Code");
        JobLedgerEntryLoc.SetRange(JobLedgerEntryLoc."KVSPSATask Code", PSAJobBudgetLine."Task Code");
        JobLedgerEntryLoc.SetRange(JobLedgerEntryLoc."KVSPSAStep Code", PSAJobBudgetLine."Step Code");
        JobLedgerEntryLoc.SetRange(JobLedgerEntryLoc."KVSPSABudget Line No.", PSAJobBudgetLine."Line No.");
        case FieldNoPar of
            JobForecastDetailLineLoc.FieldNo("Sales Profit Confirmation"):
                begin
                    JobLedgerEntryLoc.SetRange(JobLedgerEntryLoc."Entry Type", JobLedgerEntryLoc."Entry Type"::Sale);
                    JobLedgerEntryLoc.CalcSums(JobLedgerEntryLoc."Total Price (LCY)");
                    exit(JobLedgerEntryLoc."Total Price (LCY)");
                end;
        end;
    end;

    local procedure GetBudgetLine(JobForecastDetailLinePar: Record "HISJob Forecast Detail Line")
    begin
        // Get Budget Line for Calculation Expected and Actual Values
        Clear(PSAJobBudgetLine);
        PSAJobBudgetLine.SetAutoCalcFields(PSAJobBudgetLine."Quantity (Base)", PSAJobBudgetLine."Total Cost (LCY)", PSAJobBudgetLine."Total Price (LCY)");
        if not PSAJobBudgetLine.Get(JobForecastDetailLinePar."Job No.", JobForecastDetailLinePar."Job Budget Name", JobForecastDetailLinePar."PSP Version No.",
           JobForecastDetailLinePar."PSP Line No.", JobForecastDetailLinePar."Budget Line No.")
        then
            Message(C_KVS_WrongForecastBaseErr,
              JobForecastDetailLinePar."Job No.", JobForecastDetailLinePar."Job Budget Name", JobForecastDetailLinePar."PSP Version No.",
              JobForecastDetailLinePar."PSP Line No.", JobForecastDetailLinePar."Budget Line No.");
    end;

    local procedure CalculateEarnedValue(var JobForecastDetailLineVar: Record "HISJob Forecast Detail Line")
    begin
        // EV = (IC / EAC * BAC)
        if JobForecastDetailLineVar."MC EAC" = 0 then
            JobForecastDetailLineVar."MC Earned Value (data date)" := 0
        else
            JobForecastDetailLineVar."MC Earned Value (data date)" :=
              JobForecastDetailLineVar."MC Confirmation" / JobForecastDetailLineVar."MC EAC" * JobForecastDetailLineVar."MC Expected";

        if JobForecastDetailLineVar."PC EAC" = 0 then
            JobForecastDetailLineVar."PC Earned Value (data date)" := 0
        else
            JobForecastDetailLineVar."PC Earned Value (data date)" :=
              JobForecastDetailLineVar."PC Confirmation" / JobForecastDetailLineVar."PC EAC" * JobForecastDetailLineVar."PC Expected";

        JobForecastDetailLineVar."Total Earned Value (Data date)" := JobForecastDetailLineVar."PC Earned Value (data date)" +
          JobForecastDetailLineVar."MC Earned Value (data date)";
    end;

    internal procedure CalculateFieldsIfForcastChange(var JobForecastDetailLineVar: Record "HISJob Forecast Detail Line")
    begin
        JobForecastDetailLineVar."H EAC" :=
  JobForecastDetailLineVar."H Actual" +
  JobForecastDetailLineVar."H Commitment" +
  JobForecastDetailLineVar."H Forecast";

        JobForecastDetailLineVar."PC EAC" :=
          JobForecastDetailLineVar."PC Actual" +
          JobForecastDetailLineVar."PC Commitment" +
          JobForecastDetailLineVar."PC Purch. Comm." +
          JobForecastDetailLineVar."PC Forecast";

        JobForecastDetailLineVar."MC EAC" :=
          JobForecastDetailLineVar."MC Actual" +
          JobForecastDetailLineVar."MC Commitment" +
          JobForecastDetailLineVar."MC Stock Commitment" +
          JobForecastDetailLineVar."MC Forecast";

        JobForecastDetailLineVar."Sales Profit EAC" :=
          JobForecastDetailLineVar."Sales Profit Actual" +
          JobForecastDetailLineVar."Sales Profit Forecast";

        JobForecastDetailLineVar."Total EAC" :=
          JobForecastDetailLineVar."PC EAC" +
          JobForecastDetailLineVar."MC EAC";

        CalculateEarnedValue(JobForecastDetailLineVar);
        JobForecastDetailLineVar.CalculateDifferenceFields();
    end;

    local procedure CreatePurchaseCommitment(var JobForecastDetailLineVar: Record "HISJob Forecast Detail Line")
    var
        FCHistDataLoc: Record "KVSPSAFC Hist. Data";
        PurchlineLoc: Record "Purchase Line";
        NextNoLoc: Integer;
    begin
        // create Commitment Lines on create Forecast and Reopen from Forecast
        NextNoLoc := GetFCHistDataEntryNo();
        // NAV Purchase Lines Type Order
        PurchlineLoc.Reset();
        PurchlineLoc.SetCurrentKey(PurchlineLoc."Job No.", PurchlineLoc."KVSPSAWork Package Code", PurchlineLoc.Type, PurchlineLoc."No.", PurchlineLoc."Document Type");
        PurchlineLoc.SetRange(PurchlineLoc."Document Type", PurchlineLoc."Document Type"::Order);
        PurchlineLoc.SetFilter(PurchlineLoc.Type, '%1..%2', PurchlineLoc.Type::"G/L Account",
          PurchlineLoc.Type::Resource);
        PurchlineLoc.SetRange(PurchlineLoc."Job No.", JobForecastDetailLineVar."Job No.");
        PurchlineLoc.SetRange(PurchlineLoc."KVSPSAWork Package Code", JobForecastDetailLineVar."Work Package Code");
        PurchlineLoc.SetRange(PurchlineLoc."KVSPSAPhase Code", JobForecastDetailLineVar."Phase Code");
        PurchlineLoc.SetRange(PurchlineLoc."KVSPSATask Code", JobForecastDetailLineVar."Task Code");
        PurchlineLoc.SetRange(PurchlineLoc."KVSPSAStep Code", JobForecastDetailLineVar."Step Code");
        PurchlineLoc.SetRange(PurchlineLoc."KVSPSABudget Line No.", JobForecastDetailLineVar."Budget Line No.");
        PurchlineLoc.SetFilter(PurchlineLoc."Outstanding Qty. (Base)", '<>0');
        if not PurchlineLoc.FindSet() then
            exit;

        repeat
            FCHistDataLoc.Init();
            FCHistDataLoc."Entry No." := NextNoLoc;
            FCHistDataLoc."Table No." := Database::"Purchase Line";
            FCHistDataLoc."Job Forecast No." := JobForecastDetailLineVar."Job Forecast No.";
            FCHistDataLoc."Job Budget Name" := JobForecastDetailLineVar."Job Budget Name";
            FCHistDataLoc."Job No." := JobForecastDetailLineVar."Job No.";
            FCHistDataLoc."PSP Version No." := JobForecastDetailLineVar."PSP Version No.";
            FCHistDataLoc."Job Forecast Line No." := JobForecastDetailLineVar."Job Forecast Line No.";
            FCHistDataLoc.HISJobForecastDetailLineNo := JobForecastDetailLineVar."Detail Line No.";
            FCHistDataLoc."Work Package Code" := JobForecastDetailLineVar."Work Package Code";
            FCHistDataLoc."Phase Code" := JobForecastDetailLineVar."Phase Code";
            FCHistDataLoc."Task Code" := JobForecastDetailLineVar."Task Code";
            FCHistDataLoc."Step Code" := JobForecastDetailLineVar."Step Code";
            FCHistDataLoc."HISBudget Line No." := JobForecastDetailLineVar."Budget Line No.";
            FCHistDataLoc."Document No." := PurchlineLoc."Document No.";
            FCHistDataLoc."Document Line No." := PurchlineLoc."Line No.";
            FCHistDataLoc.Quantity := PurchlineLoc."Outstanding Qty. (Base)";
            // ToDo : Enum Conversion Error
            //FCHistDataLoc.Type := Type;
            FCHistDataLoc."No." := PurchlineLoc."No.";
            FCHistDataLoc."Amount (LCY)" := PurchlineLoc."HISOutstAmt w. OH Lvl 1 (LCY)";
            FCHistDataLoc."Planned Receipt Date" := PurchlineLoc."Planned Receipt Date";
            FCHistDataLoc.Description := PurchlineLoc.Description;
            FCHistDataLoc."Description 2" := PurchlineLoc."Description 2";
            FCHistDataLoc.Insert(false);
            NextNoLoc := NextNoLoc + 1;
        until PurchlineLoc.Next() = 0;
    end;

    local procedure CreateTimeCommitment(var JobForecastDetailLineVar: Record "HISJob Forecast Detail Line")
    var
        FCHistDataLoc: Record "KVSPSAFC Hist. Data";
        JobTimeLedgerEntryLoc: Record KVSPSAJobTimeLedgerEntry;
        NextNoLoc: Integer;
    begin
        // create Commitment Lines on create Forecast and Reopen form Forecast
        NextNoLoc := GetFCHistDataEntryNo();

        JobTimeLedgerEntryLoc.Reset();
        JobTimeLedgerEntryLoc.SetCurrentKey(
          JobTimeLedgerEntryLoc."Job No.", JobTimeLedgerEntryLoc."Work Package Code", JobTimeLedgerEntryLoc."Phase Code", JobTimeLedgerEntryLoc."Task Code", JobTimeLedgerEntryLoc."Step Code", JobTimeLedgerEntryLoc."Transfered into Job", JobTimeLedgerEntryLoc."Correction of Entry No.");
        JobTimeLedgerEntryLoc.SetRange(JobTimeLedgerEntryLoc."Job No.", JobForecastDetailLineVar."Job No.");
        JobTimeLedgerEntryLoc.SetRange(JobTimeLedgerEntryLoc."Work Package Code", JobForecastDetailLineVar."Work Package Code");
        JobTimeLedgerEntryLoc.SetRange(JobTimeLedgerEntryLoc."Phase Code", JobForecastDetailLineVar."Phase Code");
        JobTimeLedgerEntryLoc.SetRange(JobTimeLedgerEntryLoc."Task Code", JobForecastDetailLineVar."Task Code");
        JobTimeLedgerEntryLoc.SetRange(JobTimeLedgerEntryLoc."Step Code", JobForecastDetailLineVar."Step Code");
        JobTimeLedgerEntryLoc.SetRange(JobTimeLedgerEntryLoc."Budget Line No.", JobForecastDetailLineVar."Budget Line No.");
        JobTimeLedgerEntryLoc.SetRange(JobTimeLedgerEntryLoc."Transfered into Job", false);
        JobTimeLedgerEntryLoc.SetRange(JobTimeLedgerEntryLoc."Correction of Entry No.", 0);
        if not JobTimeLedgerEntryLoc.FindSet(false) then
            exit;

        repeat
            FCHistDataLoc.Init();
            FCHistDataLoc."Entry No." := NextNoLoc;
            FCHistDataLoc."Table No." := Database::KVSPSAJobTimeLedgerEntry;
            FCHistDataLoc."Job Forecast No." := JobForecastDetailLineVar."Job Forecast No.";
            FCHistDataLoc."Job Budget Name" := JobForecastDetailLineVar."Job Budget Name";
            FCHistDataLoc."Job No." := JobForecastDetailLineVar."Job No.";
            FCHistDataLoc."PSP Version No." := JobForecastDetailLineVar."PSP Version No.";
            FCHistDataLoc."Job Forecast Line No." := JobForecastDetailLineVar."Job Forecast Line No.";
            FCHistDataLoc.HISJobForecastDetailLineNo := JobForecastDetailLineVar."Detail Line No.";
            FCHistDataLoc."Work Package Code" := JobForecastDetailLineVar."Work Package Code";
            FCHistDataLoc."Phase Code" := JobForecastDetailLineVar."Phase Code";
            FCHistDataLoc."Task Code" := JobForecastDetailLineVar."Task Code";
            FCHistDataLoc."Step Code" := JobForecastDetailLineVar."Step Code";
            FCHistDataLoc."HISBudget Line No." := JobForecastDetailLineVar."Budget Line No.";
            FCHistDataLoc."Document No." := '';
            FCHistDataLoc."Document Line No." := 0;
            FCHistDataLoc."Hist. Entry No." := JobTimeLedgerEntryLoc."Entry No.";
            FCHistDataLoc.Quantity := JobTimeLedgerEntryLoc."Quantity (Base)";
            FCHistDataLoc.Type := FCHistDataLoc.Type::Resource;
            FCHistDataLoc."No." := JobTimeLedgerEntryLoc."Resource No.";
            FCHistDataLoc."Amount (LCY)" := JobTimeLedgerEntryLoc."Total Cost (LCY)";
            FCHistDataLoc."Planned Receipt Date" := 0D;
            FCHistDataLoc.Description := JobTimeLedgerEntryLoc.Description;
            FCHistDataLoc."Description 2" := JobTimeLedgerEntryLoc."Description 2";
            FCHistDataLoc.Insert(false);
            NextNoLoc := NextNoLoc + 1;
        until JobTimeLedgerEntryLoc.Next() = 0;
    end;

    local procedure CreateStockCommitment(var JobForecastDetailLineVar: Record "HISJob Forecast Detail Line")
    var
        ItemLedgerEntryLoc: Record "Item Ledger Entry";
        FCHistDataLoc: Record "KVSPSAFC Hist. Data";
        NextNoLoc: Integer;
    begin
        // create Commitment Lines on create Forecast and Reopen form Forecast
        NextNoLoc := GetFCHistDataEntryNo();

        ItemLedgerEntryLoc.SetCurrentKey(
  ItemLedgerEntryLoc."Job No.", ItemLedgerEntryLoc."KVSPSAWork Package Code", ItemLedgerEntryLoc."KVSPSAPhase Code", ItemLedgerEntryLoc."KVSPSATask Code", ItemLedgerEntryLoc."KVSPSAStep Code", ItemLedgerEntryLoc."KVSPSABudget Line No.", ItemLedgerEntryLoc.Open, ItemLedgerEntryLoc."Entry Type");
        ItemLedgerEntryLoc.SetRange(ItemLedgerEntryLoc."Job No.", JobForecastDetailLineVar."Job No.");
        ItemLedgerEntryLoc.SetRange(ItemLedgerEntryLoc."KVSPSAWork Package Code", JobForecastDetailLineVar."Work Package Code");
        ItemLedgerEntryLoc.SetRange(ItemLedgerEntryLoc."KVSPSAPhase Code", JobForecastDetailLineVar."Phase Code");
        ItemLedgerEntryLoc.SetRange(ItemLedgerEntryLoc."KVSPSATask Code", JobForecastDetailLineVar."Task Code");
        ItemLedgerEntryLoc.SetRange(ItemLedgerEntryLoc."KVSPSAStep Code", JobForecastDetailLineVar."Step Code");
        ItemLedgerEntryLoc.SetRange(ItemLedgerEntryLoc.Open, true);
        ItemLedgerEntryLoc.SetRange(ItemLedgerEntryLoc."Entry Type", ItemLedgerEntryLoc."Entry Type"::Purchase);
        ItemLedgerEntryLoc.SetAutoCalcFields(ItemLedgerEntryLoc."Cost Amount (Expected)", ItemLedgerEntryLoc."Cost Amount (Actual)");
        if not ItemLedgerEntryLoc.FindSet(false) then
            exit;
        repeat
            FCHistDataLoc.Init();
            FCHistDataLoc."Entry No." := NextNoLoc;
            FCHistDataLoc."Table No." := Database::"Item Ledger Entry";
            FCHistDataLoc."Job Forecast No." := JobForecastDetailLineVar."Job Forecast No.";
            FCHistDataLoc."Job Budget Name" := JobForecastDetailLineVar."Job Budget Name";
            FCHistDataLoc."Job No." := JobForecastDetailLineVar."Job No.";
            FCHistDataLoc."PSP Version No." := JobForecastDetailLineVar."PSP Version No.";
            FCHistDataLoc."Job Forecast Line No." := JobForecastDetailLineVar."Job Forecast Line No.";
            FCHistDataLoc.HISJobForecastDetailLineNo := JobForecastDetailLineVar."Detail Line No.";
            FCHistDataLoc."Work Package Code" := JobForecastDetailLineVar."Work Package Code";
            FCHistDataLoc."Phase Code" := JobForecastDetailLineVar."Phase Code";
            FCHistDataLoc."Task Code" := JobForecastDetailLineVar."Task Code";
            FCHistDataLoc."Step Code" := JobForecastDetailLineVar."Step Code";
            FCHistDataLoc."HISBudget Line No." := JobForecastDetailLineVar."Budget Line No.";
            FCHistDataLoc."Document No." := ItemLedgerEntryLoc."Document No.";
            FCHistDataLoc."Document Line No." := 0;
            FCHistDataLoc."Hist. Entry No." := ItemLedgerEntryLoc."Entry No.";
            FCHistDataLoc.Quantity := ItemLedgerEntryLoc."Remaining Quantity";
            FCHistDataLoc.Type := FCHistDataLoc.Type::Item;
            FCHistDataLoc."No." := ItemLedgerEntryLoc."Item No.";
            FCHistDataLoc."Amount (LCY)" :=
              (ItemLedgerEntryLoc."Cost Amount (Expected)" + ItemLedgerEntryLoc."Cost Amount (Actual)") /
                ItemLedgerEntryLoc.Quantity * ItemLedgerEntryLoc."Remaining Quantity";

            FCHistDataLoc."Planned Receipt Date" := 0D;
            FCHistDataLoc.Description := ItemLedgerEntryLoc.Description;
            FCHistDataLoc."Description 2" := '';
            FCHistDataLoc.Insert();
            NextNoLoc := NextNoLoc + 1;
        until ItemLedgerEntryLoc.Next() = 0;
    end;

    local procedure CreateHistJobLedger(var JobForecastDetailLineVar: Record "HISJob Forecast Detail Line")
    var
        JobLedgerEntryAdd: Record HISJobLedgerEntryAdd;
        JobLedgerEntryLoc: Record "Job Ledger Entry";
        FCHistDataLoc: Record "KVSPSAFC Hist. Data";
        NextNoLoc: Integer;
    begin
        NextNoLoc := GetFCHistDataEntryNo();

        JobLedgerEntryLoc.SetCurrentKey(
  JobLedgerEntryLoc."Job No.", JobLedgerEntryLoc."Entry Type", JobLedgerEntryLoc."KVSPSAWork Package Code", JobLedgerEntryLoc."KVSPSAPhase Code", JobLedgerEntryLoc."KVSPSATask Code", JobLedgerEntryLoc."KVSPSAStep Code", JobLedgerEntryLoc.Type, JobLedgerEntryLoc."No.", JobLedgerEntryLoc."Unit Price");
        JobLedgerEntryLoc.SetRange(JobLedgerEntryLoc."Job No.", JobForecastDetailLineVar."Job No.");
        JobLedgerEntryLoc.SetRange(JobLedgerEntryLoc."Entry Type", JobLedgerEntryLoc."Entry Type"::Usage);
        JobLedgerEntryLoc.SetRange(JobLedgerEntryLoc."KVSPSAWork Package Code", JobForecastDetailLineVar."Work Package Code");
        JobLedgerEntryLoc.SetRange(JobLedgerEntryLoc."KVSPSAPhase Code", JobForecastDetailLineVar."Phase Code");
        JobLedgerEntryLoc.SetRange(JobLedgerEntryLoc."KVSPSATask Code", JobForecastDetailLineVar."Task Code");
        JobLedgerEntryLoc.SetRange(JobLedgerEntryLoc."KVSPSAStep Code", JobForecastDetailLineVar."Step Code");
        JobLedgerEntryLoc.SetRange(JobLedgerEntryLoc."KVSPSABudget Line No.", JobForecastDetailLineVar."Budget Line No.");
        if not JobLedgerEntryLoc.FindSet() then
            exit;

        repeat
            FCHistDataLoc.Init();
            FCHistDataLoc."Entry No." := NextNoLoc;
            FCHistDataLoc."Table No." := Database::"Job Ledger Entry";
            FCHistDataLoc."Job Forecast No." := JobForecastDetailLineVar."Job Forecast No.";
            FCHistDataLoc."Job Budget Name" := JobForecastDetailLineVar."Job Budget Name";
            FCHistDataLoc."Job No." := JobForecastDetailLineVar."Job No.";
            FCHistDataLoc."PSP Version No." := JobForecastDetailLineVar."PSP Version No.";
            FCHistDataLoc."Job Forecast Line No." := JobForecastDetailLineVar."Job Forecast Line No.";
            FCHistDataLoc.HISJobForecastDetailLineNo := JobForecastDetailLineVar."Detail Line No.";
            FCHistDataLoc."Work Package Code" := JobForecastDetailLineVar."Work Package Code";
            FCHistDataLoc."Phase Code" := JobForecastDetailLineVar."Phase Code";
            FCHistDataLoc."Task Code" := JobForecastDetailLineVar."Task Code";
            FCHistDataLoc."Step Code" := JobForecastDetailLineVar."Step Code";
            FCHistDataLoc."HISBudget Line No." := JobForecastDetailLineVar."Budget Line No.";
            FCHistDataLoc."Document No." := JobLedgerEntryLoc."Document No.";
            FCHistDataLoc."Document Line No." := 0;
            FCHistDataLoc."Hist. Entry No." := JobLedgerEntryLoc."Entry No.";
            FCHistDataLoc.Quantity := JobLedgerEntryLoc.Quantity;
            case JobLedgerEntryLoc.Type of
                JobLedgerEntryLoc.Type::Resource:
                    FCHistDataLoc.Type := FCHistDataLoc.Type::Resource;
                JobLedgerEntryLoc.Type::Item:
                    FCHistDataLoc.Type := FCHistDataLoc.Type::Item;
                JobLedgerEntryLoc.Type::"G/L Account":
                    FCHistDataLoc.Type := FCHistDataLoc.Type::"G/L Account";
            end;
            FCHistDataLoc."No." := JobLedgerEntryLoc."No.";
            FCHistDataLoc."Amount (LCY)" := JobLedgerEntryLoc."Total Cost (LCY)";
            FCHistDataLoc."Planned Receipt Date" := 0D;
            FCHistDataLoc.Description := JobLedgerEntryLoc.Description;
            FCHistDataLoc."Description 2" := JobLedgerEntryLoc."Description 2";
            // ToDo : Advance
            //FCHistDataLoc."Pre Payment" := Advance;
            JobLedgerEntryLoc.GetAdditionEntry(JobLedgerEntryAdd);
            FCHistDataLoc."HISOverhead Level 1 (LCY)" := JobLedgerEntryAdd.OverheadLevel1LCY;
            FCHistDataLoc."HISOverhead Level 2 (LCY)" := JobLedgerEntryAdd.OverheadLevel2LCY;
            FCHistDataLoc."HISAdministrationOverhead(LCY)" := JobLedgerEntryAdd.AdministrationOverheadLCY;
            FCHistDataLoc."HISSales Overhead (LCY)" := JobLedgerEntryAdd.SalesOverheadLCY;
            FCHistDataLoc."HISRisk Overhead (LCY)" := JobLedgerEntryAdd.RiskOverheadLCY;
            FCHistDataLoc."HISInterest Overhead (LCY)" := JobLedgerEntryAdd.InterestOverheadLCY;
            FCHistDataLoc."HISTotalCostwithOverhead (LCY)" := JobLedgerEntryAdd.TotalCostwithOverheadLCY;
            FCHistDataLoc.Insert();
            NextNoLoc := NextNoLoc + 1;
        until JobLedgerEntryLoc.Next() = 0;
    end;

    internal procedure LookupCommitment(JobForecastDetailLinePar: Record "HISJob Forecast Detail Line"; FieldNoPar: Integer)
    var
        FCHistDataLoc: Record "KVSPSAFC Hist. Data";
    begin
        Clear(FCHistDataLoc);
        FCHistDataLoc.SetCurrentKey(FCHistDataLoc."Job Forecast No.", FCHistDataLoc."Job Forecast Line No.");
        FCHistDataLoc.SetRange(FCHistDataLoc."Job Forecast No.", JobForecastDetailLinePar."Job Forecast No.");
        FCHistDataLoc.SetRange(FCHistDataLoc."Job Forecast Line No.", JobForecastDetailLinePar."Job Forecast Line No.");
        FCHistDataLoc.SetRange(FCHistDataLoc.HISJobForecastDetailLineNo, JobForecastDetailLinePar."Detail Line No.");
        case FieldNoPar of
            JobForecastDetailLinePar.FieldNo("PC Purch. Comm."):
                begin
                    FCHistDataLoc.SetRange(FCHistDataLoc."Table No.", Database::"Purchase Line");
                    FCHistDataLoc.SetRange(FCHistDataLoc.Type, FCHistDataLoc.Type::Resource);
                end;

            JobForecastDetailLinePar.FieldNo("MC Commitment"):
                begin
                    FCHistDataLoc.SetRange(FCHistDataLoc."Table No.", Database::"Purchase Line");
                    FCHistDataLoc.SetFilter(
                      FCHistDataLoc.Type, '%1|%2',
                      FCHistDataLoc.Type::"G/L Account", FCHistDataLoc.Type::Item);
                end;

            JobForecastDetailLinePar.FieldNo("H Commitment"):

                FCHistDataLoc.SetRange(FCHistDataLoc."Table No.", Database::KVSPSAJobTimeLedgerEntry);

            JobForecastDetailLinePar.FieldNo("PC Commitment"):

                FCHistDataLoc.SetRange(FCHistDataLoc."Table No.", Database::KVSPSAJobTimeLedgerEntry);

            JobForecastDetailLinePar.FieldNo("MC Stock Commitment"):

                FCHistDataLoc.SetRange(FCHistDataLoc."Table No.", Database::"Item Ledger Entry");

            else
                exit;
        end;

        Page.RunModal(0, FCHistDataLoc);
    end;

    internal procedure LookupActual(JobForecastDetailLinePar: Record "HISJob Forecast Detail Line"; FieldNoPar: Integer)
    var
        FCHistDataLoc: Record "KVSPSAFC Hist. Data";
    begin
        Clear(FCHistDataLoc);
        FCHistDataLoc.SetCurrentKey(FCHistDataLoc."Job Forecast No.", FCHistDataLoc."Job Forecast Line No.", FCHistDataLoc."Table No.");
        FCHistDataLoc.SetRange(FCHistDataLoc."Job Forecast No.", JobForecastDetailLinePar."Job Forecast No.");
        FCHistDataLoc.SetRange(FCHistDataLoc."Pre Payment", false);
        FCHistDataLoc.SetRange(FCHistDataLoc."Job Forecast Line No.", JobForecastDetailLinePar."Job Forecast Line No.");
        FCHistDataLoc.SetRange(FCHistDataLoc.HISJobForecastDetailLineNo, JobForecastDetailLinePar."Detail Line No.");
        FCHistDataLoc.SetRange(FCHistDataLoc."Table No.", Database::"Job Ledger Entry");

        case FieldNoPar of
            JobForecastDetailLinePar.FieldNo("H Actual"),
            JobForecastDetailLinePar.FieldNo("PC Actual"):

                FCHistDataLoc.SetRange(FCHistDataLoc.Type, FCHistDataLoc.Type::Resource);
            JobForecastDetailLinePar.FieldNo("MC Actual"):

                FCHistDataLoc.SetFilter(
                  FCHistDataLoc.Type, '%1|%2',
                  FCHistDataLoc.Type::"G/L Account", FCHistDataLoc.Type::Item);
            JobForecastDetailLinePar.FieldNo("MC PrePayment"):
                begin
                    FCHistDataLoc.SetFilter(FCHistDataLoc.Type, '%1', FCHistDataLoc.Type::"G/L Account");
                    FCHistDataLoc.SetRange(FCHistDataLoc."Pre Payment", true);
                end;
        end;

        Page.RunModal(0, FCHistDataLoc);
    end;

    internal procedure LookupExpected(JobForecastDetailLinePar: Record "HISJob Forecast Detail Line")
    var
        PSAJobBudgetLineLoc: Record "KVSPSA Job Budget Line";
    begin
        GetBudgetLine(JobForecastDetailLinePar);
        PSAJobBudgetLineLoc := PSAJobBudgetLine;
        PSAJobBudgetLineLoc.SetRecFilter();
        Page.RunModal(0, PSAJobBudgetLineLoc);
    end;

    internal procedure OnValidateHForecast(var JobForecastDetailLineVar: Record "HISJob Forecast Detail Line")
    var
        GLSetupLoc: Record "General Ledger Setup";
        UnitCostsLcyLoc: Decimal;
    begin
        UnitCostsLcyLoc := GetUnitCostLcyHForecast(JobForecastDetailLineVar);

        GLSetupLoc.Get();

        JobForecastDetailLineVar.Validate(
          "PC Forecast",
          Round(
            UnitCostsLcyLoc * JobForecastDetailLineVar."H Forecast",
            GLSetupLoc."Amount Rounding Precision"));
    end;

    internal procedure GetUnitCostLcyHForecast(JobForecastDetailLinePar: Record "HISJob Forecast Detail Line"): Decimal
    begin
        if (JobForecastDetailLinePar."Job Forecast No." = '') or
   (JobForecastDetailLinePar."Detail Line No." = 0)
then
            exit;

        GetBudgetLine(JobForecastDetailLinePar);

        exit(PSAJobBudgetLine."Unit Cost (LCY)");
    end;

    local procedure SetZeroIfNegative(var ValueVar: Decimal)
    begin
        if ValueVar < 0 then
            ValueVar := 0;
    end;

    local procedure GetFCHistDataEntryNo(): Integer
    var
        FCHistDataLoc: Record "KVSPSAFC Hist. Data";
    begin
        FCHistDataLoc.Reset();
        FCHistDataLoc.LockTable();
        if not FCHistDataLoc.FindLast() then
            exit(1);

        exit(FCHistDataLoc."Entry No." + 1);
    end;
    // ToDo : Missing Events
    // [EventSubscriber(ObjectType::Codeunit, 5026100, 'OnBeforeInsertJobForecastLineFromPSPLine', '', false, false)]
    // local procedure TransferEffortRangeOnBeforeInsertJobForecastLineFromPSPLine(var JobForecastLineVar: Record "KVSPSAJob Forecast Line"; var PSAJobPSPLineVar: Record KVSPSAJobPSPLine)
    // begin
    //     JobForecastLineVar."HISEffort Range Code" := PSAJobPSPLineVar."HISEffort Range Code";
    // end;

    // [EventSubscriber(ObjectType::Codeunit, 5026100, 'OnAfterTransferedAllDataForJobForecastLineFromPSPLine', '', false, false)]
    // local procedure CreateBudgetlinesOnAfterTransferedAllDataForJobForecastLineFromPSPLine(var JobForecastLineVar: Record "KVSPSAJob Forecast Line"; var PSAJobPSPLineVar: Record KVSPSAJobPSPLine)
    // begin
    //     TransferBudgetLines(PSAJobPSPLineVar, JobForecastLineVar);
    // end;

    // [EventSubscriber(ObjectType::Codeunit, 5026100, 'OnSetFilterHistData', '', false, false)]
    // local procedure SetDetailLineNoFilterOnSetFilterHistData(var FCHistDataVar: Record "KVSPSAFC Hist. Data")
    // begin
    //     FCHistDataVar.SetRange("HISJobForecastDetailLineNo", 0);
    // end;

    // [EventSubscriber(ObjectType::Codeunit, 5026100, 'OnBeforeInsertFCHistDataFromJobLedgerEntry', '', false, false)]
    // local procedure CopyAdditionFieldsBeforeInsertFCHistDataFromJobLedgerEntry(var FCHistDataVar: Record "KVSPSAFC Hist. Data"; var JobLedgerEntryVar: Record "Job Ledger Entry")
    // begin
    //     FCHistDataVar."HISOverhead Level 1 (LCY)" := JobLedgerEntryVar."HISOverhead Level 1 (LCY)";
    //     FCHistDataVar."HISOverhead Level 2 (LCY)" := JobLedgerEntryVar."HISOverhead Level 2 (LCY)";
    //     FCHistDataVar."HISAdministrationOverhead(LCY)" := JobLedgerEntryVar."HISAdministrationOverhead(LCY)";
    //     FCHistDataVar."HISSales Overhead (LCY)" := JobLedgerEntryVar."HISSales Overhead (LCY)";
    //     FCHistDataVar."HISRisk Overhead (LCY)" := JobLedgerEntryVar."HISRisk Overhead (LCY)";
    //     FCHistDataVar."HISInterest Overhead (LCY)" := JobLedgerEntryVar."HISInterest Overhead (LCY)";
    //     FCHistDataVar."HISTotalCostwithOverhead (LCY)" := JobLedgerEntryVar."HISTotalCostwithOverhead (LCY)";
    // end;

    // [EventSubscriber(ObjectType::Codeunit, 5026100, 'OnBeforeInsertFCHistDataFromPurchLine', '', false, false)]
    // local procedure FillAmtWithOHFieldBeforeInsertFCHistDataFromPurchLine(var FCHistDataVar: Record "KVSPSAFC Hist. Data"; var PurchaseLineVar: Record "Purchase Line")
    // begin
    //     FCHistDataVar."Amount (LCY)" := PurchaseLineVar."HISOutstAmt w. OH Lvl 1 (LCY)";
    // end;
}
#pragma warning restore AL0432