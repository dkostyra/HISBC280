tableextension 50067 HISTransferRecptLine extends "Transfer Receipt Line"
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
        field(50010; "HISPosition No."; code[20])
        {
            Caption = 'Position No.';
            DataClassification = CustomerContent;
        }
    }
}
