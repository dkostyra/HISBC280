pageextension 50221 HISKVSPSAJobAccountEntries extends "KVSPSA Job Account Entries"
{
    actions
    {
        addlast(Processing)
        {
            action(HISJobAccountEntryAdd)
            {
                ApplicationArea = All;
                Caption = 'Job Account Addition Entry';
                Image = AdjustEntries;
                RunObject = page HISJobAccountEntryAdd;
                RunPageLink = EntryNo = field("Entry No.");
            }
        }
    }
}
