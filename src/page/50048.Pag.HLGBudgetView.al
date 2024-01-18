page 50048 "HISHLG Budget View"
{
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 ?       ?           DAKO    ?            ?

    PageType = List;
    SourceTable = "HLG Sales Budget view";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Job No."; "Job No.")
                {
                }
                field(Type; Type)
                {
                }
                field("No."; "No.")
                {
                }
                field("Starting Date"; "Starting Date")
                {
                }
                field(Description; Description)
                {
                }
                field("Description 2"; "Description 2")
                {
                    Visible = false;
                }
                field("Direct Unit Cost (LCY)"; "Direct Unit Cost (LCY)")
                {
                    Visible = false;
                }
                field("Unit Cost (LCY)"; "Unit Cost (LCY)")
                {
                    Visible = false;
                }
                field("Total Cost (LCY)"; "Total Cost (LCY)")
                {
                }
                field("Unit Price (LCY)"; "Unit Price (LCY)")
                {
                    Visible = false;
                }
                field("Work Package Code"; "Work Package Code")
                {
                }
                field("Shortcut Dimension 1 Code"; "Shortcut Dimension 1 Code")
                {
                    Visible = false;
                }
                field("Shortcut Dimension 2 Code"; "Shortcut Dimension 2 Code")
                {
                    Visible = false;
                }
                field("Qty. in Requ.-Lines (Base)"; "Qty. in Requ.-Lines (Base)")
                {
                }
                field("Unit of Measure Code"; "Unit of Measure Code")
                {
                    Visible = false;
                }
                field("Invoicing Quantity (Base)"; "Invoicing Quantity (Base)")
                {
                }
                field("Purchase By Vendor"; "Purchase By Vendor")
                {
                }
                field("To-Do No."; "To-Do No.")
                {
                }
                field("Estimated Amt to Compl. (LCY)"; "Estimated Amt to Compl. (LCY)")
                {
                }
                field("Unit Price (ICY)"; "Unit Price (ICY)")
                {
                    Visible = false;
                }
                field("Vendor Item No."; "Vendor Item No.")
                {
                    Visible = false;
                }
                field("Purch. Quote No."; "Purch. Quote No.")
                {
                }
                field("Requested Receipt Date"; "Requested Receipt Date")
                {
                }
                field("Ship-to Vendor Addr. Code"; "Ship-to Vendor Addr. Code")
                {
                    Visible = false;
                }
                field("Ship-to Customer Addr. Code"; "Ship-to Customer Addr. Code")
                {
                    Visible = false;
                }
                field("Ship-to Job Address"; "Ship-to Job Address")
                {
                    Visible = false;
                }
                field("Lead Time"; "Lead Time")
                {
                }
                field("Delivery offer valid until"; "Delivery offer valid until")
                {
                }
                field("Purch. Order No."; "Purch. Order No.")
                {
                }
                field("Remain. Order Quantity (Base)"; "Remain. Order Quantity (Base)")
                {
                }
                field("Vendor Order No."; "Vendor Order No.")
                {
                }
                field("Promised Receipt Date"; "Promised Receipt Date")
                {
                }
                field("Purch. Invoice No."; "Purch. Invoice No.")
                {
                }
                field("Invoiced Quantity (Base)"; "Invoiced Quantity (Base)")
                {
                }
                field("Purchase Amount (LCY)"; "Purchase Amount (LCY)")
                {
                }
                field("Sales Amount (LCY)"; "Sales Amount (LCY)")
                {
                }
                field("Receipt No."; "Receipt No.")
                {
                }
                field("Qty. Received"; "Qty. Received")
                {
                }
                field("Serial No."; "Serial No.")
                {
                }
                field("Receipt Date"; "Receipt Date")
                {
                }
                field("Sales Quote No."; "Sales Quote No.")
                {
                }
                field("Shipment Offer valid until"; "Shipment Offer valid until")
                {
                }
                field("Lead Time Sales"; "Lead Time Sales")
                {
                }
                field("Quote Printed after Mod."; "Quote Printed after Mod.")
                {
                }
                field("Sales Order No."; "Sales Order No.")
                {
                }
                field("Customer Reference"; "Customer Reference")
                {
                }
                field("Promised Shipment Date"; "Promised Shipment Date")
                {
                }
                field("Order Printed after Mod."; "Order Printed after Mod.")
                {
                }
                field("Sales Invoice No."; "Sales Invoice No.")
                {
                }
                field("Open Balance"; "Open Balance")
                {
                }
                field("Shipment Date"; "Shipment Date")
                {
                }
                field("Sales Shipment No."; "Sales Shipment No.")
                {
                }
                field("No. Printed Sales Shpt."; "No. Printed Sales Shpt.")
                {
                }
            }
        }
    }

    actions
    {
    }
}

