// ---------------------------------------------------------------
// HÖRMANN INFORMATIONSSYSTEME GmbH
// ---------------------------------------------------------------
// Date        Dev     Ticket      Description
// ---------------------------------------------------------------
// 2026-02-26  AnMa    200180866   field "HISApproved on" insert

pageextension 50223 HISKVSPSAPSPLineswithBudget extends "KVSPSAPSP Lines with Budget"
{
    DataCaptionExpression = GetCaption();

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
                StyleExpr = MySumStyle;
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
                StyleExpr = MySumStyle;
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
        addbefore(Status)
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
            field("HISSupplement Number"; Rec."HISSupplement Number") { ApplicationArea = All; }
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
        }
        addafter(Budgetcalculation)
        {
            field(HISDifferBudgetCalculation; Rec."HISDiffer. Budget Calculation")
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
        addafter(InvoicingType)
        {
            field("HISCustomer Reference"; Rec."HISCustomer Reference") { ApplicationArea = All; }
            field("HISPrint Order No. Addition"; Rec."HISPrint Order No. Addition") { ApplicationArea = All; }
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
            field(HISCommitmentwOHLvl1LCY; Rec.HISCommitmentWithOHLvl1LCY)
            {
                ApplicationArea = All;
                StyleExpr = MySumStyle;
                Visible = false;
            }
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
                StyleExpr = MySumStyle;
                Visible = false;
            }
            field("HISCalc. Amount"; Rec."HISCalc. Amount") { ApplicationArea = All; }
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
            field("HISExport to Handyman"; Rec."HISExport to Handyman") { ApplicationArea = All; }
            field(HISExported; Rec.HISExported)
            {
                ApplicationArea = All;
                Editable = false;
            }
            field(HISOrderCategoryCode; Rec.HISOrderCategoryCode) { ApplicationArea = All; }
            field("HISInstallation Site"; Rec."HISInstallation Site")
            {
                ApplicationArea = All;
                trigger OnDrillDown()
                begin
                    Rec.DrillDownShipToAddress();
                end;

                trigger OnValidate()
                begin
                    if rec.Type = Rec.Type::"Begin-Total" then
                        CurrPage.Update(false);
                end;
            }
        }
    }
    actions
    {
        addlast(Processing)
        {
            group(HISHoermann)
            {
                Caption = 'Hörmann', Locked = true;
                action(HISEPlanBOMImport)
                {
                    ApplicationArea = All;
                    Caption = 'EPlan Stückliste Import';
                    Image = BOMRegisters;
                    RunObject = page "HISEPlan BOM Import";
                }
                action(HISExportToHandyman)
                {
                    ApplicationArea = All;
                    Caption = 'Export To Handyman';
                    Image = Export;

                    trigger OnAction()
                    var
                        Job: Record Job;
                        JobPSPLine: Record KVSPSAJobPSPLine;
                        HandymanMgt: Codeunit "HISExport Job To Handyman";
                        OrderNoText: Text;
                        TooLongOrderNo: Text;
                        TooLong: Boolean;
                        PSPExportedLbl: Label 'PSP Lines exported to Handyman';
                        PSPNotExportedLabel: Label 'None or not all PSP Lines could be exported, because the Order No %1 is longer than 20.';
                    begin
                        if not Job.Get(Rec."Job No.") then
                            exit;
                        JobPSPLine.SetRange("Job No.", Job."No.");
                        JobPSPLine.SetRange(Active, true);
                        JobPSPLine.SetRange("HISExport to Handyman", true);
                        JobPSPLine.SetRange(HISExported, false);
                        JobPSPLine.SetFilter("HISInstallation Site", '<>%1', '');
                        if JobPSPLine.FindSet() then
                            repeat
                                OrderNoText := JobPSPLine."Job No." + '-' + JobPSPLine."HISInstallation Site";
                                if StrLen(OrderNoText) <= 20 then
                                    HandymanMgt.CheckAndExportToHandyman(JobPSPLine, Job)
                                else begin
                                    TooLongOrderNo := OrderNoText;
                                    TooLong := true;
                                end;
                            until JobPSPLine.Next() = 0;
                        if GuiAllowed then
                            if TooLong then
                                Message(PSPNotExportedLabel, TooLongOrderNo)
                            else
                                Message(PSPExportedLbl);
                    end;
                }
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
                action(HISCreatePSPLinesFromSteps)
                {
                    ApplicationArea = all;
                    Caption = 'Insert PSP Template for Steps', Comment = 'PSP Vorlage für Teilaktivitäten einfügen';
                    Image = Import;
                    trigger OnAction()
                    var
                        Job: Record Job;
                    begin
                        if Job.Get(Rec."Job No.") then begin
                            Job.SetRecFilter();
                            Report.RunModal(Report::HISCopyPSPTemplatePerStep, true, false, Job);
                        end;
                    end;
                }
            }
        }
        addlast(Reporting)
        {
            group(HISHoermannReports)
            {
                Caption = 'Hörmann', Locked = true;

                action(HISJobReporting)
                {
                    ApplicationArea = All;
                    Caption = 'Job Reporting';
                    Image = "Report";

                    trigger OnAction()
                    var
                        Job: Record Job;
                        JobReportingMgt: Codeunit HISJobReportingMgt;
                    begin
                        Rec.TestField("Job No.");
                        Job.Get(Rec."Job No.");
                        JobReportingMgt.PrintJobReporting(Job);
                    end;
                }
                action(HISJobCosts)
                {
                    ApplicationArea = All;
                    Caption = 'Job Costs';
                    Image = "Report";

                    trigger OnAction()
                    var
                        PSAJobPSPHeader: Record KVSPSAJobPSPHeader;
                        HBPPSAJobPSPCosts: Report "HISHBP PSA Job PSP Costs";
                        HISNoPSPFoundMsg: Label 'No PSP Header exists for Job %1.';
                    begin
                        PSAJobPSPHeader.SetRange("Job No.", Rec."Job No.");
                        if PSAJobPSPHeader.FindLast() then begin
                            PSAJobPSPHeader.SetRecFilter();
                            PSAJobPSPHeader.SetFilter("Date Filter", 'Q');
                            HBPPSAJobPSPCosts.SetTableView(PSAJobPSPHeader);
                            HBPPSAJobPSPCosts.RunModal();
                        end else
                            Message(HISNoPSPFoundMsg, Rec."No.");
                    end;
                }
            }
        }
        addfirst(Category_Report)
        {
            actionref(HISJobReporting_Promoted; HISJobReporting) { }
        }
        addlast(Category_Report)
        {
            actionref(HISJobCosts_Promoted; HISJobCosts) { }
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

    local procedure GetCaption(): Text
    begin
        Rec.CalcFields("HISJob Decription");
        exit(StrSubstNo('%1 - %2 - %3', Rec."Job No.", Rec."HISJob Decription", Rec."Version No."));
    end;

    var
        HISDB1: Decimal;
        HISDB1Pct: Decimal;
        HISDB2: Decimal;
        HISDB2Pct: Decimal;
}
