pageextension 50223 HISKVSPSAPSPLineswithBudget extends "KVSPSAPSP Lines with Budget"
{
    DataCaptionExpression = GetCaption();

    layout
    {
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
            field("HISOutline Agreement No."; Rec."HISOutline Agreement No.")
            {
                ApplicationArea = All;
            }
            field("HISSupplement Number"; Rec."HISSupplement Number")
            {
                ApplicationArea = All;
            }
        }
        addafter(WorkStatus)
        {
            field(HISHandymanOrderNo; Rec.HISHandymanOrderNo)
            {
                ApplicationArea = All;
            }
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
            field("HISPSP Overhead Level 1 (LCY)"; Rec.HISPSPOverheadLevel1LCY)
            {
                ApplicationArea = All;
            }
            field("HISPSP Overhead Level 2 (LCY)"; Rec.HISPSPOverheadLevel2LCY)
            {
                ApplicationArea = All;
            }
            field("HISPSP Administration Oh. (LCY)"; Rec.HISPSPAdministrationOhLCY)
            {
                ApplicationArea = All;
            }
            field("HISPSP Sales Overhead (LCY)"; Rec.HISPSPSalesOverheadLCY)
            {
                ApplicationArea = All;
            }
            field("HISPSP Risk Overhead (LCY)"; Rec.HISPSPRiskOverheadLCY)
            {
                ApplicationArea = All;
            }
            field("HISPSP Interest Overhead (LCY)"; Rec.HISPSPInterestOverheadLCY)
            {
                ApplicationArea = All;
            }
            field("HISPSP Total Cost with Oh. (LCY)"; Rec.HISPSPTotalCostWithOhLCY)
            {
                ApplicationArea = All;
                StyleExpr = MySumStyle;
            }
        }
        addafter(InvoicingType)
        {
            field("HISCustomer Reference"; Rec."HISCustomer Reference")
            {
                ApplicationArea = All;
            }
            field("HISPrint Order No. Addition"; Rec."HISPrint Order No. Addition")
            {
                ApplicationArea = All;
            }
        }
        addafter(UsageTotalCostLCY)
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
            field("HISUsg. Risk Overhead (LCY)"; Rec.HISUsgRiskOverheadLCY)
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
                StyleExpr = MySumStyle;
            }
        }
        addafter(TotalCostBudgetLCY)
        {
            field("HISBudget Overhead Level 1 (LCY)"; Rec.HISBudgetOverheadLevel1LCY)
            {
                ApplicationArea = All;
            }
            field("HISBudget Overhead Level 2 (LCY)"; Rec.HISBudgetOverheadLevel2LCY)
            {
                ApplicationArea = All;
            }
            field("HISBudget Administr. Oh. (LCY)"; Rec.HISBudgetAdministrOhLCY)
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
            field("HISEffort Range Code"; Rec."HISEffort Range Code")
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
            field("HISCalc. Amount"; Rec."HISCalc. Amount")
            {
                ApplicationArea = All;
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
            field(HISFCOverheadLevel1LCY; Rec.HISFCOverheadLevel1LCY)
            {
                ApplicationArea = All;
            }
            field(HISFCOverheadLevel2LCY; Rec.HISFCOverheadLevel2LCY)
            {
                ApplicationArea = All;
            }
            field(HISFCAdministrationOhLCY; Rec.HISFCAdministrationOhLCY)
            {
                ApplicationArea = All;
            }
            field(HISFCSalesOverheadLCY; Rec.HISFCSalesOverheadLCY)
            {
                ApplicationArea = All;
            }
            field(HISFCRiskOverheadLCY; Rec.HISFCRiskOverheadLCY)
            {
                ApplicationArea = All;
            }
            field(HISFCInterestOverheadLCY; Rec.HISFCInterestOverheadLCY)
            {
                ApplicationArea = All;
            }
            field("HISFCTotalCostWithOh(LCY)"; Rec.HISFCTotalCostWithOverheadLCY)
            {
                ApplicationArea = All;
                StyleExpr = MySumStyle;
            }
            field("HISExport to Handyman"; Rec."HISExport to Handyman")
            {
                ApplicationArea = All;
            }
            field(HISExported; Rec.HISExported)
            {
                ApplicationArea = All;
            }
            field("HISInstallation Site"; Rec."HISInstallation Site")
            {
                ApplicationArea = All;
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
                                HandymanMgt.ExportToHandyman(JobPSPLine, Job);
                            until JobPSPLine.Next() = 0;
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

    local procedure GetCaption(): Text
    begin
        Rec.CalcFields("HISJob Decription");
        exit(StrSubstNo('%1 - %2 - %3', Rec."Job No.", Rec."HISJob Decription", Rec."Version No."));
    end;
}
