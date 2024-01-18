page 50014 "HISLicense Permissions"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-30  stw     1594         created

    Caption = 'License Permissions';
    Editable = false;
    PageType = List;
    SourceTable = "License Permission";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Object Type"; "Object Type")
                {
                }
                field("Object Number"; "Object Number")
                {
                }
                field("Read Permission"; "Read Permission")
                {
                }
                field("Insert Permission"; "Insert Permission")
                {
                }
                field("Modify Permission"; "Modify Permission")
                {
                }
                field("Delete Permission"; "Delete Permission")
                {
                }
                field("Execute Permission"; "Execute Permission")
                {
                }
                field("Limited Usage Permission"; "Limited Usage Permission")
                {
                }
            }
        }
    }

    actions
    {
    }
}

