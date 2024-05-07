codeunit 50096 HISCreateJobWithTemplate
{
    // TODO PSA NEW
    //[EventSubscriber(ObjectType::Codeunit, Codeunit::"KVSPSACreate Job With Template", KVSPSAOnBeforeInitNoSeries, '', false, false)]
    local procedure GetJobNoOnBeforeInitNoSeries(var JobTemplate: Record "KVSPSAJob Template"; var Job: Record Job; xJob: Record Job; var IsHandled: Boolean)
    var
        JobSetup: Record "Jobs Setup";
        SingleInstanceMgt: Codeunit HISSingleInstanceManagement;
        NoSeriesMgt: Codeunit NoSeriesManagement;
        NoSeriesCode: Code[20];
    begin
        JobSetup.LoadFields("HISIgnoreNoSeries Job Template", "Job Nos.");
        JobSetup.Get();
        if not JobSetup."HISIgnoreNoSeries Job Template" then
            exit;

        NoSeriesCode := SingleInstanceMgt.GetJobNoSeries();
        if NoSeriesCode <> '' then
            NoSeriesMgt.InitSeries(JobSetup."Job Nos.", NoSeriesCode, 0D, Job."No.", Job."No. Series")
        else
            if Job."No." = '' then
                if NoSeriesMgt.SelectSeries(JobSetup."Job Nos.", '', Job."No. Series") then
                    NoSeriesMgt.SetSeries(Job."No.")
                else
                    NoSeriesMgt.InitSeries(JobSetup."Job Nos.", JobTemplate."No. Series", 0D, Job."No.", Job."No. Series");
        Job.HISSetNoSeriesForNewJob(Job."No. Series");
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"KVSPSACreate Job With Template", KVSPSAOnCopyFieldsFromTemplate, '', false, false)]
    local procedure TransferAndClearFieldsOnCopyFieldsFromTemplate(var Job: Record Job; var JobTemplate: Record "KVSPSAJob Template")
    var
        JobSetup: Record "Jobs Setup";
        SingleInstanceMgt: Codeunit HISSingleInstanceManagement;
        NoSeriesCode: Code[20];
    begin
        Job."KVSPSAResponsibility Center" := JobTemplate."HISResponsibility Center";
        Job."KVSPSAAdv./Paym. Planing Level" := JobTemplate."HISAdv./Paym. Planning Level";

        JobSetup.LoadFields("HISIgnoreNoSeries Job Template");
        JobSetup.Get();
        if not JobSetup."HISIgnoreNoSeries Job Template" then
            exit;

        NoSeriesCode := SingleInstanceMgt.GetJobNoSeries();
        if NoSeriesCode <> Job."No. Series" then
            Job."No. Series" := NoSeriesCode;
    end;
}