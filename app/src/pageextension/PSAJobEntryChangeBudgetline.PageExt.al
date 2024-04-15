pageextension 50188 HISPSAJobEntryChangeBudgetline extends KVSPSAJobEntryChangeBudgetline
{
    actions
    {
        addlast(Processing)
        {
            action(HISJobLedgerEntryAdd)
            {
                ApplicationArea = All;
                Caption = 'Job Ledger Addition Entry';
                Image = AdjustEntries;
                RunObject = page HISJobLedgerEntryAdd;
                RunPageLink = EntryNo = field("Entry No.");
            }
        }
    }
}
