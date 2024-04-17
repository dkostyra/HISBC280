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

    [EventSubscriber(ObjectType::Table, DAtabase::"Job Journal Line", OnBeforeCopyFromResource, '', false, false)]
    local procedure HandleTravelCostWorkPAckageBeforeCopyFromResource(var JobJournalLine: Record "Job Journal Line")
    var
        HISSingleInstanceMgt: Codeunit "HISSingle Instance Mgt";
    begin
        HISSingleInstanceMgt.SetGeneralProductPostingGroupFromJobJournal(JobJournalLine."Gen. Prod. Posting Group");
    end;

    [EventSubscriber(ObjectType::Table, DAtabase::"Job Journal Line", OnAfterAssignResourceValues, '', false, false)]
    local procedure HandleTravelCostWorkPAckageAfterAssignResourceValues(var JobJournalLine: Record "Job Journal Line")
    var
        KVSPSAWorkPackage: Record "KVSPSAWork Package";
        HISSingleInstanceMgt: Codeunit "HISSingle Instance Mgt";
        OldGeneralProductPostingGroup: Code[20];
    begin
        OldGeneralProductPostingGroup := HISSingleInstanceMgt.GetGeneralProductPostingGroupFromJobJournal();
        HISSingleInstanceMgt.SetGeneralProductPostingGroupFromJobJournal('');
        if OldGeneralProductPostingGroup = '' then
            exit;

        if not KVSPSAWorkPackage.Get(JobJournalLine."KVSPSAWork Package Code") then
            exit;

        if KVSPSAWorkPackage."HISGen. Prod. Posting Group" = OldGeneralProductPostingGroup then
            JobJournalLine."Gen. Prod. Posting Group" := OldGeneralProductPostingGroup;
    end;

}
