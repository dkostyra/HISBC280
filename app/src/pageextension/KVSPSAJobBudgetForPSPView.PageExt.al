// ---------------------------------------------------------------
// HÖRMANN INFORMATIONSSYSTEME GmbH
// ---------------------------------------------------------------
// Date        Dev     Ticket      Description
// ---------------------------------------------------------------
// 2026-07-31  AnMa    200189875   Neues Feld "Requested Receipt Date"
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
            field("HISSupplement Number"; Rec."HISSupplement Number") { ApplicationArea = All; }
        }
        addafter(CustomerDiscGroup)
        {
            field("HISCustomer Reference"; Rec."HISCustomer Reference") { ApplicationArea = All; }
            field("HISShip-to Job Address"; Rec."HISShip-to Job Address") { ApplicationArea = All; }
            field("HISShip-to Vendor No."; Rec."HISShip-to Vendor No.") { ApplicationArea = All; }
            field("HISShip-to Vendor Address"; Rec."HISShip-to Vendor Address") { ApplicationArea = All; }
            field("HISShip-to Customer No."; Rec."HISShip-to Customer No.") { ApplicationArea = All; }
            field("HISShip-to Customer Address"; Rec."HISShip-to Customer Address") { ApplicationArea = All; }
            field(HISShipmentMethodcode; Rec.HISShipmentMethodCode) { ApplicationArea = All; }
        }
        addafter(PurchaseByVendor)
        {
            field("HISPurchase By Vendor Name"; Rec."HISPurchase By Vendor Name")
            {
                ApplicationArea = All;
                DrillDown = false;
            }
            field("HISVendor Item No."; Rec."HISVendor Item No.") { ApplicationArea = All; }
            field("HISExpected Rcpt. Date"; Rec."HISExpected Rcpt. Date") { ApplicationArea = All; }
            field("HISRequested Receipt Date"; Rec."HISRequested Receipt Date") { ApplicationArea = All; }
        }
        addafter(QtyinPurchaseOrderBase)
        {
            field("HISPurch. Order No."; Rec."HISPurch. Order No.") { ApplicationArea = All; }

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
        addafter(TotalPriceLCY)
        {
            field(HISDB1; HISDB1)
            {
                ApplicationArea = All;
                AutoFormatType = 1;
                BlankZero = true;
                Caption = 'DB1';
                Editable = false;
                ToolTip = 'DB1 = VK-Betrag - Budget Gesamtkosten inkl. GK Stufe 1';
            }
            field(HISDB1Pct; HISDB1Pct)
            {
                ApplicationArea = All;
                BlankZero = true;
                Caption = 'DB1 %';
                DecimalPlaces = 2 : 2;
                Editable = false;
                ToolTip = 'DB1 % = DB1 / VK-Betrag x 100';
            }
            field(HISDB2; HISDB2)
            {
                ApplicationArea = All;
                AutoFormatType = 1;
                BlankZero = true;
                Caption = 'DB2';
                Editable = false;
                ToolTip = 'DB2 = VK-Betrag - Budget Gesamtkosten inkl. GK Stufe 1+2';
            }
            field(HISDB2Pct; HISDB2Pct)
            {
                ApplicationArea = All;
                BlankZero = true;
                Caption = 'DB2 %';
                DecimalPlaces = 2 : 2;
                Editable = false;
                ToolTip = 'DB2 % = DB2 / VK-Betrag x 100';
            }
        }
        addafter(TotalCostLCY)
        {
            field("HISBudget Calculation"; Rec."HISBudget Calculation")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field(HISBudgetOverheadLevel1LCY; Rec.HISBudgetOverheadLevel1LCY) { ApplicationArea = All; }
            field(HISBudgetOverheadLevel2LCY; Rec.HISBudgetOverheadLevel2LCY) { ApplicationArea = All; }
            field(HISBudgetAdministrationOhLCY; Rec.HISBudgetAdministrationOhLCY) { ApplicationArea = All; }
            field(HISBudgetSalesOverheadLCY; Rec.HISBudgetSalesOverheadLCY) { ApplicationArea = All; }
            field(HISBudgetRiskOverheadLCY; Rec.HISBudgetRiskOverheadLCY) { ApplicationArea = All; }
            field(HISBudgetInterestOverheadLCY; Rec.HISBudgetInterestOverheadLCY) { ApplicationArea = All; }
            field(HISBudgetTotalCostWithOhL1LCY; Rec.HISBudgetTotalCostWithOhL1LCY) { ApplicationArea = All; }
            field(HISBudgetTotalCostWithOhL2LCY; Rec.HISBudgetTotalCostWithOhL2LCY) { ApplicationArea = All; }
        }
        addafter(UsageCostLCY)
        {
            field(HISUsageOverheadLevel1LCY; Rec.HISUsageOverheadLevel1LCY) { ApplicationArea = All; }
            field(HISUsageOverheadLevel2LCY; Rec.HISUsageOverheadLevel2LCY) { ApplicationArea = All; }
            field(HISUsgAdministrationOhLCY; Rec.HISUsageAdministrationOhLCY) { ApplicationArea = All; }
            field(HISUsageSalesOverheadLCY; Rec.HISUsageSalesOverheadLCY) { ApplicationArea = All; }
            field(HISUsageRiskOverheadLCY; Rec.HISUsageRiskOverheadLCY) { ApplicationArea = All; }
            field(HISUsageInterestOverheadLCY; Rec.HISUsageInterestOverheadLCY) { ApplicationArea = All; }
            field(HISUsageTotalCostWithOhL1LCY; Rec.HISUsageTotalCostWithOhL1LCY) { ApplicationArea = All; }
            field(HISUsageTotalCostWithOhL2LCY; Rec.HISUsageTotalCostWithOhL2LCY) { ApplicationArea = All; }
        }
        addafter(EstimatedAmttoComplLCY)
        {
            field("HISCalc. Unit Cost"; Rec."HISCalc. Unit Cost") { ApplicationArea = All; }
            field("HISCalc. Quantity"; Rec."HISCalc. Quantity") { ApplicationArea = All; }
            field("HISCalc. Cost Amount"; Rec."HISCalc. Cost Amount") { ApplicationArea = All; }
        }
        addafter(InvQtypostInvLedger)
        {
            field(HISEffortTypeCode; Rec.HISEffortTypeCode)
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
            // Ticket#200188890 Start
            field(HISTransferOrderNo; Rec.HISTransferOrderNo)
            {
                ApplicationArea = All;
                DrillDown = true;

                trigger OnDrillDown()
                var
                    TransferHeader: Record "Transfer Header";
                    TransferOrderPage: Page "Transfer Order";
                begin
                    Rec.CalcFields(HISTransferOrderNo);
                    if Rec.HISTransferOrderNo = '' then
                        exit;
                    TransferHeader.Get(Rec.HISTransferOrderNo);
                    TransferOrderPage.SetRecord(TransferHeader);
                    TransferOrderPage.Run();
                end;
            }
            field(HISTransferOrderArchNo; Rec.HISTransferOrderArchNo)
            {
                ApplicationArea = All;
                DrillDown = true;

                trigger OnDrillDown()
                var
                    TransferHeaderArch: Record HISTransferOrderArchiveHeader;
                    TransferOrderArchList: Page HISTransferOrderArchiveList;
                begin
                    Rec.CalcFields(HISTransferOrderArchNo);
                    if Rec.HISTransferOrderArchNo = '' then
                        exit;
                    TransferHeaderArch.Setrange("No.", Rec.HISTransferOrderArchNo);
                    if TransferHeaderArch.Findlast() then
                        TransferOrderArchList.SetRecord(TransferHeaderArch);
                    TransferOrderArchList.Run();
                end;
            }
            // Ticket#200188890 End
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

    trigger OnAfterGetRecord()
    begin
        Rec.CalcFields(HISBudgetTotalCostWithOhL1LCY, HISBudgetTotalCostWithOhL2LCY);
        HISDB1 := Rec."Total Price (LCY)" - Rec.HISBudgetTotalCostWithOhL1LCY;
        HISDB2 := Rec."Total Price (LCY)" - Rec.HISBudgetTotalCostWithOhL2LCY;
        if Rec."Total Price (LCY)" <> 0 then begin
            HISDB1Pct := HISDB1 / Rec."Total Price (LCY)" * 100;
            HISDB2Pct := HISDB2 / Rec."Total Price (LCY)" * 100;
        end else begin
            HISDB1Pct := 0;
            HISDB2Pct := 0;
        end;
    end;

    local procedure GetNameOfCreatedBy(): Text
    var
        User: Record User;
    begin
        if User.Get(Rec.SystemCreatedBy) then
            exit(User."Full Name")
        else
            exit('n/a');
    end;

    local procedure GetNameOfModifiedBy(): Text
    var
        User: Record User;
    begin
        if User.Get(Rec.SystemModifiedBy) then
            exit(User."Full Name")
        else
            exit('n/a');
    end;

    var
        HISDB1: Decimal;
        HISDB1Pct: Decimal;
        HISDB2: Decimal;
        HISDB2Pct: Decimal;
}
