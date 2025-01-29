// TODO HIS Reisekosten Neues Modul Continia?
codeunit 50125 "HISExt. CRK Part Account"
{
    [EventSubscriber(ObjectType::Table, Database::"CRK Part Account", OnBeforeGetHeaderData, '', false, false)]
    local procedure FilLEmployeeNoOnBeforeGetHeaderData(var pPartAcc: Record "CRK Part Account"; pAcc: Record "CRK Account")
    begin
        if pPartAcc."Employee No." = '' then
            pPartAcc."Employee No." := pAcc."Employee-No.";
    end;

    [EventSubscriber(ObjectType::Table, Database::"CRK Part Account", OnAfterValidateEvent, "Job No./Customer", false, false)]
    local procedure ValidateShortcutDimensionsAfterValidate(var Rec: Record "CRK Part Account"; var xRec: Record "CRK Part Account"; CurrFieldNo: Integer)
    begin
        Rec.Validate("Shortcut Dimension 1 Code");
        Rec.Validate("Shortcut Dimension 2 Code");
    end;
}
