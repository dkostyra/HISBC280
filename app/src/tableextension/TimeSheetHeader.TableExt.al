tableextension 50062 HISTimeSheetHeader extends "Time Sheet Header"
{
    internal procedure StartPersPlanningT()
    var
        EmployeeTVX: Record EmployeeTVX;
        EmployeePlanningTVX: Page EmployeePlanningTVX;
    begin
        EmployeeTVX.SetRange("Employee No. - Resource", Rec."Resource No.");
        if EmployeeTVX.FindFirst() then begin
            EmployeePlanningTVX.Def(EmployeeTVX."No.", EmployeeTVX."ID No.", EmployeeTVX.Name, WorkDate(), false);
            EmployeePlanningTVX.Run();
        end;
    end;
}
