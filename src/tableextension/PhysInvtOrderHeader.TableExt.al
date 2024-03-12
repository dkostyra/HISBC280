tableextension 50099 "HISPhys.Invt.Order Header" extends "Phys. Invt. Order Header"
{
    fields
    {
        field(50002; "HISResponsible Resource No."; Code[20])
        {
            Caption = 'Responsible Resource No.';
            DataClassification = CustomerContent;
            Description = 'HIS';
            TableRelation = Resource;

            trigger OnValidate()
            begin
                CalcFields("HISResponsible Resource Name");
            end;
        }
        field(50003; "HISResponsible Resource Name"; Text[100])
        {
            CalcFormula = lookup(Resource.Name where("No." = field("HISResponsible Resource No.")));
            Caption = 'Responsible Name';
            Description = 'HIS';
            Editable = false;
            FieldClass = FlowField;
        }
    }
}
