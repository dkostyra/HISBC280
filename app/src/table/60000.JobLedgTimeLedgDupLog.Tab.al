table 60000 HISJobLedgTimeLedgDupLog
{
    Caption = 'Job Ledger Entry Time Ledger Duplicate Log';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            AutoIncrement = true;
            Caption = 'Entry No.';
        }
        field(2; "Date Time"; DateTime)
        {
            Caption = 'Date/Time';
            DataClassification = CustomerContent;
        }
        field(3; "User ID"; Code[50])
        {
            Caption = 'User ID';
            DataClassification = EndUserIdentifiableInformation;
            TableRelation = User."User Name";
            ValidateTableRelation = false;
        }
        field(4; "Job Ledger Entry No."; Integer)
        {
            Caption = 'Job Ledger Entry No.';
            DataClassification = CustomerContent;
            TableRelation = "Job Ledger Entry";
            ValidateTableRelation = false;
        }
        field(5; "Job No."; Code[20])
        {
            Caption = 'Job No.';
            DataClassification = CustomerContent;
            TableRelation = Job;
            ValidateTableRelation = false;
        }
        field(6; "Time Ledger Entry No."; Integer)
        {
            Caption = 'Time Ledger Entry No.';
            DataClassification = CustomerContent;
            TableRelation = KVSPSAJobTimeLedgerEntry;
            ValidateTableRelation = false;
        }
        field(7; "Existing Job Ledger Entry No."; Integer)
        {
            Caption = 'Existing Job Ledger Entry No.';
            DataClassification = CustomerContent;
            TableRelation = "Job Ledger Entry";
            ValidateTableRelation = false;
        }
        field(9; "Jnl. Template Name"; Code[10])
        {
            Caption = 'Journal Template Name';
            DataClassification = CustomerContent;
        }
        field(10; "Jnl. Batch Name"; Code[10])
        {
            Caption = 'Journal Batch Name';
            DataClassification = CustomerContent;
        }
        field(11; "Jnl. Line No."; Integer)
        {
            Caption = 'Journal Line No.';
            DataClassification = CustomerContent;
        }
        field(12; "Jnl. Document No."; Code[20])
        {
            Caption = 'Journal Document No.';
            DataClassification = CustomerContent;
        }
        field(13; "Jnl. Posting Date"; Date)
        {
            Caption = 'Journal Posting Date';
            DataClassification = CustomerContent;
        }
        field(8; "Call Stack"; Blob)
        {
            Caption = 'Call Stack';
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
        }
    }

    procedure SetCallStack(CallStack: Text)
    var
        OutStream: OutStream;
    begin
        "Call Stack".CreateOutStream(OutStream, TextEncoding::UTF8);
        OutStream.WriteText(CallStack);
    end;

    procedure GetCallStack(): Text
    var
        InStream: InStream;
        CallStack: Text;
    begin
        CalcFields("Call Stack");
        "Call Stack".CreateInStream(InStream, TextEncoding::UTF8);
        InStream.ReadText(CallStack);
        exit(CallStack);
    end;
}
