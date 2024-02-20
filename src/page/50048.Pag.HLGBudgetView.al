#pragma implicitwith disable
page 50048 "HISHLG Budget View"
{
    ApplicationArea = All;
    Caption = 'HISHLG Budget View';
    PageType = List;
    SourceTable = "HISHLG Sales Budget view";
    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Job No."; Rec."Job No.") { }
                field(Type; Rec.Type) { }
                field("No."; Rec."No.") { }
                field("Starting Date"; Rec."Starting Date") { }
                field(Description; Rec.Description) { }
                field("Description 2"; Rec."Description 2")
                {
                    Visible = false;
                }
                field("Direct Unit Cost (LCY)"; Rec."Direct Unit Cost (LCY)")
                {
                    Visible = false;
                }
                field("Unit Cost (LCY)"; Rec."Unit Cost (LCY)")
                {
                    Visible = false;
                }
                field("Total Cost (LCY)"; Rec."Total Cost (LCY)") { }
                field("Unit Price (LCY)"; Rec."Unit Price (LCY)")
                {
                    Visible = false;
                }
                field("Work Package Code"; Rec."Work Package Code") { }
                field("Shortcut Dimension 1 Code"; Rec."Shortcut Dimension 1 Code")
                {
                    Visible = false;
                }
                field("Shortcut Dimension 2 Code"; Rec."Shortcut Dimension 2 Code")
                {
                    Visible = false;
                }
                field("Qty. in Requ.-Lines (Base)"; Rec."Qty. in Requ.-Lines (Base)") { }
                field("Unit of Measure Code"; Rec."Unit of Measure Code")
                {
                    Visible = false;
                }
                field("Invoicing Quantity (Base)"; Rec."Invoicing Quantity (Base)") { }
                field("Purchase By Vendor"; Rec."Purchase By Vendor") { }
                field("To-Do No."; Rec."To-Do No.") { }
                field("Estimated Amt to Compl. (LCY)"; Rec."Estimated Amt to Compl. (LCY)") { }
                field("Unit Price (ICY)"; Rec."Unit Price (ICY)")
                {
                    Visible = false;
                }
                field("Vendor Item No."; Rec."Vendor Item No.")
                {
                    Visible = false;
                }
                field("Purch. Quote No."; Rec."Purch. Quote No.") { }
                field("Requested Receipt Date"; Rec."Requested Receipt Date") { }
                field("Ship-to Vendor Addr. Code"; Rec."Ship-to Vendor Addr. Code")
                {
                    Visible = false;
                }
                field("Ship-to Customer Addr. Code"; Rec."Ship-to Customer Addr. Code")
                {
                    Visible = false;
                }
                field("Ship-to Job Address"; Rec."Ship-to Job Address")
                {
                    Visible = false;
                }
                field("Lead Time"; Rec."Lead Time") { }
                field("Delivery offer valid until"; Rec."Delivery offer valid until") { }
                field("Purch. Order No."; Rec."Purch. Order No.") { }
                field("Remain. Order Quantity (Base)"; Rec."Remain. Order Quantity (Base)") { }
                field("Vendor Order No."; Rec."Vendor Order No.") { }
                field("Promised Receipt Date"; Rec."Promised Receipt Date") { }
                field("Purch. Invoice No."; Rec."Purch. Invoice No.") { }
                field("Invoiced Quantity (Base)"; Rec."Invoiced Quantity (Base)") { }
                field("Purchase Amount (LCY)"; Rec."Purchase Amount (LCY)") { }
                field("Sales Amount (LCY)"; Rec."Sales Amount (LCY)") { }
                field("Receipt No."; Rec."Receipt No.") { }
                field("Qty. Received"; Rec."Qty. Received") { }
                field("Serial No."; Rec."Serial No.") { }
                field("Receipt Date"; Rec."Receipt Date") { }
                field("Sales Quote No."; Rec."Sales Quote No.") { }
                field("Shipment Offer valid until"; Rec."Shipment Offer valid until") { }
                field("Lead Time Sales"; Rec."Lead Time Sales") { }
                field("Quote Printed after Mod."; Rec."Quote Printed after Mod.") { }
                field("Sales Order No."; Rec."Sales Order No.") { }
                field("HISCustomer Reference"; Rec."HISCustomer Reference") { }
                field("Promised Shipment Date"; Rec."Promised Shipment Date") { }
                field("Order Printed after Mod."; Rec."Order Printed after Mod.") { }
                field("Sales Invoice No."; Rec."Sales Invoice No.") { }
                field("Open Balance"; Rec."Open Balance") { }
                field("Shipment Date"; Rec."Shipment Date") { }
                field("Sales Shipment No."; Rec."Sales Shipment No.") { }
                field("No. Printed Sales Shpt."; Rec."No. Printed Sales Shpt.") { }
            }
        }
    }
}

#pragma implicitwith restore
