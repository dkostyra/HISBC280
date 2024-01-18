page 67450 "HISPosted Sales Adv. Invoice"
{
    // ---------------------------------------------------------------
    // KUMAVISION AG
    // Module : KUMAVISION advance payment (AZ)
    // ---------------------------------------------------------------
    // Dev  Name
    // ---------------------------------------------------------------
    // mr   Michael Romano
    // mz   Monika Ziegelin
    // ---------------------------------------------------------------
    // No. Date        Dev  ToDo         Description
    // ---------------------------------------------------------------
    // 000 17.04.03    mr                Designed
    // 01  14.01.09    mz                Button 'Invoice' 'list' changed Propertie Action from Lookupform to RunObject
    // 02  28.04.09    mz   1062         Button 'Invoice' 'List' delete Propertie Action  RunObject and Code in On Push
    // 003 2016-05-23  mr                e-mail + Send
    // 004 2016-08-11  mr                not necessary Shippment fields deleted
    // 
    // ---------------------------------------------------------------
    // KUMAVISION AG
    // Module : KUMAVISION project (PSA)
    // ---------------------------------------------------------------
    // Dev  Name
    // ---------------------------------------------------------------
    // dde  Daniel Detzel
    // kpk
    // mbr  Marcel Braun
    // mr   Michael Romano
    // stw  Stephan Weidmann
    // psc  Patrick Schwarzfischer
    // ---------------------------------------------------------------
    // No. Date        Dev  ToDo         Description
    // ---------------------------------------------------------------
    // 01  2007-11-05  kpk  3072         "Invoice" Menu Button -> New Meu Item "Header" & "Footer" Text
    //                                   "Line" Menu Button - > New Menu Item "Headline" & "Extended Line"
    //                                   New "Document Header" Command button "Header" & "Footer" Text
    // 02  2010-11-18  MR                adaption to KFW (Text Tables changed)
    // 003 2012-07-10  stw  49           Dimensionsmanagement of NAV2013 with DimensionSet
    // 004 2014-11-26  stw  610          Show Job Description
    // 005 2015-08-19  stw  868          Add Name 2 + 3
    // 006 2016-02-16  stw  1097         Show "Bill-to Code"
    // 007 2016-03-07  dde  1132         ECM Bridge
    // 008 2017-08-01  mbr  1668         Renamed actions <Page Posted Sales Document Text> to
    //                                   "PostedSalesDocBeginningText" and "PostedSalesDocEndingText"
    // 009 2018-05-30  psc  1895         Integration for HOAI
    //                                   Code added
    //                                   Globals added: ShowHOAI
    //                                   PageAction added: PrintHOAIAttachments
    // 010 2018-08-20  stw  2016         Correct IDs of HOAI
    // 011 2018-09-13  dm   2067         ECM Removed
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ECMModule
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-30  stw     774, 956     Implemented ECM Back Again
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-29  stw     QA           Fix Send Action
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSTECHNIK GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS248  2021-05-04  DAKO   200049949    New Field "Posting Description"
    // 002 HIS     2021-11-10  DAKO   (dde 1132)   ECM Bridge

    Caption = 'Posted Sales Advance Invoice';
    InsertAllowed = false;
    PageType = Document;
    PromotedActionCategories = 'New,Process,Report,Invoice,Credit Card';
    RefreshOnActivate = true;
    SourceTable = "Sales Invoice Header";
    SourceTableView = SORTING (Advance, "No.")
                      WHERE (Advance = CONST (true));

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("No."; "No.")
                {
                    ApplicationArea = KVSAZBase;
                    Editable = false;
                }
                field("Sell-to Contact No."; "Sell-to Contact No.")
                {
                    ApplicationArea = KVSAZBase;
                    Editable = false;
                }
                field("Sell-to Customer No."; "Sell-to Customer No.")
                {
                    ApplicationArea = KVSAZBase;
                    Editable = false;
                }
                field("Sell-to Customer Name"; "Sell-to Customer Name")
                {
                    ApplicationArea = KVSAZBase;
                    Editable = false;
                }
                field("Sell-to Customer Name 2"; "Sell-to Customer Name 2")
                {
                    ApplicationArea = KVSAZBase;
                    Editable = false;
                    Importance = Additional;
                }
                field("Sell-to Customer Name 3"; "Sell-to Customer Name 3")
                {
                    ApplicationArea = KVSAZBase;
                    Editable = false;
                    Importance = Additional;
                }
                field("Sell-to Address"; "Sell-to Address")
                {
                    ApplicationArea = KVSAZBase;
                    Editable = false;
                }
                field("Sell-to Address 2"; "Sell-to Address 2")
                {
                    ApplicationArea = KVSAZBase;
                    Editable = false;
                }
                field("Sell-to Post Code"; "Sell-to Post Code")
                {
                    ApplicationArea = KVSAZBase;
                    Editable = false;
                }
                field("Sell-to City"; "Sell-to City")
                {
                    ApplicationArea = KVSAZBase;
                    Editable = false;
                }
                field("Sell-to Country/Region Code"; "Sell-to Country/Region Code")
                {
                    ApplicationArea = KVSAZBase;
                    Editable = false;
                    Importance = Additional;
                }
                field("Sell-to Contact"; "Sell-to Contact")
                {
                    ApplicationArea = KVSAZBase;
                    Editable = false;
                }
                field("Posting Date"; "Posting Date")
                {
                    ApplicationArea = KVSAZBase;
                    Editable = false;
                }
                field("Document Date"; "Document Date")
                {
                    ApplicationArea = KVSAZBase;
                    Editable = false;
                }
                field("Job No."; "Job No.")
                {
                    ApplicationArea = KVSAZBase;
                    Editable = false;
                }
                field("Job Description"; "Job Description")
                {
                    ApplicationArea = KVSAZBase;
                    DrillDown = false;
                }
                field("Order No."; "Order No.")
                {
                    ApplicationArea = KVSAZBase;
                    Editable = false;
                }
                field("Pre-Assigned No."; "Pre-Assigned No.")
                {
                    ApplicationArea = KVSAZBase;
                    Editable = false;
                }
                field("External Document No."; "External Document No.")
                {
                    ApplicationArea = KVSAZBase;
                    Editable = false;
                }
                field("Salesperson Code"; "Salesperson Code")
                {
                    ApplicationArea = KVSAZBase;
                    Editable = false;
                }
                field("Responsibility Center"; "Responsibility Center")
                {
                    ApplicationArea = KVSAZBase;
                    Editable = false;
                }
                field("Adv. Source Type"; "Adv. Source Type")
                {
                    ApplicationArea = KVSAZBase;
                    Editable = false;
                }
                field("Adv. Source No."; "Adv. Source No.")
                {
                    ApplicationArea = KVSAZBase;
                    Editable = false;
                }
                field("No. Printed"; "No. Printed")
                {
                    ApplicationArea = KVSAZBase;
                    Editable = false;
                }
            }
            part(SalesInvLines; "Posted Sales AdvInv. Subform")
            {
                ApplicationArea = KVSAZBase;
                SubPageLink = "Document No." = FIELD ("No.");
            }
            group(Invoicing)
            {
                Caption = 'Invoicing';
                field("Bill-to Contact No."; "Bill-to Contact No.")
                {
                    ApplicationArea = KVSAZBase;
                    Editable = false;
                }
                field("Bill-to Code"; "Bill-to Code")
                {
                    ApplicationArea = KVSAZBase;
                    Description = 'PSA006.stw';
                    Editable = false;
                }
                field("Bill-to Customer No."; "Bill-to Customer No.")
                {
                    ApplicationArea = KVSAZBase;
                    Editable = false;
                }
                field("Bill-to Name"; "Bill-to Name")
                {
                    ApplicationArea = KVSAZBase;
                    Editable = false;
                }
                field("Bill-to Name 2"; "Bill-to Name 2")
                {
                    ApplicationArea = KVSAZBase;
                    Editable = false;
                    Importance = Additional;
                }
                field("Bill-to Name 3"; "Bill-to Name 3")
                {
                    ApplicationArea = KVSAZBase;
                    Editable = false;
                    Importance = Additional;
                }
                field("Bill-to Address"; "Bill-to Address")
                {
                    ApplicationArea = KVSAZBase;
                    Editable = false;
                }
                field("Bill-to Address 2"; "Bill-to Address 2")
                {
                    ApplicationArea = KVSAZBase;
                    Editable = false;
                }
                field("Bill-to Post Code"; "Bill-to Post Code")
                {
                    ApplicationArea = KVSAZBase;
                    Editable = false;
                }
                field("Bill-to City"; "Bill-to City")
                {
                    ApplicationArea = KVSAZBase;
                    Editable = false;
                }
                field("Bill-to Country/Region Code"; "Bill-to Country/Region Code")
                {
                    ApplicationArea = KVSAZBase;
                    Editable = false;
                    Importance = Additional;
                }
                field("Bill-to Contact"; "Bill-to Contact")
                {
                    ApplicationArea = KVSAZBase;
                    Editable = false;
                }
                field("Shortcut Dimension 1 Code"; "Shortcut Dimension 1 Code")
                {
                    ApplicationArea = KVSAZBase;
                    Editable = false;
                }
                field("Shortcut Dimension 2 Code"; "Shortcut Dimension 2 Code")
                {
                    ApplicationArea = KVSAZBase;
                    Editable = false;
                }
                field("Payment Terms Code"; "Payment Terms Code")
                {
                    ApplicationArea = KVSAZBase;
                    Editable = false;
                }
                field("Due Date"; "Due Date")
                {
                    ApplicationArea = KVSAZBase;
                    Editable = false;
                }
                field("Payment Discount %"; "Payment Discount %")
                {
                    ApplicationArea = KVSAZBase;
                    Editable = false;
                }
                field("Pmt. Discount Date"; "Pmt. Discount Date")
                {
                    ApplicationArea = KVSAZBase;
                    Editable = false;
                }
                field("Payment Method Code"; "Payment Method Code")
                {
                    ApplicationArea = KVSAZBase;
                    Editable = false;
                }
                field("Posting Description"; "Posting Description")
                {
                    Description = 'HIS New';
                    Editable = false;
                }
            }
            group(Shipping)
            {
                Caption = 'Shipping';
                field("Ship-to Code"; "Ship-to Code")
                {
                    ApplicationArea = KVSAZBase;
                    Editable = false;
                }
                field("Ship-to Name"; "Ship-to Name")
                {
                    ApplicationArea = KVSAZBase;
                    Editable = false;
                }
                field("Ship-to Name 2"; "Ship-to Name 2")
                {
                    ApplicationArea = KVSAZBase;
                    Editable = false;
                    Importance = Additional;
                }
                field("Ship-to Name 3"; "Ship-to Name 3")
                {
                    ApplicationArea = KVSAZBase;
                    Editable = false;
                    Importance = Additional;
                }
                field("Ship-to Address"; "Ship-to Address")
                {
                    ApplicationArea = KVSAZBase;
                    Editable = false;
                }
                field("Ship-to Address 2"; "Ship-to Address 2")
                {
                    ApplicationArea = KVSAZBase;
                    Editable = false;
                }
                field("Ship-to Post Code"; "Ship-to Post Code")
                {
                    ApplicationArea = KVSAZBase;
                    Editable = false;
                }
                field("Ship-to City"; "Ship-to City")
                {
                    ApplicationArea = KVSAZBase;
                    Editable = false;
                }
                field("Ship-to Country/Region Code"; "Ship-to Country/Region Code")
                {
                    ApplicationArea = KVSAZBase;
                    Editable = false;
                    Importance = Additional;
                }
                field("Ship-to Contact"; "Ship-to Contact")
                {
                    ApplicationArea = KVSAZBase;
                    Editable = false;
                }
            }
            group("Foreign Trade")
            {
                Caption = 'Foreign Trade';
                field("Currency Code"; "Currency Code")
                {
                    ApplicationArea = KVSAZBase;

                    trigger OnAssistEdit()
                    begin
                        ChangeExchangeRate.SetParameter("Currency Code", "Currency Factor", "Posting Date");
                        ChangeExchangeRate.Editable(false);
                        if ChangeExchangeRate.RunModal = ACTION::OK then begin
                            "Currency Factor" := ChangeExchangeRate.GetParameter;
                            Modify;
                        end;
                        Clear(ChangeExchangeRate);
                    end;
                }
                field("EU 3-Party Trade"; "EU 3-Party Trade")
                {
                    ApplicationArea = KVSAZBase;
                    Editable = false;
                }
            }
            part(QueryPart; HitlistByPart)
            {
                Caption = 'DMS-Documents';
                Visible = false;
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                ApplicationArea = KVSAZBase;
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = KVSAZBase;
                Visible = true;
            }
            part(FilePlan; FilePlan)
            {
                Caption = 'File Plan';
                Description = 'ECM';
                Visible = false;
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("&Invoice")
            {
                Caption = '&Invoice';
                Image = Invoice;
                action(Statistics)
                {
                    ApplicationArea = KVSAZBase;
                    Caption = 'Statistics';
                    Image = Statistics;
                    Promoted = true;
                    PromotedCategory = Process;
                    RunObject = Page "Sales Invoice Statistics";
                    RunPageLink = "No." = FIELD ("No.");
                    ShortCutKey = 'F7';
                }
                action("Co&mments")
                {
                    ApplicationArea = KVSAZBase;
                    Caption = 'Co&mments';
                    Image = ViewComments;
                    RunObject = Page "Sales Comment Sheet";
                    RunPageLink = "Document Type" = CONST ("Posted Invoice"),
                                  "No." = FIELD ("No.");
                }
                action(Dimensions)
                {
                    ApplicationArea = KVSAZBase;
                    Caption = 'Dimensions';
                    Image = Dimensions;

                    trigger OnAction()
                    begin
                        // START PSA003.stw
                        ShowDimensions;
                        // STOP PSA003.stw
                    end;
                }
                separator(Action1140014)
                {
                }
                action(PostedSalesDocBeginningText)
                {
                    ApplicationArea = KVSAZBase;
                    Caption = '&Beginning Text';
                    Image = BeginningText;
                    RunObject = Page "Posted Sales Document Text";
                    RunPageLink = "Document Type" = CONST (Invoice),
                                  "Document No." = FIELD ("No."),
                                  "Document Line No." = CONST (0),
                                  Position = CONST ("Previous Text");
                }
                action(PostedSalesDocEndingText)
                {
                    ApplicationArea = KVSAZBase;
                    Caption = '&Ending Text';
                    Image = EndingText;
                    RunObject = Page "Posted Sales Document Text";
                    RunPageLink = "Document Type" = CONST (Invoice),
                                  "Document No." = FIELD ("No."),
                                  "Document Line No." = CONST (0),
                                  Position = CONST ("After Text");
                }
            }
        }
        area(processing)
        {
            action(SendCustom)
            {
                ApplicationArea = KVSAZBase;
                Caption = 'Send';
                Ellipsis = true;
                Image = SendToMultiple;
                Promoted = true;
                PromotedCategory = Category4;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    SalesInvHeader: Record "Sales Invoice Header";
                begin
                    SalesInvHeader := Rec;
                    CurrPage.SetSelectionFilter(SalesInvHeader);
                    // START KVS001.stw
                    // SalesInvHeader.PrintRecords(TRUE);
                    SalesInvHeader.SendRecords;
                    // STOP KVS001.stw
                end;
            }
            action("&Print")
            {
                ApplicationArea = KVSAZBase;
                Caption = '&Print';
                Ellipsis = true;
                Image = Print;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    SalesInvHeader := Rec;
                    CurrPage.SetSelectionFilter(SalesInvHeader);
                    SalesInvHeader.PrintRecords(true);
                end;
            }
            action(PrintHOAIAttachments)
            {
                ApplicationArea = KVSPSAHOAI;
                Caption = 'Print HOAI Invoice Attachments';
                Enabled = ShowHOAI;
                Image = PrintAttachment;
                ToolTip = 'If the HOAI module is used, the attachements for the quote can be printed.';
                Visible = ShowHOAI;

                trigger OnAction()
                var
                    HOAIInvoiceMgtLoc: Codeunit "HOAI Invoice Mgt";
                begin
                    // Start PSA017.psc
                    HOAIInvoiceMgtLoc.PrintAdditionalReportsForSalesInvoice(Rec);
                    // Stop PSA017.psc
                end;
            }
            action("&Email")
            {
                ApplicationArea = KVSAZBase;
                Caption = '&Email';
                Image = Email;
                //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                //PromotedCategory = Process;

                trigger OnAction()
                begin
                    SalesInvHeader := Rec;
                    CurrPage.SetSelectionFilter(SalesInvHeader);
                    SalesInvHeader.EmailRecords(true);
                end;
            }
            action("&Navigate")
            {
                ApplicationArea = KVSAZBase;
                Caption = '&Navigate';
                Image = Navigate;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    Navigate;
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        // START ECM001.stw
        if FilePlanActive then
            CurrPage.FilePlan.PAGE.InitECMBridge(TableName, GetPosition(false), 0, 0, false, CurrPage.ObjectId);
        if QueryActive then
            CurrPage.QueryPart.PAGE.InitECMBridge(TableName, GetPosition(false), 0, CurrPage.ObjectId);
        // STOP ECM001.stw
    end;

    trigger OnNextRecord(Steps: Integer): Integer
    begin
        // START ECM001.stw
        Next(Steps);
        if FilePlanActive then begin
            CurrPage.FilePlan.PAGE.InitECMBridge(TableName, GetPosition(false), 0, 0, true, CurrPage.ObjectId);
            CurrPage.FilePlan.PAGE.ArchiveActionFileplan();
        end;
        if QueryActive then begin
            CurrPage.QueryPart.PAGE.InitECMBridge(TableName, GetPosition(false), 0, CurrPage.ObjectId);
            CurrPage.QueryPart.PAGE.QueryAction();
        end;
        exit(Steps);
        // STOP ECM001.stw
    end;

    trigger OnOpenPage()
    var
        __PSA__: Integer;
        HOAILicenseMgtLoc: Codeunit "HOAI License Mgt";
        _ECMLoc_: Boolean;
        ECMManagementLoc: Codeunit "ECM Management";
    begin
        // Start PSA009.psc
        ShowHOAI := HOAILicenseMgtLoc.CheckHOAIIsActive(false);
        // Stop PSA009.psc

        // START ECM001.stw
        FilePlanActive := ECMManagementLoc.ECMActive(DATABASE::"Sales Invoice Header", 2);
        QueryActive := ECMManagementLoc.ECMActive(DATABASE::"Sales Invoice Header", 1);
        // STOP ECM001.stw
    end;

    var
        SalesInvHeader: Record "Sales Invoice Header";
        ChangeExchangeRate: Page "Change Exchange Rate";
        _PSA_: Boolean;
        [InDataSet]
        ShowHOAI: Boolean;
        _ECM_: Integer;
        [InDataSet]
        FilePlanActive: Boolean;
        [InDataSet]
        QueryActive: Boolean;
}

