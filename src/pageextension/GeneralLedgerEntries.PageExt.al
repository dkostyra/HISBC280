#pragma implicitwith disable
pageextension 50007 "HISGeneral Ledger Entries" extends "General Ledger Entries"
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
        addafter("Gen. Prod. Posting Group")
        {
            field("HISDocument Date"; Rec."Document Date")
            {
                ApplicationArea = All;
                Description = 'KVS New';
                Editable = false;
            }
            field("HISSource Type"; Rec."Source Type")
            {
                ApplicationArea = All;
                Description = 'KVS New';
                Editable = false;
            }
            field("HISSource No."; Rec."Source No.")
            {
                ApplicationArea = All;
                Description = 'KVS New';
                Editable = false;
            }
        }
    }
}

#pragma implicitwith restore
