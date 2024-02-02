#pragma implicitwith disable
pageextension 50223 HISpageextension50223 extends "KVSPSAPSP Lines with Budget"
{
    // #1..88
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-26  stw     39           Add "Outline Agreement No.", Outline Agreement Performance
    //                         51           New Fields Addendum, Effort Range Code
    //                                      Add Print Job Reporting
    //                         50           Show New Forecasts Fields Quantity FC, Total Cost (LCY) FC, Total Price (LCY) FC
    //                         54           Add New Fields for Additions, New Action for Forecast Entries
    //                         76           Subtotals for Forecast- and Total OVerhead-Values - Bold
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS126  2020-09-18  DAKO    HIS126       New Page Actions "Payment Plan", "Pre Payment Plan"
    // 002 HIS127  2020-10-21  DAKO    HIS127       New Field "HISCustomer Reference"
    // 003 HIS148  2020-11-12  DAKO    200040539    New Function "GetCaption" for DataCaptionExpr Property
    // 004 HIS310  2021-08-02  DAKO    200053731    New Field "Print Order No. Addition"
    // 005 HIS301  2021-09-01  DAKO    200053730    New Field "Differ. Budget Calculation"
    // 006 HIS447  2022-06-21  DAKO    200073652    New PageAction "Job Costs" for Report 50075
    // 007 HIS     2023-09-06  DAKO                 New Field "Supplement Number"
    Description = 'HIS: Data CaptionExpression Added';

    //Unsupported feature: Property Insertion (DataCaptionExpr) on ""PSP Lines with Budget"(Page 5026056)".

    layout
    {

        addafter(Useasbundle)
        {
            field("HISOutline Agreement Performance"; Rec.HISOutlineAgreementPerformance)
            {
                Description = 'KVS New';

                trigger OnValidate()
                begin
                    // START KVS001.stw
                    CurrPage.SaveRecord;
                    // STOP KVS001.stw
                end;
            }
            field("HISOutline Agreement No."; Rec."HISOutline Agreement No.")
            {
                Description = 'KVS New';
            }
            field("HISSupplement Number"; Rec."HISSupplement Number")
            {
            }
        }
        addafter(Budgetcalculation)
        {
            field("HISDiffer. Budget Calculation"; Rec."HISDiffer. Budget Calculation")
            {
                Description = 'HIS New';
                Visible = false;
            }
        }
        addafter(TotalCostLCY)
        {
            field("HISPSP Overhead Level 1 (LCY)"; Rec."HISPSP Overhead Level 1 (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISPSP Overhead Level 2 (LCY)"; Rec."HISPSP Overhead Level 2 (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISPSP Administration Oh. (LCY)"; Rec."HISPSPAdministration Oh. (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISPSP Sales Overhead (LCY)"; Rec."HISPSP Sales Overhead (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISPSP Risk Overhead (LCY)"; Rec."HISPSP Risk Overhead (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISPSP Interest Overhead (LCY)"; Rec."HISPSP Interest Overhead (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISPSP Total Cost with Oh. (LCY)"; Rec."HISPSPTotalCost with Oh (LCY)")
            {
                Description = 'KVS New';
                StyleExpr = MySumStyle;
            }
        }
        addafter(InvoicingType)
        {
            field("HISCustomer Reference"; Rec."HISCustomer Reference")
            {
                Description = 'HIS New';
            }

            field("HISPrint Order No. Addition"; Rec."HISPrint Order No. Addition")
            {
                Description = 'HIS New';
            }
        }
        addafter(UsageTotalCostLCY)
        {
            field("HISUsg. Overhead Level 1 (LCY)"; Rec."HISUsg. Overhead Level 1 (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISUsg. Overhead Level 2 (LCY)"; Rec."HISUsg. Overhead Level 2 (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISUsg. Administration Oh. (LCY)"; Rec."HISUsgAdministration Oh (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISUsg. Sales Overhead (LCY)"; Rec."HISUsg. Sales Overhead (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISUsg. Risk Overhead (LCY)"; Rec."HISUsg. Risk Overhead (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISUsg. Interest Overhead (LCY)"; Rec."HISUsgInterest Overhead (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISUsg. Total Cost with Oh. (LCY)"; Rec."HISUsgTotal Cost with Oh (LCY)")
            {
                Description = 'KVS New';
                StyleExpr = MySumStyle;
            }
        }
        addafter(TotalCostBudgetLCY)
        {
            field("HISBudget Overhead Level 1 (LCY)"; Rec."HISBudgetOverheadLevel 1 (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISBudget Overhead Level 2 (LCY)"; Rec."HISBudgetOverheadLevel 2 (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISBudget Administr. Oh. (LCY)"; Rec."HISBudget Administr. Oh. (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISBudget Sales Overhead (LCY)"; Rec."HISBudget Sales Overhead (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISBudget Risk Overhead (LCY)"; Rec."HISBudget Risk Overhead (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISBudget Interest Overhead (LCY)"; Rec."HISBudgetInterestOverhead(LCY)")
            {
                Description = 'KVS New';
            }
            field("HISBudget Total Cost w. Oh. (LCY)"; Rec."HISBudgetTotalCost w Oh (LCY)")
            {
                Description = 'KVS New';
                StyleExpr = MySumStyle;
            }
        }
        addafter(CommitmentLCY)
        {
            field("HISCommitment w. OH Lvl 1 (LCY)"; Rec."HISCommitment w OH Lvl 1 (LCY)")
            {
                Description = 'KVS New';
                StyleExpr = MySumStyle;
                Visible = false;
            }
        }
        addafter(AutomaticProgessCalculation)
        {
            field(HISAddendum; Rec.HISAddendum)
            {
                Description = 'KVS New';
                Visible = false;
            }
            field("HISEffort Range Code"; Rec."HISEffort Range Code")
            {
                Description = 'KVS New';
                Visible = false;
            }
            field("HISQuantity FC"; Rec."HISQuantity FC")
            {
                Description = 'KVS New';
                StyleExpr = MySumStyle;
                Visible = false;
            }
            field("HISCalc. Amount"; Rec."HISCalc. Amount")
            {
                Description = 'KVS New';
            }
            field("HISTotal Cost (LCY) FC"; Rec."HISTotal Cost (LCY) FC")
            {
                Description = 'KVS New';
                StyleExpr = MySumStyle;
                Visible = false;
            }
            field("HISTotal Price (LCY) FC"; Rec."HISTotal Price (LCY) FC")
            {
                Description = 'KVS New';
                Visible = false;
            }
            field("HISFC Overhead Level 1 (LCY)"; Rec."HISFC Overhead Level 1 (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISFC Overhead Level 2 (LCY)"; Rec."HISFC Overhead Level 2 (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISFC Administration Oh. (LCY)"; Rec."HISFC Administration Oh. (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISFC Sales Overhead (LCY)"; Rec."HISFC Sales Overhead (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISFC Risk Overhead (LCY)"; Rec."HISFC Risk Overhead (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISFC Interest Overhead (LCY)"; Rec."HISFC Interest Overhead (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISFC Total Cost with Oh. (LCY)"; Rec."HISFCTotal Cost with Oh. (LCY)")
            {
                Description = 'KVS New';
                StyleExpr = MySumStyle;
            }
        }
    }
    actions
    {
        addafter(BudgetResources)
        {
            action(HISKVS_ForecastEntries)
            {
                Caption = 'Job Forecast Entries';
                Description = 'KVS New';
                Image = Entries;
                RunObject = Page "HISJob Forecast Entries";
                RunPageLink = "Job No." = FIELD("Job No.");
                RunPageView = SORTING("Job No.");
            }

            action("HISEPlan BOM Import")
            {
                Caption = 'EPlan Stückliste Import';
                Image = BOMRegisters;
                RunObject = Page "HISEPlan BOM Import";
            }
        }
        addafter("Print")
        {
            group("Hörmann")
            {
                Caption = 'Hörmann';
                Description = 'KVS New';
                action(HISJobReporting)
                {
                    Caption = 'Job Reporting';
                    Description = 'KVS New';
                    Image = "Report";
                    Promoted = true;
                    PromotedCategory = "Report";
                    PromotedIsBig = true;
                }
                action(HISJobCosts)
                {
                    Caption = 'Job Costs';
                    Image = "Report";
                    Promoted = true;
                    PromotedCategory = "Report";

                    trigger OnAction()
                    var
                        PSAJobPSPHeader: Record KVSPSAJobPSPHeader;
                        HBPPSAJobPSPCosts: Report "HISHBP PSA Job PSP Costs";
                    begin
                        PSAJobPSPHeader.SetRange("Job No.", Rec."Job No.");
                        if PSAJobPSPHeader.FindLast then begin
                            PSAJobPSPHeader.SetRecFilter;
                            PSAJobPSPHeader.SetFilter("Date Filter", 'Q');
                            HBPPSAJobPSPCosts.SetTableView(PSAJobPSPHeader);
                            HBPPSAJobPSPCosts.RunModal;
                        end else
                            Message(HISNoPSPFoundMsg, Rec."No.");
                    end;
                }
            }
        }
    }

    var
        HISNoPSPFoundMsg: Label 'No PSP Header exists for Job %1.';

    local procedure _HISF_()
    begin
    end;

    local procedure GetCaption(): Text
    begin
        // HIS148.DAKO++
        Rec.CalcFields("HISJob Decription");
        exit(StrSubstNo('%1 - %2 - %3', Rec."Job No.", Rec."HISJob Decription", Rec."Version No."));
        // HIS148.DAKO--
    end;
}

#pragma implicitwith restore

