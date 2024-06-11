pageextension 50632 "HISOPP Vendor Ledger Entries" extends "OPP Vendor Ledger Entries"
{
    layout
    {
        addafter(SinglePmt)
        {
            field("HISPurchase (LCY)"; Rec."Purchase (LCY)")
            {
                ApplicationArea = All;
                Caption = 'Purchase (LCY)';
                Editable = false;
            }
        }
    }
}
