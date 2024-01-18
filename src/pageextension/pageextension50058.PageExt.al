pageextension 50058 HISpageextension50058 extends "Posted Purch. Cr. Memo Subform"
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
            field("HISVAT Bus. Posting Group"; "VAT Bus. Posting Group")
            {
                Description = 'HIS New';
            }
            field("HISVAT Prod. Posting Group"; "VAT Prod. Posting Group")
            {
                Description = 'HIS New';
            }
        }
    }
}

