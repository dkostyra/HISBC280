tableextension 50455 HIStableextension50455 extends "ES Object Information Sort"
{
    Caption = 'Object Information Sort';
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
        modify("Parser Error")
        {
            Caption = 'Parser Error';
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
    //Text003 : ENU=%1 of %2 objects have been inserted.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text003 : DEU=%1 von %2 Objekten wurden hinzugefügt.;ENU=%1 of %2 objects have been inserted.;
    //Variable type has not been exported.
}

