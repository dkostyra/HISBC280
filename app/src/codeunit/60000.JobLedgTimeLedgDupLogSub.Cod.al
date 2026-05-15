codeunit 60000 HISJobLedgTimeLedgDupLogSub
{
    ObsoleteReason = 'Only for debugging and making sure the data is consistent';
    ObsoleteState = Pending;
    ObsoleteTag = '2026-05-15';

    var
        DoubleEntryconnectionErr: Label 'A Job Ledger Entry with the same Time Ledger Entry No. %1 already exists.';

    [EventSubscriber(ObjectType::Table, Database::"Job Ledger Entry", OnAfterInsertEvent, '', false, false)]
    local procedure CheckDoubleEntriesAfterInsert(var Rec: Record "Job Ledger Entry")
    var
        ExistingJobLedgerEntry: Record "Job Ledger Entry";
    begin
        if Rec."KVSPSAEntry No. Time Ledger" = 0 then
            exit;

        ExistingJobLedgerEntry.SetRange("KVSPSAEntry No. Time Ledger", Rec."KVSPSAEntry No. Time Ledger");
        ExistingJobLedgerEntry.SetFilter("Entry No.", '<>%1', Rec."Entry No.");
        if not ExistingJobLedgerEntry.Isempty() then
            Error(DoubleEntryconnectionErr, Rec."KVSPSAEntry No. Time Ledger");
    end;

    [EventSubscriber(ObjectType::Table, Database::"Job Ledger Entry", OnAfterModifyEvent, '', false, false)]
    local procedure CheckDoubleEntriesAfterModify(var Rec: Record "Job Ledger Entry")
    var
        ExistingJobLedgerEntry: Record "Job Ledger Entry";
    begin
        if Rec."KVSPSAEntry No. Time Ledger" = 0 then
            exit;

        ExistingJobLedgerEntry.SetRange("KVSPSAEntry No. Time Ledger", Rec."KVSPSAEntry No. Time Ledger");
        ExistingJobLedgerEntry.SetFilter("Entry No.", '<>%1', Rec."Entry No.");
        if not ExistingJobLedgerEntry.Isempty() then
            Error(DoubleEntryconnectionErr, Rec."KVSPSAEntry No. Time Ledger");
    end;
}

