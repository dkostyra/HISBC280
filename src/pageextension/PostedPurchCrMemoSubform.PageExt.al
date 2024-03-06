#pragma implicitwith disable
pageextension 50058 "HISPostedPurchCrMemoSubform" extends "Posted Purch. Cr. Memo Subform"
{
    // #1..56
    //
    //
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS094  2020-07-01  DAKO    100056590    New Fields "VAT Bus. Posting Group", "VAT Prod. Posting Group"
    layout
    {
        addafter("ShortcutDimCode[8]")
        {
            field("HISVAT Bus. Posting Group"; Rec."VAT Bus. Posting Group")
            {
                ApplicationArea = All;
                Description = 'HIS New';
            }
            field("HISVAT Prod. Posting Group"; Rec."VAT Prod. Posting Group")
            {
                ApplicationArea = All;
                Description = 'HIS New';
            }
        }
    }
}

#pragma implicitwith restore
