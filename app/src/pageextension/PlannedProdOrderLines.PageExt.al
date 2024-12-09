pageextension 50040 HISPlannedProdOrderLines extends "Planned Prod. Order Lines"
{
    layout
    {
        addlast(Control1)
        {
            field("HISKVSPSATo-Do No."; Rec."HISKVSPSATo-Do No.")
            {
                ApplicationArea = All;
            }
        }
    }
}