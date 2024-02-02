#pragma implicitwith disable
pageextension 50263 HISpageextension50263 extends "KVSPSAJobBudgetList"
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
        addafter(VariantCode)
        {
            field("HISVendor Item No."; Rec."HISVendor Item No.")
            {
            }
        }
        addafter(Description)
        {
            field("HISDescription 2"; Rec."Description 2")
            {
            }
        }
        addafter(EstimatedQtytoComplete)
        {
            field("HISQty. in Requ.-Lines (Base)"; Rec."Qty. in Requ.-Lines (Base)")
            {
            }
            field("HISQty. on Purch. Order"; Rec."Qty. on Purch. Order")
            {
            }
            field("HISQty. Delivered in Purchase (B)"; Rec."Qty. Delivered in Purchase (B)")
            {
            }
            field("HISPromised Delivery Date"; Rec."HISPromised Delivery Date")
            {
                Description = 'KVS New';
                Editable = false;
            }
            field("HISShip-to Job Address"; Rec."HISShip-to Job Address")
            {
            }
            field("HISShip-to Vendor No."; Rec."HISShip-to Vendor No.")
            {
            }
            field("HISShip-to Vendor Address"; Rec."HISShip-to Vendor Address")
            {
            }
            field("HISShip-to Customer No."; Rec."HISShip-to Customer No.")
            {
            }
            field("HISShip-to Customer Address"; Rec."HISShip-to Customer Address")
            {
            }
            field("HISExpected Rcpt. Date"; Rec."HISExpected Rcpt. Date")
            {
            }
            field("HISDate Shipped"; Rec."HISDate Shipped")
            {
                Description = 'KVS New';
                Editable = false;
            }
            field("HISCustomer Reference"; Rec."HISCustomer Reference")
            {
            }
            field("HISPurchase By Vendor"; Rec."Purchase By Vendor")
            {
            }
            field("HISPurchase By Vendor Name"; Rec."HISPurchase By Vendor Name")
            {
            }
        }
        addafter(TotalCostLCY)
        {
            field("HISBudget Overhead Level 1 (LCY)"; Rec."HISBudgetOverheadLevel 1 (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISBudget Overhead Level 2 (LCY)"; Rec."HISBudgetOverheadLevel 2 (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISBudget Administr. Oh. (LCY)"; Rec."HISBudget Administr. Oh. (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISBudget Sales Overhead (LCY)"; Rec."HISBudget Sales Overhead (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISBudget Risk Overhead (LCY)"; Rec."HISBudget Risk Overhead (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISBudget Interest Overhead (LCY)"; Rec."HISBudgetInterestOverhead(LCY)")
            {
                Description = 'KVS New';
            }
            field("HISBudget Total Cost w. Oh. (LCY)"; Rec."HISBudgetTotalCost w Oh (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISUsg. Overhead Level 1 (LCY)"; Rec."HISUsg. Overhead Level 1 (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISUsg. Overhead Level 2 (LCY)"; Rec."HISUsg. Overhead Level 2 (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISUsg. Administration Oh. (LCY)"; Rec."HISUsgAdministration Oh (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISUsg. Sales Overhead (LCY)"; Rec."HISUsg. Sales Overhead (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISUsg. Risk Overhead (LCY)"; Rec."HISUsg. Risk Overhead (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISUsg. Interest Overhead (LCY)"; Rec."HISUsgInterest Overhead (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISUsg. Total Cost with Oh. (LCY)"; Rec."HISUsgTotalCost with Oh. (LCY)")
            {
                Description = 'KVS New';
            }
        }
        addafter(InResourcePlaning)
        {
            field("HISEffort Type Code"; Rec."HISEffort Type Code")
            {
                Description = 'KVS New';
                Visible = false;
            }
            field("HISSupplement Number"; Rec."HISSupplement Number")
            {
            }
        }
    }
}

#pragma implicitwith restore

