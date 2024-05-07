codeunit 50091 HISDocumentCaptureIntegration
{
    local procedure GetPostingGroupsFromPurchOrder(PurchaseHeaderVar: Record "Purchase Header"; DCDocNoPar: Code[20]);
    var
        PurchDocMatchLoc: Record "CDC Purch. Doc. Match";
        PurchOrderHeaderLoc: Record "Purchase Header";
    begin
        // find related purchase order and copy posting groups if it does not match with new created fields
        PurchDocMatchLoc.SetRange("Document No.", DCDocNoPar);
        PurchDocMatchLoc.SetRange("Purch. Doc. Type", PurchDocMatchLoc."Purch. Doc. Type"::Order);
        if PurchDocMatchLoc.FindFirst() then begin
            PurchOrderHeaderLoc.Get(PurchaseHeaderVar."Document Type"::Order, PurchDocMatchLoc."Purch. Doc. No.");
            if PurchOrderHeaderLoc."Gen. Bus. Posting Group" <> PurchaseHeaderVar."Gen. Bus. Posting Group" then
                PurchaseHeaderVar.Validate("Gen. Bus. Posting Group", PurchOrderHeaderLoc."Gen. Bus. Posting Group");

            if PurchOrderHeaderLoc."VAT Bus. Posting Group" <> PurchaseHeaderVar."VAT Bus. Posting Group" then
                PurchaseHeaderVar.Validate("VAT Bus. Posting Group", PurchOrderHeaderLoc."VAT Bus. Posting Group");
        end;
    end;

    local procedure IsDocumentOrderConfirmation(DocNoPar: Code[20]): Boolean
    var
        DocumentLoc: Record "CDC Document";
    begin
        if not DocumentLoc.Get(DocNoPar) then
            exit(false);
        exit(IsDocumentOrderConfirmationByDoc(DocumentLoc));
    end;

    local procedure IsDocumentOrderConfirmationByDoc(DocumentPar: Record "CDC Document"): Boolean
    var
        DCDocumentCategoryLoc: Record "CDC Document Category";
    begin
        if not DCDocumentCategoryLoc.Get(DocumentPar."Document Category Code") then
            exit(false);

        exit(DCDocumentCategoryLoc."HISDocument Type" = Enum::HISCDCDocumentType::OrderConfirmation);
    end;

    local procedure SetPurchOrderTypeBeforeStep2(var ToMatchPurchaseHeader: Record "Purchase Header"; var CDCDocument: Record "CDC Document");
    var
        PurchDocMatchLoc: Record "CDC Purch. Doc. Match";
        OrderPurchaseHeader: Record "Purchase Header";
    begin
        PurchDocMatchLoc.SetRange("Document No.", CDCDocument."No.");
        if PurchDocMatchLoc.FindFirst() then
            if OrderPurchaseHeader.Get(Enum::"Sales Document Type"::Order, PurchDocMatchLoc."Purch. Doc. No.") then begin
                if OrderPurchaseHeader.KVSKBAPurchaseOrderType <> '' then
                    ToMatchPurchaseHeader.KVSKBAPurchaseOrderType := OrderPurchaseHeader.KVSKBAPurchaseOrderType;
                ToMatchPurchaseHeader."Purchaser Code" := OrderPurchaseHeader."Purchaser Code";
                ToMatchPurchaseHeader."KVSPSAJob No." := OrderPurchaseHeader."KVSPSAJob No.";
                ToMatchPurchaseHeader.Validate("Responsibility Center", OrderPurchaseHeader."Responsibility Center");
            end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"CDC Purch. Doc. - Management", OnCalculateMatchedQtyOnAfterSetFilter, '', true, false)]
    local procedure AddDocumentTypeFilterPurchDocManagementOnCalculateMatchedQtyOnAfterSetFilter(DCDocumentNo: Code[20]; MatchedToDocType: Option Receipt,"Return Shipment","Order","Return Order"; MatchedToDocNo: Code[20]; MatchedToLineNo: Integer; ForDCDocOnly: Boolean; var PurchDocMatch: Record "CDC Purch. Doc. Match")
    var
        OrderConfirmationMgt: Codeunit HISSingleInstDocCaptOrderConf;
    begin
        if DCDocumentNo <> '' then begin
            if IsDocumentOrderConfirmation(DCDocumentNo) then
                PurchDocMatch.SetRange("HISDocument Type", Enum::HISCDCDocumentType::OrderConfirmation)
            else
                PurchDocMatch.SetRange("HISDocument Type", Enum::HISCDCDocumentType::Default);
            exit;
        end;

        if OrderConfirmationMgt.GetIsAutoMatchForOrderConfirmation() then
            PurchDocMatch.SetRange("HISDocument Type", Enum::HISCDCDocumentType::OrderConfirmation)
        else
            PurchDocMatch.SetRange("HISDocument Type", Enum::HISCDCDocumentType::Default);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"CDC Purch. Doc. - Management", OnAfterSetPurchLineFilters, '', true, false)]
    local procedure AllowMatchForReceivedPurchLinesPurchDocMgtOnAfterSetPurchLineFilters(Document: Record "CDC Document"; var PurchLine: Record "Purchase Line")
    var
        HISOrderConfirmMgt: Codeunit HISSingleInstDocCaptOrderConf;
    begin
        HISOrderConfirmMgt.SetIsAutoMatchForOrderConfirmation(false);
        if not IsDocumentOrderConfirmation(Document."No.") then
            exit;

        PurchLine.SetRange("Outstanding Quantity");
        HISOrderConfirmMgt.ClearManualMatchVariables();
        HISOrderConfirmMgt.SetIsAutoMatchForOrderConfirmation(true);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"CDC Purch. Doc. - Management", OnAfterSetFiltersAutoMatchOpenPurchDocument, '', false, false)]
    local procedure AllowRequireReceiveMatchesPurchDocMgtOnAutoMatchOpenPurchDocAllowReceiveRequired(Document: Record "CDC Document"; var Stop: Boolean)
    begin
        if IsDocumentOrderConfirmationByDoc(Document) then
            Stop := true;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"CDC Purch. Doc. - Management", OnBeforeFindOpenPurchLines, '', true, false)]
    local procedure AllowRequireReceiveMatchesPurchDocMgtOnFindOpenPurchLinesAllowReceiveRequired(DocumentNo: Code[20]; var PurchLine: Record "Purchase Line"; PurchDocType: Option Receipt,"Return Shipment","Order","Return Order"; var IsHandled: Boolean)
    begin
        if IsDocumentOrderConfirmation(DocumentNo) then
            IsHandled := true;
    end;

    [EventSubscriber(ObjectType::Table, Database::"CDC Purch. Doc. Match", OnBeforeInsertEvent, '', true, false)]
    local procedure CheckAndUpdatePurchDocMatchForOrderConfirmationPurchDocMatchOnInsert(var Rec: Record "CDC Purch. Doc. Match"; RunTrigger: Boolean)
    var
        DocumentLoc: Record "CDC Document";
        PurchLineForManuallMatch: Record "Purchase Line";
        PurchDocMgtLoc: Codeunit "CDC Purch. Doc. - Management";
        HISOrderConfirmMgt: Codeunit HISSingleInstDocCaptOrderConf;
        IsOrderConfirmationLoc: Boolean;
    begin
        if Rec.IsTemporary then
            exit;
        if not DocumentLoc.Get(Rec."Document No.") then
            exit;
        IsOrderConfirmationLoc := IsDocumentOrderConfirmationByDoc(DocumentLoc);

        // Forbid Match to anything of order confirmations with anything that's not an order
        if IsOrderConfirmationLoc then
            Rec.TestField("Purch. Doc. Type", Rec."Purch. Doc. Type"::Order); // Enforce error

        // Update Document Type
        if IsOrderConfirmationLoc then
            Rec."HISDocument Type" := Enum::HISCDCDocumentType::OrderConfirmation;

        // Update Line No. for manual matches
        if HISOrderConfirmMgt.GetManualPurchDocMatchLineNo() = 0 then
            exit;

        HISOrderConfirmMgt.GetPurchLineForManuallMatch(PurchLineForManuallMatch);

        if IsOrderConfirmationLoc and
          (Rec."Purch. Doc. Type" = Rec."Purch. Doc. Type"::Order) and
          (Rec."Document Line No." = 0) and
          (Rec."Purch. Doc. No." = PurchLineForManuallMatch."Document No.") and
          (Rec."Purch. Line No." = PurchLineForManuallMatch."Line No.")
        then begin
            Rec."Document Line No." := HISOrderConfirmMgt.GetManualPurchDocMatchLineNo();
            Rec."Direct Unit Cost" := PurchDocMgtLoc.GetLineUnitCost(DocumentLoc, Rec."Document Line No.");
            Rec."Line Discount %" := PurchDocMgtLoc.GetLineDiscPct(DocumentLoc, Rec."Document Line No.");
            Rec.Quantity := PurchDocMgtLoc.GetLineQuantity(DocumentLoc, Rec."Document Line No.");
        end;

        HISOrderConfirmMgt.ClearManualMatchVariables();
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"CDC Purch. - Register", OnBeforeModifyPurchHeader, '', false, false)]
    local procedure FillHISFieldsAndGetDataFromOrdereforeModifyPurchHeader(var PurchaseHeader: Record "Purchase Header"; var Document: Record "CDC Document")
    begin
        PurchaseHeader."HISOrigin E-Mail Date" := Document."E-Mail Date";
        PurchaseHeader."HISOrigin E-Mail Subject" := CopyStr(Document."E-Mail Subject", 1, MaxStrLen(PurchaseHeader."HISOrigin E-Mail Subject"));

        SetPurchOrderTypeBeforeStep2(PurchaseHeader, Document);

        if PurchaseHeader."Document Type" = Enum::"Purchase Document Type"::Invoice then
            GetPostingGroupsFromPurchOrder(PurchaseHeader, Document."No.");
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"CDC Purch. Doc. - Management", OnAfterCalculateMatchedQuantity, '', true, false)]
    local procedure MatchFullQtyPurchDocMgtOnUpdateMatchedQuanitityAfterAutoCalcMatchedQuantity(var Document: Record "CDC Document"; PurchLine: Record "Purchase Line"; var MatchedQuantity: Decimal; MatchedToQuantity: Decimal; QtyAvailableOnMatchedToLine: Decimal; TotalMatchedQty: Decimal; PrevMatchedQty: Decimal)
    begin
        if not IsDocumentOrderConfirmationByDoc(Document) then
            exit;

        MatchedQuantity := MatchedQuantity - QtyAvailableOnMatchedToLine + MatchedToQuantity;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"CDC Purch. Doc. - Management", OnBeforeShowMessages, '', true, false)]
    local procedure SupressToleranceMessagesForOrderConfirmationPurchDocMgtOnBeforeShowToleranceWarnings(Document: Record "CDC Document"; Template: Record "CDC Template"; var ShowTelerenceMsg: Boolean; var ShowRequireReceiveMsg: Boolean; var ShowPOFullyReceivedMsg: Boolean; var ShowNoReceiptExistMsg: Boolean; var ShowReturnShptExistMsg: Boolean; var ShowPOFullyReceivedAndInvoiMsg: Boolean)
    begin
        if not IsDocumentOrderConfirmation(Document."No.") then
            exit;

        ShowTelerenceMsg := false;
        ShowRequireReceiveMsg := false;
        ShowPOFullyReceivedMsg := false;
        ShowNoReceiptExistMsg := false;
        ShowReturnShptExistMsg := false;
        ShowPOFullyReceivedAndInvoiMsg := false;
    end;

    // ToDo : Missing Event
    // [EventSubscriber(ObjectType::Codeunit, 6085709, 'OnFindOpenPurchLinesCalcAvailableQty', '', true, false)]
    // local procedure MatchFullQtyPurchDocMgtOnFindOpenPurchLinesCalcAvailableQty(DocumentNo: Code[20]; var PurchLine: Record "Purchase Line"; var AvailableQty: Decimal)
    // begin
    //     if not IsDocumentOrderConfirmation(DocumentNo) then
    //         exit;

    //     AvailableQty := AvailableQty - PurchLine."Outstanding Quantity" + PurchLine.Quantity;
    // end;
    // ToDo : Missing Event

    // [EventSubscriber(ObjectType::Codeunit, 6085709, 'OnAfterSetFiltersAutoMatchOpenPurchDoc', '', true, false)]
    // local procedure AllowMatchForReceivedPurchLinesPurchDocMgtOnAfterSetFiltersAutoMatchOpenPurchDoc(Document: Record "CDC Document"; DocumentLine: Record "CDC Temp. Document Line" temporary; Template: Record "CDC Template"; OrderNo: Code[20]; PurchDocType: Option Receipt,"Return Shipment","Order","Return Order"; var PurchLine: Record "Purchase Line"; var Stop: Boolean)
    // begin
    //     if not IsDocumentOrderConfirmation(Document."No.") then
    //         exit;

    //     PurchLine.SetRange("Outstanding Quantity");
    // end;

    // ToDo : GetPurchLinesMatchedQty
    // [EventSubscriber(ObjectType::Codeunit, 6085709, 'OnAfterCalcAvailMatchQtyAutoMatchOpenPurchDoc', '', true, false)]
    // local procedure MatchFullQtyPurchDocMgtOnAfterCalcAvailMatchQtyAutoMatchOpenPurchDoc(Document: Record "CDC Document"; DocumentLine: Record "CDC Temp. Document Line" temporary; Template: Record "CDC Template"; PurchLine: Record "Purchase Line"; var AvailableMatchQty: Decimal)
    // var
    //     PurchDocManagementLoc: Codeunit "CDC Purch. Doc. - Management";
    // begin
    //     if not IsDocumentOrderConfirmationByDoc(Document) then
    //         exit;

    //     if PurchDocManagementLoc.GetPurchLineMatchedQty(PurchLine) = 0 then begin
    //         // First match -> we'll allow overdelivery undefinetely
    //         AvailableMatchQty := 2000000000;
    //     end else begin
    //         // Successive match -> we'll allod match till the fully original order qty is reached
    //         AvailableMatchQty := AvailableMatchQty - PurchLine."Outstanding Quantity" + PurchLine.Quantity;
    //     end;
    // end;
    // ToDo : Missing Event
    // [EventSubscriber(ObjectType::Codeunit, 6085709, 'OnUpdateMatchedQuantityBeforeCheckOvermatch', '', true, false)]
    // local procedure AllowManualOverMatchPurchDocMgtOnUpdateMatchedQuantityBeforeCheckOvermatch(var Document: Record "CDC Document"; PurchLine: Record "Purchase Line"; MatchedToQuantity: Decimal; QtyAvailableOnMatchedToLine: Decimal; TotalMatchedQty: Decimal; PrevMatchedQty: Decimal; var Handled: Boolean)
    // begin
    //     if MatchedToQuantity = 0 then
    //         exit;
    //     if not IsDocumentOrderConfirmationByDoc(Document) then
    //         exit;

    //     Handled := true;

    //     SelectLineNoForManualOrderMatch(Document, PurchLine);
    // end;

    // ToDo : Missing Event Parameter
    // [EventSubscriber(ObjectType::Codeunit, 6085705, 'OnBeforeValidateAmtAccounts', '', true, false)]
    // local procedure SupressAmtAccountValidationPurchDocValidationOnBeforeValidateAmtAccounts(var Document: Record "CDC Document"; Template: Record "CDC Template"; var IsValid: Boolean; var IsHandled: Boolean)
    // begin
    //     if not IsDocumentOrderConfirmationByDoc(Document) then
    //         exit;

    //     IsValid := true;
    //     IsHandled := true;
    // end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"CDC Purch. Doc. - Management", OnAfterAutoMatch, '', true, false)]
    local procedure UpdateSingleInstanceVariablesPurchDocManagementOnAfterAutoMatch(var Document: Record "CDC Document")
    var
        HISOrderConfirmMgt: Codeunit HISSingleInstDocCaptOrderConf;
    begin
        HISOrderConfirmMgt.SetIsAutoMatchForOrderConfirmation(false);
    end;
    // ToDo : Missing Event
    // [EventSubscriber(ObjectType::Codeunit, 6085709, 'OnCheckMatchedToQtyAfterSetFilterPurchDocMatch', '', true, false)]
    // local procedure ExcludeOrderConfirmationMatchPurchDocManagementOnCheckMatchedToQtyAfterSetFilterPurchDocMatch(PurchaseLine: Record "Purchase Line"; OnTrigger: Option OnDelete,OnValidateQty; var PurchDocMatch: Record "CDC Purch. Doc. Match")
    // begin
    //     PurchDocMatch.SetRange("HISDocument Type", PurchDocMatch."HISDocument Type"::Default);
    // end;
}