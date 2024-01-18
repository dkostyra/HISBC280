tableextension 50427 HIStableextension50427 extends "ES Restore Point Object Info."
{
    Caption = 'Restore Point Object Information';
    fields
    {
        modify("Object Type")
        {
            Caption = 'Object Type';
            OptionCaption = 'TableData,Table,,Report,,Codeunit,XMLport,MenuSuite,Page,Query,System';
        }
        modify("Object ID")
        {
            Caption = 'Object ID';
        }
        modify("Object Name")
        {
            Caption = 'Object Name';
        }
        modify("Object Caption")
        {
            Caption = 'Object Caption';
        }
        modify("Version Code")
        {
            Caption = 'Version Code';
        }
        modify("Exists in Live")
        {
            Caption = 'Exists in Live';
        }
        modify("Exists in Easy Security")
        {
            Caption = 'Exists in Easy Security';
        }
    }
}

