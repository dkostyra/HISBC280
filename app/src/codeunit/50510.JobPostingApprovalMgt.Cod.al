// TODO HIS Prüfen, ob diese Events wirklich benötigt werden, JobDeactivated, JobPostingAllowed
codeunit 50510 HISJobPostingApprovalMgt
{
    internal procedure IsJobDeactivated(JobNo: Code[20])
    var
        Job: Record Job;
        UserSetup: Record "User Setup";
        JobIsDeactivatedMsg: Label 'For Job %1 a deactivation was already posted.';
    begin
        Job.Get(JobNo);
        if not Job."HISDeactivated with Cl Invoice" then
            exit;

        UserSetup.Get(UserId);
        if UserSetup."HISEdit Job Closing" or UserSetup."HISEdit Job Sales Correction" then
            Message(JobIsDeactivatedMsg, JobNo);
    end;

    internal procedure IsJobPostingAllowed(JobNo: Code[20]; PostingDate: Date)
    var
        Job: Record Job;
        UserSetup: Record "User Setup";
        NoPostingAllowedErr: Label 'For the job %1 no further postings after %2 are allowed.';
    begin
        // called in codeunit 86
        UserSetup.Get(UserId);
        if UserSetup."HISEdit Job Closing" then
            exit;
        Job.Get(JobNo);
        if (Job."HISPostings Allowed Until" < PostingDate) and
           (Job."HISPostings Allowed Until" <> 0D)
        then
            Error(NoPostingAllowedErr, JobNo, Job."HISPostings Allowed Until");
    end;
}
