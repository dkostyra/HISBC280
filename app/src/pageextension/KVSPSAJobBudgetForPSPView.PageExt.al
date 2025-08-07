pageextension 50224 HISKVSPSAJobBudgetForPSPView extends KVSPSAJobBudgetForPSPView
{

    layout
    {
        modify(WorkTypeCode)
        {
            Visible = true;
        }
        modify(PurchaseByVendor)
        {
            Visible = true;
        }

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
            field(HISShipmentMethodcode; Rec.HISShipmentMethodCode)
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
        }
        addafter(UsageCostLCY)
        {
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

            field(HISCreatedByName; GetNameOfCreatedBy())
            {
                ApplicationArea = All;
                Caption = 'Created by Username';
            }
            field(HISModifiedByName; GetNameOfModifiedBy())
            {
                ApplicationArea = All;
                Caption = 'Modified by Username';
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
                    ExtPSAJobBudgetLine: Codeunit "HISExt. PSA Job Budget Line";
                begin
                    ExtPSAJobBudgetLine.SplitLineByAmount(Rec);
                    CurrPage.Update(false);
                end;
            }
        }
    }

    local procedure GetNameOfCreatedBy(): Text
    var
        User: Record User;
    begin
        if User.Get(rec.SystemCreatedBy) then
            exit(User."Full Name")
        else
            exit('n/a');
    end;

    local procedure GetNameOfModifiedBy(): Text
    var
        User: Record User;
    begin
        if User.Get(rec.SystemModifiedBy) then
            exit(User."Full Name")
        else
            exit('n/a');
    end;
}
