pageextension 50632 HISOPPVendorLedgerEntries extends "OPP Vendor Ledger Entries"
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
