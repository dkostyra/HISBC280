page 5408908 "HISECMBridge Schema"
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
    // ------------------------------------------------------------------------------
    // No.       Date        Dev     ToDo        Description
    // ------------------------------------------------------------------------------
    // 000       2012-12-17  HAG/sr              Create page ...
    // 001       2015-10-20  HAG/kh              SAPERION Direct Access added

    Caption = 'Schema';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    PromotedActionCategories = 'New,Process,Report,Detail';
    SourceTable = "ECMBridge Schema";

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
                field(Name; Name)
                {
                }
                field("Number Of Fields"; "Number Of Fields")
                {
                }
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group(Definition)
            {
                Caption = 'Definition';
                action(Fields)
                {
                    Caption = 'Fields';
                    Image = ViewDetails;
                    Promoted = true;
                    PromotedCategory = Category4;
                    PromotedIsBig = true;
                    RunObject = Page "ECMBridge Schema Field";
                    RunPageLink = "Schema Name" = FIELD (Name),
                                  "Schema Type" = FIELD ("Schema Type");
                }
            }
        }
    }
}

