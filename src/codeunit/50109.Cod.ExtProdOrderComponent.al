codeunit 50109 "HISExt. Prod. Order Component"
{
    [EventSubscriber(ObjectType::Table, Database::"Prod. Order Component", 'OnAfterValidateEvent', 'Item No.', false, false)]
    local procedure TransferWeightFromItemAfterValidateItem(var Rec: Record "Prod. Order Component"; var xRec: Record "Prod. Order Component"; CurrFieldNo: Integer)
    var
        ItemLoc: Record Item;
    begin
        if Rec."Item No." = '' then
            exit;
        ItemLoc.Get(Rec."Item No.");
        Rec.Validate(Weight, ItemLoc."Net Weight");
    end;

    [EventSubscriber(ObjectType::Table, Database::"Prod. Order Component", 'OnAfterValidateEvent', 'Weight', false, false)]
    local procedure CalcTotalWeightAfterValidateWeight(var Rec: Record "Prod. Order Component"; var xRec: Record "Prod. Order Component"; CurrFieldNo: Integer)
    begin
        CalcTotalWeight(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Prod. Order Component", 'OnAfterValidateEvent', 'Quantity per', false, false)]
    local procedure CalcTotalWeightAfterValidateQuantityPer(var Rec: Record "Prod. Order Component"; var xRec: Record "Prod. Order Component"; CurrFieldNo: Integer)
    begin
        CalcTotalWeight(Rec);
    end;

    local procedure CalcTotalWeight(var Rec: Record "Prod. Order Component")
    begin
        Rec."HISTotal Net Weight" := Rec.Weight * Rec."Quantity per";
    end;
}
