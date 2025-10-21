tableextension 50113 "HISTransfer Shipment Header" extends "Transfer Shipment Header"
{
    fields
    {
        field(50000; "HISShip-to Customer No."; Code[20])
        {
            Caption = 'Ship-to Customer No.';
            DataClassification = CustomerContent;
            TableRelation = Customer;
        }
        field(50001; "HISShip-to Customer Address"; Code[20])
        {
            Caption = 'Ship-to Customer Address';
            DataClassification = CustomerContent;
            TableRelation = "Ship-to Address".Code where("Customer No." = field("HISShip-to Customer No."));
        }
        field(50002; HISWorkStatus; Enum HISWorkStatus)
        {
            Caption = 'Work Status';
            DataClassification = CustomerContent;
        }
        field(50010; "HISShipping Contact"; Text[100])
        {
            Caption = 'Shipping Contact ';
            DataClassification = CustomerContent;
        }
    }
}