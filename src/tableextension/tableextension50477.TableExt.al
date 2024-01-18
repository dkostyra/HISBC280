tableextension 50477 HIStableextension50477 extends "ES FLADS Relation"
{
    Caption = 'Field Level and Data Security Relation';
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
        modify("Code Implemented")
        {
            Caption = 'Code Implemented';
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
}

