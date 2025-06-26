pageextension 50222 HISTransferLines extends "Transfer Order Subform"
{
    layout
    {
        addbefore("Shipping Agent Code")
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
            field("HISKVSPSATo-Do No."; Rec."HISKVSPSATo-Do No.")
            {
                ApplicationArea = All;
                Caption = 'To-Do No.';
            }
        }
    }
}
