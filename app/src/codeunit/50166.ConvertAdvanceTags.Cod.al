codeunit 50166 "HISConvert Advance Tags"
{
    trigger OnRun()
    begin
        ConvertAdvTagsPerCompany();
    end;

    internal procedure ConvertAdvTagsPerCompany()
    var
        Companies: Record Company;
        SessionId: Integer;
    begin
        if not Companies.FindSet() then
            exit;

        repeat
            STARTSESSION(SessionId, Codeunit::HISUpdateTagsAdvancePlaningEnt, Companies.Name);
        until Companies.Next() = 0;
    end;
}
