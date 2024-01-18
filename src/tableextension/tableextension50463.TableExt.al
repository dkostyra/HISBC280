tableextension 50463 HIStableextension50463 extends "ES Role Builder Permission"
{
    Caption = 'Builder Permission';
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
        modify(Origin)
        {
            Caption = 'Origin';
            OptionCaption = ' ,Recorded,Additional,Object Information,Relation,Copied,History Table,Security Table,Builder';
        }
        modify("Do not include Additional")
        {
            Caption = 'Do not include Additional';
        }
        modify("Source/DataItem Table ID")
        {
            Caption = 'Source/DataItem Table ID';
        }
        modify("Limited Access Object")
        {
            Caption = 'Limited Access Object';
        }
        modify("Extend Insert Permissions")
        {
            Caption = 'Extend Insert Permissions';
        }
        modify("Add Related Permissions")
        {
            Caption = 'Add Related Permissions';
        }
        modify("Role for Both Clients")
        {
            Caption = 'Permission Set for Both Clients';
        }
        modify("Limited License Object")
        {
            Caption = 'Limited License Object';
        }
        modify("Created By User")
        {
            Caption = 'Created By User';
        }
        modify("Created Date Time")
        {
            Caption = 'Created Date Time';
        }
        modify("Free Access Object")
        {
            Caption = 'Free Access Object';
        }
        modify("Object Information Exists")
        {
            Caption = 'Object Information Exists';
        }
        modify("To Object ID")
        {
            Caption = 'To Object ID';
        }
        modify("To Object Caption")
        {
            Caption = 'To Object Caption';
        }
        modify("Security Filter Object")
        {
            Caption = 'Security Filter Object';
        }
        modify("Limited User Included Object")
        {
            Caption = 'Limited User Included Object';
        }
        modify("Override Permission")
        {
            Caption = 'Override Permission';
        }
    }

    //Unsupported feature: Property Modification (TextConstString) on "Text001(Variable 1001)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text001 : ENU=Insert Permission for 0?;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text001 : DEU=Zugriffsrecht für 0 einfügen?;ENU=Insert Permission for 0?;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text002(Variable 1002)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text002 : ENU=%1 must be entered;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text002 : DEU=%1 muss eingegeben werden;ENU=%1 must be entered;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text003(Variable 1003)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text003 : ENU=Inserted %1 %2 %3;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text003 : DEU=%1 %2 %3 wurde eingefügt;ENU=Inserted %1 %2 %3;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text004(Variable 1004)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text004 : ENU=Modified %1 %2 %3;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text004 : DEU=%1 %2 %3 wurde geändert;ENU=Modified %1 %2 %3;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text005(Variable 1005)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text005 : ENU=Deleted %1 %2 %3;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text005 : DEU=%1 %2 %3 wurde gelöscht;ENU=Deleted %1 %2 %3;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text006(Variable 1006)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text006 : ENU=Rename not allowed.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text006 : DEU=Umbenennen nicht erlaubt.;ENU=Rename not allowed.;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text007(Variable 1007)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text007 : ENU=%1 must be filtered.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text007 : DEU=%1 muss gefiltert werden.;ENU=%1 must be filtered.;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text008(Variable 1008)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text008 : ENU=Filter on %1 must be a simple filter.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text008 : DEU=Filter auf %1 muss ein einfacher Filter sein.;ENU=Filter on %1 must be a simple filter.;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text009(Variable 1009)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text009 : ENU=0 permission for %1 %2 exists.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text009 : DEU=0 Zugriffsrecht für %1 %2 existiert.;ENU=0 permission for %1 %2 exists.;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text010(Variable 1240520012)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text010 : ENU=Permissions;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text010 : DEU=Zugriffsrechte;ENU=Permissions;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text011(Variable 1010)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text011 : ENU=%1 cannot be less than %2.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text011 : DEU=%1 kann nicht weniger als %2 sein.;ENU=%1 cannot be less than %2.;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text012(Variable 1011)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text012 : ENU=%1 %2 inserted, %3 already existed.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text012 : DEU=%1 %2 wurde eingefügt %3 existierte bereits.;ENU=%1 %2 inserted, %3 already existed.;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text013(Variable 1012)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text013 : ENU=Ranges are not supported for %1 %2.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text013 : DEU=Bereiche für %1 %2 werden nicht unterstützt.;ENU=Ranges are not supported for %1 %2.;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text014(Variable 1013)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text014 : ENU=%1 cannot be less than %2.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text014 : DEU=%1 kann nicht weniger als %2 sein.;ENU=%1 cannot be less than %2.;
    //Variable type has not been exported.
}

