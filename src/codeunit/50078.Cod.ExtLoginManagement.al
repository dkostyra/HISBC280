codeunit 50078 "HISExt. LoginManagement"
{
    Permissions = tabledata "User Setup" = rm;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::LogInManagement, 'OnLogInEndOnAfterGetUserSetupRegisterTime', '', false, false)]
    local procedure LoginSelectRespCenter()
    var

        HISMgt: Codeunit "HIS Management";
    begin
        // HIS446.DAKO++
        if (GuiAllowed) and (CurrentClientType <> ClientType::Background) then
            HISMgt.SetResponsibilityCenter();
        // HIS446.DAKO--
    end;
}
