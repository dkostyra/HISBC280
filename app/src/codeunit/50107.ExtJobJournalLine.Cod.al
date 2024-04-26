codeunit 50107 HISExtJobJournalLine
{

    [EventSubscriber(ObjectType::Table, Database::"Job Journal Line", OnAfterAssignResourceValues, '', false, false)]
    local procedure SetGenProdPostingGroupAfterAssignResourceValue(var JobJournalLine: Record "Job Journal Line")
    var
        WorkPackage: Record "KVSPSAWork Package";
    begin
        if WorkPackage.Get(JobJournalLine."KVSPSAWork Package Code") then
            if WorkPackage."HISGen. Prod. Posting Group" <> '' then
                JobJournalLine."Gen. Prod. Posting Group" := WorkPackage."HISGen. Prod. Posting Group";
    end;

    [EventSubscriber(ObjectType::Table, Database::"Job Journal Line", OnBeforeCopyFromResource, '', false, false)]
    local procedure HandleTravelCostWorkPAckageBeforeCopyFromResource(var JobJournalLine: Record "Job Journal Line")
    var
        HISSingleInstanceMgt: Codeunit HISSingleInstanceManagement;
    begin
        HISSingleInstanceMgt.SetGeneralProductPostingGroupFromJobJournal(JobJournalLine."Gen. Prod. Posting Group");
    end;

    [EventSubscriber(ObjectType::Table, Database::"Job Journal Line", OnAfterAssignResourceValues, '', false, false)]
    local procedure HandleTravelCostWorkPAckageAfterAssignResourceValues(var JobJournalLine: Record "Job Journal Line")
    var
        KVSPSAWorkPackage: Record "KVSPSAWork Package";
        HISSingleInstanceMgt: Codeunit HISSingleInstanceManagement;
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
