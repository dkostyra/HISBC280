pageextension 50223 HISpageextension50223 extends "PSP Lines with Budget"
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
    // 002 HIS127  2020-10-21  DAKO    HIS127       New Field "Customer Reference"
    // 003 HIS148  2020-11-12  DAKO    200040539    New Function "GetCaption" for DataCaptionExpr Property
    // 004 HIS310  2021-08-02  DAKO    200053731    New Field "Print Order No. Addition"
    // 005 HIS301  2021-09-01  DAKO    200053730    New Field "Differ. Budget Calculation"
    // 006 HIS447  2022-06-21  DAKO    200073652    New PageAction "Job Costs" for Report 50075
    // 007 HIS     2023-09-06  DAKO                 New Field "Supplement Number"
    Description = 'HIS: Data CaptionExpression Added';

    //Unsupported feature: Property Insertion (DataCaptionExpr) on ""PSP Lines with Budget"(Page 5026056)".

    layout
    {
        modify("Total Price IC Obligo (LCY)")
        {
            Description = 'KVS New';
        }
        addafter("Use as bundle")
        {
            field("HISOutline Agreement Performance"; "Outline Agreement Performance")
            {
                Description = 'KVS New';

                trigger OnValidate()
                begin
                    // START KVS001.stw
                    CurrPage.SaveRecord;
                    // STOP KVS001.stw
                end;
            }
            field("HISOutline Agreement No."; "Outline Agreement No.")
            {
                Description = 'KVS New';
            }
            field("HISSupplement Number"; "Supplement Number")
            {
            }
        }
        addafter("Budget calculation")
        {
            field("HISDiffer. Budget Calculation"; "Differ. Budget Calculation")
            {
                Description = 'HIS New';
                Visible = false;
            }
        }
        addafter("Total Cost (LCY)")
        {
            field("HISPSP Overhead Level 1 (LCY)"; "PSP Overhead Level 1 (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISPSP Overhead Level 2 (LCY)"; "PSP Overhead Level 2 (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISPSP Administration Oh. (LCY)"; "PSP Administration Oh. (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISPSP Sales Overhead (LCY)"; "PSP Sales Overhead (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISPSP Risk Overhead (LCY)"; "PSP Risk Overhead (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISPSP Interest Overhead (LCY)"; "PSP Interest Overhead (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISPSP Total Cost with Oh. (LCY)"; "PSP Total Cost with Oh. (LCY)")
            {
                Description = 'KVS New';
                StyleExpr = MySumStyle;
            }
        }
        addafter("Invoicing Type")
        {
            field("HISCustomer Reference"; "Customer Reference")
            {
                Description = 'HIS New';
            }
        }
        addafter("Purchase Advance Pay. (LCY) CL")
        {
            field("HISPrint Order No. Addition"; "Print Order No. Addition")
            {
                Description = 'HIS New';
            }
        }
        addafter("Usage Total Cost (LCY)")
        {
            field("HISUsg. Overhead Level 1 (LCY)"; "Usg. Overhead Level 1 (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISUsg. Overhead Level 2 (LCY)"; "Usg. Overhead Level 2 (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISUsg. Administration Oh. (LCY)"; "Usg. Administration Oh. (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISUsg. Sales Overhead (LCY)"; "Usg. Sales Overhead (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISUsg. Risk Overhead (LCY)"; "Usg. Risk Overhead (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISUsg. Interest Overhead (LCY)"; "Usg. Interest Overhead (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISUsg. Total Cost with Oh. (LCY)"; "Usg. Total Cost with Oh. (LCY)")
            {
                Description = 'KVS New';
                StyleExpr = MySumStyle;
            }
        }
        addafter("Total Cost (Budget LCY)")
        {
            field("HISBudget Overhead Level 1 (LCY)"; "Budget Overhead Level 1 (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISBudget Overhead Level 2 (LCY)"; "Budget Overhead Level 2 (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISBudget Administr. Oh. (LCY)"; "Budget Administr. Oh. (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISBudget Sales Overhead (LCY)"; "Budget Sales Overhead (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISBudget Risk Overhead (LCY)"; "Budget Risk Overhead (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISBudget Interest Overhead (LCY)"; "Budget Interest Overhead (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISBudget Total Cost w. Oh. (LCY)"; "Budget Total Cost w. Oh. (LCY)")
            {
                Description = 'KVS New';
                StyleExpr = MySumStyle;
            }
        }
        addafter("Commitment (LCY)")
        {
            field("HISCommitment w. OH Lvl 1 (LCY)"; "Commitment w. OH Lvl 1 (LCY)")
            {
                Description = 'KVS New';
                StyleExpr = MySumStyle;
                Visible = false;
            }
        }
        addafter("Automatic Progess Calculation")
        {
            field(HISAddendum; Addendum)
            {
                Description = 'KVS New';
                Visible = false;
            }
            field("HISEffort Range Code"; "Effort Range Code")
            {
                Description = 'KVS New';
                Visible = false;
            }
            field("HISQuantity FC"; "Quantity FC")
            {
                Description = 'KVS New';
                StyleExpr = MySumStyle;
                Visible = false;
            }
            field("HISCalc. Amount"; "Calc. Amount")
            {
                Description = 'KVS New';
            }
            field("HISTotal Cost (LCY) FC"; "Total Cost (LCY) FC")
            {
                Description = 'KVS New';
                StyleExpr = MySumStyle;
                Visible = false;
            }
            field("HISTotal Price (LCY) FC"; "Total Price (LCY) FC")
            {
                Description = 'KVS New';
                Visible = false;
            }
            field("HISFC Overhead Level 1 (LCY)"; "FC Overhead Level 1 (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISFC Overhead Level 2 (LCY)"; "FC Overhead Level 2 (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISFC Administration Oh. (LCY)"; "FC Administration Oh. (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISFC Sales Overhead (LCY)"; "FC Sales Overhead (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISFC Risk Overhead (LCY)"; "FC Risk Overhead (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISFC Interest Overhead (LCY)"; "FC Interest Overhead (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISFC Total Cost with Oh. (LCY)"; "FC Total Cost with Oh. (LCY)")
            {
                Description = 'KVS New';
                StyleExpr = MySumStyle;
            }
        }
    }
    actions
    {
        addafter("Budget Resources")
        {
            action(HISKVS_ForecastEntries)
            {
                Caption = 'Job Forecast Entries';
                Description = 'KVS New';
                Image = Entries;
                RunObject = Page "Job Forecast Entries";
                RunPageLink = "Job No." = FIELD ("Job No.");
                RunPageView = SORTING ("Job No.");
            }
        }
        addafter("Graphical Job Planning")
        {
            action("HISEPlan BOM Import")
            {
                Caption = 'EPlan Stückliste Import';
                Image = BOMRegisters;
                RunObject = Page "EPlan BOM Import";
            }
        }
        addafter("&Print")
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
                        PSAJobPSPHeader: Record "PSA Job PSP-Header";
                        HBPPSAJobPSPCosts: Report "HBP PSA Job PSP Costs";
                    begin
                        PSAJobPSPHeader.SetRange("Job No.", "Job No.");
                        if PSAJobPSPHeader.FindLast then begin
                            PSAJobPSPHeader.SetRecFilter;
                            PSAJobPSPHeader.SetFilter("Date Filter", 'Q');
                            HBPPSAJobPSPCosts.SetTableView(PSAJobPSPHeader);
                            HBPPSAJobPSPCosts.RunModal;
                        end else
                            Message(HISNoPSPFoundMsg, "No.");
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
        CalcFields("Job Decription");
        exit(StrSubstNo('%1 - %2 - %3', "Job No.", "Job Decription", "Version No."));
        // HIS148.DAKO--
    end;
}

