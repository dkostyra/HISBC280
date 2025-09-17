codeunit 50015 HISPurchDocPostingGroupMgt
{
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
}
