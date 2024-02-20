codeunit 50064 "Ext. Retrieve Time Ledger Entr"
{
    [EventSubscriber(ObjectType::Report, Report::KVSPSARetrieveTimeLedgEntries, 'KVSPSAOnBeforeInsertJobJnlLineForJobTimeEntry', '', false, false)]
    local procedure TransferOriginalDimensionsBeforeInsertJobJnlLineForJobTimeEntry(var JobJournalLine: Record "Job Journal Line"; JobTimeLedgerEntry: Record KVSPSAJobTimeLedgerEntry)
    begin
        JobJournalLine."Dimension Set ID" := JobTimeLedgerEntry."Dimension Set ID";
        JobJournalLine."Shortcut Dimension 1 Code" := JobTimeLedgerEntry."Shortcut Dimension 1 Code";
        JobJournalLine."Shortcut Dimension 2 Code" := JobTimeLedgerEntry."Shortcut Dimension 2 Code";
    end;

    [EventSubscriber(ObjectType::Table, Database::"Time Sheet Detail", 'OnAfterCopyFromTimeSheetLine', '', false, false)]
    local procedure TransferWorkPackageFromTimeSheetToTimeSheetDetail(var TimeSheetDetail: Record "Time Sheet Detail"; TimeSheetLine: Record "Time Sheet Line")
    begin
        // HIS.DAKO++
        TimeSheetDetail."HISWork Package Code" := TimeSheetLine."KVSPSAWork Package Code";
        // HIS.DAKO--
    end;
}
