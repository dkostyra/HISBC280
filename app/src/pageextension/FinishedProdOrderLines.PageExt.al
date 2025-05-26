pageextension 50274 HISFinishedProdOrderLines extends "Finished Prod. Order Lines"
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