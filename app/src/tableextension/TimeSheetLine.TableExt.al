tableextension 50063 "HISTime Sheet Line" extends "Time Sheet Line"
{
    internal procedure StartPersPlanningT()
    var
        TimeSheetHeader: Record "Time Sheet Header";
    begin
        TimeSheetHeader.get(rec."Time Sheet No.");
        TimeSheetHeader.StartPersPlanningT();
    end;
}
