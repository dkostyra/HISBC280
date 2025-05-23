pageextension 50275 HISSimulatedProdOrderLines extends "Simulated Prod. Order Lines"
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