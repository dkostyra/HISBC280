// ---------------------------------------------------------------
// HÖRMANN INFORMATIONSSYSTEME GmbH
// ---------------------------------------------------------------
// Date        Dev     Ticket      Description
// ---------------------------------------------------------------
// 2026-07-24  RLe                 new Object - Debugging: log which
//                                 "Job Jnl.-Post Line" event was
//                                 raised for a job journal line that
//                                 has a related Job Time Ledger Entry.

codeunit 69486 HISJobTimeLedgExistLogSub
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Job Jnl.-Post Line", 'OnBeforeCode', '', false, false)]
    local procedure LogOnBeforeCode(var JobJournalLine: Record "Job Journal Line")
    var
        JobTimeLedgExistLog: Record HISJobTimeLedgExistLog;
    begin
        JobTimeLedgExistLog.LogEvent(JobTimeLedgExistLog."Event Name"::OnBeforeCode, JobJournalLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Job Jnl.-Post Line", 'OnBeforeCreateJobRegister', '', false, false)]
    local procedure LogOnBeforeCreateJobRegister(var JobJournalLine: Record "Job Journal Line")
    var
        JobTimeLedgExistLog: Record HISJobTimeLedgExistLog;
    begin
        JobTimeLedgExistLog.LogEvent(JobTimeLedgExistLog."Event Name"::OnBeforeCreateJobRegister, JobJournalLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Job Jnl.-Post Line", 'OnCreateJobLedgEntryOnBeforeAssignQtyCostPrice', '', false, false)]
    local procedure LogOnCreateJobLedgEntryOnBeforeAssignQtyCostPrice(var JobLedgEntry: Record "Job Ledger Entry"; JobJournalLine: Record "Job Journal Line"; var IsHandled: Boolean)
    var
        JobTimeLedgExistLog: Record HISJobTimeLedgExistLog;
    begin
        JobTimeLedgExistLog.LogEvent(JobTimeLedgExistLog."Event Name"::OnCreateJobLedgEntryOnBeforeAssignQtyCostPrice, JobJournalLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Job Jnl.-Post Line", 'OnCreateJobLedgerEntryOnAfterAssignLedgerEntryTypeAndNo', '', false, false)]
    local procedure LogOnCreateJobLedgerEntryOnAfterAssignLedgerEntryTypeAndNo(var JobLedgEntry: Record "Job Ledger Entry"; JobJournalLine: Record "Job Journal Line"; GLEntryNo: Integer)
    var
        JobTimeLedgExistLog: Record HISJobTimeLedgExistLog;
    begin
        JobTimeLedgExistLog.LogEvent(JobTimeLedgExistLog."Event Name"::OnCreateJobLedgerEntryOnAfterAssignLedgerEntryTypeAndNo, JobJournalLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Job Jnl.-Post Line", 'OnBeforeJobLedgEntryInsert', '', false, false)]
    local procedure LogOnBeforeJobLedgEntryInsert(var JobLedgerEntry: Record "Job Ledger Entry"; JobJournalLine: Record "Job Journal Line")
    var
        JobTimeLedgExistLog: Record HISJobTimeLedgExistLog;
    begin
        JobTimeLedgExistLog.LogEvent(JobTimeLedgExistLog."Event Name"::OnBeforeJobLedgEntryInsert, JobJournalLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Job Jnl.-Post Line", 'OnBeforeApplyUsageLink', '', false, false)]
    local procedure LogOnBeforeApplyUsageLink(var JobLedgerEntry: Record "Job Ledger Entry"; var JobJournalLine: Record "Job Journal Line"; var IsHandled: Boolean)
    var
        JobTimeLedgExistLog: Record HISJobTimeLedgExistLog;
    begin
        JobTimeLedgExistLog.LogEvent(JobTimeLedgExistLog."Event Name"::OnBeforeApplyUsageLink, JobJournalLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Job Jnl.-Post Line", 'OnAfterApplyUsageLink', '', false, false)]
    local procedure LogOnAfterApplyUsageLink(var JobLedgerEntry: Record "Job Ledger Entry")
    var
        JobTimeLedgExistLog: Record HISJobTimeLedgExistLog;
    begin
        JobTimeLedgExistLog.LogEvent(JobTimeLedgExistLog."Event Name"::OnAfterApplyUsageLink, JobLedgerEntry);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Job Jnl.-Post Line", 'OnAfterRunCode', '', false, false)]
    local procedure LogOnAfterRunCode(var JobJournalLine: Record "Job Journal Line"; var JobLedgEntryNo: Integer; var JobRegister: Record "Job Register"; var NextEntryNo: Integer)
    var
        JobTimeLedgExistLog: Record HISJobTimeLedgExistLog;
    begin
        JobTimeLedgExistLog.LogEvent(JobTimeLedgExistLog."Event Name"::OnAfterRunCode, JobJournalLine);
    end;
}
