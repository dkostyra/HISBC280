table 50110 "HISJob Queue Log"
{
    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            AutoIncrement = true;
        }
        field(2; "Company Name"; Text[50])
        {
            Caption = 'Company Name';
        }
        field(3; "Job Queue ID"; Code[50])
        {
            Caption = 'Job Queue ID';
        }
        field(4; "Entry Date"; Date)
        {
            Caption = 'Entry Date';
        }
        field(5; "Entry Time"; Time)
        {
            Caption = 'Entry Time';
        }
        field(6; "Error Text"; Text[250])
        {
            Caption = 'Error Text';
        }
        field(7; Status; Option)
        {
            Caption = 'Status';
            OptionMembers = Ready,"In Process",Error,"On Hold",Finished;
        }
        field(8; "Earliest Start Date/Time"; DateTime)
        {
            Caption = 'Earliest Start Date/Time';
        }
        field(20; "Job Queue Description"; Text[250])
        {
            Caption = 'Job Queue Description';
        }
        field(21; "Object Type"; Option)
        {
            Caption = 'Object Type';
            OptionMembers = ,,,Report,,Codeunit;
        }
        field(22; "Object ID"; Integer)
        {
            Caption = 'Object ID';
        }
        field(100; "Link to Database"; Text[250])
        {
            Caption = 'Link to Database';
        }
    }
    Keys
    {
        Key(Key1; "Entry No.")
        {
        }
    }
}
