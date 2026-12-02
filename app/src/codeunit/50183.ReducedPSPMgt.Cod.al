codeunit 50183 HISReducedPSPMgt
{
    // HOER83-101: Calculates the values of all WBS lines of one WBS version with a few grouped queries and keeps them in memory.
    // An instance is held as a global variable by the reduced WBS pages. The formulas follow the FlowFields of KVSPSAJobPSPLine
    // and UpdatePSP in "KVSPSAGeneral Functions PSA", so the values match the standard pages without recalculating the WBS.

    var
        TempBuffer: Record HISReducedPSPBuffer temporary;
        LinesByKey: Dictionary of [Text, List of [Integer]];
        GlobalJobNo: Code[20];
        GlobalJobBudgetName: Code[10];
        GlobalVersionNo: Code[20];
        GlobalDateFilter: Text;
        GlobalIsLoaded: Boolean;
        LoadingMsg: Label 'Loading WBS values...';

    /// <summary>
    /// Returns the values of a WBS line. Loads the whole version on first use or when the date filter changed,
    /// reloads a single work package when the WBS line was modified since it was loaded.
    /// </summary>
    procedure GetValues(var JobPSPLine: Record KVSPSAJobPSPLine; var Values: Record HISReducedPSPBuffer temporary)
    begin
        if NeedsLoad(JobPSPLine) then
            Load(JobPSPLine."Job No.", JobPSPLine."Job Budget Name", JobPSPLine."Version No.", JobPSPLine.GetFilter("Date Filter"));

        if not TempBuffer.Get(JobPSPLine."Line No.") then
            RefreshLine(JobPSPLine)
        else
            if IsLineChanged(JobPSPLine) then
                RefreshLine(JobPSPLine);

        TempBuffer.Get(JobPSPLine."Line No.");
        Values := TempBuffer;
    end;

    /// <summary>
    /// Reloads the values of the budget entries of a work package, e.g. after budget lines were changed in the subpage.
    /// Returns true when a value changed, so the caller can update the page.
    /// </summary>
    procedure RefreshBudgetValues(var JobPSPLine: Record KVSPSAJobPSPLine): Boolean
    var
        TempOldBuffer: Record HISReducedPSPBuffer temporary;
    begin
        if not GlobalIsLoaded then
            exit(false);
        if JobPSPLine.Type <> JobPSPLine.Type::"Work Package" then
            exit(false);
        if not TempBuffer.Get(JobPSPLine."Line No.") then
            exit(false);

        TempOldBuffer := TempBuffer;
        ClearBudgetValues(TempBuffer);
        TempBuffer.Modify();
        ApplyBudgetEntries(Format(JobPSPLine."Line No."));
        ApplyBudgetEntryAdditions(Format(JobPSPLine."Line No."));
        ApplyBudgetLineCalculation(Format(JobPSPLine."Line No."));
        TempBuffer.Get(JobPSPLine."Line No.");
        if (TempBuffer."Total Cost (Budget LCY)" = TempOldBuffer."Total Cost (Budget LCY)") and
            (TempBuffer."Total Price (Budget LCY)" = TempOldBuffer."Total Price (Budget LCY)") and
            (TempBuffer."Qty. (Job Budget)" = TempOldBuffer."Qty. (Job Budget)") and
            (TempBuffer."Calc. Amount" = TempOldBuffer."Calc. Amount") and
            (TempBuffer.BudgetTotalCostWithOhL1LCY = TempOldBuffer.BudgetTotalCostWithOhL1LCY) and
            (TempBuffer.BudgetTotalCostWithOhL2LCY = TempOldBuffer.BudgetTotalCostWithOhL2LCY) and
            (TempBuffer.BudgetOverheadLevel1LCY = TempOldBuffer.BudgetOverheadLevel1LCY) and
            (TempBuffer.BudgetOverheadLevel2LCY = TempOldBuffer.BudgetOverheadLevel2LCY)
        then
            exit(false);

        CalcSumLines();
        exit(true);
    end;

    /// <summary>
    /// Forces a reload of all values on the next call of GetValues.
    /// </summary>
    procedure Invalidate()
    begin
        GlobalIsLoaded := false;
    end;

    /// <summary>
    /// Writes the calculated values into the stored fields of the WBS line that are shown on the page.
    /// Only changes the record in memory, see RestoreStoredFields.
    /// </summary>
    procedure ApplyToPSPLine(var JobPSPLine: Record KVSPSAJobPSPLine; Values: Record HISReducedPSPBuffer temporary)
    begin
        if Values."Is Work Package" then begin
            JobPSPLine.Profit := Values.Profit;
            JobPSPLine."Profit %" := Values."Profit %";
            JobPSPLine."Actual Profit" := Values."Actual Profit";
            JobPSPLine."Actual Profit Percent" := Values."Actual Profit Percent";
            JobPSPLine."Posting Progress %" := Values."Posting Progress %";
            exit;
        end;

        if not Values."Is Sum Line" then
            exit;

        JobPSPLine.Quantity := Values.Quantity;
        JobPSPLine."Total Cost (LCY)" := Values."Total Cost (LCY)";
        JobPSPLine."Invoicing Quantity" := Values."Invoicing Quantity";
        JobPSPLine."Line Discount Amount (LCY)" := Values."Line Discount Amount (LCY)";
        JobPSPLine."Total Price (LCY)" := Values."Total Price (LCY)";
        JobPSPLine."Total Price (ICY)" := Values."Total Price (ICY)";
        JobPSPLine."Line Discount Amount (ICY)" := Values."Line Discount Amount (ICY)";
        JobPSPLine."Total Cost (Act. + Pl.)" := Values."Total Cost (Act. + Pl.)";
        JobPSPLine."Outstanding Sales Total Price" := Values."Outstanding Sales Total Price";
        JobPSPLine.Profit := Values.Profit;
        JobPSPLine."Profit %" := Values."Profit %";
        JobPSPLine."Actual Profit" := Values."Actual Profit";
        JobPSPLine."Actual Profit Percent" := Values."Actual Profit Percent";
        JobPSPLine."Posting Progress %" := Values."Posting Progress %";
        JobPSPLine."Job Progress %" := Values."Job Progress %";

        JobPSPLine.HISPSPOverheadLevel1LCY := Values.PSPOverheadLevel1LCY;
        JobPSPLine.HISPSPOverheadLevel2LCY := Values.PSPOverheadLevel2LCY;
        JobPSPLine.HISPSPAdministrationOhLCY := Values.PSPAdministrationOhLCY;
        JobPSPLine.HISPSPSalesOverheadLCY := Values.PSPSalesOverheadLCY;
        JobPSPLine.HISPSPRiskOverheadLCY := Values.PSPRiskOverheadLCY;
        JobPSPLine.HISPSPInterestOverheadLCY := Values.PSPInterestOverheadLCY;
        JobPSPLine.HISPSPTotalCostWithOhL1LCY := Values.PSPTotalCostWithOhL1LCY;
        JobPSPLine.HISPSPTotalCostWithOhL2LCY := Values.PSPTotalCostWithOhL2LCY;
        JobPSPLine.HISFCOverheadLevel1LCY := Values.FCOverheadLevel1LCY;
        JobPSPLine.HISFCOverheadLevel2LCY := Values.FCOverheadLevel2LCY;
        JobPSPLine.HISFCAdministrationOhLCY := Values.FCAdministrationOhLCY;
        JobPSPLine.HISFCSalesOverheadLCY := Values.FCSalesOverheadLCY;
        JobPSPLine.HISFCRiskOverheadLCY := Values.FCRiskOverheadLCY;
        JobPSPLine.HISFCInterestOverheadLCY := Values.FCInterestOverheadLCY;
        JobPSPLine.HISFCTotalCostWithOhL1LCY := Values.FCTotalCostWithOhL1LCY;
        JobPSPLine.HISFCTotalCostWithOhL2LCY := Values.FCTotalCostWithOhL2LCY;
        JobPSPLine.HISQuantityFC := Values.QuantityFC;
        JobPSPLine.HISTotalCostLCYFC := Values.TotalCostLCYFC;
        JobPSPLine.HISTotalPriceLCYFC := Values.TotalPriceLCYFC;
    end;

    /// <summary>
    /// Restores the stored fields of a sum line that ApplyToPSPLine overwrote in memory, so that a modify of the
    /// sum line does not write the sums into the database (the standard subtotal FlowFields would count them twice).
    /// </summary>
    procedure RestoreStoredFields(var JobPSPLine: Record KVSPSAJobPSPLine)
    var
        StoredJobPSPLine: Record KVSPSAJobPSPLine;
    begin
        if not IsSumLine(JobPSPLine) then
            exit;
        if not StoredJobPSPLine.Get(JobPSPLine."Job No.", JobPSPLine."Job Budget Name", JobPSPLine."Version No.", JobPSPLine."Line No.") then
            exit;

        JobPSPLine.Quantity := StoredJobPSPLine.Quantity;
        JobPSPLine."Total Cost (LCY)" := StoredJobPSPLine."Total Cost (LCY)";
        JobPSPLine."Invoicing Quantity" := StoredJobPSPLine."Invoicing Quantity";
        JobPSPLine."Line Discount Amount (LCY)" := StoredJobPSPLine."Line Discount Amount (LCY)";
        JobPSPLine."Total Price (LCY)" := StoredJobPSPLine."Total Price (LCY)";
        JobPSPLine."Total Price (ICY)" := StoredJobPSPLine."Total Price (ICY)";
        JobPSPLine."Line Discount Amount (ICY)" := StoredJobPSPLine."Line Discount Amount (ICY)";
        JobPSPLine."Total Cost (Act. + Pl.)" := StoredJobPSPLine."Total Cost (Act. + Pl.)";
        JobPSPLine."Outstanding Sales Total Price" := StoredJobPSPLine."Outstanding Sales Total Price";
        JobPSPLine.Profit := StoredJobPSPLine.Profit;
        JobPSPLine."Profit %" := StoredJobPSPLine."Profit %";
        JobPSPLine."Actual Profit" := StoredJobPSPLine."Actual Profit";
        JobPSPLine."Actual Profit Percent" := StoredJobPSPLine."Actual Profit Percent";
        JobPSPLine."Posting Progress %" := StoredJobPSPLine."Posting Progress %";
        JobPSPLine."Job Progress %" := StoredJobPSPLine."Job Progress %";

        JobPSPLine.HISPSPOverheadLevel1LCY := StoredJobPSPLine.HISPSPOverheadLevel1LCY;
        JobPSPLine.HISPSPOverheadLevel2LCY := StoredJobPSPLine.HISPSPOverheadLevel2LCY;
        JobPSPLine.HISPSPAdministrationOhLCY := StoredJobPSPLine.HISPSPAdministrationOhLCY;
        JobPSPLine.HISPSPSalesOverheadLCY := StoredJobPSPLine.HISPSPSalesOverheadLCY;
        JobPSPLine.HISPSPRiskOverheadLCY := StoredJobPSPLine.HISPSPRiskOverheadLCY;
        JobPSPLine.HISPSPInterestOverheadLCY := StoredJobPSPLine.HISPSPInterestOverheadLCY;
        JobPSPLine.HISPSPTotalCostWithOhL1LCY := StoredJobPSPLine.HISPSPTotalCostWithOhL1LCY;
        JobPSPLine.HISPSPTotalCostWithOhL2LCY := StoredJobPSPLine.HISPSPTotalCostWithOhL2LCY;
        JobPSPLine.HISFCOverheadLevel1LCY := StoredJobPSPLine.HISFCOverheadLevel1LCY;
        JobPSPLine.HISFCOverheadLevel2LCY := StoredJobPSPLine.HISFCOverheadLevel2LCY;
        JobPSPLine.HISFCAdministrationOhLCY := StoredJobPSPLine.HISFCAdministrationOhLCY;
        JobPSPLine.HISFCSalesOverheadLCY := StoredJobPSPLine.HISFCSalesOverheadLCY;
        JobPSPLine.HISFCRiskOverheadLCY := StoredJobPSPLine.HISFCRiskOverheadLCY;
        JobPSPLine.HISFCInterestOverheadLCY := StoredJobPSPLine.HISFCInterestOverheadLCY;
        JobPSPLine.HISFCTotalCostWithOhL1LCY := StoredJobPSPLine.HISFCTotalCostWithOhL1LCY;
        JobPSPLine.HISFCTotalCostWithOhL2LCY := StoredJobPSPLine.HISFCTotalCostWithOhL2LCY;
        JobPSPLine.HISQuantityFC := StoredJobPSPLine.HISQuantityFC;
        JobPSPLine.HISTotalCostLCYFC := StoredJobPSPLine.HISTotalCostLCYFC;
        JobPSPLine.HISTotalPriceLCYFC := StoredJobPSPLine.HISTotalPriceLCYFC;
    end;

    /// <summary>
    /// Opens the reduced WBS incl. budget view. Same as KVSPSAShowPSPWithBudget on the job, but without CalculatePSPLines.
    /// </summary>
    procedure ShowReducedPSPWithBudget(var Job: Record Job; OnlyOpenPSPLines: Boolean)
    var
        JobPSPHeader: Record KVSPSAJobPSPHeader;
    begin
        GetActivePSPHeader(Job, JobPSPHeader);
        RunReducedPSPWithBudget(JobPSPHeader, OnlyOpenPSPLines, false);
    end;

    procedure RunReducedPSPWithBudget(JobPSPHeader: Record KVSPSAJobPSPHeader; OnlyOpenPSPLines: Boolean; RunModal: Boolean)
    var
        JobPSPLine: Record KVSPSAJobPSPLine;
    begin
        JobPSPLine.FilterGroup(2);
        JobPSPLine.SetRange("Job No.", JobPSPHeader."Job No.");
        JobPSPLine.SetRange("Job Budget Name", JobPSPHeader."Job Budget Name");
        JobPSPLine.SetRange("Version No.", JobPSPHeader."Version No.");
        JobPSPLine.FilterGroup(0);
        if OnlyOpenPSPLines then
            JobPSPLine.SetRange("Work Status", JobPSPLine."Work Status"::open, JobPSPLine."Work Status"::"in progress");
        if RunModal then
            Page.RunModal(Page::HISReducedPSPWithBudget, JobPSPLine)
        else
            Page.Run(Page::HISReducedPSPWithBudget, JobPSPLine);
    end;

    /// <summary>
    /// Opens the WBS incl. budget view without FlowFields. Same as KVSPSAShowPSPWithBudget on the job, but without CalculatePSPLines.
    /// </summary>
    procedure ShowPSPWithBudgetNoFlowFields(var Job: Record Job)
    var
        JobPSPHeader: Record KVSPSAJobPSPHeader;
        JobPSPLine: Record KVSPSAJobPSPLine;
    begin
        GetActivePSPHeader(Job, JobPSPHeader);
        JobPSPLine.FilterGroup(2);
        JobPSPLine.SetRange("Job No.", JobPSPHeader."Job No.");
        JobPSPLine.SetRange("Job Budget Name", JobPSPHeader."Job Budget Name");
        JobPSPLine.SetRange("Version No.", JobPSPHeader."Version No.");
        JobPSPLine.FilterGroup(0);
        Page.Run(Page::HISPSPWithBudgetNoFlowFields, JobPSPLine);
    end;

    /// <summary>
    /// Opens the reduced WBS header page. Same as KVSPSAShowPSP on the job, but without CalculatePSPLines.
    /// </summary>
    procedure ShowReducedPSP(var Job: Record Job)
    var
        JobPSPHeader: Record KVSPSAJobPSPHeader;
        ReducedPSPHeader: Page HISReducedPSPHeader;
    begin
        JobPSPHeader.SetRange("Job No.", Job."No.");
        if JobPSPHeader.IsEmpty() then begin
            JobPSPHeader.Init();
            JobPSPHeader."Job No." := Job."No.";
            JobPSPHeader."Job Budget Name" := JobPSPHeader.FindStandardBudget();
            JobPSPHeader.CreateNew();
            JobPSPHeader.Insert(true);
            Commit(); // as in KVSPSAShowPSP
        end;

        ReducedPSPHeader.SetTableView(JobPSPHeader);
        ReducedPSPHeader.GetActivePSPVersion();
        ReducedPSPHeader.Run();
    end;

    local procedure GetActivePSPHeader(var Job: Record Job; var JobPSPHeader: Record KVSPSAJobPSPHeader)
    begin
        Job.CalcFields("KVSPSAActive Job Budget Name", "KVSPSAActive Version No.");
        if Job."KVSPSAActive Version No." <> '' then begin
            JobPSPHeader.Get(Job."No.", Job."KVSPSAActive Job Budget Name", Job."KVSPSAActive Version No.");
            exit;
        end;

        JobPSPHeader.SetRange("Job No.", Job."No.");
        if JobPSPHeader.FindLast() then
            exit;

        JobPSPHeader.Init();
        JobPSPHeader."Job No." := Job."No.";
        JobPSPHeader."Job Budget Name" := JobPSPHeader.FindStandardBudget();
        JobPSPHeader.CreateNew();
        JobPSPHeader.Active := true;
        JobPSPHeader.Insert(true);
        Commit(); // as in KVSPSAShowPSPWithBudget
    end;

    #region Replacements for internal procedures of KUMAVISION project used by the copied pages
    /// <summary>
    /// Same as CheckViewEditableForecast in KVSPSAJobForecastMgt (internal).
    /// </summary>
    procedure IsWBSVersionEditable(JobNo: Text; JobBudgetName: Text; VersionNo: Text): Boolean
    var
        JobPSPHeader: Record KVSPSAJobPSPHeader;
        UserSetup: Record "User Setup";
    begin
        if JobNo = '' then
            exit(true);
        if not JobPSPHeader.Get(JobNo, JobBudgetName, VersionNo) then
            exit(true);
        if not JobPSPHeader."Origin Budget" then
            exit(true);

        JobPSPHeader.SetRange("Job No.", JobNo);
        if not JobPSPHeader.Find('-') then
            exit(true);
        if JobPSPHeader.Next() = 0 then
            exit(true);

        UserSetup.Get(UserId());
        exit(UserSetup."KVSPSA Allow Edit Orig. Budget");
    end;

    /// <summary>
    /// Same as OpenOriginBudget on the job (internal), opens the reduced WBS header page.
    /// </summary>
    procedure OpenOriginBudget(JobNo: Code[20])
    var
        OriginJobPSPHeader: Record KVSPSAJobPSPHeader;
        NoOriginWBSBudgetErr: Label 'There is no WBS marked as Origin Budget for this Project.';
    begin
        OriginJobPSPHeader.SetRange("Job No.", JobNo);
        OriginJobPSPHeader.SetRange("Origin Budget", true);
        if not OriginJobPSPHeader.FindFirst() then
            Error(NoOriginWBSBudgetErr);

        OriginJobPSPHeader.SetRecFilter();
        Page.Run(Page::HISReducedPSPHeader, OriginJobPSPHeader);
    end;

    /// <summary>
    /// Same as OpenPSPJobCommentLineText on the WBS header (internal).
    /// </summary>
    procedure OpenWBSHeaderComments(JobPSPHeader: Record KVSPSAJobPSPHeader)
    var
        Job: Record Job;
        PSPJobCommentLineText: Record KVSPSAPSPJobCommentLineText;
        PSPCommentSheet: Page "KVSPSAPSP Comment Sheet";
    begin
        Job.Get(JobPSPHeader."Job No.");
        PSPJobCommentLineText.FilterGroup(2);
        PSPJobCommentLineText.SetRange("No.", JobPSPHeader."Job No.");
        PSPJobCommentLineText.SetRange("Version No.", JobPSPHeader."Version No.");
        PSPJobCommentLineText.SetRange("Job Budget Name", JobPSPHeader."Job Budget Name");
        PSPJobCommentLineText.SetRange("Table Name", PSPJobCommentLineText."Table Name"::"Job PSP-Header");
        PSPJobCommentLineText.FilterGroup(0);
        PSPCommentSheet.SetTableView(PSPJobCommentLineText);
        PSPCommentSheet.Editable(not Job.KVSPSAArchived);
        PSPCommentSheet.LookupMode(not Job.KVSPSAArchived);
        PSPCommentSheet.RunModal();
    end;

    /// <summary>
    /// Same as UpdateBudgetLinesFromPSPLines on the WBS header (internal).
    /// </summary>
    procedure CopyFromBudget(JobPSPHeader: Record KVSPSAJobPSPHeader)
    var
        JobPSPLine: Record KVSPSAJobPSPLine;
        ConfirmManagement: Codeunit "Confirm Management";
        TransferBudgetValuesQst: Label 'Do you want to copy the values from the budget lines?';
    begin
        if not ConfirmManagement.GetResponseOrDefault(TransferBudgetValuesQst, false) then
            exit;

        JobPSPLine.SetRange("Job No.", JobPSPHeader."Job No.");
        JobPSPLine.SetRange("Job Budget Name", JobPSPHeader."Job Budget Name");
        JobPSPLine.SetRange("Version No.", JobPSPHeader."Version No.");
        JobPSPLine.SetRange(Type, JobPSPLine.Type::"Work Package");
        JobPSPLine.SetRange("Budget calculation", true);
        JobPSPLine.SetAutoCalcFields("Total Cost (Budget LCY)", "Total Price (Budget LCY)", "Budget Line Disc. Amount (LCY)",
            "Total Price Budget (ICY)", "Budget Line Disc. Amount (ICY)");
        if JobPSPLine.FindSet(true) then
            repeat
                JobPSPLine.BudgetIntoPSPLine(
                    JobPSPLine."Total Cost (Budget LCY)", JobPSPLine."Total Price (Budget LCY)",
                    JobPSPLine."Budget Line Disc. Amount (LCY)", JobPSPLine."Total Price Budget (ICY)",
                    JobPSPLine."Budget Line Disc. Amount (ICY)");
            until JobPSPLine.Next() = 0;
    end;

    /// <summary>
    /// Same as CalcPSPLinePaymentPlans on the WBS header (internal), via the public procedure of the WBS line.
    /// </summary>
    procedure CalcPaymentPlans(JobPSPHeader: Record KVSPSAJobPSPHeader; ForAdvance: Boolean)
    var
        JobPSPLine: Record KVSPSAJobPSPLine;
    begin
        JobPSPLine."Job No." := JobPSPHeader."Job No.";
        JobPSPLine."Job Budget Name" := JobPSPHeader."Job Budget Name";
        JobPSPLine."Version No." := JobPSPHeader."Version No.";
        JobPSPLine.CalcMileStonePaymentPlans(ForAdvance, false);
    end;

    /// <summary>
    /// Same as CheckPaymentPlanTotal on the WBS header (internal), via the public procedure of the WBS line.
    /// </summary>
    procedure CheckPaymentPlanTotal(JobPSPHeader: Record KVSPSAJobPSPHeader; MessageType: Option OnlyDiff,Confirm,Verbose)
    var
        JobPSPLine: Record KVSPSAJobPSPLine;
    begin
        JobPSPLine."Job No." := JobPSPHeader."Job No.";
        JobPSPLine.CheckPaymentPlanTotal(MessageType);
    end;
    #endregion

    procedure IsSumLine(JobPSPLine: Record KVSPSAJobPSPLine): Boolean
    begin
        exit((JobPSPLine.Type in [JobPSPLine.Type::"End-Total", JobPSPLine.Type::"Heading-Sum"]) and (JobPSPLine.Totaling <> ''));
    end;

    #region Comparison with the standard pages
    /// <summary>
    /// Exports the values of all WBS lines of a version to a CSV file, once as the standard pages show them (FlowFields and
    /// FillSumLinesForPage, optionally after recalculating the WBS like on opening the standard pages) and once as the reduced
    /// pages show them, with the difference per value.
    /// </summary>
    procedure ExportComparison(JobPSPHeader: Record KVSPSAJobPSPHeader; DateFilter: Text)
    var
        Job: Record Job;
        JobPSPLine: Record KVSPSAJobPSPLine;
        TempBlob: Codeunit "Temp Blob";
        GeneralFunctionsPSA: Codeunit "KVSPSAGeneral Functions PSA";
        ReducedPSPMgt: Codeunit HISReducedPSPMgt;
        Csv: TextBuilder;
        BufferFieldNos: List of [Integer];
        PSPFieldNos: List of [Integer];
        FileInStream: InStream;
        FileOutStream: OutStream;
        OnlyDifferences: Boolean;
        ByteOrderMark: Char;
        LineCounter: Integer;
        NoOfDifferences: Integer;
        NoOfLines: Integer;
        Selection: Integer;
        FileName: Text;
        Window: Dialog;
        ComparisonOptionsTxt: Label 'Only Differences,All Values';
        ComparisonOptionsQst: Label 'Which values do you want to export?';
        RecalculateQst: Label 'Do you want to recalculate the WBS first, as the standard pages do when they are opened? This takes as long as opening the standard page.';
        RecalculatingMsg: Label 'Recalculating the WBS...';
        ComparingMsg: Label 'Comparing WBS values...\Line #1###### of #2######', Comment = '#1 = Current line, #2 = Number of lines';
        ReportHeaderTxt: Label 'Comparison of standard and reduced WBS %1 %2 %3, Date Filter: %4', Comment = '%1 = Job No., %2 = Job Budget Name, %3 = Version No., %4 = Date Filter';
        FileNameTxt: Label 'WBS Comparison %1 %2.csv', Comment = '%1 = Job No., %2 = Version No.';
        ComparisonResultMsg: Label '%1 WBS lines compared, %2 differences found.', Comment = '%1 = Number of lines, %2 = Number of differences';
    begin
        Selection := StrMenu(ComparisonOptionsTxt, 1, ComparisonOptionsQst);
        if Selection = 0 then
            exit;
        OnlyDifferences := Selection = 1;

        // Same as CalculatePSPLines (internal), which the standard pages run when they are opened
        Job.Get(JobPSPHeader."Job No.");
        if not Job.KVSPSAManualUpdatePSPOnOpen then
            if Confirm(RecalculateQst, false) then begin
                if GuiAllowed() then
                    Window.Open(RecalculatingMsg);
                JobPSPHeader.SetFilter("Date Filter", DateFilter);
                GeneralFunctionsPSA.UpdatePSP(JobPSPHeader);
                if GuiAllowed() then
                    Window.Close();
            end;

        AddComparisonFields(PSPFieldNos, BufferFieldNos);
        Csv.AppendLine(CsvText(StrSubstNo(ReportHeaderTxt, JobPSPHeader."Job No.", JobPSPHeader."Job Budget Name", JobPSPHeader."Version No.", DateFilter)));
        AddComparisonHeader(Csv);

        JobPSPLine.SetRange("Job No.", JobPSPHeader."Job No.");
        JobPSPLine.SetRange("Job Budget Name", JobPSPHeader."Job Budget Name");
        JobPSPLine.SetRange("Version No.", JobPSPHeader."Version No.");
        if DateFilter <> '' then
            JobPSPLine.SetFilter("Date Filter", DateFilter);
        // The FlowFields of the page controls, read together with the lines
        JobPSPLine.SetAutoCalcFields(
            "Usage Quantity (Base)", "Usage Total Cost (LCY)", "Usage Total Price (LCY)", "Usage Invoicing Qty.",
            "Sale Quantity (Base)", "Sale - Total Cost (LCY)", "Sale - Total Price (LCY)", "Sale - Line Amount (LCY)",
            "Sale - Discount Amount (LCY)", "Sales Quote Amount", "Sales Order Amount", "Sales Order Outstd. Amount",
            "Sales Invoice Amount", "Total Cost (Budget LCY)", "Total Price (Budget LCY)", "Qty. (Job Budget)",
            "Time Commitment", "Time Cost Commitment (LCY)", "Qty. IC Obligo (Base)", "Total Price IC Obligo (LCY)",
            "Qty. post. Inv. Ledger", "Inv. Qty. post. Inv. Ledger", "HISCalc. Amount",
            HISBudgetOverheadLevel1LCY, HISBudgetOverheadLevel2LCY, HISBudgetAdministrOhLCY, HISBudgetSalesOverheadLCY,
            HISBudgetRiskOverheadLCY, HISBudgetInterestOverheadLCY, HISBudgetTotalCostWithOhL1LCY, HISBudgetTotalCostWithOhL2LCY,
            HISUsageOverheadLevel1LCY, HISUsageOverheadLevel2LCY, HISUsageAdministrationOhLCY, HISUsageSalesOverheadLCY,
            HISUsgRiskOverheadLCY, HISUsageInterestOverheadLCY, HISUsageTotalCostWithOhL1LCY, HISUsageTotalCostWithOhL2LCY,
            HISCommitmentWithOHLvl1LCY, HISCommitmentWithOHLvl2LCY);
        NoOfLines := JobPSPLine.Count();
        if GuiAllowed() then begin
            Window.Open(ComparingMsg);
            Window.Update(2, NoOfLines);
        end;
        if JobPSPLine.FindSet() then
            repeat
                LineCounter += 1;
                if GuiAllowed() then
                    Window.Update(1, LineCounter);
                NoOfDifferences += CompareLine(JobPSPLine, ReducedPSPMgt, PSPFieldNos, BufferFieldNos, OnlyDifferences, Csv);
            until JobPSPLine.Next() = 0;
        if GuiAllowed() then
            Window.Close();

        // UTF-8 with byte order mark, so Excel shows the umlauts
        ByteOrderMark := 65279;
        TempBlob.CreateOutStream(FileOutStream, TextEncoding::UTF8);
        FileOutStream.WriteText(Format(ByteOrderMark));
        FileOutStream.WriteText(Csv.ToText());
        TempBlob.CreateInStream(FileInStream, TextEncoding::UTF8);
        FileName := StrSubstNo(FileNameTxt, JobPSPHeader."Job No.", JobPSPHeader."Version No.");
        DownloadFromStream(FileInStream, '', '', '', FileName);

        Message(ComparisonResultMsg, NoOfLines, NoOfDifferences);
    end;

    /// <summary>
    /// Writes the compared values of one WBS line into the CSV text and returns the number of differences.
    /// The FlowFields of the WBS line must already be calculated.
    /// </summary>
    local procedure CompareLine(JobPSPLine: Record KVSPSAJobPSPLine; var ReducedPSPMgt: Codeunit HISReducedPSPMgt; PSPFieldNos: List of [Integer]; BufferFieldNos: List of [Integer]; OnlyDifferences: Boolean; var Csv: TextBuilder) NoOfDifferences: Integer
    var
        ReducedJobPSPLine: Record KVSPSAJobPSPLine;
        StandardJobPSPLine: Record KVSPSAJobPSPLine;
        TempValues: Record HISReducedPSPBuffer temporary;
        BufferRecRef: RecordRef;
        ReducedRecRef: RecordRef;
        StandardRecRef: RecordRef;
        ReducedValue: Decimal;
        StandardCommitment: Decimal;
        StandardStockLiability: Decimal;
        StandardValue: Decimal;
        BufferFieldNo: Integer;
        i: Integer;
        PSPFieldNo: Integer;
        FieldCaption: Text;
        PurchaseCommitmentTxt: Label 'Purchase Commitment (LCY)';
        StockCommitmentTxt: Label 'Stock Commitment (LCY)';
        DB1Txt: Label 'DB1', Locked = true;
        DB2Txt: Label 'DB2', Locked = true;
    begin
        // Reduced pages: values of HISReducedPSPMgt, written into the WBS line by ApplyToPSPLine
        ReducedJobPSPLine.Copy(JobPSPLine);
        ReducedPSPMgt.GetValues(ReducedJobPSPLine, TempValues);
        ReducedPSPMgt.ApplyToPSPLine(ReducedJobPSPLine, TempValues);
        ReducedRecRef.GetTable(ReducedJobPSPLine);
        BufferRecRef.GetTable(TempValues);

        // Standard pages: the same as in OnAfterGetRecord
        StandardJobPSPLine.Copy(JobPSPLine);
        if IsSumLine(StandardJobPSPLine) then begin
            StandardJobPSPLine.FillSumLinesForPage();
            StandardCommitment := StandardJobPSPLine."Subtotal Commitment (LCY)";
        end else
            StandardCommitment := StandardJobPSPLine.CalculatePurchaseLiabilityLCY();
        StandardStockLiability := StandardJobPSPLine.CalcStockLiability();
        StandardRecRef.GetTable(StandardJobPSPLine);

        for i := 1 to PSPFieldNos.Count() do begin
            PSPFieldNo := PSPFieldNos.Get(i);
            BufferFieldNo := BufferFieldNos.Get(i);
            case PSPFieldNo of
                -1:
                    begin
                        FieldCaption := PurchaseCommitmentTxt;
                        StandardValue := StandardCommitment;
                        ReducedValue := TempValues."Commitment (LCY)";
                    end;
                -2:
                    begin
                        FieldCaption := StockCommitmentTxt;
                        StandardValue := StandardStockLiability;
                        ReducedValue := TempValues."Stock Liability (LCY)";
                    end;
                // DB1/DB2 of HISKVSPSAPSPLineswithBudget use the budget FlowFields as calculated before FillSumLinesForPage
                -3:
                    begin
                        FieldCaption := DB1Txt;
                        StandardValue := StandardJobPSPLine."Total Price (LCY)" - JobPSPLine.HISBudgetTotalCostWithOhL1LCY;
                        ReducedValue := ReducedJobPSPLine."Total Price (LCY)" - TempValues.BudgetTotalCostWithOhL1LCY;
                    end;
                -4:
                    begin
                        FieldCaption := DB2Txt;
                        StandardValue := StandardJobPSPLine."Total Price (LCY)" - JobPSPLine.HISBudgetTotalCostWithOhL2LCY;
                        ReducedValue := ReducedJobPSPLine."Total Price (LCY)" - TempValues.BudgetTotalCostWithOhL2LCY;
                    end;
                else begin
                    FieldCaption := StandardRecRef.Field(PSPFieldNo).Caption();
                    StandardValue := StandardRecRef.Field(PSPFieldNo).Value();
                    if BufferFieldNo = 0 then
                        ReducedValue := ReducedRecRef.Field(PSPFieldNo).Value()
                    else
                        ReducedValue := BufferRecRef.Field(BufferFieldNo).Value();
                end;
            end;

            if StandardValue <> ReducedValue then
                NoOfDifferences += 1;
            if (StandardValue <> ReducedValue) or (not OnlyDifferences) then
                AddComparisonRow(Csv, JobPSPLine, FieldCaption, StandardValue, ReducedValue);
        end;
    end;
    /// <summary>
    /// The values shown on the reduced pages. Buffer field 0 means the value is read from the WBS line after ApplyToPSPLine,
    /// the WBS line fields -1 to -4 are values that are calculated by the pages (commitment, stock commitment, DB1, DB2).
    /// </summary>
    local procedure AddComparisonFields(var PSPFieldNos: List of [Integer]; var BufferFieldNos: List of [Integer])
    var
        JobPSPLine: Record KVSPSAJobPSPLine;
        TempValues: Record HISReducedPSPBuffer temporary;
    begin
        // Stored fields, sums of the sum lines
        AddComparisonField(PSPFieldNos, BufferFieldNos, JobPSPLine.FieldNo(Quantity), 0);
        AddComparisonField(PSPFieldNos, BufferFieldNos, JobPSPLine.FieldNo("Total Cost (LCY)"), 0);
        AddComparisonField(PSPFieldNos, BufferFieldNos, JobPSPLine.FieldNo("Invoicing Quantity"), 0);
        AddComparisonField(PSPFieldNos, BufferFieldNos, JobPSPLine.FieldNo("Line Discount Amount (LCY)"), 0);
        AddComparisonField(PSPFieldNos, BufferFieldNos, JobPSPLine.FieldNo("Total Price (LCY)"), 0);
        AddComparisonField(PSPFieldNos, BufferFieldNos, JobPSPLine.FieldNo("Total Price (ICY)"), 0);
        AddComparisonField(PSPFieldNos, BufferFieldNos, JobPSPLine.FieldNo("Line Discount Amount (ICY)"), 0);
        AddComparisonField(PSPFieldNos, BufferFieldNos, JobPSPLine.FieldNo("Total Cost (Act. + Pl.)"), 0);
        AddComparisonField(PSPFieldNos, BufferFieldNos, JobPSPLine.FieldNo("Outstanding Sales Total Price"), 0);
        AddComparisonField(PSPFieldNos, BufferFieldNos, JobPSPLine.FieldNo(Profit), 0);
        AddComparisonField(PSPFieldNos, BufferFieldNos, JobPSPLine.FieldNo("Profit %"), 0);
        AddComparisonField(PSPFieldNos, BufferFieldNos, JobPSPLine.FieldNo("Actual Profit"), 0);
        AddComparisonField(PSPFieldNos, BufferFieldNos, JobPSPLine.FieldNo("Actual Profit Percent"), 0);
        AddComparisonField(PSPFieldNos, BufferFieldNos, JobPSPLine.FieldNo("Posting Progress %"), 0);
        AddComparisonField(PSPFieldNos, BufferFieldNos, JobPSPLine.FieldNo("Job Progress %"), 0);
        AddComparisonField(PSPFieldNos, BufferFieldNos, JobPSPLine.FieldNo(HISPSPOverheadLevel1LCY), 0);
        AddComparisonField(PSPFieldNos, BufferFieldNos, JobPSPLine.FieldNo(HISPSPOverheadLevel2LCY), 0);
        AddComparisonField(PSPFieldNos, BufferFieldNos, JobPSPLine.FieldNo(HISPSPAdministrationOhLCY), 0);
        AddComparisonField(PSPFieldNos, BufferFieldNos, JobPSPLine.FieldNo(HISPSPSalesOverheadLCY), 0);
        AddComparisonField(PSPFieldNos, BufferFieldNos, JobPSPLine.FieldNo(HISPSPRiskOverheadLCY), 0);
        AddComparisonField(PSPFieldNos, BufferFieldNos, JobPSPLine.FieldNo(HISPSPInterestOverheadLCY), 0);
        AddComparisonField(PSPFieldNos, BufferFieldNos, JobPSPLine.FieldNo(HISPSPTotalCostWithOhL1LCY), 0);
        AddComparisonField(PSPFieldNos, BufferFieldNos, JobPSPLine.FieldNo(HISPSPTotalCostWithOhL2LCY), 0);
        AddComparisonField(PSPFieldNos, BufferFieldNos, JobPSPLine.FieldNo(HISFCOverheadLevel1LCY), 0);
        AddComparisonField(PSPFieldNos, BufferFieldNos, JobPSPLine.FieldNo(HISFCOverheadLevel2LCY), 0);
        AddComparisonField(PSPFieldNos, BufferFieldNos, JobPSPLine.FieldNo(HISFCAdministrationOhLCY), 0);
        AddComparisonField(PSPFieldNos, BufferFieldNos, JobPSPLine.FieldNo(HISFCSalesOverheadLCY), 0);
        AddComparisonField(PSPFieldNos, BufferFieldNos, JobPSPLine.FieldNo(HISFCRiskOverheadLCY), 0);
        AddComparisonField(PSPFieldNos, BufferFieldNos, JobPSPLine.FieldNo(HISFCInterestOverheadLCY), 0);
        AddComparisonField(PSPFieldNos, BufferFieldNos, JobPSPLine.FieldNo(HISFCTotalCostWithOhL1LCY), 0);
        AddComparisonField(PSPFieldNos, BufferFieldNos, JobPSPLine.FieldNo(HISFCTotalCostWithOhL2LCY), 0);
        AddComparisonField(PSPFieldNos, BufferFieldNos, JobPSPLine.FieldNo(HISQuantityFC), 0);
        AddComparisonField(PSPFieldNos, BufferFieldNos, JobPSPLine.FieldNo(HISTotalCostLCYFC), 0);
        AddComparisonField(PSPFieldNos, BufferFieldNos, JobPSPLine.FieldNo(HISTotalPriceLCYFC), 0);

        // FlowFields, read with the queries
        AddComparisonField(PSPFieldNos, BufferFieldNos, JobPSPLine.FieldNo("Usage Quantity (Base)"), TempValues.FieldNo("Usage Quantity (Base)"));
        AddComparisonField(PSPFieldNos, BufferFieldNos, JobPSPLine.FieldNo("Usage Total Cost (LCY)"), TempValues.FieldNo("Usage Total Cost (LCY)"));
        AddComparisonField(PSPFieldNos, BufferFieldNos, JobPSPLine.FieldNo("Usage Total Price (LCY)"), TempValues.FieldNo("Usage Total Price (LCY)"));
        AddComparisonField(PSPFieldNos, BufferFieldNos, JobPSPLine.FieldNo("Usage Invoicing Qty."), TempValues.FieldNo("Usage Invoicing Qty."));
        AddComparisonField(PSPFieldNos, BufferFieldNos, JobPSPLine.FieldNo("Sale Quantity (Base)"), TempValues.FieldNo("Sale Quantity (Base)"));
        AddComparisonField(PSPFieldNos, BufferFieldNos, JobPSPLine.FieldNo("Sale - Total Cost (LCY)"), TempValues.FieldNo("Sale - Total Cost (LCY)"));
        AddComparisonField(PSPFieldNos, BufferFieldNos, JobPSPLine.FieldNo("Sale - Total Price (LCY)"), TempValues.FieldNo("Sale - Total Price (LCY)"));
        AddComparisonField(PSPFieldNos, BufferFieldNos, JobPSPLine.FieldNo("Sale - Line Amount (LCY)"), TempValues.FieldNo("Sale - Line Amount (LCY)"));
        AddComparisonField(PSPFieldNos, BufferFieldNos, JobPSPLine.FieldNo("Sale - Discount Amount (LCY)"), TempValues.FieldNo("Sale - Discount Amount (LCY)"));
        AddComparisonField(PSPFieldNos, BufferFieldNos, JobPSPLine.FieldNo("Sales Quote Amount"), TempValues.FieldNo("Sales Quote Amount"));
        AddComparisonField(PSPFieldNos, BufferFieldNos, JobPSPLine.FieldNo("Sales Order Amount"), TempValues.FieldNo("Sales Order Amount"));
        AddComparisonField(PSPFieldNos, BufferFieldNos, JobPSPLine.FieldNo("Sales Order Outstd. Amount"), TempValues.FieldNo("Sales Order Outstd. Amount"));
        AddComparisonField(PSPFieldNos, BufferFieldNos, JobPSPLine.FieldNo("Sales Invoice Amount"), TempValues.FieldNo("Sales Invoice Amount"));
        AddComparisonField(PSPFieldNos, BufferFieldNos, JobPSPLine.FieldNo("Total Cost (Budget LCY)"), TempValues.FieldNo("Total Cost (Budget LCY)"));
        AddComparisonField(PSPFieldNos, BufferFieldNos, JobPSPLine.FieldNo("Total Price (Budget LCY)"), TempValues.FieldNo("Total Price (Budget LCY)"));
        AddComparisonField(PSPFieldNos, BufferFieldNos, JobPSPLine.FieldNo("Qty. (Job Budget)"), TempValues.FieldNo("Qty. (Job Budget)"));
        AddComparisonField(PSPFieldNos, BufferFieldNos, JobPSPLine.FieldNo("Time Commitment"), TempValues.FieldNo("Time Commitment"));
        AddComparisonField(PSPFieldNos, BufferFieldNos, JobPSPLine.FieldNo("Time Cost Commitment (LCY)"), TempValues.FieldNo("Time Cost Commitment (LCY)"));
        AddComparisonField(PSPFieldNos, BufferFieldNos, JobPSPLine.FieldNo("Qty. IC Obligo (Base)"), TempValues.FieldNo("Qty. IC Obligo (Base)"));
        AddComparisonField(PSPFieldNos, BufferFieldNos, JobPSPLine.FieldNo("Total Price IC Obligo (LCY)"), TempValues.FieldNo("Total Price IC Obligo (LCY)"));
        AddComparisonField(PSPFieldNos, BufferFieldNos, JobPSPLine.FieldNo("Qty. post. Inv. Ledger"), TempValues.FieldNo("Qty. post. Inv. Ledger"));
        AddComparisonField(PSPFieldNos, BufferFieldNos, JobPSPLine.FieldNo("Inv. Qty. post. Inv. Ledger"), TempValues.FieldNo("Inv. Qty. post. Inv. Ledger"));
        AddComparisonField(PSPFieldNos, BufferFieldNos, JobPSPLine.FieldNo("HISCalc. Amount"), TempValues.FieldNo("Calc. Amount"));
        AddComparisonField(PSPFieldNos, BufferFieldNos, JobPSPLine.FieldNo(HISBudgetOverheadLevel1LCY), TempValues.FieldNo(BudgetOverheadLevel1LCY));
        AddComparisonField(PSPFieldNos, BufferFieldNos, JobPSPLine.FieldNo(HISBudgetOverheadLevel2LCY), TempValues.FieldNo(BudgetOverheadLevel2LCY));
        AddComparisonField(PSPFieldNos, BufferFieldNos, JobPSPLine.FieldNo(HISBudgetAdministrOhLCY), TempValues.FieldNo(BudgetAdministrOhLCY));
        AddComparisonField(PSPFieldNos, BufferFieldNos, JobPSPLine.FieldNo(HISBudgetSalesOverheadLCY), TempValues.FieldNo(BudgetSalesOverheadLCY));
        AddComparisonField(PSPFieldNos, BufferFieldNos, JobPSPLine.FieldNo(HISBudgetRiskOverheadLCY), TempValues.FieldNo(BudgetRiskOverheadLCY));
        AddComparisonField(PSPFieldNos, BufferFieldNos, JobPSPLine.FieldNo(HISBudgetInterestOverheadLCY), TempValues.FieldNo(BudgetInterestOverheadLCY));
        AddComparisonField(PSPFieldNos, BufferFieldNos, JobPSPLine.FieldNo(HISBudgetTotalCostWithOhL1LCY), TempValues.FieldNo(BudgetTotalCostWithOhL1LCY));
        AddComparisonField(PSPFieldNos, BufferFieldNos, JobPSPLine.FieldNo(HISBudgetTotalCostWithOhL2LCY), TempValues.FieldNo(BudgetTotalCostWithOhL2LCY));
        AddComparisonField(PSPFieldNos, BufferFieldNos, JobPSPLine.FieldNo(HISUsageOverheadLevel1LCY), TempValues.FieldNo(UsageOverheadLevel1LCY));
        AddComparisonField(PSPFieldNos, BufferFieldNos, JobPSPLine.FieldNo(HISUsageOverheadLevel2LCY), TempValues.FieldNo(UsageOverheadLevel2LCY));
        AddComparisonField(PSPFieldNos, BufferFieldNos, JobPSPLine.FieldNo(HISUsageAdministrationOhLCY), TempValues.FieldNo(UsageAdministrationOhLCY));
        AddComparisonField(PSPFieldNos, BufferFieldNos, JobPSPLine.FieldNo(HISUsageSalesOverheadLCY), TempValues.FieldNo(UsageSalesOverheadLCY));
        AddComparisonField(PSPFieldNos, BufferFieldNos, JobPSPLine.FieldNo(HISUsgRiskOverheadLCY), TempValues.FieldNo(UsageRiskOverheadLCY));
        AddComparisonField(PSPFieldNos, BufferFieldNos, JobPSPLine.FieldNo(HISUsageInterestOverheadLCY), TempValues.FieldNo(UsageInterestOverheadLCY));
        AddComparisonField(PSPFieldNos, BufferFieldNos, JobPSPLine.FieldNo(HISUsageTotalCostWithOhL1LCY), TempValues.FieldNo(UsageTotalCostWithOhL1LCY));
        AddComparisonField(PSPFieldNos, BufferFieldNos, JobPSPLine.FieldNo(HISUsageTotalCostWithOhL2LCY), TempValues.FieldNo(UsageTotalCostWithOhL2LCY));
        AddComparisonField(PSPFieldNos, BufferFieldNos, JobPSPLine.FieldNo(HISCommitmentWithOHLvl1LCY), TempValues.FieldNo(CommitmentWithOHLvl1LCY));
        AddComparisonField(PSPFieldNos, BufferFieldNos, JobPSPLine.FieldNo(HISCommitmentWithOHLvl2LCY), TempValues.FieldNo(CommitmentWithOHLvl2LCY));

        // Values calculated by the pages
        AddComparisonField(PSPFieldNos, BufferFieldNos, -1, 0);
        AddComparisonField(PSPFieldNos, BufferFieldNos, -2, 0);
        AddComparisonField(PSPFieldNos, BufferFieldNos, -3, 0);
        AddComparisonField(PSPFieldNos, BufferFieldNos, -4, 0);
    end;

    local procedure AddComparisonField(var PSPFieldNos: List of [Integer]; var BufferFieldNos: List of [Integer]; PSPFieldNo: Integer; BufferFieldNo: Integer)
    begin
        PSPFieldNos.Add(PSPFieldNo);
        BufferFieldNos.Add(BufferFieldNo);
    end;

    local procedure AddComparisonHeader(var Csv: TextBuilder)
    var
        JobPSPLine: Record KVSPSAJobPSPLine;
        FieldTxt: Label 'Field';
        StandardTxt: Label 'Standard';
        ReducedTxt: Label 'Reduced';
        DifferenceTxt: Label 'Difference';
    begin
        Csv.AppendLine(
            CsvText(JobPSPLine.FieldCaption("Position No.")) + ';' +
            CsvText(JobPSPLine.FieldCaption("Line No.")) + ';' +
            CsvText(JobPSPLine.FieldCaption(Type)) + ';' +
            CsvText(JobPSPLine.FieldCaption("No.")) + ';' +
            CsvText(JobPSPLine.FieldCaption(Description)) + ';' +
            CsvText(JobPSPLine.FieldCaption(Totaling)) + ';' +
            CsvText(FieldTxt) + ';' +
            CsvText(StandardTxt) + ';' +
            CsvText(ReducedTxt) + ';' +
            CsvText(DifferenceTxt));
    end;

    local procedure AddComparisonRow(var Csv: TextBuilder; JobPSPLine: Record KVSPSAJobPSPLine; FieldCaption: Text; StandardValue: Decimal; ReducedValue: Decimal)
    begin
        Csv.AppendLine(
            CsvCode(JobPSPLine."Position No.") + ';' +
            Format(JobPSPLine."Line No.", 0, 9) + ';' +
            CsvText(Format(JobPSPLine.Type)) + ';' +
            CsvCode(JobPSPLine."No.") + ';' +
            CsvText(JobPSPLine.Description) + ';' +
            CsvCode(JobPSPLine.Totaling) + ';' +
            CsvText(FieldCaption) + ';' +
            CsvDecimal(StandardValue) + ';' +
            CsvDecimal(ReducedValue) + ';' +
            CsvDecimal(ReducedValue - StandardValue));
    end;

    local procedure CsvText(Value: Text): Text
    begin
        exit('"' + Value.Replace('"', '""') + '"');
    end;

    /// <summary>
    /// Written as formula, so Excel does not convert values like 4.1 or 1..10 into dates or numbers.
    /// </summary>
    local procedure CsvCode(Value: Text): Text
    begin
        if Value = '' then
            exit('');
        exit('="' + Value.Replace('"', '""').Replace(';', ',') + '"');
    end;

    local procedure CsvDecimal(Value: Decimal): Text
    begin
        // Decimal comma without thousands separator, as German Excel reads it
        exit(Format(Value, 0, '<Sign><Integer><Decimals><Comma,,>'));
    end;
    #endregion

    #region Drill down
    procedure DrillDownStockLiability(JobPSPLine: Record KVSPSAJobPSPLine)
    var
        ValueEntry: Record "Value Entry";
        PageManagement: Codeunit "Page Management";
    begin
        if JobPSPLine.Type <> JobPSPLine.Type::"Work Package" then
            exit;

        ValueEntry.SetCurrentKey("KVSPSAJob No.", "KVSPSAWork Package Code", "KVSPSAPhase Code", "KVSPSATask Code", "KVSPSAStep Code", "KVSPSABudget Line No.");
        ValueEntry.SetRange("KVSPSAJob No.", JobPSPLine."Job No.");
        ValueEntry.SetRange("KVSPSAWork Package Code", JobPSPLine."No.");
        ValueEntry.SetRange("KVSPSAPhase Code", JobPSPLine."Phase Code");
        ValueEntry.SetRange("KVSPSATask Code", JobPSPLine."Task Code");
        ValueEntry.SetRange("KVSPSAStep Code", JobPSPLine."Step Code");
        if JobPSPLine.GetFilter("Date Filter") <> '' then
            ValueEntry.SetFilter("Posting Date", JobPSPLine.GetFilter("Date Filter"));
        PageManagement.PageRunAtField(ValueEntry, ValueEntry."Cost Amount (Actual)", true);
    end;

    procedure DrillDownICObligo(JobPSPLine: Record KVSPSAJobPSPLine)
    var
        JobICObligoLine: Record "KVSPSAJob IC Obligo Line";
    begin
        if JobPSPLine.Type <> JobPSPLine.Type::"Work Package" then
            exit;

        JobICObligoLine.SetRange("Job No.", JobPSPLine."Job No.");
        JobICObligoLine.SetRange(Type, JobICObligoLine.Type::"Work Package");
        JobICObligoLine.SetRange("No.", JobPSPLine."No.");
        JobICObligoLine.SetRange("Phase Code", JobPSPLine."Phase Code");
        JobICObligoLine.SetRange("Task Code", JobPSPLine."Task Code");
        JobICObligoLine.SetRange("Step Code", JobPSPLine."Step Code");
        Page.Run(0, JobICObligoLine);
    end;

    procedure DrillDownPostedInvoiceLedger(JobPSPLine: Record KVSPSAJobPSPLine)
    var
        PostedInvoiceLedgerEntry: Record KVSPSAPostedInvoiceLedgerEntry;
    begin
        if JobPSPLine.Type <> JobPSPLine.Type::"Work Package" then
            exit;

        PostedInvoiceLedgerEntry.SetRange("Job No.", JobPSPLine."Job No.");
        PostedInvoiceLedgerEntry.SetRange("Work Package Code", JobPSPLine."No.");
        PostedInvoiceLedgerEntry.SetRange("Phase Code", JobPSPLine."Phase Code");
        PostedInvoiceLedgerEntry.SetRange("Task Code", JobPSPLine."Task Code");
        PostedInvoiceLedgerEntry.SetRange("Step Code", JobPSPLine."Step Code");
        Page.Run(0, PostedInvoiceLedgerEntry);
    end;

    procedure DrillDownBudgetOverhead(JobPSPLine: Record KVSPSAJobPSPLine)
    var
        JobBudgetEntryAdd: Record HISJobBudgetEntryAdd;
    begin
        JobBudgetEntryAdd.SetRange(JobNo, JobPSPLine."Job No.");
        JobBudgetEntryAdd.SetRange(JobBudgetName, JobPSPLine."Job Budget Name");
        JobBudgetEntryAdd.SetRange(VersionNo, JobPSPLine."Version No.");
        JobBudgetEntryAdd.SetRange(SalesBudget, false);
        case true of
            JobPSPLine.Type = JobPSPLine.Type::"Work Package":
                JobBudgetEntryAdd.SetRange(PSPLineNo, JobPSPLine."Line No.");
            IsSumLine(JobPSPLine):
                JobBudgetEntryAdd.SetFilter(PSPLineNo, JobPSPLine.Totaling);
            else
                exit;
        end;
        Page.Run(0, JobBudgetEntryAdd);
    end;

    procedure DrillDownUsageOverhead(JobPSPLine: Record KVSPSAJobPSPLine)
    var
        JobLedgerEntryAdd: Record HISJobLedgerEntryAdd;
    begin
        if JobPSPLine.Type <> JobPSPLine.Type::"Work Package" then
            exit;

        JobLedgerEntryAdd.SetRange(JobNo, JobPSPLine."Job No.");
        JobLedgerEntryAdd.SetRange(EntryType, JobLedgerEntryAdd.EntryType::Usage);
        JobLedgerEntryAdd.SetRange(WorkPackageCode, JobPSPLine."No.");
        JobLedgerEntryAdd.SetRange(PhaseCode, JobPSPLine."Phase Code");
        JobLedgerEntryAdd.SetRange(TaskCode, JobPSPLine."Task Code");
        JobLedgerEntryAdd.SetRange(StepCode, JobPSPLine."Step Code");
        JobLedgerEntryAdd.SetRange(ADVDepositCode, '');
        if JobPSPLine.GetFilter("Date Filter") <> '' then
            JobLedgerEntryAdd.SetFilter(PostingDate, JobPSPLine.GetFilter("Date Filter"));
        Page.Run(0, JobLedgerEntryAdd);
    end;

    procedure DrillDownCommitmentWithOverhead(JobPSPLine: Record KVSPSAJobPSPLine)
    var
        PurchaseLine: Record "Purchase Line";
    begin
        if JobPSPLine.Type <> JobPSPLine.Type::"Work Package" then
            exit;

        PurchaseLine.SetRange("Document Type", PurchaseLine."Document Type"::Order);
        PurchaseLine.SetRange("Job No.", JobPSPLine."Job No.");
        PurchaseLine.SetRange("KVSPSAWork Package Code", JobPSPLine."No.");
        PurchaseLine.SetRange("KVSPSAPhase Code", JobPSPLine."Phase Code");
        PurchaseLine.SetRange("KVSPSATask Code", JobPSPLine."Task Code");
        PurchaseLine.SetRange("KVSPSAStep Code", JobPSPLine."Step Code");
        Page.Run(0, PurchaseLine);
    end;

    procedure DrillDownCalcAmount(JobPSPLine: Record KVSPSAJobPSPLine)
    var
        JobBudgetLine: Record "KVSPSA Job Budget Line";
    begin
        JobBudgetLine.SetRange("Job No.", JobPSPLine."Job No.");
        JobBudgetLine.SetRange("Job Budget Name", JobPSPLine."Job Budget Name");
        JobBudgetLine.SetRange("Version No.", JobPSPLine."Version No.");
        case true of
            JobPSPLine.Type = JobPSPLine.Type::"Work Package":
                JobBudgetLine.SetRange("PSP Line No.", JobPSPLine."Line No.");
            IsSumLine(JobPSPLine):
                JobBudgetLine.SetFilter("PSP Line No.", JobPSPLine.Totaling);
            else
                exit;
        end;
        Page.Run(0, JobBudgetLine);
    end;
    #endregion

    #region Loading
    local procedure NeedsLoad(JobPSPLine: Record KVSPSAJobPSPLine): Boolean
    begin
        exit(
            (not GlobalIsLoaded) or
            (JobPSPLine."Job No." <> GlobalJobNo) or
            (JobPSPLine."Job Budget Name" <> GlobalJobBudgetName) or
            (JobPSPLine."Version No." <> GlobalVersionNo) or
            (JobPSPLine.GetFilter("Date Filter") <> GlobalDateFilter));
    end;

    local procedure Load(JobNo: Code[20]; JobBudgetName: Code[10]; VersionNo: Code[20]; DateFilter: Text)
    var
        JobPSPLine: Record KVSPSAJobPSPLine;
        Window: Dialog;
    begin
        if GuiAllowed() then
            Window.Open(LoadingMsg);

        GlobalJobNo := JobNo;
        GlobalJobBudgetName := JobBudgetName;
        GlobalVersionNo := VersionNo;
        GlobalDateFilter := DateFilter;

        TempBuffer.Reset();
        TempBuffer.DeleteAll();
        Clear(LinesByKey);

        JobPSPLine.SetRange("Job No.", JobNo);
        JobPSPLine.SetRange("Job Budget Name", JobBudgetName);
        JobPSPLine.SetRange("Version No.", VersionNo);
        if JobPSPLine.FindSet() then
            repeat
                InsertBufferLine(JobPSPLine);
            until JobPSPLine.Next() = 0;

        ApplyAllQueries('', '');
        CalcAllWorkPackageValues();
        CalcSumLines();
        GlobalIsLoaded := true;

        if GuiAllowed() then
            Window.Close();
    end;

    local procedure IsLineChanged(JobPSPLine: Record KVSPSAJobPSPLine): Boolean
    begin
        if TempBuffer."Is Work Package" <> (JobPSPLine.Type = JobPSPLine.Type::"Work Package") then
            exit(true);
        if TempBuffer."Is Sum Line" <> IsSumLine(JobPSPLine) then
            exit(true);
        if TempBuffer."Is Sum Line" then
            exit(TempBuffer.Totaling <> JobPSPLine.Totaling);
        exit(TempBuffer."Last Modified At" <> JobPSPLine.SystemModifiedAt);
    end;

    local procedure RefreshLine(JobPSPLine: Record KVSPSAJobPSPLine)
    var
        StoredJobPSPLine: Record KVSPSAJobPSPLine;
        LineNos: List of [Integer];
        LineNo: Integer;
        ActivityKey: Text;
    begin
        // Read the stored values from the database, the record of the page may hold values of ApplyToPSPLine
        if not StoredJobPSPLine.Get(JobPSPLine."Job No.", JobPSPLine."Job Budget Name", JobPSPLine."Version No.", JobPSPLine."Line No.") then
            StoredJobPSPLine := JobPSPLine;

        RemoveFromKey(StoredJobPSPLine."Line No.");
        if TempBuffer.Get(StoredJobPSPLine."Line No.") then
            TempBuffer.Delete();
        InsertBufferLine(StoredJobPSPLine);

        if StoredJobPSPLine.Type = StoredJobPSPLine.Type::"Work Package" then begin
            // All lines with the same activity get the same values, as with the FlowFields
            ActivityKey := GetActivityKey(StoredJobPSPLine);
            LineNos := LinesByKey.Get(ActivityKey);
            foreach LineNo in LineNos do
                if LineNo <> StoredJobPSPLine."Line No." then begin
                    TempBuffer.Get(LineNo);
                    ClearCalculatedValues(TempBuffer);
                    TempBuffer.Modify();
                end;
            ApplyAllQueries(ActivityKey, GetLineNoFilter(LineNos));
            foreach LineNo in LineNos do begin
                TempBuffer.Get(LineNo);
                CalcWorkPackageValues(TempBuffer);
                TempBuffer.Modify();
            end;
        end;

        CalcSumLines();
    end;

    local procedure InsertBufferLine(JobPSPLine: Record KVSPSAJobPSPLine)
    var
        LineNos: List of [Integer];
    begin
        TempBuffer.Init();
        TempBuffer."Line No." := JobPSPLine."Line No.";
        TempBuffer."Is Work Package" := JobPSPLine.Type = JobPSPLine.Type::"Work Package";
        TempBuffer."Is Sum Line" := IsSumLine(JobPSPLine);
        TempBuffer.Totaling := JobPSPLine.Totaling;
        TempBuffer."Last Modified At" := JobPSPLine.SystemModifiedAt;
        TempBuffer."Job Progress %" := JobPSPLine."Job Progress %";

        if TempBuffer."Is Work Package" then begin
            TempBuffer."Activity Key" := CopyStr(GetActivityKey(JobPSPLine), 1, MaxStrLen(TempBuffer."Activity Key"));
            TempBuffer.Quantity := JobPSPLine.Quantity;
            TempBuffer."Total Cost (LCY)" := JobPSPLine."Total Cost (LCY)";
            TempBuffer."Invoicing Quantity" := JobPSPLine."Invoicing Quantity";
            TempBuffer."Line Discount Amount (LCY)" := JobPSPLine."Line Discount Amount (LCY)";
            TempBuffer."Total Price (LCY)" := JobPSPLine."Total Price (LCY)";
            TempBuffer."Total Price (ICY)" := JobPSPLine."Total Price (ICY)";
            TempBuffer."Line Discount Amount (ICY)" := JobPSPLine."Line Discount Amount (ICY)";
            TempBuffer."Total Cost (Act. + Pl.)" := JobPSPLine."Total Cost (Act. + Pl.)";
            TempBuffer."Outstanding Sales Total Price" := JobPSPLine."Outstanding Sales Total Price";

            TempBuffer.PSPOverheadLevel1LCY := JobPSPLine.HISPSPOverheadLevel1LCY;
            TempBuffer.PSPOverheadLevel2LCY := JobPSPLine.HISPSPOverheadLevel2LCY;
            TempBuffer.PSPAdministrationOhLCY := JobPSPLine.HISPSPAdministrationOhLCY;
            TempBuffer.PSPSalesOverheadLCY := JobPSPLine.HISPSPSalesOverheadLCY;
            TempBuffer.PSPRiskOverheadLCY := JobPSPLine.HISPSPRiskOverheadLCY;
            TempBuffer.PSPInterestOverheadLCY := JobPSPLine.HISPSPInterestOverheadLCY;
            TempBuffer.PSPTotalCostWithOhL1LCY := JobPSPLine.HISPSPTotalCostWithOhL1LCY;
            TempBuffer.PSPTotalCostWithOhL2LCY := JobPSPLine.HISPSPTotalCostWithOhL2LCY;
            TempBuffer.FCOverheadLevel1LCY := JobPSPLine.HISFCOverheadLevel1LCY;
            TempBuffer.FCOverheadLevel2LCY := JobPSPLine.HISFCOverheadLevel2LCY;
            TempBuffer.FCAdministrationOhLCY := JobPSPLine.HISFCAdministrationOhLCY;
            TempBuffer.FCSalesOverheadLCY := JobPSPLine.HISFCSalesOverheadLCY;
            TempBuffer.FCRiskOverheadLCY := JobPSPLine.HISFCRiskOverheadLCY;
            TempBuffer.FCInterestOverheadLCY := JobPSPLine.HISFCInterestOverheadLCY;
            TempBuffer.FCTotalCostWithOhL1LCY := JobPSPLine.HISFCTotalCostWithOhL1LCY;
            TempBuffer.FCTotalCostWithOhL2LCY := JobPSPLine.HISFCTotalCostWithOhL2LCY;
            TempBuffer.QuantityFC := JobPSPLine.HISQuantityFC;
            TempBuffer.TotalCostLCYFC := JobPSPLine.HISTotalCostLCYFC;
            TempBuffer.TotalPriceLCYFC := JobPSPLine.HISTotalPriceLCYFC;

            if not LinesByKey.Get(TempBuffer."Activity Key", LineNos) then begin
                LinesByKey.Add(TempBuffer."Activity Key", LineNos);
                LineNos := LinesByKey.Get(TempBuffer."Activity Key");
            end;
            LineNos.Add(JobPSPLine."Line No.");
        end;
        TempBuffer.Insert();
    end;

    local procedure RemoveFromKey(LineNo: Integer)
    var
        LineNos: List of [Integer];
    begin
        if not TempBuffer.Get(LineNo) then
            exit;
        if TempBuffer."Activity Key" = '' then
            exit;
        if LinesByKey.Get(TempBuffer."Activity Key", LineNos) then
            LineNos.Remove(LineNo);
    end;

    local procedure GetActivityKey(JobPSPLine: Record KVSPSAJobPSPLine): Text
    begin
        exit(GetActivityKey(JobPSPLine."No.", JobPSPLine."Phase Code", JobPSPLine."Task Code", JobPSPLine."Step Code"));
    end;

    local procedure GetActivityKey(WorkPackageCode: Code[20]; PhaseCode: Code[20]; TaskCode: Code[20]; StepCode: Code[20]): Text
    var
        KeyTxt: Label '%1~%2~%3~%4', Locked = true;
    begin
        exit(StrSubstNo(KeyTxt, WorkPackageCode, PhaseCode, TaskCode, StepCode));
    end;

    local procedure GetLineNoFilter(LineNos: List of [Integer]) LineNoFilter: Text
    var
        LineNo: Integer;
    begin
        foreach LineNo in LineNos do
            if LineNoFilter = '' then
                LineNoFilter := Format(LineNo)
            else
                LineNoFilter += '|' + Format(LineNo);
    end;

    /// <summary>
    /// Runs all queries and adds the results to the buffer lines. With an activity key only the values of that activity are read.
    /// </summary>
    local procedure ApplyAllQueries(ActivityKey: Text; LineNoFilter: Text)
    begin
        if (ActivityKey <> '') and (LineNoFilter = '') then
            exit;

        ApplyJobLedgerEntries(ActivityKey);
        ApplyBudgetEntries(LineNoFilter);
        ApplySalesLines(ActivityKey);
        ApplyPurchaseLines(ActivityKey);
        ApplyTimeLedgerEntries(ActivityKey);
        ApplyStockLiability(ActivityKey);
        ApplyICObligo(ActivityKey);
        ApplyPostedInvoiceLedger(ActivityKey);
        ApplyBudgetEntryAdditions(LineNoFilter);
        ApplyJobLedgerEntryAdditions(ActivityKey);
        ApplyBudgetLineCalculation(LineNoFilter);
    end;

    local procedure ApplyJobLedgerEntries(ActivityKey: Text)
    var
        RedPSPJobLedger: Query HISRedPSPJobLedger;
        LineNos: List of [Integer];
        LineNo: Integer;
    begin
        RedPSPJobLedger.SetRange(Job_No, GlobalJobNo);
        if GlobalDateFilter <> '' then
            RedPSPJobLedger.SetFilter(Posting_Date, GlobalDateFilter);
        if ActivityKey <> '' then
            SetActivityFilter(ActivityKey, RedPSPJobLedger);
        RedPSPJobLedger.Open();
        while RedPSPJobLedger.Read() do
            if LinesByKey.Get(GetActivityKey(RedPSPJobLedger.Work_Package_Code, RedPSPJobLedger.Phase_Code, RedPSPJobLedger.Task_Code, RedPSPJobLedger.Step_Code), LineNos) then
                foreach LineNo in LineNos do begin
                    TempBuffer.Get(LineNo);
                    case RedPSPJobLedger.Entry_Type of
                        "Job Journal Line Entry Type"::Usage:
                            begin
                                if not RedPSPJobLedger.From_Job_Adjustment then begin
                                    TempBuffer."Usage Quantity (Base)" += RedPSPJobLedger.Quantity_Base;
                                    TempBuffer."Usage Invoicing Qty." += RedPSPJobLedger.Invoicing_Quantity;
                                end;
                                TempBuffer."Usage Total Cost (LCY)" += RedPSPJobLedger.Total_Cost_LCY;
                                TempBuffer."Usage Total Price (LCY)" += RedPSPJobLedger.Total_Price_LCY;
                            end;
                        "Job Journal Line Entry Type"::Sale:
                            begin
                                TempBuffer."Sale Quantity (Base)" += RedPSPJobLedger.Quantity_Base;
                                TempBuffer."Sale - Total Cost (LCY)" += RedPSPJobLedger.Total_Cost_LCY;
                                TempBuffer."Sale - Total Price (LCY)" += RedPSPJobLedger.Total_Price_LCY;
                                TempBuffer."Sale - Line Amount (LCY)" += RedPSPJobLedger.Line_Amount_LCY;
                                TempBuffer."Sale - Discount Amount (LCY)" += RedPSPJobLedger.Line_Discount_Amount_LCY;
                            end;
                    end;
                    TempBuffer.Modify();
                end;
        RedPSPJobLedger.Close();
    end;

    local procedure ApplyBudgetEntries(LineNoFilter: Text)
    var
        RedPSPBudgetEntry: Query HISRedPSPBudgetEntry;
    begin
        RedPSPBudgetEntry.SetRange(Job_No, GlobalJobNo);
        RedPSPBudgetEntry.SetRange(Job_Budget_Name, GlobalJobBudgetName);
        RedPSPBudgetEntry.SetRange(Version_No, GlobalVersionNo);
        if GlobalDateFilter <> '' then
            RedPSPBudgetEntry.SetFilter(Date_Filter, GlobalDateFilter);
        if LineNoFilter <> '' then
            RedPSPBudgetEntry.SetFilter(PSP_Line_No, LineNoFilter);
        RedPSPBudgetEntry.Open();
        while RedPSPBudgetEntry.Read() do
            if TempBuffer.Get(RedPSPBudgetEntry.PSP_Line_No) then
                if TempBuffer."Is Work Package" then begin
                    if RedPSPBudgetEntry.Sales_Budget then
                        TempBuffer."Total Price (Budget LCY)" += RedPSPBudgetEntry.Total_Price_LCY
                    else begin
                        TempBuffer."Total Cost (Budget LCY)" += RedPSPBudgetEntry.Total_Cost_LCY;
                        TempBuffer."Qty. (Job Budget)" += RedPSPBudgetEntry.Quantity_Base;
                    end;
                    TempBuffer.Modify();
                end;
        RedPSPBudgetEntry.Close();
    end;

    local procedure ApplySalesLines(ActivityKey: Text)
    var
        RedPSPSalesLine: Query HISRedPSPSalesLine;
        LineNos: List of [Integer];
        LineNo: Integer;
    begin
        RedPSPSalesLine.SetRange(Job_No, GlobalJobNo);
        if ActivityKey <> '' then
            SetActivityFilter(ActivityKey, RedPSPSalesLine);
        RedPSPSalesLine.Open();
        while RedPSPSalesLine.Read() do
            if LinesByKey.Get(GetActivityKey(RedPSPSalesLine.Work_Package_Code, RedPSPSalesLine.Phase_Code, RedPSPSalesLine.Task_Code, RedPSPSalesLine.Step_Code), LineNos) then
                foreach LineNo in LineNos do begin
                    TempBuffer.Get(LineNo);
                    case RedPSPSalesLine.Document_Type of
                        "Sales Document Type"::Quote:
                            TempBuffer."Sales Quote Amount" += RedPSPSalesLine.Line_Amount;
                        "Sales Document Type"::Order:
                            begin
                                TempBuffer."Sales Order Amount" += RedPSPSalesLine.Line_Amount;
                                TempBuffer."Sales Order Outstd. Amount" += RedPSPSalesLine.Order_Backlog;
                            end;
                        "Sales Document Type"::Invoice:
                            TempBuffer."Sales Invoice Amount" += RedPSPSalesLine.Line_Amount;
                    end;
                    TempBuffer.Modify();
                end;
        RedPSPSalesLine.Close();
    end;

    local procedure ApplyPurchaseLines(ActivityKey: Text)
    var
        RedPSPPurchLine: Query HISRedPSPPurchLine;
        LineNos: List of [Integer];
        LineNo: Integer;
    begin
        RedPSPPurchLine.SetRange(Job_No, GlobalJobNo);
        if ActivityKey <> '' then
            SetActivityFilter(ActivityKey, RedPSPPurchLine);
        RedPSPPurchLine.Open();
        while RedPSPPurchLine.Read() do
            if LinesByKey.Get(GetActivityKey(RedPSPPurchLine.Work_Package_Code, RedPSPPurchLine.Phase_Code, RedPSPPurchLine.Task_Code, RedPSPPurchLine.Step_Code), LineNos) then
                foreach LineNo in LineNos do begin
                    TempBuffer.Get(LineNo);
                    // Same rule as CalculatePurchaseLiabilityLCY: orders and invoices with active WBS commitment,
                    // for G/L accounts also the received but not invoiced amount
                    if RedPSPPurchLine.WBS_Commitment_Active then begin
                        TempBuffer."Commitment (LCY)" += RedPSPPurchLine.Outstanding_Amt_Ex_VAT_LCY;
                        if RedPSPPurchLine.Type = "Purchase Line Type"::"G/L Account" then
                            TempBuffer."Commitment (LCY)" += RedPSPPurchLine.A_Rcd_Not_Inv_Ex_VAT_LCY;
                    end;
                    // Same filter as the FlowFields HISCommitmentWithOHLvl1LCY/HISCommitmentWithOHLvl2LCY: orders only
                    if RedPSPPurchLine.Document_Type = "Purchase Document Type"::Order then begin
                        TempBuffer.CommitmentWithOHLvl1LCY += RedPSPPurchLine.Outst_Amt_With_OH_Lvl1_LCY;
                        TempBuffer.CommitmentWithOHLvl2LCY += RedPSPPurchLine.Outst_Amt_With_OH_Lvl2_LCY;
                    end;
                    TempBuffer.Modify();
                end;
        RedPSPPurchLine.Close();
    end;

    local procedure ApplyTimeLedgerEntries(ActivityKey: Text)
    var
        RedPSPTimeLedger: Query HISRedPSPTimeLedger;
        LineNos: List of [Integer];
        LineNo: Integer;
    begin
        RedPSPTimeLedger.SetRange(Job_No, GlobalJobNo);
        if GlobalDateFilter <> '' then
            RedPSPTimeLedger.SetFilter(Posting_Date, GlobalDateFilter);
        if ActivityKey <> '' then
            SetActivityFilter(ActivityKey, RedPSPTimeLedger);
        RedPSPTimeLedger.Open();
        while RedPSPTimeLedger.Read() do
            if LinesByKey.Get(GetActivityKey(RedPSPTimeLedger.Work_Package_Code, RedPSPTimeLedger.Phase_Code, RedPSPTimeLedger.Task_Code, RedPSPTimeLedger.Step_Code), LineNos) then
                foreach LineNo in LineNos do begin
                    TempBuffer.Get(LineNo);
                    TempBuffer."Time Commitment" += RedPSPTimeLedger.Quantity_Base;
                    TempBuffer."Time Cost Commitment (LCY)" += RedPSPTimeLedger.Total_Cost_LCY;
                    TempBuffer.Modify();
                end;
        RedPSPTimeLedger.Close();
    end;

    local procedure ApplyStockLiability(ActivityKey: Text)
    var
        RedPSPStockLiability: Query HISRedPSPStockLiability;
        RedPSPStockLiabilityUsage: Query HISRedPSPStockLiabilityUsage;
    begin
        RedPSPStockLiability.SetRange(Job_No, GlobalJobNo);
        if GlobalDateFilter <> '' then
            RedPSPStockLiability.SetFilter(Posting_Date, GlobalDateFilter);
        if ActivityKey <> '' then
            SetActivityFilter(ActivityKey, RedPSPStockLiability);
        RedPSPStockLiability.Open();
        while RedPSPStockLiability.Read() do
            AddStockLiability(
                GetActivityKey(RedPSPStockLiability.Work_Package_Code, RedPSPStockLiability.Phase_Code, RedPSPStockLiability.Task_Code, RedPSPStockLiability.Step_Code),
                RedPSPStockLiability.Cost_Amount_Current);
        RedPSPStockLiability.Close();

        RedPSPStockLiabilityUsage.SetRange(Job_No, GlobalJobNo);
        if GlobalDateFilter <> '' then
            RedPSPStockLiabilityUsage.SetFilter(Posting_Date, GlobalDateFilter);
        if ActivityKey <> '' then
            SetActivityFilter(ActivityKey, RedPSPStockLiabilityUsage);
        RedPSPStockLiabilityUsage.Open();
        while RedPSPStockLiabilityUsage.Read() do
            AddStockLiability(
                GetActivityKey(RedPSPStockLiabilityUsage.Work_Package_Code, RedPSPStockLiabilityUsage.Phase_Code, RedPSPStockLiabilityUsage.Task_Code, RedPSPStockLiabilityUsage.Step_Code),
                RedPSPStockLiabilityUsage.Cost_Amount_Current);
        RedPSPStockLiabilityUsage.Close();
    end;

    local procedure AddStockLiability(ActivityKey: Text; Amount: Decimal)
    var
        LineNos: List of [Integer];
        LineNo: Integer;
    begin
        if not LinesByKey.Get(ActivityKey, LineNos) then
            exit;
        foreach LineNo in LineNos do begin
            TempBuffer.Get(LineNo);
            TempBuffer."Stock Liability (LCY)" += Amount;
            TempBuffer.Modify();
        end;
    end;

    local procedure ApplyICObligo(ActivityKey: Text)
    var
        RedPSPICObligo: Query HISRedPSPICObligo;
        LineNos: List of [Integer];
        LineNo: Integer;
    begin
        RedPSPICObligo.SetRange(Job_No, GlobalJobNo);
        if ActivityKey <> '' then
            SetActivityFilter(ActivityKey, RedPSPICObligo);
        RedPSPICObligo.Open();
        while RedPSPICObligo.Read() do
            if LinesByKey.Get(GetActivityKey(RedPSPICObligo.Work_Package_Code, RedPSPICObligo.Phase_Code, RedPSPICObligo.Task_Code, RedPSPICObligo.Step_Code), LineNos) then
                foreach LineNo in LineNos do begin
                    TempBuffer.Get(LineNo);
                    TempBuffer."Qty. IC Obligo (Base)" += RedPSPICObligo.Quantity_Base;
                    TempBuffer."Total Price IC Obligo (LCY)" += RedPSPICObligo.Total_Price_LCY;
                    TempBuffer.Modify();
                end;
        RedPSPICObligo.Close();
    end;

    local procedure ApplyPostedInvoiceLedger(ActivityKey: Text)
    var
        RedPSPPostedInvLedger: Query HISRedPSPPostedInvLedger;
        LineNos: List of [Integer];
        LineNo: Integer;
    begin
        RedPSPPostedInvLedger.SetRange(Job_No, GlobalJobNo);
        if ActivityKey <> '' then
            SetActivityFilter(ActivityKey, RedPSPPostedInvLedger);
        RedPSPPostedInvLedger.Open();
        while RedPSPPostedInvLedger.Read() do
            if LinesByKey.Get(GetActivityKey(RedPSPPostedInvLedger.Work_Package_Code, RedPSPPostedInvLedger.Phase_Code, RedPSPPostedInvLedger.Task_Code, RedPSPPostedInvLedger.Step_Code), LineNos) then
                foreach LineNo in LineNos do begin
                    TempBuffer.Get(LineNo);
                    TempBuffer."Qty. post. Inv. Ledger" += RedPSPPostedInvLedger.Quantity;
                    TempBuffer."Inv. Qty. post. Inv. Ledger" += RedPSPPostedInvLedger.Invoicing_Quantity;
                    TempBuffer.Modify();
                end;
        RedPSPPostedInvLedger.Close();
    end;

    local procedure ApplyBudgetEntryAdditions(LineNoFilter: Text)
    var
        RedPSPBudgetEntryAdd: Query HISRedPSPBudgetEntryAdd;
    begin
        RedPSPBudgetEntryAdd.SetRange(Job_No, GlobalJobNo);
        RedPSPBudgetEntryAdd.SetRange(Job_Budget_Name, GlobalJobBudgetName);
        RedPSPBudgetEntryAdd.SetRange(Version_No, GlobalVersionNo);
        if LineNoFilter <> '' then
            RedPSPBudgetEntryAdd.SetFilter(PSP_Line_No, LineNoFilter);
        RedPSPBudgetEntryAdd.Open();
        while RedPSPBudgetEntryAdd.Read() do
            if TempBuffer.Get(RedPSPBudgetEntryAdd.PSP_Line_No) then
                if TempBuffer."Is Work Package" then begin
                    TempBuffer.BudgetOverheadLevel1LCY += RedPSPBudgetEntryAdd.Overhead_Level_1_LCY;
                    TempBuffer.BudgetOverheadLevel2LCY += RedPSPBudgetEntryAdd.Overhead_Level_2_LCY;
                    TempBuffer.BudgetAdministrOhLCY += RedPSPBudgetEntryAdd.Administration_Overhead_LCY;
                    TempBuffer.BudgetSalesOverheadLCY += RedPSPBudgetEntryAdd.Sales_Overhead_LCY;
                    TempBuffer.BudgetRiskOverheadLCY += RedPSPBudgetEntryAdd.Risk_Overhead_LCY;
                    TempBuffer.BudgetInterestOverheadLCY += RedPSPBudgetEntryAdd.Interest_Overhead_LCY;
                    TempBuffer.BudgetTotalCostWithOhL1LCY += RedPSPBudgetEntryAdd.Total_Cost_With_Oh_L1_LCY;
                    TempBuffer.BudgetTotalCostWithOhL2LCY += RedPSPBudgetEntryAdd.Total_Cost_With_Oh_L2_LCY;
                    TempBuffer.Modify();
                end;
        RedPSPBudgetEntryAdd.Close();
    end;

    local procedure ApplyJobLedgerEntryAdditions(ActivityKey: Text)
    var
        RedPSPJobLedgerEntryAdd: Query HISRedPSPJobLedgerEntryAdd;
        LineNos: List of [Integer];
        LineNo: Integer;
    begin
        RedPSPJobLedgerEntryAdd.SetRange(Job_No, GlobalJobNo);
        if GlobalDateFilter <> '' then
            RedPSPJobLedgerEntryAdd.SetFilter(Posting_Date, GlobalDateFilter);
        if ActivityKey <> '' then
            SetActivityFilter(ActivityKey, RedPSPJobLedgerEntryAdd);
        RedPSPJobLedgerEntryAdd.Open();
        while RedPSPJobLedgerEntryAdd.Read() do
            if LinesByKey.Get(GetActivityKey(RedPSPJobLedgerEntryAdd.Work_Package_Code, RedPSPJobLedgerEntryAdd.Phase_Code, RedPSPJobLedgerEntryAdd.Task_Code, RedPSPJobLedgerEntryAdd.Step_Code), LineNos) then
                foreach LineNo in LineNos do begin
                    TempBuffer.Get(LineNo);
                    TempBuffer.UsageOverheadLevel1LCY += RedPSPJobLedgerEntryAdd.Overhead_Level_1_LCY;
                    TempBuffer.UsageOverheadLevel2LCY += RedPSPJobLedgerEntryAdd.Overhead_Level_2_LCY;
                    TempBuffer.UsageAdministrationOhLCY += RedPSPJobLedgerEntryAdd.Administration_Overhead_LCY;
                    TempBuffer.UsageSalesOverheadLCY += RedPSPJobLedgerEntryAdd.Sales_Overhead_LCY;
                    TempBuffer.UsageRiskOverheadLCY += RedPSPJobLedgerEntryAdd.Risk_Overhead_LCY;
                    TempBuffer.UsageInterestOverheadLCY += RedPSPJobLedgerEntryAdd.Interest_Overhead_LCY;
                    TempBuffer.UsageTotalCostWithOhL1LCY += RedPSPJobLedgerEntryAdd.Total_Cost_With_Oh_L1_LCY;
                    TempBuffer.UsageTotalCostWithOhL2LCY += RedPSPJobLedgerEntryAdd.Total_Cost_With_Oh_L2_LCY;
                    TempBuffer.Modify();
                end;
        RedPSPJobLedgerEntryAdd.Close();
    end;

    local procedure ApplyBudgetLineCalculation(LineNoFilter: Text)
    var
        RedPSPBudgetLineCalc: Query HISRedPSPBudgetLineCalc;
    begin
        RedPSPBudgetLineCalc.SetRange(Job_No, GlobalJobNo);
        RedPSPBudgetLineCalc.SetRange(Job_Budget_Name, GlobalJobBudgetName);
        RedPSPBudgetLineCalc.SetRange(Version_No, GlobalVersionNo);
        if LineNoFilter <> '' then
            RedPSPBudgetLineCalc.SetFilter(PSP_Line_No, LineNoFilter);
        RedPSPBudgetLineCalc.Open();
        while RedPSPBudgetLineCalc.Read() do
            if TempBuffer.Get(RedPSPBudgetLineCalc.PSP_Line_No) then
                if TempBuffer."Is Work Package" then begin
                    TempBuffer."Calc. Amount" += RedPSPBudgetLineCalc.Calc_Cost_Amount;
                    TempBuffer.Modify();
                end;
        RedPSPBudgetLineCalc.Close();
    end;
    #endregion

    #region Activity filters on queries
    local procedure SplitActivityKey(ActivityKey: Text; var WorkPackageCode: Code[20]; var PhaseCode: Code[20]; var TaskCode: Code[20]; var StepCode: Code[20])
    var
        Parts: List of [Text];
    begin
        Parts := ActivityKey.Split('~');
        WorkPackageCode := CopyStr(Parts.Get(1), 1, MaxStrLen(WorkPackageCode));
        PhaseCode := CopyStr(Parts.Get(2), 1, MaxStrLen(PhaseCode));
        TaskCode := CopyStr(Parts.Get(3), 1, MaxStrLen(TaskCode));
        StepCode := CopyStr(Parts.Get(4), 1, MaxStrLen(StepCode));
    end;

    local procedure SetActivityFilter(ActivityKey: Text; var RedPSPJobLedger: Query HISRedPSPJobLedger)
    var
        WorkPackageCode, PhaseCode, TaskCode, StepCode : Code[20];
    begin
        SplitActivityKey(ActivityKey, WorkPackageCode, PhaseCode, TaskCode, StepCode);
        RedPSPJobLedger.SetRange(Work_Package_Code, WorkPackageCode);
        RedPSPJobLedger.SetRange(Phase_Code, PhaseCode);
        RedPSPJobLedger.SetRange(Task_Code, TaskCode);
        RedPSPJobLedger.SetRange(Step_Code, StepCode);
    end;

    local procedure SetActivityFilter(ActivityKey: Text; var RedPSPSalesLine: Query HISRedPSPSalesLine)
    var
        WorkPackageCode, PhaseCode, TaskCode, StepCode : Code[20];
    begin
        SplitActivityKey(ActivityKey, WorkPackageCode, PhaseCode, TaskCode, StepCode);
        RedPSPSalesLine.SetRange(Work_Package_Code, WorkPackageCode);
        RedPSPSalesLine.SetRange(Phase_Code, PhaseCode);
        RedPSPSalesLine.SetRange(Task_Code, TaskCode);
        RedPSPSalesLine.SetRange(Step_Code, StepCode);
    end;

    local procedure SetActivityFilter(ActivityKey: Text; var RedPSPPurchLine: Query HISRedPSPPurchLine)
    var
        WorkPackageCode, PhaseCode, TaskCode, StepCode : Code[20];
    begin
        SplitActivityKey(ActivityKey, WorkPackageCode, PhaseCode, TaskCode, StepCode);
        RedPSPPurchLine.SetRange(Work_Package_Code, WorkPackageCode);
        RedPSPPurchLine.SetRange(Phase_Code, PhaseCode);
        RedPSPPurchLine.SetRange(Task_Code, TaskCode);
        RedPSPPurchLine.SetRange(Step_Code, StepCode);
    end;

    local procedure SetActivityFilter(ActivityKey: Text; var RedPSPTimeLedger: Query HISRedPSPTimeLedger)
    var
        WorkPackageCode, PhaseCode, TaskCode, StepCode : Code[20];
    begin
        SplitActivityKey(ActivityKey, WorkPackageCode, PhaseCode, TaskCode, StepCode);
        RedPSPTimeLedger.SetRange(Work_Package_Code, WorkPackageCode);
        RedPSPTimeLedger.SetRange(Phase_Code, PhaseCode);
        RedPSPTimeLedger.SetRange(Task_Code, TaskCode);
        RedPSPTimeLedger.SetRange(Step_Code, StepCode);
    end;

    local procedure SetActivityFilter(ActivityKey: Text; var RedPSPStockLiability: Query HISRedPSPStockLiability)
    var
        WorkPackageCode, PhaseCode, TaskCode, StepCode : Code[20];
    begin
        SplitActivityKey(ActivityKey, WorkPackageCode, PhaseCode, TaskCode, StepCode);
        RedPSPStockLiability.SetRange(Work_Package_Code, WorkPackageCode);
        RedPSPStockLiability.SetRange(Phase_Code, PhaseCode);
        RedPSPStockLiability.SetRange(Task_Code, TaskCode);
        RedPSPStockLiability.SetRange(Step_Code, StepCode);
    end;

    local procedure SetActivityFilter(ActivityKey: Text; var RedPSPStockLiabilityUsage: Query HISRedPSPStockLiabilityUsage)
    var
        WorkPackageCode, PhaseCode, TaskCode, StepCode : Code[20];
    begin
        SplitActivityKey(ActivityKey, WorkPackageCode, PhaseCode, TaskCode, StepCode);
        RedPSPStockLiabilityUsage.SetRange(Work_Package_Code, WorkPackageCode);
        RedPSPStockLiabilityUsage.SetRange(Phase_Code, PhaseCode);
        RedPSPStockLiabilityUsage.SetRange(Task_Code, TaskCode);
        RedPSPStockLiabilityUsage.SetRange(Step_Code, StepCode);
    end;

    local procedure SetActivityFilter(ActivityKey: Text; var RedPSPICObligo: Query HISRedPSPICObligo)
    var
        WorkPackageCode, PhaseCode, TaskCode, StepCode : Code[20];
    begin
        SplitActivityKey(ActivityKey, WorkPackageCode, PhaseCode, TaskCode, StepCode);
        RedPSPICObligo.SetRange(Work_Package_Code, WorkPackageCode);
        RedPSPICObligo.SetRange(Phase_Code, PhaseCode);
        RedPSPICObligo.SetRange(Task_Code, TaskCode);
        RedPSPICObligo.SetRange(Step_Code, StepCode);
    end;

    local procedure SetActivityFilter(ActivityKey: Text; var RedPSPPostedInvLedger: Query HISRedPSPPostedInvLedger)
    var
        WorkPackageCode, PhaseCode, TaskCode, StepCode : Code[20];
    begin
        SplitActivityKey(ActivityKey, WorkPackageCode, PhaseCode, TaskCode, StepCode);
        RedPSPPostedInvLedger.SetRange(Work_Package_Code, WorkPackageCode);
        RedPSPPostedInvLedger.SetRange(Phase_Code, PhaseCode);
        RedPSPPostedInvLedger.SetRange(Task_Code, TaskCode);
        RedPSPPostedInvLedger.SetRange(Step_Code, StepCode);
    end;

    local procedure SetActivityFilter(ActivityKey: Text; var RedPSPJobLedgerEntryAdd: Query HISRedPSPJobLedgerEntryAdd)
    var
        WorkPackageCode, PhaseCode, TaskCode, StepCode : Code[20];
    begin
        SplitActivityKey(ActivityKey, WorkPackageCode, PhaseCode, TaskCode, StepCode);
        RedPSPJobLedgerEntryAdd.SetRange(Work_Package_Code, WorkPackageCode);
        RedPSPJobLedgerEntryAdd.SetRange(Phase_Code, PhaseCode);
        RedPSPJobLedgerEntryAdd.SetRange(Task_Code, TaskCode);
        RedPSPJobLedgerEntryAdd.SetRange(Step_Code, StepCode);
    end;
    #endregion

    #region Calculation
    local procedure CalcAllWorkPackageValues()
    begin
        TempBuffer.Reset();
        TempBuffer.SetRange("Is Work Package", true);
        if TempBuffer.FindSet() then
            repeat
                CalcWorkPackageValues(TempBuffer);
                TempBuffer.Modify();
            until TempBuffer.Next() = 0;
        TempBuffer.Reset();
    end;

    /// <summary>
    /// Same formulas as CalcCommitments and UpdateProfitForPSPandBudgetLines in "KVSPSAGeneral Functions PSA".
    /// </summary>
    local procedure CalcWorkPackageValues(var Values: Record HISReducedPSPBuffer temporary)
    begin
        Values."Stock Liability (LCY)" := Round(Values."Stock Liability (LCY)");

        Values."Variance Qty" := Values.Quantity - Values."Usage Quantity (Base)" - Values."Time Commitment";
        Values."Variance Total Cost" :=
            Values."Total Cost (LCY)" - Values."Usage Total Cost (LCY)" - Values."Commitment (LCY)" -
            Values."Time Cost Commitment (LCY)" - Values."Stock Liability (LCY)";

        CalcProgressAndProfit(Values);
    end;

    local procedure CalcProgressAndProfit(var Values: Record HISReducedPSPBuffer temporary)
    begin
        if Values."Total Cost (LCY)" <> 0 then begin
            Values."Posting Progress %" := Round(Values."Usage Total Cost (LCY)" * 100 / Values."Total Cost (LCY)", 0.01);
            Values."Posting Progress incl. Commit." :=
                Round((Values."Usage Total Cost (LCY)" + Values."Commitment (LCY)" + Values."Time Cost Commitment (LCY)" +
                    Values."Stock Liability (LCY)") * 100 / Values."Total Cost (LCY)", 0.01);
        end else begin
            Values."Posting Progress %" := 0;
            Values."Posting Progress incl. Commit." := 0;
        end;

        Values."Actual Profit" := -Values."Sale - Line Amount (LCY)" - Values."Usage Total Cost (LCY)";
        if Values."Sale - Line Amount (LCY)" <> 0 then
            Values."Actual Profit Percent" := Round(Values."Actual Profit" * 100 / -Values."Sale - Line Amount (LCY)", 0.01)
        else
            Values."Actual Profit Percent" := 0;

        Values.Profit := Values."Total Price (LCY)" - Values."Total Cost (LCY)";
        if Values."Total Price (LCY)" <> 0 then
            Values."Profit %" := Values.Profit * 100 / Values."Total Price (LCY)"
        else
            Values."Profit %" := 0;
    end;

    /// <summary>
    /// Builds the sum lines from the work packages within their totaling, like CalcBudgetFieldSubtotal and
    /// CalcUsageFieldSubtotal in "KVSPSAGeneral Functions PSA" and CalcForecastSubTotals in HISGeneralFunctionsPSA.
    /// </summary>
    local procedure CalcSumLines()
    var
        TempWorkPackage: Record HISReducedPSPBuffer temporary;
        StoredJobProgressPct: Decimal;
    begin
        TempWorkPackage.Copy(TempBuffer, true);
        TempWorkPackage.Reset();
        TempWorkPackage.SetRange("Is Work Package", true);

        TempBuffer.Reset();
        TempBuffer.SetRange("Is Sum Line", true);
        if TempBuffer.FindSet() then
            repeat
                StoredJobProgressPct := TempBuffer."Job Progress %";
                ClearCalculatedValues(TempBuffer);
                ClearStoredValues(TempBuffer);

                TempWorkPackage.SetFilter("Line No.", TempBuffer.Totaling);
                if TempWorkPackage.FindSet() then
                    repeat
                        AddValues(TempBuffer, TempWorkPackage);
                    until TempWorkPackage.Next() = 0;

                CalcProgressAndProfit(TempBuffer);
                // HIS: job progress of sum lines is based on the forecast, see CalcForecastSubTotals
                if TempBuffer.TotalCostLCYFC <> 0 then
                    TempBuffer."Job Progress %" := Round(TempBuffer."Usage Total Cost (LCY)" / TempBuffer.TotalCostLCYFC * 100, 0.01)
                else
                    TempBuffer."Job Progress %" := StoredJobProgressPct;
                TempBuffer.Modify();
            until TempBuffer.Next() = 0;
        TempBuffer.Reset();
    end;

    local procedure AddValues(var Target: Record HISReducedPSPBuffer temporary; Source: Record HISReducedPSPBuffer temporary)
    begin
        Target.Quantity += Source.Quantity;
        Target."Total Cost (LCY)" += Source."Total Cost (LCY)";
        Target."Invoicing Quantity" += Source."Invoicing Quantity";
        Target."Line Discount Amount (LCY)" += Source."Line Discount Amount (LCY)";
        Target."Total Price (LCY)" += Source."Total Price (LCY)";
        Target."Total Price (ICY)" += Source."Total Price (ICY)";
        Target."Line Discount Amount (ICY)" += Source."Line Discount Amount (ICY)";
        Target."Total Cost (Act. + Pl.)" += Source."Total Cost (Act. + Pl.)";
        Target."Outstanding Sales Total Price" += Source."Outstanding Sales Total Price";

        Target."Usage Quantity (Base)" += Source."Usage Quantity (Base)";
        Target."Usage Total Cost (LCY)" += Source."Usage Total Cost (LCY)";
        Target."Usage Total Price (LCY)" += Source."Usage Total Price (LCY)";
        Target."Usage Invoicing Qty." += Source."Usage Invoicing Qty.";
        Target."Sale Quantity (Base)" += Source."Sale Quantity (Base)";
        Target."Sale - Total Cost (LCY)" += Source."Sale - Total Cost (LCY)";
        Target."Sale - Total Price (LCY)" += Source."Sale - Total Price (LCY)";
        Target."Sale - Line Amount (LCY)" += Source."Sale - Line Amount (LCY)";
        Target."Sale - Discount Amount (LCY)" += Source."Sale - Discount Amount (LCY)";
        Target."Sales Quote Amount" += Source."Sales Quote Amount";
        Target."Sales Order Amount" += Source."Sales Order Amount";
        Target."Sales Order Outstd. Amount" += Source."Sales Order Outstd. Amount";
        Target."Sales Invoice Amount" += Source."Sales Invoice Amount";
        Target."Total Cost (Budget LCY)" += Source."Total Cost (Budget LCY)";
        Target."Total Price (Budget LCY)" += Source."Total Price (Budget LCY)";
        Target."Qty. (Job Budget)" += Source."Qty. (Job Budget)";
        Target."Commitment (LCY)" += Source."Commitment (LCY)";
        Target."Stock Liability (LCY)" += Source."Stock Liability (LCY)";
        Target."Time Commitment" += Source."Time Commitment";
        Target."Time Cost Commitment (LCY)" += Source."Time Cost Commitment (LCY)";
        Target."Qty. IC Obligo (Base)" += Source."Qty. IC Obligo (Base)";
        Target."Total Price IC Obligo (LCY)" += Source."Total Price IC Obligo (LCY)";
        Target."Qty. post. Inv. Ledger" += Source."Qty. post. Inv. Ledger";
        Target."Inv. Qty. post. Inv. Ledger" += Source."Inv. Qty. post. Inv. Ledger";
        Target."Variance Qty" += Source."Variance Qty";
        Target."Variance Total Cost" += Source."Variance Total Cost";

        Target."Calc. Amount" += Source."Calc. Amount";
        Target.BudgetOverheadLevel1LCY += Source.BudgetOverheadLevel1LCY;
        Target.BudgetOverheadLevel2LCY += Source.BudgetOverheadLevel2LCY;
        Target.BudgetAdministrOhLCY += Source.BudgetAdministrOhLCY;
        Target.BudgetSalesOverheadLCY += Source.BudgetSalesOverheadLCY;
        Target.BudgetRiskOverheadLCY += Source.BudgetRiskOverheadLCY;
        Target.BudgetInterestOverheadLCY += Source.BudgetInterestOverheadLCY;
        Target.BudgetTotalCostWithOhL1LCY += Source.BudgetTotalCostWithOhL1LCY;
        Target.BudgetTotalCostWithOhL2LCY += Source.BudgetTotalCostWithOhL2LCY;
        Target.UsageOverheadLevel1LCY += Source.UsageOverheadLevel1LCY;
        Target.UsageOverheadLevel2LCY += Source.UsageOverheadLevel2LCY;
        Target.UsageAdministrationOhLCY += Source.UsageAdministrationOhLCY;
        Target.UsageSalesOverheadLCY += Source.UsageSalesOverheadLCY;
        Target.UsageRiskOverheadLCY += Source.UsageRiskOverheadLCY;
        Target.UsageInterestOverheadLCY += Source.UsageInterestOverheadLCY;
        Target.UsageTotalCostWithOhL1LCY += Source.UsageTotalCostWithOhL1LCY;
        Target.UsageTotalCostWithOhL2LCY += Source.UsageTotalCostWithOhL2LCY;
        Target.PSPOverheadLevel1LCY += Source.PSPOverheadLevel1LCY;
        Target.PSPOverheadLevel2LCY += Source.PSPOverheadLevel2LCY;
        Target.PSPAdministrationOhLCY += Source.PSPAdministrationOhLCY;
        Target.PSPSalesOverheadLCY += Source.PSPSalesOverheadLCY;
        Target.PSPRiskOverheadLCY += Source.PSPRiskOverheadLCY;
        Target.PSPInterestOverheadLCY += Source.PSPInterestOverheadLCY;
        Target.PSPTotalCostWithOhL1LCY += Source.PSPTotalCostWithOhL1LCY;
        Target.PSPTotalCostWithOhL2LCY += Source.PSPTotalCostWithOhL2LCY;
        Target.FCOverheadLevel1LCY += Source.FCOverheadLevel1LCY;
        Target.FCOverheadLevel2LCY += Source.FCOverheadLevel2LCY;
        Target.FCAdministrationOhLCY += Source.FCAdministrationOhLCY;
        Target.FCSalesOverheadLCY += Source.FCSalesOverheadLCY;
        Target.FCRiskOverheadLCY += Source.FCRiskOverheadLCY;
        Target.FCInterestOverheadLCY += Source.FCInterestOverheadLCY;
        Target.FCTotalCostWithOhL1LCY += Source.FCTotalCostWithOhL1LCY;
        Target.FCTotalCostWithOhL2LCY += Source.FCTotalCostWithOhL2LCY;
        Target.QuantityFC += Source.QuantityFC;
        Target.TotalCostLCYFC += Source.TotalCostLCYFC;
        Target.TotalPriceLCYFC += Source.TotalPriceLCYFC;
        Target.CommitmentWithOHLvl1LCY += Source.CommitmentWithOHLvl1LCY;
        Target.CommitmentWithOHLvl2LCY += Source.CommitmentWithOHLvl2LCY;
    end;

    local procedure ClearStoredValues(var Values: Record HISReducedPSPBuffer temporary)
    begin
        Values.Quantity := 0;
        Values."Total Cost (LCY)" := 0;
        Values."Invoicing Quantity" := 0;
        Values."Line Discount Amount (LCY)" := 0;
        Values."Total Price (LCY)" := 0;
        Values."Total Price (ICY)" := 0;
        Values."Line Discount Amount (ICY)" := 0;
        Values."Total Cost (Act. + Pl.)" := 0;
        Values."Outstanding Sales Total Price" := 0;
        Values.PSPOverheadLevel1LCY := 0;
        Values.PSPOverheadLevel2LCY := 0;
        Values.PSPAdministrationOhLCY := 0;
        Values.PSPSalesOverheadLCY := 0;
        Values.PSPRiskOverheadLCY := 0;
        Values.PSPInterestOverheadLCY := 0;
        Values.PSPTotalCostWithOhL1LCY := 0;
        Values.PSPTotalCostWithOhL2LCY := 0;
        Values.FCOverheadLevel1LCY := 0;
        Values.FCOverheadLevel2LCY := 0;
        Values.FCAdministrationOhLCY := 0;
        Values.FCSalesOverheadLCY := 0;
        Values.FCRiskOverheadLCY := 0;
        Values.FCInterestOverheadLCY := 0;
        Values.FCTotalCostWithOhL1LCY := 0;
        Values.FCTotalCostWithOhL2LCY := 0;
        Values.QuantityFC := 0;
        Values.TotalCostLCYFC := 0;
        Values.TotalPriceLCYFC := 0;
    end;

    local procedure ClearCalculatedValues(var Values: Record HISReducedPSPBuffer temporary)
    begin
        Values."Usage Quantity (Base)" := 0;
        Values."Usage Total Cost (LCY)" := 0;
        Values."Usage Total Price (LCY)" := 0;
        Values."Usage Invoicing Qty." := 0;
        Values."Sale Quantity (Base)" := 0;
        Values."Sale - Total Cost (LCY)" := 0;
        Values."Sale - Total Price (LCY)" := 0;
        Values."Sale - Line Amount (LCY)" := 0;
        Values."Sale - Discount Amount (LCY)" := 0;
        Values."Sales Quote Amount" := 0;
        Values."Sales Order Amount" := 0;
        Values."Sales Order Outstd. Amount" := 0;
        Values."Sales Invoice Amount" := 0;
        Values."Commitment (LCY)" := 0;
        Values."Stock Liability (LCY)" := 0;
        Values."Time Commitment" := 0;
        Values."Time Cost Commitment (LCY)" := 0;
        Values."Qty. IC Obligo (Base)" := 0;
        Values."Total Price IC Obligo (LCY)" := 0;
        Values."Qty. post. Inv. Ledger" := 0;
        Values."Inv. Qty. post. Inv. Ledger" := 0;
        Values."Variance Qty" := 0;
        Values."Variance Total Cost" := 0;
        Values."Posting Progress %" := 0;
        Values."Posting Progress incl. Commit." := 0;
        Values."Actual Profit" := 0;
        Values."Actual Profit Percent" := 0;
        Values.Profit := 0;
        Values."Profit %" := 0;
        Values.UsageOverheadLevel1LCY := 0;
        Values.UsageOverheadLevel2LCY := 0;
        Values.UsageAdministrationOhLCY := 0;
        Values.UsageSalesOverheadLCY := 0;
        Values.UsageRiskOverheadLCY := 0;
        Values.UsageInterestOverheadLCY := 0;
        Values.UsageTotalCostWithOhL1LCY := 0;
        Values.UsageTotalCostWithOhL2LCY := 0;
        Values.CommitmentWithOHLvl1LCY := 0;
        Values.CommitmentWithOHLvl2LCY := 0;
        ClearBudgetValues(Values);
    end;

    local procedure ClearBudgetValues(var Values: Record HISReducedPSPBuffer temporary)
    begin
        Values."Total Cost (Budget LCY)" := 0;
        Values."Total Price (Budget LCY)" := 0;
        Values."Qty. (Job Budget)" := 0;
        Values."Calc. Amount" := 0;
        Values.BudgetOverheadLevel1LCY := 0;
        Values.BudgetOverheadLevel2LCY := 0;
        Values.BudgetAdministrOhLCY := 0;
        Values.BudgetSalesOverheadLCY := 0;
        Values.BudgetRiskOverheadLCY := 0;
        Values.BudgetInterestOverheadLCY := 0;
        Values.BudgetTotalCostWithOhL1LCY := 0;
        Values.BudgetTotalCostWithOhL2LCY := 0;
    end;
    #endregion
}
