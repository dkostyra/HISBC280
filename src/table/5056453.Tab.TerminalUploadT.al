table 5056453 "HISTerminal Upload/T"
{
    Caption = 'Terminal Upload';
    Description = 'GrTermUpload';

    fields
    {
        field(1; "Line No."; Integer)
        {
            Caption = 'Zeilennr.';
            NotBlank = true;
        }
        field(2; "Terminal Interface"; Option)
        {
            Caption = 'Terminal Interface';
            OptionCaption = ' ,TempVision,KABA-Benzing,Hengstler,Adicom,SAP,TempVision variable,PCS,Acticon,Rexroth,Viisage,Timelink XML,Navision,KK1,MS-Project,Vectron,Datafox,Tour Planning,FDC-Clocking Type,Vectron 2,Kakom,Licence Check';
            OptionMembers = " ",TempVision,"KABA-Benzing",Hengstler,Adicom,SAP,"TempVision variable",PCS,Acticon,Rexroth,Viisage,"Timelink XML",Navision,KK1,"MS-Project",Vectron,Datafox,"Tour Planning","FDC-Clocking Type","Vectron 2",Kakom,"Licence Check";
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
        field(30; "Empl.Dat"; Boolean)
        {
            Caption = 'Empl.Dat';
        }
        field(31; "FDC-Scrap.Dat"; Boolean)
        {
            Caption = 'FDC-Scrap.Dat';
        }
        field(32; "GARBAGE.DAT"; Boolean)
        {
            Caption = 'GARBAGE.DAT';
        }
        field(50; "Source File"; Text[250])
        {
            Caption = 'Source File';
        }
        field(51; "Source Server"; Text[250])
        {
            Caption = 'Source Server';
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

