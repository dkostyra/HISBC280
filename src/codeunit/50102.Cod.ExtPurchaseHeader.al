codeunit 50102 "HISExt. Purchase Header"
{
    var
        HISManagement: Codeunit "HIS Management";
        C_HISNoDeletionReleasedPurchOrderErr: Label 'It is not allowed to delete released Purchase Orders.';

    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", 'OnBeforeDeleteEvent', '', false, false)]
    local procedure CheckPurchOrderStatusBeforeDeletePurchaseHeader(var Rec: Record "Purchase Header"; RunTrigger: Boolean)
    begin
        if not RunTrigger then
            exit;

        // HIS073.DAKO++
        if Rec."Document Type" = Rec."Document Type"::Order then
            if not HISManagement.CheckPurchOrderStatusOnDelete(Rec) then
                Error(C_HISNoDeletionReleasedPurchOrderErr);
        // HIS073.DAKO--
    end;
    // ToDo : ECM Integration
    // [EventSubscriber(ObjectType::Table, 38, 'OnAfterValidateEvent', 'Buy-from Vendor No.', false, false)]
    // local procedure ReindexECMDocAfterValidateBuyFromVendorNoInPurchaseHeader(var Rec: Record "Purchase Header"; var xRec: Record "Purchase Header"; CurrFieldNo: Integer)
    // begin
    //     if xRec."Buy-from Vendor No." <> '' then begin
    //         if xRec."Buy-from Vendor No." <> Rec."Buy-from Vendor No." then begin
    //             ReIndexEcmDocs(Rec, xRec);
    //         end;
    //     end;
    // end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", 'OnAfterValidateEvent', 'Pay-to Vendor No.', false, false)]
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

        Rec."Purchaser Code" := HISManagement.GetPurchaserFromUserID(UserId);
        Rec."Assigned User ID" := UserId;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", 'OnAfterValidateEvent', 'Requested Receipt Date', false, false)]
    local procedure FillReceiptNotLaterThanAfterValidateRequestedReceiptDate(var Rec: Record "Purchase Header"; var xRec: Record "Purchase Header"; CurrFieldNo: Integer)
    begin
        // HIS399.DAKO++
        Rec.Validate("HISReceipt not later than", Rec."Requested Receipt Date");
        // HIS399.DAKO--
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", 'OnAfterInitRecord', '', false, false)]
    local procedure GetDefaultPurchaseOrderTypeAfterInitRecordInPurchaseHeader(var PurchHeader: Record "Purchase Header")
    var
        PurchasesPayablesSetupLoc: Record "Purchases & Payables Setup";
    begin
        PurchasesPayablesSetupLoc.Get();
        if PurchasesPayablesSetupLoc."HISInitial Purchase Order Type" <> '' then
            PurchHeader.KVSKBAPurchaseOrderType := PurchasesPayablesSetupLoc."HISInitial Purchase Order Type";
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", 'OnAfterTransferSavedFields', '', false, false)]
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
    end;

    // ToDo : ECM Integration

    // local procedure ReIndexEcmDocs(PurchaseHeader: Record "Purchase Header"; xRec: Record "Purchase Header")
    // var
    //     QtyLoc: Integer;
    //     AnswerLoc: Boolean;
    //     OldVendorNoLoc: Code[20];
    //     NewVendorNoLoc: Code[20];
    //     DocumentNoLoc: Code[20];
    //     exBelegNoLoc: Code[35];
    //     countDocsChanged: Integer;
    //     categoryLoc: Text;
    //     ArchPostedDocperNASLoc: Codeunit "Arch. Posted Doc. per NAS";
    // begin
    //     OldVendorNoLoc := xRec."Buy-from Vendor No.";
    //     NewVendorNoLoc := PurchaseHeader."Buy-from Vendor No.";
    //     DocumentNoLoc := PurchaseHeader."No.";

    //     if not Confirm(ChangeVendorInDMSQst, false, OldVendorNoLoc, NewVendorNoLoc, DocumentNoLoc) then begin
    //         exit;
    //     end;

    //     ArchPostedDocperNASLoc.ReIndexEcmDocs(xRec, PurchaseHeader, countDocsChanged, QtyLoc, OldVendorNoLoc, NewVendorNoLoc);

    //     Message(SuccessDocChangesMsg, countDocsChanged, QtyLoc);
    // end;

    procedure CheckPostingGroupsForInvoice(pPurchHeader: Record "Purchase Header")
    var
        Relation: Record "CDC Purchase Line Relationship";
        OrderHeader: Record "Purchase Header";
        InvoiceLine: Record "Purchase Line";
        OrderLine: Record "Purchase Line";
    begin
        // HIS218.DAKO++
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
        // HIS218.DAKO--
    end;

    procedure RemoveBarcode(var PurchaseHeaderVar: Record "Purchase Header")
    var
        C_ECM_DeleteDocInECMMsg: Label 'Attention: The wrong achrchived Dokument has to be deleted out of the ECM.';
        C_ECMDeleteBarcodeQst: Label 'Document has been archived already. With a wrong Bar code the reference to the archive is lost. Do you really want to delete the Bar code?';
    begin
        // START ECM001.stw
        if PurchaseHeaderVar."HISArchived ECM" then
            if Confirm(C_ECMDeleteBarcodeQst, true) then begin
                PurchaseHeaderVar.HISBarcode := '';
                PurchaseHeaderVar."HISArchived ECM" := false;
                Message(C_ECM_DeleteDocInECMMsg);
            end;
        // STOP ECM001.stw
    end;
    // ToDo : ECM Integration
    // procedure BarCodeArchive(var PurchaseHeaderVar: Record "Purchase Header")
    // var
    //     ECMBridgeSetupLoc: Record "ECMBridge Setup";
    //     ECMManagementLoc: Codeunit "HISECM Management";
    // begin
    //     // START ECM001.stw
    //     ECMBridgeSetupLoc.Get;
    //     if PurchaseHeaderVar."Document Type" = PurchaseHeaderVar."Document Type"::"Credit Memo" then
    //         ECMManagementLoc.CreateBarcodeFlagIncDoc(PurchaseHeaderVar.HISBarcode, PurchaseHeaderVar.TableName, PurchaseHeaderVar.GetPosition(false), ECMBridgeSetupLoc.FieldMapCrMemoIncDoc)
    //     else
    //         ECMManagementLoc.CreateBarcodeFlagIncDoc(PurchaseHeaderVar.HISBarcode, PurchaseHeaderVar.TableName, PurchaseHeaderVar.GetPosition(false), ECMBridgeSetupLoc.FieldMapInvIncDoc);
    //     PurchaseHeaderVar."HISArchived ECM" := true;
    //     PurchaseHeaderVar.Modify(false);
    //     // STOP ECM001.stw
    // end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Purchase Document", 'OnBeforeManualReleasePurchaseDoc', '', false, false)]
    local procedure ArchivePurchDocOnBeforeManualRelease(var PurchaseHeader: Record "Purchase Header"; PreviewMode: Boolean)
    var
        PurchSetup: Record "Purchases & Payables Setup";
        ArchiveManagement: Codeunit ArchiveManagement;
        LogInteraction: Boolean;
    begin
        // HIS.DAKO++
        if PreviewMode then
            exit;
        PurchSetup.Get();
        if PurchSetup."HISArchive Order on Release" then
            ArchiveManagement.StorePurchDocument(PurchaseHeader, LogInteraction);
        // HIS.DAKO--
    end;
}
