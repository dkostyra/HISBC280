codeunit 50064 "Ext. Retrieve Time Ledger Entr"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-18  stw     1593         Use Publisher to reduce Object changes
    // 
    // HIS.DAKO  2023-03-20  Copy WorkPackage from Time Sheet Line to Time Sheet Detail OnAfterCopyFromTimeSheetLine


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Report, 5025854, 'KVSPSAOnBeforeInsertJobJnlLineForJobTimeEntry', '', false, false)]
    local procedure TransferOriginalDimensionsBeforeInsertJobJnlLineForJobTimeEntry(var JobJournalLineVar: Record "Job Journal Line"; JobTimeLedgerEntryPar: Record KVSPSAJobTimeLedgerEntry)
    begin
        JobJournalLineVar."Dimension Set ID" := JobTimeLedgerEntryPar."Dimension Set ID";
        JobJournalLineVar."Shortcut Dimension 1 Code" := JobTimeLedgerEntryPar."Shortcut Dimension 1 Code";
        JobJournalLineVar."Shortcut Dimension 2 Code" := JobTimeLedgerEntryPar."Shortcut Dimension 2 Code";
    end;

    [EventSubscriber(ObjectType::Table, 952, 'OnAfterCopyFromTimeSheetLine', '', false, false)]
    local procedure TransferWorkPackageFromTimeSheetToTimeSheetDetail(var TimeSheetDetail: Record "Time Sheet Detail"; TimeSheetLine: Record "Time Sheet Line")
    begin
        // HIS.DAKO++
        TimeSheetDetail."HISWork Package Code" := TimeSheetLine."KVSPSAWork Package Code";
        // HIS.DAKO--
    end;
}

