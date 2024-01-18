pageextension 50007 HISpageextension50007 extends "General Ledger Entries"
{
    // #1..9
    // 
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-12-08  stw     101          Fields added:
    //                                       - Document Date
    //                                       - Source Type
    //                                       - Source No
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS125  2020-09-15  DAKO    KT1330       New Fields "VAT Bus. Posting Group", "VAT Prod. Posting Group"
    layout
    {
        addafter("Gen. Prod. Posting Group")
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
        addafter("Datev Entry No.")
        {
            field("HISDocument Date"; "Document Date")
            {
                Description = 'KVS New';
                Editable = false;
            }
            field("HISSource Type"; "Source Type")
            {
                Description = 'KVS New';
                Editable = false;
            }
            field("HISSource No."; "Source No.")
            {
                Description = 'KVS New';
                Editable = false;
            }
        }
    }
}

