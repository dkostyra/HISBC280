codeunit 50601 HISJobForecastFunctionsDetail
{
    var
        JobsSetup: Record "Jobs Setup";
        PSAJobBudgetLine: Record "KVSPSA Job Budget Line";
        HasGotJobSetup: Boolean;
        C_KVS_InternalError: Label 'Internal Error: Please check program code, field is not regarded at this place.';
        C_KVS_WrongForecastBaseErr: Label 'Notice, the budget line (%1 %2 %3 %4 %5) does not exist. That means, the forecast ist probably obsolete and should be recreated.';

    internal procedure CalculateFieldsIfForecastChange(var JobForecastDetailLineVar: Record HISJobForecastDetailLine)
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

    internal procedure GetUnitCostLcyHForecast(JobForecastDetailLinePar: Record HISJobForecastDetailLine): Decimal
    begin
        if (JobForecastDetailLinePar."Job Forecast No." = '') or
            (JobForecastDetailLinePar."Detail Line No." = 0)
        then
            exit;

        GetBudgetLine(JobForecastDetailLinePar);

        exit(PSAJobBudgetLine."Unit Cost (LCY)");
    end;

    internal procedure LookupActual(JobForecastDetailLinePar: Record HISJobForecastDetailLine; FieldNoPar: Integer)
    var
#pragma warning disable AL0432 // RollingPlanning
        KVSPSAFCHistData: Record "KVSPSAFC Hist. Data";
#pragma warning restore AL0432
    begin
        Clear(KVSPSAFCHistData);
        KVSPSAFCHistData.SetCurrentKey(KVSPSAFCHistData."Job Forecast No.", KVSPSAFCHistData."Job Forecast Line No.", KVSPSAFCHistData."Table No.");
        KVSPSAFCHistData.SetRange(KVSPSAFCHistData."Job Forecast No.", JobForecastDetailLinePar."Job Forecast No.");
        KVSPSAFCHistData.SetRange(KVSPSAFCHistData."Pre Payment", false);
        KVSPSAFCHistData.SetRange(KVSPSAFCHistData."Job Forecast Line No.", JobForecastDetailLinePar."Job Forecast Line No.");
#pragma warning disable AL0432 // RollingPlanning        
        KVSPSAFCHistData.SetRange(KVSPSAFCHistData.HISJobForecastDetailLineNo, JobForecastDetailLinePar."Detail Line No.");
#pragma warning restore AL0432        
        KVSPSAFCHistData.SetRange(KVSPSAFCHistData."Table No.", Database::"Job Ledger Entry");

        case FieldNoPar of
            JobForecastDetailLinePar.FieldNo("H Actual"),
            JobForecastDetailLinePar.FieldNo("PC Actual"):

                KVSPSAFCHistData.SetRange(KVSPSAFCHistData.Type, KVSPSAFCHistData.Type::Resource);
            JobForecastDetailLinePar.FieldNo("MC Actual"):

                KVSPSAFCHistData.SetFilter(
                  KVSPSAFCHistData.Type, '%1|%2',
                  KVSPSAFCHistData.Type::"G/L Account", KVSPSAFCHistData.Type::Item);
            JobForecastDetailLinePar.FieldNo("MC PrePayment"):
                begin
                    KVSPSAFCHistData.SetFilter(KVSPSAFCHistData.Type, '%1', KVSPSAFCHistData.Type::"G/L Account");
                    KVSPSAFCHistData.SetRange(KVSPSAFCHistData."Pre Payment", true);
                end;
        end;

        Page.RunModal(0, KVSPSAFCHistData);
    end;

    internal procedure LookupCommitment(JobForecastDetailLinePar: Record HISJobForecastDetailLine; FieldNoPar: Integer)
    var
#pragma warning disable AL0432 // RollingPlanning        
        KVSPSAFCHistData: Record "KVSPSAFC Hist. Data";
#pragma warning restore AL0432    
    begin
        Clear(KVSPSAFCHistData);
        KVSPSAFCHistData.SetCurrentKey("Job Forecast No.", "Job Forecast Line No.");
        KVSPSAFCHistData.SetRange("Job Forecast No.", JobForecastDetailLinePar."Job Forecast No.");
        KVSPSAFCHistData.SetRange("Job Forecast Line No.", JobForecastDetailLinePar."Job Forecast Line No.");
#pragma warning disable AL0432 // RollingPlanning        
        KVSPSAFCHistData.SetRange(HISJobForecastDetailLineNo, JobForecastDetailLinePar."Detail Line No.");
#pragma warning restore AL0432        
        case FieldNoPar of
            JobForecastDetailLinePar.FieldNo("PC Purch. Comm."):
                begin
                    KVSPSAFCHistData.SetRange(KVSPSAFCHistData."Table No.", Database::"Purchase Line");
                    KVSPSAFCHistData.SetRange(KVSPSAFCHistData.Type, KVSPSAFCHistData.Type::Resource);
                end;

            JobForecastDetailLinePar.FieldNo("MC Commitment"):
                begin
                    KVSPSAFCHistData.SetRange(KVSPSAFCHistData."Table No.", Database::"Purchase Line");
                    KVSPSAFCHistData.SetFilter(
                      KVSPSAFCHistData.Type, '%1|%2',
                      KVSPSAFCHistData.Type::"G/L Account", KVSPSAFCHistData.Type::Item);
                end;

            JobForecastDetailLinePar.FieldNo("H Commitment"):

                KVSPSAFCHistData.SetRange(KVSPSAFCHistData."Table No.", Database::KVSPSAJobTimeLedgerEntry);

            JobForecastDetailLinePar.FieldNo("PC Commitment"):

                KVSPSAFCHistData.SetRange(KVSPSAFCHistData."Table No.", Database::KVSPSAJobTimeLedgerEntry);

            JobForecastDetailLinePar.FieldNo("MC Stock Commitment"):

                KVSPSAFCHistData.SetRange(KVSPSAFCHistData."Table No.", Database::"Item Ledger Entry");

            else
                exit;
        end;

        Page.RunModal(0, KVSPSAFCHistData);
    end;

    internal procedure LookupExpected(JobForecastDetailLinePar: Record HISJobForecastDetailLine)
    var
        KVSPSAJobBudgetLine: Record "KVSPSA Job Budget Line";
    begin
        GetBudgetLine(JobForecastDetailLinePar);
        KVSPSAJobBudgetLine := PSAJobBudgetLine;
        KVSPSAJobBudgetLine.SetRecFilter();
        Page.RunModal(0, KVSPSAJobBudgetLine);
    end;

    internal procedure OnValidateHForecast(var JobForecastDetailLineVar: Record HISJobForecastDetailLine)
    var
        GeneralLedgerSetup: Record "General Ledger Setup";
        UnitCostsLCY: Decimal;
    begin
        UnitCostsLCY := GetUnitCostLcyHForecast(JobForecastDetailLineVar);

        GeneralLedgerSetup.Get();

        JobForecastDetailLineVar.Validate(
          "PC Forecast",
          Round(
            UnitCostsLCY * JobForecastDetailLineVar."H Forecast",
            GeneralLedgerSetup."Amount Rounding Precision"));
    end;

    local procedure CalculateEarnedValue(var JobForecastDetailLineVar: Record HISJobForecastDetailLine)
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

    local procedure CalculateForecastLine(var JobForecastDetailLine: Record HISJobForecastDetailLine)
    begin
        // Calculating Values for Job Forecast Detail Line
        GetBudgetLine(JobForecastDetailLine);

        GetJobSetup();

        CalculateForecastLineHours(JobForecastDetailLine);

        CalculateForecastLinePC(JobForecastDetailLine);

        CalculateForecastLineMC(JobForecastDetailLine);

        CalculateForecastLineSales(JobForecastDetailLine);

        CalculateFieldsIfForecastChange(JobForecastDetailLine); // calculation of EAC

        // Total Cost
        JobForecastDetailLine."Total Cost Expected" := JobForecastDetailLine."PC Expected" + JobForecastDetailLine."MC Expected";
        JobForecastDetailLine."Total Cost Actual" := JobForecastDetailLine."PC Actual" + JobForecastDetailLine."MC Actual";
        JobForecastDetailLine."Total Cost Confirmation" := JobForecastDetailLine."PC Confirmation" + JobForecastDetailLine."MC Confirmation";
        JobForecastDetailLine."Total Cost Forecast" := JobForecastDetailLine."PC Forecast" + JobForecastDetailLine."MC Forecast";
        JobForecastDetailLine."Total Cost Prev. Version" := GetEACPreVersion(JobForecastDetailLine, JobForecastDetailLine.FieldNo("Total Cost Expected"));
        JobForecastDetailLine."Total Cost Commitment" := JobForecastDetailLine."PC Commitment" + JobForecastDetailLine."PC Purch. Comm." + JobForecastDetailLine."MC Commitment" + JobForecastDetailLine."MC Stock Commitment";

        // Job To-Do progress
        JobForecastDetailLine."To-Do Progress" := PSAJobBudgetLine."Progress %";

        // progress Percent MD
        JobForecastDetailLine.CalculateMDForecastPercent(JobForecastDetailLine.FieldNo("H Forecast"));

        // Sales profit
        CalculateEarnedValue(JobForecastDetailLine);

        // calculation of differences
        JobForecastDetailLine.CalculateDifferenceFields();

        JobForecastDetailLine.Modify(true);
    end;

    local procedure CalculateForecastLineHours(var JobForecastDetailLine: Record HISJobForecastDetailLine)
    begin
        JobForecastDetailLine."H Actual" := GetActualValuesJobLedgerEntry(JobForecastDetailLine.FieldNo("H Confirmation"));
        JobForecastDetailLine."H Expected" := GetExpectedValuesBudgetlines(JobForecastDetailLine.FieldNo("H Expected"));
        JobForecastDetailLine."H Confirmation" :=
            GetActualValuesJobLedgerEntry(JobForecastDetailLine.FieldNo("H Confirmation")) +
            GetPurchaseCommitment(JobForecastDetailLine, JobForecastDetailLine.FieldNo("H Confirmation"));
        JobForecastDetailLine."H Commitment" := GetPurchaseCommitment(JobForecastDetailLine, JobForecastDetailLine.FieldNo("H Confirmation"));
        JobForecastDetailLine."H EAC Prev. Version" := GetEACPreVersion(JobForecastDetailLine, JobForecastDetailLine.FieldNo("H Expected"));
        if JobForecastDetailLine."H EAC Prev. Version" = 0 then
            JobForecastDetailLine."H Forecast" := JobForecastDetailLine."H Expected" - JobForecastDetailLine."H Confirmation"
        else
            JobForecastDetailLine."H Forecast" := JobForecastDetailLine."H EAC Prev. Version" - JobForecastDetailLine."H Confirmation";
        SetZeroIfNegative(JobForecastDetailLine."H Forecast");  // Forecast can not be negativ
    end;

    local procedure CalculateForecastLineMC(var JobForecastDetailLineVar: Record HISJobForecastDetailLine)
    begin
        JobForecastDetailLineVar."MC Actual" := GetActualValuesJobLedgerEntry(JobForecastDetailLineVar.FieldNo("MC Confirmation"));
        JobForecastDetailLineVar."MC PrePayment" := GetActualValuesJobLedgerEntry(JobForecastDetailLineVar.FieldNo("MC PrePayment"));
        JobForecastDetailLineVar."MC Expected" := GetExpectedValuesBudgetlines(JobForecastDetailLineVar.FieldNo("MC Expected"));
        JobForecastDetailLineVar."MC Commitment" := GetPurchaseCommitment(JobForecastDetailLineVar, JobForecastDetailLineVar.FieldNo("MC Confirmation"));
        JobForecastDetailLineVar."MC Stock Commitment" := GetPurchaseCommitment(JobForecastDetailLineVar, JobForecastDetailLineVar.FieldNo("MC Stock Commitment"));
        JobForecastDetailLineVar."MC EAC Prev. Version" := GetEACPreVersion(JobForecastDetailLineVar, JobForecastDetailLineVar.FieldNo("MC Expected"));
#pragma warning disable AL0432 // RollingPlanning        
        if JobsSetup."KVSPSAPP in FC IC" then begin
#pragma warning restore AL0432        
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

    local procedure CalculateForecastLinePC(var JobForecastDetailLine: Record HISJobForecastDetailLine)
    begin
        JobForecastDetailLine."PC Actual" := GetActualValuesJobLedgerEntry(JobForecastDetailLine.FieldNo("PC Confirmation"));
        JobForecastDetailLine."PC Expected" := GetExpectedValuesBudgetlines(JobForecastDetailLine.FieldNo("PC Expected"));
        JobForecastDetailLine."PC Commitment" := GetPurchaseCommitment(JobForecastDetailLine, JobForecastDetailLine.FieldNo("PC Confirmation"));
        JobForecastDetailLine."PC Purch. Comm." := GetPurchaseCommitment(JobForecastDetailLine, JobForecastDetailLine.FieldNo("PC Purch. Comm."));
        JobForecastDetailLine."PC EAC Prev. Version" := GetEACPreVersion(JobForecastDetailLine, JobForecastDetailLine.FieldNo("PC Expected"));
        JobForecastDetailLine."PC Confirmation" := JobForecastDetailLine."PC Actual" + JobForecastDetailLine."PC Commitment" + JobForecastDetailLine."PC Purch. Comm.";
        if JobForecastDetailLine."PC EAC Prev. Version" = 0 then
            JobForecastDetailLine."PC Forecast" := JobForecastDetailLine."PC Expected" - JobForecastDetailLine."PC Confirmation"
        else
            JobForecastDetailLine."PC Forecast" := JobForecastDetailLine."PC EAC Prev. Version" - JobForecastDetailLine."PC Confirmation";
        SetZeroIfNegative(JobForecastDetailLine."PC Forecast");  // Forecast can not be negativ
    end;

    local procedure CalculateForecastLineSales(var JobForecastDetailLineVar: Record HISJobForecastDetailLine)
    begin
        JobForecastDetailLineVar."Sales Profit Actual" := GetActualValuesJobLedgerEntry(JobForecastDetailLineVar.FieldNo("Sales Profit Actual"));
        JobForecastDetailLineVar."Sales Profit Expected" := PSAJobBudgetLine."Total Price (LCY)";
        JobForecastDetailLineVar."Sales Profit Confirmation" := GetTotalPriceActualValuesJLE(JobForecastDetailLineVar.FieldNo("Sales Profit Confirmation"));
        JobForecastDetailLineVar."Sales Profit EAC Prev. Version" := GetEACPreVersion(JobForecastDetailLineVar, JobForecastDetailLineVar.FieldNo("Sales Profit Expected"));
        SetZeroIfNegative(JobForecastDetailLineVar."Sales Profit Forecast");  // Forecast can not be negativ
    end;

    [InherentPermissions(PermissionObjectType::TableData, Database::HISFCHistDataAdd, 'M')]
    local procedure CreateHistJobLedger(var JobForecastDetailLine: Record HISJobForecastDetailLine)
    var
        FCHistDataAdd: Record HISFCHistDataAdd;
        JobLedgerEntryAdd: Record HISJobLedgerEntryAdd;
        JobLedgerEntry: Record "Job Ledger Entry";
#pragma warning disable AL0432 // RollingPlanning        
        KVSPSAFCHistData: Record "KVSPSAFC Hist. Data";
#pragma warning restore AL0432        
        NextEntryNo: Integer;
    begin
        NextEntryNo := GetFCHistDataEntryNo();

        JobLedgerEntry.SetCurrentKey("Job No.", "Entry Type", "KVSPSAWork Package Code", "KVSPSAPhase Code", "KVSPSATask Code", "KVSPSAStep Code", Type, "No.", "Unit Price");
        JobLedgerEntry.SetRange("Job No.", JobForecastDetailLine."Job No.");
        JobLedgerEntry.SetRange("Entry Type", Enum::"Job Journal Line Entry Type"::Usage);
        JobLedgerEntry.SetRange("KVSPSAWork Package Code", JobForecastDetailLine."Work Package Code");
        JobLedgerEntry.SetRange("KVSPSAPhase Code", JobForecastDetailLine."Phase Code");
        JobLedgerEntry.SetRange("KVSPSATask Code", JobForecastDetailLine."Task Code");
        JobLedgerEntry.SetRange("KVSPSAStep Code", JobForecastDetailLine."Step Code");
        JobLedgerEntry.SetRange("KVSPSABudget Line No.", JobForecastDetailLine."Budget Line No.");
        if not JobLedgerEntry.FindSet() then
            exit;

        repeat
            KVSPSAFCHistData.Init();
            KVSPSAFCHistData."Entry No." := NextEntryNo;
            KVSPSAFCHistData."Table No." := Database::"Job Ledger Entry";
            KVSPSAFCHistData."Job Forecast No." := JobForecastDetailLine."Job Forecast No.";
            KVSPSAFCHistData."Job Budget Name" := JobForecastDetailLine."Job Budget Name";
            KVSPSAFCHistData."Job No." := JobForecastDetailLine."Job No.";
            KVSPSAFCHistData."PSP Version No." := JobForecastDetailLine."PSP Version No.";
            KVSPSAFCHistData."Job Forecast Line No." := JobForecastDetailLine."Job Forecast Line No.";
#pragma warning disable AL0432 // RollingPlanning        
            KVSPSAFCHistData.HISJobForecastDetailLineNo := JobForecastDetailLine."Detail Line No.";
#pragma warning restore AL0432
            KVSPSAFCHistData."Work Package Code" := JobForecastDetailLine."Work Package Code";
            KVSPSAFCHistData."Phase Code" := JobForecastDetailLine."Phase Code";
            KVSPSAFCHistData."Task Code" := JobForecastDetailLine."Task Code";
            KVSPSAFCHistData."Step Code" := JobForecastDetailLine."Step Code";
#pragma warning disable AL0432 // RollingPlanning        
            KVSPSAFCHistData."HISBudget Line No." := JobForecastDetailLine."Budget Line No.";
#pragma warning restore AL0432            
            KVSPSAFCHistData."Document No." := JobLedgerEntry."Document No.";
            KVSPSAFCHistData."Document Line No." := 0;
            KVSPSAFCHistData."Hist. Entry No." := JobLedgerEntry."Entry No.";
            KVSPSAFCHistData.Quantity := JobLedgerEntry.Quantity;
            case JobLedgerEntry.Type of
                Enum::"Job Journal Line Type"::Resource:
                    KVSPSAFCHistData.Type := KVSPSAFCHistData.Type::Resource;
                Enum::"Job Journal Line Type"::Item:
                    KVSPSAFCHistData.Type := KVSPSAFCHistData.Type::Item;
                Enum::"Job Journal Line Type"::"G/L Account":
                    KVSPSAFCHistData.Type := KVSPSAFCHistData.Type::"G/L Account";
            end;
            KVSPSAFCHistData."No." := JobLedgerEntry."No.";
            KVSPSAFCHistData."Amount (LCY)" := JobLedgerEntry."Total Cost (LCY)";
            KVSPSAFCHistData."Planned Receipt Date" := 0D;
            KVSPSAFCHistData.Description := JobLedgerEntry.Description;
            KVSPSAFCHistData."Description 2" := JobLedgerEntry."Description 2";
            KVSPSAFCHistData."Pre Payment" := false;
            JobLedgerEntry.GetAdditionEntry(JobLedgerEntryAdd);
            KVSPSAFCHistData.Insert();
            KVSPSAFCHistData.GetAdditionEntry(FCHistDataAdd);
            FCHistDataAdd.OverheadLevel1LCY := JobLedgerEntryAdd.OverheadLevel1LCY;
            FCHistDataAdd.OverheadLevel2LCY := JobLedgerEntryAdd.OverheadLevel2LCY;
            FCHistDataAdd.AdministrationOverheadLCY := JobLedgerEntryAdd.AdministrationOverheadLCY;
            FCHistDataAdd.SalesOverheadLCY := JobLedgerEntryAdd.SalesOverheadLCY;
            FCHistDataAdd.RiskOverheadLCY := JobLedgerEntryAdd.RiskOverheadLCY;
            FCHistDataAdd.InterestOverheadLCY := JobLedgerEntryAdd.InterestOverheadLCY;
            FCHistDataAdd.TotalCostWithOverheadLCY := JobLedgerEntryAdd.TotalCostWithOverheadLCY;
            FCHistDataAdd.Modify(false);
            NextEntryNo := NextEntryNo + 1;
        until JobLedgerEntry.Next() = 0;
    end;

    local procedure CreatePurchaseCommitment(var JobForecastDetailLineVar: Record HISJobForecastDetailLine)
    var
#pragma warning disable AL0432 // RollingPlanning        
        KVSPSAFCHistData: Record "KVSPSAFC Hist. Data";
#pragma warning restore AL0432        
        PurchaseLine: Record "Purchase Line";
        ConvertEnum: Codeunit HISConvertEnum;
        NexEntryNo: Integer;
    begin
        // create Commitment Lines on create Forecast and Reopen from Forecast
        NexEntryNo := GetFCHistDataEntryNo();
        // NAV Purchase Lines Type Order
        PurchaseLine.Reset();
        PurchaseLine.SetCurrentKey(PurchaseLine."Job No.", PurchaseLine."KVSPSAWork Package Code", PurchaseLine.Type, PurchaseLine."No.", PurchaseLine."Document Type");
        PurchaseLine.SetRange(PurchaseLine."Document Type", PurchaseLine."Document Type"::Order);
        PurchaseLine.SetFilter(PurchaseLine.Type, '%1..%2', PurchaseLine.Type::"G/L Account",
          PurchaseLine.Type::Resource);
        PurchaseLine.SetRange(PurchaseLine."Job No.", JobForecastDetailLineVar."Job No.");
        PurchaseLine.SetRange(PurchaseLine."KVSPSAWork Package Code", JobForecastDetailLineVar."Work Package Code");
        PurchaseLine.SetRange(PurchaseLine."KVSPSAPhase Code", JobForecastDetailLineVar."Phase Code");
        PurchaseLine.SetRange(PurchaseLine."KVSPSATask Code", JobForecastDetailLineVar."Task Code");
        PurchaseLine.SetRange(PurchaseLine."KVSPSAStep Code", JobForecastDetailLineVar."Step Code");
        PurchaseLine.SetRange(PurchaseLine."KVSPSABudget Line No.", JobForecastDetailLineVar."Budget Line No.");
        PurchaseLine.SetFilter(PurchaseLine."Outstanding Qty. (Base)", '<>0');
        if not PurchaseLine.FindSet() then
            exit;

        repeat
            KVSPSAFCHistData.Init();
            KVSPSAFCHistData."Entry No." := NexEntryNo;
            KVSPSAFCHistData."Table No." := Database::"Purchase Line";
            KVSPSAFCHistData."Job Forecast No." := JobForecastDetailLineVar."Job Forecast No.";
            KVSPSAFCHistData."Job Budget Name" := JobForecastDetailLineVar."Job Budget Name";
            KVSPSAFCHistData."Job No." := JobForecastDetailLineVar."Job No.";
            KVSPSAFCHistData."PSP Version No." := JobForecastDetailLineVar."PSP Version No.";
            KVSPSAFCHistData."Job Forecast Line No." := JobForecastDetailLineVar."Job Forecast Line No.";
#pragma warning disable AL0432 // RollingPlanning        
            KVSPSAFCHistData.HISJobForecastDetailLineNo := JobForecastDetailLineVar."Detail Line No.";
#pragma warning restore AL0432            
            KVSPSAFCHistData."Work Package Code" := JobForecastDetailLineVar."Work Package Code";
            KVSPSAFCHistData."Phase Code" := JobForecastDetailLineVar."Phase Code";
            KVSPSAFCHistData."Task Code" := JobForecastDetailLineVar."Task Code";
            KVSPSAFCHistData."Step Code" := JobForecastDetailLineVar."Step Code";
#pragma warning disable AL0432 // RollingPlanning        
            KVSPSAFCHistData."HISBudget Line No." := JobForecastDetailLineVar."Budget Line No.";
#pragma warning restore AL0432
            KVSPSAFCHistData."Document No." := PurchaseLine."Document No.";
            KVSPSAFCHistData."Document Line No." := PurchaseLine."Line No.";
            KVSPSAFCHistData.Quantity := PurchaseLine."Outstanding Qty. (Base)";
            KVSPSAFCHistData.Type := ConvertEnum.ConvertFromPurchaseLineTypeToKVSPSAActType(PurchaseLine.Type);
            KVSPSAFCHistData."No." := PurchaseLine."No.";
            KVSPSAFCHistData."Amount (LCY)" := PurchaseLine.HISOutstAmtWithOHLvl1LCY;
            KVSPSAFCHistData."Planned Receipt Date" := PurchaseLine."Planned Receipt Date";
            KVSPSAFCHistData.Description := PurchaseLine.Description;
            KVSPSAFCHistData."Description 2" := PurchaseLine."Description 2";
            KVSPSAFCHistData.Insert(false);
            NexEntryNo := NexEntryNo + 1;
        until PurchaseLine.Next() = 0;
    end;

    local procedure CreateStockCommitment(var JobForecastDetailLineVar: Record HISJobForecastDetailLine)
    var
        ItemLedgerEntry: Record "Item Ledger Entry";
#pragma warning disable AL0432 // RollingPlanning        
        KVSPSAFCHistData: Record "KVSPSAFC Hist. Data";
#pragma warning restore AL0432
        NextEntryNo: Integer;
    begin
        // create Commitment Lines on create Forecast and Reopen form Forecast
        NextEntryNo := GetFCHistDataEntryNo();

        ItemLedgerEntry.SetCurrentKey("Job No.", "KVSPSAWork Package Code", "KVSPSAPhase Code", "KVSPSATask Code", "KVSPSAStep Code", "KVSPSABudget Line No.", ItemLedgerEntry.Open, ItemLedgerEntry."Entry Type");
        ItemLedgerEntry.SetRange(ItemLedgerEntry."Job No.", JobForecastDetailLineVar."Job No.");
        ItemLedgerEntry.SetRange(ItemLedgerEntry."KVSPSAWork Package Code", JobForecastDetailLineVar."Work Package Code");
        ItemLedgerEntry.SetRange(ItemLedgerEntry."KVSPSAPhase Code", JobForecastDetailLineVar."Phase Code");
        ItemLedgerEntry.SetRange(ItemLedgerEntry."KVSPSATask Code", JobForecastDetailLineVar."Task Code");
        ItemLedgerEntry.SetRange(ItemLedgerEntry."KVSPSAStep Code", JobForecastDetailLineVar."Step Code");
        ItemLedgerEntry.SetRange(ItemLedgerEntry.Open, true);
        ItemLedgerEntry.SetRange(ItemLedgerEntry."Entry Type", ItemLedgerEntry."Entry Type"::Purchase);
        ItemLedgerEntry.SetAutoCalcFields(ItemLedgerEntry."Cost Amount (Expected)", ItemLedgerEntry."Cost Amount (Actual)");
        if not ItemLedgerEntry.FindSet(false) then
            exit;
        repeat
            KVSPSAFCHistData.Init();
            KVSPSAFCHistData."Entry No." := NextEntryNo;
            KVSPSAFCHistData."Table No." := Database::"Item Ledger Entry";
            KVSPSAFCHistData."Job Forecast No." := JobForecastDetailLineVar."Job Forecast No.";
            KVSPSAFCHistData."Job Budget Name" := JobForecastDetailLineVar."Job Budget Name";
            KVSPSAFCHistData."Job No." := JobForecastDetailLineVar."Job No.";
            KVSPSAFCHistData."PSP Version No." := JobForecastDetailLineVar."PSP Version No.";
            KVSPSAFCHistData."Job Forecast Line No." := JobForecastDetailLineVar."Job Forecast Line No.";
#pragma warning disable AL0432 // RollingPlanning        
            KVSPSAFCHistData.HISJobForecastDetailLineNo := JobForecastDetailLineVar."Detail Line No.";
#pragma warning restore AL0432            
            KVSPSAFCHistData."Work Package Code" := JobForecastDetailLineVar."Work Package Code";
            KVSPSAFCHistData."Phase Code" := JobForecastDetailLineVar."Phase Code";
            KVSPSAFCHistData."Task Code" := JobForecastDetailLineVar."Task Code";
            KVSPSAFCHistData."Step Code" := JobForecastDetailLineVar."Step Code";
#pragma warning disable AL0432 // RollingPlanning        
            KVSPSAFCHistData."HISBudget Line No." := JobForecastDetailLineVar."Budget Line No.";
#pragma warning restore AL0432
            KVSPSAFCHistData."Document No." := ItemLedgerEntry."Document No.";
            KVSPSAFCHistData."Document Line No." := 0;
            KVSPSAFCHistData."Hist. Entry No." := ItemLedgerEntry."Entry No.";
            KVSPSAFCHistData.Quantity := ItemLedgerEntry."Remaining Quantity";
            KVSPSAFCHistData.Type := KVSPSAFCHistData.Type::Item;
            KVSPSAFCHistData."No." := ItemLedgerEntry."Item No.";
            KVSPSAFCHistData."Amount (LCY)" :=
              (ItemLedgerEntry."Cost Amount (Expected)" + ItemLedgerEntry."Cost Amount (Actual)") /
                ItemLedgerEntry.Quantity * ItemLedgerEntry."Remaining Quantity";

            KVSPSAFCHistData."Planned Receipt Date" := 0D;
            KVSPSAFCHistData.Description := ItemLedgerEntry.Description;
            KVSPSAFCHistData."Description 2" := '';
            KVSPSAFCHistData.Insert();
            NextEntryNo := NextEntryNo + 1;
        until ItemLedgerEntry.Next() = 0;
    end;

    local procedure CreateTimeCommitment(var JobForecastDetailLineVar: Record HISJobForecastDetailLine)
    var
#pragma warning disable AL0432 // RollingPlanning        
        KVSPSAFCHistData: Record "KVSPSAFC Hist. Data";
#pragma warning restore AL0432    
        JobTimeLedgerEntry: Record KVSPSAJobTimeLedgerEntry;
        NextEntryNo: Integer;
    begin
        // create Commitment Lines on create Forecast and Reopen form Forecast
        NextEntryNo := GetFCHistDataEntryNo();

        JobTimeLedgerEntry.Reset();
        JobTimeLedgerEntry.SetCurrentKey(
          JobTimeLedgerEntry."Job No.", JobTimeLedgerEntry."Work Package Code", JobTimeLedgerEntry."Phase Code", JobTimeLedgerEntry."Task Code", JobTimeLedgerEntry."Step Code", JobTimeLedgerEntry."Transfered into Job", JobTimeLedgerEntry."Correction of Entry No.");
        JobTimeLedgerEntry.SetRange(JobTimeLedgerEntry."Job No.", JobForecastDetailLineVar."Job No.");
        JobTimeLedgerEntry.SetRange(JobTimeLedgerEntry."Work Package Code", JobForecastDetailLineVar."Work Package Code");
        JobTimeLedgerEntry.SetRange(JobTimeLedgerEntry."Phase Code", JobForecastDetailLineVar."Phase Code");
        JobTimeLedgerEntry.SetRange(JobTimeLedgerEntry."Task Code", JobForecastDetailLineVar."Task Code");
        JobTimeLedgerEntry.SetRange(JobTimeLedgerEntry."Step Code", JobForecastDetailLineVar."Step Code");
        JobTimeLedgerEntry.SetRange(JobTimeLedgerEntry."Budget Line No.", JobForecastDetailLineVar."Budget Line No.");
        JobTimeLedgerEntry.SetRange(JobTimeLedgerEntry."Transfered into Job", false);
        JobTimeLedgerEntry.SetRange(JobTimeLedgerEntry."Correction of Entry No.", 0);
        if not JobTimeLedgerEntry.FindSet(false) then
            exit;

        repeat
            KVSPSAFCHistData.Init();
            KVSPSAFCHistData."Entry No." := NextEntryNo;
            KVSPSAFCHistData."Table No." := Database::KVSPSAJobTimeLedgerEntry;
            KVSPSAFCHistData."Job Forecast No." := JobForecastDetailLineVar."Job Forecast No.";
            KVSPSAFCHistData."Job Budget Name" := JobForecastDetailLineVar."Job Budget Name";
            KVSPSAFCHistData."Job No." := JobForecastDetailLineVar."Job No.";
            KVSPSAFCHistData."PSP Version No." := JobForecastDetailLineVar."PSP Version No.";
            KVSPSAFCHistData."Job Forecast Line No." := JobForecastDetailLineVar."Job Forecast Line No.";
#pragma warning disable AL0432 // RollingPlanning        
            KVSPSAFCHistData.HISJobForecastDetailLineNo := JobForecastDetailLineVar."Detail Line No.";
#pragma warning restore AL0432            
            KVSPSAFCHistData."Work Package Code" := JobForecastDetailLineVar."Work Package Code";
            KVSPSAFCHistData."Phase Code" := JobForecastDetailLineVar."Phase Code";
            KVSPSAFCHistData."Task Code" := JobForecastDetailLineVar."Task Code";
            KVSPSAFCHistData."Step Code" := JobForecastDetailLineVar."Step Code";
#pragma warning disable AL0432 // RollingPlanning        
            KVSPSAFCHistData."HISBudget Line No." := JobForecastDetailLineVar."Budget Line No.";
#pragma warning restore AL0432
            KVSPSAFCHistData."Document No." := '';
            KVSPSAFCHistData."Document Line No." := 0;
            KVSPSAFCHistData."Hist. Entry No." := JobTimeLedgerEntry."Entry No.";
            KVSPSAFCHistData.Quantity := JobTimeLedgerEntry."Quantity (Base)";
            KVSPSAFCHistData.Type := KVSPSAFCHistData.Type::Resource;
            KVSPSAFCHistData."No." := JobTimeLedgerEntry."Resource No.";
            KVSPSAFCHistData."Amount (LCY)" := JobTimeLedgerEntry."Total Cost (LCY)";
            KVSPSAFCHistData."Planned Receipt Date" := 0D;
            KVSPSAFCHistData.Description := JobTimeLedgerEntry.Description;
            KVSPSAFCHistData."Description 2" := JobTimeLedgerEntry."Description 2";
            KVSPSAFCHistData.Insert(false);
            NextEntryNo := NextEntryNo + 1;
        until JobTimeLedgerEntry.Next() = 0;
    end;

    local procedure GetActualValuesJobLedgerEntry(FieldNoPar: Integer): Decimal
    var
        JobForecastDetailLine: Record HISJobForecastDetailLine;
        JobLedgerEntry: Record "Job Ledger Entry";
        AdvanceJobLedgerEntry: Record KVSADVAdvanceJobLedgerEntry;
    begin
        // Definitions of Parameter:
        // FieldNoPar = Field ID for the calculated Value
        JobLedgerEntry.SetCurrentKey("Job No.", "KVSPSAWork Package Code", "KVSPSAPhase Code", "KVSPSATask Code", "KVSPSAStep Code", "Posting Date");
        JobLedgerEntry.SetRange("Job No.", PSAJobBudgetLine."Job No.");
        JobLedgerEntry.SetRange("KVSPSAWork Package Code", PSAJobBudgetLine."Work Package Code");
        JobLedgerEntry.SetRange("KVSPSAPhase Code", PSAJobBudgetLine."Phase Code");
        JobLedgerEntry.SetRange("KVSPSATask Code", PSAJobBudgetLine."Task Code");
        JobLedgerEntry.SetRange("KVSPSAStep Code", PSAJobBudgetLine."Step Code");
        JobLedgerEntry.SetRange("KVSPSABudget Line No.", PSAJobBudgetLine."Line No.");
        case FieldNoPar of
            JobForecastDetailLine.FieldNo("H Confirmation"):
                begin
                    JobLedgerEntry.SetRange(Type, Enum::"Job Journal Line Type"::Resource);
                    JobLedgerEntry.SetRange("Entry Type", Enum::"Job Journal Line Entry Type"::Usage);
                    JobLedgerEntry.CalcSums("Quantity (Base)");
                    exit(JobLedgerEntry."Quantity (Base)");
                end;
            JobForecastDetailLine.FieldNo("PC Confirmation"):
                begin
                    JobLedgerEntry.SetRange(Type, Enum::"Job Journal Line Type"::Resource);
                    JobLedgerEntry.SetRange("Entry Type", Enum::"Job Journal Line Entry Type"::Usage);
                    JobLedgerEntry.CalcSums("Total Cost (LCY)");
                    exit(JobLedgerEntry."Total Cost (LCY)");
                end;
            JobForecastDetailLine.FieldNo("MC Confirmation"):
                begin
                    JobLedgerEntry.SetFilter(Type, '%1|%2', Enum::"Job Journal Line Type"::Item, Enum::"Job Journal Line Type"::"G/L Account");
                    JobLedgerEntry.SetRange("Entry Type", Enum::"Job Journal Line Entry Type"::Usage);
                    JobLedgerEntry.CalcSums("Total Cost (LCY)");
                    exit(JobLedgerEntry."Total Cost (LCY)");
                end;
            JobForecastDetailLine.FieldNo("MC PrePayment"):
                begin
                    AdvanceJobLedgerEntry.SetRange("Job No.", PSAJobBudgetLine."Job No.");
                    AdvanceJobLedgerEntry.SetRange("KVSPSAADVWork Package Code", PSAJobBudgetLine."Work Package Code");
                    AdvanceJobLedgerEntry.SetRange("KVSPSAADVPhase Code", PSAJobBudgetLine."Phase Code");
                    AdvanceJobLedgerEntry.SetRange("KVSPSAADVTask Code", PSAJobBudgetLine."Task Code");
                    AdvanceJobLedgerEntry.SetRange("KVSPSAADVStep Code", PSAJobBudgetLine."Step Code");
                    AdvanceJobLedgerEntry.SetRange("KVSPSAADVBudget Line No.", PSAJobBudgetLine."Line No.");
                    AdvanceJobLedgerEntry.SetRange("Account Type", Enum::KVSADVSourceAccountType::Vendor);
                    AdvanceJobLedgerEntry.CalcSums("Total Cost (LCY)");
                    exit(AdvanceJobLedgerEntry."Total Cost (LCY)");
                end;
            JobForecastDetailLine.FieldNo("Sales Profit Actual"):
                begin
                    JobLedgerEntry.SetRange("Entry Type", Enum::"Job Journal Line Entry Type"::Sale);
                    JobLedgerEntry.CalcSums("Total Price (LCY)");
                    exit(-JobLedgerEntry."Total Price (LCY)");
                end;
        end;
    end;

    local procedure GetBudgetLine(JobForecastDetailLinePar: Record HISJobForecastDetailLine)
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

    local procedure GetEACPreVersion(ActualJobForecastDetailLine: Record HISJobForecastDetailLine; FieldNoPar: Integer): Decimal
    var
        JobForecastDetailLine: Record HISJobForecastDetailLine;
#pragma warning disable AL0432 // RollingPlanning        
        KVSPSAJobForecastHeader: Record "KVSPSAJob Forecast Header";
#pragma warning restore AL0432        
    begin
        KVSPSAJobForecastHeader.Get(ActualJobForecastDetailLine."Job Forecast No.");
#pragma warning disable AL0432 // RollingPlanning        
        if KVSPSAJobForecastHeader."Based on Forecast No." = '' then
#pragma warning restore AL0432
            exit;

        // expected values are based on previous forecast
        JobForecastDetailLine.Reset();
#pragma warning disable AL0432 // RollingPlanning        
        JobForecastDetailLine.SetRange("Job Forecast No.", KVSPSAJobForecastHeader."Based on Forecast No.");
#pragma warning restore AL0432        
        JobForecastDetailLine.SetRange("Job No.", ActualJobForecastDetailLine."Job No.");
        JobForecastDetailLine.SetRange("Job Budget Name", ActualJobForecastDetailLine."Job Budget Name");
        JobForecastDetailLine.SetRange("PSP Version No.", ActualJobForecastDetailLine."PSP Version No.");
        JobForecastDetailLine.SetRange("PSP Line No.", ActualJobForecastDetailLine."PSP Line No.");
        JobForecastDetailLine.SetRange("Budget Line No.", ActualJobForecastDetailLine."Budget Line No.");
        JobForecastDetailLine.SetRange("Phase Code", ActualJobForecastDetailLine."Phase Code");
        JobForecastDetailLine.SetRange("Task Code", ActualJobForecastDetailLine."Task Code");
        JobForecastDetailLine.SetRange("Step Code", ActualJobForecastDetailLine."Step Code");
        JobForecastDetailLine.SetRange("Work Package Code", ActualJobForecastDetailLine."Work Package Code");
        if not JobForecastDetailLine.FindFirst() then
            exit;
        case FieldNoPar of
            JobForecastDetailLine.FieldNo("H Expected"):
                exit(JobForecastDetailLine."H EAC");
            JobForecastDetailLine.FieldNo("PC Expected"):
                exit(JobForecastDetailLine."PC EAC");
            JobForecastDetailLine.FieldNo("MC Expected"):
                exit(JobForecastDetailLine."MC EAC");
            JobForecastDetailLine.FieldNo("Total Cost Expected"):
                exit(JobForecastDetailLine."PC EAC" + JobForecastDetailLine."MC EAC");
            JobForecastDetailLine.FieldNo("Sales Profit Expected"):
                exit(JobForecastDetailLine."Sales Profit EAC");
            else
                Error(C_KVS_InternalError);
        end;
    end;

    local procedure GetExpectedValuesBudgetlines(FieldNoPar: Integer): Decimal
    var
        JobForecastDetailLineLoc: Record HISJobForecastDetailLine;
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

    local procedure GetFCHistDataEntryNo(): Integer
    var
#pragma warning disable AL0432 // RollingPlanning        
        KVSPSAFCHistData: Record "KVSPSAFC Hist. Data";
#pragma warning restore AL0432    
    begin
        KVSPSAFCHistData.Reset();
        KVSPSAFCHistData.LockTable();
        if not KVSPSAFCHistData.FindLast() then
            exit(1);

        exit(KVSPSAFCHistData."Entry No." + 1);
    end;

    local procedure GetJobSetup()
    begin
        if HasGotJobSetup then
            exit;
        JobsSetup.Get();
        HasGotJobSetup := true;
    end;

    local procedure GetPurchaseCommitment(JobForecastDetailLinePar: Record HISJobForecastDetailLine; FieldNoPar: Integer): Decimal
    var
        JobForecastDetailLine: Record HISJobForecastDetailLine;
#pragma warning disable AL0432 // RollingPlanning        
        KVSPSAFCHistData: Record "KVSPSAFC Hist. Data";
#pragma warning restore AL0432    
        JobTimeLedgerEntry: Record KVSPSAJobTimeLedgerEntry;
        ExtPSAJobBudgetLine: Codeunit "HISExt. PSA Job Budget Line";
    begin
        //Definitions of Parameter:
        //FieldNoPar = Field ID for the calculated Value
        if FieldNoPar = JobForecastDetailLine.FieldNo("MC Stock Commitment") then
            exit(ExtPSAJobBudgetLine.CalcStockLiability(PSAJobBudgetLine));

        if (FieldNoPar = JobForecastDetailLine.FieldNo("H Confirmation")) or
            (FieldNoPar = JobForecastDetailLine.FieldNo("PC Confirmation"))
        then begin
            Clear(JobTimeLedgerEntry);
            JobTimeLedgerEntry.SetCurrentKey(
              "Job No.", "Work Package Code", "Phase Code", "Task Code", "Step Code", "Resource No.", "Posting Date", "Budget Line No.");
            JobTimeLedgerEntry.SetRange("Job No.", JobForecastDetailLinePar."Job No.");
            JobTimeLedgerEntry.SetRange("Work Package Code", JobForecastDetailLinePar."Work Package Code");
            JobTimeLedgerEntry.SetRange("Phase Code", JobForecastDetailLinePar."Phase Code");
            JobTimeLedgerEntry.SetRange("Task Code", JobForecastDetailLinePar."Task Code");
            JobTimeLedgerEntry.SetRange("Step Code", JobForecastDetailLinePar."Step Code");
            JobTimeLedgerEntry.SetRange("Budget Line No.", JobForecastDetailLinePar."Budget Line No.");
            JobTimeLedgerEntry.SetRange("Transfered into Job", false);
            case FieldNoPar of
                JobForecastDetailLine.FieldNo("H Confirmation"):
                    begin
                        JobTimeLedgerEntry.CalcSums("Quantity (Base)");
                        exit(JobTimeLedgerEntry."Quantity (Base)");
                    end;
                JobForecastDetailLine.FieldNo("PC Confirmation"):
                    begin
                        JobTimeLedgerEntry.CalcSums("Total Cost (LCY)");
                        exit(JobTimeLedgerEntry."Total Cost (LCY)");
                    end;
                else
                    Error(C_KVS_InternalError);
            end;
        end;

        KVSPSAFCHistData.Reset();
        KVSPSAFCHistData.SetCurrentKey("Job Forecast No.", "Job Forecast Line No.", "Table No.");
        KVSPSAFCHistData.SetRange("Job Forecast No.", JobForecastDetailLinePar."Job Forecast No.");
        KVSPSAFCHistData.SetRange("Job Forecast Line No.", JobForecastDetailLinePar."Job Forecast Line No.");
#pragma warning disable AL0432 // RollingPlanning        
        KVSPSAFCHistData.SetRange(HISJobForecastDetailLineNo, JobForecastDetailLinePar."Detail Line No.");
#pragma warning restore AL0432        
        KVSPSAFCHistData.SetRange("Table No.", Database::"Purchase Line");
        case FieldNoPar of
            JobForecastDetailLine.FieldNo("PC Purch. Comm."):
                KVSPSAFCHistData.SetRange(Type, KVSPSAFCHistData.Type::Resource);
            JobForecastDetailLine.FieldNo("MC Confirmation"):

                KVSPSAFCHistData.SetFilter(Type, '%1|%2', KVSPSAFCHistData.Type::Item, KVSPSAFCHistData.Type::"G/L Account");
            else
                Error(C_KVS_InternalError);
        end;

        KVSPSAFCHistData.CalcSums("Amount (LCY)");
        exit(KVSPSAFCHistData."Amount (LCY)");
    end;

    local procedure GetTotalPriceActualValuesJLE(FieldNoPar: Integer): Decimal
    var
        JobForecastDetailLineLoc: Record HISJobForecastDetailLine;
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

    local procedure SetZeroIfNegative(var ValueVar: Decimal)
    begin
        if ValueVar < 0 then
            ValueVar := 0;
    end;

#pragma warning disable AL0432 // RollingPlanning        
    local procedure TransferBudgetLines(var KVSPSAJobPSPLine: Record KVSPSAJobPSPLine; var KVSPSAJobForecastLine: Record "KVSPSAJob Forecast Line")
#pragma warning restore AL0432
    var
        JobForecastDetailLine: Record HISJobForecastDetailLine;
        KVSPSAJobBudgetLine: Record "KVSPSA Job Budget Line";
#pragma warning disable AL0432 // RollingPlanning        
        KVSPSAJobForecastHeader: Record "KVSPSAJob Forecast Header";
#pragma warning restore AL0432        
        LineNo: Integer;
    begin
        KVSPSAJobForecastLine.TestField("Job Forecast No.");
        KVSPSAJobForecastHeader.Get(KVSPSAJobForecastLine."Job Forecast No.");

        KVSPSAJobBudgetLine.Reset();
        KVSPSAJobBudgetLine.SetRange("Job No.", KVSPSAJobPSPLine."Job No.");
        KVSPSAJobBudgetLine.SetRange("Job Budget Name", KVSPSAJobPSPLine."Job Budget Name");
        KVSPSAJobBudgetLine.SetRange("Version No.", KVSPSAJobPSPLine."Version No.");
        KVSPSAJobBudgetLine.SetRange("PSP Line No.", KVSPSAJobPSPLine."Line No.");
        KVSPSAJobBudgetLine.SetFilter("No.", '<>%1', '');
        KVSPSAJobBudgetLine.SetAutoCalcFields(
            HISBudgetOverheadLevel1LCY, HISBudgetOverheadLevel2LCY, HISBudgetTotalCostWithOhLCY,
            HISBudgetSalesOverheadLCY, HISBudgetAdministrationOhLCY, HISBudgetRiskOverheadLCY, HISBudgetInterestOverheadLCY,
            HISUsageOverheadLevel1LCY, HISUsageOverheadLevel2LCY, HISUsageTotalCostWithOhLCY,
            HISUsageSalesOverheadLCY, HISUsageAdministrationOhLCY, HISUsageRiskOverheadLCY, HISUsageInterestOverheadLCY);
        if not KVSPSAJobBudgetLine.FindSet(false) then
            exit;
        LineNo := 10000;
        repeat
            JobForecastDetailLine.Init();
            JobForecastDetailLine."Job Forecast No." := KVSPSAJobForecastHeader."No.";
            JobForecastDetailLine."Job Forecast Line No." := KVSPSAJobForecastLine."Line No.";
            JobForecastDetailLine."Detail Line No." := LineNo;
            LineNo := LineNo + 10000;
            JobForecastDetailLine."Job No." := KVSPSAJobForecastLine."Job No.";
            JobForecastDetailLine."PSP Version No." := KVSPSAJobForecastLine."PSP Version No.";
            JobForecastDetailLine."Job Budget Name" := KVSPSAJobForecastLine."Job Budget Name";
            JobForecastDetailLine."PSP Line No." := KVSPSAJobForecastLine."PSP Line No.";
            JobForecastDetailLine."Budget Line No." := KVSPSAJobBudgetLine."Line No.";
            JobForecastDetailLine."Work Package Code" := KVSPSAJobPSPLine."No.";
            JobForecastDetailLine."Phase Code" := KVSPSAJobPSPLine."Phase Code";
            JobForecastDetailLine."Task Code" := KVSPSAJobPSPLine."Task Code";
            JobForecastDetailLine."Step Code" := KVSPSAJobPSPLine."Step Code";
            JobForecastDetailLine.Description := KVSPSAJobBudgetLine.Description;
            JobForecastDetailLine."Starting Date" := KVSPSAJobBudgetLine."Starting Date";
            JobForecastDetailLine."Ending date" := KVSPSAJobBudgetLine."Ending Date";
            JobForecastDetailLine.Type := KVSPSAJobBudgetLine.Type;
            JobForecastDetailLine."No." := KVSPSAJobBudgetLine."No.";
            JobForecastDetailLine."To-Do No." := KVSPSAJobBudgetLine."To-Do No.";
            JobForecastDetailLine."Effort Type Code" := KVSPSAJobBudgetLine."HISEffort Type Code";

            JobForecastDetailLine.FCOverheadLevel1LCY := KVSPSAJobBudgetLine.HISBudgetOverheadLevel1LCY;
            JobForecastDetailLine.HISFCOverheadLevel2LCY := KVSPSAJobBudgetLine.HISBudgetOverheadLevel2LCY;
            JobForecastDetailLine.FCAdministrationOhLCY := KVSPSAJobBudgetLine.HISBudgetAdministrationOhLCY;
            JobForecastDetailLine.FCSalesOverheadLCY := KVSPSAJobBudgetLine.HISBudgetSalesOverheadLCY;
            JobForecastDetailLine.FCRiskOverheadLCY := KVSPSAJobBudgetLine.HISBudgetRiskOverheadLCY;
            JobForecastDetailLine.FCInterestOverheadLCY := KVSPSAJobBudgetLine.HISBudgetInterestOverheadLCY;
            JobForecastDetailLine.FCTotalCostWithOhLCY := KVSPSAJobBudgetLine.HISBudgetTotalCostWithOhLCY;
            JobForecastDetailLine.UsgOverheadLevel1LCY := KVSPSAJobBudgetLine.HISUsageOverheadLevel1LCY;
            JobForecastDetailLine.UsgOverheadLevel2LCY := KVSPSAJobBudgetLine.HISUsageOverheadLevel2LCY;
            JobForecastDetailLine.UsgAdministrationOhLCY := KVSPSAJobBudgetLine.HISUsageAdministrationOhLCY;
            JobForecastDetailLine.UsgSalesOverheadLCY := KVSPSAJobBudgetLine.HISUsageSalesOverheadLCY;
            JobForecastDetailLine.UsgRiskOverheadLCY := KVSPSAJobBudgetLine.HISUsageRiskOverheadLCY;
            JobForecastDetailLine.UsageInterestOverheadLCY := KVSPSAJobBudgetLine.HISUsageInterestOverheadLCY;
            JobForecastDetailLine.UsageTotalCostWithOhLCY := KVSPSAJobBudgetLine.HISUsageTotalCostWithOhLCY;

            JobForecastDetailLine."Shortcut Dimension 1 Code" := KVSPSAJobBudgetLine."Shortcut Dimension 1 Code";
            JobForecastDetailLine."Shortcut Dimension 2 Code" := KVSPSAJobBudgetLine."Shortcut Dimension 2 Code";
            JobForecastDetailLine."Dimension Set ID" := KVSPSAJobBudgetLine."Dimension Set ID";

            JobForecastDetailLine.Insert(true);

            CreatePurchaseCommitment(JobForecastDetailLine);
            CreateTimeCommitment(JobForecastDetailLine);
            CreateStockCommitment(JobForecastDetailLine);
            CreateHistJobLedger(JobForecastDetailLine);
            CalculateForecastLine(JobForecastDetailLine);
        until KVSPSAJobBudgetLine.Next() = 0;
    end;

#pragma warning disable AL0432 // RollingPlanning        
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"KVSPSAJob Forecast Functions", KVSPSAOnBeforeInsertFCHistDataFromJobLedgerEntry, '', false, false)]
    local procedure CopyAdditionFieldsBeforeInsertFCHistDataFromJobLedgerEntry(var FCHistData: Record "KVSPSAFC Hist. Data"; var JobLedgerEntry: Record "Job Ledger Entry")
