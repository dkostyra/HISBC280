// ---------------------------------------------------------------
// HÖRMANN INFORMATIONSSYSTEME GmbH
// ---------------------------------------------------------------
// Date        Dev     Ticket      Description
// ---------------------------------------------------------------
// 2026-02-11  AnMa    200173512   Bestellnummern für Projektposten/Anzahlungsprojektposten
// 2026-02-26  AnMa    200180866   Feld "Approved On" -> Eingabe in "Von Summe" auf Zeilen bis nächste "Bis Summe" übertragen
// 2026-04-13  AnMa    200179918   In Projekt Feld "Payment Terms Code" nicht vom Debitor übersteuern
// 2026-04-09  AnMa    200181063   Feld HISOnHoldUserID in Kreditorenposten übertrage
// 2026-06-09  AnMa    200186086   DC Document KFZ-Code in EK-Beleg und dort nicht ändern, wenn Arbeitspaket geändert wird.

codeunit 50012 "HIS Events"
{
    Permissions =
        tabledata "aWF - Time of Absence" = R,
        tabledata HISPostJobShipmentPalletLine = RIM,
        tabledata "Issued Reminder Line" = M,
        tabledata "Job Ledger Entry" = M,
        tabledata KVSADVAdvanceJobLedgerEntry = M,
        tabledata KVSKBAPostedSalesDocumentText = RIM,
        tabledata "Transfer Shipment Line" = M;

    local procedure CheckTransferLinesForErrorNotices(TransferHeader: Record "Transfer Header")
    var
        TransferLine: Record "Transfer Line";
        LineCount: Integer;
        ConfirmPostWithErrorsQst: Label 'There are %1 transfer lines with notices/errors in the order %2.\\Do you want to continue posting?';
    begin
        TransferLine.SetRange("Document No.", TransferHeader."No.");
        TransferLine.SetFilter("HISError/Notice", '<>%1', '');

        if not TransferLine.IsEmpty() then begin
            LineCount := TransferLine.Count();
            if not Confirm(ConfirmPostWithErrorsQst, false, LineCount, TransferHeader."No.") then
                Error('');
        end;
    end;

    local procedure GetLastAbsenceReplacement(var NewTimeOfAbsenceVar: Record "aWF - Time of Absence")
    var
        TimeOfAbsenceLoc: Record "aWF - Time of Absence";
        JobSetupLoc: Record "Jobs Setup";
    begin
        // Start KVS004.LUDU
        JobSetupLoc.Get();
        if not JobSetupLoc."HISAbsenceReplfrom last abs." then
            exit;

        TimeOfAbsenceLoc.SetCurrentKey("Employee Code");
        TimeOfAbsenceLoc.SetRange("Employee Code", NewTimeOfAbsenceVar."Employee Code");
        if TimeOfAbsenceLoc.FindLast() then
            if TimeOfAbsenceLoc."HISReplacement by" <> '' then
                NewTimeOfAbsenceVar."HISReplacement by" := TimeOfAbsenceLoc."HISReplacement by";
    end;

    local procedure GetTimeAccNoFilter(ApprovedTimeAccPar: Code[10]) FilterText: Text[50]
    var
        GrTimeAcc: Record TimeAccountTVX;
    begin
        // START KVS004.stw
        if ApprovedTimeAccPar = '' then // is already the approved time account!
            exit('');

        FilterText := ApprovedTimeAccPar;
        GrTimeAcc.Reset();
        GrTimeAcc.SetFilter("TA No. Dest/Absent Time Appl.", ApprovedTimeAccPar);
        if GrTimeAcc.FindFirst() then  // may there be more than one account? then loop
            FilterText := CopyStr(FilterText + '|' + GrTimeAcc."No.", 1, MaxStrLen(FilterText));

        GrTimeAcc.Reset();
        GrTimeAcc.SetFilter("TA No. Dest/AT Appl. Cancel", ApprovedTimeAccPar);
        if GrTimeAcc.FindFirst() then // may there be more than one account? then loop
            FilterText := CopyStr(FilterText + '|' + GrTimeAcc."No.", 1, MaxStrLen(FilterText));
    end;

    local procedure GetTimeAccountFilters(var Filter1Var: Text[50]; var Filter2Var: Text[50]; GrTimePlan: Record TimePlanningTVX)
    begin
        Filter1Var := GetTimeAccNoFilter(GrTimePlan."TA No. Absent Day 1");
        Filter2Var := GetTimeAccNoFilter(GrTimePlan."TA No. Absent Day 2");
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"TransferOrder-Post Receipt", OnBeforeTransferOrderPostReceipt, '', false, false)]
    local procedure CheckErrorNoticesBeforePostReceipt(var TransferHeader: Record "Transfer Header")
    begin
        CheckTransferLinesForErrorNotices(TransferHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"TransferOrder-Post Shipment", OnBeforeTransferOrderPostShipment, '', false, false)]
    local procedure CheckErrorNoticesBeforePostShipment(var TransferHeader: Record "Transfer Header")
    begin
        CheckTransferLinesForErrorNotices(TransferHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Copy Document Mgt.", OnCopySalesDocWithHeader, '', false, false)]
    local procedure "Copy Document Mgt._OnCopySalesDocWithHeader"(FromDocType: Option; FromDocNo: Code[20]; var ToSalesHeader: Record "Sales Header"; FromDocOccurenceNo: Integer; FromDocVersionNo: Integer; var FromSalesHeader: Record "Sales Header")
    begin
        ToSalesHeader.Validate("HISCompany Contact No.", FromSalesHeader."HISCompany Contact No.");
        ToSalesHeader.Validate("HISCompany Location Code", FromSalesHeader."HISCompany Location Code");
        ToSalesHeader."HISFinish Entry" := false;
        ToSalesHeader."HISUnpDocument to archive ECM" := false;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Copy Document Mgt.", OnCopySalesDocWithoutHeader, '', false, false)]
    local procedure "Copy Document Mgt._OnCopySalesDocWithoutHeader"(var ToSalesHeader: Record "Sales Header"; FromDocType: Option; FromDocNo: Code[20]; FromOccurenceNo: Integer; FromVersionNo: Integer; FromSalesInvoiceHeader: Record "Sales Invoice Header"; FromSalesCrMemoHeader: Record "Sales Cr.Memo Header")
    begin
        ToSalesHeader."HISCompany Contact No." := '';
        ToSalesHeader."HISCompany Location Code" := '';
        ToSalesHeader."HISFinish Entry" := false;
        ToSalesHeader."HISUnpDocument to archive ECM" := false;
    end;
    // Stop HIS Ticket#200180866

    // Start HIS Ticket#200181178
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Cust. Entry-Edit", OnAfterLogFieldChanged, '', false, false)]
    local procedure "Cust. Entry-Edit_OnAfterLogFieldChanged"(CurrCustLedgerEntry: Record "Cust. Ledger Entry"; NewCustLedgerEntry: Record "Cust. Ledger Entry"; var Changed: Boolean)
    var
        UserSetup: Record "User Setup";
        ErrChangeNotAllowed: Label 'You are not allowed to change field %1', Comment = 'Sie dürfen Feld %1 nichtändern';
    begin
        if (CurrCustLedgerEntry."Due Date" <> NewCustLedgerEntry."Due Date") then begin
            UserSetup.Get(UserId);
            if UserSetup.HISNoChangeCustLedEntryDueDate then
                Error(ErrChangeNotAllowed, CurrCustLedgerEntry.FieldCaption("Due Date"));
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::KVSPSAAdvancePaymentPlanMgt, KVSPSAOnBeforeModifySalesLine, '', false, false)]
    local procedure HISAdvPaymentPlanFieldsToSalesLine(JobPaymentPlanningEntry: Record KVSPSAJobPaymentPlanningEntry; var SalesLine: Record "Sales Line")
    begin
        SalesLine."HISCustomer Reference" := JobPaymentPlanningEntry."HISCustomer Reference No.";
        SalesLine.Description := JobPaymentPlanningEntry.Description;
        SalesLine."Description 2" := CopyStr(JobPaymentPlanningEntry."HISDescription 2", 1, MaxStrLen(SalesLine."Description 2"));
        if JobPaymentPlanningEntry."HISDate of Invoice" <> 0D then
            SalesLine."Posting Date" := JobPaymentPlanningEntry."HISDate of Invoice";
    end;
    // Stop HIS Ticket#200181063

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Req. Wksh.-Make Order", OnAfterPurchOrderLineInsert, '', false, false)]
    local procedure HISOnAfterPurchOrderLineInsert(var PurchOrderLine: Record "Purchase Line"; var RequisitionLine: Record "Requisition Line"; var NextLineNo: Integer)
    begin
        PurchOrderLine.Validate("KVSPSABudget Line No.");
        if RequisitionLine."HISRequested Receipt Date" <> 0D then begin
            PurchOrderLine.Validate("Requested Receipt Date", RequisitionLine."HISRequested Receipt Date");
            PurchOrderLine.Modify();
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::KVSPSAAdvancePaymentPlanMgt, KVSPSAOnAfterDialogCloseOnCreateInvoiceFromJobPaymentPlanningEntry, '', false, false)]
    local procedure KVSPSAOnAfterDialogCloseOnCreateInvoiceFromJobPaymentPlanningEntry(var JobPaymentPlanningEntry: Record KVSPSAJobPaymentPlanningEntry; var TempSalesHeaderCreated: Record "Sales Header" temporary; var TempSalesHeaderReopen: Record "Sales Header" temporary)
    var
        SalesLine: Record "Sales Line";
    begin
        if JobPaymentPlanningEntry.FindSet() then
            repeat
                SalesLine.SetRange(KVSPSAEntryNoJobPaymPlanEntry, JobPaymentPlanningEntry."Entry No.");
                if SalesLine.FindSet() then
                    repeat
                        if JobPaymentPlanningEntry."HISCustomer Reference No." <> '' then
                            if (TempSalesHeaderCreated."Your Reference" = '') then
                                TempSalesHeaderCreated."Your Reference" := JobPaymentPlanningEntry."HISCustomer Reference No.";

                        if (JobPaymentPlanningEntry."Invoice Date (Planned)" <> 0D) then begin
                            TempSalesHeaderCreated."KVSPSAEfficiencyPeriod" := Format(JobPaymentPlanningEntry."Invoice Date (Planned)");
                            TempSalesHeaderCreated.Validate("Posting Date", JobPaymentPlanningEntry."Invoice Date (Planned)");
                        end;
                        TempSalesHeaderCreated.Validate("Document Date", Today());
                        TempSalesHeaderCreated.Modify(false);

                        SalesLine.SetHideValidationDialog(true);
                        SalesLine."HISCustomer Reference" := JobPaymentPlanningEntry."HISCustomer Reference No.";
                        if (JobPaymentPlanningEntry."Invoice Date (Planned)" <> 0D) then
                            SalesLine."Posting Date" := JobPaymentPlanningEntry."Invoice Date (Planned)";
                        SalesLine.Modify(false);
                    until SalesLine.Next() = 0;
            until JobPaymentPlanningEntry.Next() = 0;
    end;
    // STOP HIS Ticket#200186086

    [EventSubscriber(ObjectType::Report, Report::KVSPSACreateTransferDocFromPSP, KVSPSAOnAfterCopyPSAJobBudgetLineToTransferLine, '', false, false)]
    local procedure KVSPSAOnAfterCopyPSAJobBudgetLineToTransferLine(var TransferLine: Record "Transfer Line"; var JobBudgetLine: Record "KVSPSA Job Budget Line")
    var
        Job: Record Job;
        TransHeader: Record "Transfer Header";
    begin
        if not TransHeader.Get(TransferLine."Document No.") then
            exit;
        if TransHeader."Shortcut Dimension 2 Code" <> '' then
            exit;
        if not Job.Get(JobBudgetLine."Job No.") then
            exit;
        TransHeader.Validate("Shortcut Dimension 2 Code", Job."Global Dimension 2 Code");
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::KVSPSAAdvancePaymentPlanMgt, KVSPSAOnBeforeModifySalesHeader, '', false, false)]
    local procedure KVSPSAOnBeforeModifySalesHeader(JobPaymentPlanningEntry: Record KVSPSAJobPaymentPlanningEntry; var SalesHeader: Record "Sales Header")
    var
        CustRef: Record "HISCustomer Reference";
        Job: Record Job;
        SalesSetup: Record "Sales & Receivables Setup";
        UserSetup: Record "User Setup";
    begin
        SalesSetup.Get();
        if JobPaymentPlanningEntry."HISCustomer Reference No." <> '' then begin
            CustRef.SetRange("Customer Reference No.", JobPaymentPlanningEntry."HISCustomer Reference No.");
            CustRef.SetRange("Job No.", JobPaymentPlanningEntry."Job No.");
            if CustRef.FindFirst() then
                SalesHeader.Validate("Sell-to Customer No.", CustRef."Customer No.");
        end;
        if SalesHeader."KVSPSAEfficiencyPeriod" = '' then begin
            SalesHeader.Validate("Posting Date", WorkDate());
            SalesHeader."KVSPSAEfficiencyPeriod" := Format(SalesHeader."Posting Date");
        end;
        case SalesSetup."HISSalesperson Assignment" of
            Enum::HISSalespersonAssign::Job:
                if Job.Get(JobPaymentPlanningEntry."Job No.") then
                    SalesHeader."Salesperson Code" := Job."KVSPSASalesperson Code";
            Enum::HISSalespersonAssign::"Payment Plan":
                if JobPaymentPlanningEntry."HISMilestone UserID" <> '' then
                    if UserSetup.Get(JobPaymentPlanningEntry."HISMilestone UserID") then
                        if UserSetup."Salespers./Purch. Code" <> '' then
                            SalesHeader."Salesperson Code" := UserSetup."Salespers./Purch. Code";
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"KVSPSATime Sheet Line-Post", KVSPSAOnAfterCheckTimeSheetLine, '', false, false)]
    local procedure "KVSPSATime Sheet Line-Post_KVSPSAOnAfterCheckTimeSheetLine"(var TimeSheetLine: Record "Time Sheet Line")
    var
        KVSPSAWorkPackage: Record "KVSPSAWork Package";
        Err_WorkPackageNotAllowed: Label 'Work Package %1 not allowed for Posting in %2';
    begin
        if KVSPSAWorkPackage.Get(TimeSheetLine."KVSPSAWork Package Code") then
            if KVSPSAWorkPackage.KVSPSATVNoTransferToTempVision then
                Error(Err_WorkPackageNotAllowed, TimeSheetLine."KVSPSAWork Package Code", TimeSheetLine.TableCaption);
    end;

    // Start HIS Ticket#200173512
    [EventSubscriber(ObjectType::Table, Database::KVSADVAdvanceJobLedgerEntry, OnAfterModifyEvent, '', false, false)]
    local procedure OnAfterAdvJobLedgEntryModfiy(var Rec: Record KVSADVAdvanceJobLedgerEntry; xRec: Record KVSADVAdvanceJobLedgerEntry; RunTrigger: Boolean)
    var
        PurchInvHeader: Record "Purch. Inv. Header";
        PurchHeader: Record "Purchase Header";
        PurchArch: Record "Purchase Header Archive";
        OrderNo: Code[20];
        AdvChainDescr: Text;
    begin
        OrderNo := '';

        if PurchInvHeader.Get(Rec."Document No.") then begin
            OrderNo := PurchInvHeader."Order No.";

            if OrderNo = '' then begin
                if (PurchInvHeader."KVSADVAdvance Chain No." <> 0) then
                    PurchInvHeader.CalcFields("KVSADVAdv. Chain Description");
                AdvChainDescr := PurchInvHeader."KVSADVAdv. Chain Description";

                if (StrPos(AdvChainDescr, 'Bestellung') <> 0) or (StrPos(AdvChainDescr, 'Order') <> 0) then begin
                    AdvChainDescr := DelStr(AdvChainDescr, 1, StrPos(AdvChainDescr, ' '));
                    AdvChainDescr := DelChr(AdvChainDescr, '=', ' ');

                    if PurchHeader.Get(PurchHeader."Document Type"::Order, AdvChainDescr) or
                       (PurchArch.Get(PurchArch."Document Type"::Order, AdvChainDescr, 1, 1)) then
                        OrderNo := CopyStr(AdvChainDescr, 1, MaxStrLen(OrderNo));
                end;
            end;
        end;

        if (OrderNo <> '') and (Rec."HISOrder No." = '') then begin
            Rec."HISOrder No." := OrderNo;
            Rec.Modify(false);
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"TransferOrder-Post Shipment", OnAfterCreateItemJnlLine, '', false, false)]
    local procedure OnAfterCreateItemJnlLine(var ItemJournalLine: Record "Item Journal Line"; TransferLine: Record "Transfer Line"; TransferShipmentHeader: Record "Transfer Shipment Header"; TransferShipmentLine: Record "Transfer Shipment Line")
    var
        BudgetLine: Record "KVSPSA Job Budget Line";
    begin
        BudgetLine.SetRange("Job No.", TransferLine."KVSPSAJob No.");
        BudgetLine.SetRange("Work Package Code", TransferLine."KVSPSAWork Package Code");
        BudgetLine.SetRange("Task Code", TransferLine."KVSPSATask Code");
        BudgetLine.SetRange("Step Code", TransferLine."KVSPSAStep Code");
        BudgetLine.SetRange("Phase Code", TransferLine."KVSPSAPhase Code");
        BudgetLine.SetRange("Line No.", TransferLine."KVSPSABudget Line No.");
        if BudgetLine.FindLast() then
            ItemJournalLine."KVSPSATo-Do No." := BudgetLine."To-Do No.";
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"TransferOrder-Post Receipt", OnAfterInsertTransRcptLine, '', false, false)]
    local procedure OnAfterInsertTransRcptLine(var TransRcptLine: Record "Transfer Receipt Line"; TransLine: Record "Transfer Line"; CommitIsSuppressed: Boolean; TransferReceiptHeader: Record "Transfer Receipt Header")
    begin
        TransRcptLine."HISPosition No." := TransLine."HISPosition No.";
        TransRcptLine."KVSPSAJob No." := TransLine."KVSPSAJob No.";
        TransRcptLine."KVSPSAWork Package Code" := TransLine."KVSPSAWork Package Code";
        TransRcptLine."KVSPSABudget Line No." := TransLine."KVSPSABudget Line No.";
        TransRcptLine."KVSPSATask Code" := TransLine."KVSPSATask Code";
        TransRcptLine."KVSPSAStep Code" := TransLine."KVSPSAStep Code";
        TransRcptLine."KVSPSAPhase Code" := TransLine."KVSPSAPhase Code";
        TransRcptLine.Modify(false);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Job Jnl.-Post Line", 'OnAfterJobLedgEntryInsert', '', false, false)]
    local procedure OnAfterJobLedgEntryInsert(var JobLedgerEntry: Record "Job Ledger Entry"; JobJournalLine: Record "Job Journal Line")
    var
        AdvJobLedgerEntry: Record KVSADVAdvanceJobLedgerEntry;
        PurchInvHeader: Record "Purch. Inv. Header";
        PurchRcptHeader: Record "Purch. Rcpt. Header";
        OrderNo: Code[20];
    begin
        if JobJournalLine."Entry Type" <> JobJournalLine."Entry Type"::Usage then
            exit;

        if PurchRcptHeader.Get(JobLedgerEntry."Document No.") then
            OrderNo := PurchRcptHeader."Order No."

        else
            if PurchInvHeader.Get(JobLedgerEntry."Document No.") then begin
                OrderNo := PurchInvHeader."Order No.";
                AdvJobLedgerEntry.SetRange("Advance Chain No.", PurchInvHeader."KVSADVAdvance Chain No.");
                AdvJobLedgerEntry.SetRange("Document No.", PurchInvHeader."No.");
                if AdvJobLedgerEntry.FindLast() then begin
                    AdvJobLedgerEntry."HISOrder No." := OrderNo;
                    AdvJobLedgerEntry.Modify(false);
                end
            end;

        if OrderNo <> '' then begin
            JobLedgerEntry."HIS Order No." := OrderNo;
            JobLedgerEntry.Modify(false);
        end;
    end;

    [EventSubscriber(ObjectType::Page, Page::KVSPSAJobPSPLineListPart, OnAfterValidateEvent, 'HISApproved on', false, false)]
    local procedure OnAfterKVSPSAJobPSPLineListPartValidateHisApprovedOn(var Rec: Record KVSPSAJobPSPLine; xRec: Record KVSPSAJobPSPLine)
    var
        KVSPSAJobPSPLine: Record KVSPSAJobPSPLine;
        UpdateDone: Boolean;
    begin
        UpdateDone := false;
        if (Rec.Type <> Rec.Type::"Begin-Total") then
            exit;

        if (xRec."HISApproved on" <> Rec."HISApproved on") then begin
            KVSPSAJobPSPLine.SetCurrentKey("Job No.", "Job Budget Name", "Version No.", "Line No.");
            KVSPSAJobPSPLine.SetRange("Job No.", Rec."Job No.");
            KVSPSAJobPSPLine.SetRange("Job Budget Name", Rec."Job Budget Name");
            KVSPSAJobPSPLine.SetRange("Version No.", Rec."Version No.");
            KVSPSAJobPSPLine.SetFilter("Line No.", '>%1', Rec."Line No.");
            if KVSPSAJobPSPLine.FindSet() then
                repeat
                    if (KVSPSAJobPSPLine.Type <> KVSPSAJobPSPLine.Type::"End-Total") then begin
                        KVSPSAJobPSPLine."HISApproved on" := Rec."HISApproved on";
                        KVSPSAJobPSPLine.Modify(false);
                    end else
                        UpdateDone := true;
                until (KVSPSAJobPSPLine.Next() = 0) or (UpdateDone);
        end;
    end;
    // Stop HIS Ticket#200173512

    // Start HIS Ticket#200180866
    // HOER83-101
    [EventSubscriber(ObjectType::Page, Page::HISReducedPSPLineListPart, OnAfterValidateEvent, 'HISApproved on', false, false)]
    local procedure OnAfterReducedPSPLineListPartValidateHisApprovedOn(var Rec: Record KVSPSAJobPSPLine; xRec: Record KVSPSAJobPSPLine)
    begin
        OnAfterKVSPSAJobPSPLineListPartValidateHisApprovedOn(Rec, xRec);
    end;

    // HOER83-101
    [EventSubscriber(ObjectType::Page, Page::HISReducedPSPWithBudget, OnAfterValidateEvent, 'HISApproved on', false, false)]
    local procedure OnAfterReducedPSPWithBudgetValidateHisApprovedOn(var Rec: Record KVSPSAJobPSPLine; xRec: Record KVSPSAJobPSPLine)
    begin
        OnAfterKVSPSAJobPSPLineValidateHisApprovedOn(Rec, xRec);
    end;

    // HOER83-101
    [EventSubscriber(ObjectType::Page, Page::HISPSPWithBudgetNoFlowFields, OnAfterValidateEvent, 'HISApproved on', false, false)]
    local procedure OnAfterPSPWithBudgetNoFlowFieldsValidateHisApprovedOn(var Rec: Record KVSPSAJobPSPLine; xRec: Record KVSPSAJobPSPLine)
    begin
        OnAfterKVSPSAJobPSPLineValidateHisApprovedOn(Rec, xRec);
    end;

    [EventSubscriber(ObjectType::Page, Page::"KVSPSAPSP Lines with Budget", OnAfterValidateEvent, 'HISApproved on', false, false)]
    local procedure OnAfterKVSPSAJobPSPLineValidateHisApprovedOn(var Rec: Record KVSPSAJobPSPLine; xRec: Record KVSPSAJobPSPLine)
    var
        KVSPSAJobPSPLine: Record KVSPSAJobPSPLine;
        UpdateDone: Boolean;
    begin
        UpdateDone := false;
        if (Rec.Type <> Rec.Type::"Begin-Total") then
            exit;

        if (xRec."HISApproved on" <> Rec."HISApproved on") then begin
            KVSPSAJobPSPLine.SetCurrentKey("Job No.", "Job Budget Name", "Version No.", "Line No.");
            KVSPSAJobPSPLine.SetRange("Job No.", Rec."Job No.");
            KVSPSAJobPSPLine.SetRange("Job Budget Name", Rec."Job Budget Name");
            KVSPSAJobPSPLine.SetRange("Version No.", Rec."Version No.");
            KVSPSAJobPSPLine.SetFilter("Line No.", '>%1', Rec."Line No.");
            if KVSPSAJobPSPLine.FindSet() then
                repeat
                    if (KVSPSAJobPSPLine.Type <> KVSPSAJobPSPLine.Type::"End-Total") then begin
                        KVSPSAJobPSPLine."HISApproved on" := Rec."HISApproved on";
                        KVSPSAJobPSPLine.Modify(false);
                    end else
                        UpdateDone := true;
                until (KVSPSAJobPSPLine.Next() = 0) or (UpdateDone);
        end;
    end;

    /*
     [EventSubscriber(ObjectType::Table, Database::Job, OnAfterModifyEvent, '', false, false)]
     local procedure OnAfterModifyJob(var Rec: Record Job; xRec: Record Job; RunTrigger: Boolean)
     var
         ModifyRecordAgain: Boolean;
     begin
         ModifyRecordAgain := false;
         if (xRec."KVSPSAResponsibility Center" <> '') and (Rec."KVSPSAResponsibility Center" = '') then begin
             Rec.Validate("KVSPSAResponsibility Center", xRec."KVSPSAResponsibility Center");
             ModifyRecordAgain := true;
         end;
         if (xRec."Payment Terms Code" <> '') and (Rec."Payment Terms Code" <> xRec."Payment Terms Code") then begin
             rec.Validate("Payment Terms Code", xRec."Payment Terms Code");
             ModifyRecordAgain := true;
         end;
         if (xRec."Person Responsible" <> '') and (Rec."Person Responsible" <> xRec."Person Responsible") then begin
             rec.Validate("Person responsible", xRec."Person Responsible");
             ModifyRecordAgain := true;
         end;

         if (Rec.Status = Enum::"Job Status"::Open) and
             (Rec.HISOpeningDate = 0D)
         then begin
             Rec.HISOpeningDate := Today;
             ModifyRecordAgain := true;
         end;

         if ModifyRecordAgain then
             Rec.Modify(false);
     end;
 */
    [EventSubscriber(ObjectType::Table, Database::Job, OnAfterModifyEvent, '', false, false)]
    local procedure OnAfterModifyJob(var Rec: Record Job; xRec: Record Job; RunTrigger: Boolean)
    begin
        if (Rec.Status = Enum::"Job Status"::Open) and
            (Rec.HISOpeningDate = 0D)
        then begin
            Rec.HISOpeningDate := Today;
            Rec.Modify(false);
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::Job, OnAfterValidateEvent, 'Sell-to Customer No.', false, false)]
    local procedure OnAfterValidateJobSellToCustNo(var Rec: Record Job; xRec: Record Job)
    begin
        if (xRec."KVSPSAResponsibility Center" <> '') and (Rec."KVSPSAResponsibility Center" = '') then
            Rec.Validate("KVSPSAResponsibility Center", xRec."KVSPSAResponsibility Center");
        if (xRec."Payment Terms Code" <> '') and (Rec."Payment Terms Code" <> xRec."Payment Terms Code") then
            Rec.Validate("Payment Terms Code", xRec."Payment Terms Code");
        if (xRec."Person Responsible" <> '') and (Rec."Person Responsible" <> xRec."Person Responsible") then
            Rec.Validate("Person Responsible", xRec."Person Responsible");
    end;


    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Quote to Order", OnAfterOnRun, '', false, false)]
    local procedure OnAfterOnRun(var SalesHeader: Record "Sales Header"; var SalesOrderHeader: Record "Sales Header")
    begin
        SalesOrderHeader."HISFinish Entry" := false;
        SalesOrderHeader.Modify();
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", OnAfterSelltoCustomerNoOnAfterValidate, '', false, false)]
    local procedure OnAfterSelltoCustomerNoOnAfterValidate(var SalesHeader: Record "Sales Header"; var xSalesHeader: Record "Sales Header")
    var
        Job: Record Job;
        JobsSetup: Record "Jobs Setup";
    begin
        JobsSetup.Get();
        if not JobsSetup.HISUseJobSalespersonSales then
            exit;
        if SalesHeader."KVSPSAJob No." = '' then
            exit;
        if not Job.Get(SalesHeader."KVSPSAJob No.") then
            exit;
        if Job."KVSPSASalesperson Code" = '' then
            exit;
        SalesHeader.Validate("Salesperson Code", Job."KVSPSASalesperson Code");
    end;
    // Stop HIS Ticket#200181178
    // Start HIS Ticket#200179918
    [EventSubscriber(ObjectType::Table, Database::Job, OnAfterValidateEvent, "Bill-to Customer No.", false, false)]
    local procedure OnAfterValidateJobBillToCustNo(var Rec: Record Job; xRec: Record Job)
    begin
        if (Rec."Bill-to Customer No." <> xRec."Bill-to Customer No.") and
           ((Rec."Payment Terms Code" <> xRec."Payment Terms Code") and (xRec."Payment Terms Code" <> ''))
        then
            Rec."Payment Terms Code" := xRec."Payment Terms Code";
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"TransferOrder-Post Receipt", OnBeforePostItemJournalLine, '', false, false)]
    local procedure OnBeforePostItemJournalLine(var ItemJournalLine: Record "Item Journal Line"; TransferLine: Record "Transfer Line"; TransferReceiptHeader: Record "Transfer Receipt Header"; TransferReceiptLine: Record "Transfer Receipt Line"; CommitIsSuppressed: Boolean; TransLine: Record "Transfer Line"; PostedWhseRcptHeader: Record "Posted Whse. Receipt Header")
    var
        BudgetLine: Record "KVSPSA Job Budget Line";
    begin
        BudgetLine.SetRange("Job No.", TransferLine."KVSPSAJob No.");
        BudgetLine.SetRange("Work Package Code", TransferLine."KVSPSAWork Package Code");
        BudgetLine.SetRange("Task Code", TransferLine."KVSPSATask Code");
        BudgetLine.SetRange("Step Code", TransferLine."KVSPSAStep Code");
        BudgetLine.SetRange("Phase Code", TransferLine."KVSPSAPhase Code");
        BudgetLine.SetRange("Line No.", TransferLine."KVSPSABudget Line No.");
        if BudgetLine.FindLast() then
            ItemJournalLine."KVSPSATo-Do No." := BudgetLine."To-Do No.";
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Company Triggers", OnCompanyOpen, '', false, false)]
    local procedure OnCompanyOpen()
    var
        CompInf: Record "Company Information";
    begin
        if not CompInf.Get() then
            exit;
        if not CompInf.HISWarningMessageActive then
            exit;
        if CompInf."HISWarning Message Text" = '' then
            exit;
        Message(CompInf."HISWarning Message Text");
    end;
    // Stop HIS Ticket#200179918

    // Start HIS Ticket#200181063
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", OnAfterPostInvoice, '', false, false)]
    local procedure "Purch.-Post_OnAfterPostInvoice"(var PurchHeader: Record "Purchase Header"; var GenJnlPostLine: Codeunit "Gen. Jnl.-Post Line"; TotalPurchLine: Record "Purchase Line"; TotalPurchLineLCY: Record "Purchase Line"; CommitIsSupressed: Boolean; var VendorLedgerEntry: Record "Vendor Ledger Entry")
    begin
        if (VendorLedgerEntry."Entry No." <> 0) and (PurchHeader.HISOnHoldUserID <> '') then begin
            VendorLedgerEntry.HISOnHoldUserID := PurchHeader.HISOnHoldUserID;
            VendorLedgerEntry.Modify(false);
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", OnBeforeValidatePlannedReceiptDate, '', false, false)]
    local procedure "Purchase Line_OnBeforeValidatePlannedReceiptDate"(var PurchaseLine: Record "Purchase Line"; xPurchaseLine: Record "Purchase Line"; CurrentFieldNo: Integer; TrackingBlocked: Boolean; var InHandled: Boolean)
    var
        PurchPayablesSetup: Record "Purchases & Payables Setup";
    begin
        PurchPayablesSetup.Get();
        if PurchPayablesSetup.HISSkipExpReceipDateValidation then
            if (PurchaseLine."Expected Receipt Date" = 0D) and (xPurchaseLine."Expected Receipt Date" <> 0D) then
                InHandled := true;
    end;

    // START HIS Ticket#200186086
    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", 'OnAfterModifyEvent', '', false, false)]
    local procedure PurchLineOnAfterModifyEvent(var Rec: Record "Purchase Line"; var xRec: Record "Purchase Line")
    var
        CDCDocument: Record "CDC Document";
        CDCDocumentValue: Record "CDC Document Value";
    begin
        if (Rec."Document Type" <> Rec."Document Type"::Invoice) then
            exit;

        // KFZCode aus DocumentCapture holen, wenn nicht gefüllt
        CDCDocument.SetRange("Related Document No.", Rec."Document No.");
        if (CDCDocument.FindFirst()) then begin
            CDCDocumentValue.SetRange("Document No.", CDCDocument."No.");
            CDCDocumentValue.SetRange(Code, 'KFZ-CODE');
            if CDCDocumentValue.FindFirst() then
                if CDCDocumentValue."Value (Text)" <> '' then begin
                    Rec.SetPurchLineKFZDimension(Rec, CopyStr(CDCDocumentValue."Value (Text)", 1, 20));
                    Rec.Modify(false);
                end;
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Reminder-Issue", OnRunOnBeforeReminderLineDeleteAll, '', false, false)]
    local procedure "Reminder-Issue_OnRunOnBeforeReminderLineDeleteAll"(var ReminderHeader: Record "Reminder Header"; var IssuedReminderHeader: Record "Issued Reminder Header"; NextEntryNo: Integer)
    var
        CustLedgEntry: Record "Cust. Ledger Entry";
        IssuedReminderLine: Record "Issued Reminder Line";
    begin
        IssuedReminderLine.SetRange("Reminder No.", IssuedReminderHeader."No.");
        IssuedReminderLine.SetRange(Type, IssuedReminderLine.Type::"Customer Ledger Entry");
        IssuedReminderLine.SetFilter("Entry No.", '<>%1', 0);
        if IssuedReminderLine.FindSet() then
            repeat
                if CustLedgEntry.Get(IssuedReminderLine."Entry No.") then begin
                    IssuedReminderLine."KVSPSAJob No." := CustLedgEntry."KVSPSAJob No.";
                    IssuedReminderLine.Modify(false);
                end;
            until IssuedReminderLine.Next() = 0;

        IssuedReminderLine.SetRange("Entry No.");
        IssuedReminderLine.SetFilter("Document No.", '<>%1', '');
        IssuedReminderLine.SetFilter("Document Type", '<>%1', 0);
        if IssuedReminderLine.FindSet() then
            repeat
                CustLedgEntry.Reset();
                CustLedgEntry.SetRange("Document Type", IssuedReminderLine."Document Type");
                CustLedgEntry.SetRange("Document No.", IssuedReminderLine."Document No.");
                if CustLedgEntry.Get(IssuedReminderLine."Entry No.") then begin
                    IssuedReminderLine."KVSPSAJob No." := CustLedgEntry."KVSPSAJob No.";
                    IssuedReminderLine.Modify(false);
                end;
            until IssuedReminderLine.Next() = 0;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Reminder Header", OnBeforeModifyEvent, '', false, false)]
    local procedure ReminderHeader_OnBeforeModifyEvent(var Rec: Record "Reminder Header"; var xRec: Record "Reminder Header")
    var
        SalesSetuP: Record "Sales & Receivables Setup";
    begin
        if Rec."Assigned User ID" = '' then begin
            SalesSetuP.Get();
            if SalesSetuP."HISSetAssUserID Reminder Head." then
                Rec."Assigned User ID" := CopyStr(UserId(), 1, MaxStrLen(Rec."Assigned User ID"));
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", OnAfterDeleteEvent, '', false, false)]
    local procedure SalesHeader_OnAfterDeleteEvent(Rec: Record "Sales Header");
    var
        SalesOrderPalletLine: Record "HISJob Shipment Pallet Line";
    begin
        SalesOrderPalletLine.SetRange("Document Type", SalesOrderPalletLine."Document Type"::"Sales Order");
        SalesOrderPalletLine.SetRange("Document No.", Rec."No.");
        SalesOrderPalletLine.DeleteAll();
    end;

    [Obsolete('Delete after correct setup of continia settings', '25.5')]
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"CSC Localization Management", OnAfterGetLocalization, '', false, false)]
    local procedure SetLocalizationIfEmptyAfterGetLocalization(var Localization: Code[50])
    begin
        if Localization = '' then
            Localization := 'DE';
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::StandardServicesTVX, OnChangeAbsentDay, '', true, true)]
    local procedure SubscribeToOnChangeAbsentDay(
        PcEmplNo: Code[20];
        PdDate: Date;
        PcAbsDay1: Code[10];
        PcAbsDay2: Code[10];
        PcAbsDay1Old: Code[10];
        PcAbsDay2Old: Code[10];
        PoFunction1: Option " ",Insert,"Modify",Delete;
        PoFunction2: Option " ",Insert,"Modify",Delete);
    var
        GrATAppl: Record AbsentTimeApplicationTVX;
        GrAgilesEmpl: Record "aWF - Employee";
        GrAgiles: Record "aWF - Time of Absence";
        GrAgiles1: Record "aWF - Time of Absence";
        GrEmployee: Record EmployeeTVX;
        GrSetup3: Record TempVisionSetupVol3TVX;
        GrTimePlan: Record TimePlanningTVX;
        LcEmplCode: Code[20];
        LdDate: Date;
        LdFrDate: Date;
        LdToDate: Date;
        LiLineNo: Integer;
        LtFilterTA1: Text[50];
        LtFilterTA2: Text[50];
    begin

        if GrSetup3."HISGE/Export Agiles" then begin
            Commit();
            LdFrDate := PdDate; //PdFrDat;//
            LdToDate := PdDate; //PdToDat;

            LcEmplCode := '';
            GrAgilesEmpl.Reset();
            GrAgilesEmpl.SetRange(GrAgilesEmpl."User ID", GrEmployee."Employee User ID");
            if GrAgilesEmpl.FindFirst() then
                LcEmplCode := CopyStr(GrAgilesEmpl.Code, 1, MaxStrLen(LcEmplCode));

            if LcEmplCode <> '' then
                if (PoFunction1 = PoFunction1::Insert) or (PoFunction2 = PoFunction2::Insert) then begin
                    LdDate := LdFrDate;
                    repeat
                        if GrTimePlan.Get(GrEmployee."No.", LdDate) then
                            if (GrTimePlan."TA No. Absent Day 1" <> '') or (GrTimePlan."TA No. Absent Day 2" <> '') then begin
                                GrAgiles.Reset();
                                GrAgiles.SetRange(GrAgiles."Employee Code", LcEmplCode);
                                GrAgiles.SetRange(GrAgiles."Absent From", LdDate);
                                if GrAgiles.Find('-') then begin
                                    GrAgiles.Validate(GrAgiles.Description, GrTimePlan."Absent Day");

                                    GetTimeAccountFilters(LtFilterTA1, LtFilterTA2, GrTimePlan);

                                    GrATAppl.Reset();
                                    GrATAppl.SetRange(GrATAppl."Employee No.", GrTimePlan."Employee No.");
                                    GrATAppl.SetRange(GrATAppl."From Date", LdFrDate);
                                    GrATAppl.SetRange(GrATAppl."To Date", LdToDate);
                                    GrATAppl.SetFilter(GrATAppl."TA No. Absent Day 1", LtFilterTA1);
                                    GrATAppl.SetFilter(GrATAppl."TA No. Absent Day 2", LtFilterTA1);
                                    GrATAppl.SetFilter(GrATAppl."Status Appl. Management", '>=%1', 1);
                                    if GrATAppl.FindFirst() then
                                        if (GrATAppl."HISAgiles Substitute No." <> '') and
                                            (not GrAgiles."HISManually Changed")
                                        then
                                            GrAgiles.Validate(GrAgiles."HISReplacement by", GrATAppl."HISAgiles Substitute No.");
                                    GrAgiles.Modify(true);
                                end else begin
                                    LiLineNo := 1;
                                    GrAgiles1.Reset();
                                    if GrAgiles1.FindLast() then
                                        LiLineNo := GrAgiles1."Entry No." + 1;
                                    GrAgiles.Reset();
                                    GrAgiles.Init();
                                    GrAgiles.Validate(GrAgiles."Entry No.", LiLineNo);
                                    GrAgiles.Validate(GrAgiles."Employee Code", LcEmplCode);
                                    GrAgiles.Validate(GrAgiles."Absent From", LdDate);
                                    GrAgiles.Validate(GrAgiles."Absent To", LdDate);
                                    GrAgiles.Validate(GrAgiles.Description, GrTimePlan."Absent Day");
                                    GetTimeAccountFilters(LtFilterTA1, LtFilterTA2, GrTimePlan);
                                    GrATAppl.Reset();
                                    GrATAppl.SetRange(GrATAppl."Employee No.", GrTimePlan."Employee No.");
                                    GrATAppl.SetRange(GrATAppl."From Date", LdFrDate);
                                    GrATAppl.SetRange(GrATAppl."To Date", LdToDate);
                                    GrATAppl.SetRange(GrATAppl."TA No. Absent Day 1", GrTimePlan."TA No. Absent Day 1");
                                    GrATAppl.SetRange(GrATAppl."TA No. Absent Day 2", GrTimePlan."TA No. Absent Day 2");
                                    GrATAppl.SetFilter(GrATAppl."Status Appl. Management", '>=%1', 1);
                                    if GrATAppl.FindFirst() then
                                        if (GrATAppl."HISAgiles Substitute No." <> '') and
                                            (not GrAgiles."HISManually Changed")
                                        then
                                            GrAgiles.Validate(GrAgiles."HISReplacement by", GrATAppl."HISAgiles Substitute No.");
                                    if GrAgiles."HISReplacement by" = '' then
                                        GetLastAbsenceReplacement(GrAgiles);
                                    GrAgiles.Insert(true);
                                end;
                            end;

                        LdDate := LdDate + 1;
                    until LdDate > LdToDate;
                end else begin
                    LdDate := LdFrDate;
                    repeat
                        GrAgiles.Reset();
                        GrAgiles.SetRange(GrAgiles."Employee Code", LcEmplCode);
                        GrAgiles.SetRange(GrAgiles."Absent From", LdDate);
                        if GrAgiles.Find('-') then
                            GrAgiles.Delete();

                        LdDate := LdDate + 1;
                    until LdDate > LdToDate;
                end;
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Time Sheet Management", OnBeforeTimeSheetDetailInsert, '', false, false)]
    local procedure "Time Sheet Management_OnBeforeTimeSheetDetailInsert"(var ToTimeSheetDetail: Record "Time Sheet Detail"; FromTimeSheetDetail: Record "Time Sheet Detail"; var IsHandled: Boolean)
    begin
        // Keine Details (=Stunden) von verhigem Arbeitszeitnachweis kopieren
        IsHandled := true;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Transfer Header", OnAfterDeleteEvent, '', false, false)]
    local procedure TransferHeader_OnAfterDeleteEvent(Rec: Record "Transfer Header");
    var
        TransOrderPalletLine: Record "HISJob Shipment Pallet Line";
    begin
        TransOrderPalletLine.SetRange("Document Type", TransOrderPalletLine."Document Type"::"Transfer Order");
        TransOrderPalletLine.SetRange("Document No.", Rec."No.");
        TransOrderPalletLine.DeleteAll();
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"TransferOrder-Post Shipment", OnAfterInsertTransShptLine, '', false, false)]
    local procedure "TransferOrder-Post Shipment_OnAfterInsertTransShptLine"(var TransShptLine: Record "Transfer Shipment Line"; TransLine: Record "Transfer Line"; CommitIsSuppressed: Boolean; TransShptHeader: Record "Transfer Shipment Header")
    begin
        TransShptLine."HISPosition No." := TransLine."HISPosition No.";
        TransShptLine."KVSPSAJob No." := TransLine."KVSPSAJob No.";
        TransShptLine."KVSPSAWork Package Code" := TransLine."KVSPSAWork Package Code";
        TransShptLine."KVSPSABudget Line No." := TransLine."KVSPSABudget Line No.";
        TransShptLine."KVSPSATask Code" := TransLine."KVSPSATask Code";
        TransShptLine."KVSPSAStep Code" := TransLine."KVSPSAStep Code";
        TransShptLine."KVSPSAPhase Code" := TransLine."KVSPSAPhase Code";
        TransShptLine.Modify(false);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"TransferOrder-Post Shipment", OnAfterTransferOrderPostShipment, '', false, false)]
    local procedure "TransferOrder-Post Shipment_OnAfterTransferOrderPostShipment"(var TransferHeader: Record "Transfer Header"; CommitIsSuppressed: Boolean; var TransferShipmentHeader: Record "Transfer Shipment Header"; InvtPickPutaway: Boolean)
    var
        TransOrderPalletLine: Record "HISJob Shipment Pallet Line";
        TransShipmPalletLine: Record HISPostJobShipmentPalletLine;
        PostSalesDocText: Record KVSKBAPostedSalesDocumentText;
        SalesDocText: Record KVSKBASalesDocumentText;
        TransHederDel: Record "Transfer Header";
        InStreamLoc: InStream;
        OutStreamLoc: OutStream;
    begin
        TransOrderPalletLine.SetRange("Document Type", TransOrderPalletLine."Document Type"::"Transfer Order");
        TransOrderPalletLine.SetRange("Document No.", TransferHeader."No.");
        if TransOrderPalletLine.FindSet() then
            repeat
                TransShipmPalletLine.Init();
                TransShipmPalletLine.TransferFields(TransOrderPalletLine);
                TransShipmPalletLine."Document Type" := TransShipmPalletLine."Document Type"::"Transfer Shipment";
                TransShipmPalletLine."Document No." := TransferShipmentHeader."No.";
                TransShipmPalletLine.Insert(true);
            until TransOrderPalletLine.Next() = 0;

        SalesDocText.SetRange("Document Type", SalesDocText."Document Type"::"HISTransfer Order");
        SalesDocText.SetRange("Document No.", TransferHeader."No.");
        if SalesDocText.FindSet() then
            repeat
                PostSalesDocText.Init();
                PostSalesDocText.TransferFields(SalesDocText);
                PostSalesDocText."Document Type" := PostSalesDocText."Document Type"::Shipment;
                PostSalesDocText."Document No." := TransferShipmentHeader."No.";
                SalesDocText.CalcFields("Formatted Text");
                if SalesDocText."Formatted Text".HasValue() then begin
                    SalesDocText."Formatted Text".CreateInStream(InStreamLoc, TextEncoding::UTF8);
                    PostSalesDocText."Formatted Text".CreateOutStream(OutStreamLoc, TextEncoding::UTF8);
                    CopyStream(OutStreamLoc, InStreamLoc);
                end;
                PostSalesDocText.Insert(true);
            until SalesDocText.Next() = 0;

        if not (TransHederDel.Get(TransferHeader."No.")) then begin
            TransOrderPalletLine.SetRange("Document Type", TransOrderPalletLine."Document Type"::"Transfer Order");
            TransOrderPalletLine.SetRange("Document No.", TransferHeader."No.");
            TransOrderPalletLine.DeleteAll();
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::KVSPSACopyPSPTemplateMgmt, KVSPSAOnAfterCopyPSPLineFromTemplate, '', false, false)]
    local procedure KVSPSAOnAfterCopyPSPLineFromTemplate(var JobPSPLineTemplate: Record "KVSPSA Job PSP Line Template"; var NewJobPSPLine: Record KVSPSAJobPSPLine)
    begin
        NewJobPSPLine.HISOrderCategoryCode := JobPSPLineTemplate.HISOrderCategoryCode;
    end;
}