pageextension 50281 HISFirmPlannedProdOrderLines extends "Firm Planned Prod. Order Lines"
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