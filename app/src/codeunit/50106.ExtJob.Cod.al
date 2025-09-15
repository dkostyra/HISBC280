codeunit 50106 "HISExt. Job"
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"KVSPSACreate Job With Template", KVSPSAOnCopyFieldsFromTemplate, '', false, false)]
    local procedure CopyFieldsFromTemplateOnJobCreation(var Job: Record Job; var JobTemplate: Record "KVSPSAJob Template")
    begin
        Job."HISIndividual Field Caption 1" := JobTemplate."HISIndividual Field Caption 1";
        Job."HISIndividual Field Value 1" := JobTemplate."HISIndividual Field Value 1";
        Job."HISIndividual Field Caption 2" := JobTemplate."HISIndividual Field Caption 2";
        Job."HISIndividual Field Value 2" := JobTemplate."HISIndividual Field Value 2";
        Job."HISIndividual Field Caption 3" := JobTemplate."HISIndividual Field Caption 3";
        Job."HISIndividual Field Value 3" := JobTemplate."HISIndividual Field Value 3";
        Job."HISIndividual Field Caption 4" := JobTemplate."HISIndividual Field Caption 4";
        Job."HISIndividual Field Value 4" := JobTemplate."HISIndividual Field Value 4";
        Job."HISIndividual Field Caption 5" := JobTemplate."HISIndividual Field Caption 5";
        Job."HISIndividual Field Value 5" := JobTemplate."HISIndividual Field Value 5";
        Job."HISIndividual Field Caption 6" := JobTemplate."HISIndividual Field Caption 6";
        Job."HISIndividual Field Value 6" := JobTemplate."HISIndividual Field Value 6";
        Job.Validate("HISOutline Agreement No.", JobTemplate."HISOutline Agreement No.");
        Job."KVSPSAResponsibility Center" := JobTemplate."HISResponsibility Center";
    end;

    [EventSubscriber(ObjectType::Table, Database::"Jobs Setup", KVSPSAOnGetEnableStateChangeAfterClosingInvoice, '', false, false)]
    local procedure HandleUserSpecificEditJobsWithClosingInvoices(var EnableStateChangeAfterClosingInvoice: Boolean; var JobsSetup: Record "Jobs Setup")
    var
        UserSetup: Record "User Setup";
    begin
        UserSetup.Get(UserId());
        EnableStateChangeAfterClosingInvoice := UserSetup."HISEdit Job Closing";
    end;

    [EventSubscriber(ObjectType::Table, Database::Job, KVSPSAOnAfterSetFilterPurchaseLineInCheckToFinish, '', false, false)]
    local procedure SetFilterOnDocumentTypeOnAfterSetFilterPurchaseLineInCheckToFinish(Job: Record Job; var PurchaseLine: Record "Purchase Line")
    var
        JobsSetup: Record "Jobs Setup";
    begin
        JobsSetup.Get();
        if JobsSetup."HISNo Quote Check Job finish" then
            PurchaseLine.SetFilter("Document Type", '<>%1', Enum::"Purchase Document Type"::Quote);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::KVSPSAValidateJobStatusProc, KVSPSAOnBeforeTestClosingInvoiveCreated, '', false, false)]
    local procedure SkipCheckOnBeforeTestClosingInvoiveCreated(var Job: Record Job; var IsHandled: Boolean)
    begin
        if not Job.JobLedgEntryExist() then
            IsHandled := true;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::KVSPSAEntryChangingManagement, KVSPSAOnAfterUpdatePSPLineFromJob, '', false, false)]
    local procedure UpdateDocsAfterUpdatePSPLineFromJob(Job: Record Job; FromDelete: Boolean; DefaultDimension: Record "Default Dimension"; UserQuestion: Boolean; ExistingData: Boolean; ChangePSPDim: Boolean)
    var
        HISManagement: Codeunit HISManagement;
    begin
        HISManagement.UpdateDocsFromJob(Job, FromDelete, DefaultDimension, UserQuestion);
    end;
}
