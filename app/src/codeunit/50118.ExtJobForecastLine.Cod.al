codeunit 50118 HISExtJobForecastLine
{
#pragma warning disable AL0432 // RollingPlanning
    local procedure FillJobAccountSetup(var KVSPSAJobForecastLine: Record "KVSPSAJob Forecast Line")
#pragma warning restore AL0432
    var
        Job: Record Job;
        KVSPSAJobAccountSetupNew: Record KVSPSAJobAccountSetupNew;
        GeneralProductPostingGroup: Code[20];
        SalesAccount, UsageAccount : Code[20];
    begin
        if KVSPSAJobForecastLine.Type <> KVSPSAJobForecastLine.Type::"Work Package" then
            exit;
        SalesAccount := '';
        UsageAccount := '';
        KVSPSAJobForecastLine.TestField("Job No.");
        Job.Get(KVSPSAJobForecastLine."Job No.");

        GeneralProductPostingGroup := KVSPSAJobForecastLine.GetGeneralProductPostingGroup();

        KVSPSAJobAccountSetupNew.FindJobAccount(GeneralProductPostingGroup, Job."KVSPSAJob Type", KVSPSAJobForecastLine."Work Package Code", KVSPSAJobForecastLine."Phase Code", SalesAccount, UsageAccount);
#pragma warning disable AL0432 // RollingPlanning        
        KVSPSAJobForecastLine."HISSales Job Account No." := SalesAccount;
        KVSPSAJobForecastLine."HISJob Account No." := UsageAccount;
#pragma warning restore AL0432
    end;

#pragma warning disable AL0432 // RollingPlanning    
    [EventSubscriber(ObjectType::Table, Database::"KVSPSAJob Forecast Line", OnBeforeInsertEvent, '', false, false)]
    local procedure FillJobAccountSetupOnBeforeInsert(var Rec: Record "KVSPSAJob Forecast Line"; RunTrigger: Boolean)
#pragma warning restore AL0432    
    begin
        FillJobAccountSetup(Rec);
    end;

#pragma warning disable AL0432 // RollingPlanning
    [EventSubscriber(ObjectType::Table, Database::"KVSPSAJob Forecast Line", OnBeforeModifyEvent, '', false, false)]
    local procedure FillJobAccountSetupOnBeforeModify(var Rec: Record "KVSPSAJob Forecast Line"; var xRec: Record "KVSPSAJob Forecast Line"; RunTrigger: Boolean)
#pragma warning restore AL0432    
    begin
        FillJobAccountSetup(Rec);
    end;
}