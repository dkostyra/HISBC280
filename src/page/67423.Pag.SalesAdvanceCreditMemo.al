page 67423 "HISSales Advance Credit Memo"
{
    // ----------------------------------------------
    // Kumavision AG : Modul Advance (Anzahlungen)
    // ----------------------------------------------
    // No. Date     Sign   Description
    // ----------------------------------------------
    // 01  06.04.03 AZ.mf  OnOpenFrom Filter on Advance
    // 02  14.05.03 az.mr  NextControl 112 (="Adv. Source No.") not in "No." but in "Sell-to Customer No."
    // 03  05.03.04 az.mr  New MenuItem: GETAdvInvoice
    // 04  26.01.05 az.mz  Upgrade 4.00
    // 05  13.07.07 az.mz  Update 5.00 (Delete 'Get Phase/Task/Step'/ Insert Approvement) / Deactive MenüItem under Button 'Line' of item
    // 06  24.07.08 az.mz  Advancefilter as Globalfilter
    // 07  28.10.08 az.mz  insert field VAT Bus.Posting Gr. in reg. Invoice
    // 08  14.01.09 az.mz  Button 'Credit Memo' 'List' change Propertie Action form LookupForm to RunObject
    // 08  27.02.09 az.mz  Insert fields "Posted ClosingCreditMemoNo","Clos.CM Currency Code","Clos. CM Currency Factor" incl. AssistEdit
    // 09  28.04.09 mz     1062: List delete RunObject and insert code in OnPush
    // 010 21.03.16 mr     PromotedActionCategoriesML
    // 011 2016-08-11  mr                not necessary Shippment fields deleted
    // 
    // ---------------------------------------------------------------
    // KUMAVISION AG
    // Module : KUMAVISION project (PSA)
    // ---------------------------------------------------------------
    // Dev  Name
    // ---------------------------------------------------------------
    // dde  Daniel Detzel
    // mbr  Marcel Braun
    // mr   Michael Romano
    // stw  Stephan Weidmann
    // ---------------------------------------------------------------
    // No. Date        Dev  ToDo         Description
    // ---------------------------------------------------------------
    // 01  2006-02-08  mr                GetActivity
    // 02  2007-11-05  kpk  3072         "Cr. Memo" Menu Button -> New Meu Item "Header" & "Footer" Text
    //                                   "Line" Menu Button - > New Menu Item "Headline" & "Extended Line"
    //                                   New "Document Header" Command button "Header" & "Footer" Text
    // 03  2009-03-18  rd   3186         New mwnuitems added E&valuate Subtotals,Po&sition Numbering
    // 04  2010-11-18  MR                adaption to KFW (Text Tables changed)
    // 05  2014-11-25  stw  610          Show Job No. and Job Description
    // 006 2014-11-28  stw  623          Code Review
    // 007 2015-03-12  mr   722          Name 2 .. 4 fields inserted
    // 008 2015-08-19  stw  868          Delete Name4 Fields and Decrease Addr Array from 11 to 10
    // 009 2016-02-16  stw  1097         Show "Bill-to Code"
    // 010 2016-03-07  dde  1132         ECM Bridge
    // 011 2016-12-27  josc 1393         rebuild page for new Pagedesign in nav2017
    // 012 2017-07-31  mbr  1668         Renamed actions <Page Sales Document Text> to
    //                                   "SalesDocBeginningText" and "SalesDocEndingText"
    // 013 2018-09-13  dm   2067         ECM Removed
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ECMModule
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-12-13  stw     1594         Implemented ECM Back Again
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-29  stw     67           Field Posting Description added
    //                         710          Print ProformaCrMemo added
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GMBH
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2023-12-20  DAKO                New Field "Company Location Code"

    Caption = 'Sales Adv. Credit Memo';
    PageType = Document;
    PromotedActionCategories = 'New,Process,Report,Approve,Release,Posting,Prepare,Credit Memo,Request Approval';
    RefreshOnActivate = true;
    SourceTable = "Sales Header";
    SourceTableView = WHERE ("Document Type" = FILTER ("Credit Memo"));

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
                    Visible = DocNoVisible;

                    trigger OnAssistEdit()
                    begin
                        if AssistEdit(xRec) then
                            CurrPage.Update;
                    end;
                }
                field("Sell-to Customer Name"; "Sell-to Customer Name")
                {
                    ApplicationArea = KVSAZBase;
                    Caption = 'Customer';

                    trigger OnValidate()
                    begin
                        // Start psa011.josc
                        if "No." = '' then
                            InitRecord;

                        if GetFilter("Sell-to Customer No.") = xRec."Sell-to Customer No." then
                            if "Sell-to Customer No." <> xRec."Sell-to Customer No." then
                                SetRange("Sell-to Customer No.");
                        CurrPage.Update();
                        // Stop psa011.josc
                    end;
                }
                group("Sell-to")
                {
                    Caption = 'Sell-to';
                    field("Sell-to Customer Name 2"; "Sell-to Customer Name 2")
                    {
                        ApplicationArea = KVSAZBase;
                        Caption = 'Name 2';
                        Importance = Additional;
                    }
                    field("Sell-to Customer Name 3"; "Sell-to Customer Name 3")
                    {
                        ApplicationArea = KVSAZBase;
                        Caption = 'Name 3';
                        Importance = Additional;
                    }
                    field("Sell-to Address"; "Sell-to Address")
                    {
                        ApplicationArea = KVSAZBase;
                        Caption = 'Address';
                        Importance = Additional;
                    }
                    field("Sell-to Address 2"; "Sell-to Address 2")
                    {
                        ApplicationArea = KVSAZBase;
                        Caption = 'Address 2';
                        Importance = Additional;
                    }
                    field("Sell-to Post Code"; "Sell-to Post Code")
                    {
                        ApplicationArea = KVSAZBase;
                        Caption = 'Post Code';
                        Importance = Additional;
                    }
                    field("Sell-to City"; "Sell-to City")
                    {
                        ApplicationArea = KVSAZBase;
                        Caption = 'City';
                        Importance = Additional;
                    }
                    field("Sell-to Country/Region Code"; "Sell-to Country/Region Code")
                    {
                        ApplicationArea = KVSAZBase;
                        Caption = 'Country/Region';
                        Importance = Additional;
                    }
                    field("Sell-to Contact No."; "Sell-to Contact No.")
                    {
                        ApplicationArea = KVSAZBase;
                        Caption = 'Contact No.';
                        Importance = Additional;
                    }
                }
                field("Sell-to Contact"; "Sell-to Contact")
                {
                    ApplicationArea = KVSAZBase;
                    Caption = 'Contact';
                }
                field("Posting Date"; "Posting Date")
                {
                    ApplicationArea = KVSAZBase;
                }
                field("Document Date"; "Document Date")
                {
                    ApplicationArea = KVSAZBase;
                    Importance = Additional;
                }
                field("Job No."; "Job No.")
                {
                    ApplicationArea = KVSAZBase;
                }
                field("Job Description"; "Job Description")
                {
                    ApplicationArea = KVSAZBase;
                    DrillDown = false;
                }
                field("Posting Description"; "Posting Description")
                {
                    Description = 'KVS New';
                }
                field("External Document No."; "External Document No.")
                {
                    ApplicationArea = KVSAZBase;
                    Importance = Additional;
                }
                field("Responsibility Center"; "Responsibility Center")
                {
                    ApplicationArea = KVSAZBase;
                    Importance = Additional;
                }
                field("Salesperson Code"; "Salesperson Code")
                {
                    ApplicationArea = KVSAZBase;
                    Importance = Additional;
                }
                field("Adv. Source Type"; "Adv. Source Type")
                {
                    ApplicationArea = KVSAZBase;
                }
                field("Adv. Source No."; "Adv. Source No.")
                {
                    ApplicationArea = KVSAZBase;

                    trigger OnValidate()
                    begin
                        // START PSA006.stw
                        // AdvSourceNoOnAfterValidate;
                        Commit;
                        if "Adv. Source No." <> '' then begin
                            ApplySelectionCreditMemo;
                        end;
                        CurrPage.Update;
                        // STOP PSA006.stw
                    end;
                }
                field(Status; Status)
                {
                    ApplicationArea = KVSAZBase;
                }
                field("Posted ClosingCreditMemoNo"; "Posted ClosingCreditMemoNo")
                {
                    ApplicationArea = KVSAZBase;
                    DrillDownPageID = "Post.Adv.SalesCl.Credit Memos";
                    Importance = Additional;
                    LookupPageID = "Post.Adv.SalesCl.Credit Memos";
                }
                field("Clos.CM Currency Code"; "Clos.CM Currency Code")
                {
                    ApplicationArea = KVSAZBase;
                    Importance = Additional;

                    trigger OnAssistEdit()
                    begin
                        // start az08.mz
                        ChangeExchangeRate.SetParameter("Clos.CM Currency Code", "Clos.CM Currency Factor", "Posting Date");
                        ChangeExchangeRate.Editable(false);
                        ChangeExchangeRate.Run;
                        Clear(ChangeExchangeRate);

                        // stop az08.mz
                    end;
                }
                field("Applies-to Doc. Type"; "Applies-to Doc. Type")
                {
                    ApplicationArea = KVSAZBase;
                    Editable = false;
                    Importance = Additional;
                }
                field("Applies-to Doc. No."; "Applies-to Doc. No.")
                {
                    ApplicationArea = KVSAZBase;
                    Editable = false;
                    Importance = Additional;
                }
            }
            part(SalesLines; "Sales Advance Cred.M. Subform")
            {
                ApplicationArea = KVSAZBase;
                SubPageLink = "Document No." = FIELD ("No.");
            }
            group("Credit Memo Details")
            {
                Caption = 'Credit Memo Details';
                field("Currency Code"; "Currency Code")
                {
                    ApplicationArea = KVSAZBase;

                    trigger OnAssistEdit()
                    begin
                        ChangeExchangeRate.SetParameter("Currency Code", "Currency Factor", "Posting Date");
                        if ChangeExchangeRate.RunModal = ACTION::OK then begin
                            Validate("Currency Factor", ChangeExchangeRate.GetParameter);
                            CurrPage.Update;
                        end;
                        Clear(ChangeExchangeRate);
                    end;
                }
                field("Shipment Date"; "Shipment Date")
                {
                    ApplicationArea = KVSAZBase;
                }
                field("Prices Including VAT"; "Prices Including VAT")
                {
                    ApplicationArea = KVSAZBase;

                    trigger OnValidate()
                    begin
                        // START PSA006.stw
                        CurrPage.Update;
                        // STOP PSA006.stw
                    end;
                }
                field("VAT Bus. Posting Group"; "VAT Bus. Posting Group")
                {
                    ApplicationArea = KVSAZBase;
                }
                field("Payment Terms Code"; "Payment Terms Code")
                {
                    ApplicationArea = KVSAZBase;
                }
                field("Shortcut Dimension 1 Code"; "Shortcut Dimension 1 Code")
                {
                    ApplicationArea = KVSAZBase;

                    trigger OnValidate()
                    begin
                        CurrPage.SalesLines.PAGE.UpdateForm(true);
                    end;
                }
                field("Shortcut Dimension 2 Code"; "Shortcut Dimension 2 Code")
                {
                    ApplicationArea = KVSAZBase;

                    trigger OnValidate()
                    begin
                        CurrPage.SalesLines.PAGE.UpdateForm(true);
                    end;
                }
                field("Due Date"; "Due Date")
                {
                    ApplicationArea = KVSAZBase;
                }
                field("Payment Discount %"; "Payment Discount %")
                {
                    ApplicationArea = KVSAZBase;
                }
                field("Pmt. Discount Date"; "Pmt. Discount Date")
                {
                    ApplicationArea = KVSAZBase;
                }
                field("Company Location Code"; "Company Location Code")
                {
                }
            }
            group(Billing)
            {
                Caption = 'Billing';
                group("Bill-to")
                {
                    Caption = 'Bill-to';
                    field("Bill-to Name"; "Bill-to Name")
                    {
                        ApplicationArea = KVSAZBase;
                        Caption = 'Name';

                        trigger OnValidate()
                        begin
                            // Start psa011.josc
                            if GetFilter("Bill-to Customer No.") = xRec."Bill-to Customer No." then
                                if "Bill-to Customer No." <> xRec."Bill-to Customer No." then
                                    SetRange("Bill-to Customer No.");
                            CurrPage.Update(false);
                            // Stop psa011.josc
                        end;
                    }
                    field("Bill-to Name 2"; "Bill-to Name 2")
                    {
                        ApplicationArea = KVSAZBase;
                        Caption = 'Name 2';
                        Importance = Additional;
                    }
                    field("Bill-to Name 3"; "Bill-to Name 3")
                    {
                        ApplicationArea = KVSAZBase;
                        Caption = 'Name 3';
                        Importance = Additional;
                    }
                    field("Bill-to Address"; "Bill-to Address")
                    {
                        ApplicationArea = KVSAZBase;
                        Caption = 'Address';
                        Importance = Additional;
                    }
                    field("Bill-to Address 2"; "Bill-to Address 2")
                    {
                        ApplicationArea = KVSAZBase;
                        Caption = 'Address 2';
                        Importance = Additional;
                    }
                    field("Bill-to Post Code"; "Bill-to Post Code")
                    {
                        ApplicationArea = KVSAZBase;
                        Caption = 'Post Code';
                        Importance = Additional;
                    }
                    field("Bill-to City"; "Bill-to City")
                    {
                        ApplicationArea = KVSAZBase;
                        Caption = 'City';
                        Importance = Additional;
                    }
                    field("Bill-to Country/Region Code"; "Bill-to Country/Region Code")
                    {
                        ApplicationArea = KVSAZBase;
                        Caption = 'Country/Region';
                        Importance = Additional;
                    }
                    field("Bill-to Contact No."; "Bill-to Contact No.")
                    {
                        ApplicationArea = KVSAZBase;
                        Caption = 'Contact No.';
                        Importance = Additional;
                    }
                    field("Bill-to Contact"; "Bill-to Contact")
                    {
                        ApplicationArea = KVSAZBase;
                        Caption = 'Contact';
                    }
                }
            }
            group("Foreign Trade")
            {
                Caption = 'Foreign Trade';
                field("EU 3-Party Trade"; "EU 3-Party Trade")
                {
                    ApplicationArea = KVSAZBase;
                }
            }
            group("Job Accounting")
            {
                Caption = 'Job Accounting';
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
            part(Control1903720907; "Sales Hist. Sell-to FactBox")
            {
                ApplicationArea = KVSAZBase;
                SubPageLink = "No." = FIELD ("Sell-to Customer No.");
                Visible = false;
            }
            part(Control1907234507; "Sales Hist. Bill-to FactBox")
            {
                ApplicationArea = KVSAZBase;
                SubPageLink = "No." = FIELD ("Sell-to Customer No.");
                Visible = false;
            }
            part(Control1902018507; "Customer Statistics FactBox")
            {
                ApplicationArea = KVSAZBase;
                SubPageLink = "No." = FIELD ("Bill-to Customer No.");
                Visible = true;
            }
            part(Control1900316107; "Customer Details FactBox")
            {
                ApplicationArea = KVSAZBase;
                SubPageLink = "No." = FIELD ("Sell-to Customer No.");
                Visible = true;
            }
            part(Control1906127307; "Sales Line FactBox")
            {
                ApplicationArea = KVSAZBase;
                Provider = SalesLines;
                SubPageLink = "Document Type" = FIELD ("Document Type"),
                              "Document No." = FIELD ("Document No."),
                              "Line No." = FIELD ("Line No.");
                Visible = false;
            }
            part(Control1906354007; "Approval FactBox")
            {
                ApplicationArea = KVSAZBase;
                SubPageLink = "Table ID" = CONST (36),
                              "Document Type" = FIELD ("Document Type"),
                              "Document No." = FIELD ("No."),
                              Status = CONST (Open);
                Visible = false;
            }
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
                    ShortCutKey = 'F7';

                    trigger OnAction()
                    begin
                        Salessetup.Get;
                        if Salessetup."Calc. Inv. Discount" then begin
                            CurrPage.SalesLines.PAGE.CalcInvDisc;
                            Commit;
                        end;
                        PAGE.RunModal(PAGE::"Sales Order Statistics", Rec);
                    end;
                }
                action(Card)
                {
                    ApplicationArea = KVSAZBase;
                    Caption = 'Card';
                    Image = EditLines;
                    RunObject = Page "Customer Card";
                    RunPageLink = "No." = FIELD ("Sell-to Customer No.");
                    ShortCutKey = 'Shift+F7';
                }
                action("Co&mments")
                {
                    ApplicationArea = KVSAZBase;
                    Caption = 'Co&mments';
                    Image = ViewComments;
                    RunObject = Page "Sales Comment Sheet";
                    RunPageLink = "Document Type" = FIELD ("Document Type"),
                                  "No." = FIELD ("No.");
                }
                action(Dimensions)
                {
                    ApplicationArea = KVSAZBase;
                    Caption = 'Dimensions';
                    Image = Dimensions;

                    trigger OnAction()
                    begin
                        Rec.ShowDocDim;
                    end;
                }
                action(Approvals)
                {
                    ApplicationArea = KVSAZBase;
                    Caption = 'Approvals';
                    Image = Approvals;

                    trigger OnAction()
                    var
                        ApprovalEntries: Page "Approval Entries";
                    begin
                        ApprovalEntries.Setfilters(DATABASE::"Sales Header", "Document Type", "No.");
                        ApprovalEntries.Run;
                    end;
                }
                separator(Action1140012)
                {
                }
                action(SalesDocBeginningText)
                {
                    ApplicationArea = KVSAZBase;
                    Caption = '&Beginning Text';
                    Image = BeginningText;
                    RunObject = Page "Sales Document Text";
                    RunPageLink = "Document Type" = FIELD ("Document Type"),
                                  "Document No." = FIELD ("No."),
                                  "Document Line No." = CONST (0),
                                  Position = CONST ("Previous Text");
                }
                action(SalesDocEndingText)
                {
                    ApplicationArea = KVSAZBase;
                    Caption = '&Ending Text';
                    Image = EndingText;
                    RunObject = Page "Sales Document Text";
                    RunPageLink = "Document Type" = FIELD ("Document Type"),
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
                separator(Action1113)
                {
                }
                action("Apply Entries")
                {
                    ApplicationArea = KVSAZBase;
                    Caption = 'Apply Entries';
                    Ellipsis = true;
                    Image = ApplyEntries;
                    ShortCutKey = 'Shift+F11';
                    Visible = false;

                    trigger OnAction()
                    begin
                        CODEUNIT.Run(CODEUNIT::"Sales Header Apply", Rec);
                    end;
                }
                separator(Action1126)
                {
                }
                action("Copy Document")
                {
                    ApplicationArea = KVSAZBase;
                    Caption = 'Copy Document';
                    Ellipsis = true;
                    Image = CopyDocument;
                    Visible = false;

                    trigger OnAction()
                    begin
                        CopySalesDoc.SetSalesHeader(Rec);
                        CopySalesDoc.RunModal;
                        Clear(CopySalesDoc);
                    end;
                }
                action("Get Adv. Invoice")
                {
                    ApplicationArea = KVSAZBase;
                    Caption = 'Get Adv. Invoice';
                    Image = GetSourceDoc;

                    trigger OnAction()
                    begin
                        if "Adv. Source No." = '' then
                            Error(Text001);
                        if SalesLinesExist then
                            Error(Text002);

                        ApplySelectionCreditMemo;
                    end;
                }
            }
            group(Approval)
            {
                Caption = 'Approval';
                action(Approve)
                {
                    ApplicationArea = KVSAZBase;
                    Caption = 'Approve';
                    Image = Approve;
                    Promoted = true;
                    PromotedCategory = Category4;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        ApprovalsMgmt.ApproveRecordApprovalRequest(RecordId);
                    end;
                }
                action(Reject)
                {
                    ApplicationArea = KVSAZBase;
                    Caption = 'Reject';
                    Image = Reject;
                    Promoted = true;
                    PromotedCategory = Category4;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        ApprovalsMgmt.RejectRecordApprovalRequest(RecordId);
                    end;
                }
                action(Delegate)
                {
                    ApplicationArea = KVSAZBase;
                    Caption = 'Delegate';
                    Image = Delegate;
                    Promoted = true;
                    PromotedCategory = Category4;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        ApprovalsMgmt.DelegateRecordApprovalRequest(RecordId);
                    end;
                }
                action(Comment)
                {
                    ApplicationArea = KVSAZBase;
                    Caption = 'Comments';
                    Image = ViewComments;
                    Promoted = true;
                    PromotedCategory = Category4;
                    RunObject = Page "Approval Comments";
                    RunPageLink = "Table ID" = CONST (36),
                                  "Document Type" = FIELD ("Document Type"),
                                  "Document No." = FIELD ("No.");
                }
                separator(Action1140003)
                {
                }
                action("Re&lease")
                {
                    ApplicationArea = KVSAZBase;
                    Caption = 'Re&lease';
                    Image = ReleaseDoc;
                    ShortCutKey = 'Ctrl+F9';

                    trigger OnAction()
                    var
                        ReleaseSalesDoc: Codeunit "Release Sales Document";
                    begin
                        ReleaseSalesDoc.PerformManualRelease(Rec);
                    end;
                }
                action("Re&open")
                {
                    ApplicationArea = KVSAZBase;
                    Caption = 'Re&open';
                    Image = ReOpen;

                    trigger OnAction()
                    var
                        ReleaseSalesDoc: Codeunit "Release Sales Document";
                    begin
                        ReleaseSalesDoc.PerformManualReopen(Rec);
                    end;
                }
                separator(Action5025854)
                {
                }
                action("E&valuate Subtotals")
                {
                    ApplicationArea = KVSAZBase;
                    Caption = 'E&valuate Subtotals';
                    Image = NewSum;

                    trigger OnAction()
                    begin
                        // Start psa03.rd
                        SalesLib.EvaluateSalesLine(Rec, false);
                        // Stop psa03.rd
                    end;
                }
                action("Carry Out Po&sition Numbering")
                {
                    ApplicationArea = KVSAZBase;
                    Caption = 'Carry Out Po&sition Numbering';
                    Image = Indent;

                    trigger OnAction()
                    begin
                        // Start psa03.rd
                        SalesLib.EvaluateSalesLine(Rec, true);
                        // Stop psa03.rd
                    end;
                }
            }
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
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    ShortCutKey = 'F9';

                    trigger OnAction()
                    begin
                        Post(CODEUNIT::"Sales-Post (Yes/No)");
                    end;
                }
                action(PostAndSend)
                {
                    ApplicationArea = KVSAZBase;
                    Caption = 'Post and &Send';
                    Ellipsis = true;
                    Image = PostSendTo;
                    Promoted = true;
                    PromotedCategory = Category6;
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
                        Post(CODEUNIT::"Sales-Post + Print");
                    end;
                }
                action("Post and Email")
                {
                    ApplicationArea = KVSAZBase;
                    Caption = 'Post and Email';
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

                    trigger OnAction()
                    begin
                        REPORT.RunModal(REPORT::"Batch Post Sales Credit Memos", true, true, Rec);
                        CurrPage.Update(false);
                    end;
                }
            }
        }
        area(reporting)
        {
            Description = 'KVS New';
            action(KVS_PrintProformaCrMemo)
            {
                Caption = 'Proforma Advance Credit Memo';
                Description = 'KVS New';
                Image = Print;
                Promoted = true;
                PromotedCategory = "Report";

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

    trigger OnAfterGetRecord()
    begin
        // START ECM001.stw
        if FilePlanActive then
            CurrPage.FilePlan.PAGE.InitECMBridge(TableName, GetPosition(false), 0, 0, false, CurrPage.ObjectId);
        if QueryActive then
            CurrPage.QueryPart.PAGE.InitECMBridge(TableName, GetPosition(false), 0, CurrPage.ObjectId);
        // STOP ECM001.stw
    end;

    trigger OnDeleteRecord(): Boolean
    begin
        CurrPage.SaveRecord;
        exit(ConfirmDeletion);
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        "Responsibility Center" := UserMgt.GetSalesFilter();
        // start az06.mz
        Advance := true;
        "Advance Document Type" := "Advance Document Type"::"AdvCredit Memo";
        // stop az06.mz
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
        if UserMgt.GetSalesFilter() <> '' then begin
            FilterGroup(2);
            SetRange("Responsibility Center", UserMgt.GetSalesFilter());
            FilterGroup(0);
        end;
        // start az06.mz
        FilterGroup(2);
        SetRange(Advance, true);
        SetRange("Advance Document Type", "Advance Document Type"::"AdvCredit Memo");
        FilterGroup(0);
        // stop az06.mz

        // START ECM001.stw
        FilePlanActive := ECMManagementLoc.ECMActive(DATABASE::"Sales Header", 2);
        QueryActive := ECMManagementLoc.ECMActive(DATABASE::"Sales Header", 1);
        // STOP ECM001.stw
    end;

    var
        Salessetup: Record "Sales & Receivables Setup";
        ChangeExchangeRate: Page "Change Exchange Rate";
        CopySalesDoc: Report "Copy Sales Document";
        ReportPrint: Codeunit "Test Report-Print";
        UserMgt: Codeunit "User Setup Management";
        Text001: Label 'Please give Adv. Source No.';
        Text002: Label 'There are already lines in the document\only 1 Adv-Invoice possible!';
        _FCYPSA_: Boolean;
        SalesLib: Codeunit "Sales Lib";
        _PSA_: Boolean;
        GeneralLib: Codeunit "General Lib";
        DocNoVisible: Boolean;
        ShipToOptions: Option "Default (Sell-to Address)","Alternate Shipping Address","Custom Address";
        _ECM_: Integer;
        [InDataSet]
        FilePlanActive: Boolean;
        [InDataSet]
        QueryActive: Boolean;

    local procedure Post(PostingCodeunitID: Integer)
    begin
        SendToPosting(PostingCodeunitID);
        if "Job Queue Status" = "Job Queue Status"::"Scheduled for Posting" then
            CurrPage.Close;
        CurrPage.Update(false);
    end;
}

