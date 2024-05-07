codeunit 50108 HISExtAssemblyLine
{
    [EventSubscriber(ObjectType::Table, Database::"Assembly Header", 'OnAfterDeleteEvent', '', false, false)]
    local procedure MyProcedure(Rec: Record "Assembly Header")
    var
        AssSparePart: Record "HISAssembly Spare Part";
    begin
        AssSparePart.SetRange("No.", Rec."No.");
        AssSparePart.DeleteAll();
    end;

    [EventSubscriber(ObjectType::Table, Database::"Assembly Line", OnAfterCopyFromItem, '', false, false)]
    local procedure TransferItemNetWeightAfterCopyFromItem(var AssemblyLine: Record "Assembly Line"; Item: Record Item; AssemblyHeader: Record "Assembly Header")
    begin
        AssemblyLine."HISNet Weight" := Item."Net Weight";
    end;
}
