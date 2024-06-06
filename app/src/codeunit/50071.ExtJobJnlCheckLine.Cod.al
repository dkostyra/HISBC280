codeunit 50071 "HISExt. Job Jnl.-Check Line"
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Job Jnl.-Check Line", OnAfterRunCheck, '', false, false)]
    local procedure CheckJobJnlLineAccrualWPPostingAfterRunCheckJobJournalLine(var JobJnlLine: Record "Job Journal Line")
    var
        OutlineAgreementAccrualMgt: Codeunit "Outline Agreement Accrual Mgt.";
    begin
        OutlineAgreementAccrualMgt.CheckJobJnlLineAccrualWPPosting(JobJnlLine);
    end;

    // TODO: New Event
    //[EventSubscriber(ObjectType::Codeunit, Codeunit::"KVSPSAJob Jnl.-Check Line", KVSPSAOnBeforeCheckJobStatus, '', false, false)]
    local procedure CheckStatusBasedOnJobOnBeforeCheckJobStatus(JobJnlLine: Record "Job Journal Line"; Job: Record Job; var IsHandled: Boolean)
    begin
        if not Job."HISJob Posting in Quote" then
            Job.TestField(Status, Job.Status::Open)
        else
            if not (Job.Status in [Job.Status::Quote, Job.Status::Open]) then
                Job.FieldError(Status);
        IsHandled := true;
    end;

}
