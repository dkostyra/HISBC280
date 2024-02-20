#pragma implicitwith disable
pageextension 50262 HISpageextension50262 extends KVSPSACreatePurchaseDocFromPSP
{
    // #1..58
    //
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-23  stw     51           New Field Effort Type
    //                         56           Do Not validate changed Vendor No.
    //                         54           Add New Fields for Additions
    //                         90           Set TableFilter "<> ''" on No.
    //
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS146  2020-10-29  DAKO    HIS146       New Ship-to Fields added, ShipToJobAdress Visible = FALSE
    // 002 HIS158  2020-12-07  DAKO    HIS158       New Field "Variant Code"
    // 003 HIS176  2021-01-06  DAKO    200043513    New Field "Description 2"
    // 004 HIS178  2021-01-18  DAKO    200044087    OnOpenPage - Set SelectDocType = 2
    // 005 HIS229  2021-03-16  DAKO    200047301    New Field "Vendor Item No."
    // 006 HIS396  2022-02-23  DAKO    200066592    New Field "HISCustomer Reference"
    Description = 'KVS Added SourceTableView Filter WHERE(No.=FILTER(<>''''))';

    //Unsupported feature: Property Insertion (SourceTableView) on ""Create Purchase Doc. from PSP"(Page 5026284)".

    layout
    {
        // modify(ShipToJobAdress)
        // {
        //     Description = 'KVS/HIS: Visible FALSE';
        //     Visible = false;
        // }
        // modify("Purchase By Vendor")
        // {
        //     Description = 'KVS Enabled, visible, Editable FALSE, hide value true';
        //     Visible = false;
        //     Enabled = false;
        //     Editable = false;
        //     HideValue = true;
        // }
        addafter(No)
        {
            field("HISVariant Code"; Rec."Variant Code")
            {
                ApplicationArea = All;
                Description = 'HIS New';
            }
            field("HISVendor Item No."; Rec."HISVendor Item No.")
            {
                ApplicationArea = All;
                Description = 'HIS New';
            }
            field("HISCustomer Reference"; Rec."HISCustomer Reference")
            {
                ApplicationArea = All;
                Description = 'HIS';
            }
        }
        addafter(PurchaseByVendor)
        {
            field(HISPurchaseByVendor; PurchaseByVendor)
            {
                ApplicationArea = All;
                Caption = 'Purchase By Vendor';
                TableRelation = Vendor;

                trigger OnValidate()
                begin
                    // START KVS001.stw
                    Rec.Validate("Purchase By Vendor", PurchaseByVendor);
                    // STOP KVS001.stw
                end;
            }
            field("HISShip-to Vendor No."; Rec."HISShip-to Vendor No.")
            {
                ApplicationArea = All;
                Description = 'HIS New';
            }
            field("HISShip-to Vendor Address"; Rec."HISShip-to Vendor Address")
            {
                ApplicationArea = All;
                Description = 'HIS New';
            }
            field("HISShip-to Customer No."; Rec."HISShip-to Customer No.")
            {
                ApplicationArea = All;
                Description = 'HIS New';
            }
            field("HISShip-to Customer Address"; Rec."HISShip-to Customer Address")
            {
                ApplicationArea = All;
                Description = 'HIS New';
            }
            field("HISShip-to Job Address"; Rec."HISShip-to Job Address")
            {
                ApplicationArea = All;
                Description = 'HIS New';
            }
        }
        addafter(Description)
        {
            field("HISDescription 2"; Rec."Description 2")
            {
                ApplicationArea = All;
                Description = 'HIS New';
            }
        }
        addafter(TotalCostLCY)
        {
            field("HISBudget Overhead Level 1 (LCY)"; Rec."HISBudgetOverheadLevel 1 (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISBudget Overhead Level 2 (LCY)"; Rec."HISBudgetOverheadLevel 2 (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISBudget Administr. Oh. (LCY)"; Rec."HISBudget Administr. Oh. (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISBudget Sales Overhead (LCY)"; Rec."HISBudget Sales Overhead (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISBudget Risk Overhead (LCY)"; Rec."HISBudget Risk Overhead (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISBudget Interest Overhead (LCY)"; Rec."HISBudgetInterestOverhead(LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISBudget Total Cost w. Oh. (LCY)"; Rec."HISBudgetTotalCost w Oh (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISUsg. Overhead Level 1 (LCY)"; Rec."HISUsg. Overhead Level 1 (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISUsg. Overhead Level 2 (LCY)"; Rec."HISUsg. Overhead Level 2 (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISUsgAdministrationOh(LCY)"; Rec."HISUsgAdministration Oh (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISUsg. Sales Overhead (LCY)"; Rec."HISUsg. Sales Overhead (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISUsg. Risk Overhead (LCY)"; Rec."HISUsg. Risk Overhead (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISUsgInterestOverhead(LCY)"; Rec."HISUsgInterest Overhead (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISUsgTotalCostwithOh(LCY)"; Rec."HISUsgTotalCost with Oh. (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
        }
        addafter(Active)
        {
            field("HISEffort Type Code"; Rec."HISEffort Type Code")
            {
                ApplicationArea = All;
                Description = 'KVS New';
                Visible = false;
            }
        }
    }

    var
        PurchaseByVendor: Code[20];

    //Unsupported feature: Code Modification on "OnAfterGetRecord".

    //trigger OnAfterGetRecord()
    //>>>> ORIGINAL CODE:
    //begin
    /*
    if "Work Package Code" <> xRec."Work Package Code" then
      if WP.Get("Work Package Code") then
        WPDescription := WP.Description;
    #4..18
        OutstQtyInOtherJobBudgets := 0;
    end;
    // Stop psa20.mr
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..21

    // START KVS001.stw
    PurchaseByVendor := "Purchase By Vendor";
    // STOP KVS001.stw
    */
    //end;

    //Unsupported feature: Code Modification on "OnInit".

    //trigger OnInit()
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    ReqWkshNameEditable := true;
    ReqWkshTemplateEditable := true;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    ReqWkshNameEditable := true;
    ReqWkshTemplateEditable := true;

    // HIS178.DAKO++
    SelectDocType := SelectDocType::"2";
    // HIS178.DAKO--
    */
    //end;
}

#pragma implicitwith restore
