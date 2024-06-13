pageextension 50628 HISOPPApplyendLedgerEntries extends "OPP Apply Vend. Ledger Entries"
{
    layout
    {
        addafter("Entry No.")
        {
            field("HISPurchase (LCY)"; Rec."Purchase (LCY)")
            {
                ApplicationArea = All;
                Editable = false;
                //StyleExpr = ColouredLineStyleExpr;
            }
        }
    }
}
