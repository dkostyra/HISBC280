table 50037 HISAdvanceImport
{
    Caption = 'AdvanceImport';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
        }
        field(2; "Source Type"; Option)
        {
            OptionMembers = Verkauf,Projekt,Einkauf;
            Caption = 'Source Type';
        }
        field(3; "Source No."; Code[20])
        {
            Caption = 'Source No.';
        }
        field(4; "Source Line No."; Integer)
        {
            Caption = 'Source Line No.';
        }
        field(5; "Source Account No."; Code[20])
        {
            Caption = 'Source Account No.';
        }
        field(6; "Date of Invoice"; Date)
        {
            Caption = 'Date of Invoice';
        }
        field(10; "Adv. Amount"; Decimal)
        {
            Caption = 'Adv. Amount';
        }
        field(11; "Payment Terms Code"; Code[10])
        {
            Caption = 'Payment Terms Code';
        }
        field(12; Description; Text[50])
        {
            Caption = 'Description';
        }
        field(13; "Refer to Sales"; Boolean)
        {
            Caption = 'Refer to Sales';
        }
        field(14; "Advance Invoice No."; Code[20])
        {
            Caption = 'Advance Invoice No.';
        }
        field(15; "Job No."; Code[20])
        {
            Caption = 'Job No.';
        }
        field(16; "Shortcut Dimension 1 Code"; Code[20])
        {
            Caption = 'Shortcut Dimension 1 Code';
        }
        field(17; "Shortcut Dimension 2 Code"; Code[20])
        {
            Caption = 'Shortcut Dimension 2 Code';
        }
        field(18; "Planing Type"; Option)
        {
            OptionMembers = "",Anzahlung,"Schlussrechnung","VK-Rechnung";
            Caption = 'Planing Type';
        }
        field(19; "Currency Code"; Code[10])
        {
            Caption = 'Currency Code';
        }
        field(20; "Percent of Amount"; Decimal)
        {
            Caption = 'Percent of Amount';
        }
        field(21; "Refer to Purchase"; Boolean)
        {
            Caption = 'Refer to Purchase';
        }
        field(22; "Cumulative Advance"; Boolean)
        {
            Caption = 'Cumulative Advance';
        }
        field(23; "Dimension Set ID"; Integer)
        {
            Caption = 'Dimension Set ID';
        }
        field(35; "Prices Including VAT"; Boolean)
        {
            Caption = 'Prices Including VAT';
        }
        field(50000; "G/L Account No."; Code[20])
        {
            Caption = 'G/L Account No.';
        }
        field(50001; "Posting Date"; Date)
        {
            Caption = 'Posting Date';
        }
        field(50002; "Description 2"; Text[50])
        {
            Caption = 'Description 2';
        }
        field(50003; "Customer Reference No."; Code[30])
        {
            Caption = 'Customer Reference No.';
        }
        field(50004; "Remaining Amount"; Decimal)
        {
            Caption = 'Remaining Amount';
        }
        field(50005; "Advance Credit Memo No."; Code[20])
        {
            Caption = 'Advance Credit Memo No.';
        }
        field(50006; "Purch. Inv. Posting Date"; Date)
        {
            Caption = 'Purch. Inv. Posting Date';
        }
        field(50007; "Purchase Remaining Amount"; Decimal)
        {
            Caption = 'Purchase Remaining Amount';
        }
        field(50010; "Milestone Date"; Date)
        {
            Caption = 'Milestone Date';
        }
        field(50011; "Milestone UserID"; Code[50])
        {
            Caption = 'Milestone UserID';
        }
        field(50020; "Guarantee Statement No."; Code[20])
        {
            Caption = 'Guarantee Statement No.';
        }
        field(50021; "Guarantee Statement Status"; integer)
        {
            Caption = 'Guarantee Statement Status';
        }
        field(90000; "Job No. Filter"; Code[20])
        {
            Caption = 'Job No. Filter';
        }
        field(90001; "Work Package Code"; Code[20])
        {
            Caption = 'Work Package Code';
        }
        field(90002; "Phase Code"; Code[10])
        {
            Caption = 'Phase Code';
        }
        field(90003; "Task Code"; Code[10])
        {
            Caption = 'Task Code';
        }
        field(90004; "Step Code"; Code[10])
        {
            Caption = 'Step Code';
        }
        field(90005; "Source Work Package Code"; Code[20])
        {
            Caption = 'Source Work Package Code';
        }
        field(90006; "Source Phase Code"; Code[10])
        {
            Caption = 'Source Phase Code';
        }
        field(90007; "Source Task Code"; Code[10])
        {
            Caption = 'Source Task Code';
        }
        field(90008; "Source Step Code"; Code[10])
        {
            Caption = 'Source Step Code';
        }
        field(90009; "Source Subtype"; Option)
        {
            OptionMembers = "","PSP-Zeile";
            Caption = 'Source Subtype';
        }
        field(90010; "Milestone Passed"; Boolean)
        {
            Caption = 'Milestone Passed';
        }
        field(90011; "Source Invoicing Type"; integer)
        {
            Caption = 'Source Invoicing Type';
        }
        field(90012; "Is Milestone"; Boolean)
        {
            Caption = 'Is Milestone';
        }
        field(90013; "In Invoice Suggestion"; Boolean)
        {
            Caption = 'In Invoice Suggestion';
        }
        field(90014; "HOAI Adv. Payment"; Boolean)
        {
            Caption = 'HOAI Adv. Payment';
        }
        field(90015; "Posted Closure Inv. No."; Code[20])
        {
            Caption = 'Posted Closure Inv. No.';
        }
        field(90016; Canceled; Boolean)
        {
            Caption = 'Canceled';
        }
        field(90017; "Correction for Entry No."; Integer)
        {
            Caption = 'Correction for Entry No.';
        }
    }
    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
    }
}
