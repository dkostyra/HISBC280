codeunit 50117 "HISExt. Job Document Line"
{
    [EventSubscriber(ObjectType::Table, Database::"KVSPSAJob Document Line", 'OnAfterValidateEvent', 'Quantity', false, false)]
    local procedure CalcTotalGrossWeightAfterValidateQuantity(var Rec: Record "KVSPSAJob Document Line"; var xRec: Record "KVSPSAJob Document Line"; CurrFieldNo: Integer)
    begin
        CalcTotalGrossWeight(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"KVSPSAJob Document Line", 'OnAfterValidateEvent', 'Gross Weight', false, false)]
    local procedure CalcTotalGrossWeightAfterValidateGrossWeight(var Rec: Record "KVSPSAJob Document Line"; var xRec: Record "KVSPSAJob Document Line"; CurrFieldNo: Integer)
    begin
        CalcTotalGrossWeight(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"KVSPSAJob Document Line", 'OnBeforeValidateEvent', 'Direct Unit Cost (LCY)', false, false)]
    local procedure CalcUnitCostsByDirectUnitCostBeforeValidateDirectUnitCostLCY(var Rec: Record "KVSPSAJob Document Line"; var xRec: Record "KVSPSAJob Document Line"; CurrFieldNo: Integer)
    var
        ItemLoc: Record Item;
        JobDocumentHeaderLoc: Record "KVSPSAJob Document Header";
        AdditionMgtLoc: Codeunit "HISAddition Mgt.";
    begin
        Rec.TestField("Document No.");
        JobDocumentHeaderLoc.Get(Rec."Document Type", Rec."Document No.");
        if (Rec.Type = Rec.Type::Item) and
           (Rec."No." <> '')
        then
            ItemLoc.Get(Rec."No.");
        Rec.Validate("Unit Cost (LCY)",
          AdditionMgtLoc.CalculateUnitCostFromDirectCostWithAddition(
            Rec."Direct Unit Cost (LCY)", ItemLoc."Indirect Cost %", JobDocumentHeaderLoc."Job No.", Rec."Gen. Prod. Posting Group", JobDocumentHeaderLoc."Posting Date"));
    end;

    local procedure CalcTotalGrossWeight(var JobDocumentLineVar: Record "KVSPSAJob Document Line")
    begin
        JobDocumentLineVar."HISTotal Gross Weight" := JobDocumentLineVar.Quantity * JobDocumentLineVar."Gross Weight";
    end;
}
