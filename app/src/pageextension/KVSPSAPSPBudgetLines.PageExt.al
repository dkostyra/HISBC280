pageextension 50202 HISKVSPSAPSPBudgetLines extends "KVSPSAPSP Budget Lines"
{
    layout
    {
        addafter(Description2)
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
        addafter(No)
        {
            field("HISVendor Item No."; Rec."HISVendor Item No.") { ApplicationArea = All; }
        }
        addafter(ActSalesQtyBase)
        {
            field("HISQty. in Purchase Order (Base)"; Rec."Qty. in Purchase Order (Base)") { ApplicationArea = All; }
        }
        addafter(QtyunpTimeSheet)
        {
            field(HISEffortTypeCode; Rec.HISEffortTypeCode)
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
            field(HISUsageOverheadLevel1LCY; Rec.HISUsageOverheadLevel1LCY) { ApplicationArea = All; }
            field(HISUsageOverheadLevel2LCY; Rec.HISUsageOverheadLevel2LCY) { ApplicationArea = All; }
            field(HISUsgAdministrationOhLCY; Rec.HISUsageAdministrationOhLCY) { ApplicationArea = All; }
            field(HISUsageSalesOverheadLCY; Rec.HISUsageSalesOverheadLCY) { ApplicationArea = All; }
            field(HISUsageRiskOverheadLCY; Rec.HISUsageRiskOverheadLCY) { ApplicationArea = All; }
            field(HISUsageInterestOverheadLCY; Rec.HISUsageInterestOverheadLCY) { ApplicationArea = All; }
            field(HISUsageTotalCostWithOhL1LCY; Rec.HISUsageTotalCostWithOhL1LCY) { ApplicationArea = All; }
            field(HISUsageTotalCostWithOhL2LCY; Rec.HISUsageTotalCostWithOhL2LCY) { ApplicationArea = All; }
            field("HISSupplement Number"; Rec."HISSupplement Number") { ApplicationArea = All; }
            // Ticket#200188890 Start
            field(HISTransferOrderNo; Rec.HISTransferOrderNo)
            {
                ApplicationArea = All;
                DrillDown = true;
                Visible = false;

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
                Visible = false;

                trigger OnDrillDown()
                var
                    TransferHeaderArch: Record HISTransferOrderArchiveHeader;
                    TransferOrderArchPage: Page HISTransferOrderArchiveCard;
                begin
                    Rec.CalcFields(HISTransferOrderArchNo);
                    if Rec.HISTransferOrderArchNo = '' then
                        exit;
                    TransferHeaderArch.Get(Rec.HISTransferOrderArchNo);
                    TransferHeaderArch.Setfilter("No.", Rec.HISTransferOrderArchNo);
                    TransferOrderArchPage.SetRecord(TransferHeaderArch);
                    TransferOrderArchPage.Run();
                end;
            }
            // Ticket#200188890 End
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
            HISDB1 := 0;
            HISDB2 := 0;
        end;
    end;

    var
        HISDB1: Decimal;
        HISDB1Pct: Decimal;
        HISDB2: Decimal;
        HISDB2Pct: Decimal;
}
