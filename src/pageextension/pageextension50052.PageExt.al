#pragma implicitwith disable
pageextension 50052 HISpageextension50052 extends "Posted Sales Cr. Memo Subform"
{
    // #1..66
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
                Description = 'HIS New';
                ApplicationArea = All;
            }
            field("HISVAT Prod. Posting Group"; Rec."VAT Prod. Posting Group")
            {
                Description = 'HIS New';
                ApplicationArea = All;
            }
        }
    }
}

#pragma implicitwith restore

