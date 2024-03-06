#pragma implicitwith disable
pageextension 50005 "HISG/L Account Card" extends "G/L Account Card"
{
    // #1..49
    //
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-12-08  stw     51           New Field Effort Type
    //                         66           New Field added
    //                                       - Debit Amount
    //                                       - Credit Amount
    //
    // ---------------------------------------------------------------
    // Hörmann Informationssysteme GmbH
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2023-02-14  DAKO                 New Datev Fields
    // 002 2023-10-31  DAKO                 New Fields OPP Account Group 1/2
    layout
    {
        addafter("Omit Default Descr. in Jnl.")
        {
            field("HISDebit Amount"; Rec."Debit Amount")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISCredit Amount"; Rec."Credit Amount")
            {
                ApplicationArea = All;
                Description = 'KVS New';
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
        // ToDo : Datev Fields
        // addafter("Gen. Prod. Posting Group")
        // {
        //     field("HISDatev Account Type"; Rec."Datev Account Type")
        //     {
        //         Visible = false;
        //     }
        //     field("HISDatev Account No."; Rec."Datev Account No.")
        //     {
        //         Visible = false;
        //     }
        //     field("HISDatev Account Name"; Rec."Datev Account Name")
        //     {
        //         Visible = false;
        //     }
        // }
        addafter("Cost Accounting")
        {
            group("HISJob Reporting")
            {
                Caption = 'Job Reporting';
                Description = 'KVS New';
                field("HISEffort Type Code"; Rec."HISEffort Type Code")
                {
                    ApplicationArea = All;
                    Description = 'KVS New';
                }
            }
        }
    }
}

#pragma implicitwith restore
