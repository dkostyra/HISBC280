codeunit 50076 HISExtPurchPost
{
    local procedure CheckDimensions(var PurchaseHeader: Record "Purchase Header")
    var
        DimSetEntry: Record "Dimension Set Entry";
        lPurchHeader: Record "Purchase Header";
        PurchLine: Record "Purchase Line";
        PurchSetup: Record "Purchases & Payables Setup";
        bHasIC: Boolean;
        DimValue: Code[20];
        ErrDimExists: Label 'Please remove Dimension %1 %2 from Line %3.';
        ErrDimNotExists: Label 'Please add Dimension %1 %2 to Line %3.';
    begin
        PurchSetup.Get();
        if PurchSetup.HISCheckDimGenPostGFilter <> '' then begin
            lPurchHeader.SetRange("Document Type", PurchaseHeader."Document Type");
            lPurchHeader.SetRange("No.", PurchaseHeader."No.");
            lPurchHeader.SetFilter("Gen. Bus. Posting Group", PurchSetup.HISCheckDimGenPostGFilter);
            if lPurchHeader.IsEmpty() then
                exit;
        end;

        DimSetEntry.Reset();
        DimSetEntry.SetRange("Dimension Set ID", PurchaseHeader."Dimension Set ID");
        DimSetEntry.SetRange("Dimension Code", PurchSetup."HISCheck Dimension on Post");
        if not DimSetEntry.FindFirst() then begin
            bHasIC := false;
            DimValue := '';
        end else begin
            bHasIC := true;
            DimValue := DimSetEntry."Dimension Value Code";
        end;

        PurchLine.Reset();
        PurchLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchLine.SetFilter(Type, '<>%1', PurchLine.Type::" ");
        if PurchLine.FindSet() then
            repeat
                DimSetEntry.Reset();
                DimSetEntry.SetRange("Dimension Set ID", PurchLine."Dimension Set ID");
                DimSetEntry.SetRange("Dimension Code", PurchSetup."HISCheck Dimension on Post");
                if bHasIC then begin
                    if DimSetEntry.IsEmpty() then
                        Error(ErrDimNotExists, PurchSetup."HISCheck Dimension on Post", DimValue, PurchLine."Line No.");
                    // Zeile besitzt keine IC Dimension

                    DimSetEntry.SetRange("Dimension Value Code", DimValue);
                    if DimSetEntry.IsEmpty() then
                        Error(ErrDimNotExists, PurchSetup."HISCheck Dimension on Post", DimValue, PurchLine."Line No.");
                    // Zeile besitzt falsche IC Dimension
                end else
                    if not DimSetEntry.IsEmpty() then
                        Error(ErrDimExists, PurchSetup."HISCheck Dimension on Post", DimValue, PurchLine."Line No.");
            // Kopf besitzt keine IC Dimension, Zeile aber schon
            until PurchLine.Next() = 0;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post (Yes/No)", OnBeforeRunPurchPost, '', false, false)]
    local procedure ChecksOnBeforeRunPurchPost(var PurchaseHeader: Record "Purchase Header")
    var
        PurchSetup: Record "Purchases & Payables Setup";
    begin
        PurchSetup.Get();
        if PurchSetup.HISPostreleasedDocumentsonly then
            PurchaseHeader.TestField(Status, Enum::"Purchase Document Status"::Released);

        if PurchSetup."HISCheck Dimension on Post" <> '' then
            CheckDimensions(PurchaseHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch. Post Invoice Events", OnPostLedgerEntryOnBeforeGenJnlPostLine, '', false, false)]
    local procedure FillRemaingPmtDiscPossibleBeforePostVendorEntry(var GenJnlLine: Record "Gen. Journal Line"; var PurchHeader: Record "Purchase Header"; var TotalPurchLine: Record "Purchase Line"; var TotalPurchLineLCY: Record "Purchase Line"; PreviewMode: Boolean)
    begin
        if Purchheader.HISRemainingPmtDiscPossible = 0 then
            exit;
        GenJnlLine."HISRemainingPmt Disc. Possible" := PurchHeader.HISRemainingPmtDiscPossible;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", OnBeforePostPurchaseDoc, '', false, false)]
    local procedure HIS_OnBeforePurchPost(var Sender: Codeunit "Purch.-Post"; var PurchaseHeader: Record "Purchase Header"; PreviewMode: Boolean; CommitIsSupressed: Boolean; var HideProgressWindow: Boolean)
    var
        AuditHeader: Record "HISAudit Header";
    begin
        AuditHeader.SetRange("Document Type", AuditHeader."Document Type"::"Purchase Invoice");
        AuditHeader.SetRange("Document No.", PurchaseHeader."No.");
        AuditHeader.SetRange(Mandatory, true);
        AuditHeader.SetRange(Status, AuditHeader.Status::Open);
        if AuditHeader.FindLast() then
            AuditHeader.TestField(Status, AuditHeader.Status::Released);
    end;
}
