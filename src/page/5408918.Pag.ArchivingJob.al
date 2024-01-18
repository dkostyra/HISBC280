page 5408918 "HISArchiving Job"
{
    // ------------------------------------------------------------------------------
    // Henrichsen AG
    // Module : ECMBridge ()
    // ------------------------------------------------------------------------------
    // Page for ECMBridge Addin
    // ------------------------------------------------------------------------------
    // Dev       Name
    // ------------------------------------------------------------------------------
    // HAG/sr    Stefan Reck
    // ------------------------------------------------------------------------------
    // No.       Date        Dev     ToDo        Description
    // ------------------------------------------------------------------------------
    // 000       2012-12-17  HAG/sr              Create page ...

    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "Archiving Job";

    layout
    {
        area(content)
        {
            repeater(Control1000000000)
            {
                ShowCaption = false;
                field("Entry No."; "Entry No.")
                {
                }
                field("Fieldmapping No."; "Fieldmapping No.")
                {
                }
                field("Table ID"; "Table ID")
                {
                    LookupPageID = "Object";
                }
                field("Record Position"; "Record Position")
                {
                }
                field("Action Type"; "Action Type")
                {
                }
                field("Action Object"; "Action Object")
                {
                }
                field(State; State)
                {
                }
                field("User ID"; "User ID")
                {
                }
                field("Archive History Entry No."; "Archive History Entry No.")
                {
                }
            }
        }
    }

    actions
    {
        area(navigation)
        {
        }
    }
}

