codeunit 50012 "HIS Events"
{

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

    [EventSubscriber(ObjectType::Codeunit, Codeunit::KVSPSAAdvancePaymentPlanMgt, KVSPSAOnAfterDialogCloseInCreateInvoiceFromJobPaymentPlanningEntry, '', false, false)]
    local procedure KVSPSAAdvancePaymentPlanMgt_KVSPSAOnAfterDialogCloseInCreateInvoiceFromJobPaymentPlanningEntry(var JobPaymentPlanningEntry: Record KVSPSAJobPaymentPlanningEntry; var SalesHeader: Record "Sales Header")
    var
        SalesHead: Record "Sales Header";
        SalesLine: Record "Sales Line";
    begin
        if JobPaymentPlanningEntry.FindSet() then
            repeat
                SalesLine.SetRange(KVSPSAEntryNoJobPaymPlanEntry, JobPaymentPlanningEntry."Entry No.");
                if SalesLine.FindSet() then begin
                    SalesHead := SalesLine.GetSalesHeader();
                    if SalesHead."Your Reference" = '' then begin
                        SalesHeader.SetHideValidationDialog(true);
                        SalesHead."Your Reference" := JobPaymentPlanningEntry."HISCustomer Reference No.";
                        if (JobPaymentPlanningEntry."HISDate of Invoice" <> 0D) then begin
                            SalesHead."KVSPSAEfficiency Period" := Format(JobPaymentPlanningEntry."HISDate of Invoice");
                            SalesHead.Validate("Posting Date", JobPaymentPlanningEntry."HISDate of Invoice");
                        end;
                        SalesHead.Modify(false);
                    end;
                    repeat
                        SalesLine.SetHideValidationDialog(true);
                        SalesLine."HISCustomer Reference" := JobPaymentPlanningEntry."HISCustomer Reference No.";
                        if (JobPaymentPlanningEntry."HISDate of Invoice" <> 0D) then
                            SalesLine."Posting Date" := JobPaymentPlanningEntry."HISDate of Invoice";
                        SalesLine.Modify(false);
                    until SalesLine.Next() = 0;
                end;
            until JobPaymentPlanningEntry.Next() = 0;
    end;

    /*
        [EventSubscriber(ObjectType::Codeunit, Codeunit::"KVSPSATime Sheet Management", KVSPSAOnAfterOnCopyPrevTimeSheetLinesOnBeforeCopyLineTimeSheetManagement, '', false, false)]
        local procedure "KVSPSATime Sheet Management_KVSPSAOnAfterOnCopyPrevTimeSheetLinesOnBeforeCopyLineTimeSheetManagement"(var TimeSheetLine: Record "Time Sheet Line"; Job: Record Job; var IsHandled: Boolean)
        var
            TempNewTimesheetLine: Record "Time Sheet Line" temporary;
        begin
            // Nur erste Spalten des vorherigen Nachweises kopieren
            TempNewTimesheetLine.Init();
            TempNewTimesheetLine."Time Sheet No." := TimeSheetLine."Time Sheet No.";
            TempNewTimesheetLine."Line No." := TimeSheetLine."Line No.";
            TempNewTimesheetLine.Insert();
            TempNewTimesheetLine.Validate("Time Sheet Starting Date", TimeSheetLine."Time Sheet Starting Date");
            TempNewTimesheetLine.Validate(Type, TimeSheetLine.Type);
            TempNewTimesheetLine.Validate("Job No.", TimeSheetLine."Job No.");
            TempNewTimesheetLine.Validate("Job Task No.", TimeSheetLine."Job Task No.");
            TempNewTimesheetLine.Validate("Work Type Code", TimeSheetLine."Work Type Code");
            TempNewTimesheetLine.Description := TimeSheetLine.Description;
            TempNewTimesheetLine.Validate("KVSPSAPhase Code", TimeSheetLine."KVSPSAPhase Code");
            TempNewTimesheetLine.Validate("KVSPSAWork Package Code", TimeSheetLine."KVSPSAWork Package Code");
            TempNewTimesheetLine."KVSPSAJob Description" := TimeSheetLine."KVSPSAJob Description";

            TimeSheetLine := TempNewTimesheetLine;
            TimeSheetLine.Modify();
        end;
    */
    [Obsolete('Delete after correct setup of continia settings', '25.5')]
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"CSC Localization Management", OnAfterGetLocalization, '', false, false)]
    local procedure SetLocalizationIfEmptyAfterGetLocalization(var Localization: Code[50])
    begin
        if Localization = '' then
            Localization := 'DE';
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::KVSPSAAdvancePaymentPlanMgt, KVSPSAOnBeforeModifySalesLine, '', false, false)]
    local procedure HISAdvPaymentPlanFieldsToSalesLine(JobPaymentPlanningEntry: Record KVSPSAJobPaymentPlanningEntry; var SalesLine: Record "Sales Line")
    begin
        //ToDo        
        SalesLine."HISCustomer Reference" := JobPaymentPlanningEntry."HISCustomer Reference No.";
        SalesLine.Description := JobPaymentPlanningEntry.Description;
        SalesLine."Description 2" := CopyStr(JobPaymentPlanningEntry."HISDescription 2", 1, MaxStrLen(SalesLine."Description 2"));
        if JobPaymentPlanningEntry."HISDate of Invoice" <> 0D then
            SalesLine."Posting Date" := JobPaymentPlanningEntry."HISDate of Invoice";
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"KVSPSATime Sheet Line-Post", KVSPSAOnAfterCheckTimeSheetLine, '', false, false)]
    local procedure "KVSPSATime Sheet Line-Post_KVSPSAOnAfterCheckTimeSheetLine"(var TimeSheetLine: Record "Time Sheet Line")
    var
        KVSPSAWorkPackage: Record "KVSPSAWork Package";
        Err_WorkPackageNotAllowed: Label 'Work Package %1 not allowed for Posting in %2';
    begin
        if KVSPSAWorkPackage.get(TimeSheetLine."KVSPSAWork Package Code") then
            if KVSPSAWorkPackage.KVSPSATVNoTransferToTempVision then
                error(Err_WorkPackageNotAllowed, TimeSheetLine."KVSPSAWork Package Code", TimeSheetLine.TableCaption);
    end;

    [EventSubscriber(ObjectType::Table, Database::Job, OnAfterModifyEvent, '', false, false)]
    local procedure OnAfterModifyJob(var Rec: Record Job; xRec: Record Job; RunTrigger: Boolean)
    begin
        if (Rec."Sell-to Customer No." <> xRec."Sell-to Customer No.") then
            if (xRec."KVSPSAResponsibility Center" <> '') and (Rec."KVSPSAResponsibility Center" = '') then
                Rec.Validate("KVSPSAResponsibility Center", xRec."KVSPSAResponsibility Center");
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

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"TransferOrder-Post Shipment", OnBeforeGenNextNo, '', false, false)]
    local procedure "TransferOrder-Post Shipment_OnBeforeGenNextNo"(var TransferShipmentHeader: Record "Transfer Shipment Header"; TransferHeader: Record "Transfer Header")
    var
        InvSetup: Record "Inventory Setup";
    begin
        InvSetup.Get();
        if InvSetup."Posted Transfer Shpt. Nos." = TransferHeader."No. Series" then
            TransferShipmentHeader."No." := TransferHeader."No.";
    end;
}