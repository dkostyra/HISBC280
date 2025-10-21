pageextension 50200 "HISTransfer Orders" extends "Transfer Orders"
{
    layout
    {
        addafter(Status)
        {
            field(HISWorkStatus; Rec.HISWorkStatus)
            {
                ApplicationArea = All;
                Caption = 'Work Status';
            }
            field("HISShipping Contact"; Rec."HISShipping Contact")
            {
                ApplicationArea = All;
                Caption = 'Shipping Contact';
            }
        }
    }
}