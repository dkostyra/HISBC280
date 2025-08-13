codeunit 50078 HISExtLoginManagement
{
    Permissions = tabledata "User Setup" = rm;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::LogInManagement, OnLogInEndOnAfterGetUserSetupRegisterTime, '', false, false)]
    local procedure LoginSelectRespCenter()
    var
        HISManagement: Codeunit HISManagement;
    begin
        if (GuiAllowed) and (CurrentClientType <> ClientType::Background) then
            HISManagement.SetResponsibilityCenter();
    end;
}
