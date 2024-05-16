codeunit 50059 HISTimeManagement
{
    // TODO 24.1/24.2
    //[EventSubscriber(ObjectType::Codeunit, Codeunit::KVSPSATimeManagement, KVSPSAOnBeforeTestJobStatus, '', false, false)]
    local procedure CheckJobStatusBasedOnJobOnBeforeTestJobStatus(var Job: Record Job; IsHandled: Boolean)
    var
        JobStatusInvalidErr: Label 'Project %1 is in Status %2. Times cannot be posted in this status.', Comment = '%1 = ,%2 = ';
    begin
        if (Job."HISJob Posting in Quote" and not (Job.Status in [Job.Status::Quote, Job.Status::Open])) or
         (not Job."HISJob Posting in Quote" and not (Job.Status in [Job.Status::Open]))
        then
            Error(JobStatusInvalidErr, Job."No.", Job.Status);
    end;

    local procedure CheckOtherResourceDimFilter(UserSetup: Record "User Setup"; ResNo: Code[20]);
    var
        Resource: Record Resource;
        NoTimeEntryErr: Label 'You are not allowed to enter, post or change times for resource %1.', Comment = 'Sie dürfen für Ressource %1 keine Zeiten erfassen, buchen oder ändern.';
    begin
        if not UserSetup."KVSPSAOther Resources" or
           (UserSetup."HISCost Center Filter ZDE" = '')
        then
            exit;

        Resource.SetRange("No.", ResNo);
        Resource.SetFilter("Global Dimension 1 Code", UserSetup."HISCost Center Filter ZDE");
        if not Resource.FindFirst() then
            Error(NoTimeEntryErr, ResNo);
    end;

    // TODO 24.1/24.2
    // [EventSubscriber(ObjectType::Codeunit, Codeunit::KVSPSATimeManagement, KVSPSAOnBeforeValidateResNoWithResAdministration, '', false, false)]
    local procedure CheckOtherResourceDimFilterOnBeforeValidateResNoWithResAdministration(var ResNo: Code[20]; var UserSetup: Record "User Setup"; IsHandled: Boolean)
    begin
        CheckOtherResourceDimFilter(UserSetup, ResNo);
    end;
}