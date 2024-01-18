pageextension 50263 HISpageextension50263 extends "PSA Job Budget List"
{
    // #1..43
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-23  stw     51           New Field Effort Type
    //                         54           Add New Fields for Additions
    //                                      New Fields Promised Delivery Date, Date Shipped
    // 
    // HIS.DAKO  2023-01-11  Several Fields added
    // HIS.DAKO  2023-10-31  New Field "Supplement Number"
    layout
    {
        addafter("Variant Code")
        {
            field("HISVendor Item No."; "Vendor Item No.")
            {
            }
        }
        addafter(Description)
        {
            field("HISDescription 2"; "Description 2")
            {
            }
        }
        addafter("Estimated Qty. to Complete")
        {
            field("HISQty. in Requ.-Lines (Base)"; "Qty. in Requ.-Lines (Base)")
            {
            }
            field("HISQty. on Purch. Order"; "Qty. on Purch. Order")
            {
            }
            field("HISQty. Delivered in Purchase (B)"; "Qty. Delivered in Purchase (B)")
            {
            }
            field("HISPromised Delivery Date"; "Promised Delivery Date")
            {
                Description = 'KVS New';
                Editable = false;
            }
            field("HISShip-to Job Address"; "Ship-to Job Address")
            {
            }
            field("HISShip-to Vendor No."; "Ship-to Vendor No.")
            {
            }
            field("HISShip-to Vendor Address"; "Ship-to Vendor Address")
            {
            }
            field("HISShip-to Customer No."; "Ship-to Customer No.")
            {
            }
            field("HISShip-to Customer Address"; "Ship-to Customer Address")
            {
            }
            field("HISExpected Rcpt. Date"; "Expected Rcpt. Date")
            {
            }
            field("HISDate Shipped"; "Date Shipped")
            {
                Description = 'KVS New';
                Editable = false;
            }
            field("HISCustomer Reference"; "Customer Reference")
            {
            }
            field("HISPurchase By Vendor"; "Purchase By Vendor")
            {
            }
            field("HISPurchase By Vendor Name"; "Purchase By Vendor Name")
            {
            }
        }
        addafter("Total Cost (LCY)")
        {
            field("HISBudget Overhead Level 1 (LCY)"; "Budget Overhead Level 1 (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISBudget Overhead Level 2 (LCY)"; "Budget Overhead Level 2 (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISBudget Administr. Oh. (LCY)"; "Budget Administr. Oh. (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISBudget Sales Overhead (LCY)"; "Budget Sales Overhead (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISBudget Risk Overhead (LCY)"; "Budget Risk Overhead (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISBudget Interest Overhead (LCY)"; "Budget Interest Overhead (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISBudget Total Cost w. Oh. (LCY)"; "Budget Total Cost w. Oh. (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISUsg. Overhead Level 1 (LCY)"; "Usg. Overhead Level 1 (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISUsg. Overhead Level 2 (LCY)"; "Usg. Overhead Level 2 (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISUsg. Administration Oh. (LCY)"; "Usg. Administration Oh. (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISUsg. Sales Overhead (LCY)"; "Usg. Sales Overhead (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISUsg. Risk Overhead (LCY)"; "Usg. Risk Overhead (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISUsg. Interest Overhead (LCY)"; "Usg. Interest Overhead (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISUsg. Total Cost with Oh. (LCY)"; "Usg. Total Cost with Oh. (LCY)")
            {
                Description = 'KVS New';
            }
        }
        addafter("In Resource Planing")
        {
            field("HISEffort Type Code"; "Effort Type Code")
            {
                Description = 'KVS New';
                Visible = false;
            }
            field("HISSupplement Number"; "Supplement Number")
            {
            }
        }
    }
}

