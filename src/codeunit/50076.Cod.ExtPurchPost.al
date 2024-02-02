codeunit 50076 "HISExt. Purch. Post"
{
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS087  2020-05-27  DAKO    100054960    Transfer "Remaining Pmt. Disc. possible"

    EventSubscriberInstance = StaticAutomatic;

    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, 826, OnPostLedgerEntryOnBeforeGenJnlPostLine, '', false, false)]
    local procedure FillRemaingPmtDiscPossibleBeforePostVendorEntry(var GenJnlLine: Record "Gen. Journal Line"; var PurchHeader: Record "Purchase Header"; var TotalPurchLine: Record "Purchase Line"; var TotalPurchLineLCY: Record "Purchase Line"; PreviewMode: Boolean)
    begin
        // HIS087.dako++
        GenJnlLine."HISRemaining Pmt. Disc. Possible" := PurchHeader.HISRemainingPmtDiscPossible;
        // HIS087.dako--
    end;

    [EventSubscriber(ObjectType::Codeunit, 91, 'OnBeforeRunPurchPost', '', false, false)]
    local procedure CheckStatusOnBeforeConfirmPost(var PurchaseHeader: Record "Purchase Header")
    var
        PurchSetup: Record "Purchases & Payables Setup";
        DimSetEntry: Record "Dimension Set Entry";
        PurchLine: Record "Purchase Line";
        ErrDimNotExists: Label 'Please add Dimension %1 %2 to Line %3.';
        DimValue: Code[20];
        lPurchHeader: Record "Purchase Header";
        bHasIC: Boolean;
        ErrDimExists: Label 'Please remove Dimension %1 %2 from Line %3.';
    begin
        // HIS.DAKO++
        PurchSetup.Get;
        if PurchSetup."HISPost released Documents only" then
            PurchaseHeader.TestField(Status, PurchaseHeader.Status::Released);
        if PurchSetup."HISCheck Dimension on Post" <> '' then begin
            if PurchSetup."HISCheck Dim. Gen. Post. G Filter" <> '' then begin
                lPurchHeader.SetRange("Document Type", PurchaseHeader."Document Type");
                lPurchHeader.SetRange("No.", PurchaseHeader."No.");
                if PurchSetup."HISCheck Dim. Gen. Post. G Filter" <> '' then
                    lPurchHeader.SetFilter("Gen. Bus. Posting Group", PurchSetup."HISCheck Dim. Gen. Post. G Filter");
                if not lPurchHeader.FindFirst then
                    exit;
            end;

            DimSetEntry.Reset;
            DimSetEntry.SetRange("Dimension Set ID", PurchaseHeader."Dimension Set ID");
            DimSetEntry.SetRange("Dimension Code", PurchSetup."HISCheck Dimension on Post");
            if not DimSetEntry.FindFirst then begin
                bHasIC := false;
                DimValue := '';
            end else begin
                bHasIC := true;
                DimValue := DimSetEntry."Dimension Value Code";
            end;

            PurchLine.Reset;
            PurchLine.SetRange("Document Type", PurchaseHeader."Document Type");
            PurchLine.SetRange("Document No.", PurchaseHeader."No.");
            PurchLine.SetFilter(Type, '<>%1', PurchLine.Type::" ");
            if PurchLine.FindSet then begin
                repeat
                    DimSetEntry.Reset;
                    DimSetEntry.SetRange("Dimension Set ID", PurchLine."Dimension Set ID");
                    DimSetEntry.SetRange("Dimension Code", PurchSetup."HISCheck Dimension on Post");
                    if bHasIC then begin
                        if not DimSetEntry.FindFirst then begin
                            Error(ErrDimNotExists, PurchSetup."HISCheck Dimension on Post", DimValue, PurchLine."Line No.");
                            // Zeile besitzt keine IC Dimension
                        end else begin
                            DimSetEntry.SetRange("Dimension Value Code", DimValue);
                            if not DimSetEntry.FindFirst then
                                Error(ErrDimNotExists, PurchSetup."HISCheck Dimension on Post", DimValue, PurchLine."Line No.");
                            // Zeile besitzt falsche IC Dimension
                        end;
                    end else begin
                        if DimSetEntry.FindFirst then
                            Error(ErrDimExists, PurchSetup."HISCheck Dimension on Post", DimValue, PurchLine."Line No.");
                        // Kopf besitzt keine IC Dimension, Zeile aber schon
                    end;
                until PurchLine.Next = 0;
            end;
        end;
        // HIS.DAKO--
    end;

    [EventSubscriber(ObjectType::Codeunit, 90, 'OnBeforePostPurchaseDoc', '', false, false)]
    local procedure HIS_OnBeforePurchPost(var Sender: Codeunit "Purch.-Post"; var PurchaseHeader: Record "Purchase Header"; PreviewMode: Boolean; CommitIsSupressed: Boolean; var HideProgressWindow: Boolean)
    var
        AuditHeader: Record "HISAudit Header";
    begin
        AuditHeader.SetRange("Document Type", AuditHeader."Document Type"::"Purchase Invoice");
        AuditHeader.SetRange("Document No.", PurchaseHeader."No.");
        AuditHeader.SetRange(Mandatory, true);
        AuditHeader.SetRange(Status, AuditHeader.Status::Open);
        if AuditHeader.FindLast then
            AuditHeader.TestField(Status, AuditHeader.Status::Released);
    end;
}

