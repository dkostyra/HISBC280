page 67432 "HISPurch.Advance Invoice"
{
    // ----------------------------------------------
    // Kumavision AG : Modul Advance (Anzahlungen)
    // ----------------------------------------------
    // No. Date     Sign   Description
    // ----------------------------------------------
    // 01  14.04.03 AZ.dg  Created
    // 02  28.04.03 az.mr  Globals resorted
    //                     Form for Adv-PlaningEntries changed
    // 03  26.01.05 az.mz  Update 4.00
    // 04  13.07.07 az.mz  Update 5.00 (Approves insert / Delete getPhaseTaskStep
    // 05  16.07.08 az.mz  Problems with change sort of field sourceTpye in Planningentries
    // 06  28.01.08 az.mz  Testfield in GetPlanEntries of field Price incl. VAT
    // 07  24.07.08 az.mz  Advancefilter as Globalfilter
    // 08  28.10.08 az.mz  insert VAt Bus.Posting Gr. in Reg. Invoice
    // 09  14.01.09 az.mz  Button 'Invoice' 'List' change Propertie Action form LookupForm to RunObject
    // 10  28.04.09 mz 1062 Button 'Invoice' 'List' delete Propertie Action  RunObject and Code in On Push
    // 11  30.11.10 mr     New Selection for RTC in Action "Get Plan Entry"
    // 12  20.01.14 mz     Clear of page in get plan Entry
    // 013 21.03.16 mr     PromotedActionCategoriesML
    // 014 2016-08-11  mr                not necessary Shippment fields deleted
    // 015 2017-01-10  mr                Design to NAV2017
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
    // rd
    // stw  Stephan Weidmann
    // ---------------------------------------------------------------
    // No. Date        Dev  ToDo         Description
    // ---------------------------------------------------------------
    // 01  2006-10-24  mr                Transfer JobNo, WP, Phase, Task, Step from PlanEntry
    // 02  2007-11-05  kpk  3072         "Invoice" Menu Button -> New Meu Item "Header" & "Footer" Text
    //                                   "Line" Menu Button - > New Menu Item "Headline" & "Extended Line"
    //                                   New "Document Header" Command button "Header" & "Footer" Text
    // 03  2009-03-20  rd   4186         New MenuItems added in functions Evaluate Subtotals and Position Numbering
    // 04  2010-11-18  MR                adaption to KFW (Text Tables changed)
    // 005 2012-07-10  stw  49           Dimensionsmanagement of NAV2013 with DimensionSet
    // 006 2014-11-26  stw  610          Show Job No. & Description
    // 007 2015-03-12  mr   722          Name 2 .. 4 fields inserted
    // 008 2015-08-19  stw  868          Delete Name4 Fields and Decrease Addr Array from 11 to 10
    // 009 2016-03-07  dde  1132         ECM Bridge
    // 010 2017-01-16  josc 1393         rebuild page for new Pagedesign in nav2017
    // 011 2017-08-01  mbr  1668         Renamed actions <Page Purchase Document Text> to
    //                                   "PurchDocBeginningText" and "PurchDocEndingText"
    // 012 2018-09-13  dm   2067         ECM Removed
    // 013 2019-01-28  dm   2159         Upgrade to BC CU2
    //                                   - Deleted Sanction Check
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
    // 001 HIS174  2021-01-22  DAKO    200043145    New Field "Gen. Bus. Posting Group"
    // 002 HIS     2021-11-10  DAKO    (dde 1132)   ECM Bridge

    Caption = 'Purch.Advance Invoice';
    PageType = Document;
    PromotedActionCategories = 'New,Process,Report,Approve';
    RefreshOnActivate = true;
    SourceTable = "Purchase Header";
    SourceTableView = WHERE ("Document Type" = FILTER (Invoice));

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
                field("Buy-from Vendor Name"; "Buy-from Vendor Name")
                {
                    ApplicationArea = KVSAZBase;
                    Caption = 'Vendor';

                    trigger OnValidate()
                    begin
                        // start psa010.josc
                        if GetFilter("Buy-from Vendor No.") = xRec."Buy-from Vendor No." then
                            if "Buy-from Vendor No." <> xRec."Buy-from Vendor No." then
                                SetRange("Buy-from Vendor No.");
                        CurrPage.Update;
                        // stop psa010.josc
                    end;
                }
                group("Buy-from")
                {
                    Caption = 'Buy-from';
                    field("Buy-from Vendor Name 2"; "Buy-from Vendor Name 2")
                    {
                        ApplicationArea = KVSAZBase;
                        Caption = 'Name 2';
                        Importance = Additional;
                    }
                    field("Buy-from Vendor Name 3"; "Buy-from Vendor Name 3")
                    {
                        ApplicationArea = KVSAZBase;
                        Caption = 'Name 3';
                        Importance = Additional;
                    }
                    field("Buy-from Address"; "Buy-from Address")
                    {
                        ApplicationArea = KVSAZBase;
                        Caption = 'Address';
                        Importance = Additional;
                    }
                    field("Buy-from Address 2"; "Buy-from Address 2")
                    {
                        ApplicationArea = KVSAZBase;
                        Caption = 'Address 2';
                        Importance = Additional;
                    }
                    field("Buy-from Post Code"; "Buy-from Post Code")
                    {
                        ApplicationArea = KVSAZBase;
                        Caption = 'Post Code';
                        Importance = Additional;
                    }
                    field("Buy-from City"; "Buy-from City")
                    {
                        ApplicationArea = KVSAZBase;
                        Caption = 'City';
                        Importance = Additional;
                    }
                    field("Buy-from Country/Region Code"; "Buy-from Country/Region Code")
                    {
                        ApplicationArea = KVSAZBase;
                        Caption = 'Country/Region';
                        Importance = Additional;
                    }
                }
                field("Buy-from Contact"; "Buy-from Contact")
                {
                    ApplicationArea = KVSAZBase;
                    Caption = 'Contact';
                }
                field("Document Date"; "Document Date")
                {
                    ApplicationArea = KVSAZBase;
                    Importance = Additional;
                }
                field("Posting Date"; "Posting Date")
                {
                    ApplicationArea = KVSAZBase;
                }
                field("Vendor Invoice No."; "Vendor Invoice No.")
                {
                    ApplicationArea = KVSAZBase;
                }
                field("Purchaser Code"; "Purchaser Code")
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
                field("Adv. Source Type"; "Adv. Source Type")
                {
                    ApplicationArea = KVSAZBase;
                }
                field("Adv. Source No."; "Adv. Source No.")
                {
                    ApplicationArea = KVSAZBase;
                }
                field(Status; Status)
                {
                    ApplicationArea = KVSAZBase;
                }
            }
            part(PurchLines; "Purch.Advance Invoice Subform")
            {
                ApplicationArea = KVSAZBase;
                SubPageLink = "Document No." = FIELD ("No.");
            }
            group("Invoice Details")
            {
                Caption = 'Invoice Details';
                field("Currency Code"; "Currency Code")
                {
                    ApplicationArea = KVSAZBase;
                    Importance = Promoted;
                    ToolTip = 'Specifies the currency code for amounts on the purchase lines.';

                    trigger OnAssistEdit()
                    begin
                        Clear(ChangeExchangeRate);
                        if "Posting Date" <> 0D then
                            ChangeExchangeRate.SetParameter("Currency Code", "Currency Factor", "Posting Date")
                        else
                            ChangeExchangeRate.SetParameter("Currency Code", "Currency Factor", WorkDate);
                        if ChangeExchangeRate.RunModal = ACTION::OK then begin
                            Validate("Currency Factor", ChangeExchangeRate.GetParameter);
                            CurrPage.Update;
                        end;
                        Clear(ChangeExchangeRate);
                    end;

                    trigger OnValidate()
                    begin
                        CurrPage.Update;
                        //PurchCalcDiscByType.ApplyDefaultInvoiceDiscount(0,Rec);
                    end;
                }
                field("Expected Receipt Date"; "Expected Receipt Date")
                {
                    ApplicationArea = KVSAZBase;
                    Importance = Promoted;
                    ToolTip = 'Specifies the date you expect to receive the items on the purchase document.';
                }
                field("Prices Including VAT"; "Prices Including VAT")
                {
                    ApplicationArea = KVSAZBase;
                    ToolTip = 'Specifies whether the unit price on the line should be displayed including or excluding VAT.';

                    trigger OnValidate()
                    begin
                        PricesIncludingVATOnAfterValid;
                    end;
                }
                field("Gen. Bus. Posting Group"; "Gen. Bus. Posting Group")
                {
                    Description = 'HIS New';
                }
                field("VAT Bus. Posting Group"; "VAT Bus. Posting Group")
                {
                    ApplicationArea = KVSAZBase;
                    ToolTip = 'Specifies the vendor''s VAT specification to link transactions made for this vendor with the appropriate general ledger account according to the VAT posting setup.';

                    trigger OnValidate()
                    var
                        ApplicationAreaSetup: Record "Application Area Setup";
                    begin
                        CurrPage.Update;

                        //IF ApplicationAreaSetup.IsFoundationEnabled THEN
                        //PurchCalcDiscByType.ApplyDefaultInvoiceDiscount(0,Rec);
                    end;
                }
                field("Payment Terms Code"; "Payment Terms Code")
                {
                    ApplicationArea = KVSAZBase;
                    Importance = Promoted;
                    ToolTip = 'Specifies a formula that calculates the payment due date, payment discount date, and payment discount amount on the purchase document.';
                }
                field("Payment Method Code"; "Payment Method Code")
                {
                    ApplicationArea = KVSAZBase;
                    Importance = Additional;
                    ToolTip = 'Specifies how payment for the purchase document must be submitted, such as bank transfer or check.';
                }
                field("Transaction Type"; "Transaction Type")
                {
                    ApplicationArea = KVSAZBase;
                    ToolTip = 'Specifies the number for the transaction type, for the purpose of reporting to INTRASTAT.';
                }
                field("Shortcut Dimension 1 Code"; "Shortcut Dimension 1 Code")
                {
                    ApplicationArea = KVSAZBase;
                    ToolTip = 'Specifies the dimension value code associated with the purchase header.';

                    trigger OnValidate()
                    begin
                        ShortcutDimension1CodeOnAfterV;
                    end;
                }
                field("Shortcut Dimension 2 Code"; "Shortcut Dimension 2 Code")
                {
                    ApplicationArea = KVSAZBase;
                    ToolTip = 'Specifies the dimension value code associated with the purchase header.';

                    trigger OnValidate()
                    begin
                        ShortcutDimension2CodeOnAfterV;
                    end;
                }
                field("Payment Discount %"; "Payment Discount %")
                {
                    ApplicationArea = KVSAZBase;
                    ToolTip = 'Specifies the payment discount percent granted if payment is made on or before the date in the Pmt. Discount Date field.';
                }
                field("Pmt. Discount Date"; "Pmt. Discount Date")
                {
                    ApplicationArea = KVSAZBase;
                    Importance = Additional;
                    ToolTip = 'Specifies the last date on which you can pay the invoice and still receive a payment discount.';
                }
                field("Location Code"; "Location Code")
                {
                    ApplicationArea = KVSAZBase;
                    Importance = Additional;
                    ToolTip = 'Specifies a code for the location where you want the items to be placed when they are received.';
                }
                field("Shipment Method Code"; "Shipment Method Code")
                {
                    ApplicationArea = KVSAZBase;
                    Importance = Additional;
                    ToolTip = 'Specifies the code that represents the shipment method for this purchase.';
                }
                field("Payment Reference"; "Payment Reference")
                {
                    ApplicationArea = KVSAZBase;
                    Importance = Additional;
                    ToolTip = 'Identifies the payment of the purchase invoice.';
                }
                field("Creditor No."; "Creditor No.")
                {
                    ApplicationArea = KVSAZBase;
                    Importance = Additional;
                    ToolTip = 'Identifies the vendor who sent the purchase invoice.';
                }
                field("On Hold"; "On Hold")
                {
                    ApplicationArea = KVSAZBase;
                    Importance = Additional;
                    ToolTip = 'Specifies if the posted invoice will be included in the payment suggestion.';
                }
            }
            group("Shipping and Payment")
            {
                Caption = 'Shipping and Payment';
                group("Ship-to")
                {
                    Caption = 'Ship-to';
                    field("Order Address Code"; "Order Address Code")
                    {
                        ApplicationArea = KVSAZBase;
                        Caption = 'Code';
                        Importance = Additional;
                        ToolTip = 'Specifies the order address code linked to the relevant vendor''s order address.';
                    }
                    field("Ship-to Name"; "Ship-to Name")
                    {
                        ApplicationArea = KVSAZBase;
                        Caption = 'Name';
                        Importance = Additional;
                        ToolTip = 'Specifies the name of the company at the address to which you want the items in the purchase order to be shipped.';
                    }
                    field("Ship-to Name 2"; "Ship-to Name 2")
                    {
                        ApplicationArea = KVSAZBase;
                        Caption = 'Name 2';
                        Importance = Additional;
                    }
                    field("Ship-to Name 3"; "Ship-to Name 3")
                    {
                        ApplicationArea = KVSAZBase;
                        Caption = 'Name 3';
                        Importance = Additional;
                    }
                    field("Ship-to Address"; "Ship-to Address")
                    {
                        ApplicationArea = KVSAZBase;
                        Caption = 'Address';
                        Importance = Additional;
                        ToolTip = 'Specifies the address that you want the items in the purchase order to be shipped to.';
                    }
                    field("Ship-to Address 2"; "Ship-to Address 2")
                    {
                        ApplicationArea = KVSAZBase;
                        Caption = 'Address 2';
                        Importance = Additional;
                        ToolTip = 'Specifies additional address information.';
                    }
                    field("Ship-to Post Code"; "Ship-to Post Code")
                    {
                        ApplicationArea = KVSAZBase;
                        Caption = 'Post Code';
                        Importance = Additional;
                        ToolTip = 'Specifies the postal code.';
                    }
                    field("Ship-to City"; "Ship-to City")
                    {
                        ApplicationArea = KVSAZBase;
                        Caption = 'City';
                        Importance = Additional;
                        ToolTip = 'Specifies the city the items in the purchase order will be shipped to.';
                    }
                    field("Ship-to Country/Region Code"; "Ship-to Country/Region Code")
                    {
                        ApplicationArea = KVSAZBase;
                        Caption = 'Country/Region';
                        Importance = Additional;
                        ToolTip = 'Specifies the country/region code.';
                    }
                    field("Ship-to Contact"; "Ship-to Contact")
                    {
                        ApplicationArea = KVSAZBase;
                        Caption = 'Contact';
                        Importance = Additional;
                        ToolTip = 'Specifies the name of a contact person for the address where the items in the purchase order should be shipped.';
                    }
                }
                group("Pay-to")
                {
                    Caption = 'Pay-to';
                    field("Pay-to Name"; "Pay-to Name")
                    {
                        ApplicationArea = KVSAZBase;
                        Caption = 'Name';
                        Importance = Promoted;
                        NotBlank = true;
                        ToolTip = 'Specifies the name of the vendor sending the invoice.';

                        trigger OnValidate()
                        var
                            ApplicationAreaSetup: Record "Application Area Setup";
                        begin
                            if GetFilter("Pay-to Vendor No.") = xRec."Pay-to Vendor No." then
                                if "Pay-to Vendor No." <> xRec."Pay-to Vendor No." then
                                    SetRange("Pay-to Vendor No.");

                            //IF ApplicationAreaSetup.IsFoundationEnabled THEN
                            //PurchCalcDiscByType.ApplyDefaultInvoiceDiscount(0,Rec);

                            CurrPage.Update;
                        end;
                    }
                    field("Pay-to Name 2"; "Pay-to Name 2")
                    {
                        ApplicationArea = KVSAZBase;
                        Caption = 'Name 2';
                        Importance = Additional;
                    }
                    field("Pay-to Name 3"; "Pay-to Name 3")
                    {
                        ApplicationArea = KVSAZBase;
                        Caption = 'Name 3';
                        Importance = Additional;
                    }
                    field("Pay-to Address"; "Pay-to Address")
                    {
                        ApplicationArea = KVSAZBase;
                        Caption = 'Address';
                        Importance = Additional;
                        ToolTip = 'Specifies the address of the vendor sending the invoice.';
                    }
                    field("Pay-to Address 2"; "Pay-to Address 2")
                    {
                        ApplicationArea = KVSAZBase;
                        Caption = 'Address 2';
                        Importance = Additional;
                        ToolTip = 'Specifies additional address information.';
                    }
                    field("Pay-to Post Code"; "Pay-to Post Code")
                    {
                        ApplicationArea = KVSAZBase;
                        Caption = 'Post Code';
                        Importance = Additional;
                        ToolTip = 'Specifies the postal code.';
                    }
                    field("Pay-to City"; "Pay-to City")
                    {
                        ApplicationArea = KVSAZBase;
                        Caption = 'City';
                        Importance = Additional;
                        ToolTip = 'Specifies the city of the vendor sending the invoice.';
                    }
                    field("Pay-to Country/Region Code"; "Pay-to Country/Region Code")
                    {
                        ApplicationArea = KVSAZBase;
                        Caption = 'Country/Region';
                        Importance = Additional;
                        ToolTip = 'Specifies the country/region code.';
                    }
                    field("Pay-to Contact No."; "Pay-to Contact No.")
                    {
                        ApplicationArea = KVSAZBase;
                        Caption = 'Contact No.';
                        Importance = Additional;
                        ToolTip = 'Specifies the number of the contact who sends the invoice.';
                    }
                    field("Pay-to Contact"; "Pay-to Contact")
                    {
                        ApplicationArea = KVSAZBase;
                        Caption = 'Contact';
                        Importance = Additional;
                        ToolTip = 'Specifies the name of the person to contact about an invoice from this vendor.';
                    }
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
            part(Control1906354007; "Approval FactBox")
            {
                ApplicationArea = KVSAZBase;
                SubPageLink = "Table ID" = CONST (38),
                              "Document Type" = FIELD ("Document Type"),
                              "Document No." = FIELD ("No."),
                              Status = CONST (Open);
                Visible = false;
            }
            part(Control1901138007; "Vendor Details FactBox")
            {
                ApplicationArea = KVSAZBase;
                SubPageLink = "No." = FIELD ("Buy-from Vendor No.");
                Visible = false;
            }
            part(Control1904651607; "Vendor Statistics FactBox")
            {
                ApplicationArea = KVSAZBase;
                SubPageLink = "No." = FIELD ("Buy-from Vendor No.");
                Visible = true;
            }
            part(Control1903435607; "Vendor Hist. Buy-from FactBox")
            {
                ApplicationArea = KVSAZBase;
                SubPageLink = "No." = FIELD ("Buy-from Vendor No.");
                Visible = true;
            }
            part(Control1906949207; "Vendor Hist. Pay-to FactBox")
            {
                ApplicationArea = KVSAZBase;
                SubPageLink = "No." = FIELD ("Pay-to Vendor No.");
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
                    ShortCutKey = 'F7';

                    trigger OnAction()
                    begin
                        PurchSetup.Get;
                        if PurchSetup."Calc. Inv. Discount" then begin
                            CurrPage.PurchLines.PAGE.CalcInvDisc;
                            Commit;
                        end;
                        PAGE.RunModal(PAGE::"Purchase Statistics", Rec);
                    end;
                }
                action(Card)
                {
                    ApplicationArea = KVSAZBase;
                    Caption = 'Card';
                    Image = EditLines;
                    RunObject = Page "Vendor Card";
                    RunPageLink = "No." = FIELD ("Buy-from Vendor No.");
                    ShortCutKey = 'Shift+F7';
                }
                action("Co&mments")
                {
                    ApplicationArea = KVSAZBase;
                    Caption = 'Co&mments';
                    Image = ViewComments;
                    RunObject = Page "Purch. Comment Sheet";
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
                        // START PSA005.stw
                        ShowDocDim;
                        // STOP PSA005.stw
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
                        ApprovalEntries.Setfilters(DATABASE::"Purchase Header", "Document Type", "No.");
                        ApprovalEntries.Run;
                    end;
                }
                separator(Action1140018)
                {
                }
                action(PurchDocBeginningText)
                {
                    ApplicationArea = KVSAZBase;
                    Caption = '&Beginning Text';
                    Image = BeginningText;
                    RunObject = Page "Purchase Document Text";
                    RunPageLink = "Document Type" = FIELD ("Document Type"),
                                  "Document No." = FIELD ("No."),
                                  "Document Line No." = CONST (0),
                                  Position = CONST ("Previous Text");
                }
                action(PurchDocEndingText)
                {
                    ApplicationArea = KVSAZBase;
                    Caption = '&Ending Text';
                    Image = EndingText;
                    RunObject = Page "Purchase Document Text";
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
                separator(Action1140006)
                {
                }
                action("Copy Document")
                {
                    ApplicationArea = KVSAZBase;
                    Caption = 'Copy Document';
                    Ellipsis = true;
                    Image = CopyDocument;

                    trigger OnAction()
                    begin
                        CopyPurchDoc.SetPurchHeader(Rec);
                        CopyPurchDoc.RunModal;
                        Clear(CopyPurchDoc);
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
                        ApprovalsMgmt.ApproveRecordApprovalRequest(RecordId)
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
                        ApprovalsMgmt.RejectRecordApprovalRequest(RecordId)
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
                        ApprovalsMgmt.DelegateRecordApprovalRequest(RecordId)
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
                    RunPageLink = "Table ID" = CONST (38),
                                  "Document Type" = FIELD ("Document Type"),
                                  "Document No." = FIELD ("No.");
                }
                separator(Action1140005)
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
                        ReleasePurchDoc: Codeunit "Release Purchase Document";
                    begin
                        ReleasePurchDoc.PerformManualRelease(Rec);
                    end;
                }
                action("Re&open")
                {
                    ApplicationArea = KVSAZBase;
                    Caption = 'Re&open';
                    Image = ReOpen;

                    trigger OnAction()
                    var
                        ReleasePurchDoc: Codeunit "Release Purchase Document";
                    begin
                        ReleasePurchDoc.PerformManualReopen(Rec);
                    end;
                }
                separator(Action63)
                {
                }
                action("Get Planning Entry")
                {
                    ApplicationArea = KVSAZBase;
                    Caption = 'Get Planning Entry';
                    Image = GetEntries;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        // Start psa11.mr + az12.mz
                        if "Adv. Source No." = '' then
                            Error(Text67420);

                        if (Advance) and
                          ("Advance Document Type" = "Advance Document Type"::AdvInvoice) and
                          ("Adv. Source No." <> '')
                        then begin
                            AdvancePlanEntry.Reset;
                            AdvancePlanEntry.SetCurrentKey("Source Type", "Source No.", "Source Line No.", "Planing Type");
                            case "Adv. Source Type" of
                                "Adv. Source Type"::Purchase:
                                    begin
                                        AdvancePlanEntry.SetRange("Source Type", AdvancePlanEntry."Source Type"::Purchase);
                                    end;
                            end;
                            AdvancePlanEntry.SetRange("Source No.", "Adv. Source No.");
                            if AdvancePlanEntry.FindFirst then begin
                                Clear(ChooseAdvancePlanEntry);
                                ChooseAdvancePlanEntry.SetTableView(AdvancePlanEntry);
                                ChooseAdvancePlanEntry.DefPurchHeader(Rec);
                                ChooseAdvancePlanEntry.LookupMode(true);
                                ChooseAdvancePlanEntry.RunModal;
                            end;
                        end;
                        // Stop psa11.mr + az12.mz
                    end;
                }
                separator(Action5025850)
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
                        PurchaseLib.EvaluatePurchaseLine(Rec, false);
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
                        PurchaseLib.EvaluatePurchaseLine(Rec, true);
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
                        ReportPrint.PrintPurchHeader(Rec);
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
                        Post(CODEUNIT::"Purch.-Post (Yes/No)");
                    end;
                }
                action("Preview")
                {
                    ApplicationArea = KVSAZBase;
                    Caption = 'Preview Posting';
                    Image = ViewPostedOrder;

                    trigger OnAction()
                    var
                        PurchPostYesNo: Codeunit "Purch.-Post (Yes/No)";
                    begin
                        PurchPostYesNo.Preview(Rec);
                    end;
                }
                action(TestReport)
                {
                    ApplicationArea = KVSAZBase;
                    Caption = 'Test Report';
                    Ellipsis = true;
                    Image = TestReport;

                    trigger OnAction()
                    begin
                        ReportPrint.PrintPurchHeader(Rec);
                    end;
                }
                action(PostAndPrint)
                {
                    ApplicationArea = KVSAZBase;
                    Caption = 'Post and &Print';
                    Image = PostPrint;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    ShortCutKey = 'Shift+F9';

                    trigger OnAction()
                    begin
                        Post(CODEUNIT::"Purch.-Post + Print");
                    end;
                }
                action(PostBatch)
                {
                    ApplicationArea = KVSAZBase;
                    Caption = 'Post &Batch';
                    Ellipsis = true;
                    Image = PostBatch;

                    trigger OnAction()
                    begin
                        REPORT.RunModal(REPORT::"Batch Post Purchase Invoices", true, true, Rec);
                        CurrPage.Update(false);
                    end;
                }
                action(RemoveFromJobQueue)
                {
                    ApplicationArea = KVSAZBase;
                    Caption = 'Remove From Job Queue';
                    Image = RemoveLine;
                    Visible = "Job Queue Status" = "Job Queue Status"::"Scheduled For Posting";

                    trigger OnAction()
                    begin
                        CancelBackgroundPosting;
                    end;
                }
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
        "Responsibility Center" := UserMgt.GetPurchasesFilter();
        // start az07.mz
        Advance := true;
        "Advance Document Type" := "Advance Document Type"::AdvInvoice;
        // stop az07.mz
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
        if UserMgt.GetPurchasesFilter() <> '' then begin
            FilterGroup(2);
            SetRange("Responsibility Center", UserMgt.GetPurchasesFilter());
            FilterGroup(0);
        end;
        // start az07.mz
        FilterGroup(2);
        SetRange(Advance, true);
        SetRange("Advance Document Type", "Advance Document Type"::AdvInvoice);
        FilterGroup(0);
        // stop az07.mz

        // START ECM001.stw
        FilePlanActive := ECMManagementLoc.ECMActive(DATABASE::"Purchase Header", 2);
        QueryActive := ECMManagementLoc.ECMActive(DATABASE::"Purchase Header", 1);
        // STOP ECM001.stw
    end;

    var
        PurchSetup: Record "Purchases & Payables Setup";
        AdvancePlanEntry: Record "Advance Planning Entry";
        ChangeExchangeRate: Page "Change Exchange Rate";
        ChooseAdvancePlanEntry: Page "Purch. Advance Planning Entr.";
        CopyPurchDoc: Report "Copy Purchase Document";
        MoveNegPurchLines: Report "Move Negative Purchase Lines";
        ReportPrint: Codeunit "Test Report-Print";
        UserMgt: Codeunit "User Setup Management";
        TotalUnitPrice: Decimal;
        PrePreMgtDocument: Boolean;
        Text67420: Label 'You have to be insert a Source No..';
        _FCYPSA_: Boolean;
        PurchaseLib: Codeunit "Purchase Lib";
        _PSA_: Boolean;
        GeneralLib_: Codeunit "General Lib";
        DocNoVisible: Boolean;
        C_KFW_ReleaseSanctionCheckFailedErr: Label 'Due to sanction check results, the document cannot be released.';
        _ECM_: Integer;
        [InDataSet]
        FilePlanActive: Boolean;
        [InDataSet]
        QueryActive: Boolean;

    local procedure BuyfromVendorNoOnAfterValidate()
    begin
        CurrPage.Update;
    end;

    local procedure PaytoVendorNoOnAfterValidate()
    begin
        CurrPage.Update;
    end;

    local procedure ShortcutDimension1CodeOnAfterV()
    begin
        CurrPage.PurchLines.PAGE.UpdateForm(true);
    end;

    local procedure ShortcutDimension2CodeOnAfterV()
    begin
        CurrPage.PurchLines.PAGE.UpdateForm(true);
    end;

    local procedure PricesIncludingVATOnAfterValid()
    begin
        CurrPage.Update;
    end;

    local procedure Post(PostingCodeunitID: Integer)
    begin
        SendToPosting(PostingCodeunitID);
        if "Job Queue Status" = "Job Queue Status"::"Scheduled for Posting" then
            CurrPage.Close;
        CurrPage.Update(false);
    end;
}

