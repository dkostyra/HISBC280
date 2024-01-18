table 67421 "Advance Closing Cred.M. Entry"
{
    // ----------------------------------------------
    // Kumavision AG : Modul Advance (Anzahlungen)
    // ----------------------------------------------
    // No. Date     Sign   Description
    // ----------------------------------------------
    // 01  07.04.03 AZ.mf  created
    // 02  02.08.07 az.mz  new fields for Exchange Rate diff.
    //                     - 16 Document Line No
    //                     - 17 Source Type
    //                     - 18 Source No.
    //                     - 67437 Adv. Closing Amount (LCY)
    //                     - 67438 Adv. Closing Net Amount (LCY)
    //                     - 67439 Adv. Closing Currency Diff.
    //                     new key Document Type,Document No.,Document Line No.,Entry Type
    //                     new key CV. Ledger Entry No. AdvPay.
    //                     6 new function Create/Insert/UpdateLineFromSalesLine/PurchLine
    // 03  22.11.07 az.mz  new sumfields at key Document Type,Document No.,Document Line No.,Entry Type
    //                       Adv. Closing Amount (LCY)
    //                       Adv. Closing Net Amount (LCY)
    // 04  27.11.07 az.mz  check of double calling of ClCMEntries changed
    //                     change Amt of ClosingAmt while Posting ExchangeRate
    //                     change of fieldnames / Captions
    // 05  16.04.08 az.mr  english Captions in some fields
    // 06  21.04.08 az.mz  calc. of ExchangeRate of payment changed
    // 07  10.06.08 az.mz  Date in ExchangeRate-Calculation changed from 0D to Workdate
    //                     Diffenent between All/Paid ClosingInvLines Rate of payment
    //                     No Calcutate of Net-Amounts for Exchange-Rate-Diff
    //                     change TableRelation in field "CV Ledger Entry No. AdvPay."
    // 08  17.07.08 az.mz  re-activate of old logic of find Applying Payments (only for migrated data nessecary)
    // 09  12.09.08 az.mz  Calc NetAmounts
    // 10  25.09.08 az.mz  Expand filter of Apply-Find with 'Unapplied'
    // 11  27.10.08 az.mz  Delete message for Tests + changed sign of Purchase Exchrate ClosingCredMemo
    // 12  06.11.09 az.mz  use Factor from Invoiceline to handel more then one Inv.Sales Line (new function GetFactorOfAdvLine)
    // 13  26.07.10 az.mz  deactivate point 12
    //                     changed calculate of PayRatioOfInv (change az07.mz)
    // 14  02.11.11 stw    Add Missing Captions
    // 15  29.11.11 mz     in UpdateWhilePostSalesDoc and UpdateWhilePostPurchDoc Findlast with 'if'
    // 16  13.08.13 mr     223 Fields for UserID enlarged to 50
    // 17  01.07.14 az.mz  check, if Closing Entries exist
    // 17  21.04.15 mz     Error in UpdateWhilePostSalesDoc/UpdateWhilePostPurchDoc and not all was paid:
    //                     Key 'Document Type,Document No.,Document Line No.,Entry Type' expand with Sumfield 'Adv. Payment Amount'
    // 18  25.02.16 stw    Delete Old Code in Brackets (2010 or older)
    //                     Automatic Line Breaking..
    //                     English Captions adapted to FieldNames
    // 019 2016-04-22  mz  Correction UpdateClCMEntryFromSalesLine consider Real.Inv
    // 020 2023-03-31  ahz Add CumulatedPurchLineAmount (HOER46-76)
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2023-04-27  sk      HOER46-76    do check only if not RecreateSalesLine

    Caption = 'Advance Closing Cred.M. Entry';
    DrillDownPageID = "Adv. Closing Credit M. Entries";
    LookupPageID = "Adv. Closing Credit M. Entries";

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
        }
        field(2; "CV Ledger Entry No. AdvCCM"; Integer)
        {
            Caption = 'Cust. Ledger Entry No.';
            TableRelation = "Cust. Ledger Entry";
        }
        field(3; "Entry Type"; Option)
        {
            Caption = 'Entry Type';
            OptionCaption = ' ,Closing Credit Memo,Exchange Rate Difference';
            OptionMembers = " ","Closing Credit Memo","Exchange Rate Difference";
        }
        field(4; "Posting Date"; Date)
        {
            Caption = 'Posting Date';
        }
        field(5; "Document Type"; Option)
        {
            Caption = 'Document Type';
            OptionCaption = ' ,Payment,Invoice,Credit Memo,Finance Charge Memo,Reminder,Refund';
            OptionMembers = " ",Payment,Invoice,"Credit Memo","Finance Charge Memo",Reminder,Refund;
        }
        field(6; "Document No."; Code[20])
        {
            Caption = 'Document No.';
        }
        field(7; Amount; Decimal)
        {
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            Caption = 'Amount';
        }
        field(8; "Amount (LCY)"; Decimal)
        {
            AutoFormatType = 1;
            Caption = 'Amount (LCY)';
        }
        field(9; "Cust./Vend. No."; Code[20])
        {
            Caption = 'Customer No.';
            TableRelation = Customer;
        }
        field(10; "Currency Code"; Code[10])
        {
            Caption = 'Currency Code';
            TableRelation = Currency;
        }
        field(11; "User ID"; Code[50])
        {
            Caption = 'User ID';
            DataClassification = EndUserIdentifiableInformation;
            TableRelation = User."User Name";
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;

            trigger OnLookup()
            var
                LoginMgt: Codeunit "User Management";
            begin
                LoginMgt.LookupUserID("User ID");
            end;
        }
        field(12; "Source Code"; Code[10])
        {
            Caption = 'Source Code';
            TableRelation = "Source Code";
        }
        field(13; "Transaction No."; Integer)
        {
            Caption = 'Transaction No.';
        }
        field(14; "Journal Batch Name"; Code[10])
        {
            Caption = 'Journal Batch Name';
            //This property is currently not supported
            //TestTableRelation = false;
        }
        field(15; "Reason Code"; Code[10])
        {
            Caption = 'Reason Code';
            TableRelation = "Reason Code";
        }
        field(16; "Document Line No."; Integer)
        {
            Caption = 'Document Line No.';
            Description = 'Zeilennr. in SR';
        }
        field(17; "Source Type"; Option)
        {
            Caption = 'Source Type';
            OptionCaption = 'Sales,Job,Purchase';
            OptionMembers = Sales,Job,Purchase;
        }
        field(18; "Source No."; Code[20])
        {
            Caption = 'Source No.';
        }
        field(67420; Advance; Boolean)
        {
            Caption = 'Advance';
        }
        field(67421; "Advance Document Type"; Option)
        {
            Caption = 'Advance Document Type';
            OptionCaption = ' ,AdvPayment,AdvInvoice,AdvCredit Memo,AdvClos. Credit Memo';
            OptionMembers = " ",AdvPayment,AdvInvoice,"AdvCredit Memo","AdvClos. Credit Memo";
        }
        field(67422; "Net Amount"; Decimal)
        {
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            Caption = 'Net Amount';
        }
        field(67423; "Net Amount (LCY)"; Decimal)
        {
            AutoFormatType = 1;
            Caption = 'Net Amount (LCY)';
        }
        field(67424; Correction; Boolean)
        {
            Caption = 'Correction';
        }
        field(67430; "C/V Ledg. Entry No. Adv. Pay."; Integer)
        {
            Caption = 'Cust./Vend. Ledg. Entry No. Adv. Pay.';
            TableRelation = IF ("Entry Sourcetype" = CONST (Customer)) "Cust. Ledger Entry"
            ELSE
            IF ("Entry Sourcetype" = CONST (Vendor)) "Vendor Ledger Entry";
        }
        field(67431; "Adv. Payment Amount"; Decimal)
        {
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            Caption = 'Adv. Payment Amount';
        }
        field(67432; "Adv. Payment Amount (LCY)"; Decimal)
        {
            AutoFormatType = 1;
            Caption = 'Adv. Payment Amount (LCY)';
        }
        field(67433; "Adv. Payment Net Amount"; Decimal)
        {
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            Caption = 'Adv. Payment Net Amount';
        }
        field(67434; "Adv. Payment Net Amount (LCY)"; Decimal)
        {
            AutoFormatType = 1;
            Caption = 'Adv. Payment Net Amount (LCY)';
        }
        field(67435; "C/V Ledg. Entry No. Adv. Inv."; Integer)
        {
            Caption = 'Cust./Vend. Ledg. Entry No. Adv. Inv.';
            TableRelation = IF ("Entry Sourcetype" = CONST (Customer)) "Cust. Ledger Entry"
            ELSE
            IF ("Entry Sourcetype" = CONST (Vendor)) "Vendor Ledger Entry";
        }
        field(67436; "Entry Sourcetype"; Option)
        {
            Caption = 'Entry Sourcetype';
            OptionCaption = ' ,Customer,Vendor';
            OptionMembers = " ",Customer,Vendor;
        }
        field(67437; "Adv. Closing Amount (LCY)"; Decimal)
        {
            AutoFormatType = 1;
            Caption = 'Adv. Closing Amount (LCY)';
        }
        field(67438; "Adv. Closing Net Amount (LCY)"; Decimal)
        {
            AutoFormatType = 1;
            Caption = 'Adv. Closing Net Amount (LCY)';
        }
        field(67439; "Adv. Cl. Exch. Rate. Diff."; Decimal)
        {
            Caption = 'Adv. Cl. Exch. Rate. Diff.';
        }
        field(67440; "Adv. Cl. Exch. Rate. Net Diff."; Decimal)
        {
            Caption = 'Adv. Cl. Exch. Rate. Net Diff.';
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
        }
        key(Key2; "Document Type", "Document No.", "Document Line No.", "Entry Type")
        {
            SumIndexFields = "Adv. Cl. Exch. Rate. Diff.", "Adv. Closing Amount (LCY)", "Adv. Closing Net Amount (LCY)", "Adv. Payment Amount";
        }
        key(Key3; "C/V Ledg. Entry No. Adv. Pay.")
        {
        }
    }

    fieldgroups
    {
    }

    var
        AdvPayCustLedgEntry: Record "Cust. Ledger Entry";
        AdvPayCustLedgEntry2: Record "Cust. Ledger Entry";
        AdvInvCustLedgEntry2: Record "Cust. Ledger Entry";
        AdvPayVendLedgEntry: Record "Vendor Ledger Entry";
        AdvPayVendLedgEntry2: Record "Vendor Ledger Entry";
        AdvInvVendLedgEntry2: Record "Vendor Ledger Entry";
        AdvClCredMemoEntry: Record "Advance Closing Cred.M. Entry";
        CurrencyClInv: Record Currency;
        CurrExchRate: Record "Currency Exchange Rate";
        SalesHeader: Record "Sales Header";
        PurchHeader: Record "Purchase Header";
        SalesAdvMgt: Codeunit "Auto. Posting Sales";
        AdvInvRemAmtinclVAT: Decimal;
        AdvInvRemAmtexclVAT: Decimal;
        AdvPayRemAmtinclVAT: Decimal;
        AdvPayRemAmtexclVAT: Decimal;
        AdvPayCurrencyFactor: Decimal;
        LastCLInvEntryNo: Integer;
        Text67420: Label 'The Closing Invoice %1 have first to be posted.';
        Text67421: Label 'Maximum Amount to close is %1.';
        AdvInvRemAmtinclVATFactor: Decimal;
        PartInvAmt: Boolean;
        _KVS_: Integer;
        SingleInstanceMgt: Codeunit "Single Instance Mgt";

    [Scope('Internal')]
    procedure CreateClCMEntryFromSalesLine(AdvInvCustLedgEntry: Record "Cust. Ledger Entry"; SalesLine: Record "Sales Line"; SHCurrFactor: Decimal)
    var
        DtldCustLedgEntryLoc: Record "Detailed Cust. Ledg. Entry";
    begin
        // start az02.mz
        // Umrechnung der Schlussrechnungszeile ohne Währung in die Zahlungswährung zurückgestellt: vorerst wird keine Kurssdiff. errechnet
        if (SalesLine."Currency Code" = '') or (SHCurrFactor = 0) then
            exit;

        SalesHeader.Get(SalesLine."Document Type", SalesLine."Document No.");
        AdvInvRemAmtexclVAT := AdvInvCustLedgEntry."Net Amount";
        // + AdvInvCustLedgEntry."Net Amount Credit"+
        //   AdvInvCustLedgEntry."Net Amount Closing";

        AdvInvRemAmtinclVAT := AdvInvCustLedgEntry.Amount;
        // + AdvInvCustLedgEntry."Amount Credit"+ AdvInvCustLedgEntry."Amount Closing"; bereit in Vorbereitung in Tab36 abgezoagen
        if SalesLine."Amount Including VAT" <> 0 then
            if SalesLine."Amount Including VAT" < AdvInvRemAmtinclVAT then begin
                AdvInvRemAmtexclVAT := SalesLine.Amount;
                AdvInvRemAmtinclVAT := SalesLine."Amount Including VAT";
            end;

        AdvClCredMemoEntry.Reset;
        AdvClCredMemoEntry.SetCurrentKey("Document Type", "Document No.", "Document Line No.", "Entry Type");
        AdvClCredMemoEntry.SetRange("Document Type", AdvClCredMemoEntry."Document Type"::"Credit Memo");
        AdvClCredMemoEntry.SetRange("Document No.", SalesLine."Document No.");
        AdvClCredMemoEntry.SetRange("Document Line No.", SalesLine."Line No.");
        AdvClCredMemoEntry.SetRange("Entry Type", AdvClCredMemoEntry."Entry Type"::"Exchange Rate Difference");
        AdvClCredMemoEntry.DeleteAll;

        AdvClCredMemoEntry.Reset;
        LastCLInvEntryNo := 0;
        if AdvClCredMemoEntry.FindLast then
            LastCLInvEntryNo := AdvClCredMemoEntry."Entry No.";

        if SalesLine."Currency Code" <> '' then
            CurrencyClInv.Get(SalesLine."Currency Code")
        else
            Clear(CurrencyClInv);

        // start az07.mz
        DtldCustLedgEntryLoc.Reset;
        DtldCustLedgEntryLoc.SetCurrentKey("Cust. Ledger Entry No.", "Entry Type", "Document Type", "Posting Date");
        DtldCustLedgEntryLoc.SetRange("Cust. Ledger Entry No.", AdvInvCustLedgEntry."Entry No.");
        DtldCustLedgEntryLoc.SetRange("Entry Type", DtldCustLedgEntryLoc."Entry Type"::Application);
        DtldCustLedgEntryLoc.SetRange("Document Type", DtldCustLedgEntryLoc."Document Type"::Payment);
        // start az10.mz
        DtldCustLedgEntryLoc.SetRange(Unapplied, false);
        // stop az10.mz
        // start az08.mz
        DtldCustLedgEntryLoc.SetRange("Applied Cust. Ledger Entry No.", 0);
        if DtldCustLedgEntryLoc.FindFirst then begin
            // alte Logik zum finden der Ausgleichsposten
            AdvPayCustLedgEntry.Reset;
            AdvPayCustLedgEntry.SetCurrentKey("Closed by Entry No.");
            AdvPayCustLedgEntry.SetRange("Closed by Entry No.", AdvInvCustLedgEntry."Entry No.");
            AdvPayCustLedgEntry.SetRange("Document Type", AdvPayCustLedgEntry."Document Type"::Payment);
            AdvPayCustLedgEntry.SetRange(Reversed, false);
            if AdvPayCustLedgEntry.FindSet then
                repeat
                    InsertClCMEntryFromSalesLine(AdvInvCustLedgEntry, SalesLine, SHCurrFactor);
                until (AdvPayCustLedgEntry.Next = 0) or (AdvInvRemAmtinclVAT = 0);

            if (AdvInvCustLedgEntry."Closed by Entry No." <> 0) and (AdvInvRemAmtinclVAT <> 0) then begin
                AdvPayCustLedgEntry.Get(AdvInvCustLedgEntry."Closed by Entry No.");
                if (AdvPayCustLedgEntry."Document Type" = AdvPayCustLedgEntry."Document Type"::Payment)
                   // start az07.mz
                   //    AND (AdvPayCustLedgEntry."Currency Code" = CurrencyClInv.Code)
                   // stop az07.mz
                   and not AdvPayCustLedgEntry.Reversed
                then begin
                    InsertClCMEntryFromSalesLine(AdvInvCustLedgEntry, SalesLine, SHCurrFactor);
                end;
            end;
        end else begin
            DtldCustLedgEntryLoc.SetRange("Applied Cust. Ledger Entry No.");
            // stop az08.mz
            if DtldCustLedgEntryLoc.FindSet then
                repeat
                    AdvPayCustLedgEntry.Get(DtldCustLedgEntryLoc."Applied Cust. Ledger Entry No.");
                    InsertClCMEntryFromSalesLine(AdvInvCustLedgEntry, SalesLine, SHCurrFactor);
                until (DtldCustLedgEntryLoc.Next = 0) or (AdvInvRemAmtinclVAT = 0);
            // start az08.mz
        end;
        // stop az02.mz + az07.mz + az08.mz
    end;

    [Scope('Internal')]
    procedure CreateClCMEntryFromPurchLine(AdvInvVendLedgEntry: Record "Vendor Ledger Entry"; PurchLine: Record "Purchase Line"; SHCurrFactor: Decimal)
    var
        DtldVendLedgEntryLoc: Record "Detailed Vendor Ledg. Entry";
    begin
        // start az02.mz
        // Umrechnung der Schlussrechnungszeile ohne Währung in die Zahlungswährung zurückgestellt: vorerst wird keine Kurssdiff. errechnet
        if (PurchLine."Currency Code" = '') or (SHCurrFactor = 0) then
            exit;

        PurchHeader.Get(PurchLine."Document Type", PurchLine."Document No.");
        AdvInvRemAmtexclVAT := AdvInvVendLedgEntry."Net Amount";
        // + AdvInvVendLedgEntry."Net Amount Credit"+
        //  AdvInvVendLedgEntry."Net Amount Closing";

        AdvInvRemAmtinclVAT := AdvInvVendLedgEntry.Amount;

        if PurchLine."Amount Including VAT" <> 0 then
            if PurchLine."Amount Including VAT" < AdvInvRemAmtinclVAT then begin
                AdvInvRemAmtexclVAT := PurchLine.Amount;
                AdvInvRemAmtinclVAT := PurchLine."Amount Including VAT";
            end;

        AdvClCredMemoEntry.Reset;
        AdvClCredMemoEntry.SetCurrentKey("Document Type", "Document No.", "Document Line No.", "Entry Type");
        AdvClCredMemoEntry.SetRange("Document Type", AdvClCredMemoEntry."Document Type"::"Credit Memo");
        AdvClCredMemoEntry.SetRange("Document No.", PurchLine."Document No.");
        AdvClCredMemoEntry.SetRange("Document Line No.", PurchLine."Line No.");
        AdvClCredMemoEntry.SetRange("Entry Type", AdvClCredMemoEntry."Entry Type"::"Exchange Rate Difference");
        AdvClCredMemoEntry.DeleteAll;

        AdvClCredMemoEntry.Reset;
        LastCLInvEntryNo := 0;
        if AdvClCredMemoEntry.FindLast then
            LastCLInvEntryNo := AdvClCredMemoEntry."Entry No.";

        if PurchLine."Currency Code" <> '' then
            CurrencyClInv.Get(PurchLine."Currency Code")
        else
            Clear(CurrencyClInv);

        // start az07.mz
        // Block umgestellt auf die Logik von Detail. Posten (wegen Teilausgleichen)
        DtldVendLedgEntryLoc.Reset;
        DtldVendLedgEntryLoc.SetCurrentKey("Vendor Ledger Entry No.", "Entry Type", "Document Type", "Posting Date");
        DtldVendLedgEntryLoc.SetRange("Vendor Ledger Entry No.", AdvInvVendLedgEntry."Entry No.");
        DtldVendLedgEntryLoc.SetRange("Entry Type", DtldVendLedgEntryLoc."Entry Type"::Application);
        DtldVendLedgEntryLoc.SetRange("Document Type", DtldVendLedgEntryLoc."Document Type"::Payment);
        // start az10.mz
        DtldVendLedgEntryLoc.SetRange(Unapplied, false);
        // stop az10.mz
        // start az08.mz
        DtldVendLedgEntryLoc.SetRange("Applied Vend. Ledger Entry No.", 0);
        if DtldVendLedgEntryLoc.FindFirst then begin
            // alte Logik zum finden der Ausgleichsposten
            AdvPayVendLedgEntry.Reset;
            AdvPayVendLedgEntry.SetCurrentKey("Closed by Entry No.");
            AdvPayVendLedgEntry.SetRange("Closed by Entry No.", AdvInvVendLedgEntry."Entry No.");
            AdvPayVendLedgEntry.SetRange("Document Type", AdvPayVendLedgEntry."Document Type"::Payment);
            AdvPayVendLedgEntry.SetRange(Reversed, false);
            if AdvPayVendLedgEntry.FindSet then
                repeat
                    InsertClCMEntryFromPurchLine(AdvInvVendLedgEntry, PurchLine, SHCurrFactor);
                until (AdvPayVendLedgEntry.Next = 0) or (AdvInvRemAmtinclVAT = 0);

            if (AdvInvVendLedgEntry."Closed by Entry No." <> 0) and (AdvInvRemAmtinclVAT <> 0) then begin
                AdvPayVendLedgEntry.Get(AdvInvVendLedgEntry."Closed by Entry No.");
                if (AdvPayVendLedgEntry."Document Type" = AdvPayVendLedgEntry."Document Type"::Payment)
                   // start az07.mz
                   //    AND (AdvPayVendLedgEntry."Currency Code" = CurrencyClInv.Code)
                   // stop az07.mz
                   and not AdvPayVendLedgEntry.Reversed
                then begin
                    InsertClCMEntryFromPurchLine(AdvInvVendLedgEntry, PurchLine, SHCurrFactor);
                end;
            end;
        end else begin
            DtldVendLedgEntryLoc.SetRange("Applied Vend. Ledger Entry No.");
            // stop az08.mz
            if DtldVendLedgEntryLoc.FindSet then
                repeat
                    AdvPayVendLedgEntry.Get(DtldVendLedgEntryLoc."Applied Vend. Ledger Entry No.");
                    InsertClCMEntryFromPurchLine(AdvInvVendLedgEntry, PurchLine, SHCurrFactor);
                until (DtldVendLedgEntryLoc.Next = 0) or (AdvInvRemAmtinclVAT = 0);
            // start az08.mz
        end;
        // stop az02.mz + az07.mz + az08.mz
    end;

    [Scope('Internal')]
    procedure InsertClCMEntryFromSalesLine(var AdvInvCustLedgEntry: Record "Cust. Ledger Entry"; var SalesLine: Record "Sales Line"; SHCurrFactor: Decimal)
    var
        AdvInvCustLedgEntryLoc: Record "Cust. Ledger Entry";
        AdvPayDtldCustLedgEntryLoc: Record "Detailed Cust. Ledg. Entry";
        SalesSetupLoc: Record "Sales & Receivables Setup";
        CurrLoc: Record Currency;
        PayRatioOfInv: Decimal;
    begin
        // start az02.mz
        if (AdvPayCustLedgEntry."Currency Code" = '') and
           (SalesLine."Currency Code" = '')
        then
            exit;

        // Umrechnung der Schlussrechnungszeile in die Währung der Zahlung vorerst zurückgestellt
        // if (SalesLine."Currency Code" = '') and (SHCurrFactor = 0) then begin
        // AdvInvCustLedgEntry2 := AdvPayCustLedgEntry;
        // AdvPayCustLedgEntry := AdvInvCustLedgEntry;
        // AdvInvCustLedgEntry := AdvInvCustLedgEntry2;
        // end;

        // start az06.mz
        // AdvPayCustLedgEntry.CALCFIELDS(Amount,"Amount Closing of Paym.","Original Amt. (LCY)",
        AdvPayCustLedgEntry.CalcFields(Amount, "Original Amount", "Amount Closing of Paym.", "Original Amt. (LCY)",
        // stop az06.mz
          "Amount (LCY)", "Amount Closing (LCY) of Paym.",
          "Net Amount", "Net Amount (LCY)", "Net Amount Closing of Paym.", "Net Amount Closing (LCY) of Pa");

        AdvPayCustLedgEntry2 := AdvPayCustLedgEntry;

        // start az07.mz ZahlungsAnteil von Anz.Rechn. ermitteln
        SalesSetupLoc.Get;
        AdvInvCustLedgEntryLoc.Get(SalesLine."Entry No. Advance Entry");
        AdvInvCustLedgEntryLoc.CalcFields(Amount, "Amount (LCY)", "Original Amount", "Amount Paid", "Original Amt. (LCY)", "Amount Paid (LCY)");

        // Fall 1 Zahlung -> ausgl.mit mehreren Rechn.Posten
        AdvPayDtldCustLedgEntryLoc.Reset;
        // AdvPayDtldCustLedgEntryLoc.SETCURRENTKEY("Applied Cust. Ledger Entry No.","Entry Type");
        AdvPayDtldCustLedgEntryLoc.SetRange("Cust. Ledger Entry No.", AdvInvCustLedgEntryLoc."Entry No."); // Rechnungsposten
        // start az13.mz
        // AdvPayDtldCustLedgEntryLoc.SETRANGE("Applied Cust. Ledger Entry No.",AdvPayCustLedgEntry."Entry No."); // Zahlungsposten
        // stop az13.mz
        AdvPayDtldCustLedgEntryLoc.SetRange("Entry Type", AdvPayDtldCustLedgEntryLoc."Entry Type"::Application);
        // start az12.mz
        AdvPayDtldCustLedgEntryLoc.SetRange(Unapplied, false);
        // stop az12.mz
        if AdvPayDtldCustLedgEntryLoc.FindSet then begin
            // start az13.mz
            AdvPayCustLedgEntry."Amount (LCY)" := 0;
            AdvPayCustLedgEntry.Amount := 0;
            repeat
                // AdvPayCustLedgEntry."Amount (LCY)" := AdvPayDtldCustLedgEntryLoc."Amount (LCY)";
                // AdvPayCustLedgEntry.Amount := AdvPayDtldCustLedgEntryLoc.Amount;
                AdvPayCustLedgEntry."Amount (LCY)" := AdvPayCustLedgEntry."Amount (LCY)" + AdvPayDtldCustLedgEntryLoc."Amount (LCY)";
                AdvPayCustLedgEntry.Amount := AdvPayCustLedgEntry.Amount + AdvPayDtldCustLedgEntryLoc.Amount;
            until AdvPayDtldCustLedgEntryLoc.Next = 0;
            // stop az13.mz
        end;

        if SalesSetupLoc."Adv. Invoice in Closing CM" = SalesSetupLoc."Adv. Invoice in Closing CM"::All then begin
            if AdvInvCustLedgEntryLoc."Currency Code" <> AdvPayCustLedgEntry."Currency Code" then begin
                if AdvPayCustLedgEntry."Currency Code" <> '' then begin
                    CurrLoc.Get(AdvPayCustLedgEntry."Currency Code");
                    AdvInvCustLedgEntryLoc.Amount :=
                      Round(
                      CurrExchRate.ExchangeAmtLCYToFCY(
                        WorkDate,
                        AdvPayCustLedgEntry."Currency Code",
                        AdvInvCustLedgEntryLoc."Amount (LCY)",
                        AdvPayCustLedgEntry."Original Currency Factor"), CurrLoc."Amount Rounding Precision");
                end else
                    AdvInvCustLedgEntryLoc.Amount := AdvInvCustLedgEntryLoc."Amount (LCY)";
            end;
            if Abs(AdvInvCustLedgEntryLoc.Amount) <> Abs(AdvPayCustLedgEntry.Amount) then
                PayRatioOfInv := Abs(AdvPayCustLedgEntry.Amount) / Abs(AdvInvCustLedgEntryLoc.Amount)
            else
                PayRatioOfInv := 1;
        end else begin  // Gezahlte
            if Abs(AdvInvCustLedgEntryLoc."Amount Paid (LCY)") <> Abs(AdvPayCustLedgEntry."Amount (LCY)") then
                PayRatioOfInv := Abs(AdvPayCustLedgEntry."Amount (LCY)") / Abs(AdvInvCustLedgEntryLoc."Amount Paid (LCY)")
            else
                PayRatioOfInv := 1;
        end;
        // stop az07.mz

        if AdvPayCustLedgEntry."Currency Code" <> CurrencyClInv.Code then begin
            // Umrechnung Zahlungsbetrag in MW -> Ursp. Betrag ist abzgl Skonto, daher dieser nicht verwendbar
            // start az07.mz
            if AdvPayCustLedgEntry."Currency Code" <> '' then begin
                CurrLoc.Get(AdvPayCustLedgEntry."Currency Code");
                AdvPayCustLedgEntry."Amount (LCY)" :=
                  Round(
                  CurrExchRate.ExchangeAmtFCYToLCY(
                    WorkDate,
                    AdvPayCustLedgEntry."Currency Code",
                    AdvPayCustLedgEntry.Amount,
                    AdvPayCustLedgEntry."Original Currency Factor"), CurrLoc."Amount Rounding Precision");
            end;
            // stop az07.mz
            if CurrencyClInv.Code = '' then begin
                AdvPayCustLedgEntry.Amount := AdvPayCustLedgEntry."Amount (LCY)";
                AdvPayCustLedgEntry."Amount Closing of Paym." := AdvPayCustLedgEntry."Amount Closing (LCY) of Paym.";
            end else begin
                AdvPayCustLedgEntry.Amount :=
                  Round(
                  CurrExchRate.ExchangeAmtLCYToFCY(
                    // start az07.mz
                    //0D,
                    WorkDate,
                    // stop az07.mz
                    CurrencyClInv.Code,
                    AdvPayCustLedgEntry."Amount (LCY)",
                    SHCurrFactor), CurrencyClInv."Amount Rounding Precision");

                AdvPayCustLedgEntry."Amount Closing of Paym." :=
                  Round(
                  CurrExchRate.ExchangeAmtLCYToFCY(
                    // start az07.mz
                    //0D,
                    WorkDate,
                    // stop az07.mz
                    CurrencyClInv.Code,
                    AdvPayCustLedgEntry."Amount Closing (LCY) of Paym.",
                    SHCurrFactor), CurrencyClInv."Amount Rounding Precision");
            end;
            AdvPayCustLedgEntry."Currency Code" := CurrencyClInv.Code;
            // start az07.mz
            AdvPayCustLedgEntry."Original Currency Factor" := SHCurrFactor;
            // stop az07.mz
        end;

        if AdvPayCustLedgEntry."Currency Code" = CurrencyClInv.Code then begin
            if AdvInvRemAmtinclVAT <> 0 then begin
                AdvPayRemAmtexclVAT := AdvPayCustLedgEntry."Net Amount" - AdvPayCustLedgEntry."Net Amount Closing of Paym.";
                // start az12.mz
                // AdvPayRemAmtinclVAT := AdvPayCustLedgEntry.Amount - AdvPayCustLedgEntry."Amount Closing of Paym.";
                GetFactorOfAdvLine(0, AdvInvCustLedgEntry, AdvInvVendLedgEntry2, SalesLine."Adv.Invoice Line No.");
                AdvPayRemAmtinclVAT := AdvPayCustLedgEntry.Amount * AdvInvRemAmtinclVATFactor;
                // stop az12.mz
                if AdvPayRemAmtinclVAT <> 0 then begin
                    if (AdvInvRemAmtinclVAT + AdvPayRemAmtinclVAT) < 0 then begin
                        AdvPayRemAmtexclVAT := -AdvInvRemAmtexclVAT;
                        AdvPayRemAmtinclVAT := -AdvInvRemAmtinclVAT;
                    end;
                    AdvInvRemAmtexclVAT := AdvInvRemAmtexclVAT + AdvPayRemAmtexclVAT;
                    AdvInvRemAmtinclVAT := AdvInvRemAmtinclVAT + AdvPayRemAmtinclVAT;
                    // start az06.mz az07.mz zurückgeändert (Währung / Kurs von SR) Kurs aus Deb.Posten
                    // AdvPayCurrencyFactor := AdvPayCustLedgEntry.Amount / AdvPayCustLedgEntry."Original Amt. (LCY)";
                    // AdvPayCurrencyFactor := AdvPayCustLedgEntry."Original Amount" / AdvPayCustLedgEntry."Original Amt. (LCY)";
                    // stop az06.mz az07.mz
                    AdvClCredMemoEntry.Reset;
                    AdvClCredMemoEntry.SetCurrentKey("C/V Ledg. Entry No. Adv. Pay.");
                    AdvClCredMemoEntry.SetRange("C/V Ledg. Entry No. Adv. Pay.", AdvPayCustLedgEntry."Entry No.");
                    AdvClCredMemoEntry.SetRange("C/V Ledg. Entry No. Adv. Inv.", AdvInvCustLedgEntry."Entry No.");
                    // start az04.mz
                    AdvClCredMemoEntry.SetFilter("Document No.", '<>%1', SalesLine."Document No.");
                    // stop az04.mz
                    if AdvClCredMemoEntry.FindFirst then
                        Error(Text67420, AdvClCredMemoEntry."Document No.");

                    AdvClCredMemoEntry.Reset;
                    AdvClCredMemoEntry.Init;
                    LastCLInvEntryNo := LastCLInvEntryNo + 1;
                    AdvClCredMemoEntry."Entry No." := LastCLInvEntryNo;
                    AdvClCredMemoEntry.Insert;
                    AdvClCredMemoEntry."Entry Type" := AdvClCredMemoEntry."Entry Type"::"Exchange Rate Difference";
                    AdvClCredMemoEntry."Document Type" := AdvClCredMemoEntry."Document Type"::"Credit Memo";
                    AdvClCredMemoEntry."Document No." := SalesLine."Document No.";
                    AdvClCredMemoEntry."Document Line No." := SalesLine."Line No.";
                    AdvClCredMemoEntry."C/V Ledg. Entry No. Adv. Pay." := AdvPayCustLedgEntry."Entry No.";
                    AdvClCredMemoEntry."Currency Code" := SalesLine."Currency Code";
                    AdvClCredMemoEntry.Advance := false;
                    AdvClCredMemoEntry."Advance Document Type" := AdvClCredMemoEntry."Advance Document Type"::"AdvClos. Credit Memo";
                    AdvClCredMemoEntry."C/V Ledg. Entry No. Adv. Inv." := AdvInvCustLedgEntry."Entry No.";
                    AdvClCredMemoEntry."Adv. Payment Amount" := AdvPayRemAmtinclVAT;
                    // start az07.mz
                    // AdvClCredMemoEntry."Adv. Payment Amount (LCY)" := ROUND(AdvPayRemAmtinclVAT / AdvPayCurrencyFactor);
                    // AdvClCredMemoEntry."Adv. Closing Amount (LCY)" := ROUND(AdvPayRemAmtinclVAT / SHCurrFactor);
                    AdvClCredMemoEntry."Adv. Payment Amount (LCY)" := Round(AdvPayRemAmtinclVAT / AdvPayCustLedgEntry."Original Currency Factor");
                    AdvClCredMemoEntry."Adv. Closing Amount (LCY)" := Round(((-AdvInvCustLedgEntry.Amount) * PayRatioOfInv) / SHCurrFactor);
                    // stop az07.mz
                    AdvClCredMemoEntry."Adv. Cl. Exch. Rate. Diff." :=
                      AdvClCredMemoEntry."Adv. Payment Amount (LCY)" - AdvClCredMemoEntry."Adv. Closing Amount (LCY)";

                    // start az09.mz
                    if AdvInvCustLedgEntryLoc."VAT Factor" <> 0 then begin
                        AdvClCredMemoEntry."Adv. Payment Net Amount" :=
                          Round(
                           AdvClCredMemoEntry."Adv. Payment Amount" / (1 + (AdvInvCustLedgEntryLoc."VAT Factor" / 100)));
                        AdvClCredMemoEntry."Adv. Payment Net Amount (LCY)" :=
                          Round(
                           AdvClCredMemoEntry."Adv. Payment Amount (LCY)" / (1 + (AdvInvCustLedgEntryLoc."VAT Factor" / 100)));
                        AdvClCredMemoEntry."Adv. Closing Net Amount (LCY)" :=
                          Round(
                           AdvClCredMemoEntry."Adv. Closing Amount (LCY)" / (1 + (AdvInvCustLedgEntryLoc."VAT Factor" / 100)));
                    end else begin
                        AdvClCredMemoEntry."Adv. Payment Net Amount" := AdvClCredMemoEntry."Adv. Payment Amount";
                        AdvClCredMemoEntry."Adv. Payment Net Amount (LCY)" := AdvClCredMemoEntry."Adv. Payment Amount (LCY)";
                        AdvClCredMemoEntry."Adv. Closing Net Amount (LCY)" := AdvClCredMemoEntry."Adv. Closing Amount (LCY)";
                    end;
                    AdvClCredMemoEntry."Adv. Cl. Exch. Rate. Net Diff." :=
                      AdvClCredMemoEntry."Adv. Payment Net Amount (LCY)" - AdvClCredMemoEntry."Adv. Closing Net Amount (LCY)";
                    // stop az09.mz

                    AdvClCredMemoEntry."Posting Date" := SalesHeader."Posting Date";
                    AdvClCredMemoEntry."Cust./Vend. No." := SalesLine."Bill-to Customer No.";
                    AdvClCredMemoEntry."Entry Sourcetype" := AdvClCredMemoEntry."Entry Sourcetype"::Customer;
                    AdvClCredMemoEntry."Source Type" := AdvInvCustLedgEntry."Adv. Source Type";
                    AdvClCredMemoEntry."Source No." := AdvInvCustLedgEntry."Adv. Source No.";
                    AdvClCredMemoEntry.Modify;
                end;
            end;
        end;
        // stop az02.mz
    end;

    [Scope('Internal')]
    procedure InsertClCMEntryFromPurchLine(var AdvInvVendLedgEntry: Record "Vendor Ledger Entry"; var PurchLine: Record "Purchase Line"; SHCurrFactor: Decimal)
    var
        PurchSetupLoc: Record "Purchases & Payables Setup";
        AdvInvVendLedgEntryLoc: Record "Vendor Ledger Entry";
        AdvPayDtldVendLedgEntryLoc: Record "Detailed Vendor Ledg. Entry";
        CurrLoc: Record Currency;
        PayRatioOfInv: Decimal;
    begin
        // start az02.mz
        if (AdvPayVendLedgEntry."Currency Code" = '') and
           (PurchLine."Currency Code" = '')
        then
            exit;

        // Umrechnung der Schlussrechnungszeile in die Währung der Zahlung vorerst zurückgestellt
        // if (PurchLine."Currency Code" = '') and (SHCurrFactor = 0) then begin
        // AdvInvVendLedgEntry2 := AdvPayVendLedgEntry;
        // AdvPayVendLedgEntry := AdvInvVendLedgEntry;
        // AdvInvVendLedgEntry := AdvInvVendLedgEntry2;
        // end;

        // start az06.mz
        // AdvPayVendLedgEntry.CALCFIELDS(Amount,"Amount Closing of Paym.","Original Amt. (LCY)",
        AdvPayVendLedgEntry.CalcFields(Amount, "Original Amount", "Amount Closing of Paym.", "Original Amt. (LCY)",
        // stop az06.mz
          "Amount (LCY)", "Amount Closing (LCY) of Paym.",
          "Net Amount", "Net Amount (LCY)", "Net Amount Closing of Paym.", "Net Amount Closing (LCY) of Pa");
        AdvPayVendLedgEntry2 := AdvPayVendLedgEntry;

        // start az07.mz ZahlungsAnteil von Anz.Rechn. ermitteln
        PurchSetupLoc.Get;
        AdvInvVendLedgEntryLoc.Get(PurchLine."Entry No. Advance Entry");
        AdvInvVendLedgEntryLoc.CalcFields(Amount, "Amount (LCY)", "Original Amount", "Amount Paid", "Original Amt. (LCY)", "Amount Paid (LCY)");
        // Fall 1 Zahlung -> ausgl.mit mehreren Rechn.Posten
        AdvPayDtldVendLedgEntryLoc.Reset;
        // AdvPayDtldVendLedgEntryLoc.SETCURRENTKEY("Applied Vend. Ledger Entry No.","Entry Type");
        AdvPayDtldVendLedgEntryLoc.SetRange("Vendor Ledger Entry No.", AdvInvVendLedgEntryLoc."Entry No."); // Rechnungsposten
        // start az13.mz
        // AdvPayDtldVendLedgEntryLoc.SETRANGE("Applied Vend. Ledger Entry No.",AdvPayVendLedgEntry."Entry No."); // Zahlungsposten
        // sop az13.mz
        AdvPayDtldVendLedgEntryLoc.SetRange("Entry Type", AdvPayDtldVendLedgEntryLoc."Entry Type"::Application);
        // start az12.mz
        AdvPayDtldVendLedgEntryLoc.SetRange(Unapplied, false);
        // stop az12.mz
        if AdvPayDtldVendLedgEntryLoc.FindSet then begin
            // start az13.mz
            AdvPayVendLedgEntry."Amount (LCY)" := 0;
            AdvPayVendLedgEntry.Amount := 0;
            repeat
                // AdvPayVendLedgEntry."Amount (LCY)" := AdvPayDtldVendLedgEntryLoc."Amount (LCY)";
                // AdvPayVendLedgEntry.Amount := AdvPayDtldVendLedgEntryLoc.Amount;
                AdvPayVendLedgEntry."Amount (LCY)" := AdvPayVendLedgEntry."Amount (LCY)" + AdvPayDtldVendLedgEntryLoc."Amount (LCY)";
                AdvPayVendLedgEntry.Amount := AdvPayVendLedgEntry.Amount + AdvPayDtldVendLedgEntryLoc.Amount;
            until AdvPayDtldVendLedgEntryLoc.Next = 0;
            // stop az13.mz
        end;

        if PurchSetupLoc."Adv. Invoice in Closing CM" = PurchSetupLoc."Adv. Invoice in Closing CM"::All then begin
            if AdvInvVendLedgEntryLoc."Currency Code" <> AdvPayVendLedgEntry."Currency Code" then begin
                if AdvPayVendLedgEntry."Currency Code" <> '' then begin
                    CurrLoc.Get(AdvPayVendLedgEntry."Currency Code");
                    AdvInvVendLedgEntryLoc.Amount :=
                      Round(
                      CurrExchRate.ExchangeAmtLCYToFCY(
                        WorkDate,
                        AdvPayVendLedgEntry."Currency Code",
                        AdvInvVendLedgEntryLoc."Amount (LCY)",
                        AdvPayVendLedgEntry."Original Currency Factor"), CurrLoc."Amount Rounding Precision");
                end else
                    AdvInvVendLedgEntryLoc.Amount := AdvInvVendLedgEntryLoc."Amount (LCY)";
            end;
            if Abs(AdvInvVendLedgEntryLoc.Amount) <> Abs(AdvPayVendLedgEntry.Amount) then
                PayRatioOfInv := Abs(AdvPayVendLedgEntry.Amount) / Abs(AdvInvVendLedgEntryLoc.Amount)
            else
                PayRatioOfInv := 1;
        end else begin  // Gezahlte
            if Abs(AdvInvVendLedgEntryLoc."Amount Paid (LCY)") <> Abs(AdvPayVendLedgEntry."Amount (LCY)") then
                PayRatioOfInv := Abs(AdvPayVendLedgEntry."Amount (LCY)") / Abs(AdvInvVendLedgEntryLoc."Amount Paid (LCY)")
            else
                PayRatioOfInv := 1;
        end;
        // stop az07.mz

        if AdvPayVendLedgEntry."Currency Code" <> CurrencyClInv.Code then begin
            // Umrechnung Zahlungsbetrag in MW -> Ursp. Betrag ist abzgl Skonto, daher dieser nicht verwendbar
            // start az07.mz
            if AdvPayVendLedgEntry."Currency Code" <> '' then begin
                CurrLoc.Get(AdvPayVendLedgEntry."Currency Code");
                AdvPayVendLedgEntry."Amount (LCY)" :=
                  Round(
                  CurrExchRate.ExchangeAmtFCYToLCY(
                    WorkDate,
                    AdvPayVendLedgEntry."Currency Code",
                    AdvPayVendLedgEntry.Amount,
                    AdvPayVendLedgEntry."Original Currency Factor"), CurrLoc."Amount Rounding Precision");
            end;
            // stop az07.mz
            if CurrencyClInv.Code = '' then begin
                AdvPayVendLedgEntry.Amount := AdvPayVendLedgEntry."Amount (LCY)";
                AdvPayVendLedgEntry."Net Amount" := AdvPayVendLedgEntry."Net Amount (LCY)";
                AdvPayVendLedgEntry."Amount Closing of Paym." := AdvPayVendLedgEntry."Amount Closing (LCY) of Paym.";
                AdvPayVendLedgEntry."Net Amount Closing of Paym." := AdvPayVendLedgEntry."Net Amount Closing (LCY) of Pa";
            end else begin
                AdvPayVendLedgEntry.Amount :=
                  Round(
                  CurrExchRate.ExchangeAmtLCYToFCY(
                    // start az07.mz
                    //0D,
                    WorkDate,
                    // stop az07.mz
                    CurrencyClInv.Code,
                    AdvPayVendLedgEntry."Amount (LCY)",
                    SHCurrFactor), CurrencyClInv."Amount Rounding Precision");
                AdvPayVendLedgEntry."Amount Closing of Paym." :=
                  Round(
                  CurrExchRate.ExchangeAmtLCYToFCY(
                    // start az07.mz
                    //0D,
                    WorkDate,
                    // stop az07.mz
                    CurrencyClInv.Code,
                    AdvPayVendLedgEntry."Amount Closing (LCY) of Paym.",
                    SHCurrFactor), CurrencyClInv."Amount Rounding Precision");
            end;
            AdvPayVendLedgEntry."Currency Code" := CurrencyClInv.Code;
            // start az07.mz
            AdvPayVendLedgEntry."Original Currency Factor" := SHCurrFactor;
            // stop az07.mz
        end;

        if AdvPayVendLedgEntry."Currency Code" = CurrencyClInv.Code then begin
            if AdvInvRemAmtinclVAT <> 0 then begin
                // AdvPayRemAmtexclVAT := AdvPayVendLedgEntry."Net Amount" - AdvPayVendLedgEntry."Net Amount Closing of Paym.";
                // start az12.mz
                // AdvPayRemAmtinclVAT := AdvPayVendLedgEntry.Amount - AdvPayVendLedgEntry."Amount Closing of Paym.";
                GetFactorOfAdvLine(1, AdvInvCustLedgEntry2, AdvInvVendLedgEntry, PurchLine."Adv.Invoice Line No.");
                AdvPayRemAmtinclVAT := AdvPayVendLedgEntry.Amount * AdvInvRemAmtinclVATFactor;
                // stop az12.mz
                if AdvPayRemAmtinclVAT <> 0 then begin
                    if (AdvInvRemAmtinclVAT - AdvPayRemAmtinclVAT) < 0 then begin
                        AdvPayRemAmtexclVAT := AdvInvRemAmtexclVAT;
                        AdvPayRemAmtinclVAT := AdvInvRemAmtinclVAT;
                    end;
                    AdvInvRemAmtexclVAT := AdvInvRemAmtexclVAT + AdvPayRemAmtexclVAT;
                    AdvInvRemAmtinclVAT := AdvInvRemAmtinclVAT + AdvPayRemAmtinclVAT;
                    // start az06.mz + az07.mz
                    //// AdvPayCurrencyFactor := AdvPayVendLedgEntry.Amount / AdvPayVendLedgEntry."Original Amt. (LCY)";
                    //AdvPayCurrencyFactor := AdvPayVendLedgEntry."Original Amount" / AdvPayVendLedgEntry."Original Amt. (LCY)";
                    // stop az06.mz + az07.mz
                    AdvClCredMemoEntry.Reset;
                    AdvClCredMemoEntry.SetCurrentKey("C/V Ledg. Entry No. Adv. Pay.");
                    AdvClCredMemoEntry.SetRange("C/V Ledg. Entry No. Adv. Pay.", AdvPayVendLedgEntry."Entry No.");
                    AdvClCredMemoEntry.SetRange("C/V Ledg. Entry No. Adv. Inv.", AdvInvVendLedgEntry."Entry No.");
                    // start az04.mz
                    AdvClCredMemoEntry.SetFilter("Document No.", '<>%1', PurchLine."Document No.");
                    // stop az04.mz
                    if AdvClCredMemoEntry.FindFirst then
                        Error(Text67420, AdvClCredMemoEntry."Document No.");

                    AdvClCredMemoEntry.Reset;
                    AdvClCredMemoEntry.Init;
                    LastCLInvEntryNo := LastCLInvEntryNo + 1;
                    AdvClCredMemoEntry."Entry No." := LastCLInvEntryNo;
                    AdvClCredMemoEntry.Insert;
                    AdvClCredMemoEntry."Entry Type" := AdvClCredMemoEntry."Entry Type"::"Exchange Rate Difference";
                    AdvClCredMemoEntry."Document Type" := AdvClCredMemoEntry."Document Type"::"Credit Memo";
                    AdvClCredMemoEntry."Document No." := PurchLine."Document No.";
                    AdvClCredMemoEntry."Document Line No." := PurchLine."Line No.";
                    AdvClCredMemoEntry."C/V Ledg. Entry No. Adv. Pay." := AdvPayVendLedgEntry."Entry No.";
                    AdvClCredMemoEntry."Currency Code" := PurchLine."Currency Code";
                    AdvClCredMemoEntry.Advance := false;
                    AdvClCredMemoEntry."Advance Document Type" := AdvClCredMemoEntry."Advance Document Type"::"AdvClos. Credit Memo";
                    AdvClCredMemoEntry."C/V Ledg. Entry No. Adv. Inv." := AdvInvVendLedgEntry."Entry No.";

                    // start az07.mz
                    // AdvClCredMemoEntry."Adv. Payment Amount (LCY)" := ROUND(AdvPayRemAmtinclVAT / AdvPayCurrencyFactor);
                    // AdvClCredMemoEntry."Adv. Closing Amount (LCY)" := ROUND(AdvPayRemAmtinclVAT / SHCurrFactor);
                    AdvClCredMemoEntry."Adv. Payment Amount" := AdvPayRemAmtinclVAT;
                    AdvClCredMemoEntry."Adv. Payment Amount (LCY)" := Round(AdvPayRemAmtinclVAT / AdvPayVendLedgEntry."Original Currency Factor");
                    AdvClCredMemoEntry."Adv. Closing Amount (LCY)" := Round(((AdvInvVendLedgEntry.Amount) * PayRatioOfInv) / SHCurrFactor);
                    AdvClCredMemoEntry."Adv. Cl. Exch. Rate. Diff." :=
                      AdvClCredMemoEntry."Adv. Payment Amount (LCY)" - AdvClCredMemoEntry."Adv. Closing Amount (LCY)";

                    // start az07.mz
                    //      keine Nettobeträge: hierzu müsste noch der richtige Nettobetrag in der Schlusszeilenrechnung ermittelt werden.
                    //      AdvClCredMemoEntry."Adv. Payment Net Amount" := AdvPayRemAmtexclVAT;
                    //      AdvClCredMemoEntry."Adv. Payment Net Amount (LCY)" := ROUND(AdvPayRemAmtexclVAT / AdvPayCurrencyFactor);
                    //      AdvClCredMemoEntry."Adv. Closing Net Amount (LCY)" := ROUND(AdvPayRemAmtexclVAT / SHCurrFactor);
                    //      AdvClCredMemoEntry."Adv. Cl. Exch.Rate. Net Diff." :=
                    //      AdvClCredMemoEntry."Adv. Payment Net Amount (LCY)" - AdvClCredMemoEntry."Adv. Closing Net Amount (LCY)";

                    // start az09.mz -> einfache Umrechnung mit Steuersatz aus AZ-Rechnung
                    if AdvInvVendLedgEntryLoc."VAT Factor" <> 0 then begin
                        AdvClCredMemoEntry."Adv. Payment Net Amount" :=
                          Round(
                           AdvClCredMemoEntry."Adv. Payment Amount" / (1 + (AdvInvVendLedgEntryLoc."VAT Factor" / 100)));
                        AdvClCredMemoEntry."Adv. Payment Net Amount (LCY)" :=
                          Round(
                           AdvClCredMemoEntry."Adv. Payment Amount (LCY)" / (1 + (AdvInvVendLedgEntryLoc."VAT Factor" / 100)));
                        AdvClCredMemoEntry."Adv. Closing Net Amount (LCY)" :=
                          Round(
                           AdvClCredMemoEntry."Adv. Closing Amount (LCY)" / (1 + (AdvInvVendLedgEntryLoc."VAT Factor" / 100)));
                    end else begin
                        AdvClCredMemoEntry."Adv. Payment Net Amount" := AdvClCredMemoEntry."Adv. Payment Amount";
                        AdvClCredMemoEntry."Adv. Payment Net Amount (LCY)" := AdvClCredMemoEntry."Adv. Payment Amount (LCY)";
                        AdvClCredMemoEntry."Adv. Closing Net Amount (LCY)" := AdvClCredMemoEntry."Adv. Closing Amount (LCY)";
                    end;
                    AdvClCredMemoEntry."Adv. Cl. Exch. Rate. Net Diff." :=
                      AdvClCredMemoEntry."Adv. Payment Net Amount (LCY)" - AdvClCredMemoEntry."Adv. Closing Net Amount (LCY)";
                    // stop az09.mz
                    // stop az07.mz

                    AdvClCredMemoEntry."Posting Date" := PurchHeader."Posting Date";
                    AdvClCredMemoEntry."Cust./Vend. No." := PurchLine."Pay-to Vendor No.";
                    AdvClCredMemoEntry."Entry Sourcetype" := AdvClCredMemoEntry."Entry Sourcetype"::Vendor;
                    AdvClCredMemoEntry."Source Type" := AdvClCredMemoEntry."Source Type"::Purchase;
                    AdvClCredMemoEntry."Source No." := AdvInvVendLedgEntry."Adv. Source No.";

                    AdvClCredMemoEntry.Modify;
                end;
            end;
        end;
        // stop az02.mz
    end;

    [Scope('Internal')]
    procedure UpdateClCMEntryFromSalesLine(SalesHeader: Record "Sales Header"; SalesLine: Record "Sales Line")
    var
        AdvClCMEntry: Record "Advance Closing Cred.M. Entry";
        AdvInvCustLedgEntry: Record "Cust. Ledger Entry";
        Currency: Record Currency;
        SalesSetup: Record "Sales & Receivables Setup";
        CumulatedSalesLineLoc: Record "Sales Line";
    begin
        // start az02.mz
        if SalesLine."Advance Document Type" <> SalesLine."Advance Document Type"::"AdvClos. Credit Memo" then
            exit;

        SalesHeader.TestField("Prices Including VAT", true);
        if AdvInvCustLedgEntry.Get(SalesLine."Entry No. Advance Entry") then begin
            AdvInvCustLedgEntry.CalcFields(
              Amount,
              "Amount (LCY)",
              "Amount Paid",
              "Amount Paid (LCY)",
              "Amount Credit",
              "Amount Credit (LCY)",
              "Amount Closing",
              "Amount Closing (LCY)");
            SalesSetup.Get;
            if SalesHeader."Currency Code" = '' then
                Currency.InitRoundingPrecision
            else
                Currency.Get(SalesHeader."Currency Code");

            if AdvInvCustLedgEntry."Currency Code" <> SalesLine."Currency Code" then begin
                if SalesLine."Currency Code" = '' then begin
                    AdvInvCustLedgEntry.Amount := AdvInvCustLedgEntry."Amount (LCY)";
                    AdvInvCustLedgEntry."Amount Paid" := AdvInvCustLedgEntry."Amount Paid (LCY)";
                    AdvInvCustLedgEntry."Amount Credit" := AdvInvCustLedgEntry."Amount Credit (LCY)";
                    AdvInvCustLedgEntry."Amount Closing" := AdvInvCustLedgEntry."Amount Closing (LCY)";
                end else begin
                    AdvInvCustLedgEntry.Amount :=
                      Round(
                      CurrExchRate.ExchangeAmtLCYToFCY(
                       SalesHeader."Posting Date", SalesLine."Currency Code",
                       AdvInvCustLedgEntry."Amount (LCY)",
                       SalesHeader."Currency Factor"), Currency."Amount Rounding Precision");
                    AdvInvCustLedgEntry."Amount Paid" :=
                      Round(
                      CurrExchRate.ExchangeAmtLCYToFCY(
                       SalesHeader."Posting Date", SalesHeader."Currency Code",
                       AdvInvCustLedgEntry."Amount Paid (LCY)",
                       SalesHeader."Currency Factor"), Currency."Amount Rounding Precision");
                    AdvInvCustLedgEntry."Amount Credit" :=
                      Round(
                      CurrExchRate.ExchangeAmtLCYToFCY(
                       SalesHeader."Posting Date", SalesHeader."Currency Code",
                       AdvInvCustLedgEntry."Amount Credit (LCY)",
                       SalesHeader."Currency Factor"), Currency."Amount Rounding Precision");
                    AdvInvCustLedgEntry."Amount Closing" :=
                      Round(
                      CurrExchRate.ExchangeAmtLCYToFCY(
                       SalesHeader."Posting Date", SalesHeader."Currency Code",
                       AdvInvCustLedgEntry."Amount Closing (LCY)",
                       SalesHeader."Currency Factor"), Currency."Amount Rounding Precision");
                end;
            end;
            if SalesSetup."Adv. Invoice in Closing CM" = SalesSetup."Adv. Invoice in Closing CM"::Paid then begin
                AdvInvCustLedgEntry.Amount := (AdvInvCustLedgEntry."Amount Paid" * -1) -
                    (AdvInvCustLedgEntry."Amount Closing" * -1);
            end else begin
                AdvInvCustLedgEntry.Amount := AdvInvCustLedgEntry.Amount +
                    AdvInvCustLedgEntry."Amount Credit" +
                    // start az019.mz
                    SalesAdvMgt.CalcRealAmt(AdvInvCustLedgEntry) +
                    // stop az019.mz
                    AdvInvCustLedgEntry."Amount Closing";
            end;

            // start az12.mz
            GetFactorOfAdvLine(1, AdvInvCustLedgEntry, AdvInvVendLedgEntry2, SalesLine."Adv.Invoice Line No.");
            AdvInvCustLedgEntry.Amount := AdvInvCustLedgEntry.Amount * AdvInvRemAmtinclVATFactor;
            // stop az12.mz
            // Start AZ020.ahz
            // IF SalesLine."Line Amount" > AdvInvCustLedgEntry.Amount THEN BEGIN
            CumulatedSalesLineLoc.SetRange("Document Type", SalesLine."Document Type");
            CumulatedSalesLineLoc.SetRange("Document No.", SalesLine."Document No.");
            CumulatedSalesLineLoc.SetFilter("Line No.", '<>%1', SalesLine."Line No.");
            CumulatedSalesLineLoc.SetRange("Entry No. Advance Entry", SalesLine."Entry No. Advance Entry");
            CumulatedSalesLineLoc.CalcSums("Line Amount");
            // Start kvs001.sk
            if not SingleInstanceMgt.GetCheckAdvOnRecreateSalesLines then
                // Stop kvs001.sk
                if CumulatedSalesLineLoc."Line Amount" + SalesLine."Line Amount" > AdvInvCustLedgEntry.Amount then
                    // Stop AZ020.ahz
                    Error(Text67421, AdvInvCustLedgEntry.Amount);
            AdvInvCustLedgEntry.Amount := SalesLine."Line Amount";
            CreateClCMEntryFromSalesLine(AdvInvCustLedgEntry, SalesLine, SalesHeader."Currency Factor");
        end;
        //  stop az02.mz
    end;

    [Scope('Internal')]
    procedure UpdateClCMEntryFromPurchLine(PurchHeader: Record "Purchase Header"; PurchLine: Record "Purchase Line")
    var
        AdvClCMEntry: Record "Advance Closing Cred.M. Entry";
        AdvInvVendLedgEntry: Record "Vendor Ledger Entry";
        Currency: Record Currency;
        PurchSetup: Record "Purchases & Payables Setup";
        CumulatedPurchLineLoc: Record "Purchase Line";
    begin
        // start az02.mz
        if PurchLine."Advance Document Type" <> PurchLine."Advance Document Type"::"AdvClos. Credit Memo" then
            exit;

        PurchHeader.TestField("Prices Including VAT", true);
        if AdvInvVendLedgEntry.Get(PurchLine."Entry No. Advance Entry") then begin
            AdvInvVendLedgEntry.CalcFields(
              Amount,
              "Amount (LCY)",
              "Amount Paid",
              "Amount Paid (LCY)",
              "Amount Credit",
              "Amount Credit (LCY)",
              "Amount Closing",
              "Amount Closing (LCY)");
            PurchSetup.Get;
            if PurchHeader."Currency Code" = '' then
                Currency.InitRoundingPrecision
            else
                Currency.Get(PurchHeader."Currency Code");

            if AdvInvVendLedgEntry."Currency Code" <> PurchLine."Currency Code" then begin
                if PurchLine."Currency Code" = '' then begin
                    AdvInvVendLedgEntry.Amount := AdvInvVendLedgEntry."Amount (LCY)";
                    AdvInvVendLedgEntry."Amount Paid" := AdvInvVendLedgEntry."Amount Paid (LCY)";
                    AdvInvVendLedgEntry."Amount Credit" := AdvInvVendLedgEntry."Amount Credit (LCY)";
                    AdvInvVendLedgEntry."Amount Closing" := AdvInvVendLedgEntry."Amount Closing (LCY)";
                end else begin
                    AdvInvVendLedgEntry.Amount :=
                      Round(
                      CurrExchRate.ExchangeAmtLCYToFCY(
                       PurchHeader."Posting Date", PurchLine."Currency Code",
                       AdvInvVendLedgEntry."Amount (LCY)",
                       PurchHeader."Currency Factor"), Currency."Amount Rounding Precision");
                    AdvInvVendLedgEntry."Amount Paid" :=
                      Round(
                      CurrExchRate.ExchangeAmtLCYToFCY(
                       PurchHeader."Posting Date", PurchHeader."Currency Code",
                       AdvInvVendLedgEntry."Amount Paid (LCY)",
                       PurchHeader."Currency Factor"), Currency."Amount Rounding Precision");
                    AdvInvVendLedgEntry."Amount Credit" :=
                      Round(
                      CurrExchRate.ExchangeAmtLCYToFCY(
                       PurchHeader."Posting Date", PurchHeader."Currency Code",
                       AdvInvVendLedgEntry."Amount Credit (LCY)",
                       PurchHeader."Currency Factor"), Currency."Amount Rounding Precision");
                    AdvInvVendLedgEntry."Amount Closing" :=
                      Round(
                      CurrExchRate.ExchangeAmtLCYToFCY(
                       PurchHeader."Posting Date", PurchHeader."Currency Code",
                       AdvInvVendLedgEntry."Amount Closing (LCY)",
                       PurchHeader."Currency Factor"), Currency."Amount Rounding Precision");
                end;
            end;
            if PurchSetup."Adv. Invoice in Closing CM" = PurchSetup."Adv. Invoice in Closing CM"::Paid then begin
                AdvInvVendLedgEntry.Amount := (AdvInvVendLedgEntry."Amount Paid" * -1) -
                    (AdvInvVendLedgEntry."Amount Closing" * -1);
            end else begin
                AdvInvVendLedgEntry.Amount := AdvInvVendLedgEntry.Amount +
                    AdvInvVendLedgEntry."Amount Credit" +
                    AdvInvVendLedgEntry."Amount Closing";
            end;

            AdvInvVendLedgEntry.Amount := -AdvInvVendLedgEntry.Amount;
            // start az12.mz
            GetFactorOfAdvLine(1, AdvInvCustLedgEntry2, AdvInvVendLedgEntry, PurchLine."Adv.Invoice Line No.");
            AdvInvVendLedgEntry.Amount := AdvInvVendLedgEntry.Amount * AdvInvRemAmtinclVATFactor;
            // stop az12.mz
            // Start AZ020.ahz
            // IF PurchLine."Line Amount" > AdvInvVendLedgEntry.Amount THEN
            CumulatedPurchLineLoc.SetRange("Document Type", PurchLine."Document Type");
            CumulatedPurchLineLoc.SetRange("Document No.", PurchLine."Document No.");
            CumulatedPurchLineLoc.SetFilter("Line No.", '<>%1', PurchLine."Line No.");
            CumulatedPurchLineLoc.SetRange("Entry No. Advance Entry", PurchLine."Entry No. Advance Entry");
            CumulatedPurchLineLoc.CalcSums("Line Amount");
            // Start kvs001.sk
            if not SingleInstanceMgt.GetCheckAdvOnRecreateSalesLines then
                // Stop kvs001.sk
                if CumulatedPurchLineLoc."Line Amount" + PurchLine."Line Amount" > AdvInvVendLedgEntry.Amount then
                    // Stop AZ020.ahz
                    Error(Text67421, AdvInvVendLedgEntry.Amount);

            AdvInvVendLedgEntry.Amount := PurchLine."Line Amount";
            CreateClCMEntryFromPurchLine(AdvInvVendLedgEntry, PurchLine, PurchHeader."Currency Factor");
        end;
        // stop az02.mz
    end;

    [Scope('Internal')]
    procedure UpdateWhilePostSalesDoc(ClCMSalesLine: Record "Sales Line")
    var
        AdvClCredMemoEntry2: Record "Advance Closing Cred.M. Entry";
        OrigSalesLineLoc: Record "Sales Line";
        Diff: Decimal;
        DiffInclVAT: Decimal;
        FactorPaid: Decimal;
    begin
        // start az04.mz
        AdvClCredMemoEntry.Reset;
        AdvClCredMemoEntry.SetCurrentKey("Document Type", "Document No.", "Document Line No.", "Entry Type");
        AdvClCredMemoEntry.SetRange("Document Type", AdvClCredMemoEntry."Document Type"::"Credit Memo");
        AdvClCredMemoEntry.SetRange("Document No.", ClCMSalesLine."Document No.");
        AdvClCredMemoEntry.SetRange("Document Line No.", ClCMSalesLine."Line No.");
        AdvClCredMemoEntry.SetRange("Entry Type", AdvClCredMemoEntry."Entry Type"::"Exchange Rate Difference");
        // start az17.mz
        if AdvClCredMemoEntry.IsEmpty then
            exit;
        // stop az17.mz
        AdvClCredMemoEntry.CalcSums("Adv. Closing Net Amount (LCY)", "Adv. Closing Amount (LCY)",
        // start az17.nz
          AdvClCredMemoEntry."Adv. Payment Amount");

        if OrigSalesLineLoc.Get(ClCMSalesLine."Document Type", ClCMSalesLine."Document No.", ClCMSalesLine."Line No.") then begin
            if (OrigSalesLineLoc."Amount Including VAT" <> 0) and
               (Abs(OrigSalesLineLoc."Amount Including VAT") <> Abs(AdvClCredMemoEntry."Adv. Payment Amount"))
            then
                FactorPaid := Abs(AdvClCredMemoEntry."Adv. Payment Amount") / Abs(OrigSalesLineLoc."Amount Including VAT")
            else
                FactorPaid := 1;
        end else
            exit;
        // Diff := AdvClCredMemoEntry."Adv. Closing Net Amount (LCY)" + ClCMSalesLine.Amount;
        // DiffInclVAT := AdvClCredMemoEntry."Adv. Closing Amount (LCY)" + ClCMSalesLine."Amount Including VAT";
        Diff := Round(AdvClCredMemoEntry."Adv. Closing Net Amount (LCY)" + (ClCMSalesLine.Amount * FactorPaid));
        DiffInclVAT := Round(AdvClCredMemoEntry."Adv. Closing Amount (LCY)" + (ClCMSalesLine."Amount Including VAT" * FactorPaid));
        // stop az17.mz

        AdvClCredMemoEntry2.CopyFilters(AdvClCredMemoEntry);
        if (Diff <> 0) or (DiffInclVAT <> 0) then begin
            // start az15m.mz
            if AdvClCredMemoEntry2.FindLast then begin
                // stop az15.mz
                AdvClCredMemoEntry2."Adv. Closing Net Amount (LCY)" := AdvClCredMemoEntry2."Adv. Closing Net Amount (LCY)" - Diff;
                AdvClCredMemoEntry2."Adv. Cl. Exch. Rate. Net Diff." :=
                  AdvClCredMemoEntry2."Adv. Payment Net Amount (LCY)" - AdvClCredMemoEntry2."Adv. Closing Net Amount (LCY)";
                AdvClCredMemoEntry2."Adv. Closing Amount (LCY)" := AdvClCredMemoEntry2."Adv. Closing Amount (LCY)" - DiffInclVAT;
                AdvClCredMemoEntry2."Adv. Cl. Exch. Rate. Diff." :=
                  AdvClCredMemoEntry2."Adv. Payment Amount (LCY)" - AdvClCredMemoEntry2."Adv. Closing Amount (LCY)";
                AdvClCredMemoEntry2.Modify;
            end;
        end;
        // stop az04.mz
    end;

    [Scope('Internal')]
    procedure UpdateWhilePostPurchDoc(ClCMPurchLine: Record "Purchase Line")
    var
        AdvClCredMemoEntry2: Record "Advance Closing Cred.M. Entry";
        OrigPurchLineLoc: Record "Purchase Line";
        Diff: Decimal;
        DiffInclVAT: Decimal;
        FactorPaid: Decimal;
    begin
        // start az04.mz
        AdvClCredMemoEntry.Reset;
        AdvClCredMemoEntry.SetCurrentKey("Document Type", "Document No.", "Document Line No.", "Entry Type");
        AdvClCredMemoEntry.SetRange("Document Type", AdvClCredMemoEntry."Document Type"::"Credit Memo");
        AdvClCredMemoEntry.SetRange("Document No.", ClCMPurchLine."Document No.");
        AdvClCredMemoEntry.SetRange("Document Line No.", ClCMPurchLine."Line No.");
        AdvClCredMemoEntry.SetRange("Entry Type", AdvClCredMemoEntry."Entry Type"::"Exchange Rate Difference");
        // start az17.mz
        if AdvClCredMemoEntry.IsEmpty then
            exit;
        // stop az17.mz
        AdvClCredMemoEntry.CalcSums("Adv. Closing Net Amount (LCY)", "Adv. Closing Amount (LCY)",
        // start az17.mz
          AdvClCredMemoEntry."Adv. Payment Amount");

        if OrigPurchLineLoc.Get(ClCMPurchLine."Document Type", ClCMPurchLine."Document No.", ClCMPurchLine."Line No.") then begin
            if (OrigPurchLineLoc."Amount Including VAT" <> 0) and
               (Abs(OrigPurchLineLoc."Amount Including VAT") <> Abs(AdvClCredMemoEntry."Adv. Payment Amount"))
            then
                FactorPaid := Abs(AdvClCredMemoEntry."Adv. Payment Amount") / Abs(OrigPurchLineLoc."Amount Including VAT")
            else
                FactorPaid := 1;
        end else
            exit;
        // // start az11.mz
        // // Diff := AdvClCredMemoEntry."Adv. Closing Net Amount (LCY)" + ClCMPurchLine.Amount;
        // // DiffInclVAT := AdvClCredMemoEntry."Adv. Closing Amount (LCY)" + ClCMPurchLine."Amount Including VAT";
        // Diff := AdvClCredMemoEntry."Adv. Closing Net Amount (LCY)" - ClCMPurchLine.Amount;
        // DiffInclVAT := AdvClCredMemoEntry."Adv. Closing Amount (LCY)" - ClCMPurchLine."Amount Including VAT";
        Diff := Round(AdvClCredMemoEntry."Adv. Closing Net Amount (LCY)" - (ClCMPurchLine.Amount * FactorPaid));
        DiffInclVAT := Round(AdvClCredMemoEntry."Adv. Closing Amount (LCY)" - (ClCMPurchLine."Amount Including VAT" * FactorPaid));
        // stop az17.mz
        // stop az11.mz

        AdvClCredMemoEntry2.CopyFilters(AdvClCredMemoEntry);
        if (Diff <> 0) or (DiffInclVAT <> 0) then begin
            // start az15.mz
            if AdvClCredMemoEntry2.FindLast then begin
                // stop az15.mz
                AdvClCredMemoEntry2."Adv. Closing Net Amount (LCY)" := AdvClCredMemoEntry2."Adv. Closing Net Amount (LCY)" - Diff;
                AdvClCredMemoEntry2."Adv. Cl. Exch. Rate. Net Diff." :=
                  AdvClCredMemoEntry2."Adv. Payment Net Amount (LCY)" - AdvClCredMemoEntry2."Adv. Closing Net Amount (LCY)";
                AdvClCredMemoEntry2."Adv. Closing Amount (LCY)" := AdvClCredMemoEntry2."Adv. Closing Amount (LCY)" - DiffInclVAT;
                AdvClCredMemoEntry2."Adv. Cl. Exch. Rate. Diff." :=
                  AdvClCredMemoEntry2."Adv. Payment Amount (LCY)" - AdvClCredMemoEntry2."Adv. Closing Amount (LCY)";
                AdvClCredMemoEntry2.Modify;
            end;
        end;
        // stop az04.mz
    end;

    [Scope('Internal')]
    procedure GetFactorOfAdvLine(typePar: Option Sales,Purchase; custLedgEntryPar: Record "Cust. Ledger Entry"; vendLedgEntryPar: Record "Vendor Ledger Entry"; lineNoPar: Integer) FactorRetV: Decimal
    var
        salesInvHeaderLoc: Record "Sales Invoice Header";
        salesInvLineLoc: Record "Sales Invoice Line";
        purchInvHeaderLoc: Record "Purch. Inv. Header";
        purchInvLineLoc: Record "Purch. Inv. Line";
        custLedgEntryLoc: Record "Cust. Ledger Entry";
        vendLedgEntryLoc: Record "Vendor Ledger Entry";
    begin
        // start az12.mz + az13.mz
        AdvInvRemAmtinclVATFactor := 1;
        // stop az12.mz + az013.mz
    end;
}

