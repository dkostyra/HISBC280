table 67423 "HISAdvance Calculation Buffer"
{
    // ----------------------------------------------
    // Kumavision AG : Modul Advance (Anzahlungen)
    // ----------------------------------------------
    // No. Date     Sign   Description
    // ----------------------------------------------
    // 01  16.08.07 az.mz  created
    //                     Info:Feld 'Lfd.Nr.' für Sortierungszwecke:
    //                       'Lfd.Nr.' = 0  -> Gesamtwerte für Quellart/Quellnr. werden kalk.
    //                       'Lfd.Nr.' <> 0 -> Belegfluss-Darstellung
    // 02  16.07.08 az.mz new field 26 Sales Exchange Rate (LCY) + 46 Purch. Exchange Rate (LCY)
    // 03  21.07.08 az.mz new fields Dummy -fields for calculation in Report Source No. Documenten Flow
    //                    - (28) Sales Inv Regul.Amount LCY
    //                    - (29) Sales Inv Regul.NetAmount LCY
    //                    - (48) Purch. Inv Regul.Amount LCY
    //                    - (49) Purch. Inv Regul.NetAmount LCY
    //                    - (107) Regulated Amount Payment
    //                    - (108) Exchange Rate Closing CreditMemo
    // 
    // 04  10.09.08 az.mz new fields
    //                    6 Currency Filter
    //                    expand CalcFormula with Curreny Code = Currency Filter in following fields:
    //                     10 Sales Invoice Amount -> 30
    //                     12 Sales Invoice NetAmount -> 32
    //                     14 Sales Credit M. Amount -> 34
    //                     16 Sales Credit M. NetAmount ->36
    //                     18 Sales Paid Amount ->38
    //                     20 Sales Paid NetAmount -> 40
    //                     22 Sales Closed Amount ->42
    //                     24 Sales Closed NetAmount ->44
    //                     New field:
    //                     27 Sales ClCM Net Exch.Rate (LCY)
    //                     47 Purch.ClCM Net Exch.Rate (LCY)
    // 05  25.09.08 az.mz  fields Sales Paid Amount,Sales Paid Amount LCY,Sales Paid NetAmount,Sales Paid NetAmount LCY expand with Advance
    //                     fields Purch Paid Amount,Purch Paid Amount LCY,Purch Paid NetAmount,Purch Paid NetAmount LCY expand with Advance
    //                     new field 115 Correction + 116 Correction by EntryNo
    // 06  28.10.08 az.mz  set all calcfields to editable=No, corr. of CaptionML DEM ClosingAmt; clear named LCY -> (LCY)
    // 07  02.11.11 stw    Add Missing Captions
    // 008 2016-04-24 mz   new function CalcRealInv
    // 009 2017-03-28 mz   expand CalcRealInv for Real.Cred.Memo
    // 010 2019-06-14  dm   2238         Increased field length for fields:
    //                                   - Description: Text50 -> Text100

    Caption = 'Advance Calculation Buffer';

    fields
    {
        field(1; "Source Type"; Option)
        {
            Caption = 'Source Type';
            OptionCaption = 'Sales,Job,Purchase';
            OptionMembers = Sales,Job,Purchase;
        }
        field(2; "Source No."; Code[20])
        {
            Caption = 'Source No.';
            TableRelation = IF ("Source Type" = CONST (Sales)) "Sales Header"."No." WHERE ("Document Type" = CONST (Order))
            ELSE
            IF ("Source Type" = CONST (Job)) Job
            ELSE
            IF ("Source Type" = CONST (Purchase)) "Purchase Header"."No." WHERE ("Document Type" = CONST (Order));
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
        }
        field(3; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
        }
        field(5; "Date Filter"; Date)
        {
            Caption = 'Date Filter';
            FieldClass = FlowFilter;
        }
        field(6; "Currency Filter"; Code[10])
        {
            Caption = 'Currency Filter';
            FieldClass = FlowFilter;
            TableRelation = Currency;
        }
        field(10; "Sales Invoice Amount"; Decimal)
        {
            CalcFormula = Sum ("Detailed Cust. Ledg. Entry".Amount WHERE ("Adv. Source Type" = FIELD ("Source Type"),
                                                                         "Adv. Source No." = FIELD ("Source No."),
                                                                         "Entry Type" = CONST ("Initial Entry"),
                                                                         "Advance Document Type" = CONST (AdvInvoice),
                                                                         "Posting Date" = FIELD ("Date Filter"),
                                                                         "Currency Code" = FIELD ("Currency Filter")));
            Caption = 'Sales Invoice Amount';
            Editable = false;
            FieldClass = FlowField;
        }
        field(11; "Sales Invoice Amount (LCY)"; Decimal)
        {
            CalcFormula = Sum ("Detailed Cust. Ledg. Entry"."Amount (LCY)" WHERE ("Adv. Source Type" = FIELD ("Source Type"),
                                                                                 "Adv. Source No." = FIELD ("Source No."),
                                                                                 "Entry Type" = CONST ("Initial Entry"),
                                                                                 "Advance Document Type" = CONST (AdvInvoice),
                                                                                 "Posting Date" = FIELD ("Date Filter")));
            Caption = 'Sales Invoice Amount (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(12; "Sales Invoice NetAmount"; Decimal)
        {
            CalcFormula = Sum ("Detailed Cust. Ledg. Entry"."Net Amount" WHERE ("Adv. Source Type" = FIELD ("Source Type"),
                                                                               "Adv. Source No." = FIELD ("Source No."),
                                                                               "Entry Type" = CONST ("Initial Entry"),
                                                                               "Advance Document Type" = CONST (AdvInvoice),
                                                                               "Posting Date" = FIELD ("Date Filter"),
                                                                               "Currency Code" = FIELD ("Currency Filter")));
            Caption = 'Sales Invoice NetAmount';
            Editable = false;
            FieldClass = FlowField;
        }
        field(13; "Sales Invoice NetAmount (LCY)"; Decimal)
        {
            CalcFormula = Sum ("Detailed Cust. Ledg. Entry"."Net Amount (LCY)" WHERE ("Adv. Source Type" = FIELD ("Source Type"),
                                                                                     "Adv. Source No." = FIELD ("Source No."),
                                                                                     "Entry Type" = CONST ("Initial Entry"),
                                                                                     "Advance Document Type" = CONST (AdvInvoice),
                                                                                     "Posting Date" = FIELD ("Date Filter")));
            Caption = 'Sales Invoice NetAmount (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(14; "Sales Credit M. Amount"; Decimal)
        {
            CalcFormula = Sum ("Detailed Cust. Ledg. Entry".Amount WHERE ("Adv. Source Type" = FIELD ("Source Type"),
                                                                         "Adv. Source No." = FIELD ("Source No."),
                                                                         "Entry Type" = CONST ("Initial Entry"),
                                                                         "Advance Document Type" = CONST ("AdvCredit Memo"),
                                                                         "Posting Date" = FIELD ("Date Filter"),
                                                                         "Currency Code" = FIELD ("Currency Filter")));
            Caption = 'Sales Credit M. Amount';
            Editable = false;
            FieldClass = FlowField;
        }
        field(15; "Sales Credit M. Amount (LCY)"; Decimal)
        {
            CalcFormula = Sum ("Detailed Cust. Ledg. Entry"."Amount (LCY)" WHERE ("Adv. Source Type" = FIELD ("Source Type"),
                                                                                 "Adv. Source No." = FIELD ("Source No."),
                                                                                 "Entry Type" = CONST ("Initial Entry"),
                                                                                 "Advance Document Type" = CONST ("AdvCredit Memo"),
                                                                                 "Posting Date" = FIELD ("Date Filter")));
            Caption = 'Sales Credit M. Amount (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(16; "Sales Credit M. NetAmount"; Decimal)
        {
            CalcFormula = Sum ("Detailed Cust. Ledg. Entry"."Net Amount" WHERE ("Adv. Source Type" = FIELD ("Source Type"),
                                                                               "Adv. Source No." = FIELD ("Source No."),
                                                                               "Entry Type" = CONST ("Initial Entry"),
                                                                               "Advance Document Type" = CONST ("AdvCredit Memo"),
                                                                               "Posting Date" = FIELD ("Date Filter"),
                                                                               "Currency Code" = FIELD ("Currency Filter")));
            Caption = 'Sales Credit M. NetAmount';
            Editable = false;
            FieldClass = FlowField;
        }
        field(17; "Sales Credit M. NetAmt (LCY)"; Decimal)
        {
            CalcFormula = Sum ("Detailed Cust. Ledg. Entry"."Net Amount (LCY)" WHERE ("Adv. Source Type" = FIELD ("Source Type"),
                                                                                     "Adv. Source No." = FIELD ("Source No."),
                                                                                     "Entry Type" = CONST ("Initial Entry"),
                                                                                     "Advance Document Type" = CONST ("AdvCredit Memo"),
                                                                                     "Posting Date" = FIELD ("Date Filter")));
            Caption = 'Sales Credit M. NetAmount (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(18; "Sales Paid Amount"; Decimal)
        {
            CalcFormula = Sum ("Detailed Cust. Ledg. Entry".Amount WHERE ("Adv. Source Type" = FIELD ("Source Type"),
                                                                         "Adv. Source No." = FIELD ("Source No."),
                                                                         "Entry Type" = CONST (Application),
                                                                         Advance = CONST (true),
                                                                         "Advance Document Type" = CONST (AdvPayment),
                                                                         "Posting Date" = FIELD ("Date Filter"),
                                                                         "Currency Code" = FIELD ("Currency Filter")));
            Caption = 'Sales Paid Amount';
            Editable = false;
            FieldClass = FlowField;
        }
        field(19; "Sales Paid Amount (LCY)"; Decimal)
        {
            CalcFormula = Sum ("Detailed Cust. Ledg. Entry"."Amount (LCY)" WHERE ("Adv. Source Type" = FIELD ("Source Type"),
                                                                                 "Adv. Source No." = FIELD ("Source No."),
                                                                                 "Entry Type" = CONST (Application),
                                                                                 Advance = CONST (true),
                                                                                 "Advance Document Type" = CONST (AdvPayment),
                                                                                 "Posting Date" = FIELD ("Date Filter")));
            Caption = 'Sales Paid Amount (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(20; "Sales Paid NetAmount"; Decimal)
        {
            CalcFormula = Sum ("Detailed Cust. Ledg. Entry"."Net Amount" WHERE ("Adv. Source Type" = FIELD ("Source Type"),
                                                                               "Adv. Source No." = FIELD ("Source No."),
                                                                               "Entry Type" = CONST (Application),
                                                                               Advance = CONST (true),
                                                                               "Advance Document Type" = CONST (AdvPayment),
                                                                               "Posting Date" = FIELD ("Date Filter"),
                                                                               "Currency Code" = FIELD ("Currency Filter")));
            Caption = 'Sales Paid NetAmount';
            Editable = false;
            FieldClass = FlowField;
        }
        field(21; "Sales Paid NetAmount (LCY)"; Decimal)
        {
            CalcFormula = Sum ("Detailed Cust. Ledg. Entry"."Net Amount (LCY)" WHERE ("Adv. Source Type" = FIELD ("Source Type"),
                                                                                     "Adv. Source No." = FIELD ("Source No."),
                                                                                     "Entry Type" = CONST (Application),
                                                                                     Advance = CONST (true),
                                                                                     "Advance Document Type" = CONST (AdvPayment),
                                                                                     "Posting Date" = FIELD ("Date Filter")));
            Caption = 'Sales Paid NetAmount (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(22; "Sales Closed Amount"; Decimal)
        {
            CalcFormula = Sum ("Post Adv. Closing C.M. Entry".Amount WHERE ("Source Type" = FIELD ("Source Type"),
                                                                           "Source No." = FIELD ("Source No."),
                                                                           "Posting Date" = FIELD ("Date Filter"),
                                                                           "Entry Type" = CONST ("Closing Credit Memo"),
                                                                           "Entry Sourcetype" = CONST (Customer),
                                                                           "Currency Code" = FIELD ("Currency Filter")));
            Caption = 'Sales Closed Amount';
            Editable = false;
            FieldClass = FlowField;
        }
        field(23; "Sales Closed Amount (LCY)"; Decimal)
        {
            CalcFormula = Sum ("Post Adv. Closing C.M. Entry"."Amount (LCY)" WHERE ("Source Type" = FIELD ("Source Type"),
                                                                                   "Source No." = FIELD ("Source No."),
                                                                                   "Posting Date" = FIELD ("Date Filter"),
                                                                                   "Entry Type" = CONST ("Closing Credit Memo"),
                                                                                   "Entry Sourcetype" = CONST (Customer)));
            Caption = 'Sales Closed Amount (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(24; "Sales Closed NetAmount"; Decimal)
        {
            CalcFormula = Sum ("Post Adv. Closing C.M. Entry"."Net Amount" WHERE ("Source Type" = FIELD ("Source Type"),
                                                                                 "Source No." = FIELD ("Source No."),
                                                                                 "Posting Date" = FIELD ("Date Filter"),
                                                                                 "Entry Type" = CONST ("Closing Credit Memo"),
                                                                                 "Entry Sourcetype" = CONST (Customer),
                                                                                 "Currency Code" = FIELD ("Currency Filter")));
            Caption = 'Sales Closed NetAmount';
            Editable = false;
            FieldClass = FlowField;
        }
        field(25; "Sales Closed NetAmount (LCY)"; Decimal)
        {
            CalcFormula = Sum ("Post Adv. Closing C.M. Entry"."Net Amount (LCY)" WHERE ("Source Type" = FIELD ("Source Type"),
                                                                                       "Source No." = FIELD ("Source No."),
                                                                                       "Posting Date" = FIELD ("Date Filter"),
                                                                                       "Entry Type" = CONST ("Closing Credit Memo"),
                                                                                       "Entry Sourcetype" = CONST (Customer)));
            Caption = 'Sales Closed NetAmount (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(26; "Sales ClCM Exchange Rate (LCY)"; Decimal)
        {
            CalcFormula = Sum ("Post Adv. Closing C.M. Entry"."Adv. Cl. Exch.Rate. Diff." WHERE ("Source Type" = FIELD ("Source Type"),
                                                                                                "Source No." = FIELD ("Source No."),
                                                                                                "Posting Date" = FIELD ("Date Filter"),
                                                                                                "Entry Type" = CONST ("Exchange Rate Difference"),
                                                                                                "Entry Sourcetype" = CONST (Customer)));
            Caption = 'Sales Exchange Rate (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(27; "Sales ClCM Net Exch.Rate (LCY)"; Decimal)
        {
            CalcFormula = Sum ("Post Adv. Closing C.M. Entry"."Adv. Cl. Exch.Rate. Net Diff." WHERE ("Source Type" = FIELD ("Source Type"),
                                                                                                    "Source No." = FIELD ("Source No."),
                                                                                                    "Posting Date" = FIELD ("Date Filter"),
                                                                                                    "Entry Type" = CONST ("Exchange Rate Difference"),
                                                                                                    "Entry Sourcetype" = CONST (Customer)));
            Caption = 'Sales ClCM Net Exch.Rate (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(28; "Sales Inv Regul.Amount (LCY)"; Decimal)
        {
            Caption = 'Sales Inv Regul.Amount (LCY)';
            Description = 'Dummy -Felder zum Füllen im Bericht';
            Editable = false;
        }
        field(29; "Sales Inv Regul.NetAmt (LCY)"; Decimal)
        {
            Caption = 'Sales Inv Regul.NetAmount (LCY)';
            Description = 'Dummy -Felder zum Füllen im Bericht';
            Editable = false;
        }
        field(30; "Purch. Invoice Amount"; Decimal)
        {
            CalcFormula = Sum ("Detailed Vendor Ledg. Entry".Amount WHERE ("Adv. Source Type" = CONST (Purchase),
                                                                          "Adv. Source No." = FIELD ("Source No."),
                                                                          "Entry Type" = CONST ("Initial Entry"),
                                                                          "Advance Document Type" = CONST (AdvInvoice),
                                                                          "Posting Date" = FIELD ("Date Filter"),
                                                                          "Currency Code" = FIELD ("Currency Filter")));
            Caption = 'Purch. Invoice Amount';
            Editable = false;
            FieldClass = FlowField;
        }
        field(31; "Purch. Invoice Amount (LCY)"; Decimal)
        {
            CalcFormula = Sum ("Detailed Vendor Ledg. Entry"."Amount (LCY)" WHERE ("Adv. Source Type" = CONST (Purchase),
                                                                                  "Adv. Source No." = FIELD ("Source No."),
                                                                                  "Entry Type" = CONST ("Initial Entry"),
                                                                                  "Advance Document Type" = CONST (AdvInvoice),
                                                                                  "Posting Date" = FIELD ("Date Filter")));
            Caption = 'Purch. Invoice Amount (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(32; "Purch. Invoice NetAmount"; Decimal)
        {
            CalcFormula = Sum ("Detailed Vendor Ledg. Entry"."Net Amount" WHERE ("Adv. Source Type" = CONST (Purchase),
                                                                                "Adv. Source No." = FIELD ("Source No."),
                                                                                "Entry Type" = CONST ("Initial Entry"),
                                                                                "Advance Document Type" = CONST (AdvInvoice),
                                                                                "Posting Date" = FIELD ("Date Filter"),
                                                                                "Currency Code" = FIELD ("Currency Filter")));
            Caption = 'Purch. Invoice NetAmount';
            Editable = false;
            FieldClass = FlowField;
        }
        field(33; "Purch. Invoice NetAmount (LCY)"; Decimal)
        {
            CalcFormula = Sum ("Detailed Vendor Ledg. Entry"."Net Amount (LCY)" WHERE ("Adv. Source Type" = CONST (Purchase),
                                                                                      "Adv. Source No." = FIELD ("Source No."),
                                                                                      "Entry Type" = CONST ("Initial Entry"),
                                                                                      "Advance Document Type" = CONST (AdvInvoice),
                                                                                      "Posting Date" = FIELD ("Date Filter")));
            Caption = 'Purch. Invoice NetAmount (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(34; "Purch. Credit M. Amount"; Decimal)
        {
            CalcFormula = Sum ("Detailed Vendor Ledg. Entry".Amount WHERE ("Adv. Source Type" = CONST (Purchase),
                                                                          "Adv. Source No." = FIELD ("Source No."),
                                                                          "Entry Type" = CONST ("Initial Entry"),
                                                                          "Advance Document Type" = CONST ("AdvCredit Memo"),
                                                                          "Posting Date" = FIELD ("Date Filter"),
                                                                          "Currency Code" = FIELD ("Currency Filter")));
            Caption = 'Purch. Credit M. Amount';
            Editable = false;
            FieldClass = FlowField;
        }
        field(35; "Purch. Credit M. Amount (LCY)"; Decimal)
        {
            CalcFormula = Sum ("Detailed Vendor Ledg. Entry"."Amount (LCY)" WHERE ("Adv. Source Type" = CONST (Purchase),
                                                                                  "Adv. Source No." = FIELD ("Source No."),
                                                                                  "Entry Type" = CONST ("Initial Entry"),
                                                                                  "Advance Document Type" = CONST ("AdvCredit Memo"),
                                                                                  "Posting Date" = FIELD ("Date Filter")));
            Caption = 'Purch. Credit M. Amount (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(36; "Purch. Credit M. NetAmount"; Decimal)
        {
            CalcFormula = Sum ("Detailed Vendor Ledg. Entry"."Net Amount" WHERE ("Adv. Source Type" = CONST (Purchase),
                                                                                "Adv. Source No." = FIELD ("Source No."),
                                                                                "Entry Type" = CONST ("Initial Entry"),
                                                                                "Advance Document Type" = CONST ("AdvCredit Memo"),
                                                                                "Posting Date" = FIELD ("Date Filter"),
                                                                                "Currency Code" = FIELD ("Currency Filter")));
            Caption = 'Purch. Credit M. NetAmount';
            Editable = false;
            FieldClass = FlowField;
        }
        field(37; "Purch. Credit M. NetAmt (LCY)"; Decimal)
        {
            CalcFormula = Sum ("Detailed Vendor Ledg. Entry"."Net Amount (LCY)" WHERE ("Adv. Source Type" = CONST (Purchase),
                                                                                      "Adv. Source No." = FIELD ("Source No."),
                                                                                      "Entry Type" = CONST ("Initial Entry"),
                                                                                      "Advance Document Type" = CONST ("AdvCredit Memo"),
                                                                                      "Posting Date" = FIELD ("Date Filter")));
            Caption = 'Purch. Credit M. NetAmount (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(38; "Purch. Paid Amount"; Decimal)
        {
            CalcFormula = Sum ("Detailed Vendor Ledg. Entry".Amount WHERE ("Adv. Source Type" = CONST (Purchase),
                                                                          "Adv. Source No." = FIELD ("Source No."),
                                                                          "Entry Type" = CONST (Application),
                                                                          Advance = CONST (true),
                                                                          "Advance Document Type" = CONST (AdvPayment),
                                                                          "Posting Date" = FIELD ("Date Filter"),
                                                                          "Currency Code" = FIELD ("Currency Filter")));
            Caption = 'Purch. Paid Amount';
            Editable = false;
            FieldClass = FlowField;
        }
        field(39; "Purch. Paid Amount (LCY)"; Decimal)
        {
            CalcFormula = Sum ("Detailed Vendor Ledg. Entry"."Amount (LCY)" WHERE ("Adv. Source Type" = CONST (Purchase),
                                                                                  "Adv. Source No." = FIELD ("Source No."),
                                                                                  "Entry Type" = CONST (Application),
                                                                                  Advance = CONST (true),
                                                                                  "Advance Document Type" = CONST (AdvPayment),
                                                                                  "Posting Date" = FIELD ("Date Filter")));
            Caption = 'Purch. Paid Amount (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(40; "Purch. Paid NetAmount"; Decimal)
        {
            CalcFormula = Sum ("Detailed Vendor Ledg. Entry"."Net Amount" WHERE ("Adv. Source Type" = CONST (Purchase),
                                                                                "Adv. Source No." = FIELD ("Source No."),
                                                                                "Entry Type" = CONST (Application),
                                                                                Advance = CONST (true),
                                                                                "Advance Document Type" = CONST (AdvPayment),
                                                                                "Posting Date" = FIELD ("Date Filter"),
                                                                                "Currency Code" = FIELD ("Currency Filter")));
            Caption = 'Purch. Paid NetAmount';
            Editable = false;
            FieldClass = FlowField;
        }
        field(41; "Purch. Paid NetAmount (LCY)"; Decimal)
        {
            CalcFormula = Sum ("Detailed Vendor Ledg. Entry"."Net Amount (LCY)" WHERE ("Adv. Source Type" = CONST (Purchase),
                                                                                      "Adv. Source No." = FIELD ("Source No."),
                                                                                      "Entry Type" = CONST (Application),
                                                                                      Advance = CONST (true),
                                                                                      "Advance Document Type" = CONST (AdvPayment),
                                                                                      "Posting Date" = FIELD ("Date Filter")));
            Caption = 'Purch. Paid NetAmount (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(42; "Purch. Closed Amount"; Decimal)
        {
            CalcFormula = Sum ("Post Adv. Closing C.M. Entry".Amount WHERE ("Source Type" = CONST (Purchase),
                                                                           "Source No." = FIELD ("Source No."),
                                                                           "Posting Date" = FIELD ("Date Filter"),
                                                                           "Entry Type" = CONST ("Closing Credit Memo"),
                                                                           "Entry Sourcetype" = CONST (Vendor),
                                                                           "Currency Code" = FIELD ("Currency Filter")));
            Caption = 'Purch. Closed Amount';
            Editable = false;
            FieldClass = FlowField;
        }
        field(43; "Purch. Closed Amount (LCY)"; Decimal)
        {
            CalcFormula = Sum ("Post Adv. Closing C.M. Entry"."Amount (LCY)" WHERE ("Source Type" = CONST (Purchase),
                                                                                   "Source No." = FIELD ("Source No."),
                                                                                   "Posting Date" = FIELD ("Date Filter"),
                                                                                   "Entry Type" = CONST ("Closing Credit Memo"),
                                                                                   "Entry Sourcetype" = CONST (Vendor)));
            Caption = 'Purch. Closed Amount (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(44; "Purch. Closed NetAmount"; Decimal)
        {
            CalcFormula = Sum ("Post Adv. Closing C.M. Entry"."Net Amount" WHERE ("Source Type" = CONST (Purchase),
                                                                                 "Source No." = FIELD ("Source No."),
                                                                                 "Posting Date" = FIELD ("Date Filter"),
                                                                                 "Entry Type" = CONST ("Closing Credit Memo"),
                                                                                 "Entry Sourcetype" = CONST (Vendor),
                                                                                 "Currency Code" = FIELD ("Currency Filter")));
            Caption = 'Purch. Closed NetAmount';
            Editable = false;
            FieldClass = FlowField;
        }
        field(45; "Purch. Closed NetAmount (LCY)"; Decimal)
        {
            CalcFormula = Sum ("Post Adv. Closing C.M. Entry"."Net Amount (LCY)" WHERE ("Source Type" = CONST (Purchase),
                                                                                       "Source No." = FIELD ("Source No."),
                                                                                       "Posting Date" = FIELD ("Date Filter"),
                                                                                       "Entry Type" = CONST ("Closing Credit Memo"),
                                                                                       "Entry Sourcetype" = CONST (Vendor)));
            Caption = 'Purch. Closed NetAmount (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(46; "Purch.ClCM Exchange Rate (LCY)"; Decimal)
        {
            CalcFormula = Sum ("Post Adv. Closing C.M. Entry"."Adv. Cl. Exch.Rate. Diff." WHERE ("Source Type" = CONST (Purchase),
                                                                                                "Source No." = FIELD ("Source No."),
                                                                                                "Posting Date" = FIELD ("Date Filter"),
                                                                                                "Entry Type" = CONST ("Exchange Rate Difference"),
                                                                                                "Entry Sourcetype" = CONST (Vendor)));
            Caption = 'Purch. Exchange Rate (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(47; "Purch.ClCM Net Exch.Rate (LCY)"; Decimal)
        {
            CalcFormula = Sum ("Post Adv. Closing C.M. Entry"."Adv. Cl. Exch.Rate. Net Diff." WHERE ("Source Type" = CONST (Purchase),
                                                                                                    "Source No." = FIELD ("Source No."),
                                                                                                    "Posting Date" = FIELD ("Date Filter"),
                                                                                                    "Entry Type" = CONST ("Exchange Rate Difference"),
                                                                                                    "Entry Sourcetype" = CONST (Vendor)));
            Caption = 'Purch.ClCM Net Exch.Rate (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(48; "Purch. Inv Regul.Amount (LCY)"; Decimal)
        {
            Caption = 'Purch. Inv Regul.Amount (LCY)';
            Description = 'Dummy -Felder zum Füllen im Bericht';
            Editable = false;
        }
        field(49; "Purch. Inv Regul.NetAmt (LCY)"; Decimal)
        {
            Caption = 'Purch. Inv Regul.NetAmount (LCY)';
            Description = 'Dummy -Felder zum Füllen im Bericht';
            Editable = false;
        }
        field(50; "Plan Inv.Net Amount"; Decimal)
        {
            CalcFormula = Sum ("Advance Planning Entry"."Adv. Amount" WHERE ("Source Type" = FIELD ("Source Type"),
                                                                            "Source No." = FIELD ("Source No."),
                                                                            "Planing Type" = CONST (Advance),
                                                                            "Date of Invoice" = FIELD ("Date Filter"),
                                                                            "Currency Code" = FIELD ("Currency Filter")));
            Caption = 'Plan Inv.Net Amount';
            Editable = false;
            FieldClass = FlowField;
        }
        field(51; "Plan Clos.Inv.Net Amount"; Decimal)
        {
            CalcFormula = Sum ("Advance Planning Entry"."Adv. Amount" WHERE ("Source Type" = FIELD ("Source Type"),
                                                                            "Source No." = FIELD ("Source No."),
                                                                            "Date of Invoice" = FIELD ("Date Filter"),
                                                                            "Planing Type" = CONST ("Closing Invoice"),
                                                                            "Currency Code" = FIELD ("Currency Filter")));
            Caption = 'Plan Clos.Inv.Net Amount';
            Editable = false;
            FieldClass = FlowField;
        }
        field(60; "Real. Amount"; Decimal)
        {
            Caption = 'Real. Amount';
            Description = 'Über Funktion CalcRealAmt gefüllt';
        }
        field(61; "Real. Amount (LCY)"; Decimal)
        {
            Caption = 'Real. Amount (LCY)';
            Description = 'Über Funktion CalcRealAmt gefüllt';
        }
        field(62; "Real. Net Amount"; Decimal)
        {
            Caption = 'Real. Net Amount';
            Description = 'Über Funktion CalcRealAmt gefüllt';
        }
        field(63; "Real. Net Amount (LCY)"; Decimal)
        {
            Caption = 'Real. Net Amount (LCY)';
            Description = 'Über Funktion CalcRealAmt gefüllt';
        }
        field(100; "Cust./Vend. Ledg. Entry No."; Integer)
        {
            Caption = 'Cust./Vend. Ledg. Entry No.';
            TableRelation = IF ("Source Type" = FILTER (Sales .. Job)) "Cust. Ledger Entry"
            ELSE
            IF ("Source Type" = FILTER (Purchase)) "Vendor Ledger Entry";
        }
        field(101; "Cust./Vend. Posting Date"; Date)
        {
            Caption = 'Cust./Vend. Posting Date';
        }
        field(102; "Document Type"; Option)
        {
            Caption = 'Document Type';
            OptionCaption = ' ,Payment,Invoice,Credit Memo,Finance Charge Memo,Reminder,Refund';
            OptionMembers = " ",Payment,Invoice,"Credit Memo","Finance Charge Memo",Reminder,Refund;
        }
        field(103; "Document No."; Code[20])
        {
            Caption = 'Document No.';
        }
        field(104; Description; Text[100])
        {
            Caption = 'Description';
        }
        field(105; Advance; Boolean)
        {
            Caption = 'Advance';
        }
        field(106; "Advance Document Type"; Option)
        {
            Caption = 'Advance Document Type';
            OptionCaption = ' ,AdvPayment,AdvInvoice,AdvCredit Memo,AdvClos. Credit Memo';
            OptionMembers = " ",AdvPayment,AdvInvoice,"AdvCredit Memo","AdvClos. Credit Memo";
        }
        field(107; "Regulated Amount Payment"; Boolean)
        {
            Caption = 'Regulated Amount Payment';
        }
        field(108; "Exchange Rate ClosingCredMemo"; Boolean)
        {
            Caption = 'Exchange Rate ClosingCredMemo';
        }
        field(110; "Currency Code"; Code[10])
        {
            Caption = 'Currency Code';
            TableRelation = Currency;
        }
        field(111; Amount; Decimal)
        {
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            Caption = 'Amount';
            Editable = false;
        }
        field(112; "Amount (LCY)"; Decimal)
        {
            AutoFormatType = 1;
            Caption = 'Amount (LCY)';
            Editable = false;
        }
        field(113; "Net Amount"; Decimal)
        {
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            Caption = 'Amount';
            Editable = false;
        }
        field(114; "Net Amount (LCY)"; Decimal)
        {
            AutoFormatType = 1;
            Caption = 'Amount (LCY)';
            Editable = false;
        }
        field(115; Correction; Boolean)
        {
            Caption = 'Correction';
        }
        field(116; "Correction by EntryNo"; Integer)
        {
            Caption = 'Correction by EntryNo';
        }
    }

    keys
    {
        key(Key1; "Source Type", "Source No.", "Entry No.")
        {
            Clustered = true;
        }
        key(Key2; "Cust./Vend. Posting Date")
        {
        }
    }

    fieldgroups
    {
    }

    [Scope('Internal')]
    procedure InsertDocument(SortType: Option Date,Apply)
    begin
    end;

    [Scope('Internal')]
    procedure CalcRealAmt()
    var
        CustLedgEntryLoc: Record "Cust. Ledger Entry";
        SalesInvHeadLoc: Record "Sales Invoice Header";
        SalesCMHeadLoc: Record "Sales Cr.Memo Header";
        CurrExchRate: Record "Currency Exchange Rate";
    begin
        // start az008.mz
        "Real. Amount (LCY)" := 0;
        "Real. Net Amount (LCY)" := 0;
        "Real. Amount" := 0;
        "Real. Net Amount" := 0;

        CustLedgEntryLoc.Reset;
        CustLedgEntryLoc.SetCurrentKey("Adv. Source No.", "Adv. Source Type", "Posting Date");
        CustLedgEntryLoc.SetRange(Advance, true);
        CustLedgEntryLoc.SetRange("Advance Document Type", CustLedgEntryLoc."Advance Document Type"::AdvInvoice);
        CustLedgEntryLoc.SetRange("Adv. Source Type", "Source Type");
        CustLedgEntryLoc.SetRange("Adv. Source No.", "Source No.");
        if GetFilter("Currency Code") <> '' then
            CustLedgEntryLoc.SetFilter("Currency Code", GetFilter("Currency Code"));
        // CustLedgEntryLoc.setfilter("Posting Date",'%1',"Date Filter");
        if CustLedgEntryLoc.FindSet(false, false) then
            repeat
                CustLedgEntryLoc.CalcFields("Real. Invoices");
                if CustLedgEntryLoc."Real. Invoices" then begin
                    SalesInvHeadLoc.Reset;
                    SalesInvHeadLoc.SetCurrentKey("Real. Adv.Invoice Entry No.");
                    SalesInvHeadLoc.SetFilter("Posting Date", GetFilter("Date Filter"));
                    SalesInvHeadLoc.SetRange("Real. Adv.Invoice Entry No.", CustLedgEntryLoc."Entry No.");
                    if SalesInvHeadLoc.FindSet(false, false) then
                        repeat
                            SalesInvHeadLoc.CalcFields(Amount, "Amount Including VAT");
                            "Real. Amount" += SalesInvHeadLoc."Amount Including VAT";
                            "Real. Net Amount" += SalesInvHeadLoc.Amount;

                            if (SalesInvHeadLoc."Currency Code" <> '') then begin
                                SalesInvHeadLoc.Amount := Round(CurrExchRate.ExchangeAmtFCYToLCY(SalesInvHeadLoc."Posting Date",
                                  SalesInvHeadLoc."Currency Code",
                                  SalesInvHeadLoc.Amount,
                                  SalesInvHeadLoc."Currency Factor"));
                                SalesInvHeadLoc."Amount Including VAT" := Round(CurrExchRate.ExchangeAmtFCYToLCY(SalesInvHeadLoc."Posting Date",
                                  SalesInvHeadLoc."Currency Code",
                                  SalesInvHeadLoc."Amount Including VAT",
                                  SalesInvHeadLoc."Currency Factor"));
                            end;
                            "Real. Amount (LCY)" += SalesInvHeadLoc."Amount Including VAT";
                            "Real. Net Amount (LCY)" += SalesInvHeadLoc.Amount;
                        until SalesInvHeadLoc.Next = 0;
                end;
                // start az009.mz
                CustLedgEntryLoc.CalcFields("Real. Credit Memos");
                if CustLedgEntryLoc."Real. Credit Memos" then begin
                    SalesCMHeadLoc.Reset;
                    SalesCMHeadLoc.SetCurrentKey("Real. Adv.Invoice Entry No.");
                    SalesCMHeadLoc.SetFilter("Posting Date", GetFilter("Date Filter"));
                    SalesCMHeadLoc.SetRange("Real. Adv.Invoice Entry No.", CustLedgEntryLoc."Entry No.");
                    if SalesCMHeadLoc.FindSet(false, false) then
                        repeat
                            SalesCMHeadLoc.CalcFields(Amount, "Amount Including VAT");
                            "Real. Amount" -= SalesCMHeadLoc."Amount Including VAT";
                            "Real. Net Amount" -= SalesCMHeadLoc.Amount;

                            if (SalesCMHeadLoc."Currency Code" <> '') then begin
                                SalesCMHeadLoc.Amount := Round(CurrExchRate.ExchangeAmtFCYToLCY(SalesCMHeadLoc."Posting Date",
                                  SalesCMHeadLoc."Currency Code",
                                  SalesCMHeadLoc.Amount,
                                  SalesCMHeadLoc."Currency Factor"));
                                SalesCMHeadLoc."Amount Including VAT" := Round(CurrExchRate.ExchangeAmtFCYToLCY(SalesCMHeadLoc."Posting Date",
                                  SalesCMHeadLoc."Currency Code",
                                  SalesCMHeadLoc."Amount Including VAT",
                                  SalesCMHeadLoc."Currency Factor"));
                            end;
                            "Real. Amount (LCY)" -= SalesCMHeadLoc."Amount Including VAT";
                            "Real. Net Amount (LCY)" -= SalesCMHeadLoc.Amount;
                        until SalesCMHeadLoc.Next = 0;
                end;

                // stop az009.mz
            until CustLedgEntryLoc.Next = 0;

        // stop az008.mz
    end;
}

