codeunit 50601 "Job Forecast Functions Detail"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-12-10  stw     50           Created: Forecast Budget Ebene
    //                         54           Add Addition Fields
    //                         90           Set TAbleFilter "<> ''" on No.
    //                         154          Fill ForecastValues always bei Expected - Actual


    trigger OnRun()
    begin
    end;

    var
        PSAJobBudgetLine: Record "KVSPSA Job Budget Line";
        C_KVS_InternalError: Label 'Internal Error: Please check program code, field is not regarded at this place.';
        JobsSetup: Record "Jobs Setup";
        HasGotJobSetup: Boolean;
        C_KVS_WrongForecastBaseErr: Label 'Notice, the budget line (%1 %2 %3 %4 %5) does not exist. That means, the forecast ist probably obsolete and should be recreated.';

    local procedure GetJobSetup()
    begin
        if HasGotJobSetup then begin
            exit;
        end;
        JobsSetup.Get;
        HasGotJobSetup := true;
    end;

    local procedure TransferBudgetLines(var PSAJobPSPLineVar: Record KVSPSAJobPSPLine; var JobForecastLineVar: Record "KVSPSAJob Forecast Line")
    var
        JobForecastHeaderLoc: Record "KVSPSAJob Forecast Header";
        PSAJobBudgetLineLoc: Record "KVSPSA Job Budget Line";
        JobForecastDetailLineLoc: Record "HISJob Forecast Detail Line";
        LineNoLoc: Integer;
    begin
        JobForecastLineVar.TestField("Job Forecast No.");
        JobForecastHeaderLoc.Get(JobForecastLineVar."Job Forecast No.");

        PSAJobBudgetLineLoc.Reset;
        PSAJobBudgetLineLoc.SetRange("Job No.", PSAJobPSPLineVar."Job No.");
        PSAJobBudgetLineLoc.SetRange("Job Budget Name", PSAJobPSPLineVar."Job Budget Name");
        PSAJobBudgetLineLoc.SetRange("Version No.", PSAJobPSPLineVar."Version No.");
        PSAJobBudgetLineLoc.SetRange("PSP Line No.", PSAJobPSPLineVar."Line No.");
        PSAJobBudgetLineLoc.SetFilter("No.", '<>%1', '');
        PSAJobBudgetLineLoc.SetAutoCalcFields(
          "Budget Overhead Level 1 (LCY)", "Budget Overhead Level 2 (LCY)", "Budget Total Cost w. Oh. (LCY)",
          "Budget Sales Overhead (LCY)", "Budget Administr. Oh. (LCY)", "Budget Risk Overhead (LCY)", "Budget Interest Overhead (LCY)",
          "Usg. Overhead Level 1 (LCY)", "Usg. Overhead Level 2 (LCY)", "Usg. Total Cost with Oh. (LCY)",
          "Usg. Sales Overhead (LCY)", "Usg. Administration Oh. (LCY)", "Usg. Risk Overhead (LCY)", "Usg. Interest Overhead (LCY)");
        if not PSAJobBudgetLineLoc.FINDSET(FALSE) then begin
            exit;
        end;
        LineNoLoc := 10000;
        repeat
            JobForecastDetailLineLoc.Init;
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
        until PSAJobBudgetLineLoc.Next = 0;
    end;

    local procedure CalculateForcastLine(var JobForecastDetailLineVar: Record "HISJob Forecast Detail Line")
    begin
        // Calculating Values for Job Forecast Detail Line
        GetBudgetLine(JobForecastDetailLineVar);

        GetJobSetup;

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
        JobForecastDetailLineVar.CalculateDifferenceFields;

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
        if JobForecastDetailLineVar."H EAC Prev. Version" = 0 then begin
            JobForecastDetailLineVar."H Forecast" := JobForecastDetailLineVar."H Expected" - JobForecastDetailLineVar."H Confirmation";
        end else begin
            JobForecastDetailLineVar."H Forecast" := JobForecastDetailLineVar."H EAC Prev. Version" - JobForecastDetailLineVar."H Confirmation";
        end;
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
        if JobForecastDetailLineVar."PC EAC Prev. Version" = 0 then begin
            JobForecastDetailLineVar."PC Forecast" := JobForecastDetailLineVar."PC Expected" - JobForecastDetailLineVar."PC Confirmation";
        end else begin
            JobForecastDetailLineVar."PC Forecast" := JobForecastDetailLineVar."PC EAC Prev. Version" - JobForecastDetailLineVar."PC Confirmation";
        end;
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
        end else begin
            JobForecastDetailLineVar."MC Confirmation" := JobForecastDetailLineVar."MC Actual" + JobForecastDetailLineVar."MC Commitment" + JobForecastDetailLineVar."MC Stock Commitment";
        end;
        if JobForecastDetailLineVar."MC EAC Prev. Version" = 0 then begin
            JobForecastDetailLineVar."MC Forecast" := JobForecastDetailLineVar."MC Expected" - JobForecastDetailLineVar."MC Confirmation";
        end else begin
            JobForecastDetailLineVar."MC Forecast" := JobForecastDetailLineVar."MC EAC Prev. Version" - JobForecastDetailLineVar."MC Confirmation";
        end;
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
                    then begin
                        exit(PSAJobBudgetLine."Quantity (Base)");
                    end;
                    exit(0);
                end;

            JobForecastDetailLineLoc.FieldNo("PC Expected"):
                begin
                    if PSAJobBudgetLine.Type in
                          [PSAJobBudgetLine.Type::Resource, PSAJobBudgetLine.Type::"Group (Resource)"]
                    then begin
                        exit(PSAJobBudgetLine."Total Cost (LCY)");
                    end;
                    exit(0);
                end;

            JobForecastDetailLineLoc.FieldNo("MC Expected"):
                begin
                    if PSAJobBudgetLine.Type in
                          [PSAJobBudgetLine.Type::Item, PSAJobBudgetLine.Type::"G/L Account"]
                    then begin
                        exit(PSAJobBudgetLine."Total Cost (LCY)");
                    end;
                    exit(0);
                end;
        end;
    end;

    local procedure GetEACPreVersion(JobForecastDetailLinePar: Record "HISJob Forecast Detail Line"; FieldNoPar: Integer): Decimal
    var
        JobFCastHdrLoc: Record "KVSPSAJob Forecast Header";
        JobForecastDetailLineLoc: Record "HISJob Forecast Detail Line";
    begin
        JobFCastHdrLoc.Get(JobForecastDetailLinePar."Job Forecast No.");
        if JobFCastHdrLoc."Based on Forecast No." = '' then begin
            exit;
        end;

        // expected values are based on previous forecast
        JobForecastDetailLineLoc.Reset;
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
        if not JobForecastDetailLineLoc.FindFirst then begin
            exit;
        end;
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
            else begin
                Error(C_KVS_InternalError);
            end;
        end;
    end;

    local procedure GetActualValuesJobLedgerEntry(FieldNoPar: Integer): Decimal
    var
        JobLedgerEntryLoc: Record "Job Ledger Entry";
        JobForecastDetailLineLoc: Record "HISJob Forecast Detail Line";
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
        JobLedgerEntryLoc.SetRange(Advance, false);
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
                    JobLedgerEntryLoc.SetRange(Advance, true);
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
        if FieldNoPar = JobForecastDetailLineLoc.FieldNo("MC Stock Commitment") then begin
            exit(ExtPSAJobBudgetLineLoc.CalcStockLiability(PSAJobBudgetLine));
        end;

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
                else begin
                    Error(C_KVS_InternalError);
                end;
            end;
        end;

        FCHistDataLoc.Reset;
        FCHistDataLoc.SetCurrentKey("Job Forecast No.", "Job Forecast Line No.", "Table No.");
        FCHistDataLoc.SetRange("Job Forecast No.", JobForecastDetailLinePar."Job Forecast No.");
        FCHistDataLoc.SetRange("Job Forecast Line No.", JobForecastDetailLinePar."Job Forecast Line No.");
        FCHistDataLoc.SetRange("HISJob Forecast Detail Line No.", JobForecastDetailLinePar."Detail Line No.");
        FCHistDataLoc.SetRange("Table No.", DATABASE::"Purchase Line");
        case FieldNoPar of
            JobForecastDetailLineLoc.FieldNo("PC Purch. Comm."):
                FCHistDataLoc.SetRange(Type, FCHistDataLoc.Type::Resource);
            JobForecastDetailLineLoc.FieldNo("MC Confirmation"):
                begin
                    FCHistDataLoc.SetFilter(Type, '%1|%2', FCHistDataLoc.Type::Item, FCHistDataLoc.Type::"G/L Account");
                end;
            else begin
                Error(C_KVS_InternalError);
            end;
        end;

        FCHistDataLoc.CalcSums("Amount (LCY)");
        exit(FCHistDataLoc."Amount (LCY)");
    end;

    local procedure GetTotalPriceActualValuesJLE(FieldNoPar: Integer): Decimal
    var
        JobLedgerEntryLoc: Record "Job Ledger Entry";
        JobForecastDetailLineLoc: Record "HISJob Forecast Detail Line";
    begin
        // Definitions of Parameter:
        // FieldNoPar = Field ID for the calculated Value
        with JobLedgerEntryLoc do begin
            Reset;
            SetCurrentKey("Job No.", "KVSPSAWork Package Code", "KVSPSAPhase Code", "KVSPSATask Code", "KVSPSAStep Code", "Posting Date");
            SetRange("Job No.", PSAJobBudgetLine."Job No.");
            SetRange("KVSPSAWork Package Code", PSAJobBudgetLine."Work Package Code");
            SetRange("KVSPSAPhase Code", PSAJobBudgetLine."Phase Code");
            SetRange("KVSPSATask Code", PSAJobBudgetLine."Task Code");
            SetRange("KVSPSAStep Code", PSAJobBudgetLine."Step Code");
            SetRange("KVSPSABudget Line No.", PSAJobBudgetLine."Line No.");
            case FieldNoPar of
                JobForecastDetailLineLoc.FieldNo("Sales Profit Confirmation"):
                    begin
                        SetRange("Entry Type", "Entry Type"::Sale);
                        CalcSums("Total Price (LCY)");
                        exit("Total Price (LCY)");
                    end;
            end;
        end;
    end;

    local procedure GetBudgetLine(JobForecastDetailLinePar: Record "HISJob Forecast Detail Line")
    begin
        // Get Budget Line for Calculation Expected and Actual Values
        with PSAJobBudgetLine do begin
            Clear(PSAJobBudgetLine);
            SetAutoCalcFields("Quantity (Base)", "Total Cost (LCY)", "Total Price (LCY)");
            if not Get(JobForecastDetailLinePar."Job No.", JobForecastDetailLinePar."Job Budget Name", JobForecastDetailLinePar."PSP Version No.",
               JobForecastDetailLinePar."PSP Line No.", JobForecastDetailLinePar."Budget Line No.")
            then begin
                Message(C_KVS_WrongForecastBaseErr,
                  JobForecastDetailLinePar."Job No.", JobForecastDetailLinePar."Job Budget Name", JobForecastDetailLinePar."PSP Version No.",
                  JobForecastDetailLinePar."PSP Line No.", JobForecastDetailLinePar."Budget Line No.");
            end;
        end;
    end;

    local procedure CalculateEarnedValue(var JobForecastDetailLineVar: Record "HISJob Forecast Detail Line")
    begin
        // EV = (IC / EAC * BAC)
        with JobForecastDetailLineVar do begin
            if "MC EAC" = 0 then begin
                "MC Earned Value (data date)" := 0;
            end else begin
                "MC Earned Value (data date)" :=
                  "MC Confirmation" / "MC EAC" * "MC Expected";
            end;

            if "PC EAC" = 0 then begin
                "PC Earned Value (data date)" := 0;
            end else begin
                "PC Earned Value (data date)" :=
                  "PC Confirmation" / "PC EAC" * "PC Expected";
            end;

            "Total Earned Value (Data date)" := "PC Earned Value (data date)" +
              "MC Earned Value (data date)";
        end;
    end;

    internal procedure CalculateFieldsIfForcastChange(var JobForecastDetailLineVar: Record "HISJob Forecast Detail Line")
    begin
        with JobForecastDetailLineVar do begin
            "H EAC" :=
              "H Actual" +
              "H Commitment" +
              "H Forecast";

            "PC EAC" :=
              "PC Actual" +
              "PC Commitment" +
              "PC Purch. Comm." +
              "PC Forecast";

            "MC EAC" :=
              "MC Actual" +
              "MC Commitment" +
              "MC Stock Commitment" +
              "MC Forecast";

            "Sales Profit EAC" :=
              "Sales Profit Actual" +
              "Sales Profit Forecast";

            "Total EAC" :=
              "PC EAC" +
              "MC EAC";

            CalculateEarnedValue(JobForecastDetailLineVar);
            CalculateDifferenceFields;
        end;
    end;

    local procedure CreatePurchaseCommitment(var JobForecastDetailLineVar: Record "HISJob Forecast Detail Line")
    var
        FCHistDataLoc: Record "KVSPSAFC Hist. Data";
        PurchlineLoc: Record "Purchase Line";
        NextNoLoc: Integer;
    begin
        // create Commitment Lines on create Forecast and Reopen from Forecast
        NextNoLoc := GetFCHistDataEntryNo;

        with PurchlineLoc do begin
            // NAV Purchase Lines Type Order
            Reset;
            SetCurrentKey("Job No.", "KVSPSAWork Package Code", Type, "No.", "Document Type");
            SetRange("Document Type", "Document Type"::Order);
            SetFilter(Type, '%1..%2', Type::"G/L Account",
              Type::Resource);
            SetRange("Job No.", JobForecastDetailLineVar."Job No.");
            SetRange("KVSPSAWork Package Code", JobForecastDetailLineVar."Work Package Code");
            SetRange("KVSPSAPhase Code", JobForecastDetailLineVar."Phase Code");
            SetRange("KVSPSATask Code", JobForecastDetailLineVar."Task Code");
            SetRange("KVSPSAStep Code", JobForecastDetailLineVar."Step Code");
            SetRange("KVSPSABudget Line No.", JobForecastDetailLineVar."Budget Line No.");
            SetFilter("Outstanding Qty. (Base)", '<>0');
            if not FindSet then begin
                exit;
            end;

            repeat
                FCHistDataLoc.Init;
                FCHistDataLoc."Entry No." := NextNoLoc;
                FCHistDataLoc."Table No." := DATABASE::"Purchase Line";
                FCHistDataLoc."Job Forecast No." := JobForecastDetailLineVar."Job Forecast No.";
                FCHistDataLoc."Job Budget Name" := JobForecastDetailLineVar."Job Budget Name";
                FCHistDataLoc."Job No." := JobForecastDetailLineVar."Job No.";
                FCHistDataLoc."PSP Version No." := JobForecastDetailLineVar."PSP Version No.";
                FCHistDataLoc."Job Forecast Line No." := JobForecastDetailLineVar."Job Forecast Line No.";
                FCHistDataLoc."HISJob Forecast Detail Line No." := JobForecastDetailLineVar."Detail Line No.";
                FCHistDataLoc."Work Package Code" := JobForecastDetailLineVar."Work Package Code";
                FCHistDataLoc."Phase Code" := JobForecastDetailLineVar."Phase Code";
                FCHistDataLoc."Task Code" := JobForecastDetailLineVar."Task Code";
                FCHistDataLoc."Step Code" := JobForecastDetailLineVar."Step Code";
                FCHistDataLoc."HISBudget Line No." := JobForecastDetailLineVar."Budget Line No.";
                FCHistDataLoc."Document No." := "Document No.";
                FCHistDataLoc."Document Line No." := "Line No.";
                FCHistDataLoc.Quantity := "Outstanding Qty. (Base)";
                FCHistDataLoc.Type := Type;
                FCHistDataLoc."No." := "No.";
                FCHistDataLoc."Amount (LCY)" := "HISOutstAmt w. OH Lvl 1 (LCY)";
                FCHistDataLoc."Planned Receipt Date" := "Planned Receipt Date";
                FCHistDataLoc.Description := Description;
                FCHistDataLoc."Description 2" := "Description 2";
                FCHistDataLoc.Insert(false);
                NextNoLoc := NextNoLoc + 1;
            until Next = 0;
        end;
    end;

    local procedure CreateTimeCommitment(var JobForecastDetailLineVar: Record "HISJob Forecast Detail Line")
    var
        FCHistDataLoc: Record "KVSPSAFC Hist. Data";
        JobTimeLedgerEntryLoc: Record "KVSPSAJobTimeLedgerEntry";
        NextNoLoc: Integer;
    begin
        // create Commitment Lines on create Forecast and Reopen form Forecast
        NextNoLoc := GetFCHistDataEntryNo;

        with JobTimeLedgerEntryLoc do begin
            Reset;
            SetCurrentKey(
              "Job No.", "Work Package Code", "Phase Code", "Task Code", "Step Code", "Transfered into Job", "Correction of Entry No.");
            SetRange("Job No.", JobForecastDetailLineVar."Job No.");
            SetRange("Work Package Code", JobForecastDetailLineVar."Work Package Code");
            SetRange("Phase Code", JobForecastDetailLineVar."Phase Code");
            SetRange("Task Code", JobForecastDetailLineVar."Task Code");
            SetRange("Step Code", JobForecastDetailLineVar."Step Code");
            SetRange("Budget Line No.", JobForecastDetailLineVar."Budget Line No.");
            SetRange("Transfered into Job", false);
            SetRange("Correction of Entry No.", 0);
            if not FINDSET(FALSE) then begin
                exit;
            end;

            repeat
                FCHistDataLoc.Init;
                FCHistDataLoc."Entry No." := NextNoLoc;
                FCHistDataLoc."Table No." := DATABASE::"KVSPSAJobTimeLedgerEntry";
                FCHistDataLoc."Job Forecast No." := JobForecastDetailLineVar."Job Forecast No.";
                FCHistDataLoc."Job Budget Name" := JobForecastDetailLineVar."Job Budget Name";
                FCHistDataLoc."Job No." := JobForecastDetailLineVar."Job No.";
                FCHistDataLoc."PSP Version No." := JobForecastDetailLineVar."PSP Version No.";
                FCHistDataLoc."Job Forecast Line No." := JobForecastDetailLineVar."Job Forecast Line No.";
                FCHistDataLoc."HISJob Forecast Detail Line No." := JobForecastDetailLineVar."Detail Line No.";
                FCHistDataLoc."Work Package Code" := JobForecastDetailLineVar."Work Package Code";
                FCHistDataLoc."Phase Code" := JobForecastDetailLineVar."Phase Code";
                FCHistDataLoc."Task Code" := JobForecastDetailLineVar."Task Code";
                FCHistDataLoc."Step Code" := JobForecastDetailLineVar."Step Code";
                FCHistDataLoc."HISBudget Line No." := JobForecastDetailLineVar."Budget Line No.";
                FCHistDataLoc."Document No." := '';
                FCHistDataLoc."Document Line No." := 0;
                FCHistDataLoc."Hist. Entry No." := "Entry No.";
                FCHistDataLoc.Quantity := "Quantity (Base)";
                FCHistDataLoc.Type := FCHistDataLoc.Type::Resource;
                FCHistDataLoc."No." := "Resource No.";
                FCHistDataLoc."Amount (LCY)" := "Total Cost (LCY)";
                FCHistDataLoc."Planned Receipt Date" := 0D;
                FCHistDataLoc.Description := Description;
                FCHistDataLoc."Description 2" := "Description 2";
                FCHistDataLoc.Insert(false);
                NextNoLoc := NextNoLoc + 1;
            until Next = 0;
        end;
    end;

    local procedure CreateStockCommitment(var JobForecastDetailLineVar: Record "HISJob Forecast Detail Line")
    var
        FCHistDataLoc: Record "KVSPSAFC Hist. Data";
        ItemLedgerEntryLoc: Record "Item Ledger Entry";
        NextNoLoc: Integer;
    begin
        // create Commitment Lines on create Forecast and Reopen form Forecast
        NextNoLoc := GetFCHistDataEntryNo;

        with ItemLedgerEntryLoc do begin
            SetCurrentKey(
              "Job No.", "KVSPSAWork Package Code", "KVSPSAPhase Code", "KVSPSATask Code", "KVSPSAStep Code", "KVSPSABudget Line No.", Open, "Entry Type");
            SetRange("Job No.", JobForecastDetailLineVar."Job No.");
            SetRange("KVSPSAWork Package Code", JobForecastDetailLineVar."Work Package Code");
            SetRange("KVSPSAPhase Code", JobForecastDetailLineVar."Phase Code");
            SetRange("KVSPSATask Code", JobForecastDetailLineVar."Task Code");
            SetRange("KVSPSAStep Code", JobForecastDetailLineVar."Step Code");
            SetRange(Open, true);
            SetRange("Entry Type", "Entry Type"::Purchase);
            SetAutoCalcFields("Cost Amount (Expected)", "Cost Amount (Actual)");
            if not FINDSET(FALSE) then begin
                exit;
            end;
            repeat
                FCHistDataLoc.Init;
                FCHistDataLoc."Entry No." := NextNoLoc;
                FCHistDataLoc."Table No." := DATABASE::"Item Ledger Entry";
                FCHistDataLoc."Job Forecast No." := JobForecastDetailLineVar."Job Forecast No.";
                FCHistDataLoc."Job Budget Name" := JobForecastDetailLineVar."Job Budget Name";
                FCHistDataLoc."Job No." := JobForecastDetailLineVar."Job No.";
                FCHistDataLoc."PSP Version No." := JobForecastDetailLineVar."PSP Version No.";
                FCHistDataLoc."Job Forecast Line No." := JobForecastDetailLineVar."Job Forecast Line No.";
                FCHistDataLoc."HISJob Forecast Detail Line No." := JobForecastDetailLineVar."Detail Line No.";
                FCHistDataLoc."Work Package Code" := JobForecastDetailLineVar."Work Package Code";
                FCHistDataLoc."Phase Code" := JobForecastDetailLineVar."Phase Code";
                FCHistDataLoc."Task Code" := JobForecastDetailLineVar."Task Code";
                FCHistDataLoc."Step Code" := JobForecastDetailLineVar."Step Code";
                FCHistDataLoc."HISBudget Line No." := JobForecastDetailLineVar."Budget Line No.";
                FCHistDataLoc."Document No." := "Document No.";
                FCHistDataLoc."Document Line No." := 0;
                FCHistDataLoc."Hist. Entry No." := "Entry No.";
                FCHistDataLoc.Quantity := "Remaining Quantity";
                FCHistDataLoc.Type := FCHistDataLoc.Type::Item;
                FCHistDataLoc."No." := "Item No.";
                FCHistDataLoc."Amount (LCY)" :=
                  ("Cost Amount (Expected)" + "Cost Amount (Actual)") /
                    Quantity * "Remaining Quantity";

                FCHistDataLoc."Planned Receipt Date" := 0D;
                FCHistDataLoc.Description := Description;
                FCHistDataLoc."Description 2" := '';
                FCHistDataLoc.Insert;
                NextNoLoc := NextNoLoc + 1;
            until Next = 0;
        end;
    end;

    local procedure CreateHistJobLedger(var JobForecastDetailLineVar: Record "HISJob Forecast Detail Line")
    var
        FCHistDataLoc: Record "KVSPSAFC Hist. Data";
        JobLedgerEntryLoc: Record "Job Ledger Entry";
        NextNoLoc: Integer;
    begin
        NextNoLoc := GetFCHistDataEntryNo;

        with JobLedgerEntryLoc do begin
            SetCurrentKey(
              "Job No.", "Entry Type", "KVSPSAWork Package Code", "KVSPSAPhase Code", "KVSPSATask Code", "KVSPSAStep Code", Type, "No.", "Unit Price");
            SetRange("Job No.", JobForecastDetailLineVar."Job No.");
            SetRange("Entry Type", "Entry Type"::Usage);
            SetRange("KVSPSAWork Package Code", JobForecastDetailLineVar."Work Package Code");
            SetRange("KVSPSAPhase Code", JobForecastDetailLineVar."Phase Code");
            SetRange("KVSPSATask Code", JobForecastDetailLineVar."Task Code");
            SetRange("KVSPSAStep Code", JobForecastDetailLineVar."Step Code");
            SetRange("KVSPSABudget Line No.", JobForecastDetailLineVar."Budget Line No.");
            if not FindSet then begin
                exit;
            end;

            repeat
                FCHistDataLoc.Init;
                FCHistDataLoc."Entry No." := NextNoLoc;
                FCHistDataLoc."Table No." := DATABASE::"Job Ledger Entry";
                FCHistDataLoc."Job Forecast No." := JobForecastDetailLineVar."Job Forecast No.";
                FCHistDataLoc."Job Budget Name" := JobForecastDetailLineVar."Job Budget Name";
                FCHistDataLoc."Job No." := JobForecastDetailLineVar."Job No.";
                FCHistDataLoc."PSP Version No." := JobForecastDetailLineVar."PSP Version No.";
                FCHistDataLoc."Job Forecast Line No." := JobForecastDetailLineVar."Job Forecast Line No.";
                FCHistDataLoc."HISJob Forecast Detail Line No." := JobForecastDetailLineVar."Detail Line No.";
                FCHistDataLoc."Work Package Code" := JobForecastDetailLineVar."Work Package Code";
                FCHistDataLoc."Phase Code" := JobForecastDetailLineVar."Phase Code";
                FCHistDataLoc."Task Code" := JobForecastDetailLineVar."Task Code";
                FCHistDataLoc."Step Code" := JobForecastDetailLineVar."Step Code";
                FCHistDataLoc."HISBudget Line No." := JobForecastDetailLineVar."Budget Line No.";
                FCHistDataLoc."Document No." := "Document No.";
                FCHistDataLoc."Document Line No." := 0;
                FCHistDataLoc."Hist. Entry No." := "Entry No.";
                FCHistDataLoc.Quantity := Quantity;
                case Type of
                    Type::Resource:
                        FCHistDataLoc.Type := FCHistDataLoc.Type::Resource;
                    Type::Item:
                        FCHistDataLoc.Type := FCHistDataLoc.Type::Item;
                    Type::"G/L Account":
                        FCHistDataLoc.Type := FCHistDataLoc.Type::"G/L Account";
                end;
                FCHistDataLoc."No." := "No.";
                FCHistDataLoc."Amount (LCY)" := "Total Cost (LCY)";
                FCHistDataLoc."Planned Receipt Date" := 0D;
                FCHistDataLoc.Description := Description;
                FCHistDataLoc."Description 2" := "Description 2";
                FCHistDataLoc."Pre Payment" := Advance;
                FCHistDataLoc."HISOverhead Level 1 (LCY)" := "HISOverhead Level 1 (LCY)";
                FCHistDataLoc."HISOverhead Level 2 (LCY)" := "HISOverhead Level 2 (LCY)";
                FCHistDataLoc."HISAdministrationOverhead(LCY)" := "HISAdministrationOverhead(LCY)";
                FCHistDataLoc."HISSales Overhead (LCY)" := "HISSales Overhead (LCY)";
                FCHistDataLoc."HISRisk Overhead (LCY)" := "HISRisk Overhead (LCY)";
                FCHistDataLoc."HISInterest Overhead (LCY)" := "HISInterest Overhead (LCY)";
                FCHistDataLoc."HISTotalCostwithOverhead (LCY)" := "HISTotalCostwithOverhead (LCY)";
                FCHistDataLoc.Insert;
                NextNoLoc := NextNoLoc + 1;
            until Next = 0;
        end;
    end;

    internal procedure LookupCommitment(JobForecastDetailLinePar: Record "HISJob Forecast Detail Line"; FieldNoPar: Integer)
    var
        FCHistDataLoc: Record "KVSPSAFC Hist. Data";
    begin
        with FCHistDataLoc do begin
            Clear(FCHistDataLoc);
            SetCurrentKey("Job Forecast No.", "Job Forecast Line No.");
            SetRange("Job Forecast No.", JobForecastDetailLinePar."Job Forecast No.");
            SetRange("Job Forecast Line No.", JobForecastDetailLinePar."Job Forecast Line No.");
            SetRange("HISJob Forecast Detail Line No.", JobForecastDetailLinePar."Detail Line No.");
            case FieldNoPar of
                JobForecastDetailLinePar.FieldNo("PC Purch. Comm."):
                    begin
                        SetRange("Table No.", DATABASE::"Purchase Line");
                        SetRange(Type, Type::Resource);
                    end;

                JobForecastDetailLinePar.FieldNo("MC Commitment"):
                    begin
                        SetRange("Table No.", DATABASE::"Purchase Line");
                        SetFilter(
                          Type, '%1|%2',
                          Type::"G/L Account", Type::Item);
                    end;

                JobForecastDetailLinePar.FieldNo("H Commitment"):
                    begin
                        SetRange("Table No.", DATABASE::"KVSPSAJobTimeLedgerEntry");
                    end;

                JobForecastDetailLinePar.FieldNo("PC Commitment"):
                    begin
                        SetRange("Table No.", DATABASE::"KVSPSAJobTimeLedgerEntry");
                    end;

                JobForecastDetailLinePar.FieldNo("MC Stock Commitment"):
                    begin
                        SetRange("Table No.", DATABASE::"Item Ledger Entry");
                    end;

                else begin
                    exit;
                end;
            end;

            PAGE.RunModal(0, FCHistDataLoc);
        end;
    end;

    internal procedure LookupActual(JobForecastDetailLinePar: Record "HISJob Forecast Detail Line"; FieldNoPar: Integer)
    var
        FCHistDataLoc: Record "KVSPSAFC Hist. Data";
    begin
        with FCHistDataLoc do begin
            Clear(FCHistDataLoc);
            SetCurrentKey("Job Forecast No.", "Job Forecast Line No.", "Table No.");
            SetRange("Job Forecast No.", JobForecastDetailLinePar."Job Forecast No.");
            SetRange("Pre Payment", false);
            SetRange("Job Forecast Line No.", JobForecastDetailLinePar."Job Forecast Line No.");
            SetRange("HISJob Forecast Detail Line No.", JobForecastDetailLinePar."Detail Line No.");
            SetRange("Table No.", DATABASE::"Job Ledger Entry");

            case FieldNoPar of
                JobForecastDetailLinePar.FieldNo("H Actual"),
                JobForecastDetailLinePar.FieldNo("PC Actual"):
                    begin
                        SetRange(Type, Type::Resource);
                    end;
                JobForecastDetailLinePar.FieldNo("MC Actual"):
                    begin
                        SetFilter(
                          Type, '%1|%2',
                          Type::"G/L Account", Type::Item);
                    end;
                JobForecastDetailLinePar.FieldNo("MC PrePayment"):
                    begin
                        SetFilter(Type, '%1', Type::"G/L Account");
                        SetRange("Pre Payment", true);
                    end;
            end;

            PAGE.RunModal(0, FCHistDataLoc);
        end;
    end;

    internal procedure LookupExpected(JobForecastDetailLinePar: Record "HISJob Forecast Detail Line")
    var
        PSAJobBudgetLineLoc: Record "KVSPSA Job Budget Line";
    begin
        with PSAJobBudgetLineLoc do begin
            GetBudgetLine(JobForecastDetailLinePar);
            PSAJobBudgetLineLoc := PSAJobBudgetLine;
            SetRecFilter;
            PAGE.RunModal(0, PSAJobBudgetLineLoc);
        end;
    end;

    internal procedure OnValidateHForecast(var JobForecastDetailLineVar: Record "HISJob Forecast Detail Line")
    var
        GLSetupLoc: Record "General Ledger Setup";
        UnitCostsLcyLoc: Decimal;
    begin
        with JobForecastDetailLineVar do begin
            UnitCostsLcyLoc := GetUnitCostLcyHForecast(JobForecastDetailLineVar);

            GLSetupLoc.Get;

            JobForecastDetailLineVar.Validate(
              "PC Forecast",
              Round(
                UnitCostsLcyLoc * JobForecastDetailLineVar."H Forecast",
                GLSetupLoc."Amount Rounding Precision"));
        end;
    end;

    internal procedure GetUnitCostLcyHForecast(JobForecastDetailLinePar: Record "HISJob Forecast Detail Line"): Decimal
    begin
        with PSAJobBudgetLine do begin
            if (JobForecastDetailLinePar."Job Forecast No." = '') or
               (JobForecastDetailLinePar."Detail Line No." = 0)
            then begin
                exit;
            end;

            GetBudgetLine(JobForecastDetailLinePar);

            exit("Unit Cost (LCY)");
        end;
    end;

    local procedure SetZeroIfNegative(var ValueVar: Decimal)
    begin
        if ValueVar < 0 then begin
            ValueVar := 0;
        end;
    end;

    local procedure GetFCHistDataEntryNo(): Integer
    var
        FCHistDataLoc: Record "KVSPSAFC Hist. Data";
    begin
        with FCHistDataLoc do begin
            Reset;
            LockTable;
            if not FindLast then begin
                exit(1);
            end;

            exit("Entry No." + 1);
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, 5026100, 'OnBeforeInsertJobForecastLineFromPSPLine', '', false, false)]
    local procedure TransferEffortRangeOnBeforeInsertJobForecastLineFromPSPLine(var JobForecastLineVar: Record "KVSPSAJob Forecast Line"; var PSAJobPSPLineVar: Record KVSPSAJobPSPLine)
    begin
        JobForecastLineVar."HISEffort Range Code" := PSAJobPSPLineVar."HISEffort Range Code";
    end;

    [EventSubscriber(ObjectType::Codeunit, 5026100, 'OnAfterTransferedAllDataForJobForecastLineFromPSPLine', '', false, false)]
    local procedure CreateBudgetlinesOnAfterTransferedAllDataForJobForecastLineFromPSPLine(var JobForecastLineVar: Record "KVSPSAJob Forecast Line"; var PSAJobPSPLineVar: Record KVSPSAJobPSPLine)
    begin
        TransferBudgetLines(PSAJobPSPLineVar, JobForecastLineVar);
    end;

    [EventSubscriber(ObjectType::Codeunit, 5026100, 'OnSetFilterHistData', '', false, false)]
    local procedure SetDetailLineNoFilterOnSetFilterHistData(var FCHistDataVar: Record "KVSPSAFC Hist. Data")
    begin
        FCHistDataVar.SetRange("HISJob Forecast Detail Line No.", 0);
    end;

    [EventSubscriber(ObjectType::Codeunit, 5026100, 'OnBeforeInsertFCHistDataFromJobLedgerEntry', '', false, false)]
    local procedure CopyAdditionFieldsBeforeInsertFCHistDataFromJobLedgerEntry(var FCHistDataVar: Record "KVSPSAFC Hist. Data"; var JobLedgerEntryVar: Record "Job Ledger Entry")
    begin
        FCHistDataVar."HISOverhead Level 1 (LCY)" := JobLedgerEntryVar."HISOverhead Level 1 (LCY)";
        FCHistDataVar."HISOverhead Level 2 (LCY)" := JobLedgerEntryVar."HISOverhead Level 2 (LCY)";
        FCHistDataVar."HISAdministrationOverhead(LCY)" := JobLedgerEntryVar."HISAdministrationOverhead(LCY)";
        FCHistDataVar."HISSales Overhead (LCY)" := JobLedgerEntryVar."HISSales Overhead (LCY)";
        FCHistDataVar."HISRisk Overhead (LCY)" := JobLedgerEntryVar."HISRisk Overhead (LCY)";
        FCHistDataVar."HISInterest Overhead (LCY)" := JobLedgerEntryVar."HISInterest Overhead (LCY)";
        FCHistDataVar."HISTotalCostwithOverhead (LCY)" := JobLedgerEntryVar."HISTotalCostwithOverhead (LCY)";
    end;

    [EventSubscriber(ObjectType::Codeunit, 5026100, 'OnBeforeInsertFCHistDataFromPurchLine', '', false, false)]
    local procedure FillAmtWithOHFieldBeforeInsertFCHistDataFromPurchLine(var FCHistDataVar: Record "KVSPSAFC Hist. Data"; var PurchaseLineVar: Record "Purchase Line")
    begin
        FCHistDataVar."Amount (LCY)" := PurchaseLineVar."HISOutstAmt w. OH Lvl 1 (LCY)";
    end;
}

