// ---------------------------------------------------------------
// HÖRMANN INFORMATIONSSYSTEME GmbH
// ---------------------------------------------------------------
// Date        Dev     Ticket      Description
// ---------------------------------------------------------------
// 2026-01-21  AnMa    200177342   Copy field "Business Area" from "Job Template" to Job
// 2026-04-13  AnMa    200179918   Copy field "HISPayment Terms Code" from "Job Template" to Job

codeunit 50096 HISCreateJobWithTemplate
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"KVSPSACreate Job With Template", KVSPSAOnBeforeInitNoSeries, '', false, false)]
    local procedure GetJobNoOnBeforeInitNoSeries(var JobTemplate: Record "KVSPSAJob Template"; var Job: Record Job; xJob: Record Job; var IsHandled: Boolean)
    var
        JobSetup: Record "Jobs Setup";
        SingleInstanceMgt: Codeunit HISSingleInstanceManagement;
        NoSeries: Codeunit "No. Series";
        NoSeriesCode: Code[20];
    begin
        JobSetup.LoadFields("HISIgnoreNoSeries Job Template", "Job Nos.");
        JobSetup.Get();
        if not JobSetup."HISIgnoreNoSeries Job Template" then
            exit;

        NoSeriesCode := SingleInstanceMgt.GetJobNoSeries();
        if NoSeriesCode <> '' then begin
            NoSeries.TestAreRelated(JobSetup."Job Nos.", NoSeriesCode);
            Job."No." := NoSeries.GetNextNo(NoSeriesCode, 0D);
        end else
            if Job."No." = '' then
                if NoSeries.LookupRelatedNoSeries(JobSetup."Job Nos.", Job."No. Series") then
                    Job."No." := NoSeries.GetNextNo(Job."No. Series")
                else
                    Job."No." := NoSeries.GetNextNo(JobTemplate."No. Series");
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
        // Start HIS Ticket#200177342
        Job."HISBusiness Area" := JobTemplate."HISBusiness Area";
        // Stop HIS Ticket#200177342       

        // Start HIS Ticket#200179918
        Job.Validate("Payment Terms Code", JobTemplate."HISPayment Terms Code");
        // Stop HIS Ticket#200179918

        JobSetup.LoadFields("HISIgnoreNoSeries Job Template");
        JobSetup.Get();
        if not JobSetup."HISIgnoreNoSeries Job Template" then
            exit;

        NoSeriesCode := SingleInstanceMgt.GetJobNoSeries();
        if NoSeriesCode <> Job."No. Series" then
            Job."No. Series" := NoSeriesCode;
    end;
}