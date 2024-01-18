codeunit 50107 "HISExt. Job Journal Line"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-08  stw     112          Job Specific Addition rates
    //                         957          Indirect Cost from item


    trigger OnRun()
    begin
    end;

    var
        AdditionMgt: Codeunit "Addition Mgt.";

    [EventSubscriber(ObjectType::Table, 210, 'OnAfterValidateEvent', 'Job No.', false, false)]
    local procedure UpdateUnitCostWithAdditionalRatesAfterValidateJobNo(var Rec: Record "Job Journal Line"; var xRec: Record "Job Journal Line"; CurrFieldNo: Integer)
    begin
        UpdateUnitCostWithAdditionRates(Rec, false);
    end;

    [EventSubscriber(ObjectType::Table, 210, 'OnAfterValidateEvent', 'Direct Unit Cost (LCY)', false, false)]
    local procedure ValidateItemDirectUnitCostAfterValidateDirectUnitCostLCY(var Rec: Record "Job Journal Line"; var xRec: Record "Job Journal Line"; CurrFieldNo: Integer)
    var
        ItemLoc: Record Item;
    begin
        if (Rec.Type = Rec.Type::Item) and
           (Rec."No." <> '')
        then begin
            ItemLoc.Get(Rec."No.");
        end;
        Rec.Validate("Unit Cost (LCY)", AdditionMgt.CalculateUnitCostFromDirectCostWithAddition(Rec."Direct Unit Cost (LCY)", ItemLoc."Indirect Cost %", Rec."Job No.", Rec."Gen. Prod. Posting Group", Rec."Posting Date"));
    end;

    [Scope('Internal')]
    procedure UpdateUnitCostWithAdditionRates(var JobJournalLineVar: Record "Job Journal Line"; WithModifyPar: Boolean)
    begin
        JobJournalLineVar.Validate("Direct Unit Cost (LCY)");
        if WithModifyPar then begin
            JobJournalLineVar.Modify(true);
        end;
    end;
}

