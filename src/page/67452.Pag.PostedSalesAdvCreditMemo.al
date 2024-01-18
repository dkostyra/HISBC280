page 67452 "Posted Sales Adv. Credit Memo"
{
    // ---------------------------------------------------------------
    // KUMAVISION AG
    // Module : KUMAVISION advance (AZ)
    // ---------------------------------------------------------------
    // Dev  Name
    // ---------------------------------------------------------------
    // mr   Michael Romano
    // mz   Monika Ziegelin
    // ---------------------------------------------------------------
    // No. Date        Dev  ToDo         Description
    // ---------------------------------------------------------------
    // 00  17.04.03    mr                Designed
    // 01  08.06.08    mz                under Button funcition Menuitem 'Create Real.Inv. to Cred.Memo' inserted
    // 02  14.01.09    mz                Button 'Credit Memo' 'List' changed Propertie Action from Lookupform to RunObject
    // 03  28.04.09    mz   1062         Button 'Credit Memo' 'List' delete Propertie Action  RunObject and Code in On Push
    // 004 2016-05-23  mr                Send + e-mail
    // 005 2016-08-11  mr                not necessary shipment fields deleted
    // ...
    // 100 2017-11-07  mz                Correct PageAction Beginning Text + Ending Text (TAbleRelation Invoice -> Credit Memo)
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
    // ---------------------------------------------------------------
    // No. Date        Dev  ToDo         Description
    // ---------------------------------------------------------------
    // 01  2007-11-05  kpk  3072         "Cr. Memo" Menu Button -> New Meu Item "Header" & "Footer" Text
    //                                   "Line" Menu Button - > New Menu Item "Headline" & "Extended Line"
    //                                   New "Document Header" Command button "Header" & "Footer" Text
    // 02  2010-11-18  MR                adaption to KFW (Text Tables changed)
    // 003 2012-07-10  stw  49           Dimensionsmanagement of NAV2013 with DimensionSet
    // 004 2014-11-26  stw  610          Show Job No. & Description
    // 005 2015-08-19  stw  868          Add NAme 2 + 3
    // 006 2016-02-16  stw  1097         Show Bill-to Code
    // 007 2016-03-07  dde  1132         ECM Bridge
    // 008 2017-08-01  mbr  1668         Renamed actions <Page Posted Sales Document Text> to
    //                                   "PostedSalesDocBeginningText" and "PostedSalesDocEndingText"
    // 009 2018-09-13  dm   2067         ECM Removed
    // 010 2019-07-29  stw  BF           Wrong Filter for FooterText
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ECMModule
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-12-13  stw     1594         Implemented ECM Back Again

    Caption = 'Posted Sales Advance Credit Memo';
    InsertAllowed = false;
    PageType = Document;
    PromotedActionCategories = 'New,Process,Report,Cr. Memo,Credit Card';
    RefreshOnActivate = true;
    SourceTable = "Sales Cr.Memo Header";
    SourceTableView = SORTING (Advance, "Advance Document Type", "No.")
                      WHERE (Advance = CONST (true),
                            "Advance Document Type" = CONST ("AdvCredit Memo"));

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
            part(SalesCrMemoLines; "Posted Sales Adv.Cr.Memo Subf.")
            {
                ApplicationArea = KVSAZBase;
                SubPageLink = "Document No." = FIELD ("No.");
            }
            group(Invoicing)
            {
                Caption = 'Invoicing';
                field("Bill-to Customer No."; "Bill-to Customer No.")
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
                field("Applies-to Doc. Type"; "Applies-to Doc. Type")
                {
                    ApplicationArea = KVSAZBase;
                    Editable = false;
                }
                field("Applies-to Doc. No."; "Applies-to Doc. No.")
                {
                    ApplicationArea = KVSAZBase;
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
                Description = 'ECM';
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
            group("&Cr. Memo")
            {
                Caption = '&Cr. Memo';
                Image = CreditMemo;
                action(Statistics)
                {
                    ApplicationArea = KVSAZBase;
                    Caption = 'Statistics';
                    Image = Statistics;
                    Promoted = true;
                    PromotedCategory = Process;
                    RunObject = Page "Sales Credit Memo Statistics";
                    RunPageLink = "No." = FIELD ("No.");
                    ShortCutKey = 'F7';
                }
                action("Co&mments")
                {
                    ApplicationArea = KVSAZBase;
                    Caption = 'Co&mments';
                    Image = ViewComments;
                    RunObject = Page "Sales Comment Sheet";
                    RunPageLink = "Document Type" = CONST ("Posted Credit Memo"),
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
                separator(Action1140004)
                {
                }
                action(PostedSalesDocBeginningText)
                {
                    ApplicationArea = KVSAZBase;
                    Caption = '&Beginning Text';
                    Image = BeginningText;
                    RunObject = Page "Posted Sales Document Text";
                    RunPageLink = "Document Type" = CONST ("Credit Memo"),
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
                    RunPageLink = "Document Type" = CONST ("Credit Memo"),
                                  "Document No." = FIELD ("No."),
                                  "Document Line No." = CONST (0),
                                  Position = CONST ("After Text");
                }
            }
        }
        area(processing)
        {
            group("F&unctions")
            {
                Caption = 'F&unctions';
                Image = "Action";
                action("Create Real. Invoice to Cred.Memo")
                {
                    ApplicationArea = KVSAZBase;
                    Caption = 'Create Real. Invoice to Cred.Memo';
                    Image = CreateDocument;

                    trigger OnAction()
                    var
                        PostCI: Codeunit "Auto. Posting Sales";
                        AdvRealInvNo: Code[20];
                        C_AZ001: Label 'The real. Adv. Invoices %1 to %2 have been posted.';
                        C_AZ002: Label 'The Real. Invoice was not posted.';
                    begin
                        // start az02.mz
                        Clear(PostCI);
                        PostCI.DefOutputMessage(true);
                        if PostCI.CheckClosedAmtWithRemAmt(Rec) then begin
                            PostCI.InsertRealInvoice(Rec, AdvRealInvNo);
                            if AdvRealInvNo <> '' then
                                Message(C_AZ001, AdvRealInvNo)
                            else
                                Message(C_AZ002);
                        end;
                        PostCI.DefOutputMessage(false);
                        // stop az02.mz
                    end;
                }
            }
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
                    SalesCrMemoHeader: Record "Sales Cr.Memo Header";
                begin
                    SalesCrMemoHeader := Rec;
                    CurrPage.SetSelectionFilter(SalesCrMemoHeader);
                    SalesCrMemoHeader.SendRecords;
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
                    SalesCrMemoHeader := Rec;
                    CurrPage.SetSelectionFilter(SalesCrMemoHeader);
                    SalesCrMemoHeader.PrintRecords(true);
                end;
            }
            action("&Email")
            {
                ApplicationArea = KVSAZBase;
                Caption = '&Email';
                Image = Email;

                trigger OnAction()
                var
                    SalesCrMemoHeader: Record "Sales Cr.Memo Header";
                begin
                    SalesCrMemoHeader := Rec;
                    CurrPage.SetSelectionFilter(SalesCrMemoHeader);
                    SalesCrMemoHeader.EmailRecords(true);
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
        _ECMLoc_: Boolean;
        ECMManagementLoc: Codeunit "ECM Management";
    begin
        // START ECM001.stw
        FilePlanActive := ECMManagementLoc.ECMActive(DATABASE::"Sales Cr.Memo Header", 2);
        QueryActive := ECMManagementLoc.ECMActive(DATABASE::"Sales Cr.Memo Header", 1);
        // STOP ECM001.stw
    end;

    var
        SalesCrMemoHeader: Record "Sales Cr.Memo Header";
        ChangeExchangeRate: Page "Change Exchange Rate";
        _ECM_: Integer;
        [InDataSet]
        FilePlanActive: Boolean;
        [InDataSet]
        QueryActive: Boolean;
}

