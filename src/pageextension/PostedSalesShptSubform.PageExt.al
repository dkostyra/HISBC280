#pragma implicitwith disable
pageextension 50048 "HISPosted Sales Shpt. Subform" extends "Posted Sales Shpt. Subform"
{
    // #1..57
    //
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS094  2020-07-01  DAKO    100056590    New Field "VAT Prod. Posting Group", "VAT Bus. Posting Group"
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
