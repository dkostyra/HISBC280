table 5056454 "HISTerminal Download/T"
{
    Caption = 'Terminal Download';
    Description = 'GrTermDownload';

    fields
    {
        field(1; "Line No."; Integer)
        {
            Caption = 'Zeilennr.';
            NotBlank = true;
        }
        field(2; "Filesend.Dat"; Option)
        {
            Caption = 'Terminal Interface';
            OptionCaption = 'Filesend.Dat1,Filesend.Dat2,Filesend.Dat3,Filesend.Dat Alter.';
            OptionMembers = "Filesend.Dat1","Filesend.Dat2","Filesend.Dat3","Filesend.Dat Alter.";
        }
        field(3; Filename; Text[50])
        {
            Caption = 'Dateiname';
        }
        field(4; "Company Name"; Text[50])
        {
            Caption = 'Firmenname';
        }
        field(10; "Record"; Text[250])
        {
            Caption = 'Record';
        }
        field(20; Status; Option)
        {
            Caption = 'Status';
            OptionCaption = 'New,Processed,Error';
            OptionMembers = New,Processed,Error;
        }
        field(100; "Entry Date"; Date)
        {
            Caption = 'Entry Date';
        }
        field(101; "Entry Time"; Time)
        {
            Caption = 'Entry Time';
        }
        field(102; "Entry User No."; Code[50])
        {
            Caption = 'Entry User No.';
        }
        field(110; "Processed Date"; Date)
        {
            Caption = 'Processed Date';
        }
        field(111; "Processed Time"; Time)
        {
            Caption = 'Processed Time';
        }
        field(112; "Processed User No."; Code[50])
        {
            Caption = 'Processed User No.';
        }
    }

    keys
    {
        key(Key1; "Line No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

