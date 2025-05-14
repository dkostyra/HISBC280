table 50053 "HISTimeSheet Import"
{
    Caption = 'TimeSheet Import';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
        }
        field(2; Employee; Text[100])
        {
            Caption = 'Employee';
        }
        field(3; "Date"; Date)
        {
            Caption = 'Date';
        }
        field(4; "Job No."; Code[20])
        {
            Caption = 'Job No.';
        }
        field(5; "Work Package"; Text[100])
        {
            Caption = 'Work Package';
        }
        field(6; Hours; Decimal)
        {
            Caption = 'Hours';
        }
        field(10; "Resource No."; Code[20])
        {
            Caption = 'Resource No.';
        }
        field(11; "Work Package Code"; Code[20])
        {
            Caption = 'Work Package Code';
        }
        field(12; "Work Package Incoming"; Text[200])
        {
            Caption = 'Work Package Incoming';
        }
    }
    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
    }
}
