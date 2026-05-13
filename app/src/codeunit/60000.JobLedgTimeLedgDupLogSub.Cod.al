codeunit 60000 HISJobLedgTimeLedgDupLogSub
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::KVSPSAJobTransferLine, KVSPSAOnAfterCopyFieldsFromZDELineToJobJnlLine, '', false, false)]
    local procedure LogDuplicateTimeLedgerKVSPSAOnAfterCopyFieldsFromZDELineToJobJnlLine(var JobJournalLine: Record "Job Journal Line")
    var
        ExistingJobLedgerEntry: Record "Job Ledger Entry";
    begin
        if JobJournalLine."KVSPSAEntry No. Time Ledger" = 0 then
            exit;

        ExistingJobLedgerEntry.SetRange("KVSPSAEntry No. Time Ledger", JobJournalLine."KVSPSAEntry No. Time Ledger");
        if not ExistingJobLedgerEntry.FindFirst() then
            exit;

        // Journal level: job ledger entry does not exist yet (Job Ledger Entry No. = 0)
        InsertLogEntry(0, JobJournalLine."Job No.", JobJournalLine."KVSPSAEntry No. Time Ledger",
            ExistingJobLedgerEntry."Entry No.", JobJournalLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Job Jnl.-Post Line", OnAfterJobLedgEntryInsert, '', false, false)]
    local procedure LogDuplicateTimeLedgerOnAfterJobLedgEntryInsert(var JobLedgerEntry: Record "Job Ledger Entry"; JobJournalLine: Record "Job Journal Line")
    var
        ExistingJobLedgerEntry: Record "Job Ledger Entry";
    begin
        if JobLedgerEntry."KVSPSAEntry No. Time Ledger" = 0 then
            exit;

        ExistingJobLedgerEntry.SetRange("KVSPSAEntry No. Time Ledger", JobLedgerEntry."KVSPSAEntry No. Time Ledger");
        ExistingJobLedgerEntry.SetFilter("Entry No.", '<>%1', JobLedgerEntry."Entry No.");
        if not ExistingJobLedgerEntry.FindFirst() then
            exit;

        // Job ledger entry level: job ledger entry was just inserted
        InsertLogEntry(JobLedgerEntry."Entry No.", JobLedgerEntry."Job No.", JobLedgerEntry."KVSPSAEntry No. Time Ledger",
            ExistingJobLedgerEntry."Entry No.", JobJournalLine);
    end;

    [InherentPermissions(PermissionObjectType::TableData, Database::HISJobLedgTimeLedgDupLog, 'I')]
    local procedure InsertLogEntry(JobLedgerEntryNo: Integer; JobNo: Code[20]; TimeLedgerEntryNo: Integer; ExistingJobLedgerEntryNo: Integer; JobJournalLine: Record "Job Journal Line")
    var
        LogEntry: Record HISJobLedgTimeLedgDupLog;
    begin
        LogEntry.Init();
        LogEntry."Date Time" := CurrentDateTime;
        LogEntry."User ID" := CopyStr(UserId, 1, MaxStrLen(LogEntry."User ID"));
        LogEntry."Job Ledger Entry No." := JobLedgerEntryNo;
        LogEntry."Job No." := JobNo;
        LogEntry."Time Ledger Entry No." := TimeLedgerEntryNo;
        LogEntry."Existing Job Ledger Entry No." := ExistingJobLedgerEntryNo;
        LogEntry."Jnl. Template Name" := JobJournalLine."Journal Template Name";
        LogEntry."Jnl. Batch Name" := JobJournalLine."Journal Batch Name";
        LogEntry."Jnl. Line No." := JobJournalLine."Line No.";
        LogEntry."Jnl. Document No." := JobJournalLine."Document No.";
        LogEntry."Jnl. Posting Date" := JobJournalLine."Posting Date";
        //LogEntry.SetCallStack(SessionInformation.CallStack);
        LogEntry.Insert(false);
    end;
}
