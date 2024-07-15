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

    internal procedure ClearManualMatchVariables()
    begin
        Clear(PurchLineForManuallMatch);
        Clear(ManualPurchDocMatchLineNo);
    end;

    internal procedure GetIsAutoMatchForOrderConfirmation(): Boolean
    begin
        exit(IsAutoMatchForOrderConfirmation);
    end;

    internal procedure GetManualPurchDocMatchLineNo(): Integer
    begin
        exit(ManualPurchDocMatchLineNo);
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

    internal procedure GetPurchLineForManuallMatch(var PurchaseLine: Record "Purchase Line")
    begin
        PurchaseLine := PurchLineForManuallMatch;
    end;

    internal procedure SetIsAutoMatchForOrderConfirmation(NewIsAutoMatchForOrderConfirmation: Boolean): Boolean
    begin
        IsAutoMatchForOrderConfirmation := NewIsAutoMatchForOrderConfirmation;
    end;

    internal procedure SetManualPurchDocMatchLineNo(NewManualPurchDocMatchLineNo: Integer)
    begin
        ManualPurchDocMatchLineNo := NewManualPurchDocMatchLineNo;
    end;

    internal procedure SetPurchLineForManuallMatch(var NewPurchaseLine: Record "Purchase Line")
    begin
        PurchLineForManuallMatch := NewPurchaseLine;
    end;

}
