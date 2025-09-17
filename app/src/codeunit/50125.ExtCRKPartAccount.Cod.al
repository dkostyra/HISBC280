// TODO HIS Reisekosten Neues Modul Continia?
codeunit 50125 "HISExt. CRK Part Account"
{
    [EventSubscriber(ObjectType::Table, Database::"CRK Part Account", OnBeforeGetHeaderData, '', false, false)]
    local procedure FilLEmployeeNoOnBeforeGetHeaderData(var pPartAcc: Record "CRK Part Account"; pAcc: Record "CRK Account")
    begin
        if pPartAcc."Employee No." = '' then
            pPartAcc."Employee No." := pAcc."Employee-No.";
    end;
}
