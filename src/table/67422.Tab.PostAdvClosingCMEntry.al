table 67422 "Post Adv. Closing C.M. Entry"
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
    //                     - 67440 Adv. Cl. Exch.Rate. Net Diff.s
    // 
    //                     new key Entry Type,CV Ledger Entry No. AdvPay. with Sumfields "Advance Amount","Advance Net Amount",
    //                       Adv. Closing Amount (LCY),"Adv. Closing Net Amount (LCY)"
    //                     new key Document Type,Document No.,Document Line No.,Entry Type,"Entry Sourcetype"
    //                       with Sumfield "Adv. Closing Exch. Curr. Diff."
    //                     new key 'Document No.,Posting Date' for Navigate
    // 03  28.11.07 az.mz  TableRelation of fields 'CV Ledger Entry No. AdvCCM' and 'CV Ledger Entry No. AdvPay.' change
    //                     change of fieldname and captions
    // 04  16.04.08 az.mr  english Captions in some fields
    // 05  16.07.08 az.mz  key Source Type,Source No.,Entry Sourcetype,Entry Type,Posting Date
    //                     expand with Sumfield Adv. Cl. Exch.Rate. Diff.
    // 06  10.09.08 az.mz  Source Type,Source No.,Entry Sourcetype,Entry Type,Posting Date expand with Currency Code
    //                     Source Type,Source No.,Entry Sourcetype,Entry Type,Posting Date,Currency Code expand with sumfield
    //                       "Adv. Cl. Exch.Rate. Net Diff."
    // 07  26.09.08 az.mz  change Key "CV Ledger Entry No. AdvInv.","Entry Type","Posting Date" in ->
    //                     "CV Ledger Entry No. AdvInv.","Posting Date","Document No.","Entry Type"
    // 08  02.10.08 az.mz  Sum field add "Adv. Cl. Exch.Rate. Net Diff." in
    //                      key CV Ledger Entry No. AdvInv.,Posting Date,Document No.,Entry Type
    // 09  03.10.08 UZ     New Key             : Entry Type,CV Ledger Entry No. AdvPay.,Posting Date
    //                     New Sum Index Fields: Adv. Payment Amount,Adv. Closing Amount (LCY),Adv. Closing Net Amount (LCY),
    // 10  02.11.11 stw   Add Missing caption
    // 11  17.05.13 mz    Field User ID TableRelation changed
    // 12  13.08.13 mr    223 Fields for UserID enlarged to 50
    // 13  25.02.16 stw    Delete Old Code in Brackets (2010 or older)
    //                     Automatic Line Breaking..
    //                     English Captions adapted to FieldNames

    Caption = 'Post Adv. Closing C.M. Entry';
    DrillDownPageID = "Adv. Post.Closing CM Entries";
    LookupPageID = "Adv. Post.Closing CM Entries";

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
        }
        field(2; "C/V Ledg. Entry No. Adv. Cl."; Integer)
        {
            Caption = 'Cust./Vend. Ledg. Entry No. Adv. Cl.';
            TableRelation = IF ("Entry Sourcetype" = CONST (Customer)) "Cust. Ledger Entry"
            ELSE
            IF ("Entry Sourcetype" = CONST (Vendor)) "Vendor Ledger Entry";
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
        field(67439; "Adv. Cl. Exch.Rate. Diff."; Decimal)
        {
            Caption = 'Adv. Closing Exch. Curr. Diff.';
        }
        field(67440; "Adv. Cl. Exch.Rate. Net Diff."; Decimal)
        {
            Caption = 'Adv. Cl. Exch.Rate. Net Diff.';
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
        }
        key(Key2; "C/V Ledg. Entry No. Adv. Inv.", "Posting Date", "Document No.", "Entry Type")
        {
            SumIndexFields = Amount, "Amount (LCY)", "Net Amount", "Net Amount (LCY)", "Adv. Cl. Exch.Rate. Diff.", "Adv. Cl. Exch.Rate. Net Diff.";
        }
        key(Key3; "Entry Type", "C/V Ledg. Entry No. Adv. Pay.")
        {
            SumIndexFields = "Adv. Payment Amount", "Adv. Payment Net Amount", "Adv. Closing Amount (LCY)", "Adv. Closing Net Amount (LCY)";
        }
        key(Key4; "Document Type", "Document No.", "Document Line No.", "Entry Type", "Entry Sourcetype")
        {
            SumIndexFields = "Adv. Cl. Exch.Rate. Diff.";
        }
        key(Key5; "Source Type", "Source No.", "Entry Sourcetype", "Entry Type", "Posting Date", "Currency Code")
        {
            SumIndexFields = Amount, "Amount (LCY)", "Net Amount", "Net Amount (LCY)", "Adv. Cl. Exch.Rate. Diff.", "Adv. Cl. Exch.Rate. Net Diff.";
        }
        key(Key6; "Document No.", "Posting Date")
        {
        }
        key(Key7; "Entry Type", "C/V Ledg. Entry No. Adv. Pay.", "Posting Date")
        {
            SumIndexFields = Amount, "Adv. Payment Amount", "Adv. Payment Net Amount", "Adv. Closing Amount (LCY)", "Adv. Closing Net Amount (LCY)";
        }
    }

    fieldgroups
    {
    }

    var
        LastEntryNo: Integer;

    [Scope('Internal')]
    procedure InitRec()
    begin
    end;

    [Scope('Internal')]
    procedure SalesInsClosingCredMemo(AdvICustLedgEntry: Record "Cust. Ledger Entry"; ClosCredMemoLine: Record "Sales Line"; ClosCredMemoCurrencyFactor: Decimal)
    var
        ClosingCMEntry: Record "Advance Closing Cred.M. Entry";
    begin
    end;

    [Scope('Internal')]
    procedure SalesInsExchRateDiff()
    begin
    end;
}

