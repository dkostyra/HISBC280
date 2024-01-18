tableextension 50453 HIStableextension50453 extends "ES Relation"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-16  stw     709          Change Table Caption (Unique Captions)
    Caption = 'Relation (ES)';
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
        modify("Object Caption")
        {
            Caption = 'Object Caption';
        }
        modify("Entry No.")
        {
            Caption = 'Entry No.';
        }
        modify("Field ID")
        {
            Caption = 'Field ID';
        }
        modify("Field Name")
        {
            Caption = 'Field Name';
        }
        modify(Type)
        {
            Caption = 'Type';
            OptionCaption = 'Parser Error,Table Relation,Flowfield,Source Table,Data Item,Permission,Manual,Data Per Company,PagePartID,MenuItem,Editable,Field Level and Data Security Change,OnLookup';
        }
        modify("Relation Object ID")
        {
            Caption = 'Relation Object ID';
        }
        modify("Source Code")
        {
            Caption = 'Source Code';
        }
        modify("Relation Object Caption")
        {
            Caption = 'Relation Object Caption';
        }
        modify("File Position")
        {
            Caption = 'File Position';
        }
        modify("Source Code Line No.")
        {
            Caption = 'Source Code Line No.';
        }
        modify("Limited Access Object")
        {
            Caption = 'Limited Access Object';
        }
        modify("Limited License Object")
        {
            Caption = 'Limited License Object';
        }
        modify("Limited License Relation Obj.")
        {
            Caption = 'Limited License Relation Object';
        }
        modify("Parser Error")
        {
            Caption = 'Parser Error';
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
        modify("Relation Object Type")
        {
            Caption = 'Relation Object Type';
            OptionCaption = 'TableData,Table,,Report,,Codeunit,XMLport,MenuSuite,Page,Query,System';
        }
        modify("Limited Access Relation Object")
        {
            Caption = 'Limited Access Relation Object';
        }
        modify("Free Access Relation Object")
        {
            Caption = 'Free Access Relation Object';
        }
        modify("Security Filter Object")
        {
            Caption = 'Security Filter Object';
        }
        modify("Security Filter Relation Obj.")
        {
            Caption = 'Security Filter Relation Object';
        }
        modify("Limited User Included Object")
        {
            Caption = 'Limited User Included Object';
        }
        modify("Limited User Incl. Rel. Object")
        {
            Caption = 'Limited User Included Relation Object';
        }
        modify("Quick Security Type")
        {
            Caption = 'Quick Security Type';
            OptionCaption = ' ,Read Only,No Access';
        }
        modify("Relation Quick Security Type")
        {
            Caption = 'Relation Quick Security Type';
            OptionCaption = ' ,Read Only,No Access';
        }
        modify(Origin)
        {
            Caption = 'Origin';
            OptionCaption = 'Text File,Manual,Fields,Table Relations Metadata';
        }
    }


    //Unsupported feature: Property Modification (TextConstString) on "Text001(Variable 1001)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text001 : ENU=%1 must be negative when using %2.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text001 : DEU=%1 muss negativ sein wenn %2 benutzt wird.;ENU=%1 must be negative when using %2.;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text002(Variable 1002)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text002 : ENU=Adding to Object Properties\;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text002 : DEU=Werden zu Objekteigenschaften hinzugefügt\;ENU=Adding to Object Properties\;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text003(Variable 1003)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text003 : ENU=Process #1################################################;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text003 : DEU=Prozess #1################################################;ENU=Process #1################################################;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text004(Variable 1004)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text004 : ENU=Adding to Object Properties;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text004 : DEU=Werden zu Objekteigenschaften hinzugefügt;ENU=Adding to Object Properties;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text005(Variable 1005)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text005 : ENU=%1 objects have been added %2 modified.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text005 : DEU=%1 Objekte wurden hinzugefügt %2 geändert.;ENU=%1 objects have been added %2 modified.;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text006(Variable 1006)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text006 : ENU=%1 %2 inserted from %3.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text006 : DEU=%1 %2 wurden eingefügt von %3.;ENU=%1 %2 inserted from %3.;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text007(Variable 1007)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text007 : ENU=Full Access,Read Only,No Access;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text007 : DEU=Vollzugriff,Schreibgeschützt,Kein Zugriff;ENU=Full Access,Read Only,No Access;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text008(Variable 1008)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text008 : ENU=Select %1;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text008 : DEU=Auswahl %1;ENU=Select %1;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text009(Variable 1009)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text009 : ENU=TableData and other Object Types cannot be mixed.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text009 : DEU=Tabellendaten und andere Objekttypen können nicht gemischt werden.;ENU=TableData and other Object Types cannot be mixed.;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text010(Variable 1010)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text010 : ENU=Full Access,,No Access;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text010 : DEU=Vollzugriff,,Kein Zugriff;ENU=Full Access,,No Access;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text011(Variable 1240520002)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text011 : ENU=Adding Missing from Fields\;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text011 : DEU=Fehlende aus Feldern hinzufügen\;ENU=Adding Missing from Fields\;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text012(Variable 1240520003)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text012 : ENU=Add Missing from Table Relations Metadata\;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text012 : DEU=Fehlende aus Table Relations Metadata hinzufügen\;ENU=Add Missing from Table Relations Metadata\;
    //Variable type has not been exported.
}