#pragma warning restore AL0432
    var
        FCHIstdataAdd: Record HISFCHistDataAdd;
        JobLedgerEntryAdd: Record HISJobLedgerEntryAdd;
    begin
        JobLedgerEntry.GetAdditionEntry(JobLedgerEntryAdd);
        FCHistData.GetAdditionEntry(FCHIstdataAdd);
        FCHIstdataAdd.OverheadLevel1LCY := JobLedgerEntryAdd.OverheadLevel1LCY;
        FCHIstdataAdd.OverheadLevel2LCY := JobLedgerEntryAdd.OverheadLevel2LCY;
        FCHIstdataAdd.AdministrationOverheadLCY := JobLedgerEntryAdd.AdministrationOverheadLCY;
        FCHIstdataAdd.SalesOverheadLCY := JobLedgerEntryAdd.SalesOverheadLCY;
        FCHIstdataAdd.RiskOverheadLCY := JobLedgerEntryAdd.RiskOverheadLCY;
        FCHIstdataAdd.InterestOverheadLCY := JobLedgerEntryAdd.InterestOverheadLCY;
        FCHIstdataAdd.TotalCostWithOverheadLCY := JobLedgerEntryAdd.TotalCostWithOverheadLCY;
        FCHIstdataAdd.Modify(false);
    end;

