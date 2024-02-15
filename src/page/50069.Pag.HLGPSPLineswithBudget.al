#pragma implicitwith disable
page 50069 "HISHLG PSP Lines with Budget"
{
    /*
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS126  2020-09-18  DAKO    HIS126       New Page Actions "Payment Plan", "Pre Payment Plan"
    // 002 HIS127  2020-10-21  DAKO    HIS127       New Field "HISCustomer Reference"
    // 003 HIS148  2020-11-12  DAKO    200040539    New Function "GetCaption" for DataCaptionExpr Property
    // 004 HIS310  2021-08-02  DAKO    200053731    New Field "Print Order No. Addition"
    // 004 HIS301  2021-09-01  DAKO    200053730    New Field "Differ. Budget Calculation"

    AutoSplitKey = true;
    Caption = 'PSP Lines with budget lines';
    DataCaptionExpression = GetCaption;
    DataCaptionFields = "Job No.", "Version No.", "HISJob Decription";
    DelayedInsert = true;
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = ListPlus;
    SourceTable = "KVSPSAJobPSPLine";

    layout
    {
        area(content)
        {
            group(Control5026020)
            {
                ShowCaption = false;
                repeater(MainControl)
                {
                    FreezeColumn = Description;
                    IndentationColumn = DescriptionIndent;
                    IndentationControls = Description;
                    ShowAsTree = true;
                    field("Position No."; Rec."Position No.")
                    {
                        StyleExpr = MyLineStyle;
                    }
                    field(Milestone; Rec.Milestone)
                    {
                        StyleExpr = MySumStyle;

                        trigger OnValidate()
                        begin
                            MyLineStyle := Rec.GetLineTypeStyle(false);
                        end;
                    }
                    field(Type; Rec.Type)
                    {
                        StyleExpr = MyLineStyle;

                        trigger OnValidate()
                        begin
                            TypeChosen := Rec.Type = Rec.Type::"Work Package";
                        end;
                    }
                    field("No."; Rec."No.")
                    {
                        ShowMandatory = TypeChosen;
                        StyleExpr = MyLineStyle;

                        trigger OnValidate()
                        begin
                            CurrPage.Update(true);
                        end;
                    }
                    field("Phase Code"; Rec."Phase Code")
                    {
                        StyleExpr = MySumStyle;
                        Visible = false;
                    }
                    field("Task Code"; Rec."Task Code")
                    {
                        StyleExpr = MySumStyle;
                        Visible = false;
                    }
                    field("Step Code"; Rec."Step Code")
                    {
                        StyleExpr = MySumStyle;
                        Visible = false;
                    }
                    field("Work Type Code"; Rec."Work Type Code")
                    {
                        StyleExpr = MySumStyle;
                    }
                    field("IC Partner Code"; Rec."IC Partner Code")
                    {
                        StyleExpr = MySumStyle;
                        Visible = false;
                    }
                    field("Starting Date"; Rec."Starting Date")
                    {
                        StyleExpr = MyLineStyle;
                    }
                    field("Ending Date"; Rec."Ending Date")
                    {
                        StyleExpr = MyLineStyle;
                        Visible = false;
                    }
                    field("Duration in Days"; Rec."Duration in Days")
                    {
                    }
                    // field("Planning Type"; Rec."Planning Type")
                    // {
                    //     ToolTip = 'For MS-project Interface';
                    //     Visible = false;
                    // }
                    // field("Transaction Type"; "Transaction Type")
                    // {
                    //     ToolTip = 'For MS-project Interface';
                    //     Visible = false;
                    // }
                    field(Description; Rec.Description)
                    {
                        StyleExpr = MyLineStyle;

                        trigger OnValidate()
                        begin
                            CurrPage.Update;
                        end;
                    }
                    field("Description 2"; Rec."Description 2")
                    {
                        StyleExpr = MyLineStyle;
                        Visible = false;
                    }
                    field("Differing Sales Description"; Rec."Differing Sales Description")
                    {
                        StyleExpr = MySumStyle;
                        Visible = false;
                    }
                    field("Differing Sales Description 2"; Rec."Differing Sales Description 2")
                    {
                        StyleExpr = MySumStyle;
                        Visible = false;
                    }
                    field("Transfer in Sales Doc"; Rec."Transfer in Sales Doc")
                    {
                        StyleExpr = MySumStyle;
                    }
                    field("Use as bundle"; Rec."Use as bundle")
                    {
                        StyleExpr = MySumStyle;
                        Visible = false;
                    }
                    field("Outline Agreement Performance"; "Outline Agreement Performance")
                    {

                        trigger OnValidate()
                        begin
                            CurrPage.SaveRecord;
                        end;
                    }
                    field("Outline Agreement No."; "Outline Agreement No.")
                    {
                    }
                    field(Status; Rec.Status)
                    {
                        StyleExpr = MySumStyle;
                    }
                    field("Work Status"; Rec."Work Status")
                    {
                        StyleExpr = MySumStyle;

                        trigger OnValidate()
                        begin
                            CurrPage.Update;
                        end;
                    }
                    field(Requisition; Rec.Requisition)
                    {
                        StyleExpr = MySumStyle;
                        Visible = false;
                    }
                    field("Budget calculation"; Rec."Budget calculation")
                    {
                        StyleExpr = MySumStyle;
                        Visible = false;
                    }
                    field("Differ. Budget Calculation"; "Differ. Budget Calculation")
                    {
                        Visible = false;
                    }
                    field("Sales Budget Blocked"; Rec."Sales Budget Blocked")
                    {
                        StyleExpr = MySumStyle;
                        Visible = false;
                    }
                    field("Time Posting w. Progress"; Rec."Time Posting w. Progress")
                    {
                        StyleExpr = MySumStyle;
                        Visible = false;
                    }
                    field("Job Progress %"; Rec."Job Progress %")
                    {
                        StyleExpr = MySumStyle;
                        Visible = false;
                    }
                    field("Posting Progress %"; Rec."Posting Progress %")
                    {
                        StyleExpr = MySumStyle;
                        Visible = false;
                    }
                    field("To-Do Progress"; "To-Do Progress")
                    {
                        StyleExpr = MySumStyle;
                        Visible = false;
                    }
                    field("Location Code"; Rec."Location Code")
                    {
                        StyleExpr = MySumStyle;
                        Visible = false;
                    }
                    field(Quantity; Rec.Quantity)
                    {
                        StyleExpr = MySumStyle;
                    }
                    field("Unit of Measure Code"; Rec."Unit of Measure Code")
                    {
                        StyleExpr = MySumStyle;
                    }
                    field("Unit Cost (LCY)"; Rec."Unit Cost (LCY)")
                    {
                        StyleExpr = MySumStyle;
                        Visible = false;

                        trigger OnValidate()
                        begin
                            CurrPage.SaveRecord;
                        end;
                    }
                    field("Total Cost (LCY)"; Rec."Total Cost (LCY)")
                    {
                        StyleExpr = MySumStyle;
                    }
                    field("PSP Overhead Level 1 (LCY)"; Rec."HISPSP Overhead Level 1 (LCY)")
                    {
                    }
                    field("PSP Overhead Level 2 (LCY)"; Rec."HISPSP Overhead Level 2 (LCY)")
                    {
                    }
                    field("PSP Administration Oh. (LCY)"; Rec."HISPSPAdministration Oh. (LCY)")
                    {
                    }
                    field("PSP Sales Overhead (LCY)"; Rec."HISPSP Sales Overhead (LCY)")
                    {
                    }
                    field("PSP Risk Overhead (LCY)"; Rec."HISPSP Risk Overhead (LCY)")
                    {
                    }
                    field("PSP Interest Overhead (LCY)"; Rec."HISPSP Interest Overhead (LCY)")
                    {
                    }
                    field("PSP Total Cost with Oh. (LCY)"; Rec."HISPSPTotalCost with Oh (LCY)")
                    {
                        StyleExpr = MySumStyle;
                    }
                    field("Invoicing Integration"; Rec."Invoicing Integration")
                    {
                        StyleExpr = MySumStyle;
                        Visible = false;
                    }
                    field("Invoicing Type"; "Invoicing Type")
                    {
                        StyleExpr = MySumStyle;

                        trigger OnValidate()
                        begin
                            CurrPage.Update;
                        end;
                    }
                    field("HISCustomer Reference"; Rec."HISCustomer Reference")
                    {
                    }
                    field("Suspend from Invoice"; Rec."Suspend from Invoice")
                    {
                        Visible = false;
                    }
                    field("Invoicing Quantity"; Rec."Invoicing Quantity")
                    {
                        StyleExpr = MySumStyle;
                    }
                    field("Invoicing Unit of Measure Code"; "Invoicing Unit of Measure Code")
                    {
                        StyleExpr = MySumStyle;
                    }
                    field("Manual Invoicing Quantity"; Rec."Manual Invoicing Quantity")
                    {
                    }
                    field("Invoicing Delimination"; Rec."Invoicing Delimination")
                    {
                        StyleExpr = MySumStyle;
                    }
                    field("Invoicing Delimination %"; Rec."Invoicing Delimination %")
                    {
                        StyleExpr = MySumStyle;
                    }
                    field("Job Invoice Currency Code"; Rec."Job Invoice Currency Code")
                    {
                        StyleExpr = MySumStyle;
                        Visible = false;
                    }
                    field("Invoice Currency Factor"; Rec."Invoice Currency Factor")
                    {
                        StyleExpr = MySumStyle;
                        Visible = false;
                    }
                    field("Invoice Currency Date"; Rec."Invoice Currency Date")
                    {
                        StyleExpr = MySumStyle;
                        Visible = false;
                    }
                    field("Unit Price (ICY)"; Rec."Unit Price (ICY)")
                    {
                        StyleExpr = MySumStyle;
                    }
                    field("Manual Unit Price"; Rec."Manual Unit Price")
                    {
                    }
                    field("Total Price (ICY)"; Rec."Total Price (ICY)")
                    {
                        StyleExpr = MySumStyle;
                    }
                    field("Line Discount %"; Rec."Line Discount %")
                    {
                        StyleExpr = MySumStyle;
                        Visible = false;
                    }
                    field("Line Discount Amount (ICY)"; Rec."Line Discount Amount (ICY)")
                    {
                        StyleExpr = MySumStyle;
                        Visible = false;
                    }
                    field("Unit Price (LCY)"; Rec."Unit Price (LCY)")
                    {
                        StyleExpr = MySumStyle;
                        Visible = false;

                        trigger OnValidate()
                        begin
                            CurrPage.SaveRecord;
                        end;
                    }
                    field("Total Price (LCY)"; Rec."Total Price (LCY)")
                    {
                        StyleExpr = MySumStyle;
                        Visible = false;
                    }
                    field("Line Discount Amount (LCY)"; Rec."Line Discount Amount (LCY)")
                    {
                        StyleExpr = MySumStyle;
                        Visible = false;
                    }
                    field(Profit; Rec.Profit)
                    {
                        StyleExpr = MySumStyle;
                        Visible = false;
                    }
                    field("Profit %"; Rec."Profit %")
                    {
                        StyleExpr = MySumStyle;
                    }
                    field("Sales Quote Amount"; Rec."Sales Quote Amount")
                    {
                        StyleExpr = MySumStyle;
                        Visible = false;

                        trigger OnDrillDown()
                        begin
                            Rec.DrillDownSalesAmountField(0); //0 = Quote
                        end;
                    }
                    field("Sales Order Amount"; Rec."Sales Order Amount")
                    {
                        StyleExpr = MySumStyle;
                        Visible = false;

                        trigger OnDrillDown()
                        begin
                            Rec.DrillDownSalesAmountField(1);//1 = Order
                        end;
                    }
                    field("Sales Invoice Amount"; Rec."Sales Invoice Amount")
                    {
                        StyleExpr = MySumStyle;
                        Visible = false;

                        trigger OnDrillDown()
                        begin
                            Rec.DrillDownSalesAmountField(2);// 2=Invoice
                        end;
                    }
                    field("Sales Advance Pay. (LCY)"; "Sales Advance Pay. (LCY)")
                    {
                        StyleExpr = MySumStyle;
                        Visible = false;
                    }
                    field("Sales Advance Pay. (LCY) RP"; "Sales Advance Pay. (LCY) RP")
                    {
                        StyleExpr = MySumStyle;
                        Visible = false;
                    }
                    field("Sales Advance Pay. (LCY) CL"; "Sales Advance Pay. (LCY) CL")
                    {
                        StyleExpr = MySumStyle;
                        Visible = false;
                    }
                    field("Purchase Advance Pay. (LCY)"; "Purchase Advance Pay. (LCY)")
                    {
                        StyleExpr = MySumStyle;
                        Visible = false;
                    }
                    field("Purchase Advance Pay. (LCY) RP"; "Purchase Advance Pay. (LCY) RP")
                    {
                        StyleExpr = MySumStyle;
                        Visible = false;
                    }
                    field("Purchase Advance Pay. (LCY) CL"; "Purchase Advance Pay. (LCY) CL")
                    {
                        StyleExpr = MySumStyle;
                        Visible = false;
                    }
                    field("Print Order No. Addition"; Rec."HISPrint Order No. Addition")
                    {
                    }
                    field("Usage Quantity (Base)"; Rec."Usage Quantity (Base)")
                    {
                        StyleExpr = MySumStyle;
                    }
                    field("Usage Total Cost (LCY)"; Rec."Usage Total Cost (LCY)")
                    {
                        StyleExpr = MySumStyle;
                    }
                    field("Usg. Overhead Level 1 (LCY)"; "Usg. Overhead Level 1 (LCY)")
                    {
                    }
                    field("Usg. Overhead Level 2 (LCY)"; "Usg. Overhead Level 2 (LCY)")
                    {
                    }
                    field("Usg. Administration Oh. (LCY)"; "Usg. Administration Oh. (LCY)")
                    {
                    }
                    field("Usg. Sales Overhead (LCY)"; "Usg. Sales Overhead (LCY)")
                    {
                    }
                    field("Usg. Risk Overhead (LCY)"; "Usg. Risk Overhead (LCY)")
                    {
                    }
                    field("Usg. Interest Overhead (LCY)"; "Usg. Interest Overhead (LCY)")
                    {
                    }
                    field("Usg. Total Cost with Oh. (LCY)"; "Usg. Total Cost with Oh. (LCY)")
                    {
                        StyleExpr = MySumStyle;
                    }
                    field("Usage Invoicing Qty."; Rec."Usage Invoicing Qty.")
                    {
                        StyleExpr = MySumStyle;
                    }
                    field("Usage Total Price (LCY)"; Rec."Usage Total Price (LCY)")
                    {
                        StyleExpr = MySumStyle;
                    }
                    field("Shortcut Dimension 1 Code"; Rec."Shortcut Dimension 1 Code")
                    {
                        StyleExpr = MySumStyle;
                        Visible = false;
                    }
                    field("Shortcut Dimension 2 Code"; Rec."Shortcut Dimension 2 Code")
                    {
                        StyleExpr = MySumStyle;
                        Visible = false;
                    }
                    field("ShortcutDimCode[3]"; ShortcutDimCode[3])
                    {
                        CaptionClass = '1,2,3';
                        StyleExpr = MySumStyle;
                        Visible = false;

                        trigger OnLookup(var Text: Text): Boolean
                        begin
                            LookupShortcutDimCode(3, ShortcutDimCode[3]);
                        end;

                        trigger OnValidate()
                        begin
                            Rec.ValidateShortcutDimCode(3, ShortcutDimCode[3]);
                        end;
                    }
                    field("ShortcutDimCode[4]"; ShortcutDimCode[4])
                    {
                        CaptionClass = '1,2,4';
                        StyleExpr = MySumStyle;
                        Visible = false;

                        trigger OnLookup(var Text: Text): Boolean
                        begin
                            LookupShortcutDimCode(4, ShortcutDimCode[4]);
                        end;

                        trigger OnValidate()
                        begin
                            Rec.ValidateShortcutDimCode(4, ShortcutDimCode[4]);
                        end;
                    }
                    field("ShortcutDimCode[5]"; ShortcutDimCode[5])
                    {
                        CaptionClass = '1,2,5';
                        StyleExpr = MySumStyle;
                        Visible = false;

                        trigger OnLookup(var Text: Text): Boolean
                        begin
                            LookupShortcutDimCode(5, ShortcutDimCode[5]);
                        end;

                        trigger OnValidate()
                        begin
                            Rec.ValidateShortcutDimCode(5, ShortcutDimCode[5]);
                        end;
                    }
                    field("ShortcutDimCode[6]"; ShortcutDimCode[6])
                    {
                        CaptionClass = '1,2,6';
                        StyleExpr = MySumStyle;
                        Visible = false;

                        trigger OnLookup(var Text: Text): Boolean
                        begin
                            LookupShortcutDimCode(6, ShortcutDimCode[6]);
                        end;

                        trigger OnValidate()
                        begin
                            Rec.ValidateShortcutDimCode(6, ShortcutDimCode[6]);
                        end;
                    }
                    field("ShortcutDimCode[7]"; ShortcutDimCode[7])
                    {
                        CaptionClass = '1,2,7';
                        StyleExpr = MySumStyle;
                        Visible = false;

                        trigger OnLookup(var Text: Text): Boolean
                        begin
                            LookupShortcutDimCode(7, ShortcutDimCode[7]);
                        end;

                        trigger OnValidate()
                        begin
                            Rec.ValidateShortcutDimCode(7, ShortcutDimCode[7]);
                        end;
                    }
                    field("ShortcutDimCode[8]"; ShortcutDimCode[8])
                    {
                        CaptionClass = '1,2,8';
                        StyleExpr = MySumStyle;
                        Visible = false;

                        trigger OnLookup(var Text: Text): Boolean
                        begin
                            LookupShortcutDimCode(8, ShortcutDimCode[8]);
                        end;

                        trigger OnValidate()
                        begin
                            Rec.ValidateShortcutDimCode(8, ShortcutDimCode[8]);
                        end;
                    }
                    field("Beginning Text"; "Beginning Text")
                    {
                        StyleExpr = MySumStyle;
                        Visible = false;
                    }
                    field(Blocked; Rec.Blocked)
                    {
                        StyleExpr = MySumStyle;
                        Visible = false;
                    }
                    field("No Transfer To TempVision"; Rec."No Transfer To TempVision")
                    {
                        Visible = false;
                    }
                    field("Calc. Outst. Sales Price Type"; Rec."Calc. Outst. Sales Price Type")
                    {
                        StyleExpr = MySumStyle;
                        Visible = false;
                    }
                    field(Comment; Rec.Comment)
                    {
                        StyleExpr = MySumStyle;
                        Visible = false;
                    }
                    field("Cost Factor"; Rec."Cost Factor")
                    {
                        StyleExpr = MySumStyle;
                        Visible = false;
                    }
                    field("Direct Unit Cost (LCY)"; Rec."Direct Unit Cost (LCY)")
                    {
                        StyleExpr = MySumStyle;
                        Visible = false;
                    }
                    field("Ending Text"; "Ending Text")
                    {
                        StyleExpr = MySumStyle;
                        Visible = false;
                    }
                    field("Ignore Paym.-Plan in Inv-Sugg."; Rec."Ignore Paym.-Plan in Inv-Sugg.")
                    {
                        StyleExpr = MySumStyle;
                        Visible = false;
                    }
                    field("No. of Precursors"; Rec."No. of Precursors")
                    {
                        DrillDownPageID = "PSP Line Task Links ForLine";
                        StyleExpr = MySumStyle;
                        Visible = false;
                    }
                    field("No. of Successors"; Rec."No. of Successors")
                    {
                        DrillDownPageID = "PSP Line Task Links ToLine";
                        StyleExpr = MySumStyle;
                        Visible = false;
                    }
                    field(Precursors; Rec.Precursors)
                    {
                        StyleExpr = MySumStyle;
                        Visible = false;
                    }
                    field(Successors; Rec.Successors)
                    {
                        StyleExpr = MySumStyle;
                        Visible = false;
                    }
                    field("No Consideration in Planning"; Rec."No Consideration in Planning")
                    {
                        Description = 'PSA079.stw';
                        Visible = false;
                    }
                    field("Fixed Starting Date"; Rec."Fixed Starting Date")
                    {
                        Description = 'PSA079.stw';
                        Visible = false;
                    }
                    field("Fixed Ending Date"; Rec."Fixed Ending Date")
                    {
                        Description = 'PSA079.stw';
                        Visible = false;
                    }
                    field("Outstanding Sales Total Price"; Rec."Outstanding Sales Total Price")
                    {
                        StyleExpr = MySumStyle;
                        Visible = false;
                    }
                    field("Qty. (Job Budget)"; Rec."Qty. (Job Budget)")
                    {
                        StyleExpr = MySumStyle;
                        Visible = false;
                    }
                    field("Qty. IC Obligo (Base)"; Rec."Qty. IC Obligo (Base)")
                    {
                        StyleExpr = MySumStyle;
                        Visible = false;
                    }
                    field("Sale - Total Cost (LCY)"; Rec."Sale - Total Cost (LCY)")
                    {
                        StyleExpr = MySumStyle;
                        Visible = false;
                    }
                    field("Sale - Total Price (LCY)"; Rec."Sale - Total Price (LCY)")
                    {
                        StyleExpr = MySumStyle;
                        Visible = false;
                    }
                    field("Sale - Discount Amount (LCY)"; Rec."Sale - Discount Amount (LCY)")
                    {
                        Visible = false;
                    }
                    field("Sale - Line Amount (LCY)"; Rec."Sale - Line Amount (LCY)")
                    {
                        Visible = false;
                    }
                    field("Sale Quantity (Base)"; Rec."Sale Quantity (Base)")
                    {
                        StyleExpr = MySumStyle;
                        Visible = false;
                    }
                    field("Qty. post. Inv. Ledger"; Rec."Qty. post. Inv. Ledger")
                    {
                    }
                    field("Inv. Qty. post. Inv. Ledger"; Rec."Inv. Qty. post. Inv. Ledger")
                    {
                    }
                    field("Total Cost (Budget LCY)"; Rec."Total Cost (Budget LCY)")
                    {
                        StyleExpr = MySumStyle;
                        Visible = false;
                    }
                    field("Budget Overhead Level 1 (LCY)"; "Budget Overhead Level 1 (LCY)")
                    {
                    }
                    field("Budget Overhead Level 2 (LCY)"; "Budget Overhead Level 2 (LCY)")
                    {
                    }
                    field("Budget Administr. Oh. (LCY)"; "Budget Administr. Oh. (LCY)")
                    {
                    }
                    field("Budget Sales Overhead (LCY)"; "Budget Sales Overhead (LCY)")
                    {
                    }
                    field("Budget Risk Overhead (LCY)"; "Budget Risk Overhead (LCY)")
                    {
                    }
                    field("Budget Interest Overhead (LCY)"; "Budget Interest Overhead (LCY)")
                    {
                    }
                    field("Budget Total Cost w. Oh. (LCY)"; "Budget Total Cost w. Oh. (LCY)")
                    {
                        StyleExpr = MySumStyle;
                    }
                    field("Total Price (Budget LCY)"; Rec."Total Price (Budget LCY)")
                    {
                        StyleExpr = MySumStyle;
                        Visible = false;
                    }
                    field("Total Price IC Obligo (LCY)"; Rec."Total Price IC Obligo (LCY)")
                    {
                        StyleExpr = MySumStyle;
                        Visible = false;
                    }
                    field("Commitment (LCY)"; Rec."Commitment (LCY)")
                    {
                        Description = 'PSA080.stw';
                        StyleExpr = MySumStyle;
                        Visible = false;

                        trigger OnDrillDown()
                        begin
                            // START PSA080.stw
                            Rec.DrillDownCommitment;
                            // STOP PSA080.stw
                        end;
                    }
                    field("Commitment w. OH Lvl 1 (LCY)"; "Commitment w. OH Lvl 1 (LCY)")
                    {
                        Description = 'KVS';
                        StyleExpr = MySumStyle;
                        Visible = false;
                    }
                    field("Time Commitment"; Rec."Time Commitment")
                    {
                        Description = 'PSA080.stw';
                        StyleExpr = MySumStyle;

                        trigger OnDrillDown()
                        begin
                            // START PSA080.stw
                            Rec.DrillDownTimeCommitment(0); // Qty.
                            // STOP PSA080.stw
                        end;
                    }
                    field("Time Cost Commitment (LCY)"; Rec."Time Cost Commitment (LCY)")
                    {
                        Description = 'PSA080.stw';
                        StyleExpr = MySumStyle;
                        Visible = false;

                        trigger OnDrillDown()
                        begin
                            // START PSA080.stw
                            Rec.DrillDownTimeCommitment(1); // Amount
                            // STOP PSA080.stw
                        end;
                    }
                    field("Subproject Manager"; Rec."Subproject Manager")
                    {
                    }
                    field("Subproject Manager Name"; Rec."Subproject Manager Name")
                    {
                    }
                    field(Addendum; Addendum)
                    {
                        Visible = false;
                    }
                    field("Effort Range Code"; "Effort Range Code")
                    {
                        Visible = false;
                    }
                    field("Quantity FC"; "Quantity FC")
                    {
                        StyleExpr = MySumStyle;
                        Visible = false;
                    }
                    field("Calc. Amount"; "Calc. Amount")
                    {
                    }
                    field("Total Cost (LCY) FC"; "Total Cost (LCY) FC")
                    {
                        StyleExpr = MySumStyle;
                        Visible = false;
                    }
                    field("Total Price (LCY) FC"; "Total Price (LCY) FC")
                    {
                        Visible = false;
                    }
                    field("FC Overhead Level 1 (LCY)"; "FC Overhead Level 1 (LCY)")
                    {
                    }
                    field("HISFC Overhead Level 2 (LCY)"; Rec."HISFC Overhead Level 2 (LCY)")
                    {
                    }
                    field("FC Administration Oh. (LCY)"; "FC Administration Oh. (LCY)")
                    {
                    }
                    field("FC Sales Overhead (LCY)"; "FC Sales Overhead (LCY)")
                    {
                    }
                    field("FC Risk Overhead (LCY)"; "FC Risk Overhead (LCY)")
                    {
                    }
                    field("FC Interest Overhead (LCY)"; "FC Interest Overhead (LCY)")
                    {
                    }
                    field("FC Total Cost with Oh. (LCY)"; "FC Total Cost with Oh. (LCY)")
                    {
                        StyleExpr = MySumStyle;
                    }
                }
            }
            part(SubFormBudgLines; "HISHLG Sales Budget view List")
            {
                SubPageLink = "Job No." = FIELD("Job No."),
                              "Job Budget Name" = FIELD("Job Budget Name"),
                              "Version No." = FIELD("Version No."),
                              "PSP Line No." = FIELD("Line No.");
                SubPageView = SORTING("Job No.", "Job Budget Name", "Version No.", "PSP Line No.", "Line No.");
            }
        }
        area(factboxes)
        {
            part("PSP-Line Texts"; "PSA Text Lines View")
            {
                Caption = 'PSP-Line Texts';
                SubPageLink = "Table Name" = CONST("PSA Job PSP Line"),
                              "Job No." = FIELD("Job No."),
                              "Job Budget Name" = FIELD("Job Budget Name"),
                              "Version No." = FIELD("Version No."),
                              "Table Line" = FIELD("Line No.");
                Visible = true;
            }
            part(Control5026001; "PSP Comment Sheet View")
            {
                SubPageLink = "Table Name" = CONST("Job PSP Line"),
                              "No." = FIELD("Job No."),
                              "Job Budget Name" = FIELD("Job Budget Name"),
                              "Version No." = FIELD("Version No."),
                              "Table Line" = FIELD("Line No.");
                Visible = true;
            }
            part(PSPLineFactBox2; "PSP-Line FactBox 2")
            {
                SubPageLink = "Job No." = FIELD("Job No."),
                              "Version No." = FIELD("Version No."),
                              "Job Budget Name" = FIELD("Job Budget Name"),
                              "Line No." = FIELD("Line No.");
            }
            part(Control5025852; "PSP-Line FactBox")
            {
                SubPageLink = "Job No." = FIELD("Job No."),
                              "Version No." = FIELD("Version No."),
                              "Job Budget Name" = FIELD("Job Budget Name"),
                              "Line No." = FIELD("Line No.");
            }
            part(Control5025851; "PSP-Line FactBox 3")
            {
                SubPageLink = "Job No." = FIELD("Job No."),
                              "Version No." = FIELD("Version No."),
                              "Job Budget Name" = FIELD("Job Budget Name"),
                              "Line No." = FIELD("Line No.");
            }
            part(BudgetLineText; "PSA Text Lines View")
            {
                Caption = 'Budget Line Texts';
                Provider = SubFormBudgLines;
                SubPageLink = "Table Name" = CONST("PSA Job Budgetline"),
                              "Job No." = FIELD("Job No."),
                              "Job Budget Name" = FIELD("Job Budget Name"),
                              "Version No." = FIELD("Version No."),
                              "Table Line" = FIELD("PSP Line No."),
                              "Budget Line No." = FIELD("Line No.");
                Visible = true;
            }
            systempart(Control5025887; Links)
            {
            }
        }
    }

    actions
    {
        area(navigation)
        {
            action("Interaction Log Entries")
            {
                Caption = 'Interaction Log Entries';
                Image = InteractionLog;

                trigger OnAction()
                begin
                    Rec.ShowInteractionLogEntries;
                end;
            }
            action("Sales Doc - Job Budget-Changing Log")
            {
                Caption = 'Sales Doc - Job Budget-Changing Log';
                Image = ChangeLog;
                RunObject = Page "Sales - JobBudget Changing Log";
                RunPageLink = "Job No." = FIELD("Job No."),
                              "Work Package Code" = FIELD("No."),
                              "Phase Code" = FIELD("Phase Code"),
                              "Task Code" = FIELD("Task Code"),
                              "Step Code" = FIELD("Step Code");
                RunPageMode = View;
                RunPageView = SORTING("Job No.", "Work Package Code", "Phase Code", "Task Code", "Step Code", "Budget Line No.");
            }
            action("<Action5025861>")
            {
                Caption = 'Skills';
                Image = Skills;
                RunObject = Page "PSP Line Skills";
                RunPageLink = "Job No." = FIELD("Job No."),
                              "Job Budget Name" = FIELD("Job Budget Name"),
                              "Version No." = FIELD("Version No."),
                              "PSP Line No." = FIELD("Line No."),
                              "Budget Line No." = CONST(0);
            }
            action("<Action5025853>")
            {
                Caption = 'D&ocuments';
                Image = Navigate;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    DocumentNavigate;
                end;
            }
            action("&Dimensions")
            {
                Caption = '&Dimensions';
                Image = Dimensions;
                ShortCutKey = 'Shift+Ctrl+D';

                trigger OnAction()
                begin
                    Rec.ShowDimensions;
                end;
            }
            action("Co&mments")
            {
                Caption = 'Co&mments';
                Image = ViewComments;

                trigger OnAction()
                begin
                    ShowPSATextLines(0);
                end;
            }
            action("&Beginning Text")
            {
                Caption = '&Beginning Text';
                Image = BeginningText;

                trigger OnAction()
                begin
                    ShowPSATextLines(1);
                end;
            }
            action("&Ending Text")
            {
                Caption = '&Ending Text';
                Image = EndingText;

                trigger OnAction()
                begin
                    ShowPSATextLines(2);
                end;
            }
            action(PreCursors)
            {
                Caption = 'PreCursors';
                Image = RoutingVersions;
                //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                //PromotedCategory = Process;

                trigger OnAction()
                begin
                    Rec.ShowTaskLinksToLine;
                    CurrPage.Update(false);
                end;
            }
            action(Successor)
            {
                Caption = 'Successor';
                Image = RoutingVersions;
                //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                //PromotedCategory = Process;

                trigger OnAction()
                begin
                    Rec.ShowTaskLinksFromLine;
                    CurrPage.Update(false);
                end;
            }
            action(Milestonedefinition)
            {
                Caption = 'Milestonedefinition';
                Image = BreakpointsList;
                //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                //PromotedCategory = Process;

                trigger OnAction()
                begin
                    Rec.ShowMilestoneLinksToLine;
                    CurrPage.Update(false);
                end;
            }
            separator(Action5025951)
            {
            }
            action("PSP Scheduling")
            {
                Caption = 'PSP Scheduling';
                Image = CalculateSimulation;
                //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                //PromotedCategory = Process;

                trigger OnAction()
                var
                    PSPHeaderLoc: Record KVSPSAJobPSPHeader;
                begin
                    PSPHeaderLoc.Get(Rec."Job No.", Rec."Job Budget Name", Rec."Version No.");
                    PSPHeaderLoc.StartPSPPlanning;
                end;
            }
            action("<Action33>")
            {
                Caption = '&Job Budget / Actual Comparison';
                Image = CalculatePlan;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page "Compare PSP / actual";
                RunPageLink = "Job No." = FIELD("Job No."),
                              "Job Budget Name" = FIELD("Job Budget Name"),
                              "Version No." = FIELD("Version No.");
            }
            action("<Action1140026>")
            {
                Caption = '&Compare Budget Plan / Actual';
                Image = CalculateRegenerativePlan;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    ShowCompareBudget;
                end;
            }
            action("Budget Lines List")
            {
                Caption = 'Budget Lines List';
                Image = EditList;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    BudgetLinesLoc: Record "KVSPSA Job Budget Line";
                    BudLineMgtLoc: Page "PSP Budget Lines";
                begin
                    BudgetLinesLoc.FilterGroup(2);
                    BudgetLinesLoc.SetRange("Job No.", Rec."Job No.");
                    BudgetLinesLoc.SetRange("Job Budget Name", Rec."Job Budget Name");
                    BudgetLinesLoc.SetRange("Version No.", Rec."Version No.");
                    BudgetLinesLoc.FilterGroup(0);
                    BudLineMgtLoc.SetTableView(BudgetLinesLoc);
                    BudLineMgtLoc.RunModal;
                end;
            }
            action("<Action5025854>")
            {
                Caption = 'Statistics';
                Image = Statistics;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page "PSP Statistics";
                RunPageLink = "Version No." = FIELD("Version No."),
                              "Job No." = FIELD("Job No."),
                              "Job Budget Name" = FIELD("Job Budget Name");
                ShortCutKey = 'F7';
            }
            action("Budget Resources")
            {
                Caption = 'Budget Resources';
                Image = ListPage;
                //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                //PromotedCategory = Process;

                trigger OnAction()
                var
                    BudgetOverviewLoc: Record "Budget Overview";
                    BudgetOverviewPageLoc: Page "Budget Overview";
                begin
                    Rec.TestField("Job No.");

                    BudgetOverviewLoc.Reset;
                    BudgetOverviewLoc.SetRange(Rec."Job No.", Rec."Job No.");
                    BudgetOverviewLoc.SetRange(Rec."Job Budget Name", Rec."Job Budget Name");
                    BudgetOverviewLoc.SetRange(Rec."Version No.", Rec."Version No.");
                    BudgetOverviewPageLoc.SetTableView(BudgetOverviewLoc);
                    BudgetOverviewPageLoc.RunModal;
                end;
            }
            action(KVS_ForecastEntries)
            {
                Caption = 'Job Forecast Entries';
                Image = Entries;
                RunObject = Page "Job Forecast Entries";
                RunPageLink = "Job No." = FIELD("Job No.");
                RunPageView = SORTING("Job No.");
            }
        }
        area(processing)
        {
            group("PSP Functions")
            {
                Caption = 'PSP Functions';
                action(NewLineBefore)
                {
                    Caption = 'New Line';
                    Image = ReverseLines;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    ShortCutKey = 'Ctrl+Insert';
                    ToolTip = 'New PSP-Line';

                    trigger OnAction()
                    begin
                        NewLine(Rec, true);
                    end;
                }
                action(NewLineAfter)
                {
                    Caption = 'Insert new Line after Current Line';
                    Image = TransferToLines;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    ShortCutKey = 'Ctrl+F12';
                    ToolTip = 'New PSP-Line after current Line';

                    trigger OnAction()
                    begin
                        NewLine(Rec, false);
                    end;
                }
                action(DeleteLines)
                {
                    Caption = 'Delete lines';
                    Image = Delete;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    ShortCutKey = 'Ctrl+Delete';

                    trigger OnAction()
                    var
                        pspLineLoc: Record KVSPSAJobPSPLine;
                    begin
                        CurrPage.SetSelectionFilter(pspLineLoc);
                        DeleteLines(pspLineLoc);
                    end;
                }
                action("Explode BOM")
                {
                    Caption = 'Explode BOM';
                    Image = ExplodeBOM;

                    trigger OnAction()
                    begin
                        ExplodeBOM;
                        CurrPage.Update;
                    end;
                }
                action("Explode Block")
                {
                    Caption = 'Explode Block';
                    Image = ExplodeRouting;

                    trigger OnAction()
                    begin
                        ExplodeBlock;
                    end;
                }
                action("Insert New Template")
                {
                    Caption = 'Insert New Template';
                    Image = GetLines;

                    trigger OnAction()
                    begin
                        Rec.TestField("Job No.");
                        PSAPSPHeader.Get(Rec."Job No.", Rec."Job Budget Name", Rec."Version No.");
                        PSAPSPHeader.AddNewPSPPartsFromTemplate;
                    end;
                }
                action("Carry Out Po&sition Numbering")
                {
                    Caption = 'Carry Out Po&sition Numbering';
                    Image = Indent;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        if PSAPSPHeader.Get(Rec."Job No.", Rec."Job Budget Name", Rec."Version No.") then begin
                            Subtotals.EvaluatePSPLine(PSAPSPHeader, true);
                            PSAPSPHeader.CalculatePrecursor;
                        end;
                    end;
                }
                action("Change &Dates")
                {
                    Caption = 'Change &Dates';
                    Image = DateRange;

                    trigger OnAction()
                    begin
                        Rec.ChangeDate;
                    end;
                }
                action("Renumber Lines")
                {
                    Caption = 'Renumber Lines';
                    Image = NumberSetup;

                    trigger OnAction()
                    begin
                        if PSAPSPHeader.Get(Rec."Job No.", Rec."Job Budget Name", Rec."Version No.") then begin
                            PSAPSPHeader.RenumberPSPLines;
                            Subtotals.EvaluatePSPLine(PSAPSPHeader, false);
                        end;
                    end;
                }
                action("Move Line")
                {
                    Caption = 'Move Line';
                    Image = Replan;

                    trigger OnAction()
                    begin
                        Rec.MovePSPLine;
                        CurrPage.Update;
                    end;
                }
                action("Transfer Cost from budget")
                {
                    Caption = 'Transfer Cost from budget';
                    Image = TraceOppositeLine;

                    trigger OnAction()
                    begin
                        Rec.BudgetIntoPSPLineWithQuestion;
                        CurrPage.Update;
                    end;
                }
            }
            group("Create Documents")
            {
                Caption = 'Create Documents';
                action("Create Sales Document")
                {
                    Caption = 'Create Sales Document';
                    Image = NewOrder;
                    Promoted = true;

                    trigger OnAction()
                    begin
                        Rec.TestField("Job No.");
                        PSAPSPHeader.Get(Rec."Job No.", Rec."Job Budget Name", Rec."Version No.");
                        PSAPSPHeader.CreateSalesDoc;
                    end;
                }
                action("Create Purchase Document")
                {
                    Caption = 'Create Purchase Document';
                    Image = NewOrder;
                    Promoted = true;

                    trigger OnAction()
                    begin
                        Rec.TestField("Job No.");
                        PSAPSPHeader.Get(Rec."Job No.", Rec."Job Budget Name", Rec."Version No.");
                        PSAPSPHeader.CreatePurchaseDocument();
                    end;
                }
                action("Create Job Shipment")
                {
                    Caption = 'Create Job Shipment';
                    Image = NewShipment;

                    trigger OnAction()
                    begin
                        Rec.TestField("Job No.");
                        PSAPSPHeader.Get(Rec."Job No.", Rec."Job Budget Name", Rec."Version No.");
                        PSAPSPHeader.CreateJobShipment;
                    end;
                }
                action("Create Job Vendor Shipment")
                {
                    Caption = 'Create Job Vendor Shipment';
                    Image = NewShipment;

                    trigger OnAction()
                    begin
                        Rec.TestField("Job No.");
                        PSAPSPHeader.Get(Rec."Job No.", Rec."Job Budget Name", Rec."Version No.");
                        PSAPSPHeader.CreateJobVendorShipment;
                    end;
                }
            }
            group(Functions)
            {
                Caption = 'Functions';
                action("Update &Sums + not invoiced Amounts")
                {
                    Caption = 'Update &Sums + not invoiced Amounts';
                    Image = Refresh;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        Rec.TestField("Job No.");
                        PSAPSPHeader.Get(Rec."Job No.", Rec."Job Budget Name", Rec."Version No.");
                        PSAPSPHeader.SetFilter("Date Filter", Rec.GetFilter("Date Filter"));
                        Subtotals.UpdateSumLines(PSAPSPHeader);
                    end;
                }
                action("Calc. Job Account Entries")
                {
                    Caption = 'Calc. Job Account Entries';
                    Image = RefreshLines;

                    trigger OnAction()
                    begin
                        Rec.TestField("Job No.");
                        PSAPSPHeader.Get(Rec."Job No.", Rec."Job Budget Name", Rec."Version No.");
                        PSAPSPHeader.UpdateJobAccountEntry;
                    end;
                }
                action("Pre Payment Plan")
                {
                    Caption = 'Pre Payment Plan';
                    Image = PaymentDays;

                    trigger OnAction()
                    var
                        rJob: Record Job;
                    begin
                        if rJob.Get(Rec."Job No.") then begin
                            rJob.ShowAdvPaymentPlan;
                        end;
                    end;
                }
                action("Payment Plan")
                {
                    Caption = 'Payment Plan';
                    Image = PaymentDays;

                    trigger OnAction()
                    var
                        rJob: Record Job;
                    begin
                        if rJob.Get(Rec."Job No.") then begin
                            rJob.ShowJobPaymentPlan;
                        end;
                    end;
                }
            }
            group(Interfaces)
            {
                Caption = 'Interfaces';
                // action("MS Project E&xport")
                // {
                //     Caption = 'MS Project E&xport';
                //     Image = Export;

                //     trigger OnAction()
                //     begin
                //         Rec.TestField("Job No.");
                //         PSAPSPHeader.Get(Rec."Job No.", Rec."Job Budget Name", Rec."Version No.");
                //         PSAPSPHeader.ExportToMSProject;
                //     end;
                // }
                // action("MS Project &Import")
                // {
                //     Caption = 'MS Project &Import';
                //     Image = Import;

                //     trigger OnAction()
                //     begin
                //         Rec.TestField("Job No.");
                //         PSAPSPHeader.Get(Rec."Job No.", Rec."Job Budget Name", Rec."Version No.");
                //         PSAPSPHeader.ImportFromMSProject;
                //     end;
                // }
                // action("Graphical Job Planning")
                // {
                //     Caption = 'Graphical Job Planning';
                //     Image = PlanningWorksheet;

                //     trigger OnAction()
                //     var
                //         JobLoc: Record Job;
                //         PSAJobPSPHeaderLoc: Record KVSPSAJobPSPHeader;
                //         NETRONICVJSLoc: Page "NETRONIC VJS";
                //     begin
                //         Clear(NETRONICVJSLoc);
                //         Rec.TestField("Job No.");
                //         PSAJobPSPHeaderLoc.Get(Rec."Job No.", Rec."Job Budget Name", Rec."Version No.");
                //         PSAJobPSPHeaderLoc.TestField(Active);
                //         JobLoc.Reset;
                //         JobLoc.Get(Rec."Job No.");
                //         JobLoc.SetRange("No.", Rec."Job No.");
                //         NETRONICVJSLoc.SetJobFilter(JobLoc);
                //         NETRONICVJSLoc.Run;
                //     end;
                // }
                action("EPlan BOM Import")
                {
                    Caption = 'EPlan Stückliste Import';
                    Image = BOMRegisters;
                    RunObject = Page "HISEPlan BOM Import";
                }
            }
        }
        area(reporting)
        {
            action("&Print")
            {
                Caption = '&Print';
                Image = "Report";
                Promoted = true;
                PromotedCategory = "Report";

                trigger OnAction()
                var
                    PSPHeaderLoc: Record KVSPSAJobPSPHeader;
                begin
                    PSPHeaderLoc.Get(Rec."Job No.", Rec."Job Budget Name", Rec."Version No.");
                    PSPHeaderLoc.PrintPSP;
                end;
            }
            group("Hörmann")
            {
                Caption = 'Hörmann';
                action(JobReporting)
                {
                    Caption = 'Job Reporting';
                    Image = "Report";
                    Promoted = true;
                    PromotedCategory = "Report";
                    PromotedIsBig = true;
                }
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        TypeChosen := Rec.Type = Rec.Type::"Work Package";
    end;

    trigger OnAfterGetRecord()
    var
        IsSumLineLoc: Boolean;
    begin
        BudgetInfoText := Rec."Job No." + '/' + Rec."Job Budget Name" + '/' + Rec."Version No." + '/';
        if Rec.Active then
            BudgetInfoText := BudgetInfoText + Text011
        else
            BudgetInfoText := BudgetInfoText + Text012;
        if PSAPSPHeader.Get(Rec."Job No.", Rec."Job Budget Name", Rec."Version No.") then
            BudgetInfoText := BudgetInfoText + '/' + PSAPSPHeader.Description;

        IsSumLineLoc := ((Rec.Type = Rec.Type::"End-Total") or (Rec.Type = Rec.Type::"Heading-Sum")) and (Rec.Totaling <> '');
        DescriptionIndent := 0;
        DescriptionIndent := Rec.Indentation;
        Rec.CalcFields("Usage Total Cost (LCY)");

        if IsSumLineLoc then begin
            Rec.FillSumLinesForPage;
        end;

        MySumStyle := Rec.GetLineTypeStyle(true);
        MyLineStyle := Rec.GetLineTypeStyle(false);
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        InitNewRecord;
    end;

    trigger OnOpenPage()
    var
        PSAJobPSPLineLoc: Record KVSPSAJobPSPLine;
    begin
    end;

    var
        PSAPSPHeader: Record KVSPSAJobPSPHeader;
        Subtotals: Codeunit "General Functions PSA";
        ShortcutDimCode: array[8] of Code[20];
        BudgetInfoText: Text[200];
        [InDataSet]
        MyLineStyle: Text;
        [InDataSet]
        MySumStyle: Text;
        [InDataSet]
        DescriptionIndent: Integer;
        TypeChosen: Boolean;
        Text011: Label 'Active Version';
        Text012: Label 'Non active Version';
        C_PSA_ReopenPageMsg: Label 'You have to reopen page ''%1'' for customizations to take effect.';

    local procedure GetCaption(): Text
    begin
        Rec.CalcFields("Job Decription");
        exit(StrSubstNo('%1 - %2 - %3', Rec."Job No.", "Job Decription", Rec."Version No."));
    end;
    */
}

#pragma implicitwith restore

