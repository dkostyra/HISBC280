page 71163 "HISInvoice Receipt List"
{
    // ---------------------------------------------
    // KUMAVISION: G/L PRO-Module (GL)
    // ---------------------------------------------
    // Nr. Update Date     SS     Description
    // ---------------------------------------------
    // 00         16.10.08 sk     created
    // 01         25.06.18 dde    change PageType from "Card" to "List"

    Caption = 'Invoice Receipt List';
    Editable = false;
    PageType = List;
    SourceTable = "Invoice Receipt";

    layout
    {
        area(content)
        {
            repeater(Control1000000000)
            {
                ShowCaption = false;
                field(Status; Status)
                {
                }
                field("No."; "No.")
                {
                }
                field("Receipt Date"; "Receipt Date")
                {
                }
                field("Vendor No."; "Vendor No.")
                {
                }
                field("Invoice Date"; "Invoice Date")
                {
                }
                field("Ext. Document No."; "Ext. Document No.")
                {
                }
                field(Description; Description)
                {
                }
                field("Invoice Amount Gross"; "Invoice Amount Gross")
                {
                }
            }
        }
    }

    actions
    {
    }
}

