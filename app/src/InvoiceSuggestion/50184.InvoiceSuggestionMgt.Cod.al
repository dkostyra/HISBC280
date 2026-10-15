// HOER83-102: Functions for HISInvoiceSuggestion, the performance optimized copy of page 5026071 "KVSPSAInvoice Suggestion".
// - Copies of the internal functions of KUMAVISION project the page needs (KVSPSAInvoiceSugJnlManagement, UpdateSumLine,
//   ChangeSalesOrderLine, DeleminationSuggestion of the invoice suggestion line, CloseEntry of KVSPSAEntryChangingManagement).
// - Caches that replace the database reads per line of the standard page: usage quantities ("Qty. Usage"), sales orders and
//   sales lines (FillInfoText, CheckSalesLineExist) and step descriptions (HISStepDescription). An instance is held as a global
//   variable by the page.
codeunit 50184 HISInvoiceSuggestionMgt
{
    Permissions =
        tabledata "Job Ledger Entry" = rm;

    var
        GlobalLoadedJobs: Dictionary of [Code[20], Boolean];
        GlobalLoadedSalesOrders: Dictionary of [Code[20], Boolean];
        GlobalReleasedSalesOrders: Dictionary of [Code[20], Boolean];
        GlobalSalesLines: Dictionary of [Text, Boolean];
        GlobalStepDescriptions: Dictionary of [Text, Text[100]];
        GlobalQtyUsage: Dictionary of [Text, Decimal];
        KeyTxt: Label '%1|%2|%3|%4|%5', Locked = true;
        PairTxt: Label '%1|%2', Locked = true;
        ToDoKeyTxt: Label '%1|T|%2', Locked = true;
        BudgetLineKeyTxt: Label '%1|B|%2', Locked = true;

    #region Journal (copy of KVSPSAInvoiceSugJnlManagement, internal)

    /// <summary>
    /// Same as TemplateSelection of KVSPSAInvoiceSugJnlManagement. Uses the templates of the standard page and of HISInvoiceSuggestion.
    /// </summary>
    procedure TemplateSelection(var InvoiceSuggestionLine: Record "KVSPSAInvoice Suggestion Line"; var JnlSelected: Boolean)
    var
        InvSugJnlTemplate: Record "KVSPSAInv. Sug. Jnl. Template";
        InvoiceSuggestionTxt: Label 'Invoice Suggestion';
        InvSuggLbl: Label 'INVSUGGEST', MaxLength = 10;
    begin
        JnlSelected := true;

        InvSugJnlTemplate.Reset();
        InvSugJnlTemplate.SetFilter("Page ID", '%1|%2', Page::"KVSPSAInvoice Suggestion", Page::HISInvoiceSuggestion);
        InvSugJnlTemplate.SetRange(Recurring, false);
        case InvSugJnlTemplate.Count() of
            0:
                begin
                    // Created for the standard page, like KVSPSAInvoiceSugJnlManagement does
                    InvSugJnlTemplate.Init();
                    InvSugJnlTemplate.Recurring := false;
                    InvSugJnlTemplate.Name := InvSuggLbl;
                    InvSugJnlTemplate.Description := InvoiceSuggestionTxt;
                    InvSugJnlTemplate.Validate("Page ID", Page::"KVSPSAInvoice Suggestion");
                    InvSugJnlTemplate.Insert();

                    Commit(); //Commit Add in history
                end;
            1:
                InvSugJnlTemplate.FindFirst();
            else
                JnlSelected := Page.RunModal(Page::KVSPSAInvSugWorksheetTemplates, InvSugJnlTemplate) = Action::LookupOK;
        end;

        if JnlSelected then begin
            InvoiceSuggestionLine.FilterGroup(2);
            InvoiceSuggestionLine.SetRange("Worksheet Template Name", InvSugJnlTemplate.Name);
            InvoiceSuggestionLine.FilterGroup(0);
        end;
    end;

    /// <summary>
    /// Same as OpenJnl of KVSPSAInvoiceSugJnlManagement.
    /// </summary>
    procedure OpenJnl(var CurrentJnlBatchName: Code[10]; var InvoiceSuggestionLine: Record "KVSPSAInvoice Suggestion Line")
    begin
        CheckTemplateName(CopyStr(InvoiceSuggestionLine.GetRangeMax("Worksheet Template Name"), 1, 10), CurrentJnlBatchName);
        InvoiceSuggestionLine.FilterGroup(2);
        InvoiceSuggestionLine.SetRange("Journal Batch Name", CurrentJnlBatchName);
        InvoiceSuggestionLine.FilterGroup(0);
    end;

    /// <summary>
    /// Same as CheckName of KVSPSAInvoiceSugJnlManagement.
    /// </summary>
    procedure CheckName(CurrentJnlBatchName: Code[10]; var InvoiceSuggestionLine: Record "KVSPSAInvoice Suggestion Line")
    var
        InvSugJnlBatch: Record "KVSPSAInv. Sug. Jnl. Batch";
    begin
        InvSugJnlBatch.Get(InvoiceSuggestionLine.GetRangeMax("Worksheet Template Name"), CurrentJnlBatchName);
    end;

    /// <summary>
    /// Same as LookupName of KVSPSAInvoiceSugJnlManagement.
    /// </summary>
    procedure LookupName(var CurrentJnlBatchName: Code[10]; var InvoiceSuggestionLine: Record "KVSPSAInvoice Suggestion Line")
    var
        InvSugJnlBatch: Record "KVSPSAInv. Sug. Jnl. Batch";
    begin
        Commit(); //Commit Add in history

        InvSugJnlBatch."Worksheet Template Name" := CopyStr(InvoiceSuggestionLine.GetRangeMax("Worksheet Template Name"), 1, MaxStrLen(InvSugJnlBatch."Worksheet Template Name"));
        InvSugJnlBatch.Name := CopyStr(InvoiceSuggestionLine.GetRangeMax("Journal Batch Name"), 1, MaxStrLen(InvSugJnlBatch.Name));
        InvSugJnlBatch.FilterGroup(2);
        InvSugJnlBatch.SetRange("Worksheet Template Name", InvSugJnlBatch."Worksheet Template Name");
        InvSugJnlBatch.FilterGroup(0);
        if Page.RunModal(0, InvSugJnlBatch) = Action::LookupOK then begin
            CurrentJnlBatchName := InvSugJnlBatch.Name;
            SetName(CurrentJnlBatchName, InvoiceSuggestionLine);
        end;
    end;

    /// <summary>
    /// Same as SetName of KVSPSAInvoiceSugJnlManagement.
    /// </summary>
    procedure SetName(CurrentJnlBatchName: Code[10]; var InvoiceSuggestionLine: Record "KVSPSAInvoice Suggestion Line")
    begin
        InvoiceSuggestionLine.FilterGroup(2);
        InvoiceSuggestionLine.SetRange("Journal Batch Name", CurrentJnlBatchName);
        InvoiceSuggestionLine.FilterGroup(0);
        if InvoiceSuggestionLine.FindFirst() then;
    end;

    local procedure CheckTemplateName(CurrentJnlTemplateName: Code[10]; var CurrentJnlBatchName: Code[10])
    var
        InvSugJnlBatch: Record "KVSPSAInv. Sug. Jnl. Batch";
        DefaultJournalTxt: Label 'Default Journal';
        DefaultLbl: Label 'DEFAULT', MaxLength = 10;
    begin
        InvSugJnlBatch.SetRange("Worksheet Template Name", CurrentJnlTemplateName);
        if not InvSugJnlBatch.Get(CurrentJnlTemplateName, CurrentJnlBatchName) then begin
            if not InvSugJnlBatch.FindFirst() then begin
                InvSugJnlBatch.Init();
                InvSugJnlBatch."Worksheet Template Name" := CurrentJnlTemplateName;
                InvSugJnlBatch.Name := DefaultLbl;
                InvSugJnlBatch.Description := DefaultJournalTxt;
                InvSugJnlBatch.Insert(true);

                Commit(); //Commit Add in history
            end;
            CurrentJnlBatchName := InvSugJnlBatch.Name
        end;
    end;

    #endregion

    #region Caches

    /// <summary>
    /// Clears all cached values, they are read again when they are needed.
    /// </summary>
    procedure ClearCaches()
    begin
        Clear(GlobalLoadedJobs);
        Clear(GlobalQtyUsage);
        Clear(GlobalLoadedSalesOrders);
        Clear(GlobalReleasedSalesOrders);
        Clear(GlobalSalesLines);
        Clear(GlobalStepDescriptions);
    end;

    /// <summary>
    /// Returns the value of the FlowField "Qty. Usage" as OnAfterGetRecord of the standard page calculates it: filtered on the
    /// line activity of the line, else on its budget line, else all usage of the work package. The usage of a job is read once
    /// with HISInvSugQtyUsage. Ledger entry lines (indentation 4) show no usage, the standard page does not calculate it for them.
    /// </summary>
    procedure GetQtyUsage(InvoiceSuggestionLine: Record "KVSPSAInvoice Suggestion Line"): Decimal
    var
        Value: Decimal;
        BaseKey: Text;
    begin
        if (InvoiceSuggestionLine.Indentation = 4) or (InvoiceSuggestionLine."Job No." = '') then
            exit(0);

        LoadQtyUsage(InvoiceSuggestionLine."Job No.");

        BaseKey := StrSubstNo(KeyTxt, InvoiceSuggestionLine."Job No.", InvoiceSuggestionLine."Work Package Code",
            InvoiceSuggestionLine."Phase Code", InvoiceSuggestionLine."Task Code", InvoiceSuggestionLine."Step Code");
        if InvoiceSuggestionLine."To-Do No." <> '' then
            BaseKey := StrSubstNo(ToDoKeyTxt, BaseKey, InvoiceSuggestionLine."To-Do No.")
        else
            if InvoiceSuggestionLine."Budget Line No." > 0 then
                BaseKey := StrSubstNo(BudgetLineKeyTxt, BaseKey, InvoiceSuggestionLine."Budget Line No.");

        if GlobalQtyUsage.Get(BaseKey, Value) then
            exit(Value);
        exit(0);
    end;

    local procedure LoadQtyUsage(JobNo: Code[20])
    var
        InvSugQtyUsage: Query HISInvSugQtyUsage;
        BaseKey: Text;
    begin
        if GlobalLoadedJobs.ContainsKey(JobNo) then
            exit;
        GlobalLoadedJobs.Add(JobNo, true);

        InvSugQtyUsage.SetRange(Job_No, JobNo);
        InvSugQtyUsage.Open();
        while InvSugQtyUsage.Read() do begin
            BaseKey := StrSubstNo(KeyTxt, JobNo, InvSugQtyUsage.Work_Package_Code, InvSugQtyUsage.Phase_Code,
                InvSugQtyUsage.Task_Code, InvSugQtyUsage.Step_Code);
            AddQtyUsage(BaseKey, InvSugQtyUsage.Quantity);
            if InvSugQtyUsage.To_Do_No <> '' then
                AddQtyUsage(StrSubstNo(ToDoKeyTxt, BaseKey, InvSugQtyUsage.To_Do_No), InvSugQtyUsage.Quantity);
            if InvSugQtyUsage.Budget_Line_No <> 0 then
                AddQtyUsage(StrSubstNo(BudgetLineKeyTxt, BaseKey, InvSugQtyUsage.Budget_Line_No), InvSugQtyUsage.Quantity);
        end;
        InvSugQtyUsage.Close();
    end;

    local procedure AddQtyUsage(UsageKey: Text; Quantity: Decimal)
    var
        Value: Decimal;
    begin
        if GlobalQtyUsage.Get(UsageKey, Value) then
            GlobalQtyUsage.Set(UsageKey, Value + Quantity)
        else
            GlobalQtyUsage.Add(UsageKey, Quantity);
    end;

    /// <summary>
    /// Returns the description of the step, the value of the FlowField HISStepDescription of the invoice suggestion line.
    /// </summary>
    procedure GetStepDescription(JobNo: Code[20]; StepCode: Code[20]): Text[100]
    var
        Step: Record KVSPSAStep;
        StepKey: Text;
        Description: Text[100];
    begin
        if StepCode = '' then
            exit('');

        StepKey := StrSubstNo(PairTxt, JobNo, StepCode);
        if GlobalStepDescriptions.Get(StepKey, Description) then
            exit(Description);

        Step.SetLoadFields(Description);
        if Step.Get(JobNo, StepCode) then
            Description := Step.Description;
        GlobalStepDescriptions.Add(StepKey, Description);
        exit(Description);
    end;

    /// <summary>
    /// Returns whether the sales order exists. The order and the line numbers of its lines are read once.
    /// </summary>
    procedure SalesOrderExists(SalesOrderNo: Code[20]): Boolean
    begin
        LoadSalesOrder(SalesOrderNo);
        exit(GlobalReleasedSalesOrders.ContainsKey(SalesOrderNo));
    end;

    /// <summary>
    /// Returns whether the existing sales order is released.
    /// </summary>
    procedure IsSalesOrderReleased(SalesOrderNo: Code[20]): Boolean
    var
        Released: Boolean;
    begin
        LoadSalesOrder(SalesOrderNo);
        if GlobalReleasedSalesOrders.Get(SalesOrderNo, Released) then
            exit(Released);
        exit(false);
    end;

    /// <summary>
    /// Returns whether the line exists on the sales order.
    /// </summary>
    procedure SalesLineExists(SalesOrderNo: Code[20]; SalesOrderLineNo: Integer): Boolean
    begin
        LoadSalesOrder(SalesOrderNo);
        exit(GlobalSalesLines.ContainsKey(StrSubstNo(PairTxt, SalesOrderNo, SalesOrderLineNo)));
    end;

    /// <summary>
    /// Reads the sales order again the next time it is needed, e.g. after it was released or a line was added.
    /// </summary>
    procedure InvalidateSalesOrder(SalesOrderNo: Code[20])
    var
        LineKeys: List of [Text];
        LineKey: Text;
    begin
        if GlobalLoadedSalesOrders.ContainsKey(SalesOrderNo) then
            GlobalLoadedSalesOrders.Remove(SalesOrderNo);
        if GlobalReleasedSalesOrders.ContainsKey(SalesOrderNo) then
            GlobalReleasedSalesOrders.Remove(SalesOrderNo);

        foreach LineKey in GlobalSalesLines.Keys() do
            if LineKey.StartsWith(SalesOrderNo + '|') then
                LineKeys.Add(LineKey);
        foreach LineKey in LineKeys do
            GlobalSalesLines.Remove(LineKey);
    end;

    local procedure LoadSalesOrder(SalesOrderNo: Code[20])
    var
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        LineKey: Text;
    begin
        if GlobalLoadedSalesOrders.ContainsKey(SalesOrderNo) then
            exit;
        GlobalLoadedSalesOrders.Add(SalesOrderNo, true);

        SalesHeader.SetLoadFields(Status);
        if not SalesHeader.Get(SalesHeader."Document Type"::Order, SalesOrderNo) then
            exit;
        GlobalReleasedSalesOrders.Add(SalesOrderNo, SalesHeader.Status = SalesHeader.Status::Released);

        SalesLine.SetRange("Document Type", SalesLine."Document Type"::Order);
        SalesLine.SetRange("Document No.", SalesOrderNo);
        SalesLine.SetLoadFields("Document Type", "Document No.", "Line No.");
        if SalesLine.FindSet() then
            repeat
                LineKey := StrSubstNo(PairTxt, SalesOrderNo, SalesLine."Line No.");
                if not GlobalSalesLines.ContainsKey(LineKey) then
                    GlobalSalesLines.Add(LineKey, true);
            until SalesLine.Next() = 0;
    end;

    #endregion

    #region Sales order references

    /// <summary>
    /// Removes the references to sales orders and sales lines that no longer exist from the lines of the suggestion and writes
    /// the reason to the info text. The standard page does this for each line in FillInfoText and CheckSalesLineExist when the
    /// line is shown, without saving it.
    /// </summary>
    procedure CleanUpSalesOrderReferences(WorksheetTemplateName: Code[10]; JournalBatchName: Code[10])
    var
        InvoiceSuggestionLine: Record "KVSPSAInvoice Suggestion Line";
        LineNos: List of [Integer];
        LineNo: Integer;
    begin
        // The lines are collected first: validating "Prepare Sales Order"/"Invoice sales order line" of a work package line
        // modifies its ledger entry lines, so they are read again before they are cleaned up themselves
        InvoiceSuggestionLine.SetRange("Worksheet Template Name", WorksheetTemplateName);
        InvoiceSuggestionLine.SetRange("Journal Batch Name", JournalBatchName);
        InvoiceSuggestionLine.SetFilter("Cross-Ref. Sales Order", '<>%1', '');
        InvoiceSuggestionLine.SetLoadFields("Cross-Ref. Sales Order", "Cross-Ref. Sales Order Line");
        if InvoiceSuggestionLine.FindSet() then
            repeat
                if not IsSalesOrderReferenceValid(InvoiceSuggestionLine) then
                    LineNos.Add(InvoiceSuggestionLine."Line No.");
            until InvoiceSuggestionLine.Next() = 0;

        foreach LineNo in LineNos do begin
            InvoiceSuggestionLine.SetLoadFields();
            if InvoiceSuggestionLine.Get(WorksheetTemplateName, JournalBatchName, LineNo) then
                if InvoiceSuggestionLine."Cross-Ref. Sales Order" <> '' then
                    if not IsSalesOrderReferenceValid(InvoiceSuggestionLine) then begin
                        InsertInfoText(InvoiceSuggestionLine, GetInvalidReferenceText(InvoiceSuggestionLine));
                        DeleteSalesOrderRelatedFields(InvoiceSuggestionLine);
                        InvoiceSuggestionLine.Modify(true);
                    end;
        end;
    end;

    local procedure IsSalesOrderReferenceValid(InvoiceSuggestionLine: Record "KVSPSAInvoice Suggestion Line"): Boolean
    begin
        if not SalesOrderExists(InvoiceSuggestionLine."Cross-Ref. Sales Order") then
            exit(false);
        if InvoiceSuggestionLine."Cross-Ref. Sales Order Line" = 0 then
            exit(true);
        exit(SalesLineExists(InvoiceSuggestionLine."Cross-Ref. Sales Order", InvoiceSuggestionLine."Cross-Ref. Sales Order Line"));
    end;

    local procedure GetInvalidReferenceText(InvoiceSuggestionLine: Record "KVSPSAInvoice Suggestion Line"): Text
    var
        SalesHeaderNotExistLbl: Label 'The Order %1 no longer exists, Please run the function "Create Suggestion Lines" again.', Comment = '%1 = Sales Order No.';
        SalesLineNotExistLbl: Label 'Reference for Order %1 deleted because it no longer exists.', Comment = '%1 = Sales Order No.';
    begin
        // Same texts as FillInfoText and CheckSalesLineExist of page 5026071
        if not SalesOrderExists(InvoiceSuggestionLine."Cross-Ref. Sales Order") then
            exit(StrSubstNo(SalesHeaderNotExistLbl, InvoiceSuggestionLine."Cross-Ref. Sales Order"));
        exit(StrSubstNo(SalesLineNotExistLbl, InvoiceSuggestionLine."Cross-Ref. Sales Order"));
    end;

    /// <summary>
    /// Same as InsertInfotext of page 5026071.
    /// </summary>
    procedure InsertInfoText(var InvoiceSuggestionLine: Record "KVSPSAInvoice Suggestion Line"; NewInfoText: Text)
    begin
        if InvoiceSuggestionLine.Infotext = '' then
            InvoiceSuggestionLine.Infotext := CopyStr(NewInfoText, 1, MaxStrLen(InvoiceSuggestionLine.Infotext))
        else
            if StrPos(InvoiceSuggestionLine.Infotext, NewInfoText) = 0 then
                InvoiceSuggestionLine.Infotext := CopyStr(NewInfoText + ', ' + InvoiceSuggestionLine.Infotext, 1, MaxStrLen(InvoiceSuggestionLine.Infotext));
    end;

    local procedure DeleteSalesOrderRelatedFields(var InvoiceSuggestionLine: Record "KVSPSAInvoice Suggestion Line")
    begin
        // Same as DeleteSalesOrderRelatedFields of page 5026071
        InvoiceSuggestionLine.Validate("Cross-Ref. Sales Order", '');
        InvoiceSuggestionLine.Validate("Cross-Ref. Sales Order Line", 0);
        InvoiceSuggestionLine.Validate("Prepare Sales Order", false);
        InvoiceSuggestionLine.Validate("Invoice sales order line", false);
    end;

    #endregion

    #region Copies of internal functions of the invoice suggestion line and KVSPSAEntryChangingManagement

    /// <summary>
    /// Same as UpdateSumLine of the invoice suggestion line (internal): totals the marked ledger entry lines of the work package
    /// in its sum line.
    /// </summary>
    procedure UpdateSumLine(InvoiceSuggestionLineRec: Record "KVSPSAInvoice Suggestion Line")
    var
        InvoiceSuggestionLine: Record "KVSPSAInvoice Suggestion Line";
        InvoiceSuggestionLine2: Record "KVSPSAInvoice Suggestion Line";
    begin
        if InvoiceSuggestionLineRec."KVSPSAInvoicing Type" in [InvoiceSuggestionLineRec."KVSPSAInvoicing Type"::"Fixed Price", InvoiceSuggestionLineRec."KVSPSAInvoicing Type"::Milestone] then
            exit;

        InvoiceSuggestionLine.SetRange("Worksheet Template Name", InvoiceSuggestionLineRec."Worksheet Template Name");
        InvoiceSuggestionLine.SetRange("Journal Batch Name", InvoiceSuggestionLineRec."Journal Batch Name");
        InvoiceSuggestionLine.SetRange("Document Type", InvoiceSuggestionLineRec."Document Type");
        InvoiceSuggestionLine.SetRange("Job No.", InvoiceSuggestionLineRec."Job No.");
        InvoiceSuggestionLine.SetRange("Work Package Code", InvoiceSuggestionLineRec."Work Package Code");
        InvoiceSuggestionLine.SetRange("Phase Code", InvoiceSuggestionLineRec."Phase Code");
        InvoiceSuggestionLine.SetRange("Task Code", InvoiceSuggestionLineRec."Task Code");
        InvoiceSuggestionLine.SetRange("Step Code", InvoiceSuggestionLineRec."Step Code");
        InvoiceSuggestionLine.SetRange(Indentation, 4);
        InvoiceSuggestionLine.SetRange(SumLine, true);
        if InvoiceSuggestionLine.FindFirst() then begin
            InvoiceSuggestionLine."Invoicing Quantity" := 0;
            InvoiceSuggestionLine."Invoice Amount" := 0;
            InvoiceSuggestionLine."Deduction Amount" := 0;
            InvoiceSuggestionLine2.SetRange("Worksheet Template Name", InvoiceSuggestionLine."Worksheet Template Name");
            InvoiceSuggestionLine2.SetRange("Journal Batch Name", InvoiceSuggestionLine."Journal Batch Name");
            InvoiceSuggestionLine2.SetRange("Document Type", InvoiceSuggestionLine."Document Type");
            InvoiceSuggestionLine2.SetRange("Job No.", InvoiceSuggestionLine."Job No.");
            InvoiceSuggestionLine2.SetRange("Work Package Code", InvoiceSuggestionLine."Work Package Code");
            InvoiceSuggestionLine2.SetRange("Phase Code", InvoiceSuggestionLine."Phase Code");
            InvoiceSuggestionLine2.SetRange("Task Code", InvoiceSuggestionLine."Task Code");
            InvoiceSuggestionLine2.SetRange("Step Code", InvoiceSuggestionLine."Step Code");
            InvoiceSuggestionLine2.SetRange(Indentation, 4);
            InvoiceSuggestionLine2.SetRange(SumLine, false);
            if InvoiceSuggestionLine2.FindSet() then
                repeat
                    // The values of the line being edited are taken from the record of the page, it may not be saved yet
                    if InvoiceSuggestionLineRec."Line No." = InvoiceSuggestionLine2."Line No." then begin
                        if InvoiceSuggestionLineRec."Create direct Invoiceline" or InvoiceSuggestionLineRec."Prepare Sales Order" or InvoiceSuggestionLineRec."Invoice sales order line" then begin
                            InvoiceSuggestionLine."Invoicing Quantity" := InvoiceSuggestionLine."Invoicing Quantity" + InvoiceSuggestionLineRec."Invoicing Quantity";
                            InvoiceSuggestionLine."Invoice Amount" := InvoiceSuggestionLine."Invoice Amount" + InvoiceSuggestionLineRec."Invoice Amount";
                            InvoiceSuggestionLine."Deduction Amount" := InvoiceSuggestionLine."Deduction Amount" + InvoiceSuggestionLineRec."Deduction Amount";
                        end;
                    end else
                        if InvoiceSuggestionLine2."Create direct Invoiceline" or InvoiceSuggestionLine2."Prepare Sales Order" or
                            InvoiceSuggestionLine2."Invoice sales order line"
                        then begin
                            InvoiceSuggestionLine."Invoicing Quantity" := InvoiceSuggestionLine."Invoicing Quantity" + InvoiceSuggestionLine2."Invoicing Quantity";
                            InvoiceSuggestionLine."Invoice Amount" := InvoiceSuggestionLine."Invoice Amount" + InvoiceSuggestionLine2."Invoice Amount";
                            InvoiceSuggestionLine."Deduction Amount" := InvoiceSuggestionLine."Deduction Amount" + InvoiceSuggestionLine2."Deduction Amount";
                        end;
                until InvoiceSuggestionLine2.Next() = 0;

            if InvoiceSuggestionLine."Invoicing Delimitation Amount" <> 0 then
                InvoiceSuggestionLine."Rest Amount to Delimination" := InvoiceSuggestionLine."Invoicing Delimitation Amount" -
                    InvoiceSuggestionLine."Amount Invoiced" - InvoiceSuggestionLine."Invoice Amount";

            InvoiceSuggestionLine.Modify();
        end;
    end;

    /// <summary>
    /// Same as ChangeSalesOrderLine of the invoice suggestion line (internal): assigns another sales line of the job.
    /// </summary>
    procedure ChangeSalesOrderLine(var InvoiceSuggestionLine: Record "KVSPSAInvoice Suggestion Line")
    var
        WorkPackage: Record "KVSPSAWork Package";
        SalesLine: Record "Sales Line";
        SalesLines: Page "Sales Lines";
        NoOutstandingQtyErr: Label 'You cannot select this sales line. The remaining invoice quantity is insufficient.';
        OnlyForOnCostSalesLineErr: Label 'You can only change the sales line for work billed based on time and materials.';
        OrFilterTxt: Label '%1|%2', Locked = true;
        SetSimilarUnitPriceTxt: Label 'The unit price stored with the project ledger entry was replaced with the unit price stored on the sales line.', MaxLength = 150;
        NoFilter: Text[100];
    begin
        if InvoiceSuggestionLine."Document Type" <> InvoiceSuggestionLine."Document Type"::Jobs then
            exit;

        if (InvoiceSuggestionLine.Type <> InvoiceSuggestionLine.Type::Resource) or
            (InvoiceSuggestionLine."KVSPSAInvoicing Type" <> InvoiceSuggestionLine."KVSPSAInvoicing Type"::"on Cost")
        then
            Error(OnlyForOnCostSalesLineErr);

        WorkPackage.Get(InvoiceSuggestionLine."Work Package Code");
        if (WorkPackage."Invoice Type" <> WorkPackage."Invoice Type"::Resource) or
            (WorkPackage."Invoice No." = '')
        then
            NoFilter := InvoiceSuggestionLine."No."
        else
            NoFilter := StrSubstNo(OrFilterTxt, InvoiceSuggestionLine."No.", WorkPackage."Invoice No.");

        SalesLine.FilterGroup(2);
        SalesLine.SetRange("Document Type", SalesLine."Document Type"::Order);
        SalesLine.SetRange("Job No.", InvoiceSuggestionLine."Job No.");
        SalesLine.FilterGroup(0);
        SalesLine.SetRange("KVSPSAWork Package Code", InvoiceSuggestionLine."Work Package Code");
        SalesLine.SetRange("KVSPSAPhase Code", InvoiceSuggestionLine."Phase Code");
        SalesLine.SetRange("KVSPSATask Code", InvoiceSuggestionLine."Task Code");
        SalesLine.SetRange("KVSPSAStep Code", InvoiceSuggestionLine."Step Code");
        SalesLine.SetRange(Type, SalesLine.Type::Resource);
        SalesLine.SetFilter("No.", NoFilter);
        if InvoiceSuggestionLine."To-Do No." <> '' then
            SalesLine.SetFilter("KVSPSATo-Do No.", OrFilterTxt, '', InvoiceSuggestionLine."To-Do No.")
        else
            SalesLine.SetFilter("KVSPSATo-Do No.", '%1', '');

        if SalesLine.Get(Enum::"Sales Document Type"::Order, InvoiceSuggestionLine."Cross-Ref. Sales Order", InvoiceSuggestionLine."Cross-Ref. Sales Order Line") then;
        SalesLines.SetTableView(SalesLine);
        SalesLines.SetRecord(SalesLine);
        SalesLines.LookupMode(true);
        if SalesLines.RunModal() = Action::LookupOK then begin
            SalesLines.GetRecord(SalesLine);
            if (SalesLine."Document No." <> InvoiceSuggestionLine."Cross-Ref. Sales Order") or
                (SalesLine."Line No." <> InvoiceSuggestionLine."Cross-Ref. Sales Order Line")
            then begin
                if InvoiceSuggestionLine."Invoicing Quantity" > SalesLine."Quantity (Base)" - SalesLine."Qty. Invoiced (Base)" then begin
                    Message(NoOutstandingQtyErr);
                    exit;
                end;

                InvoiceSuggestionLine."Cross-Ref. Sales Order" := SalesLine."Document No.";
                InvoiceSuggestionLine."Cross-Ref. Sales Order Line" := SalesLine."Line No.";
                InvoiceSuggestionLine."Invoice sales order line" := false;
                InvoiceSuggestionLine."Create direct Invoiceline" := false;
                InvoiceSuggestionLine."Prepare Sales Order" := false;
                InvoiceSuggestionLine."QtyBase in SalesLine" := SalesLine."Qty. per Unit of Measure";

                InvoiceSuggestionLine."Problem ID" := 0;
                InvoiceSuggestionLine."Currency Code" := SalesLine."Currency Code";

                if (SalesLine."Unit of Measure Code" = InvoiceSuggestionLine."Unit of Measure Code") and
                    ((InvoiceSuggestionLine."Unit Price" <> SalesLine."Unit Price") or (SalesLine."Line Discount %" <> InvoiceSuggestionLine."Line Discount %"))
                then begin
                    InvoiceSuggestionLine."Unit Price" := SalesLine."Unit Price";
                    InvoiceSuggestionLine."Line Discount %" := SalesLine."Line Discount %";
                    InvoiceSuggestionLine.CalcSalesAmount();
                    InvoiceSuggestionLine.Infotext := SetSimilarUnitPriceTxt;
                end;

                InvoiceSuggestionLine.Validate("Prepare Sales Order", true);
                TestSalesQty(InvoiceSuggestionLine);
                InvoiceSuggestionLine.Modify();
            end;
        end;
    end;

    local procedure TestSalesQty(var InvoiceSuggestionLine: Record "KVSPSAInvoice Suggestion Line")
    var
        SalesLine: Record "Sales Line";
    begin
        // Same as TestSalesQty of the invoice suggestion line (local)
        if not InvoiceSuggestionLine."Deduction with Parent Line" and
            SalesLine.Get(SalesLine."Document Type"::Order, InvoiceSuggestionLine."Cross-Ref. Sales Order", InvoiceSuggestionLine."Cross-Ref. Sales Order Line")
        then
            if (InvoiceSuggestionLine."KVSPSAInvoicing Type" in [InvoiceSuggestionLine."KVSPSAInvoicing Type"::"Fixed Price", InvoiceSuggestionLine."KVSPSAInvoicing Type"::Milestone]) and
                (SalesLine.Quantity = SalesLine."Quantity Invoiced")
            then begin
                InvoiceSuggestionLine."Problem ID" := 5;
                InvoiceSuggestionLine."Invoice sales order line" := false;
                InvoiceSuggestionLine."Prepare Sales Order" := false;
            end else
                if (SalesLine."Outstanding Qty. (Base)" + SalesLine."Qty. Shipped Not Invd. (Base)" < InvoiceSuggestionLine."Invoicing Quantity") or
                    (SalesLine."Outstanding Quantity" + SalesLine."Qty. Shipped Not Invoiced" = 0)
                then begin
                    InvoiceSuggestionLine."Problem ID" := 3;
                    InvoiceSuggestionLine."Invoice sales order line" := false;
                    InvoiceSuggestionLine."Prepare Sales Order" := false;
                end else
                    if InvoiceSuggestionLine."Problem ID" = 3 then
                        InvoiceSuggestionLine."Problem ID" := 0;
    end;

    /// <summary>
    /// Same as DeleminationSuggestion of the invoice suggestion line (internal): reduces the invoice quantities of the marked
    /// lines of a time and materials work package to its billing cap.
    /// </summary>
    procedure DeleminationSuggestion(InvoiceSuggestionLineRec: Record "KVSPSAInvoice Suggestion Line")
    var
        InvoiceSuggestionLine: Record "KVSPSAInvoice Suggestion Line";
        SumOfInvoiceSuggestionLine: Record "KVSPSAInvoice Suggestion Line";
        ConfirmManagement: Codeunit "Confirm Management";
        SetToZero: Boolean;
        InvoiceAmount: Decimal;
        RestAmount: Decimal;
        RestInvQty: Decimal;
        SalesPriceToCalc: Decimal;
        MarkedLinesCounter: Integer;
        CreateSuggestionForInvoiceDeliminationQst: Label 'This function creates a suggestion for a billing cap. This might change the invoice quantity in some cases. Only entries set to billable will be included. Do you want to run the function?';
        FixDeliminationSuccessMsg: Label 'No. of lines that have been changed to avoid exceeding the cap: %1.', Comment = '%1 = MarkedLinesCounter';
        NoDeliminationChangeNecessaryMsg: Label 'The invoice amount is smaller than the cap. No adjustment is necessary.';
        NoInvoiceSuggestionLinesFoundMsg: Label 'No entries have been selected for billing.';
        WithDeliminationCaseOnlyErr: Label 'This function is only used for time & materials projects that include a billing cap.';
    begin
        if InvoiceSuggestionLineRec."KVSPSAInvoicing Type" <> InvoiceSuggestionLineRec."KVSPSAInvoicing Type"::"on Cost" then
            Error(WithDeliminationCaseOnlyErr);

        InvoiceSuggestionLine.SetCurrentKey("Worksheet Template Name", "Journal Batch Name", "Document Type", "Job No.", "Work Package Code", "Phase Code", "Task Code", "Step Code", Indentation, "Problem ID", SumLine);
        InvoiceSuggestionLine.SetRange("Worksheet Template Name", InvoiceSuggestionLineRec."Worksheet Template Name");
        InvoiceSuggestionLine.SetRange("Journal Batch Name", InvoiceSuggestionLineRec."Journal Batch Name");
        InvoiceSuggestionLine.SetRange("Document Type", InvoiceSuggestionLineRec."Document Type");
        InvoiceSuggestionLine.SetRange("Job No.", InvoiceSuggestionLineRec."Job No.");
        InvoiceSuggestionLine.SetRange("Work Package Code", InvoiceSuggestionLineRec."Work Package Code");
        InvoiceSuggestionLine.SetRange("Phase Code", InvoiceSuggestionLineRec."Phase Code");
        InvoiceSuggestionLine.SetRange("Task Code", InvoiceSuggestionLineRec."Task Code");
        InvoiceSuggestionLine.SetRange("Step Code", InvoiceSuggestionLineRec."Step Code");
        InvoiceSuggestionLine.SetRange(Indentation, 4);
        InvoiceSuggestionLine.SetRange("Problem ID", 0);
        InvoiceSuggestionLine.SetRange(SumLine, true);
        if not InvoiceSuggestionLine.FindFirst() or (InvoiceSuggestionLine."Invoicing Delimitation Amount" = 0) then
            Error(WithDeliminationCaseOnlyErr);

        if not ConfirmManagement.GetResponseOrDefault(CreateSuggestionForInvoiceDeliminationQst, true) then
            exit;

        SumOfInvoiceSuggestionLine.Get(InvoiceSuggestionLine."Worksheet Template Name", InvoiceSuggestionLine."Journal Batch Name", InvoiceSuggestionLine."Line No.");
        SumOfInvoiceSuggestionLine."Rest Amount to Delimination" := SumOfInvoiceSuggestionLine."Invoicing Delimitation Amount" - SumOfInvoiceSuggestionLine."Amount Invoiced";

        MarkedLinesCounter := 0;
        InvoiceAmount := 0;
        InvoiceSuggestionLine.SetRange(SumLine, false);
        if not InvoiceSuggestionLine.FindSet() then begin
            Message(NoInvoiceSuggestionLinesFoundMsg);
            exit;
        end else
            repeat
                if InvoiceSuggestionLine."Create direct Invoiceline" or InvoiceSuggestionLine."Prepare Sales Order" or InvoiceSuggestionLine."Invoice sales order line" then begin
                    MarkedLinesCounter := MarkedLinesCounter + 1;
                    InvoiceAmount := InvoiceAmount + InvoiceSuggestionLine."Invoice Amount";
                end;
            until InvoiceSuggestionLine.Next() = 0;

        if MarkedLinesCounter = 0 then begin
            Message(NoInvoiceSuggestionLinesFoundMsg);
            exit;
        end;

        if InvoiceAmount <= SumOfInvoiceSuggestionLine."Rest Amount to Delimination" then begin
            Message(NoDeliminationChangeNecessaryMsg);
            exit;
        end;

        InvoiceSuggestionLine.FindSet(true);
        MarkedLinesCounter := 0;
        InvoiceAmount := 0;
        RestInvQty := 0;
        RestAmount := 0;
        SetToZero := false;
        SumOfInvoiceSuggestionLine."Invoicing Quantity" := 0;
        SumOfInvoiceSuggestionLine."Invoice Amount" := 0;
        SumOfInvoiceSuggestionLine."Deduction Amount" := 0;

        repeat
            if InvoiceSuggestionLine."Create direct Invoiceline" or InvoiceSuggestionLine."Prepare Sales Order" or InvoiceSuggestionLine."Invoice sales order line" then begin
                if SetToZero then begin
                    InvoiceSuggestionLine.Validate("Invoicing Quantity", 0);
                    InvoiceSuggestionLine.Modify();

                    MarkedLinesCounter := MarkedLinesCounter + 1;
                end else
                    if (InvoiceAmount + InvoiceSuggestionLine."Invoice Amount") > SumOfInvoiceSuggestionLine."Rest Amount to Delimination" then begin
                        SetToZero := true;
                        RestAmount := SumOfInvoiceSuggestionLine."Rest Amount to Delimination" - InvoiceAmount;
                        if InvoiceSuggestionLine."Line Discount %" = 0 then
                            SalesPriceToCalc := InvoiceSuggestionLine."Unit Price"
                        else
                            SalesPriceToCalc := InvoiceSuggestionLine."Invoice Amount" / InvoiceSuggestionLine."Invoicing Quantity";
                        RestInvQty := Round(RestAmount / SalesPriceToCalc);
                        InvoiceSuggestionLine.Validate("Invoicing Quantity", RestInvQty);
                        InvoiceSuggestionLine.Modify();

                        MarkedLinesCounter := MarkedLinesCounter + 1;
                    end else
                        if (InvoiceAmount + InvoiceSuggestionLine."Invoice Amount") = SumOfInvoiceSuggestionLine."Rest Amount to Delimination" then
                            SetToZero := true;
                InvoiceAmount := InvoiceAmount + InvoiceSuggestionLine."Invoice Amount";
                SumOfInvoiceSuggestionLine."Invoicing Quantity" := SumOfInvoiceSuggestionLine."Invoicing Quantity" + InvoiceSuggestionLine."Invoicing Quantity";
                SumOfInvoiceSuggestionLine."Invoice Amount" := SumOfInvoiceSuggestionLine."Invoice Amount" + InvoiceSuggestionLine."Invoice Amount";
                SumOfInvoiceSuggestionLine."Deduction Amount" := SumOfInvoiceSuggestionLine."Deduction Amount" + InvoiceSuggestionLine."Deduction Amount";
            end;
        until InvoiceSuggestionLine.Next() = 0;

        SumOfInvoiceSuggestionLine."Rest Amount to Delimination" := SumOfInvoiceSuggestionLine."Rest Amount to Delimination" - InvoiceAmount;
        SumOfInvoiceSuggestionLine.Modify();

        Message(FixDeliminationSuccessMsg, MarkedLinesCounter);
    end;

    /// <summary>
    /// Same as CloseEntry of KVSPSAEntryChangingManagement (internal): closes the project ledger entry without billing it.
    /// </summary>
    procedure CloseEntry(var JobLedgerEntry: Record "Job Ledger Entry")
    begin
        JobLedgerEntry.KVSPSAChargeable := false;
        JobLedgerEntry.KVSPSASaveInvQty();
        JobLedgerEntry."Total Price (LCY)" := 0;
        JobLedgerEntry."Total Price" := 0;
        JobLedgerEntry."Line Amount (LCY)" := 0;
        JobLedgerEntry."Line Amount" := 0;
        JobLedgerEntry.Modify();
    end;

    #endregion
}
