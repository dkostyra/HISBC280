// ---------------------------------------------------------------
// HÖRMANN INFORMATIONSSYSTEME GmbH
// ---------------------------------------------------------------
// Date        Dev     Ticket      Description
// ---------------------------------------------------------------
// 2026-02-26  AnMa    200180866   field "HISApproved on" insert

pageextension 50187 HISKVSPSAJobPSPLineListPart extends KVSPSAJobPSPLineListPart
{
    layout
    {
        addafter(No)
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
        addafter(WorkStatus)
        {
            // Start HIS Ticket#200180866 
            field("HISApproved on"; Rec."HISApproved on")
            {
                ApplicationArea = All;
                trigger OnValidate()
                begin
                    CurrPage.Update(false);
                end;
            }
            // Stop HIS Ticket#200180866 
            field(HISHandymanOrderNo; Rec.HISHandymanOrderNo) { ApplicationArea = All; }
            field(HISOrderCategoryCode; Rec.HISOrderCategoryCode) { ApplicationArea = All; }
        }
        addafter(Description)
        {
            field(HISDescription2; Rec."Description 2")
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
        addafter(TotalCostLCY)
        {
            field(HISPSPOverheadLevel1LCY; Rec.HISPSPOverheadLevel1LCY) { ApplicationArea = All; }
            field(HISPSPOverheadLevel2LCY; Rec.HISPSPOverheadLevel2LCY) { ApplicationArea = All; }
            field(HISPSPAdministrationOhLCY; Rec.HISPSPAdministrationOhLCY) { ApplicationArea = All; }
            field(HISPSPSalesOverheadLCY; Rec.HISPSPSalesOverheadLCY) { ApplicationArea = All; }
            field(HISPSPRiskOverheadLCY; Rec.HISPSPRiskOverheadLCY) { ApplicationArea = All; }
            field(HISPSPInterestOverheadLCY; Rec.HISPSPInterestOverheadLCY) { ApplicationArea = All; }
            field(HISPSPTotalCostWithOhL1LCY; Rec.HISPSPTotalCostWithOhL1LCY)
            {
                ApplicationArea = All;
                StyleExpr = MySumStyle;
            }
            field(HISPSPTotalCostWithOhL2LCY; Rec.HISPSPTotalCostWithOhL2LCY)
            {
                ApplicationArea = All;
                StyleExpr = MySumStyle;
            }
        }
        addafter(TotalCostBudgetLCY)
        {
            field(HISBudgetOverheadLevel1LCY; Rec.HISBudgetOverheadLevel1LCY) { ApplicationArea = All; }
            field(HISBudgetOverheadLevel2LCY; Rec.HISBudgetOverheadLevel2LCY) { ApplicationArea = All; }
            field(HISBudgetAdministrOhLCY; Rec.HISBudgetAdministrOhLCY) { ApplicationArea = All; }
            field(HISBudgetSalesOverheadLCY; Rec.HISBudgetSalesOverheadLCY) { ApplicationArea = All; }
            field(HISBudgetRiskOverheadLCY; Rec.HISBudgetRiskOverheadLCY) { ApplicationArea = All; }
            field(HISBudgetInterestOverheadLCY; Rec.HISBudgetInterestOverheadLCY) { ApplicationArea = All; }
            field(HISBudgetTotalCostWithOhL1LCY; Rec.HISBudgetTotalCostWithOhL1LCY)
            {
                ApplicationArea = All;
                StyleExpr = MySumStyle;
            }
            field(HISBudgetTotalCostWithOhL2LCY; Rec.HISBudgetTotalCostWithOhL2LCY)
            {
                ApplicationArea = All;
                StyleExpr = MySumStyle;
            }
        }
        addafter(CommitmentLCY)
        {
            field("HISCommitment w. OH Lvl 1 (LCY)"; Rec.HISCommitmentWithOHLvl1LCY)
            {
                ApplicationArea = All;
                StyleExpr = MySumStyle;
                Visible = false;

                trigger OnDrillDown()
                begin
                    Rec.DrillDownCommitment();
                end;
            }
        }
        addafter(UsageTotalCostLCY)
        {
            field(HISUsageOverheadLevel1LCY; Rec.HISUsageOverheadLevel1LCY) { ApplicationArea = All; }
            field(HISUsageOverheadLevel2LCY; Rec.HISUsageOverheadLevel2LCY) { ApplicationArea = All; }
            field(HISUsgAdministrationOhLCY; Rec.HISUsageAdministrationOhLCY) { ApplicationArea = All; }
            field(HISUsageSalesOverheadLCY; Rec.HISUsageSalesOverheadLCY) { ApplicationArea = All; }
            field(HISUsgRiskOverheadLCY; Rec.HISUsgRiskOverheadLCY) { ApplicationArea = All; }
            field(HISUsageInterestOverheadLCY; Rec.HISUsageInterestOverheadLCY) { ApplicationArea = All; }
            field(HISUsageTotalCostWithOhL1LCY; Rec.HISUsageTotalCostWithOhL1LCY)
            {
                ApplicationArea = All;
                StyleExpr = MySumStyle;
            }
            field(HISUsageTotalCostWithOhL2LCY; Rec.HISUsageTotalCostWithOhL2LCY)
            {
                ApplicationArea = All;
                StyleExpr = MySumStyle;
            }
        }
        addbefore(LineNo)
        {
            field("HISPrint Order No. Addition"; Rec."HISPrint Order No. Addition") { ApplicationArea = All; }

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
                StyleExpr = MySumStyle;
                Visible = false;
            }
            field(HISTotalCostLCYFC; Rec.HISTotalCostLCYFC)
            {
                ApplicationArea = All;
                StyleExpr = MySumStyle;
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
            field(HISFCTotalCostWithOhL1LCY; Rec.HISFCTotalCostWithOhL1LCY)
            {
                ApplicationArea = All;
                StyleExpr = MySumStyle;
            }
            field(HISFCTotalCostWithOhL2LCY; Rec.HISFCTotalCostWithOhL2LCY)
            {
                ApplicationArea = All;
                StyleExpr = MySumStyle;
            }
        }
    }
    actions
    {
        addlast(Processing)
        {
            action(HISResetHandymanStatusExported)
            {
                ApplicationArea = All;
                Caption = 'Reset Handyman Export Status';
                Image = ResetStatus;

                trigger OnAction()
                begin
                    Rec.ResetHandymanExportStatus();
                end;
            }
        }
    }
}
