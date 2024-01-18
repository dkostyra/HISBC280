page 67426 "HISCust.Advance Ledger Entries"
{
    // ----------------------------------------------
    // Kumavision AG : Modul Advance (Anzahlungen)
    // ----------------------------------------------
    // No. Date     Sign   Description
    // ----------------------------------------------
    // 01  09.04.03 AZ.mf  created
    //                     german caption
    // 02  19.07.07 az.mz  Navigate insert
    // 03  15.08.07 az.mz  button Adv.Statistic insert
    // 04  10.06.08 az.mz  field Real.Invoices Visible=No,"Adv.Pay.Exch.Rate Amt" inserted
    // 05  07.10.08 az.mz  Correction ion GetCustLedgEntry -> Select all CustLedgEntries
    // 06  15.10.08 az.mz  insert fields "Adv.Pay.Exch.Rate NetAmt","Exch.Rate Amt Clos. (LCY)","Exch.Rate NetAmt Clos. (LCY)" Visible = No
    //                     calc Net-Amount fields inserted
    // 007  2016-04-22 mz   new Button Entries with Menuitem Real. Invoices
    // 008  2017-03-05 mz   new Button Overpayment in Credit Memo
    //                      new field "Real. Credit Memos" insert
    //                      new function CalcPaidNotComplClosedAmt

    Caption = 'Cust.Advance Ledger Entries';
    Editable = false;
    PageType = List;
    SaveValues = true;
    SourceTable = "Cust. Ledger Entry";
    SourceTableView = SORTING ("Customer No.", "Advance Document Type", Advance, "Adv. Source Type", "Adv. Source No.", "Posting Date")
                      WHERE ("Advance Document Type" = FILTER (<> " "));

    layout
    {
        area(content)
        {
            repeater(Control67431)
            {
                ShowCaption = false;
                field("Customer No."; "Customer No.")
                {
                    ApplicationArea = KVSAZBase;
                }
                field("Posting Date"; "Posting Date")
                {
                    ApplicationArea = KVSAZBase;
                }
                field("Document Type"; "Document Type")
                {
                    ApplicationArea = KVSAZBase;
                }
                field(Advance; Advance)
                {
                    ApplicationArea = KVSAZBase;
                }
                field("Advance Document Type"; "Advance Document Type")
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
                field("Document No."; "Document No.")
                {
                    ApplicationArea = KVSAZBase;
                }
                field(Description; Description)
                {
                    ApplicationArea = KVSAZBase;
                }
                field("Currency Code"; "Currency Code")
                {
                    ApplicationArea = KVSAZBase;
                }
                field(Amount; Amount)
                {
                    ApplicationArea = KVSAZBase;
                }
                field("Remaining Amount"; "Remaining Amount")
                {
                    ApplicationArea = KVSAZBase;
                }
                field("Remaining Amt. (LCY)"; "Remaining Amt. (LCY)")
                {
                    ApplicationArea = KVSAZBase;
                }
                field("Amount (LCY)"; "Amount (LCY)")
                {
                    ApplicationArea = KVSAZBase;
                }
                field("Amount Paid"; "Amount Paid")
                {
                    ApplicationArea = KVSAZBase;
                }
                field("Amount Paid (LCY)"; "Amount Paid (LCY)")
                {
                    ApplicationArea = KVSAZBase;
                }
                field("Amount Credit"; "Amount Credit")
                {
                    ApplicationArea = KVSAZBase;
                }
                field("Amount Credit (LCY)"; "Amount Credit (LCY)")
                {
                    ApplicationArea = KVSAZBase;
                }
                field("Amount Closing"; "Amount Closing")
                {
                    ApplicationArea = KVSAZBase;
                }
                field("Amount Closing (LCY)"; "Amount Closing (LCY)")
                {
                    ApplicationArea = KVSAZBase;
                }
                field("Net Amount"; "Net Amount")
                {
                    ApplicationArea = KVSAZBase;
                    Visible = false;
                }
                field("Net Remaining Amount"; "Net Remaining Amount")
                {
                    ApplicationArea = KVSAZBase;
                    Visible = false;
                }
                field("Net Original Amt. (LCY)"; "Net Original Amt. (LCY)")
                {
                    ApplicationArea = KVSAZBase;
                    Visible = false;
                }
                field("Net Remaining Amt. (LCY)"; "Net Remaining Amt. (LCY)")
                {
                    ApplicationArea = KVSAZBase;
                    Visible = false;
                }
                field("Net Amount (LCY)"; "Net Amount (LCY)")
                {
                    ApplicationArea = KVSAZBase;
                    Visible = false;
                }
                field("Net Amount Paid"; "Net Amount Paid")
                {
                    ApplicationArea = KVSAZBase;
                    Visible = false;
                }
                field("Net Amount Paid (LCY)"; "Net Amount Paid (LCY)")
                {
                    ApplicationArea = KVSAZBase;
                    Visible = false;
                }
                field("Net Amount Credit"; "Net Amount Credit")
                {
                    ApplicationArea = KVSAZBase;
                    Visible = false;
                }
                field("Net Amount Credit (LCY)"; "Net Amount Credit (LCY)")
                {
                    ApplicationArea = KVSAZBase;
                    Visible = false;
                }
                field("Net Amount Closing"; "Net Amount Closing")
                {
                    ApplicationArea = KVSAZBase;
                    Visible = false;
                }
                field("Net Amount Closing (LCY)"; "Net Amount Closing (LCY)")
                {
                    ApplicationArea = KVSAZBase;
                    Visible = false;
                }
                field("Adv.Pay.Exch.Rate Amt"; "Adv.Pay.Exch.Rate Amt")
                {
                    ApplicationArea = KVSAZBase;
                }
                field("Adv.Pay.Exch.Rate NetAmt"; "Adv.Pay.Exch.Rate NetAmt")
                {
                    ApplicationArea = KVSAZBase;
                    Visible = false;
                }
                field("Exch.Rate Amt Clos. (LCY)"; "Exch.Rate Amt Clos. (LCY)")
                {
                    ApplicationArea = KVSAZBase;
                }
                field("Exch.Rate NetAmt Clos. (LCY)"; "Exch.Rate NetAmt Clos. (LCY)")
                {
                    ApplicationArea = KVSAZBase;
                    Visible = false;
                }
                field("Real. Invoices"; "Real. Invoices")
                {
                    ApplicationArea = KVSAZBase;
                    Editable = false;
                    Visible = false;
                }
                field("Real. Credit Memos"; "Real. Credit Memos")
                {
                    ApplicationArea = KVSAZBase;
                }
                field(PaidNotComplClosedAmt; PaidNotComplClosedAmt)
                {
                    ApplicationArea = KVSAZBase;
                    Caption = 'Open Amt. (paid not comp.Closed)';
                    Style = Attention;
                    StyleExpr = paintPaidNotComplClosedAmt;
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Adv. Statistic")
            {
                ApplicationArea = KVSAZBase;
                Caption = 'Adv. Statistic';
                Image = EntryStatistics;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    AdvStatistic: Page "Adv. SourceNo. Statistics";
                begin
                    Clear(AdvStatistic);
                    AdvStatistic.SetSource("Adv. Source Type", "Adv. Source No.");
                    AdvStatistic.RunModal;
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
                var
                    Navigate: Page Navigate;
                begin
                    Navigate.SetDoc("Posting Date", "Document No.");
                    Navigate.Run;
                end;
            }
            separator(Action67423)
            {
            }
            group(Functions)
            {
                Caption = 'Functions';
                action("Offene Anz. Filter setzen/entfernen")
                {
                    ApplicationArea = KVSAZBase;
                    Caption = 'Set/reset open Advance Filter';
                    Image = ShowSelected;
                    Promoted = true;

                    trigger OnAction()
                    begin
                        // start az008.mz
                        if Mark then begin
                            MarkedOnly(false);
                            ClearMarks;
                        end else begin
                            ClearMarks;
                            if FindSet(false, false) then
                                repeat
                                    CalcFields("Amount Paid", "Amount Closing");
                                    if ("Amount Paid" - "Amount Closing" - SalesAdvMgt.CalcRealAmt(Rec)) < 0 then
                                        Mark(true);
                                until Next = 0;
                            MarkedOnly(true);
                        end;
                        CurrPage.Update(false);
                        // stop az008.mz
                    end;
                }
                action("Credit Overpayment")
                {
                    ApplicationArea = KVSAZBase;
                    Caption = 'Credit Overpayment';
                    Image = CreateCreditMemo;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        salesSetupLoc: Record "Sales & Receivables Setup";
                        CredMemoHeaderLoc: Record "Sales Header";
                        AdvMgtLoc: Codeunit "Auto. Posting Sales";
                        pageCredMemoLoc: Page "Sales Credit Memo";
                        overPaidAmtLoc: Decimal;
                    begin
                        // start az008.mz
                        Clear(AdvMgtLoc);
                        salesSetupLoc.Get;
                        CredMemoHeaderLoc.Reset;
                        CredMemoHeaderLoc."Document Type" := CredMemoHeaderLoc."Document Type"::"Credit Memo";
                        if AdvMgtLoc.CheckOverPaidAdvance(Rec, overPaidAmtLoc) then begin
                            AdvMgtLoc.InsertOverPaidCredMemo(Rec, overPaidAmtLoc, CredMemoHeaderLoc."No.");
                            if CredMemoHeaderLoc."No." <> '' then begin
                                CredMemoHeaderLoc.SetRange("No.", CredMemoHeaderLoc."No.");
                                pageCredMemoLoc.SetRecord(CredMemoHeaderLoc);
                                pageCredMemoLoc.Run;
                            end;
                        end else begin
                            if overPaidAmtLoc = 0 then
                                Message(C_AZMessageNoOverPayment)
                            else
                                Message(C_AZMessageToHighOverPayment, Format(salesSetupLoc."Max Amt. to credit at Overpmt."), Format(overPaidAmtLoc));
                        end;
                        // stop az008.mz
                    end;
                }
            }
        }
        area(navigation)
        {
            action(RealInvoice)
            {
                ApplicationArea = KVSAZBase;
                Caption = 'Real. Invoices';
                Image = Invoice;
                RunObject = Page "Posted Sales Invoices";
                RunPageLink = "Real. Adv.Invoice Entry No." = FIELD ("Entry No.");
                RunPageMode = View;
                RunPageView = SORTING ("Real. Adv.Invoice Entry No.")
                              WHERE ("Real. Adv.Invoice Entry No." = FILTER (<> 0));
            }
            action(RealCredMemo)
            {
                ApplicationArea = KVSAZBase;
                Caption = 'Real. Credit Memos';
                Image = CreditMemo;
                RunObject = Page "Posted Sales Credit Memos";
                RunPageLink = "Real. Adv.Invoice Entry No." = FIELD ("Entry No.");
                RunPageMode = View;
                RunPageView = SORTING ("Real. Adv.Invoice Entry No.")
                              WHERE ("Real. Adv.Invoice Entry No." = FILTER (<> 0));
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        // start az008.mz
        CalcPaidNotComplClosedAmt;
        // stop az008.mz
    end;

    trigger OnOpenPage()
    begin
        // start az008.mz
        SalesSetup.Get;
        // stop az008.mz
    end;

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    begin
        if CloseAction = ACTION::LookupOK then
            LookupOKOnPush;
    end;

    var
        C_AZMessageNoOverPayment: Label 'There was noch Overpayment calculated.';
        C_AZMessageToHighOverPayment: Label 'The max. Amount about %1 of Credit was reached: %2.';
        SalesSetup: Record "Sales & Receivables Setup";
        SalesAdvMgt: Codeunit "Auto. Posting Sales";
        PaidNotComplClosedAmt: Decimal;
        PaintPaidNotComplClosedAmt: Boolean;

    [Scope('Internal')]
    procedure GetCustLedgEntry(var CustLedgEntry: Record "Cust. Ledger Entry")
    begin
        // start az05.mz
        // CustLedgEntry.COPY(Rec);
        if Find('-') then begin
            repeat
                Mark(true);
                CustLedgEntry.Copy(Rec);
                //CustLedgEntry.MARK(TRUE);
            until Next = 0;
        end;
        // stop az05.mz
    end;

    local procedure LookupOKOnPush()
    begin
        CurrPage.SetSelectionFilter(Rec);
    end;

    local procedure CalcPaidNotComplClosedAmt()
    var
        currEchRateLoc: Record "Currency Exchange Rate";
        MaxAmtLCYInCLEFCY: Decimal;
    begin
        // start az008.mz
        MaxAmtLCYInCLEFCY := SalesSetup."Max Amt. to credit at Overpmt.";
        if ("Currency Code" <> '') and (SalesSetup."Max Amt. to credit at Overpmt." <> 0) then
            MaxAmtLCYInCLEFCY := currEchRateLoc.ExchangeAmtLCYToFCY(
                                   "Posting Date",
                                   "Currency Code",
                                   SalesSetup."Max Amt. to credit at Overpmt.",
                                   "Adjusted Currency Factor");
        PaidNotComplClosedAmt := "Amount Paid" - "Amount Closing" - SalesAdvMgt.CalcRealAmt(Rec);
        PaintPaidNotComplClosedAmt := (Abs(PaidNotComplClosedAmt) <= MaxAmtLCYInCLEFCY) and (PaidNotComplClosedAmt <> 0);
        // stop az008.mz
    end;
}

