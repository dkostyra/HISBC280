tableextension 50475 HIStableextension50475 extends "ES Data Security Object"
{
    Caption = 'Data Security Object';
    fields
    {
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
            OptionCaption = ' ,,,,,,,,Page';
        }
        modify("Object ID")
        {
            Caption = 'Object ID';
        }
        modify(Comment)
        {
            Caption = 'Comment';
        }
        modify("Source Table Caption")
        {
            Caption = 'Source Table Caption';
        }
        modify("Object Caption")
        {
            Caption = 'Object Caption';
        }
        modify("Data Security Description")
        {
            Caption = 'Data Security Description';
        }
        modify("Fields")
        {
            Caption = 'Fields';
        }
        modify("Code Implemented")
        {
            Caption = 'Code Implemented';
        }
        modify("From Setup Company")
        {
            Caption = 'From Setup Company';
        }
    }

    //Unsupported feature: Property Modification (TextConstString) on "Text001(Variable 1001)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text001 : ENU=<%1 not specified later>;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text001 : DEU=<%1 später nicht angegeben>;ENU=<%1 not specified later>;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text002(Variable 1002)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text002 : ENU=%1 %2 %3 %4 %5 %6;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text002 : DEU=%1 %2 %3 %4 %5 %6;ENU=%1 %2 %3 %4 %5 %6;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text003(Variable 1003)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text003 : ENU=%1 already exists.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text003 : DEU=%1 ist schon vorhanden.;ENU=%1 already exists.;
    //Variable type has not been exported.
}

