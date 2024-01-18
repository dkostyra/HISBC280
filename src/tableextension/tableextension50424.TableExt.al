tableextension 50424 HIStableextension50424 extends "ES Rest. Point Role Permission"
{
    Caption = 'Restore Point Permission';
    fields
    {
        modify("Role ID")
        {
            Caption = 'Permission Set ID';
        }
        modify("Role Name")
        {
            Caption = 'Permission Set Name';
        }
        modify("Object Type")
        {
            Caption = 'Object Type';
            OptionCaption = 'TableData,Table,,Report,,Codeunit,XMLport,MenuSuite,Page,Query,System';
        }
        modify("Object ID")
        {
            Caption = 'Object ID';
        }
        modify("Object Caption")
        {
            Caption = 'Object Caption';
        }
        modify("Read Permission")
        {
            Caption = 'Read Permission';
            OptionCaption = ' ,Yes,Indirect';
        }
        modify("Insert Permission")
        {
            Caption = 'Insert Permission';
            OptionCaption = ' ,Yes,Indirect';
        }
        modify("Modify Permission")
        {
            Caption = 'Modify Permission';
            OptionCaption = ' ,Yes,Indirect';
        }
        modify("Delete Permission")
        {
            Caption = 'Delete Permission';
            OptionCaption = ' ,Yes,Indirect';
        }
        modify("Execute Permission")
        {
            Caption = 'Execute Permission';
            OptionCaption = ' ,Yes,Indirect';
        }
        modify("Security Filter")
        {
            Caption = 'Security Filter';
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

    //Unsupported feature: Property Modification (TextConstString) on "Text001(Variable 1240520008)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text001 : ENU=Permissions;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text001 : DEU=Zugriffsrechte;ENU=Permissions;
    //Variable type has not been exported.
}

