codeunit 50015 HISPurchDocPostingGroupMgt
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", OnBeforePostPurchaseDoc, '', false, false)]
    local procedure CheckMatchingPostingGroupsBeforePostPurchaseDoc(var PurchaseHeader: Record "Purchase Header")
    var
        PurchaseLineLoc: Record "Purchase Line";
        PurchRcptLine: Record "Purch. Rcpt. Line";
        PurchasesPayablesSetupLoc: Record "Purchases & Payables Setup";
        UserSetupLoc: Record "User Setup";
        HasReceipt: Boolean;
    begin
        PurchasesPayablesSetupLoc.Get();
        if not PurchasesPayablesSetupLoc.HISNoDocumentPostingwoJobNo then
            exit;

        UserSetupLoc.Get(UserId);
        if UserSetupLoc."HISAllowPurchPostingwoJob No." then
            exit;
        PurchaseLineLoc.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLineLoc.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLineLoc.SetRange(Type, PurchaseLineLoc.Type::"G/L Account", PurchaseLineLoc.Type::"Resource");
        if PurchaseLineLoc.FindSet(false) then
            repeat
                PurchaseLineLoc.TestField("Gen. Bus. Posting Group", PurchaseHeader."Gen. Bus. Posting Group");
                PurchaseLineLoc.TestField("VAT Bus. Posting Group", PurchaseHeader."VAT Bus. Posting Group");
                
                HasReceipt := false;
                if PurchaseLineLoc."Receipt No." <> '' then
                    HasReceipt := true
                else begin
                    PurchRcptLine.SetRange("Order No.", PurchaseLineLoc."Document No.");
                    PurchRcptLine.SetRange("Order Line No.", PurchaseLineLoc."Line No.");
                    HasReceipt := not PurchRcptLine.IsEmpty;
                end;

                if (PurchaseHeader."KVSPSAJob No." <> '') and not HasReceipt then
                    PurchaseLineLoc.TestField("Job No.", PurchaseHeader."KVSPSAJob No.");
            until PurchaseLineLoc.Next() = 0;
    end;
}
