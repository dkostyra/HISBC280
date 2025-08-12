table 50051 HISEquipmentLocation
{
    Caption = 'Equipment Location';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Code"; Code[10])
        {
            Caption = 'Code';
        }
        field(2; Description; Text[100])
        {
            Caption = 'Description';
        }
        field(50000; "Responsible No."; Code[20])
        {
            Caption = 'Responsible No.';
        }
        field(50001; "Responsible Name"; Text[100])
        {
            CalcFormula = lookup(Resource.Name where("No." = field("Responsible No.")));
            Caption = 'Responsible Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50002; "Whse. Clerk No."; Code[20])
        {
            Caption = 'Whse. Clerk No.';
        }
        field(50003; "Whse. Clerk Name"; Text[100])
        {
            CalcFormula = lookup(Resource.Name where("No." = field("Whse. Clerk No.")));
            Caption = 'Whse. Clerk Name';
            Editable = false;
            FieldClass = FlowField;
        }
    }
    keys
    {
        key(PK; "Code")
        {
            Clustered = true;
        }
    }
}
