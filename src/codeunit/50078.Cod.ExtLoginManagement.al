codeunit 50078 "HISExt. LoginManagement"
{
    Permissions = TableData "User Setup" = rm;

    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, 40, 'OnLogInEndOnAfterGetUserSetupRegisterTime', '', false, false)]
    local procedure LoginSelectRespCenter()
    var
        
        HISMgt: Codeunit "HIS Management";
    begin
        // HIS446.DAKO++
        if (GuiAllowed) and (CurrentClientType <> ClientType::Background) then
            HISMgt.SetResponsibilityCenter;
        // HIS446.DAKO--
    end;
}

