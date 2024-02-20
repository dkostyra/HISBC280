table 50026 "HISExport KWP"
{
    Caption = 'HISExport KWP';
    DataClassification = CustomerContent;
    fields
    {
        field(1; "Account No."; Code[20])
        {
            Caption = 'Account No.';
        }
        field(2; "Invoice No."; Code[20])
        {
            Caption = 'Invoice No.';
        }
        field(3; "Invoice Date"; Date)
        {
            Caption = 'Invoice Date';
        }
        field(4; "Due Date"; Date)
        {
            Caption = 'Due Date';
        }
        field(5; "Bal. Account No."; Code[20])
        {
            Caption = 'Bal. Account No.';
        }
        field(6; "Debit Amount"; Decimal)
        {
            Caption = 'Debit Amount';
        }
        field(7; "Credit Amount"; Decimal)
        {
            Caption = 'Credit Amount';
        }
        field(8; "Remaining Amount"; Decimal)
        {
            Caption = 'Remaining Amount';
        }
        field(9; "Deb./Kred. Rem. Amount"; Text[1])
        {
            Caption = 'Deb./Kred. Rem. Amount';
        }
        field(10; "Days Overdue"; Integer)
        {
            Caption = 'Days Overdue';
        }
        field(11; "Document No."; Code[20])
        {
            Caption = 'Document No.';
        }
        field(12; Description; Text[50])
        {
            Caption = 'Description';
        }
        field(13; "VAT Percent"; Decimal)
        {
            Caption = 'VAT Percent';
        }
        field(14; "Balance Indicator"; Text[1])
        {
            Caption = 'Balance Indicator';
        }
        field(50000; "Export No."; Integer)
        {
            Caption = 'Export No.';
        }
        field(50001; "Ledger Entry No."; Integer)
        {
            Caption = 'Ledger Entry No.';
        }
        field(50002; Exported; Boolean)
        {
            Caption = 'Exported';
        }
        field(50003; "User ID"; Code[50])
        {
            Caption = 'User ID';
            DataClassification = EndUserIdentifiableInformation;
            TableRelation = User."User Name";
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
        }
        field(50004; "Export Date Time"; DateTime)
        {
            Caption = 'Export Date Time';
        }
    }

    keys
    {
        key(Key1; "Export No.", "Ledger Entry No.")
        {
            Clustered = true;
        }
        key(Key2; "Export No.", "Invoice No.")
        {
        }
    }
}
