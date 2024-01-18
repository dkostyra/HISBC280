xmlport 50050 "Import/Export Permissions KVS"
{
    Caption = 'Import/Export Permissions KVS';
    Format = VariableText;

    schema
    {
        textelement(Root)
        {
            tableelement(Permission; Permission)
            {
                AutoUpdate = true;
                RequestFilterFields = "Role ID";
                XmlName = 'Permission';
                fieldelement(RoleID; Permission."Role ID")
                {
                }
                fieldelement(RoleName; Permission."Role Name")
                {
                }
                fieldelement(ObjectType; Permission."Object Type")
                {
                }
                fieldelement(ObjectID; Permission."Object ID")
                {
                }
                fieldelement(ObjectName; Permission."Object Name")
                {
                }
                fieldelement(ReadPermission; Permission."Read Permission")
                {
                }
                fieldelement(InsertPermission; Permission."Insert Permission")
                {
                }
                fieldelement(ModifyPermission; Permission."Modify Permission")
                {
                }
                fieldelement(DeletePermission; Permission."Delete Permission")
                {
                }
                fieldelement(ExecutePermission; Permission."Execute Permission")
                {
                }
                fieldelement(SecurityFilter; Permission."Security Filter")
                {
                }

                trigger OnAfterInitRecord()
                begin
                    Permission."Read Permission" := 0;
                    Permission."Insert Permission" := 0;
                    Permission."Modify Permission" := 0;
                    Permission."Delete Permission" := 0;
                end;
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

