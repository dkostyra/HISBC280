codeunit 50071 "HISExt. Job Jnl.-Check Line"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-12-13  stw     39           Outline Agreement Accrual Check


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, 1011, 'OnAfterRunCheck', '', false, false)]
    local procedure CheckJobJnlLineAccrualWPPostingAfterRunCheckJobJournalLine(var JobJnlLine: Record "Job Journal Line")
    var
        OutlineAgreementAccrualMgt: Codeunit "Outline Agreement Accrual Mgt.";
    begin
        OutlineAgreementAccrualMgt.CheckJobJnlLineAccrualWPPosting(JobJnlLine);
    end;
}

