#pragma warning disable AL0432 // TODO: - // ToDo : Forecast
codeunit 50118 HISExtJobForecastLine
{
    local procedure FillJobAccountSetup(var KVSPSAJobForecastLine: Record "KVSPSAJob Forecast Line")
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
        KVSPSAJobForecastLine."HISSales Job Account No." := SalesAccount;

        KVSPSAJobAccountSetupNew.FindJobAccount(GeneralProductPostingGroup, Job."KVSPSAJob Type", KVSPSAJobForecastLine."Work Package Code", KVSPSAJobForecastLine."Phase Code", SalesAccount, UsageAccount);
        KVSPSAJobForecastLine."HISJob Account No." := UsageAccount;
    end;

    [EventSubscriber(ObjectType::Table, Database::"KVSPSAJob Forecast Line", OnBeforeInsertEvent, '', false, false)]
    local procedure FillJobAccountSetupOnBeforeInsert(var Rec: Record "KVSPSAJob Forecast Line"; RunTrigger: Boolean)
    begin
        FillJobAccountSetup(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"KVSPSAJob Forecast Line", OnBeforeModifyEvent, '', false, false)]
    local procedure FillJobAccountSetupOnBeforeModify(var Rec: Record "KVSPSAJob Forecast Line"; var xRec: Record "KVSPSAJob Forecast Line"; RunTrigger: Boolean)
    begin
        FillJobAccountSetup(Rec);
    end;
}
#pragma warning restore AL0432