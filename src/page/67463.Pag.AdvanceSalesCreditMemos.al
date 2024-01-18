page 67463 "HISAdvance Sales Credit Memos"
{
    // ----------------------------------------------
    // Kumavision AG : Modul Advance (Anzahlungen)
    // ----------------------------------------------
    // No. Date     Sign   Description
    // ----------------------------------------------
    // 00  31.07.08 mr     Created
    // 01  15.01.09 mz     Insert Button Line incl. Menuitem card
    // 002 21.03.16 mr     PromotedActionCategoriesML
    // 
    // ---------------------------------------------------------------
    // KUMAVISION AG
    // Module : KUMAVISION project (PSA)
    // ---------------------------------------------------------------
    // Dev  Name
    // ---------------------------------------------------------------
    // stw  Stephan Weidmann
    // dm   David Maravic (Ever Near)
    // ---------------------------------------------------------------
    // No. Date        Dev  ToDo         Description
    // ---------------------------------------------------------------
    // 001 2014-11-25  stw  610          Show Job No. and Job Description
    // 002 2015-08-25  stw  872          Deactivate remaining usage of "Assigned User ID" (Shifting to Assigned UserID)
    // 003 2016-02-16  stw  1097         Show "Bill-to Code"
    // 004 2017-09-15  dm   1706         Return usage of standard field 9000 "Assigned User ID" and deletion of KFW "Assigned UserID"
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-29  stw     710          Print ProformaInvoice added

    Caption = 'Advance Sales Credit Memos';
    CardPageID = "Sales Advance Credit Memo";
    Editable = false;
    PageType = List;
    PromotedActionCategories = 'New,Process,Report,Release,Posting,Invoice,Request Approval';
    SourceTable = "Sales Header";
    SourceTableView = WHERE ("Document Type" = FILTER ("Credit Memo"),
                            Advance = CONST (true),
                            "Advance Document Type" = CONST ("AdvCredit Memo"));

    layout
    {
        area(content)
        {
            repeater(Control5025885)
            {
                ShowCaption = false;
                field("No."; "No.")
                {
                    ApplicationArea = KVSAZBase;
                }
                field("Sell-to Customer No."; "Sell-to Customer No.")
                {
                    ApplicationArea = KVSAZBase;
                }
                field("Sell-to Customer Name"; "Sell-to Customer Name")
                {
                    ApplicationArea = KVSAZBase;
                }
                field("Job No."; "Job No.")
                {
                    ApplicationArea = KVSAZBase;
                }
                field("Job Description"; "Job Description")
                {
                    ApplicationArea = KVSAZBase;
                    DrillDown = false;
                    Visible = false;
                }
                field("Adv. Source Type"; "Adv. Source Type")
                {
                    ApplicationArea = KVSAZBase;
                }
                field("Adv. Source No."; "Adv. Source No.")
                {
                    ApplicationArea = KVSAZBase;
                }
                field("External Document No."; "External Document No.")
                {
                    ApplicationArea = KVSAZBase;
                }
                field("Sell-to Post Code"; "Sell-to Post Code")
                {
                    ApplicationArea = KVSAZBase;
                    Visible = false;
                }
                field("Sell-to Country/Region Code"; "Sell-to Country/Region Code")
                {
                    ApplicationArea = KVSAZBase;
                    Visible = false;
                }
                field("Sell-to Contact"; "Sell-to Contact")
                {
                    ApplicationArea = KVSAZBase;
                    Visible = false;
                }
                field("Bill-to Customer No."; "Bill-to Customer No.")
                {
                    ApplicationArea = KVSAZBase;
                    Visible = false;
                }
                field("Bill-to Code"; "Bill-to Code")
                {
                    ApplicationArea = KVSAZBase;
                    Description = 'PSA003.stw';
                    Visible = false;
                }
                field("Bill-to Name"; "Bill-to Name")
                {
                    ApplicationArea = KVSAZBase;
                    Visible = false;
                }
                field("Bill-to Post Code"; "Bill-to Post Code")
                {
                    ApplicationArea = KVSAZBase;
                    Visible = false;
                }
                field("Bill-to Country/Region Code"; "Bill-to Country/Region Code")
                {
                    ApplicationArea = KVSAZBase;
                    Visible = false;
                }
                field("Bill-to Contact"; "Bill-to Contact")
                {
                    ApplicationArea = KVSAZBase;
                    Visible = false;
                }
                field("Ship-to Code"; "Ship-to Code")
                {
                    ApplicationArea = KVSAZBase;
                    Visible = false;
                }
                field("Ship-to Name"; "Ship-to Name")
                {
                    ApplicationArea = KVSAZBase;
                    Visible = false;
                }
                field("Ship-to Post Code"; "Ship-to Post Code")
                {
                    ApplicationArea = KVSAZBase;
                    Visible = false;
                }
                field("Ship-to Country/Region Code"; "Ship-to Country/Region Code")
                {
                    ApplicationArea = KVSAZBase;
                    Visible = false;
                }
                field("Ship-to Contact"; "Ship-to Contact")
                {
                    ApplicationArea = KVSAZBase;
                    Visible = false;
                }
                field("Posting Date"; "Posting Date")
                {
                    ApplicationArea = KVSAZBase;
                    Visible = false;
                }
                field("Shortcut Dimension 1 Code"; "Shortcut Dimension 1 Code")
                {
                    ApplicationArea = KVSAZBase;
                    Visible = false;
                }
                field("Shortcut Dimension 2 Code"; "Shortcut Dimension 2 Code")
                {
                    ApplicationArea = KVSAZBase;
                    Visible = false;
                }
                field("Salesperson Code"; "Salesperson Code")
                {
                    ApplicationArea = KVSAZBase;
                    Visible = false;
                }
                field("Assigned User ID"; "Assigned User ID")
                {
                    ApplicationArea = KVSAZBase;
                    Description = 'PSA002';
                }
                field("Currency Code"; "Currency Code")
                {
                    ApplicationArea = KVSAZBase;
                    Visible = false;
                }
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("&Line")
            {
                Caption = '&Line';
                Image = Line;
                action(Card)
                {
                    ApplicationArea = KVSAZBase;
                    Caption = 'Card';
                    Image = EditLines;
                    ShortCutKey = 'Shift+F7';

                    trigger OnAction()
                    begin
                        // start az01.mz
                        case "Advance Document Type" of
                            "Advance Document Type"::AdvInvoice:
                                PAGE.Run(PAGE::"Sales Advance Invoice", Rec);
                            "Advance Document Type"::"AdvCredit Memo":
                                PAGE.Run(PAGE::"Sales Advance Credit Memo", Rec);
                            "Advance Document Type"::"AdvClos. Credit Memo":
                                PAGE.Run(PAGE::"Sales Adv.Closing Credit Memo", Rec);
                        end;
                        // stop az01.mz
                    end;
                }
            }
        }
        area(processing)
        {
            group("P&osting")
            {
                Caption = 'P&osting';
                Image = Post;
                action("Test Report")
                {
                    ApplicationArea = KVSAZBase;
                    Caption = 'Test Report';
                    Ellipsis = true;
                    Image = TestReport;

                    trigger OnAction()
                    begin
                        ReportPrint.PrintSalesHeader(Rec);
                    end;
                }
                action("P&ost")
                {
                    ApplicationArea = KVSAZBase;
                    Caption = 'P&ost';
                    Image = PostOrder;
                    Promoted = true;
                    PromotedCategory = Category5;
                    PromotedIsBig = true;
                    ShortCutKey = 'F9';

                    trigger OnAction()
                    begin
                        SendToPosting(CODEUNIT::"Sales-Post (Yes/No)");
                    end;
                }
                action("Preview Posting")
                {
                    ApplicationArea = KVSAZBase;
                    Caption = 'Preview Posting';
                    Image = ViewPostedOrder;

                    trigger OnAction()
                    var
                        SalesPostYesNo: Codeunit "Sales-Post (Yes/No)";
                    begin
                        SalesPostYesNo.Preview(Rec);
                    end;
                }
                action(PostAndSend)
                {
                    ApplicationArea = KVSAZBase;
                    Caption = 'Post and &Send';
                    Ellipsis = true;
                    Image = PostSendTo;
                    Promoted = true;
                    PromotedCategory = Category5;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        SendToPosting(CODEUNIT::"Sales-Post and Send");
                    end;
                }
                action("Post and &Print")
                {
                    ApplicationArea = KVSAZBase;
                    Caption = 'Post and &Print';
                    Image = PostPrint;
                    //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                    //PromotedCategory = Process;
                    //The property 'PromotedIsBig' can only be set if the property 'Promoted' is set to 'true'
                    //PromotedIsBig = true;
                    ShortCutKey = 'Shift+F9';

                    trigger OnAction()
                    begin
                        SendToPosting(CODEUNIT::"Sales-Post + Print");
                    end;
                }
                action("Post and Email")
                {
                    ApplicationArea = KVSAZBase;
                    Caption = 'Post and Email';
                    Ellipsis = true;
                    Image = PostMail;

                    trigger OnAction()
                    var
                        SalesPostPrint: Codeunit "Sales-Post + Print";
                    begin
                        SalesPostPrint.PostAndEmail(Rec);
                    end;
                }
                action("Post &Batch")
                {
                    ApplicationArea = KVSAZBase;
                    Caption = 'Post &Batch';
                    Ellipsis = true;
                    Image = PostBatch;
                    Promoted = true;
                    PromotedCategory = Category5;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        REPORT.RunModal(REPORT::"Batch Post Sales Credit Memos", true, true, Rec);
                        CurrPage.Update(false);
                    end;
                }
                action("Remove From Job Queue")
                {
                    ApplicationArea = KVSAZBase;
                    Caption = 'Remove From Job Queue';
                    Image = RemoveLine;

                    trigger OnAction()
                    begin
                        CancelBackgroundPosting;
                    end;
                }
            }
        }
        area(reporting)
        {
            Description = 'KVS New';
            group(Print)
            {
                Caption = 'Print';
                Description = 'KVS New';
                Image = Print;
                action("Proforma Advance Credit Memo")
                {
                    Caption = 'Proforma Advance Credit Memo';
                    Description = 'KVS New';
                    Image = Print;
                    Promoted = true;
                    PromotedCategory = "Report";
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        DocPrintLoc: Codeunit "Document-Print";
                        UsageLoc: Option "Order Confirmation","Work Order","Pick Instruction",,,,,,,,,"Pro Forma Invoice","Pro Forma Credit Memo";
                    begin
                        // START KVS001.stw
                        DocPrintLoc.PrintSalesOrder(Rec, UsageLoc::"Pro Forma Credit Memo");
                        // STOP KVS001.stw
                    end;
                }
            }
        }
    }

    var
        ReportPrint: Codeunit "Test Report-Print";
}

