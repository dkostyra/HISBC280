page 67422 "HISSales Advance Invoice"
{
    // ----------------------------------------------
    // Kumavision AG : Modul Advance (Anzahlungen)
    // ----------------------------------------------
    // No. Date     Sign   Description
    // ----------------------------------------------
    // 01  04.04.03 AZ.mf  Created
    //                     New MenuItem -> "Get Plan Entry"
    //                     New Function -> TransferAdvanceToSalesLine
    // 02  28.04.03 az.mr  Globals resorted
    // 03  26.01.05 az.mz  Update 4.00 (infoCust)
    // 04  05.01.07 az.mz  Update 4.00.03 (new parameter)
    // 05  12.07.07 az.mz  Update 5.00 ( delete 'Get Phase/Task/Step' / Insert Approvement)
    // 06  16.08.07 az.mz  Change of sort of field Source Type in Planning entries
    // 07  28.01.08 az.mz  Testfield in GetPlanEntries of field Price incl. VAT
    // 08  24.07.08 az.mz  Advancefilter in Filtergroup
    // 09  28.10.08 az.mz  insert field VAT Bus. Posting Gr. in reg invoice
    // 10  14.01.09 az.mz  Button 'Invoice' 'List' change Propertie Action form LookupForm to RunObject
    // 11  28.04.09 mz     1062 Button 'Invoice' 'List' delete Propertie Action  RunObject and Code in On Push
    // 12  30.11.10 mr     New Selection for RTC in Action "Get Plan Entry"
    // 13  20.01.14 mz     Clear of pages in GetPlanentries
    // 014 21.03.16 mr     PromotedActionCategoriesML
    // 015 2016-08-11  mr                not necessary Shippment fields deleted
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
    // josc Johannes Scheffold
    // ---------------------------------------------------------------
    // No. Date        Dev  ToDo         Description
    // ---------------------------------------------------------------
    // 01  2005-07-17  mr                MenuItem: GetWorkPaket
    //                                   Transfer WP etc.
    // 02  2007-11-05  kpk  3072         "Invoice" Menu Button -> New Meu Item "Header" & "Footer" Text
    //                                   "Line" Menu Button - > New Menu Item "Headline" & "Extended Line"
    //                                   New "Document Header" Command button "Header" & "Footer" Text
    // 03  2009-03-17  rd   3186         new menuitems added in functions Po&sition Numbering,E&valuate Subtotals
    // 04  2010-11-18  MR                adaption to KFW (Text Tables changed)
    // 005 2014-11-25  stw  610          Show Job Description + Job No.
    // 006 2015-03-12  mr   722          Name 2 .. 4 fields inserted
    // 007 2015-08-19  stw  868          Delete Name4 Fields and Decrease Addr Array from 11 to 10
    // 008 2016-02-16  stw  1097         Show "Bill-to Code"
    // 009 2016-03-07  dde  1132         ECM Bridge
    // 010 2016-12-27  josc 1393         rebuild page for new Pagedesign in nav2017
    // 011 2017-07-31  mbr  1668         Renamed actions <Page Sales Document Text> to
    //                                   "SalesDocBeginningText" and "SalesDocEndingText"
    // 012 2018-07-31  mr                "Ship-to Contact No."
    // 013 2018-09-13  dm   2067         ECM Removed
    // 014 2019-01-28  dm   2159         Upgrade to BC CU2
    //                                   - Deleted Sanction Check
    // 
    // ---------------------------------------------------------------
    // KUMAVISION AG
    // Module : KUMAVISION framework (KFW)
    // ---------------------------------------------------------------
    // No. Date        Dev  ToDo         Description
    // ---------------------------------------------------------------
    // 001 2016-09-29  mz   1319         Copy SanctionCheck from page 43
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-29  stw     67           Field Posting Description added
    //                         710          Print ProformaInvoice added
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GMBH
    // ---------------------------------------------------------------
    // No. Date        Dev  ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-10  DAKO (dde 1132)   ECM Bridge
    // 002 2022-09-05  DAKO              New Fields "Efficiency Period", "Your Reference"
    // 003 2023-12-20  DAKO              New Field "Company Location Code"

    Caption = 'Sales Advance Invoice';
    PageType = Document;
    PromotedActionCategories = 'New,Process,Report,Approve,Release,Posting,Prepare,Invoice,Request Approval';
    RefreshOnActivate = true;
    SourceTable = "Sales Header";
    SourceTableView = WHERE ("Document Type" = FILTER (Invoice),
                            Advance = FILTER (true),
                            "Advance Document Type" = FILTER (AdvInvoice));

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
                field("<Sell-to Customer Name>"; "Sell-to Customer Name")
                {
                    ApplicationArea = KVSAZBase;
                    Caption = 'Customer';
                    Importance = Promoted;
                    NotBlank = true;
                    ShowMandatory = true;
                    ToolTip = 'Specifies the name of the customer who will receive the products and be billed by default.';

                    trigger OnValidate()
                    begin
                        if GetFilter("Sell-to Customer No.") = xRec."Sell-to Customer No." then
                            if "Sell-to Customer No." <> xRec."Sell-to Customer No." then
                                SetRange("Sell-to Customer No.");


                        CurrPage.Update;
                    end;
                }
                group("Sell-to")
                {
                    Caption = 'Sell-to';
                    field("Sell-to Customer Name 2"; "Sell-to Customer Name 2")
                    {
                        ApplicationArea = KVSAZBase;
                        Caption = 'Customer Name 2';
                        Importance = Additional;
                    }
                    field("Sell-to Customer Name 3"; "Sell-to Customer Name 3")
                    {
                        ApplicationArea = KVSAZBase;
                        Caption = 'Customer Name 3';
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
                field("Your Reference"; "Your Reference")
                {
                }
                field("Posting Description"; "Posting Description")
                {
                    Description = 'KVS New';
                }
                field("External Document No."; "External Document No.")
                {
                    ApplicationArea = KVSAZBase;
                }
                field("Efficiency Period"; "Efficiency Period")
                {
                }
                field("Salesperson Code"; "Salesperson Code")
                {
                    ApplicationArea = KVSAZBase;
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
                field("Responsibility Center"; "Responsibility Center")
                {
                    ApplicationArea = KVSAZBase;
                }
            }
            part(SalesLines; "Sales Advance Invoice Subform")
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
                field("Due Date"; "Due Date")
                {
                    ApplicationArea = KVSAZBase;
                }
                field("Prices Including VAT"; "Prices Including VAT")
                {
                    ApplicationArea = KVSAZBase;

                    trigger OnValidate()
                    begin
                        PricesIncludingVATOnAfterValid;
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
                field("Transaction Type"; "Transaction Type")
                {
                    ApplicationArea = KVSAZBase;
                }
                field("Shortcut Dimension 1 Code"; "Shortcut Dimension 1 Code")
                {
                    ApplicationArea = KVSAZBase;

                    trigger OnValidate()
                    begin
                        ShortcutDimension1CodeOnAfterV;
                    end;
                }
                field("Shortcut Dimension 2 Code"; "Shortcut Dimension 2 Code")
                {
                    ApplicationArea = KVSAZBase;

                    trigger OnValidate()
                    begin
                        ShortcutDimension2CodeOnAfterV;
                    end;
                }
                field("Payment Discount %"; "Payment Discount %")
                {
                    ApplicationArea = KVSAZBase;
                }
                field("Pmt. Discount Date"; "Pmt. Discount Date")
                {
                    ApplicationArea = KVSAZBase;
                }
                field("Payment Method Code"; "Payment Method Code")
                {
                    ApplicationArea = KVSAZBase;
                }
                field("Company Location Code"; "Company Location Code")
                {
                }
            }
            group("Shipping and Billing")
            {
                Caption = 'Shipping and Billing';
                Enabled = "Sell-to Customer No." <> '';
                group(Control5025881)
                {
                    ShowCaption = false;
                    group(Control5025880)
                    {
                        ShowCaption = false;
                        field(ShippingOptions; ShipToOptions)
                        {
                            ApplicationArea = KVSAZBase;
                            Caption = 'Ship-to';
                            ToolTip = 'Specifies the address that the products on the sales document are shipped to. Default (Sell-to Address): The same as the customer''s sell-to address. Alternate Ship-to Address: One of the customer''s alternate ship-to addresses. Custom Address: Any ship-to address that you specify in the fields below.';

                            trigger OnValidate()
                            var
                                ShipToAddress: Record "Ship-to Address";
                                ShipToAddressList: Page "Ship-to Address List";
                            begin
                                case ShipToOptions of
                                    ShipToOptions::"Default (Sell-to Address)":
                                        begin
                                            Validate("Ship-to Code", '');
                                            CopySellToAddressToShipToAddress;
                                        end;
                                    ShipToOptions::"Alternate Shipping Address":
                                        begin
                                            ShipToAddress.SetRange("Customer No.", "Sell-to Customer No.");
                                            ShipToAddressList.LookupMode := true;
                                            ShipToAddressList.SetTableView(ShipToAddress);

                                            if ShipToAddressList.RunModal = ACTION::LookupOK then begin
                                                ShipToAddressList.GetRecord(ShipToAddress);
                                                Validate("Ship-to Code", ShipToAddress.Code);
                                            end else
                                                ShipToOptions := ShipToOptions::"Custom Address";
                                        end;
                                    ShipToOptions::"Custom Address":
                                        Validate("Ship-to Code", '');
                                end;
                            end;
                        }
                        group(Control5025883)
                        {
                            ShowCaption = false;
                            Visible = NOT (ShipToOptions = ShipToOptions::"Default (Sell-to Address)");
                            field("Ship-to Code"; "Ship-to Code")
                            {
                                ApplicationArea = KVSAZBase;
                                Caption = 'Code';
                            }
                            field("Ship-to Contact No."; "Ship-to Contact No.")
                            {
                                ApplicationArea = KVSAZBase;
                                Editable = ShipToOptions = ShipToOptions::"Custom Address";
                            }
                            field("Ship-to Name"; "Ship-to Name")
                            {
                                ApplicationArea = KVSAZBase;
                                Caption = 'Name';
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
                            }
                            field("Ship-to Address 2"; "Ship-to Address 2")
                            {
                                ApplicationArea = KVSAZBase;
                                Caption = 'Address 2';
                            }
                            field("Ship-to Post Code"; "Ship-to Post Code")
                            {
                                ApplicationArea = KVSAZBase;
                                Caption = 'Post Code';
                            }
                            field("Ship-to City"; "Ship-to City")
                            {
                                ApplicationArea = KVSAZBase;
                                Caption = 'City';
                            }
                            field("Ship-to Country/Region Code"; "Ship-to Country/Region Code")
                            {
                                ApplicationArea = KVSAZBase;
                                Caption = 'Country/Region';
                                Importance = Additional;
                            }
                            field("Ship-to Contact"; "Ship-to Contact")
                            {
                                ApplicationArea = KVSAZBase;
                                Caption = 'Contact';
                            }
                        }
                    }
                }
                group(Control5025886)
                {
                    ShowCaption = false;
                    field(BillToOptions; BillToOptions)
                    {
                        ApplicationArea = KVSAZBase;
                        Caption = 'Bill-to';
                        ToolTip = 'Specifies the customer that the sales invoice will be sent to. Default (Customer): The same as the customer on the sales invoice. Another Customer: Any customer that you specify in the fields below.';

                        trigger OnValidate()
                        begin
                            if BillToOptions = BillToOptions::"Default (Customer)" then
                                Validate("Bill-to Customer No.", "Sell-to Customer No.");
                        end;
                    }
                    group(Control5025884)
                    {
                        ShowCaption = false;
                        Visible = BillToOptions = BillToOptions::"Another Customer";
                        field("Bill-to Name"; "Bill-to Name")
                        {
                            ApplicationArea = KVSAZBase;
                            Caption = 'Name';

                            trigger OnValidate()
                            begin
                                // Start psa010.josc
                                if GetFilter("Bill-to Customer No.") = xRec."Bill-to Customer No." then
                                    if "Bill-to Customer No." <> xRec."Bill-to Customer No." then
                                        SetRange("Bill-to Customer No.");
                                CurrPage.Update;
                                // Stop psa010.josc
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

                            trigger OnValidate()
                            begin
                                // Start psa001.josc
                                if GetFilter("Bill-to Customer No.") = xRec."Bill-to Customer No." then
                                    if "Bill-to Customer No." <> xRec."Bill-to Customer No." then
                                        SetRange("Bill-to Customer No.");
                                CurrPage.Update;
                                // Stop psa001.josc
                            end;
                        }
                        field("Bill-to Contact"; "Bill-to Contact")
                        {
                            ApplicationArea = KVSAZBase;
                            Caption = 'Contact';
                        }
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
                SubPageLink = "No." = FIELD ("Bill-to Customer No.");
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
                        SalesSetup.Get;
                        if SalesSetup."Calc. Inv. Discount" then begin
                            CurrPage.SalesLines.PAGE.CalcInvDisc;
                            Commit;
                        end;
                        PAGE.RunModal(PAGE::"Sales Statistics", Rec);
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
                separator(Action1140011)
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
            group("Credit Card")
            {
                Caption = 'Credit Card';
                Image = CreditCardLog;
                action("Credit Cards Transaction Lo&g Entries")
                {
                    ApplicationArea = KVSAZBase;
                    Caption = 'Credit Cards Transaction Lo&g Entries';
                    Image = CreditCardLog;
                    RunObject = Page Page829;
                    RunPageLink = Field2 = FIELD ("Document Type"),
                                  Field3 = FIELD ("No."),
                                  Field4 = FIELD ("Bill-to Customer No.");
                }
            }
        }
        area(processing)
        {
            group("F&unctions")
            {
                Caption = 'F&unctions';
                Image = "Action";
                action("Copy Document")
                {
                    ApplicationArea = KVSAZBase;
                    Caption = 'Copy Document';
                    Ellipsis = true;
                    Image = CopyDocument;

                    trigger OnAction()
                    begin
                        CopySalesDoc.SetSalesHeader(Rec);
                        CopySalesDoc.RunModal;
                        Clear(CopySalesDoc);
                    end;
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
                        begin
                            ApprovalsMgmt.DelegateRecordApprovalRequest(RecordId);
                        end;
                    }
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
                separator(Action67424)
                {
                }
                action("Get Plan Entry")
                {
                    ApplicationArea = KVSAZBase;
                    Caption = 'Get Plan Entry';
                    Image = GetEntries;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        // Start AZ12.mr + az13.mz
                        if ("Adv. Source No." = '') then
                            Error(Text67420);

                        if (Advance = true) and
                          ("Advance Document Type" = "Advance Document Type"::AdvInvoice) and
                          ("Adv. Source No." <> '') then begin
                            AdvancePlanEntry.Reset;
                            AdvancePlanEntry.SetCurrentKey("Source Type", "Source No.", "Source Line No.", "Planing Type");
                            case "Adv. Source Type" of
                                "Adv. Source Type"::Sales:
                                    AdvancePlanEntry.SetRange("Source Type", AdvancePlanEntry."Source Type"::Sales);
                                "Adv. Source Type"::Job:
                                    AdvancePlanEntry.SetRange("Source Type", AdvancePlanEntry."Source Type"::Job);
                            end;
                            AdvancePlanEntry.SetRange("Source No.", "Adv. Source No.");

                            if AdvancePlanEntry.Find('-') then begin
                                Clear(ChooseAdvancePlanEntry);
                                ChooseAdvancePlanEntry.SetTableView(AdvancePlanEntry);
                                ChooseAdvancePlanEntry.DefSalesHeader(Rec);
                                ChooseAdvancePlanEntry.LookupMode(true);
                                ChooseAdvancePlanEntry.RunModal;
                            end;
                        end;
                        // Stop AZ12.mr +az13.mz
                    end;
                }
                separator(Action5025852)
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
                    //PromotedCategory = Category6;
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
                        REPORT.RunModal(REPORT::"Batch Post Sales Invoices", true, true, Rec);
                        CurrPage.Update(false);
                    end;
                }
                action("Remove From Job Queue")
                {
                    ApplicationArea = KVSAZBase;
                    Caption = 'Remove From Job Queue';
                    Image = RemoveLine;
                    Visible = "Job queue Status" = "Job Queue Status"::"Scheduled for Posting";

                    trigger OnAction()
                    begin
                        CancelBackgroundPosting;
                    end;
                }
                action("Preview")
                {
                    ApplicationArea = KVSAZBase;
                    Caption = 'Preview Posting';
                    Image = ViewPostedOrder;

                    trigger OnAction()
                    begin
                        ShowPreview;
                    end;
                }
            }
        }
        area(reporting)
        {
            Description = 'KVS New';
            action(KVSPrintProformaInv)
            {
                Caption = 'Proforma Advance Invoice';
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
                    DocPrintLoc.PrintSalesOrder(Rec, UsageLoc::"Pro Forma Invoice");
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
        // start az08.mz
        Advance := true;
        "Advance Document Type" := "Advance Document Type"::AdvInvoice;
        // stop az08.mz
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
        // start az08.mz
        FilterGroup(2);
        SetRange(Advance, true);
        SetRange("Advance Document Type", "Advance Document Type"::AdvInvoice);
        FilterGroup(0);
        // stop az08.mz

        // START ECM001.stw
        FilePlanActive := ECMManagementLoc.ECMActive(DATABASE::"Sales Header", 2);
        QueryActive := ECMManagementLoc.ECMActive(DATABASE::"Sales Header", 1);
        // STOP ECM001.stw
    end;

    var
        SalesSetup: Record "Sales & Receivables Setup";
        AdvancePlanEntry: Record "Advance Planning Entry";
        ChooseAdvancePlanEntry: Page "Sales Advance Planning Entries";
        ChangeExchangeRate: Page "Change Exchange Rate";
        CopySalesDoc: Report "Copy Sales Document";
        ReportPrint: Codeunit "Test Report-Print";
        UserMgt: Codeunit "User Setup Management";
        Text67420: Label 'You have to be insert a Source No..';
        [InDataSet]
        SalesHistoryBtnVisible: Boolean;
        [InDataSet]
        BillToCommentPictVisible: Boolean;
        [InDataSet]
        BillToCommentBtnVisible: Boolean;
        _FCYPSA_: Boolean;
        SalesLib: Codeunit "Sales Lib";
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        _PSA_: Boolean;
        C_KFW_ReleaseSanctionCheckFailedErr: Label 'Due to sanction check results, the document cannot be released.';
        BillToOptions: Option "Default (Customer)","Another Customer";
        ShipToOptions: Option "Default (Sell-to Address)","Alternate Shipping Address","Custom Address";
        DocNoVisible: Boolean;
        _ECM_: Integer;
        [InDataSet]
        FilePlanActive: Boolean;
        [InDataSet]
        QueryActive: Boolean;

    local procedure UpdateInfoPanel()
    var
        DifferSellToBillTo: Boolean;
    begin
        DifferSellToBillTo := "Sell-to Customer No." <> "Bill-to Customer No.";
        SalesHistoryBtnVisible := DifferSellToBillTo;
        BillToCommentPictVisible := DifferSellToBillTo;
        BillToCommentBtnVisible := DifferSellToBillTo;
        // SalesHistoryStnVisible := SalesInfoPaneMgt.DocExist(Rec,"Sell-to Customer No.");
        // IF DifferSellToBillTo THEN
        //  SalesHistoryBtnVisible := SalesInfoPaneMgt.DocExist(Rec,"Bill-to Customer No.")
    end;

    local procedure SelltoCustomerNoOnAfterValidat()
    begin
        CurrPage.Update;
    end;

    local procedure BilltoCustomerNoOnAfterValidat()
    begin
        CurrPage.Update;
    end;

    local procedure ShortcutDimension1CodeOnAfterV()
    begin
        CurrPage.SalesLines.PAGE.UpdateForm(true);
    end;

    local procedure ShortcutDimension2CodeOnAfterV()
    begin
        CurrPage.SalesLines.PAGE.UpdateForm(true);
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

    local procedure ShowPreview()
    var
        SalesPostYesNo: Codeunit "Sales-Post (Yes/No)";
    begin
        SalesPostYesNo.Preview(Rec);
    end;
}

