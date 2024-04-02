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
            field("HISPSP Overhead Level 1 (LCY)"; Rec."HISPSP Overhead Level 1 (LCY)")
            {
                ApplicationArea = All;

            }
            field("HISPSP Overhead Level 2 (LCY)"; Rec."HISPSP Overhead Level 2 (LCY)")
            {
                ApplicationArea = All;

            }
            field("HISPSP Administration Oh. (LCY)"; Rec."HISPSPAdministration Oh. (LCY)")
            {
                ApplicationArea = All;

            }
            field("HISPSP Sales Overhead (LCY)"; Rec."HISPSP Sales Overhead (LCY)")
            {
                ApplicationArea = All;

            }
            field("HISPSP Risk Overhead (LCY)"; Rec."HISPSP Risk Overhead (LCY)")
            {
                ApplicationArea = All;

            }
            field("HISPSP Interest Overhead (LCY)"; Rec."HISPSP Interest Overhead (LCY)")
            {
                ApplicationArea = All;

            }
            field("HISPSP Total Cost with Oh. (LCY)"; Rec."HISPSPTotalCost with Oh (LCY)")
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
            field("HISUsg. Overhead Level 1 (LCY)"; Rec."HISUsg. Overhead Level 1 (LCY)")
            {
                ApplicationArea = All;

            }
            field("HISUsg. Overhead Level 2 (LCY)"; Rec."HISUsg. Overhead Level 2 (LCY)")
            {
                ApplicationArea = All;

            }
            field("HISUsgAdministrationOh(LCY)"; Rec."HISUsgAdministration Oh (LCY)")
            {
                ApplicationArea = All;

            }
            field("HISUsg. Sales Overhead (LCY)"; Rec."HISUsg. Sales Overhead (LCY)")
            {
                ApplicationArea = All;

            }
            field("HISUsg. Risk Overhead (LCY)"; Rec."HISUsg. Risk Overhead (LCY)")
            {
                ApplicationArea = All;

            }
            field("HISUsgInterestOverhead(LCY)"; Rec."HISUsgInterest Overhead (LCY)")
            {
                ApplicationArea = All;

            }
            field("HISUsgTotalCostwithOh(LCY)"; Rec."HISUsgTotal Cost with Oh (LCY)")
            {
                ApplicationArea = All;

                StyleExpr = MySumStyle;
            }
        }
        addafter(TotalCostBudgetLCY)
        {
            field("HISBudget Overhead Level 1 (LCY)"; Rec."HISBudgetOverheadLevel 1 (LCY)")
            {
                ApplicationArea = All;

            }
            field("HISBudget Overhead Level 2 (LCY)"; Rec."HISBudgetOverheadLevel 2 (LCY)")
            {
                ApplicationArea = All;

            }
            field("HISBudget Administr. Oh. (LCY)"; Rec."HISBudget Administr. Oh. (LCY)")
            {
                ApplicationArea = All;

            }
            field("HISBudget Sales Overhead (LCY)"; Rec."HISBudget Sales Overhead (LCY)")
            {
                ApplicationArea = All;

            }
            field("HISBudget Risk Overhead (LCY)"; Rec."HISBudget Risk Overhead (LCY)")
            {
                ApplicationArea = All;

            }
            field("HISBudget Interest Overhead (LCY)"; Rec."HISBudgetInterestOverhead(LCY)")
            {
                ApplicationArea = All;

            }
            field("HISBudget Total Cost w. Oh. (LCY)"; Rec."HISBudgetTotalCost w Oh (LCY)")
            {
                ApplicationArea = All;

                StyleExpr = MySumStyle;
            }
        }
        addafter(CommitmentLCY)
        {
            field(HISCommitmentwOHLvl1LCY; Rec."HISCommitment w OH Lvl 1 (LCY)")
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
            field("HISQuantity FC"; Rec."HISQuantity FC")
            {
                ApplicationArea = All;

                StyleExpr = MySumStyle;
                Visible = false;
            }
            field("HISCalc. Amount"; Rec."HISCalc. Amount")
            {
                ApplicationArea = All;

            }
            field("HISTotal Cost (LCY) FC"; Rec."HISTotal Cost (LCY) FC")
            {
                ApplicationArea = All;

                StyleExpr = MySumStyle;
                Visible = false;
            }
            field("HISTotal Price (LCY) FC"; Rec."HISTotal Price (LCY) FC")
            {
                ApplicationArea = All;

                Visible = false;
            }
            field("HISFC Overhead Level 1 (LCY)"; Rec."HISFC Overhead Level 1 (LCY)")
            {
                ApplicationArea = All;

            }
            field("HISFC Overhead Level 2 (LCY)"; Rec."HISFC Overhead Level 2 (LCY)")
            {
                ApplicationArea = All;

            }
            field("HISFC Administration Oh. (LCY)"; Rec."HISFC Administration Oh. (LCY)")
            {
                ApplicationArea = All;

            }
            field("HISFC Sales Overhead (LCY)"; Rec."HISFC Sales Overhead (LCY)")
            {
                ApplicationArea = All;

            }
            field("HISFC Risk Overhead (LCY)"; Rec."HISFC Risk Overhead (LCY)")
            {
                ApplicationArea = All;

            }
            field("HISFC Interest Overhead (LCY)"; Rec."HISFC Interest Overhead (LCY)")
            {
                ApplicationArea = All;

            }
            field("HISFCTotalCostwithOh(LCY)"; Rec."HISFCTotal Cost with Oh. (LCY)")
            {
                ApplicationArea = All;

                StyleExpr = MySumStyle;
            }
        }
    }
    actions
    {
        addafter(BudgetResources)
        {
            action(HISForecastEntries)
            {
                Caption = 'Job Forecast Entries';
                ApplicationArea = All;
                image = Entries;
#pragma warning disable AL0432 // TODO  Replace by Rolling Planning
                RunObject = page "HISJob Forecast Entries";
#pragma warning restore AL0432
                RunPageView = sorting("Job No.");
                RunPageLink = "Job No." = field("No.");
            }
        }
        addlast(Processing)
        {
            group(HISHoermann)
            {
                Caption = 'Hörmann', Locked = true;
                action("HISEPlan BOM Import")
                {
                    ApplicationArea = All;
                    Caption = 'EPlan Stückliste Import';
                    Image = BOMRegisters;
                    RunObject = page "HISEPlan BOM Import";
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
                    Promoted = true;
                    PromotedCategory = "Report";
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        Job: REcord Job;
                        JobReportingSubscribers: codeunit "HISJob Reporting Subscribers";
                    begin
                        Rec.TestField("Job No.");
                        Job.Get(Rec."Job No.");
                        JobReportingSubscribers.PrintJobReporting(Job);
                    end;
                }
                action(HISJobCosts)
                {
                    ApplicationArea = All;
                    Caption = 'Job Costs';
                    Image = "Report";
                    Promoted = true;
                    PromotedCategory = "Report";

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
    }

    local procedure GetCaption(): Text
    begin
        Rec.CalcFields("HISJob Decription");
        exit(StrSubstNo('%1 - %2 - %3', Rec."Job No.", Rec."HISJob Decription", Rec."Version No."));
    end;
}

