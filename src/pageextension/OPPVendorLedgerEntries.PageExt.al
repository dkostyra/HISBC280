#pragma implicitwith disable
pageextension 50632 "HISOPP Vendor Ledger Entries" extends "OPP Vendor Ledger Entries"
{
    // #1..12
    //
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS099  2020-07-27  DAKO    100057295    New Field "Purchases (LCY)"
    layout
    {
        addafter(SinglePmt)
        {
            field("HISPurchase (LCY)"; Rec."Purchase (LCY)")
            {
                ApplicationArea = All;
                Caption = 'Purchase (LCY)';
                Description = 'HIS';
                Editable = false;
            }
        }
    }
}

#pragma implicitwith restore
