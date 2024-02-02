#pragma implicitwith disable
pageextension 50224 HISpageextension50224 extends KVSPSAJobBudgetForPSPView
{
    // #1..54
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-26  stw     51           New Field Effort Type
    //                         54           Add New Fields for Additions
    //                         61           New Action "Split Lines by Amount"
    //                         1045         Insert field "Qty. in unp. Job Shipment (B)", "Qty. in post. Job Shipment (B)"
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS111  2020-08-13  DAKO    100058373    New Field "Vendor Name"
    // 002 HIS126  2020-10-13  DAKO    KT1296       New Field "HISCustomer Reference"
    // 003 HIS135  2020-10-16  DAKO    HIS135       New Fields
    //                                               - Ship-to Vendor No.
    //                                               - Ship-to Vendor Address
    //                                               - Ship-to Customer No.
    //                                               - Ship-to Customer Address
    // 004 HIS146  2020-10-28  DAKO    HIS146       New Field "Ship-to Job Address"
    // 005 HIS150  2020-11-13  DAKO    200040995    New Field "Vendor Item No."
    // 006 HIS217  2021-03-02  DAKO    200043639    New Field "Expected Rcpt. Date"
    // 007 HIS259  2021-05-17  DAKO    200044608    New Field "Causer of Demand Name"
    // 008 HIS301  2021-09-01  DAKO    200053730    New Field "Budget Calculation"
    // 009 HIS     2023-12-12  DAKO                 New Field "Purch. Order No."
    layout
    {
        addafter(Priority)
        {
            field("HISSupplement Number"; Rec."HISSupplement Number")
            {
            }
        }
        addafter(CustomerDiscGroup)
        {
            field("HISCustomer Reference"; Rec."HISCustomer Reference")
            {
                Description = 'HIS New';
            }
            field("HISShip-to Job Address"; Rec."HISShip-to Job Address")
            {
                Description = 'HIS New';
            }
            field("HISShip-to Vendor No."; Rec."HISShip-to Vendor No.")
            {
                Description = 'HIS New';
            }
            field("HISShip-to Vendor Address"; Rec."HISShip-to Vendor Address")
            {
                Description = 'HIS New';
            }
            field("HISShip-to Customer No."; Rec."HISShip-to Customer No.")
            {
                Description = 'HIS New';
            }
            field("HISShip-to Customer Address"; Rec."HISShip-to Customer Address")
            {
                Description = 'HIS New';
            }
        }
        addafter(PurchaseByVendor)
        {
            field("HISPurchase By Vendor Name"; Rec."HISPurchase By Vendor Name")
            {
                Description = 'KVS New';
                DrillDown = false;
            }
            field("HISVendor Item No."; Rec."HISVendor Item No.")
            {
                Description = 'HIS New';
            }
            field("HISExpected Rcpt. Date"; Rec."HISExpected Rcpt. Date")
            {
                Description = 'HIS New';
            }
        }
        addafter(QtyinPurchaseOrderBase)
        {
            field("HISPurch. Order No."; Rec."HISPurch. Order No.")
            {
            }

            field("HISPromised Delivery Date"; Rec."HISPromised Delivery Date")
            {
                Description = 'HIS New';
                Editable = false;
            }
            field("HISDate Shipped"; Rec."HISDate Shipped")
            {
                Description = 'HIS New';
                Editable = false;
            }
        }
        addafter(TotalCostLCY)
        {
            field("HISBudget Calculation"; Rec."HISBudget Calculation")
            {
                Description = 'KVS New';
                Visible = false;
            }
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
        }
        addafter(UsageCostLCY)
        {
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
        addafter(EstimatedAmttoComplLCY)
        {
            field("HISCalc. Unit Cost"; Rec."HISCalc. Unit Cost")
            {
                Description = 'HIS New';
            }
            field("HISCalc. Quantity"; Rec."HISCalc. Quantity")
            {
                Description = 'HIS New';
            }
            field("HISCalc. Cost Amount"; Rec."HISCalc. Cost Amount")
            {
                Description = 'HIS New';
            }
        }
        addafter(InvQtypostInvLedger)
        {
            field("HISEffort Type Code"; Rec."HISEffort Type Code")
            {
                Description = 'KVS New';
                Visible = false;
            }
            field("HISQty. in unp. Job Shipment (B)"; Rec."Qty. in unp. Job Shipment (B)")
            {
                Description = 'KVS New';
                Visible = false;
            }
            field("HISQty. in post. Job Shipment (B)"; Rec."Qty. in post. Job Shipment (B)")
            {
                Description = 'KVS New';
                Visible = false;
            }
            field("HISCauser of Demand Name"; Rec."HISCauser of Demand Name")
            {
                Description = 'HIS New';
                Visible = false;
            }
        }
    }
    actions
    {
        addafter(SplitLine)
        {
            action(HISKVSSplitLines)
            {
                Caption = 'Split Line by Direct Unit Cost';
                Description = 'KVS New';
                Image = Splitlines;

                trigger OnAction()
                var
                    ExtPSAJobBudgetLineLoc: Codeunit "HISExt. PSA Job Budget Line";
                begin
                    // START KVS001.stw
                    ExtPSAJobBudgetLineLoc.SplitLineByAmount(Rec);
                    CurrPage.Update(false);
                    // STOP KVS001.stw
                end;
            }
        }
    }


    //Unsupported feature: Code Insertion on "OnAfterGetRecord".

    //trigger OnAfterGetRecord()
    //var
    //rVendor: Record Vendor;
    //begin
    /*
    */
    //end;
}

#pragma implicitwith restore

