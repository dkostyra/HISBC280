codeunit 50015 "Purch. Doc. Posting Group Mgt."
{
    var
        NoChangesInRelatedDocTxt: Label '%1 won''t changed in %2 %3.';
        ChangeQst: Label 'Do you want to change %1?';
        ConfQst: Label 'If you change %1 in related %2 %3, the existing purchase lines will be deleted and new purchase lines based on the new information in the header will be created.\\';

    local procedure CheckDestinatinDocIfUnposted(pPurchHeader: Record "Purchase Header")
    var
        PurchLine: Record "Purchase Line";
    begin
        PurchLine.SetRange("Document Type", pPurchHeader."Document Type");
        PurchLine.SetRange("Document No.", pPurchHeader."No.");
        PurchLine.SetFilter(Type, '<>%1', 0);
        if PurchLine.FindSet(false) then
            repeat
                PurchLine.TestField("Qty. Received (Base)", 0);
            until PurchLine.Next() = 0;
    end;

    local procedure CopyGenBusPostGroup(SourcePurchHeaderPar: Record "Purchase Header")
    var
        PurchLineRelLoc: Record "CDC Purchase Line Relationship";
        GenBusinessPostingGroup: Record "Gen. Business Posting Group";
        DestPurchHeaderLoc: Record "Purchase Header";
        RelPurchDocLoc: Codeunit "Release Purchase Document";
        OldPurchaseDocumentstatus: Enum "Purchase Document Status";
    begin
        if FindRelatedDoc(SourcePurchHeaderPar, DestPurchHeaderLoc, PurchLineRelLoc) then begin
            // HIS.DAKO++
            CheckDestinatinDocIfUnposted(DestPurchHeaderLoc);
            // HIS.DAKO--
            // check and save current document status
            OldPurchaseDocumentstatus := DestPurchHeaderLoc.Status;
            if DestPurchHeaderLoc.Status <> DestPurchHeaderLoc.Status::Open then begin
                RelPurchDocLoc.Reopen(DestPurchHeaderLoc);
                DestPurchHeaderLoc.Get(DestPurchHeaderLoc."Document Type", DestPurchHeaderLoc."No.");
            end;

            // Run validation code
            DestPurchHeaderLoc."Gen. Bus. Posting Group" := SourcePurchHeaderPar."Gen. Bus. Posting Group";
            if GenBusinessPostingGroup.ValidateVatBusPostingGroup(GenBusinessPostingGroup, DestPurchHeaderLoc."Gen. Bus. Posting Group") then
                DestPurchHeaderLoc."VAT Bus. Posting Group" := GenBusinessPostingGroup."Def. VAT Bus. Posting Group";
            if Confirm(ConfQst + ChangeQst, false,
                        DestPurchHeaderLoc.FieldCaption("Gen. Bus. Posting Group"),
                        DestPurchHeaderLoc."Document Type",
                        DestPurchHeaderLoc."No.")
            then begin
                DestPurchHeaderLoc.SetHideValidationDialog(true);
                DestPurchHeaderLoc.RecreatePurchLines(CopyStr(DestPurchHeaderLoc.FieldCaption("Gen. Bus. Posting Group"), 1, 100));
            end else
                Message(NoChangesInRelatedDocTxt,
                        DestPurchHeaderLoc.FieldCaption("Gen. Bus. Posting Group"),
                        DestPurchHeaderLoc."Document Type",
                        DestPurchHeaderLoc."No.");
            DestPurchHeaderLoc.Modify(false);

            // restore old document status
            if OldPurchaseDocumentstatus <> DestPurchHeaderLoc.Status then
                RelPurchDocLoc.Run(DestPurchHeaderLoc);
        end;
    end;

    local procedure CopyVATBusPostGroup(SourcePurchHeaderPar: Record "Purchase Header")
    var
        PurchLineRelLoc: Record "CDC Purchase Line Relationship";
        DestPurchHeaderLoc: Record "Purchase Header";
        RelPurchDocLoc: Codeunit "Release Purchase Document";
        OldPurchaseDocumentStatus: Enum "Purchase Document Status";
    begin
        if FindRelatedDoc(SourcePurchHeaderPar, DestPurchHeaderLoc, PurchLineRelLoc) then begin
            // HIS.DAKO++
            CheckDestinatinDocIfUnposted(DestPurchHeaderLoc);
            // HIS.DAKO--
            // check and save current document status
            OldPurchaseDocumentStatus := DestPurchHeaderLoc.Status;
            if DestPurchHeaderLoc.Status <> DestPurchHeaderLoc.Status::Open then begin
                RelPurchDocLoc.Reopen(DestPurchHeaderLoc);
                DestPurchHeaderLoc.Get(DestPurchHeaderLoc."Document Type", DestPurchHeaderLoc."No.");
            end;

            // Run validation code
            DestPurchHeaderLoc."VAT Bus. Posting Group" := SourcePurchHeaderPar."VAT Bus. Posting Group";
            if Confirm(ConfQst + ChangeQst, false,
                        DestPurchHeaderLoc.FieldCaption("VAT Bus. Posting Group"),
                        DestPurchHeaderLoc."Document Type",
                        DestPurchHeaderLoc."No.")
            then begin
                DestPurchHeaderLoc.SetHideValidationDialog(true);
                DestPurchHeaderLoc.RecreatePurchLines(CopyStr(DestPurchHeaderLoc.FieldCaption("VAT Bus. Posting Group"), 1, 100));
            end else
                Message(NoChangesInRelatedDocTxt,
                        DestPurchHeaderLoc.FieldCaption("VAT Bus. Posting Group"),
                        DestPurchHeaderLoc."Document Type",
                        DestPurchHeaderLoc."No.");
            DestPurchHeaderLoc.Modify(false);

            // restore old document status
            if OldPurchaseDocumentStatus <> DestPurchHeaderLoc.Status then
                RelPurchDocLoc.Run(DestPurchHeaderLoc);
        end;
    end;

    local procedure FindRelatedDoc(SourceDocPar: Record "Purchase Header"; var DestDocVar: Record "Purchase Header"; var PurchLineRelVar: Record "CDC Purchase Line Relationship"): Boolean
    begin
        if SourceDocPar."Document Type" = SourceDocPar."Document Type"::Invoice then begin
            PurchLineRelVar.SetRange("Document Type", SourceDocPar."Document Type");
            PurchLineRelVar.SetRange("Document No.", SourceDocPar."No.");
            PurchLineRelVar.SetRange("Related Document Type", PurchLineRelVar."Related Document Type"::Order);
        end else begin
            PurchLineRelVar.SetRange("Related Document Type", PurchLineRelVar."Related Document Type"::Order);
            PurchLineRelVar.SetRange("Related Document No.", SourceDocPar."No.");
            PurchLineRelVar.SetRange("Document Type", PurchLineRelVar."Document Type"::Invoice);
        end;

        if PurchLineRelVar.FindFirst() then begin
            if SourceDocPar."Document Type" = SourceDocPar."Document Type"::Invoice then
                DestDocVar.Get(PurchLineRelVar."Related Document Type", PurchLineRelVar."Related Document No.")
            else
                DestDocVar.Get(PurchLineRelVar."Document Type", PurchLineRelVar."Document No.");
            exit(true);
        end;
        exit(false);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", OnBeforePostPurchaseDoc, '', false, false)]
    local procedure CheckMatchingPostingGroupsBeforePostPurchaseDoc(var PurchaseHeader: Record "Purchase Header")
    var
        PurchaseLineLoc: Record "Purchase Line";
    begin
        PurchaseLineLoc.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLineLoc.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLineLoc.SetRange(Type, PurchaseLineLoc.Type::"G/L Account", PurchaseLineLoc.Type::"Fixed Asset");
        if PurchaseLineLoc.FindSet(false) then
            repeat
                PurchaseLineLoc.TestField("Gen. Bus. Posting Group", PurchaseHeader."Gen. Bus. Posting Group");
                PurchaseLineLoc.TestField("VAT Bus. Posting Group", PurchaseHeader."VAT Bus. Posting Group");
                if PurchaseHeader."KVSPSAJob No." <> '' then
                    PurchaseLineLoc.TestField("Job No.", PurchaseHeader."KVSPSAJob No.");
            until PurchaseLineLoc.Next() = 0;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", OnAfterValidateEvent, "Gen. Bus. Posting Group", false, false)]
    local procedure SyncGenBusPostGroupBetweenPurchInvAndOrderAfterValidateInT38(var Rec: Record "Purchase Header"; var xRec: Record "Purchase Header"; CurrFieldNo: Integer)
    begin
        if Rec.IsTemporary or not (Rec."Document Type" in [Rec."Document Type"::Order, Rec."Document Type"::Invoice]) then
            exit;

        if Rec."Gen. Bus. Posting Group" <> xRec."Gen. Bus. Posting Group" then
            CopyGenBusPostGroup(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", OnAfterValidateEvent, "VAT Bus. Posting Group", false, false)]
    local procedure SyncVATBusPostGroupBetweenPurchInvAndOrderAfterValidateInT38(var Rec: Record "Purchase Header"; var xRec: Record "Purchase Header"; CurrFieldNo: Integer)
    begin
        if Rec.IsTemporary or not (Rec."Document Type" in [Rec."Document Type"::Order, Rec."Document Type"::Invoice]) then
            exit;

        if Rec."VAT Bus. Posting Group" <> xRec."VAT Bus. Posting Group" then
            CopyVATBusPostGroup(Rec);
    end;
}
