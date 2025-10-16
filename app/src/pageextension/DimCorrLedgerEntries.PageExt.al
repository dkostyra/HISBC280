pageextension 50315 HISDimCorrLedgerEntries extends "Dim. Correct Ledger Entries"
{
    layout
    {
        addbefore("VAT Amount")
        {
            field(HISAmount; Rec.Amount)
            {
                ApplicationArea = All;
                Editable = false;
            }
        }
    }
}
