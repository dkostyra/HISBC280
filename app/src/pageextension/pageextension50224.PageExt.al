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
                ApplicationArea = All;
            }
        }
        addafter(CustomerDiscGroup)
        {
            field("HISCustomer Reference"; Rec."HISCustomer Reference")
            {
                ApplicationArea = All;

            }
            field("HISShip-to Job Address"; Rec."HISShip-to Job Address")
            {
                ApplicationArea = All;

            }
            field("HISShip-to Vendor No."; Rec."HISShip-to Vendor No.")
            {
                ApplicationArea = All;

            }
            field("HISShip-to Vendor Address"; Rec."HISShip-to Vendor Address")
            {
                ApplicationArea = All;

            }
            field("HISShip-to Customer No."; Rec."HISShip-to Customer No.")
            {
                ApplicationArea = All;

            }
            field("HISShip-to Customer Address"; Rec."HISShip-to Customer Address")
            {
                ApplicationArea = All;

            }
        }
        addafter(PurchaseByVendor)
        {
            field("HISPurchase By Vendor Name"; Rec."HISPurchase By Vendor Name")
            {
                ApplicationArea = All;

                DrillDown = false;
            }
            field("HISVendor Item No."; Rec."HISVendor Item No.")
            {
                ApplicationArea = All;

            }
            field("HISExpected Rcpt. Date"; Rec."HISExpected Rcpt. Date")
            {
                ApplicationArea = All;

            }
        }
        addafter(QtyinPurchaseOrderBase)
        {
            field("HISPurch. Order No."; Rec."HISPurch. Order No.")
            {
                ApplicationArea = All;
            }

            field("HISPromised Delivery Date"; Rec."HISPromised Delivery Date")
            {
                ApplicationArea = All;

                Editable = false;
            }
            field("HISDate Shipped"; Rec."HISDate Shipped")
            {
                ApplicationArea = All;

                Editable = false;
            }
        }
        addafter(TotalCostLCY)
        {
            field("HISBudget Calculation"; Rec."HISBudget Calculation")
            {
                ApplicationArea = All;

                Visible = false;
            }
            field("HISBudget Overhead Level 1 (LCY)"; Rec."HISBudgetOverheadLevel 1 (LCY)")
            {
                ApplicationArea = All;

            }
            field("HISBudget Overhead Level 2 (LCY)"; Rec."HISBudgetOverheadLevel 2 (LCY)")
            {
                ApplicationArea = All;

            }
            field("HISBudget Administr. Oh. (LCY)"; Rec."HISBudget Administr. Oh. (LCY)")
            {
                ApplicationArea = All;

            }
            field("HISBudget Sales Overhead (LCY)"; Rec."HISBudget Sales Overhead (LCY)")
            {
                ApplicationArea = All;

            }
            field("HISBudget Risk Overhead (LCY)"; Rec."HISBudget Risk Overhead (LCY)")
            {
                ApplicationArea = All;

            }
            field("HISBudget Interest Overhead (LCY)"; Rec."HISBudgetInterestOverhead(LCY)")
            {
                ApplicationArea = All;

            }
            field("HISBudget Total Cost w. Oh. (LCY)"; Rec."HISBudgetTotalCost w Oh (LCY)")
            {
                ApplicationArea = All;

            }
        }
        addafter(UsageCostLCY)
        {
            field("HISUsg. Overhead Level 1 (LCY)"; Rec."HISUsg. Overhead Level 1 (LCY)")
            {
                ApplicationArea = All;

            }
            field("HISUsg. Overhead Level 2 (LCY)"; Rec."HISUsg. Overhead Level 2 (LCY)")
            {
                ApplicationArea = All;

            }
            field("HISUsgAdministrationOh(LCY)"; Rec."HISUsgAdministration Oh (LCY)")
            {
                ApplicationArea = All;

            }
            field("HISUsg. Sales Overhead (LCY)"; Rec."HISUsg. Sales Overhead (LCY)")
            {
                ApplicationArea = All;

            }
            field("HISUsg. Risk Overhead (LCY)"; Rec."HISUsg. Risk Overhead (LCY)")
            {
                ApplicationArea = All;

            }
            field("HISUsgInterestOverhead(LCY)"; Rec."HISUsgInterest Overhead (LCY)")
            {
                ApplicationArea = All;

            }
            field("HISUsgTotalCostwithOh(LCY)"; Rec."HISUsgTotalCost with Oh. (LCY)")
            {
                ApplicationArea = All;

            }
        }
        addafter(EstimatedAmttoComplLCY)
        {
            field("HISCalc. Unit Cost"; Rec."HISCalc. Unit Cost")
            {
                ApplicationArea = All;

            }
            field("HISCalc. Quantity"; Rec."HISCalc. Quantity")
            {
                ApplicationArea = All;

            }
            field("HISCalc. Cost Amount"; Rec."HISCalc. Cost Amount")
            {
                ApplicationArea = All;

            }
        }
        addafter(InvQtypostInvLedger)
        {
            field("HISEffort Type Code"; Rec."HISEffort Type Code")
            {
                ApplicationArea = All;

                Visible = false;
            }
            field("HISQty. in unp. Job Shipment (B)"; Rec."Qty. in unp. Job Shipment (B)")
            {
                ApplicationArea = All;

                Visible = false;
            }
            field("HISQty. in post. Job Shipment (B)"; Rec."Qty. in post. Job Shipment (B)")
            {
                ApplicationArea = All;

                Visible = false;
            }
            field("HISCauser of Demand Name"; Rec."HISCauser of Demand Name")
            {
                ApplicationArea = All;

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
                ApplicationArea = All;
                Caption = 'Split Line by Direct Unit Cost';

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

