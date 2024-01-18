page 5408916 "HISFieldmapping List"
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
    // 001       2015-12-1   HAG/kh              Field Schema Type added

    Caption = 'Fieldmapping List';
    CardPageID = Fieldmapping;
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "Fieldmapping Header";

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
                field("Action Type"; "Action Type")
                {
                }
                field("Action Object"; "Action Object")
                {
                }
                field("Schema Type"; "Schema Type")
                {
                }
                field(Schema; Schema)
                {
                }
                field("Table ID"; "Table ID")
                {
                }
                field("Table Caption"; "Table Caption")
                {
                }
                field("Default Mapping"; "Default Mapping")
                {
                }
                field(Hide; Hide)
                {
                }
                field(Description; Description)
                {
                }
                field("Multiple Archiving"; "Multiple Archiving")
                {
                }
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group(Fieldmapping)
            {
                Caption = 'Fieldmapping';
                action(Card)
                {
                    Caption = 'Card';
                    Image = EditLines;
                    RunObject = Page Fieldmapping;
                    RunPageLink = "Entry No." = FIELD ("Entry No.");
                    ShortCutKey = 'Shift+F5';
                }
            }
        }
    }

    trigger OnInit()
    begin
        CurrPage.LookupMode := true;
    end;
}

