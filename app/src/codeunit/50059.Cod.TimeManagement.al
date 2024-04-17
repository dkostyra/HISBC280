codeunit 50059 HISTimeManagement
{

    // TODO: HIS Change didn't work in BC14. Lookup filter was always set on Open. Current decision: Use standard based on Job Setup field                
    /*
    procedure JobNoOnLookup(ResNo: Code[20]; var JobNo: Code[20]) 

    -> internal procedure FilterJobsForResource(ResNo: Code[20]; var Job: Record Job)
    // START KVS001.stw
    // IF NOT JobSetup."Job Posting in Quote" THEN BEGIN
    IF NOT "Job Posting in Quote" THEN BEGIN // From JOB!
    // STOP KVS001.stw
      SETRANGE(Status,Status::Open);
    END ELSE BEGIN
      SETRANGE(Status,Status::Quote,Status::Open);
    END;

    -> procedure FilterJobs(ResNo: Code[20]; var Job: Record Job)
    // START KVS001.stw
    // IF NOT JobSetup."Job Posting in Quote" THEN BEGIN
    IF NOT JobVar."Job Posting in Quote" THEN BEGIN
    // STOP KVS001.stw
        SETRANGE("Job Status","Job Status"::Open);
    END ELSE BEGIN
        SETRANGE("Job Status","Job Status"::Quote,"Job Status"::Open);
    END;
    */

    // TODO New PSA
    // [EventSubscriber(ObjectType::Codeunit, Codeunit::KVSPSATimeManagement, KVSPSAOnBeforeTestJobStatus, '', false, false)]
    local procedure CheckJobStatusBasedOnJobOnBeforeTestJobStatus(var Job: Record Job; IsHandled: Boolean)
    var
        JobStatusInvalidErr: Label 'Project %1 is in Status %2. Times cannot be posted in this status.', Comment = '%1 = ,%2 = ';
    begin
        if (Job."HISJob Posting in Quote" and not (Job.Status in [Job.Status::Quote, Job.Status::Open])) or
         (not Job."HISJob Posting in Quote" and not (Job.Status in [Job.Status::Open]))
        then
            Error(JobStatusInvalidErr, Job."No.", Job.Status);
    end;

    // TODO New PSA
    // [EventSubscriber(ObjectType::Codeunit, Codeunit::KVSPSATimeManagement, KVSPSAOnBeforeValidateResNoWithResAdministration, '', false, false)]
    local procedure CheckOtherResourceDimFilterOnBeforeValidateResNoWithResAdministration(var ResNo: Code[20]; var UserSetup: Record "User Setup"; IsHandled: Boolean)
    begin
        CheckOtherResourceDimFilter(UserSetup, ResNo);
    end;

    local procedure CheckOtherResourceDimFilter(UserSetup: Record "User Setup"; ResNo: Code[20]);
    VAR
        Resource: Record Resource;
        NoTimeEntryErr: Label 'You are not allowed to enter, post or change times for resource %1.', Comment = 'Sie dürfen für Ressource %1 keine Zeiten erfassen, buchen oder ändern.';
    BEGIN
        if not UserSetup."KVSPSAOther Resources" or
           (UserSetup."HISCost Center Filter ZDE" = '')
        then
            exit;

        Resource.SetRange("No.", ResNo);
        Resource.SetFilter("Global Dimension 1 Code", UserSetup."HISCost Center Filter ZDE");
        if not Resource.FindFirst() then
            Error(NoTimeEntryErr, ResNo);
    END;

}