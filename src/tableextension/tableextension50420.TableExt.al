tableextension 50420 HIStableextension50420 extends "ES Object Information"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-16  stw     709          Change Table Caption (Unique Captions)
    Caption = 'Object Information (ES)';
    Description = 'KVS Tablecaption Unique';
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
        modify("Source/DataItem Table ID")
        {
            Caption = 'Source/DataItem Table ID';
        }
        modify("Role Permissions")
        {
            Caption = 'Permissions';
        }
        modify("Limited Access Object")
        {
            Caption = 'Limited Access Object';
        }
        modify("Limited License Object")
        {
            Caption = 'Limited License Object';
        }
        modify("Read Role Permissions")
        {
            Caption = 'Read Permissions';
        }
        modify("Insert Role Permissions")
        {
            Caption = 'Insert Permissions';
        }
        modify("Modify Role Permissions")
        {
            Caption = 'Modify Permissions';
        }
        modify("Delete Role Permissions")
        {
            Caption = 'Delete Permissions';
        }
        modify("Execute Role Permissions")
        {
            Caption = 'Execute Permissions';
        }
        modify("Free Access Object")
        {
            Caption = 'Free Access Object';
        }
        modify(Relations)
        {
            Caption = 'Relations';
        }
        modify(Variables)
        {
            Caption = 'Variables';
        }
        modify("Live Relations")
        {
            Caption = 'Live Relations';
        }
        modify("Live Variables")
        {
            Caption = 'Live Variables';
        }
        modify("Used as Variables")
        {
            Caption = 'Used as Variables';
        }
        modify("Used as Live Variables")
        {
            Caption = 'Used as Live Variables';
        }
        modify("Security Filter Object")
        {
            Caption = 'Security Filter Object';
        }
        modify(Objects)
        {
            Caption = 'Objects';
        }
        modify("Limited Access Objects")
        {
            Caption = 'Limited Access Objects';
        }
        modify("Limited License Objects")
        {
            Caption = 'Limited License Objects';
        }
        modify("Recording Permissions")
        {
            Caption = 'Recording Permissions';
        }
        modify("Role Builder Permissions")
        {
            Caption = 'Builder Permissions';
        }
        modify("Live Role Permissions")
        {
            Caption = 'Live Permissions';
        }
        modify("Live Objects")
        {
            Caption = 'Live Objects';
        }
        modify("Live Object Informations")
        {
            Caption = 'Live Object Informations';
        }
        modify("Summary Permissions")
        {
            Caption = 'Summary Permissions';
        }
        modify("Free Access Objects")
        {
            Caption = 'Free Access Objects';
        }
        modify("Used as Relations")
        {
            Caption = 'Used as Relations';
        }
        modify("Used as Live Relations")
        {
            Caption = 'Used as Live Relations';
        }
        modify("FLADS Relations")
        {
            Caption = 'Field Level and Data Security Relations';
        }
        modify("Used as FLADS Relations")
        {
            Caption = 'Used as Field Level and Data Security Relations';
        }
        modify("FLADS Controls")
        {
            Caption = 'Field Level and Data Security Controls';
        }
        modify("Field Level Security Objects")
        {
            Caption = 'Field Level Security Objects';
        }
        modify("Data Security Objects")
        {
            Caption = 'Data Security Objects';
        }
        modify("Field Level Security Fields")
        {
            Caption = 'Field Level Security Fields';
        }
        modify("Data Security Fields")
        {
            Caption = 'Data Security Fields';
        }
        modify("Trace Events")
        {
            Caption = 'Trace Events';
        }
        modify("Security Filter Objects")
        {
            Caption = 'Security Filter Objects';
        }
        modify("Limited User Included Object")
        {
            Caption = 'Limited User Included Object';
        }
        modify("Limited User Included Objects")
        {
            Caption = 'Limited User Included Objects';
        }
        modify("Quick Security Type")
        {
            Caption = 'Quick Security Type';
            OptionCaption = ' ,Read Only,No Access';
        }
    }


    //Unsupported feature: Property Modification (TextConstString) on "Text001(Variable 1001)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text001 : ENU=Adding to Object Properties\;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text001 : DEU=Werden zu Objekteigenschaften hinzugefügt\;ENU=Adding to Object Properties\;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text002(Variable 1002)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text002 : ENU=Process #1################################################;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text002 : DEU=Prozess #1################################################;ENU=Process #1################################################;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text003(Variable 1003)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text003 : ENU=%1 objects have been added %2 modified.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text003 : DEU=%1 Objekte wurden hinzugefügt %2 geändert.;ENU=%1 objects have been added %2 modified.;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text004(Variable 1004)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text004 : ENU=Full Access,Read Only,No Access;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text004 : DEU=Vollzugriff,Schreibgeschützt,Kein Zugriff;ENU=Full Access,Read Only,No Access;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text005(Variable 1005)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text005 : ENU=Select %1;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text005 : DEU=Auswahl %1;ENU=Select %1;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text006(Variable 1006)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text006 : ENU=TableData and other Object Types cannot be mixed.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text006 : DEU=Tabellendaten und andere Objekttypen können nicht gemischt werden.;ENU=TableData and other Object Types cannot be mixed.;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text007(Variable 1007)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text007 : ENU=Full Access,,No Access;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text007 : DEU=Vollzugriff,,Kein Zugriff;ENU=Full Access,,No Access;
    //Variable type has not been exported.
}

