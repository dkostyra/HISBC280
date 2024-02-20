table 50028 "HISEquipment Spare Part"
{
    Caption = 'Spare Part';
    DataClassification = CustomerContent;
    DrillDownPageId = "HISEquipment Spare Parts";
    LookupPageId = "HISEquipment Spare Parts";

    fields
    {
        field(1; "Equipment No."; Integer)
        {
            Caption = 'Equipment No.';
        }
        field(2; "Code"; Code[20])
        {
            Caption = 'Code';
            TableRelation = "HISEquipment Spare Part".Code where("No." = const('0'));
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;

            trigger OnValidate()
            var
                rSparePart: Record "HISEquipment Spare Part";
            begin
                if rSparePart.Get(0, Code) then
                    Description := rSparePart.Description;
            end;
        }
        field(3; Description; Text[50])
        {
            Caption = 'Description';
        }
        field(4; Quantity; Decimal)
        {
            Caption = 'Quantity';
        }
        field(5; Hidden; Boolean)
        {
            Caption = 'Hidden';
        }
        field(6; "No."; Code[20])
        {
            Caption = 'No.';
        }
    }

    keys
    {
        key(Key1; "No.", "Code")
        {
            Clustered = true;
        }
        key(Key2; "Equipment No.", "Code")
        {
        }
    }
}
