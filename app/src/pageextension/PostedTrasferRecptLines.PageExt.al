pageextension 50240 HISPostedTrasferRecptLines extends "Posted Transfer Receipt Lines"
{
    layout
    {
        addafter("Unit of Measure")
        {
            field(HISShipToCustomerNo; Rec."HISShip-to Customer No.")
            {
                ApplicationArea = All;
                Caption = 'Ship-to Customer No.';
            }
            field(HISShipToCustomerAddress; Rec."HISShip-to Address Code")
            {
                ApplicationArea = All;
                Caption = 'Ship-to Customer Address';
            }
        }
    }
}