#pragma warning disable AL0432 // RollingPlanning        
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"KVSPSAJob Forecast Functions", KVSPSAOnAfterTransferedAllDataForJobForecastLineFromPSPLine, '', false, false)]
    local procedure CreateBudgetlinesOnAfterTransferedAllDataForJobForecastLineFromPSPLine(var JobForecastLine: Record "KVSPSAJob Forecast Line"; var JobPSPLine: Record KVSPSAJobPSPLine)
#pragma warning restore AL0432
    begin
        TransferBudgetLines(JobPSPLine, JobForecastLine);
    end;

#pragma warning disable AL0432 // RollingPlanning        
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"KVSPSAJob Forecast Functions", KVSPSAOnBeforeInsertFCHistDataFromPurchLine, '', false, false)]
    local procedure FillAmtWithOHFieldBeforeInsertFCHistDataFromPurchLine(var FCHistData: Record "KVSPSAFC Hist. Data"; var PurchaseLine: Record "Purchase Line")
#pragma warning restore AL0432
    begin
        FCHistData."Amount (LCY)" := PurchaseLine.HISOutstAmtWithOHLvl1LCY;
    end;

#pragma warning disable AL0432 // RollingPlanning        
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"KVSPSAJob Forecast Functions", KVSPSAOnSetFilterHistData, '', false, false)]
    local procedure SetDetailLineNoFilterOnSetFilterHistData(var FCHistData: Record "KVSPSAFC Hist. Data")
    begin
        FCHistData.SetRange(HISJobForecastDetailLineNo, 0);
    end;
#pragma warning restore AL0432

#pragma warning disable AL0432 // RollingPlanning        
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"KVSPSAJob Forecast Functions", KVSPSAOnBeforeInsertJobForecastLineFromPSPLine, '', false, false)]
    local procedure TransferEffortRangeOnBeforeInsertJobForecastLineFromPSPLine(var JobForecastLine: Record "KVSPSAJob Forecast Line"; var JobPSPLine: Record KVSPSAJobPSPLine)
    begin
        JobForecastLine."HISEffort Range Code" := JobPSPLine."HISEffort Range Code";
    end;
#pragma warning restore AL0432
}