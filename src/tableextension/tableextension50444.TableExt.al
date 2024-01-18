tableextension 50444 HIStableextension50444 extends "ES Summary Permission"
{
    Caption = 'Summary Permission';
    fields
    {
        modify(Type)
        {
            Caption = 'Type';
            OptionCaption = ' ,Database Login,User,Permission Group,Permission Set,Windows Group,Recording,Live Database Login,Live User,Live Permission Set';
        }
        modify("Code")
        {
            Caption = 'Code';
        }
        modify("Object Type")
        {
            Caption = 'Object Type';
            OptionCaption = 'TableData,Table,Form,Report,Dataport,Codeunit,XMLport,MenuSuite,Page,Query,System';
        }
        modify("Object ID")
        {
            Caption = 'Object ID';
        }
        modify("Company Name")
        {
            Caption = 'Company Name';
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
        modify("Limited Access Object")
        {
            Caption = 'Limited Access Object';
        }
        modify("Limited License Object")
        {
            Caption = 'Limited License Object';
        }
        modify("Free Access Object")
        {
            Caption = 'Free Access Object';
        }
        modify("Security Filter Object")
        {
            Caption = 'Security Filter Object';
        }
        modify("Limited User Included Object")
        {
            Caption = 'Limited User Included Object';
        }
        modify("Segregation of Duties Object")
        {
            Caption = 'Segregation of Duties Object';
        }
        modify("From Role Group ID")
        {
            Caption = 'From Permission Group ID';
        }
        modify("From Role ID")
        {
            Caption = 'From Permission Set ID';
        }
        modify("No. of Times Assigned")
        {
            Caption = 'No. of Times Assigned';
        }
        modify("From Company Group ID")
        {
            Caption = 'From Company Group ID';
        }
        modify("Quick Security Type")
        {
            Caption = 'Quick Security Type';
            OptionCaption = ' ,Read Only,No Access';
        }
        modify("Object Code")
        {
            Caption = 'Object Code';
        }
        modify("Object Access")
        {
            Caption = 'Object Access';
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


    //Unsupported feature: Property Modification (TextConstString) on "Text002(Variable 1001)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text002 : ENU=Wrong Data %1.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text002 : DEU=Falsche Daten %1.;ENU=Wrong Data %1.;
    //Variable type has not been exported.
}

