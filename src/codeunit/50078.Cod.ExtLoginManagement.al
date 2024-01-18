codeunit 50078 "HISExt. LoginManagement"
{
    Permissions = TableData "User Setup" = rm;

    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, 40, 'OnBeforeLogInStart', '', false, false)]
    local procedure LoginSelectRespCenter()
    var
        ClientTypeManagement: Codeunit ClientTypeManagement;
        HISMgt: Codeunit "HIS Management";
    begin
        // HIS446.DAKO++
        if GuiAllowed and (ClientTypeManagement.GetCurrentClientType <> CLIENTTYPE::Background) then
            HISMgt.SetResponsibilityCenter;
        // HIS446.DAKO--
    end;
}

