codeunit 50108 "HISExt. Assembly Line"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-09  stw     920          Extend Assembly Line with Net Weight, Total Weight


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Table, 901, 'OnAfterCopyFromItem', '', false, false)]
    local procedure TransferItemNetWeightAfterCopyFromItem(var AssemblyLine: Record "Assembly Line"; Item: Record Item; AssemblyHeader: Record "Assembly Header")
    begin
        AssemblyLine."HISNet Weight" := Item."Net Weight";
    end;

    [EventSubscriber(ObjectType::Table, 901, 'OnAfterValidateEvent', 'Quantity', false, false)]
    local procedure CalcTotalWeightAfterValidateQuantity(var Rec: Record "Assembly Line"; var xRec: Record "Assembly Line"; CurrFieldNo: Integer)
    begin
        CalcTotalWeight(Rec);
    end;

    [EventSubscriber(ObjectType::Table, 901, 'OnAfterValidateEvent', 'Unit Cost', false, false)]
    local procedure CalcTotalWeightAfterValidateUnitCost(var Rec: Record "Assembly Line"; var xRec: Record "Assembly Line"; CurrFieldNo: Integer)
    begin
        CalcTotalWeight(Rec); //????? Nino :D
    end;

    [EventSubscriber(ObjectType::Table, 901, 'OnAfterValidateEvent', 'HISNet Weight', false, false)]
    local procedure CalcTotalWeightAfterValidateNetWeight(var Rec: Record "Assembly Line"; var xRec: Record "Assembly Line"; CurrFieldNo: Integer)
    begin
        CalcTotalWeight(Rec);
    end;

    local procedure CalcTotalWeight(var AssemblyLineVar: Record "Assembly Line")
    begin
        AssemblyLineVar."HISTotal Weight" := AssemblyLineVar."HISNet Weight" * AssemblyLineVar.Quantity;
    end;
}

