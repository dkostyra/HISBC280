tableextension 50226 "HISKVSKBAIssuedPOrdConfRemHdr" extends KVSKBAIssuedPOrdConfRemHdr
{
    trigger OnBeforeDelete()
    var
        DeleteUnprintedDocumentQst: Label '%1 %2 was not printed. Do you want to delete anyway?';
        ConfirmManagement: codeunit "Confirm Management";
    begin
        if Rec.IsTemporary() then
            exit;

        if Rec."No. Printed" = 0 then
            if ConfirmManagement.GetResponseOrDefault(StrSubstNo(DeleteUnprintedDocumentQst, Rec.TableCaption, Rec."No."), false) then
                Rec."No. Printed" := -1;
    end;
}
