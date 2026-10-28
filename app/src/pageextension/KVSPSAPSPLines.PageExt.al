pageextension 50185 HISKVSPSAPSPLines extends "KVSPSAPSP Lines"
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
        addafter(Quantity)
        {
            field(HISOutlineAgreementPerform; Rec.HISOutlineAgreementPerformance)
            {
                ApplicationArea = All;

                trigger OnValidate()
                begin
                    CurrPage.SaveRecord();
                end;
            }
            field("HISOutline Agreement No."; Rec."HISOutline Agreement No.") { ApplicationArea = All; }
        }
        addafter(QtyJobBudget)
        {
            field(HISBudgetOverheadLevel1LCY; Rec.HISBudgetOverheadLevel1LCY) { ApplicationArea = All; }
            field(HISBudgetOverheadLevel2LCY; Rec.HISBudgetOverheadLevel2LCY) { ApplicationArea = All; }
            field(HISBudgetAdministrOhLCY; Rec.HISBudgetAdministrOhLCY) { ApplicationArea = All; }
            field(HISBudgetSalesOverheadLCY; Rec.HISBudgetSalesOverheadLCY) { ApplicationArea = All; }
            field(HISBudgetRiskOverheadLCY; Rec.HISBudgetRiskOverheadLCY) { ApplicationArea = All; }
            field(HISBudgetInterestOverheadLCY; Rec.HISBudgetInterestOverheadLCY) { ApplicationArea = All; }
            field(HISBudgetTotalCostWithOhL1LCY; Rec.HISBudgetTotalCostWithOhL1LCY) { ApplicationArea = All; }
            field(HISBudgetTotalCostWithOhL2LCY; Rec.HISBudgetTotalCostWithOhL2LCY) { ApplicationArea = All; }
        }
        addafter(TotalCostLCY)
        {
            field(HISPSPOverheadLevel1LCY; Rec.HISPSPOverheadLevel1LCY) { ApplicationArea = All; }
            field(HISPSPOverheadLevel2LCY; Rec.HISPSPOverheadLevel2LCY) { ApplicationArea = All; }
            field(HISPSPAdministrationOhLCY; Rec.HISPSPAdministrationOhLCY) { ApplicationArea = All; }
            field(HISPSPSalesOverheadLCY; Rec.HISPSPSalesOverheadLCY) { ApplicationArea = All; }
            field(HISPSPRiskOverheadLCY; Rec.HISPSPRiskOverheadLCY) { ApplicationArea = All; }
            field(HISPSPInterestOverheadLCY; Rec.HISPSPInterestOverheadLCY) { ApplicationArea = All; }
            field(HISPSPTotalCostWithOhL1LCY; Rec.HISPSPTotalCostWithOhL1LCY) { ApplicationArea = All; }
            field(HISPSPTotalCostWithOhL2LCY; Rec.HISPSPTotalCostWithOhL2LCY) { ApplicationArea = All; }
        }
        addafter(UsageTotalCostLCY)
        {
            field(HISUsageOverheadLevel1LCY; Rec.HISUsageOverheadLevel1LCY) { ApplicationArea = All; }
            field(HISUsageOverheadLevel2LCY; Rec.HISUsageOverheadLevel2LCY) { ApplicationArea = All; }
            field(HISUsgAdministrationOhLCY; Rec.HISUsageAdministrationOhLCY) { ApplicationArea = All; }
            field(HISUsageSalesOverheadLCY; Rec.HISUsageSalesOverheadLCY) { ApplicationArea = All; }
            field(HISUsgRiskOverheadLCY; Rec.HISUsgRiskOverheadLCY) { ApplicationArea = All; }
            field(HISUsageInterestOverheadLCY; Rec.HISUsageInterestOverheadLCY) { ApplicationArea = All; }
            field(HISUsageTotalCostWithOhL1LCY; Rec.HISUsageTotalCostWithOhL1LCY) { ApplicationArea = All; }
            field(HISUsageTotalCostWithOhL2LCY; Rec.HISUsageTotalCostWithOhL2LCY) { ApplicationArea = All; }
        }
        addlast(RepeaterControl)
        {
            field(HISAddendum; Rec.HISAddendum)
            {
                ApplicationArea = All;
                Visible = false;
            }
            field(HISEffortRangeCode; Rec.HISEffortRangeCode)
            {
                ApplicationArea = All;
                Visible = false;
            }
            field(HISQuantityFC; Rec.HISQuantityFC)
            {
                ApplicationArea = All;
                Visible = false;
            }
            field(HISTotalCostLCYFC; Rec.HISTotalCostLCYFC)
            {
                ApplicationArea = All;
                Visible = false;
            }
            field(HISTotalPriceLCYFC; Rec.HISTotalPriceLCYFC)
            {
                ApplicationArea = All;
                Visible = false;
            }
            field(HISFCOverheadLevel1LCY; Rec.HISFCOverheadLevel1LCY) { ApplicationArea = All; }
            field(HISFCOverheadLevel2LCY; Rec.HISFCOverheadLevel2LCY) { ApplicationArea = All; }
            field(HISFCAdministrationOhLCY; Rec.HISFCAdministrationOhLCY) { ApplicationArea = All; }
            field(HISFCSalesOverheadLCY; Rec.HISFCSalesOverheadLCY) { ApplicationArea = All; }
            field(HISFCRiskOverheadLCY; Rec.HISFCRiskOverheadLCY) { ApplicationArea = All; }
            field(HISFCInterestOverheadLCY; Rec.HISFCInterestOverheadLCY) { ApplicationArea = All; }
            field(HISFCTotalCostWithOhL1LCY; Rec.HISFCTotalCostWithOhL1LCY) { ApplicationArea = All; }
            field(HISFCTotalCostWithOhL2LCY; Rec.HISFCTotalCostWithOhL2LCY) { ApplicationArea = All; }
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

    var
        HISDB1: Decimal;
        HISDB1Pct: Decimal;
        HISDB2: Decimal;
        HISDB2Pct: Decimal;
}
