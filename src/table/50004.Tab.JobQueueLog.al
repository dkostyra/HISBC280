table 50004 "HISJob Queue Log"
{
    Caption = 'HISJob Queue Log';
    DataClassification = CustomerContent;
    // ---------------------------------------------------------------
    // KUMAVISION AG
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 KVS014  2019-09-27  dko/stw 802          created

    DataPerCompany = false;
    fields
    {
        field(1; "Entry No."; Integer)
        {
            AutoIncrement = true;
            Caption = 'Entry No.';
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
            OptionCaption = 'Ready,In Process,Error,On Hold,Finished';
            OptionMembers = Ready,"In Process",Error,"On Hold",Finished;
        }
        field(8; "Earliest Start Date/Time"; DateTime)
        {
            Caption = 'Earliest Start Date/Time';
        }
        field(20; "Job Queue Description"; Text[50])
        {
            Caption = 'Job Queue Description';
        }
        field(21; "Object Type"; Option)
        {
            Caption = 'Object Type';
            OptionMembers = ,,,"Report",,"Codeunit";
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

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
        }
    }
}
