table 71161 "HISSingle Allowance Entry"
{
    // ---------------------------------------------
    // KUMAvision AG: G/L PRO-Module (GL)
    // ---------------------------------------------
    // Nr. Update Date     SS     Description
    // ---------------------------------------------
    // 00         10.02.12 sk     created

    Caption = 'Single Allowance Entry';
    DataClassification = CustomerContent;
    DrillDownPageId = "HISSingle Allowance Entries";
    LookupPageId = "HISSingle Allowance Entries";

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
        }
        field(2; "Customer Ledger Entry No."; Integer)
        {
            Caption = 'Customer Ledger Entry No.';
        }
        field(3; "G/L Entry No."; Integer)
        {
            Caption = 'G/L Entry No.';
        }
        field(4; "Posting Date"; Date)
        {
            Caption = 'Posting Date';
        }
        field(5; Amount; Decimal)
        {
            Caption = 'Amount';
        }
        field(6; "Remaining Amount"; Decimal)
        {
            Caption = 'Remaining Amount';
        }
        field(7; "Query Code"; Code[10])
        {
            Caption = 'Query Code';
        }
        field(8; Cancellation; Boolean)
        {
            Caption = 'Cancellation';
        }
        field(9; Cancelled; Boolean)
        {
            Caption = 'Cancelled';
        }
        field(10; "Allowance %"; Decimal)
        {
            Caption = 'Allowance %';
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
        }
        key(Key2; "Customer Ledger Entry No.", Cancellation)
        {
        }
        key(Key3; "Customer Ledger Entry No.")
        {
            SumIndexFields = Amount, "Remaining Amount";
        }
    }
}
