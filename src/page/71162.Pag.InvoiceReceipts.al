#pragma implicitwith disable
page 71162 "HISInvoice Receipts"
{
    // ---------------------------------------------
    // KUMAVISION: G/L PRO-Module (GL)
    // ---------------------------------------------
    // Nr. Update Date     SS     Description
    // ---------------------------------------------
    // 00         16.10.08 sk     created
    // 01         18.12.09 sst    Net Amount VISIBLE= No
    // 02         24.01.12 sk     PageType changed to Worksheet
    //                            Links/Notes FactBox inserted
    // 03         16.02.12 sk     show fields "Payment Terms Code", "Due Date", "Pmt. Discount Date"
    // 04         04.06.14 sk     Update NAV2013 R2 / add Images to PageActions

    Caption = 'Invoice Receipts';
    PageType = Worksheet;
    SourceTable = "HISInvoice Receipt";

    layout
    {
        area(content)
        {
            field(FieldStatusFilter; StatusFilter)
            {
                Caption = 'Status Filter';
                OptionCaption = ' ,Registered,Forwarded,Document created,Document posted,Reversed';

                trigger OnValidate()
                begin
                    StatusFilterOnAfterValidate;
                end;
            }
            repeater(InvRecLines)
            {
                field("No."; Rec."No.")
                {

                    trigger OnAssistEdit()
                    begin
                        if Rec.AssistEdit(xRec) then
                            CurrPage.Update;
                    end;
                }
                field("Entry Date"; Rec."Entry Date")
                {
                    Visible = false;
                }
                field("User ID"; Rec."User ID")
                {
                    Visible = false;
                }
                field(Status; Rec.Status) { }
                field("Forwarded to"; Rec."Forwarded to") { }
                field("Forward Date"; Rec."Forward Date") { }
                field("Document Type"; Rec."Document Type") { }
                field("Receipt Date"; Rec."Receipt Date") { }
                field("Vendor No."; Rec."Vendor No.") { }
                field("Contact No."; Rec."Contact No.")
                {
                    Visible = false;
                }
                field(Name; Rec.Name) { }
                field("Invoice Date"; Rec."Invoice Date") { }
                field("Ext. Document No."; Rec."Ext. Document No.") { }
                field("Order No."; Rec."Order No.")
                {
                    Visible = false;
                }
                field("Gen. Bus. Posting Group"; Rec."Gen. Bus. Posting Group")
                {
                    Visible = false;
                }
                field("VAT Bus. Posting Group"; Rec."VAT Bus. Posting Group")
                {
                    Caption = 'VAT Bus. Posting Group';
                    Visible = false;
                }
                field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
                {
                    Visible = false;
                }
                field("Global Dimension 2 Code"; Rec."Global Dimension 2 Code")
                {
                    Visible = false;
                }
                field(Description; Rec.Description) { }
                field("Currency Code"; Rec."Currency Code") { }
                field("Invoice Amount Gross"; Rec."Invoice Amount Gross") { }
                field("Invoice Amount Net"; Rec."Invoice Amount Net")
                {
                    Visible = false;
                }
                field("Payment Terms Code"; Rec."Payment Terms Code") { }
                field("Due Date"; Rec."Due Date") { }
                field("Pmt. Discount Date"; Rec."Pmt. Discount Date") { }
                field(Comment; Rec.Comment)
                {
                    Visible = false;
                }
                field("Posting Date"; Rec."Posting Date") { }
                field("Posted Document No."; Rec."Posted Document No.") { }
                field("Document No."; Rec."Document No.") { }
                field("Journal Template Name"; Rec."Journal Template Name")
                {
                    Visible = false;
                }
                field("Journal Batch Name"; Rec."Journal Batch Name")
                {
                    Visible = false;
                }
            }
        }
        area(factboxes)
        {
            systempart(Control50002; Links)
            {
                Visible = true;
            }
            systempart(Control50000; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("&Invoice Receipt")
            {
                Caption = '&Invoice Receipt';
                action("<Action1119300012>")
                {
                    Caption = 'Show created Document';
                    Image = ShowSelected;

                    trigger OnAction()
                    var
                        PurchHeader: Record "Purchase Header";
                        GenJnlTempl: Record "Gen. Journal Template";
                        PurchJnl: Page "Purchase Journal";
                        GenJnl: Page "General Journal";
                        GenJnlMgt: Codeunit GenJnlManagement;
                    begin
                        if Rec.Status = Rec.Status::"Document created" then begin
                            case Rec."Creation Type" of
                                Rec."Creation Type"::Invoice:
                                    begin
                                        PurchHeader.SetRange("Document Type", PurchHeader."Document Type"::Invoice);
                                        PurchHeader.SetRange("No.", Rec."Document No.");
                                        PAGE.Run(PAGE::"Purchase Invoice", PurchHeader);
                                    end;
                                Rec."Creation Type"::Journal:
                                    begin
                                        if GenJnlTempl.Get(Rec."Journal Template Name") then begin
                                            if GenJnlTempl."Page ID" = 254 then begin
                                                PurchJnl.SetCurrentJnlBatchName(Rec."Journal Batch Name");
                                                PurchJnl.Run;
                                            end;
                                            if GenJnlTempl."Page ID" = 39 then begin
                                                // ToDo : Missing Function GenJnl.SetBatchName
                                                //GenJnl.SetBatchName(Rec."Journal Batch Name");
                                                GenJnl.Run;
                                            end;
                                        end;
                                    end;
                                Rec."Creation Type"::"Credit Memo":
                                    begin
                                        PurchHeader.SetRange("Document Type", PurchHeader."Document Type"::"Credit Memo");
                                        PurchHeader.SetRange("No.", Rec."Document No.");
                                        PAGE.Run(PAGE::"Purchase Credit Memo", PurchHeader);
                                    end;
                            end;
                        end;
                    end;
                }
                action("Co&mment")
                {
                    Caption = 'Co&mment';
                    Image = Comment;
                    RunObject = Page "Purch. Comment Sheet";
                    RunPageLink = "Document Type" = CONST("Invoice Receipt"),
                                  "No." = FIELD("No.");
                    RunPageView = SORTING("Document Type", "No.", "Document Line No.", "Line No.");
                }
            }
        }
        area(processing)
        {
            group("F&unctions")
            {
                Caption = 'F&unctions';
                action("<Action1000000029>")
                {
                    Caption = '&Create Document';
                    Image = CreateDocument;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    ShortCutKey = 'F3';

                    trigger OnAction()
                    begin
                        InvRec.SetRange("No.", Rec."No.");
                        // ToDo : Missing Object Report Create Inv. Receipt Document
                        //REPORT.RunModal(REPORT::"Create Inv. Receipt Document", true, true, InvRec);
                        CurrPage.Update;
                    end;
                }
                action("&Forward")
                {
                    Caption = '&Forward';
                    Image = SendApprovalRequest;
                    Promoted = true;
                    PromotedCategory = Process;
                    ShortCutKey = 'Ctrl+F9';

                    trigger OnAction()
                    var
                        Salesperson: Record "Salesperson/Purchaser";
                        SalespersonList: Page "Salespersons/Purchasers";
                    begin
                        if Rec.Status <> Rec.Status::Registered then
                            Error(C_GL006);
                        if Rec."Forwarded to" = '' then begin
                            Clear(SalespersonList);
                            SalespersonList.LookupMode(true);
                            SalespersonList.SetTableView(Salesperson);
                            SalespersonList.SetRecord(Salesperson);
                            if SalespersonList.RunModal = ACTION::LookupOK then begin
                                SalespersonList.GetRecord(Salesperson);
                                Rec."Forwarded to" := Salesperson.Code;
                            end else
                                exit;
                        end;
                        if Confirm(C_GL005) then begin
                            Rec.Status := Rec.Status::Forwarded;
                            Rec."Forward Date" := Today;
                            Rec.Modify;
                        end;
                    end;
                }
                action("Weiterleitung &aufheben")
                {
                    Caption = 'Weiterleitung &aufheben';
                    Image = Cancel;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        if Rec.Status = Rec.Status::Forwarded then begin
                            if Confirm(C_GL007) then begin
                                Rec.Status := Rec.Status::Registered;
                                Rec."Forward Date" := 0D;
                                Rec."Forwarded to" := '';
                                Rec.Modify;
                            end;
                        end;
                    end;
                }
                action(Reverse)
                {
                    Caption = 'Reverse';
                    Image = CancelLine;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        OldStatus: Option;
                    begin
                        // Start gl04.sk
                        //IF (Status <> Status::Registered) THEN
                        if not (Rec.Status in [Rec.Status::Registered, Rec.Status::Cancelled]) then
                            Error(C_GL008);
                        // Stop gl04.sk
                        if Confirm(C_GL003) then begin
                            OldStatus := Rec.Status;
                            if OldStatus = Rec.Status::Registered then begin
                                Rec.Status := Rec.Status::Cancelled;
                                Rec.Modify;
                            end;
                            if OldStatus = Rec.Status::Cancelled then begin
                                Rec.Status := Rec.Status::Registered;
                                Rec.Modify;
                            end;
                        end;
                    end;
                }
                separator(Action1000000033) { }
                action("Print Invoice Receipt List")
                {
                    Caption = 'Print Invoice Receipt List';
                    Image = PrintDocument;
                    Promoted = true;
                    PromotedCategory = "Report";
                    PromotedIsBig = false;
                    // Missing Object Report  Invoice Receipt List
                    //RunObject = Report "Invoice Receipt List";
                }
            }
            // ToDo : Navigate
            // action("&Navigate")
            // {
            //     Caption = '&Navigate';
            //     Image = Navigate;
            //     Promoted = true;
            //     PromotedCategory = Process;

            //     trigger OnAction()
            //     begin
            //         if Rec.Status = Rec.Status::"Document posted" then
            //             Navigate
            //         else
            //             Error(C_GL009);
            //     end;
            // }
        }
    }

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        if StatusFilter > StatusFilter::Registered then
            Error(C_GL001);
    end;

    var
        InvRec: Record "HISInvoice Receipt";
        StatusFilter: Option " ",Registered,Forwarded,"Document created","Document posted",Reversed;
        C_GL001: Label 'Insert is only possible without filter or Status filter "Registered".';
        C_GL002: Label 'There exists no Invoice Receipt with this Status. The Filter is reset.';
        C_GL003: Label 'Do you want to change the status?';
        C_GL004: Label 'There exists no Invoice Receipt with this Filter.';
        C_GL005: Label 'Do you want to forward the invoice receipt?';
        C_GL006: Label 'You can only forward documents with status "Registered".';
        C_GL007: Label 'Do you want to reset the forwarding?';
        C_GL008: Label 'You can only reverse registered or cancelled Invoice Receipts.';
        C_GL009: Label 'The function Navigate can only be used for posted documents!';

    internal procedure SetInvRecFilter()
    begin
        Rec.FilterGroup(2);
        Rec.Reset;
        case StatusFilter of
            StatusFilter::" ":
                Rec.Reset;
            StatusFilter::Registered:
                Rec.SetRange(Status, Rec.Status::Registered);
            StatusFilter::"Document created":
                Rec.SetRange(Status, Rec.Status::"Document created");
            StatusFilter::Forwarded:
                Rec.SetRange(Status, Rec.Status::Forwarded);
            StatusFilter::"Document posted":
                Rec.SetRange(Status, Rec.Status::"Document posted");
            StatusFilter::Reversed:
                Rec.SetRange(Status, Rec.Status::Cancelled);

        end;
        if not Rec.Find('-') then begin
            Rec.Reset;
            StatusFilter := StatusFilter::" ";
            Message(C_GL004);
        end;
        Rec.FilterGroup(0);
        CurrPage.Update(false);
    end;

    local procedure StatusFilterOnAfterValidate()
    begin
        CurrPage.SaveRecord;
        SetInvRecFilter;
    end;
}

#pragma implicitwith restore

