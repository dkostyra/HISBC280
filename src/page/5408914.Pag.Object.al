page 5408914 "HISObject"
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

    Caption = 'Object';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "Object";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field(ID; ID)
                {
                    Caption = 'ID';
                }
                field(Caption; Caption)
                {
                    Caption = 'Caption';
                }
            }
        }
    }

    actions
    {
    }
}

