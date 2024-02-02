codeunit 50109 "HISExt. Prod. Order Component"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-10  stw      923         Transfer Net Weight from Item
    //                                      Insert new function "CalcTotalWeight"


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Table, 5407, 'OnAfterValidateEvent', 'Item No.', false, false)]
    local procedure TransferWeightFromItemAfterValidateItem(var Rec: Record "Prod. Order Component"; var xRec: Record "Prod. Order Component"; CurrFieldNo: Integer)
    var
        ItemLoc: Record Item;
    begin
        if Rec."Item No." = '' then begin
            exit;
        end;
        ItemLoc.Get(Rec."Item No.");
        Rec.Validate(Weight, ItemLoc."Net Weight");
    end;

    [EventSubscriber(ObjectType::Table, 5407, 'OnAfterValidateEvent', 'Weight', false, false)]
    local procedure CalcTotalWeightAfterValidateWeight(var Rec: Record "Prod. Order Component"; var xRec: Record "Prod. Order Component"; CurrFieldNo: Integer)
    begin
        CalcTotalWeight(Rec);
    end;

    [EventSubscriber(ObjectType::Table, 5407, 'OnAfterValidateEvent', 'Quantity per', false, false)]
    local procedure CalcTotalWeightAfterValidateQuantityPer(var Rec: Record "Prod. Order Component"; var xRec: Record "Prod. Order Component"; CurrFieldNo: Integer)
    begin
        CalcTotalWeight(Rec);
    end;

    local procedure CalcTotalWeight(var Rec: Record "Prod. Order Component")
    begin
        Rec."HISTotal Net Weight" := Rec.Weight * Rec."Quantity per";
    end;
}

