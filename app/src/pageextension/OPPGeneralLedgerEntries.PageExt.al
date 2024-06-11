pageextension 50630 "HISOPP General Ledger Entries" extends "OPP General Ledger Entries"
{
    layout
    {
        addafter("Default IC Partner G/L Acc. No")
        {
            field("HISEffort Type Code"; Rec."HISEffort Type Code")
            {
                ApplicationArea = All;
                Description = 'KVS ';
                Visible = false;
            }
        }
    }
}
