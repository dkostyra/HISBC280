// ---------------------------------------------------------------
// HÖRMANN INFORMATIONSSYSTEME GmbH
// ---------------------------------------------------------------
// Date        Dev     Ticket      Description
// ---------------------------------------------------------------
// 2026-07-31  AnMa    200189875   Neues Feld "Requested Receipt Date"

pageextension 50263 HISKVSPSAJobBudgetList extends KVSPSAJobBudgetList
{
    layout
    {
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
        addafter(VariantCode)
        {
            field("HISVendor Item No."; Rec."HISVendor Item No.") { ApplicationArea = All; }
        }
        addafter(Description)
        {
            field("HISDescription 2"; Rec."Description 2") { ApplicationArea = All; }
        }
        addafter(EstimatedQtytoComplete)
        {
            field("HISQty. in Requ.-Lines (Base)"; Rec."Qty. in Requ.-Lines (Base)") { ApplicationArea = All; }
            field("HISQty. on Purch. Order"; Rec."Qty. on Purch. Order") { ApplicationArea = All; }
            field("HISQty. Delivered in Purchase (B)"; Rec."Qty. Delivered in Purchase (B)") { ApplicationArea = All; }
            field("HISPromised Delivery Date"; Rec."HISPromised Delivery Date")
            {
                ApplicationArea = All;
                Editable = false;
            }
            field("HISShip-to Job Address"; Rec."HISShip-to Job Address") { ApplicationArea = All; }
            field("HISShip-to Vendor No."; Rec."HISShip-to Vendor No.") { ApplicationArea = All; }
            field("HISShip-to Vendor Address"; Rec."HISShip-to Vendor Address") { ApplicationArea = All; }
            field("HISShip-to Customer No."; Rec."HISShip-to Customer No.") { ApplicationArea = All; }
            field("HISShip-to Customer Address"; Rec."HISShip-to Customer Address") { ApplicationArea = All; }
            field("HISExpected Rcpt. Date"; Rec."HISExpected Rcpt. Date") { ApplicationArea = All; }
            field("HISRequested Receipt Date"; Rec."HISRequested Receipt Date") { ApplicationArea = All; }
            field("HISDate Shipped"; Rec."HISDate Shipped")
            {
                ApplicationArea = All;
                Editable = false;
            }
            field("HISCustomer Reference"; Rec."HISCustomer Reference") { ApplicationArea = All; }
            field("HISPurchase By Vendor"; Rec."Purchase By Vendor") { ApplicationArea = All; }
            field("HISPurchase By Vendor Name"; Rec."HISPurchase By Vendor Name") { ApplicationArea = All; }
        }
        addafter(TotalCostLCY)
        {
            field(HISBudgetOverheadLevel1LCY; Rec.HISBudgetOverheadLevel1LCY) { ApplicationArea = All; }
            field(HISBudgetOverheadLevel2LCY; Rec.HISBudgetOverheadLevel2LCY) { ApplicationArea = All; }
            field(HISBudgetAdministrationOhLCY; Rec.HISBudgetAdministrationOhLCY) { ApplicationArea = All; }
            field(HISBudgetSalesOverheadLCY; Rec.HISBudgetSalesOverheadLCY) { ApplicationArea = All; }
            field(HISBudgetRiskOverheadLCY; Rec.HISBudgetRiskOverheadLCY) { ApplicationArea = All; }
            field(HISBudgetInterestOverheadLCY; Rec.HISBudgetInterestOverheadLCY) { ApplicationArea = All; }
            field(HISBudgetTotalCostWithOhL1LCY; Rec.HISBudgetTotalCostWithOhL1LCY) { ApplicationArea = All; }
            field(HISBudgetTotalCostWithOhL2LCY; Rec.HISBudgetTotalCostWithOhL2LCY) { ApplicationArea = All; }
            field(HISUsageOverheadLevel1LCY; Rec.HISUsageOverheadLevel1LCY) { ApplicationArea = All; }
            field(HISUsageOverheadLevel2LCY; Rec.HISUsageOverheadLevel2LCY) { ApplicationArea = All; }
            field(HISUsgAdministrationOhLCY; Rec.HISUsageAdministrationOhLCY) { ApplicationArea = All; }
            field(HISUsageSalesOverheadLCY; Rec.HISUsageSalesOverheadLCY) { ApplicationArea = All; }
            field(HISUsageRiskOverheadLCY; Rec.HISUsageRiskOverheadLCY) { ApplicationArea = All; }
            field(HISUsageInterestOverheadLCY; Rec.HISUsageInterestOverheadLCY) { ApplicationArea = All; }
            field(HISUsageTotalCostWithOhL1LCY; Rec.HISUsageTotalCostWithOhL1LCY) { ApplicationArea = All; }
            field(HISUsageTotalCostWithOhL2LCY; Rec.HISUsageTotalCostWithOhL2LCY) { ApplicationArea = All; }
        }
        addafter(InResourcePlaning)
        {
            field(HISEffortTypeCode; Rec.HISEffortTypeCode)
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("HISSupplement Number"; Rec."HISSupplement Number") { ApplicationArea = All; }
        }
    }
    trigger OnAfterGetRecord()
    begin
        Rec.CalcFields(HISBudgetTotalCostWithOhL1LCY, HISBudgetTotalCostWithOhL2LCY, "Total Price (LCY)");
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

    var
        HISDB1: Decimal;
        HISDB1Pct: Decimal;
        HISDB2: Decimal;
        HISDB2Pct: Decimal;
}
