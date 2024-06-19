codeunit 50108 HISExtAssemblyLine
{
    [EventSubscriber(ObjectType::Table, Database::"Assembly Header", OnAfterDeleteEvent, '', false, false)]
    local procedure DeleteSpareParts(Rec: Record "Assembly Header")
    var
        AssemblySparePart: Record "HISAssembly Spare Part";
    begin
        if Rec.IsTemporary then
            exit;

        AssemblySparePart.SetRange("No.", Rec."No.");
        AssemblySparePart.DeleteAll();
    end;

    [EventSubscriber(ObjectType::Table, Database::"Assembly Line", OnAfterCopyFromItem, '', false, false)]
    local procedure TransferItemNetWeightAfterCopyFromItem(var AssemblyLine: Record "Assembly Line"; Item: Record Item; AssemblyHeader: Record "Assembly Header")
    begin
        AssemblyLine."HISNet Weight" := Item."Net Weight";
    end;
}
