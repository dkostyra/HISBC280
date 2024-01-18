tableextension 50485 HIStableextension50485 extends "ES Dynamic Filter"
{
    Caption = 'Dynamic Filter';
    fields
    {
        modify("Code")
        {
            Caption = 'Code';
        }
        modify("Calculation Code")
        {
            Caption = 'Calculation Code';
        }
        modify("Calculation Codeunit ID")
        {
            Caption = 'Calculation Codeunit ID';
        }
        modify(Description)
        {
            Caption = 'Description';
        }
        modify("Fixed Filter Value")
        {
            Caption = 'Fixed Filter Value';
        }
        modify("Filter Value")
        {
            Caption = 'Filter Value';
        }
        modify("Source Table ID")
        {
            Caption = 'Source Table ID';
        }
        modify("Data Security Code")
        {
            Caption = 'Data Security Code';
        }
        modify("Object Type")
        {
            Caption = 'Object Type';
            OptionCaption = ' ,Table,,Report,,Codeunit,XMLport,MenuSuite,Page,Query,System';
        }
        modify("Object ID")
        {
            Caption = 'Object ID';
        }
        modify("Field ID")
        {
            Caption = 'Field ID';
        }
        modify("From Object Type")
        {
            Caption = 'From Object Type';
            OptionCaption = ' ,Table,,Report,,Codeunit,XMLport,MenuSuite,Page,Query,System';
        }
        modify("From Object ID")
        {
            Caption = 'From Object ID';
        }
    }

    //Unsupported feature: Property Modification (TextConstString) on "Text001(Variable 1001)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text001 : ENU=Unknown %1 %2 with %3 %4.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text001 : DEU=Unbekannter %1 %2 mit %3 %4.;ENU=Unknown %1 %2 with %3 %4.;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text016(Variable 1240520002)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text016 : ENU=Rename not allowed.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text016 : DEU=Umbenennen nicht erlaubt.;ENU=Rename not allowed.;
    //Variable type has not been exported.
}

