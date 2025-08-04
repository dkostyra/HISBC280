tableextension 50077 "HISTransfer Shipment Line" extends "Transfer Shipment Line"
{
    fields
    {
        field(50000; "HISShip-to Customer No."; Code[20])
        {
            Caption = 'Ship-to Customer No.';
            DataClassification = CustomerContent;
            TableRelation = Customer;
        }
        field(50001; "HISShip-to Address Code"; Code[20])
        {
            Caption = 'Ship-to Address Code';
            DataClassification = CustomerContent;
            TableRelation = "Ship-to Address" where("Customer No." = field("HISShip-to Customer No."));
        }
        field(50002; "HISKVSPSATo-Do No."; Code[20])
        {
            Caption = 'To-Do No.';
            DataClassification = CustomerContent;
        }
        field(50010; "HISPosition No."; code[20])
        {
            Caption = 'Position No.';
            DataClassification = CustomerContent;
        }
    }
}
