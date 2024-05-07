#pragma warning disable AL0432 // TODO: - // ToDo : Forecast
codeunit 50601 "Job Forecast Functions Detail"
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

    internal procedure LookupCommitment(JobForecastDetailLinePar: Record HISJobForecastDetailLine; FieldNoPar: Integer)
    var
        FCHistDataLoc: Record "KVSPSAFC Hist. Data";
    begin
        Clear(FCHistDataLoc);
        FCHistDataLoc.SetCurrentKey("Job Forecast No.", "Job Forecast Line No.");
        FCHistDataLoc.SetRange("Job Forecast No.", JobForecastDetailLinePar."Job Forecast No.");
        FCHistDataLoc.SetRange("Job Forecast Line No.", JobForecastDetailLinePar."Job Forecast Line No.");
        FCHistDataLoc.SetRange(HISJobForecastDetailLineNo, JobForecastDetailLinePar."Detail Line No.");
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

    internal procedure LookupExpected(JobForecastDetailLinePar: Record HISJobForecastDetailLine)
    var
        PSAJobBudgetLineLoc: Record "KVSPSA Job Budget Line";
    begin
        GetBudgetLine(JobForecastDetailLinePar);
        PSAJobBudgetLineLoc := PSAJobBudgetLine;
        PSAJobBudgetLineLoc.SetRecFilter();
        Page.RunModal(0, PSAJobBudgetLineLoc);
    end;

    internal procedure OnValidateHForecast(var JobForecastDetailLineVar: Record HISJobForecastDetailLine)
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
        KVSPSAFCHistData: Record "KVSPSAFC Hist. Data";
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
            KVSPSAFCHistData.HISJobForecastDetailLineNo := JobForecastDetailLine."Detail Line No.";
            KVSPSAFCHistData."Work Package Code" := JobForecastDetailLine."Work Package Code";
            KVSPSAFCHistData."Phase Code" := JobForecastDetailLine."Phase Code";
            KVSPSAFCHistData."Task Code" := JobForecastDetailLine."Task Code";
            KVSPSAFCHistData."Step Code" := JobForecastDetailLine."Step Code";
            KVSPSAFCHistData."HISBudget Line No." := JobForecastDetailLine."Budget Line No.";
            KVSPSAFCHistData."Document No." := JobLedgerEntry."Document No.";
            KVSPSAFCHistData."Document Line No." := 0;
            KVSPSAFCHistData."Hist. Entry No." := JobLedgerEntry."Entry No.";
            KVSPSAFCHistData.Quantity := JobLedgerEntry.Quantity;
            case JobLedgerEntry.Type of
                JobLedgerEntry.Type::Resource:
                    KVSPSAFCHistData.Type := KVSPSAFCHistData.Type::Resource;
                JobLedgerEntry.Type::Item:
                    KVSPSAFCHistData.Type := KVSPSAFCHistData.Type::Item;
                JobLedgerEntry.Type::"G/L Account":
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
        FCHistDataLoc: Record "KVSPSAFC Hist. Data";
        PurchlineLoc: Record "Purchase Line";
        ConvertEnum: Codeunit HISConvertEnum;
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
            FCHistDataLoc.Type := ConvertEnum.ConvertFromPurchaseLineTypeToKVSPSAActType(PurchlineLoc.Type);
            FCHistDataLoc."No." := PurchlineLoc."No.";
            FCHistDataLoc."Amount (LCY)" := PurchlineLoc.HISOutstAmtWithOHLvl1LCY;
            FCHistDataLoc."Planned Receipt Date" := PurchlineLoc."Planned Receipt Date";
            FCHistDataLoc.Description := PurchlineLoc.Description;
            FCHistDataLoc."Description 2" := PurchlineLoc."Description 2";
            FCHistDataLoc.Insert(false);
            NextNoLoc := NextNoLoc + 1;
        until PurchlineLoc.Next() = 0;
    end;

    local procedure CreateStockCommitment(var JobForecastDetailLineVar: Record HISJobForecastDetailLine)
    var
        ItemLedgerEntryLoc: Record "Item Ledger Entry";
        FCHistDataLoc: Record "KVSPSAFC Hist. Data";
        NextNoLoc: Integer;
    begin
        // create Commitment Lines on create Forecast and Reopen form Forecast
        NextNoLoc := GetFCHistDataEntryNo();

        ItemLedgerEntryLoc.SetCurrentKey("Job No.", "KVSPSAWork Package Code", "KVSPSAPhase Code", "KVSPSATask Code", "KVSPSAStep Code", "KVSPSABudget Line No.", ItemLedgerEntryLoc.Open, ItemLedgerEntryLoc."Entry Type");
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

    local procedure CreateTimeCommitment(var JobForecastDetailLineVar: Record HISJobForecastDetailLine)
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

    local procedure GetActualValuesJobLedgerEntry(FieldNoPar: Integer): Decimal
    var
        JobForecastDetailLineLoc: Record HISJobForecastDetailLine;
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

    local procedure GetEACPreVersion(JobForecastDetailLinePar: Record HISJobForecastDetailLine; FieldNoPar: Integer): Decimal
    var
        JobForecastDetailLineLoc: Record HISJobForecastDetailLine;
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
        FCHistDataLoc: Record "KVSPSAFC Hist. Data";
    begin
        FCHistDataLoc.Reset();
        FCHistDataLoc.LockTable();
        if not FCHistDataLoc.FindLast() then
            exit(1);

        exit(FCHistDataLoc."Entry No." + 1);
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
        JobForecastDetailLineLoc: Record HISJobForecastDetailLine;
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

    local procedure TransferBudgetLines(var KVSPSAJobPSPLine: Record KVSPSAJobPSPLine; var KVSPSAJobForecastLine: Record "KVSPSAJob Forecast Line")
    var
        JobForecastDetailLine: Record HISJobForecastDetailLine;
        KVSPSAJobBudgetLine: Record "KVSPSA Job Budget Line";
        KVSPSAJobForecastHeader: Record "KVSPSAJob Forecast Header";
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

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"KVSPSAJob Forecast Functions", KVSPSAOnBeforeInsertFCHistDataFromJobLedgerEntry, '', false, false)]
    local procedure CopyAdditionFieldsBeforeInsertFCHistDataFromJobLedgerEntry(var FCHistData: Record "KVSPSAFC Hist. Data"; var JobLedgerEntry: Record "Job Ledger Entry")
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

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"KVSPSAJob Forecast Functions", KVSPSAOnAfterTransferedAllDataForJobForecastLineFromPSPLine, '', false, false)]
    local procedure CreateBudgetlinesOnAfterTransferedAllDataForJobForecastLineFromPSPLine(var JobForecastLine: Record "KVSPSAJob Forecast Line"; var JobPSPLine: Record KVSPSAJobPSPLine)
    begin
        TransferBudgetLines(JobPSPLine, JobForecastLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"KVSPSAJob Forecast Functions", KVSPSAOnBeforeInsertFCHistDataFromPurchLine, '', false, false)]
    local procedure FillAmtWithOHFieldBeforeInsertFCHistDataFromPurchLine(var FCHistData: Record "KVSPSAFC Hist. Data"; var PurchaseLine: Record "Purchase Line")
    begin
        FCHistData."Amount (LCY)" := PurchaseLine.HISOutstAmtWithOHLvl1LCY;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"KVSPSAJob Forecast Functions", KVSPSAOnSetFilterHistData, '', false, false)]
    local procedure SetDetailLineNoFilterOnSetFilterHistData(var FCHistData: Record "KVSPSAFC Hist. Data")
    begin
        FCHistData.SetRange(HISJobForecastDetailLineNo, 0);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"KVSPSAJob Forecast Functions", KVSPSAOnBeforeInsertJobForecastLineFromPSPLine, '', false, false)]
    local procedure TransferEffortRangeOnBeforeInsertJobForecastLineFromPSPLine(var JobForecastLine: Record "KVSPSAJob Forecast Line"; var JobPSPLine: Record KVSPSAJobPSPLine)
    begin
        JobForecastLine."HISEffort Range Code" := JobPSPLine."HISEffort Range Code";
    end;
}
#pragma warning restore AL0432