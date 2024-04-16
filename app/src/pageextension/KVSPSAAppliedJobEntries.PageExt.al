pageextension 50193 HISKVSPSAAppliedJobEntries extends "KVSPSAApplied Job Entries"
{
    actions
    {
        addlast(Navigation)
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
