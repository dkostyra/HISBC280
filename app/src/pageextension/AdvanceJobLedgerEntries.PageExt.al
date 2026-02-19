pageextension 50080 HISAdvanceJobLedgerEntries extends KVSADVAdvanceJobLedgerEntries
{
    layout
    {
        addafter("Document No.")
        {
            field("HISOrder No."; Rec."HISOrder No.")
            {
                ApplicationArea = All;
                Editable = false;
            }
        }
    }
}
