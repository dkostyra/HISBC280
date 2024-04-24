codeunit 50024 HISSingleInstDocCaptOrderConf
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

    var
        PurchLineForManuallMatch: Record "Purchase Line";
        IsAutoMatchForOrderConfirmation: Boolean;
        ManualPurchDocMatchLineNo: Integer;

    internal procedure GetIsAutoMatchForOrderConfirmation(): Boolean
    begin
        exit(IsAutoMatchForOrderConfirmation);
    end;

    internal procedure SetIsAutoMatchForOrderConfirmation(NewIsAutoMatchForOrderConfirmation: Boolean): Boolean
    begin
        IsAutoMatchForOrderConfirmation := NewIsAutoMatchForOrderConfirmation;
    end;


    internal procedure ClearManualMatchVariables()
    begin
        Clear(PurchLineForManuallMatch);
        Clear(ManualPurchDocMatchLineNo);
    end;

    internal procedure GetManualPurchDocMatchLineNo(): Integer
    begin
        exit(ManualPurchDocMatchLineNo);
    end;

    internal procedure SetManualPurchDocMatchLineNo(NewManualPurchDocMatchLineNo: Integer)
    begin
        ManualPurchDocMatchLineNo := NewManualPurchDocMatchLineNo;
    end;

    internal procedure GetPurchLineForManuallMatch(var PurchaseLine: Record "Purchase line")
    begin
        PurchaseLine := PurchLineForManuallMatch;
    end;

    internal procedure SetPurchLineForManuallMatch(var NewPurchaseLine: Record "Purchase Line")
    begin
        PurchLineForManuallMatch := NewPurchaseLine;
    end;

    local procedure SelectLineNoForManualOrderMatch(var Document: Record "CDC Document"; PurchLine: Record "Purchase Line")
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

        if not TempDocumentLineVar.FindSet(false) then
            exit(false);

        repeat
            PurchDocMatchLoc.SetRange("Document Line No.", TempDocumentLineVar."Line No.");
            if PurchDocMatchLoc.IsEmpty then begin
                if DocLineNoVar <> 0 then // Already found another line
                    exit(false);

                DocLineNoVar := TempDocumentLineVar."Line No.";
            end;
        until TempDocumentLineVar.Next() = 0;

        exit(DocLineNoVar <> 0);
    end;

    internal procedure GetOrderNoFilter(var DocumentVar: Record "CDC Document"; var IsValidVar: Boolean; AddErrorAsCommentPar: Boolean) Result: Text
    var
        DocumentCommentLoc: Record "CDC Document Comment";
        PurchDocMatchLoc: Record "CDC Purch. Doc. Match";
        TemplateFieldLoc: Record "CDC Template Field";
        PurchDocMgtLoc: Codeunit "CDC Purch. Doc. - Management";
        NoOrderCouldBeenFoundErrLoc: Label 'Neither could a Order No. be captured from the OC nor could a fitting Order No. be identified through Order Match.';
    begin
        // By order match
        PurchDocMatchLoc.SetRange("Document No.", DocumentVar."No.");
        if PurchDocMatchLoc.FindSet(false) then begin
            repeat
                if StrPos(Result, PurchDocMatchLoc."Purch. Doc. No.") = 0 then begin
                    if Result <> '' then
                        Result += '|';
                    Result += PurchDocMatchLoc."Purch. Doc. No.";
                end;
            until PurchDocMatchLoc.Next() = 0;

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
        end else
            Error(NoOrderCouldBeenFoundErrLoc);
    end;
}
