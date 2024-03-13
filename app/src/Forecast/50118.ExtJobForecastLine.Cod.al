#pragma warning disable AL0432 // TODO: - // ToDo : Forecast
codeunit 50118 "HISExt. Job Forecast Line"
{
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

    internal procedure GetGenProductPostingGrp(var JobForecastLineVar: Record "KVSPSAJob Forecast Line"): Code[10]
    var
        WorkPackageLoc: Record "KVSPSAWork Package";
        ExtWorkPackageLoc: Codeunit "HISExt. Work Package";
    begin
        if (JobForecastLineVar.Type <> JobForecastLineVar.Type::"Work Package") or
           (JobForecastLineVar."Work Package Code" = '')
        then
            exit('');
        WorkPackageLoc.Get(JobForecastLineVar."Work Package Code");
        exit(ExtWorkPackageLoc.GetProductPostingGrp(WorkPackageLoc));
    end;

    local procedure FillJobAccountSetup(var JobForecastLineVar: Record "KVSPSAJob Forecast Line")
    var
        JobLoc: Record Job;
        JobAccountSetupLoc: Record KVSPSAJobAccountSetupNew;
        ProductPostGrpLoc: Code[10];
        SalesAccountLoc: Code[20];
        UsageAccountLoc: Code[20];
    begin
        if JobForecastLineVar.Type <> JobForecastLineVar.Type::"Work Package" then
            exit;
        SalesAccountLoc := '';
        UsageAccountLoc := '';
        JobForecastLineVar.TestField("Job No.");
        JobLoc.Get(JobForecastLineVar."Job No.");

        ProductPostGrpLoc := GetGenProductPostingGrp(JobForecastLineVar);

        JobAccountSetupLoc.FindJobAccount(ProductPostGrpLoc, JobLoc."KVSPSAJob Type", JobForecastLineVar."Work Package Code", JobForecastLineVar."Phase Code", SalesAccountLoc, UsageAccountLoc);
        JobForecastLineVar."HISSales Job Account No." := SalesAccountLoc;

        JobAccountSetupLoc.FindJobAccount(ProductPostGrpLoc, JobLoc."KVSPSAJob Type", JobForecastLineVar."Work Package Code", JobForecastLineVar."Phase Code", SalesAccountLoc, UsageAccountLoc);
        JobForecastLineVar."HISJob Account No." := UsageAccountLoc;
    end;
}
#pragma warning restore AL0432