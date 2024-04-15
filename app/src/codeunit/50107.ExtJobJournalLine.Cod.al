codeunit 50107 "HISExt. Job Journal Line"
{
    var
        AdditionMgt: Codeunit HISAdditionManagement;

    [EventSubscriber(ObjectType::Table, Database::"Job Journal Line", OnAfterValidateEvent, "Job No.", false, false)]
    local procedure UpdateUnitCostWithAdditionalRatesAfterValidateJobNo(var Rec: Record "Job Journal Line"; var xRec: Record "Job Journal Line"; CurrFieldNo: Integer)
    begin
        UpdateUnitCostWithAdditionRates(Rec, false);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Job Journal Line", OnAfterValidateEvent, "Direct Unit Cost (LCY)", false, false)]
    local procedure ValidateItemDirectUnitCostAfterValidateDirectUnitCostLCY(var Rec: Record "Job Journal Line"; var xRec: Record "Job Journal Line"; CurrFieldNo: Integer)
    var
        ItemLoc: Record Item;
    begin
        if (Rec.Type = Rec.Type::Item) and
           (Rec."No." <> '')
        then
            ItemLoc.Get(Rec."No.");
        Rec.Validate("Unit Cost (LCY)", AdditionMgt.CalculateUnitCostFromDirectCostWithAddition(Rec."Direct Unit Cost (LCY)", ItemLoc."Indirect Cost %", Rec."Job No.", Rec."Gen. Prod. Posting Group", Rec."Posting Date"));
    end;

    [EventSubscriber(ObjectType::Table, Database::"Job Journal Line", OnAfterAssignResourceValues, '', false, false)]
    local procedure SetGenProdPostingGroupAfterAssignResourceValue(var JobJournalLine: Record "Job Journal Line")
    var
        WorkPackage: Record "KVSPSAWork Package";
    begin
        IF WorkPackage.GET(JobJournalLine."KVSPSAWork Package Code") THEN
            IF WorkPackage."HISGen. Prod. Posting Group" <> '' THEN
                JobJournalLine."Gen. Prod. Posting Group" := WorkPackage."HISGen. Prod. Posting Group";
    end;

    internal procedure UpdateUnitCostWithAdditionRates(var JobJournalLineVar: Record "Job Journal Line"; WithModifyPar: Boolean)
    begin
        JobJournalLineVar.Validate("Direct Unit Cost (LCY)");
        if WithModifyPar then
            JobJournalLineVar.Modify(true);
    end;
}
