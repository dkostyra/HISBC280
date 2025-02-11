pageextension 50303 HISKVSPSATimeSheetLineSbf extends KVSPSATimeSheetLineSbf
{
    internal procedure GetCurrRecord(var TimeSheetLine: Record "Time Sheet Line")
    begin
        TimeSheetLine := Rec;
    end;
}