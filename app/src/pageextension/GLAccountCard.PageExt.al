pageextension 50005 HISGLAccountCard extends "G/L Account Card"
{
    layout
    {
        addafter("Omit Default Descr. in Jnl.")
        {
            field("HISDebit Amount"; Rec."Debit Amount") { ApplicationArea = All; }
            field("HISCredit Amount"; Rec."Credit Amount") { ApplicationArea = All; }
        }
        addafter("Default Deferral Template Code")
        {
            field("HISOPP Account Group 1"; Rec."OPP Account Group 1") { ApplicationArea = All; }
            field("HISOPP Account Group 2"; Rec."OPP Account Group 2") { ApplicationArea = All; }
        }
        addafter("Gen. Prod. Posting Group")
        {
            field("HISDatev Account Type"; Rec."SNC Datev Account Type")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("HISDatev Account No."; Rec."SNC Datev Account No.")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("HISDatev Account Name"; Rec."SNC Datev Account Name")
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
        addafter("Cost Accounting")
        {
            group(HISJobReporting)
            {
                Caption = 'Job Reporting';

                field(HISEffortTypeCode; Rec.HISEffortTypeCode) { ApplicationArea = All; }
            }
            group(HISConsolidation)
            {
                Caption = 'Hörmann Consolidation';
                field(HISConsolidationDebitAccount; Rec.HISConsolidationDebitAccount)
                {
                    ApplicationArea = All;
                }
                field(HISConsolidationCreditAccount; Rec.HISConsolidationCreditAccount)
                {
                    ApplicationArea = All;
                }
                field(HISGroupAccount; Rec.HISGroupAccount)
                { ApplicationArea = All; }
                field(HISGroupAccountName; Rec.HISGroupAccountName)
                { ApplicationArea = All; }
            }
        }
    }
}
