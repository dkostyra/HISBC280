codeunit 50155 HISKVSGAEBEventSub
{
    [EventSubscriber(ObjectType::Report, Report::"KVSGAEB MapDocLines", OnAfterInsertMappingToDocLines, '', false, false)]
    local procedure MyProcedure(var DocLinesVar: Record "KVSGAEB Document Lines")
    begin
        DocLinesVar.AutomaticCalcBOMList(true);
    end;
}