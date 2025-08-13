tableextension 50063 HISTimeSheetLine extends "Time Sheet Line"
{
    internal procedure StartPersPlanningT()
    var
        TimeSheetHeader: Record "Time Sheet Header";
    begin
        TimeSheetHeader.Get(Rec."Time Sheet No.");
        TimeSheetHeader.StartPersPlanningT();
    end;
}
