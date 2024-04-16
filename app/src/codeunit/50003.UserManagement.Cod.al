codeunit 50003 HISUserManagement
{
    internal procedure GetUserByID(UserGuid: Guid): Text[80]
    var
        User: Record User;
    begin
        if not User.Get(UserGuid) then
            exit('');
        exit(User."Full Name");
    end;
}