page 67436 "HISVend.Advance Ledger Entries"
{
    // ----------------------------------------------
    // Kumavision AG : Modul Advance (Anzahlungen)
    // ----------------------------------------------
    // No. Date     Sign   Description
    // ----------------------------------------------
    // 01  14.04.03 AZ.dg  created
    // 02  18.07.07 az.mz  insert button navigate
    // 03  15.08.07 az.mz  Insert button Adv.Statistic
    // 04  19.06.08 az.mz  insert "Adv.Pay.Exch.Rate Amt"
    // 05  07.10.08 az.mz  Correction ion GetvendLedgEntry -> Select all vendLedgEntries
    // 06  15.10.08 az.mz  insert fields "Adv.Pay.Exch.Rate NetAmt","Exch.Rate Amt Clos. (LCY)","Exch.Rate NetAmt Clos. (LCY)" Visible = No
    //                     calc Net-Amount fields inserted

    Caption = 'Vend.Advance Ledger Entries';
    Editable = false;
    PageType = List;
    SaveValues = true;
    SourceTable = "Vendor Ledger Entry";
    SourceTableView = SORTING ("Vendor No.", "Advance Document Type", Advance, "Adv. Source Type", "Adv. Source No.", "Posting Date");

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Vendor No."; "Vendor No.")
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
                field("Exch.Rate Amt Clos. (LCY)"; "Exch.Rate Amt Clos. (LCY)")
                {
                    ApplicationArea = KVSAZBase;
                }
                field("Exch.Rate NetAmt Clos. (LCY)"; "Exch.Rate NetAmt Clos. (LCY)")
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
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Adv. &Statistic")
            {
                ApplicationArea = KVSAZBase;
                Caption = 'Adv. &Statistic';
                Image = EntryStatistics;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    AdvStatistic: Page "Adv. SourceNo. Statistics";
                begin
                    Clear(AdvStatistic);
                    AdvStatistic.SetSource(2, "Adv. Source No.");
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
        }
    }

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    begin
        if CloseAction = ACTION::LookupOK then
            LookupOKOnPush;
    end;

    [Scope('Internal')]
    procedure GetVendLedgEntry(var VendLedgEntry: Record "Vendor Ledger Entry")
    begin
        // start az05.mz
        // VendLedgEntry.COPY(Rec);
        if Find('-') then begin
            repeat
                Mark(true);
                VendLedgEntry.Copy(Rec);
                //vendLedgEntry.MARK(TRUE);
            until Next = 0;
        end;
        // stop az05.mz
    end;

    local procedure LookupOKOnPush()
    begin
        CurrPage.SetSelectionFilter(Rec);
    end;
}

