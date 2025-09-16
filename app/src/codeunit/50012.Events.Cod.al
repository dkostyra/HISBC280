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
                if SalesLine.FindSet() then
                    repeat
                        // SalesHeader Daten setzen
                        //  SalesHead := SalesLine.GetSalesHeader();
                        //  SalesHead.SetHideValidationDialog(true);
                        //  if JobPaymentPlanningEntry."HISCustomer Reference No." <> '' then
                        //      if (SalesHead."Your Reference" = '') then
                        //          SalesHead."Your Reference" := JobPaymentPlanningEntry."HISCustomer Reference No.";
                        //  if (JobPaymentPlanningEntry."HISDate of Invoice" <> 0D) then begin
                        //      SalesHead."KVSPSAEfficiency Period" := Format(JobPaymentPlanningEntry."HISDate of Invoice");
                        //      SalesHead.Validate("Posting Date", JobPaymentPlanningEntry."HISDate of Invoice");
                        //      SalesHead.Validate("Document Date", Today());
                        //  end;
                        //  SalesHead.Modify(false);

                        if JobPaymentPlanningEntry."HISCustomer Reference No." <> '' then
                            if (SalesHeader."Your Reference" = '') then
                                SalesHeader."Your Reference" := JobPaymentPlanningEntry."HISCustomer Reference No.";

                        if (JobPaymentPlanningEntry."Invoice Date (Planned)" <> 0D) then begin
                            SalesHeader."KVSPSAEfficiency Period" := Format(JobPaymentPlanningEntry."Invoice Date (Planned)");
                            SalesHeader.Validate("Posting Date", JobPaymentPlanningEntry."Invoice Date (Planned)");
                            SalesHeader.Validate("Document Date", Today());
                        end;
                        SalesHeader.Modify(false);

                        SalesLine.SetHideValidationDialog(true);
                        SalesLine."HISCustomer Reference" := JobPaymentPlanningEntry."HISCustomer Reference No.";
                        if (JobPaymentPlanningEntry."Invoice Date (Planned)" <> 0D) then
                            SalesLine."Posting Date" := JobPaymentPlanningEntry."Invoice Date (Planned)";
                        SalesLine.Modify(false);
                    until SalesLine.Next() = 0;
            until JobPaymentPlanningEntry.Next() = 0;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", OnAfterInitNoSeries, '', false, false)]
    local procedure "Purchase Header_OnAfterInitNoSeries"(var PurchHeader: Record "Purchase Header"; xPurchHeader: Record "Purchase Header")
    var
        PurchSetup: Record "Purchases & Payables Setup";
    begin
        if PurchHeader."KVSADVAdvance Document Type" <> PurchHeader."KVSADVAdvance Document Type"::" " then begin
            PurchSetup.get();
            case PurchHeader."Document Type" of
                PurchHeader."Document Type"::Invoice:
                    PurchHeader."No. Series" := PurchSetup."HISAdvance Invoice Nos.";
                PurchHeader."Document Type"::"Credit Memo":
                    PurchHeader."No. Series" := PurchSetup."HISAdvance Credit Memo Nos.";
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Time Sheet Management", OnBeforeTimeSheetDetailInsert, '', false, false)]
    local procedure "Time Sheet Management_OnBeforeTimeSheetDetailInsert"(var ToTimeSheetDetail: Record "Time Sheet Detail"; FromTimeSheetDetail: Record "Time Sheet Detail"; var IsHandled: Boolean)
    begin
        // Keine Details (=Stunden) von verhigem Arbeitszeitnachweis kopieren
        IsHandled := true;
    end;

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
        if JobPaymentPlanningEntry."Invoice Date (Planned)" <> 0D then
            SalesLine."Posting Date" := JobPaymentPlanningEntry."Invoice Date (Planned)";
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

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Quote to Order", OnAfterOnRun, '', false, false)]
    local procedure OnAfterOnRun(var SalesHeader: Record "Sales Header"; var SalesOrderHeader: Record "Sales Header")
    begin
        SalesOrderHeader."HISFinish Entry" := false;
        SalesOrderHeader.Modify();
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::KVSPSAAdvancePaymentPlanMgt, KVSPSAOnBeforeModifySalesHeader, '', false, false)]
    local procedure KVSPSAOnBeforeModifySalesHeader(JobPaymentPlanningEntry: Record KVSPSAJobPaymentPlanningEntry; var SalesHeader: Record "Sales Header")
    begin
        SalesHeader.Validate("Posting Date", WorkDate());
        SalesHeader."KVSPSAEfficiency Period" := Format(SalesHeader."Posting Date");
    end;
}