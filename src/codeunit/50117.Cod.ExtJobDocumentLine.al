codeunit 50117 "HISExt. Job Document Line"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-12  stw     1049         Calculate TotalGrossWeight
    //                         54           Calc. Unit Cost by Direct Unit Cost


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Table, 5025921, 'OnAfterValidateEvent', 'Quantity', false, false)]
    local procedure CalcTotalGrossWeightAfterValidateQuantity(var Rec: Record "KVSPSAJob Document Line"; var xRec: Record "KVSPSAJob Document Line"; CurrFieldNo: Integer)
    begin
        CalcTotalGrossWeight(Rec);
    end;

    [EventSubscriber(ObjectType::Table, 5025921, 'OnAfterValidateEvent', 'Gross Weight', false, false)]
    local procedure CalcTotalGrossWeightAfterValidateGrossWeight(var Rec: Record "KVSPSAJob Document Line"; var xRec: Record "KVSPSAJob Document Line"; CurrFieldNo: Integer)
    begin
        CalcTotalGrossWeight(Rec);
    end;

    [EventSubscriber(ObjectType::Table, 5025921, 'OnBeforeValidateEvent', 'Direct Unit Cost (LCY)', false, false)]
    local procedure CalcUnitCostsByDirectUnitCostBeforeValidateDirectUnitCostLCY(var Rec: Record "KVSPSAJob Document Line"; var xRec: Record "KVSPSAJob Document Line"; CurrFieldNo: Integer)
    var
        JobDocumentHeaderLoc: Record "KVSPSAJob Document Header";
        ItemLoc: Record Item;
        AdditionMgtLoc: Codeunit "Addition Mgt.";
    begin
        Rec.TestField("Document No.");
        JobDocumentHeaderLoc.Get(Rec."Document Type", Rec."Document No.");
        if (Rec.Type = Rec.Type::Item) and
           (Rec."No." <> '')
        then begin
            ItemLoc.Get(Rec."No.");
        end;
        Rec.Validate("Unit Cost (LCY)",
          AdditionMgtLoc.CalculateUnitCostFromDirectCostWithAddition(
            Rec."Direct Unit Cost (LCY)", ItemLoc."Indirect Cost %", JobDocumentHeaderLoc."Job No.", Rec."Gen. Prod. Posting Group", JobDocumentHeaderLoc."Posting Date"));
    end;

    local procedure CalcTotalGrossWeight(var JobDocumentLineVar: Record "KVSPSAJob Document Line")
    begin
        JobDocumentLineVar."Total Gross Weight" := JobDocumentLineVar.Quantity * JobDocumentLineVar."Gross Weight";
    end;
}

