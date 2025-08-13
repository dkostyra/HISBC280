pageextension 50630 HISOPPGeneralLedgerEntries extends "OPP General Ledger Entries"
{
    layout
    {
        addafter("Default IC Partner G/L Acc. No")
        {
            field(HISEffortTypeCode; Rec.HISEffortTypeCode)
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
    }
}
