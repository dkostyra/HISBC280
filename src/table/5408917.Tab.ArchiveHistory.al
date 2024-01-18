table 5408917 "HISArchive History"
{

    fields
    {
        field(10; "Table ID"; Integer)
        {
            Caption = 'Table ID';
        }
        field(20; "Record Position"; Text[250])
        {
            Caption = 'Record Position';
        }
        field(30; "Entry No."; Integer)
        {
            Caption = 'Lineno.';
        }
        field(40; UID; Text[250])
        {
            Caption = 'UID';
        }
        field(50; "Batch Code"; Code[10])
        {
            Caption = 'Batch Code';
        }
        field(60; "Archiving Date"; Date)
        {
            Caption = 'Archive Date';
        }
        field(70; "Archiving Time"; Time)
        {
            Caption = 'Archive Time';
        }
        field(80; Type; Option)
        {
            Caption = 'Type';
            OptionCaption = 'Index,Report,Scan,File,Image,Tray,Print Document,Store Incoming,Update Incoming,Show Document,Edit Document,Incoming Documents';
            OptionMembers = Index,"Report",Scan,File,Image,Tray,"Print Document","Store Incoming","Update Incoming","Show Document","Edit Document","Incoming Documents";
        }
        field(90; "User ID"; Code[50])
        {
            Caption = 'User ID';
        }
        field(100; Success; Boolean)
        {
            Caption = 'Success';
        }
        field(110; Deleted; Boolean)
        {
            Caption = 'Deleted';
        }
        field(120; CSF; Boolean)
        {
            Caption = 'CSF';
        }
        field(130; Checksum; Integer)
        {
            Caption = 'Checksum';
        }
        field(140; Description; Text[250])
        {
            Caption = 'Description';
        }
        field(150; Hash; Text[50])
        {
            Caption = 'Hash';
        }
        field(160; "Fieldmapping No."; Integer)
        {
            Caption = 'Fieldmapping No.';
        }
        field(170; "Job Entry No."; Integer)
        {
            TableRelation = "Archiving Job"."Entry No.";
        }
    }

    keys
    {
        key(Key1; "Table ID", "Record Position", "Entry No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

