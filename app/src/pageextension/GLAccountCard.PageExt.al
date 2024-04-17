pageextension 50005 "HISG/L Account Card" extends "G/L Account Card"
{
    layout
    {
        addafter("Omit Default Descr. in Jnl.")
        {
            field("HISDebit Amount"; Rec."Debit Amount")
            {
                ApplicationArea = All;
            }
            field("HISCredit Amount"; Rec."Credit Amount")
            {
                ApplicationArea = All;
            }
        }
        addafter("Default Deferral Template Code")
        {
            field("HISOPP Account Group 1"; Rec."OPP Account Group 1")
            {
                ApplicationArea = All;
            }
            field("HISOPP Account Group 2"; Rec."OPP Account Group 2")
            {
                ApplicationArea = All;
            }
        }
        addafter("Gen. Prod. Posting Group")
        {
            field("HISDatev Account Type"; Rec."SNC Datev Account Type")
            {
                Visible = false;
                ApplicationArea = All;
            }
            field("HISDatev Account No."; Rec."SNC Datev Account No.")
            {
                Visible = false;
                ApplicationArea = All;
            }
            field("HISDatev Account Name"; Rec."SNC Datev Account Name")
            {
                Visible = false;
                ApplicationArea = All;
            }
        }
        addafter("Cost Accounting")
        {
            group("HISJob Reporting")
            {
                Caption = 'Job Reporting';

                field("HISEffort Type Code"; Rec."HISEffort Type Code")
                {
                    ApplicationArea = All;

                }
            }
        }
    }
}

