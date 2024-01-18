xmlport 50049 "HISImport/Export Roles KVS"
{
    Caption = 'Import/Export Roles KVS';
    Format = VariableText;

    schema
    {
        textelement(Root)
        {
            tableelement("Permission Set"; "Permission Set")
            {
                RequestFilterFields = "Role ID";
                XmlName = 'UserRole';
                fieldelement(RoleID; "Permission Set"."Role ID")
                {
                }
                fieldelement(Name; "Permission Set".Name)
                {
                }
            }
        }
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
    }
}

