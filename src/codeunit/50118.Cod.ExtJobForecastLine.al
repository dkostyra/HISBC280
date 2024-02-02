codeunit 50118 "HISExt. Job Forecast Line"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-15  stw     54           New Functions for Addition Calculation
    // TODO FCRP (Forecast Rolling planning)

    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Table, 5026101, 'OnBeforeInsertEvent', '', false, false)]
    local procedure FillJobAccountSetupOnBeforeInsert(var Rec: Record "KVSPSAJob Forecast Line"; RunTrigger: Boolean)
    begin
        FillJobAccountSetup(Rec);
    end;

    [EventSubscriber(ObjectType::Table, 5026101, 'OnBeforeModifyEvent', '', false, false)]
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
        then begin
            exit('');
        end;
        WorkPackageLoc.Get(JobForecastLineVar."Work Package Code");
        exit(ExtWorkPackageLoc.GetProductPostingGrp(WorkPackageLoc));
    end;

    local procedure FillJobAccountSetup(var JobForecastLineVar: Record "KVSPSAJob Forecast Line")
    var
        JobLoc: Record Job;
        JobAccountSetupLoc: Record KVSPSAJobAccountSetupNew;
        SalesAccountLoc: Code[20];
        UsageAccountLoc: Code[20];
        ProductPostGrpLoc: Code[10];
    begin
        if JobForecastLineVar.Type <> JobForecastLineVar.Type::"Work Package" then begin
            exit;
        end;
        SalesAccountLoc := '';
        UsageAccountLoc := '';
        JobForecastLineVar.TestField("Job No.");
        JobLoc.Get(JobForecastLineVar."Job No.");

        ProductPostGrpLoc := GetGenProductPostingGrp(JobForecastLineVar);

        JobAccountSetupLoc.FindJobAccount(ProductPostGrpLoc, JobLoc."KVSPSAJob Type", JobForecastLineVar."Work Package Code", Jobforecastlinevar."Phase Code", SalesAccountLoc, UsageAccountLoc);
        JobForecastLineVar."HISSales Job Account No." := SalesAccountLoc;

        JobAccountSetupLoc.FindJobAccount(ProductPostGrpLoc, JobLoc."KVSPSAJob Type", JobForecastLineVar."Work Package Code", Jobforecastlinevar."Phase Code", SalesAccountLoc, UsageAccountLoc);
        JobForecastLineVar."HISJob Account No." := UsageAccountLoc;
    end;
}

