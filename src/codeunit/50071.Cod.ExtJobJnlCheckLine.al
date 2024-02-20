codeunit 50071 "HISExt. Job Jnl.-Check Line"
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Job Jnl.-Check Line", 'OnAfterRunCheck', '', false, false)]
    local procedure CheckJobJnlLineAccrualWPPostingAfterRunCheckJobJournalLine(var JobJnlLine: Record "Job Journal Line")
    var
        OutlineAgreementAccrualMgt: Codeunit "Outline Agreement Accrual Mgt.";
    begin
        OutlineAgreementAccrualMgt.CheckJobJnlLineAccrualWPPosting(JobJnlLine);
    end;
}
