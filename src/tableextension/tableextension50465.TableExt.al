tableextension 50465 HIStableextension50465 extends "ES SQL Object Name"
{
    Caption = 'SQL Object Name';
    fields
    {
        modify("SQL Object Name")
        {
            Caption = 'SQL Object Name';
        }
        modify("Table ID")
        {
            Caption = 'Table ID';
        }
        modify("Object Name")
        {
            Caption = 'Object Name';
        }
        modify("Object Caption")
        {
            Caption = 'Object Caption';
        }
        modify("Object Not Found")
        {
            Caption = 'Object Not Found';
        }
        modify("Inserted for Faster Search")
        {
            Caption = 'Inserted for Faster Search';
        }
    }

    //Unsupported feature: Property Modification (TextConstString) on "Text001(Variable 1001)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text001 : ENU=Inserted %1 %2;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text001 : DEU=%1 %2 wurde eingefügt;ENU=Inserted %1 %2;
    //Variable type has not been exported.
}

