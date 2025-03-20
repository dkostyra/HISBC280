pageextension 50200 "HISTransfer Orders" extends "Transfer Orders"
{
    layout
    {
        addafter(Status)
        {
            field(HISWorkStatus; Rec.HISWorkStatus)
            {
                ApplicationArea = All;
            }
        }
    }
}