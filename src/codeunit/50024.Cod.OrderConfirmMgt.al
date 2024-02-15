codeunit 50024 "HISOrder Confirm. - Mgt"
{
    // ---------------------------------------------------------------
    // KUMAVISION AG
    // ---------------------------------------------------------------
    // No. Date        Dev  ToDo         Description
    // ---------------------------------------------------------------
    // 000 2022-02-16  PSC   HOER46-5    Object created
    // 
    // HINT: Codeunit is SingleInstanceStorage!

    SingleInstance = true;

    trigger OnRun()
    begin
    end;

    var
        LastDocNo: Code[20];
        LastDocIsOrderConfirmation: Boolean;
        ManualPurchDocMatchLineNo: Integer;
        PurchLineForManuallMatch: Record "Purchase Line";
        IsAutoMatchForOrderConfirmation: Boolean;

    local procedure ___Subscriber___()
    begin
    end;

    [EventSubscriber(ObjectType::Table, 6085700, 'OnBeforeInsertEvent', '', true, false)]
    local procedure CheckAndUpdatePurchDocMatchForOrderConfirmationPurchDocMatchOnInsert(var Rec: Record "CDC Purch. Doc. Match"; RunTrigger: Boolean)
    var
        DocumentLoc: Record "CDC Document";
        PurchDocMgtLoc: Codeunit "CDC Purch. Doc. - Management";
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
        if IsOrderConfirmationLoc then begin
            Rec."HISDocument Type" := Rec."HISDocument Type"::"Order Confirmation";
        end;

        // Update Line No. for manual matches
        if ManualPurchDocMatchLineNo = 0 then
            exit;

        if IsOrderConfirmationLoc and
          (Rec."Purch. Doc. Type" = Rec."Purch. Doc. Type"::Order) and
          (Rec."Document Line No." = 0) and
          (Rec."Purch. Doc. No." = PurchLineForManuallMatch."Document No.") and
          (Rec."Purch. Line No." = PurchLineForManuallMatch."Line No.")
        then begin
            Rec."Document Line No." := ManualPurchDocMatchLineNo;
            Rec."Direct Unit Cost" := PurchDocMgtLoc.GetLineUnitCost(DocumentLoc, ManualPurchDocMatchLineNo);
            Rec."Line Discount %" := PurchDocMgtLoc.GetLineDiscPct(DocumentLoc, ManualPurchDocMatchLineNo);
            Rec.Quantity := PurchDocMgtLoc.GetLineQuantity(DocumentLoc, ManualPurchDocMatchLineNo);
        end;

        ClearManualMatchVariables;
    end;

    [EventSubscriber(ObjectType::Codeunit, 6085709, 'OnAfterSetPurchLineFilters', '', true, false)]
    local procedure AllowMatchForReceivedPurchLinesPurchDocMgtOnAfterSetPurchLineFilters(Document: Record "CDC Document"; var PurchLine: Record "Purchase Line"; PurchDocType: Option Receipt,"Return Shipment","Order","Return Order")
    begin
        IsAutoMatchForOrderConfirmation := false;
        if not IsDocumentOrderConfirmation(Document."No.") then
            exit;

        PurchLine.SetRange("Outstanding Quantity");
        ClearManualMatchVariables;
        IsAutoMatchForOrderConfirmation := true;
    end;
    // ToDo : Missing Event
    // [EventSubscriber(ObjectType::Codeunit, 6085709, 'OnFindOpenPurchLinesAllowReceiveRequired', '', true, false)]
    // local procedure AllowRequireReceiveMatchesPurchDocMgtOnFindOpenPurchLinesAllowReceiveRequired(DocumentNo: Code[20]; var PurchLine: Record "Purchase Line"; PurchDocType: Option Receipt,"Return Shipment","Order","Return Order"; var AllowRequireReceive: Boolean)
    // begin
    //     if not IsDocumentOrderConfirmation(DocumentNo) then
    //         exit;

    //     AllowRequireReceive := true;
    // end;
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
    // ToDo : Missing Event
    // [EventSubscriber(ObjectType::Codeunit, 6085709, 'OnAutoMatchOpenPurchDocAllowReceiveRequired', '', true, false)]
    // local procedure AllowRequireReceiveMatchesPurchDocMgtOnAutoMatchOpenPurchDocAllowReceiveRequired(Document: Record "CDC Document"; var PurchLine: Record "Purchase Line"; var AllowRequireReceive: Boolean)
    // begin
    //     if not IsDocumentOrderConfirmationByDoc(Document) then
    //         exit;

    //     AllowRequireReceive := true;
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
    // ToDo : Missing Event
    // [EventSubscriber(ObjectType::Codeunit, 6085709, 'OnUpdateMatchedQuanitityAfterAutoCalcMatchedQuantity', '', true, false)]
    // local procedure MatchFullQtyPurchDocMgtOnUpdateMatchedQuanitityAfterAutoCalcMatchedQuantity(var Document: Record "CDC Document"; PurchLine: Record "Purchase Line"; var MatchedQuantity: Decimal; MatchedToQuantity: Decimal; QtyAvailableOnMatchedToLine: Decimal; TotalMatchedQty: Decimal; PrevMatchedQty: Decimal)
    // begin
    //     if not IsDocumentOrderConfirmationByDoc(Document) then
    //         exit;

    //     MatchedQuantity := MatchedQuantity - QtyAvailableOnMatchedToLine + MatchedToQuantity;
    // end;
    // ToDo : Missing Event
    // [EventSubscriber(ObjectType::Codeunit, 6085709, 'OnBeforeShowToleranceWarnings', '', true, false)]
    // local procedure SupressToleranceMessagesForOrderConfirmationPurchDocMgtOnBeforeShowToleranceWarnings(var Document: Record "CDC Document"; Template: Record "CDC Template"; var ShowTolerenceMsg: Boolean; var ShowRequireReceiveMsg: Boolean; var ShowPOFullyReceivedMsg: Boolean; var ShowNoReceiptExistMsg: Boolean; var ShowReturnShptExistMsg: Boolean; var ShowPOFullyReceivedAndInvoiMsg: Boolean)
    // begin
    //     if not IsDocumentOrderConfirmation(Document."No.") then
    //         exit;

    //     ShowTolerenceMsg := false;
    //     ShowRequireReceiveMsg := false;
    //     ShowPOFullyReceivedMsg := false;
    //     ShowNoReceiptExistMsg := false;
    //     ShowReturnShptExistMsg := false;
    //     ShowPOFullyReceivedAndInvoiMsg := false;
    // end;

    [EventSubscriber(ObjectType::Codeunit, 6085709, 'OnCalculateMatchedQtyOnAfterSetFilter', '', true, false)]
    local procedure AddDocumentTypeFilterPurchDocManagementOnCalculateMatchedQtyOnAfterSetFilter(DCDocumentNo: Code[20]; MatchedToDocType: Option Receipt,"Return Shipment","Order","Return Order"; MatchedToDocNo: Code[20]; MatchedToLineNo: Integer; ForDCDocOnly: Boolean; var PurchDocMatch: Record "CDC Purch. Doc. Match")
    begin
        if DCDocumentNo <> '' then begin
            if IsDocumentOrderConfirmation(DCDocumentNo) then begin
                PurchDocMatch.SetRange("HISDocument Type", PurchDocMatch."HISDocument Type"::"Order Confirmation");
            end else begin
                PurchDocMatch.SetRange("HISDocument Type", PurchDocMatch."HISDocument Type"::Default);
            end;
            exit;
        end;

        if IsAutoMatchForOrderConfirmation then begin
            PurchDocMatch.SetRange("HISDocument Type", PurchDocMatch."HISDocument Type"::"Order Confirmation");
        end else begin
            PurchDocMatch.SetRange("HISDocument Type", PurchDocMatch."HISDocument Type"::Default);
        end;
    end;
    // ToDo : Missing Event Parameter
    // [EventSubscriber(ObjectType::Codeunit, 6085705, 'OnBeforeValidateAmtAccounts', '', true, false)]
    // local procedure SupressAmtAccountValidationPurchDocValidationOnBeforeValidateAmtAccounts(var Document: Record "CDC Document"; Template: Record "CDC Template"; var IsValid: Boolean; var IsHandled: Boolean)
    // begin
    //     if not IsDocumentOrderConfirmationByDoc(Document) then
    //         exit;

    //     IsValid := true;
    //     IsHandled := true;
    // end;

    [EventSubscriber(ObjectType::Codeunit, 6085709, 'OnAfterAutoMatch', '', true, false)]
    local procedure UpdateSingleInstanceVariablesPurchDocManagementOnAfterAutoMatch(var Document: Record "CDC Document")
    begin
        IsAutoMatchForOrderConfirmation := false;
    end;
    // ToDo : Missing Event
    // [EventSubscriber(ObjectType::Codeunit, 6085709, 'OnCheckMatchedToQtyAfterSetFilterPurchDocMatch', '', true, false)]
    // local procedure ExcludeOrderConfirmationMatchPurchDocManagementOnCheckMatchedToQtyAfterSetFilterPurchDocMatch(PurchaseLine: Record "Purchase Line"; OnTrigger: Option OnDelete,OnValidateQty; var PurchDocMatch: Record "CDC Purch. Doc. Match")
    // begin
    //     PurchDocMatch.SetRange("HISDocument Type", PurchDocMatch."HISDocument Type"::Default);
    // end;

    local procedure ___HelperFunctions___()
    begin
    end;

    local procedure IsDocumentOrderConfirmation(DocNoPar: Code[20]): Boolean
    var
        DocumentLoc: Record "CDC Document";
        DCDocumentCategoryLoc: Record "CDC Document Category";
    begin
        if DocNoPar = LastDocNo then
            exit(LastDocIsOrderConfirmation);
        if not DocumentLoc.Get(DocNoPar) then
            exit(false);
        exit(IsDocumentOrderConfirmationByDoc(DocumentLoc));
    end;

    local procedure IsDocumentOrderConfirmationByDoc(DocumentPar: Record "CDC Document"): Boolean
    var
        DCDocumentCategoryLoc: Record "CDC Document Category";
    begin
        if DocumentPar."No." = LastDocNo then
            exit(LastDocIsOrderConfirmation);
        if not DCDocumentCategoryLoc.Get(DocumentPar."Document Category Code") then
            exit(false);

        LastDocNo := DocumentPar."No.";
        LastDocIsOrderConfirmation := DCDocumentCategoryLoc."HISDocument Type" = DCDocumentCategoryLoc."HISDocument Type"::"Order Confirmation";
        exit(LastDocIsOrderConfirmation);
    end;

    local procedure ClearManualMatchVariables()
    begin
        Clear(PurchLineForManuallMatch);
        Clear(ManualPurchDocMatchLineNo);
    end;

    local procedure SelectLineNoForManualOrderMatch(var Document: Record "CDC Document"; PurchLine: Record "Purchase Line")
    var
        TempDocumentLineLoc: Record "CDC Temp. Document Line" temporary;
        PurchDocMatchLoc: Record "CDC Purch. Doc. Match";
        SelectDocCaptLineLoc: Page "HISSelect Doc. Capt. Line";
        MatchingLineNoLoc: Integer;
    begin

        // ToDo : Order Conf Management SelectLineNoForManualOrderMatch
        //     ClearManualMatchVariables;

        //     // Is already matched?
        //     PurchDocMatchLoc.SetRange("Purch. Doc. Type", PurchDocMatchLoc."Purch. Doc. Type"::Order);
        //     PurchDocMatchLoc.SetRange("Purch. Doc. No.", PurchLine."Document No.");
        //     PurchDocMatchLoc.SetRange("Purch. Line No.", PurchLine."Line No.");
        //     PurchDocMatchLoc.SetRange("HISDocument Type", PurchDocMatchLoc."HISDocument Type"::"Order Confirmation");
        //     PurchDocMatchLoc.SetRange("Document No.", Document."No.");
        //     if PurchDocMatchLoc.FindFirst then begin
        //         PurchLineForManuallMatch := PurchLine;
        //         ManualPurchDocMatchLineNo := PurchDocMatchLoc."Document Line No.";
        //         exit;
        //     end;

        //     // Build Document Lines to find the best fitting one
        //     Document.BuildTempLinesTable(TempDocumentLineLoc);
        //     if not TempDocumentLineLoc.FINDSET(TRUE) then
        //         exit;
        //     repeat
        //         TempDocumentLineLoc.UpdateTranslInfo;
        //         TempDocumentLineLoc.Modify(false);
        //     until TempDocumentLineLoc.Next = 0;

        //     // Try to automatically identify the correct document line
        //     PurchLineForManuallMatch := PurchLine;

        //     // Only one line exists
        //     if TempDocumentLineLoc.Count = 1 then begin
        //         TempDocumentLineLoc.FindFirst;
        //         ManualPurchDocMatchLineNo := TempDocumentLineLoc."Line No.";
        //         exit;
        //     end;

        //     // Only one line with matching item exists
        //     TempDocumentLineLoc.SetRange("Translate to Type", PurchLine.Type);
        //     TempDocumentLineLoc.SetRange("Translate to No.", PurchLine."No.");
        //     if TempDocumentLineLoc.Count = 1 then begin
        //         TempDocumentLineLoc.FindFirst;
        //         ManualPurchDocMatchLineNo := TempDocumentLineLoc."Line No.";
        //         exit;
        //     end;

        //     // Only one line with matching item and no matches yet exist
        //     if FindSingleTempDocLineWithoutMatch(Document."No.", TempDocumentLineLoc, MatchingLineNoLoc) then begin
        //         ManualPurchDocMatchLineNo := MatchingLineNoLoc;
        //         exit;
        //     end;

        //     // Only one line with no matches yet exist
        //     TempDocumentLineLoc.SetRange("Translate to Type");
        //     TempDocumentLineLoc.SetRange("Translate to No.");
        //     if FindSingleTempDocLineWithoutMatch(Document."No.", TempDocumentLineLoc, MatchingLineNoLoc) then begin
        //         ManualPurchDocMatchLineNo := MatchingLineNoLoc;
        //         exit;
        //     end;

        //     // Manually select line by user
        //     SelectDocCaptLineLoc.SetVariables(PurchLine, Document);
        //     SelectDocCaptLineLoc.LookupMode(true);
        //     if SelectDocCaptLineLoc.RunModal <> ACTION::LookupOK then
        //         Error('');

        //     ManualPurchDocMatchLineNo := SelectDocCaptLineLoc.GetSelectedLineNo;
    end;

    local procedure FindSingleTempDocLineWithoutMatch(DocumentNoPar: Code[20]; var TempDocumentLineVar: Record "CDC Temp. Document Line" temporary; var DocLineNoVar: Integer): Boolean
    var
        PurchDocMatchLoc: Record "CDC Purch. Doc. Match";
    begin
        PurchDocMatchLoc.SetRange("Document No.", DocumentNoPar);
        DocLineNoVar := 0;

        if not TempDocumentLineVar.FINDSET(FALSE) then
            exit(false);

        repeat
            PurchDocMatchLoc.SetRange("Document Line No.", TempDocumentLineVar."Line No.");
            if PurchDocMatchLoc.IsEmpty then begin
                if DocLineNoVar <> 0 then // Already found another line
                    exit(false);

                DocLineNoVar := TempDocumentLineVar."Line No.";
            end;
        until TempDocumentLineVar.Next = 0;

        exit(DocLineNoVar <> 0);
    end;

    internal procedure GetOrderNoFilter(var DocumentVar: Record "CDC Document"; var IsValidVar: Boolean; AddErrorAsCommentPar: Boolean) Result: Text
    var
        PurchDocMatchLoc: Record "CDC Purch. Doc. Match";
        DocumentCommentLoc: Record "CDC Document Comment";
        TemplateFieldLoc: Record "CDC Template Field";
        PurchDocMgtLoc: Codeunit "CDC Purch. Doc. - Management";
        NoOrderCouldBeenFoundErrLoc: Label 'Neither could a Order No. be captured from the OC nor could a fitting Order No. be identified through Order Match.';
    begin
        // By order match
        PurchDocMatchLoc.SetRange("Document No.", DocumentVar."No.");
        if PurchDocMatchLoc.FINDSET(FALSE) then begin
            repeat
                if StrPos(Result, PurchDocMatchLoc."Purch. Doc. No.") = 0 then begin
                    if Result <> '' then
                        Result += '|';
                    Result += PurchDocMatchLoc."Purch. Doc. No.";
                end;
            until PurchDocMatchLoc.Next = 0;

            exit(Result);
        end;

        // By captured value
        Result := PurchDocMgtLoc.GetOurDocumentNo(DocumentVar);
        if Result <> '' then
            exit(ConvertStr(Result, ',', '|'));

        // Throw Error
        if AddErrorAsCommentPar then begin
            DocumentCommentLoc.Add(DocumentVar, TemplateFieldLoc, 0, DocumentCommentLoc.Area::Validation, DocumentCommentLoc."Comment Type"::Error, NoOrderCouldBeenFoundErrLoc);
            IsValidVar := false;
            exit('');
        end else begin
            Error(NoOrderCouldBeenFoundErrLoc);
        end;
    end;
}

