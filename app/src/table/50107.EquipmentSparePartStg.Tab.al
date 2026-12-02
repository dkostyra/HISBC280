table 50108 "HISEquipment Spare Part Stg"
{
    Caption = 'Spare Part Staging';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Equipment No."; Integer) { Caption = 'Equipment No.'; }
        field(2; "Code"; Code[20]) { Caption = 'Code'; }
        field(3; Description; Text[50]) { Caption = 'Description'; }
        field(4; Quantity; Decimal) { Caption = 'Quantity'; }
        field(5; Hidden; Boolean) { Caption = 'Hidden'; }
        field(6; "No."; Code[20]) { Caption = 'No.'; }
        field(7; "Line No."; Integer) { Caption = 'Line No.'; }
    }

    keys
    {
        key(Key1; "No.", "Code") { Clustered = true; }
    }
}
