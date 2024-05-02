pageextension 50262 HISPSACreatePurchaseDocFromPSP extends KVSPSACreatePurchaseDocFromPSP
{
    Description = 'KVS Added SourceTableView Filter WHERE(No.=FILTER(<>''''))';

    //Unsupported feature: Property Insertion (SourceTableView) on ""Create Purchase Doc. from PSP"(Page 5026284)".

    layout
    {
        modify(ShipToJobAdressCtrl)
        {
            Description = 'KVS/HIS: Visible FALSE';
            Visible = false;
        }
        modify(PurchaseByVendor)
        {
            Description = 'KVS Enabled, visible, Editable FALSE, hide value true';
            Visible = false;
            Enabled = false;
            Editable = false;
            HideValue = true;
        }
        addafter(No)
        {
            field("HISVariant Code"; Rec."Variant Code")
            {
                ApplicationArea = All;

            }
            field("HISVendor Item No."; Rec."HISVendor Item No.")
            {
                ApplicationArea = All;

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
                    Rec.Validate("Purchase By Vendor", PurchaseByVendor);
                end;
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
            field("HISShip-to Job Address"; Rec."HISShip-to Job Address")
            {
                ApplicationArea = All;
            }
            field(HISShipmentMethodCode; Rec.HISShipmentMethodCode)
            {
                ApplicationArea = All;
            }
        }
        addafter(Description)
        {
            field("HISDescription 2"; Rec."Description 2")
            {
                ApplicationArea = All;
            }
        }
        addafter(TotalCostLCY)
        {
            field("HISBudget Overhead Level 1 (LCY)"; Rec.HISBudgetOverheadLevel1LCY)
            {
                ApplicationArea = All;

            }
            field("HISBudget Overhead Level 2 (LCY)"; Rec.HISBudgetOverheadLevel2LCY)
            {
                ApplicationArea = All;

            }
            field("HISBudget Administr. Oh. (LCY)"; Rec.HISBudgetAdministrationOhLCY)
            {
                ApplicationArea = All;

            }
            field("HISBudget Sales Overhead (LCY)"; Rec.HISBudgetSalesOverheadLCY)
            {
                ApplicationArea = All;

            }
            field("HISBudget Risk Overhead (LCY)"; Rec.HISBudgetRiskOverheadLCY)
            {
                ApplicationArea = All;

            }
            field("HISBudget Interest Overhead (LCY)"; Rec.HISBudgetInterestOverheadLCY)
            {
                ApplicationArea = All;

            }
            field("HISBudget Total Cost w. Oh. (LCY)"; Rec.HISBudgetTotalCostWithOhLCY)
            {
                ApplicationArea = All;

            }
            field("HISUsg. Overhead Level 1 (LCY)"; Rec.HISUsageOverheadLevel1LCY)
            {
                ApplicationArea = All;

            }
            field("HISUsg. Overhead Level 2 (LCY)"; Rec.HISUsageOverheadLevel2LCY)
            {
                ApplicationArea = All;

            }
            field("HISUsgAdministrationOh(LCY)"; Rec.HISUsageAdministrationOhLCY)
            {
                ApplicationArea = All;

            }
            field("HISUsg. Sales Overhead (LCY)"; Rec.HISUsageSalesOverheadLCY)
            {
                ApplicationArea = All;

            }
            field("HISUsg. Risk Overhead (LCY)"; Rec.HISUsageRiskOverheadLCY)
            {
                ApplicationArea = All;

            }
            field("HISUsgInterestOverhead(LCY)"; Rec.HISUsageInterestOverheadLCY)
            {
                ApplicationArea = All;

            }
            field("HISUsgTotalCostWithOh(LCY)"; Rec.HISUsageTotalCostWithOhLCY)
            {
                ApplicationArea = All;

            }
        }
        addafter(Active)
        {
            field("HISEffort Type Code"; Rec."HISEffort Type Code")
            {
                ApplicationArea = All;

                Visible = false;
            }
        }
    }
    trigger OnAfterGetRecord()
    begin
        PurchaseByVendor := Rec."Purchase By Vendor";
    end;

    trigger OnOpenPage()
    begin
        Rec.SetFilter("No.", '<>%1', '');
    end;

    var
        PurchaseByVendor: Code[20];
}

