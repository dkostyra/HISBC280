// ---------------------------------------------------------------
// HÖRMANN INFORMATIONSSYSTEME GmbH
// ---------------------------------------------------------------
// Date        Dev     Ticket      Description
// ---------------------------------------------------------------
// 2026-04-09  200181063  AnMa     Feld "On Hold (UserID)" eingefügt

pageextension 50013 HISVendorLedgerEntries extends "Vendor Ledger Entries"
{
    layout
    {
        addafter("Bal. Account No.")
        {
            field("HISBal. Account"; BalAcc(250, true, false, false))
            {
                ApplicationArea = All;
                Caption = 'Balance Accounts';
                Editable = false;
                Visible = false;
            }
        }
        addafter("Posting Date")
        {
            field("HISDocument Date"; Rec."Document Date")
            {
                ApplicationArea = All;
                Editable = false;
            }
            field("HISVendor Posting Group"; Rec."Vendor Posting Group")
            {
                ApplicationArea = All;
                Editable = false;
            }
            field("HISPurchase (LCY)"; Rec."Purchase (LCY)")
            {
                ApplicationArea = All;
                Editable = false;
            }
            // part(VendorNotesSub; "HISVendor Notes Sub")
            // {
            //     ApplicationArea = All;
            //     Editable = false;
            //     ShowFilter = false;
            //     UpdatePropagation = Both;
            // }
        }

        // Start HIS Ticket#200181063
        addafter("On Hold")
        {
            field(HISOnHoldUserID; Rec.HISOnHoldUserID)
            {
                ApplicationArea = All;
            }
        }
        // Stop HIS Ticket#200181063
    }

    // trigger OnAfterGetCurrRecord()
    // begin
    //     CurrPage.VendorNotesSub.Page.SetVendor(Rec."Vendor No.");
    // end;

    var
        C_GL001: Label 'C:';
        C_GL002: Label 'V:';
        C_GL003: Label 'B:';

    procedure BalAcc(MaxLength: Integer; SubLedgerEntries: Boolean; OnlyRealBalAcc: Boolean; Print: Boolean): Text[250]
    var
        TempBankAcc: Record "Bank Account" temporary;
        TempBankAcc2: Record "Bank Account" temporary;
        BankAccLedgEntry1: Record "Bank Account Ledger Entry";
        CustLedgEntry1: Record "Cust. Ledger Entry";
        TempCust: Record Customer temporary;
        TempCust2: Record Customer temporary;
        TempGLAcc: Record "G/L Account" temporary;
        TempGLAcc2: Record "G/L Account" temporary;
        GLEntry1: Record "G/L Entry";
        TempVend: Record Vendor temporary;
        TempVend2: Record Vendor temporary;
        VendLedgEntry1: Record "Vendor Ledger Entry";
        SumAmount: Decimal;
        BalAccText: Text[250];
    begin
        if MaxLength < MaxStrLen(Rec."Vendor No.") then
            MaxLength := MaxStrLen(Rec."Vendor No.");
        if MaxLength > MaxStrLen(BalAccText) then
            MaxLength := MaxStrLen(BalAccText);

        TempGLAcc.Reset();
        TempGLAcc.DeleteAll();
        TempGLAcc2.Reset();
        TempGLAcc2.DeleteAll();
        TempCust.Reset();
        TempCust.DeleteAll();
        TempCust2.Reset();
        TempCust2.DeleteAll();
        TempVend.Reset();
        TempVend.DeleteAll();
        TempVend2.Reset();
        TempVend2.DeleteAll();
        TempBankAcc.Reset();
        TempBankAcc.DeleteAll();
        TempBankAcc2.Reset();
        TempBankAcc2.DeleteAll();

        BalAccText := '';
        SumAmount := 0;

        GLEntry1.Reset();
        GLEntry1.SetCurrentKey("Document No.", "Posting Date");
        GLEntry1.SetRange("Document No.", Rec."Document No.");
        GLEntry1.SetRange("Posting Date", Rec."Posting Date");
        if GLEntry1.Find('-') then
            repeat
                if GLEntry1."Transaction No." = Rec."Transaction No." then
                    SumAmount := SumAmount + GLEntry1.Amount;
                if (GLEntry1."G/L Account No." <> Rec."Vendor No.") and
                   (((GLEntry1.Amount * Rec.Amount) < 0) or not (OnlyRealBalAcc)) then
                    if SubLedgerEntries then begin
                        if CustLedgEntry1.Get(GLEntry1."Entry No.") then begin
                            if not (CustLedgEntry1."Entry No." = Rec."Entry No.") then begin
                                if GLEntry1."Transaction No." = Rec."Transaction No." then begin
                                    TempCust2."No." := CustLedgEntry1."Customer No.";
                                    if TempCust2.Insert() then;
                                end;
                                TempCust."No." := CustLedgEntry1."Customer No.";
                                if TempCust.Insert() then;
                            end;
                        end
                        else
                            if VendLedgEntry1.Get(GLEntry1."Entry No.") then begin
                                if not (VendLedgEntry1."Entry No." = Rec."Entry No.") then begin
                                    if GLEntry1."Transaction No." = Rec."Transaction No." then begin
                                        TempVend2."No." := VendLedgEntry1."Vendor No.";
                                        if TempVend2.Insert() then;
                                    end;
                                    TempVend."No." := VendLedgEntry1."Vendor No.";
                                    if TempVend.Insert() then;
                                end;
                            end
                            else
                                if BankAccLedgEntry1.Get(GLEntry1."Entry No.") then begin
                                    if GLEntry1."Transaction No." = Rec."Transaction No." then begin
                                        TempBankAcc2."No." := BankAccLedgEntry1."Bank Account No.";
                                        if TempBankAcc2.Insert() then;
                                    end;
                                    TempBankAcc."No." := BankAccLedgEntry1."Bank Account No.";
                                    if TempBankAcc.Insert() then;
                                end
                                else
                                    if not (GLEntry1."Entry No." = Rec."Entry No.") then begin
                                        TempGLAcc."No." := GLEntry1."G/L Account No.";
                                        if TempGLAcc.Insert() then;
                                        if GLEntry1."Transaction No." = Rec."Transaction No." then begin
                                            TempGLAcc2."No." := GLEntry1."G/L Account No.";
                                            if TempGLAcc2.Insert() then;
                                        end;
                                    end;
                    end
                    else begin
                        Rec.CalcFields(Amount);
                        if not (((GLEntry1.Amount * Rec.Amount) < 0) and (OnlyRealBalAcc)) then begin
                            if not (GLEntry1."Entry No." = Rec."Entry No.") then begin
                                TempGLAcc."No." := GLEntry1."G/L Account No.";
                                if TempGLAcc.Insert() then;
                                if GLEntry1."Transaction No." = Rec."Transaction No." then begin
                                    TempGLAcc2."No." := GLEntry1."G/L Account No.";
                                    if TempGLAcc2.Insert() then;
                                end;
                            end;
                        end else begin
                            TempGLAcc."No." := GLEntry1."G/L Account No.";
                            if TempGLAcc.Insert() then;
                            if GLEntry1."Transaction No." = Rec."Transaction No." then begin
                                TempGLAcc2."No." := GLEntry1."G/L Account No.";
                                if TempGLAcc2.Insert() then;
                            end;
                        end;
                    end;
            until GLEntry1.Next() = 0;

        if (SumAmount = 0) and (TempGLAcc2.Count <> 0) then begin
            if SubLedgerEntries then begin
                if TempCust2.Find('-') then
                    repeat
                        BalAccTextAdd(BalAccText, C_GL001 + ' ' + Format(TempCust2."No."), MaxLength, Print);
                    until TempCust2.Next() = 0;
                if TempVend2.Find('-') then
                    repeat
                        BalAccTextAdd(BalAccText, C_GL002 + ' ' + Format(TempVend2."No."), MaxLength, Print);
                    until TempVend2.Next() = 0;
                if TempBankAcc2.Find('-') then
                    repeat
                        BalAccTextAdd(BalAccText, C_GL003 + ' ' + Format(TempBankAcc2."No."), MaxLength, Print);
                    until TempBankAcc2.Next() = 0;
            end;
            if TempGLAcc2.Find('-') then
                repeat
                    BalAccTextAdd(BalAccText, Format(TempGLAcc2."No."), MaxLength, Print);
                until TempGLAcc2.Next() = 0;
        end
        else begin
            if SubLedgerEntries then begin
                if TempCust.Find('-') then
                    repeat
                        BalAccTextAdd(BalAccText, C_GL001 + ' ' + Format(TempCust."No."), MaxLength, Print);
                    until TempCust.Next() = 0;
                if TempVend.Find('-') then
                    repeat
                        BalAccTextAdd(BalAccText, C_GL002 + ' ' + Format(TempVend."No."), MaxLength, Print);
                    until TempVend.Next() = 0;
                if TempBankAcc.Find('-') then
                    repeat
                        BalAccTextAdd(BalAccText, C_GL003 + ' ' + Format(TempBankAcc."No."), MaxLength, Print);
                    until TempBankAcc.Next() = 0;
            end;
            if TempGLAcc.Find('-') then
                repeat
                    BalAccTextAdd(BalAccText, Format(TempGLAcc."No."), MaxLength, Print);
                until TempGLAcc.Next() = 0;
        end;

        exit(BalAccText);
    end;

    procedure BalAccTextAdd(var TextTotal: Text[250]; TextNew: Text[250]; TextMaxLength: Integer; Print: Boolean)
    var
        CommaLbl: Label ', ';
        DotsLbl: Label '...';
    begin
        if (TextTotal <> '') and (TextMaxLength >= (StrLen(TextTotal) + 2)) then
            if Print then begin
                if StrPos(TextTotal, DotsLbl) = 0 then
                    TextTotal := CopyStr(TextTotal + DotsLbl, 1, MaxStrLen(TextTotal));
            end else
                TextTotal := CopyStr(TextTotal + CommaLbl, 1, MaxStrLen(TextTotal));
        if not Print then begin
            if (StrLen(TextTotal + Format(TextNew))) > TextMaxLength then
                TextTotal := TextTotal + CopyStr(DotsLbl, 1, TextMaxLength - StrLen(TextTotal))
            else
                TextTotal := CopyStr(TextTotal + Format(TextNew), 1, MaxStrLen(TextTotal));
        end else
            if TextTotal <> '' then begin
                if StrPos(TextTotal, DotsLbl) = 0 then
                    TextTotal := CopyStr(TextTotal + DotsLbl, 1, MaxStrLen(TextTotal));
            end else
                TextTotal := Format(TextNew);
    end;
}
