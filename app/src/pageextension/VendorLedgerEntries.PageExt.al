pageextension 50013 "HISVendor Ledger Entries" extends "Vendor Ledger Entries"
{
    layout
    {
        addafter("Bal. Account No.")
        {
            field("BalAcc(250,FALSE,FALSE,FALSE)"; BalAcc(250, false, false, false))
            {
                ApplicationArea = All;
                Caption = 'Balance Accounts';
                Visible = false;
            }
        }
        addafter("OPP Installment Entry")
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
            part(VendorNotesSub; "HISVendor Notes Sub")
            {
                ApplicationArea = All;
                Editable = false;
                ShowFilter = false;
                UpdatePropagation = Both;
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        CurrPage.VendorNotesSub.Page.SetVendor(Rec."Vendor No.");
    end;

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
        TmpCust: Record Customer temporary;
        TmpCust2: Record Customer temporary;
        TmpGLAcc: Record "G/L Account" temporary;
        TmpGLAcc2: Record "G/L Account" temporary;
        GLEntry1: Record "G/L Entry";
        TmpVend: Record Vendor temporary;
        TmpVend2: Record Vendor temporary;
        VendLedgEntry1: Record "Vendor Ledger Entry";
        SumAmount: Decimal;
        BalAccText: Text[250];
    begin
        if MaxLength < MaxStrLen(Rec."Vendor No.") then
            MaxLength := MaxStrLen(Rec."Vendor No.");
        if MaxLength > MaxStrLen(BalAccText) then
            MaxLength := MaxStrLen(BalAccText);

        TmpGLAcc.Reset();
        TmpGLAcc.DeleteAll();
        TmpGLAcc2.Reset();
        TmpGLAcc2.DeleteAll();
        TmpCust.Reset();
        TmpCust.DeleteAll();
        TmpCust2.Reset();
        TmpCust2.DeleteAll();
        TmpVend.Reset();
        TmpVend.DeleteAll();
        TmpVend2.Reset();
        TmpVend2.DeleteAll();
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
                                    TmpCust2."No." := CustLedgEntry1."Customer No.";
                                    if TmpCust2.Insert() then;
                                end;
                                TmpCust."No." := CustLedgEntry1."Customer No.";
                                if TmpCust.Insert() then;
                            end;
                        end
                        else
                            if VendLedgEntry1.Get(GLEntry1."Entry No.") then begin
                                if not (VendLedgEntry1."Entry No." = Rec."Entry No.") then begin
                                    if GLEntry1."Transaction No." = Rec."Transaction No." then begin
                                        TmpVend2."No." := VendLedgEntry1."Vendor No.";
                                        if TmpVend2.Insert() then;
                                    end;
                                    TmpVend."No." := VendLedgEntry1."Vendor No.";
                                    if TmpVend.Insert() then;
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
                                        TmpGLAcc."No." := GLEntry1."G/L Account No.";
                                        if TmpGLAcc.Insert() then;
                                        if GLEntry1."Transaction No." = Rec."Transaction No." then begin
                                            TmpGLAcc2."No." := GLEntry1."G/L Account No.";
                                            if TmpGLAcc2.Insert() then;
                                        end;
                                    end;
                    end
                    else begin
                        Rec.CalcFields(Amount);
                        if not (((GLEntry1.Amount * Rec.Amount) < 0) and (OnlyRealBalAcc)) then begin
                            if not (GLEntry1."Entry No." = Rec."Entry No.") then begin
                                TmpGLAcc."No." := GLEntry1."G/L Account No.";
                                if TmpGLAcc.Insert() then;
                                if GLEntry1."Transaction No." = Rec."Transaction No." then begin
                                    TmpGLAcc2."No." := GLEntry1."G/L Account No.";
                                    if TmpGLAcc2.Insert() then;
                                end;
                            end;
                        end else begin
                            TmpGLAcc."No." := GLEntry1."G/L Account No.";
                            if TmpGLAcc.Insert() then;
                            if GLEntry1."Transaction No." = Rec."Transaction No." then begin
                                TmpGLAcc2."No." := GLEntry1."G/L Account No.";
                                if TmpGLAcc2.Insert() then;
                            end;
                        end;
                    end;
            until GLEntry1.Next() = 0;

        if (SumAmount = 0) and (TmpGLAcc2.Count <> 0) then begin
            if SubLedgerEntries then begin
                if TmpCust2.Find('-') then
                    repeat
                        BalAccTextAdd(BalAccText, C_GL001 + ' ' + Format(TmpCust2."No."), MaxLength, Print);
                    until TmpCust2.Next() = 0;
                if TmpVend2.Find('-') then
                    repeat
                        BalAccTextAdd(BalAccText, C_GL002 + ' ' + Format(TmpVend2."No."), MaxLength, Print);
                    until TmpVend2.Next() = 0;
                if TempBankAcc2.Find('-') then
                    repeat
                        BalAccTextAdd(BalAccText, C_GL003 + ' ' + Format(TempBankAcc2."No."), MaxLength, Print);
                    until TempBankAcc2.Next() = 0;
            end;
            if TmpGLAcc2.Find('-') then
                repeat
                    BalAccTextAdd(BalAccText, Format(TmpGLAcc2."No."), MaxLength, Print);
                until TmpGLAcc2.Next() = 0;
        end
        else begin
            if SubLedgerEntries then begin
                if TmpCust.Find('-') then
                    repeat
                        BalAccTextAdd(BalAccText, C_GL001 + ' ' + Format(TmpCust."No."), MaxLength, Print);
                    until TmpCust.Next() = 0;
                if TmpVend.Find('-') then
                    repeat
                        BalAccTextAdd(BalAccText, C_GL002 + ' ' + Format(TmpVend."No."), MaxLength, Print);
                    until TmpVend.Next() = 0;
                if TempBankAcc.Find('-') then
                    repeat
                        BalAccTextAdd(BalAccText, C_GL003 + ' ' + Format(TempBankAcc."No."), MaxLength, Print);
                    until TempBankAcc.Next() = 0;
            end;
            if TmpGLAcc.Find('-') then
                repeat
                    BalAccTextAdd(BalAccText, Format(TmpGLAcc."No."), MaxLength, Print);
                until TmpGLAcc.Next() = 0;
        end;

        exit(BalAccText);
    end;

    procedure BalAccTextAdd(var TextTotal: Text[250]; TextNew: Text[250]; TextMaxLength: Integer; Print: Boolean)
    begin
        if (TextTotal <> '') and (TextMaxLength >= (StrLen(TextTotal) + 2)) then
            if Print then begin
                if StrPos(TextTotal, '...') = 0 then
                    TextTotal := TextTotal + '...';
            end else
                TextTotal := TextTotal + ', ';
        if not Print then begin
            if (StrLen(TextTotal + Format(TextNew))) > TextMaxLength then
                TextTotal := TextTotal + CopyStr('...', 1, TextMaxLength - StrLen(TextTotal))
            else
                TextTotal := TextTotal + Format(TextNew)
        end else
            if TextTotal <> '' then begin
                if StrPos(TextTotal, '...') = 0 then
                    TextTotal := TextTotal + '...';
            end else
                TextTotal := Format(TextNew);
    end;
}

