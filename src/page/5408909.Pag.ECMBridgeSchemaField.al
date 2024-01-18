page 5408909 "HISECMBridge Schema Field"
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
    // HAG/kh    Klaus Haslach
    // 
    // ------------------------------------------------------------------------------
    // No.       Date        Dev     ToDo        Description
    // ------------------------------------------------------------------------------
    // 000       2012-12-17  HAG/sr              Create page ...
    // 001       2015-10-20  HAG/kh              SAPERION Direct Access added

    Caption = 'Schema Field';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "ECMBridge Schema Field";

    layout
    {
        area(content)
        {
            repeater(Control1000000000)
            {
                ShowCaption = false;
                field("Schema Type"; "Schema Type")
                {
                }
                field("Schema Name"; "Schema Name")
                {
                    Visible = false;
                }
                field("No."; "No.")
                {
                }
                field(Name; Name)
                {
                }
                field(Type; Type)
                {
                }
                field(Length; Length)
                {
                }
            }
        }
    }

    actions
    {
    }
}

