// ---------------------------------------------------------------
// HÖRMANN INFORMATIONSSYSTEME GmbH
// ---------------------------------------------------------------
// Date        Dev     Ticket      Description
// ---------------------------------------------------------------
// 2026-07-24  RLe                 new Object - Debugging: log which
//                                 "Job Jnl.-Post Line" event was
//                                 raised for a job journal line that
//                                 has a related Job Time Ledger Entry.

table 50101 HISJobTimeLedgExistLog
{
    Caption = 'Job Time Ledger Existence Log';
    DataClassification = SystemMetadata;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            AutoIncrement = true;
        }
        field(2; "Event Name"; Enum HISJobTimeLedgLogEvent)
        {
            Caption = 'Event Name';
        }
        field(3; "Logged At"; DateTime)
        {
            Caption = 'Logged At';
        }
        field(4; "Time Ledger Entry No."; Integer)
        {
            Caption = 'Time Ledger Entry No.';
        }
        field(5; "Job Time Ledger Entry Exists"; Boolean)
        {
            Caption = 'Job Time Ledger Entry Exists';
        }
        field(6; "Job No."; Code[20])
        {
            Caption = 'Job No.';
            TableRelation = Job."No.";
        }
        field(7; "Journal Template Name"; Code[10])
        {
            Caption = 'Journal Template Name';
        }
        field(8; "Journal Batch Name"; Code[10])
        {
            Caption = 'Journal Batch Name';
        }
        field(9; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(10; "Resource No."; Code[20])
        {
            Caption = 'Resource No.';
            TableRelation = Resource."No.";
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
        }
        key(Key2; "Time Ledger Entry No.")
        {
        }
    }

    internal procedure LogEvent(EventValue: Enum HISJobTimeLedgLogEvent; JobJournalLine: Record "Job Journal Line")
    begin
        InsertLogEntry(EventValue, JobJournalLine."KVSPSAEntry No. Time Ledger", JobJournalLine."Job No.",
            JobJournalLine."Journal Template Name", JobJournalLine."Journal Batch Name", JobJournalLine."Line No.");
    end;

    internal procedure LogEvent(EventValue: Enum HISJobTimeLedgLogEvent; JobLedgerEntry: Record "Job Ledger Entry")
    begin
        InsertLogEntry(EventValue, JobLedgerEntry."KVSPSAEntry No. Time Ledger", JobLedgerEntry."Job No.", '', '', 0);
    end;

    local procedure InsertLogEntry(EventValue: Enum HISJobTimeLedgLogEvent; TimeLedgerEntryNo: Integer; JobNo: Code[20]; JournalTemplateName: Code[10]; JournalBatchName: Code[10]; LineNo: Integer)
    var
        JobTimeLedgerEntry: Record KVSPSAJobTimeLedgerEntry;
    begin
        if TimeLedgerEntryNo = 0 then
            exit;

        Init();
        "Event Name" := EventValue;
        "Logged At" := CurrentDateTime;
        "Time Ledger Entry No." := TimeLedgerEntryNo;
        "Job Time Ledger Entry Exists" := JobTimeLedgerEntry.Get(TimeLedgerEntryNo);
        "Job No." := JobNo;
        "Journal Template Name" := JournalTemplateName;
        "Journal Batch Name" := JournalBatchName;
        "Line No." := LineNo;
        Insert(false);
    end;
}
