codeunit 50106 "HISExt. Job"
{
    var
        HISMgt: Codeunit "HIS Management";

    local procedure BlockPSP(JobNoPar: Code[20])
    var
        PSAJobPSPHeaderLoc: Record KVSPSAJobPSPHeader;
    begin
        PSAJobPSPHeaderLoc.Reset();
        PSAJobPSPHeaderLoc.SetRange("Job No.", JobNoPar);
        if PSAJobPSPHeaderLoc.FindFirst() then
            repeat
                PSAJobPSPHeaderLoc.Validate(Blocked, true);
                PSAJobPSPHeaderLoc.Modify();
            until PSAJobPSPHeaderLoc.Next() = 0;
    end;

    // TODO new PSA
    // [EventSubscriber(ObjectType::Table, Database::"Jobs Setup", KVSPSAOnGetEnableStateChangeAfterClosingInvoice, '', false, false)]
    local procedure HandleUserSpecificEditJobsWithClosingInvoices(var EnableStateChangeAfterClosingInvoice: Boolean)
    var
        UserSetup: Record "User Setup";
    begin
        UserSetup.Get(UserId());
        EnableStateChangeAfterClosingInvoice := UserSetup."HISEdit Job Closing";
        // TODO - Ggfs. Projekt einrichtung mit abfragen? JobsSetup Parameter hinzufügen :)
    end;

    // TODO new PSA
    //  [EventSubscriber(ObjectType::Table, Database::Job, KVSPSAOnAfterSetFilterPurchaseLineInCheckToFinish, '', false, false)]
    local procedure SetFilterOnDocumentTypeOnAfterSetFilterPurchaseLineInCheckToFinish(Job: Record Job; var PurchaseLine: Record "Purchase Line")
    var
        JobsSetup: Record "Jobs Setup";
    begin
        JobsSetup.Get();
        if JobsSetup."HISNo Quote Check Job finish" then
            PurchaseLine.SetFilter("Document Type", '<>%1', Enum::"Purchase Document Type"::Quote);
    end;

    // TODO new PSA
    //  [EventSubscriber(ObjectType::Table, Database::Job, KVSPSAOnBeforeTestClosingInvoiveCreated, '', false, false)]
    local procedure SkipCheckOnBeforeTestClosingInvoiveCreated(var Job: Record Job; var IsHandled: Boolean)
    begin
        if not Job.JobLedgEntryExist() then
            IsHandled := true;
    end;

    // TODO new PSA
    // [EventSubscriber(ObjectType::Codeunit, Codeunit::KVSPSAEntryChangingManagement, KVSPSAOnAfterUpdatePSPLineFromJob, '', false, false)]
    local procedure UpdateDocsAfterUpdatePSPLineFromJob(Job: Record Job; FromDelete: Boolean; DefaultDimension: Record "Default Dimension"; UserQuestion: Boolean; ExistingData: Boolean; ChangePSPDim: Boolean)
    var
        HISManagement: Codeunit "HIS Management";
    begin
        HISManagement.UpdateDocsFromJob(Job, FromDelete, DefaultDimension, UserQuestion);
    end;

    [EventSubscriber(ObjectType::Table, Database::Job, OnAfterValidateEvent, "KVSPSAClosing Invoice created", false, false)]
    local procedure BlockPSPAfterClosingInvoiceCreated(var Rec: Record Job; var xRec: Record Job; CurrFieldNo: Integer)
    begin
        if Rec."KVSPSAClosing Invoice created" then
            BlockPSP(Rec."No.");
    end;

    [EventSubscriber(ObjectType::Table, Database::Job, OnBeforeValidateEvent, Status, false, false)]
    local procedure CheckUserPermissionBeforeCompleteStatusInJob(var Rec: Record Job; var xRec: Record Job; CurrFieldNo: Integer)
    var
        UserSetupLoc: Record "User Setup";
    begin
        if Rec.Status <> xRec.Status then
            if Rec.Status = Rec.Status::Completed then begin
                UserSetupLoc.Get(UserId);
                UserSetupLoc.TestField("HISSet Job Status to Completed", true);
            end;
    end;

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

    [EventSubscriber(ObjectType::Table, Database::Job, OnAfterValidateEvent, "KVSPSAResponsibility Center", false, false)]
    local procedure UpdateDocsFromJobAfterValidateResponsibilityCenterInJob(var Rec: Record Job; var xRec: Record Job; CurrFieldNo: Integer)
    var
        DefDim: Record "Default Dimension";
        DimValue: Record "Dimension Value";
        GLSetup: Record "General Ledger Setup";
    begin
        // HIS253.DAKO++
        GLSetup.Get();
        DefDim."Dimension Code" := GLSetup."Global Dimension 1 Code";
        DefDim."Dimension Value Code" := Rec."Global Dimension 1 Code";
        if Rec."Global Dimension 1 Code" = '' then
            HISMgt.UpdateDocsFromJob(Rec, true, DefDim, true)
        else begin
            DimValue.Get(DefDim."Dimension Code", DefDim."Dimension Value Code");
            HISMgt.UpdateDocsFromJob(Rec, false, DefDim, true);
        end;
        // HIS253.DAKO--
    end;
}
