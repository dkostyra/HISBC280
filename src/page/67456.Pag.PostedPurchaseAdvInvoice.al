page 67456 "Posted Purchase Adv. Invoice"
{
    // ----------------------------------------------
    // Kumavision AG : Modul Advance (Anzahlungen)
    // ----------------------------------------------
    // No. Date     Sign   Description
    // ----------------------------------------------
    // 00  17.04.03 AZ.mr  Designed
    // 01  14.01.09 az.mz  Button 'Invoice' 'list' changed Propertie Action from Lookupform to RunObject
    // 02  28.04.09 mz 1062 Button 'Invoice' 'List' delete Propertie Action  RunObject and Code in On Push
    // 003 2016-08-11  mr                not necessary Shippment fields deleted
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
    // ---------------------------------------------------------------
    // No. Date        Dev  ToDo         Description
    // ---------------------------------------------------------------
    // 01  2007-11-05  kpk  3072         "Invoice" Menu Button -> New Meu Item "Header" & "Footer" Text
    //                                   "Line" Menu Button - > New Menu Item "Headline" & "Extended Line"
    //                                   New "Document Header" Command button "Header" & "Footer" Text
    // 02  2010-11-18  MR                adaption to KFW (Text Tables changed)
    // 003 2012-07-10  stw  49           Dimensionsmanagement of NAV2013 with DimensionSet
    // 004 2014-11-26  stw  610          Show Job No. & Description
    // 005 2015-08-19  stw  868          Add Name 2 + 3
    // 006 2016-03-07  dde  1132         ECM Bridge
    // 007 2016-03-23  dde  1153         Filter for printing document corrected.
    // 008 2017-08-01  mbr  1668         Renamed actions <Page Posted Purchase Document Text> to
    //                                   "PostedPurchDocBeginningText" and "PostedPurchDocEndingText"
    // 009 2018-09-13  dm   2067         ECM Removed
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
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS146  2020-10-29  DAKO    HIS146       New Field "Customer Reference"

    Caption = 'Posted Purchase Advance Invoice';
    InsertAllowed = false;
    PageType = Document;
    RefreshOnActivate = true;
    SourceTable = "Purch. Inv. Header";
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
                field("Buy-from Vendor No."; "Buy-from Vendor No.")
                {
                    ApplicationArea = KVSAZBase;
                    Editable = false;
                }
                field("Buy-from Vendor Name"; "Buy-from Vendor Name")
                {
                    ApplicationArea = KVSAZBase;
                    Editable = false;
                }
                field("Buy-from Vendor Name 2"; "Buy-from Vendor Name 2")
                {
                    ApplicationArea = KVSAZBase;
                    Editable = false;
                    Importance = Additional;
                }
                field("Buy-from Vendor Name 3"; "Buy-from Vendor Name 3")
                {
                    ApplicationArea = KVSAZBase;
                    Editable = false;
                    Importance = Additional;
                }
                field("Buy-from Address"; "Buy-from Address")
                {
                    ApplicationArea = KVSAZBase;
                    Editable = false;
                }
                field("Buy-from Address 2"; "Buy-from Address 2")
                {
                    ApplicationArea = KVSAZBase;
                    Editable = false;
                }
                field("Buy-from Post Code"; "Buy-from Post Code")
                {
                    ApplicationArea = KVSAZBase;
                    Editable = false;
                }
                field("Buy-from City"; "Buy-from City")
                {
                    ApplicationArea = KVSAZBase;
                    Editable = false;
                }
                field("Buy-from Contact"; "Buy-from Contact")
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
                field("Customer Reference"; "Customer Reference")
                {
                    Description = 'HIS New';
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
                field("Vendor Invoice No."; "Vendor Invoice No.")
                {
                    ApplicationArea = KVSAZBase;
                    Editable = false;
                }
                field("Order Address Code"; "Order Address Code")
                {
                    ApplicationArea = KVSAZBase;
                    Editable = false;
                }
                field("Purchaser Code"; "Purchaser Code")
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
            part(PurchInvLines; "Posted Purch. Adv.Inv. Subf.")
            {
                ApplicationArea = KVSAZBase;
                SubPageLink = "Document No." = FIELD ("No.");
            }
            group(Invoicing)
            {
                Caption = 'Invoicing';
                field("Pay-to Vendor No."; "Pay-to Vendor No.")
                {
                    ApplicationArea = KVSAZBase;
                    Editable = false;
                }
                field("Pay-to Name"; "Pay-to Name")
                {
                    ApplicationArea = KVSAZBase;
                    Editable = false;
                }
                field("Pay-to Name 2"; "Pay-to Name 2")
                {
                    ApplicationArea = KVSAZBase;
                    Editable = false;
                    Importance = Additional;
                }
                field("Pay-to Name 3"; "Pay-to Name 3")
                {
                    ApplicationArea = KVSAZBase;
                    Editable = false;
                    Importance = Additional;
                }
                field("Pay-to Address"; "Pay-to Address")
                {
                    ApplicationArea = KVSAZBase;
                    Editable = false;
                }
                field("Pay-to Address 2"; "Pay-to Address 2")
                {
                    ApplicationArea = KVSAZBase;
                    Editable = false;
                }
                field("Pay-to Post Code"; "Pay-to Post Code")
                {
                    ApplicationArea = KVSAZBase;
                    Editable = false;
                }
                field("Pay-to City"; "Pay-to City")
                {
                    ApplicationArea = KVSAZBase;
                    Editable = false;
                }
                field("Pay-to Contact"; "Pay-to Contact")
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
            }
            group(Shipping)
            {
                Caption = 'Shipping';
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
                    RunObject = Page "Purchase Invoice Statistics";
                    RunPageLink = "No." = FIELD ("No.");
                    ShortCutKey = 'F7';
                }
                action("Co&mments")
                {
                    ApplicationArea = KVSAZBase;
                    Caption = 'Co&mments';
                    Image = ViewComments;
                    RunObject = Page "Purch. Comment Sheet";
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
                separator(Action1140004)
                {
                }
                action(PostedPurchDocBeginningText)
                {
                    ApplicationArea = KVSAZBase;
                    Caption = '&Beginning Text';
                    Image = BeginningText;
                    RunObject = Page "Posted Purchase Document Text";
                    RunPageLink = "Document Type" = CONST (Invoice),
                                  "Document No." = FIELD ("No."),
                                  "Document Line No." = CONST (0),
                                  Position = CONST ("Previous Text");
                }
                action(PostedPurchDocEndingText)
                {
                    ApplicationArea = KVSAZBase;
                    Caption = '&Ending Text';
                    Image = EndingText;
                    RunObject = Page "Posted Purchase Document Text";
                    RunPageLink = "Document Type" = CONST (Invoice),
                                  "Document No." = FIELD ("No."),
                                  "Document Line No." = CONST (0),
                                  Position = CONST ("After Text");
                }
            }
        }
        area(processing)
        {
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
                    // Start PSA007.dde
                    PurchInvHeader := Rec;
                    // Stop PSA007.dde
                    CurrPage.SetSelectionFilter(PurchInvHeader);
                    PurchInvHeader.PrintRecords(true);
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
        FilePlanActive := ECMManagementLoc.ECMActive(DATABASE::"Purch. Inv. Header", 2);
        QueryActive := ECMManagementLoc.ECMActive(DATABASE::"Purch. Inv. Header", 1);
        // STOP ECM001.stw
    end;

    var
        PurchInvHeader: Record "Purch. Inv. Header";
        ChangeExchangeRate: Page "Change Exchange Rate";
        _ECM_: Integer;
        [InDataSet]
        FilePlanActive: Boolean;
        [InDataSet]
        QueryActive: Boolean;
}

