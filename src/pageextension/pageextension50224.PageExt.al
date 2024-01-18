pageextension 50224 HISpageextension50224 extends "PSA Job Budget for PSPView"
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
    // 002 HIS126  2020-10-13  DAKO    KT1296       New Field "Customer reference"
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
            field("HISSupplement Number"; "Supplement Number")
            {
            }
        }
        addafter("Customer Disc. Group")
        {
            field("HISCustomer Reference"; "Customer Reference")
            {
                Description = 'HIS New';
            }
            field("HISShip-to Job Address"; "Ship-to Job Address")
            {
                Description = 'HIS New';
            }
            field("HISShip-to Vendor No."; "Ship-to Vendor No.")
            {
                Description = 'HIS New';
            }
            field("HISShip-to Vendor Address"; "Ship-to Vendor Address")
            {
                Description = 'HIS New';
            }
            field("HISShip-to Customer No."; "Ship-to Customer No.")
            {
                Description = 'HIS New';
            }
            field("HISShip-to Customer Address"; "Ship-to Customer Address")
            {
                Description = 'HIS New';
            }
        }
        addafter("Purchase By Vendor")
        {
            field("HISPurchase By Vendor Name"; "Purchase By Vendor Name")
            {
                Description = 'KVS New';
                DrillDown = false;
            }
            field("HISVendor Item No."; "Vendor Item No.")
            {
                Description = 'HIS New';
            }
            field("HISExpected Rcpt. Date"; "Expected Rcpt. Date")
            {
                Description = 'HIS New';
            }
        }
        addafter("Qty. in Purchase Order (Base)")
        {
            field("HISPurch. Order No."; "Purch. Order No.")
            {
            }
        }
        addafter("CalcOutStandingInvQtyBase()")
        {
            field("HISPromised Delivery Date"; "Promised Delivery Date")
            {
                Description = 'HIS New';
                Editable = false;
            }
            field("HISDate Shipped"; "Date Shipped")
            {
                Description = 'HIS New';
                Editable = false;
            }
        }
        addafter("Total Cost (LCY)")
        {
            field("HISBudget Calculation"; "Budget Calculation")
            {
                Description = 'KVS New';
                Visible = false;
            }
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
        }
        addafter("Usage Cost (LCY)")
        {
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
        addafter("Estimated Amt to Compl. (LCY)")
        {
            field("HISCalc. Unit Cost"; "Calc. Unit Cost")
            {
                Description = 'HIS New';
            }
            field("HISCalc. Quantity"; "Calc. Quantity")
            {
                Description = 'HIS New';
            }
            field("HISCalc. Cost Amount"; "Calc. Cost Amount")
            {
                Description = 'HIS New';
            }
        }
        addafter("Inv. Qty. post. Inv. Ledger")
        {
            field("HISEffort Type Code"; "Effort Type Code")
            {
                Description = 'KVS New';
                Visible = false;
            }
            field("HISQty. in unp. Job Shipment (B)"; "Qty. in unp. Job Shipment (B)")
            {
                Description = 'KVS New';
                Visible = false;
            }
            field("HISQty. in post. Job Shipment (B)"; "Qty. in post. Job Shipment (B)")
            {
                Description = 'KVS New';
                Visible = false;
            }
            field("HISCauser of Demand Name"; "Causer of Demand Name")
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
                    ExtPSAJobBudgetLineLoc: Codeunit "Ext. PSA Job Budget Line";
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

