#pragma implicitwith disable
page 71163 "HISInvoice Receipt List"
{
    ApplicationArea = All;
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
    SourceTable = "HISInvoice Receipt";

    layout
    {
        area(Content)
        {
            repeater(Control1000000000)
            {
                ShowCaption = false;
                field(Status; Rec.Status) { }
                field("No."; Rec."No.") { }
                field("Receipt Date"; Rec."Receipt Date") { }
                field("Vendor No."; Rec."Vendor No.") { }
                field("Invoice Date"; Rec."Invoice Date") { }
                field("Ext. Document No."; Rec."Ext. Document No.") { }
                field(Description; Rec.Description) { }
                field("Invoice Amount Gross"; Rec."Invoice Amount Gross") { }
            }
        }
    }
}

#pragma implicitwith restore
