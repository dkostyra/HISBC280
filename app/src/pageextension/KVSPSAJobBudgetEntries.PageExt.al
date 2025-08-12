pageextension 50255 HISKVSPSAJobBudgetEntries extends "KVSPSA Job Budget Entries"
{
    actions
    {
        addlast(Navigation)
        {
            action(HISJobBudgetEntryAdd)
            {
                ApplicationArea = All;
                Caption = 'Job Budget Addition Entry';
                Image = AdjustEntries;
                RunObject = page HISJobBudgetEntryAdd;
                RunPageLink = EntryNo = field("Entry No.");
            }
        }
    }
}
