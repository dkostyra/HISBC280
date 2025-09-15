codeunit 50102 "HISExt. Purchase Header"
{
    var
        HISManagement: Codeunit HISManagement;
        C_HISNoDeleteAllowedOnRespCenterErr: Label 'Yore not allowed to delete this record because  %1 is out of your Responsibility';
        C_HISNoDeletionReleasedPurchOrderErr: Label 'It is not allowed to delete released Purchase Orders.';

    procedure CheckPostingGroupsForInvoice(pPurchHeader: Record "Purchase Header")
    var
        Relation: Record "CDC Purchase Line Relationship";
        OrderHeader: Record "Purchase Header";
        InvoiceLine: Record "Purchase Line";
        OrderLine: Record "Purchase Line";
    begin
        if pPurchHeader."Document Type" <> pPurchHeader."Document Type"::Invoice then
            exit;

        InvoiceLine.SetRange("Document Type", pPurchHeader."Document Type");
        InvoiceLine.SetRange("Document No.", pPurchHeader."No.");
        if InvoiceLine.FindSet() then
            repeat
                Relation.Reset();
                if Relation.Get(InvoiceLine."Document Type", InvoiceLine."Document No.", InvoiceLine."Line No.") then
                    if OrderHeader.Get(Relation."Related Document Type", Relation."Related Document No.") then begin
                        if pPurchHeader."Gen. Bus. Posting Group" <> OrderHeader."Gen. Bus. Posting Group" then
                            pPurchHeader.TestField("Gen. Bus. Posting Group", OrderHeader."Gen. Bus. Posting Group");
                        if OrderLine.Get(Relation."Related Document Type", Relation."Related Document No.", Relation."Related Line No.") then begin
                            OrderLine.TestField("Gen. Prod. Posting Group", InvoiceLine."Gen. Prod. Posting Group");
                            OrderLine.TestField("Gen. Bus. Posting Group", InvoiceLine."Gen. Bus. Posting Group");
                        end;
                    end;
            until InvoiceLine.Next() = 0;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Purchase Document", OnBeforeManualReleasePurchaseDoc, '', false, false)]
    local procedure ArchivePurchDocOnBeforeManualRelease(var PurchaseHeader: Record "Purchase Header"; PreviewMode: Boolean)
    var
        PurchSetup: Record "Purchases & Payables Setup";
        ArchiveManagement: Codeunit ArchiveManagement;
        LogInteraction: Boolean;
    begin
        if PreviewMode then
            exit;
        PurchSetup.Get();
        if PurchSetup."HISArchive Order on Release" then
            ArchiveManagement.StorePurchDocument(PurchaseHeader, LogInteraction);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", OnBeforeDeleteEvent, '', false, false)]
    local procedure CheckPurchOrderStatusBeforeDeletePurchaseHeader(var Rec: Record "Purchase Header"; RunTrigger: Boolean)
    var
        UserSetupMgt: Codeunit "User Setup Management";

    begin
        if not RunTrigger then
            exit;
        if Rec."Document Type" = Rec."Document Type"::Order then
            if not HISManagement.CheckPurchOrderStatusOnDelete(Rec) then
                Error(C_HISNoDeletionReleasedPurchOrderErr);
        if not UserSetupMgt.CheckRespCenter(1, Rec."Responsibility Center") then
            Error(
                C_HISNoDeleteAllowedOnRespCenterErr,
                Rec."Responsibility Center");
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", OnAfterValidateEvent, "Requested Receipt Date", false, false)]
    local procedure FillReceiptNotLaterThanAfterValidateRequestedReceiptDate(var Rec: Record "Purchase Header"; var xRec: Record "Purchase Header"; CurrFieldNo: Integer)
    begin
        Rec.Validate("HISReceipt not later than", Rec."Requested Receipt Date");
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", OnUpdatePurchLinesByChangedFieldName, '', false, false)]
    local procedure FillReceiptNotLaterThanOnUpdatePurchLinesByChangedFieldName(ChangedFieldNo: Integer; var PurchLine: Record "Purchase Line"; PurchHeader: Record "Purchase Header")
    begin
        case ChangedFieldNo of
            PurchHeader.FieldNo("HISReceipt not later than"):
                if PurchLine."No." <> '' then
                    PurchLine.Validate("HISReceipt not later than", PurchHeader."HISReceipt not later than");
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", OnAfterInitRecord, '', false, false)]
    local procedure GetDefaultPurchaseOrderTypeAfterInitRecordInPurchaseHeader(var PurchHeader: Record "Purchase Header")
    var
        PurchasesPayablesSetupLoc: Record "Purchases & Payables Setup";
    begin
        PurchasesPayablesSetupLoc.Get();
        if PurchasesPayablesSetupLoc."HISInitial Purchase Order Type" <> '' then
            PurchHeader.KVSKBAPurchaseOrderType := PurchasesPayablesSetupLoc."HISInitial Purchase Order Type";
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", OnAfterValidateEvent, "Pay-to Vendor No.", false, false)]
    local procedure GetPurchaserAfterValidatePayToVendorNoInPurchaseHeader(var Rec: Record "Purchase Header"; var xRec: Record "Purchase Header"; CurrFieldNo: Integer)
    var
        PurchasesPayablesSetupLoc: Record "Purchases & Payables Setup";
    begin
        if Rec."Purchaser Code" = '' then
            exit;

        if not (Rec."Document Type" in [Rec."Document Type"::Order, Rec."Document Type"::Quote]) then
            exit;
        PurchasesPayablesSetupLoc.Get();
        if not PurchasesPayablesSetupLoc.HISSetPurchaserinPurchDoc then
            exit;

        Rec."Purchaser Code" := HISManagement.GetPurchaserFromUserID();
#pragma warning disable AA0139
        Rec."Assigned User ID" := UserId;
#pragma warning restore AA0139
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", OnAfterRecreatePurchLine, '', false, false)]
    local procedure ResetDescriptionOnAfterRecreatePurchLine(var PurchLine: Record "Purchase Line"; var TempPurchLine: Record "Purchase Line" temporary; var PurchaseHeader: Record "Purchase Header")
    var
        SingleInstanceManagement: Codeunit HISSingleInstanceManagement;

    begin
        // Need to be done on after insert of PurchLine as no event with PurchHeader is available before
        if PurchaseHeader.GetKeepDescription() then begin
            PurchLine.Description := TempPurchLine.Description;
            PurchLine."Description 2" := TempPurchLine."Description 2";
        end;
        PurchLine.Validate("Direct Unit Cost", TempPurchLine."Direct Unit Cost");
        PurchLine."Vendor Item No." := TempPurchLine."Vendor Item No.";
        PurchLine.Modify();

        SingleInstanceManagement.RestoreCDCRelation(TempPurchLine, PurchLine);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", OnAfterRecreatePurchLines, '', false, false)]
    local procedure ResetKeepDescriptionOnAfterRecreatePurchLines(var PurchaseHeader: Record "Purchase Header")
    var
        SingleInstanceManagement: Codeunit HISSingleInstanceManagement;
    begin
        PurchaseHeader.SetKeepDescription(false);
        SingleInstanceManagement.ClearCDCRelations();
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", OnRecreatePurchLinesOnAfterValidateType, '', false, false)]
    local procedure ResetPriceOriginOnRecreatePurchLinesOnAfterValidateType(var PurchaseLine: Record "Purchase Line"; TempPurchaseLine: Record "Purchase Line" temporary)
    begin
        PurchaseLine.KVSKBAPriceOrigin := TempPurchaseLine.KVSKBAPriceOrigin;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", OnRecreateTempPurchLinesOnAfterTempPurchLineInsert, '', false, false)]
    local procedure SaveCDCRelationToSingleInstance(var PurchaseLine: Record "Purchase Line")
    var
        SingleInstanceManagement: Codeunit HISSingleInstanceManagement;
    begin
        SingleInstanceManagement.SaveCDCRelation(PurchaseLine);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", OnRecreatePurchLinesOnBeforeConfirm, '', false, false)]
    local procedure SetKeepDescriptionOnRecreatePurchLinesOnBeforeConfirm(var PurchaseHeader: Record "Purchase Header"; HideValidationDialog: Boolean)
    var
        ResetDescriptionQst: Label 'Do you want to reset the descriptions to the default values?', Comment = 'Wollen Sie die Beschreibung auf die Standardwerte zurücksetzen?';
    begin
        if PurchaseHeader.IsTemporary then
            exit;
        // Need to be done before standard confirm as no other event is available
        if HideValidationDialog then
            PurchaseHeader.SetKeepDescription(false)
        else
            PurchaseHeader.SetKeepDescription(not Confirm(ResetDescriptionQst, false));
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", OnAfterTransferSavedFields, '', false, false)]
    local procedure TransferJobFieldsAfterTransferSavedFields(var DestinationPurchaseLine: Record "Purchase Line"; SourcePurchaseLine: Record "Purchase Line")
    begin
        DestinationPurchaseLine."KVSPSAWork Package Code" := SourcePurchaseLine."KVSPSAWork Package Code";
        DestinationPurchaseLine."KVSPSAPhase Code" := SourcePurchaseLine."KVSPSAPhase Code";
        DestinationPurchaseLine."KVSPSAStep Code" := SourcePurchaseLine."KVSPSAStep Code";
        DestinationPurchaseLine."KVSPSATask Code" := SourcePurchaseLine."KVSPSATask Code";
        DestinationPurchaseLine."KVSPSATo-Do No." := SourcePurchaseLine."KVSPSATo-Do No.";
        DestinationPurchaseLine."KVSPSABudget Line No." := SourcePurchaseLine."KVSPSABudget Line No.";
        DestinationPurchaseLine."KVSPSAWork Type Code" := SourcePurchaseLine."KVSPSAWork Type Code";
        DestinationPurchaseLine."KVSPSAInvoicing Type" := SourcePurchaseLine."KVSPSAInvoicing Type";
        DestinationPurchaseLine."KVSPSAJob Invoicing Qty." := SourcePurchaseLine."KVSPSAJob Invoicing Qty.";
        DestinationPurchaseLine."KVSPSAJob Account No." := SourcePurchaseLine."KVSPSAJob Account No.";

        DestinationPurchaseLine."Requested Receipt Date" := SourcePurchaseLine."Requested Receipt Date";
        DestinationPurchaseLine."Promised Receipt Date" := SourcePurchaseLine."Promised Receipt Date";
        DestinationPurchaseLine."Expected Receipt Date" := SourcePurchaseLine."Expected Receipt Date";
        DestinationPurchaseLine."Planned Receipt Date" := SourcePurchaseLine."Planned Receipt Date";
        DestinationPurchaseLine."HISReceipt not later than" := SourcePurchaseLine."HISReceipt not later than";

        if SourcePurchaseLine."VAT Prod. Posting Group" <> DestinationPurchaseLine."VAT Prod. Posting Group" then
            DestinationPurchaseLine.Validate("VAT Prod. Posting Group", SourcePurchaseLine."VAT Prod. Posting Group");
        DestinationPurchaseLine."Order No." := SourcePurchaseLine."Order No.";
        DestinationPurchaseLine."Order Line No." := SourcePurchaseLine."Order Line No.";
        DestinationPurchaseLine."Receipt No." := SourcePurchaseLine."Receipt No.";
        DestinationPurchaseLine."Receipt Line No." := SourcePurchaseLine."Receipt Line No.";
    end;
}
